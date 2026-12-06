"""Give the store's temporary copy of the party inventory a native owner."""

import re

from port_battle_toggle_buttons import remove_resume_entries
from port_equipment_list import COUNT_NAME
from port_events import replace_instructions
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


STORE_INVENTORY_BINDINGS = {
    0xe0a04: ("PropList2", "swd_store_staging_items", 0xb4, ((0xb816c, SWD_GOT_BASE),)),
}

STORE_CURSOR_BINDINGS = {
    0xe09dc: ("ssptr", "swd_store_item_cursor", 4,
              ((0xb6edc, 0xb6e72),
               *((pc, SWD_GOT_BASE) for pc in (0xb6d14, 0xb75ec, 0xb76f8, 0xb7810, 0xb78e0, 0xb814c, 0xb90a4)))),
}
STORE_STOCK_BINDINGS = {
    0xe09c8: ("StoreStock", "swd_store_items", 0xb4,
              ((0xb6e64, 0xb6e1c), (0xb6f0c, 0xb6eec), (0xb7c58, 0xb7b9e),
               *((pc, SWD_GOT_BASE) for pc in (0xb6ad4, 0xb6d08, 0xb6e04, 0xb6f88, 0xb7244,
                                               0xb75d8, 0xb76dc, 0xb7800, 0xb78dc, 0xb8138, 0xb8478)))),
}

CLONE_RESUMES = (0xb66c4, 0xb66cc, 0xb66de)


def port_property_clone(lifted):
    path = lifted / "swd_funcs_025.c"
    source = include_properties(path.read_text(encoding="utf-8"))
    definition = re.compile(r"^void swd_f_000b66ac\(rc_state \*s\) \{.*?^\}", re.M | re.S)
    source, changes = definition.subn(
        "void swd_f_000b66ac(rc_state *s) {\n"
        "  RC_LOCALS(swd_base);\n"
        "  RC_SYNC_IN();\n"
        "  RC_TICK();\n"
        "  SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
        "  r0 = swd_game_offset(swd_clone_properties(m, first));\n"
        "  EXIT(r14);\n"
        "L_exit:\n"
        "  RC_SYNC_OUT();\n"
        "  rc_set_pc(s, npc);\n"
        "}", source, count=1)
    if changes != 1:
        raise ValueError("Missing property clone definition")
    write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    source = remove_resume_entries(table.read_text(encoding="utf-8"), 0xb66ac, CLONE_RESUMES)
    write_changed(table, source.encode("utf-8"))


def port_store_inventory(lifted, module, got):
    regions = menu_array_regions(module, got, STORE_INVENTORY_BINDINGS)
    targets = set(CLONE_RESUMES) | {pc | 1 for pc in CLONE_RESUMES}
    if any(read_word(module.initial, offset, 4) - module.base in targets for offset in module.initial):
        raise ValueError("Unexpected stored property clone continuation")
    port_property_clone(lifted)

    path = lifted / "swd_funcs_026.c"
    source = include_properties(path.read_text(encoding="utf-8"))
    signature = "void swd_f_000b7b8c(rc_state *s) {"
    source = source.replace(signature, (
        "static void swd_collect_store_items(rc_state *s, SwdItemProperty** source_head);\n\n"
        + signature + "\n  swd_collect_store_items(s, NULL);\n}\n\n"
        "static void swd_collect_store_items(rc_state *s, SwdItemProperty** source_head) {"
    ), 1)
    resume = "  if (rc_entry_offset(s, B) != 0xb7b8cu)"
    source = source.replace(resume, resume + "\n    memcpy(&source_head, sp + 0xcu, sizeof(source_head));\n" + resume, 1)
    update_head = "if (source_head && !r2) *source_head = (SwdItemProperty*)swd_game_pointer(m, r3); else { ST32(r2, r3); }"
    edits = {
        0xb7b90: "sp -= 0xcu + sizeof(source_head);\nmemcpy(sp + 0xcu, &source_head, sizeof(source_head));",
        0xb7b98: "r6 = source_head ? swd_game_offset(*source_head) : LD32(r0);",
        0xb7ba0: "ST32(sp + 0x4u, source_head ? 0u : r0);",
        0xb7c08: update_head,
        0xb7c1e: "sp += 0xcu + sizeof(source_head);",
        0xb7c34: "r3 = source_head && !r3 ? swd_game_offset(*source_head) : LD32(r3);",
        0xb7c42: update_head,
        **dict.fromkeys((0xb7fae, 0xb7fb0, 0xb7fb2, 0xb7fb4, 0xb7fba), ""),
        0xb7faa: "r14 = B + 0xb7fafu;\n"
                 "swd_clear_properties(m, &swd_store_staging_items);\n"
                 "{ SwdItemProperty* stock = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
                 "  swd_store_staging_items = swd_clone_properties(m, stock); }",
        0xb7fb6: "r14 = B + 0xb7fbbu;\n"
                 "CALL_WITH_OUTPUT(swd_collect_store_items, B + 0xb7b8du, B + 0xb7fbbu, &swd_store_staging_items);",
        0xb7fbc: "r14 = B + 0xb7fc1u; swd_clear_properties(m, &swd_store_staging_items);",
    }
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    stale = re.compile(r"\b(?:0x193e5cu|0xfffffd2cu|PropList2)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy store inventory copy access in {path.name}")
    return regions


def port_store_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, STORE_CURSOR_BINDINGS)
    path = lifted / "swd_funcs_026.c"
    source = path.read_text(encoding="utf-8")
    edits = {
        **dict.fromkeys((0xb6c7a, 0xb6c88, 0xb6e68, 0xb6e6e, 0xb6e70, 0xb75aa, 0xb75b2, 0xb76b4,
                         0xb76ba, 0xb77b4, 0xb77ba, 0xb783e, 0xb7842, 0xb78b8, 0xb78bc, 0xb7ce8, 0xb7cfa,
                         0xb7fde, 0xb7ff2, 0xb8092, 0xb80a4, 0xb80a8, 0xb8102, 0xb887c, 0xb8880), ""),
        0xb6c8a: "swd_store_item_cursor = (SwdItemProperty*)swd_game_pointer(m, r8);",
        0xb6e76: "r2 = swd_game_offset(swd_store_item_cursor);",
        0xb7d10: "swd_store_item_cursor = (SwdItemProperty*)swd_game_pointer(m, r3);",
        0xb80a6: "swd_store_item_cursor = (SwdItemProperty*)swd_game_pointer(m, r2);",
        0xb8882: "r4 = swd_game_offset(swd_store_item_cursor);",
        **{pc: (f"r14 = B + {resume | 1:#x}u;\n"
                f"CALL_WITH_OUTPUT(swd_select_property_cursor, B + 0xa03d9u, B + {resume | 1:#x}u, &swd_store_item_cursor);")
           for pc, resume in ((0xb75b6, 0xb75ba), (0xb76be, 0xb76c2), (0xb77be, 0xb77c2),
                              (0xb7846, 0xb784a), (0xb78c0, 0xb78c4), (0xb8108, 0xb810c))},
        # Build the buy list in owned staging storage. Keep the cursor available
        # for views of the finished stock throughout the collection path.
        **dict.fromkeys((0xb7f18, 0xb7f3e, 0xb7f40, 0xb7f42, 0xb7f44, 0xb7f46, 0xb7f48,
                         0xb7f56, 0xb7f68, 0xb7f6e), ""),
        0xb7f3a: "r14 = B + 0xb7f3fu; swd_clear_properties(m, &swd_store_staging_items);",
        0xb7f5c: "r14 = B + 0xb7f61u;\n"
                 f"CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xb7f61u, &swd_store_staging_items);",
        0xb7f6a: "r14 = B + 0xb7f6fu;\n"
                 "CALL_WITH_OUTPUT(swd_collect_store_items, B + 0xb7b8du, B + 0xb7f6fu, &swd_store_staging_items);",
        0xb7f70: "r14 = B + 0xb7f75u; swd_clear_properties(m, &swd_store_staging_items); r0 = 0;",
    }
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    stale = re.compile(r"\b(?:0x193f10u|0xfffffd04u|ssptr)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy store cursor access in {path.name}")
    return regions


def port_store_stock(lifted, module, got):
    regions = menu_array_regions(module, got, STORE_STOCK_BINDINGS)
    retired = (0xb7b70, 0xb7b8c, 0xb7be2, 0xb7bea, 0xb7bf2)
    targets = set(retired) | {pc | 1 for pc in retired}
    if any(read_word(module.initial, offset, 4) - module.base in targets for offset in module.initial):
        raise ValueError("Unexpected stored store collection entry")

    path = lifted / "swd_funcs_026.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("/* _Z9ChangTypej */")
    stop = source.index("/* _Z12StoreExecutev */", start)
    source = source[:start] + source[stop:]
    source = re.sub(r"^  CALL_WITH_OUTPUT\((?:swd_collect_store_items|swd_select_property_cursor), [^\n]+"
                    r"&swd_store_(?:staging_items|item_cursor)\);\n", "", source, flags=re.M)

    routines = {
        0xb6e68: "swd_ListStock = swd_count_visible_store_items(m);",
        0xb6ee4: "if (swd_store_items) r0 = 0;\n  swd_clear_store_items(m);",
    }
    for entry, body in routines.items():
        signature = f"void swd_f_{entry:08x}(rc_state *s) {{"
        start = source.index(signature)
        stop = source.index("\n}\n", start) + len("\n}")
        source = source[:start] + (signature + "\n"
            "  RC_LOCALS(swd_base);\n"
            "  RC_SYNC_IN();\n"
            "  RC_TICK();\n"
            f"  {body}\n"
            "  EXIT(r14);\n"
            "L_exit:\n"
            "  RC_SYNC_OUT();\n"
            "  rc_set_pc(s, npc);\n"
            "}") + source[stop:]

    for entry in (0xb6d40, 0xb7124):
        signature = f"void swd_f_{entry:08x}(rc_state *s) {{\n"
        source = source.replace(signature, signature + "  SwdItemProperty* selected;\n", 1)

    first = "swd_game_offset(swd_store_items)"
    pick = "swd_game_offset(swd_property_at(m, swd_store_items, (int32_t)r0))"
    count = "swd_count_properties(m, swd_store_items)"
    save_selection = "selected = swd_property_at(m, swd_store_items, (int32_t)r0);\nmemcpy(sp, &selected, sizeof(selected));"
    load_selection = "memcpy(&selected, sp, sizeof(selected));\nr3 = swd_game_offset(selected);"
    edits = {
        **dict.fromkeys((0xb6aa4, 0xb6aaa, 0xb6aac, 0xb6ab2, 0xb6ab4, 0xb6ab6, 0xb6ab8,
                         0xb6c64, 0xb6c66, 0xb6c68, 0xb6c6c, 0xb6c74, 0xb6c76,
                         0xb6d90, 0xb6d9a, 0xb6d9c, 0xb6e12, 0xb6e18, 0xb6e1a, 0xb6f4e, 0xb6f5a,
                         0xb7154, 0xb715e, 0xb7160,
                         0xb7506, 0xb750c, 0xb7538, 0xb7540, 0xb756c, 0xb758e, 0xb75ae, 0xb75b4,
                         0xb7614, 0xb7618, 0xb7640, 0xb766c, 0xb76b0, 0xb76b8, 0xb76bc, 0xb76c6, 0xb76c8,
                         0xb774c, 0xb7756, 0xb7778, 0xb7798, 0xb77b2, 0xb77b6, 0xb77bc,
                         0xb783c, 0xb7840, 0xb7844, 0xb7876, 0xb788e, 0xb78b0, 0xb78ba, 0xb78be,
                         0xb7cac, 0xb7cb4, 0xb7cb8, 0xb7cfe, 0xb7d0c, 0xb7d26,
                         0xb7d88, 0xb7d8e, 0xb7df4, 0xb7e00, 0xb7f7a,
                         0xb8016, 0xb8020, 0xb808e, 0xb8098, 0xb80d2, 0xb8100,
                         0xb82b6, 0xb82ba, 0xb82bc, 0xb82c8, 0xb8350, 0xb8354, 0xb8356, 0xb8370), ""),
        0xb6aae: "r14 = B + 0xb6ab3u; swd_clear_store_items(m); r0 = 0;",
        0xb6c8a: "swd_begin_store_items(m);",
        0xb6d9e: "r14 = B + 0xb6da3u;\n" + save_selection,
        0xb6da2: load_selection + "\nif (!selected) goto L_b6dc4;",
        0xb6e20: f"r3 = {first};",
        0xb6f60: "swd_clear_store_items(m); r0 = 0; EXIT(r14);",
        0xb7162: "r14 = B + 0xb7167u;\n" + save_selection,
        0xb7166: load_selection + "\nif (!selected) goto L_b7196;",
        0xb71e2: load_selection,
        0xb71ec: load_selection,
        0xb7cba: "r14 = B + 0xb7cbfu; swd_clear_store_items(m); r0 = 0;",
        0xb7d08: f"r14 = B + 0xb7d0du; r0 = {count};",
        0xb7d10: "swd_select_store_item(m, 0);",
        0xb7d90: f"r3 = {first};",
        0xb7e04: f"r5 = {first};",
        0xb7f6a: "r14 = B + 0xb7f6fu; swd_collect_store_items(m, swd_StoreType);",
        0xb7fb6: "r14 = B + 0xb7fbbu; swd_collect_store_items(m, swd_StoreType);",
        0xb7fc0: f"r3 = {first};",
        0xb8024: f"r5 = {first};",
        0xb8030: "r10 = 0;",
        0xb8072: f"r2 = {first};",
        0xb80a6: "swd_select_store_item(m, 0);",
        0xb80ac: f"r14 = B + 0xb80b1u; r0 = {count};",
        0xb8110: "swd_unlink_store_item(m, (SwdItemProperty*)swd_game_pointer(m, r10), "
                  "(SwdItemProperty*)swd_game_pointer(m, r3));",
        0xb8124: f"r3 = r10 ? LD32(r10) : {first};",
        **{pc: f"r14 = B + {pc + 5:#x}u; r0 = {pick};" for pc in (
            0xb7578, 0xb7656, 0xb7782, 0xb7884, 0xb7f8a, 0xb80e2, 0xb82be, 0xb8358,
        )},
        **{pc: f"r14 = B + {pc + 5:#x}u; "
               "r0 = swd_game_offset(swd_property_at(m, swd_store_items, (int32_t)r1));" for pc in (
            0xb759c, 0xb767a, 0xb77a6, 0xb789c, 0xb7d3a, 0xb82ca, 0xb837c,
        )},
        **{pc: f"r14 = B + {pc + 5:#x}u; swd_select_store_item(m, (int32_t)r0);" for pc in (
            0xb75b6, 0xb76be, 0xb77be, 0xb7846, 0xb78c0, 0xb8108,
        )},
    }
    source = replace_instructions(source, edits)
    write_changed(path, source.encode("utf-8"))

    names = "swd_f_000b7b(?:70|8c)"
    for filename, pattern in (
        ("swd_table.c", rf"^  \{{0x[0-9a-f]+u, {names}, [^\n]+\n"),
        ("swd_decls.h", rf"^void {names}\(rc_state \*s\);\n"),
    ):
        path = lifted / filename
        source = path.read_text(encoding="utf-8")
        write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))

    stale = re.compile(rf"\b(?:0x193f14u|0xfffffcf0u|StoreStock|{names})\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy store stock access in {path.name}")
    return regions
