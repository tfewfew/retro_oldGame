"""Use SDL's native display mode and renderer information in display initialization."""

import re

from port_events import replace_instructions
from port_runtime import replace_direct_calls
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


DISPLAY_IMPORTS = {
    0xe0cf0: "SDL_SetMainReady", 0xe0d0c: "SDL_GetTicks", 0xe0d68: "SDL_LogError",
    0xe0dcc: "SDL_IntersectRect", 0xe0e2c: "SDL_Delay", 0xe0e8c: "SDL_SetError", 0xe0ea8: "SDL_RWFromFile",
    0xe0edc: "SDL_Error", 0xe0ee0: "SDL_Quit", 0xe0ee4: "SDL_VideoInit", 0xe0ee8: "SDL_GL_SetAttribute",
    0xe0ef4: "SDL_SetHint", 0xe0efc: "SDL_PixelFormatEnumToMasks", 0xe0f08: "SDL_GetNumVideoDrivers",
    0xe0f28: "SDL_GetNumRenderDrivers", 0xe0f44: "SDL_GetNumVideoDisplays", 0xe0f4c: "SDL_GetDisplayBounds",
    0xe0f58: "SDL_GetNumDisplayModes",
    0xe0db0: "SDL_GetError", 0xe0f40: "SDL_GetCurrentVideoDriver", 0xe0f48: "SDL_GetDisplayName",
    0xe0f54: "SDL_GetPixelFormatName", 0xe0f68: "SDL_GetVideoDriver",
    0xe0d84: "SDL_GetWindowFlags", 0xe0df4: "SDL_CreateTexture", 0xe0e18: "SDL_UpdateTexture",
    0xe0e20: "SDL_RenderCopy", 0xe0e24: "SDL_RenderPresent", 0xe0ea0: "SDL_DestroyRenderer",
    0xe0ecc: "SDL_SetRenderDrawColor", 0xe0ed0: "SDL_RenderClear", 0xe0ed4: "SDL_CreateTextureFromSurface",
    0xe0ef0: "SDL_CreateRenderer", 0xe0ef8: "SDL_RenderSetLogicalSize", 0xe0f10: "SDL_CreateWindow",
    0xe0f14: "SDL_SetWindowMinimumSize", 0xe0f18: "SDL_SetWindowMaximumSize", 0xe0f1c: "SDL_GetWindowSize",
    0xe0f24: "SDL_ShowWindow", 0xe0f3c: "SDL_RenderSetScale",
}
DISPLAY_OBJECT_SLOT = 0xdf4e0
DISPLAY_OBJECT_BINDING = "swd_display_configuration, swd_display_targets, swd_display_controls, swd_display_banner_state"
NATIVE_DISPLAY_ENTRIES = (0x4cd3c, 0x4d014, 0x4d058)
DIRECT_SDL_CALLS = {
    0x2a684: "r0 = SDL_GetTicks();",
    0xd4b60: "r0 = SDL_GetTicks();",
    0x2a8c4: "r0 = (uint32_t)SDL_IntersectRect(r0 ? (const SDL_Rect*)(m + r0) : NULL, "
             "r1 ? (const SDL_Rect*)(m + r1) : NULL, "
             "r2 ? (SDL_Rect*)(m + r2) : NULL);",
    0x2a9e4: "SDL_Delay(r0); r0 = 0;",
    # Thumb-to-ARM veneer reached by the video loop while playback is paused.
    0xd4c70: "SDL_Delay(r0); r0 = 0;",
    0x2abf4: "r0 = (uint32_t)SDL_Error((SDL_errorcode)r0);",
    0x2ac00: "SDL_Quit(); r0 = 0;",
    0x2ac0c: "r0 = (uint32_t)SDL_VideoInit(r0 ? (const char*)(m + r0) : NULL);",
    0x2ac18: "r0 = (uint32_t)SDL_GL_SetAttribute((SDL_GLattr)r0, (int32_t)r1);",
    0x2ac3c: "r0 = (uint32_t)SDL_SetHint((const char*)(m + r0), r1 ? (const char*)(m + r1) : NULL);",
    0x2ac54: "r0 = (uint32_t)SDL_PixelFormatEnumToMasks(r0, (int*)(m + r1), (Uint32*)(m + r2), "
             "(Uint32*)(m + r3), (Uint32*)(m + LD32(r13)), (Uint32*)(m + LD32(r13 + 4u)));",
    0x2ac78: "r0 = (uint32_t)SDL_GetNumVideoDrivers();",
    0x2acd8: "r0 = (uint32_t)SDL_GetNumRenderDrivers();",
    0x2ad2c: "r0 = (uint32_t)SDL_GetNumVideoDisplays();",
    0x2ad44: "r0 = (uint32_t)SDL_GetDisplayBounds((int32_t)r0, r1 ? (SDL_Rect*)(m + r1) : NULL);",
    0x2ad68: "r0 = (uint32_t)SDL_GetNumDisplayModes((int32_t)r0);",
}
REMOVED_DISPLAY_ENTRIES = (
    *DIRECT_SDL_CALLS, 0x2a630, 0x2a798, 0x2a870, 0x2ab04, 0x2ab58, 0x2ad20, 0x2ad38, 0x2ad5c, 0x2ad98,
    0xd4b64, 0xd4c74, 0xd4ca0, 0xd4ca4,
    0x2a7ec, 0x2a93c, 0x2a9a8, 0x2a9c0, 0x2a9cc, 0x2ab40, 0x2abc4, 0x2abd0,
    0x2abdc, 0x2ac30, 0x2ac48, 0x2ac90, 0x2ac9c, 0x2aca8, 0x2acb4, 0x2accc,
    0x2ad14, 0xd4cd0, 0xd4cd4,
)


# Offset 0xb0 in the original frame is also scratch space for a pixel-format
# query. Its uses after the display loop are independent of these objects.
DISPLAY_INIT = {
    0x4d89c: "r13 -= SWD_DISPLAY_FRAME;\n"
             "memset(swd_display_info(m + r13), 0, sizeof(SwdDisplayInfo));",
    0x4d9fe: "",
    0x4da0c: "",
    0x4da12: "swd_display_info(m + r13)->requested = (SDL_DisplayMode){0};",
    0x4e152: "r13 += SWD_DISPLAY_FRAME;",
    **{pc: "swd_display_info(m + r13)->requested.format = r3;"
       for pc in (0x4e18a, 0x4e314, 0x4e322, 0x4e330, 0x4e358)},
    0x4e190: "swd_display_info(m + r13)->requested.refresh_rate = (int32_t)r3;",
    0x4e1d6: "",
    0x4e29a: "",
    0x4e2de: "",
    0x4e2f0: "",
    0x4e2f4: "SDL_GetRenderDriverInfo((int32_t)r0, &swd_display_info(m + r13)->renderer);",
    0x4e2fc: "",
    0x4e300: "const char* driver_name = swd_display_info(m + r13)->renderer.name;\n"
             "r0 = r1 && driver_name ? (uint32_t)SDL_strcasecmp(driver_name, (const char*)(m + r1)) : 1u;",
    0x4e37a: "",
    0x4e38e: "",
    0x4e39a: "",
    0x4e39c: "",
    0x4e39e: "if (r0 == 0) swd_log_renderer(&swd_display_info(m + r13)->renderer);",
    0x4e40a: "",
    0x4e46e: "",
    0x4e620: "",
    0x4e624: "SDL_GetDesktopDisplayMode((int32_t)r0, &swd_display_info(m + r13)->detected);",
    0x4e628: "r0 = swd_display_info(m + r13)->detected.format;",
    0x4e63c: "const SDL_DisplayMode* desktop = &swd_display_info(m + r13)->detected;\n"
             "r0 = desktop->format;\n"
             "r2 = (uint32_t)desktop->w;\n"
             "r3 = (uint32_t)desktop->h;\n"
             "r5 = (uint32_t)desktop->refresh_rate;",
    0x4e6f0: "",
    0x4e6f4: "SDL_GetDisplayMode((int32_t)r0, (int32_t)r1, &swd_display_info(m + r13)->detected);",
    0x4e6f8: "r0 = swd_display_info(m + r13)->detected.format;",
    0x4e70c: "const SDL_DisplayMode* mode = &swd_display_info(m + r13)->detected;\n"
             "r0 = mode->format;\n"
             "r3 = (uint32_t)mode->w;",
    0x4e710: "r1 = (uint32_t)mode->h;",
    0x4e714: "r2 = (uint32_t)mode->refresh_rate;",
    0x4e796: "",
    0x4e900: "",
    0x4e908: "",
    0x4e90c: "SDL_GetRenderDriverInfo((int32_t)r0, &swd_display_info(m + r13)->renderer);",
    0x4e9b8: "",
}

