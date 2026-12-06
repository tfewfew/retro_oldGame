"""Use the overlay animation for all mouse-cursor state and rendering."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


CURSOR = "swd_overlay_animations->mouse_cursor"
LAST_ACTION = "swd_overlay_animations->last_cursor_action"
MOUSE_CURSOR_BINDINGS = {
    0xe03f0: ("MouseCursor", CURSOR, 0xd8, tuple(
        (pool, SWD_GOT_BASE) for pool in (0x9c68c, 0x9c70c, 0xa2138, 0xb90d4, 0xbc300, 0xc6eb8, 0xccf74, 0xd1978)
    )),
}

CURSOR_EDITS = {
    20: {
        **dict.fromkeys((0x9c0e8, 0x9c0f0, 0x9c1f2, 0x9c1fa, 0x9c260, 0x9c268,
                         0x9c3ae, 0x9c3b6, 0x9c6c6, 0x9c6c8), ""),
        **dict.fromkeys((0x9c0f4, 0x9c1fe, 0x9c26c, 0x9c3b8), f"{CURSOR}.action_id = r1;"),
        0x9c6ca: f"{CURSOR}.action_id = r2;",
    },
    21: {0xa1f72: "", 0xa1f78: "", 0xa1f7a: f"{CURSOR}.action_id = r2;"},
    26: {0xb8d86: "", 0xb8d8a: "", 0xb8d8c: f"{CURSOR}.action_id = r2;"},
    27: {
        **dict.fromkeys((0xbbc70, 0xbbc78, 0xbbe5c, 0xbbe62, 0xbc0a8, 0xbc0ac), ""),
        **dict.fromkeys((0xbbc7a, 0xbbe64, 0xbc0ae), f"{CURSOR}.action_id = r1;"),
        0xbbe70: f"{CURSOR}.action_id = r2;",
    },
    28: {
        **dict.fromkeys((0xc6d90, 0xc6d92, 0xc6d94, 0xc6d96, 0xc6da4, 0xc6daa, 0xc6dac, 0xc6dc6, 0xc6dce), ""),
        0xc6d98: f"r2 = {LAST_ACTION};",
        0xc6d9a: f"r0 = swd_game_offset(&{CURSOR});",
        0xc6d9e: f"r3 = {CURSOR}.action_id;",
        0xc6da6: f"if (!fz) {{ {CURSOR}.frame_delay = 0; }}",
        0xc6dae: f"{LAST_ACTION} = r3;",
        0xc6db8: f"r1 = {CURSOR}.frame_id;",
        0xc6dbc: f"r0 = {CURSOR}.frame_file_id;",
        0xc6dc8: f"r1 = {CURSOR}.ghost;",
        0xc6dd2: f"r1 = {LAST_ACTION};",
        0xc6de8: f"r7 = {CURSOR}.draw_flags;",
        0xc6dee: f"r0 = (uint32_t){CURSOR}.offset_x;",
        0xc6df4: f"r1 = (uint32_t){CURSOR}.offset_y;",
        0xc6e2c: f"r7 = {CURSOR}.action_id;",
        0xc6e2e: f"r6 = {CURSOR}.sequence_id;",
        0xc6e30: "r2 = 0;",  # The cursor has no parent object ID.
        0xc6e32: f"r3 = {CURSOR}.file_id;",
    },
    29: {
        **dict.fromkeys((0xcc7de, 0xcc7e4, 0xcc7e6, 0xcc7ea, 0xcc7ee, 0xcc7fa, 0xcc800), ""),
        0xcc7f0: f"r14 = B + 0xcc7f5u; {CURSOR} = (SwdActData){{0}};",
        0xcc7f4: f"r0 = swd_game_offset(&{CURSOR});",
        0xcc7fe: f"{CURSOR}.file_id = r2;",
        0xcc806: f"r0 = swd_game_offset(&{CURSOR});",
        0xcce80: "r2 = 0;",
        0xcce82: f"r3 = {CURSOR}.file_id;",
        0xcce84: f"r5 = {CURSOR}.action_id;",
        0xcce86: f"r4 = {CURSOR}.sequence_id;",
    },
    31: {0xd1468: "", 0xd1472: "", 0xd1474: f"{CURSOR}.action_id = r0;"},
}


def port_mouse_cursor(lifted, module, got):
    regions = menu_array_regions(module, got, MOUSE_CURSOR_BINDINGS)
    action_address = 0x1945b4
    if read_word(module.initial, action_address, 4):
        raise ValueError("Unexpected saved cursor action")
    regions.add((action_address, 4))
    for pool, pc_base in ((0xc6ebc, 0xc6d9a), (0xc6ec0, 0xc6db0), (0xc6ec8, 0xc6dd2)):
        if read_word(module.initial, pool, 4) != action_address - pc_base:
            raise ValueError(f"Unexpected cursor action address at {pool:#x}")
        regions.add((pool, 4))

    for shard, edits in CURSOR_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        for header in ("swd_game_objects.h", "swd_runtime.h"):
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions
