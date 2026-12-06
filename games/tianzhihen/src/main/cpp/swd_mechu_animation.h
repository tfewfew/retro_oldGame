#pragma once

#include <stdint.h>

typedef struct SwdMechuFrame {
    uint32_t file_offset;
    uint32_t packed_size;
    uint32_t segment_count;
    uint32_t metadata;
    uint32_t next_packed_size;
    uint32_t next_segment_count;
    uint32_t next_metadata;
    uint32_t frame_number;
    struct SwdMechuFrame* next;
} SwdMechuFrame;

typedef struct {
    uint32_t mode;
    int32_t frame_index;
    uint32_t frame_count;
    uint8_t* frame_buffer;
    uint8_t* packed_frame;
    uint16_t* palette;
    uint16_t* palette_frames;
    uint16_t palette_count;
    uint16_t palette_index;
    SwdMechuFrame head;
    SwdMechuFrame* current;
} SwdMechuAnimation;

extern SwdMechuAnimation swd_mechu;

void swd_clear_mechu_frames(void);
