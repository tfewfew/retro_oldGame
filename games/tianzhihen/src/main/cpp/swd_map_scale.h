#pragma once

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

void swd_reset_map_scale(void);
void swd_import_map_scale(const void* data, size_t size);
int swd_import_map_depth(const void* data, size_t size);
uint32_t swd_map_scale_mode(void);
int32_t swd_map_scale_level(int32_t x, int32_t y);
int32_t swd_map_scale_value(uint32_t level);

#ifdef __cplusplus
}
#endif
