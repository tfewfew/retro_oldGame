#pragma once

#include <stdint.h>

#include "swd_game_objects.h"

enum { SWD_BATTLE_DAMAGE_CAPACITY = 30 };

// Item and spell records can embed the effect at an unaligned address.
typedef struct __attribute__((packed, may_alias)) {
    uint8_t reserved_00[4];
    uint32_t effect_flags;
    uint32_t secondary_flags;
    uint8_t reserved_0c[2];
    uint16_t effect_parameter;
    uint8_t reserved_10[10];
    uint16_t status_flags;
    uint16_t effect_kind;
    uint8_t reserved_1e[12];
    uint8_t duration;
    uint8_t reserved_2b;
} SwdAttackEffect;

typedef struct {
    uint32_t hp[SWD_BATTLE_DAMAGE_CAPACITY];
    uint32_t mp[SWD_BATTLE_DAMAGE_CAPACITY];
    uint32_t tp[SWD_BATTLE_DAMAGE_CAPACITY];
    uint32_t hit;
    uint32_t secondary_hit;
    uint16_t healed_mp;
    uint16_t healed_tp;
    uint32_t display_y[SWD_BATTLE_DAMAGE_CAPACITY];
    uint32_t display_order[SWD_BATTLE_DAMAGE_CAPACITY];
    // The ordering scan also marks its healing-result sentinel.
    uint8_t display_order_used[SWD_BATTLE_DAMAGE_CAPACITY + 1];
    uint32_t monster_order[SWD_BATTLE_MONSTER_CAPACITY];
} SwdBattleDamage;

typedef struct {
    uint16_t* mp;
    uint16_t* tp;
} SwdHealingOutputs;

typedef struct {
    uint8_t* first;
    uint8_t* second;
} SwdBattleScriptOutputs;

typedef struct {
    int16_t x, y;
} SwdCurvePoint;

extern SwdBattleDamage swd_battle_damage;
extern uint16_t swd_monster_ai_commands[SWD_BATTLE_MONSTER_CAPACITY];

enum {
    SWD_BATTLE_ITEM_COUNT_CAPACITY = 255,
    SWD_BATTLE_ENCOUNTER_CAPACITY = 255,
    SWD_BATTLE_STEALTH_GROUPS = 8,
    SWD_BATTLE_STEALTH_GROUP_SIZE = 32,
};

typedef struct {
    uint8_t item_uses[SWD_BATTLE_ITEM_COUNT_CAPACITY];
    uint8_t encounters[SWD_BATTLE_ENCOUNTER_CAPACITY];
    uint16_t stolen_items[SWD_BATTLE_STEALTH_GROUPS][SWD_BATTLE_STEALTH_GROUP_SIZE];
    int8_t spell_name_flags[SWD_BATTLE_MONSTER_CAPACITY];
    int8_t explosion_state[SWD_BATTLE_MONSTER_CAPACITY];
} SwdBattleCounters;

extern SwdBattleCounters swd_battle_counters;

typedef struct {
    uint32_t x;
    uint32_t y;
} SwdBattleAnimationMarker;

typedef struct {
    uint32_t x;
    uint32_t y;
    uint32_t width;
    uint32_t height;
} SwdBattleWindow;

enum { SWD_BATTLE_ANIMATION_MARKER_COUNT = 4 };
extern SwdBattleAnimationMarker swd_battle_animation_markers[SWD_BATTLE_ANIMATION_MARKER_COUNT];
extern SwdBattleWindow swd_battle_window;

static inline uint32_t swd_battle_display_y(uint32_t index) {
    if (index < SWD_BATTLE_DAMAGE_CAPACITY) {
        return swd_battle_damage.display_y[index];
    }
    // The original ordering loop compares a word containing both healing results.
    if (index == SWD_BATTLE_DAMAGE_CAPACITY) {
        return (uint32_t)swd_battle_damage.healed_tp | (uint32_t)swd_battle_damage.healed_mp << 16;
    }
    return 0;
}
