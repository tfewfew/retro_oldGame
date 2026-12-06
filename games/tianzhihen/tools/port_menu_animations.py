"""Use named animation records for the menu, inventory and store."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


INSTRUCTION = re.compile(r"^  /\*([0-9a-f]+)\*/ ")
DIRECT_ADDRESS = re.compile(r"\(B \+ (0x[0-9a-f]+)u\) /\* (\w+) \*/")


MENU_ANIMATION_BINDINGS = {
    0xdfcd0: ("MenuFrame", "swd_menu_animations->frame", 0x98),
    0xe03d4: ("mWallPaper", "swd_menu_animations->wallpaper", 0x98),
    0xe03e8: ("RolePic", "swd_menu_animations->role_portrait", 0x98),
    0xe0434: ("mMenuTitle", "swd_menu_animations->menu_title", 0x98),
    0xe0438: ("mRoleTitle", "swd_menu_animations->role_title", 0x98),
    0xe043c: ("mRoleHPfore", "swd_menu_animations->health_bar", 0x98),
    0xe0440: ("mRoleMPfore", "swd_menu_animations->magic_bar", 0x98),
    0xe0444: ("mRoleBPfore", "swd_menu_animations->battle_points_bar", 0x98),
    0xe0448: ("mRoleXPback", "swd_menu_animations->experience_background", 0x98),
    0xe044c: ("mScrlBar_Btn", "swd_menu_animations->scroll_thumb", 0x98),
    0xe0450: ("mScrlBar_Bar", "swd_menu_animations->scroll_track", 0x98),
    0xe0454: ("mScrlBar_Up", "swd_menu_animations->scroll_up", 0x98),
    0xe0458: ("mScrlBar_Dn", "swd_menu_animations->scroll_down", 0x98),
    0xe045c: ("mItemPic", "swd_menu_animations->item_picture", 0x98),
    0xe0460: ("ricon", "swd_menu_animations->role_icons", 0x260),
    0xe0464: ("mMainIcon", "swd_menu_animations->main_icon", 0x98),
    0xe0468: ("eBody", "swd_menu_animations->equipment_portrait", 0x98),
    0xe07a4: ("TabSheet", "swd_menu_animations->tab_sheet", 0x98),
    0xe09cc: ("SmallLine", "swd_menu_animations->store_separator", 0x98),
}

FIELD_ACCESSES = (
    ("battle_points_bar.action_id", "ST32", 0x8, (
        0x9f4c0,
    )),
    ("battle_points_bar.file_id", "ST32", 0x0, (
        0x9f4a0,
    )),
    ("equipment_portrait.action_id", "ST32", 0x8, (
        0x9f50e, 0xa4088, 0xa63e2, 0xa7362, 0xa7374, 0xa738e, 0xb288c, 0xb2f18, 0xb3060, 0xb3074,
        0xb3086, 0xb30a6, 0xb30b6, 0xb30d2, 0xb30e8, 0xb3bfc, 0xb3c0e, 0xb3c20,
    )),
    ("equipment_portrait.file_id", "ST32", 0x0, (
        0x9f4b4, 0xa4086, 0xa63e0, 0xa735c, 0xb2888, 0xb2f14, 0xb305c, 0xb3070, 0xb3082, 0xb30a2,
        0xb30ba, 0xb30ce, 0xb30e4, 0xb3bf8,
    )),
    ("equipment_portrait.sequence_id", "ST32", 0x34, (
        0xa7366,
    )),
    ("experience_background.action_id", "ST32", 0x8, (
        0x9f4d6,
    )),
    ("experience_background.file_id", "ST32", 0x0, (
        0x9f4a8,
    )),
    ("frame.action_id", "ST32", 0x8, (
        0x748a4, 0x74c02, 0x74f06, 0x75d28, 0x75e2a, 0x7637a, 0x7650c, 0x76e1e, 0x76fb4, 0x773ae,
        0x7750a, 0x77606, 0x7772a, 0x77d54, 0x77f64, 0x77fdc, 0x78064, 0x7873c, 0x79404, 0x79700,
        0x799e2, 0x9f512, 0xa0520, 0xa480a,
    )),
    ("frame.file_id", "ST32", 0x0, (
        0x59bbe, 0x73876, 0x73e34, 0x741a2, 0x7452a, 0x748a8, 0x74bfe, 0x74f02, 0x75d22, 0x75e28,
        0x76378, 0x76508, 0x76e1c, 0x76fb2, 0x773ac, 0x77508, 0x77604, 0x77728, 0x77d52, 0x77f62,
        0x77fda, 0x78062, 0x78738, 0x78acc, 0x7903a, 0x79402, 0x796fe, 0x799de, 0x9f510, 0xa051c,
        0xa4806,
    )),
    ("frame.frame_file_id", "LD16", 0x4a, (
        0x738a6, 0x73e78, 0x73e90, 0x741ee, 0x74214, 0x748e4, 0x74902, 0x74c20, 0x74c68, 0x74f3e,
        0x75d52, 0x75e50, 0x75ea6, 0x7639e, 0x763ea, 0x76e62, 0x76fec, 0x77192, 0x773d8, 0x7741c,
        0x77536, 0x77584, 0x77632, 0x77680, 0x77756, 0x77772, 0x77d78, 0x77dce, 0x77f96, 0x78018,
        0x7809a, 0x7880e, 0x78b04, 0x79078, 0x790a0, 0x79438, 0x7971c, 0x79768, 0x79a04, 0x79a20,
        0x9b188, 0xa0528, 0xa09ec, 0xa5ff8, 0xa9980, 0xb3af8, 0xb869e,
    )),
    ("item_picture.action_id", "LD32", 0x8, (
        0xa530e, 0xa5370, 0xa53c0,
    )),
    ("item_picture.action_id", "ST32", 0x8, (
        0xa0ef8, 0xa1730, 0xa2fec, 0xa4fce, 0xa52f2, 0xa5354, 0xa53a6, 0xa65f0, 0xa6656, 0xb217e,
        0xb28f6, 0xb295a, 0xb2a00, 0xb2a0c, 0xb2a18, 0xb2a38, 0xb2a42, 0xb2a4c, 0xb2a6e, 0xb2a8c,
        0xb2b04, 0xb2b20, 0xb2ed8, 0xb2ede, 0xb58d6, 0xb59ee, 0xb5a08, 0xb5a26, 0xb5a40, 0xb5a52,
        0xb5a70, 0xb5b0e, 0xb5b28, 0xb6116, 0xb611e,
    )),
    ("item_picture.file_id", "LD32", 0x0, (
        0xa530c, 0xa536e, 0xa53be,
    )),
    ("item_picture.file_id", "ST32", 0x0, (
        0xa0efc, 0xa1736, 0xa2fe6, 0xa4fca, 0xa52fa, 0xa535c, 0xa53a4, 0xa65f8, 0xa665a, 0xa7498,
        0xa827c, 0xb217c, 0xb28f4, 0xb2958, 0xb58da,
    )),
    ("item_picture.frame_file_id", "LD16", 0x4a, (
        0xa532a, 0xa5388, 0xa53d8,
    )),
    ("item_picture.frame_id", "LD16", 0x4c, (
        0xa5322, 0xa5384, 0xa53d4,
    )),
    ("item_picture.sequence_id", "LD32", 0x34, (
        0xa530a, 0xa536c, 0xa53bc,
    )),
    ("item_picture.sequence_id", "ST32", 0x34, (
        0xa2ff2, 0xa4fc6, 0xa52f4, 0xa5356, 0xa53a8, 0xa65f2, 0xa665c,
    )),
    ("magic_bar.action_id", "ST32", 0x8, (
        0x9f48c,
    )),
    ("magic_bar.file_id", "ST32", 0x0, (
        0x9f49c,
    )),
    ("main_icon.action_id", "ST32", 0x8, (
        0x9f7f4,
    )),
    ("main_icon.file_id", "ST32", 0x0, (
        0x9f7c0,
    )),
    ("menu_title.draw_flags", "LD32", 0x18, (
        0x9f7aa,
    )),
    ("menu_title.draw_flags", "ST32", 0x18, (
        0x9f7b6,
    )),
    ("menu_title.file_id", "ST32", 0x0, (
        0x9f46c,
    )),
    ("menu_title.sequence_id", "ST32", 0x34, (
        0x9f474, 0x9f480, 0x9f7a2,
    )),
    ("role_icons[0].action_id", "ST32", 0x8, (
        0x9f502, 0xa129c, 0xa2280, 0xa2386,
    )),
    ("role_icons[0].file_id", "ST32", 0x0, (
        0x9f4ea, 0xa12a0, 0xa226c, 0xa23a6,
    )),
    ("role_icons[1].action_id", "ST32", 0x8, (
        0x9f4b6, 0xa12b6, 0xa2284, 0xa2388,
    )),
    ("role_icons[1].file_id", "ST32", 0x0, (
        0x9f4f0, 0xa12ac, 0xa2270, 0xa23ac,
    )),
    ("role_icons[2].action_id", "ST32", 0x8, (
        0x9f506, 0xa2288, 0xa2394,
    )),
    ("role_icons[2].file_id", "ST32", 0x0, (
        0x9f4f8, 0xa2274, 0xa23b4,
    )),
    ("role_icons[3].action_id", "ST32", 0x8, (
        0x9f50a, 0xa228c, 0xa23a2,
    )),
    ("role_icons[3].file_id", "ST32", 0x0, (
        0x9f4fc, 0xa2278, 0xa23b8,
    )),
    ("role_title.action_id", "ST32", 0x8, (
        0xa2206, 0xb6b9c,
    )),
    ("role_title.file_id", "ST32", 0x0, (
        0xb6b7e,
    )),
    ("role_title.sequence_id", "ST32", 0x34, (
        0xb6b92,
    )),
    ("scroll_down.action_id", "ST32", 0x8, (
        0xa225c, 0xb6ba4,
    )),
    ("scroll_down.file_id", "ST32", 0x0, (
        0xa2258, 0xb6b8a,
    )),
    ("scroll_down.sequence_id", "ST32", 0x34, (
        0xb6b9a,
    )),
    ("scroll_thumb.action_id", "ST32", 0x8, (
        0x9f4ca,
    )),
    ("scroll_thumb.file_id", "ST32", 0x0, (
        0x9f4ac,
    )),
    ("scroll_up.action_id", "ST32", 0x8, (
        0xa2250, 0xb6ba0,
    )),
    ("scroll_up.file_id", "ST32", 0x0, (
        0xa224a, 0xb6b84,
    )),
    ("scroll_up.sequence_id", "ST32", 0x34, (
        0xb6b96,
    )),
    ("store_separator.action_id", "ST32", 0x8, (
        0xb6b8e,
    )),
    ("store_separator.file_id", "ST32", 0x0, (
        0xb6b7c,
    )),
    ("store_separator.sequence_id", "ST32", 0x34, (
        0xb6b90,
    )),
    ("tab_sheet.action_id", "ST32", 0x8, (
        0xa765a, 0xac72e, 0xb051a,
    )),
    ("tab_sheet.file_id", "ST32", 0x0, (
        0xa7658, 0xac72a, 0xb0514,
    )),
    ("wallpaper.action_id", "ST32", 0x8, (
        0x9b08a, 0xa2238, 0xa2398, 0xa280c, 0xa3706, 0xa4080, 0xa47e6, 0xa5ab0, 0xa5b1a, 0xa5ba8,
        0xa5c6e, 0xa607e, 0xa6688, 0xad778, 0xae6fa, 0xae76e, 0xae7c4, 0xb085e, 0xb1d14,
    )),
    ("wallpaper.file_id", "ST32", 0x0, (
        0x9aeba, 0xa2240, 0xa280a, 0xa3704, 0xa4082, 0xa47ea, 0xa5aae, 0xa5b18, 0xa5ba4, 0xa5c6c,
        0xa607c, 0xa6686,
    )),
)

POOL_ACCESSES = {
    0xdfcd0: (
        0x59ebc, 0x738f0, 0x740f8, 0x74478, 0x7482c, 0x74ba0, 0x74df0, 0x75088, 0x75db0, 0x762c0, 0x76498,
        0x76d44, 0x76f24, 0x770cc, 0x77340, 0x774d0, 0x77874, 0x77f2c, 0x789b8, 0x78f64, 0x79368, 0x796a8,
        0x7996c, 0x79bdc, 0x7a1ac, 0x9adec, 0x9b288, 0x9f560, 0xa0a48, 0xa4960, 0xa66e0, 0xa7ac8, 0xa99c0,
        0xad0bc, 0xafef8, 0xb21a4, 0xb4174, 0xb5f3c, 0xb9074,
    ),
    0xe03d4: (
        0x9b118, 0x9f524, 0xa211c, 0xa2414, 0xa2834, 0xa375c, 0xa4198, 0xa4958, 0xa5bfc, 0xa66f0, 0xae71c,
        0xae790, 0xae7fc, 0xafee4, 0xb0890, 0xb1da4, 0xb30fc,
    ),
    0xe03e8: (
        0x9bd44,
    ),
    0xe0434: (
        0x9f528, 0x9f874,
    ),
    0xe0438: (
        0x9f52c, 0xa2128, 0xa240c, 0xb6bc0,
    ),
    0xe043c: (
        0x9f530, 0xa1658, 0xa1dec,
    ),
    0xe0440: (
        0x9f534, 0xa165c, 0xa1df0,
    ),
    0xe0444: (
        0x9f538, 0xa1660, 0xa1df4,
    ),
    0xe0448: (
        0x9f53c, 0xa1650, 0xa1de8,
    ),
    0xe044c: (
        0x9f540, 0xa07a8,
    ),
    0xe0450: (
        0x9f544, 0xa07b0,
    ),
    0xe0454: (
        0x9f548, 0xa07b4, 0xa2418, 0xb6bb8,
    ),
    0xe0458: (
        0x9f54c, 0xa07b8, 0xa241c, 0xb6bbc,
    ),
    0xe045c: (
        0x9f550, 0xa1638, 0xa1de0, 0xa302c, 0xa5244, 0xa541c, 0xa6760, 0xa7274, 0xa7ad0, 0xa8374, 0xafeec,
        0xb21a8, 0xb3144, 0xb5fa0, 0xb6bb4, 0xb90e0,
    ),
    0xe0460: (
        0x9f554, 0xa1640, 0xa1dd4, 0xa2420, 0xb3108, 0xb6bb0, 0xb9070,
    ),
    0xe0464: (
        0x9f558, 0x9f87c,
    ),
    0xe0468: (
        0x9f55c, 0xa419c, 0xa6748, 0xa7acc, 0xb313c, 0xb4190,
    ),
    0xe07a4: (
        0xa7278, 0xa7b04, 0xad0e4, 0xafeac, 0xb064c,
    ),
    0xe09cc: (
        0xb6bc4,
    ),
}


def port_menu_animations(lifted, module, got):
    regions = menu_array_regions(module, got, {
        slot: (symbol, binding, size, tuple((pool, SWD_GOT_BASE) for pool in POOL_ACCESSES[slot]))
        for slot, (symbol, binding, size) in MENU_ANIMATION_BINDINGS.items()
    })
    bindings = {got[slot].target: (symbol, binding) for slot, (symbol, binding, _) in MENU_ANIMATION_BINDINGS.items()}
    field_accesses = {pc: (field, operation, offset) for field, operation, offset, pcs in FIELD_ACCESSES for pc in pcs}
    indexed_accesses = {
        0xa0f8c: "swd_menu_animations->role_icons[r7].file_id = r2;",
        0xa0fa2: "swd_menu_animations->role_icons[r7].action_id = r0;",
        0xa0fac: "r0 = swd_game_offset(&swd_menu_animations->role_icons[r7]);",
        0xa16dc: "swd_menu_animations->role_icons[r6].file_id = r5;",
        0xa170a: "swd_menu_animations->role_icons[r6].action_id = r0;",
        0xb2744: "r0 = swd_game_offset(&swd_menu_animations->role_icons[r5]);",
        0xb6b56: "swd_menu_animations->role_icons[r4 - 1u].action_id = r10;",
        0xb6b5a: "swd_menu_animations->role_icons[r4 - 1u].sequence_id = r11;",
        0xb6b62: "swd_menu_animations->role_icons[r4 - 1u].file_id = r0;",
        0xb863c: "r0 = swd_game_offset(&swd_menu_animations->role_icons[r7]);",
    }
    addressed = set()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        lines = []
        for line in source.splitlines(keepends=True):
            instruction = INSTRUCTION.match(line)
            if instruction:
                pc = int(instruction[1], 16)
                if pc in indexed_accesses:
                    code = indexed_accesses.pop(pc)
                    line = f"  /*{pc:x}*/ {code}\n" if code else ""
                elif pc in field_accesses:
                    field, operation, offset = field_accesses.pop(pc)
                    line = replace_field_access(line, f"swd_menu_animations->{field}", operation, offset)

            def named_address(match):
                address = int(match[1], 16)
                if address not in bindings:
                    return match[0]
                symbol, binding = bindings[address]
                if symbol != match[2]:
                    raise ValueError(f"Unexpected menu animation at {address:#x}: {match[2]}")
                addressed.add(address)
                member = f"{binding}[0]" if symbol == "ricon" else binding
                return f"swd_game_offset(&{member})"

            lines.append(DIRECT_ADDRESS.sub(named_address, line))
        updated = "".join(lines)
        if updated != source:
            for header in ("swd_runtime.h", "swd_game_objects.h"):
                include = f'#include "{header}"\n'
                if include not in updated:
                    updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
            write_changed(path, updated.encode("utf-8"))
    if field_accesses or indexed_accesses or addressed != bindings.keys():
        raise ValueError("Menu animation references changed")
    finish_menu_animation_ports(lifted, module, got)
    return regions


def replace_field_access(line, field, operation, offset):
    operation_pattern = rf"{operation}\(\(r\d+ \+ (0x[0-9a-f]+)u\)"
    if operation == "ST32":
        operation_pattern += r", (r\d+)\)"
    else:
        operation_pattern += r"\)"
    match, = re.finditer(operation_pattern, line)
    if int(match[1], 16) % 0x98 != offset:
        raise ValueError(f"Unexpected menu animation field access: {line.strip()}")
    value = f"{field} = {match[2]}" if operation == "ST32" else field
    return line[:match.start()] + value + line[match.end():]


def finish_menu_animation_ports(lifted, _module, _got):
    # The scrollbar and store keep the GOT base in private stack frames.
    address_uses = {
        14: {0x7a038: ("r7", "frame")},
        21: {0xa05dc: ("r8", "scroll_thumb"), 0xa0682: ("r8", "scroll_track"),
             0xa06fe: ("r6", "scroll_up"), 0xa0716: ("r4", "scroll_down")},
        22: {0xa70fe: ("r4", "item_picture"), 0xa7218: ("r3", "tab_sheet")},
        24: {0xaf608: ("r3", "tab_sheet"), 0xaf84a: ("r3", "wallpaper"),
             0xaf8c8: ("r3", "item_picture"), 0xaf97a: ("r6", "frame"),
             0xafcea: ("r8", "item_picture"), 0xafd36: ("r2", "frame")},
        26: {0xb8a6a: ("r7", "role_icons[0]"), 0xb8e3e: ("r5", "item_picture")},
    }
    field_uses = {
        14: {0x7a03c: "frame.file_id = r1;", 0x7a03e: "frame.action_id = r2;"},
        21: {0xa0704: "scroll_up.action_id = r3;", 0xa071c: "scroll_down.action_id = r3;",
             0xa0740: "scroll_down.action_id = r3;"},
        22: {0xa7102: "item_picture.file_id = r2;", 0xa7104: "item_picture.action_id = r3;",
             0xa721e: "tab_sheet.file_id = r7;", 0xa7224: "tab_sheet.action_id = r0;"},
        24: {0xaf60a: "tab_sheet.file_id = r7;", 0xaf60c: "tab_sheet.action_id = r0;",
             0xaf84c: "wallpaper.action_id = r2;", 0xaf8ca: "item_picture.file_id = r0;",
             0xaf8ce: "item_picture.action_id = r7;", 0xafcee: "item_picture.file_id = r3;",
             0xafdca: "item_picture.action_id = r1;", 0xafdd6: "item_picture.action_id = r2;"},
        26: {0xb8a6c: "role_icons[1].action_id = r3;", 0xb8a70: "role_icons[2].action_id = r3;",
             0xb8a74: "role_icons[3].action_id = r3;", 0xb8a78: "role_icons[0].action_id = r3;",
             0xb8b08: "role_icons[r8].action_id = r1;", 0xb8e42: "item_picture.action_id = r0;",
             0xb8e46: "item_picture.file_id = r3;", 0xb8e48: "item_picture.sequence_id = r6;"},
    }
    field_reads = {
        14: {0x7a060: ("r0", "frame.frame_file_id")},
        21: {0xa05ec: ("r0", "scroll_thumb.frame_file_id"), 0xa05f0: ("r1", "scroll_thumb.frame_id"),
             0xa0690: ("r0", "scroll_track.frame_file_id"), 0xa0694: ("r1", "scroll_track.frame_id"),
             0xa0768: ("r6", "scroll_track.sequence_id"), 0xa076c: ("r2", "scroll_track.file_id"),
             0xa0770: ("r3", "scroll_track.action_id"), 0xa078a: ("r4", "scroll_thumb.sequence_id"),
             0xa078e: ("r2", "scroll_thumb.file_id"), 0xa0792: ("r3", "scroll_thumb.action_id")},
        22: {0xa7118: ("r0", "item_picture.frame_file_id"), 0xa7128: ("r0", "item_picture.frame_file_id")},
        24: {0xaf982: ("r6", "frame.frame_file_id"), 0xafd54: ("r0", "frame.frame_file_id")},
        26: {0xb86d0: ("r0", "frame.frame_file_id")},
    }
    for shard, addresses in address_uses.items():
        edits = {pc: f"{register} = swd_game_offset(&swd_menu_animations->{member});"
                 for pc, (register, member) in addresses.items()}
        edits.update({pc: f"swd_menu_animations->{assignment}"
                      for pc, assignment in field_uses[shard].items()})
        edits.update({pc: f"{register} = swd_menu_animations->{member};"
                      for pc, (register, member) in field_reads[shard].items()})
        path = lifted / f"swd_funcs_{shard:03}.c"
        updated = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, updated.encode("utf-8"))
    return set()