DISPLAY_INIT.update({
    0x4e194: "if (!swd_create_display_targets((int32_t)LD32(r4 + 0x58u))) goto L_4e848;",
    **dict.fromkeys((0x4e196, 0x4e198, 0x4e19c, 0x4e19e, 0x4e1a2, 0x4e1a4, 0x4e1a6, 0x4e1aa,
                     0x4e1ae, 0x4e1b2, 0x4e1b4, 0x4e1b6, 0x4e1ba, 0x4e1be, 0x4e1c0), ""),
    0x4e220: "",
    0x4e226: "",
    0x4e22a: "",
    0x4e22c: "swd_display_targets()[r5].window = SDL_CreateWindow((const char*)(m + r0), "
             "(int32_t)r1, (int32_t)r2, (int32_t)r3, (int32_t)r4, r7);",
    0x4e230: "",
    0x4e238: "",
    0x4e23a: "",
    0x4e23e: "",
    0x4e240: "if (!swd_display_targets()[r5].window) goto L_4e830;",
    0x4e24c: "SDL_SetWindowMinimumSize(swd_display_targets()[r5].window, (int32_t)r1, (int32_t)r2);",
    0x4e254: "",
    0x4e256: "",
    0x4e260: "SDL_SetWindowMaximumSize(swd_display_targets()[r5].window, (int32_t)r1, (int32_t)r2);",
    0x4e268: "",
    0x4e26a: "",
    0x4e270: "SDL_GetWindowSize(swd_display_targets()[r5].window, (int*)(m + r1), (int*)(m + r2));",
    0x4e298: "",
    0x4e29c: "",
    0x4e29e: "r0 = (uint32_t)SDL_SetWindowDisplayMode(swd_display_targets()[r5].window, "
             "&swd_display_info(m + r13)->requested);",
    0x4e2ac: "",
    0x4e2ae: "",
    0x4e2b0: "SDL_ShowWindow(swd_display_targets()[r5].window);",
    0x4e2ba: "",
    0x4e2be: "",
    0x4da58: "",
    0x4da5e: "",
    0x4da62: "",
    0x4da64: "swd_display_targets()[r5].renderer = SDL_CreateRenderer(swd_display_targets()[r5].window, "
             "(int32_t)r1, r2);",
    0x4da68: "",
    0x4da6e: "",
    0x4da72: "",
    0x4da74: "",
    0x4da76: "if (!swd_display_targets()[r5].renderer) goto L_4e992;",
    0x4dac6: "",
    0x4dace: "",
    0x4dad0: "SDL_RenderSetLogicalSize(swd_display_targets()->renderer, (int32_t)r1, (int32_t)r2);",
    0x4db5a: "",
    0x4db64: "",
    0x4db68: "",
    0x4db6c: "SwdDisplayTarget* primary = swd_display_targets();\n"
             "primary->frame_texture = SDL_CreateTexture(primary->renderer, r1, (int)r2, (int32_t)r3, (int32_t)r14);\n"
             "if (!primary->frame_texture) goto L_4e34c;",
    0x4db7a: "",
    0x4dbae: "{ SwdDisplayTarget* target = swd_display_targets();\n"
             "target->upload_surface = SDL_CreateRGBSurface(r0, (int32_t)r1, (int32_t)r2, "
             "(int32_t)r3, LD32(r13), LD32(r13 + 4u), LD32(r13 + 8u), LD32(r13 + 12u));\n"
             "if (!target->upload_surface) goto L_4e34c; }",
    0x4dbb2: "",
    0x4dbb6: "",
    0x4dbb8: "",
    0x4dbbc: "",
    0x4dbbe: "ST32(LD32(r11) + 0x50u, (uint32_t)swd_display_targets()->upload_surface->pitch);",
    0x4dbc0: "",
    0x4dbc4: "",
    0x4dbc8: "",
    0x4dbcc: "",
    0x4dbce: "",
    0x4dbd0: "{ const SwdDisplayTarget* target = swd_display_targets();\n"
             "SDL_UpdateTexture(target->frame_texture, NULL, target->upload_surface->pixels, "
             "target->upload_surface->pitch); }",
    0x4dbd8: "",
    0x4dbdc: "",
    0x4dbde: "SDL_RenderClear(swd_display_targets()->renderer);",
    0x4dbe8: "",
    0x4dbee: "",
    0x4dbf2: "",
    0x4dbf4: "SDL_RenderCopy(swd_display_targets()->renderer, swd_display_targets()->frame_texture, NULL, NULL);",
    0x4dbfc: "",
    0x4dc00: "",
    0x4dc02: "SDL_RenderPresent(swd_display_targets()->renderer);",
    0x4e34c: "swd_destroy_display_targets();\nr0 = 0;",
    0x4e390: "",
    0x4e394: "",
    0x4e396: "memset(&swd_display_info(m + r13)->renderer, 0, sizeof(SDL_RendererInfo));\n"
             "r0 = (uint32_t)SDL_GetRendererInfo(swd_display_targets()[r5].renderer, "
             "&swd_display_info(m + r13)->renderer);",
    0x4e3b2: "SDL_RenderSetScale(swd_display_targets()[r5].renderer, FS(15), FS(15));",
    0x4e3ce: "SDL_RenderSetLogicalSize(swd_display_targets()[r5].renderer, (int32_t)r1, (int32_t)r2);",
    0x4e3da: "",
    0x4e5da: "",
    0x4e64a: "",
    0x4e65a: "",
    0x4e722: "",
    0x4e738: "",
    0x4e8c4: "",
})

DISPLAY_RESUME_POINTS = {
    0x30ca4: (0x30cb7,),
    0x4b548: (0x4b589, 0x4b599, 0x4b5b5, 0x4b5c7),
    0x4d898: (0x4da17, 0x4da69, 0x4dad5, 0x4db2b, 0x4db71, 0x4dbb3, 0x4dbd5, 0x4dbe3, 0x4dbf9, 0x4dc07,
              0x4e19d, 0x4e1ab, 0x4e231, 0x4e251, 0x4e265, 0x4e275, 0x4e2a3, 0x4e2b5,
              0x4e2f9, 0x4e305, 0x4e39b, 0x4e3a3, 0x4e3b7, 0x4e3d3, 0x4e3df, 0x4e5df, 0x4e629,
              0x4e64f, 0x4e6f9, 0x4e727, 0x4e8c9, 0x4e911),
}


def port_display_source(source, offset):
    source = replace_direct_calls(source, DIRECT_SDL_CALLS)
    if offset not in DISPLAY_RESUME_POINTS:
        return source
    if offset == 0x4d898:
        source = replace_instructions(source, DISPLAY_INIT)
    elif offset == 0x30ca4:
        source = replace_instructions(source, {
            0x30cae: "", 0x30cb0: "",
            0x30cb2: "const SwdDisplayTarget* target = swd_display_targets();\n"
                     "r0 = target && target->window ? SDL_GetWindowFlags(target->window) : 0;",
        })
    elif offset == 0x4b548:
        start = source.index("  /*4b570*/")
        end = source.index("L_4b5c6:", start)
        source = source[:start] + "  /*4b570*/ swd_destroy_display_targets();\n" + source[end:]
    for resume in DISPLAY_RESUME_POINTS[offset]:
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source


SCREEN_SHAKE = {
    0xe038c: ("gScreenShack", "offsets", 128),
    0xe03b4: ("gScreenShackSpeed", "interval", 4),
    0xe03b8: ("gScreenShackSpeedCount", "ticks_remaining", 4),
    0xe0b08: ("gSSxReg", "viewport_x", 4),
    0xe0b0c: ("gSSyReg", "viewport_y", 4),
}
SHAKE_POOLS = {
    0x9a314: 0xe038c, 0x9a37c: 0xe03b4, 0x9a380: 0xe03b8, 0x9b9e8: 0xe03b8,
    0x9b9f0: 0xe03b4, 0x9b9f4: 0xe038c, 0xa0c4c: 0xe038c,
    0xbfbac: 0xe038c, 0xbfbb0: 0xe0b08, 0xbfbb4: 0xe03b4, 0xbfbb8: 0xe03b8,
    0xbfbc0: 0xe0b0c, 0xc1520: 0xe038c, 0xc6d24: 0xe038c, 0xc6d2c: 0xe03b8,
    0xc6d34: 0xe0b08, 0xc6d38: 0xe0b0c, 0xc6d3c: 0xe03b4,
    0xca108: 0xe038c, 0xca10c: 0xe0b08, 0xca110: 0xe0b0c, 0xccf64: 0xe038c, 0xcf194: 0xe038c,
}
SHAKE_RESET = "memset(swd_screen_shake.offsets, (int)r1, sizeof(swd_screen_shake.offsets));"
SHAKE_COPY = ("swd_memory_move(swd_screen_shake.offsets, swd_game_pointer(m, r1), "
              "r2 < sizeof(swd_screen_shake.offsets) ? r2 : sizeof(swd_screen_shake.offsets));")
