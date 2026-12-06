#include "swd_fame.h"

#include <algorithm>
#include <cstring>

#include "swd_runtime.h"

SwdFameList swd_encounter_counts{};
SwdFameList swd_weapon_fame{};
SwdFameList swd_item_fame{};

namespace {

constexpr size_t section_header_size = 10;
constexpr size_t entry_size = 14;
constexpr uint16_t encounter_limit = 20;

uint16_t Read16(const uint8_t* data) {
    return uint16_t(data[0]) | uint16_t(data[1]) << 8;
}

void Write16(uint8_t* data, uint16_t value) {
    data[0] = uint8_t(value);
    data[1] = uint8_t(value >> 8);
}

struct FameLookup {
    SwdFameEntry* entry;
    bool inserted;
};

SwdFameEntry* Append(SwdFameList& list, SwdFameEntry& tail, uint16_t id) {
    auto* entry = static_cast<SwdFameEntry*>(swd_allocate_zeroed_buffer(sizeof(SwdFameEntry)));
    entry->id = id;
    tail.next = entry;
    ++list.sentinel.id;
    return entry;
}

FameLookup FindOrInsert(SwdFameList& list, SwdFameEntry* entry, uint16_t id) {
    while (entry->id != id) {
        if (!entry->next)
            return {Append(list, *entry, id), true};
        entry = entry->next;
    }
    return {entry, false};
}

const SwdFameEntry* Find(const SwdFameList& list, uint16_t id) {
    for (auto* entry = &list.sentinel; entry; entry = entry->next) {
        if (entry->id == id)
            return entry;
    }
    return nullptr;
}

uint16_t TruncateFameValue(float value) {
    if (value != value)
        return 0;
    if (double(value) >= double(INT32_MAX))
        return UINT16_MAX;
    return uint16_t(int32_t(value));
}

}  // namespace

uint16_t swd_encounter_count(uint16_t id) {
    const auto* entry = Find(swd_encounter_counts, id);
    return entry ? entry->value.amount : 0;
}

void swd_add_encounter_count(uint16_t id, uint16_t count) {
    auto& value = FindOrInsert(swd_encounter_counts, &swd_encounter_counts.sentinel, id).entry->value.amount;
    if (value < encounter_limit)
        value += count;
}

void swd_set_encounter_count(uint16_t id, uint16_t count) {
    auto* entry = FindOrInsert(swd_encounter_counts, &swd_encounter_counts.sentinel, id).entry;
    entry->value.amount = std::min(count, encounter_limit);
}

int16_t swd_record_weapon_use(uint16_t id, uint16_t limit, uint16_t bonus) {
    const auto [entry, inserted] = FindOrInsert(swd_weapon_fame, &swd_weapon_fame.sentinel, id);
    auto& value = entry->value;
    value.amount = inserted ? 1 : std::min(uint16_t(value.amount + 1), limit);
    const float ratio = float(value.amount) / float(limit);
    value.percentage = TruncateFameValue(ratio * 100.0f);
    return int16_t(TruncateFameValue(ratio * float(bonus)));
}

const SwdFameEntry* swd_find_item_fame(uint16_t id) {
    return Find(swd_item_fame, id);
}

SwdFameEntry* swd_append_item_fame(SwdFameEntry* tail, uint16_t id) {
    return Append(swd_item_fame, *tail, id);
}

SwdFameEntry* swd_add_item_experience(SwdFameEntry* from, uint16_t id, uint16_t limit, uint16_t award) {
    const auto [entry, inserted] = FindOrInsert(swd_item_fame, from, id);
    auto& value = entry->value;
    if (!value.mastered) {
        value.amount = inserted ? award : std::min(uint16_t(value.amount + award), limit);
        value.percentage = TruncateFameValue(float(value.amount) / float(limit) * 100.0f);
        if (inserted && limit == 0) {
            value.amount = 0;
            value.percentage = 100;
            value.mastered = 1;
        }
    }
    return entry;
}

void swd_clear_fame_list(SwdFameList* list) {
    auto* entry = list->sentinel.next;
    while (entry) {
        auto* next = entry->next;
        swd_heap_release(entry);
        entry = next;
    }
    *list = {};
}

size_t swd_write_fame_section(uint8_t* output, const SwdFameList* list) {
    std::memset(output, 0, section_header_size);
    auto* cursor = output + section_header_size;
    for (const auto* entry = list->sentinel.next; entry; entry = entry->next) {
        Write16(cursor, entry->id);
        Write16(cursor + 2, entry->value.amount);
        Write16(cursor + 4, entry->value.percentage);
        Write16(cursor + 6, entry->value.mastered);
        Write16(cursor + 8, entry->value.experience_to_next_level);
        Write16(cursor + 10, entry->value.level);
        std::memcpy(cursor + 12, entry->saved_fields, sizeof(entry->saved_fields));
        cursor += entry_size;
    }
    const size_t size = cursor - output;
    if (list->sentinel.id) {
        Write16(output, uint16_t(size));
        Write16(output + 2, uint16_t(size >> 16));
        Write16(output + 4, list->sentinel.id);
    }
    return size;
}

size_t swd_read_fame_section(const uint8_t* input, size_t size, SwdFameList* list) {
    if (size < section_header_size)
        return 0;
    const uint16_t count = Read16(input + 4);
    const size_t encoded_size = section_header_size + size_t(count) * entry_size;
    if (encoded_size > size)
        return 0;

    SwdFameList loaded{};
    auto** tail = &loaded.sentinel.next;
    const auto* cursor = input + section_header_size;
    for (unsigned i = 0; i < count; ++i, cursor += entry_size) {
        auto* entry = static_cast<SwdFameEntry*>(swd_try_zeroed_buffer(sizeof(SwdFameEntry)));
        if (!entry) {
            swd_clear_fame_list(&loaded);
            return 0;
        }
        entry->id = Read16(cursor);
        entry->value.amount = Read16(cursor + 2);
        entry->value.percentage = Read16(cursor + 4);
        entry->value.mastered = Read16(cursor + 6);
        entry->value.experience_to_next_level = Read16(cursor + 8);
        entry->value.level = Read16(cursor + 10);
        std::memcpy(entry->saved_fields, cursor + 12, sizeof(entry->saved_fields));
        *tail = entry;
        tail = &entry->next;
    }
    loaded.sentinel.id = count;
    swd_clear_fame_list(list);
    *list = loaded;
    return encoded_size;
}
