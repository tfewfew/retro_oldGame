#include "swd_menu_button.h"

#include "swd_files.h"
#include "swd_input.h"
#include "swd_scalar_globals.h"
#include "swd_surface.h"

namespace {
constexpr unsigned kPrimaryPointerKey = 15;
constexpr int kPointerPressed = 1;
constexpr int kPointerReleased = 2;
constexpr SwdMenuButton kUninitializedButton{
    .x = -1, .y = -1, .width = -1, .height = -1, .label_x = -1, .label_y = -1, .enabled = 1,
};

struct ButtonImages {
    const char* normal;
    const char* pressed;
    const char* disabled;
};

constexpr ButtonImages kPrimaryImages[SWD_BATTLE_PRIMARY_BUTTON_COUNT] = {
    {"Battle1Attack.png", "Battle1AttackClick.png", "Battle1AttackN.png"},
    {"Battle2Magic.png", "Battle2MagicClick.png", "Battle2MagicN.png"},
    {"Battle3Items.png", "Battle3ItemsClick.png", "Battle3ItemsN.png"},
    {"Battle4Skill.png", "Battle4SkillClick.png", "Battle4SkillN.png"},
    {"Battle5Defense.png", "Battle5DefenseClick.png", "Battle5DefenseN.png"},
    {"BattleComm.png", "BattleCommClick.png", "BattleCommN.png"},
    {"Battle7Ghost.png", "Battle7GhostClick.png", "Battle7GhostN.png"},
};

constexpr ButtonImages kExtendedImages{"Battle6Other.png", "Battle6OtherClick.png", "Battle6OtherN.png"};

constexpr ButtonImages kSystemMenuImages[SWD_SYSTEM_MENU_TAB_COUNT] = {
    {"SysSave.png", "SysSaveClick.png", nullptr},
    {"SysLoad.png", "SysLoadClick.png", nullptr},
    {"SysJournal.png", "SysJournalClick.png", nullptr},
    {"SysSetting.png", "SysSettingClick.png", nullptr},
    {"SysExit.png", "SysExitClick.png", nullptr},
};

SwdMenuButton system_menu_tabs[SWD_SYSTEM_MENU_TAB_COUNT] = {
    kUninitializedButton, kUninitializedButton, kUninitializedButton,
    kUninitializedButton, kUninitializedButton,
};
}

SwdMenuButton swd_battle_auto_button = kUninitializedButton;
SwdMenuButton swd_battle_retreat_button = kUninitializedButton;
SwdMenuButton swd_root_new_game_button = kUninitializedButton;
SwdMenuButton swd_root_load_game_button = kUninitializedButton;
SwdMenuButton swd_battle_primary_buttons[SWD_BATTLE_PRIMARY_BUTTON_COUNT] = {
    kUninitializedButton, kUninitializedButton, kUninitializedButton, kUninitializedButton,
    kUninitializedButton, kUninitializedButton, kUninitializedButton,
};
SwdMenuButton swd_battle_extended_buttons[SWD_BATTLE_EXTENDED_BUTTON_COUNT] = {
    kUninitializedButton, kUninitializedButton, kUninitializedButton, kUninitializedButton,
};
SwdMenuButton swd_battle_obsolete_buttons[SWD_BATTLE_OBSOLETE_BUTTON_COUNT] = {
    kUninitializedButton, kUninitializedButton,
};

void swd_load_menu_button_images(SwdMenuButton* button, const char* normal, const char* pressed,
                                 const char* disabled) {
    SDL_FreeSurface(button->normal);
    SDL_FreeSurface(button->pressed);
    SDL_FreeSurface(button->disabled);
    button->normal = swd_load_resource_image(normal);
    button->pressed = pressed ? swd_load_resource_image(pressed) : nullptr;
    button->disabled = disabled ? swd_load_resource_image(disabled) : nullptr;
    if (button->normal) {
        button->width = button->normal->w;
        button->height = button->normal->h;
    }
    button->initialized = 1;
}

void swd_draw_menu_button(SwdMenuButton* button, int32_t x, int32_t y) {
    button->x = x;
    button->y = y;
    if (!button->enabled && button->disabled) {
        swd_surface_draw_at(button->disabled, x, y);
        return;
    }
    const bool pressed = swd_input_device->keys[kPrimaryPointerKey].state == kPointerPressed &&
        swd_menu_button_under_pointer(button);
    auto* image = pressed && button->pressed ? button->pressed : button->normal;
    if (image) {
        swd_surface_draw_at(image, x, y);
    }
    swd_draw_menu_button_label(button);
}

