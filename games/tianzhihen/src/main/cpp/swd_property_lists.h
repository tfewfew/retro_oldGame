#pragma once

#include "swd_game_objects.h"

#ifdef __cplusplus
extern "C" {
#endif

extern SwdItemProperty* swd_primary_inventory;
enum {
    SWD_EQUIPMENT_SLOTS_PER_ROLE = 16,
    SWD_EQUIPPED_ITEM_COUNT = SWD_MENU_MEMBER_CAPACITY * SWD_EQUIPMENT_SLOTS_PER_ROLE,
};
extern SwdItemProperty* swd_equipped_items[SWD_EQUIPPED_ITEM_COUNT];
extern SwdItemProperty* swd_equipment_items;
extern SwdItemProperty* swd_live_stock_items;
extern SwdItemProperty* swd_rejected_equipment_items;
extern SwdItemProperty* swd_store_staging_items;
extern SwdItemProperty* swd_store_items;
extern SwdItemProperty* swd_store_item_cursor;
extern SwdItemProperty* swd_magic_menu_item_cursor;
extern SwdItemProperty* swd_magic_menu_items;
extern SwdItemProperty* swd_inventory_menu_cursor;
extern SwdItemProperty* swd_inventory_menu_items;

enum { SWD_ROLE_MAGIC_LIST_COUNT = 4 };
extern SwdItemProperty* swd_role_magic_heads[SWD_ROLE_MAGIC_LIST_COUNT];

SwdItemProperty* swd_property_at(uint8_t* memory, SwdItemProperty* first, int32_t index);
SwdItemProperty* swd_find_property(uint8_t* memory, SwdItemProperty* first, uint32_t id);
SwdItemProperty* swd_unlink_property(uint8_t* memory, SwdItemProperty** head, uint32_t id);
void swd_merge_property_counts(uint8_t* memory, SwdItemProperty* first);
void swd_reset_battle_item_cursor(SwdBattleInventory* inventory);
SwdItemProperty* swd_advance_battle_item_cursor(uint8_t* memory, SwdBattleInventory* inventory);
uint32_t swd_count_properties(uint8_t* memory, SwdItemProperty* first);
uint32_t swd_count_properties_up_to(uint8_t* memory, SwdItemProperty* first, uint32_t limit);
SwdItemProperty* swd_clone_properties(uint8_t* memory, SwdItemProperty* first);
void swd_clear_properties(uint8_t* memory, SwdItemProperty** first);
SwdItemProperty* swd_filter_equipment_items(uint8_t* memory, SwdItemProperty* first,
                                            uint32_t type_flags, uint32_t member_index);
SwdItemProperty* swd_return_equipment_items(uint8_t* memory, SwdItemProperty* items, SwdItemProperty* stock);
void swd_clear_equipment_rejections(uint8_t* memory);
SwdItemProperty* swd_filter_live_stock(uint8_t* memory, SwdItemProperty* stock, uint32_t kind);
SwdItemProperty* swd_return_live_stock(uint8_t* memory, SwdItemProperty* stock);
void swd_sort_live_stock(uint8_t* memory);
void swd_clear_store_items(uint8_t* memory);
void swd_begin_store_items(uint8_t* memory);
void swd_collect_store_items(uint8_t* memory, uint32_t store_type);
void swd_select_store_item(uint8_t* memory, int32_t index);
uint32_t swd_count_visible_store_items(uint8_t* memory);
void swd_unlink_store_item(uint8_t* memory, SwdItemProperty* previous, SwdItemProperty* next);
void swd_insert_inventory_menu_item(uint8_t* memory, SwdItemProperty* item);
SwdItemProperty* swd_collect_magic_menu_items(uint8_t* memory, SwdItemProperty* first);
uint32_t swd_count_magic_menu_rows(uint8_t* memory);
void swd_reset_role_magic_lists(uint8_t* memory);
void swd_clear_role_magic_lists(uint8_t* memory);

#ifdef __cplusplus
}
#endif
