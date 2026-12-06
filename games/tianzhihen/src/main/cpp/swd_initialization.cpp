#include "swd_aot.h"

#include <algorithm>
#include <cmath>
#include <cstring>
#include <memory>
#include <stdexcept>
#include <utility>

#include <SDL_error.h>

#include "rc_runtime.h"
#include "swd_animation_cache.h"
#include "swd_battle_damage.h"
#include "swd_display.h"
#include "swd_files.h"
#include "swd_font.h"
#include "swd_game_objects.h"
#include "swd_game_state.h"
#include "swd_input.h"
#include "swd_map_scale.h"
#include "swd_media.h"
#include "swd_roll_menu.h"
#include "swd_runtime.h"
#include "swd_scalar_globals.h"
#include "swd_surface.h"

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
static_assert(sizeof(SwdAttackEffect) == 0x2c && offsetof(SwdAttackEffect, effect_flags) == 0x4 &&
              offsetof(SwdAttackEffect, secondary_flags) == 0x8 && offsetof(SwdAttackEffect, effect_parameter) == 0xe &&
              offsetof(SwdAttackEffect, status_flags) == 0x1a && offsetof(SwdAttackEffect, effect_kind) == 0x1c &&
              offsetof(SwdAttackEffect, duration) == 0x2a);
static_assert(sizeof(SwdActData) == 0x98 && offsetof(SwdActData, draw_flags) == 0x18 &&
              offsetof(SwdActData, collision_width) == 0x2c && offsetof(SwdActData, collision_height) == 0x30 &&
              offsetof(SwdActData, previous_sequence_id) == 0x38 && offsetof(SwdActData, action_script_offset) == 0x54 &&
              offsetof(SwdActData, loop_state) == 0x40 && offsetof(SwdActData, pending_wave) == 0x58 &&
              offsetof(SwdActData, script_cursor) == 0x42 && offsetof(SwdActData, frame_file_id) == 0x4a &&
              offsetof(SwdActData, wave) == 0x90 && offsetof(SwdActData, ghost) == 0x92 &&
              offsetof(SwdActData, finished) == 0x95);
static_assert(sizeof(SwdKeyState) == 0x1c && sizeof(SwdInputDevice) == 0x3ac &&
              offsetof(SwdInputDevice, pointer_x) == 0x388 &&
              offsetof(SwdInputDevice, wheel_x) == 0x398 &&
              offsetof(SwdInputDevice, enabled) == 0x3a8);

static_assert(sizeof(SwdWater) == 0x38 && offsetof(SwdWater, phase) == 0x1c);
static_assert(sizeof(SwdFont) == 0x70 && offsetof(SwdFont, faces) == 0x34 &&
              offsetof(SwdFont, row_positions) == 0x3c &&
              offsetof(SwdFont, background) == 0x48 && offsetof(SwdFont, shadow_flags) == 0x5c);
static_assert(sizeof(SwdEffect) == 0xb78 && offsetof(SwdEffect, fly_width) == 0xb48 &&
              offsetof(SwdEffect, bottom) == 0xb64);
static_assert(sizeof(SwdManData2) == 0x60 && offsetof(SwdManData2, skill_progress) == 4 &&
              offsetof(SwdManData2, skill_requirement) == 8 && offsetof(SwdManData2, next_skill) == 0xc);