void swd_draw_battle_command_button(SwdMenuButton* button, int32_t x, int32_t y, uint32_t selection) {
    swd_draw_menu_button(button, x, y);
    if (selection != swd_selectitem || !button->normal) {
        return;
    }
    auto* target = swd_surface_back_buffer();
    if (!target) {
        return;
    }
    constexpr int stroke = 2;
    const int width = button->width;
    const int height = button->height;
    const SDL_Rect border[] = {
        {x, y, width, stroke}, {x, y + height - stroke, width, stroke},
        {x, y + stroke, stroke, height - 2 * stroke},
        {x + width - stroke, y + stroke, stroke, height - 2 * stroke},
    };
    const Uint32 color = button->enabled ? SDL_MapRGB(target->format, 248, 215, 126)
                                         : SDL_MapRGB(target->format, 171, 164, 149);
    SDL_FillRects(target, border, SDL_arraysize(border), color);
}

int swd_menu_button_under_pointer(const SwdMenuButton* button) {
    const auto* input = swd_input_device;
    return button->normal && button->x != -1 &&
        input->pointer_x > button->x && input->pointer_x < button->x + button->normal->w &&
        input->pointer_y > button->y && input->pointer_y < button->y + button->normal->h;
}

int swd_take_menu_button_click(const SwdMenuButton* button) {
    auto* input = swd_input_device;
    const bool clicked = button->enabled && button->normal && button->x != -1 &&
        input->pointer_x >= button->x && input->pointer_x <= button->x + button->normal->w &&
        input->pointer_y >= button->y && input->pointer_y <= button->y + button->normal->h &&
        input->keys[kPrimaryPointerKey].state == kPointerReleased;
    if (clicked) {
        input->keys[kPrimaryPointerKey].state = 0;
    }
    return clicked;
}

void swd_release_menu_button(SwdMenuButton* button) {
    SDL_FreeSurface(button->normal);
    SDL_FreeSurface(button->pressed);
    SDL_FreeSurface(button->disabled);
    swd_set_menu_button_label(button, 0, -1, -1);
    *button = kUninitializedButton;
}

void swd_load_battle_primary_buttons() {
    for (unsigned i = 0; i < SWD_BATTLE_PRIMARY_BUTTON_COUNT; ++i) {
        const auto& image = kPrimaryImages[i];
        swd_load_menu_button_images(&swd_battle_primary_buttons[i], image.normal, image.pressed, image.disabled);
    }
}

namespace {
void LoadExtendedButtons(SwdMenuButton* buttons, unsigned count) {
    for (unsigned i = 0; i < count; ++i) {
        swd_load_menu_button_images(&buttons[i], kExtendedImages.normal, kExtendedImages.pressed,
                                    kExtendedImages.disabled);
    }
}
}

void swd_load_battle_extended_buttons() {
    LoadExtendedButtons(swd_battle_extended_buttons, SWD_BATTLE_EXTENDED_BUTTON_COUNT);
}

void swd_load_battle_obsolete_buttons() {
    LoadExtendedButtons(swd_battle_obsolete_buttons, SWD_BATTLE_OBSOLETE_BUTTON_COUNT);
}

void swd_release_battle_command_buttons() {
    for (auto& button : swd_battle_primary_buttons) {
        swd_release_menu_button(&button);
    }
    for (auto& button : swd_battle_extended_buttons) {
        swd_release_menu_button(&button);
    }
    for (auto& button : swd_battle_obsolete_buttons) {
        swd_release_menu_button(&button);
    }
}

void swd_load_system_menu_tabs() {
    for (unsigned i = 0; i < SWD_SYSTEM_MENU_TAB_COUNT; ++i) {
        auto& button = system_menu_tabs[i];
        const auto& image = kSystemMenuImages[i];
        swd_load_menu_button_images(&button, image.normal, image.pressed, image.disabled);
    }
}

void swd_draw_system_menu_tab(unsigned index, int32_t x, int32_t y, int selected) {
    auto& button = system_menu_tabs[index];
    if (!selected) {
        swd_draw_menu_button(&button, x, y);
        return;
    }
    button.x = x;
    button.y = y;
    auto* image = button.pressed ? button.pressed : button.normal;
    if (image) {
        swd_surface_draw_at(image, x, y);
    }
}

int swd_take_system_menu_tab_click(unsigned index) {
    return swd_take_menu_button_click(&system_menu_tabs[index]);
}

void swd_release_system_menu_tabs() {
    for (auto& button : system_menu_tabs) {
        swd_release_menu_button(&button);
    }
}
