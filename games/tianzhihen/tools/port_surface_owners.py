"""Store native SDL_Surface pointers in ISDLSurface and the display target."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


SAVE_WALLPAPER_SLOTS = {
    0xe03c4: ("wallpaper_top_save", "SWD_SAVE_MENU_WALLPAPER", (0x9a9d8, 0x9b130, 0x9bd50)),
    0xe03c8: ("wallpaper_top_load", "SWD_LOAD_MENU_WALLPAPER", (0x9a9e0, 0x9b134, 0x9bd54)),
}


def port_save_wallpapers(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in SAVE_WALLPAPER_SLOTS.items():
        record = got[slot]
        aliases = {offset for offset in module.initial
                   if read_word(module.initial, offset, 4) == module.base + record.target}
        if record.symbol != symbol or record.size != 4 or aliases != {slot}:
            raise ValueError(f"Unexpected save wallpaper storage for {symbol}")
        displacement = (slot - SWD_GOT_BASE) & 0xffffffff
        for pool in pools:
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected save wallpaper address at {pool:#x}")
        regions.update(((slot, 4), (record.target, 4), *((pool, 4) for pool in pools)))

    edits = {
        **dict.fromkeys((0x9a99c, 0x9a99e, 0x9a9a4, 0x9a9a6, 0x9a9a8, 0x9a9ac,
                         0x9a9b0, 0x9a9b2, 0x9a9b6, 0x9a9b8, 0x9a9ba, 0x9a9bc, 0x9a9c0,
                         0x9aff0, 0x9aff4, 0x9aff6, 0x9aff8, 0x9b000, 0x9b006,
                         0x9bc62, 0x9bc64, 0x9bc6c, 0x9bc6e, 0x9bcfc, 0x9bcfe, 0x9bd00,
                         0x9bd06, 0x9bd16, 0x9bd18, 0x9bd1a, 0x9bd20), ""),
        0x9a9a2: "swd_clear_save_wallpapers();",
        0x9aff2: "r3 = SWD_GAME_READ(extension_running) ? SWD_LOAD_MENU_WALLPAPER : SWD_SAVE_MENU_WALLPAPER;",
        0x9affe: "r2 = r1 = 0;",
        0x9b008: "r14 = B + 0x9b00du;\n"
                 "{ SDL_Surface *wallpaper = swd_save_wallpaper((SwdSaveWallpaper)r3);\n"
                 "  if (wallpaper) r0 = (uint32_t)swd_surface_draw_at(wallpaper, (int32_t)r1, (int32_t)r2); }",
        0x9bc66: "r3 = swd_save_wallpaper(SWD_SAVE_MENU_WALLPAPER) != NULL;",
        0x9bc70: "r3 = swd_save_wallpaper(SWD_LOAD_MENU_WALLPAPER) != NULL;",
        0x9bd02: "r14 = B + 0x9bd07u; swd_load_save_wallpaper(SWD_SAVE_MENU_WALLPAPER, "
                 "(const char*)swd_game_pointer(m, r0));",
        0x9bd1c: "r14 = B + 0x9bd21u; swd_load_save_wallpaper(SWD_LOAD_MENU_WALLPAPER, "
                 "(const char*)swd_game_pointer(m, r0));",
    }
    path = lifted / "swd_funcs_020.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    write_changed(path, source.encode("utf-8"))
    return regions


def owner(register):
    return f"((SwdSurfaceOwner*)(m + {register}))"


def surface(register):
    return f"{owner(register)}->surface"


def member(register, field, output):
    return f"{output} = {surface(register)} ? (uint32_t){surface(register)}->{field} : 0;"


def allocation(register="r0"):
    return f"{{ uint32_t r_ = sizeof(SwdSurfaceOwner); NZ(r_); {register} = r_; }}"


def format_args(config):
    return ", ".join(f"LD32({config} + {offset:#x}u)" for offset in range(0x64, 0x74, 4))


FONT_DESTINATION = {
    **dict.fromkeys((0x48a16, 0x48ab4, 0x48ada, 0x48be6, 0x48c04, 0x48fd0, 0x48ff6,
                     0x4901c, 0x49052, 0x490b0, 0x490dc, 0x490fa, 0x49124, 0x4915c), ""),
    0x48a1e: f"r1 = swd_surface_pixel_offset({surface('r11')});",
    0x48a22: member("r11", "pitch", "r0"),
    0x48a26: member("r11", "w", "r1"),
    0x48a30: member("r11", "h", "r0"),
    **{pc: f"r3 = {surface('r11')} ? {surface('r11')}->format->BytesPerPixel : 0;"
       for pc in (0x48a9a, 0x48bc4)},
    # r11 is reused for a color before the second RGB conversion.
    0x48ace: f"SDL_Surface* destination = {surface('r11')};\n"
             "r0 = destination ? SDL_MapRGB(destination->format, r1, r2, r3) : 0;",
    0x48af0: "r0 = destination ? SDL_MapRGB(destination->format, r1, r2, r3) : 0;",
    **{pc: f"SDL_Surface* destination_{pc:x} = {surface('r11')};\n"
           f"r0 = destination_{pc:x} ? SDL_MapRGB(destination_{pc:x}->format, r1, r2, r3) : 0;"
       for pc in (0x48bf8, 0x48c0a)},
    **{pc: f"r14 = B + {pc + 5:#x}u; r0 = (uint32_t)swd_surface_blit_native("
           f"swd_surface_native(r0), (const SDL_Rect*)swd_game_pointer(m, r1), "
           f"{surface('r11')}, (SDL_Rect*)swd_game_pointer(m, r3));"
       for pc in (0x48a6a, 0x48fde, 0x49004, 0x4902a, 0x490c0, 0x490ee, 0x49108, 0x49136)},
}

OWNER_INSTRUCTIONS = {
    0x30a88: {
        **{pc: allocation() for pc in (0x30a8c, 0x30a9a, 0x30aa8)},
        **dict.fromkeys((0x30ab4, 0x30abc, 0x30abe, 0x30ac2, 0x30ac8, 0x30ace,
                        0x30ade, 0x30ae4, 0x30aea, 0x30af0), ""),
        0x30ac4: f"{surface('r1')} = swd_surface_back_buffer();",
        0x30aca: f"{surface('r1')} = swd_surface_back_buffer();",
        0x30ad4: f"{surface('r3')} = swd_surface_back_buffer();",
        0x30ae0: member("r2", "pitch", "r1"),
        0x30ae6: member("r2", "h", "r2"),
        0x30aec: member("r3", "pitch", "r2"),
        0x30af2: member("r3", "h", "r3"),
    },
    0x30b38: {
        0x30b3c: allocation(),
        0x30b7a: "",
        0x30b7c: "",
        0x30b7e: f"{{ r14 = B + 0x30b83u; uint32_t config = LD32(r0); int depth = (int32_t)LD32(config + 0x48u); "
                 f"swd_surface_create_offscreen({owner('r5')}, r3, (int32_t)r1, (int32_t)r2, "
                 f"depth, (int32_t)r1 * (depth / 8), {format_args('config')}, r4 != 0, LD32(B + 0x1097f4u)); }}",
        0x30b82: "",
    },
    0x30b94: {
        0x30b96: allocation(),
        0x30bca: "",
        0x30bd6: f"r14 = B + 0x30bdbu; swd_surface_create_offscreen({owner('r4')}, "
                 "r0, (int32_t)r1, (int32_t)r2, (int32_t)r3, (int32_t)LD32(r13), "
                 "LD32(r13 + 4u), LD32(r13 + 8u), LD32(r13 + 12u), LD32(r13 + 16u), 0, 0);",
        0x30bda: "",
    },
    0x32054: {
        0x3205a: "",
        0x32064: f"const SDL_Surface* surface = {surface('r0')};",
    },
    0x48760: {
        **dict.fromkeys((0x48760, 0x48764, 0x48766), ""),
        0x4876c: "const SDL_Surface* back = swd_surface_back_buffer();",
        0x4876e: "r1 = back ? (uint32_t)back->w : 0;",
        0x48770: "r2 = back ? (uint32_t)back->h : 0;",
    },
    0x48944: FONT_DESTINATION,
    0x494f0: {
        0x4964e: "", 0x49658: "",
        0x49652: member("r9", "h", "r3"),
        0x4965c: member("r9", "w", "r3"),
    },
    0x4b388: {
        0x4b38a: f"swd_surface_init_owner({owner('r0')});",
        0x4b38c: "", 0x4b38e: "",
    },
    0x4d898: {
        0x4db26: f"r14 = B + 0x4db2bu; uint32_t surface_config = LD32(r0);\n"
                 "if (!swd_surface_create_back_buffer(swd_game_pointer(m, r3), (int32_t)r1, (int32_t)r2, "
                 f"(int32_t)LD32(surface_config + 0x48u), {format_args('surface_config')})) goto L_4e34c;",
        0x4db3c: "",
    },
    0xb90f8: {
        0xb9134: allocation(),
        0xb9148: "", 0xb914a: "",
        0xb914c: f"{surface('r7')} = swd_surface_back_buffer();",
    },
}

OWNER_RESUME_POINTS = {
    0x30b38: (0x30b83,),
    0x30b94: (0x30bdb,),
}


def icon_index(offset):
    return ICON_FIELDS.index(offset)


# The animated menu and event-star frames use the first ten elements. Other
# fields have a fixed index in the display owner's native surface array.
ICON_FIELDS = (
    *range(0x1ac, 0x1d4, 4),
    0x1e4, 0x1e8, 0x64, 0x1ec, 0x1f0, 0x20c, 0x210, 0x214, 0x218, 0x21c, 0x220,
    0x224, 0x228, 0x25c, 0x260, 0x26c, 0x270, 0x27c, 0x280, 0x238, 0x23c, 0x24c,
    0x250, 0x290, 0x294, 0x2a4, 0x2a8, 0x2b8, 0x2bc, 0x2cc, 0x2d0,
)

for call, store, offset in (
    *((0x4dc6e + 24 * i, 0x4dc78 + 24 * i, offset)
      for i, offset in enumerate(ICON_FIELDS[10:-1])),
    (0x4df3e, 0x4df5a, 0x2d0),
    *((0x4dffe + 24 * i, 0x4e008 + 24 * i, ICON_FIELDS[i]) for i in range(9)),
    (0x4e0d6, 0x4e0da, 0x1d0),
):
    OWNER_INSTRUCTIONS[0x4d898].update({
        call: f"r14 = B + {call + 5:#x}u; "
              f"swd_load_display_icon({icon_index(offset)}u, (const char*)swd_game_pointer(m, r1));",
        store: "",
    })
    OWNER_RESUME_POINTS[0x4d898] = (*OWNER_RESUME_POINTS.get(0x4d898, ()), call + 5)


# Preserve each hit-test path's coordinate and input-state logic.
for function, load, offset, width, height, output in (
    (0x4b7d0, 0x4b806, 0x1e4, 0x4b80c, 0x4b814, "r7"),
    (0x4b86c, 0x4b896, 0x21c, 0x4b89a, 0x4b8a4, "r7"),
    (0x4b8e4, 0x4b90e, 0x224, 0x4b912, 0x4b91c, "r7"),
    (0x4b95c, 0x4b986, 0x1ec, 0x4b98a, 0x4b994, "r7"),
    (0x4b9d4, 0x4ba00, 0x20c, 0x4ba04, 0x4ba0c, "r7"),
    (0x4ba58, 0x4ba82, 0x214, 0x4ba86, 0x4ba90, "r7"),
    (0x4bad0, 0x4bafa, 0x238, 0x4bafe, 0x4bb08, "r7"),
    (0x4bb48, 0x4bb72, 0x24c, 0x4bb76, 0x4bb80, "r7"),
    (0x4bbc0, 0x4bbea, 0x290, 0x4bbee, 0x4bbf8, "r7"),
    (0x4bc38, 0x4bc62, 0x2a4, 0x4bc66, 0x4bc70, "r7"),
    (0x4bcb0, 0x4bcda, 0x2b8, 0x4bcde, 0x4bce8, "r7"),
    (0x4bd28, 0x4bd52, 0x2cc, 0x4bd56, 0x4bd60, "r7"),
    (0x4bda0, 0x4bdc4, 0x25c, 0x4bdc8, 0x4bdd0, "r6"),
    (0x4be04, 0x4be28, 0x26c, 0x4be2c, 0x4be34, "r6"),
    (0x4be68, 0x4be8c, 0x27c, 0x4be90, 0x4be98, "r6"),
):
    OWNER_INSTRUCTIONS[function] = {
        load: f"const SDL_Surface* icon = swd_display_icon({icon_index(offset)}u);",
        width: f"{output} = icon ? (uint32_t)icon->w : 0;",
        height: "r3 = icon ? (uint32_t)icon->h : 0;",
    }

OWNER_INSTRUCTIONS[0x4b7d0][0x4b80a] = "if (!icon) goto L_4b81c;"


def draw_surface(surface):
    return f"if ({surface}) r0 = (uint32_t)swd_surface_draw_at({surface}, (int32_t)r1, (int32_t)r2);"


for function, load, offset, draw in (
    (0x4c9ac, 0x4c9fc, 0x1ac, 0x4ca06), (0x4c9ac, 0x4ca0e, 0x1b8, 0x4ca18),
    (0x4c9ac, 0x4ca20, 0x1b0, 0x4ca2a), (0x4c9ac, 0x4ca3c, 0x1b4, 0x4ca46),
    (0x4c9ac, 0x4ca4e, 0x1bc, 0x4ca58), (0x4ca5c, 0x4ca68, 0x1e4, 0x4ca70),
    (0x4ca80, 0x4ca88, 0x1e4, 0x4ca8c), (0x4ca90, 0x4ca9c, 0x1e8, 0x4caa4),
    (0x4cab4, 0x4cabc, 0x1e8, 0x4cac0), (0x4cac4, 0x4cad4, 0x21c, 0x4cadc),
    (0x4cac4, 0x4cae0, 0x220, 0x4cae8), (0x4caec, 0x4cafc, 0x224, 0x4cb04),
    (0x4caec, 0x4cb08, 0x228, 0x4cb10), (0x4cb14, 0x4cb24, 0x1ec, 0x4cb2c),
    (0x4cb14, 0x4cb30, 0x1f0, 0x4cb38), (0x4cb3c, 0x4cb4c, 0x20c, 0x4cb54),
    (0x4cb3c, 0x4cb58, 0x210, 0x4cb60), (0x4cb64, 0x4cb74, 0x214, 0x4cb7c),
    (0x4cb64, 0x4cb80, 0x218, 0x4cb88), (0x4cb8c, 0x4cb9c, 0x238, 0x4cba4),
    (0x4cb8c, 0x4cba8, 0x23c, 0x4cbb0), (0x4cbb4, 0x4cbc4, 0x24c, 0x4cbcc),
    (0x4cbb4, 0x4cbd0, 0x250, 0x4cbd8), (0x4cbdc, 0x4cbec, 0x290, 0x4cbf4),
    (0x4cbdc, 0x4cbf8, 0x294, 0x4cc00), (0x4cc04, 0x4cc14, 0x2a4, 0x4cc1c),
    (0x4cc04, 0x4cc20, 0x2a8, 0x4cc28), (0x4cc2c, 0x4cc3c, 0x2b8, 0x4cc44),
    (0x4cc2c, 0x4cc48, 0x2bc, 0x4cc50), (0x4cc54, 0x4cc64, 0x2cc, 0x4cc6c),
    (0x4cc54, 0x4cc70, 0x2d0, 0x4cc78), (0x4cc7c, 0x4cc8c, 0x25c, 0x4cc94),
    (0x4cc7c, 0x4cc98, 0x260, 0x4cca0), (0x4cca4, 0x4ccb4, 0x26c, 0x4ccbc),
    (0x4cca4, 0x4ccc0, 0x270, 0x4ccc8), (0x4cccc, 0x4ccdc, 0x27c, 0x4cce4),
    (0x4cccc, 0x4cce8, 0x280, 0x4ccf0), (0xaf254, 0xaf2d6, 0x64, 0xaf2d8),
):
    icon = f"icon_{load:x}"
    code = draw_surface(icon)
    if draw in (0x4ca70, 0x4caa4, 0xaf2d8):
        code = f"r14 = B + {draw + 5:#x}u; {code}"
        OWNER_RESUME_POINTS[function] = (draw + 5,)
    else:
        code = f"{{ {code} EXIT(r14); }}"
    OWNER_INSTRUCTIONS.setdefault(function, {}).update({
        load: f"SDL_Surface* {icon} = swd_display_icon({icon_index(offset)}u);",
        draw: code,
    })

OWNER_INSTRUCTIONS[0x4c8b4] = {
    0x4c8e6: "SDL_Surface* icon = r3 < SWD_DISPLAY_ANIMATION_FRAMES ? swd_display_icon(r3) : NULL;",
    0x4c8f0: "",
    0x4c8f8: f"{{ {draw_surface('icon')} EXIT(r14); }}",
}

OWNER_INSTRUCTIONS[0x4d814] = {
    **{0x4d818 + 4 * i: f"r3 = swd_display_banner({i}u) != NULL;" for i in range(7)},
    0x4d84c: "r14 = B + 0x4d851u; swd_load_display_banner(r5, (const char*)swd_game_pointer(m, r1));",
    0x4d852: "",
}
OWNER_RESUME_POINTS[0x4d814] = (0x4d851,)

OWNER_INSTRUCTIONS[0x4ea34] = {
    0x4eb08: "banner = swd_display_banner(r2);",
    0x4eb0c: "if (banner) goto L_4eb74;",
    **{pc: "banner = swd_display_banner(r3);"
       for pc in (0x4eb16, 0x4eb24, 0x4eb32, 0x4eb40, 0x4eb4e, 0x4eb6a)},
    0x4eb5c: "banner = swd_display_banner(r2);",
    **{pc: "if (banner) goto L_4eb74;"
       for pc in (0x4eb1a, 0x4eb28, 0x4eb36, 0x4eb44, 0x4eb52, 0x4eb60)},
    0x4eb6e: "",
    0x4eb70: "if (!banner) { RC_TICK(); goto L_4ea54; }",
    0x4eb80: f"{{ {draw_surface('banner')} EXIT(r14); }}",
}

OWNER_INSTRUCTIONS[0xb9c64] = {
    0xb9c80: "SDL_Surface* title = swd_title_image(0);",
    0xb9c82: f"r14 = B + 0xb9c87u; {draw_surface('title')}",
    0xb9cca: "SDL_Surface* plaque = swd_title_image(1);",
    0xb9cd4: f"r14 = B + 0xb9cd9u; {draw_surface('plaque')}",
    0xb9c6e: "", 0xb9c78: "", 0xb9c7a: "",
}
OWNER_RESUME_POINTS[0xb9c64] = (0xb9c87, 0xb9cd9)

OWNER_INSTRUCTIONS[0xb9cf4] = {
    0xb9d28: "r14 = B + 0xb9d2du; swd_load_title_image(0, (const char*)swd_game_pointer(m, r1));",
    0xb9d40: "r14 = B + 0xb9d45u; swd_load_title_image(1, (const char*)swd_game_pointer(m, r1));",
    0xb9d2c: "", 0xb9d30: "", 0xb9d34: "", 0xb9d46: "",
}
OWNER_RESUME_POINTS[0xb9cf4] = (0xb9d2d, 0xb9d45)

OWNER_INSTRUCTIONS[0xb9e40] = {
    0xb9e44: "", 0xb9e4c: "", 0xb9e4e: "", 0xb9e52: "",
    0xb9e54: "r14 = B + 0xb9e59u; swd_clear_title_images(); r0 = 0;",
}
OWNER_RESUME_POINTS[0xb9e40] = (0xb9e59,)

# Destroying the native display target already frees its icons.
OWNER_RESUME_POINTS[0x4b548] = (0x4b5cf, 0x4b5d7, *range(0x4b5dd, 0x4b6be, 8), 0x4b6d3)
OWNER_INSTRUCTIONS[0x4b548] = {
    0x4b6c2: "if (fn) goto L_4b6d8;",
    0x4b6dc: "goto L_4b6d6;",
}


def port_surface_owner_source(source, address):
    if changes := OWNER_INSTRUCTIONS.get(address):
        source = replace_instructions(source, changes)
    if address == 0x4ea34:
        source = source.replace("  RC_SYNC_IN();\n", "  RC_SYNC_IN();\n  SDL_Surface* banner = NULL;\n", 1)
    for resume in OWNER_RESUME_POINTS.get(address, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    if address == 0x4b548:
        first = source.index("L_4b5c6:")
        last = source.index("L_4b6bc:", first)
        source = source[:first] + source[last:]
        first = source.index("L_4b6c4:")
        last = source.index("  /*4b6d6*/", first)
        source = source[:first] + "L_4b6d6: RC_BLOCK(0x4b6d6u);\n" + source[last:]
    return source
