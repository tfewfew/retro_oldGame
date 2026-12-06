"""Use one native inventory head for save data, menus, scripts and battle."""

import re

from port_equipment_list import COUNT_NAME, direct_result
from port_events import replace_instructions
from port_live_stock_list import include_properties
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


HEAD = "swd_primary_inventory"
HEAD_OFFSET = f"swd_game_offset({HEAD})"
SET_HEAD = f"{HEAD} = (SwdItemProperty*)swd_game_pointer(m, r3);"

PRIMARY_INVENTORY_BINDINGS = {
    0xdf9d8: (
        "PropHead", HEAD, 0xb4,
        ((0x5ab90, 0x5ab0c), (0x5ab94, 0x5ab54), (0x5abd0, 0x5aba0), (0x5abd4, 0x5abb6),
         (0x5ac14, 0x5abe2), (0x5af18, 0x5aee4), (0xcd6cc, 0xcd628),
         *((pc, SWD_GOT_BASE) for pc in (
             0x5465c, 0x5bd58, 0x7b280, 0x9a350, 0x9b9bc, 0xa4654, 0xa4954, 0xa5c08, 0xa693c,
             0xb03f4, 0xb04b0, 0xb06fc, 0xb0d50, 0xb1548, 0xb1da8, 0xb711c, 0xb8160, 0xbe1ec,
             0xc151c, 0xccfcc))),
    ),
}


def inventory(register, bias=0x31a0):
    return f"&((SwdBattlePartyMember*)(m + ({register} - {bias:#x}u)))->inventory"


def advance(result, register, bias=0x31a0):
    return f"{result} = swd_game_offset(swd_advance_battle_item_cursor(m, {inventory(register, bias)}));"


def change_count(resume):
    return (f"r14 = B + {resume | 1:#x}u; CALL_WITH_OUTPUT({COUNT_NAME}, "
            f"B + 0xb6471u, B + {resume | 1:#x}u, &{HEAD});")


def find_property(resume):
    return direct_result(resume, f"swd_game_offset(swd_find_property(m, {HEAD}, r1))")


EDITS = {
    7: {
        **dict.fromkeys((0x53f48, 0x53f52), ""),
        0x53f54: change_count(0x53f58),
    },
    9: {
        **dict.fromkeys((0x5ab06, 0x5ab08, 0x5ab0a, 0x5ab4e, 0x5ab50, 0x5ab52,
                         0x5ab9a, 0x5ab9c, 0x5abb0, 0x5abb2, 0x5abdc, 0x5abde,
                         0x5aede, 0x5aee0, 0x5aee2, 0x5b912, 0x5b926, 0x5b93a, 0x5b95e), ""),
        0x5ab0c: f"r4 = {HEAD_OFFSET};\nif (!r4) goto L_5ab1a;",
        0x5ab1a: "r0 = 0xb4u; NZ(r0);",
        0x5ab1c: f"r8 = {HEAD_OFFSET};",
        0x5ab28: f"{HEAD} = (SwdItemProperty*)swd_game_pointer(m, r0);",
        0x5ab2e: f"r6 = {HEAD_OFFSET};",
        0x5ab54: "r0 = swd_game_offset(swd_battle_participants->empty_item_name);",
        0x5ab9e: f"r3 = {HEAD_OFFSET};\nif (!r3) EXIT(r14);",
        0x5abb4: f"r3 = {HEAD_OFFSET};\nif (!r3) EXIT(r14);",
        # The predecessor is empty until traversal reaches an inventory record.
        0x5abe0: "r4 = 0;",
        0x5abe2: f"r3 = {HEAD_OFFSET};\nif (!r3) goto L_5ac08;",
        0x5abea: "r2 = r4 ? LD16(r4 + 4u) : 0u;",
        **{pc: f"if (!r4) {HEAD} = (SwdItemProperty*)swd_game_pointer(m, r5);\nelse {{ ST32(r4, r5); }}"
           for pc in (0x5abfe, 0x5ac0e)},
        0x5aee4: f"r3 = {HEAD_OFFSET};",
        0x5aeea: "r1 = 0u;",
        0x5aefc: f"if ((!fc || fz)) r1 = r1 ? LD32(r1) : {HEAD_OFFSET};",
        0x5af00: f"if ((fc && !fz)) r3 = r1 ? LD32(r1) : {HEAD_OFFSET};",
        0x5af06: f"if ((fc && !fz)) {{\n  if (r1) {{ ST32(r1, r2); }}\n"
                 f"  else {HEAD} = (SwdItemProperty*)swd_game_pointer(m, r2);\n}}",
        0x5af08: "if ((fc && !fz)) r1 = 0u;",
        0x5af0a: f"r3 = r1 ? LD32(r1) : {HEAD_OFFSET};",
    },
    14: {
        **dict.fromkeys((0x7ac38, 0x7ac46, 0x7ac48, 0x7ac8e, 0x7acbc, 0x7acca), ""),
        0x7ac4a: find_property(0x7ac4e),
        0x7ac92: direct_result(0x7ac96, f"swd_game_offset(swd_unlink_property(m, &{HEAD}, r1))"),
        0x7accc: find_property(0x7acd0),
        0x78cdc: "r0 = 0u;",
        0x78cde: "r14 = B + 0x78ce3u; CALL_WITH_OUTPUT(swd_make_item_help, B + 0xa0411u, B + 0x78ce3u, "
                  f"{inventory('r3', 0x3180)});",
    },
    15: {
        0x7e88c: f"swd_reset_battle_item_cursor({inventory('r0', 0x3180)});",
        0x7e88e: "",
        0x802b0: f"swd_reset_battle_item_cursor({inventory('r0', 0x3180)});",
        0x802b2: "",
        **{pc: advance(result, owner) for pc, result, owner in (
            (0x80382, "r3", "r9"), (0x804ce, "r4", "r7"), (0x80534, "r4", "r7"),
            (0x80608, "r3", "r0"), (0x80640, "r3", "r0"), (0x80652, "r3", "r0"),
            (0x8069c, "r3", "r0"), (0x806e2, "r3", "r0"), (0x80710, "r3", "r0"),
            (0x8078e, "r3", "r2"), (0x808f6, "r3", "r2"), (0x8092e, "r3", "r2"),
            (0x80a74, "r3", "r7"), (0x80b40, "r3", "r7"), (0x80c24, "r1", "r7"),
            (0x80c88, "r1", "r5"), (0x80caa, "r1", "r5"), (0x80cfc, "r3", "r0"),
            (0x80d32, "r3", "r0"),
        )},
        **dict.fromkeys((0x80384, 0x804d0, 0x80536, 0x8060a, 0x80642, 0x80654, 0x8069e,
                         0x806e4, 0x80712, 0x80790, 0x808f8, 0x80930, 0x80a78, 0x80b46,
                         0x80c26, 0x80c8a, 0x80cac, 0x80cfe, 0x80d34), ""),
        # A consumed first item has no predecessor. Replace the authoritative head in that case.
        0x80b4c: f"if (r3) {{ ST32(r3, r8); }}\nelse {HEAD} = (SwdItemProperty*)swd_game_pointer(m, r8);",
        0x80b54: "r3 = r1 ? LD16(r1 + 0x4cu) : 0u;",
    },
    16: {
        0x851b8: "r2 = r3 ? LD16(r3 + 6u) : 0u;",
        0x86822: advance("r4", "r9", 0x3180),
        0x8686c: advance("r5", "r8"),
        **dict.fromkeys((0x86828, 0x86872, 0x868ce), ""),
        0x868d2: direct_result(0x868d6, f"swd_game_offset(swd_unlink_property(m, &{HEAD}, r1))"),
    },
    20: {
        **dict.fromkeys((0x99fbc, 0x99fbe, 0x99fe2, 0x99ffc, 0x9b63a), ""),
        0x99fc0: f"r7 = {HEAD_OFFSET};",
        0x99fca: SET_HEAD,
        0x99fd6: f"r7 = {HEAD_OFFSET};",
        0x99fea: change_count(0x99fee),
        0x9a004: change_count(0x9a008),
        0x9b63c: f"r1 = {HEAD_OFFSET};\ngoto L_9b642;",
        0x9b640: "r1 = LD32((r1 + 0x0u));\nL_9b642:",
    },
    21: {
        0xa041c: "if (inventory ? (!inventory->item_cursor && !inventory->item_cursor_before_first) : !r0) goto L_a045a;",
        0xa041e: "r4 = inventory ? (inventory->item_cursor ? rc_ld16((const uint8_t*)inventory->item_cursor + 4u) : 0u)"
                 " : LD16(r0 + 4u);",
    },
    22: {
        **dict.fromkeys((0xa4606, 0xa460c, 0xa47a6, 0xa47a8, 0xa4a42, 0xa4a46, 0xa4a48,
                         0xa5b3c, 0xa5b42, 0xa5b5a, 0xa5b64, 0xa5b6e, 0xa5b76, 0xa68c6, 0xa68cc), ""),
        0xa47aa: f"r3 = {HEAD_OFFSET};",
        0xa4a4a: find_property(0xa4a4e),
        0xa5b44: change_count(0xa5b48),
        0xa5b68: change_count(0xa5b6c),
        0xa5b78: change_count(0xa5b7c),
    },
    23: {
        **dict.fromkeys((0xaa90c, 0xaba58), ""),
        0xaa90e: f"r5 = {HEAD_OFFSET};",
        0xaba5a: change_count(0xaba5e),
    },
    24: {
        **dict.fromkeys((0xb0284, 0xb028e, 0xb0414, 0xb06be, 0xb06ca, 0xb06d0, 0xb06ea,
                         0xb0cfe, 0xb0d00, 0xb1236, 0xb1238, 0xb13ac, 0xb13c4), ""),
        0xb0292: f"r5 = {HEAD_OFFSET};",
        # Zero in r5 denotes the owner until the loop visits its first real predecessor.
        0xb0416: "r5 = 0u;",
        0xb0418: f"r4 = {HEAD_OFFSET};",
        0xb0494: f"if (r5) {{ ST32(r5, r3); }} else {{ {SET_HEAD} }}",
        0xb04a4: f"r4 = r5 ? LD32(r5) : {HEAD_OFFSET};",
        0xb06c0: change_count(0xb06c4),
        0xb06d4: change_count(0xb06d8),
        0xb0d02: direct_result(0xb0d06, f"swd_game_offset(swd_clone_properties(m, {HEAD}))"),
        0xb123a: f"r14 = B + 0xb123fu; swd_merge_property_counts(m, {HEAD});",
        0xb13c6: find_property(0xb13ca),
    },
    25: {
        **dict.fromkeys((0xb1d00, 0xb1d16, 0xb1d1a, 0xb1d1c, 0xb1d2a), ""),
        0xb1d1e: f"r14 = B + 0xb1d23u; swd_clear_properties(m, &{HEAD});",
        0xb1d42: f"{HEAD} = (SwdItemProperty*)swd_BackupOrgList;",
    },
    26: {
        **dict.fromkeys((0xb6f9e, 0xb6fa4, 0xb7edc, 0xb7eec, 0xb7fa6, 0xb7fa8,
                         0xb804e, 0xb8058, 0xb805c, 0xb8062), ""),
        0xb6fa6: f"r3 = {HEAD_OFFSET};",
        0xb7eee: change_count(0xb7ef2),
        0xb805e: change_count(0xb8062),
        0xb8066: find_property(0xb806a),
    },
    27: {
        **dict.fromkeys((0xbd94a, 0xbd952, 0xbd958, 0xbd95a, 0xbda2a, 0xbda30, 0xc0db4,
                         0xc0dbe, 0xc1256, 0xc1262, 0xc1280, 0xc1284), ""),
        0xbd95c: find_property(0xbd960),
        0xbda2c: change_count(0xbda30),
        0xbda3a: change_count(0xbda3e),
        0xc0dc2: find_property(0xc0dc6),
        0xc1266: change_count(0xc126a),
        0xc1288: find_property(0xc128c),
    },
    29: {
        **dict.fromkeys((0xccbe8, 0xccbea, 0xccc12, 0xccc14, 0xccc30), ""),
        0xccbee: f"r4 = {HEAD_OFFSET};",
        0xccbf8: SET_HEAD,
        0xccc04: f"r4 = {HEAD_OFFSET};",
        0xccc20: "r14 = B + 0xccc25u;",
        0xccc34: change_count(0xccc38),
    },
    30: {
        **dict.fromkeys((0xcd622, 0xcd624, 0xcd626), ""),
        0xcd628: f"r4 = {HEAD_OFFSET};",
        0xcd632: SET_HEAD,
        0xcd63e: f"r4 = {HEAD_OFFSET};",
    },
}


