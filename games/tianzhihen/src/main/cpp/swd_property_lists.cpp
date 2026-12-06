#include "swd_property_lists.h"

#include <memory>

#include "rc_runtime.h"
#include "swd_bottle_slots.h"
#include "swd_runtime.h"

SwdItemProperty* swd_primary_inventory = nullptr;
SwdItemProperty* swd_equipped_items[SWD_EQUIPPED_ITEM_COUNT] = {};
SwdItemProperty* swd_equipment_items = nullptr;
SwdItemProperty* swd_live_stock_items = nullptr;
SwdItemProperty* swd_rejected_equipment_items = nullptr;
SwdItemProperty* swd_store_staging_items = nullptr;
SwdItemProperty* swd_store_items = nullptr;
SwdItemProperty* swd_store_item_cursor = nullptr;
SwdItemProperty* swd_magic_menu_item_cursor = nullptr;
SwdItemProperty* swd_magic_menu_items = nullptr;
SwdItemProperty* swd_inventory_menu_cursor = nullptr;
SwdItemProperty* swd_inventory_menu_items = nullptr;
SwdItemProperty* swd_role_magic_heads[SWD_ROLE_MAGIC_LIST_COUNT] = {};

namespace {

bool store_cursor_before_first = false;

// The list owns native pointers. Nodes shared with the inventory retain their encoded links.
SwdItemProperty* NextProperty(uint8_t* memory, const SwdItemProperty* item) {
    const auto next = rc_ld32(reinterpret_cast<const uint8_t*>(item));
    return reinterpret_cast<SwdItemProperty*>(swd_game_pointer(memory, next));
}

void SetNextProperty(SwdItemProperty* item, SwdItemProperty* next) {
    rc_st32(reinterpret_cast<uint8_t*>(item), swd_game_offset(next));
}

uint16_t PropertyId(const SwdItemProperty* item) {
    return item ? static_cast<uint16_t>(rc_ld16(reinterpret_cast<const uint8_t*>(item) + 4)) : 0;
}

void ReleaseProperty(uint8_t* memory, SwdItemProperty* item) {
    const auto description = rc_ld32(reinterpret_cast<const uint8_t*>(item) + 0xb0);
    swd_heap_release(swd_game_pointer(memory, description));
    swd_heap_release(item);
}

uint32_t StoreItemRank(const SwdItemProperty* item) {
    if (!item) return 0;
    const auto flags = rc_ld32(reinterpret_cast<const uint8_t*>(item) + 0x2c);
    if (flags & 0x400u) return 0x800u;
    if (flags & 0x200u) return flags >> 24;
    if (flags & 0x100u) return 1;
    return flags << 16;
}

template <typename Rank>
void InsertProperty(uint8_t* memory, SwdItemProperty*& head, SwdItemProperty* item, Rank rank_of) {
    const auto rank = rank_of(item);
    auto* next = head;
    SwdItemProperty* previous = nullptr;
    while (next && (rank_of(next) < rank || rank_of(previous) >= rank)) {
        previous = next;
        next = NextProperty(memory, next);
    }
    SetNextProperty(item, next);
    if (previous) {
        SetNextProperty(previous, item);
    } else {
        head = item;
    }
}

template <typename Matches, typename Rank>
SwdItemProperty* MoveMatchingProperties(uint8_t* memory, SwdItemProperty* first,
                                       SwdItemProperty*& selected, Matches matches, Rank rank_of) {
    selected = nullptr;
    SwdItemProperty* previous = nullptr;
    for (auto* item = first; item;) {
        auto* next = NextProperty(memory, item);
        if (matches(reinterpret_cast<uint8_t*>(item))) {
            if (previous) {
                SetNextProperty(previous, next);
            } else {
                first = next;
            }
            InsertProperty(memory, selected, item, rank_of);
        } else {
            previous = item;
        }
        item = next;
    }
    return first;
}

}  // namespace

SwdItemProperty* swd_property_at(uint8_t* memory, SwdItemProperty* first, int32_t index) {
    while (first && index > 0) {
        first = NextProperty(memory, first);
        --index;
    }
    return first;
}

SwdItemProperty* swd_find_property(uint8_t* memory, SwdItemProperty* first, uint32_t id) {
    for (auto* item = first; item; item = NextProperty(memory, item)) {
        if ((PropertyId(item) & 0x3fffu) == id) {
            return item;
        }
    }
    return nullptr;
}

SwdItemProperty* swd_unlink_property(uint8_t* memory, SwdItemProperty** head, uint32_t id) {
    SwdItemProperty* previous = nullptr;
    for (auto* item = *head; item; item = NextProperty(memory, item)) {
        if (PropertyId(item) == id) {
            auto* next = NextProperty(memory, item);
            if (previous) {
                SetNextProperty(previous, next);
            } else {
                *head = next;
            }
            return item;
        }
        previous = item;
    }
    return nullptr;
}

