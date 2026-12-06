"""Find unused words in the pinned game's address table after C lowering."""

import re
import struct
from collections import Counter

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import HERE, SWD_GOT_BASE, SWD_GOT_END, SWD_GOT_START, write_changed


# The old exit registrations have been removed. The runner owns shutdown.
EXIT_DESTRUCTOR_POOLS = {
    0xdf4d0: (0x2afbc, 0x2afc0),
    0xdf4d4: (),
    0xdf4f0: (0x2b0c0, 0x2b468),
    0xdf830: (0x2b184,),
    0xdf860: (0x2b1bc,),
    0xdf868: (0x2b220,),
    0xdf870: (0x2b228,),
    0xdf878: (0x2b230,),
    0xdf880: (0x2b25c,),
    0xdf88c: (0x2b28c,),
    0xdf8a8: (0x2b2bc,),
    0xe0174: (0x2b45c,),
    0xe0220: (0x2b508,),
    0xe0224: (0x2b510,),
    0xe0c60: (0x2b7d4,),
}
EXIT_DESTRUCTOR_PC_BASES = {
    0x2afbc: 0x2af88, 0x2afc0: 0x2af9e,
    0x2b1bc: 0x2b1ac, 0x2b25c: 0x2b24c, 0x2b28c: 0x2b27c, 0x2b2bc: 0x2b2ac,
}
FUNCTION_POOLS = {
    **EXIT_DESTRUCTOR_POOLS,
    0xdf5f4: (0x32958,),
    0xdf5fc: (0x32960,),
    0xdf600: (0x32964,),
    0xdf604: (0x32968,),
    0xdf608: (0x3296c,),
    0xdf60c: (0x32970,),
    0xe0570: (0xa02e0, 0xa243c),  # equipMouse
    0xe08c0: (0xae690,),           # BotlDestruct
}
PIXEL_OBJECT_POOLS = {
    0xdf588: (0x328d4,),
    0xdf5f8: (0x3295c,),
}
PIXEL_STATIC_ALIASES = {0xdf5f4: 0xe1a5c, 0xdf5fc: 0xe1a58}
MOD_PATH_SLOT = 0xe0c54
MOD_PATH_POOL = 0xd0050
CURSOR_BINDINGS = {0xdf474: "cursor_x", 0xdf478: "cursor_y"}
BACK_PRESSED_SLOT = 0xdf488
BACK_PRESSED_POOL = 0x52f28
APK_EXIT_STREAM_SLOT = 0xe0c68
LZO_COPYRIGHT_SLOT = 0xdf49c
LZO_COPYRIGHT_POOL = 0x2ca10
IAP_TIMER_SLOT = 0xdf954
FPS_TIMER_SLOT = 0xdf958
GHOST_TIMER_SLOT = 0xe0c74
GHOST_TIMER_BINDING = "swd_ghost_timer_ticks"
FONT_GOT_BINDINGS = {
    0xdf818: ("DEF_GAME_FONT_CT", 0xe1a44, "swd_traditional_font_name"),
    0xdf820: ("DEF_GAME_FONT", 0xe1a48, "swd_default_font_name"),
}
FONT_TEXT_SLOT = 0xdf824
FONT_TEXT_BINDING = "swd_font_text_buffer"
FONT_RECEIVERS = {
    0xdf82c: ("bigFont", "swd_large_font", 0x70),
    0xdf834: ("cgFont", "swd_interface_font", 0x70),
    0xdf838: ("mFont", "swd_menu_font", 0x70),
    0xdf83c: ("nFont", "swd_normal_font", 0x70),
}
AUDIO_RECEIVERS = {
    0xdf484: ("MUSIC", "swd_music_manager", 0x4f4),
    0xdf7fc: ("SFX", "swd_sound_effects", 0x6ec),
}
DRAWING_DEVICE_SLOT = 0xdf510
DRAWING_DEVICE_BINDING = "swd_drawing_device"
INPUT_DEVICE_SLOT = 0xdf888
INPUT_DEVICE_BINDING = "swd_input_device"
RETIRED_MEDIA_OBJECTS = {
    0xdf84c: ("PrimaryPitch", 4, 0x49c20, "unused video pitch output"),
    0xdf864: ("Miles6", 1, 0x2b218, "unused Miles driver receiver"),
    0xdf86c: ("MIDI", 1, 0x2b224, "unused MIDI receiver"),
    0xdf874: ("STREAM", 1, 0x2b22c, "empty stream update"),
}
# GetCursorPos and SetCursorPos used PC-relative pairs to load each word.
CURSOR_POOLS = {0x2bb28: 0x2bb18, 0x2bb2c: 0x2bb1c, 0x2bb44: 0x2bb38, 0x2bb48: 0x2bb3c}


def retired_lzo_copyright_regions(module, got):
    record = got[LZO_COPYRIGHT_SLOT]
    if (record.symbol != "__lzo_copyright" or record.size != 5
            or read_word(module.initial, record.target, record.size) != int.from_bytes(b"1.04\0", "little")
            or read_word(module.initial, LZO_COPYRIGHT_POOL, 4) != LZO_COPYRIGHT_SLOT - 0x2ca0e):
        raise ValueError("Unexpected LZO metadata storage")
    return {(LZO_COPYRIGHT_SLOT, 4), (LZO_COPYRIGHT_POOL, 4), (record.target, record.size)}


def retired_iap_timer_regions(module, got):
    record = got[IAP_TIMER_SLOT]
    if (record.symbol != "iapchk_timer" or record.size != 4
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x52f10, 4) != (IAP_TIMER_SLOT - SWD_GOT_BASE) & MASK):
        raise ValueError("Unexpected purchase timer storage")
    return {(IAP_TIMER_SLOT, 4), (record.target, record.size), (0x52f10, 4)}


def port_unused_fps_timer(lifted, module, got):
    record = got[FPS_TIMER_SLOT]
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if (record.symbol != "fpsTimer" or record.size != 12 or aliases != {record.offset}
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x52f14, 4) != (record.offset - SWD_GOT_BASE) & MASK):
        raise ValueError("Unexpected FPS timer storage")

    # The main loop started this timer and read it once before dispatching
    # events. SDL event polling overwrites the elapsed time before any use.
    # The separate timer that controls game updates remains in use.
    path = lifted / "swd_funcs_007.c"
    source = path.read_text(encoding="utf-8")
    edits = dict.fromkeys((0x529b0, 0x529b8, 0x529ba, 0x529bc, 0x529be, 0x529cc, 0x529ce), "")
    for pc, target in ((0x529be, "4b4b8"), (0x529ce, "4b51c")):
        if re.search(rf"^  /\*{pc:x}\*/ .*CALL\(swd_f_000{target},", source, re.M) is None:
            raise ValueError(f"Changed FPS timer call at {pc:#x}")
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), (0x52f14, 4)}


def port_ghost_timer(lifted, module, got):
    record = got[GHOST_TIMER_SLOT]
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if (record.symbol != "ghost_timer_second" or record.size != 4 or aliases != {record.offset}
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0xd19a4, 4) != (record.offset - SWD_GOT_BASE) & MASK):
        raise ValueError("Unexpected ghost timer storage")
    path = lifted / "swd_funcs_031.c"
    source = path.read_text(encoding="utf-8")
    edits = {
        0xd15b2: "",
        0xd15b4: "",
        0xd15b6: "r1 = swd_ghost_timer_ticks;",
        0xd15c0: "if ((fn != fv)) { swd_ghost_timer_ticks = r1; }",
        0xd15c8: "swd_ghost_timer_ticks = r3;",
    }
    updated = replace_instructions(source, edits)
    marker = "/* _Z9ShellLoopP9SDL_Event */"
    updated = updated.replace(marker, f"static uint32_t {GHOST_TIMER_BINDING};\n\n{marker}", 1)
    write_changed(path, updated.encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), (0xd19a4, 4)}


def port_font_name_slots(lifted, module, got):
    regions = set()
    for slot, (symbol, target, _) in FONT_GOT_BINDINGS.items():
        record = got[slot]
        if (record.symbol, record.target, record.size) != (symbol, target, 4):
            raise ValueError(f"Unexpected font name storage for {symbol}")
        aliases = {a for a in module.initial if read_word(module.initial, a, 4) == module.base + target}
        if aliases != {slot}:
            raise ValueError(f"Unexpected static references to {symbol}")
        regions.add((slot, 4))
    # The font setup routines already read the native font name. Remove the
    # address calculation that the original load left in their scratch registers.
    literals = {
        0x48674: (0xdf818 - SWD_GOT_BASE) & MASK,
        0x487b0: 0xdf820 - 0x48786,
        0xb9970: (0xdf820 - SWD_GOT_BASE) & MASK,
        0xcd5bc: 0xdf820 - 0xcd584,
        0xd19d8: (0xdf820 - SWD_GOT_BASE) & MASK,
    }
    for address, value in literals.items():
        if read_word(module.initial, address, 4) != value:
            raise ValueError(f"Unexpected font name displacement at {address:#x}")
        regions.add((address, 4))
    edits = {
        "swd_funcs_005.c": {
            0x48604: ("/* =48674 */ r3 = 0xffffeb40u;", ""),
            0x48608: ("r3 = (B + 0xe1a44u) /* DEF_GAME_FONT_CT */;", ""),
            0x4860a: ("r1 = (B + 0xd93b0u);", "r1 = swd_game_offset(swd_traditional_font_name);"),
            0x4877c: ("/* =487b0 */ r3 = 0x9709au;", ""),
            0x48782: ("r3 = r3 + (B + 0x48786u);", ""),
            0x48784: ("r3 = (B + 0xe1a48u) /* DEF_GAME_FONT */;", ""),
        },
        "swd_funcs_026.c": {
            0xb9778: ("/* =b9970 */ r5 = 0xffffeb48u;", ""),
            0xb97c0: ("r5 = (B + 0xe1a48u) /* DEF_GAME_FONT */;", ""),
        },
        "swd_funcs_030.c": {
            0xcd57a: ("/* =cd5bc */ r3 = 0x1229cu;", ""),
            0xcd580: ("r3 = r3 + (B + 0xcd584u);", ""),
            0xcd582: ("r3 = (B + 0xe1a48u) /* DEF_GAME_FONT */;", ""),
        },
        "swd_funcs_031.c": {
            0xd16fa: ("/* =d19d8 */ r3 = 0xffffeb48u;", ""),
            0xd1706: ("r6 = (B + 0xe1a48u) /* DEF_GAME_FONT */;", ""),
            0xd1826: ("/* =d19d8 */ r3 = 0xffffeb48u;", ""),
            0xd1832: ("r6 = (B + 0xe1a48u) /* DEF_GAME_FONT */;", ""),
        },
    }
    for shard, changes in edits.items():
        path = lifted / shard
        source = path.read_text(encoding="utf-8")
        for pc, (expected, _) in changes.items():
            if f"  /*{pc:x}*/ {expected}\n" not in source:
                raise ValueError(f"Changed font name instruction at {pc:#x}")
        updated = replace_instructions(source, {pc: after for pc, (_, after) in changes.items()})
        write_changed(path, updated.encode("utf-8"))
    return regions


