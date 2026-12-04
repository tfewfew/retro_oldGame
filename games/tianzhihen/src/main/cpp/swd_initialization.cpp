#include "swd_aot.h"

#include <algorithm>
#include <cmath>
#include <cstring>
#include <stdexcept>

#include <SDL_error.h>

#include "swd_files.h"
#include "swd_font.h"
#include "swd_game_objects.h"
#include "swd_runtime.h"

struct SwdFile {
    std::uint8_t stream[sizeof(SDL_RWops*)];
    std::uint32_t mapping_size, mapping_address, mapping_file;
    std::byte reserved_14[8];
    std::uint32_t size;
    char path[64];
    std::uint8_t field_60;
    std::byte reserved_61[3];
    std::uint32_t field_64, field_68, field_6c, field_70, field_74;
    std::uint8_t field_78, field_79, field_7a;
};
static_assert(sizeof(SwdFile) == 0x7c && offsetof(SwdFile, path) == 0x20);

struct SwdButton {
    std::uint32_t field_00[3];
    std::int32_t field_0c[4];
    std::uint32_t field_1c;
    std::uint8_t field_20;
    std::byte reserved_21[3];
    std::int32_t field_24[2];
    std::uint8_t field_2c, field_2d;
    std::byte reserved_2e[2];
    std::uint32_t field_30[2];
    std::byte reserved_38[4];
    std::int32_t field_3c;
};
static_assert(sizeof(SwdButton) == 0x40 && offsetof(SwdButton, field_3c) == 0x3c);

struct SwdWater {
    std::uint32_t width, height, x, y, map_width, map_height, scale, field_1c;
    swd::Address depths, pixels;
    std::uint32_t field_28;
};
static_assert(sizeof(SwdWater) == 0x2c && offsetof(SwdWater, depths) == 0x20);

struct SwdFont {
    std::byte reserved_00[8];
    std::uint32_t screen_width, screen_rows, screen_bytes;
    swd::Address row_positions;
    std::uint32_t field_18;
    char empty_text;
    std::byte reserved_1d[3];
    std::uint32_t field_20;
    swd::Address source_text, current_text;
    std::uint32_t field_2c;
    std::byte reserved_30[0x18];
    std::uint16_t background;
    std::byte reserved_4a[2];
    std::int32_t left, top, right, bottom;
    std::byte reserved_5c[4];
    std::uint32_t field_60[3], spacing;
};
static_assert(sizeof(SwdFont) == 0x70 && offsetof(SwdFont, row_positions) == 0x14 &&
              offsetof(SwdFont, background) == 0x48 && offsetof(SwdFont, bottom) == 0x58);

struct SwdEffect {
    std::int32_t x_deltas[4][90];
    std::int32_t y_deltas[4][90];
    swd::Address fly_rows, screen_rows;
    std::uint32_t fly_width, fly_height, screen_width, screen_height;
    std::int32_t left, top, right, bottom;
};
static_assert(offsetof(SwdEffect, fly_rows) == 0xb40 && sizeof(SwdEffect) == 0xb68);

extern "C" void swd_initialize_file(SwdFile* file) {
    swd_store_stream(file->stream, nullptr);
    file->mapping_size = file->mapping_address = file->mapping_file = 0;
    file->size = 0;
    std::ranges::fill(file->path, '\0');
    file->field_60 = 0;
    file->field_64 = file->field_68 = file->field_6c = file->field_70 = file->field_74 = 0;
    file->field_78 = file->field_79 = file->field_7a = 0;
}

extern "C" void swd_initialize_button(SwdButton* button) {
    std::ranges::fill(button->field_00, 0u);
    std::ranges::fill(button->field_0c, -1);
    button->field_1c = button->field_20 = 0;
    std::ranges::fill(button->field_24, -1);
    button->field_2c = 0;
    button->field_2d = 1;
    std::ranges::fill(button->field_30, 0u);
    button->field_3c = -1;
}

extern "C" void swd_initialize_water(SwdWater* water, std::uint32_t width, std::uint32_t height,
                                     std::uint32_t x, std::uint32_t y, std::uint32_t map_width,
                                     std::uint32_t map_height) {
    water->width = width;
    water->height = height;
    water->x = x;
    water->y = y;
    water->map_width = map_width;
    water->map_height = map_height;
    water->scale = 4;
    water->field_1c = water->field_28 = 0;
    water->depths = swd_allocate_zeroed_buffer(static_cast<std::int32_t>(map_width * map_height * 4));
    water->pixels = swd_allocate_zeroed_buffer(static_cast<std::int32_t>(width * height * 2));
}

