"""Restore the magic menu's per-item classification array."""

import re

from port_events import replace_instructions
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MAGIC_MENU_KIND_BINDINGS = {
    0xe0840: ("MagicPropPtr", "swd_magic_menu_item_kinds", 4,
              ((0xad78c, 0xad76e),
               *((pc, SWD_GOT_BASE) for pc in (0xac1b4, 0xac310, 0xac42c, 0xac548,
                                               0xad6c0, 0xae424, 0xae530)))),
}
MAGIC_MENU_CURSOR_BINDINGS = {
    0xe0844: ("pmagic", "swd_magic_menu_item_cursor", 4,
              ((0xad1f8, 0xad1da),
               *((pc, SWD_GOT_BASE) for pc in (0xac1b8, 0xac314, 0xad0c0, 0xad388,
                                               0xad4f8, 0xad6dc, 0xadf7c)))),
}
MAGIC_MENU_VISIBLE_BINDINGS = {
    0xe0838: ("mList", "swd_magic_menu_visible_count", 4,
              ((0xad1fc, 0xad1de),
               *((pc, SWD_GOT_BASE) for pc in (0xac1ac, 0xac31c, 0xac424, 0xac540, 0xad10c,
                                               0xad378, 0xad504, 0xadf74, 0xae420)))),
}
MAGIC_MENU_ITEMS_BINDINGS = {
    0xe0848: ("emagic", "swd_magic_menu_items", 0xb4,
              ((0xad740, 0xad6f2),
               *((pc, SWD_GOT_BASE) for pc in (0xac1bc, 0xac318, 0xac434, 0xac550, 0xad0b4, 0xad384,
                                               0xad4fc, 0xad6b4, 0xadcc0, 0xade48, 0xadf80, 0xae428, 0xae560)))),
}


def port_magic_menu_kinds(lifted, module, got):
    regions = menu_array_regions(module, got, MAGIC_MENU_KIND_BINDINGS)
    path = lifted / "swd_funcs_023.c"
    source = path.read_text(encoding="utf-8")
    edits = dict.fromkeys((0xac0ba, 0xac0c6, 0xac0c8, 0xac0ca, 0xac0cc,
                           0xac226, 0xac232, 0xac234, 0xac236, 0xac238), "")
    edits.update(dict.fromkeys((0xac0ce, 0xac23a), "r2 = swd_magic_menu_item_kind(r3 + r0);"))
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_funcs_024.c"
    source = path.read_text(encoding="utf-8")
    header = '#include "swd_menu_state.h"\n'
    if header not in source:
        source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + header, 1)
    last_include = source.index("\n", source.rindex("#include ")) + 1
    source = source[:last_include] + "\nuint8_t swd_magic_menu_item_kinds[SWD_MAGIC_MENU_ITEM_KIND_COUNT];\n" + source[last_include:]
    source = replace_instructions(source, {
        **dict.fromkeys((0xac388, 0xac390, 0xac394, 0xac398, 0xac498, 0xac4a0, 0xac4a4, 0xac4a8,
                         0xad574, 0xad576, 0xad578, 0xad586, 0xad58a, 0xad5ac, 0xad5b0,
                         0xad5e6, 0xad5ee, 0xad602, 0xad65e, 0xad664,
                         0xad69e, 0xad6a2, 0xad75c, 0xad76a, 0xad76c, 0xad776, 0xad77a, 0xad780,
                         0xae1f6, 0xae1fc, 0xae200, 0xae202, 0xae45c, 0xae460, 0xae462, 0xae464, 0xae466), ""),
        0xac39a: "r3 = swd_magic_menu_item_kind(r0);",
        0xac4aa: "r3 = swd_magic_menu_item_kind(r0);",
        0xad58e: "r14 = B + 0xad593u; memset(swd_magic_menu_item_kinds, 4, sizeof(swd_magic_menu_item_kinds));",
        0xad5ba: "swd_set_magic_menu_item_kind(r5, (uint8_t)r2);",
        0xad5f2: "swd_set_magic_menu_item_kind(r5, (uint8_t)r9);",
        0xad60c: "swd_set_magic_menu_item_kind(r5 - 1u, (uint8_t)r14);",
        0xad666: "r2 = ADDS(r2, r3, 0);",
        0xad668: "r2 = swd_magic_menu_item_kind(r2);",
        0xad676: "r2 = ADDS(swd_mLead, r3, 0);",
        0xad678: "r2 = swd_magic_menu_item_kind(r2 - 2u);",
        0xad6a6: "swd_set_magic_menu_item_kind(r5 - 1u, (uint8_t)r14);",
        0xad77c: "r14 = B + 0xad781u; memset(swd_magic_menu_item_kinds, 0, sizeof(swd_magic_menu_item_kinds)); r0 = 0;",
        0xae204: "r5 = swd_magic_menu_item_kind(r0);",
    })
    start = source.index("L_ae51e: RC_BLOCK(0xae51eu);")
    stop = source.index("L_exit:", start)
    source = source[:start] + source[stop:]
    write_changed(path, source.encode("utf-8"))

    stale = re.compile(r"\b(?:0x1937f8u|0xfffffb68u|MagicPropPtr)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy magic menu item kinds in {path.name}")
    return regions