def port_font_text_buffer(lifted, module, got):
    record = got[FONT_TEXT_SLOT]
    if ((record.symbol, record.size) != ("TxtBuf", 4096)
            or read_word(module.initial, record.target, record.size)
            or read_word(module.initial, 0x492fc, 4) != record.offset - 0x492b0):
        raise ValueError("Unexpected font text buffer")
    aliases = {offset for offset in module.initial
               if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
    if aliases != {FONT_TEXT_SLOT}:
        raise ValueError("Unexpected static references to the font text buffer")
    path = lifted / "swd_funcs_005.c"
    source = path.read_text(encoding="utf-8")
    edits = dict.fromkeys((0x492a2, 0x492ac, 0x492ae), "")
    edits[0x492a8] = "r2 = SWD_FONT_TEXT_BUFFER_CAPACITY;"
    edits.update(dict.fromkeys((0x492b0, 0x492c6, 0x492dc, 0x492ec),
                                "r1 = swd_game_offset(swd_font_text_buffer);"))
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), (0x492fc, 4)}


FONT_RECEIVER_LOADS = {
    0x5b554: (0xdf838, "r0", "(r11 + r3)"),
    0xa703e: (0xdf834, "r10", "(r12 + r2)"),
    0xacca2: (0xdf834, "r2", "(r10 + r2)"),
    0xaf3e4: (0xdf834, "r2", "(r4 + r2)"),
    0xb8f68: (0xdf834, "r0", "(r6 + r0)"),
    0xb8fde: (0xdf834, "r8", "(r6 + r0)"),
    0xc441e: (0xdf838, "r5", "(r6 + r2)"),
}
FONT_RECEIVER_PC_LOADS = {
    0x7755a: (0x77566, 0x775e0, 0x7756a, 0xdf838),
    0x77656: (0x77662, 0x776f0, 0x77666, 0xdf838),
    0x98eb6: (0x98ec2, 0x98fdc, 0x98ec6, 0xdf838),
    0x9f72c: (0x9f73c, 0x9f750, 0x9f740, 0xdf838),
    0xb3a3e: (0xb3a4e, 0xb3a88, 0xb3a52, 0xdf83c),
    0xb7ad6: (0xb7aea, 0xb7b68, 0xb7aee, 0xdf838),
    0xc36f8: (0xc3700, 0xc372c, 0xc3704, 0xdf83c),
    0xc3736: (0xc373e, 0xc37a8, 0xc3742, 0xdf834),
    0xc37d0: (0xc37e4, 0xc39b0, 0xc37e8, 0xdf834),
    0xc76b0: (0xc76b6, 0xc7760, 0xc76ba, 0xdf83c),
    0xcef38: (0xcef42, 0xcefdc, 0xcef46, 0xdf834),
    0xcf338: (0xcf36a, 0xcf3ac, 0xcf36e, 0xdf834),
    0xcf3dc: (0xcf40e, 0xcf450, 0xcf412, 0xdf834),
    0xcf47a: (0xcf4a2, 0xcf4e4, 0xcf4a6, 0xdf834),
}
AUDIO_RECEIVER_LOADS = {
    0x697fc: (0xdf484, "r6", "(r10 + r6)"),
}
AUDIO_RECEIVER_PC_LOADS = {
    0x45c4e: (0x45c56, 0x45c74, 0x45c5a, 0xdf7fc),
    0x45c8c: (0x45c8e, 0x45c98, 0x45c92, 0xdf7fc),
    0x45d38: (0x45d42, 0x45dc8, 0x45d46, 0xdf7fc),
    0xcb7f0: (0xcb7f4, 0xcb814, 0xcb7f8, 0xdf484),
    0xcb806: (0xcb808, 0xcb81c, 0xcb80c, 0xdf7fc),
}


