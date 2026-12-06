"""Use native property cursors in the bottle and equipment menus."""

import re

from port_battle_roll_menu import instruction
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


LIVE_STOCK_CURSOR_BINDINGS = {
    0xe0748: ("pStock", "swd_live_stock_cursor", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa4658, 0xa4938, 0xa4b40, 0xa4be4, 0xa4c88,
                                                 0xa4d2c, 0xa4dd0, 0xa4e84, 0xa4f34, 0xa5bf0, 0xa6710))),
}

EQUIPMENT_HELP_BINDINGS = {
    0xe07ac: ("chprop", "swd_equipment_help_item", 4,
              ((0xa7ab0, SWD_GOT_BASE), (0xa8384, SWD_GOT_BASE), (0xa8b94, SWD_GOT_BASE), (0xa8c98, SWD_GOT_BASE))),
}

EQUIPMENT_CURSOR_BINDINGS = {
    0xe077c: ("pprop", "swd_equipment_item_cursor", 4,
              ((0xa68b4, 0xa688a),
               *((pc, SWD_GOT_BASE) for pc in (0xa694c, 0xa6a10, 0xa7ad8, 0xa836c, 0xa846c, 0xa854c,
                                               0xa8628, 0xa8700, 0xa885c, 0xa8b88)))),
}

FIND_ENTRY = 0xa03d8
FIND = "swd_select_property_cursor"
WINDOW_ENTRY = 0xa08e8
WINDOW = "swd_recalculate_property_window"
CURSOR = "swd_live_stock_cursor"


def set_cursor(register):
    return f"{CURSOR} = (SwdItemProperty*)swd_game_pointer(m, {register});"


def read_cursor(register):
    return f"{register} = swd_game_offset({CURSOR});"


def call_with_cursor(function, entry, resume):
    return (f"r14 = B + {resume | 1:#x}u; "
            f"CALL_WITH_OUTPUT({function}, B + {entry | 1:#x}u, B + {resume | 1:#x}u, &{CURSOR});")


def native_cursor_entry(source, entry, name):
    old_signature = f"void swd_f_{entry:08x}(rc_state *s) {{"
    return source.replace(old_signature, old_signature + f"\n  {name}(s, NULL);\n}}\n\n"
                          f"void {name}(rc_state *s, SwdItemProperty** cursor) {{", 1)


def port_cursor_consumers(source):
    source = native_cursor_entry(source, FIND_ENTRY, FIND)
    source = native_cursor_entry(source, WINDOW_ENTRY, WINDOW)
    resume = "  if (rc_entry_offset(s, B) != 0xa08e8u)"
    source = source.replace(resume, resume + "\n    memcpy(&cursor, sp, sizeof(cursor));\n" + resume, 1)
    return replace_instructions(source, {
        0xa03dc: "if (!cursor) { ST32(r2, r1); }",
        0xa03ea: "if (!cursor) { ST32(r2, r3); }",
        0xa03f0: "if (cursor) *cursor = (SwdItemProperty*)swd_game_pointer(m, r1);\nEXIT(r14);",
        0xa08e8: instruction(source, 0xa08e8) + "\nsp -= sizeof(cursor);\nmemcpy(sp, &cursor, sizeof(cursor));",
        0xa08ee: "r4 = LD32(sp + 0x24u + sizeof(cursor));",
        0xa08f6: "r9 = LD32(sp + 0x20u + sizeof(cursor));",
        0xa08fc: "r6 = cursor ? 0u : LD32(sp + 0x28u + sizeof(cursor));",
        0xa092c: "r14 = B + 0xa0931u; CALL_WITH_OUTPUT(swd_select_property_cursor, B + 0xa03d9u, B + 0xa0931u, cursor);",
        0xa0930: "r0 = cursor ? swd_game_offset(*cursor) : LD32(r6);",
        0xa0942: "sp += sizeof(cursor);\n" + instruction(source, 0xa0942),
    })


def port_live_stock_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, LIVE_STOCK_CURSOR_BINDINGS)
    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    write_changed(path, port_cursor_consumers(source).encode("utf-8"))

    path = lifted / "swd_funcs_022.c"
    edits = {
        **dict.fromkeys((0xa461c, 0xa4634, 0xa4676, 0xa4700, 0xa4ac6, 0xa4acc, 0xa4ace, 0xa4b86, 0xa4b8c,
                         0xa4b90, 0xa4c2a, 0xa4c30, 0xa4c34, 0xa4cce, 0xa4cd4, 0xa4cd8, 0xa4d72, 0xa4d78,
                         0xa4d7c, 0xa4e10, 0xa4e40, 0xa4e42, 0xa4ec0, 0xa4ef2, 0xa4ef4, 0xa5a50, 0xa5a64,
                         0xa5a66, 0xa5a76, 0xa6142, 0xa6146), ""),
        0xa4636: set_cursor("r6"),
        0xa4708: set_cursor("r1"),
        0xa478e: f"r14 = B + 0xa4793u; swd_heap_release({CURSOR}); {CURSOR} = NULL; r0 = 0;",
        0xa47ac: set_cursor("r3"),
        0xa47ba: set_cursor("r2"),
        0xa482c: set_cursor("r3"),
        **{pc: read_cursor("r0") for pc in (0xa472a, 0xa4784, 0xa483e, 0xa4ad6, 0xa4b96, 0xa4c3a,
                                            0xa4cde, 0xa4d82, 0xa5a6c)},
        **{pc: read_cursor("r1") for pc in (0xa4736, 0xa4748, 0xa4758, 0xa4764)},
        0xa4772: read_cursor("r3"),
        0xa614a: read_cursor("r4"),
        **{pc: call_with_cursor(FIND, FIND_ENTRY, resume) for pc, resume in (
            (0xa4ad0, 0xa4ad4), (0xa4b92, 0xa4b96), (0xa4c36, 0xa4c3a),
            (0xa4cda, 0xa4cde), (0xa4d7e, 0xa4d82), (0xa5a68, 0xa5a6c),
        )},
        **{pc: call_with_cursor(WINDOW, WINDOW_ENTRY, resume) for pc, resume in (
            (0xa4e44, 0xa4e48), (0xa4ef6, 0xa4efa), (0xa5a8c, 0xa5a90),
        )},
    }
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))
    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x193208u|0xfffffa70u|pStock)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy live stock cursor in {path.name}")
    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8").replace("extern uint32_t swd_base;",
                                                        "struct SwdItemProperty;\nextern uint32_t swd_base;", 1)
    for entry, name in ((FIND_ENTRY, FIND), (WINDOW_ENTRY, WINDOW)):
        declaration = f"void swd_f_{entry:08x}(rc_state *s);\n"
        source = source.replace(declaration, declaration + f"void {name}(rc_state *s, struct SwdItemProperty** cursor);\n", 1)
    write_changed(decls, source.encode("utf-8"))
    return regions


def port_equipment_help_item(lifted, module, got):
    regions = menu_array_regions(module, got, EQUIPMENT_HELP_BINDINGS)
    edits = {
        22: {
            **dict.fromkeys((0xa72e0, 0xa72ee, 0xa72f0, 0xa77f4, 0xa77f6, 0xa7928,
                             0xa792e, 0xa7934, 0xa7936, 0xa7948, 0xa7a4a, 0xa7a54, 0xa7a56,
                             0xa7a5a, 0xa7a68, 0xa7a70, 0xa7a76, 0xa7a84, 0xa7a88), ""),
            0xa77f8: "if (!swd_equipment_help_item) goto L_a7804;",
            0xa77fa: "r0 = rc_ld32((const uint8_t*)swd_equipment_help_item + 0xb0u);",
            0xa793a: "swd_equipment_help_item = (SwdItemProperty*)swd_game_pointer(m, r3);",
            0xa794a: "if (!swd_equipment_help_item) { RC_TICK(); goto L_a72f2; }",
            0xa794e: "r2 = rc_ld16((const uint8_t*)swd_equipment_help_item + 0x4u);",
            0xa7a64: "swd_equipment_help_item = (SwdItemProperty*)swd_game_pointer(m, r3);",
            0xa7a78: "r14 = B + 0xa7a7du;\n"
                     "CALL_WITH_OUTPUT(swd_select_property_cursor, B + 0xa03d9u, B + 0xa7a7du, &swd_equipment_help_item);",
        },
        23: {
            **dict.fromkeys((0xa82a6, 0xa82de, 0xa8a5e, 0xa8a6c, 0xa8be4, 0xa8bf0), ""),
            0xa82e6: "swd_equipment_help_item = NULL;",
            0xa8a72: "swd_equipment_help_item = NULL;",
            0xa8bf6: "swd_equipment_help_item = NULL;",
        },
    }
    for shard, replacements in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        write_changed(path, replace_instructions(source, replacements).encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x1934d4u|0xfffffad4u|chprop)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipment help pointer in {path.name}")
    return regions


def port_equipment_item_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, EQUIPMENT_CURSOR_BINDINGS)
    edits = {
        22: {
            **dict.fromkeys((0xa6884, 0xa6886, 0xa6888, 0xa6916, 0xa691e, 0xa69a4, 0xa69b4,
                             0xa74a4, 0xa74ac, 0xa7920, 0xa792a, 0xa7930, 0xa7a6c), ""),
            0xa688a: "r3 = swd_game_offset(swd_equipment_item_cursor);",
            0xa6920: "swd_equipment_item_cursor = (SwdItemProperty*)swd_game_pointer(m, r2);",
            0xa69b6: "swd_equipment_item_cursor = NULL;",
            0xa74b0: "r4 = swd_game_offset(swd_equipment_item_cursor);",
            0xa793a: "swd_equipment_help_item = swd_equipment_item_cursor;",
            0xa7a72: "r1 = swd_game_offset(swd_equipment_item_cursor);",
        },
        23: {
            **dict.fromkeys((0xa824e, 0xa8268, 0xa83c8, 0xa83ce, 0xa83d2, 0xa84ac, 0xa84b2,
                             0xa84b6, 0xa858c, 0xa8592, 0xa8596, 0xa8668, 0xa866e, 0xa8672,
                             0xa87fa, 0xa8800, 0xa8804, 0xa89e4, 0xa89f2, 0xa89f6), ""),
            0xa826a: "swd_equipment_item_cursor = NULL;",
            **{pc: (f"r14 = B + {resume:#x}u; "
                    f"CALL_WITH_OUTPUT(swd_select_property_cursor, B + 0xa03d9u, B + {resume:#x}u, "
                    "&swd_equipment_item_cursor);")
               for pc, resume in ((0xa83d6, 0xa83db), (0xa84ba, 0xa84bf), (0xa859a, 0xa859f),
                                  (0xa8676, 0xa867b), (0xa8806, 0xa880b), (0xa89f8, 0xa89fd))},
            **dict.fromkeys((0xa83dc, 0xa84c0, 0xa85a0, 0xa867c, 0xa880e, 0xa89fe),
                            "r0 = swd_game_offset(swd_equipment_item_cursor);"),
        },
    }
    for shard, replacements in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        write_changed(path, replace_instructions(source, replacements).encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x1934ecu|0xfffffaa4u|pprop)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipment item cursor in {path.name}")
    return regions
