#pragma once

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct SwdFile SwdFile;
typedef struct SwdButton SwdButton;
typedef struct SwdFontFaces SwdFontFaces;
typedef struct SwdAnimationFrame SwdAnimationFrame;
typedef struct SwdItemProperty SwdItemProperty;
typedef struct SwdMenuEntryRect {
    uint32_t width, height;
    uint32_t horizontal_offset;
    uint32_t idle_frames;
} SwdMenuEntryRect;
extern SwdMenuEntryRect swd_menu_entry_rect;

enum { SWD_MENU_MEMBER_CAPACITY = 4 };

typedef struct {
    uint16_t role_id;
    uint16_t x, y;
} SwdRoleMenuIcon;

extern SwdRoleMenuIcon swd_role_menu_icons[SWD_MENU_MEMBER_CAPACITY];
extern uint32_t swd_selected_menu_role;
typedef struct {
    int32_t ids[SWD_MENU_MEMBER_CAPACITY];
    uint32_t count;
} SwdMenuMembers;
extern SwdMenuMembers swd_menu_members;

typedef struct SwdWalkBounds {
    uint8_t left, right, top, bottom;
} SwdWalkBounds;

extern SwdWalkBounds swd_walk_viewport_bounds;
extern SwdWalkBounds swd_walk_map_bounds;

enum { SWD_SCREEN_SHAKE_OFFSET_COUNT = 64, SWD_SCREEN_SHAKE_END = -12337 };
typedef struct SwdScreenShake {
    int16_t offsets[SWD_SCREEN_SHAKE_OFFSET_COUNT];
    uint32_t interval, ticks_remaining;
    uint32_t viewport_x, viewport_y;
} SwdScreenShake;
extern SwdScreenShake swd_screen_shake;

static inline int16_t swd_screen_shake_offset(uint32_t index) {
    return index < SWD_SCREEN_SHAKE_OFFSET_COUNT ? swd_screen_shake.offsets[index] : SWD_SCREEN_SHAKE_END;
}

typedef struct SwdManData {
    uint32_t experience;
    int16_t hp, mp, tp;
    int16_t max_hp, max_mp, max_tp;
    uint16_t attributes[8];
    uint32_t next_level_experience;
    int16_t status;
    uint16_t battle_base_attributes[2];
    uint16_t template_value;
    uint8_t level;
    uint8_t saved_attribute_bytes[0x37 - 0x2d];
    int8_t primary_attribute;
    uint8_t reserved_tail[4];
} SwdManData;

extern SwdManData* swd_main_roles;
void swd_load_role_template(SwdManData* role, const uint8_t* record);
typedef struct SwdManData2 {
    uint32_t limit;
    uint32_t skill_progress;
    uint32_t skill_requirement;
    uint32_t next_skill;
    uint8_t reserved_save_bytes[0x50];
} SwdManData2;

extern SwdManData2 swd_role_battle_progress[SWD_MENU_MEMBER_CAPACITY];

typedef struct SwdLevelStats {
    uint16_t max_hp, max_mp, max_tp;
    uint16_t attributes[8];
    uint32_t experience;
    uint8_t level;
} SwdLevelStats;

void swd_capture_role_level_stats(SwdLevelStats* stats, const SwdManData* role);

typedef struct SwdLevelLoadOutputs {
    SwdLevelStats* stats;
    uint8_t* learned_skill;
} SwdLevelLoadOutputs;

extern SwdLevelStats swd_previous_level_stats;
extern SwdLevelStats swd_current_level_stats;
extern SwdLevelStats swd_target_level_stats;
void swd_read_level_stats(SwdLevelStats* stats, const uint8_t* attributes, uint8_t level);

// cGHOST saves these numeric fields directly as a 0x148-byte record.
typedef struct SwdGhost {
    uint8_t state_00[0x10];
    uint32_t initial_health;
    uint8_t state_14[0xa8];
    uint32_t field_bc, field_c0, field_c4;
    uint32_t field_c8;
    uint8_t state_cc[0x24];
    uint32_t stats[5];
    uint32_t health;
    uint16_t kind, field_10a;
    uint32_t field_10c;
    uint32_t field_110, field_114;
    uint32_t magic_ids[7];
    uint8_t state_134[0x14];
} SwdGhost;

