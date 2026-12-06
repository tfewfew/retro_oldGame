#include "swd_ghost_food.h"

#include <algorithm>

#include "swd_runtime.h"
#include "swd_scalar_globals.h"

SwdGhostFood* swd_ghost_food_list = nullptr;
SwdGhostFood* swd_ghost_food_selection = nullptr;

namespace {

void ReleaseText(char* text) {
    if (swd_pHelp == reinterpret_cast<uint8_t*>(text)) swd_pHelp = nullptr;
    if (swd_pHelpComplex == reinterpret_cast<uint8_t*>(text)) swd_pHelpComplex = nullptr;
    swd_heap_release(text);
}

void ReleaseFood(SwdGhostFood& food) {
    ReleaseText(food.label);
    ReleaseText(food.description);
    ReleaseText(food.detailed_description);
    for (const auto& spell : food.spells) {
        ReleaseText(spell.label);
        ReleaseText(spell.description);
        ReleaseText(spell.detailed_description);
    }
}

}  // namespace

void swd_clear_ghost_food_list() {
    swd_ghost_food_selection = nullptr;
    if (swd_ghost_food_list) {
        for (uint32_t index = 0; index < SWD_GHOST_FOOD_CAPACITY; ++index) {
            ReleaseFood(swd_ghost_food_list[index]);
        }
        delete[] swd_ghost_food_list;
        swd_ghost_food_list = nullptr;
    }
    swd_ghTotal = 0;
}

void swd_begin_ghost_food_list() {
    swd_ghost_food_list = new SwdGhostFood[SWD_GHOST_FOOD_CAPACITY]{};
}

void swd_sort_ghost_food_list() {
    for (uint32_t first = 0; first < swd_ghTotal; ++first) {
        for (uint32_t next = first + 1; next < swd_ghTotal; ++next) {
            if (swd_ghost_food_list[first].item_id > swd_ghost_food_list[next].item_id) {
                std::swap(swd_ghost_food_list[first], swd_ghost_food_list[next]);
            }
        }
    }
}

SwdGhostFood* swd_find_ghost_food(uint32_t id) {
    for (uint32_t index = 0; index < swd_ghTotal; ++index) {
        auto& food = swd_ghost_food_list[index];
        if (food.item_id == id) return &food;
    }
    return nullptr;
}

void swd_remove_ghost_food(uint32_t id) {
    auto* food = swd_find_ghost_food(id);
    if (!food) return;
    ReleaseFood(*food);
    auto* last = swd_ghost_food_list + --swd_ghTotal;
    std::move(food + 1, last + 1, food);
    *last = {};
    if (swd_ghost_food_selection && swd_ghost_food_selection >= food && swd_ghost_food_selection <= last) {
        swd_ghost_food_selection = nullptr;
    }
}

void swd_select_ghost_food(uint32_t index) {
    swd_ghost_food_selection = swd_ghost_food_list && index < SWD_GHOST_FOOD_CAPACITY ?
        &swd_ghost_food_list[index] : nullptr;
}

uint32_t swd_selected_ghost_food_spell_id(uint32_t index) {
    return swd_ghost_food_selection && index < SWD_GHOST_FOOD_SPELL_COUNT ?
        swd_ghost_food_selection->spells[index].id : UINT32_MAX;
}

uint32_t swd_selected_ghost_food_spell_icon(uint32_t index) {
    return swd_ghost_food_selection && index < SWD_GHOST_FOOD_SPELL_COUNT ?
        swd_ghost_food_selection->spells[index].icon : UINT32_MAX;
}

char* swd_copy_ghost_food_text(const char* text) {
    if (!text) return nullptr;
    auto* copy = static_cast<char*>(swd_allocate_zeroed_buffer(static_cast<int32_t>(swd_text_length(text) + 1)));
    swd_text_copy(copy, text);
    return copy;
}
