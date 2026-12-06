"""Replace the bottle menu's stock sentinel with a native list head."""

import re

from port_android import FUNCTION
from port_equipment_list import COUNT_NAME, direct_result
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


LIVE_STOCK_LIST_BINDINGS = {
    0xe0700: ("LiveStock", "swd_live_stock_items", 0xb4,
              ((0xa4064, 0xa4030), (0xa4270, 0xa420a),
               *((pc, SWD_GOT_BASE) for pc in (0xa41a8, 0xa464c, 0xa4970, 0xa4b38, 0xa4be8, 0xa4c8c,
                                               0xa4d30, 0xa4dd4, 0xa4e80, 0xa4f30, 0xa5bdc)))),
}

RETIRED_FUNCTIONS = {0xa41e4: (0xa4206,), 0xa4558: (0xa457a,)}
RETIRED_TARGETS = set(RETIRED_FUNCTIONS) | {pc for resumes in RETIRED_FUNCTIONS.values() for pc in resumes}
HEAD = "swd_live_stock_items"
CURSOR = "swd_live_stock_cursor"


def count_call(resume):
    return f"r14 = B + {resume | 1:#x}u; CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + {resume | 1:#x}u, &{HEAD});"


def include_properties(source):
    header = '#include "swd_property_lists.h"\n'
    if header in source:
        return source
    start = source.index("\n", source.rindex("#include ")) + 1
    return source[:start] + header + source[start:]


def port_live_stock_window(lifted):
    path = lifted / "swd_funcs_021.c"
    source = include_properties(path.read_text(encoding="utf-8"))
    edits = {
        0xa08ee: "r4 = cursor ? 0u : LD32(sp + 0x24u + sizeof(cursor));",
        0xa08fe: "r14 = B + 0xa0903u;\n"
                 f"if (cursor) r0 = swd_count_properties(m, {HEAD});\n"
                 "else { CALL(swd_f_000a03c4, B + 0xa03c5u, B + 0xa0903u); }",
        0xa092c: "r14 = B + 0xa0931u;\n"
                 f"if (cursor) *cursor = {HEAD};\n"
                 "else { CALL(swd_f_000a03d8, B + 0xa03d9u, B + 0xa0931u); }",
        0xa093e: "r14 = B + 0xa0943u;\n"
                 f"if (cursor) r0 = swd_game_offset(swd_property_at(m, {HEAD}, (int32_t)r0));\n"
                 "else { CALL(swd_f_000a03f4, B + 0xa03f5u, B + 0xa0943u); }",
        0xa0968: "r14 = B + 0xa096du;\n"
                 f"if (cursor) {{ CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xa096du, &{HEAD}); }}\n"
                 "else { CALL(swd_f_000b6470, B + 0xb6471u, B + 0xa096du); }",
    }
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))