void swd_merge_property_counts(uint8_t* memory, SwdItemProperty* first) {
    for (auto* item = first; item; item = NextProperty(memory, item)) {
        auto* record = reinterpret_cast<uint8_t*>(item);
        const auto count = static_cast<int16_t>(rc_ld16(record + 8) + rc_ld16(record + 10));
        rc_st16(record + 8, count > 99 ? 99 : count);
        rc_st16(record + 10, 0);
        rc_st32(record + 0x2c, rc_ld32(record + 0x2c) & ~0x8000u);
    }
}

void swd_reset_battle_item_cursor(SwdBattleInventory* inventory) {
    inventory->item_cursor = nullptr;
    inventory->item_cursor_before_first = 1;
}

SwdItemProperty* swd_advance_battle_item_cursor(uint8_t* memory, SwdBattleInventory* inventory) {
    if (inventory->item_cursor_before_first) {
        inventory->item_cursor = swd_primary_inventory;
        inventory->item_cursor_before_first = 0;
    } else if (inventory->item_cursor) {
        inventory->item_cursor = NextProperty(memory, inventory->item_cursor);
    }
    return inventory->item_cursor;
}

uint32_t swd_count_properties(uint8_t* memory, SwdItemProperty* first) {
    return swd_count_properties_up_to(memory, first, UINT32_MAX);
}

uint32_t swd_count_properties_up_to(uint8_t* memory, SwdItemProperty* first, uint32_t limit) {
    uint32_t count = 0;
    for (auto* item = first; item && count < limit; item = NextProperty(memory, item)) {
        ++count;
    }
    return count;
}

void swd_clear_properties(uint8_t* memory, SwdItemProperty** first) {
    while (*first) {
        auto* item = *first;
        *first = NextProperty(memory, item);
        ReleaseProperty(memory, item);
    }
}

SwdItemProperty* swd_clone_properties(uint8_t* memory, SwdItemProperty* first) {
    constexpr int32_t record_size = 0xb4;
    SwdItemProperty* reversed = nullptr;
    try {
        for (auto* item = first; item; item = NextProperty(memory, item)) {
            const auto* source = reinterpret_cast<const uint8_t*>(item);
            const auto* description = reinterpret_cast<const char*>(swd_game_pointer(memory, rc_ld32(source + 0xb0)));
            const auto bytes = static_cast<int32_t>(swd_text_length(description) + 1);
            std::unique_ptr<uint8_t, decltype(&swd_heap_release)> copy(
                static_cast<uint8_t*>(swd_allocate_zeroed_buffer(record_size)), swd_heap_release);
            std::unique_ptr<char, decltype(&swd_heap_release)> copy_description(
                static_cast<char*>(swd_allocate_zeroed_buffer(bytes)), swd_heap_release);
            swd_text_copy(copy_description.get(), description);
            memcpy(copy.get(), source, record_size);
            rc_st32(copy.get() + 0xb0, swd_game_offset(copy_description.get()));
            auto* new_item = reinterpret_cast<SwdItemProperty*>(copy.get());
            SetNextProperty(new_item, reversed);
            reversed = new_item;
            copy_description.release();
            copy.release();
        }
    } catch (...) {
        swd_clear_properties(memory, &reversed);
        throw;
    }
    return reversed;
}

SwdItemProperty* swd_filter_equipment_items(uint8_t* memory, SwdItemProperty* first,
                                            uint32_t type_flags, uint32_t member_index) {
    const auto member = member_index < 3 ? swd_menu_members.ids[member_index] : -1;
    const uint32_t member_flag = member >= 0 && member < 4 ? 0x8000u >> member : 0;
    return MoveMatchingProperties(memory, first, swd_equipment_items,
        [type_flags, member_flag](const uint8_t* record) {
            const auto item_type = rc_ld32(record + 0x2c) & ~0x8000u;
            const auto allowed_members = rc_ld16(record + 0x46);
            return (item_type & type_flags) == type_flags && (allowed_members & member_flag);
        }, PropertyId);
}

SwdItemProperty* swd_return_equipment_items(uint8_t* memory, SwdItemProperty* items, SwdItemProperty* stock) {
    while (items) {
        auto* next = NextProperty(memory, items);
        if (PropertyId(items) == SWD_EMPTY_PROPERTY_ID) {
            swd_heap_release(items);
        } else {
            SetNextProperty(items, stock);
            stock = items;
        }
        items = next;
    }
    return stock;
}

