#pragma once

#include <stdint.h>
#include <string.h>

#include "swd_game_objects.h"
#include "swd_game_state.h"
#include "swd_runtime.h"

enum {
    SWD_MAP_OBJECT_CAPACITY = 768,
    SWD_TRANSFER_LOCATION_CAPACITY = 512,
    SWD_COMPANY_CAPACITY = 8,
    SWD_ACTOR_HISTORY_CAPACITY = 32,
    SWD_MAP_ROLE_CAPACITY = 300,
    SWD_MAP_ROLE_DRAW_LAYERS = 3,
    SWD_MAP_PATH_STEP_CAPACITY = 512,
    SWD_MAP_ROLE_PATH_COUNT = 72,
    SWD_CLOUD_PATH_COUNT = 4,
    SWD_ACTIVE_CLOUD_COUNT = 2,
    SWD_BIRD_COUNT = 4,
};

typedef struct {
    uint16_t map_id;
    uint16_t x;
    uint16_t y;
    char name[];
} SwdTransferLocation;

typedef struct {
    uint32_t x;
    uint32_t y;
} SwdActorPosition;

typedef struct {
    SwdActorPosition position;
    uint32_t actor_flags;
    uint32_t file_offset;
    uint16_t script_number;
    uint16_t cursor;
    uint16_t actor_id;
    uint16_t dialogue_phase;
} SwdMapScriptActor;

typedef struct {
    uint32_t x;
    uint32_t y;
    uint32_t step_x;
    uint32_t step_y;
} SwdCloudPath;

typedef struct {
    uint32_t elapsed;
    uint32_t image_id;
    uint32_t target_delay;
    uint32_t delay;
} SwdCloudAnimation;

typedef struct {
    uint32_t alpha;
    uint32_t target_alpha;
} SwdCloudOpacity;

typedef struct {
    uint32_t x;
    uint32_t y;
    uint32_t step_x;
    uint32_t step_y;
} SwdBirdFlight;

typedef struct {
    uint16_t role_id;
    uint16_t cursor;
    int16_t start_x;
    int16_t start_y;
    int16_t offset_x;
    int16_t offset_y;
    uint8_t state;
    uint8_t flags;
    uint8_t steps[SWD_MAP_PATH_STEP_CAPACITY];
} SwdCompanyPath;

typedef struct {
    uint16_t role_id;
    uint16_t cursor;
    uint16_t target_x, target_y;
    uint16_t queued_role_id;
    uint16_t queued_cursor;
    uint16_t queued_x, queued_y;
    int16_t arrival_animation;
    int16_t arrival_speed;
    int16_t arrival_direction;
    int16_t step_x, step_y;
    uint8_t retry_count;
    uint8_t flags;
    uint8_t steps[SWD_MAP_PATH_STEP_CAPACITY];
} SwdMapRolePath;

static inline uint8_t swd_company_path_step(const SwdCompanyPath* path, uint32_t index) {
    return index < SWD_MAP_PATH_STEP_CAPACITY ? path->steps[index] : UINT8_MAX;
}

typedef struct {
    uint16_t frames_until_restart;
    uint16_t repeat_interval;
    uint16_t effect_id;
} SwdMapRoleSound;

typedef struct SwdMapRole {
    struct SwdMapRole* next;
    SwdActorPosition position;
    uint32_t* collision_cell;
    uint32_t flags;
    uint32_t dialogue_file_offset;
    uint32_t movement_cursor;
    uint16_t movement_script;
    uint16_t dialogue_script;
    uint16_t dialogue_cursor;
    uint16_t movement_wait;
    uint16_t actor_id;
    uint16_t dialogue_phase;
    uint16_t draw_offset_x, draw_offset_y;
    SwdMapRoleSound sound;
    uint32_t overhead_text_color;
    char* overhead_text;
    SwdActData* overhead_sign;
    SwdActData animation;
} SwdMapRole;

typedef struct SwdMapLayer {
    uint8_t* pixels;
    uint16_t draw_mode;
    uint16_t width, height;
    uint16_t left, top, right, bottom;
    uint16_t scroll_x, scroll_y;
    struct SwdMapLayer* next;
} SwdMapLayer;

typedef struct SwdBattleArea {
    uint32_t left, top, right, bottom;
    uint32_t encounter_table_offset;
    struct SwdBattleArea* next;
} SwdBattleArea;

typedef struct SwdGhostWall {
    int16_t x;
    int16_t y;
    int16_t width;
    int16_t height;
    uint16_t flags_and_id;
    int16_t image;
    uint16_t* row_x_offsets;
    uint16_t* row_widths;
    struct SwdGhostWall* next;
} SwdGhostWall;

typedef struct SwdMapTrigger {
    struct SwdMapTrigger* next;
    uint32_t id;
    uint32_t action;
    uint32_t activation_flag;
    uint32_t blocking_flag;
    char name[32];
} SwdMapTrigger;

typedef struct {
    uint32_t file_offset;
    uint32_t compressed_size;
    uint32_t unpacked_size;
    uint32_t flags;
} SwdMapPhysicsEntry;

typedef struct {
    uint32_t width, height;
    uint32_t pixel_format, header_flags;
    uint32_t layer_count, active_layer;
    uint32_t* collision;
    uint16_t* tile_codes;
    uint8_t* graphics;
    int graphics_open_failed;
    char name[64];
} SwdMapData;

typedef struct {
    SwdMapData map;
    uint32_t layer_base_offset;
    uint32_t object_count;
    uint32_t instance_count;
    uint32_t shadow_code;
    SwdViewportBounds view_bounds;
    SwdMapLayer* layers;
    SwdBattleArea* battle_areas;
    uint8_t* map_resource;
    uint8_t* role_resource;
    SwdMapTrigger* triggers;
    uint16_t* palette;
    const uint8_t* path_data;
    SwdTransferLocation* transfer_locations[SWD_TRANSFER_LOCATION_CAPACITY];
    uint32_t company_count;
    uint32_t company_ids[SWD_COMPANY_CAPACITY];
    SwdCompanyPath company_paths[SWD_COMPANY_CAPACITY];
    SwdMapRole roles[SWD_MAP_ROLE_CAPACITY];
    SwdMapRolePath role_paths[SWD_MAP_ROLE_PATH_COUNT];
    SwdMapScriptActor script_actor;
    SwdActorPosition actor_history[SWD_ACTOR_HISTORY_CAPACITY];
    SwdMapRole** role_draw_rows[SWD_MAP_ROLE_DRAW_LAYERS];
    uint32_t role_draw_row_count;
    SwdGhostWall* ghost_walls;
    SwdGhostWall* current_ghost_wall;
    SwdCloudPath cloud_paths[SWD_CLOUD_PATH_COUNT];
    SwdCloudAnimation cloud_animations[SWD_CLOUD_PATH_COUNT];
    SwdCloudOpacity cloud_opacities[SWD_CLOUD_PATH_COUNT];
    SwdBirdFlight birds[SWD_BIRD_COUNT];
    uint32_t object_offsets[SWD_MAP_OBJECT_CAPACITY];
    uint32_t object_sizes[SWD_MAP_OBJECT_CAPACITY];
    SwdMapPhysicsEntry physics[SWD_MAP_OBJECT_CAPACITY];
} SwdMapObjects;

#ifdef __cplusplus
extern "C" {
#endif
extern SwdMapObjects swd_map_objects;
uint32_t swd_read_map_role_action(uint16_t actor_id, uint32_t* action_id);
uint32_t swd_read_map_role_definition(uint16_t actor_id, SwdMapRole* role);
uint32_t swd_load_map_role_sound(SwdMapRoleSound* sound, uint16_t actor_id);
void swd_clear_map_role_draw_rows(void);
void swd_reset_map_role_draw_rows(uint32_t row_count);
void swd_clear_map_role(SwdMapRole* role);
void swd_install_map_role(SwdMapRole* destination, SwdMapRole* source);
void swd_clear_map_roles(void);
void swd_initialize_map_roles(void);
uint32_t swd_find_map_role_index(uint32_t actor_id, uint32_t count);
void swd_insert_map_role_draw_node(SwdMapRole* role, uint32_t layer);
void swd_remove_map_role_draw_node(SwdMapRole* role, uint32_t layer);
SwdMapRole* swd_refresh_map_role_draw_node(uint32_t actor_id, uint32_t layer, int32_t first_row, uint32_t mode);
#ifdef __cplusplus
}
#endif

static inline void swd_clear_map_script_actor(void) {
    swd_map_objects.script_actor = (SwdMapScriptActor){
        .position = {UINT32_MAX, UINT32_MAX},
        .actor_flags = UINT32_MAX,
        .file_offset = UINT32_MAX,
        .script_number = UINT16_MAX,
        .cursor = UINT16_MAX,
        .actor_id = UINT16_MAX,
        .dialogue_phase = UINT16_MAX,
    };
}

static inline void swd_set_map_graphics(uint8_t* memory, uint32_t address) {
    SwdMapData* map = &swd_map_objects.map;
    map->graphics_open_failed = address == UINT32_MAX;
    map->graphics = map->graphics_open_failed ? NULL : swd_game_pointer(memory, address);
}

static inline uint32_t swd_map_graphics_offset(void) {
    const SwdMapData* map = &swd_map_objects.map;
    return map->graphics_open_failed ? UINT32_MAX : swd_game_offset(map->graphics);
}

void swd_clear_map_layers(void);
void swd_clear_battle_areas(void);

static inline uint8_t swd_map_role_path_step(uint32_t path, uint32_t step) {
    return step < SWD_MAP_PATH_STEP_CAPACITY ? swd_map_objects.role_paths[path].steps[step] : UINT8_MAX;
}

static inline void swd_clear_map_role_path(uint32_t path) {
    memset(&swd_map_objects.role_paths[path], 0xff, sizeof(swd_map_objects.role_paths[path]));
}

static inline void swd_reset_bird_flights(void) {
    for (uint32_t bird = 0; bird < SWD_BIRD_COUNT; ++bird) {
        swd_map_objects.birds[bird].x = INT32_MAX;
    }
}

static inline SwdMapRole** swd_map_role_draw_bucket(uint32_t layer, uint32_t row) {
    if (layer >= SWD_MAP_ROLE_DRAW_LAYERS || row >= swd_map_objects.role_draw_row_count) {
        return 0;
    }
    return swd_map_objects.role_draw_rows[layer] + row;
}