extern SwdGhost* swd_current_ghost;

typedef struct SwdBattleItemData {
    char name[0x24];
    uint16_t attributes[0x16];
    uint8_t fields_50[0x54];
    uint8_t reserved_a4[4];
} SwdBattleItemData;

enum {
    SWD_ITEM_KEEPER_RATE = 15,
    SWD_ITEM_MAX_EXPERIENCE = 16,
};
extern SwdBattleItemData* swd_keeper_item_data;

typedef SwdBattleItemData SwdOpponentData;
extern SwdOpponentData* swd_current_opponent;
extern SwdOpponentData* swd_selected_opponent;

typedef struct SwdSaveSlot {
    int32_t index;
    int16_t party_preview[4][4];
    uint32_t field_24, field_28, field_2c, field_30;
    uint16_t status;
    uint8_t reserved_36[0x298 - 0x36];
    uint16_t* thumbnail_pixels;
    char* timestamp_text;
    char* location_text;
    uint8_t* progress_data;
    char* play_time_text;
} SwdSaveSlot;

struct rc_state;
void swd_read_battle_item_data(struct rc_state* state);

typedef struct SwdBattlePartyData {
    SwdManData copy;
    uint8_t copy_padding[0xc]; // Preserve the original copy allocation's trailing bytes.
    SwdManData* active; // The copy or the current player record.
    SwdManData2* man_data2;
    SwdGhost* ghost;
} SwdBattlePartyData;

typedef struct SwdRolePosition {
    int16_t x, y;
} SwdRolePosition;

typedef struct SwdBattleActorPlacement {
    uint8_t reserved[20];
    uint16_t resource_id;
    SwdRolePosition position;
    uint8_t use_actor_position;
    uint8_t reserved_tail;
} SwdBattleActorPlacement;

typedef struct SwdRoleSmoke {
    uint8_t reserved_00[4];
    uint8_t action[0x98];
    int32_t frame_counter;
    int16_t x, y;
    int8_t finished;
    struct SwdRoleSmoke* next;
} SwdRoleSmoke;

typedef struct SwdRoleFrames {
    SwdAnimationFrame* current;
    SwdAnimationFrame* effect;
    SwdAnimationFrame* shadow;
    SwdAnimationFrame* body_effect;
    SwdAnimationFrame* weapon;
    SwdAnimationFrame* dodge;
} SwdRoleFrames;

typedef struct SwdRoleZoom {
    uint16_t* pixels;
    uint16_t width, height;
    int32_t pivot_x, pivot_y;
    int32_t x, y;
    uint32_t reserved[2];
    int32_t scale_x, scale_y;
    uint16_t flags, reserved_flags;
    uint32_t alpha_red, alpha_green, alpha_blue;
    int32_t angle;
} SwdRoleZoom;

typedef struct SwdParticle {
    uint16_t colors[4];
    int32_t steps_per_frame, remaining_steps;
    int32_t start_x, start_y, target_x, target_y, x, y;
    uint8_t reserved_28[8];
    struct SwdParticle* previous;
    struct SwdParticle* next;
} SwdParticle;

typedef struct SwdParticleEffect {
    uint8_t reserved_00[4];
    uint16_t width, height;
    int32_t x, y;
    int32_t target_x, target_width, target_y, target_height;
    uint16_t field_20, field_22, field_24, field_26, flags, reserved_2a;
    uint32_t field_2c[3], initialized, pixel_count, remaining, field_44, field_48, field_4c;
    uint16_t* pixels;
    SwdParticle* first;
    SwdParticle* last;
} SwdParticleEffect;

enum {
    SWD_BATTLE_PARTY_CAPACITY = 10,
    SWD_BATTLE_MONSTER_CAPACITY = 20,
    SWD_PARTY_COMMAND_COUNT = 4,
};

extern SwdParticle* swd_particle_pool;
void swd_reset_particle_effect(SwdParticleEffect* effect);
void swd_release_particle_pool(void);