extern "C" {
SwdWater* swd_head_water = nullptr;
SwdEffect* swd_main_effect = nullptr;
SwdBattleField* swd_battle_field = nullptr;
SwdBattleFieldRecord swd_battle_field_record{};
SwdGhost* swd_current_ghost = nullptr;
SwdBattleParticipants* swd_battle_participants = nullptr;
SwdManData* swd_main_roles = nullptr;
SwdManData2 swd_role_battle_progress[SWD_MENU_MEMBER_CAPACITY]{};
SwdBattleActorPlacement swd_monster_placements[SWD_BATTLE_MONSTER_CAPACITY]{};
SwdOpponentData* swd_current_opponent = nullptr;
SwdBattleActorPlacement swd_party_placements[SWD_BATTLE_PARTY_CAPACITY]{};
SwdLevelStats swd_previous_level_stats{};
SwdLevelStats swd_current_level_stats{};
SwdLevelStats swd_target_level_stats{};
SwdBattleCountBar swd_battle_count_bars[SWD_BATTLE_PARTY_CAPACITY]{};
uint32_t swd_monster_spell_ids[SWD_BATTLE_MONSTER_CAPACITY]{};
uint32_t swd_party_command_queue[SWD_BATTLE_PARTY_CAPACITY]{};
uint32_t swd_deferred_party_command_queue[SWD_BATTLE_PARTY_CAPACITY]{};
uint32_t swd_party_commands[SWD_PARTY_COMMAND_COUNT]{};
SwdBattleCommandType swd_monster_command_types[SWD_BATTLE_MONSTER_CAPACITY]{};
SwdBattleCommandType swd_party_command_types[SWD_BATTLE_PARTY_CAPACITY]{};
SwdFloatingMessage* swd_floating_messages = nullptr;
SwdTextRecord* swd_text_record_head = nullptr;
SwdDebugText* swd_debug_text_head = nullptr;
SwdDialogueMessage* swd_dialogue_message_head = nullptr;
SwdDialogueMessage* swd_battle_dialogue_message = nullptr;
SwdSpark* swd_spark_head = nullptr;
SwdFunnelEmitter swd_funnel_emitters[SWD_FUNNEL_EMITTER_COUNT]{};
SwdPlayingAnimation* swd_map_playing_animations = nullptr;
SwdPlayingAnimation* swd_fullscreen_playing_animations = nullptr;
SwdRoleEffect* swd_role_effects = nullptr;
SwdRoleEffect* swd_battle_role_effect = nullptr;
SwdLinearEffect* swd_linear_effects = nullptr;
SwdBattleMenuBar swd_battle_menu_bar{};
SwdRollMenu swd_battle_roll_menu{};
SwdItemProperty* swd_live_stock_cursor = nullptr;
SwdItemProperty* swd_equipment_help_item = nullptr;
SwdItemProperty* swd_equipment_item_cursor = nullptr;
SwdBattleNumberRoll swd_battle_number_roll{2, 0, {{5, 0, 0, 0}, {5, 0, 0, 0}}};
uint32_t swd_battle_effect_hit[30]{};
uint16_t swd_extended_command_ids[SWD_EXTENDED_COMMAND_COUNT]{};
SwdBattleDrop swd_battle_drops[SWD_BATTLE_DROP_CAPACITY]{};
SwdBattleItemData* swd_keeper_item_data = nullptr;
SwdBattleItemData* swd_monster_item_data = nullptr;
SwdBattleItemData* swd_battle_selected_item = nullptr;
SwdOpponentData* swd_selected_opponent = nullptr;
SwdMonsterCatalogEntry* swd_monster_catalog = nullptr;
SwdFilePaths* swd_file_paths = nullptr;
SwdFile* swd_role_file = nullptr;
SwdFile* swd_lmf_file = nullptr;
SwdFile* swd_path_file = nullptr;
SwdFile* swd_talk_file = nullptr;
SwdFile* swd_pixel_mapping_file = nullptr;
SwdFile* swd_mechu_animation_file = nullptr;
SwdFile* swd_auxiliary_file = nullptr;
SwdParticle* swd_particle_pool = nullptr;
SwdFont* swd_large_font = nullptr;
SwdFont* swd_interface_font = nullptr;
SwdFont* swd_menu_font = nullptr;
SwdFont* swd_normal_font = nullptr;
SwdSoundEffects* swd_sound_effects = nullptr;
SwdDrawingDevice* swd_drawing_device = nullptr;
SwdInputDevice* swd_input_device = nullptr;
SwdMenuEntryRect swd_menu_entry_rect{};
SwdRoleMenuIcon swd_role_menu_icons[SWD_MENU_MEMBER_CAPACITY]{
    {0, 14, 52},
    {0, 14, 182},
    {0, 14, 312},
    {0, 14, 442},
};
uint32_t swd_selected_menu_role{};
SwdMenuMembers swd_menu_members{};
SwdWalkBounds swd_walk_viewport_bounds{};
SwdWalkBounds swd_walk_map_bounds{};
SwdScreenShake swd_screen_shake{};
SwdGigPosition swd_gig_position{};
SwdGigPosition swd_gig_destination{};
SwdGig* swd_gig = nullptr;
SwdActData* swd_gig_animation = nullptr;
SwdActData* swd_video_overlap = nullptr;
SwdMenuAnimations* swd_menu_animations = nullptr;
SwdOverlayAnimations* swd_overlay_animations = nullptr;
SwdBattleBackgroundObject* swd_battle_background_objects = nullptr;
SwdBattleAnimations* swd_battle_animations = nullptr;
SwdRiverAnimation swd_river_animation{};
SwdSceneObject* swd_scene_object = nullptr;
SwdTextBuffers* swd_text_buffers = nullptr;
}

