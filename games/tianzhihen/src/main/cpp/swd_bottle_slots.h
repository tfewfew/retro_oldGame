#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

enum { SWD_BOTTLE_SLOT_COUNT = 2, SWD_EMPTY_PROPERTY_ID = 0xffdc };

typedef struct SwdBottleSlot {
    char* description;
    uint32_t kind_flags;
    uint16_t item_id;
    uint16_t quantity;
    uint16_t icon_id;
    uint16_t race;
    uint16_t level;
    char name[33];
} SwdBottleSlot;

extern SwdBottleSlot swd_bottle_slots[SWD_BOTTLE_SLOT_COUNT];

void swd_clear_bottle_slots(void);
void swd_release_bottle_description(SwdBottleSlot* slot);
void swd_select_bottle_item(SwdBottleSlot* slot, uint8_t* memory, const uint8_t* item);
uint32_t swd_live_stock_matches_kind(uint16_t race, uint32_t item_flags, uint32_t kind);

#ifdef __cplusplus
}
#endif
