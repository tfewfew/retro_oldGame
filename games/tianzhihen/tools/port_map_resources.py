"""Keep loaded map resources and the role subtable as native byte pointers."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


MAP_RESOURCE_BINDINGS = {
    0xe036c: ("MapsPool", "swd_map_objects.map_resource", 4, (
        (0xa0474, 0xa0432), (0xa0a98, 0xa0a58), (0xa0bb8, 0xa0aca), (0xb5324, 0xb5300),
        (0xcb838, 0xcb826), (0xcb9c0, 0xcb98a), (0xcbe38, 0xcbdea), (0xcd3a8, 0xcd348),
        *((pc, SWD_GOT_BASE) for pc in (
            0x9a2c8, 0x9b9c0, 0xb9460, 0xb99a4, 0xc1530, 0xcb970, 0xcbf44, 0xccfb4, 0xcea40, 0xcebdc)),
    )),
    0xe0370: ("RolePool", "swd_map_objects.role_resource", 4, (
        (0xbcfac, 0xbcf8a), (0xcbb34, 0xcbac4), (0xcbc2c, 0xcbb4c), (0xcbdd8, 0xcbd80),
        *((pc, SWD_GOT_BASE) for pc in (0x9a2cc, 0x9b9a0, 0xccfbc, 0xceaa0, 0xcee58)),
    )),
}


def map_resource(register):
    return f"{register} = swd_game_offset(swd_map_objects.map_resource);"


def role_resource(register):
    return f"{register} = swd_game_offset(swd_map_objects.role_resource);"


def release_map_resource(pc):
    return (f"r14 = B + {pc + 5:#x}u;\n"
            "swd_heap_release(swd_map_objects.map_resource);\n"
            "swd_map_objects.map_resource = NULL;\n"
            "swd_map_objects.role_resource = NULL;\n"
            "r0 = 0;")


RESOURCE_EDITS = {
    20: {
        **dict.fromkeys((0x99900, 0x99908, 0x9990c, 0x99912, 0x99916, 0x9991a, 0x9991c, 0x99924,
                         0x9a01a, 0x9a024, 0x9b4e0, 0x9b4e8, 0x9b682, 0x9b68e), ""),
        0x9990a: map_resource("r1"),
        0x99922: "r0 = rc_ld32(swd_map_objects.map_resource + 4);",
        0x99926: "swd_map_objects.role_resource = swd_map_objects.map_resource + r0;",
        0x9a022: map_resource("r1"),
        0x9a070: map_resource("r1"),
        0x9b4ec: role_resource("r1"),
        0x9b4f8: "",
        0x9b4fc: "r14 = B + 0x9b501u; swd_checksum_add_buffer(m + r0, swd_map_objects.role_resource, r2);",
        0x9b692: map_resource("r9"),
        0x9b6ae: map_resource("r2"),
    },
    21: {
        **dict.fromkeys((0xa0428, 0xa042e, 0xa0430, 0xa0a4c, 0xa0a54, 0xa0a56,
                         0xa0abe, 0xa0ac6, 0xa0ac8), ""),
        0xa0432: map_resource("r1"),
        0xa0a58: map_resource("r3"),
        0xa0ad0: map_resource("r3"),
    },
    25: {
        **dict.fromkeys((0xb52f2, 0xb52fc, 0xb52fe), ""),
        0xb5302: map_resource("r4"),
    },
    26: {
        **dict.fromkeys((0xb9378, 0xb937a, 0xb937c, 0xb989e, 0xb98a2, 0xb98a4), ""),
        0xb937e: release_map_resource(0xb937e),
        0xb98a6: release_map_resource(0xb98a6),
        0xb98c4: "swd_map_objects.map_resource = swd_game_pointer(m, r0);",
        0xb98ce: map_resource("r1"),
    },
    27: {
        **dict.fromkeys((0xbcf84, 0xbcf86, 0xbcf88, 0xc0eba, 0xc0ec2), ""),
        0xbcf8a: role_resource("r3"),
        0xc0ec6: map_resource("r1"),
    },
    29: {
        **dict.fromkeys((0xcb820, 0xcb822, 0xcb824, 0xcb844, 0xcb848, 0xcb984, 0xcb986, 0xcb988,
                         0xcbabc, 0xcbac0, 0xcbac2, 0xcbb3e, 0xcbb48, 0xcbb4a, 0xcbd78,
                         0xcbd7c, 0xcbd7e, 0xcbde2, 0xcbde6, 0xcbde8, 0xcbefa, 0xcbefe,
                         0xcca96, 0xccaa8, 0xccb38, 0xccb4a), ""),
        **{pc: map_resource("r3") for pc in (
            0xcb826, 0xcb84a, 0xcb98a, 0xcbdea, 0xccc7c, 0xccc9a, 0xcccb8, 0xcccd6,
            0xccd48, 0xccd90, 0xccdd8, 0xcce20)},
        **{pc: role_resource("r4") for pc in (0xcbaca, 0xcbb56)},
        0xcbd84: role_resource("r3"),
        0xcbf00: map_resource("r2"),
        0xccaac: map_resource("r11"),
        0xccb3e: map_resource("r5"),
        0xccb52: "swd_map_objects.role_resource = swd_map_objects.map_resource + r3;",
        0xccc0e: map_resource("r6"),
    },
    30: {
        **dict.fromkeys((0xcd340, 0xcd344, 0xcd346, 0xce0ca, 0xce0ce,
                         0xce420, 0xce426, 0xceb16, 0xceb24, 0xceb26, 0xcec62, 0xcec68), ""),
        0xcd34c: map_resource("r2"),
        0xce0d0: map_resource("r3"),
        0xce10c: map_resource("r3"),
        0xce428: role_resource("r9"),
        0xceb28: release_map_resource(0xceb28),
        0xceb46: "swd_map_objects.map_resource = swd_game_pointer(m, r0);",
        0xceb50: map_resource("r1"),
        0xceb66: map_resource("r1"),
        0xcec6a: role_resource("r5"),
    },
}


def port_map_resources(lifted, module, got):
    regions = menu_array_regions(module, got, MAP_RESOURCE_BINDINGS)
    for shard, edits in RESOURCE_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        for header in ("swd_map_objects.h", "swd_runtime.h"):
            if f'#include "{header}"' not in source:
                source = source.replace('#include "swd_decls.h"\n', f'#include "swd_decls.h"\n#include "{header}"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions
