#include "swd_aot.h"

#include <algorithm>
#include <cmath>
#include <cstring>
#include <memory>
#include <stdexcept>
#include <utility>

#include <SDL_error.h>

#include "swd_files.h"
#include "swd_font.h"
#include "swd_game_objects.h"
#include "swd_map_scale.h"
#include "swd_runtime.h"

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

static_assert(sizeof(SwdWater) == 0x38 && offsetof(SwdWater, phase) == 0x1c);
static_assert(sizeof(SwdFont) == 0x70 && offsetof(SwdFont, faces) == 0x34 &&
              offsetof(SwdFont, row_positions) == 0x3c &&
              offsetof(SwdFont, background) == 0x48 && offsetof(SwdFont, shadow_flags) == 0x5c);
static_assert(sizeof(SwdEffect) == 0xb78 && offsetof(SwdEffect, fly_width) == 0xb48 &&
              offsetof(SwdEffect, bottom) == 0xb64);

extern "C" {
SwdWater* swd_head_water = nullptr;
SwdEffect* swd_main_effect = nullptr;
SwdBattleParticipants* swd_battle_participants = nullptr;
SwdParticle* swd_particle_pool = nullptr;
}

static_assert(offsetof(SwdParticle, previous) == 0x30 && offsetof(SwdParticle, next) == 0x38);
static_assert(offsetof(SwdParticleEffect, width) == 4 && offsetof(SwdParticleEffect, flags) == 0x28 &&
              offsetof(SwdParticleEffect, remaining) == 0x40 && offsetof(SwdParticleEffect, pixels) == 0x50);

extern "C" void swd_reset_particle_effect(SwdParticleEffect* effect) {
    swd_heap_release(effect->pixels);
    auto* first = effect->first;
    if (first) {
        first->previous = nullptr;
        auto* last = first;
        while (last->next) {
            last = last->next;
        }
        last->next = swd_particle_pool;
        if (swd_particle_pool) {
            swd_particle_pool->previous = last;
        }
        swd_particle_pool = first;
    }
    *effect = {};
}

extern "C" void swd_reset_role_particles(SwdBattleRole* role) {
    swd_reset_particle_effect(&role->particle);
    for (auto& effect : role->party_particles) {
        swd_reset_particle_effect(&effect);
    }
}

extern "C" void swd_release_particle_pool() {
    while (auto* head = swd_particle_pool) {
        swd_particle_pool = head->next;
        swd_heap_release(head);
    }
}

namespace {
template<class T>
T* AllocateObjectBuffer(std::size_t count) {
    return count <= INT32_MAX / sizeof(T)
        ? static_cast<T*>(swd_allocate_zeroed_buffer(static_cast<std::int32_t>(count * sizeof(T))))
        : nullptr;
}
}  // namespace

extern "C" void swd_initialize_file(SwdFile* file) {
    swd_store_stream(file->stream, nullptr);
    file->file_size = 0;
    std::ranges::fill(file->mapping, 0);
    std::ranges::fill(file->view, 0);
    std::ranges::fill(file->filename, 0);
    std::ranges::fill(file->mapped_length, 0);
    std::ranges::fill(file->reserved_2c, 0);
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
    water->phase = 0;
    water->depths = AllocateObjectBuffer<std::int32_t>(std::size_t{map_width} * map_height);
    water->pixels = AllocateObjectBuffer<std::uint16_t>(std::size_t{width} * height);
    water->next = nullptr;
}

extern "C" void swd_release_water(SwdWater* water) {
    swd_heap_release(water->depths);
    swd_heap_release(water->pixels);
    water->depths = nullptr;
    water->pixels = nullptr;
}

extern "C" void swd_f_00045fb8(rc_state* state) {
    auto* water = reinterpret_cast<SwdWater*>(swd::ToNativePointer(state->r[0]));
    swd_initialize_water(water, 640, 480, 0, 0, 640, 480);
    rc_return(state);
}

extern "C" void swd_f_0004605c(rc_state* state) {
    swd_release_water(reinterpret_cast<SwdWater*>(swd::ToNativePointer(state->r[0])));
    rc_return(state);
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
    swd_release_font_rows(font);
    font->row_positions = AllocateObjectBuffer<std::uint32_t>(height);
    if (!font->row_positions) {
        return 0;
    }
    font->screen_width = width;
    font->screen_rows = height;
    font->screen_bytes = width * height * 2;
    auto* rows = font->row_positions;
    for (std::uint32_t row = 0; row < height; ++row) {
        rows[row] = row * width;
    }
    swd_set_font_view(font, 0, 0, static_cast<std::int32_t>(width), static_cast<std::int32_t>(height));
    return 1;
}

extern "C" void swd_release_font_rows(SwdFont* font) {
    swd_heap_release(font->row_positions);
    font->row_positions = nullptr;
}

