"""Restore the monster compendium's menu state and result selection."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


COMPENDIUM_BINDINGS = {
    0xe06c0: ("pMonster", "swd_compendium.preview", 4,
              ((0xa2814, SWD_GOT_BASE), (0xa2a10, SWD_GOT_BASE), (0xa341c, SWD_GOT_BASE),
               (0xa3538, 0xa343e), (0xa3728, SWD_GOT_BASE))),
    0xe06c4: ("RaceTable", "swd_compendium.monster_races", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa2818, 0xa2cb4, 0xa3410, 0xa372c))),
    0xe06c8: ("IdfiTable", "swd_compendium.seen", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa281c, 0xa2cb8, 0xa3734))),
    0xe06d4: ("Script", "swd_compendium.labels", 64,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa2828, 0xa2a04, 0xa33fc, 0xa3740))),
    0xe06d8: ("cpRaceName", "swd_compendium.monster_names", 256,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa282c, 0xa2a0c, 0xa2ca8, 0xa2dc4, 0xa3024, 0xa3744))),
    0xe06dc: ("ipRaceHead", "swd_compendium.results", 4,
              (*((pc, SWD_GOT_BASE) for pc in (0xa2830, 0xa2ca4, 0xa3028, 0xa340c, 0xa3748,
                                              0xa37d0, 0xa384c, 0xa38c8, 0xa395c, 0xa3d44)),
               (0xa39cc, 0xa397c), (0xa3a40, 0xa39ec))),
    0xe06e0: ("ipRace", "swd_compendium.result_start", 4,
              (*((pc, SWD_GOT_BASE) for pc in (0xa2cc0, 0xa374c, 0xa37d4, 0xa3850, 0xa38cc, 0xa3960, 0xa3d48)),
               (0xa2acc, 0xa2a1e), (0xa39d4, 0xa399a), (0xa3a48, 0xa3a0c))),
}

COMPENDIUM_STATE = """
enum { SWD_COMPENDIUM_MONSTER_COUNT = 512, SWD_COMPENDIUM_RESULT_COUNT = 64 };

typedef struct {
  uint8_t* preview;
  uint8_t monster_races[SWD_COMPENDIUM_MONSTER_COUNT];
  uint8_t seen[SWD_COMPENDIUM_MONSTER_COUNT];
  char* labels[16];
  char* monster_names[SWD_COMPENDIUM_RESULT_COUNT];
  uint32_t results[SWD_COMPENDIUM_RESULT_COUNT];
  uint32_t result_start;
} SwdCompendiumState;

static SwdCompendiumState swd_compendium;

static uint32_t swd_compendium_result(uint32_t index) {
  return index < SWD_COMPENDIUM_RESULT_COUNT ? swd_compendium.results[index] : 0;
}

