#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// Shared by the current TSW readers, map loaders and renderers.
typedef struct SwdAnimationFrame {
    uint32_t image_offset;
    uint32_t auxiliary_offset;
    uint32_t palette_offset;
    uint16_t width, height;
    uint32_t byte_count;
    uint8_t reserved_14[2];
    uint8_t cache_mode;
    uint8_t reserved_17;
} SwdAnimationFrame;

enum { SWD_TSW_PALETTE_COLORS = 256 };
extern SwdAnimationFrame* swd_tsw_frame_scratch;
extern uint16_t* swd_tsw_palette;

SwdAnimationFrame* swd_find_cached_animation(uint16_t file_id, uint16_t image_id);
SwdAnimationFrame* swd_prepare_cached_animation(uint8_t* memory, uint16_t file_id, uint16_t image_id);
void swd_publish_cached_animation(SwdAnimationFrame* frame);
void swd_discard_cached_animation(uint8_t* memory, SwdAnimationFrame* frame);

#ifdef __cplusplus
}
#endif
