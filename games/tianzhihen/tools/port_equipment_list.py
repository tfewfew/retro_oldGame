"""Use a native head for the equipment list and move nodes without a sentinel."""

import re

from port_battle_roll_menu import instruction
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


EQUIPMENT_LIST_BINDINGS = {
    0xe0784: ("eprop", "swd_equipment_items", 0xb4,
              ((0xa6988, 0xa695c), (0xa8764, 0xa873a), (0xa87b4, 0xa878a),
               *((pc, SWD_GOT_BASE) for pc in (0xa6938, 0xa6a14, 0xa7ad4, 0xa7c48, 0xa8370, 0xa8470,
                                               0xa8550, 0xa862c, 0xa8704, 0xa8860, 0xa8b68, 0xa9100)))),
}

REJECTED_EQUIPMENT_BINDINGS = {
    0xe07e0: ("missHead", "swd_rejected_equipment_items", 0xb4,
              ((0xa8340, SWD_GOT_BASE), (0xa8b80, SWD_GOT_BASE))),
}
EQUIPMENT_SNAPSHOT_RETIREMENTS = {0xe07e4: "write-only equipment inventory snapshot"}

FILTER_ENTRY = 0xa67c0
FILTER_RESUME = 0xa6816
COUNT_ENTRY = 0xb6470
COUNT_NAME = "swd_change_property_count"
HEAD = "swd_equipment_items"


def port_property_count_change(lifted):
    path = lifted / "swd_funcs_025.c"
    source = path.read_text(encoding="utf-8")
    signature = f"void swd_f_{COUNT_ENTRY:08x}(rc_state *s) {{"
    source = source.replace(signature, (
        signature + f"\n  {COUNT_NAME}(s, NULL);\n}}\n\n"
        f"void {COUNT_NAME}(rc_state *s, SwdItemProperty** head) {{"
    ), 1)
    resume = "  if (rc_entry_offset(s, B) != 0xb6470u)"
    source = source.replace(resume, resume + "\n    memcpy(&head, sp, sizeof(head));\n" + resume, 1)
    source = replace_instructions(source, {
        COUNT_ENTRY: instruction(source, COUNT_ENTRY) + "\nsp -= sizeof(head);\nmemcpy(sp, &head, sizeof(head));",
        0xb6474: "r8 = head ? 0u : r0;",
        0xb6476: "r4 = head ? swd_game_offset(*head) : LD32(r0);",
        0xb64ec: "r3 = head ? swd_game_offset(*head) : LD32(r8);",
        0xb64f4: "if (head) *head = (SwdItemProperty*)swd_game_pointer(m, r4); else { ST32(r8, r4); }",
        0xb64fc: "r6 = r8;",
        0xb65d0: "if (head && !r6) *head = (SwdItemProperty*)swd_game_pointer(m, r3); else { ST32(r6, r3); }",
        **{pc: "sp += sizeof(head);\n" + instruction(source, pc)
           for pc in (0xb64f8, 0xb652a, 0xb65aa, 0xb65b8, 0xb65be, 0xb65e2, 0xb65f0, 0xb6620)},
    })
    write_changed(path, source.encode("utf-8"))


def remove_filter(source):
    definition = re.compile(r"^/\* _Z16GetBodyPointPropP6_prop_S0_i \*/\nvoid swd_f_000a67c0\(rc_state \*s\) \{.*?^\}\n\n",
                            re.M | re.S)
    source, changes = definition.subn("", source, count=1)
    if changes != 1:
        raise ValueError("Missing equipment filter definition")
    repay = re.compile(r"^void swd_f_000a6950\(rc_state \*s\) \{.*?^\}", re.M | re.S)
    source, changes = repay.subn(
        "void swd_f_000a6950(rc_state *s) {\n"
        "  RC_LOCALS(swd_base);\n"
        "  RC_SYNC_IN();\n"
        "  RC_TICK();\n"
        "  const uint32_t stock = B + 0x129cc4u; /* PropHead */\n"
        "  SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(stock));\n"
        "  ST32(stock, swd_game_offset(swd_return_equipment_items(m, swd_equipment_items, first)));\n"
        "  swd_equipment_items = NULL;\n"
        "  r0 = 0;\n"
        "  EXIT(r14);\n"
        "L_exit:\n"
        "  RC_SYNC_OUT();\n"
        "  rc_set_pc(s, npc);\n"
        "}", source, count=1)
    if changes != 1:
        raise ValueError("Missing equipment repayment definition")
    return source


def direct_result(resume, result):
    return f"r14 = B + {resume | 1:#x}u; r0 = {result};"


def count_call(resume):
    return (f"r14 = B + {resume | 1:#x}u; "
            f"CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + {resume | 1:#x}u, &{HEAD});")


def port_equipment_list(lifted, module, got):
    regions = menu_array_regions(module, got, EQUIPMENT_LIST_BINDINGS)
    if any(read_word(module.initial, offset, 4) - module.base in
           {FILTER_ENTRY, FILTER_ENTRY | 1, FILTER_RESUME, FILTER_RESUME | 1} for offset in module.initial):
        raise ValueError("Unexpected reference to the replaced equipment filter")

    at = f"swd_game_offset(swd_property_at(m, {HEAD}, (int32_t)r0))"
    count = f"swd_count_properties(m, {HEAD})"
    edits = {
        22: {
            **dict.fromkeys((0xa68c2, 0xa68ca, 0xa68d0, 0xa690e, 0xa6918, 0xa69a6, 0xa69b8, 0xa7490, 0xa749a), ""),
            0xa68d2: "r14 = B + 0xa68d7u;\n"
                     "{ SwdItemProperty* source = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
                     "  SwdItemProperty* remainder = swd_filter_equipment_items(m, source, swd_lookup_equipment_types[r2], swd_fcs_Icon);\n"
                     "  ST32(r0, swd_game_offset(remainder)); }",
            0xa68e8: f"r4 = swd_game_offset({HEAD});",
            0xa68fa: "r6 = 0u;",
            0xa690a: f"if (r6) {{ ST32(r6, r0); }} else {{ {HEAD} = (SwdItemProperty*)swd_game_pointer(m, r0); }}",
            0xa6910: direct_result(0xa6914, count),
            0xa6920: f"swd_equipment_item_cursor = {HEAD};",
            0xa69ba: f"{HEAD} = NULL;",
            0xa749c: f"r3 = ({HEAD} != NULL);",
        },
        23: {
            **dict.fromkeys((0xa7c08, 0xa7c0a, 0xa7c0e, 0xa7c16, 0xa8250, 0xa826c, 0xa83ca, 0xa83d0,
                             0xa83d4, 0xa83e6, 0xa84ae, 0xa84b4, 0xa84b8, 0xa84ca, 0xa858e, 0xa8594, 0xa8598,
                             0xa85aa, 0xa866a, 0xa8670, 0xa8674, 0xa8686, 0xa8732, 0xa8736, 0xa8738, 0xa8782,
                             0xa8786, 0xa8788, 0xa87fc, 0xa8802, 0xa88b2, 0xa88b6, 0xa88be, 0xa89aa, 0xa89dc,
                             0xa89e6, 0xa8a98, 0xa8aa0, 0xa8ab2, 0xa8aba, 0xa8abc, 0xa8abe, 0xa8ac0, 0xa8ace,
                             0xa8ad4, 0xa8ad8, 0xa8adc, 0xa8ade, 0xa8ae0, 0xa8ae4, 0xa8ae6, 0xa9062, 0xa9064), ""),
            0xa826e: f"{HEAD} = NULL;",
            **{pc: direct_result(resume, at) for pc, resume in (
                (0xa7c12, 0xa7c16), (0xa83ea, 0xa83ee), (0xa84ce, 0xa84d2), (0xa85ae, 0xa85b2),
                (0xa868a, 0xa868e), (0xa873c, 0xa8740), (0xa878c, 0xa8790), (0xa8aa2, 0xa8aa6), (0xa9066, 0xa906a),
            )},
            **{pc: f"r14 = B + {resume | 1:#x}u; swd_equipment_item_cursor = {HEAD};" for pc, resume in (
                (0xa83d6, 0xa83da), (0xa84ba, 0xa84be), (0xa859a, 0xa859e),
                (0xa8676, 0xa867a), (0xa8806, 0xa880a), (0xa89f8, 0xa89fc),
            )},
            0xa88c0: direct_result(0xa88c4, f"swd_game_offset(swd_property_at(m, {HEAD}, (int32_t)r1))"),
            0xa89ac: count_call(0xa89b0),
            0xa89de: direct_result(0xa89e2, count),
            0xa8ab6: count_call(0xa8aba),
            0xa8ad0: count_call(0xa8ad4),
            0xa8aea: "r14 = B + 0xa8aefu;\n"
                     "{ uint32_t type_flags = swd_lookup_equipment_types[swd_bpoint];\n"
                     "  SwdItemProperty* remainder = swd_filter_equipment_items(m, swd_equipment_items, type_flags, swd_fcs_Icon);\n"
                     "  if (remainder) {\n"
                     "    const uint32_t stock = B + 0x129cc4u; /* PropHead */\n"
                     "    SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(stock));\n"
                     "    ST32(stock, swd_game_offset(swd_return_equipment_items(m, remainder, first)));\n"
                     "  }\n"
                     "}",
            0xa8b0a: f"r3 = swd_game_offset({HEAD});",
            0xa8b12: "r0 = 0u;",
            0xa8b32: "if (r0) { r14 = B + 0xa8b37u; CALL(swd_f_000b6470, B + 0xb6471u, B + 0xa8b37u); }\n"
                     "else { " + count_call(0xa8b36) + " }",
        },
    }
    for shard, replacements in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        start = source.index("\n", source.rindex("#include ")) + 1
        source = source[:start] + '#include "swd_property_lists.h"\n' + source[start:]
        if shard == 22:
            source = remove_filter(source)
        write_changed(path, replace_instructions(source, replacements).encode("utf-8"))

    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8")
    source = source.replace("void swd_f_000a67c0(rc_state *s);\n", "", 1)
    declaration = "void swd_f_000b6470(rc_state *s);\n"
    source = source.replace(declaration, declaration + f"void {COUNT_NAME}(rc_state *s, struct SwdItemProperty** head);\n", 1)
    write_changed(decls, source.encode("utf-8"))
    port_property_count_change(lifted)

    table = lifted / "swd_table.c"
    source = table.read_text(encoding="utf-8")
    source = re.sub(r"^  \{0x[0-9a-f]+u, swd_f_000a67c0, [^\n]+\n", "", source, flags=re.M)
    write_changed(table, source.encode("utf-8"))

    stale = re.compile(r"\b(?:0x1934f0u|0xfffffaacu|eprop|swd_f_000a67c0)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipment list access in {path.name}")
    return regions