SCREEN_SHAKE_EDITS = {
    "swd_funcs_020.c": {
        # Save restoration keeps the GOT base in r5 across the decompression.
        **dict.fromkeys((0x99bac, 0x99bb4, 0x9a196, 0x9a1a0, 0x9a1a2, 0x9a1b2, 0x9a1bc,
                         0x9a1be, 0x9a1c4, 0x9b7a6, 0x9b7ee, 0x9b7f0, 0x9b7fa, 0x9b802, 0x9b80e), ""),
        0x99bb6: SHAKE_RESET,
        0x9a1a4: SHAKE_RESET,
        0x9a1c2: "swd_screen_shake.interval = r7;",
        0x9a1ca: "swd_screen_shake.ticks_remaining = r6;",
        0x9a1cc: SHAKE_COPY,
        0x9b7fe: "r3 = (uint32_t)(uint16_t)swd_screen_shake.interval;",
        0x9b80a: "r3 = (uint32_t)(uint16_t)swd_screen_shake.ticks_remaining;",
        0x9b812: "swd_memory_move(swd_game_pointer(m, r0), swd_screen_shake.offsets, sizeof(swd_screen_shake.offsets));",
    },
    "swd_funcs_021.c": {0xa0c08: "", 0xa0c0e: "", 0xa0c10: SHAKE_RESET},
    "swd_funcs_027.c": {
        **dict.fromkeys((0xbf116, 0xbf11e, 0xbf126, 0xbf132, 0xbf13c, 0xbf144, 0xbf14a, 0xbf156, 0xbf15e,
                         0xbf164, 0xbf166, 0xbf176, 0xbf180, 0xc0e26, 0xc0e32), ""),
        0xbf128: SHAKE_RESET,
        0xbf138: SHAKE_COPY,
        0xbf154: "swd_screen_shake.interval = r2;",
        0xbf16a: "swd_screen_shake.ticks_remaining = r2;",
        0xbf17e: "swd_screen_shake.viewport_x = r6;",
        0xbf18a: "swd_screen_shake.viewport_y = r1;",
        0xc0e36: SHAKE_RESET,
    },
    "swd_funcs_028.c": {
        **dict.fromkeys((0xc6c96, 0xc6ca2, 0xc6cc4, 0xc6cd2, 0xc6ce0, 0xc6ce2, 0xc6ce8,
                         0xc6cf4, 0xc6d10, 0xc6d14), ""),
        0xc6ca4: "r5 = (uint32_t)(uint16_t)swd_screen_shake.offsets[0];",
        0xc6cb2: "r4 = (uint32_t)(uint16_t)swd_screen_shake_offset(r0);",
        0xc6cce: "r1 = (uint32_t)(int32_t)swd_screen_shake_offset(r7);",
        0xc6cd4: "r5 = swd_screen_shake.ticks_remaining;",
        0xc6cd8: "swd_screen_shake.ticks_remaining = r5;",
        0xc6cf0: "swd_screen_shake.viewport_x = r5;",
        0xc6d00: "swd_screen_shake.viewport_y = r0;",
        0xc6d18: "r0 = swd_screen_shake.interval;",
        0xc6d1a: "swd_screen_shake.ticks_remaining = r0;",
    },
    "swd_funcs_029.c": {
        **dict.fromkeys((0xc9ede, 0xc9ee8, 0xc9ef4, 0xc9efa, 0xc9efc, 0xc9f0a, 0xcc75a, 0xcc788), ""),
        0xc9eec: "r2 = (uint32_t)(int32_t)swd_screen_shake.offsets[0];",
        0xc9f00: "r3 = swd_screen_shake.viewport_x;",
        0xc9f12: "r3 = swd_screen_shake.viewport_y;",
        0xcc78c: SHAKE_RESET,
    },
    "swd_funcs_030.c": {0xcf10e: "", 0xcf132: "", 0xcf134: SHAKE_RESET},
}


