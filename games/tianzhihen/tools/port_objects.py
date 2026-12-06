"""Use native pointer fields in water, font and effect objects."""
import re

from port_events import replace_instructions


WATER_OBJECT_SIZES = (0x5cf6a, 0x636a0, 0x900ba, 0xbf07c)
OBJECT_GLOBALS = {
    "swd_head_water": (0xbf0c8, 0xc9386, 0xcd84a),
    "swd_main_effect": (
        0x57642, 0x57a28, 0x57ac8, 0x57d9e, 0x597c8, 0x5b59e, 0x5d2fa, 0x5d36e,
        0x6049e, 0x80e36, 0x8140e, 0x81682, 0x81aae, 0x81ba0, 0x81e1e,
        0x8c3ba, 0x8dbf6, 0x8eefe, 0x8f91e, 0x8f96e, 0x9219e, 0x922ac,
        0x92bf4, 0x92e54, 0x936f6, 0x93b2c, 0x93c46, 0x97650,
    ),
}
WATER_READS = {
    0x460a8: ("r0", "r0", "pixels"),
    0x460d4: ("r5", "r0", "depths"),
    0x4612e: ("r4", "r0", "pixels"),
    0x46162: ("r4", "r0", "pixels"),
    0x461d2: ("r5", "r0", "depths"),
    0x46344: ("r3", "r11", "depths"),
    0x46500: ("r3", "r11", "depths"),
}
WATER_LINK_CHANGES = {
    0xbd088: {
        0xbf0d0: "",
        0xbf0d2: "((SwdWater*)(m + r5))->next = swd_head_water->next;",
        0xbf0d4: "swd_head_water->next = (SwdWater*)(m + r5);",
    },
    0xc9380: {
        0xc9388: "r4 = swd_game_offset(swd_head_water->next);",
        0xc93aa: "r3 = swd_game_offset(((const SwdWater*)(m + r4))->next);",
        0xc93ae: "((SwdWater*)(m + r6))->next = (SwdWater*)swd_game_pointer(m, r3);",
        0xc93b0: "r7 = r3;",
        0xc93c6: "r4 = swd_game_offset(((const SwdWater*)(m + r4))->next);",
    },
    0xcd844: {
        0xcd84c: "r4 = swd_game_offset(swd_head_water->next);",
        0xcd850: "r3 = swd_game_offset(((const SwdWater*)(m + r4))->next);",
        0xcd854: "swd_head_water->next = (SwdWater*)swd_game_pointer(m, r3);",
        0xcd860: "r4 = swd_game_offset(swd_head_water->next);",
    },
}
FONT_CHANGES = {
    0x48570: {
        0x4858c: "swd_release_font_rows((SwdFont*)(m + r4));",
        **dict.fromkeys((0x4858e, 0x48590, 0x48594, 0x48596), ""),
    },
    0x4859c: {
        0x485a0: "swd_release_font_pixels((SwdFont*)(m + r4));",
        **dict.fromkeys((0x485a2, 0x485a4, 0x485a8, 0x485aa), ""),
    },
    0x48760: {0x48768: ""},
    0x4916c: {
        0x491a8: "r2 = ((const SwdFont*)(m + r8))->row_positions[r3 >> 2];",
        0x491ac: "",
        0x491d0: "",
        0x491d8: "r0 = ((const SwdFont*)(m + r8))->row_positions[r7 >> 2];",
        0x491dc: "r1 = ((const SwdFont*)(m + r8))->row_positions[r10 >> 2];",
    },
}
EFFECT_CHANGES = {
    0x466a4: {
        0x466a8: "swd_release_effect_pixels((SwdEffect*)(m + r4));",
        **dict.fromkeys((0x466ac, 0x466ae, 0x466b2, 0x466b4), ""),
    },
    0x466bc: {
        0x466c4: "swd_release_effect_rows((SwdEffect*)(m + r4));",
        **dict.fromkeys((0x466c8, 0x466ca, 0x466ce, 0x466d0, 0x466d4,
                         0x466d8, 0x466da, 0x466de, 0x466e0), ""),
    },
    0x466e8: {
        0x466f0: "swd_release_effect_rows((SwdEffect*)(m + r4));",
        **dict.fromkeys((0x466f4, 0x466f6, 0x466fa, 0x466fc, 0x46700,
                         0x46704, 0x46706, 0x4670a, 0x4670c), ""),
    },
    0x46714: {
        0x4672a: "((SwdEffect*)(m + r5))->fly_pixels = (uint16_t*)swd_game_pointer(m, r0);",
    },
    0x5972c: {0x5991a: "r2 = sizeof(SwdEffect);"},
    0x6b398: {0x6b3a0: "r0 = swd_game_offset(((const SwdBattleField*)(m + r0))->effect);"},
}
EFFECT_FIELDS = {"40": "fly_rows", "44": "screen_rows", "68": "fly_pixels"}
NATIVE_STRING_ENTRIES = (0x2fecc, 0x303c8, 0x30438, 0x30488, 0x30538)
REMOVED_STRING_ENTRIES = (0x2ff28, 0x3002c, 0x30064, 0x30138, 0x301f0)
GHOST_STATE_TEXT_SLOT = 0xe0414
GHOST_STATE_TEXT_BINDING = "swd_ghost_state_text"
GHOST_STATE_TEXT_STORES = (
    0x9cd18, 0x9cd22, 0x9cd2c, 0x9cd36, 0x9cd40, 0x9cd4a, 0x9cd54,
    0x9cd5e, 0x9cd68, 0x9cd72, 0x9cd7c, 0x9cd86, 0x9cd90, 0x9cd9a,
)


