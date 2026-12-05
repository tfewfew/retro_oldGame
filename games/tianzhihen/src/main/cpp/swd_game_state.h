#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint32_t left, top, right, bottom;
} SwdViewportBounds;

typedef struct {
    SwdViewportBounds viewport;
    uint32_t main_actor;
    uint32_t ui_mode;
    uint32_t input_lock;
    uint32_t use_gb_font;
    uint32_t save_load_mode;
    uint32_t extension_mode;
    uint32_t extension_function;
    uint32_t extension_running;
    uint8_t in_background;
    uint8_t extension_paused;
} SwdGameState;

extern SwdGameState swd_game_state;

// The game thread owns the blitter's row cursors and slope setting.
extern uint8_t* wpPicLinePtr;
extern uint8_t* wpPicLineStart;
extern uint32_t xSlopeFactor;

// Android lifecycle, the menu and the game loop can access this state from
// different threads. Keep the original individual reads and writes atomic.
#define SWD_GAME_READ(field) __atomic_load_n(&swd_game_state.field, __ATOMIC_RELAXED)
#define SWD_GAME_WRITE(field, value) __atomic_store_n(&swd_game_state.field, (value), __ATOMIC_RELAXED)

#ifdef __cplusplus
}
#endif