def port_magic_menu_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, MAGIC_MENU_CURSOR_BINDINGS)
    cursor = "swd_magic_menu_item_cursor"
    for shard, dead, read, calls in (
        (23, (0xac0d6, 0xac0da, 0xac0e2, 0xac242, 0xac246, 0xac24c),
         {0xac0ea: "r0", 0xac256: "r0"}, (0xac0e6, 0xac250)),
        (24, (0xac66e, 0xac672, 0xad1d0, 0xad1d6, 0xad1d8, 0xad260, 0xad26a, 0xad270,
              0xad32e, 0xad332, 0xad33a, 0xad432, 0xad436, 0xad43c, 0xad476,
              0xad4b2, 0xad4bc, 0xad4c2, 0xad638, 0xad64e, 0xadf08, 0xadf0e, 0xadf14),
         {0xac676: "r6", 0xad1de: "r2", 0xad276: "r0", 0xad47e: "r0", 0xadf2a: "r0"},
         (0xad272, 0xad33e, 0xad440, 0xad478, 0xad4c4, 0xadf18)),
    ):
        edits = dict.fromkeys(dead, "")
        edits.update({pc: f"{register} = swd_game_offset({cursor});" for pc, register in read.items()})
        edits.update({pc: f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_select_property_cursor, "
                          f"B + 0xa03d9u, B + {pc + 5:#x}u, &{cursor});" for pc in calls})
        if shard == 24:
            edits[0xad650] = f"{cursor} = (SwdItemProperty*)swd_game_pointer(m, r2);"
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = include_properties(path.read_text(encoding="utf-8"))
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    stale = re.compile(r"\b(?:0x193840u|0xfffffb6cu|pmagic)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy magic menu cursor in {path.name}")
    return regions


def port_magic_menu_visible_count(lifted, module, got):
    regions = menu_array_regions(module, got, MAGIC_MENU_VISIBLE_BINDINGS)
    visible = "swd_magic_menu_visible_count"
    recalculate = f"{visible} = swd_count_properties_up_to(m, swd_magic_menu_item_cursor, 24u);"
    arrow = (
        f"if ((int32_t)swd_mFocus >= (int32_t){visible}) {{\n"
        f"  swd_mFocus = {visible} ? {visible} - 1u : 0;\n"
        f"  if ((int32_t)(swd_mLead + {visible}) < (int32_t)swd_mTotal) ++swd_mLead;\n"
        "}"
    )
    for shard, dead, read, calls in (
        (23, (0xac0a2, 0xac0a6, 0xac0ea, 0xac0ee, 0xac0f0, 0xac254, 0xac256, 0xac25a, 0xac25c, 0xac260),
         {0xac0aa: "r2", 0xac0f8: "r2", 0xac268: "r2"}, (0xac0f2, 0xac262)),
        (24, (0xac364, 0xac37a, 0xac474, 0xac48a, 0xac87c, 0xac8e0, 0xad224, 0xad230, 0xad276,
              0xad27a, 0xad27c, 0xad47c, 0xad47e, 0xad482, 0xad484, 0xad486,
              0xadeac, 0xadeec, 0xadef4, 0xadefc, 0xadf00, 0xadf28, 0xadf2a, 0xadf2e,
              0xae1b6, 0xae1c2),
         {0xac37e: "r3", 0xac48e: "r3", 0xac8e4: "r4", 0xad232: "r3", 0xad286: "r2", 0xad290: "r2",
          0xad346: "r3", 0xad48e: "r2", 0xadf20: "r2", 0xae1cc: "r7"}, (0xad27e, 0xad488, 0xadf30)),
    ):
        edits = dict.fromkeys(dead, "")
        edits.update({pc: f"{register} = {visible};" for pc, register in read.items()})
        edits.update({pc: f"r14 = B + {pc + 5:#x}u; {recalculate}" for pc in calls})
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if shard == 24:
            edits[0xadf04] = "r14 = B + 0xadf09u;\n" + arrow
            declaration = "uint8_t swd_magic_menu_item_kinds[SWD_MAGIC_MENU_ITEM_KIND_COUNT];\n"
            source = source.replace(declaration, declaration + f"uint32_t {visible};\n", 1)
            start = source.index("void swd_f_000ad1d0(rc_state *s) {")
            stop = source.index("\n}\n", start) + len("\n}")
            source = source[:start] + (
                "void swd_f_000ad1d0(rc_state *s) {\n"
                "  RC_LOCALS(swd_base);\n"
                "  RC_SYNC_IN();\n"
                "  RC_TICK();\n"
                f"  {recalculate}\n"
                "  r0 = 0;\n"
                "  EXIT(r14);\n"
                "L_exit:\n"
                "  RC_SYNC_OUT();\n"
                "  rc_set_pc(s, npc);\n"
                "}"
            ) + source[stop:]
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    stale = re.compile(r"\b(?:0x193828u|0xfffffb60u|mList)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy magic menu visible count in {path.name}")
    return regions


def port_magic_menu_items(lifted, module, got):
    regions = menu_array_regions(module, got, MAGIC_MENU_ITEMS_BINDINGS)
    entries = (0xad164, 0xad50c)
    targets = set(entries) | {pc | 1 for pc in entries}
    if any(read_word(module.initial, offset, 4) - module.base in targets for offset in module.initial):
        raise ValueError("Unexpected stored magic menu list routine")

    head = "swd_magic_menu_items"
    cursor = "swd_magic_menu_item_cursor"
    first = f"swd_game_offset({head})"
    item = f"swd_property_at(m, {head}, (int32_t)r0)"
    for shard, dead, reads, selections in (
        (23, (0xac0d8, 0xac0de, 0xac0e4, 0xac106, 0xac244, 0xac24a, 0xac24e, 0xac278),
         (0xac10a, 0xac27c), (0xac0e6, 0xac250)),
        (24, (0xac3b2, 0xac3bc, 0xac4c2, 0xac4cc, 0xac5cc, 0xac5d4, 0xac5d8, 0xac660,
              0xacb5c, 0xacbf4, 0xacbfa, 0xacc06, 0xacc0c, 0xacc10,
              0xad25a, 0xad266, 0xad26e, 0xad292, 0xad330, 0xad336, 0xad33c,
              0xad434, 0xad43a, 0xad43e, 0xad452, 0xad474, 0xad49c, 0xad4ae, 0xad4ba, 0xad4c0,
              0xad54c, 0xad552, 0xad556, 0xad564, 0xad56e, 0xad594, 0xad61c, 0xad630, 0xad63a, 0xad640,
              0xad6e8, 0xad6ee, 0xad84e, 0xad856, 0xad974, 0xad97a, 0xad9ee, 0xad9f4,
              0xade12, 0xade18, 0xadf0a, 0xadf12, 0xadf16, 0xadf3a, 0xae214, 0xae216, 0xae4dc, 0xae4e2),
         (0xac3be, 0xac4ce, 0xacb6e, 0xad2a2, 0xad456, 0xad4a0, 0xad85e, 0xad982, 0xad9fe, 0xade20,
          0xadf3e, 0xae218, 0xae4ea), (0xad272, 0xad33e, 0xad440, 0xad478, 0xad4c4, 0xadf18)),
    ):
        edits = dict.fromkeys(dead, "")
        edits.update({pc: f"r14 = B + {pc + 5:#x}u; r0 = swd_game_offset({item}); r3 = r0;" for pc in reads})
        edits.update({pc: f"r14 = B + {pc + 5:#x}u; {cursor} = {item};" for pc in selections})
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if shard == 24:
            for entry in entries:
                definition = rf"^/\* [^\n]* \*/\nvoid swd_f_{entry:08x}\(rc_state \*s\) \{{\n.*?^\}}\n\n"
                source, changes = re.subn(definition, "", source, flags=re.S | re.M, count=1)
                if changes != 1:
                    raise ValueError(f"Missing magic menu routine at {entry:#x}")
            edits.update({
                0xac664: f"r3 = {head} != NULL;",
                0xacc14: f"r14 = B + 0xacc19u; ST32(sp + 0x70u, swd_game_offset({item}));",
                0xad560: "r14 = B + 0xad565u;\n"
                         "{ SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, r0 ? LD32(r0) : 0);\n"
                         "  first = swd_collect_magic_menu_items(m, first);\n"
                         "  if (r0) { ST32(r0, swd_game_offset(first)); } }",
                0xad566: f"r4 = {first};",
                0xad570: f"{head} = (SwdItemProperty*)swd_game_pointer(m, r0);",
                0xad59a: f"r4 = {first};",
                0xad59e: "r6 = 0;",
                **{pc: f"r6 = r6 ? LD32(r6) : {first};" for pc in (0xad5da, 0xad612)},
                0xad626: f"r14 = B + 0xad62bu; r0 = swd_count_properties(m, {head});",
                0xad632: "r14 = B + 0xad637u; r0 = swd_count_magic_menu_rows(m);",
                0xad650: f"{cursor} = {head};",
                0xad698: f"if (r6) {{ ST32(r6, r0); }} else {{ {head} = (SwdItemProperty*)swd_game_pointer(m, r0); }}",
                0xad6f0: f"{cursor} = NULL;",
                0xad6f2: f"r4 = {first};",
                0xad700: f"{head} = (SwdItemProperty*)swd_game_pointer(m, r2);",
                0xad72e: f"r4 = {first};",
            })
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    names = "swd_f_000ad(?:164|50c)"
    for filename, pattern in (
        ("swd_table.c", rf"^  \{{0x[0-9a-f]+u, {names}, [^\n]+\n"),
        ("swd_decls.h", rf"^void {names}\(rc_state \*s\);\n"),
    ):
        path = lifted / filename
        source = path.read_text(encoding="utf-8")
        write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))

    stale = re.compile(rf"\b(?:0x193844u|0xfffffb70u|emagic|{names})\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy magic menu list in {path.name}")
    return regions
