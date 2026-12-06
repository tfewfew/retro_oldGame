"""Keep the loaded map dimensions and buffers in the native map state."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


MAP_DATA_BINDINGS = {
    0xdf8bc: ("gMap", "swd_map_objects.map", 100, (
        (0x4ed9c, 0x4ed92), (0x4edc8, 0x4edaa), (0x4f86c, 0x4f262),
        (0x53020, 0x52f88), (0x53224, 0x53070), (0x53228, 0x530f4), (0x53564, 0x532ae),
        (0xc360c, 0xc35a2), (0xc36bc, 0xc3636), (0xc621c, 0xc61ca), (0xc878c, 0xc8706),
        (0xcb018, 0xcaa7c), (0xcbab8, 0xcba86), (0xcc1c4, 0xcc112),
        (0xcd554, 0xcd4d2), (0xcde40, 0xcdda4), (0xceee8, 0xcee90),
        *((pc, SWD_GOT_BASE) for pc in (
            0x53a4c, 0x5462c, 0x987f0, 0x98bf4, 0x9b994, 0xb9458, 0xba4c4, 0xba63c,
            0xbc328, 0xbc990, 0xc08e8, 0xc53d4, 0xc58a4, 0xc5a3c, 0xc5f24, 0xc657c,
            0xc7e08, 0xc8998, 0xc98f0, 0xca0dc, 0xca6a4, 0xca78c, 0xcba50, 0xcea78, 0xcfd30, 0xd1994,
        )),
    )),
}

MAP = "swd_map_objects.map"


def load_field(field, accesses):
    value = {
        "collision": f"swd_game_offset({MAP}.collision)",
        "tile_codes": f"swd_game_offset({MAP}.tile_codes)",
        "graphics": "swd_map_graphics_offset()",
    }.get(field, f"{MAP}.{field}")
    return {pc: f"r{register} = {value};" for pc, register in accesses}


def set_graphics(register):
    return f"swd_set_map_graphics(m, r{register});"


def clear_graphics():
    return f"{MAP}.graphics = NULL; {MAP}.graphics_open_failed = 0;"


def release_buffer(pc, field):
    return f"r14 = B + {pc + 5:#x}u; swd_heap_release({MAP}.{field}); {MAP}.{field} = NULL; r0 = 0;"


MAP_STATE_EDITS = {
    6: {
        **dict.fromkeys((0x4ed88, 0x4ed8e, 0x4ed90, 0x4eda0, 0x4eda6, 0x4eda8,
                         0x4f254, 0x4f25e, 0x4f260, 0x4edb0), ""),
        **load_field("width", ((0x4ed92, 0), (0x4edae, 4), (0x4f266, 2))),
        **load_field("collision", ((0x4f278, 3),)),
        0x4edba: f"r3 = {MAP}.collision[r2];",
    },
    7: {
        **dict.fromkeys((0x52f7a, 0x52f84, 0x52f86, 0x5305e, 0x5306c, 0x5306e, 0x530e0, 0x530f0, 0x530f2,
                         0x5329e, 0x532aa, 0x532ac, 0x535ec, 0x535f4, 0x5365a, 0x5365e, 0x53760, 0x53766,
                         0x537b0, 0x537b6, 0x537bc, 0x5380e, 0x53814, 0x5381a, 0x53878, 0x5387e, 0x53928,
                         0x539be, 0x53c56, 0x53c98, 0x53ca0, 0x53ca8, 0x53ce4, 0x53fae, 0x53fb4,
                         0x54922, 0x54948), ""),
        **load_field("width", ((0x52f92, 5), (0x53086, 4), (0x5311c, 3), (0x532b4, 5), (0x535f8, 1),
                               (0x53666, 3), (0x5376a, 3), (0x537ba, 0), (0x53818, 0), (0x53882, 2),
                               (0x53930, 0), (0x539c6, 0), (0x53cae, 3))),
        **load_field("height", ((0x53106, 4), (0x532d4, 7), (0x53ce6, 3))),
        **load_field("collision", ((0x52f98, 4),)),
        **load_field("graphics", ((0x53fb8, 1), (0x5492c, 1))),
        0x53fc6: clear_graphics(),
        0x5494c: clear_graphics(),
    },
    19: {
        **dict.fromkeys((0x97f68, 0x97f7e, 0x986ba, 0x986c8), ""),
        **load_field("width", ((0x97f84, 6), (0x986cc, 14))),
        **load_field("collision", ((0x97f86, 1), (0x986d0, 0))),
    },
    20: {
        **dict.fromkeys((0x98afa, 0x98b14, 0x9b472, 0x9b478, 0x9b47c), ""),
        **load_field("width", ((0x98b16, 1),)),
        **load_field("collision", ((0x98b18, 2),)),
        0x9b47e: f"r14 = B + 0x9b483u; r0 = swd_game_offset(swd_text_copy((char*)swd_game_pointer(m, r0), {MAP}.name));",
    },
    26: {
        **dict.fromkeys((0xb933c, 0xb9340, 0xb936c, 0xb9372, 0xba316, 0xba322, 0xba46e, 0xba474, 0xba568, 0xba56c,
                         0xbb3f6, 0xbb40a, 0xbb410, 0xbb41c, 0xbb41e, 0xbb854), ""),
        **load_field("graphics", ((0xb9344, 1), (0xba572, 1), (0xbb5f8, 1))),
        **load_field("pixel_format", ((0xba324, 3), (0xba476, 3))),
        **load_field("tile_codes", ((0xbb650, 1), (0xbb65a, 2))),
        **load_field("width", ((0xbb6ae, 3), (0xbb8be, 0))),
        **load_field("height", ((0xbb6b0, 2), (0xbb8c8, 2))),
        **load_field("layer_count", ((0xbb626, 3),)),
        **{pc: release_buffer(pc, field) for pc, field in (
            (0xb936e, "tile_codes"), (0xb9374, "collision"), (0xbb40c, "collision"), (0xbb412, "tile_codes"),
        )},
        0xba57c: clear_graphics(),
        0xbb5c6: f"{MAP}.width = r2;",
        0xbb5cc: f"{MAP}.height = r2;",
        0xbb5d2: f"{MAP}.pixel_format = r2;",
        0xbb5d8: f"{MAP}.header_flags = r2;",
        0xbb5de: f"{MAP}.layer_count = r2;",
        0xbb5e6: f"{MAP}.active_layer = r9;",
        0xbb5f4: f"{MAP}.name[0] = '\\0';",
        0xbb604: clear_graphics(),
        0xbb622: f"r1 = {MAP}.width; r2 = {MAP}.height;",
        0xbb636: set_graphics(0),
        0xbb646: f"{MAP}.tile_codes = (uint16_t*)swd_game_pointer(m, r0);",
        0xbb6c2: f"{MAP}.collision = (uint32_t*)swd_game_pointer(m, r0);",
    },
    27: {
        **dict.fromkeys((0xbc060, 0xbc068, 0xbc696, 0xbc6ac, 0xbc700, 0xbc708,
                         0xbc758, 0xbc760, 0xbc8c8, 0xbc8d8, 0xc07b2, 0xc07c0), ""),
        **load_field("width", ((0xbc074, 12), (0xbc6b0, 4), (0xbc710, 4), (0xbc768, 6), (0xbc8dc, 1), (0xc07c8, 2))),
        **load_field("collision", ((0xbc6b2, 1), (0xbc712, 3), (0xbc76a, 4), (0xbc8de, 3))),
        **load_field("height", ((0xc07ca, 1),)),
        0xbc07c: "",
        0xbc088: f"r0 = (uint8_t){MAP}.collision[r0];",
    },
    28: {
        **dict.fromkeys((0xc3592, 0xc359e, 0xc35a0, 0xc3616, 0xc3628, 0xc362e, 0xc3632, 0xc3634, 0xc3636, 0xc3638,
                         0xc369c, 0xc5262, 0xc5266, 0xc545c, 0xc5460, 0xc551e, 0xc553a, 0xc558e, 0xc55da, 0xc5630,
                         0xc56f4, 0xc58d0, 0xc58e4, 0xc59e6, 0xc59f0, 0xc5ac4, 0xc5ac8, 0xc5b8a, 0xc5ba2, 0xc5bf4,
                         0xc5c3e, 0xc61b6, 0xc61c6, 0xc61c8, 0xc6288, 0xc62a2), ""),
        **load_field("width", ((0xc35aa, 2), (0xc35f0, 3), (0xc3648, 1), (0xc36aa, 3), (0xc527c, 4),
                               (0xc5384, 4), (0xc5464, 6), (0xc58ea, 4), (0xc59fc, 4), (0xc5acc, 4), (0xc62ae, 9))),
        **load_field("height", ((0xc57e0, 2), (0xc5e5c, 2), (0xc61da, 3))),
        **load_field("collision", ((0xc35b0, 3), (0xc3650, 2), (0xc52a8, 3), (0xc54fa, 3), (0xc55e6, 3), (0xc56fa, 3),
                                   (0xc5836, 3), (0xc5902, 3), (0xc5b54, 3), (0xc5c4a, 3), (0xc5d72, 3), (0xc5eae, 3), (0xc62b8, 3))),
        **load_field("tile_codes", ((0xc529c, 1), (0xc54be, 2), (0xc55e2, 2), (0xc56f6, 2), (0xc5834, 2),
                                    (0xc58f6, 1), (0xc5b2a, 2), (0xc5c46, 2), (0xc5d6e, 2), (0xc5eac, 2))),
        **load_field("graphics", ((0xc526a, 3), (0xc5328, 2), (0xc5542, 4), (0xc5596, 4), (0xc5658, 7),
                                   (0xc56b0, 7), (0xc579c, 2), (0xc5984, 2), (0xc5bac, 1), (0xc5bfc, 1),
                                   (0xc5cbc, 7), (0xc5d20, 7), (0xc5e10, 2))),
    },
    29: {
        **dict.fromkeys((0xc7b42, 0xc7b44, 0xc7bb0, 0xc7bb2, 0xc7d5e, 0xc7d60, 0xc7d90, 0xc7d92, 0xc7db8, 0xc7dba,
                         0xc86f4, 0xc8702, 0xc8704, 0xc87be, 0xc87c4, 0xc9734, 0xc9736, 0xc9cac, 0xc9cb4, 0xc9e90,
                         0xc9e92, 0xc9f42, 0xc9f52, 0xc9fce, 0xc9fd6, 0xca620, 0xca628, 0xca670, 0xca672, 0xca708,
                         0xca710, 0xca758, 0xca75a, 0xcaa6e, 0xcaa78, 0xcaa7a, 0xcb9fe, 0xcba06, 0xcba78, 0xcba82,
                         0xcba84, 0xcc10c, 0xcc10e, 0xcc110), ""),
        **load_field("width", ((0xc7b46, 1), (0xc7bb4, 0), (0xc7d64, 0), (0xc7d94, 0), (0xc7dbe, 0), (0xc87ca, 5),
                               (0xc9cc4, 3), (0xc9f58, 2), (0xc9fe4, 1), (0xca62a, 1), (0xca674, 3), (0xca712, 1),
                               (0xca75c, 3), (0xcaa84, 3), (0xcba0a, 5), (0xcba88, 4), (0xcba96, 0), (0xcc112, 5))),
        **load_field("height", ((0xc7bfa, 2), (0xc7d6e, 3), (0xc7dc8, 3), (0xc8736, 3), (0xc87cc, 3), (0xca62c, 3),
                                (0xca714, 3), (0xcba10, 0), (0xcba9c, 0), (0xcbaac, 3))),
        **load_field("pixel_format", ((0xc9738, 3),)),
        **load_field("collision", ((0xcc114, 6),)),
        **load_field("layer_count", ((0xc9e96, 1),)),
        **load_field("active_layer", ((0xc9ea2, 3),)),
        0xca65a: f"if ((!fz && fn == fv)) {{ r1 = {MAP}.width; }}",
        0xca742: f"if ((!fz && fn == fv)) {{ r1 = {MAP}.width; }}",
        0xc9eac: f"{MAP}.active_layer = r3;",
        0xc9ec8: f"{MAP}.active_layer = r3;",
    },
    30: {
        **dict.fromkeys((0xcd4ca, 0xcd4ce, 0xcd4d0, 0xcdd9a, 0xcdda0, 0xcdda2, 0xce27e,
                         0xce28a, 0xce28e, 0xce9b8, 0xcee74, 0xcee8c, 0xcee8e,
                         0xcfcc0, 0xcfcc4, 0xcfcc6, 0xcfccc, 0xcfcd2), ""),
        **load_field("width", ((0xcd4d6, 5), (0xce3a4, 2), (0xce404, 1))),
        **load_field("height", ((0xcdda8, 12), (0xce3c4, 2), (0xce40a, 2))),
        **load_field("pixel_format", ((0xce29a, 3),)),
        **load_field("graphics", ((0xce2a4, 3),)),
        **load_field("collision", ((0xcd4ea, 3),)),
        0xce2c0: f"{MAP}.active_layer = r2;",
        0xce2d2: f"r0 = {MAP}.width; r3 = {MAP}.height;",
        0xcfcc8: release_buffer(0xcfcc8, "collision"),
        0xcfcce: release_buffer(0xcfcce, "tile_codes"),
        0xcfcd8: f"r14 = B + 0xcfcddu; {MAP} = (SwdMapData){{0}}; r0 = 0;",
    },
    31: {
        **dict.fromkeys((0xd14ec, 0xd14f0, 0xd173e, 0xd1740, 0xd1870, 0xd1878, 0xd18a8, 0xd18aa, 0xd18e0, 0xd18e4), ""),
        **load_field("graphics", ((0xd1742, 3), (0xd18e8, 1))),
        **dict.fromkeys((0xd14f2, 0xd187a, 0xd18ae), set_graphics(0)),
        0xd18f4: clear_graphics(),
    },
}


MAP_SOURCE_EDITS = {
    7: ((
        "uint32_t map = B + 0x107d98u; /* gMap */\n"
        "        uint32_t width = LD32(map);\n"
        "        uint32_t offset = LD32(r4 + 0xcu) - LD32(map + 0x18u);\n"
        "        uint32_t cell = offset / 4u;\n"
        "        if (width && LD32(map + 0x18u) && !(offset & 3u) && cell / width < LD32(map + 4u))",
        f"uint32_t width = {MAP}.width;\n"
        f"        uint32_t offset = LD32(r4 + 0xcu) - swd_game_offset({MAP}.collision);\n"
        "        uint32_t cell = offset / sizeof(uint32_t);\n"
        f"        if (width && {MAP}.collision && !(offset & 3u) && cell / width < {MAP}.height)",
    ),),
    30: (
        ("swd_memory_move(swd_map_objects.palette, swd_game_pointer(m, r1), r2);",
         f"if ({MAP}.graphics) swd_memory_move(swd_map_objects.palette, {MAP}.graphics, r2);"),
    ),
}


def port_map_data(lifted, module, got):
    regions = menu_array_regions(module, got, MAP_DATA_BINDINGS)
    for shard, edits in MAP_STATE_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        for old, new in MAP_SOURCE_EDITS.get(shard, ()):
            if source.count(old) != 1:
                raise ValueError(f"Unexpected map source in {path.name}")
            source = source.replace(old, new, 1)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions
