"""Use native ghost-wall records in both scenario interpreters and the renderer."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


GHOST_WALL_BINDINGS = {
    0xe02cc: ("gWallHead", "swd_map_objects.ghost_walls", 24,
              ((0x7c044, SWD_GOT_BASE), (0x7cd84, SWD_GOT_BASE), (0xbd408, SWD_GOT_BASE),
               (0xbeea8, SWD_GOT_BASE), (0xbfc24, SWD_GOT_BASE), (0xc74f8, SWD_GOT_BASE),
               (0xca5a4, SWD_GOT_BASE), (0xcd704, 0xcd6e0))),
    0xe02d0: ("gwPtr", "swd_map_objects.current_ghost_wall", 4,
              ((0x7c048, SWD_GOT_BASE), (0x7cd8c, SWD_GOT_BASE))),
}

WALL_FIELDS = {
    0: "x",
    2: "y",
    4: "width",
    6: "height",
    8: "flags_and_id",
    10: "image",
    12: "row_x_offsets",
    16: "row_widths",
    20: "next",
}
WALL_POINTER_FIELDS = {12: "uint16_t", 16: "uint16_t", 20: "SwdGhostWall"}

READ_FIELD = re.compile(r"LD(S?)(8|16|32)\(\((r\d+) \+ 0x([0-9a-f]+)u\)\)")
WRITE_FIELD = re.compile(r"ST(16|32)\(\((r\d+) \+ 0x([0-9a-f]+)u\), (r\d+)\)")


def wall_read(match):
    signed, width, register, offset = match.groups()
    offset = int(offset, 16)
    field = f"((SwdGhostWall*)(m + {register}))->{WALL_FIELDS[offset]}"
    if offset in WALL_POINTER_FIELDS:
        return f"swd_game_offset({field})"
    if signed:
        return f"(uint32_t)(int32_t)(int{width}_t){field}"
    return f"(uint{width}_t){field}"


def wall_write(match):
    width, register, offset, value = match.groups()
    offset = int(offset, 16)
    field = f"((SwdGhostWall*)(m + {register}))->{WALL_FIELDS[offset]}"
    if offset in WALL_POINTER_FIELDS:
        return f"{field} = ({WALL_POINTER_FIELDS[offset]}*)swd_game_pointer(m, {value})"
    field_type = "uint16_t" if offset == 8 else "int16_t"
    return f"{field} = ({field_type}){value}"


def insert_wall(register):
    return ("{\n"
            f"  SwdGhostWall* wall = (SwdGhostWall*)(m + {register});\n"
            "  wall->next = swd_map_objects.ghost_walls;\n"
            "  swd_map_objects.ghost_walls = wall;\n"
            "}")


def unlink_wall(previous, current):
    return ("{\n"
            f"  SwdGhostWall* wall = (SwdGhostWall*)(m + {current});\n"
            f"  if ({previous}) {{\n"
            f"    ((SwdGhostWall*)(m + {previous}))->next = wall->next;\n"
            "  } else {\n"
            "    swd_map_objects.ghost_walls = wall->next;\n"
            "  }\n"
            "}")


WALL_HEAD = "swd_game_offset(swd_map_objects.ghost_walls)"
CURRENT_WALL = "swd_game_offset(swd_map_objects.current_ghost_wall)"

BATTLE_WALLS = {
    **dict.fromkeys((0x7bf40, 0x7bf44, 0x7bf48, 0x7bf4c, 0x7c494, 0x7c49c, 0x7c4ac,
                     0x7d438, 0x7d43c, 0x7d48c, 0x7d494, 0x7e396), ""),
    0x7bf50: f"r3 = {WALL_HEAD};",
    0x7bf54: "swd_map_objects.current_ghost_wall = swd_map_objects.ghost_walls;",
    0x7c04e: "swd_map_objects.current_ghost_wall = (SwdGhostWall*)swd_game_pointer(m, r3);",
    0x7c4a0: "r0 = 0;",
    0x7c4a6: f"r2 = {WALL_HEAD};",
    0x7c4b0: "swd_map_objects.current_ghost_wall = swd_map_objects.ghost_walls;",
    0x7c4dc: "swd_map_objects.current_ghost_wall = (SwdGhostWall*)swd_game_pointer(m, r3);",
    0x7d3ae: "r0 = sizeof(SwdGhostWall); NZ(r0);",
    0x7d3b6: "swd_map_objects.current_ghost_wall = (SwdGhostWall*)swd_game_pointer(m, r0);",
    0x7d3cc: f"r3 = {CURRENT_WALL};",
    0x7d3da: f"r5 = {CURRENT_WALL};",
    0x7d3fa: f"r10 = {CURRENT_WALL};",
    0x7d44a: f"r2 = {CURRENT_WALL};\n"
             "r0 = (uint32_t)(int32_t)((SwdGhostWall*)(m + r2))->height;",
    0x7d46c: f"r3 = {CURRENT_WALL};",
    0x7d47a: f"r2 = {CURRENT_WALL};",
    0x7d498: insert_wall("r2"),
    0x7e1b4: f"r2 = {CURRENT_WALL};",
    0x7e398: unlink_wall("r2", "r3"),
    0x7e3a0: f"r3 = {CURRENT_WALL};",
    0x7e3aa: f"r0 = {CURRENT_WALL};\nswd_map_objects.current_ghost_wall = NULL;",
}

SCENARIO_WALLS = {
    **dict.fromkeys((0xbd350, 0xbd352, 0xbe7da, 0xbf5e8, 0xbf5ec, 0xbfae6, 0xc0166, 0xc016e, 0xc2dec), ""),
    0xbd356: f"r3 = {WALL_HEAD};",
    0xbe7de: "r2 = 0;",
    0xbe7e2: f"r4 = {WALL_HEAD};",
    0xbf5f0: f"r4 = {WALL_HEAD};",
    0xbf5f2: "r6 = 0;",
    0xbf606: "r6 = r4;",
    0xbfae8: unlink_wall("r6", "r4"),
    0xbfafc: f"r4 = r6 ? swd_game_offset(((SwdGhostWall*)(m + r6))->next) : {WALL_HEAD};",
    0xc00c0: "r0 = sizeof(SwdGhostWall); NZ(r0);",
    0xc0176: insert_wall("r6"),
    0xc2dee: unlink_wall("r2", "r4"),
}

DRAW_WALLS = {
    **dict.fromkeys((0xc7198, 0xc719c, 0xc71d8, 0xc71de, 0xc7384, 0xca35e, 0xca360), ""),
    0xc71a0: f"r4 = {WALL_HEAD};",
    0xc71ac: "ST32(sp + 4u, 0);",
    0xc71da: "ST32(sp + 4u, r4);\nr4 = swd_game_offset(((SwdGhostWall*)(m + r4))->next);",
    0xc71dc: "",
    0xc738a: unlink_wall("r2", "r4"),
    0xc7392: f"r4 = r3 ? swd_game_offset(((SwdGhostWall*)(m + r3))->next) : {WALL_HEAD};",
    0xca362: f"r3 = {WALL_HEAD};",
}

CLEAR_WALLS = {
    **dict.fromkeys((0xcd6da, 0xcd6dc, 0xcd6de, 0xcd6e4), ""),
    0xcd6e0: f"swd_map_objects.current_ghost_wall = NULL;\nr4 = {WALL_HEAD};",
    0xcd6e6: "swd_map_objects.ghost_walls = ((SwdGhostWall*)(m + r4))->next;",
    0xcd6fa: f"r4 = {WALL_HEAD};",
}

WALL_ACCESS_PCS = {
    14: (0x7c04c, 0x7c058, 0x7c4b6, 0x7c4c6, 0x7c4d4, 0x7c4d6, 0x7d3bc, 0x7d3c0,
         0x7d3c8, 0x7d3d6, 0x7d3e4, 0x7d3f0, 0x7d3fe, 0x7d400, 0x7d41a, 0x7d450,
         0x7d45a, 0x7d466, 0x7d472, 0x7d480, 0x7d764, 0x7e1c0, 0x7e39a, 0x7e3a4),
    27: (0xbe7ea, 0xbe7f8, 0xbe800, 0xbe802, 0xbf5fe, 0xbf608, 0xbfaea, 0xbfaf0,
         0xc00ca, 0xc00d0, 0xc00d8, 0xc00e2, 0xc00ec, 0xc00f8, 0xc0104, 0xc010a,
         0xc0118, 0xc0130, 0xc0134, 0xc013c, 0xc014c, 0xc0152, 0xc015c, 0xc1b60,
         0xc2596, 0xc2df0, 0xc2df6),
    30: (0xcd6e8, 0xcd6ee),
}


def port_ghost_walls(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in GHOST_WALL_BINDINGS.items():
        record = got[slot]
        if (record.symbol, record.size, read_word(module.initial, record.target, size)) != (symbol, size, 0):
            raise ValueError(f"Unexpected ghost wall storage for {symbol}")
        for pool, base in pools:
            if read_word(module.initial, pool, 4) != (slot - base) & 0xffffffff:
                raise ValueError(f"Unexpected ghost wall displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool, _ in pools)))

    for shard, custom in ((14, BATTLE_WALLS), (27, SCENARIO_WALLS), (29, DRAW_WALLS), (30, CLEAR_WALLS)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        edits = dict(custom)
        for marker, line in re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M):
            pc = int(marker, 16)
            if pc in edits:
                continue
            if pc in WALL_ACCESS_PCS.get(shard, ()):
                updated = WRITE_FIELD.sub(wall_write, READ_FIELD.sub(wall_read, line))
            elif shard == 29 and 0xc71ae <= pc <= 0xc74ee:
                updated = READ_FIELD.sub(lambda match: wall_read(match) if match[3] == "r4" else match[0], line)
                updated = WRITE_FIELD.sub(lambda match: wall_write(match) if match[2] == "r4" else match[0], updated)
            else:
                continue
            if updated != line:
                edits[pc] = updated
        source = replace_instructions(source, edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions
