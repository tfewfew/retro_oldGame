#pragma once

#include <stdint.h>

#include <SDL_rect.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct SwdRollMenu {
    uint32_t press_x, previous_drag_y;
    uint32_t previous_focus_y;
    uint32_t interaction;
    uint32_t visible_rows, row_height;
    uint32_t focused_item, window_rows;
    uint32_t first_visible_item, focused_row;
    uint32_t horizontal_offset, vertical_drag;
    uint32_t vertical_offset, scroll_delta;
    SDL_Rect bounds;
} SwdRollMenu;

extern SwdRollMenu swd_battle_roll_menu;

void swd_initialize_roll_menu(SwdRollMenu* menu, SDL_Rect bounds, uint32_t row_height, uint32_t visible_rows);

#ifdef __cplusplus
}
#endif
