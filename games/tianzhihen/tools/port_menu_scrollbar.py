"""Pass scroll bar positions as a native structure through the menu renderer."""

from port_events import replace_instructions
from port_result_outputs import port_result_routines
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


SCROLLBAR_BINDINGS = {
    0xe06e8: ("mBarS1", "swd_primary_scrollbar", 0x10,
              (0xa300c, 0xa6754, 0xa7b28, 0xa9568, 0xad110, 0xafedc, 0xb0694, 0xb43d0, 0xb5170,
               0xb5fd0, 0xb62b0, 0xb90cc)),
    0xe087c: ("mBarS2", "swd_secondary_scrollbar", 0x10, (0xad160, 0xb0184, 0xb067c, 0xb43d4)),
    0xe07c0: ("BAr1Up", "swd_equipment_scrollbar.track_top", 4, (0xa7b38,)),
    0xe07c4: ("BAr1Dn", "swd_equipment_scrollbar.track_bottom", 4, (0xa7b3c,)),
    0xe07c8: ("BAr2Up", "swd_equipment_scrollbar.thumb_top", 4, (0xa7b40,)),
    0xe07cc: ("BAr2Dn", "swd_equipment_scrollbar.thumb_bottom", 4, (0xa7b44,)),
}


def port_menu_scrollbar(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in SCROLLBAR_BINDINGS.items():
        record = got[slot]
        if (record.symbol, record.size, read_word(module.initial, record.target, size)) != (symbol, size, 0):
            raise ValueError(f"Unexpected scroll bar storage for {symbol}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected scroll bar displacement at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool in pools)))

    calls = {
        22: ((0xa2e9c, "primary", (0xa2e18, 0xa2e88, 0xa2e8c, 0xa2e90, 0xa2e92, 0xa2e94, 0xa2e96, 0xa2e98, 0xa2e9a)),
             (0xa6502, "primary", (0xa6482, 0xa64ee, 0xa64f2, 0xa64f6, 0xa64f8, 0xa64fa, 0xa64fc, 0xa64fe, 0xa6500)),
             (0xa776c, "primary", (0xa7720, 0xa775a, 0xa775c, 0xa7760, 0xa7762, 0xa7764, 0xa7766, 0xa7768, 0xa776a)),
             (0xa78c2, "equipment", (0xa7878, 0xa7888, 0xa7896, 0xa7898, 0xa78b0, 0xa78b2, 0xa78b4, 0xa78b8,
                                     0xa78ba, 0xa78bc, 0xa78be, 0xa78c0))),
        23: ((0xa9510, "primary", (0xa94c2, 0xa94fc, 0xa9500, 0xa9504, 0xa9506, 0xa9508, 0xa950a, 0xa950c, 0xa950e)),),
        24: ((0xac90c, "primary", (0xac8c0, 0xac8f8, 0xac8fc, 0xac900, 0xac902, 0xac904, 0xac906, 0xac908, 0xac90a)),
             (0xacfec, "secondary", (0xacfa8, 0xacfd8, 0xacfdc, 0xacfde, 0xacfe2, 0xacfe4, 0xacfe6, 0xacfe8, 0xacfea)),
             (0xaf7e4, "primary", (0xaf78e, 0xaf7d2, 0xaf7d4, 0xaf7d8, 0xaf7da, 0xaf7dc, 0xaf7de, 0xaf7e0, 0xaf7e2)),
             (0xb0100, "secondary", (0xb00ba, 0xb00ee, 0xb00f0, 0xb00f4, 0xb00f6, 0xb00f8, 0xb00fa, 0xb00fc, 0xb00fe))),
        25: ((0xb5e90, "primary", (0xb5e46, 0xb5e76, 0xb5e7a, 0xb5e7e, 0xb5e80, 0xb5e84, 0xb5e88, 0xb5e8a,
                                  0xb5e8e, 0xb613e, 0xb616a)),),
        26: ((0xb8c4c, "primary", (0xb8c06, 0xb8c3a, 0xb8c3c, 0xb8c40, 0xb8c42, 0xb8c44, 0xb8c46, 0xb8c48, 0xb8c4a)),),
    }
    extra_edits = {
        24: {**dict.fromkeys((0xb05b8, 0xb05ea, 0xb05f6, 0xb05f8, 0xb05fc, 0xb05fe, 0xb0600, 0xb0604,
                              0xb060a, 0xb060c, 0xb0610, 0xb0612, 0xb0614, 0xb0618), ""),
             0xb05f4: "swd_primary_scrollbar = (SwdMenuScrollbar){0};",
             0xb0606: "swd_secondary_scrollbar = (SwdMenuScrollbar){0};"},
        25: {**dict.fromkeys((0xb433c, 0xb433e, 0xb435e, 0xb4362, 0xb4366, 0xb4368, 0xb436c, 0xb4370,
                              0xb4376, 0xb4378, 0xb437c, 0xb437e, 0xb4382, 0xb4386, 0xb5062, 0xb5064), ""),
             0xb4358: "swd_primary_scrollbar = (SwdMenuScrollbar){0};",
             0xb4372: "swd_secondary_scrollbar = (SwdMenuScrollbar){0};",
             0xb5066: "r1 = swd_primary_scrollbar.track_bottom;",
             0xb506c: "r1 = swd_primary_scrollbar.track_top;",
             0xb5072: "r1 = swd_primary_scrollbar.thumb_bottom;",
             0xb507a: "r2 = swd_primary_scrollbar.thumb_top;"},
    }
    for shard, sites in calls.items():
        edits = extra_edits.get(shard, {})
        for pc, row, setup in sites:
            edits.update(dict.fromkeys(setup, ""))
            edits[pc] = (f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_f_000a0554_body, "
                         f"B + 0xa0555u, B + {pc + 5:#x}u, &swd_{row}_scrollbar);")
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_021.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("void swd_f_000a0554(")
    start = source.rindex("/*", 0, start)
    declarations = ("SwdMenuScrollbar swd_primary_scrollbar;\n"
                    "SwdMenuScrollbar swd_secondary_scrollbar;\n"
                    "SwdMenuScrollbar swd_equipment_scrollbar;\n\n")
    source = source[:start] + declarations + source[start:]
    write_changed(path, source.encode("utf-8"))
    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace('#include "rc_gen.h"\n',
                                                      '#include "rc_gen.h"\n#include "swd_menu_scrollbar.h"\n', 1)
    write_changed(path, source.encode("utf-8"))

    port_result_routines(lifted, {
        0xa0554: ("SwdMenuScrollbar", 36 + 8 + 0x34, (0xa0734, 0xa0748), {
            **dict.fromkeys((0xa057a, 0xa058c, 0xa058e, 0xa05ae, 0xa05b4, 0xa05b6, 0xa0648, 0xa0670), ""),
            0xa0562: "s->ext[16] = LD32(sp + 0x60u + sizeof(output));",
            0xa0568: "s->ext[17] = LD32(sp + 0x64u + sizeof(output));",
            0xa05d6: "output->track_top = r0;",
            0xa05d8: "output->track_bottom = r5;",
            0xa066e: "output->thumb_top = r4;",
            0xa0674: "output->thumb_bottom = r9;",
        }),
    }, (21,))
    return regions