def port_inventory_consumers(source, shard):
    source = include_properties(source)
    if shard == 9:
        source = source.replace("  /*5ab1a*/", "L_5ab1a: RC_BLOCK(0x5ab1au);\n  /*5ab1a*/", 1)
    if shard == 21:
        source = source.replace(
            "void swd_f_000a0410(rc_state *s) {",
            "void swd_f_000a0410(rc_state *s) {\n"
            "  swd_make_item_help(s, NULL);\n"
            "}\n\n"
            "void swd_make_item_help(rc_state *s, const SwdBattleInventory* inventory) {",
            1,
        )
    if shard in (22, 23):
        source = re.sub(
            r"(?m)^( +)const uint32_t stock = B \+ 0x129cc4u; /\* PropHead \*/\n"
            r" +SwdItemProperty\* first = \(SwdItemProperty\*\)swd_game_pointer\(m, LD32\(stock\)\);\n"
            r" +ST32\(stock, swd_game_offset\((swd_return_\w+\(m, (?:\w+, )?)first\)\)\);",
            rf"\g<1>{HEAD} = \g<2>{HEAD});",
            source,
        )
    if shard == 22:
        source = source.replace(
            "{ SwdItemProperty* first = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
            "    ST32(r0, swd_game_offset(swd_filter_live_stock(m, first, r2))); }",
            f"{HEAD} = swd_filter_live_stock(m, {HEAD}, r2);",
        ).replace(
            "{ SwdItemProperty* source = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
            "    SwdItemProperty* remainder = swd_filter_equipment_items(m, source, swd_lookup_equipment_types[r2], swd_fcs_Icon);\n"
            "    ST32(r0, swd_game_offset(remainder)); }",
            f"{HEAD} = swd_filter_equipment_items(m, {HEAD}, swd_lookup_equipment_types[r2], swd_fcs_Icon);",
        )
    if shard == 26:
        source = source.replace(
            "{ SwdItemProperty* stock = (SwdItemProperty*)swd_game_pointer(m, LD32(r0));\n"
            "    swd_store_staging_items = swd_clone_properties(m, stock); }",
            f"swd_store_staging_items = swd_clone_properties(m, {HEAD});",
        )
    return replace_instructions(source, EDITS[shard])


def port_primary_inventory(lifted, module, got):
    regions = menu_array_regions(module, got, PRIMARY_INVENTORY_BINDINGS)
    for shard in EDITS:
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = port_inventory_consumers(path.read_text(encoding="utf-8"), shard)
        write_changed(path, source.encode("utf-8"))

    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8").replace(
        "struct SwdItemProperty;\n", "struct SwdItemProperty;\nstruct SwdBattleInventory;\n", 1,
    ).replace(
        "void swd_f_000a0410(rc_state *s);\n",
        "void swd_f_000a0410(rc_state *s);\n"
        "void swd_make_item_help(rc_state *s, const struct SwdBattleInventory* inventory);\n",
        1,
    )
    write_changed(decls, source.encode("utf-8"))

    legacy = re.compile(r"\b(?:0x129cc4u|0xffffed00u|PropHead|inventory\.item_head)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if legacy.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy primary inventory access in {path.name}")
    return regions