extern "C" uint16_t swd_extended_command_id(uint32_t index) {
    if (index < SWD_EXTENDED_COMMAND_COUNT) {
        return swd_extended_command_ids[index];
    }
    // The menu's directional scan can look past the four command IDs.
    switch (index) {
        case 4: return swd_ExCommandCount;
        case 5: return swd_TrainTarget;
        case 6: return swd_Trainer;
        default: return 0;
    }
}

void swd_read_level_stats(SwdLevelStats* stats, const uint8_t* data, uint8_t level) {
    stats->max_hp = rc_ld16(data);
    stats->max_mp = rc_ld16(data + 2);
    stats->max_tp = rc_ld16(data + 4);
    for (std::size_t i = 0; i < std::size(stats->attributes); ++i) {
        stats->attributes[i] = rc_ld16(data + 6 + i * 2);
    }
    stats->experience = rc_ld32(data + 22);
    stats->level = level;
}

void swd_capture_role_level_stats(SwdLevelStats* stats, const SwdManData* role) {
    stats->max_hp = static_cast<uint16_t>(role->max_hp);
    stats->max_mp = static_cast<uint16_t>(role->max_mp);
    stats->max_tp = static_cast<uint16_t>(role->max_tp);
    std::ranges::copy(role->attributes, stats->attributes);
    stats->experience = role->next_level_experience;
    stats->level = role->level;
}

extern "C" SwdRolePosition swd_role_attack_position(const SwdBattleRole* role) {
    auto position = (role->attack_flags & 0x200u) ? role->spell_position : role->attack_position;
    if (role->mirror_attack_position && role->attack_position.x) {
        position.x = static_cast<int16_t>(role->frames.current->width - role->attack_position.x);
    }
    if (!role->use_actor_position && role->attack_kind == 4) {
        position = role->effect_position;
    }
    return position;
}

static_assert(offsetof(SwdParticle, previous) == 0x30 && offsetof(SwdParticle, next) == 0x38);
static_assert(offsetof(SwdParticleEffect, width) == 4 && offsetof(SwdParticleEffect, flags) == 0x28 &&
              offsetof(SwdParticleEffect, remaining) == 0x40 && offsetof(SwdParticleEffect, pixels) == 0x50);

extern "C" void swd_create_monster_catalog() {
    auto* catalog = new SwdMonsterCatalogEntry[SWD_MONSTER_CATALOG_SIZE];
    const SwdMonsterCatalogEntry missing{UINT32_MAX, UINT32_MAX, UINT32_MAX, UINT32_MAX};
    std::fill_n(catalog, SWD_MONSTER_CATALOG_SIZE, missing);
    delete[] swd_monster_catalog;
    swd_monster_catalog = catalog;
}

extern "C" void swd_release_monster_catalog() {
    delete[] swd_monster_catalog;
    swd_monster_catalog = nullptr;
}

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

extern "C" void swd_release_floating_messages() {
    while (auto* message = swd_floating_messages) {
        swd_floating_messages = message->next;
        swd_heap_release(message);
    }
}

extern "C" SwdTextRecord* swd_append_text_record(int32_t capacity) {
    auto** link = &swd_text_record_head;
    while (*link) {
        link = &(*link)->next;
    }
    auto* record = static_cast<SwdTextRecord*>(swd_allocate_zeroed_buffer(
        static_cast<int32_t>(sizeof(SwdTextRecord)) + capacity));
    record->text = reinterpret_cast<char*>(record + 1);
    *link = record;
    return record;
}

extern "C" SwdDialogueMessage* swd_create_dialogue_message() {
    return static_cast<SwdDialogueMessage*>(swd_allocate_zeroed_buffer(sizeof(SwdDialogueMessage)));
}

extern "C" void swd_append_dialogue_message(SwdDialogueMessage* message) {
    auto** link = &swd_dialogue_message_head;
    while (*link) {
        link = &(*link)->next;
    }
    message->next = nullptr;
    *link = message;
}

extern "C" void swd_release_dialogue_message(SwdDialogueMessage* message) {
    if (swd_battle_dialogue_message == message) {
        swd_battle_dialogue_message = nullptr;
    }
    swd_heap_release(message->text_storage);
    swd_heap_release(message->caption);
    swd_heap_release(message);
}

extern "C" void swd_clear_dialogue_messages() {
    while (auto* message = swd_dialogue_message_head) {
        swd_dialogue_message_head = message->next;
        swd_release_dialogue_message(message);
    }
}

