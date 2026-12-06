#pragma once

#include <stdint.h>

typedef struct SwdLineInput SwdLineInput;

typedef struct {
    SwdLineInput* family_name;
    SwdLineInput* given_name;
    SwdLineInput* pet_name;
    SwdLineInput* focus;
} SwdNameInputs;

extern SwdNameInputs swd_name_inputs;

enum { SWD_MENU_ATTRIBUTE_COUNT = 20 };
extern int8_t swd_menu_attribute_values[SWD_MENU_ATTRIBUTE_COUNT];
extern uint32_t swd_equipment_menu_slide_x;

enum { SWD_MAGIC_MENU_ITEM_KIND_COUNT = 0x380 };
extern uint8_t swd_magic_menu_item_kinds[SWD_MAGIC_MENU_ITEM_KIND_COUNT];
extern uint32_t swd_magic_menu_visible_count;

static inline uint32_t swd_magic_menu_item_kind(uint32_t index) {
    return index < SWD_MAGIC_MENU_ITEM_KIND_COUNT ? swd_magic_menu_item_kinds[index] : 4;
}

static inline void swd_set_magic_menu_item_kind(uint32_t index, uint8_t kind) {
    if (index < SWD_MAGIC_MENU_ITEM_KIND_COUNT) swd_magic_menu_item_kinds[index] = kind;
}
