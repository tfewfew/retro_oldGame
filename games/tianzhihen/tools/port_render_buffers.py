"""Use native fade surface owners, battle pointer coordinates and pie-chart buffers."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


RENDER_BUFFER_BINDINGS = {
    0xdfb40: ("lpdd_buf", "swd_fade_surfaces", 8,
              ((0x577c8, SWD_GOT_BASE), (0x577fc, 0x577e0),
               (0x57e90, SWD_GOT_BASE), (0x6942c, SWD_GOT_BASE))),
    0xdfc98: ("pMouse", "swd_battle_previous_pointer", 8,
              ((0x59e6c, SWD_GOT_BASE), (0x6bf18, SWD_GOT_BASE))),
    0xe0818: ("arleTrianglePie", "swd_triangle_pie.encoded_pixels", 4,
              ((0xa99f0, 0xa99d0), (0xa9a3c, 0xa9a24), (0xa9fec, 0xa9fa0))),
    0xe081c: ("pwPie", "swd_triangle_pie.pixels", 4,
              ((0xa9a34, 0xa9a00), (0xa9a64, 0xa9a5a), (0xa9fe8, 0xa9dba))),
    0xe0820: ("pdwPieColor", "swd_triangle_pie.colors", 4,
              ((0xa9a38, 0xa9a12), (0xa9fe4, 0xa9d76))),
}

BATTLE_BACKDROP_BINDINGS = {
    0xdfb10: ("mm2", "swd_battle_backdrop", 20,
              tuple((pc, SWD_GOT_BASE) for pc in (0x576d4, 0x57e78, 0x59e38))),
}
UNUSED_BATTLE_BACKDROP_SLOT = 0xdfca0


def port_battle_backdrop(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_BACKDROP_BINDINGS | {
        UNUSED_BATTLE_BACKDROP_SLOT: ("fbg", None, 80, ((0x59e78, SWD_GOT_BASE), (0x5bc2c, SWD_GOT_BASE))),
    })
    offset = "swd_game_offset(swd_battle_backdrop.pixels)"
    edits = {
        **dict.fromkeys((0x57606, 0x5760c, 0x57626, 0x57638, 0x57640, 0x57904, 0x57914, 0x5791c,
                         0x57d4e, 0x597d6, 0x597da, 0x5994e, 0x59956), ""),
        0x5760e: "r0 = swd_battle_backdrop.pixels != NULL;",
        0x57612: "r14 = B + 0x57617u; swd_heap_release(swd_battle_backdrop.pixels); r0 = 0;",
        0x57618: "swd_battle_backdrop.pixels = NULL;",
        0x57634: "swd_battle_backdrop.pixels = swd_game_pointer(m, r0);\n"
                 "swd_battle_backdrop.width = (uint16_t)r3;\n"
                 "swd_battle_backdrop.height = (uint16_t)(r3 >> 16);",
        0x5763e: f"r5 = {offset};",
        0x57920: "swd_PicBuffer16 = swd_battle_backdrop.pixels;",
        0x57d52: "swd_PicBuffer16 = swd_battle_backdrop.pixels;",
        0x57d6c: f"r6 = {offset};",
        0x597dc: "r0 = swd_battle_backdrop.pixels != NULL;",
        0x597e0: "r14 = B + 0x597e5u; swd_heap_release(swd_battle_backdrop.pixels); r0 = 0;",
        0x597e6: "swd_battle_backdrop.pixels = NULL;",
        0x59958: "r14 = B + 0x5995du;",
        **dict.fromkeys((0x57a76, 0x57ade, 0x57bb6, 0x57cb8, 0x57d34, 0x57d70),
                        "r2 = swd_battle_backdrop.width;"),
        **dict.fromkeys((0x57a7a, 0x57ada, 0x57bb2, 0x57cb2, 0x57d3c, 0x57d76),
                        "r3 = swd_battle_backdrop.height;"),
        **dict.fromkeys((0x57a20, 0x57ac0, 0x57d96), f"if (!fz && fn == fv) {{ r1 = {offset}; }}"),
        **dict.fromkeys((0x57a2e, 0x57ad0, 0x57da4), f"if (fz || fn != fv) {{ r1 = {offset}; }}"),
    }
    path = lifted / "swd_funcs_008.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    end = source.index("\n", source.rindex("#include ")) + 1
    declaration = """
