#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

enum { SWD_GHOST_FOOD_CAPACITY = 1000, SWD_GHOST_FOOD_SPELL_COUNT = 5 };

typedef struct {
    uint32_t id;
    uint32_t icon;
    char* label;
    char* description;
    char* detailed_description;
} SwdGhostFoodSpell;

typedef struct {
    uint32_t item_id;
    uint32_t race;
    uint32_t subtype;
    int32_t quantity;
    char* label;
    char* description;
    char* detailed_description;
    SwdGhostFoodSpell spells[SWD_GHOST_FOOD_SPELL_COUNT];
} SwdGhostFood;

extern SwdGhostFood* swd_ghost_food_list;
extern SwdGhostFood* swd_ghost_food_selection;

void swd_clear_ghost_food_list(void);
void swd_begin_ghost_food_list(void);
void swd_sort_ghost_food_list(void);
SwdGhostFood* swd_find_ghost_food(uint32_t id);
void swd_remove_ghost_food(uint32_t id);
void swd_select_ghost_food(uint32_t index);
uint32_t swd_selected_ghost_food_spell_id(uint32_t index);
uint32_t swd_selected_ghost_food_spell_icon(uint32_t index);
char* swd_copy_ghost_food_text(const char* text);

#ifdef __cplusplus
}
#endif