def port_equipment_rejections(lifted, module, got):
    snapshot = {
        0xe07e4: ("TPropHead", "", 0xb4, ((0xa8350, SWD_GOT_BASE),)),
    }
    regions = menu_array_regions(module, got, REJECTED_EQUIPMENT_BINDINGS | snapshot)
    if read_word(module.initial, 0xa834c, 4) != (0xdf9d8 - SWD_GOT_BASE) & 0xffffffff:
        raise ValueError("Unexpected equipment snapshot source")
    regions.add((0xa834c, 4))

    path = lifted / "swd_funcs_022.c"
    source = path.read_text(encoding="utf-8")
    source = replace_instructions(source, {
        0xa6996: "swd_clear_equipment_rejections(m);\n" + instruction(source, 0xa6996),
    })
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_023.c"
    source = path.read_text(encoding="utf-8")
    source = replace_instructions(source, {
        **dict.fromkeys((0xa81e4, 0xa8202, 0xa8208, 0xa820a, 0xa8210, 0xa8212, 0xa8214, 0xa8216,
                         0xa89d0, 0xa89d6), ""),
        0xa8204: "r14 = B + 0xa8209u; swd_clear_equipment_rejections(m);",
        0xa89d8: "r14 = B + 0xa89ddu;\n"
                 f"CALL_WITH_OUTPUT({COUNT_NAME}, B + 0xb6471u, B + 0xa89ddu, &swd_rejected_equipment_items);",
    })
    write_changed(path, source.encode("utf-8"))

    stale = re.compile(r"\b(?:0x193658u|0x1935a4u|0xfffffb08u|0xfffffb0cu|missHead|TPropHead)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy equipment rejection or snapshot access in {path.name}")
    return regions
