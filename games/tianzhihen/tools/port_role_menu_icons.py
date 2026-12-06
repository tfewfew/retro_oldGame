"""Name the party icon layout and remove the unused work-menu descriptor."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ROLE_ICON_BINDINGS = {
    0xe0674: ("GRDB_RoleIcon", "swd_role_menu_icons", 114, (
        (0xa0d60, 0xa0cfe), (0xa1644, SWD_GOT_BASE), (0xa1de4, SWD_GOT_BASE), (0xad3a8, SWD_GOT_BASE),
        (0xb37a0, 0xb3762), (0xb3810, 0xb37c2), (0xb3878, 0xb382a), (0xb38d0, 0xb3892), (0xb3928, 0xb38ea),
    )),
}
WORK_MENU_SLOT = 0xe0908
SELECTED_ROLE_BINDINGS = {
    0xe085c: ("srole", "swd_selected_menu_role", 4, (
        (0xade88, 0xade5c),
        *((pc, SWD_GOT_BASE) for pc in (
            0xac1dc, 0xac33c, 0xac450, 0xac56c, 0xad144, 0xad3ac, 0xad4f0, 0xadcd4, 0xadddc, 0xae438, 0xae54c,
        )),
    )),
}


ICON_EDITS = {
    21: {
        **dict.fromkeys((0xa0cf0, 0xa0cf6, 0xa0cfa, 0xa0cfc, 0xa0d00, 0xa0d02, 0xa0d06, 0xa0d0a,
                         0xa0d0e, 0xa0d12, 0xa0d16, 0xa0d1a, 0xa0d1c, 0xa0d1e, 0xa0d20, 0xa0d22,
                         0xa0d26, 0xa0d28, 0xa0d2a, 0xa0d2c, 0xa0d38, 0xa0d4e, 0xa0d50, 0xa0d54,
                         0xa0d56, 0xa0d5a, 0xa0f3c, 0xa0f46, 0xa1230, 0xa1752, 0xa175e, 0xa1766,
                         0xa1776, 0xa1788, 0xa17d6, 0xa188c, 0xa18fe, 0xa1934, 0xa195e, 0xa1988), ""),
        0xa0cfe: "for (uint32_t i = 0; i < SWD_MENU_MEMBER_CAPACITY; ++i) swd_role_menu_icons[i].role_id = UINT16_MAX;",
        0xa0d40: "if (fn == fv) { swd_role_menu_icons[r5].role_id = (uint16_t)r0; }",
        # The following entry is hidden. At four members the old address
        # calculation spilled into the unused work-menu record.
        0xa0d4a: "if (r5 < SWD_MENU_MEMBER_CAPACITY) swd_role_menu_icons[r5].x = swd_role_menu_icons[r5].y;",
        0xa0f98: "r3 = swd_role_menu_icons[r7].role_id;",
        **dict.fromkeys((0xa0fae, 0xa1c26), "r1 = swd_role_menu_icons[r7].x;"),
        **dict.fromkeys((0xa0fb6, 0xa0fd6, 0xa0ff4, 0xa1008, 0xa104c, 0xa1086, 0xa10c0, 0xa1c30),
                        "r2 = swd_role_menu_icons[r7].y;"),
        **dict.fromkeys((0xa110a, 0xa117c, 0xa11ae, 0xa11d6, 0xa11fe), "r1 = swd_role_menu_icons[r7].y;"),
        **dict.fromkeys((0xa176c, 0xa177e, 0xa178c, 0xa17e0, 0xa1812, 0xa1848), "r2 = swd_role_menu_icons[0].y;"),
        **dict.fromkeys((0xa1892, 0xa1904, 0xa193a, 0xa1966, 0xa1990), "r1 = swd_role_menu_icons[0].y;"),
    },
    24: {
        **dict.fromkeys((0xad2f2, 0xad2f8, 0xad2fa, 0xad300, 0xad30a, 0xb018c, 0xb0196, 0xb0198, 0xb01a4,
                         0xb01a6, 0xb01ac, 0xb01ae, 0xb01b4, 0xb01b6, 0xb01bc, 0xb01be, 0xb01c4,
                         0xb01c6, 0xb01ca, 0xb01cc, 0xb0252), ""),
        0xad304: "if (r0 >= SWD_MENU_MEMBER_CAPACITY) r0 = 0;\nr2 = swd_role_menu_icons[r0].role_id;",
        0xad310: "if (fz && r1 != 0) { RC_TICK(); goto L_ad304; }",
    },
    25: {
        **dict.fromkeys((0xb3758, 0xb375e, 0xb3760, 0xb3772, 0xb37b4, 0xb37be, 0xb37c0, 0xb37e0, 0xb37e4,
                         0xb3820, 0xb3826, 0xb3828, 0xb3848, 0xb384c, 0xb3888, 0xb388e, 0xb3890, 0xb38a2,
                         0xb38e0, 0xb38e6, 0xb38e8, 0xb38fa), ""),
        **dict.fromkeys((0xb3778, 0xb38a8, 0xb3900), "r2 = swd_role_menu_icons[r3].role_id;"),
        **dict.fromkeys((0xb37e6, 0xb384e), "r1 = swd_role_menu_icons[r2].role_id;"),
    },
}


def port_role_menu_icons(lifted, module, got):
    regions = menu_array_regions(module, got, ROLE_ICON_BINDINGS | {
        WORK_MENU_SLOT: ("GRDB_WorkMenu", None, 56, ((0xb0268, 0xb019a),)),
    }, initialized=True)
    for shard, edits in ICON_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_selected_menu_role(lifted, module, got):
    regions = menu_array_regions(module, got, SELECTED_ROLE_BINDINGS)
    edits = {
        23: {
            **dict.fromkeys((0xac156, 0xac158, 0xac2c8, 0xac2ca), ""),
            **dict.fromkeys((0xac15a, 0xac164, 0xac2cc), "r3 = swd_selected_menu_role;"),
            **dict.fromkeys((0xac15e, 0xac2d4), "swd_selected_menu_role = r3;"),
            0xac170: "swd_selected_menu_role = r0;",
        },
        24: {
            **dict.fromkeys((0xac406, 0xac408, 0xac516, 0xac518, 0xace0a, 0xace0c,
                             0xad312, 0xad314, 0xad416, 0xad41a, 0xad9a0, 0xad9a2, 0xadd62, 0xadd66,
                             0xade54, 0xade58, 0xade5a, 0xae35e, 0xae360, 0xae498, 0xae4a4), ""),
            **dict.fromkeys((0xac40a, 0xac51a, 0xac524, 0xacde2, 0xace10, 0xae362), "r3 = swd_selected_menu_role;"),
            **dict.fromkeys((0xad9a4, 0xad9b6, 0xade60, 0xade74), "r0 = swd_selected_menu_role;"),
            **dict.fromkeys((0xac412, 0xac51e), "swd_selected_menu_role = r3;"),
            **dict.fromkeys((0xad316, 0xadd68), "swd_selected_menu_role = r1;"),
            **dict.fromkeys((0xae368, 0xae4aa), "swd_selected_menu_role = r5;"),
            0xac530: "swd_selected_menu_role = r0;",
            0xad41c: "swd_selected_menu_role = r2;",
        },
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions
