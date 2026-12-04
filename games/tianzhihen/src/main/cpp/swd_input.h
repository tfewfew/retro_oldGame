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

#ifdef __cplusplus
}
#endif