extern "C" void swd_set_font_view(SwdFont* font, std::int32_t left, std::int32_t top,
                                  std::int32_t right, std::int32_t bottom) {
    font->left = left;
    font->top = top;
    font->right = right;
    font->bottom = bottom;
}

extern "C" void swd_set_font_background(SwdFont* font, std::uint16_t color) {
    font->background = color;
}

extern "C" int swd_set_font_screen_size(SwdFont* font, std::uint32_t width, std::uint32_t height) {
    if (font->row_positions) {
        swd_heap_release(font->row_positions);
    }
    font->row_positions = swd_allocate_zeroed_buffer(static_cast<std::int32_t>(height * 4));
    if (!font->row_positions) {
        return 0;
    }
    font->screen_width = width;
    font->screen_rows = height;
    font->screen_bytes = width * height * 2;
    auto* rows = reinterpret_cast<std::uint32_t*>(g_mem + font->row_positions);
    for (std::uint32_t row = 0; row < height; ++row) {
        rows[row] = row * width;
    }
    swd_set_font_view(font, 0, 0, static_cast<std::int32_t>(width), static_cast<std::int32_t>(height));
    return 1;
}

namespace {
void SetEffectRows(swd::Address& rows, std::uint32_t& width, std::uint32_t& height,
                   std::uint32_t new_width, std::uint32_t new_height) {
    if (rows) {
        swd_heap_release(rows);
    }
    rows = swd_allocate_zeroed_buffer(static_cast<std::int32_t>(new_height * 4));
    if (rows) {
        width = new_width;
        height = new_height;
        auto* offsets = reinterpret_cast<std::uint32_t*>(g_mem + rows);
        for (std::uint32_t row = 0; row < height; ++row) {
            offsets[row] = row * width;
        }
    }
}
}  // namespace

extern "C" std::uint32_t swd_effect_fly_rows(SwdEffect* effect, std::uint32_t width,
                                            std::uint32_t height) {
    SetEffectRows(effect->fly_rows, effect->fly_width, effect->fly_height, width, height);
    return effect->fly_rows;
}

extern "C" std::uint32_t swd_effect_screen_rows(SwdEffect* effect, std::uint32_t width,
                                               std::uint32_t height) {
    SetEffectRows(effect->screen_rows, effect->screen_width, effect->screen_height, width, height);
    return effect->screen_rows;
}

extern "C" void swd_effect_view(SwdEffect* effect, std::int32_t left, std::int32_t top,
                                std::int32_t width, std::int32_t height) {
    if (left < 0) {
        width += left;
        left = 0;
    }
    if (top < 0) {
        height += top;
        top = 0;
    }
    const auto right = static_cast<std::int32_t>(static_cast<std::uint32_t>(left) + width);
    const auto bottom = static_cast<std::int32_t>(static_cast<std::uint32_t>(top) + height);
    effect->right = std::min(right, static_cast<std::int32_t>(effect->screen_width));
    effect->bottom = std::min(bottom, static_cast<std::int32_t>(effect->screen_height));
    effect->left = effect->right - width;
    effect->top = effect->bottom - height;
}

