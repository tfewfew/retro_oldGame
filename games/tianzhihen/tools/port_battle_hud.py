"""Use named objects for the battle render bounds and its animation markers."""

import re

from port_battle_counters import battle_counter_regions
from port_events import replace_instructions
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_HUD_BINDINGS = {
    0xdffb0: ("WinRect", "swd_battle_window", 16,
              tuple((pc, SWD_GOT_BASE) for pc in
                    (0x5bcec, 0x5d1d0, 0x5ff94, 0x61aac, 0x626e4, 0x63454, 0x63fb8, 0x66298, 0x677dc))),
    0xdffd0: ("Ani_Mark", "swd_battle_animation_markers", 32,
              tuple((pc, SWD_GOT_BASE) for pc in (0x5bd3c, 0x69db8, 0x7cddc))),
}

WINDOW_READS = {
    9: (0x5cfd6, 0x5cfd8, 0x5d020, 0x5d022, 0x5fc84, 0x5fcc0),
    10: (0x619ce, 0x619d0, 0x61b8a, 0x61b8c, 0x628a2, 0x628a4, 0x62bdc, 0x62bde,
         0x6357e, 0x63580, 0x63614, 0x63616, 0x6368a, 0x6368c, 0x6387a, 0x6387c,
         0x63946, 0x63948, 0x63ade, 0x63ae0, 0x63b9c, 0x63b9e, 0x63c88, 0x63c8a,
         0x63e72, 0x63e74, 0x63f36, 0x63f38),
    11: (0x66136, 0x66138, 0x6622e, 0x66230, 0x66f58, 0x66f5a, 0x67304, 0x67306,
         0x673c8, 0x673ca, 0x67428, 0x6742a, 0x67484, 0x67486, 0x6754a, 0x6754c,
         0x675a8, 0x675aa, 0x67608, 0x6760a, 0x67670, 0x67672, 0x676ea, 0x676ec,
         0x6772a, 0x6772c, 0x67796, 0x67798),
}

HUD_EDITS = {
    9: {
        **dict.fromkeys((0x5b53e, 0x5b548, 0x5fc70, 0x5b7f4, 0x5b85e, 0x5b862, 0x5b8c6), ""),
        0x5b54a: "r14 = B + 0x5b54fu;\nswd_battle_window = (SwdBattleWindow){r1, r2, r3, r5};",
        **{pc: f"swd_battle_animation_markers[{index}].{axis} = {value};"
           for index, (x, y) in enumerate((((0x5b7fc, "r7"), (0x5b802, "r5")),
                                           ((0x5b804, "r0"), (0x5b806, "r1")),
                                           ((0x5b808, "r2"), (0x5b80a, "r3")),
                                           ((0x5b80c, "r14"), (0x5b810, "r7"))))
           for axis, (pc, value) in (("x", x), ("y", y))},
        0x5b8ce: "r1 = r6 < SWD_BATTLE_ANIMATION_MARKER_COUNT ? swd_battle_animation_markers[r6].x : 0;",
        0x5b8da: "if (r6 < SWD_BATTLE_ANIMATION_MARKER_COUNT) swd_battle_animation_markers[r6].x = r1;",
    },
    10: {},
    11: {
        0x69cbe: "",
        0x69cc2: "r1 = r2 < SWD_BATTLE_ANIMATION_MARKER_COUNT ? swd_battle_animation_markers[r2].x : 0;",
        0x69cc6: "r2 = r2 < SWD_BATTLE_ANIMATION_MARKER_COUNT ? swd_battle_animation_markers[r2].y : 0;",
    },
    14: {
        0x7ca0e: "r2 = (r9 >> 3) < SWD_BATTLE_ANIMATION_MARKER_COUNT ? swd_battle_animation_markers[r9 >> 3].x : 0;",
        0x7ca18: "if ((r9 >> 3) < SWD_BATTLE_ANIMATION_MARKER_COUNT) swd_battle_animation_markers[r9 >> 3].x = r2;",
    },
}


def port_battle_hud(lifted, module, got):
    regions = battle_counter_regions(module, got, BATTLE_HUD_BINDINGS)
    pool_pcs = {pool for _, _, _, pools in BATTLE_HUD_BINDINGS.values() for pool, _ in pools}
    for shard, overrides in HUD_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        edits = dict(overrides)
        for marker, line in re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M):
            pc = int(marker, 16)
            pool = re.match(r"/\* =([0-9a-f]+) \*/", line)
            if ("/* WinRect */" in line or "/* Ani_Mark */" in line
                    or (pool and int(pool[1], 16) in pool_pcs)):
                edits[pc] = ""
            if pc in WINDOW_READS.get(shard, ()):
                load = re.fullmatch(r"(r\d+) = LD32\(\(r\d+ \+ 0x([8c])u\)\);", line)
                if load is None:
                    raise ValueError(f"Unexpected battle window read at {pc:#x}")
                field = "width" if load[2] == "8" else "height"
                edits[pc] = f"{load[1]} = swd_battle_window.{field};"
        source = replace_instructions(source, edits)
        start = source.index("\n", source.rindex("#include ")) + 1
        additions = '#include "swd_battle_damage.h"\n' if '#include "swd_battle_damage.h"' not in source else ""
        if shard == 9:
            additions += ("\nSwdBattleWindow swd_battle_window;\n"
                          "SwdBattleAnimationMarker swd_battle_animation_markers[SWD_BATTLE_ANIMATION_MARKER_COUNT];\n")
        write_changed(path, (source[:start] + additions + source[start:]).encode("utf-8"))
    return regions
