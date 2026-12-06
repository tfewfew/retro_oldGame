"""Use native pointers for the four party spellbook heads."""

import re

from port_events import replace_instructions
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ROLE_MAGIC_BINDINGS = {
    0xdff2c: ("MagicHead", "swd_role_magic_heads", 0x10,
              ((0x5af64, 0x5af24), (0x88f60, 0x88ec2), (0xad748, 0xad716), (0xcd6d0, 0xcd64c),
               *((pc, SWD_GOT_BASE) for pc in (0x5bd54, 0x75acc, 0x88bdc, 0x9a34c, 0x9b9b8,
                                               0xad6b8, 0xbfbfc, 0xccfd4)))),
}


def read_head(register, index):
    return f"{register} = swd_game_offset(swd_role_magic_heads[{index}]);"


def write_head(index, register):
    return f"swd_role_magic_heads[{index}] = (SwdItemProperty*)swd_game_pointer(m, {register});"


def port_role_magic(lifted, module, got):
    regions = menu_array_regions(module, got, ROLE_MAGIC_BINDINGS)
    edits = {
        9: {
            **dict.fromkeys((0x5af1e, 0x5af20, 0x5af22, 0x5af26, 0x5b90e, 0x5b922, 0x5b954), ""),
            0x5af24: "r6 = 0;",
            0x5af28: read_head("r5", "r6++"),
            0x5af4a: "(void)ADDS(r6, ~((uint32_t)SWD_ROLE_MAGIC_LIST_COUNT), 1);",
            0x5b958: "r14 = B + 0x5b95du;\n"
                     "{ SwdBattlePartyMember* member = (SwdBattlePartyMember*)swd_game_pointer(m, r4);\n"
                     "  member->inventory.magic_head = swd_role_magic_heads[r2];\n"
                     "  member->inventory.magic_cursor = member->inventory.magic_head; }",
        },
        13: {
            **dict.fromkeys((0x75974, 0x75976, 0x7597e, 0x75a0a), ""),
            **{pc: read_head("r5", "r3") for pc in (0x7597a, 0x75a14)},
        },
        17: {
            **dict.fromkeys((0x88a2a, 0x88a34, 0x88ebc, 0x88ebe, 0x88ec0), ""),
            **{pc: read_head(reg, "r6") for pc, reg in (
                (0x88a3c, "r9"), (0x88ae6, "r3"), (0x88af0, "r3"), (0x88afc, "r3"),
                (0x88b14, "r1"), (0x88b36, "r12"),
            )},
            **{pc: write_head("r6", reg) for pc, reg in ((0x88a5c, "r3"), (0x88a6e, "r9"), (0x88af6, "r3"))},
            **{pc: read_head(reg, "r7") for pc, reg in (
                (0x88ec2, "r8"), (0x88f00, "r3"), (0x88f0a, "r3"), (0x88f16, "r3"), (0x88f26, "r1"),
            )},
            **{pc: write_head("r7", reg) for pc, reg in ((0x88edc, "r3"), (0x88f10, "r3"), (0x88f36, "r8"))},
        },
        20: {
            **dict.fromkeys((0x99f06, 0x99f0c, 0x99f14, 0x9b604, 0x9b60c), ""),
            0x99f18: "swd_reset_role_magic_lists(m);",
            0x99f52: "r10 = r9 >> 2;",
            **{pc: read_head("r3", "r10") for pc in (0x99f74, 0x99f7c)},
            0x9b610: read_head("r1", "r1"),
        },
        24: {
            **dict.fromkeys((0xad54e, 0xad554, 0xad55a, 0xad55c, 0xad6f6, 0xad712, 0xad714, 0xad72a), ""),
            0xad560: "r14 = B + 0xad565u;\n"
                     "{ uint8_t* head = (uint8_t*)swd_role_magic_heads[r0];\n"
                     "  SwdItemProperty* first = head ? (SwdItemProperty*)swd_game_pointer(m, rc_ld32(head)) : NULL;\n"
                     "  first = swd_collect_magic_menu_items(m, first);\n"
                     "  if (head) rc_st32(head, swd_game_offset(first)); }",
            0xad716: read_head("r3", "r0"),
            0xad726: read_head("r3", "r0"),
        },
        27: {
            **dict.fromkeys((0xbf484, 0xbf48c), ""),
            0xbf490: read_head("r0", "r3"),
            **{pc: read_head("r0", "r0") for pc in (0xc2ffe, 0xc3048)},
        },
        29: {
            **dict.fromkeys((0xccc40, 0xccc42, 0xccc48), ""),
            0xccc46: "r5 = 0;",
            **{pc: read_head("r0", "r5") for pc in (0xccc4c, 0xccc64)},
            0xccc74: write_head("r5++", "r0"),
            0xccc78: "(void)ADDS(r5, ~((uint32_t)SWD_ROLE_MAGIC_LIST_COUNT), 1);",
            **{pc: read_head("r0", index) for index, pc in enumerate((0xccc8a, 0xccca8, 0xcccc6, 0xccce4))},
        },
        30: {},
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = include_properties(path.read_text(encoding="utf-8"))
        if shard == 20:
            start = source.index("L_99f1a: RC_BLOCK(0x99f1au);")
            stop = source.index("  /*99f42*/", start)
            source = source[:start] + source[stop:]
        if shard == 24:
            start = source.index("  { SwdItemProperty* first =", source.index("  /*ad560*/"))
            stop = source.index("L_ad564:", start)
            source = source[:start] + source[stop:]
        if shard == 30:
            start = source.index("  /*cd644*/")
            stop = source.index("  /*cd682*/", start)
            source = source[:start] + "  /*cd644*/ swd_clear_role_magic_lists(m); r0 = 0;\n" + source[stop:]
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))

    stale = re.compile(r"\b(?:0x129cb4u|0xfffff254u|MagicHead)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy spellbook table access in {path.name}")
    return regions
