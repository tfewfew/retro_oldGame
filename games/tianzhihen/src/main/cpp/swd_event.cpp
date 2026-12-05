#include "swd_event.h"

#include <SDL_log.h>

#include "swd_aot.h"
#include "swd_input.h"

namespace {
// The engine can suspend a translated function at a call and resume at a
// different entry address. The current event belongs to the game thread.
thread_local SDL_Event current_event{};

void LogEvent(const SDL_Event& event) {
    switch (event.type) {
        case SDL_KEYDOWN:
        case SDL_KEYUP:
            SDL_Log("Keyboard event %#x: %s, scancode %d, modifiers %#x",
                    event.type, SDL_GetKeyName(event.key.keysym.sym),
                    static_cast<int>(event.key.keysym.scancode),
                    static_cast<unsigned>(event.key.keysym.mod));
            break;
        case SDL_MOUSEMOTION:
            SDL_Log("Mouse motion at %d,%d (%+d,%+d)", event.motion.x, event.motion.y,
                    event.motion.xrel, event.motion.yrel);
            break;
        case SDL_MOUSEBUTTONDOWN:
        case SDL_MOUSEBUTTONUP:
            SDL_Log("Mouse event %#x: button %u at %d,%d", event.type,
                    static_cast<unsigned>(event.button.button), event.button.x, event.button.y);
            break;
        case SDL_WINDOWEVENT:
            SDL_Log("Window event %u for %u", static_cast<unsigned>(event.window.event),
                    event.window.windowID);
            break;
        default:
            SDL_Log("SDL event %#x", event.type);
            break;
    }
}
}  // namespace

extern "C" const SDL_Event* swd_current_event() {
    return &current_event;
}

extern "C" int swd_poll_game_event() {
    swd::ApplyPendingVolume();
    const int available = SDL_PollEvent(&current_event);
    if (available && current_event.type == SDL_KEYDOWN && !current_event.key.repeat) {
        swd_record_main_menu_key(current_event.key.keysym.scancode);
    }
    if (available && current_event.type == SDL_DROPFILE) {
        // The game has no file-drop action.
        SDL_free(current_event.drop.file);
        current_event.drop.file = nullptr;
    }
    return available;
}

extern "C" int swd_handle_common_event(const SDL_Event* event, int log_event) {
    if (log_event) {
        LogEvent(*event);
    }
    if (event->type == SDL_QUIT) {
        return 1;
    }
    if (event->type == SDL_WINDOWEVENT && event->window.event == SDL_WINDOWEVENT_CLOSE) {
        return SDL_GetWindowFromID(event->window.windowID) != nullptr;
    }
    if (event->type == SDL_KEYDOWN && event->key.keysym.scancode == SDL_SCANCODE_RETURN) {
        const auto modifiers = event->key.keysym.mod;
        if (modifiers & (KMOD_CTRL | KMOD_ALT)) {
            if (auto* window = SDL_GetWindowFromID(event->key.windowID)) {
                const bool fullscreen = SDL_GetWindowFlags(window) & SDL_WINDOW_FULLSCREEN;
                const Uint32 mode = fullscreen ? 0 :
                    (modifiers & KMOD_CTRL ? SDL_WINDOW_FULLSCREEN : SDL_WINDOW_FULLSCREEN_DESKTOP);
                SDL_SetWindowFullscreen(window, mode);
                return fullscreen;
            }
        }
    }
    return 0;
}