def port_live_stock_logic(source):
    source = FUNCTION.sub(lambda match: "" if int(match[2], 16) in RETIRED_FUNCTIONS else match[0], source)
    repay = re.compile(r"^void swd_f_000a4024\(rc_state \*s\) \{.*?^\}", re.M | re.S)
    source, changes = repay.subn(
        "void swd_f_000a4024(rc_state *s) {\n"
        "  RC_LOCALS(swd_base);\n"
        "  RC_SYNC_IN();\n"
        "  RC_TICK();\n"
        "  const uint32_t stock = B + 0x129cc4u; /* PropHead */\n"
        "  SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(stock));\n"
        "  ST32(stock, swd_game_offset(swd_return_live_stock(m, first)));\n"
        "  EXIT(r14);\n"
        "L_exit:\n"
        "  RC_SYNC_OUT();\n"
        "  rc_set_pc(s, npc);\n"
        "}", source, count=1)
    if changes != 1:
        raise ValueError("Missing live stock repayment definition")

    exchange = "static void swd_exchange_bottle_slot(rc_state *s, SwdBottleSlot* selection) {\n"
    source = source.replace(exchange, exchange + "  SwdItemProperty* stock_item;\n", 1)
    count = f"swd_count_properties(m, {HEAD})"
    return replace_instructions(source, {
        **dict.fromkeys((0xa40de, 0xa40e0, 0xa45fe, 0xa4600, 0xa4604, 0xa4608, 0xa460e,
                         0xa461a, 0xa4624, 0xa4826, 0xa4828, 0xa482a), ""),
        0xa40e2: f"r4 = swd_game_offset({HEAD});",
        0xa40ec: f"{HEAD} = (SwdItemProperty*)swd_game_pointer(m, r3);",
        0xa40f8: f"r4 = swd_game_offset({HEAD});",
        0xa4612: "r14 = B + 0xa4617u;\n"
                 "{ SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
                 "  ST32(r0, swd_game_offset(swd_filter_live_stock(m, first, r2))); }",
        0xa4616: f"r3 = ({HEAD} != NULL);",
        0xa461e: direct_result(0xa4622, count),
        0xa4632: "{ uint32_t rows = swd_psTotal < r2 ? swd_psTotal + 1u : r2;\n"
                 "  ST32(r1, rows);\n"
                 f"  r0 = swd_game_offset(swd_property_at(m, {HEAD}, (int32_t)rows - 1)); }}",
        0xa4636: f"{CURSOR} = {HEAD};",
        0xa463c: "EXIT(r14);",
        0xa4644: f"{HEAD} = (SwdItemProperty*)swd_game_pointer(m, r0);",
        0xa482c: f"{CURSOR} = {HEAD};",
        0xa482e: direct_result(0xa4832, count),
        # Keep the chosen node and bottle selection as native pointers in the frame.
        **dict.fromkeys((0xa49b8, 0xa49c0, 0xa49c2, 0xa49ea, 0xa4a72, 0xa4aac, 0xa4aae,
                         0xa4ab6, 0xa4ac8, 0xa4af2, 0xa4af8, 0xa4afe, 0xa4b0a, 0xa4b10, 0xa4b16), ""),
        0xa49c4: "r14 = B + 0xa49c9u;\n"
                 f"stock_item = swd_property_at(m, {HEAD}, (int32_t)r0);\n"
                 "memcpy(sp, &stock_item, sizeof(stock_item));",
        0xa49d6: "memcpy(&stock_item, sp, sizeof(stock_item));\n"
                 "if (!stock_item) goto L_a4a54;",
        0xa49da: "r5 = rc_ld16((const uint8_t*)stock_item + 0x6u);",
        0xa49f2: "r14 = B + 0xa49f7u; swd_select_bottle_item(selection, m, (const uint8_t*)stock_item);\nr0 = 0;",
        0xa4a2e: "r3 = rc_ld16((const uint8_t*)stock_item + 0x6u);",
        0xa4a32: "rc_st16((uint8_t*)stock_item + 0x6u, r3);",
        0xa4a76: direct_result(0xa4a7a, f"swd_game_offset(swd_find_property(m, {HEAD}, r1))"),
        0xa4ab0: f"r3 = ({HEAD} != NULL);",
        0xa4ab8: direct_result(0xa4abc, count),
        0xa4ac2: "r14 = B + 0xa4ac7u; swd_sort_live_stock(m);",
        0xa4b26: f"{HEAD} = (SwdItemProperty*)swd_game_pointer(m, r0);",
        # Every selection call below starts from index zero. The window path
        # reads its native head directly instead of carrying a sentinel spill.
        **dict.fromkeys((0xa4b88, 0xa4b8e, 0xa4c2c, 0xa4c32, 0xa4cd0, 0xa4cd6, 0xa4d74, 0xa4d7a,
                         0xa4e0a, 0xa4e3c, 0xa4e3e, 0xa4eba, 0xa4eee, 0xa4ef0, 0xa5a7c), ""),
        **{pc: f"r14 = B + {resume | 1:#x}u; {CURSOR} = {HEAD};" for pc, resume in (
            (0xa4ad0, 0xa4ad4), (0xa4b92, 0xa4b96), (0xa4c36, 0xa4c3a),
            (0xa4cda, 0xa4cde), (0xa4d7e, 0xa4d82), (0xa5a68, 0xa5a6c),
        )},
        # Consume ingredients and add the result to the typed stock head.
        **dict.fromkeys((0xa598e, 0xa5996, 0xa5998, 0xa59da, 0xa5a36, 0xa5a44, 0xa5a58,
                         0xa5b7c, 0xa5b7e, 0xa5b82, 0xa5b84), ""),
        0xa599a: count_call(0xa599e),
        0xa59e2: count_call(0xa59e6),
        0xa5a3a: count_call(0xa5a3e),
        0xa5a4a: direct_result(0xa5a4e, count),
    })


def port_live_stock_list(lifted, module, got):
    regions = menu_array_regions(module, got, LIVE_STOCK_LIST_BINDINGS)
    targets = RETIRED_TARGETS | {pc | 1 for pc in RETIRED_TARGETS}
    if any(read_word(module.initial, offset, 4) - module.base in targets for offset in module.initial):
        raise ValueError("Unexpected stored live stock function address")

    path = lifted / "swd_funcs_022.c"
    source = include_properties(path.read_text(encoding="utf-8"))
    write_changed(path, port_live_stock_logic(source).encode("utf-8"))
    port_live_stock_window(lifted)

    names = "|".join(f"swd_f_{entry:08x}" for entry in RETIRED_FUNCTIONS)
    for filename, pattern in (
        ("swd_table.c", rf"^  \{{0x[0-9a-f]+u, (?:{names}), [^\n]+\n"),
        ("swd_decls.h", rf"^void (?:{names})\(rc_state \*s\);\n"),
    ):
        path = lifted / filename
        source = path.read_text(encoding="utf-8")
        write_changed(path, re.sub(pattern, "", source, flags=re.M).encode("utf-8"))

    stale = re.compile(rf"\b(?:0x193380u|0xfffffa28u|LiveStock|{names})\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy live stock access in {path.name}")
    return regions
