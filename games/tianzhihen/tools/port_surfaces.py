"""Replace the pinned SDL surface and popup-log PLT calls."""

from port_events import replace_instructions
from port_runtime import replace_direct_calls


SURFACE_IMPORTS = {
    0xe0d74: "SDL_CreateRGBSurfaceFrom",
    0xe0d78: "SDL_UpperBlit",
    0xe0d7c: "SDL_SetColorKey",
    0xe0d80: "SDL_FillRect",
    0xe0d88: "SDL_Log",
    0xe0d8c: "SDL_LockSurface",
    0xe0d90: "SDL_UnlockSurface",
    0xe0dc0: "SDL_FreeSurface",
    0xe0dd0: "SDL_MapRGB",
    0xe0ec8: "SDL_CreateRGBSurface",
}

DIRECT_CALLS = {
    0x2a7bc: "r0 = swd_surface_from_pixels(r0, (int32_t)r1, (int32_t)r2, (int32_t)r3, "
             "(int32_t)LD32(r13), LD32(r13 + 4u), LD32(r13 + 8u), "
             "LD32(r13 + 12u), LD32(r13 + 16u));",
    0x2a7c8: "r0 = (uint32_t)swd_surface_blit(r0, r1, r2, r3);",
    0x2a7d4: "r0 = (uint32_t)swd_surface_set_color_key(r0, (int32_t)r1, r2);",
    0x2a7e0: "r0 = (uint32_t)swd_surface_fill(r0, r1, r2);",
    0x2a7f8: "swd_log_popup(r0, r1); r0 = 0;",
    0x2a804: "r0 = (uint32_t)swd_surface_lock(r0);",
    0x2a810: "swd_surface_unlock(r0); r0 = 0;",
    0x2a8a0: "swd_surface_free(r0); r0 = 0;",
}
THUMB_VENEERS = {0xd4bf0: 0x2a7e0, 0xd4c00: 0x2a810, 0xd4cb0: 0x2a804, 0xd4cc0: 0x2a8a0}
DIRECT_CALLS.update({veneer: DIRECT_CALLS[plt] for veneer, plt in THUMB_VENEERS.items()})
RETIRED_SURFACE_ENTRIES = (
    *DIRECT_CALLS, 0x2a8d0, 0x2abb8, *(veneer + 4 for veneer in THUMB_VENEERS),
)
NATIVE_SURFACE_ENTRIES = (
    0x35574, 0x35598, 0x4b3cc, 0x4c884, 0x4ccf4, 0x4cf3c,
    0x4cd5c, 0x4cd74, 0x4cd94, 0x4cdac,  # PutPixel without locking
    0x4cdc0, 0x4ce00, 0x4ce40, 0x4ce80,  # PutPixel with locking
)

# These four calls use the format of GRPfont's destination surface.
MAP_FONT_COLORS = {}
for load, call, surface in ((0x48aca, 0x48ace, "r14"), (0x48aec, 0x48af0, "r14"),
                            (0x48bf6, 0x48bf8, "r5"), (0x48c08, 0x48c0a, "r0")):
    MAP_FONT_COLORS[load] = ""
    MAP_FONT_COLORS[call] = (
        f"SDL_Surface* destination_{call:x} = swd_surface_native({surface});\n"
        f"r0 = destination_{call:x} ? SDL_MapRGB(destination_{call:x}->format, r1, r2, r3) : 0;"
    )

SURFACE_RESUME_POINTS = {
    0x31020: (0x3102f,),
    0x48944: (0x48ad3, 0x48af5, 0x48bfd, 0x48c0f),
}

# Each operand is an SDL surface reference traced from a creation call or a
# surface owner. Keep its original destination register and the data width.
SURFACE_READS = {
    0x30a88: {
        0x30ae0: ("r1", "r1", "pitch"), 0x30ae6: ("r2", "r2", "height"),
        0x30aec: ("r2", "r2", "pitch"), 0x30af2: ("r3", "r3", "height"),
    },
    0x48760: {0x4876e: ("r1", "r3", "width"), 0x48770: ("r2", "r3", "height")},
    0x487f4: {
        0x488aa: ("r3", "r5", "height"), 0x488ac: ("r2", "r5", "width"),
        0x488ae: ("r0", "r5", "pixels"),
    },
    0x48944: {
        0x48972: ("r0", "r2", "width"), 0x4898e: ("r3", "r7", "height"),
        0x489b4: ("r2", "r7", "height"), 0x489da: ("r1", "r7", "width"),
        0x48a1a: ("r0", "r7", "pixels"), 0x48a1e: ("r1", "r2", "pixels"),
        0x48a22: ("r0", "r2", "pitch"), 0x48a26: ("r1", "r2", "width"),
        0x48a30: ("r0", "r2", "height"), 0x48a32: ("r1", "r7", "pitch"),
    },
    0x4931c: {
        0x4943c: ("r3", "r10", "height"), 0x49440: ("r1", "r10", "width"),
        0x49444: ("r2", "r10", "pixels"),
    },
    0x494f0: {0x49652: ("r3", "r3", "height"), 0x4965c: ("r3", "r3", "width")},
    0x4b398: {0x4b3b0: ("r0", "r0", "pixels")},
    0x4d1d8: {
        0x4d210: ("r3", "r0", "height"), 0x4d214: ("r3", "r0", "width"),
        0x4d276: ("r3", "r3", "width"),
    },
    0x4d2bc: {
        0x4d308: ("r1", "r2", "width"), 0x4d314: ("r0", "r2", "height"),
        0x4d316: ("r4", "r2", "width"), 0x4d318: ("r1", "r3", "height"),
    },
    0x4d344: {0x4d3c8: ("r3", "r3", "width")},
    0x4d428: {0x4d480: ("r7", "r3", "width"), 0x4d488: ("r1", "r3", "height")},
    0x4d4d0: {0x4d504: ("r6", "r8", "width"), 0x4d50e: ("r3", "r8", "height")},
    0x4d568: {0x4d592: ("r5", "r0", "width"), 0x4d5a0: ("r0", "r0", "height")},
}

