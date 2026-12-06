"""Give the inventory menu a native cursor for property selection."""

import re

from port_events import replace_instructions
from port_equipment_list import COUNT_NAME
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


INVENTORY_MENU_CURSOR_BINDINGS = {
    0xe08e4: ("propPtr", "swd_inventory_menu_cursor", 4,
              ((0xb0264, 0xb0192),
               *((pc, SWD_GOT_BASE) for pc in (0xaed64, 0xaeef0, 0xaf058, 0xaf1b0, 0xafe7c,
                                               0xb04c4, 0xb0670, 0xb0778, 0xb14f0, 0xb1dc0)))),
}
INVENTORY_MENU_ITEMS_BINDINGS = {
    0xe08e8: ("TypeHead", "swd_inventory_menu_items", 0xb4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xaed68, 0xaeef4, 0xaf05c, 0xaf1b4, 0xafe5c,
                                                0xb03f0, 0xb04b4, 0xb0678, 0xb06f8, 0xb0994, 0xb0aa8,
                                                0xb0d48, 0xb14e8, 0xb1cc4, 0xb1db0))),
}


def port_inventory_menu_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, INVENTORY_MENU_CURSOR_BINDINGS)
    cursor = "swd_inventory_menu_cursor"
    direct_calls = {0xaeca8, 0xaee44, 0xaefb8, 0xaf120}
    window_calls = {0xb0f72, 0xb0ff2, 0xb11b0}
    for shard, dead, read, write, calls in (
        (24, (0xaec96, 0xaec9e, 0xaeca4, 0xaee32, 0xaee3a, 0xaee40, 0xaefa6, 0xaefae, 0xaefb4,
              0xaf10e, 0xaf116, 0xaf11c, 0xaf40e, 0xaf412, 0xb0188, 0xb018e, 0xb0190,
              0xb044c, 0xb0478, 0xb0540, 0xb054e, 0xb0714, 0xb0736,
              0xb0f3a, 0xb0f6e, 0xb0f70, 0xb0fd2, 0xb0fde, 0xb0fe6,
              0xb118a, 0xb11aa, 0xb11ae, 0xb1432, 0xb143c),
         {0xaecac: "r0", 0xaee48: "r0", 0xaefbc: "r0", 0xaf124: "r0", 0xaf414: "r3", 0xb019c: "r1"},
         {0xb0482: "r7", 0xb0558: "r4", 0xb073e: "r5"}, window_calls),
        (25, (0xb1d3a, 0xb1d64, 0xb1d68), {}, {}, (0xb1d6a,)),
    ):
        edits = dict.fromkeys(dead, "")
        edits.update({pc: f"{register} = swd_game_offset({cursor});" for pc, register in read.items()})
        edits.update({pc: f"{cursor} = (SwdItemProperty*)swd_game_pointer(m, {register});"
                      for pc, register in write.items()})
        edits.update({pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_recalculate_property_window, "
                          f"B + 0xa08e9u, B + {pc + 5:#x}u, &{cursor});" for pc in calls})
        if shard == 24:
            edits.update({pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_select_property_cursor, "
                              f"B + 0xa03d9u, B + {pc + 5:#x}u, &{cursor});" for pc in direct_calls})
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = include_properties(path.read_text(encoding="utf-8"))
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    source = replace_instructions(source, {0xa08ee: "r4 = cursor == &swd_live_stock_cursor ? 0u : LD32(sp + 0x24u + sizeof(cursor));"})
    source = source.replace("if (cursor) r0 = swd_count_properties(m, swd_live_stock_items);",
                            "if (cursor == &swd_live_stock_cursor) r0 = swd_count_properties(m, swd_live_stock_items);", 1)
    source = source.replace("if (cursor) *cursor = swd_live_stock_items;",
                            "if (cursor == &swd_live_stock_cursor) *cursor = swd_live_stock_items;\n"
                            "  else if (cursor) { CALL_WITH_OUTPUT(swd_select_property_cursor, B + 0xa03d9u, B + 0xa0931u, cursor); }", 1)
    source = source.replace("if (cursor) r0 = swd_game_offset(swd_property_at(m, swd_live_stock_items, (int32_t)r0));",
                            "if (cursor == &swd_live_stock_cursor) r0 = swd_game_offset(swd_property_at(m, swd_live_stock_items, (int32_t)r0));", 1)
    source = source.replace("if (cursor) { CALL_WITH_OUTPUT(swd_change_property_count, B + 0xb6471u, B + 0xa096du, &swd_live_stock_items); }",
                            "if (cursor == &swd_live_stock_cursor) { CALL_WITH_OUTPUT(swd_change_property_count, B + 0xb6471u, B + 0xa096du, &swd_live_stock_items); }", 1)
    write_changed(path, source.encode("utf-8"))

    stale = re.compile(r"\b(?:0x193ae4u|0xfffffc0cu|propPtr)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy inventory menu cursor in {path.name}")
    return regions


