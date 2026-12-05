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
typedef struct SwdManData {
    uint8_t bytes[0x3c];
} SwdManData;
typedef struct SwdManData2 {
    uint32_t limit;
} SwdManData2;

// cGHOST saves these numeric fields directly as a 0x148-byte record.
typedef struct SwdGhost {
    uint8_t state_00[0x10];
    uint32_t initial_health;
    uint8_t state_14[0xb4];
    uint32_t field_c8;
    uint8_t state_cc[0x24];
    uint32_t stats[5];
    uint32_t health;
    uint16_t kind, field_10a;
    uint32_t field_10c;
    uint8_t state_110[8];
    uint32_t magic_ids[7];
    uint8_t state_134[0x14];
} SwdGhost;

typedef struct SwdBattleItemData {
    char name[0x24];
    uint16_t attributes[0x16];
    uint8_t fields_50[0x54];
    uint8_t reserved_a4[4];
} SwdBattleItemData;

typedef SwdBattleItemData SwdOpponentData;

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

enum { SWD_BATTLE_PARTY_CAPACITY = 10 };

extern SwdParticle* swd_particle_pool;
void swd_reset_particle_effect(SwdParticleEffect* effect);
void swd_release_particle_pool(void);

typedef struct SwdBattleRole {
    SwdBattlePartyData* party;
    SwdOpponentData* opponent_data; // Monster, keeper or NPC combat data.
    uint8_t reserved_10[4];
    SwdBattleItemData base_stats;
    uint8_t reserved_bc[0xe2e];
    SwdRolePosition position;
    uint8_t reserved_eee[0x18];
    SwdRolePosition alternate_position;
    uint8_t reserved_f0a[0x1972];
    uint32_t field_287c;
    uint8_t effect_head_data[0xac], status[0x10], reserved_293c[0x28];
    uint32_t field_2964, field_2968;
    uint8_t reserved_296c[0x4c];
    uint16_t field_29b8[2];
    uint8_t reserved_29bc[0x1a];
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
    uint16_t field_2d76[4];
    uint8_t reserved_2d7e[0x32];
    uint16_t field_2db0;
    uint8_t reserved_2db2[8];
    uint8_t field_2dba;
    // The battle code also addresses the party-specific numeric fields by
    // offset from ROLE. Keep that range before the native references.
    uint8_t reserved_2dbb[0x2df8 - 0x2dbb];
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

typedef struct SwdBattleInventory {
    SwdItemProperty* magic_cursor;
    SwdItemProperty* magic_head;
    SwdItemProperty* item_cursor;
    SwdItemProperty* item_head;
    SwdItemProperty* selected_item;
} SwdBattleInventory;

typedef struct SwdBattlePartyMember {
    SwdBattleRole role;
    SwdBattleInventory inventory;
} SwdBattlePartyMember;

typedef struct SwdBattleParticipants {
    SwdBattlePartyMember party[SWD_BATTLE_PARTY_CAPACITY];
    SwdBattleRole monsters[20];
} SwdBattleParticipants;

extern SwdBattleParticipants* swd_battle_participants;
void swd_reset_role_particles(SwdBattleRole* role);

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

typedef struct SwdEffect {
    int32_t x_deltas[4][90], y_deltas[4][90];
    uint32_t* fly_rows;
    uint32_t fly_width, fly_height, screen_width, screen_height;
    int32_t left, top, right, bottom;
    uint32_t* screen_rows;
    uint16_t* fly_pixels;
} SwdEffect;

typedef struct __attribute__((packed, aligned(4))) SwdBattleField {
    SwdEffect* effect;
    uint8_t reserved_008[0x2710];
    uint8_t field_2718[0x1ec];
    uint8_t reserved_2904[0x11a0];
    struct { uint32_t x, y; } positions[32];
} SwdBattleField;

extern SwdWater* swd_head_water;
extern SwdEffect* swd_main_effect;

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
SwdSaveSlot* swd_save_slot(int32_t index);
SwdSaveSlot* swd_prepare_save_slot(int32_t index);
void swd_discard_save_slot(int32_t index);

#ifdef __cplusplus
}
#endif