void swd_clear_equipment_rejections(uint8_t* memory) {
    swd_clear_properties(memory, &swd_rejected_equipment_items);
}

SwdItemProperty* swd_filter_live_stock(uint8_t* memory, SwdItemProperty* stock, uint32_t kind) {
    return MoveMatchingProperties(memory, stock, swd_live_stock_items, [kind](const uint8_t* record) {
        const auto race = static_cast<uint16_t>(rc_ld16(record + 0x62));
        return swd_live_stock_matches_kind(race, rc_ld32(record + 0x2c), kind) != 0;
    }, PropertyId);
}

SwdItemProperty* swd_return_live_stock(uint8_t* memory, SwdItemProperty* stock) {
    auto* item = swd_live_stock_items;
    swd_live_stock_items = nullptr;
    swd_live_stock_cursor = nullptr;
    while (item) {
        auto* next = NextProperty(memory, item);
        if (PropertyId(item) == SWD_EMPTY_PROPERTY_ID) {
            ReleaseProperty(memory, item);
        } else {
            SetNextProperty(item, stock);
            stock = item;
        }
        item = next;
    }
    return stock;
}

void swd_sort_live_stock(uint8_t* memory) {
    auto* item = swd_live_stock_items;
    swd_live_stock_items = nullptr;
    while (item) {
        auto* next = NextProperty(memory, item);
        InsertProperty(memory, swd_live_stock_items, item, PropertyId);
        item = next;
    }
}

void swd_clear_store_items(uint8_t* memory) {
    swd_store_item_cursor = nullptr;
    store_cursor_before_first = false;
    swd_clear_properties(memory, &swd_store_items);
}

void swd_begin_store_items(uint8_t* memory) {
    swd_clear_store_items(memory);
    store_cursor_before_first = true;
}

void swd_collect_store_items(uint8_t* memory, uint32_t store_type) {
    const bool selling = (store_type & 3u) == 1u;
    swd_store_staging_items = MoveMatchingProperties(memory, swd_store_staging_items, swd_store_items,
        [selling](uint8_t* record) {
            rc_st16(record + 6, 0);
            return !selling || (rc_ld16(record + 0x52) != 0 && !(rc_ld32(record + 0x2c) & 0x40u));
        }, StoreItemRank);
}

void swd_select_store_item(uint8_t* memory, int32_t index) {
    swd_store_item_cursor = swd_property_at(memory, swd_store_items, index);
    store_cursor_before_first = false;
}

uint32_t swd_count_visible_store_items(uint8_t* memory) {
    const uint32_t leading_row = store_cursor_before_first ? 1 : 0;
    auto* item = store_cursor_before_first ? swd_store_items : swd_store_item_cursor;
    return leading_row + swd_count_properties_up_to(memory, item, 12 - leading_row);
}

void swd_unlink_store_item(uint8_t* memory, SwdItemProperty* previous, SwdItemProperty* next) {
    auto* removed = previous ? NextProperty(memory, previous) : swd_store_items;
    if (swd_store_item_cursor == removed) swd_store_item_cursor = next;
    if (previous) {
        SetNextProperty(previous, next);
    } else {
        swd_store_items = next;
    }
}

void swd_insert_inventory_menu_item(uint8_t* memory, SwdItemProperty* item) {
    InsertProperty(memory, swd_inventory_menu_items, item, PropertyId);
}

SwdItemProperty* swd_collect_magic_menu_items(uint8_t* memory, SwdItemProperty* first) {
    return MoveMatchingProperties(memory, first, swd_magic_menu_items, [](const uint8_t* record) {
        const auto race = rc_ld16(record + 0x62);
        return race == 17 || race == 20;
    }, PropertyId);
}

uint32_t swd_count_magic_menu_rows(uint8_t* memory) {
    uint32_t rows = 0;
    bool half_row = false;
    for (auto* item = swd_magic_menu_items; item; item = NextProperty(memory, item)) {
        const auto flags = rc_ld32(reinterpret_cast<const uint8_t*>(item) + 0x2c);
        if (!half_row && !(flags & 0x80u)) {
            half_row = true;
        } else {
            ++rows;
            half_row = false;
        }
    }
    return rows;
}

void swd_reset_role_magic_lists(uint8_t* memory) {
    for (auto* head : swd_role_magic_heads) {
        if (!head) continue;
        auto* first = NextProperty(memory, head);
        SetNextProperty(head, nullptr);
        swd_clear_properties(memory, &first);
    }
}

void swd_clear_role_magic_lists(uint8_t* memory) {
    for (auto& head : swd_role_magic_heads) swd_clear_properties(memory, &head);
}