def port_screen_shake(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size) in SCREEN_SHAKE.items():
        record = got[slot]
        if record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size):
            raise ValueError(f"Unexpected screen shake storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))
    for address, slot in SHAKE_POOLS.items():
        if read_word(module.initial, address, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
            raise ValueError(f"Unexpected screen shake displacement at {address:#x}")
        regions.add((address, 4))
    for name, edits in SCREEN_SHAKE_EDITS.items():
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


GIG_POSITIONS = {
    0xe0400: ("gig_pos", "swd_gig_position"),
    0xe0404: ("dest_pos", "swd_gig_destination"),
}
GIG_POSITION_POOLS = {
    0x9c798: (0x9c74e, 0xe0400), 0x9c79c: (0x9c754, 0xe0404),
    0x9c8b0: (0x9c7da, 0xe0400), 0x9c8b4: (0x9c7f8, 0xe0404),
    0x9c900: (0x9c8c8, 0xe0400),
}


WALK_BOUNDS = {
    0xdf9b4: ("XMin", "swd_walk_viewport_bounds.left", 0x54628),
    0xdf9b8: ("XMax", "swd_walk_viewport_bounds.right", 0x54630),
    0xdf9bc: ("YMin", "swd_walk_viewport_bounds.top", 0x54634),
    0xdf9c0: ("YMax", "swd_walk_viewport_bounds.bottom", 0x54638),
    0xdf9c4: ("rXMin", "swd_walk_map_bounds.left", 0x5463c),
    0xdf9c8: ("rXMax", "swd_walk_map_bounds.right", 0x54640),
    0xdf9cc: ("rYMin", "swd_walk_map_bounds.top", 0x54644),
    0xdf9d0: ("rYMax", "swd_walk_map_bounds.bottom", 0x5464c),
}


def port_walk_bounds(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pool) in WALK_BOUNDS.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != 1 or read_word(module.initial, record.target, 1)
                or read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff):
            raise ValueError(f"Unexpected movement bound storage for {symbol}")
        regions.update(((slot, 4), (record.target, 1), (pool, 4)))

    # The movement loop spills each bound address before processing input.
    # Both the setup and the later directional decisions use named fields.
    edits = {
        **dict.fromkeys((0x53c50, 0x53c5a, 0x53c66, 0x53c68, 0x53c70, 0x53c74,
                         0x53c7a, 0x53c9c, 0x53ca4, 0x53caa, 0x53cb0, 0x53cde,
                         0x53ce0, 0x53ce2, 0x53ce8, 0x53cee, 0x53cfc, 0x53d0a,
                         0x53d12, 0x53d14, 0x53d18, 0x53d24, 0x53d32, 0x53d40,
                         0x53d4c, 0x53d4e, 0x53d50, 0x53d56, 0x53d5c, 0x53d62, 0x53d66,
                         0x5446c, 0x5457a, 0x547cc, 0x547ea, 0x547f8, 0x5480a, 0x5489e, 0x54a04), ""),
        0x53c94: "swd_walk_viewport_bounds.left = (uint8_t)r9;",
        0x53cdc: "swd_walk_viewport_bounds.right = (uint8_t)r3;",
        0x53cf2: "swd_walk_viewport_bounds.top = (uint8_t)r12;",
        0x53d0e: "swd_walk_viewport_bounds.bottom = (uint8_t)r0;",
        0x53d3e: "swd_walk_map_bounds.left = (uint8_t)r7;",
        0x53d54: "swd_walk_map_bounds.right = (uint8_t)r1;",
        0x53d5e: "swd_walk_map_bounds.top = (uint8_t)r12;",
        0x53d64: "swd_walk_map_bounds.bottom = (uint8_t)r2;",
        0x5446e: "r3 = swd_walk_viewport_bounds.right;",
        0x5457c: "r3 = swd_walk_viewport_bounds.bottom;",
        0x547ce: "r3 = swd_walk_map_bounds.right;",
        0x547ec: "r2 = swd_walk_map_bounds.left;",
        0x547fa: "r3 = swd_walk_map_bounds.bottom;",
        0x5480c: "r3 = swd_walk_viewport_bounds.top;",
        0x548a0: "r2 = swd_walk_viewport_bounds.left;",
        0x54a06: "r3 = swd_walk_map_bounds.top;",
    }
    path = lifted / "swd_funcs_007.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    if '#include "swd_game_objects.h"' not in source:
        source = source.replace('#include "swd_decls.h"\n',
                                '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
    write_changed(path, source.encode("utf-8"))
    return regions


def port_gig_positions(lifted, module, got):
    regions = set()
    for slot, (symbol, _) in GIG_POSITIONS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != 8 or read_word(module.initial, record.target, record.size):
            raise ValueError(f"Unexpected position storage for {symbol}")
        regions.update(((slot, 4), (record.target, record.size)))
    for pool, (base, slot) in GIG_POSITION_POOLS.items():
        if read_word(module.initial, pool, 4) != slot - base:
            raise ValueError(f"Unexpected position displacement at {pool:#x}")
        regions.add((pool, 4))
    edits = {
        **dict.fromkeys((0x9c746, 0x9c748, 0x9c74a, 0x9c74c, 0x9c750, 0x9c752,
                         0x9c7cc, 0x9c7d6, 0x9c7d8, 0x9c7f2, 0x9c7f4, 0x9c7f6,
                         0x9c8c0, 0x9c8c4, 0x9c8c6), ""),
        0x9c75c: "swd_gig_position.x = FS(14);",
        0x9c760: "swd_gig_destination.x = FS(14);",
        0x9c764: "swd_gig_position.y = FS(15);",
        0x9c768: "swd_gig_destination.y = FS(15);",
        0x9c7da: "SFS(16, swd_gig_position.x);",
        0x9c7e0: "SFS(12, swd_gig_position.y);",
        0x9c7f8: "swd_gig_destination.x = FS(13);",
        0x9c804: "swd_gig_destination.y = FS(17);",
        0x9c83c: "SFS(12, swd_gig_position.x);",
        0x9c840: "SFS(13, swd_gig_position.y);",
        0x9c87a: "swd_gig_position.x = FS(16);",
        0x9c87e: "swd_gig_position.y = FS(15);",
        0x9c8c8: "SFS(14, swd_gig_position.x);",
        0x9c8cc: "SFS(15, swd_gig_position.y);",
    }
    path = lifted / "swd_funcs_020.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    if '#include "swd_game_objects.h"' not in source:
        source = source.replace('#include "swd_decls.h"\n',
                                '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
    write_changed(path, source.encode("utf-8"))
    return regions


SCREEN_ROWS_SLOT = 0xdf6a8
SCREEN_ROWS_BINDING = "swd_screen_rows"
X_SLOPE_SLOT = 0xdf6cc
X_SLOPE_BINDING = "swd_x_slope"
SCALE_POSITION_SLOTS = {
    0xdf6d0: ("xLocReg", "swd_x_positions",
              (0x34264, 0x34bdc, 0x3637c, 0x390f0, 0x39a6c, 0x3a704, 0x3b3c0, 0x3bc18)),
    0xdf6bc: ("yLocReg", "swd_y_positions",
              (0x34250, 0x34bc0, 0x350c4, 0x3638c, 0x390dc, 0x39a34, 0x3a6ec, 0x3b3ac, 0x3bc00)),
}
OVERLAY_COLOR_SLOTS = {
    0xe0a30: ("colorR", "red", 0x7c00, (0xb9974, 0xc68a0, 0xcf708, 0xcfa68)),
    0xe0a34: ("colorG", "green", 0x03e0, (0xb9978, 0xc68a4, 0xcf70c, 0xcfa6c)),
    0xe0a38: ("colorB", "blue", 0x001f, (0xb997c, 0xc68a8, 0xcf710, 0xcfa70)),
}


def port_screen_rows(lifted, module, got):
    record = got[SCREEN_ROWS_SLOT]
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if (record.symbol != "scrTable" or record.size != 4096 * 4 or aliases != {record.offset}
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected screen row table")
    regions = {(record.offset, 4), (record.target, record.size)}
    pools = dict.fromkeys((0x34238, 0x34ba8, 0x350b0, 0x3528c, 0x35570,
                          0x35c18, 0x35da0, 0x35ea4, 0x35fe4, 0x390c8, 0x39a3c,
                          0x3a6d0, 0x3b39c, 0x3bbec, 0x42724, 0x42ef4, 0xa49a4, 0xa57e4),
                         (record.offset - SWD_GOT_BASE) & 0xffffffff)
    pools.update({0x352ac: record.offset - 0x35298, 0x36618: record.offset - 0x36588,
                  0xc357c: record.offset - 0xc3502})
    for address, value in pools.items():
        if read_word(module.initial, address, 4) != value:
            raise ValueError(f"Changed screen row displacement at {address:#x}")
        regions.add((address, 4))

    edits = {
        2: {
            **dict.fromkeys((0x33db8, 0x33ddc, 0x34586, 0x345d0, 0x34e0a, 0x34e12, 0x3524c, 0x35266,
                             0x35290, 0x35294, 0x35296, 0x3551e, 0x35534, 0x35538, 0x3553a,
                             0x358dc, 0x358e2, 0x35cc6, 0x35cce, 0x35dbc, 0x35dc4, 0x35ebc,
                             0x35ec4, 0x36576, 0x36584, 0x36586, 0x38aae, 0x38ac4, 0x3946e,
                             0x394a4, 0x39d34, 0x39d56), ""),
            0x3526a: "r14 = B + 0x3526fu;\n"
                     "swd_memory_move(swd_screen_rows, swd_game_pointer(m, r1),\n"
                     "                r2 < sizeof(swd_screen_rows) ? r2 : sizeof(swd_screen_rows));",
            # The default drawing surface initializes the first 2048 rows.
            0x35530: "r3 = 0u;",
            0x3553c: "swd_screen_rows[r3] = r2;",
            0x35540: "(void)ADDS(r3, ~2047u, 1); r3 += 1u;",
        },
        3: dict.fromkeys((0x3af4c, 0x3af58, 0x3b68c, 0x3b6a6), ""),
        4: dict.fromkeys((0x422f6, 0x42304, 0x42aa8, 0x42ac0), ""),
        22: dict.fromkeys((0xa48d2, 0xa48dc, 0xa5454, 0xa5460, 0xa5464, 0xa5468, 0xa5570, 0xa562c), ""),
        28: dict.fromkeys((0xc34ee, 0xc34fe, 0xc3500), ""),
    }
    reads = {
        2: {0x33de0: ("r7", "r12"), 0x33de6: ("r0", "r11"), 0x345d8: ("r2", "r2"),
            0x345de: ("r3", "r3"), 0x34e1e: ("r5", "r10"), 0x34e3a: ("r7", "r10"),
            0x3529c: ("r2", "r1"), 0x358ec: ("r1", "r6"), 0x35900: ("r1", "r14"),
            0x35cda: ("r7", "r1"), 0x35dd0: ("r1", "r1"), 0x35ed0: ("r1", "r1"),
            0x36592: ("r0", "r4"), 0x38ad0: ("r2", "r2"), 0x38ad6: ("r3", "r3"),
            0x394b4: ("r3", "r0"), 0x394ba: ("r2", "r4"), 0x39d62: ("r0", "r0"),
            0x39d68: ("r3", "r9")},
        3: {0x3af5e: ("r0", "r0"), 0x3af64: ("r3", "r11"),
            0x3b6b2: ("r0", "r0"), 0x3b6b8: ("r3", "r9")},
        4: {0x42312: ("r0", "r0"), 0x42aee: ("r1", "r1")},
        22: {0xa48e2: ("r2", "r3 >> 2"), 0xa48f4: ("r2", "r3 >> 2"),
             0xa546c: ("r5", "1"), 0xa5580: ("r2", "180"), 0xa5634: ("r3", "180")},
        28: {0xc3510: ("r7", "r5"), 0xc351c: ("r5", "r1"), 0xc3548: ("r5", "r1")},
    }
    include = '#include "swd_display.h"\n'
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        changes.update({pc: f"{dest} = swd_screen_rows[{index}];"
                        for pc, (dest, index) in reads[shard].items()})
        source = replace_instructions(source, changes)
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_x_slope(lifted, module, got):
    record = got[X_SLOPE_SLOT]
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if (record.symbol != "xSlopReg" or record.size != 1280 * 4 or aliases != {record.offset}
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected horizontal slope table")
    regions = {(record.offset, 4), (record.target, record.size)}
    for pool in (0x34260, 0x34bd4, 0x3639c, 0x390ec, 0x39a64, 0x3a6fc, 0x3b3bc, 0x3bc10):
        if read_word(module.initial, pool, 4) != (record.offset - SWD_GOT_BASE) & 0xffffffff:
            raise ValueError(f"Unexpected horizontal slope displacement at {pool:#x}")
        regions.add((pool, 4))

    edits = {
        2: {
            **dict.fromkeys((0x33e98, 0x33ea4, 0x3468a, 0x3469a, 0x362fc, 0x38b92, 0x38ba2,
                             0x3956c, 0x3957c, 0x39e26, 0x39e34), ""),
            0x36300: "r3 = 0u;",
            0x36302: "r7 = SWD_SCALE_AXIS_SIZE;",
            0x36340: "swd_x_slope[r3 + 2u] = r4;",
            0x36342: "swd_x_slope[r3 + 3u] = r6;",
            0x36348: "swd_x_slope[r3] = r2;",
            0x3634a: "swd_x_slope[r3 + 1u] = r0;",
            0x3634c: "r3 += 4u;",
        },
        3: dict.fromkeys((0x3b01e, 0x3b02a, 0x3b786, 0x3b79a), ""),
    }
    reads = {
        2: {0x33eb6: ("r2", "r8"), 0x33eba: ("r5", "r11"),
            0x346a2: ("r1", "r1"), 0x346a6: ("r2", "r5"),
            0x38bae: ("r7", "r7"), 0x38bb2: ("r5", "r12"),
            0x39588: ("r0", "r0"), 0x3958c: ("r1", "r10"),
            0x39e3e: ("r2", "r2"), 0x39e46: ("r9", "r2")},
        3: {0x3b032: ("r0", "r0"), 0x3b03c: ("r0", "r2"),
            0x3b7a6: ("r6", "r6"), 0x3b7aa: ("r0", "r9")},
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        changes.update({pc: f"{dest} = swd_x_slope[{index}];" for pc, (dest, index) in reads[shard].items()})
        write_changed(path, replace_instructions(path.read_text(encoding="utf-8"), changes).encode("utf-8"))
    return regions


def port_scale_locations(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in SCALE_POSITION_SLOTS.items():
        record = got[slot]
        aliases = {offset for offset in module.initial
                   if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
        if (record.symbol != symbol or record.size != 1280 * 4 or aliases != {slot}
                or read_word(module.initial, record.target, record.size)):
            raise ValueError(f"Unexpected coordinate table {symbol}")
        regions.update(((slot, 4), (record.target, record.size)))
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Changed {symbol} displacement at {pool:#x}")
            regions.add((pool, 4))

    # Keep byte indices in the translated loop counters and native pointers
    # in the state shared by the horizontal and vertical blitters.
    edits = {
        2: {
            **dict.fromkeys((0x33dfe, 0x33ed2, 0x345c8, 0x346c0, 0x34e3e, 0x3623a, 0x3629c,
                             0x38afa, 0x38bc4, 0x39452, 0x395a4, 0x39d80, 0x39e62), ""),
            0x33e34: "r7 = 0u;", 0x33ede: "r8 = 0u;",
            0x3461c: "r11 = 0u;", 0x346ce: "r1 = 0u;", 0x34e6c: "r6 = 0u;",
            0x3623e: "r5 = 0u;", 0x362a0: "r5 = 0u;",
            0x38b22: "r7 = 0u;", 0x38bcc: "r3 = 0u;",
            0x39506: "r4 = 0u;", 0x395b0: "r1 = 0u;",
            0x39dbe: "r1 = 0u;", 0x39e70: "r8 = 0u;",
        },
        3: {
            **dict.fromkeys((0x3af96, 0x3b054, 0x3b6d0, 0x3b7c0), ""),
            0x3afc2: "r5 = 0u;", 0x3b058: "r0 = 0u;",
            0x3b70e: "r1 = 0u;", 0x3b7ce: "r10 = 0u;",
        },
    }
    reads = {
        2: {
            "x": (0x33f1c, 0x33f3a, 0x33fee, 0x34020, 0x34126, 0x34168, 0x34706, 0x34724, 0x347be,
                  0x348d8, 0x349c8, 0x34aa0, 0x38c14, 0x38c34, 0x38d02, 0x38e0a, 0x38ef6, 0x38fd2,
                  0x395ec, 0x39606, 0x396d6, 0x3978a, 0x3987c, 0x39934, 0x39ec0, 0x39eda, 0x39fb0,
                  0x3a076, 0x3a78e),
            "y": (0x33e3a, 0x34072, 0x340f4, 0x34622, 0x3492a, 0x3499c, 0x34e74, 0x38b28, 0x38e6c, 0x3950c,
                  0x39800, 0x39dc4, 0x3a564),
        },
        3: {
            "x": (0x3b0aa, 0x3b0c4, 0x3b1b2, 0x3b1d0, 0x3b2ba, 0x3b2f0, 0x3b80c, 0x3b82c, 0x3b900,
                  0x3b9a0, 0x3bb24),
            "y": (0x3afc8, 0x3b242, 0x3b714, 0x3b9fe),
        },
    }
    for axis, writes in (("x", (0x3624c, 0x3625a, 0x36268, 0x3627c)),
                         ("y", (0x362ae, 0x362bc, 0x362ca, 0x362de))):
        for index, pc in enumerate(writes):
            edits[2][pc] = f"swd_{axis}_positions[(r5 >> 2) - {4 - index}u] = r0;"
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        for axis, addresses in reads[shard].items():
            for pc in addresses:
                match = re.search(rf"^  /\*{pc:x}\*/ (r\d+) = LD32\(\((r\d+ [+-] 0x[04]u)\)\);$", source, re.M)
                if not match:
                    raise ValueError(f"Changed coordinate lookup at {pc:#x}")
                dest, address = match.groups()
                changes[pc] = f"{dest} = swd_{axis}_positions[({address}) >> 2];"
        source = replace_instructions(source, changes)
        for axis in ("x", "y"):
            cursor = f"swd_p{axis}Reg"
            table = f"(uint8_t*)swd_{axis}_positions"
            source = re.sub(rf"{cursor} = swd_game_pointer\(m, (r\d+)\);",
                            rf"{cursor} = {table} + \1;", source)
            source = source.replace(f"rc_memory_offset(s, {cursor})", f"(uint32_t)({cursor} - {table})")
        write_changed(path, source.encode("utf-8"))
    return regions


def port_overlay_colors(lifted, module, got):
    regions = set()
    for slot, (symbol, _, color, pools) in OVERLAY_COLOR_SLOTS.items():
        record = got[slot]
        aliases = {offset for offset in module.initial if read_word(module.initial, offset, 4) == module.base + record.target}
        if record.symbol != symbol or record.size != 2 or aliases != {slot} or read_word(module.initial, record.target, 2) != color:
            raise ValueError(f"Unexpected overlay color {symbol}")
        regions.update(((slot, 4), (record.target, record.size)))
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Changed {symbol} displacement at {pool:#x}")
            regions.add((pool, 4))
    edits = {
        26: {
            **dict.fromkeys((0xb9792, 0xb9796, 0xb979c, 0xb97a0, 0xb97a6, 0xb97aa), ""),
            0xb9798: "r14 = B + 0xb979du; swd_convert_pixels(&swd_overlay_colors.red, r1);",
            0xb97a2: "r14 = B + 0xb97a7u; swd_convert_pixels(&swd_overlay_colors.green, r1);",
            0xb97ac: "r14 = B + 0xb97b1u; swd_convert_pixels(&swd_overlay_colors.blue, r1);",
        },
        28: {
            **dict.fromkeys((0xc6728, 0xc672e, 0xc6734, 0xc673a, 0xc673e, 0xc6742), ""),
            0xc6746: "r10 = swd_overlay_colors.red;",
            0xc674a: "r14 = swd_overlay_colors.green;",
            0xc674e: "r1 = swd_overlay_colors.blue;",
            0xc675e: "r3 = swd_overlay_colors.blue;",
            0xc6762: "r1 = swd_overlay_colors.green;",
            0xc6778: "r3 = swd_overlay_colors.green;",
            0xc677c: "r1 = swd_overlay_colors.red;",
            0xc678e: "r1 = swd_overlay_colors.red;",
            0xc67a0: "r5 = swd_overlay_colors.red;",
            0xc67a2: "r1 = swd_overlay_colors.blue;",
        },
        30: {
            **dict.fromkeys((0xcf642, 0xcf648, 0xcf650, 0xcf66e, 0xcf67a, 0xcf688,
                             0xcf9b2, 0xcf9b8, 0xcf9c4, 0xcf9fe, 0xcfa0c, 0xcfa1a), ""),
            0xcf670: "r2 = swd_overlay_colors.red;",
            0xcf67e: "r2 = swd_overlay_colors.green;",
            0xcf68c: "r2 = swd_overlay_colors.blue;",
            0xcfa0a: "swd_overlay_colors.red = (uint16_t)r7;",
            0xcfa12: "swd_overlay_colors.green = (uint16_t)r9;",
            0xcfa1e: "swd_overlay_colors.blue = (uint16_t)r8;",
        },
    }
    include = '#include "swd_display.h"\n'
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


FRAME_BUFFERS = {
    0xe015c: ("FrameMem1", "swd_battle_incoming_frame", (0x69420,)),
    0xe0160: ("FrameMem", "swd_battle_outgoing_frame", (0x69428,)),
    0xe094c: ("TScr", "swd_menu_background", (0xb22a4, 0xb3114)),
}

PIXEL_MASK_SLOT = 0xdf578
PIXEL_MASK_BINDING = "swd_pixel_masks"


def port_pixel_masks(lifted, module, got):
    record = got[PIXEL_MASK_SLOT]
    if (record.symbol != "PixelTypeReg" or record.size != 16
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x32050, 4) != record.offset - 0x3203c
            or read_word(module.initial, 0x328c4, 4) != (record.offset - SWD_GOT_BASE) & 0xffffffff):
        raise ValueError("Unexpected pixel mask storage")
    path = lifted / "swd_funcs_001.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x32034, 0x32038, 0x3203a, 0x32060, 0x32068, 0x32070,
                         0x324ec, 0x324f0, 0x3279e, 0x32858, 0x328b8), ""),
        0x3203c: "r4 = swd_pixel_masks.red;",
        0x32040: "r0 = swd_pixel_masks.green;",
        0x32048: "r3 = swd_pixel_masks.blue;",
        0x32072: "swd_pixel_masks.red = r7;",
        0x3207a: "swd_pixel_masks.green = r1;",
        0x32082: "swd_pixel_masks.blue = r0;",
        0x324f4: "r8 = swd_pixel_masks.red;",
        0x324fa: "r12 = swd_pixel_masks.green;",
        0x324fe: "r6 = swd_pixel_masks.blue;",
        0x327e6: "swd_pixel_masks.green = r14;",
        0x32864: "swd_pixel_masks.red = r6;",
        0x328bc: "swd_pixel_masks.blue = r0;",
    })
    marker = "/* _Z15GetPixelTypeRegPjS_S_ */"
    storage = """static struct {
  uint32_t red, green, blue;
} swd_pixel_masks;

"""
    write_changed(path, source.replace(marker, storage + marker, 1).encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), (0x32050, 4), (0x328c4, 4)}


def port_frame_buffers(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in FRAME_BUFFERS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != 4 or read_word(module.initial, record.target, 4):
            raise ValueError(f"Unexpected frame buffer storage for {symbol}")
        regions.update(((slot, 4), (record.target, 4)))
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected frame buffer displacement at {pool:#x}")
            regions.add((pool, 4))

    battle = {
        # The transition loop saves the old pointer fields in its private frame.
        **dict.fromkeys((0x69032, 0x69044, 0x6905c, 0x69064, 0x6909e, 0x690a8,
                         0x690d6, 0x690da, 0x690dc, 0x691ce, 0x691da, 0x6947c, 0x69480,
                         0x694b0, 0x694b2, 0x694ba, 0x694bc, 0x69720, 0x69726, 0x69728,
                         0x6992a, 0x6992e, 0x69a00, 0x69a04), ""),
        0x69060: "swd_battle_incoming_frame = NULL;",
        0x69068: "swd_battle_outgoing_frame = NULL;",
        0x6909a: "r14 = B + 0x6909fu;\n"
                 "swd_battle_outgoing_frame = swd_allocate_zeroed_buffer((int32_t)r0);",
        0x690a2: "r14 = B + 0x690a7u;\n"
                 "swd_battle_incoming_frame = swd_allocate_zeroed_buffer((int32_t)r0);",
        0x690e8: "r14 = B + 0x690edu;\n"
                 "r0 = swd_game_offset(swd_memory_move(swd_battle_outgoing_frame + r8, "
                 "swd_game_pointer(m, r1), r2));\n"
                 "r8 += r2;",
        0x690f6: "r0 = swd_game_offset(swd_battle_outgoing_frame);",
        0x694ae: "if (swd_battle_outgoing_frame) {\n"
                 "  r14 = B + 0x694b7u;\n"
                 "  swd_heap_release(swd_battle_outgoing_frame);\n"
                 "  swd_battle_outgoing_frame = NULL;\n"
                 "}\n"
                 "r0 = 0;",
        0x694b6: "if (swd_battle_incoming_frame) {\n"
                 "  r14 = B + 0x694c1u;\n"
                 "  swd_heap_release(swd_battle_incoming_frame);\n"
                 "  swd_battle_incoming_frame = NULL;\n"
                 "}\n"
                 "r0 = 0;",
        0x69736: "r14 = B + 0x6973bu;\n"
                 "r0 = swd_game_offset(swd_memory_move(swd_battle_incoming_frame + r9, "
                 "swd_game_pointer(m, r1), r2));\n"
                 "r9 += r2;",
        0x69740: "r0 = swd_game_offset(swd_battle_incoming_frame);",
    }
    menu = {
        **dict.fromkeys((0xb21da, 0xb21f8, 0xb2254, 0xb227e, 0xb27a8, 0xb27b4, 0xb27b8,
                         0xb280a, 0xb2820, 0xb2822, 0xb300e, 0xb3014), ""),
        0xb21fa: "swd_menu_background = NULL;",
        0xb224a: "r14 = B + 0xb224fu;\n"
                 "swd_menu_background = swd_allocate_zeroed_buffer((int32_t)r0);",
        0xb225a: "r14 = B + 0xb225fu;\n"
                 "r0 = swd_game_offset(swd_memory_move(swd_menu_background, swd_game_pointer(m, r1), r2));",
        0xb2274: "r14 = B + 0xb2279u;\n"
                 "swd_menu_background = swd_allocate_zeroed_buffer((int32_t)r0);",
        0xb2284: "r14 = B + 0xb2289u;\n"
                 "r0 = swd_game_offset(swd_memory_move(swd_menu_background, swd_game_pointer(m, r1), r2));",
        0xb27bc: "r14 = B + 0xb27c1u;\n"
                 "r0 = swd_game_offset(swd_memory_move(swd_game_pointer(m, r0), swd_menu_background, r2));",
        0xb2824: "r14 = B + 0xb2829u;\n"
                 "swd_heap_release(swd_menu_background);\n"
                 "swd_menu_background = NULL;\n"
                 "r0 = 0;",
        0xb2c94: "r0 = swd_game_offset(swd_menu_background);",
        0xb3016: "r0 = swd_game_offset(swd_menu_background);",
    }
    shards = (
        ("swd_funcs_011.c", "/* _Z11enter_fightt */", battle, (0xe015c, 0xe0160)),
        ("swd_funcs_025.c", "/* _Z13RootConstructv */", menu, (0xe094c,)),
    )
    for name, marker, edits, slots in shards:
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        declarations = "".join(f"static uint8_t* {FRAME_BUFFERS[slot][1]};\n" for slot in slots)
        write_changed(path, source.replace(marker, declarations + "\n" + marker, 1).encode("utf-8"))
    return regions


def port_display_controls(lifted):
    positions = {
        0x1f4: "back",
        0x1fc: "accept",
        0x204: "automatic",
        0x22c: "buy",
        0x240: "sell",
        0x254: "item_shortcuts[0]",
        0x264: "item_shortcuts[1]",
        0x274: "item_shortcuts[2]",
        0x288: "yes",
        0x298: "no",
        0x2ac: "hint_web",
        0x2c0: "more_apps",
        0x2d4: "retreat",
        0x2dc: "plus",
        0x2e4: "minus",
    }
    words = {
        0x1d4: "event_star_start",
        0x1d8: "event_star_frame",
        0x1dc: "main_menu_start",
        **{offset: f"{field}.x" for offset, field in positions.items()},
        **{offset + 4: f"{field}.y" for offset, field in positions.items()},
    }
    bytes_ = {
        0x60: "automatic_pressed",
        0x61: "item_shortcut_pressed[0]",
        0x62: "item_shortcut_pressed[1]",
        0x63: "item_shortcut_pressed[2]",
        0x1e0: "accept_or_retreat_pressed",
        0x1e2: "minus_pressed",
        0x1e3: "plus_pressed",
        0x234: "buy_pressed",
        0x248: "sell_pressed",
        0x284: "yes_pressed",
        0x2a0: "no_pressed",
        0x2b4: "hint_web_pressed",
        0x2c8: "more_apps_pressed",
    }

    # This group of SS2D methods owns the icon hit boxes and animation state.
    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("/* _ZN8SDL_SS2D15IsClickBackIconEv */")
    end = source.index("/* _ZN8SDL_SS2D6UpdateEv */", start)
    controls = source[start:end]
    for width, fields in ((8, bytes_), (32, words)):
        for offset, field in fields.items():
            address = rf"\(r(?:0|4|5) \+ {offset:#x}u\)"
            member = f"swd_display_controls.{field}"
            value_type = "Uint8" if width == 8 else "int32_t" if field.endswith((".x", ".y")) else "Uint32"
            controls = re.sub(rf"LD{width}\({address}\)", f"(uint32_t){member}", controls)
            controls = re.sub(rf"ST{width}\({address}, (r\d+)\)", rf"{member} = ({value_type})\1", controls)
    source = replace_instructions(source[:start] + controls + source[end:], {
        0x4b54c: "r3 = swd_display_ready;",
        0x4b556: "swd_display_ready = 0;",
        0x4cf28: "r2 = 0;",
        0x4cf2e: "swd_frame_pending = 1;",
        0x4cf32: "",
        0x4cf34: "",
        0x4dff0: "swd_display_controls.main_menu_start = r0;",
        0x4e0ea: "swd_display_controls.event_star_frame = r3;",
        0x4e0f0: "swd_display_controls.event_star_start = r0;",
    })
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_024.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0xaf33a: "swd_display_controls.item_shortcut_pressed[1] = (Uint8)r3;",
        0xaf8e0: "swd_display_controls.item_shortcut_pressed[1] = (Uint8)r1;",
        0xb0626: "swd_display_controls.item_shortcut_pressed[1] = (Uint8)r4;",
        0xb062a: "swd_display_controls.item_shortcut_pressed[2] = (Uint8)r4;",
        0xb062e: "swd_display_controls.item_shortcut_pressed[0] = (Uint8)r1;",
        0xb1b02: "swd_display_controls.item_shortcut_pressed[0] = (Uint8)r0;",
        0xb1b06: "swd_display_controls.item_shortcut_pressed[2] = (Uint8)r1;",
        0xb1bd2: "swd_display_controls.item_shortcut_pressed[0] = (Uint8)r0;",
        0xb1bd6: "swd_display_controls.item_shortcut_pressed[2] = (Uint8)r1;",
    })
    write_changed(path, source.encode("utf-8"))


def port_display_banners(lifted):
    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    fields = {
        0x1c: "height",
        0x20: "width",
        0x24: "x",
        0x28: "y",
        0x2c: "image_count",
        0x30: "current_image",
        0x34: "last_cycle",
        0x38: "visibility_start",
        0x3c: "visible",
    }
    for name, next_function in (("8AddImageEPKc", "_ZN8SDL_SS2D4InitEPKcj"),
                                ("6updateEv", "_Z21Build_AStar_Node_Poolv")):
        start = source.index(f"/* _ZN11BannerClass{name} */")
        end = source.index(f"/* {next_function} */", start)
        body = source[start:end]
        for offset, field in fields.items():
            width = 8 if field == "visible" else 32
            member = f"swd_display_banner_state.{field}"
            address = rf"\(r4 \+ {offset:#x}u\)"
            body = re.sub(rf"LD{width}\({address}\)", f"(uint32_t){member}", body)
            body = re.sub(rf"ST{width}\({address}, (r\d+)\)", rf"{member} = \1", body)
        source = source[:start] + body + source[end:]

    source = replace_instructions(source, dict.fromkeys((
        0x4d806, 0x4d816, 0x4d842, 0x4d846, 0x4d848, 0x4d84a,
        0x4dc56, 0x4e0f4, 0x4e0fe, 0x4e10a, 0x4e116, 0x4e122, 0x4e12e, 0x4e13a,
        0x4ea38, 0x4eb74, 0x4eb7a,
    ), ""))
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_029.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), dict.fromkeys(
        (0xc97f2, 0xc97f4, 0xc97f6), ""))
    write_changed(path, source.encode("utf-8"))


def port_system_menu_tabs(lifted):
    include = '#include "swd_menu_button.h"\n'
    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("L_4df42: RC_BLOCK(0x4df42u);")
    end = source.index("L_4dfe6: RC_BLOCK(0x4dfe6u);", start)
    source = (source[:start] + "L_4df42: RC_BLOCK(0x4df42u);\n"
              "  /*4df42*/ swd_load_system_menu_tabs();\n" + source[end:])
    for resume in (0x4df66, 0x4df86, 0x4dfa6, 0x4dfc6):
        source = source.replace(f"    case {resume:#x}u: goto L_{resume:x};\n", "", 1)
    source = replace_instructions(source, {
        0x4d7ec: "swd_release_system_menu_tabs();",
        **dict.fromkeys((0x4d7ee, 0x4d7f2, 0x4d7f6, 0x4d7fa, 0x4d7fc,
                         0x4d7fe, 0x4d802, 0x4d804), ""),
    })
    write_changed(path, source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1).encode("utf-8"))

    path = lifted / "swd_funcs_025.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0xb4dde, 0xb4de4, 0xb4de6, 0xb5378, 0xb5384, 0xb5394, 0xb5398, 0xb539c), ""),
        0xb4de8: "if (!swd_take_system_menu_tab_click(r6)) { r0 = 0; goto L_b4dec_handled; }\n"
                 "r0 = 0x2eu; r1 = swd_gSfxVol;\n"
                 "r14 = B + 0xb4dedu; CALL(swd_f_00045c40, B + 0x45c41u, B + 0xb4dedu);",
        0xb53a0: "swd_draw_system_menu_tab(r5 - 1u, (int32_t)r1, (int32_t)r2, r3 == 0);",
    })
    source = source.replace("L_b4dec: RC_BLOCK(0xb4decu);\n", "L_b4dec: RC_BLOCK(0xb4decu);\n"
                            "  r0 = 1;\nL_b4dec_handled:\n", 1)
    write_changed(path, source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1).encode("utf-8"))

    table = lifted / "swd_table.c"
    source = table.read_text(encoding="utf-8")
    for resume in (0x4df66, 0x4df86, 0x4dfa6, 0x4dfc6):
        source = re.sub(rf"^  \{{0x{resume | 1:08x}u, swd_f_0004d898, 0\}},\n", "", source, flags=re.M)
    write_changed(table, source.encode("utf-8"))


