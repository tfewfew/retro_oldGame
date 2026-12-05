#include <map>
#include <memory>
#include <new>

#include "swd_game_objects.h"
#include "swd_runtime.h"

namespace {
std::map<std::int32_t, SwdSaveSlot*> slots;

// The save reader and preview retain the numeric offsets through the status.
static_assert(offsetof(SwdSaveSlot, party_preview) == 0x4 &&
              offsetof(SwdSaveSlot, status) == 0x34 &&
              offsetof(SwdSaveSlot, thumbnail_pixels) == 0x298);

void ClearSaveSlot(SwdSaveSlot& slot) {
    swd_heap_release(slot.thumbnail_pixels);
    swd_heap_release(slot.timestamp_text);
    swd_heap_release(slot.location_text);
    swd_heap_release(slot.progress_data);
    swd_heap_release(slot.play_time_text);
    slot = {};
}
}

extern "C" SwdSaveSlot* swd_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    return slot != slots.end() ? slot->second : nullptr;
}

extern "C" SwdSaveSlot* swd_prepare_save_slot(std::int32_t index) {
    if (auto* slot = swd_save_slot(index)) {
        ClearSaveSlot(*slot);
        return slot;
    }
    auto* storage = swd_allocate_or_throw(sizeof(SwdSaveSlot));
    std::unique_ptr<SwdSaveSlot, decltype(&swd_heap_release)> slot(
        new (storage) SwdSaveSlot{}, swd_heap_release);
    slots.emplace(index, slot.get());
    return slot.release();
}

extern "C" void swd_discard_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    if (slot != slots.end()) {
        ClearSaveSlot(*slot->second);
        swd_heap_release(slot->second);
        slots.erase(slot);
    }
}