def port_native_receivers(lifted, module, got, bindings, indirect, pc_relative, header):
    regions = set()
    targets = {}
    for slot, (symbol, binding, size) in bindings.items():
        record = got[slot]
        aliases = {offset for offset in module.initial
                   if record.target <= read_word(module.initial, offset, 4) - module.base < record.target + record.size}
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, record.size)):
            raise ValueError(f"Unexpected receiver {symbol}")
        targets[record.target] = binding
        regions.update(((slot, 4), (record.target, record.size)))

    by_pc = re.compile(r"^  /\*([0-9a-f]+)\*/ (.*)$", re.M)
    literal = re.compile(r"/\* =([0-9a-f]+) \*/ (r\d+) = (0x[0-9a-f]+)u;")
    folded = re.compile(r"(r\d+) = \(B \+ (0x[0-9a-f]+)u\)\s*;")
    displacements = {(slot - SWD_GOT_BASE) & MASK for slot in bindings}
    pending = indirect.copy()
    pending_pc = pc_relative.copy()
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        edits = {}
        for match in by_pc.finditer(source):
            pc, statement = int(match[1], 16), match[2]
            if pc in pending:
                slot, dest, operand = pending.pop(pc)
                if statement != f"{dest} = LD32({operand});":
                    raise ValueError(f"Changed receiver load at {pc:#x}")
                edits[pc] = f"{dest} = swd_game_offset({bindings[slot][1]});"
            elif load := literal.fullmatch(statement):
                pool, reg, value = int(load[1], 16), load[2], int(load[3], 16)
                if pc in pending_pc:
                    add, expected_pool, base, slot = pending_pc.pop(pc)
                    if (pool != expected_pool or value != slot - base
                            or f"  /*{add:x}*/ {reg} = {reg} + (B + {base:#x}u);\n" not in source):
                        raise ValueError(f"Changed PC-relative receiver at {pc:#x}")
                    edits[add] = ""
                elif value not in displacements:
                    continue
                if read_word(module.initial, pool, 4) != value:
                    raise ValueError(f"Changed receiver displacement at {pool:#x}")
                edits[pc] = ""
                regions.add((pool, 4))
            elif load := folded.fullmatch(COMMENT.sub("", statement)):
                if binding := targets.get(int(load[2], 16)):
                    edits[pc] = f"{load[1]} = swd_game_offset({binding});"
        if edits:
            source = replace_instructions(source, edits)
            for required_header in ("swd_runtime.h", header):
                include = f'#include "{required_header}"\n'
                if include not in source:
                    source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
            write_changed(path, source.encode("utf-8"))

    if pending or pending_pc:
        raise ValueError("Missing indirect receiver loads")
    return regions


def port_font_receivers(lifted, module, got):
    return port_native_receivers(lifted, module, got, FONT_RECEIVERS, FONT_RECEIVER_LOADS,
                                 FONT_RECEIVER_PC_LOADS, "swd_game_objects.h")


def port_audio_managers(lifted, module, got):
    regions = port_native_receivers(lifted, module, got, AUDIO_RECEIVERS, AUDIO_RECEIVER_LOADS,
                                    AUDIO_RECEIVER_PC_LOADS, "swd_media.h")
    path = lifted / "swd_funcs_005.c"
    source = path.read_text(encoding="utf-8")
    edits = {
        0x4a138: "r3 = ((SwdMusicManager*)(m + r4))->last_poll_tick;",
        0x4a14a: "((SwdMusicManager*)(m + r4))->last_poll_tick = r0;",
    }
    source = replace_instructions(source, edits)
    fields = {
        ("sound_bank", "6a8"): "samples",
        ("sound_list", "6c8"): "playing",
        ("sound_list", "6e8"): "available",
    }
    for (getter, offset), field in fields.items():
        address = rf"m \+ (r\d+) \+ 0x{offset}u"
        source = re.sub(rf"swd_{getter}\({address}\)", rf"((SwdSoundEffects*)(m + \1))->{field}", source)
        source = re.sub(rf"swd_store_{getter}\({address}, (\(SwdSound\w+\*\)swd_game_pointer\(m, r\d+\))\)",
                        rf"((SwdSoundEffects*)(m + \1))->{field} = \2", source)
    write_changed(path, source.encode("utf-8"))
    return regions


def port_drawing_device(lifted, module, got):
    bindings = {DRAWING_DEVICE_SLOT: ("DDRAW", DRAWING_DEVICE_BINDING, 0x6c)}
    indirect = {
        0x5b46e: (DRAWING_DEVICE_SLOT, "r6", "(r11 + r1)"),
        0xb8d98: (DRAWING_DEVICE_SLOT, "r0", "(r6 + r3)"),
        0xc9e4a: (DRAWING_DEVICE_SLOT, "r0", "(r11 + r3)"),
    }
    pc_relative = {
        0x9b2aa: (0x9b2b4, 0x9b2e8, 0x9b2b8, DRAWING_DEVICE_SLOT),
        0xcf386: (0xcf38c, 0xcf3b0, 0xcf390, DRAWING_DEVICE_SLOT),
        0xcf42a: (0xcf430, 0xcf454, 0xcf434, DRAWING_DEVICE_SLOT),
        0xcf4be: (0xcf4c4, 0xcf4e8, 0xcf4c8, DRAWING_DEVICE_SLOT),
    }
    regions = port_native_receivers(lifted, module, got, bindings, indirect, pc_relative, "swd_surface.h")

    edits = {
        0x30a26: "",
        0x30a38: "{ SwdDrawingDevice* device = (SwdDrawingDevice*)(m + r4); "
                 "device->screen_bounds[0] = r0; device->screen_bounds[1] = r1; "
                 "device->screen_bounds[2] = r2; device->screen_bounds[3] = r3; }",
        0x30a3e: "r1 = ((SwdDrawingDevice*)(m + r4))->screen_bounds[2];",
        0x30a46: "r0 = ((SwdDrawingDevice*)(m + r4))->screen_bounds[3];",
        0x30a52: "((SwdDrawingDevice*)(m + r4))->screen_bounds[2] = r3;",
        0x30a54: "((SwdDrawingDevice*)(m + r4))->screen_bounds[3] = r2;",
        0x30a5a: "((SwdDrawingDevice*)(m + r4))->view_bottom = r2;",
        0x30a5c: "((SwdDrawingDevice*)(m + r4))->view_right = r3;",
        0x30a5e: "((SwdDrawingDevice*)(m + r4))->view_x = r12;",
        0x30a62: "((SwdDrawingDevice*)(m + r4))->view_y = r7;",
        0x30a82: "((SwdDrawingDevice*)(m + r0))->primary = NULL;",
        0x30a84: "((SwdDrawingDevice*)(m + r0))->back = NULL;",
        0x30a98: "((SwdDrawingDevice*)(m + r4))->primary = (SwdSurfaceOwner*)swd_game_pointer(m, r5);",
        0x30aa6: "((SwdDrawingDevice*)(m + r4))->back = (SwdSurfaceOwner*)swd_game_pointer(m, r5);",
        0x30ab8: "((SwdDrawingDevice*)(m + r4))->secondary = (SwdSurfaceOwner*)swd_game_pointer(m, r5);",
        **dict.fromkeys((0x30ac0, 0x30ac6, 0x30acc, 0x30ad2, 0x30ad6, 0x30ada), ""),
        0x30ac4: "((SwdDrawingDevice*)(m + r4))->primary->surface = swd_surface_back_buffer();",
        0x30aca: "((SwdDrawingDevice*)(m + r4))->back->surface = swd_surface_back_buffer();",
        0x30ad0: "((SwdDrawingDevice*)(m + r4))->back->legacy_flags = (uint8_t)r2;",
        0x30ad4: "((SwdDrawingDevice*)(m + r4))->secondary->surface = swd_surface_back_buffer();",
        0x30ad8: "((SwdDrawingDevice*)(m + r4))->secondary->legacy_flags = (uint8_t)r2;",
        0x30ae0: "{ SDL_Surface* surface = ((SwdDrawingDevice*)(m + r4))->primary->surface; "
                 "r1 = surface ? (uint32_t)surface->pitch : 0; }",
        0x30ae2: "((SwdDrawingDevice*)(m + r4))->primary_pitch = r1;",
        0x30ae6: "{ SDL_Surface* surface = ((SwdDrawingDevice*)(m + r4))->primary->surface; "
                 "r2 = surface ? (uint32_t)surface->h : 0; }",
        0x30ae8: "((SwdDrawingDevice*)(m + r4))->primary_height = r2;",
        0x30aec: "{ SDL_Surface* surface = ((SwdDrawingDevice*)(m + r4))->back->surface; "
                 "r2 = surface ? (uint32_t)surface->pitch : 0; }",
        0x30aee: "((SwdDrawingDevice*)(m + r4))->back_pitch = r2;",
        0x30af2: "{ SDL_Surface* surface = ((SwdDrawingDevice*)(m + r4))->back->surface; "
                 "r3 = surface ? (uint32_t)surface->h : 0; }",
        0x30af4: "((SwdDrawingDevice*)(m + r4))->back_height = r3;",
        0x30afc: "((SwdDrawingDevice*)(m + r0))->width = r2;",
        0x30afe: "((SwdDrawingDevice*)(m + r0))->height = r3;",
        0x30b04: "r3 = ((SwdDrawingDevice*)(m + r0))->secondary != NULL;",
        0x30b0a: "((SwdDrawingDevice*)(m + r0))->secondary = NULL;",
        0x30b0c: "r3 = ((SwdDrawingDevice*)(m + r0))->back != NULL;",
        0x30b12: "((SwdDrawingDevice*)(m + r0))->back = NULL;",
        0x30b14: "r3 = ((SwdDrawingDevice*)(m + r0))->primary != NULL;",
        0x30b1a: "((SwdDrawingDevice*)(m + r0))->primary = NULL;",
        0x30c6e: "r0 = swd_game_offset(((SwdDrawingDevice*)(m + r0))->primary);",
        0x30c72: "r0 = swd_game_offset(((SwdDrawingDevice*)(m + r0))->secondary);",
        0x30c76: "r0 = swd_game_offset(((SwdDrawingDevice*)(m + r0))->back);",
        0x30c7c: "r3 = ((SwdDrawingDevice*)(m + r0))->font_width;",
        0x30c80: "r3 = ((SwdDrawingDevice*)(m + r0))->font_height;",
        0x30c8a: "r3 = ((SwdDrawingDevice*)(m + r0))->primary_pitch;",
        0x30c90: "r3 = ((SwdDrawingDevice*)(m + r0))->primary_height;",
        0x30c98: "r3 = ((SwdDrawingDevice*)(m + r0))->back_pitch;",
        0x30c9c: "r3 = ((SwdDrawingDevice*)(m + r0))->back_height;",
    }
    path = lifted / "swd_funcs_001.c"
    write_changed(path, replace_instructions(path.read_text(encoding="utf-8"), edits).encode("utf-8"))
    for shard, pc, addr, value in ((9, 0x5b474, 0x5b46e, "r3"), (26, 0xb97be, 0xb97ba, "r2")):
        path = lifted / f"swd_funcs_{shard:03}.c"
        edits = {addr: "", pc: f"swd_drawing_device->color_key = {value};"}
        write_changed(path, replace_instructions(path.read_text(encoding="utf-8"), edits).encode("utf-8"))
    return regions