def port_display_dimensions(lifted):
    config = "swd_display_configuration"
    fields = {
        "window.w": {0x4daca: "r1", 0x4dada: "r2", 0x4db1c: "r1", 0x4db62: "r3",
                     0x4db96: "r14", 0x4e27e: "r1"},
        "window.h": {0x4dacc: "r2", 0x4dad8: "r1", 0x4db1e: "r2", 0x4db5e: "r14",
                     0x4dba2: "r2", 0x4e284: "r2"},
        "surface_depth": {0x4dadc: "r3"},
        "display_depth": {0x4da1a: "r3"},
        "logical_size.x": {0x4da7a: "r1"},
        "logical_size.y": {0x4da7e: "r2"},
        "window_flags": {0x4e228: "r7", 0x4e278: "r3", 0x4e3be: "r3"},
        "window_count": {0x4da9e: "r3", 0x4e1c4: "r3", 0x4e1fa: "r2"},
        "refresh_rate": {0x4e18e: "r3"},
        "minimum_size.x": {0x4e244: "r1"},
        "minimum_size.y": {0x4e246: "r2"},
        "maximum_size.x": {0x4e258: "r1"},
        "maximum_size.y": {0x4e25a: "r2"},
    }
    masks = ", ".join(f"{config}.{color}_mask" for color in ("red", "green", "blue", "alpha"))
    edits = {
        pc: f"{target} = (uint32_t){config}.{field};"
        for field, consumers in fields.items() for pc, target in consumers.items()
    }
    edits.update({
        0x4da86: f"memcpy(&s->ext[15], &{config}.render_scale, sizeof(float));",
        0x4db12: "",
        0x4db26: "r14 = B + 0x4db2bu;\n"
                 f"if (!swd_surface_create_back_buffer(swd_game_pointer(m, r3), (int32_t)r1, (int32_t)r2, "
                 f"{config}.surface_depth, {masks})) goto L_4e34c;",
        0x4db44: "",
        0x4dbbe: "",
        0x4e194: f"if (!swd_create_display_targets({config}.window_count)) goto L_4e848;",
        0x4e21c: "",
        0x4e224: f"r1 = (uint32_t){config}.window.x; r2 = (uint32_t){config}.window.y;\n"
                 f"r3 = (uint32_t){config}.window.w; r4 = (uint32_t){config}.window.h;",
    })
    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    # The back-buffer call spans two lines in the surface port.
    start = source.index("  /*4db26*/")
    end = source.index("L_4db2a:", start)
    source = source[:start] + "  /*4db26*/ ;\n" + source[end:]
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_funcs_001.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x30b48, 0x30b52, 0x30b54, 0x30b5a, 0x30b76,
                         0x30ca6, 0x30ca8, 0x30caa, 0x30cac), ""),
        0x30b5c: f"r3 = (uint32_t){config}.surface_depth;",
        0x30b7e: f"r14 = B + 0x30b83u; int depth = {config}.surface_depth;\n"
                 "swd_surface_create_offscreen((SwdSurfaceOwner*)(m + r5), r3, (int32_t)r1, (int32_t)r2, "
                 f"depth, (int32_t)r1 * (depth / 8), {masks}, r4 != 0, swd_TransKey);",
    })
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_009.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0x5b526: "", 0x5b53a: "", 0x5b542: "",
        0x5b544: f"r3 = (uint32_t){config}.window.w;",
        0x5b546: f"r5 = (uint32_t){config}.window.h;",
    })
    include = '#include "swd_decls.h"\n'
    write_changed(path, source.replace(include, include + '#include "swd_display.h"\n', 1).encode("utf-8"))


