#include "swd_bottle_slots.h"

#include "rc_runtime.h"
#include "swd_runtime.h"

SwdBottleSlot swd_bottle_slots[SWD_BOTTLE_SLOT_COUNT]{};

void swd_release_bottle_description(SwdBottleSlot* slot) {
    swd_heap_release(slot->description);
    slot->description = nullptr;
}

void swd_clear_bottle_slots() {
    for (auto& slot : swd_bottle_slots) {
        swd_release_bottle_description(&slot);
        slot = {};
    }
}

void swd_select_bottle_item(SwdBottleSlot* slot, uint8_t* memory, const uint8_t* item) {
    // Inventory nodes outside the bottle still use the original property record.
    SwdBottleSlot selection{};
    selection.item_id = static_cast<uint16_t>(rc_ld16(item + 0x04));
    selection.quantity = 1;
    selection.kind_flags = rc_ld32(item + 0x2c);
    selection.icon_id = static_cast<uint16_t>(rc_ld16(item + 0x60));
    selection.race = static_cast<uint16_t>(rc_ld16(item + 0x62));
    selection.level = static_cast<uint16_t>(rc_ld16(item + 0x64));
    memcpy(selection.name, item + 0x0c, sizeof(selection.name) - 1);
    if (selection.item_id != SWD_EMPTY_PROPERTY_ID) {
        const auto* text = reinterpret_cast<const char*>(
            swd_game_pointer(memory, rc_ld32(item + 0xb0)));
        const auto length = swd_text_length(text);
        selection.description = static_cast<char*>(swd_allocate_zeroed_buffer(static_cast<int32_t>(length + 1)));
        swd_text_copy(selection.description, text);
    }
    swd_release_bottle_description(slot);
    *slot = selection;
}

uint32_t swd_live_stock_matches_kind(uint16_t race, uint32_t item_flags, uint32_t kind) {
    if (race > 14 && race != 21) {
        return 0;
    }
    switch (kind) {
    case 0:
        return (item_flags & 0x101fu) != 0;
    case 1:
        return (item_flags & 0x700u) != 0;
    case 2:
        return (item_flags & 0x800u) != 0;
    default:
        return 0;
    }
}
