#include "swd_input.h"

#include "rc_runtime.h"
#include "swd_game_objects.h"
#include "swd_game_state.h"
#include "swd_scalar_globals.h"

#include <SDL_scancode.h>
#include <jni.h>

#include <atomic>
#include <bitset>
#include <cstring>
#include <deque>
#include <mutex>
#include <optional>
#include <utility>

uint16_t swd_key_mapping[SWD_KEY_MAPPING_COUNT]{};
SwdActionKey swd_action_keys[SWD_KEY_MAPPING_COUNT]{};
uint16_t swd_pending_key_mapping[SWD_KEY_MAPPING_COUNT]{};

struct SwdDialogButton {
    SwdDialogButton* next;
    uint16_t left, top, right, bottom;
};

SwdDialogButtons swd_dialog_buttons{};
uint32_t swd_dialog_button_was_hit{};

extern "C" void swd_append_dialog_button(uint16_t left, uint16_t top, uint16_t right, uint16_t bottom) {
    auto** link = &swd_dialog_buttons.first;
    while (*link) {
        link = &(*link)->next;
    }
    *link = new SwdDialogButton{nullptr, left, top, right, bottom};
}

extern "C" void swd_clear_dialog_buttons() {
    while (auto* button = swd_dialog_buttons.first) {
        swd_dialog_buttons.first = button->next;
        delete button;
    }
    swd_dialog_buttons.flags = 0;
}

extern "C" uint32_t swd_dialog_button_count() {
    uint32_t count = 0;
    for (auto* button = swd_dialog_buttons.first; button; button = button->next) {
        ++count;
    }
    return count;
}

extern "C" SwdDialogButtonHit swd_dialog_button_under_pointer() {
    const auto x = static_cast<int32_t>(swd_mousex);
    const auto y = static_cast<int32_t>(swd_mousey);
    uint32_t index = 0;
    for (auto* button = swd_dialog_buttons.first; button; button = button->next, ++index) {
        if (button->left < x && x < button->right && button->top < y && y < button->bottom) {
            return {index, 1};
        }
    }
    return {index, 0};
}

namespace {

constexpr int kFieldMode = 7;
constexpr int kMainMenu = 1;
constexpr int kStartupMenu = 3;
constexpr int kSaveLoadExtension = 1;
constexpr unsigned kHeldMask = 0xf;
constexpr unsigned kPendingShift = 4;
constexpr unsigned kPendingMask = kHeldMask << kPendingShift;
constexpr unsigned kYieldMovement = 1u << 8;
// PlayConsole's facing values, in the same order as its direction tables.
constexpr SwdMoveStep kSteps[] = {
    {0, -1, 0}, {0, 1, 1}, {-1, 0, 2}, {1, 0, 3},
    {-1, -1, 4}, {1, 1, 5}, {-1, 1, 6}, {1, -1, 7},
};

std::mutex game_mode_mutex;
bool game_mode_enabled = false;
std::int32_t last_requested_mode = -1;
std::atomic<std::int32_t> game_mode{0};
std::atomic<bool> back_requested{false};
// A newly pressed direction can survive one tick if it is released before the
// game reads it. A later direction replaces it, so reversals never queue up.
std::atomic<unsigned> movement{0};
// Read and written only by the game thread.
bool moving_with_controller = false;
int root_menu_selection = 0;
struct MenuKey {
    int action;
    uint32_t mode;
    uint32_t level;
    uint32_t tab;
};
MenuKey main_menu_key{};
int save_menu_direction = 0;
std::deque<int> battle_menu_directions;
uint32_t battle_menu_actor = 0;
std::bitset<SDL_NUM_SCANCODES> consumed_navigation_keys;
std::uint32_t cursor_x, cursor_y;

bool field_movement_active() {
    // The save/load extension can run while the last published mode is still 7.
    return game_mode.load(std::memory_order_relaxed) == kFieldMode
        && SWD_GAME_READ(ui_mode) == 0 && SWD_GAME_READ(extension_mode) == 0;
}

bool main_menu_active() {
    const auto mode = SWD_GAME_READ(ui_mode);
    return (mode == kMainMenu || mode == kStartupMenu) && SWD_GAME_READ(extension_mode) == 0;
}

bool save_menu_active() {
    return SWD_GAME_READ(extension_mode) == kSaveLoadExtension
        && SWD_GAME_READ(save_load_mode) != 0;
}

bool battle_command_menu_active() {
    return swd_Run_Fight && swd_fMenu == 1 && swd_SelectMan > 1
        && swd_ForceCommandMenu != 1 && swd_ForceObsoltMenu != 1 && swd_ForceChAttrMenu != 1
        && !swd_dialogue_message_head && !swd_dialog_buttons.first;
}

void update_battle_menu_input() {
    const uint32_t actor = battle_command_menu_active() ? swd_SelectMan : 0;
    if (actor != battle_menu_actor) {
        battle_menu_directions.clear();
        battle_menu_actor = actor;
    }
}

struct Acceleration {
    float x;
    float y;
    float z;
};
static_assert(sizeof(Acceleration) == 3 * sizeof(float));
std::mutex acceleration_mutex;
std::optional<Acceleration> acceleration;

}  // namespace

extern "C" void swd_f_0002bb10(rc_state* state) {
    state->r[2] = cursor_x;
    rc_st32(state->memory + state->r[0], cursor_x);
    state->r[3] = cursor_y;
    rc_st32(state->memory + state->r[1], cursor_y);
    rc_return(state);
}

extern "C" void swd_f_0002bb30(rc_state* state) {
    cursor_x = state->r[0];
    cursor_y = state->r[1];
    rc_return(state);
}

extern "C" void swd_enable_game_state() {
    const std::lock_guard lock(game_mode_mutex);
    game_mode_enabled = true;
}

extern "C" void swd_update_game_mode(std::int32_t mode) {
    const std::lock_guard lock(game_mode_mutex);
    if (!game_mode_enabled || mode == last_requested_mode) {
        return;
    }
    last_requested_mode = mode;
    if (mode != -1) {
        game_mode.store(mode, std::memory_order_relaxed);
        main_menu_key = {};
        battle_menu_directions.clear();
        battle_menu_actor = 0;
        if (mode != kFieldMode) {
            movement.fetch_and(kHeldMask, std::memory_order_relaxed);
            moving_with_controller = false;
        }
    }
}

extern "C" void swd_set_back_request(std::uint32_t pressed) {
    back_requested.store(pressed != 0, std::memory_order_relaxed);
}

extern "C" std::uint32_t swd_take_back_request() {
    return back_requested.exchange(false, std::memory_order_relaxed);
}

extern "C" std::uint32_t swd_take_acceleration(void* output) {
    const std::lock_guard lock(acceleration_mutex);
    if (!acceleration) {
        return 0;
    }
    std::memcpy(output, &*acceleration, sizeof(Acceleration));
    acceleration.reset();
    return 1;
}

extern "C" int swd_has_move_input() {
    return field_movement_active()
        && (moving_with_controller || movement.load(std::memory_order_relaxed) != 0);
}

extern "C" int swd_finish_move_tile(uint32_t x, uint32_t y, uint32_t dx, uint32_t dy) {
    constexpr uint32_t tile_mask = 15;
    if (!moving_with_controller || ((x | y) & tile_mask) == 0) {
        return 0;
    }
    // Keep the collision-checked displacement until both coordinates land on
    // a tile. A tile-sized search also handles positions left by older builds.
    for (unsigned tick = 1; tick <= tile_mask; ++tick) {
        x += dx;
        y += dy;
        if (((x | y) & tile_mask) == 0) {
            return 1;
        }
    }
    return 0;
}

extern "C" SwdMoveInput swd_take_move_step(SwdMoveStep* step, int scripted_movement) {
    if (!swd_has_move_input()) {
        return SWD_MOVE_NONE;
    }
    const unsigned state = movement.fetch_and(kHeldMask, std::memory_order_relaxed);
    if (scripted_movement) {
        // The active event owns movement as soon as the engine queues it.
        return std::exchange(moving_with_controller, false) ? SWD_MOVE_YIELD : SWD_MOVE_NONE;
    }
    if (state & kYieldMovement) {
        moving_with_controller = false;
        return SWD_MOVE_YIELD;
    }
    const unsigned held = state & kHeldMask;
    const unsigned direction = held ? held : state >> kPendingShift;
    if (!direction) {
        // On release, drive the idle path for one tick to retire the last step.
        *step = {};
        moving_with_controller = false;
        return SWD_MOVE_STOP;
    }
    *step = kSteps[direction - 1];
    moving_with_controller = true;
    return SWD_MOVE_STEP;
}

extern "C" void swd_set_root_menu_active(int active) {
    root_menu_selection = active ? SWD_ROOT_NEW_GAME : 0;
}

extern "C" int swd_root_menu_selection() {
    return root_menu_selection;
}

extern "C" int swd_root_menu_key(int scancode, int repeat) {
    switch (scancode) {
        case SDL_SCANCODE_UP:
        case SDL_SCANCODE_LEFT:
            root_menu_selection = SWD_ROOT_NEW_GAME;
            break;
        case SDL_SCANCODE_DOWN:
        case SDL_SCANCODE_RIGHT:
            root_menu_selection = SWD_ROOT_LOAD_GAME;
            break;
        case SDL_SCANCODE_SPACE:
        case SDL_SCANCODE_RETURN:
            return repeat ? 0 : root_menu_selection;
        default:
            break;
    }
    return 0;
}

extern "C" int swd_consume_navigation_key(int scancode, int pressed, int repeat) {
    int action;
    switch (scancode) {
        case SDL_SCANCODE_LEFT: action = SWD_MENU_LEFT; break;
        case SDL_SCANCODE_RIGHT: action = SWD_MENU_RIGHT; break;
        case SDL_SCANCODE_UP: action = SWD_MENU_UP; break;
        case SDL_SCANCODE_DOWN: action = SWD_MENU_DOWN; break;
        case SDL_SCANCODE_SPACE: action = SWD_MENU_CONFIRM; break;
        case SDL_SCANCODE_RCTRL: action = SWD_MENU_CANCEL; break;
        default: return 0;
    }
    const bool consumed = consumed_navigation_keys.test(scancode);
    if (!pressed) {
        // The original menu activates on release, which may land in the newly opened panel.
        consumed_navigation_keys.reset(scancode);
        return consumed;
    }
    if (repeat) {
        return consumed;
    }
    if (main_menu_active() && swd_fcs_Level != 0) {
        main_menu_key = {action, SWD_GAME_READ(ui_mode), swd_fcs_Level, swd_fcs_Main};
        consumed_navigation_keys.set(scancode);
        return 1;
    }
    if ((action == SWD_MENU_UP || action == SWD_MENU_DOWN) && save_menu_active()) {
        save_menu_direction = action;
        consumed_navigation_keys.set(scancode);
        return 1;
    }
    if (action >= SWD_MENU_LEFT && action <= SWD_MENU_DOWN) {
        update_battle_menu_input();
        if (battle_menu_actor) {
            battle_menu_directions.push_back(action);
            consumed_navigation_keys.set(scancode);
            return 1;
        }
    }
    consumed_navigation_keys.reset(scancode);
    return 0;
}

extern "C" int swd_take_main_menu_key() {
    const auto key = std::exchange(main_menu_key, MenuKey{});
    // The touch handlers can change the visible panel before this key is dispatched.
    return main_menu_active() && key.mode == SWD_GAME_READ(ui_mode)
        && key.level == swd_fcs_Level && key.tab == swd_fcs_Main
        ? key.action : 0;
}

extern "C" int swd_take_save_menu_direction() {
    return std::exchange(save_menu_direction, 0);
}

extern "C" int swd_battle_command_menu_active() {
    return battle_command_menu_active();
}

extern "C" int swd_take_battle_menu_direction() {
    update_battle_menu_input();
    if (battle_menu_directions.empty()) {
        return 0;
    }
    const int direction = battle_menu_directions.front();
    battle_menu_directions.pop_front();
    return direction;
}

extern "C" JNIEXPORT jint JNICALL Java_com_softstar_swd3e_GameRuntime_gameMode(JNIEnv*, jclass) {
    return game_mode.load(std::memory_order_relaxed);
}

extern "C" JNIEXPORT jboolean JNICALL Java_com_softstar_swd3e_GameRuntime_fieldMovementActive(JNIEnv*, jclass) {
    return field_movement_active();
}

extern "C" JNIEXPORT jboolean JNICALL Java_com_softstar_swd3e_GameRuntime_mainMenuActive(JNIEnv*, jclass) {
    return main_menu_active();
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_GameRuntime_setMovement(
    JNIEnv*, jclass, jint x, jint y, jboolean clear) {
    if (clear) {
        movement.store(kYieldMovement, std::memory_order_relaxed);
        return;
    }
    unsigned direction = 0;
    for (const SwdMoveStep& step : kSteps) {
        if (step.x == x && step.y == y) {
            direction = step.facing + 1;
            break;
        }
    }
    unsigned previous = movement.load(std::memory_order_relaxed);
    while ((previous & kHeldMask) != direction) {
        const unsigned pending = field_movement_active()
            ? (direction ? direction << kPendingShift : previous & kPendingMask) : 0;
        const unsigned next = (previous & kYieldMovement) | pending | direction;
        if (movement.compare_exchange_weak(previous, next, std::memory_order_relaxed)) {
            break;
        }
    }
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_GameRuntime_requestBack(JNIEnv*, jclass) {
    swd_set_back_request(1);
}

extern "C" JNIEXPORT void JNICALL Java_com_softstar_swd3e_GameRuntime_publishAcceleration(
    JNIEnv*, jclass, jfloat x, jfloat y, jfloat z) {
    const std::lock_guard lock(acceleration_mutex);
    acceleration = Acceleration{x, y, z};
}
