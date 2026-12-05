"""Store the two GRPfont faces together with native C++ ownership."""
from port_events import replace_instructions

FONT_IMPORTS = {
    0xe0da8: "TTF_CloseFont", 0xe0dac: "TTF_OpenFontRW",
    0xe0db8: "TTF_RenderUTF8_Solid", 0xe0dc4: "TTF_RenderUTF8_Blended",
    0xe0dc8: "TTF_RenderUTF8_Shaded", 0xe0e94: "TTF_Quit", 0xe0ed8: "TTF_Init",
}
REMOVED_FONT_ENTRIES = (
    0x2a858, 0x2a864, 0x2a888, 0x2a8ac, 0x2a8b8, 0x2ab1c, 0x2abe8,
    0x496e8,
    0xd4c10, 0xd4c14, 0xd4c20, 0xd4c24, 0xd4c30, 0xd4c34,
)


def render(owner, alternate, quality, text="r1", foreground="r2", background="0"):
    return f"r0 = swd_font_render(m + {owner}, {alternate}, SWD_FONT_{quality}, {text}, {foreground}, {background});"


FONT_CHANGES = {
    0x48570: {
        0x48574: "swd_font_release_owner(m + r4);",
        **dict.fromkeys((0x48576, 0x48578, 0x4857c, 0x4857e, 0x48580,
                         0x48582, 0x48584, 0x48588, 0x4858a), ""),
    },
    0x485b0: {
        0x485b8: "r0 = swd_font_has_face(m + r0, 0);",
        0x485c8: "swd_font_close_face(m + r4, 0);",
        0x485ce: "",
        0x485de: "",
        0x485e6: "r0 = swd_font_open(m + r4, 0, swd_open_asset_stream(r0), (int32_t)r2);",
        0x485ea: "",
        0x485fc: "if (!fz) { swd_font_close_face(m + r4, 1); }",
        0x48610: "",
        0x48618: "r0 = swd_font_open(m + r4, 1, swd_open_asset_stream(r0), (int32_t)r2);",
        0x4861c: "r3 = swd_font_has_face(m + r4, 0);",
        0x4861e: "",
    },
    0x4871c: {0x48734: "swd_font_initialize_owner(m + r0);"},
    0x487f4: {
        **dict.fromkeys((0x4882e, 0x488e2, 0x488fa, 0x4890e, 0x4891c, 0x4892c), ""),
        0x48834: render("r11", 0, "SOLID"),
        0x488ea: render("r11", 1, "BLENDED"),
        0x48900: render("r11", 0, "SHADED", background="r3"),
        0x48914: render("r11", 0, "BLENDED"),
        0x48924: render("r11", 1, "SOLID"),
        0x48936: render("r11", 1, "SHADED", background="r3"),
    },
    0x49290: {
        **dict.fromkeys((0x492c4, 0x492da, 0x492ea), ""),
        0x492c8: render("r6", 0, "SOLID", foreground="LD32(r13 + 0xcu)"),
        0x492d0: "EXIT(r14);",
        0x492de: render("r6", 0, "BLENDED", foreground="LD32(r13 + 0xcu)"),
        0x492e6: "EXIT(r14);",
        0x492ee: "",
        0x492f0: render("r6", 0, "SHADED", foreground="LD32(r13 + 0xcu)", background="LD32(r13 + 8u)"),
        0x492f8: "EXIT(r14);",
    },
    0x4931c: {
        **dict.fromkeys((0x493a8, 0x4947a, 0x49492, 0x494a4, 0x494b8, 0x494d0), ""),
        0x493b0: render("r8", 0, "SOLID"),
        0x49482: render("r8", 1, "BLENDED"),
        0x4949c: render("r8", 0, "SHADED", background="r3"),
        0x494ac: render("r8", 0, "BLENDED"),
        0x494c0: render("r8", 1, "SOLID"),
        0x494da: render("r8", 1, "SHADED", background="r3"),
    },
    0x4b548: {0x4b55a: "swd_font_quit();"},
    0x4d5e4: {0x4d70e: "r0 = (uint32_t)swd_font_initialize();"},
}


def port_font_source(source, address):
    changes = FONT_CHANGES.get(address)
    return replace_instructions(source, changes) if changes else source