# The display's icon handlers use the same pair of field reads for hit testing.
for function, width, height, surface, width_out in (
    (0x4b7d0, 0x4b80c, 0x4b814, "r0", "r7"),
    (0x4b86c, 0x4b89a, 0x4b8a4, "r12", "r7"),
    (0x4b8e4, 0x4b912, 0x4b91c, "r12", "r7"),
    (0x4b95c, 0x4b98a, 0x4b994, "r12", "r7"),
    (0x4b9d4, 0x4ba04, 0x4ba0c, "r6", "r7"),
    (0x4ba58, 0x4ba86, 0x4ba90, "r12", "r7"),
    (0x4bad0, 0x4bafe, 0x4bb08, "r12", "r7"),
    (0x4bb48, 0x4bb76, 0x4bb80, "r12", "r7"),
    (0x4bbc0, 0x4bbee, 0x4bbf8, "r12", "r7"),
    (0x4bc38, 0x4bc66, 0x4bc70, "r12", "r7"),
    (0x4bcb0, 0x4bcde, 0x4bce8, "r12", "r7"),
    (0x4bd28, 0x4bd56, 0x4bd60, "r12", "r7"),
    (0x4bda0, 0x4bdc8, 0x4bdd0, "r0", "r6"),
    (0x4be04, 0x4be2c, 0x4be34, "r0", "r6"),
    (0x4be68, 0x4be90, 0x4be98, "r0", "r6"),
):
    SURFACE_READS[function] = {width: (width_out, surface, "width"), height: ("r3", surface, "height")}

SURFACE_FIELDS = {
    0x30be4: {
        0x30bfc: "", 0x30bfe: "",
        0x30c02: "r2 = swd_surface_bpp(r1);",
        0x30c04: "r3 = swd_surface_bpp(r0);",
    },
    0x32054: {
        0x32064: "const SDL_Surface* surface = swd_surface_native(r3);",
        0x3206a: "r7 = surface ? surface->format->Rmask : 0;",
        0x32074: "", 0x32076: "",
        0x32078: "r1 = surface ? surface->format->Gmask : 0;",
        0x3207c: "", 0x3207e: "",
        0x32080: "r0 = surface ? surface->format->Bmask : 0;",
    },
    0x487f4: {0x48888: "swd_surface_set_glyph_data(r5, r3);"},
    0x48944: {
        0x48a1c: "", 0x48a98: "", 0x48bc2: "",
        0x48a28: "r3 = swd_surface_bpp(r7);",
        0x48a9a: "r3 = swd_surface_bpp(r2);",
        0x48bc4: "r3 = swd_surface_bpp(r2);",
        **{pc: "r0 = swd_surface_glyph_data(r7);" for pc in (0x4899a, 0x48a6e, 0x48a88)},
        **{pc: "r0 = swd_surface_glyph_data(r8);" for pc in (0x4902e, 0x4913a)},
        **{pc: "r1 = swd_surface_glyph_data(r7);" for pc in (0x48fb6, 0x49086)},
        **{pc: "swd_surface_set_glyph_data(r7, 0);" for pc in (0x489a2, 0x48a78, 0x48a94)},
        **{pc: "swd_surface_set_glyph_data(r8, 0);" for pc in (0x4903a, 0x49144)},
        **MAP_FONT_COLORS,
    },
    0x4931c: {0x493f8: "swd_surface_set_glyph_data(r10, r0);"},
    0x4d184: {0x4d194: "r0 = swd_surface_glyph_data(r2);"},
    0x4d344: {0x4d36a: "r0 = swd_surface_glyph_data(r3);"},
}


def port_surface_source(source, address):
    if address in SURFACE_FIELDS:
        source = replace_instructions(source, SURFACE_FIELDS[address])
    if address in SURFACE_READS:
        source = replace_instructions(source, {
            pc: f"{output} = swd_surface_{field}({surface});"
            for pc, (output, surface, field) in SURFACE_READS[address].items()
        })
    source = replace_direct_calls(source, DIRECT_CALLS)
    for resume in SURFACE_RESUME_POINTS.get(address, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