typedef struct SwdBattleRole {
    SwdBattlePartyData* party;
    SwdOpponentData* opponent_data; // Monster, keeper or NPC combat data.
    uint8_t reserved_10[4];
    SwdBattleItemData base_stats;
    uint8_t reserved_bc[0x32e - 0xbc];
    SwdRolePosition attack_position;
    uint8_t reserved_332[0x3c6 - 0x332];
    SwdRolePosition effect_position;
    uint8_t reserved_3ca[0xb7e - 0x3ca];
    SwdRolePosition spell_position;
    uint8_t reserved_b82[0xed4 - 0xb82];
    SwdBattleActorPlacement placement;
    SwdBattleActorPlacement alternate_placement;
    uint8_t reserved_f0c[0x1970];
    uint32_t field_287c;
    uint8_t effect_head_data[0xac], status[0x10], reserved_293c[0x28];
    uint32_t field_2964, field_2968;
    uint8_t reserved_296c[0x4c];
    uint16_t field_29b8[2];
    uint8_t reserved_29bc[0x10];
    uint16_t command_status;
    uint8_t reserved_29ce[0x8];
    uint16_t alternate_position_active;
    uint8_t reserved_29d8[0x27c];
    uint16_t field_2c54[3];
    uint8_t reserved_2c5a[0x48];
    uint16_t field_2ca2;
    uint8_t reserved_2ca4[0x76];
    uint16_t field_2d1a;
    uint8_t reserved_2d1c[2];
    uint16_t field_2d1e;
    uint8_t reserved_2d20[0x46], field_2d66[0x10];
    uint16_t field_2d76[3], attack_kind;
    uint8_t reserved_2d7e[0x2da4 - 0x2d7e];
    uint16_t attack_flags;
    uint8_t reserved_2da6[0x2db0 - 0x2da6];
    uint16_t field_2db0;
    uint8_t reserved_2db2[8];
    uint8_t field_2dba;
    // The battle code also addresses the party-specific numeric fields by
    // offset from ROLE. Keep that range before the native references.
    uint8_t reserved_2dbb[0x2dd2 - 0x2dbb];
    uint8_t use_actor_position;
    uint8_t reserved_2dd3[0x2dee - 0x2dd3];
    uint8_t mirror_attack_position;
    uint8_t reserved_2def[0x2df8 - 0x2def];
    SwdBattleItemData command_item;
    uint8_t reserved_2ea0[0x31f0 - 0x2ea0];
    uint16_t field_31f0;
    uint8_t reserved_31f2[0x14];
    uint16_t field_3206;
    uint8_t reserved_3208[0x10];
    SwdRoleFrames frames;
    const char* name;
    SwdRoleSmoke* smoke;
    SwdRoleZoom zoom;
    SwdParticleEffect particle;
    SwdParticleEffect party_particles[SWD_BATTLE_PARTY_CAPACITY];
} SwdBattleRole;

SwdRolePosition swd_role_attack_position(const SwdBattleRole* role);

typedef struct SwdBattleInventory {
    SwdItemProperty* magic_cursor;
    SwdItemProperty* magic_head;
    SwdItemProperty* item_cursor;
    SwdItemProperty* selected_item;
    uint8_t item_cursor_before_first;
} SwdBattleInventory;

extern SwdItemProperty* swd_live_stock_cursor;
extern SwdItemProperty* swd_equipment_help_item;
extern SwdItemProperty* swd_equipment_item_cursor;

typedef struct SwdBattlePartyMember {
    SwdBattleRole role;
    SwdBattleInventory inventory;
} SwdBattlePartyMember;

typedef struct SwdBattleParticipants {
    SwdBattlePartyMember party[SWD_BATTLE_PARTY_CAPACITY];
    SwdBattleRole monsters[SWD_BATTLE_MONSTER_CAPACITY];
    char empty_item_name[1];
} SwdBattleParticipants;

typedef struct SwdBattleCountAnimation {
    uint32_t previous_value, displayed_delta, step;
    uint32_t target_position, displayed_position;
} SwdBattleCountAnimation;

