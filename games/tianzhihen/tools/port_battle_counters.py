"""Use native arrays for battle item, encounter and spell counters."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_COUNTER_BINDINGS = {
    0xdff70: ("KeepCount", "swd_battle_counters.item_uses", 0xff,
              ((0x5bc84, SWD_GOT_BASE), (0x6fd78, SWD_GOT_BASE), (0x716a4, SWD_GOT_BASE),
               (0x805d4, 0x8059c), (0x80a30, 0x809c4))),
    0xdff74: ("StealthNum", "swd_battle_counters.stolen_items", 0x200,
              ((0x5bc8c, SWD_GOT_BASE), (0x5d1dc, SWD_GOT_BASE), (0x646e4, SWD_GOT_BASE))),
    0xdff7c: ("isShowMagicName", "swd_battle_counters.spell_name_flags", 0x14,
              ((0x5bc94, SWD_GOT_BASE), (0x68848, SWD_GOT_BASE), (0x68f80, SWD_GOT_BASE))),
    0xe012c: ("FightCount", "swd_battle_counters.encounters", 0xff,
              ((0x64694, SWD_GOT_BASE), (0x69a34, SWD_GOT_BASE))),
}

LEVEL_UP_BINDINGS = {
    0xe0218: ("Up1", "swd_level_up_attribute_increments", 12, ((0x76d6c, SWD_GOT_BASE),)),
    0xe021c: ("Up", "swd_level_up_resource_increments", 6, ((0x76d78, SWD_GOT_BASE),)),
}

EXPLOSION_BINDINGS = {
    0xe0070: ("bomb", "swd_battle_counters.explosion_state", 0x14, ((0x5e0cc, SWD_GOT_BASE),)),
}

EXPLOSION_ACCESSES = {
    **dict.fromkeys((0x5d7c0, 0x5d7c4, 0x5d7c6, 0x5d844, 0x5d860, 0x5ddb4, 0x5de22, 0x5de5c), ""),
    0x5d7c8: "r3 = r5 < SWD_BATTLE_MONSTER_CAPACITY ? (uint32_t)(int32_t)swd_battle_counters.explosion_state[r5] : 0;",
    0x5d864: "if (r5 < SWD_BATTLE_MONSTER_CAPACITY) swd_battle_counters.explosion_state[r5] = (int8_t)r9;",
    0x5ddb8: "r6 = r5 < SWD_BATTLE_MONSTER_CAPACITY ? (uint32_t)(int32_t)swd_battle_counters.explosion_state[r5] : 0;",
    0x5de24: "if (r5 < SWD_BATTLE_MONSTER_CAPACITY) swd_battle_counters.explosion_state[r5] = (int8_t)r14;",
    0x5de64: "if ((!fz && fn == fv) && r5 < SWD_BATTLE_MONSTER_CAPACITY) "
             "swd_battle_counters.explosion_state[r5] = (int8_t)r6;",
}

LEVEL_UP_ACCESSES = {
    **dict.fromkeys((0x767e0, 0x767ec, 0x76856, 0x76860, 0x76872, 0x76892, 0x7689e, 0x768b0,
                     0x768b8, 0x768c4, 0x76944, 0x76950, 0x76958, 0x76982, 0x769ca, 0x769d2,
                     0x769da, 0x76a08, 0x76a22, 0x76a70, 0x76a78, 0x76a80, 0x76aae, 0x76b06,
                     0x76b0e, 0x76b16, 0x76b40, 0x76b84, 0x76b8c, 0x76b94, 0x76bbe, 0x76c06,
                     0x76c0e, 0x76c16, 0x76c44, 0x76c5a, 0x76c7c, 0x76c7e, 0x76c80, 0x76c82,
                     0x76c88, 0x76c8a, 0x76c8c, 0x76c8e, 0x76c94, 0x76c96, 0x76c98, 0x76c9c,
                     0x76ca0, 0x76ca4), ""),
    0x767f6: "r2 = swd_level_up_attribute_increments[3];",
    0x76820: "r3 = swd_level_up_attribute_increments[2];",
    0x7682a: "r3 = swd_level_up_attribute_increments[3];",
    0x7683a: "swd_level_up_attribute_increments[3] = (uint16_t)r3;",
    0x76894: "swd_level_up_resource_increments[0] = (int16_t)r12;",
    0x768a4: "swd_level_up_resource_increments[1] = (int16_t)r5;",
    0x768b6: "swd_level_up_resource_increments[2] = (int16_t)r0;",
    0x768d4: "swd_level_up_attribute_increments[0] = (uint16_t)r0;",
    0x768da: "swd_level_up_attribute_increments[1] = (uint16_t)r5;",
    0x768ee: "swd_level_up_attribute_increments[2] = (uint16_t)r0;",
    0x768f0: "swd_level_up_attribute_increments[3] = (uint16_t)r1;",
    0x76904: "swd_level_up_attribute_increments[4] = (uint16_t)r0;",
    0x768fe: "swd_level_up_attribute_increments[5] = (uint16_t)r12;",
    0x7695e: "r2 = swd_level_up_attribute_increments[2];",
    0x76984: "r3 = swd_level_up_attribute_increments[1];",
    0x76988: "r3 = swd_level_up_attribute_increments[2];",
    0x769e0: "r2 = (uint32_t)(int32_t)swd_level_up_resource_increments[1];",
    0x76a0a: "r3 = (uint32_t)(int32_t)swd_level_up_resource_increments[0];",
    0x76a14: "r3 = (uint16_t)swd_level_up_resource_increments[1];",
    0x76a2a: "swd_level_up_resource_increments[1] = (int16_t)r3;",
    0x76a86: "r2 = (uint32_t)(int32_t)swd_level_up_resource_increments[0];",
    0x76ab0: "r3 = (uint16_t)swd_level_up_resource_increments[0];",
    0x76abe: "swd_level_up_resource_increments[0] = (int16_t)r3;",
    0x76b1c: "r2 = swd_level_up_attribute_increments[0];",
    0x76b42: "r3 = swd_level_up_attribute_increments[0];",
    0x76b9a: "r2 = swd_level_up_attribute_increments[1];",
    0x76bc0: "r3 = swd_level_up_attribute_increments[0];",
    0x76bc4: "r3 = swd_level_up_attribute_increments[1];",
    0x76c1c: "r2 = (uint32_t)(int32_t)swd_level_up_resource_increments[2];",
    0x76c46: "r3 = (uint32_t)(int32_t)swd_level_up_resource_increments[1];",
    0x76c4e: "r3 = (uint16_t)swd_level_up_resource_increments[2];",
    0x76c62: "swd_level_up_resource_increments[2] = (int16_t)r3;",
    0x76c84: "memset(swd_level_up_resource_increments, 0, sizeof(swd_level_up_resource_increments));",
    0x76c90: "memset(swd_level_up_attribute_increments, 0, sizeof(swd_level_up_attribute_increments));",
    0x76cc8: "swd_level_up_attribute_increments[0] = (uint16_t)r3;",
    0x76cf6: "swd_level_up_attribute_increments[1] = (uint16_t)r3;",
    0x76d16: "swd_level_up_attribute_increments[2] = (uint16_t)r3;",
}

COUNTER_ACCESSES = {
    9: {
        **dict.fromkeys((0x5b1f2, 0x5b21a, 0x5b22a, 0x5b23e, 0x5b260, 0x5b264, 0x5b26a,
                         0x5b26c, 0x5b26e, 0x5b272, 0x5b276, 0x5b278,
                         0x5d046, 0x5d048, 0x5d04c, 0x5d050), ""),
        0x5b21e: "r14 = B + 0x5b223u;\n"
                 "memset(swd_battle_counters.item_uses, 0, sizeof(swd_battle_counters.item_uses));",
        0x5b266: "memset(swd_battle_counters.spell_name_flags, 0, sizeof(swd_battle_counters.spell_name_flags));",
        0x5b27c: "r14 = B + 0x5b281u;\n"
                 "memset(swd_battle_counters.stolen_items, 0, sizeof(swd_battle_counters.stolen_items));",
        0x5d05e: "r2 = r6 < SWD_BATTLE_STEALTH_GROUPS ? swd_battle_counters.stolen_items[r6][r11] : 0;",
        0x5d072: "if ((r6 >> 5) < SWD_BATTLE_STEALTH_GROUPS) {\n"
                 "  swd_battle_counters.stolen_items[r6 >> 5][r6 & 31u] = (uint16_t)r0;\n"
                 "}",
    },
    10: {
        **dict.fromkeys((0x64164, 0x6416a, 0x6416e, 0x64370, 0x64376, 0x64378), ""),
        0x64170: "r1 = r0 - 1u < SWD_BATTLE_ENCOUNTER_CAPACITY ? swd_battle_counters.encounters[r0 - 1u] : 0;",
        0x64384: "r0 = r5 < SWD_BATTLE_STEALTH_GROUPS ? swd_battle_counters.stolen_items[r5][r6 >> 1] : 0;",
        0x64394: "if (r5 < SWD_BATTLE_STEALTH_GROUPS) swd_battle_counters.stolen_items[r5][r6 >> 1] = (uint16_t)r9;",
    },
    11: {
        **dict.fromkeys((0x67e02, 0x67e0a, 0x68bc2, 0x68bd4, 0x68e8a, 0x68e8e, 0x69526, 0x6952e), ""),
        0x67e0c: "r3 = r5 < SWD_BATTLE_MONSTER_CAPACITY ? (uint32_t)(int32_t)swd_battle_counters.spell_name_flags[r5] : 0;",
        0x68512: "if (r5 < SWD_BATTLE_MONSTER_CAPACITY) swd_battle_counters.spell_name_flags[r5] = (int8_t)r3;",
        0x68bd8: "if (r11 < SWD_BATTLE_MONSTER_CAPACITY) swd_battle_counters.spell_name_flags[r11] = (int8_t)r14;",
        0x68e90: "if (r11 < SWD_BATTLE_MONSTER_CAPACITY) swd_battle_counters.spell_name_flags[r11] = (int8_t)r1;",
        0x69536: "r0 = r2 < SWD_BATTLE_ENCOUNTER_CAPACITY ? swd_battle_counters.encounters[r2] : 0;",
        0x6953e: "if (fc && r2 < SWD_BATTLE_ENCOUNTER_CAPACITY) swd_battle_counters.encounters[r2] = (uint8_t)r0;",
    },
    12: {
        **dict.fromkeys((0x6fb20, 0x6fb32, 0x7132c, 0x71338), ""),
        0x6fb36: "r2 = r0 < SWD_BATTLE_ITEM_COUNT_CAPACITY ? swd_battle_counters.item_uses[r0] : 0;",
        0x6fb3c: "if (r0 < SWD_BATTLE_ITEM_COUNT_CAPACITY) swd_battle_counters.item_uses[r0] = (uint8_t)r2;",
        0x7133e: "r5 = r3 < SWD_BATTLE_ITEM_COUNT_CAPACITY ? swd_battle_counters.item_uses[r3] : 0;",
        0x71342: "if (r3 < SWD_BATTLE_ITEM_COUNT_CAPACITY) swd_battle_counters.item_uses[r3] = (uint8_t)r5;",
    },
    15: {
        **dict.fromkeys((0x80590, 0x80598, 0x8059a, 0x809b4, 0x809c0, 0x809c2), ""),
        0x8059c: "r3 = r3 < SWD_BATTLE_ITEM_COUNT_CAPACITY ? swd_battle_counters.item_uses[r3] : 0;",
        0x809c4: "r1 = r0 < SWD_BATTLE_ITEM_COUNT_CAPACITY ? swd_battle_counters.item_uses[r0] : 0;",
    },
}


def battle_counter_regions(module, got, bindings):
    regions = set()
    for slot, (symbol, _, size, pools) in bindings.items():
        record = got[slot]
        if (record.symbol, record.size, read_word(module.initial, record.target, size)) != (symbol, size, 0):
            raise ValueError(f"Unexpected battle counter storage for {symbol}")
        for pool, base in pools:
            if read_word(module.initial, pool, 4) != (slot - base) & 0xffffffff:
                raise ValueError(f"Unexpected battle counter displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool, _ in pools)))
    return regions


def port_level_up_counters(lifted, module, got):
    regions = battle_counter_regions(module, got, LEVEL_UP_BINDINGS)
    path = lifted / "swd_funcs_013.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), LEVEL_UP_ACCESSES)
    declarations = "\nstatic int16_t swd_level_up_resource_increments[3];\nstatic uint16_t swd_level_up_attribute_increments[6];\n"
    start = source.index("\n", source.rindex("#include ")) + 1
    write_changed(path, (source[:start] + declarations + source[start:]).encode("utf-8"))
    return regions


def port_explosion_state(lifted, module, got):
    regions = battle_counter_regions(module, got, EXPLOSION_BINDINGS)
    path = lifted / "swd_funcs_009.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), EXPLOSION_ACCESSES)
    write_changed(path, source.encode("utf-8"))
    return regions


def port_battle_counters(lifted, module, got):
    regions = battle_counter_regions(module, got, BATTLE_COUNTER_BINDINGS)
    for shard, edits in COUNTER_ACCESSES.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_battle_damage.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_battle_damage.h"\n', 1)
        if shard == 9:
            includes_end = source.index("\n", source.rindex("#include "))
            source = source[:includes_end + 1] + "\nSwdBattleCounters swd_battle_counters;\n" + source[includes_end + 1:]
        write_changed(path, source.encode("utf-8"))
    return regions