def port_input_device(lifted, module, got):
    bindings = {INPUT_DEVICE_SLOT: ("DINPUT", INPUT_DEVICE_BINDING, 0x3ac)}
    indirect = {
        0x9f68c: (INPUT_DEVICE_SLOT, "r3", "(r5 + r3)"),
        0x9f6b6: (INPUT_DEVICE_SLOT, "r3", "(r5 + r3)"),
        0xb5694: (INPUT_DEVICE_SLOT, "r0", "(r10 + r3)"),
        0xc4286: (INPUT_DEVICE_SLOT, "r3", "(r12 + r3)"),
    }
    # These loads use the local instruction address to reach the old slot.
    pc_relative = {pc: (add, pool, base, INPUT_DEVICE_SLOT) for pc, add, pool, base in (
        (0x4afe8, 0x4afea, 0x4b008, 0x4afee), (0x4b7e4, 0x4b7e6, 0x4b860, 0x4b7ea),
        (0x4b87c, 0x4b87e, 0x4b8dc, 0x4b882), (0x4b8f4, 0x4b8f6, 0x4b954, 0x4b8fa),
        (0x4b96c, 0x4b96e, 0x4b9cc, 0x4b972), (0x4b9e6, 0x4b9e8, 0x4ba50, 0x4b9ec),
        (0x4ba68, 0x4ba6a, 0x4bac8, 0x4ba6e), (0x4bae0, 0x4bae2, 0x4bb40, 0x4bae6),
        (0x4bb58, 0x4bb5a, 0x4bbb8, 0x4bb5e), (0x4bbd0, 0x4bbd2, 0x4bc30, 0x4bbd6),
        (0x4bc48, 0x4bc4a, 0x4bca8, 0x4bc4e), (0x4bcc0, 0x4bcc2, 0x4bd20, 0x4bcc6),
        (0x4bd38, 0x4bd3a, 0x4bd98, 0x4bd3e), (0x4bdaa, 0x4bdac, 0x4bdfc, 0x4bdb0),
        (0x4be0e, 0x4be10, 0x4be60, 0x4be14), (0x4be72, 0x4be74, 0x4bec4, 0x4be78),
        (0x4d4e8, 0x4d4ea, 0x4d560, 0x4d4ee), (0x4d578, 0x4d57a, 0x4d5b0, 0x4d57e),
        (0x9edc0, 0x9edc4, 0x9ee80, 0x9edc8),
    )}
    regions = port_native_receivers(lifted, module, got, bindings, indirect, pc_relative, "swd_input.h")

    path = lifted / "swd_funcs_006.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("/* _ZN8SDLINPUT15UpdateKeyStatus")
    end = source.index("void swd_f_0004b388")
    section = source[start:end]
    fields = {
        "388": "pointer_x", "38c": "pointer_y", "390": "key_event",
        "394": "pointer_buttons[0]", "395": "pointer_buttons[1]", "396": "pointer_buttons[2]",
        "398": "wheel_x", "39c": "wheel_y", "3a8": "enabled",
    }
    for field_offset, field in fields.items():
        address = rf"\((r\d+) \+ 0x{field_offset}u\)"
        receiver = rf"((SwdInputDevice*)(m + \1))->{field}"
        section = re.sub(rf"\bLD(?:8|32)\({address}\)", rf"(uint32_t){receiver}", section)
        section = re.sub(rf"\bLDS8\({address}\)", rf"(uint32_t)(int32_t){receiver}", section)
        section = re.sub(rf"\bST(?:8|32)\({address}, (r\d+)\)", rf"{receiver} = \2", section)
    section = replace_instructions(section, {
        0x4aed0: "((SwdInputDevice*)(m + r8))->swipe_y = 0.0f;",
        0x4aed4: "((SwdInputDevice*)(m + r8))->swipe_x = 0.0f;",
        0x4aef2: "((SwdInputDevice*)(m + r8))->swipe_y = FS(15);",
        0x4af1c: "((SwdInputDevice*)(m + r8))->swipe_x = FS(15);",
        0x4af76: "((SwdInputDevice*)(m + r8))->swipe_y = 0.0f;",
        0x4af7a: "((SwdInputDevice*)(m + r8))->swipe_x = 0.0f;",
        0x4afee: "r3 = ((SwdInputDevice*)(m + r3))->wheel_tick;",
        0x4b112: "((SwdInputDevice*)(m + r4))->wheel_tick = r3;",
    })
    write_changed(path, (source[:start] + section + source[end:]).encode("utf-8"))
    return regions


def port_unused_media_objects(lifted, module, got):
    regions = set()
    for slot, (symbol, size, pool, _) in RETIRED_MEDIA_OBJECTS.items():
        record = got[slot]
        pointer = module.base + record.target
        aliases = {address for address in module.initial if read_word(module.initial, address, 4) == pointer}
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, size)
                or read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & MASK):
            raise ValueError(f"Unexpected storage for {symbol}")
        regions.update(((slot, 4), (record.target, size), (pool, 4)))

    stream = got[0xdf874].target
    stream_pool = 0xcb818
    if read_word(module.initial, stream_pool, 4) != 0xdf874 - 0xcb802:
        raise ValueError("Changed PC-relative stream receiver")
    regions.add((stream_pool, 4))
    edits = {
        "swd_funcs_005.c": {
            # GetPitch writes the primary pitch through r1. r2 is null,
            # and the game never reads the primary pitch output.
            0x49be4: "/* =49c20 */ r4 = 0xffffeb74u;",
            0x49bec: "/* =49c28 */ r0 = 0xffffe838u;",
            0x49bfc: "r0 = (B + 0x10810cu) /* DDRAW */;",
            0x49c00: f"r1 = (B + {got[0xdf84c].target:#x}u) /* PrimaryPitch */;",
            0x49c04: "r14 = B + 0x49c09u; CALL(swd_f_00030c88, B + 0x30c89u, B + 0x49c09u);",
        },
        "swd_funcs_029.c": {
            # cStreamMgr::Update immediately returns. The music and SFX
            # calls on either side continue to perform their updates.
            0xcb7fc: "/* =cb818 */ r0 = 0x14072u;",
            0xcb7fe: "r0 = r0 + (B + 0xcb802u);",
            0xcb800: f"r0 = (B + {stream:#x}u) /* STREAM */;",
            0xcb802: "r14 = B + 0xcb807u; CALL(swd_f_0004a198, B + 0x4a199u, B + 0xcb807u);",
        },
    }
    regions.add((0x49c28, 4))
    for shard, expected in edits.items():
        path = lifted / shard
        source = path.read_text(encoding="utf-8")
        for pc, statement in expected.items():
            if f"  /*{pc:x}*/ {statement}\n" not in source:
                raise ValueError(f"Changed media instruction at {pc:#x}")
        write_changed(path, replace_instructions(source, dict.fromkeys(expected, "")).encode("utf-8"))
    return regions


def port_mod_path_prefix(module, lifted, target):
    # GetModPath initializes the destination to empty before the first
    # AppendPath call. That call reads the masked first byte of GetGAMESAVEPath
    # as an empty string. The following AppendPath sets r0/r1 and its own flags.
    if read_word(module.initial, target, 1):
        raise ValueError("The source build's mod path prefix is no longer empty")
    expected = {
        0xcffe2: "/* =d0050 */ r1 = 0x10c6cu;",
        0xcffe4: "r1 = r1 + (B + 0xcffe8u);",
        0xcffe6: f"r1 = (B + {target:#x}u);",
        0xcffe8: "r14 = B + 0xcffedu; CALL(swd_f_000cff08, B + 0xcff09u, B + 0xcffedu);",
    }
    path = lifted / "swd_funcs_030.c"
    source = path.read_text(encoding="utf-8")
    for pc, statement in expected.items():
        if f"  /*{pc:x}*/ {statement}\n" not in source:
            raise ValueError(f"Changed mod path prefix instruction at {pc:#x}")
    edits = dict.fromkeys(expected, "")
    edits[0xcffe8] = "// The source build starts with an empty mod path prefix."
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))


def retired_callback_regions(module, lifted, got):
    pools = {**FUNCTION_POOLS, **PIXEL_OBJECT_POOLS, MOD_PATH_SLOT: (MOD_PATH_POOL,)}
    image = bytes(module.initial.get(offset, 0) for offset in range(module.size))
    pool_labels = Counter(int(value, 16) for path in lifted.glob("swd_funcs_*.c")
                          for value in re.findall(r"/\* =([0-9a-f]+) \*/", path.read_text(encoding="utf-8")))
    regions = set()
    for slot, literals in pools.items():
        pointer = struct.pack("<I", module.base + got[slot].target)
        expected = {slot}
        if alias := PIXEL_STATIC_ALIASES.get(slot):
            expected.add(alias)
        addresses = {ref.start() for ref in re.finditer(b"(?=" + re.escape(pointer) + b")", image)}
        kind = "OBJECT" if slot in PIXEL_OBJECT_POOLS else "FUNCTION"
        if got[slot].kind != kind or addresses != expected:
            raise ValueError(f"Unexpected static references to GOT target {slot:#x}: {sorted(map(hex, addresses))}")
        for address in (slot, *literals):
            if struct.pack("<I", module.base + address) in image or pool_labels[address]:
                raise ValueError(f"Reference to retired function GOT storage at {address:#x}")
            regions.add((address, 4))
        for literal in literals:
            base = 0xcffe8 if slot == MOD_PATH_SLOT else EXIT_DESTRUCTOR_PC_BASES.get(literal, SWD_GOT_BASE)
            if read_word(module.initial, literal, 4) != (slot - base) & MASK:
                raise ValueError(f"Unexpected GOT displacement at {literal:#x}")
    return regions


def retired_cursor_regions(module, got):
    regions = set()
    for slot in CURSOR_BINDINGS:
        target = got[slot].target
        aliases = {addr for addr in module.initial if read_word(module.initial, addr, 4) == module.base + target}
        if got[slot].size != 4 or read_word(module.initial, target, 4) or aliases != {slot}:
            raise ValueError(f"Unexpected cursor storage at {target:#x}")
        regions.update(((target, 4), (slot, 4)))
    for pool, pc in CURSOR_POOLS.items():
        slot = read_word(module.initial, pool, 4) + pc
        if slot not in CURSOR_BINDINGS:
            raise ValueError(f"Unexpected cursor GOT load at {pool:#x}")
        regions.add((pool, 4))
    return regions


def retired_back_pressed_regions(module, got):
    # The runner handles Android Back in its SDL event loop. AC_BACK was
    # written only by the removed Java BackPressed callback.
    record = got[BACK_PRESSED_SLOT]
    if (record.symbol != "AC_BACK" or record.size != 1
            or read_word(module.initial, BACK_PRESSED_SLOT, 4) != module.base + record.target
            or read_word(module.initial, BACK_PRESSED_POOL, 4) != (BACK_PRESSED_SLOT - SWD_GOT_BASE) & MASK):
        raise ValueError("Unexpected legacy Android Back callback storage")
    return {(BACK_PRESSED_SLOT, 4), (BACK_PRESSED_POOL, 4), (record.target, record.size)}


def retired_apk_exit_stream_regions(lifted, module, got):
    record = got[APK_EXIT_STREAM_SLOT]
    address = module.base + record.target
    aliases = {offset for offset in module.initial if read_word(module.initial, offset, 4) == address}
    if (record.symbol != "apkxit" or record.size != 4
            or read_word(module.initial, record.target, record.size) or aliases != {APK_EXIT_STREAM_SLOT}):
        raise ValueError("Unexpected APK exit stream storage")
    references = re.compile(rf"\b0x0*(?:{APK_EXIT_STREAM_SLOT:x}|{record.target:x}|{address:x}|ffffff90)u\b")
    for path in (*lifted.glob("swd_funcs_*.c"), *HERE.glob("swd_*.cpp"), *HERE.glob("swd_*.h")):
        for line in COMMENT.sub("", path.read_text(encoding="utf-8")).splitlines():
            if references.search(line) and not re.search(r"\(void\)ADDS\(r\d+, 0xffffff90u, 1\)", line):
                raise ValueError(f"Old APK exit stream reference in {path.name}")
    return {(APK_EXIT_STREAM_SLOT, 4), (record.target, record.size)}


LITERAL_LOAD = re.compile(
    r"^  /\*[0-9a-f]+\*/ /\* =[0-9a-f]+ \*/ (r(?:1[0-4]|[0-9])) = (0x[0-9a-f]+)u;$")
NUMBER = re.compile(r"\b(0x[0-9a-fA-F]+|[0-9]+)[uUlL]*\b")
CONTROL = re.compile(
    r"^(?:L_|\}|\{|if\s|switch\s|case\s)|"
    r"\b(?:CALLX?|EXIT|UNSUP|SVC|goto|return|RC_SYNC_OUT|RC_SYNC_IN)\b")
REGISTER = {f"r{i}": re.compile(rf"\br{i}\b") for i in range(15)}


def live_literals(path):
    lines = path.read_text(encoding="utf-8").splitlines()
    statements = [COMMENT.sub("", line).strip() for line in lines]
    for index, (line, statement) in enumerate(zip(lines, statements, strict=True)):
        load = LITERAL_LOAD.fullmatch(line)
        if load and SWD_GOT_START <= ((int(load[2], 16) + SWD_GOT_BASE) & MASK) < SWD_GOT_END:
            register = REGISTER[load[1]]
            # A straight-line overwrite before use makes the old immediate dead.
            for following in statements[index + 1:]:
                if CONTROL.search(following):
                    break
                if register.search(following):
                    if following.startswith(f"{load[1]} = ") and len(register.findall(following)) == 1:
                        statement = ""
                    break
        for literal in NUMBER.findall(statement):
            yield (int(literal, 16 if literal.startswith("0x") else 10) & MASK)


def unused_got_regions(module, lifted):
    # This PIC release addresses GOT words by a linked displacement from
    # DT_PLTGOT or a module-relative address. Check the retained C literals
    # and embedded words as well as absolute addresses. A pointer into the
    # table in initialized data would prevent pruning it by displacement.
    words = {read_word(module.initial, address - byte, 4)
             for address in module.initial for byte in range(4) if address >= byte}
    if any(value % 4 == 0 and module.base + SWD_GOT_START <= value < module.base + SWD_GOT_END
           for value in words):
        return set()
    sources = [*lifted.glob("swd_funcs_*.c"), *HERE.glob("swd_*.cpp"), *HERE.glob("swd_*.h")]
    literals = {value for path in sources for value in live_literals(path)}
    used = words | literals
    used |= {(-value) & MASK for value in used}
    return {
        (offset, 4) for offset in range(SWD_GOT_START, SWD_GOT_END, 4)
        if read_word(module.initial, offset, 4)
        and not any(value in used for value in
                    (offset, module.base + offset, (offset - SWD_GOT_BASE) & MASK))
    }
