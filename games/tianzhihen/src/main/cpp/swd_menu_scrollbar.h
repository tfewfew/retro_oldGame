#pragma once

#include <stdint.h>

typedef struct {
    uint32_t track_top;
    uint32_t thumb_top;
    uint32_t track_bottom;
    uint32_t thumb_bottom;
} SwdMenuScrollbar;

extern SwdMenuScrollbar swd_primary_scrollbar;
extern SwdMenuScrollbar swd_secondary_scrollbar;
extern SwdMenuScrollbar swd_equipment_scrollbar;