def port_string_db(source, address, resumes):
    if address == 0x9cd08:
        return replace_instructions(source, {
            0x9cd12: "",
            0x9cd14: "",
            0x9cd16: "",
            **{pc: f"{GHOST_STATE_TEXT_BINDING}[{index}] = (const char*)swd_game_pointer(m, r0);"
               for index, pc in enumerate(GHOST_STATE_TEXT_STORES)},
        })
    if address != 0x305ec:
        return source
    resumes.update((0x308d1, 0x309cd))
    start = source.index("L_30868: RC_BLOCK(")
    end = source.index("L_308e4: RC_BLOCK(", start)
    source = source[:start] + """L_30868: RC_BLOCK(0x30868u);
  r12 = LD32(r13 + 0x18u);
  r3 = 0;
  if (!swd_insert_string((int32_t)r10, (char*)swd_game_pointer(m, r9))) {
    swd_heap_release(r9);
    goto L_3092a;
  }
  r2 = 1;
  r9 = 0;
  goto L_306c8;
""" + source[end:]
    start = source.index("L_3098a: RC_BLOCK(")
    end = source.index("L_309e2: RC_BLOCK(", start)
    return source[:start] + """L_3098a: RC_BLOCK(0x3098au);
  r5 = LD32(r13 + 0x44u);
  swd_set_string((int32_t)r10, (char*)swd_game_pointer(m, r5));
  r3 = 0;
  r2 = 1;
  goto L_306c8;
""" + source[end:]


def port_game_object_source(source, address):
    changes = {**FONT_CHANGES.get(address, {}), **EFFECT_CHANGES.get(address, {}),
               **WATER_LINK_CHANGES.get(address, {})}
    for field, sites in OBJECT_GLOBALS.items():
        for pc in sites:
            if f"/*{pc:x}*/" not in source:
                continue
            load = re.search(rf"/\*{pc:x}\*/ (r\d+) = LD32\([^\n]+\);", source)
            if not load:
                raise ValueError(f"Unexpected load of {field} at {pc:#x}")
            changes[pc] = f"{load[1]} = swd_game_offset({field});"
    for pc in WATER_OBJECT_SIZES:
        if f"/*{pc:x}*/" in source:
            changes[pc] = "r0 = sizeof(SwdWater); NZ(r0);"
    for pc, (target, owner, field) in WATER_READS.items():
        if f"/*{pc:x}*/" in source:
            pattern = rf"/\*{pc:x}\*/ {target} = LD32\(\({owner} \+ 0x(?:20|24)u\)\);"
            if not re.search(pattern, source):
                raise ValueError(f"Unexpected water field access at {pc:#x}")
            changes[pc] = f"{target} = swd_game_offset(((const SwdWater*)(m + {owner}))->{field});"
    source = replace_instructions(source, changes)
    if 0x466A4 <= address < 0x48570:
        source = re.sub(
            r"LD32\(\((r\d+) \+ 0xb(40|44|68)u\)\)",
            lambda match: f"swd_game_offset(((const SwdEffect*)(m + {match[1]}))->{EFFECT_FIELDS[match[2]]})",
            source)
    return source