static uint32_t swd_compendium_name_offset(uint32_t index) {
  return index < SWD_COMPENDIUM_RESULT_COUNT ? swd_game_offset(swd_compendium.monster_names[index]) : 0;
}
"""

PREVIEW_READS = {
    0xa2786: "r0", 0xa2796: "r0", 0xa29d8: "r3", 0xa31e0: "r3", 0xa31ee: "r2",
    0xa3208: "r7", 0xa327a: "r14", 0xa329c: "r14", 0xa32be: "r14", 0xa3338: "r3",
    0xa3352: "r3", 0xa336e: "r3", 0xa3440: "r3", 0xa344a: "r0", 0xa3468: "r2",
    0xa348c: "r3", 0xa35a2: "r0", 0xa35aa: "r0", 0xa35b8: "r1", 0xa35c4: "r3", 0xa35ce: "r3",
}

LABEL_READS = {
    0xa288e: ("r7", 0), 0xa2896: ("r3", 1), 0xa28ae: ("r3", 2), 0xa28c6: ("r3", 3),
    0xa28de: ("r3", 4), 0xa28f6: ("r3", 5), 0xa290e: ("r3", 6), 0xa2926: ("r3", 7),
    0xa293e: ("r3", 8), 0xa2968: ("r3", 9), 0xa298a: ("r3", 10), 0xa29ae: ("r3", 11),
    0xa3102: ("r3", 0), 0xa310e: ("r8", 1), 0xa3120: ("r3", 2), 0xa31b2: ("r0", 0),
    0xa31d0: ("r6", 1), 0xa31f2: ("r0", 2), 0xa3200: ("r8", 3), 0xa3226: ("r11", 4),
    0xa3250: ("r11", 5), 0xa3274: ("r7", 6), 0xa3296: ("r7", 7), 0xa32b8: ("r7", 8),
    0xa32d8: ("r8", 9), 0xa32fe: ("r3", 10), 0xa330c: ("r3", 11), 0xa339a: ("r0", 9),
    0xa33b0: ("r0", 9), 0xa33bc: ("r0", 10), 0xa33c8: ("r0", 11), 0xa33e0: ("r0", 9), 0xa33ee: ("r0", 10),
}

COMPENDIUM_EDITS = {
    **dict.fromkeys((0xa27a4, 0xa27ae, 0xa27ca, 0xa27e4, 0xa27fa,
                     0xa2a1a, 0xa2a20, 0xa2b1a, 0xa2b26, 0xa2b28, 0xa2b2a, 0xa2b2c,
                     0xa2b36, 0xa2b38, 0xa2b3a, 0xa2b78, 0xa2b7a, 0xa2b84, 0xa2b8c,
                     0xa2b98, 0xa2bb6, 0xa2bce, 0xa2bd2, 0xa2bd4, 0xa2bd6, 0xa2bde,
                     0xa2bfc, 0xa2c10, 0xa2c12, 0xa2c18, 0xa2c1e, 0xa2c60, 0xa2c6a,
                     0xa2cc6, 0xa2cca, 0xa2d06, 0xa2d50, 0xa2fde, 0xa31ae, 0xa31b0, 0xa343a,
                     0xa3572, 0xa3576, 0xa3584, 0xa35bc, 0xa35d6, 0xa35dc, 0xa35ec, 0xa3600,
                     0xa3644, 0xa3672, 0xa3686, 0xa368c, 0xa36a6, 0xa36e8, 0xa3700,
                     0xa3788, 0xa379a, 0xa3804, 0xa3816, 0xa3880, 0xa3892, 0xa3914, 0xa3926,
                     0xa3978, 0xa3980, 0xa3990, 0xa3996, 0xa39aa, 0xa39e8, 0xa39f0, 0xa3a02, 0xa3a08, 0xa3a1c,
                     0xa3c9e, 0xa3ca8), ""),
    **{pc: f"{reg} = swd_game_offset(swd_compendium.preview);" for pc, reg in PREVIEW_READS.items()},
    **{pc: f"{reg} = swd_game_offset(swd_compendium.labels[{index}]);"
       for pc, (reg, index) in LABEL_READS.items()},
    0xa279c: "r14 = B + 0xa27a1u; swd_heap_release(swd_compendium.preview); swd_compendium.preview = NULL; r0 = 0;",
    0xa27a6: "r14 = B + 0xa27abu; r0 = 0;",
    0xa27b0: "r14 = B + 0xa27b5u; r0 = 0;",
    0xa27ce: "r14 = B + 0xa27d3u;\nswd_heap_release(swd_compendium.labels[r3]);\n"
             "swd_compendium.labels[r3] = NULL;\nr0 = 0;",
    0xa27e8: "r14 = B + 0xa27edu;\nswd_heap_release(swd_compendium.monster_names[r3]);\n"
             "swd_compendium.monster_names[r3] = NULL;\nr0 = 0;",
    0xa27fc: "r14 = B + 0xa2801u; swd_compendium.result_start = 0; r0 = 0;",
    0xa295c: "r3 = swd_compendium_name_offset(r11);",
    **{pc: f"{register} = swd_compendium_result(swd_compendium.result_start + {index}u);"
       for index, pc in enumerate((0xa2a26, 0xa2a32, 0xa2a3e, 0xa2a4a, 0xa2a56, 0xa2a62,
                                   0xa2a6c, 0xa2a76, 0xa2a7a, 0xa2a84, 0xa2a92, 0xa2a9c,
                                   0xa2aa6, 0xa2ab0, 0xa2aba))
       for register in ("r3" if pc == 0xa2aba else "r1",)},
    0xa2b1c: "r14 = B + 0xa2b21u;\nmemset(swd_compendium.results, 0, sizeof(swd_compendium.results)); r0 = 0;",
    0xa2b30: "for (uint32_t index = 0; index < SWD_COMPENDIUM_RESULT_COUNT; ++index) {\n"
             "  swd_compendium.monster_names[index][0] = '\\0';\n"
             "}",
    0xa2b86: "r5 = (uint32_t)(int32_t)(int8_t)swd_compendium.monster_races[r3];",
    0xa2b8e: "if (r9 < SWD_COMPENDIUM_RESULT_COUNT) swd_compendium.results[r9] = r3;",
    0xa2b9c: "if (r2 < SWD_COMPENDIUM_RESULT_COUNT) swd_compendium.monster_names[r2][0] = (char)r12;",
    0xa2bc6: "if (r9 < SWD_COMPENDIUM_RESULT_COUNT) swd_compendium.results[r9] = r2;",
    0xa2be0: "r2 = (uint32_t)(int32_t)(int8_t)swd_compendium.seen[r8];",
    0xa2bfe: "r2 = swd_compendium_result(r6 >> 2);",
    0xa2c14: "r14 = B + 0xa2c19u;\n"
             "r0 = swd_game_offset(swd_text_copy(swd_compendium.monster_names[r6 >> 2],"
             " (const char*)swd_game_pointer(m, r1)));",
    0xa2c20: "r1 = swd_compendium.seen[r8];",
    0xa2c6c: "swd_compendium.result_start = 0;",
    0xa2cce: "swd_compendium.result_start = (!fz && fn == fv) ? r0 : 0;",
    0xa2d02: "r3 = swd_compendium_name_offset(r8);",
    0xa2d54: "r2 = swd_compendium_name_offset(r8);",
    0xa2fba: "r3 = swd_compendium_name_offset(r9);",
    0xa2fe2: "r3 = swd_compendium_result(r9);",
    0xa31b4: "r2 = swd_compendium_result(r7);",
    0xa31ba: "r2 = r2 < SWD_COMPENDIUM_MONSTER_COUNT ? (uint32_t)(int32_t)(int8_t)swd_compendium.monster_races[r2] : 0;",
    0xa356c: "swd_compendium.preview = swd_game_pointer(m, r0);",
    0xa3586: "r14 = B + 0xa358bu; memset(swd_compendium.monster_races, 0xff, sizeof(swd_compendium.monster_races));",
    0xa35c2: "swd_compendium.monster_races[r3] = (uint8_t)r1;",
    0xa35f0: "r14 = B + 0xa35f5u; memset(swd_compendium.seen, 0, sizeof(swd_compendium.seen));",
    0xa3608: "swd_compendium.seen[r5] = (uint8_t)r0;",
    0xa3640: "swd_compendium.labels[r5] = (char*)swd_game_pointer(m, r0);",
    0xa3648: "swd_compendium.labels[r3][0] = (char)r8;",
    0xa366e: "swd_compendium.monster_names[r5] = (char*)swd_game_pointer(m, r0);",
    0xa3676: "swd_compendium.monster_names[r3][0] = (char)r9;",
    0xa36a2: "swd_compendium.result_start = 0;",
    0xa36a8: "r14 = B + 0xa36adu; memset(swd_compendium.results, 0, sizeof(swd_compendium.results));",
    0xa3708: "r0 = swd_compendium_result(r1);",
    **dict.fromkeys((0xa379e, 0xa381a, 0xa3896, 0xa392a, 0xa39ae, 0xa3a20, 0xa3cae),
                    "r0 = swd_compendium_result(r2);"),
}


def port_compendium_state(lifted, module, got):
    regions = menu_array_regions(module, got, COMPENDIUM_BINDINGS)
    path = lifted / "swd_funcs_022.c"
    source = path.read_text(encoding="utf-8")
    edits = dict(COMPENDIUM_EDITS)
    slots = {symbol for symbol, _, _, _ in COMPENDIUM_BINDINGS.values()}
    pools = {pool for _, _, _, locations in COMPENDIUM_BINDINGS.values() for pool, _ in locations}
    for marker, line in re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M):
        pool = re.match(r"/\* =([0-9a-f]+) \*/", line)
        symbol = re.search(r"/\* (\w+) \*/;", line)
        if (pool and int(pool[1], 16) in pools) or (symbol and symbol[1] in slots):
            edits[int(marker, 16)] = ""
    source = replace_instructions(source, edits)
    start = source.index("\n", source.rindex("#include ")) + 1
    write_changed(path, (source[:start] + COMPENDIUM_STATE + source[start:]).encode("utf-8"))
    return regions