typedef struct SwdBattleCountBar {
    uint32_t scale_x, scale_y, alpha;
    uint8_t visibility;
    uint32_t flash_frame;
    SwdBattleCountAnimation hp, mp, tp;
    uint32_t limit_target_position, limit_displayed_position;
} SwdBattleCountBar;

extern SwdBattleParticipants* swd_battle_participants;
extern SwdBattleActorPlacement swd_monster_placements[SWD_BATTLE_MONSTER_CAPACITY];
extern SwdBattleActorPlacement swd_party_placements[SWD_BATTLE_PARTY_CAPACITY];
extern SwdBattleCountBar swd_battle_count_bars[SWD_BATTLE_PARTY_CAPACITY];
extern uint32_t swd_monster_spell_ids[SWD_BATTLE_MONSTER_CAPACITY];
extern uint32_t swd_party_command_queue[SWD_BATTLE_PARTY_CAPACITY];
extern uint32_t swd_deferred_party_command_queue[SWD_BATTLE_PARTY_CAPACITY];
extern uint32_t swd_party_commands[SWD_PARTY_COMMAND_COUNT];

typedef struct {
    uint8_t kind;
    uint8_t all_targets;
    uint8_t recall;
    uint8_t uses_scroll;
    uint32_t target_count;
} SwdBattleCommandType;

extern SwdBattleCommandType swd_monster_command_types[SWD_BATTLE_MONSTER_CAPACITY];
extern SwdBattleCommandType swd_party_command_types[SWD_BATTLE_PARTY_CAPACITY];

enum {
    SWD_BATTLE_COMMAND_CAPACITY = SWD_BATTLE_PARTY_CAPACITY + SWD_BATTLE_MONSTER_CAPACITY,
    SWD_ROLE_COMMAND_STOPPED = 1u << 6,
};

typedef struct SwdBattleCommand {
    uint32_t actor_id;
    uint32_t target_count;
    uint16_t actor_category;
    int16_t scroll_parameter;
    uint8_t party_kind;
    uint8_t monster_kind;
    uint8_t all_targets;
    uint8_t recall;
} SwdBattleCommand;

extern SwdBattleCommand swd_active_battle_command;
extern SwdBattleCommand swd_battle_commands[SWD_BATTLE_COMMAND_CAPACITY];
extern SwdBattleCommand swd_deferred_battle_commands[SWD_BATTLE_COMMAND_CAPACITY];

void swd_send_battle_command(uint32_t type, uint32_t actor);
void swd_insert_battle_command(uint32_t category, uint32_t actor, int32_t position);
void swd_delete_battle_command(uint32_t actor);
void swd_take_battle_command(SwdBattleCommand* output);
uint32_t swd_has_battle_command(void);
void swd_defer_battle_command(uint32_t party_index);
void swd_restore_battle_commands(uint32_t party_index);

typedef struct SwdFloatingMessage {
    struct SwdFloatingMessage* next;
    const char* text;
    uint32_t x, y;
    uint32_t text_length;
    uint32_t draw_x, draw_y;
    uint32_t flags;
    uint16_t frames_left;
    uint16_t has_color_codes;
} SwdFloatingMessage;

extern SwdFloatingMessage* swd_floating_messages;
void swd_release_floating_messages(void);

typedef struct SwdTextRecord {
    struct SwdTextRecord* next;
    char* text;
} SwdTextRecord;

extern SwdTextRecord* swd_text_record_head;
SwdTextRecord* swd_append_text_record(int32_t capacity);

typedef struct SwdDebugText {
    struct SwdDebugText* next;
    uint32_t frames_left;
    char text[128];
} SwdDebugText;

extern SwdDebugText* swd_debug_text_head;

typedef struct {
    uint32_t max_count, current_count;
    uint32_t step, position;
    uint32_t upper_start, upper_end, lower_start, lower_end;
} SwdBattleMenuBar;

extern SwdBattleMenuBar swd_battle_menu_bar;
void swd_reset_role_particles(SwdBattleRole* role);

enum { SWD_BATTLE_NUMBER_DIGITS = 4 };

typedef struct {
    uint8_t max_value, delay, rolling_value, value;
} SwdBattleNumberDigit;

typedef struct {
    uint32_t digit_count;
    uint8_t stopped_digits;
    SwdBattleNumberDigit digits[SWD_BATTLE_NUMBER_DIGITS];
} SwdBattleNumberRoll;

extern SwdBattleNumberRoll swd_battle_number_roll;
extern uint32_t swd_battle_effect_hit[30];

enum { SWD_BATTLE_DROP_CAPACITY = 10 };

typedef struct {
    uint16_t item_id;
    uint16_t quantity;
    const char* name;
} SwdBattleDrop;

extern SwdBattleDrop swd_battle_drops[SWD_BATTLE_DROP_CAPACITY];

enum { SWD_MONSTER_CATALOG_SIZE = 3400 };

typedef struct {
    uint32_t race, level, type, area;
} SwdMonsterCatalogEntry;

extern SwdMonsterCatalogEntry* swd_monster_catalog;
void swd_create_monster_catalog(void);
void swd_release_monster_catalog(void);

typedef struct SwdGigPosition {
    float x, y;
} SwdGigPosition;

// The animation interpreter reads this record alongside sprites and effects.
typedef struct SwdActData {
    uint32_t file_id, previous_file_id, action_id, previous_action_id;
    int32_t offset_x, offset_y;
    uint32_t draw_flags;
    uint32_t saved_file_id, saved_action_id;
    uint8_t state_24[0x2c - 0x24];
    uint32_t collision_width, collision_height;
    uint32_t sequence_id, previous_sequence_id;
    uint32_t saved_sequence_id;
    uint16_t loop_state;
    uint16_t script_cursor, frame_delay, default_frame_delay;
    uint16_t frame_delay_override;
    uint16_t frame_file_id, frame_id;
    uint8_t state_4e[0x54 - 0x4e];
    uint32_t action_script_offset;
    uint16_t pending_wave;
    uint8_t state_5a[0x90 - 0x5a];
    uint8_t wave, state_91;
    uint8_t ghost;
    uint8_t state_93[2], finished, hold_frame, state_97;
} SwdActData;

static inline void swd_reset_animation_high_part(SwdActData* animation) {
    animation->saved_file_id = UINT32_MAX;
    animation->saved_action_id = UINT32_MAX;
    animation->saved_sequence_id = UINT32_MAX;
    animation->frame_delay_override = 0;
    animation->default_frame_delay = 0;
    animation->frame_delay = 0;
    animation->script_cursor = 0;
    animation->hold_frame = 0;
}

typedef struct SwdPlayingAnimation {
    struct SwdPlayingAnimation* next;
    uint16_t x, y;
    SwdActData animation;
} SwdPlayingAnimation;

extern SwdPlayingAnimation* swd_map_playing_animations;
extern SwdPlayingAnimation* swd_fullscreen_playing_animations;
void swd_clear_playing_animations(void);

typedef struct SwdRoleEffect {
    SwdActData animation;
    struct SwdRoleEffect* next;
    int16_t x, y, target_x, slide_velocity;
} SwdRoleEffect;

typedef struct SwdLinearEffect {
    SwdActData animation;
    struct SwdLinearEffect* next;
    float x, y, dx, dy;
    int16_t target_x, target_y;
} SwdLinearEffect;

extern SwdRoleEffect* swd_role_effects;
extern SwdRoleEffect* swd_battle_role_effect;
extern SwdLinearEffect* swd_linear_effects;
SwdRoleEffect* swd_find_role_effect(uint32_t file_id, uint32_t action_id);
void swd_release_role_effect(SwdRoleEffect* effect);
void swd_clear_role_effects(void);
void swd_clear_linear_effects(void);

typedef struct SwdDialogueMessage {
    struct SwdDialogueMessage* next;
    SwdActData* frame;
    SwdActData* portrait;
    char* text_storage;
    char* text_begin;
    char* text_cursor;
    char* caption;
    uint32_t flags, hold_time, start_tick;
    uint16_t opening_step, speaker_id, close_ticks;
    uint16_t x, y, anchor_x, anchor_y, width, height;
    uint16_t letter_delay, letter_ticks;
    uint16_t draw_x, draw_y, saved_draw_x, saved_draw_y, text_style;
} SwdDialogueMessage;

