#pragma once

#include <stdint.h>

#include <SDL_surface.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct SwdButtonLabel SwdButtonLabel;

typedef struct {
    SDL_Surface* normal;
    SDL_Surface* pressed;
    SDL_Surface* disabled;
    SwdButtonLabel* label;
    int32_t x, y;
    int32_t width, height;
    int32_t label_x, label_y;
    uint8_t enabled;
    uint8_t initialized;
} SwdMenuButton;

extern SwdMenuButton swd_battle_auto_button;
extern SwdMenuButton swd_battle_retreat_button;
extern SwdMenuButton swd_root_new_game_button;
extern SwdMenuButton swd_root_load_game_button;
enum {
    SWD_BATTLE_PRIMARY_BUTTON_COUNT = 7,
    SWD_BATTLE_EXTENDED_BUTTON_COUNT = 4,
    SWD_BATTLE_OBSOLETE_BUTTON_COUNT = 2,
    SWD_SYSTEM_MENU_TAB_COUNT = 5,
};
extern SwdMenuButton swd_battle_primary_buttons[SWD_BATTLE_PRIMARY_BUTTON_COUNT];
extern SwdMenuButton swd_battle_extended_buttons[SWD_BATTLE_EXTENDED_BUTTON_COUNT];
extern SwdMenuButton swd_battle_obsolete_buttons[SWD_BATTLE_OBSOLETE_BUTTON_COUNT];

void swd_load_menu_button_images(SwdMenuButton* button, const char* normal, const char* pressed,
                                const char* disabled);
void swd_draw_menu_button(SwdMenuButton* button, int32_t x, int32_t y);
void swd_draw_battle_command_button(SwdMenuButton* button, int32_t x, int32_t y, uint32_t selection);
int swd_menu_button_under_pointer(const SwdMenuButton* button);
int swd_take_menu_button_click(const SwdMenuButton* button);
void swd_set_menu_button_label(SwdMenuButton* button, uint32_t glyph_list, int32_t x, int32_t y);
void swd_draw_menu_button_label(const SwdMenuButton* button);
void swd_release_menu_button(SwdMenuButton* button);
void swd_load_battle_primary_buttons(void);
void swd_load_battle_extended_buttons(void);
void swd_load_battle_obsolete_buttons(void);
void swd_release_battle_command_buttons(void);
void swd_load_system_menu_tabs(void);
void swd_draw_system_menu_tab(unsigned index, int32_t x, int32_t y, int selected);
int swd_take_system_menu_tab_click(unsigned index);
void swd_release_system_menu_tabs(void);

#ifdef __cplusplus
}
#endif
