"""Use native map-role pointers in the three depth-sorted row tables."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


ROLE_DRAW_ROWS_SLOT = 0xe0a14
ROLE_DRAW_ROWS_BINDING = "swd_map_objects.role_draw_rows"

ROLE_DRAW_POOLS = {
    0xb942c: SWD_GOT_BASE,
    0xc6218: 0xc61b6,
    0xc8784: 0xc86fa,
    0xccf48: SWD_GOT_BASE,
    0xcdd28: 0xcdcae,
    0xcdd8c: 0xcdd42,
    0xcde3c: 0xcdda0,
    0xceee4: 0xcee7a,
}


MIRROR_ROWS = {
    **dict.fromkeys((0xc61ae, 0xc61b2, 0xc61b4, 0xc61c4, 0xc61d2, 0xc61d6, 0xc6204), ""),
    0xc61e4: "SwdMapRole** bucket = swd_map_role_draw_bucket(0, r5 + 21u);\n"
             "r4 = bucket ? swd_game_offset(*bucket) : 0;",
}

DRAW_ROWS = {
    **dict.fromkeys((0xc86ec, 0xc86f6, 0xc86f8, 0xc8730, 0xc8734, 0xc8764), ""),
    0xc8712: "r11 = 1;",
    0xc873e: "SwdMapRole** bucket = swd_map_role_draw_bucket(r11, r5 + 20u);\n"
             "r4 = bucket ? swd_game_offset(*bucket) : 0;",
    0xc8778: "r11 = 2;",
    0xc877e: "r11 = 0;",
}

UPDATE_ROWS = {
    **dict.fromkeys((0xcdca4, 0xcdcaa, 0xcdcac, 0xcdcb6,
                     0xcdd2e, 0xcdd3e, 0xcdd40, 0xcdd44,
                     0xcdd96, 0xcdd9c, 0xcdd9e, 0xcddac, 0xcddb2), ""),
    0xcdcbe: "SwdMapRole** bucket = swd_map_role_draw_bucket(r1, r6);\n"
             "r4 = bucket ? swd_game_offset(*bucket) : 0;",
    0xcdcdc: "*bucket = (SwdMapRole*)swd_game_pointer(m, r0);",
    0xcdd1e: "if (bucket) { *bucket = (SwdMapRole*)swd_game_pointer(m, r0); }",
    0xcdd4c: "SwdMapRole** bucket = swd_map_role_draw_bucket(r1, r5);\n"
             "r1 = bucket ? swd_game_offset(*bucket) : 0;",
    0xcdd82: "*bucket = (SwdMapRole*)swd_game_pointer(m, r3);",
    0xcdda4: "layer = r1; r7 = r6;",
    0xcddb8: "bucket = swd_map_role_draw_bucket(layer, r7++);\n"
             "r6 = bucket ? swd_game_offset(*bucket) : 0;",
    0xcde00: "*bucket = (SwdMapRole*)swd_game_pointer(m, r4);",
    0xcde20: "*bucket = (SwdMapRole*)swd_game_pointer(m, r4);",
}

RESET_ROWS = {
    **dict.fromkeys((0xcee72, 0xcee76, 0xcee78, 0xcee7a, 0xcee80, 0xcee86,
                     0xcee90, 0xcee92, 0xcee94, 0xcee9a, 0xcee9c, 0xcee9e, 0xceea0,
                     0xceea6, 0xceea8, 0xceeaa, 0xceeac, 0xceeb2, 0xceeb4, 0xceeb6, 0xceeb8,
                     0xceeba, 0xceebc, 0xceebe, 0xceec0, 0xceec4, 0xceec6, 0xceec8, 0xceeca,
                     0xceecc, 0xceece, 0xceed2, 0xceed4, 0xceed6, 0xceed8, 0xceede), ""),
    0xcee7c: "",
    0xcee82: "",
    0xcee88: "",
    0xcee96: "r14 = B + 0xcee9bu;\n"
             "swd_reset_map_role_draw_rows(swd_map_objects.map.height + 40u);",
    0xceea2: "r14 = B + 0xceea7u;",
    0xceeae: "r14 = B + 0xceeb3u;",
    0xceee0: "r0 = 0; EXIT(r14);",
}


def port_map_role_rows(lifted, module, got):
    record = got[ROLE_DRAW_ROWS_SLOT]
    if (record.symbol, record.size, read_word(module.initial, record.target, record.size)) != ("Role_hush", 12, 0):
        raise ValueError("Unexpected map-role row storage")
    for pool, base in ROLE_DRAW_POOLS.items():
        if read_word(module.initial, pool, 4) != (record.offset - base) & 0xffffffff:
            raise ValueError(f"Unexpected map-role row displacement at {pool:#x}")
    edits_by_shard = {
        26: {**dict.fromkeys((0xb929a, 0xb929c, 0xb929e, 0xb92a4, 0xb92a6, 0xb92aa, 0xb92ac), ""),
             0xb92a0: "r14 = B + 0xb92b1u; swd_clear_map_role_draw_rows(); r0 = 0;"},
        28: MIRROR_ROWS,
        29: {**DRAW_ROWS, **dict.fromkeys((0xcc6ea, 0xcc712, 0xcc716, 0xcc71c, 0xcc71e, 0xcc722,
                                          0xcc724, 0xcc72c, 0xcc730, 0xcc734), ""),
             0xcc718: "r14 = B + 0xcc729u; swd_clear_map_role_draw_rows(); r0 = 0;"},
        30: {**UPDATE_ROWS, **RESET_ROWS},
    }
    for shard, edits in edits_by_shard.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        if shard == 30:
            source = source.replace("void swd_f_000cdd90(rc_state *s) {\n",
                                    "void swd_f_000cdd90(rc_state *s) {\n"
                                    "  uint32_t layer;\n  SwdMapRole** bucket;\n", 1)
        write_changed(path, source.encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), *((pool, 4) for pool in ROLE_DRAW_POOLS)}