extern SwdDialogueMessage* swd_dialogue_message_head;
extern SwdDialogueMessage* swd_battle_dialogue_message;
SwdDialogueMessage* swd_create_dialogue_message(void);
void swd_append_dialogue_message(SwdDialogueMessage* message);
void swd_release_dialogue_message(SwdDialogueMessage* message);
void swd_clear_dialogue_messages(void);

typedef struct SwdSpark {
    struct SwdSpark* next;
    SwdActData animation;
    uint32_t x, y;
    int16_t drift, frames_left, drift_left, fade;
} SwdSpark;

extern SwdSpark* swd_spark_head;

typedef struct SwdFunnelParticle {
    struct SwdFunnelParticle* next;
    int16_t x_fixed, y;
    int16_t dx, dy, frames_left;
} SwdFunnelParticle;

typedef struct {
    SwdFunnelParticle* particles;
    int16_t x, y, elapsed_frames;
    uint16_t spawn_flags;
    int16_t actor_id;
} SwdFunnelEmitter;

enum { SWD_FUNNEL_EMITTER_COUNT = 4 };
extern SwdFunnelEmitter swd_funnel_emitters[SWD_FUNNEL_EMITTER_COUNT];
void swd_set_funnel_emitter(SwdFunnelEmitter* emitter, int16_t actor_id, int16_t x, int16_t y);
void swd_clear_funnel_emitters(void);

enum { SWD_BATTLE_BACKGROUND_OBJECT_COUNT = 8, SWD_BATTLE_BACKGROUND_FRAME_COUNT = 6 };

typedef struct SwdBattleBackgroundFrame {
    uint16_t* pixels;
    uint16_t width, height;
} SwdBattleBackgroundFrame;

typedef struct SwdBattleBackgroundObject {
    SwdActData animation;
    SwdBattleBackgroundFrame frames[SWD_BATTLE_BACKGROUND_FRAME_COUNT];
    int32_t x, y;
    uint32_t wave;
    uint16_t file_id;
} SwdBattleBackgroundObject;

extern SwdBattleBackgroundObject* swd_battle_background_objects;
void swd_release_battle_background_object(SwdBattleBackgroundObject* object);

enum { SWD_BATTLE_ANIMATION_COUNT = SWD_BATTLE_PARTY_CAPACITY + SWD_BATTLE_MONSTER_CAPACITY };
typedef struct SwdBattleAnimations {
    SwdActData explosions[SWD_BATTLE_MONSTER_CAPACITY];
    SwdActData shadows[SWD_BATTLE_ANIMATION_COUNT];
    SwdActData secondary[SWD_BATTLE_ANIMATION_COUNT];
    SwdActData primary[SWD_BATTLE_ANIMATION_COUNT];
} SwdBattleAnimations;

extern SwdBattleAnimations* swd_battle_animations;

typedef struct SwdMenuAnimations {
    SwdActData frame, equipment_portrait, main_icon;
    SwdActData role_icons[SWD_MENU_MEMBER_CAPACITY];
    SwdActData item_picture, scroll_down, scroll_up, scroll_track, scroll_thumb;
    SwdActData experience_background, battle_points_bar, magic_bar, health_bar;
    SwdActData role_title, menu_title, wallpaper, role_portrait, tab_sheet, store_separator;
} SwdMenuAnimations;

extern SwdMenuAnimations* swd_menu_animations;

enum { SWD_HEAD_SIGN_COUNT = 12, SWD_DIALOGUE_ANIMATION_COUNT = 4 };

typedef struct SwdOverlayAnimations {
    SwdActData birds[4];
    SwdActData cloud;
    SwdActData dialogue_icons[SWD_DIALOGUE_ANIMATION_COUNT];
    SwdActData dialogue_frames[SWD_DIALOGUE_ANIMATION_COUNT];
    SwdActData head_signs[SWD_HEAD_SIGN_COUNT];
    SwdActData number, menu_entry, spotlight, loading_caption, loading_role;
    SwdActData mouse_cursor;
    SwdActData dialogue_button, dialogue_button_alternate;
    uint32_t last_cursor_action;
    SwdActData save_previews[2][4];
} SwdOverlayAnimations;

