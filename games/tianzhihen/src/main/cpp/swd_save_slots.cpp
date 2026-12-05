#include <map>

#include "swd_game_objects.h"
#include "swd_runtime.h"

namespace {
std::map<std::int32_t, SwdSaveSlot*> slots;
}

extern "C" SwdSaveSlot* swd_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    return slot != slots.end() ? slot->second : nullptr;
}

extern "C" void swd_set_save_slot(std::int32_t index, SwdSaveSlot* slot) {
    slots.insert_or_assign(index, slot);
}

extern "C" void swd_discard_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    if (slot != slots.end()) {
        swd_heap_release(slot->second);
        slots.erase(slot);
    }
}