def port_display_configuration(lifted):
    config = "swd_display_configuration"
    gl_fields = {
        0x4d8f2: "red_bits", 0x4d902: "green_bits", 0x4d910: "blue_bits", 0x4d91e: "alpha_bits",
        0x4d92c: "double_buffered", 0x4d93a: "buffer_bits", 0x4d948: "depth_bits", 0x4d956: "stencil_bits",
        0x4d964: "accumulation_red_bits", 0x4d972: "accumulation_green_bits",
        0x4d980: "accumulation_blue_bits", 0x4d98e: "accumulation_alpha_bits", 0x4d99c: "stereo",
        0x4d9aa: "multisample_buffers", 0x4d9b8: "multisample_samples", 0x4d9c4: "accelerated_visual",
        0x4d9d6: "retained_backing", 0x4d9e4: "context_major", 0x4d9ee: "context_flags",
        0x4e7d2: "context_minor",
    }
    edits = {pc: f"r1 = (uint32_t){config}.gl.{field};" for pc, field in gl_fields.items()}
    edits[0x4d9ee] = f"r2 = (uint32_t){config}.gl.context_flags;"
    for pc, target in {0x4d8d2: "r2", 0x4d8ea: "r2", 0x4d9f8: "r3", 0x4da96: "r3",
                       0x4dc10: "r2", 0x4dc2a: "r2", 0x4e404: "r3", 0x4e79e: "r3"}.items():
        edits[pc] = f"{target} = {config}.diagnostic_flags;"
    edits.update({
        **dict.fromkeys((0x4b56e, 0x4b6bc, 0x4b6e0, 0x4d140, 0x4d144, 0x4d7e4, 0x4d7e6,
                         0x4d7e8, 0x4d8c0, 0x4d8da, 0x4db0c, 0x4db10, 0x4db14, 0x4db18,
                         0x4dc18, 0x4e2fe, 0x4e988), ""),
        0x4b6be: "r3 = swd_display_subsystems;",
        0x4d7e0: "r14 = B + 0x4d7e5u; swd_destroy_display_targets(); SDL_Quit(); r0 = 0;",
        0x4d8c4: "swd_display_subsystems = r4;",
        0x4d8ca: "r2 = swd_display_subsystems;",
        0x4d8dc: f"r14 = B + 0x4d8e1u; r0 = (uint32_t)SDL_VideoInit({config}.video_driver);",
        0x4da5c: f"r2 = {config}.renderer_flags;",
        0x4daf2: "r14 = B + 0x4daf7u; swd_display_frame_storage = swd_heap_zero_allocate(r0, r1);\n"
                 "if (!swd_display_frame_storage) { SDL_Error(SDL_ENOMEM); goto L_4e34c; }",
        0x4dc0a: "r2 = swd_display_subsystems;",
        0x4dc1c: f"r0 = (uint32_t)SDL_AudioInit({config}.audio_driver);",
        0x4dc32: f"r0 = (uint32_t){config}.audio_frequency;",
        0x4dc36: f"r1 = {config}.audio_format;",
        0x4dc3a: f"r2 = {config}.audio_channels;",
        0x4dc3e: f"r3 = {config}.audio_buffer_size;",
        0x4e1f0: "r0 = swd_game_offset(swd_display_window_title);",
        0x4e2c4: f"r10 = (uint32_t){config}.renderer_index;",
        0x4e2d0: f"r2 = {config}.renderer_driver != NULL;",
        0x4e300: "const char* driver_name = swd_display_info(sp)->renderer.name;\n"
                 f"r0 = {config}.renderer_driver && driver_name ? "
                 f"(uint32_t)SDL_strcasecmp(driver_name, {config}.renderer_driver) : 1u;",
        0x4e7ee: "swd_log_audio_drivers(); goto L_4dc18;",
        0x4e812: "{ const char* driver = SDL_GetCurrentAudioDriver(); "
                 'if (driver) SDL_Log("Current audio driver: %s", driver); } goto L_4dc32;',
        0x4e98c: "r14 = B + 0x4e991u; __android_log_print(ANDROID_LOG_DEBUG, \"DebugLog\", "
                 '"Couldn\'t find render driver named %s", '
                 f"swd_display_text({config}.renderer_driver)); r0 = 0;",
    })

    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("/* _ZN8SDL_SS2D4InitEPKcj */")
    end = source.index("/* _ZN11BannerClass6updateEv */", start)
    init = source[start:end]
    reads = re.compile(r"^  /\*([a-f0-9]+)\*/ r\d+ = LD32\(\(r11 \+ 0x0u\)\);\n", re.M)
    for match in reads.finditer(init):
        pc = int(match[1], 16)
        # r11 holds an SDL pixel-mask output address within the diagnostic loops.
        if pc not in (0x4e662, 0x4e740):
            edits[pc] = ""
    init = init.replace("swd_game_pointer(m, r3), (int32_t)r1, (int32_t)r2, swd_display_configuration.surface_depth",
                        "swd_display_frame_storage + ((int32_t)r3 >> 2), (int32_t)r1, (int32_t)r2, "
                        "swd_display_configuration.surface_depth", 1)
    init = re.sub(r"^(  /\*4e300\*/ [^\n]*\n)  r0 = [^\n]*\n", r"\1", init, count=1, flags=re.M)
    write_changed(path, replace_instructions(source[:start] + init + source[end:], edits).encode("utf-8"))

    path = lifted / "swd_funcs_007.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        0x529ea: "",
        0x529ec: f"r0 = swd_handle_common_event(event, ({config}.diagnostic_flags & 8u) != 0);",
    })
    write_changed(path, source.encode("utf-8"))