extern SwdOverlayAnimations* swd_overlay_animations;

typedef struct {
    SwdActData* surface;
    SwdActData* destination;
    uint32_t view_top;
} SwdRiverAnimation;

extern SwdRiverAnimation swd_river_animation;

typedef struct SwdGig {
    SwdActData* animation;
    SwdGigPosition position, velocity;
    float damping, acceleration, activation_distance;
    uint32_t movement_state, settled_frames;
} SwdGig;

typedef struct SwdSceneObject {
    SwdActData* animation;
    SwdGigPosition position, velocity;
    float parameter_1, parameter_2;
    uint32_t fade_step;
} SwdSceneObject;

extern SwdGig* swd_gig;
extern SwdActData* swd_gig_animation;
extern SwdActData* swd_video_overlap;
extern SwdSceneObject* swd_scene_object;

extern SwdGigPosition swd_gig_position;
extern SwdGigPosition swd_gig_destination;

static inline SwdManData* swd_battle_party_copy(const SwdBattleRole* role) {
    return role->party ? &role->party->copy : NULL;
}

static inline SwdManData* swd_battle_active_party_data(const SwdBattleRole* role) {
    return role->party ? role->party->active : NULL;
}

typedef struct SwdWater {
    uint32_t width, height, x, y, map_width, map_height, scale, phase;
    int32_t* depths;
    uint16_t* pixels;
    struct SwdWater* next;
} SwdWater;

// Four-byte alignment is required by the original global font slots.
typedef struct __attribute__((packed, aligned(4))) SwdFont {
    uint8_t reserved_00[8];
    uint32_t screen_width, screen_rows, screen_bytes;
    uint16_t* pixels;
    uint8_t reserved_1c[0x18];
    SwdFontFaces* faces;
    uint32_t* row_positions;
    uint16_t text_color, shadow_color, background;
    uint8_t reserved_4a[2];
    int32_t left, top, right, bottom;
    uint32_t shadow_flags, field_60[3], spacing;
} SwdFont;

extern SwdFont* swd_large_font;
extern SwdFont* swd_interface_font;
extern SwdFont* swd_menu_font;
extern SwdFont* swd_normal_font;

typedef struct SwdEffect {
    int32_t x_deltas[4][90], y_deltas[4][90];
    uint32_t* fly_rows;
    uint32_t fly_width, fly_height, screen_width, screen_height;
    int32_t left, top, right, bottom;
    uint32_t* screen_rows;
    uint16_t* fly_pixels;
} SwdEffect;

typedef struct {
    uint32_t header;
    uint32_t record_indices[2000];
    int8_t group_counts[2000];
} SwdBattleFieldIndex;

enum { SWD_BATTLE_FIELD_MONSTER_SLOTS = 24 };

// Columns of one battle field record in the game data file.
typedef struct SwdBattleFieldRecord {
    uint32_t header;
    uint32_t background_id;
    uint8_t reserved_08[0x1c];
    uint16_t background_object_count;
    uint16_t reserved_26;
    uint32_t background_object_files[SWD_BATTLE_BACKGROUND_OBJECT_COUNT];
    uint8_t reserved_48[0x10];
    int32_t background_object_x[SWD_BATTLE_BACKGROUND_OBJECT_COUNT];
    int32_t background_object_y[SWD_BATTLE_BACKGROUND_OBJECT_COUNT];
    uint16_t monster_count;
    uint16_t reserved_9a;
    uint32_t monster_initial_actions[SWD_BATTLE_FIELD_MONSTER_SLOTS];
    uint16_t monster_hidden[SWD_BATTLE_FIELD_MONSTER_SLOTS];
    int32_t monster_x[SWD_BATTLE_FIELD_MONSTER_SLOTS];
    int32_t monster_y[SWD_BATTLE_FIELD_MONSTER_SLOTS];
} SwdBattleFieldRecord;

extern SwdBattleFieldRecord swd_battle_field_record;