def port_inventory_menu_items(lifted, module, got):
    regions = menu_array_regions(module, got, INVENTORY_MENU_ITEMS_BINDINGS)
    head = "swd_inventory_menu_items"
    cursor = "swd_inventory_menu_cursor"
    index = f"swd_game_offset(swd_property_at(m, {head}, (int32_t)r0))"
    insert = f"swd_insert_inventory_menu_item(m, (SwdItemProperty*)swd_game_pointer(m, r10));\ngoto L_b0366;"
    read_idx = (0xaece6, 0xaee82, 0xaeff6, 0xaf15e, 0xaf804, 0xb05c0, 0xb0932, 0xb0a4a,
                0xb0db8, 0xb0f24, 0xb0fb0, 0xb101e, 0xb11d2, 0xb125a, 0xb1910)
    change_count = (0xb0cfa, 0xb0f3e, 0xb1052, 0xb1124, 0xb1218, 0xb134c, 0xb142e)
    edits = {
        **dict.fromkeys((0xaec98, 0xaeca2, 0xaeca6, 0xaece0, 0xaee34, 0xaee3e, 0xaee42, 0xaee7c,
                         0xaefa8, 0xaefb2, 0xaefb6, 0xaeff0, 0xaf110, 0xaf11a, 0xaf11e, 0xaf158,
                         0xaf2c0, 0xaf2c4, 0xaf2c6, 0xaf404, 0xaf63a, 0xaf63e, 0xaf644, 0xaf64c, 0xaf7fc,
                         0xb0280, 0xb0286, 0xb028c, 0xb0332, 0xb036e, 0xb0378,
                         0xb042a, 0xb042c, 0xb043a, 0xb0452, 0xb05ae, 0xb05be, 0xb06a4,
                         0xb0928, 0xb092c, 0xb0a40, 0xb0a44, 0xb0cec, 0xb0cf6, 0xb0cf8, 0xb0d0c, 0xb0db6,
                         0xb0f10, 0xb0f18, 0xb0f22, 0xb0f38, 0xb0f66, 0xb0f9e, 0xb0fa6, 0xb0fae,
                         0xb0fd8, 0xb100c, 0xb1014, 0xb101c, 0xb104c, 0xb1116, 0xb1122,
                         0xb1180, 0xb1182, 0xb11a4, 0xb11c4, 0xb11c8, 0xb11d0, 0xb1212,
                         0xb122a, 0xb1230, 0xb1258, 0xb134a, 0xb142c, 0xb1436, 0xb1906, 0xb190e), ""),
        0xaf406: f"r3 = {head} != NULL;",
        0xaf64e: f"r14 = B + 0xaf653u; ST32(sp + 0x6cu, {index});",
        0xb028a: f"{head} = NULL;",
        0xb033a: insert,
        0xb037a: insert,
        0xb042e: f"r5 = swd_game_offset({head});",
        0xb0436: f"{head} = (SwdItemProperty*)swd_game_pointer(m, r0);",
        0xb043e: f"r14 = B + 0xb0443u; r0 = swd_count_properties(m, {head});",
        0xb0482: f"{cursor} = {head};",
        0xb06a8: f"{cursor} = NULL;",
        0xb06b2: f"{head} = (SwdItemProperty*)swd_game_pointer(m, r2);",
        0xb06e6: f"r4 = swd_game_offset({head});",
        0xb0d0e: f"r14 = B + 0xb0d13u; r0 = swd_game_offset(swd_clone_properties(m, {head}));",
        **{pc: f"r14 = B + {pc + 5:#x}u; r0 = {index};" for pc in read_idx},
        **{pc: f"r14 = B + {pc + 5:#x}u; {cursor} = swd_property_at(m, {head}, (int32_t)r0);"
           for pc in (0xaeca8, 0xaee44, 0xaefb8, 0xaf120)},
        **{pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + {pc + 5:#x}u, &{head});"
           for pc in change_count},
    }
    path = lifted / "swd_funcs_024.c"
    source = path.read_text(encoding="utf-8")
    for first, last in ((0xb033c, 0xb0366), (0xb037c, 0xb038a)):
        start = source.index(f"L_{first:x}: RC_BLOCK(0x{first:x}u);")
        stop = source.index(f"L_{last:x}: RC_BLOCK(0x{last:x}u);", start)
        source = source[:start] + source[stop:]
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_funcs_025.c"
    source = path.read_text(encoding="utf-8")
    edits = {
        **dict.fromkeys((0xb1d0e, 0xb1d48, 0xb1d50, 0xb1d5e, 0xb1d6e, 0xb1d82), ""),
        0xb1d54: f"{head} = (SwdItemProperty*)swd_BackupWorkList;",
        0xb1d58: "swd_BackupWorkList = NULL;",
        0xb1d74: f"r14 = B + 0xb1d79u; r0 = {index};",
        0xb1d8c: f"r14 = B + 0xb1d91u; CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xb1d91u, &{head});",
    }
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    resume = "    memcpy(&cursor, sp, sizeof(cursor));\n"
    source = source.replace(resume, resume + "  SwdItemProperty** head = NULL;\n"
                            "  uint32_t* total = NULL;\n"
                            "  if (cursor == &swd_live_stock_cursor) head = &swd_live_stock_items;\n"
                            f"  if (cursor == &{cursor}) head = &{head};\n"
                            "  if (cursor == &swd_live_stock_cursor) total = &swd_psTotal;\n"
                            f"  if (cursor == &{cursor}) total = &swd_TotalProp;\n", 1)
    source = replace_instructions(source, {
        0xa0902: "if (total) { *total = r0; } else { ST32((r10 + 0x0u), r0); }",
        0xa096c: "r0 = total ? *total : LD32((r10 + 0x0u));",
    })
    source = source.replace("r4 = cursor == &swd_live_stock_cursor ? 0u", "r4 = head ? 0u", 1)
    source = source.replace("if (cursor == &swd_live_stock_cursor) r0 = swd_count_properties(m, swd_live_stock_items);",
                            "if (head) r0 = swd_count_properties(m, *head);", 1)
    source = source.replace("if (cursor == &swd_live_stock_cursor) *cursor = swd_live_stock_items;",
                            "if (head) *cursor = *head;", 1)
    source = source.replace("if (cursor == &swd_live_stock_cursor) r0 = swd_game_offset(swd_property_at(m, swd_live_stock_items, (int32_t)r0));",
                            "if (head) r0 = swd_game_offset(swd_property_at(m, *head, (int32_t)r0));", 1)
    source = source.replace(f"if (cursor == &swd_live_stock_cursor) {{ CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xa096du, &swd_live_stock_items); }}",
                            f"if (head) {{ CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xa096du, head); }}", 1)
    write_changed(path, source.encode("utf-8"))

    stale = re.compile(r"\b(?:0x193ae8u|0xfffffc10u|TypeHead)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy inventory menu list in {path.name}")
    return regions
