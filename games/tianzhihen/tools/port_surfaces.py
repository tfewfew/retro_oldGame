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
    source = replace_direct_calls(source, DIRECT_CALLS)
    for resume in SURFACE_RESUME_POINTS.get(address, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