typedef struct SwdBattleField {
    SwdEffect* effect;
    SwdBattleFieldIndex index;
    uint8_t field_data[0x1ec];
    uint8_t reserved[0x11a0];
    struct { uint32_t x, y; } positions[32];
} SwdBattleField;

extern SwdWater* swd_head_water;
extern SwdEffect* swd_main_effect;
extern SwdBattleField* swd_battle_field;
extern SwdBattleItemData* swd_monster_item_data;
extern SwdBattleItemData* swd_battle_selected_item;

void swd_initialize_file(SwdFile* file);
void swd_initialize_button(SwdButton* button);
void swd_initialize_water(SwdWater* water, uint32_t width, uint32_t height,
                          uint32_t x, uint32_t y, uint32_t map_width, uint32_t map_height);
void swd_release_water(SwdWater* water);
int swd_set_font_screen_size(SwdFont* font, uint32_t width, uint32_t height);
void swd_release_font_rows(SwdFont* font);
void swd_release_font_pixels(SwdFont* font);
void swd_set_font_view(SwdFont* font, int32_t left, int32_t top, int32_t right, int32_t bottom);
void swd_set_font_background(SwdFont* font, uint16_t color);
uint32_t* swd_effect_fly_rows(SwdEffect* effect, uint32_t width, uint32_t height);
uint32_t* swd_effect_screen_rows(SwdEffect* effect, uint32_t width, uint32_t height);
void swd_release_effect_pixels(SwdEffect* effect);
void swd_release_effect_rows(SwdEffect* effect);
void swd_effect_view(SwdEffect* effect, int32_t left, int32_t top, int32_t width, int32_t height);
int swd_insert_string(int32_t index, char* text);
void swd_set_string(int32_t index, char* text);
extern const char* swd_ghost_state_text[14];
extern const char* swd_magic_type_names[3];
extern const char* swd_item_type_names[4];
extern const char* swd_battle_command_names[5];
extern const char* swd_magic_item_names[21];
extern const char* swd_selected_command_names[4];
const char* swd_equipment_command_name(uint32_t index);
extern const char* swd_character_attribute_names[5];
extern const char* swd_extended_command_names[8];
extern const char* swd_opponent_attribute_names[5];
extern const char* swd_obsolete_command_names[2];
extern const char* swd_charge_command_names[2];
extern const char* swd_attribute_command_names[5];
enum { SWD_EXTENDED_COMMAND_COUNT = 4 };
extern uint16_t swd_extended_command_ids[SWD_EXTENDED_COMMAND_COUNT];
uint16_t swd_extended_command_id(uint32_t index);
const char* swd_extended_command_name(uint32_t index);
enum { SWD_RACE_NAME_COUNT = 32 };
extern const char* swd_race_names[SWD_RACE_NAME_COUNT];
SwdSaveSlot* swd_save_slot(int32_t index);
SwdSaveSlot* swd_prepare_save_slot(int32_t index);
void swd_discard_save_slot(int32_t index);

enum { SWD_GAME_FLAG_BYTES = 1024 };
extern uint8_t swd_game_flags[SWD_GAME_FLAG_BYTES];

enum { SWD_GAME_VARIABLE_COUNT = 64 };
extern uint32_t swd_game_variables[SWD_GAME_VARIABLE_COUNT];

static inline uint32_t swd_game_variable(uint32_t index) {
    return index < SWD_GAME_VARIABLE_COUNT ? swd_game_variables[index] : 0;
}

static inline void swd_set_game_variable(uint32_t index, uint32_t value) {
    if (index < SWD_GAME_VARIABLE_COUNT) {
        swd_game_variables[index] = value;
    }
}

static inline uint8_t swd_flag_byte(uint32_t index) {
    return index < SWD_GAME_FLAG_BYTES ? swd_game_flags[index] : 0;
}

static inline void swd_set_flag_byte(uint32_t index, uint8_t value) {
    if (index < SWD_GAME_FLAG_BYTES) {
        swd_game_flags[index] = value;
    }
}

int swd_restore_compressed_flags(const uint8_t* source, size_t length, void* restored_size);

#ifdef __cplusplus
}
#endif