def port_display_object(lifted, module, got):
    record = got[DISPLAY_OBJECT_SLOT]
    if (record.symbol, record.target, record.size) != ("SS2D", 0x114754, 0x2ec):
        raise ValueError("Unexpected display object in the GOT catalog")

    reads = {
        13: {0x7473e: "r4", 0x74b5c: "r4", 0x75236: "r4"},
        14: {0x783b6: "r5", 0x7857e: "r5", 0x78628: "r5", 0x78c7c: "r4", 0x79282: "r4"},
        22: {0xa722e: "r0"},
        26: {0xb8d80: "r0", 0xba082: "r0"},
        30: {0xcd2c6: "r0"},
    }
    relative_pools = {
        0x30b8c: 0x30b56, 0x30cbc: 0x30cac, 0x49b4c: 0x49b44,
        0x4d340: 0x4d2f0, 0x4d890: 0x4d84c, 0x9b2f0: 0x9b2d8,
        0x9f334: 0x9f2b6, 0xa26e4: 0xa247c, 0xa2774: 0xa2750,
        0xa3f08: 0xa3e2c, 0xa3f7c: 0xa3f42, 0xa679c: 0xa6786,
        0xa67b8: 0xa67ae, 0xaeb58: 0xae9ee, 0xaebd4: 0xaeba6,
        0xb9ce4: 0xb9c76, 0xb9e88: 0xb9e4a,
    }
    omit_setups = {
        5: (0x49b3e, 0x49b40),
        6: (0x4d2e6, 0x4d2ec),
        20: (0x9b2d2, 0x9b2d4),
        21: (0x9f276, 0x9f2b2),
        22: (0xa2466, 0xa2478, 0xa2748, 0xa274c, 0xa3e1c, 0xa3e28, 0xa3f38, 0xa3f3e,
             0xa677c, 0xa6780, 0xa6782, 0xa67a6, 0xa67aa),
        24: (0xae9ba, 0xae9ea, 0xaeb9e, 0xaeba2, 0xb0624),
        26: (0xb9c68, 0xb9c72, 0xb9e42, 0xb9e46),
    }
    # Some routines save the unused display receiver between successive draws.
    receiver_spills = {
        22: (0xa2ebe, 0xa2ede, 0xa2ef0, 0xa2ef8),
        24: (0xaf2d2, 0xaf336, 0xaf374, 0xaf388, 0xaf398, 0xaf612,
             0xaf8de, 0xaf8ec, 0xaf8f6, 0xaf902),
        25: (0xb537c, 0xb53ca, 0xb53d8, 0xb5eda),
        26: (0xb8872, 0xb8c50, 0xb8c5e),
    }
    late_receivers = re.compile(r"^  /\*([a-f0-9]+)\*/ (r\d+) = \(B \+ 0x114754u\) /\* SS2D \*/;\n", re.M)
    displacement = (record.offset - SWD_GOT_BASE) & 0xffffffff
    got_literals = re.compile(rf"^  /\*([a-f0-9]+)\*/ /\* =([a-f0-9]+) \*/ r\d+ = {displacement:#x}u;\n", re.M)
    pools = relative_pools | dict.fromkeys((0x4ebcc, 0x5bce8, 0xc9908), SWD_GOT_BASE)
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        shard = int(path.stem.rsplit("_", 1)[1])
        source = path.read_text(encoding="utf-8")
        edits = dict.fromkeys(omit_setups.get(shard, ()) + receiver_spills.get(shard, ()), "")
        for match in got_literals.finditer(source):
            edits[int(match[1], 16)] = ""
            pools[int(match[2], 16)] = SWD_GOT_BASE
        for match in late_receivers.finditer(source):
            edits.setdefault(int(match[1], 16), f"{match[2]} = 0;")
        edits.update({pc: f"{register} = 0;" for pc, register in reads.get(shard, {}).items()})
        if edits:
            write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    for pool, anchor in pools.items():
        if read_word(module.initial, pool, 4) != (record.offset - anchor) & 0xffffffff:
            raise ValueError(f"Unexpected display object displacement at {pool:#x}")
    return {(record.offset, 4), (record.target, record.size), *((pool, 4) for pool in pools)}
