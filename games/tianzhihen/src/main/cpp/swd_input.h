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
    SWD_MENU_PREVIOUS_TAB = 1,
    SWD_MENU_NEXT_TAB = 2,
    SWD_MENU_OPEN_TAB = 3,
};
int swd_consume_main_menu_key(int scancode, int pressed, int repeat, int menu_level);
int swd_take_main_menu_key(void);

#ifdef __cplusplus
}
#endif