extern "C" void swd_set_funnel_emitter(SwdFunnelEmitter* emitter, int16_t actor_id, int16_t x, int16_t y) {
    emitter->actor_id = actor_id;
    emitter->x = x;
    emitter->y = y;
    emitter->elapsed_frames = 0;
    emitter->spawn_flags = 0;
}

extern "C" void swd_clear_funnel_emitters() {
    for (auto& emitter : swd_funnel_emitters) {
        while (auto* particle = emitter.particles) {
            emitter.particles = particle->next;
            swd_heap_release(particle);
        }
        emitter = {};
    }
}

extern "C" void swd_clear_playing_animations() {
    for (auto** head : {&swd_map_playing_animations, &swd_fullscreen_playing_animations}) {
        while (auto* animation = *head) {
            *head = animation->next;
            swd_heap_release(animation);
        }
    }
}

extern "C" SwdRoleEffect* swd_find_role_effect(uint32_t file_id, uint32_t action_id) {
    for (auto* effect = swd_role_effects; effect; effect = effect->next) {
        if (effect->animation.file_id == file_id && effect->animation.action_id == action_id) {
            return effect;
        }
    }
    return nullptr;
}

extern "C" void swd_release_role_effect(SwdRoleEffect* effect) {
    if (swd_battle_role_effect == effect) {
        swd_battle_role_effect = nullptr;
    }
    swd_heap_release(effect);
}

extern "C" void swd_clear_role_effects() {
    while (auto* effect = swd_role_effects) {
        swd_role_effects = effect->next;
        swd_release_role_effect(effect);
    }
}

extern "C" void swd_clear_linear_effects() {
    while (auto* effect = swd_linear_effects) {
        swd_linear_effects = effect->next;
        swd_heap_release(effect);
    }
}

extern "C" void swd_release_battle_background_object(SwdBattleBackgroundObject* object) {
    for (auto& frame : object->frames) {
        if (frame.pixels) {
            swd_heap_release(frame.pixels);
            frame.pixels = nullptr;
        }
    }
    object->animation = {};
    object->wave = 0;
    object->file_id = 0;
}

namespace {
template<class T>
T* AllocateObjectBuffer(std::size_t count) {
    return count <= INT32_MAX / sizeof(T)
        ? static_cast<T*>(swd_allocate_zeroed_buffer(static_cast<std::int32_t>(count * sizeof(T))))
        : nullptr;
}
}  // namespace

extern "C" void swd_load_role_template(SwdManData* role, const uint8_t* record) {
    role->experience = rc_ld32(record);
    role->max_hp = static_cast<int16_t>(rc_ld16(record + 4));
    role->max_mp = static_cast<int16_t>(rc_ld16(record + 6));
    role->max_tp = static_cast<int16_t>(rc_ld16(record + 8));
    role->hp = static_cast<int16_t>(rc_ld16(record + 0xa));
    role->mp = static_cast<int16_t>(rc_ld16(record + 0xc));
    role->tp = static_cast<int16_t>(rc_ld16(record + 0xe));
    for (std::size_t index = 0; index < std::size(role->attributes); ++index) {
        role->attributes[index] = static_cast<uint16_t>(rc_ld16(record + 0x10 + 2 * index));
    }
    role->template_value = static_cast<uint16_t>(rc_ld16(record + 0x20));
    role->next_level_experience = rc_ld16(record + 0x22);
    role->status = static_cast<int16_t>(rc_ld16(record + 0x24));
    role->battle_base_attributes[0] = static_cast<uint16_t>(rc_ld16(record + 0x26));
    role->battle_base_attributes[1] = static_cast<uint16_t>(rc_ld16(record + 0x28));
    role->level = record[0x2a];
    std::memcpy(role->saved_attribute_bytes, record + 0x2b, sizeof(role->saved_attribute_bytes) - 1);
    role->saved_attribute_bytes[sizeof(role->saved_attribute_bytes) - 1] = record[0x33];
    role->primary_attribute = static_cast<int8_t>(record[0x33]);
}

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

