"""Use SDL's native display mode and renderer information in display initialization."""

from port_events import replace_instructions
from port_runtime import replace_direct_calls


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
    0x4e194: "if (!swd_create_display_targets(r4)) goto L_4e848;",
    **dict.fromkeys((0x4e196, 0x4e198, 0x4e19c, 0x4e19e, 0x4e1a2, 0x4e1a4, 0x4e1a6, 0x4e1aa,
                     0x4e1ae, 0x4e1b2, 0x4e1b4, 0x4e1b6, 0x4e1ba, 0x4e1be, 0x4e1c0), ""),
    0x4e220: "",
    0x4e226: "",
    0x4e22a: "",
    0x4e22c: "swd_display_targets(LD32(r11))[r5].window = SDL_CreateWindow((const char*)(m + r0), "
             "(int32_t)r1, (int32_t)r2, (int32_t)r3, (int32_t)r4, r7);",
    0x4e230: "",
    0x4e238: "",
    0x4e23a: "",
    0x4e23e: "",
    0x4e240: "if (!swd_display_targets(r3)[r5].window) goto L_4e830;",
    0x4e24c: "SDL_SetWindowMinimumSize(swd_display_targets(r3)[r5].window, (int32_t)r1, (int32_t)r2);",
    0x4e254: "",
    0x4e256: "",
    0x4e260: "SDL_SetWindowMaximumSize(swd_display_targets(r3)[r5].window, (int32_t)r1, (int32_t)r2);",
    0x4e268: "",
    0x4e26a: "",
    0x4e270: "SDL_GetWindowSize(swd_display_targets(r3)[r5].window, (int*)(m + r1), (int*)(m + r2));",
    0x4e298: "",
    0x4e29c: "",
    0x4e29e: "r0 = (uint32_t)SDL_SetWindowDisplayMode(swd_display_targets(r0)[r5].window, "
             "&swd_display_info(m + r13)->requested);",
    0x4e2ac: "",
    0x4e2ae: "",
    0x4e2b0: "SDL_ShowWindow(swd_display_targets(r3)[r5].window);",
    0x4e2ba: "",
    0x4e2be: "",
    0x4da58: "",
    0x4da5e: "",
    0x4da62: "",
    0x4da64: "swd_display_targets(r4)[r5].renderer = SDL_CreateRenderer(swd_display_targets(r4)[r5].window, "
             "(int32_t)r1, r2);",
    0x4da68: "",
    0x4da6e: "",
    0x4da72: "",
    0x4da74: "",
    0x4da76: "if (!swd_display_targets(r4)[r5].renderer) goto L_4e992;",
    0x4dac6: "",
    0x4dace: "",
    0x4dad0: "SDL_RenderSetLogicalSize(swd_display_targets(r3)->renderer, (int32_t)r1, (int32_t)r2);",
    0x4db5a: "",
    0x4db64: "",
    0x4db68: "",
    0x4db6c: "SwdDisplayTarget* primary = swd_display_targets(r0);\n"
             "primary->frame_texture = SDL_CreateTexture(primary->renderer, r1, (int)r2, (int32_t)r3, (int32_t)r14);\n"
             "if (!primary->frame_texture) goto L_4e34c;",
    0x4db7a: "",
    0x4dbae: "{ SwdDisplayTarget* target = swd_primary_display_target(r11);\n"
             "target->upload_surface = SDL_CreateRGBSurface(r0, (int32_t)r1, (int32_t)r2, "
             "(int32_t)r3, LD32(r13), LD32(r13 + 4u), LD32(r13 + 8u), LD32(r13 + 12u));\n"
             "if (!target->upload_surface) goto L_4e34c; }",
    0x4dbb2: "",
    0x4dbb6: "",
    0x4dbb8: "",
    0x4dbbc: "",
    0x4dbbe: "ST32(LD32(r11) + 0x50u, (uint32_t)swd_primary_display_target(r11)->upload_surface->pitch);",
    0x4dbc0: "",
    0x4dbc4: "",
    0x4dbc8: "",
    0x4dbcc: "",
    0x4dbce: "",
    0x4dbd0: "{ const SwdDisplayTarget* target = swd_primary_display_target(r11);\n"
             "SDL_UpdateTexture(target->frame_texture, NULL, target->upload_surface->pixels, "
             "target->upload_surface->pitch); }",
    0x4dbd8: "",
    0x4dbdc: "",
    0x4dbde: "SDL_RenderClear(swd_display_targets(r3)->renderer);",
    0x4dbe8: "",
    0x4dbee: "",
    0x4dbf2: "",
    0x4dbf4: "SDL_RenderCopy(swd_display_targets(r0)->renderer, swd_display_targets(r0)->frame_texture, NULL, NULL);",
    0x4dbfc: "",
    0x4dc00: "",
    0x4dc02: "SDL_RenderPresent(swd_display_targets(r3)->renderer);",
    0x4e34c: "swd_destroy_display_targets(LD32(r11));\nr0 = 0;",
    0x4e390: "",
    0x4e394: "",
    0x4e396: "memset(&swd_display_info(m + r13)->renderer, 0, sizeof(SDL_RendererInfo));\n"
             "r0 = (uint32_t)SDL_GetRendererInfo(swd_display_targets(r3)[r5].renderer, "
             "&swd_display_info(m + r13)->renderer);",
    0x4e3b2: "SDL_RenderSetScale(swd_display_targets(r4)[r5].renderer, FS(15), FS(15));",
    0x4e3ce: "SDL_RenderSetLogicalSize(swd_display_targets(r4)[r5].renderer, (int32_t)r1, (int32_t)r2);",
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
    0x4d898: (0x4da17, 0x4da69, 0x4dad5, 0x4db71, 0x4dbb3, 0x4dbd5, 0x4dbe3, 0x4dbf9, 0x4dc07,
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
            0x30cb2: "const SwdDisplayTarget* target = swd_display_targets(r3);\n"
                     "r0 = target && target->window ? SDL_GetWindowFlags(target->window) : 0;",
        })
    elif offset == 0x4b548:
        start = source.index("  /*4b570*/")
        end = source.index("L_4b5c6:", start)
        source = source[:start] + "  /*4b570*/ swd_destroy_display_targets(r2);\n" + source[end:]
    for resume in DISPLAY_RESUME_POINTS[offset]:
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
