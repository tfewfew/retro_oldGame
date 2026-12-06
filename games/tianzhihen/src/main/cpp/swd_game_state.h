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

typedef struct {
    uint32_t last_opcode;
    uint32_t last_dialogue_opcode;
} SwdScriptTrace;
extern SwdScriptTrace swd_script_trace;

enum { SWD_ROLE_NAME_CAPACITY = 32, SWD_ROLE_NAME_COUNT = 4 };

typedef struct {
    char original_names[SWD_ROLE_NAME_COUNT][SWD_ROLE_NAME_CAPACITY];
    char current_names[SWD_ROLE_NAME_COUNT][SWD_ROLE_NAME_CAPACITY];
    char battle_names[SWD_ROLE_NAME_COUNT][SWD_ROLE_NAME_CAPACITY];
    char menu_help[128];
    char menu_text[1024];
    char script_message[1024];
    uint8_t default_file_bytes[1024];
    char caption[1024];
    char battle_number[128];
    char battle_message[256];
    char speaker[30];
    char dialogue[256] __attribute__((aligned(4)));
    char learned_skill_name[24];
    char skill_item_name[24];
    char selected_magic_name[20];
    char stolen_item_name[64];
    char battle_dialogue_speaker[32];
} SwdTextBuffers;

extern SwdTextBuffers* swd_text_buffers;

enum {
    SWD_SCRIPT_TRANSFER_BLOCKED,
    SWD_SCRIPT_ESCAPE_BLOCKED,
    SWD_SCRIPT_BLOCKED_MESSAGE_COUNT,
    SWD_SCRIPT_BLOCK_MESSAGE_SIZE = 0x34,
};
extern char* swd_script_blocked_messages[SWD_SCRIPT_BLOCKED_MESSAGE_COUNT];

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