extern "C" void swd_initialize_roll_menu(SwdRollMenu* menu, SDL_Rect bounds, std::uint32_t row_height,
                                         std::uint32_t visible_rows) {
    static_assert(sizeof(SwdRollMenu) == 0x48 && offsetof(SwdRollMenu, bounds) == 0x38);
    const auto previous_focus_y = menu->previous_focus_y;
    *menu = {};
    menu->press_x = menu->previous_drag_y = UINT32_MAX;
    menu->previous_focus_y = previous_focus_y;
    menu->focused_item = menu->focused_row = UINT32_MAX;
    menu->visible_rows = menu->window_rows = visible_rows;
    menu->row_height = row_height;
    menu->bounds = bounds;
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
    auto* bytes = Mapped(swd_base + offset, sizeof(T));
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

static_assert(offsetof(SwdSoundEffects, bank_state) == 0x96 &&
              offsetof(SwdSoundEffects, update_locked) == 0x6a4);

void InitializeFont(SwdFont& font) {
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
static_assert(sizeof(SwdManData) == 0x3c && offsetof(SwdManData, hp) == 4 &&
              offsetof(SwdManData, max_hp) == 0xa && offsetof(SwdManData, attributes) == 0x10 &&
              offsetof(SwdManData, next_level_experience) == 0x20 && offsetof(SwdManData, status) == 0x24 &&
              offsetof(SwdManData, battle_base_attributes) == 0x26 && offsetof(SwdManData, level) == 0x2c &&
              offsetof(SwdManData, primary_attribute) == 0x37 && offsetof(SwdBattlePartyData, active) == 0x48);
static_assert(sizeof(SwdRolePosition) == 4 && offsetof(SwdRolePosition, y) == 2);
static_assert(offsetof(SwdBattleRole, attack_position) == 0x32e &&
              offsetof(SwdBattleRole, effect_position) == 0x3c6 &&
              offsetof(SwdBattleRole, spell_position) == 0xb7e &&
              offsetof(SwdBattleRole, attack_kind) == 0x2d7c &&
              offsetof(SwdBattleRole, attack_flags) == 0x2da4 &&
              offsetof(SwdBattleRole, use_actor_position) == 0x2dd2 &&
              offsetof(SwdBattleRole, mirror_attack_position) == 0x2dee);
static_assert(sizeof(SwdBattleActorPlacement) == 0x1c &&
              offsetof(SwdBattleActorPlacement, position) == 0x16);
static_assert(alignof(SwdBattleRole) == alignof(void*) &&
              offsetof(SwdBattleRole, party) == 0 && offsetof(SwdBattleRole, opponent_data) == 8 &&
              offsetof(SwdBattleRole, base_stats) == 0x14 &&
              offsetof(SwdBattleRole, placement) == 0xed4 &&
              offsetof(SwdBattleRole, alternate_placement) == 0xef0 &&
              offsetof(SwdBattleRole, command_status) == 0x29cc &&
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

static_assert(sizeof(SwdBattleFieldIndex) == 0x2714 &&
              offsetof(SwdBattleFieldIndex, group_counts) == 0x1f44);
static_assert(sizeof(SwdBattleFieldRecord) == 0x1ec &&
              offsetof(SwdBattleFieldRecord, background_object_count) == 0x24 &&
              offsetof(SwdBattleFieldRecord, background_object_files) == 0x28 &&
              offsetof(SwdBattleFieldRecord, background_object_x) == 0x58 &&
              offsetof(SwdBattleFieldRecord, background_object_y) == 0x78 &&
              offsetof(SwdBattleFieldRecord, monster_count) == 0x98 &&
              offsetof(SwdBattleFieldRecord, monster_initial_actions) == 0x9c &&
              offsetof(SwdBattleFieldRecord, monster_hidden) == 0xfc &&
              offsetof(SwdBattleFieldRecord, monster_x) == 0x12c &&
              offsetof(SwdBattleFieldRecord, monster_y) == 0x18c);

void InitializeBattleField(SwdBattleField& field, SwdEffect* effect) {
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

void InitializeDisplay() {
    constexpr Address kDefaultWindowTitle = 0xd8d1c;
    swd_display_window_title = reinterpret_cast<const char*>(swd::ToNativePointer(swd_base + kDefaultWindowTitle));
    swd_frame_pending = 0;
    swd_display_ready = 1;
    swd_font_initialize();

    swd_reset_display_controls();
}

}  // namespace

void ReleaseBattleParticipants() {
    DestroyBattleParticipants(std::exchange(swd_battle_participants, nullptr));
    swd_heap_release(std::exchange(swd_main_roles, nullptr));
    swd_release_particle_pool();
}

void InitializeGameObjects() {
    // Preserve the original order for constructors that populate other global objects.
    InitializeEmptyTree(0xe6b98);
    InitializeEmptyTree(0xe6bb8);
    swd_menu_animations = AllocateObjectBuffer<SwdMenuAnimations>(1);
    swd_overlay_animations = AllocateObjectBuffer<SwdOverlayAnimations>(1);
    swd_battle_background_objects = AllocateObjectBuffer<SwdBattleBackgroundObject>(SWD_BATTLE_BACKGROUND_OBJECT_COUNT);
    swd_battle_animations = AllocateObjectBuffer<SwdBattleAnimations>(1);
    swd_text_buffers = AllocateObjectBuffer<SwdTextBuffers>(1);
    for (auto** file : {&swd_role_file, &swd_lmf_file, &swd_path_file, &swd_talk_file,
                        &swd_pixel_mapping_file, &swd_mechu_animation_file}) {
        *file = static_cast<SwdFile*>(swd_allocate_zeroed_buffer(sizeof(SwdFile)));
        swd_initialize_file(*file);
    }
    swd_drawing_device = static_cast<SwdDrawingDevice*>(swd_allocate_zeroed_buffer(sizeof(SwdDrawingDevice)));
    swd_reset_map_scale();
    for (auto** font : {&swd_large_font, &swd_interface_font, &swd_menu_font, &swd_normal_font}) {
        *font = static_cast<SwdFont*>(swd_allocate_zeroed_buffer(sizeof(SwdFont)));
        InitializeFont(**font);
    }
    swd_font_text_buffer = static_cast<char*>(swd_allocate_zeroed_buffer(SWD_FONT_TEXT_BUFFER_CAPACITY));
    InitializeMusicManager();
    swd_sound_effects = static_cast<SwdSoundEffects*>(swd_allocate_zeroed_buffer(sizeof(SwdSoundEffects)));
    swd_initialize_file(&swd_sound_effects->bank);
    swd_input_device = static_cast<SwdInputDevice*>(swd_allocate_zeroed_buffer(sizeof(SwdInputDevice)));
    swd_input_device->repeat_limit = 10;
    InitializeDisplay();
    const std::uint8_t stopped_timer[10]{};
    SetInitialValue(0x129b64, stopped_timer);
    swd_head_water = static_cast<SwdWater*>(swd_allocate_or_throw(sizeof(SwdWater)));
    swd_initialize_water(swd_head_water, 1, 1, 0, 0, 1, 1);

    swd_main_roles = AllocateObjectBuffer<SwdManData>(SWD_MENU_MEMBER_CAPACITY);
    InitializeBattleParticipants();
    swd_current_ghost = static_cast<SwdGhost*>(swd_allocate_or_throw(sizeof(SwdGhost)));
    *swd_current_ghost = {};
    swd_keeper_item_data = static_cast<SwdBattleItemData*>(swd_allocate_zeroed_buffer(sizeof(SwdBattleItemData)));
    swd_monster_item_data = static_cast<SwdBattleItemData*>(swd_allocate_or_throw(sizeof(SwdBattleItemData)));
    *swd_monster_item_data = {};
    swd_battle_selected_item = static_cast<SwdBattleItemData*>(swd_allocate_or_throw(sizeof(SwdBattleItemData)));
    *swd_battle_selected_item = {};
    swd_tsw_frame_scratch = static_cast<SwdAnimationFrame*>(swd_allocate_zeroed_buffer(sizeof(SwdAnimationFrame)));
    swd_tsw_palette = static_cast<std::uint16_t*>(swd_allocate_zeroed_buffer(SWD_TSW_PALETTE_COLORS * sizeof(std::uint16_t)));
    swd_main_effect = static_cast<SwdEffect*>(swd_allocate_or_throw(sizeof(SwdEffect)));
    *swd_main_effect = {};
    InitializeEffect(*swd_main_effect);
    swd_battle_field = static_cast<SwdBattleField*>(swd_allocate_or_throw(sizeof(SwdBattleField)));
    *swd_battle_field = {};
    InitializeBattleField(*swd_battle_field, swd_main_effect);
    swd_auxiliary_file = static_cast<SwdFile*>(swd_allocate_or_throw(sizeof(SwdFile)));
    *swd_auxiliary_file = {};
    swd_initialize_file(swd_auxiliary_file);
    InitializeSaveChecksums();

    SetInitialValue(0x194060, stopped_timer);
    swd_file_paths = static_cast<SwdFilePaths*>(swd_allocate_zeroed_buffer(sizeof(SwdFilePaths)));
    swd_file_paths->separator = '/';
}

}  // namespace swd
