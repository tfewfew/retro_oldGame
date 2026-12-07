#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

void swd_enable_game_state(void);
void swd_update_game_mode(int32_t mode);
void swd_set_back_request(uint32_t pressed);
uint32_t swd_take_back_request(void);
uint32_t swd_take_acceleration(void* output);

typedef struct {
    int8_t state;
    uint8_t reserved[3];
    uint32_t tick;
    int32_t press_x, press_y;
    uint32_t event_flags;
    int32_t swipe_y, swipe_x;
} SwdKeyState;

typedef struct {
    uint32_t repeat_limit, wheel_tick;
    SwdKeyState keys[32];
    int32_t pointer_x, pointer_y;
    uint32_t key_event;
    int8_t pointer_buttons[3];
    int32_t wheel_x, wheel_y;
    float swipe_y, swipe_x;
    uint8_t enabled;
} SwdInputDevice;

extern SwdInputDevice* swd_input_device;

typedef struct {
    uint32_t x, y;
} SwdBattlePointerPosition;

extern SwdBattlePointerPosition swd_battle_previous_pointer;

typedef struct SwdDialogButton SwdDialogButton;

typedef struct {
    uint32_t flags;
    SwdDialogButton* first;
} SwdDialogButtons;

typedef struct {
    uint32_t index;
    uint32_t matched;
} SwdDialogButtonHit;

extern SwdDialogButtons swd_dialog_buttons;
extern uint32_t swd_dialog_button_was_hit;

void swd_append_dialog_button(uint16_t left, uint16_t top, uint16_t right, uint16_t bottom);
void swd_clear_dialog_buttons(void);
uint32_t swd_dialog_button_count(void);
SwdDialogButtonHit swd_dialog_button_under_pointer(void);

enum { SWD_KEY_MAPPING_COUNT = 32 };
typedef struct {
    uint32_t state;
    uint32_t repeat_frames;
} SwdActionKey;

extern SwdActionKey swd_action_keys[SWD_KEY_MAPPING_COUNT];
extern uint16_t swd_key_mapping[SWD_KEY_MAPPING_COUNT];
extern uint16_t swd_pending_key_mapping[SWD_KEY_MAPPING_COUNT];

typedef struct {
    int32_t x, y;
    uint32_t facing;
} SwdMoveStep;

typedef enum {
    SWD_MOVE_NONE,
    SWD_MOVE_STEP,
    SWD_MOVE_STOP,
    SWD_MOVE_YIELD,
} SwdMoveInput;

int swd_has_move_input(void);
int swd_finish_move_tile(uint32_t x, uint32_t y, uint32_t dx, uint32_t dy);
SwdMoveInput swd_take_move_step(SwdMoveStep* step, int scripted_movement);

enum {
    SWD_ROOT_LOAD_GAME = 1,
    SWD_ROOT_NEW_GAME = 2,
};
void swd_set_root_menu_active(int active);
int swd_root_menu_selection(void);
int swd_root_menu_key(int scancode, int repeat);

enum {
    SWD_MENU_LEFT = 1,
    SWD_MENU_RIGHT = 2,
    SWD_MENU_UP = 3,
    SWD_MENU_DOWN = 4,
    SWD_MENU_CONFIRM = 5,
    SWD_MENU_CANCEL = 6,
};
int swd_consume_navigation_key(int scancode, int pressed, int repeat);
int swd_take_main_menu_key(void);
int swd_take_save_menu_direction(void);
int swd_battle_command_menu_active(void);
int swd_take_battle_menu_direction(void);

#ifdef __cplusplus
}
#endif