namespace swd {
namespace {

template<class T>
T* StaticObject(Address offset) {
    auto* bytes = Mapped(swd_base + offset, sizeof(T), true);
    if (!bytes) {
        throw std::runtime_error("Tianzhihen static object is outside game storage");
    }
    return reinterpret_cast<T*>(bytes);
}

template<class T>
void SetInitialValue(Address offset, const T& value) {
    std::memcpy(StaticObject<T>(offset), &value, sizeof(value));
}

void InitializeEmptyTree(Address offset) {
    SetInitialValue(offset, std::uint8_t{0});
    const Address header = swd_base + offset;
    const Address links[] = {0, header, header, 0};
    SetInitialValue(offset + 4, links);
}

void InitializeSaveChecksums() {
    constexpr std::uint16_t seeds[] = {0xd971, 0xce6d, 0x58bf};
    for (const Address space : {0x191c48, 0x191c3c}) {
        SetInitialValue(space, seeds);
        SetInitialValue(space + 8, std::uint32_t{0});
    }
}

struct MapScale {
    std::uint32_t mode;
    Address scale_data;
    std::uint32_t scale_count, scales[256];
    std::uint16_t depth_scales[256];
    Address depth_data;
    std::uint32_t default_scale;
};
static_assert(sizeof(MapScale) == 0x614 && offsetof(MapScale, depth_scales) == 0x40c);

void InitializeMapScale(MapScale& scale) {
    scale.mode = scale.scale_data = scale.scale_count = scale.depth_data = 0;
    scale.default_scale = 1024;
    std::ranges::fill(scale.scales, scale.default_scale);
    std::ranges::fill(scale.depth_scales, static_cast<std::uint16_t>(scale.default_scale));
}

struct SoundEffects {
    SwdFile bank;
    Address playback_head, playback_tail;
    std::byte reserved_84[0x12];
    std::uint8_t bank_state[0x200], sample_state[0x400];
    std::byte reserved_696[0xe];
    std::uint8_t field_6a4;
};
static_assert(offsetof(SoundEffects, bank_state) == 0x96 &&
              offsetof(SoundEffects, field_6a4) == 0x6a4);

void InitializeSoundEffects(SoundEffects& effects) {
    swd_initialize_file(&effects.bank);
    effects.playback_head = effects.playback_tail = 0;
    std::ranges::fill(effects.bank_state, 0);
    std::ranges::fill(effects.sample_state, 0);
    effects.field_6a4 = 0;
}

void InitializeButtons(Address start, std::size_t count) {
    for (std::size_t index = 0; index < count; ++index) {
        swd_initialize_button(StaticObject<SwdButton>(start + index * sizeof(SwdButton)));
    }
}

void InitializeFont(Address address) {
    auto& font = *StaticObject<SwdFont>(address);
    font.field_18 = font.field_20 = font.field_2c = 0;
    font.empty_text = '\0';
    font.source_text = font.current_text = swd_base + address + offsetof(SwdFont, empty_text);
    swd_font_initialize_owner(reinterpret_cast<std::uint8_t*>(&font));
    std::ranges::fill(font.field_60, 16u);
    swd_set_font_background(&font, 0xfffe);
    swd_set_font_screen_size(&font, 640, 480);
}

struct BattleRole {
    Address party_data;
    std::byte reserved_04[8];
    Address monster_data;
    std::byte reserved_10[4], base_stats[0xa8], reserved_bc[0x27c0];
    std::uint32_t field_287c;
    std::byte reserved_2880[0xac], status[0x10], reserved_293c[0x28];
    std::uint32_t field_2964, field_2968;
    std::byte reserved_296c[0x4c];
    std::uint16_t field_29b8[2];
    std::byte reserved_29bc[0x298];
    std::uint16_t field_2c54[3];
    std::byte reserved_2c5a[0x48];
    std::uint16_t field_2ca2;
    std::byte reserved_2ca4[0x76];
    std::uint16_t field_2d1a;
    std::byte reserved_2d1c[2];
    std::uint16_t field_2d1e;
    std::byte reserved_2d20[0x46], field_2d66[0x10];
    std::uint16_t field_2d76[4];
    std::byte reserved_2d7e[0x32];
    std::uint16_t field_2db0;
    std::byte reserved_2db2[8];
    std::uint8_t field_2dba;
    std::byte reserved_2dbb[0x41];
};
static_assert(sizeof(BattleRole) == 0x2dfc && offsetof(BattleRole, field_2d66) == 0x2d66 &&
              offsetof(BattleRole, field_29b8) == 0x29b8 &&
              offsetof(BattleRole, field_2dba) == 0x2dba);

struct BattlePartyMember {
    BattleRole role;
    std::byte reserved_2dfc[0x3f4];
    std::uint16_t field_31f0;
    std::byte reserved_31f2[0x14];
    std::uint16_t field_3206;
    std::byte reserved_3208[0x10];
};
static_assert(sizeof(BattlePartyMember) == 0x3218 && offsetof(BattlePartyMember, field_3206) == 0x3206);

void InitializeBattleRole(BattleRole& role) {
    std::ranges::fill(role.base_stats, std::byte{0});
    std::ranges::fill(role.status, std::byte{0});
    role.field_287c = 0;
    role.field_2964 = 15;
    role.field_2968 = 1;
    std::ranges::fill(role.field_29b8, 0x62b);
    std::ranges::fill(role.field_2c54, 0);
    role.field_2ca2 = 0xffff;
    role.field_2d1a = 4;
    role.field_2d1e = 0;
    std::ranges::fill(role.field_2d66, std::byte{0xff});
    role.field_2d76[0] = 0;
    role.field_2d76[1] = 2;
    role.field_2d76[2] = 24;
    role.field_2d76[3] = 0;
    role.field_2db0 = role.field_2dba = 0;
}

void InitializeBattleParticipants() {
    constexpr Address kParty = 0x1718dc;
    constexpr Address kMonsters = 0x13812c;
    for (std::size_t index = 0; index < 10; ++index) {
        auto& member = *StaticObject<BattlePartyMember>(kParty + index * sizeof(BattlePartyMember));
        InitializeBattleRole(member.role);
        member.field_31f0 = member.field_3206 = 0;
        member.role.party_data = swd_allocate_zeroed_buffer(60);
    }
    for (std::size_t index = 0; index < 20; ++index) {
        auto& monster = *StaticObject<BattleRole>(kMonsters + index * sizeof(BattleRole));
        InitializeBattleRole(monster);
        monster.monster_data = swd_allocate_zeroed_buffer(168);
    }
}

struct BattleField {
    Address effect;
    std::byte reserved_004[0x2714];
    std::byte field_2718[0x1ec];
    std::byte reserved_2904[0x11a0];
    struct Position { std::uint32_t x, y; } positions[32];
};
static_assert(offsetof(BattleField, positions) == 0x3aa4);

void InitializeBattleField(BattleField& field, Address effect) {
    std::ranges::fill(field.field_2718, std::byte{0});
    field.effect = effect;
    for (std::uint32_t index = 0; index < 32; ++index) {
        field.positions[index] = {index, index * 5 / 4};
    }
}

void InitializeEffect(SwdEffect& effect) {
    effect.fly_rows = effect.screen_rows = 0;
    swd_effect_fly_rows(&effect, 1280, 768);
    swd_effect_screen_rows(&effect, 640, 480);
    swd_effect_view(&effect, 0, 0, 640, 480);

    // Keep the original constants and the float rounding before conversion.
    for (int angle = 0; angle < 90; ++angle) {
        const auto slope = static_cast<float>(std::tan(double(angle) * 3.14 / 180.0));
        effect.x_deltas[0][angle] = -1000;
        effect.y_deltas[0][angle] = -static_cast<std::int32_t>(slope * 1000.0f);
        effect.x_deltas[2][angle] = 1000;
        effect.y_deltas[2][angle] = -effect.y_deltas[0][angle];
    }
    for (int angle = 1; angle < 90; ++angle) {
        effect.x_deltas[1][angle] = 1000;
        effect.x_deltas[3][angle - 1] = -1000;
        effect.y_deltas[1][angle] = effect.y_deltas[0][89 - angle];
        effect.y_deltas[3][angle] = -effect.y_deltas[1][angle];
    }
    effect.x_deltas[1][0] = effect.x_deltas[3][0] = 0;
    effect.x_deltas[2][0] = 100000;
    effect.y_deltas[1][0] = -100000;
    effect.y_deltas[3][0] = 100000;
}

struct Banner {
    std::uint32_t field_00[7];
    std::uint32_t field_1c, field_20, field_24, field_28[5];
    std::uint8_t field_3c;
};
static_assert(sizeof(Banner) == 0x40 && offsetof(Banner, field_3c) == 0x3c);

struct Display {
    Address configuration;
    std::uint32_t field_04, field_08, field_0c, field_10;
    Banner banner;
    std::byte reserved_54[8];
    std::uint8_t initialized, out_of_memory, frame_active, frame_pending;
    std::uint8_t field_60[4];
    std::byte reserved_64[4];
    SwdButton buttons[5];
    std::uint32_t field_1a8;
};
static_assert(offsetof(Display, buttons) == 0x68 && offsetof(Display, field_1a8) == 0x1a8);

void InitializeDisplay(Address offset) {
    auto& display = *StaticObject<Display>(offset);
    display.banner = {{}, 40, 300, 165, {}, 0};
    for (auto& button : display.buttons) {
        swd_initialize_button(&button);
    }
    display.frame_active = display.frame_pending = 0;
    display.configuration = swd_heap_zero_allocate(0x118, 1);
    if (!display.configuration) {
        SDL_Error(SDL_ENOMEM);
        display.out_of_memory = 1;
        return;
    }
    display.field_04 = display.field_08 = display.field_10 = display.field_1a8 = 0;
    display.initialized = 1;
    display.out_of_memory = 0;
    std::ranges::fill(display.field_60, 0);

    // Display initialization consumes the same configuration fields as the
    // generated option parser. The other fields start out zero from calloc.
    const Address config = display.configuration - swd_base;
    SetInitialValue(config + 0x04, std::uint32_t{16});
    SetInitialValue(config + 0x10, swd_base + 0xd8d1c);
    SetInitialValue(config + 0x18, std::uint32_t{20});
    const std::uint32_t window_bounds[] = {0x1fff0000, 0x1fff0000, 640, 480, 640, 480};
    SetInitialValue(config + 0x1c, window_bounds);
    SetInitialValue(config + 0x48, std::uint32_t{16});
    SetInitialValue(config + 0x4c, std::uint32_t{16});
    SetInitialValue(config + 0x58, std::uint32_t{1});
    const std::uint32_t pixel_format[] = {0x15151002, 0xf800, 0x7e0, 0x1f};
    SetInitialValue(config + 0x60, pixel_format);
    SetInitialValue(config + 0x88, std::uint32_t{22050});
    SetInitialValue(config + 0x8c, std::uint16_t{0x8010});
    SetInitialValue(config + 0x8e, std::uint8_t{2});
    SetInitialValue(config + 0x90, std::uint16_t{256});
    SetInitialValue(config + 0xc8, std::uint32_t{3});
    SetInitialValue(config + 0xcc, std::uint32_t{3});
    SetInitialValue(config + 0xd0, std::uint32_t{2});
    SetInitialValue(config + 0xdc, std::uint32_t{16});
    SetInitialValue(config + 0xe4, std::uint32_t{1});
    SetInitialValue(config + 0x104, std::uint32_t{1});
    SetInitialValue(config + 0x108, std::int32_t{-1});
    swd_font_initialize();

    for (const Address field : {0x1f4, 0x1f8, 0x1fc, 0x200, 0x204, 0x208, 0x22c, 0x230, 0x240,
                                0x244, 0x254, 0x258, 0x264, 0x268, 0x274, 0x278, 0x288, 0x28c,
                                0x298, 0x29c, 0x2d4, 0x2d8, 0x2dc, 0x2e0, 0x2e4, 0x2e8}) {
        SetInitialValue(offset + field, std::int32_t{-1});
    }
    for (const Address field : {0x1e0, 0x234, 0x248, 0x284, 0x2a0}) {
        SetInitialValue(offset + field, std::uint8_t{0});
    }
}

}  // namespace

void InitializeGameObjects() {
    // Preserve the original order for constructors that populate other global objects.
    InitializeEmptyTree(0xe6b98);
    InitializeEmptyTree(0xe6bb8);
    InitializeEmptyTree(0xe6bd0); // String database index
    for (const Address file : {0x1084f4, 0x108478, 0x1083fc, 0x108380,
                              0x108304, 0x108288, 0x10820c, 0x108190}) {
        swd_initialize_file(StaticObject<SwdFile>(file));
    }
    SetInitialValue(0x10810c, std::uint64_t{0}); // cDDRAW front and back surfaces
    InitializeMapScale(*StaticObject<MapScale>(0x111fd0));
    for (const Address font : {0x11373c, 0x1136cc, 0x11365c, 0x1135ec}) {
        InitializeFont(font);
    }
    InitializeMusicManager();
    InitializeSoundEffects(*StaticObject<SoundEffects>(0x113cbc));
    SetInitialValue(0x1143a8, std::uint32_t{10}); // Input repeat limit
    InitializeDisplay(0x114754);
    const std::uint8_t stopped_timer[10]{};
    SetInitialValue(0x129b74, stopped_timer);
    SetInitialValue(0x129b64, stopped_timer);
    swd_initialize_water(StaticObject<SwdWater>(0x12b168), 1, 1, 0, 0, 1, 1);

    InitializeBattleParticipants();
    InitializeButtons(0x137e68, 7);
    InitializeEffect(*StaticObject<SwdEffect>(0x132450));
    InitializeBattleField(*StaticObject<BattleField>(0x12de9c), swd_base + 0x132450);
    swd_initialize_file(StaticObject<SwdFile>(0x12dc08));
    InitializeButtons(0x12cae0, 4);
    InitializeButtons(0x12bf28, 5);

    InitializeButtons(0x191138, 2);
    InitializeButtons(0x19107c, 1);
    InitializeButtons(0x19103c, 1);
    InitializeEmptyTree(0x19161c); // Save slot index
    InitializeSaveChecksums();

    InitializeButtons(0x19406c, 2);
    SetInitialValue(0x194060, stopped_timer);
    swd_initialize_file(StaticObject<SwdFile>(0x194530));
    SetInitialValue(0x194a08 + 0x3c00, '/'); // FileIO path separator
    SetInitialValue(0x1945e4, std::uint32_t{0}); // apkxit stream
}

}  // namespace swd
