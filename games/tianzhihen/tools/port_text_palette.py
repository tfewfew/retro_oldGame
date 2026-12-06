"""Move the original text color palettes into named renderer tables."""

import struct

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


TEXT_PALETTE_BINDINGS = {
    0xe03cc: ("Color", "swd_text_colors", 64, (
        (0xc37b0, 0xc3776), (0xc776c, 0xc7724),
        *((pc, SWD_GOT_BASE) for pc in (0x9adfc, 0xa6eec, 0xb9998, 0xc4978, 0xc5238, 0xc6588, 0xc7500, 0xc86d8)),
    )),
    0xe0a40: ("ColorBk", "swd_text_backgrounds", 64, (
        (0xc37ac, 0xc3760), (0xb999c, SWD_GOT_BASE), (0xc4974, SWD_GOT_BASE),
    )),
}


PALETTE_EDITS = {
    20: {
        **dict.fromkeys((0x9aac0, 0x9aac2, 0x9aac4, 0x9aade, 0x9ab28, 0x9ac60, 0x9ac70, 0x9ac74,
                         0x9ac7a, 0x9adb0, 0x9adc2, 0x9adc6, 0x9adcc), ""),
        **dict.fromkeys((0x9aaf0, 0x9ab34, 0x9add0), "r4 = (uint16_t)swd_text_colors[5];"),
        0x9ac7e: "r14 = (uint16_t)swd_text_colors[5];",
    },
    22: {
        **dict.fromkeys((0xa6b12, 0xa6b1a, 0xa6b22, 0xa6b24, 0xa6c3e, 0xa6d60), ""),
        0xa6b2e: "r7 = (uint16_t)swd_text_colors[6];",
        0xa6c44: "r14 = (uint16_t)swd_text_colors[6];",
        0xa6d68: "r2 = (uint16_t)swd_text_colors[6];",
    },
    26: {
        **dict.fromkeys((0xb9800, 0xb9802, 0xb9804, 0xb9806, 0xb980a, 0xb980e, 0xb9844), ""),
        0xb9808: "r3 = swd_text_colors[r4 >> 2];",
        0xb9826: "swd_text_colors[r4 >> 2] = r3;",
        0xb9828: "r3 = swd_text_backgrounds[r4 >> 2];",
        0xb983e: "swd_text_backgrounds[r4 >> 2] = r3;",
        0xb9840: "r14 = B + 0xb9845u; swd_convert_pixels(&swd_text_colors[r4 >> 2], r1);",
        0xb9848: "r14 = B + 0xb984du; swd_convert_pixels(&swd_text_backgrounds[r4 >> 2], r1);",
        0xb984c: "r2 = (uint16_t)swd_text_colors[r4 >> 2];",
        0xb984e: "r3 = (uint16_t)swd_text_backgrounds[r4 >> 2];",
        0xb9854: "swd_text_colors[r4 >> 2] = r2;",
        0xb985a: "swd_text_backgrounds[r4 >> 2] = r3;",
    },
    28: {
        **dict.fromkeys((0xc3742, 0xc375c, 0xc375e, 0xc3766, 0xc3772, 0xc3774, 0xc441a, 0xc4420,
                         0xc4422, 0xc444a, 0xc4d84, 0xc4d90, 0xc4d9a, 0xc4da0, 0xc62c6, 0xc62dc), ""),
        0xc3762: "r1 = (uint16_t)swd_text_backgrounds[r11];",
        0xc3780: "r5 = (uint16_t)swd_text_colors[r6];",
        0xc4428: "r1 = (uint16_t)swd_text_backgrounds[4];",
        0xc4454: "r6 = (uint16_t)swd_text_colors[4];",
        0xc4da8: "r14 = (uint16_t)swd_text_colors[2];",
        **{pc: f"r{reg} = swd_text_colors[0];" for pc, reg in (
            (0xc62e4, 7), (0xc635e, 3), (0xc6382, 9), (0xc63e6, 7), (0xc6420, 7), (0xc6476, 3),
            (0xc649e, 7), (0xc665c, 3), (0xc66fa, 3), (0xc67de, 3), (0xc67f2, 3), (0xc6882, 8),
        )},
        0xc669c: "r3 = swd_text_colors[3];",
    },
    29: {
        **dict.fromkeys((0xc720a, 0xc720e, 0xc7248, 0xc724c, 0xc72fe, 0xc7302, 0xc73b2, 0xc73b6,
                         0xc7462, 0xc7466, 0xc7718, 0xc7720, 0xc7722, 0xc85a8, 0xc85b6), ""),
        0xc721e: "r1 = swd_text_colors[r3];",
        **dict.fromkeys((0xc72be, 0xc735c, 0xc7412, 0xc74ba), "r1 = swd_text_colors[r1];"),
        0xc772a: "r2 = (uint16_t)swd_text_colors[3];",
        0xc85bc: "r9 = (uint16_t)swd_text_colors[r12];",
    },
}


def port_text_palette(lifted, module, got):
    regions = menu_array_regions(module, got, TEXT_PALETTE_BINDINGS, initialized=True)
    header = lifted / "swd_lookup_tables.h"
    source = lifted / "swd_lookup_tables.c"
    declarations = []
    definitions = []
    for slot, (_, name, size, _) in TEXT_PALETTE_BINDINGS.items():
        base = got[slot].target
        initializer = bytes(module.initial.get(base + offset, 0) for offset in range(size))
        colors = struct.unpack("<16I", initializer)
        declaration = f"uint32_t {name}[{len(colors)}]"
        rows = ["    " + ", ".join(f"{color:#08x}u" for color in colors[i:i + 4]) + "," for i in range(0, len(colors), 4)]
        declarations.append(f"extern {declaration};\n")
        definitions.append(f"\n{declaration} = {{\n" + "\n".join(rows) + "\n};\n")
    write_changed(header, (header.read_text(encoding="utf-8") + "".join(declarations)).encode("utf-8"))
    write_changed(source, (source.read_text(encoding="utf-8") + "".join(definitions)).encode("utf-8"))

    for shard, edits in PALETTE_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_lookup_tables.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_lookup_tables.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions
