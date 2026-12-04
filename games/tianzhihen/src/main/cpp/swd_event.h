#pragma once

#include <SDL_events.h>

#ifdef __cplusplus
extern "C" {
#endif

const SDL_Event* swd_current_event(void);
int swd_poll_game_event(void);
int swd_handle_common_event(const SDL_Event* event, int log_event);

#ifdef __cplusplus
}
#endif