static struct {
    uint8_t* pixels;
    uint16_t width, height;
} swd_battle_backdrop;
"""
    write_changed(path, (source[:end] + declaration + source[end:]).encode("utf-8"))
    path = lifted / "swd_funcs_009.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0x5aff2: "", 0x5affa: "", 0x5affe: "r14 = B + 0x5b003u;",
    })
    write_changed(path, source.encode("utf-8"))
    return regions


def load(register, pointer):
    return f"{register} = swd_game_offset({pointer});"


FADE_INIT = {
    **dict.fromkeys((0x57790, 0x5779a, 0x577da, 0x577dc, 0x577de, 0x5799a,
                     0x579ac, 0x57e52, 0x57e5c), ""),
    0x5779c: "swd_fade_surfaces[0] = (SwdSurfaceOwner*)swd_game_pointer(m, r0);",
    0x577ae: "swd_fade_surfaces[1] = (SwdSurfaceOwner*)swd_game_pointer(m, r0);",
    0x577e0: load("r0", "swd_fade_surfaces[0]"),
    0x577ea: "swd_fade_surfaces[0] = NULL;",
    0x577ec: load("r0", "swd_fade_surfaces[1]"),
    0x577f6: "swd_fade_surfaces[1] = NULL;",
    0x579b2: load("r2", "swd_fade_surfaces[r14]"),
    0x57e64: load("r2", "swd_fade_surfaces[r6]"),
    0x59922: "",
    0x59930: "",
    0x59932: "swd_battle_previous_pointer.x = r4;",
    0x59934: "swd_battle_previous_pointer.y = r4;",
}

FADE_DRAW = {
    **dict.fromkeys((0x6904a, 0x6906a, 0x6906e, 0x690a6, 0x69162, 0x69666, 0x696aa,
                     0x696c6, 0x696d4, 0x696f6, 0x69702, 0x69840, 0x69882, 0x6989e, 0x698ac), ""),
    **{pc: load(register, "swd_fade_surfaces[0]") for pc, register in {
        0x6916a: "r0", 0x696b0: "r0", 0x696da: "r6", 0x696fc: "r0",
        0x6970c: "r0", 0x69888: "r0", 0x698b2: "r4",
    }.items()},
    **{pc: load(register, "swd_fade_surfaces[1]") for pc, register in {
        0x69074: "r7", 0x690ac: "r0", 0x690be: "r0", 0x69670: "r6", 0x696cc: "r2",
        0x696dc: "r7", 0x69848: "r4", 0x698a4: "r2", 0x698b4: "r6",
    }.items()},
}

POINTER_MOVEMENT = {
    0x6b3c2: "",
    0x6b3ca: "",
    0x6b3ce: "r1 = swd_battle_previous_pointer.x;",
    0x6b3fa: "swd_battle_previous_pointer.x = r2;",
    0x6b3fc: "swd_battle_previous_pointer.y = r1;",
    0x6b584: "r0 = swd_battle_previous_pointer.y;",
}

PIE_PIXELS = "swd_triangle_pie.pixels"
PIE_COLORS = "swd_triangle_pie.colors"
PIE_ENCODING = "swd_triangle_pie.encoded_pixels"

PIE_UPDATE = {
    **dict.fromkeys((0xa99c8, 0xa99cc, 0xa99ce, 0xa99d2, 0xa9a4e, 0xa9a56, 0xa9a58, 0xa9d6a,
                     0xa9d72, 0xa9d74, 0xa9d8c, 0xa9da4, 0xa9db6, 0xa9db8, 0xa9f9c, 0xa9f9e), ""),
    0xa99d4: f"if (!{PIE_ENCODING}) goto L_a99ec;",
    0xa99e2: f"swd_PicBuffer16 = {PIE_ENCODING};",
    0xa9a5a: f"{PIE_PIXELS} = (uint16_t*)swd_game_pointer(m, r0);",
    0xa9d7c: load("r0", PIE_COLORS),
    0xa9d86: f"{PIE_COLORS} = NULL;",
    0xa9db0: f"{PIE_COLORS} = (uint32_t*)swd_game_pointer(m, r0);",
    **{pc: load("r0", PIE_PIXELS) for pc in (0xa9dc0, 0xa9e02, 0xa9e6e, 0xa9e98, 0xa9eb4,
                                             0xa9edc, 0xa9ef6, 0xa9f14, 0xa9f36, 0xa9f5a, 0xa9f7a, 0xa9fb8)},
    **{pc: load("r1", PIE_COLORS) for pc in (0xa9e0a, 0xa9e70, 0xa9e9c, 0xa9eb6, 0xa9ede,
                                             0xa9ef8, 0xa9f16, 0xa9f3a, 0xa9f5e, 0xa9f7e)},
    0xa9f96: load("r0", PIE_COLORS),
    0xa9fa2: f"{PIE_COLORS} = NULL;",
    0xa9fa6: load("r0", PIE_ENCODING),
    0xa9fb0: f"{PIE_ENCODING} = NULL;",
    0xa9fd2: f"{PIE_ENCODING} = swd_game_pointer(m, r0);",
}

for setup, load_pc, clear_pc, field in (
    ((0xa99fa, 0xa99fc, 0xa99fe), 0xa9a00, 0xa9a0a, PIE_PIXELS),
    ((0xa9a0c, 0xa9a0e, 0xa9a10), 0xa9a12, 0xa9a1c, PIE_COLORS),
    ((0xa9a1e, 0xa9a20, 0xa9a22), 0xa9a24, 0xa9a2e, PIE_ENCODING),
):
    PIE_UPDATE.update(dict.fromkeys(setup, ""))
    PIE_UPDATE[load_pc] = load("r0", field)
    PIE_UPDATE[clear_pc] = f"{field} = NULL;"


def port_render_buffers(lifted, module, got):
    regions = menu_array_regions(module, got, RENDER_BUFFER_BINDINGS)
    for shard, edits, declarations in (
        (8, FADE_INIT, """
SwdSurfaceOwner* swd_fade_surfaces[SWD_FADE_SURFACE_COUNT];
SwdBattlePointerPosition swd_battle_previous_pointer;
"""),
        (11, FADE_DRAW, ""),
        (12, POINTER_MOVEMENT, ""),
        (23, PIE_UPDATE, """
static struct {
    uint16_t* pixels;
    uint32_t* colors;
    uint8_t* encoded_pixels;
} swd_triangle_pie;
"""),
    ):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        start = source.index("\n", source.rindex("#include ")) + 1
        write_changed(path, (source[:start] + declarations + source[start:]).encode("utf-8"))
    return regions