extern "C" void swd_release_font_pixels(SwdFont* font) {
    swd_heap_release(font->pixels);
    font->pixels = nullptr;
}

extern "C" void swd_f_000497ec(rc_state* state) {
    swd_release_font_rows(reinterpret_cast<SwdFont*>(swd::ToNativePointer(state->r[0])));
    rc_return(state);
}

namespace {
void SetEffectRows(std::uint32_t*& rows, std::uint32_t& width, std::uint32_t& height,
                   std::uint32_t new_width, std::uint32_t new_height) {
    swd_heap_release(rows);
    rows = AllocateObjectBuffer<std::uint32_t>(new_height);
    if (rows) {
        width = new_width;
        height = new_height;
        for (std::uint32_t row = 0; row < height; ++row) {
            rows[row] = row * width;
        }
    }
}
}  // namespace

extern "C" std::uint32_t* swd_effect_fly_rows(SwdEffect* effect, std::uint32_t width,
                                            std::uint32_t height) {
    SetEffectRows(effect->fly_rows, effect->fly_width, effect->fly_height, width, height);
    return effect->fly_rows;
}

extern "C" std::uint32_t* swd_effect_screen_rows(SwdEffect* effect, std::uint32_t width,
                                               std::uint32_t height) {
    SetEffectRows(effect->screen_rows, effect->screen_width, effect->screen_height, width, height);
    return effect->screen_rows;
}

extern "C" void swd_release_effect_pixels(SwdEffect* effect) {
    swd_heap_release(effect->fly_pixels);
    effect->fly_pixels = nullptr;
}

extern "C" void swd_release_effect_rows(SwdEffect* effect) {
    swd_heap_release(effect->screen_rows);
    swd_heap_release(effect->fly_rows);
    effect->screen_rows = effect->fly_rows = nullptr;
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
    font.pixels = nullptr;
    font.row_positions = nullptr;
    swd_font_initialize_owner(reinterpret_cast<std::uint8_t*>(&font));
    for (std::size_t index = 0; index < 3; ++index) {
        font.field_60[index] = 16;
    }
    swd_set_font_background(&font, 0xfffe);
    swd_set_font_screen_size(&font, 640, 480);
}

static_assert(sizeof(SwdGhost) == 0x148 && offsetof(SwdGhost, field_c8) == 0xc8 &&
              offsetof(SwdGhost, stats) == 0xf0 && offsetof(SwdGhost, health) == 0x104 &&
              offsetof(SwdGhost, kind) == 0x108 && offsetof(SwdGhost, magic_ids) == 0x118);
static_assert(sizeof(SwdBattleItemData) == 0xa8 && offsetof(SwdBattleItemData, attributes) == 0x24 &&
              offsetof(SwdBattleItemData, fields_50) == 0x50 && offsetof(SwdBattleItemData, reserved_a4) == 0xa4);
static_assert(sizeof(SwdManData) == 0x3c && offsetof(SwdBattlePartyData, active) == 0x48);
static_assert(sizeof(SwdRolePosition) == 4 && offsetof(SwdRolePosition, y) == 2);
static_assert(alignof(SwdBattleRole) == alignof(void*) &&
              offsetof(SwdBattleRole, party) == 0 && offsetof(SwdBattleRole, opponent_data) == 8 &&
              offsetof(SwdBattleRole, base_stats) == 0x14 &&
              offsetof(SwdBattleRole, position) == 0xeea &&
              offsetof(SwdBattleRole, alternate_position) == 0xf06 &&
              offsetof(SwdBattleRole, alternate_position_active) == 0x29d6 &&
              offsetof(SwdBattleRole, effect_head_data) == 0x2880 &&
              offsetof(SwdBattleRole, status) == 0x292c && offsetof(SwdBattleRole, field_29b8) == 0x29b8 &&
              offsetof(SwdBattleRole, field_2d66) == 0x2d66 && offsetof(SwdBattleRole, field_2dba) == 0x2dba &&
              offsetof(SwdBattleRole, command_item) == 0x2df8 &&
              offsetof(SwdBattleRole, field_31f0) == 0x31f0 && offsetof(SwdBattleRole, field_3206) == 0x3206 &&
              offsetof(SwdBattleRole, frames) == 0x3218);

static_assert(offsetof(SwdBattlePartyMember, role) == 0 && alignof(SwdBattlePartyMember) == alignof(void*));
static_assert(offsetof(SwdRoleSmoke, action) == 4 && offsetof(SwdRoleSmoke, frame_counter) == 0x9c &&
              offsetof(SwdRoleSmoke, x) == 0xa0 && offsetof(SwdRoleSmoke, y) == 0xa2 &&
              offsetof(SwdRoleSmoke, finished) == 0xa4 && offsetof(SwdRoleSmoke, next) == 0xa8);

void InitializeBattleRole(SwdBattleRole& role) {
    role.field_2964 = 15;
    role.field_2968 = 1;
    std::ranges::fill(role.field_29b8, 0x62b);
    role.field_2ca2 = 0xffff;
    role.field_2d1a = 4;
    std::ranges::fill(role.field_2d66, 0xff);
    role.field_2d76[1] = 2;
    role.field_2d76[2] = 24;
}

void DestroyBattleRole(SwdBattleRole& role) {
    for (auto* smoke = role.smoke; smoke;) {
        auto* next = smoke->next;
        swd_heap_release(smoke);
        smoke = next;
    }
    swd_heap_release(role.zoom.pixels);
    swd_reset_role_particles(&role);
    swd_heap_release(role.party);
    swd_heap_release(role.opponent_data);
}

void DestroyBattleParticipants(SwdBattleParticipants* participants) {
    if (!participants) {
        return;
    }
    for (auto& member : participants->party) {
        DestroyBattleRole(member.role);
    }
    for (auto& monster : participants->monsters) {
        DestroyBattleRole(monster);
    }
    swd_heap_release(participants);
}

void InitializeBattleParticipants() {
    auto* storage = static_cast<SwdBattleParticipants*>(swd_allocate_or_throw(sizeof(SwdBattleParticipants)));
    std::unique_ptr<SwdBattleParticipants, decltype(&DestroyBattleParticipants)> participants(
        std::construct_at(storage), DestroyBattleParticipants);
    for (auto& member : participants->party) {
        InitializeBattleRole(member.role);
        member.role.party = static_cast<SwdBattlePartyData*>(swd_allocate_zeroed_buffer(sizeof(SwdBattlePartyData)));
    }
    for (auto& monster : participants->monsters) {
        InitializeBattleRole(monster);
        monster.opponent_data = static_cast<SwdOpponentData*>(swd_allocate_zeroed_buffer(sizeof(SwdOpponentData)));
    }
    swd_battle_participants = participants.release();
}

static_assert(offsetof(SwdBattleField, positions) == 0x3aa4);

void InitializeBattleField(SwdBattleField& field, SwdEffect* effect) {
    std::memset(field.field_2718, 0, sizeof(field.field_2718));
    field.effect = effect;
    for (std::uint32_t index = 0; index < 32; ++index) {
        field.positions[index] = {index, index * 5 / 4};
    }
}

void InitializeEffect(SwdEffect& effect) {
    effect.fly_rows = effect.screen_rows = nullptr;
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
    display.configuration = swd::ToGameOffset(swd_heap_zero_allocate(0x118, 1));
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

void ReleaseBattleParticipants() {
    DestroyBattleParticipants(std::exchange(swd_battle_participants, nullptr));
    swd_release_particle_pool();
}

void InitializeGameObjects() {
    // Preserve the original order for constructors that populate other global objects.
    InitializeEmptyTree(0xe6b98);
    InitializeEmptyTree(0xe6bb8);
    for (const Address file : {0x1084f4, 0x108478, 0x1083fc, 0x108380,
                              0x108304, 0x108288, 0x10820c, 0x108190}) {
        swd_initialize_file(StaticObject<SwdFile>(file));
    }
    SetInitialValue(0x10810c, std::uint64_t{0}); // cDDRAW front and back surfaces
    swd_reset_map_scale();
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
    swd_head_water = static_cast<SwdWater*>(swd_allocate_or_throw(sizeof(SwdWater)));
    swd_initialize_water(swd_head_water, 1, 1, 0, 0, 1, 1);

    InitializeBattleParticipants();
    InitializeButtons(0x137e68, 7);
    swd_main_effect = static_cast<SwdEffect*>(swd_allocate_or_throw(sizeof(SwdEffect)));
    *swd_main_effect = {};
    InitializeEffect(*swd_main_effect);
    InitializeBattleField(*StaticObject<SwdBattleField>(0x12de9c), swd_main_effect);
    swd_initialize_file(StaticObject<SwdFile>(0x12dc08));
    InitializeButtons(0x12cae0, 4);
    InitializeButtons(0x12bf28, 5);

    InitializeButtons(0x191138, 2);
    InitializeButtons(0x19107c, 1);
    InitializeButtons(0x19103c, 1);
    InitializeSaveChecksums();

    InitializeButtons(0x19406c, 2);
    SetInitialValue(0x194060, stopped_timer);
    swd_initialize_file(StaticObject<SwdFile>(0x194530));
    SetInitialValue(0x194a08 + 0x3c00, '/'); // FileIO path separator
    SetInitialValue(0x1945e4, std::uint32_t{0}); // apkxit stream
}

}  // namespace swd
