"""Use named native buttons in the root dialog and battle menus."""

import re

from port_android import FUNCTION
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


TOGGLE_BUTTON_BINDINGS = {
    0xe01e4: ("AutoButton", "swd_battle_auto_button", 0x40,
              tuple((pc, SWD_GOT_BASE) for pc in (0x7258c, 0x737e0, 0x786e8))),
    0xe01e8: ("RetreatButton", "swd_battle_retreat_button", 0x40,
              tuple((pc, SWD_GOT_BASE) for pc in (0x7281c, 0x737d4, 0x786e4))),
}
ROOT_BUTTON_BINDINGS = {
    0xe0a48: ("button", "swd_root_new_game_button, swd_root_load_game_button", 0x80,
              ((0xb9e30, SWD_GOT_BASE), (0xba140, SWD_GOT_BASE))),
}

AUTO = "swd_battle_auto_button"
RETREAT = "swd_battle_retreat_button"
NEW_GAME = "swd_root_new_game_button"
LOAD_GAME = "swd_root_load_game_button"
UNUSED_MENU_BUTTONS_SLOT = 0xdfae4
UNUSED_MENU_BUTTONS_DESTRUCTOR = 0x57228


def block(pc):
    return f"L_{pc:x}: RC_BLOCK(0x{pc:x}u);\n"


def click(button, resume, guard=None):
    condition = f"swd_take_menu_button_click(&{button})"
    if guard is not None:
        condition = f"({guard} && {condition})"
    return (f"if (!{condition}) {{ r0 = 0; goto L_{resume:x}_handled; }}\n"
            "r0 = 0x2eu; r1 = swd_gSfxVol;\n"
            f"r14 = B + {resume | 1:#x}u; CALL(swd_f_00045c40, B + 0x45c41u, B + {resume | 1:#x}u);")


def render_label(resume):
    return ("r1 = r0; r0 = swd_game_offset(swd_large_font); r2 = 0x00ffffffu;\n"
            f"r14 = B + {resume | 1:#x}u; CALL(swd_f_000496d0, B + 0x496d1u, B + {resume | 1:#x}u);")


def install_images(source):
    start = source.index(block(0x7374a))
    stop = source.index(block(0x7378a), start)
    source = source[:start] + (
        block(0x7374a) +
        f'  swd_load_menu_button_images(&{RETREAT}, "BattleRetreat.png", "BattleRetreatClick.png", NULL);\n'
        f'  swd_load_menu_button_images(&{AUTO}, "BattleAuto.png", "BattleAutoClick.png", NULL);\n'
    ) + source[stop:]
    return remove_resume_cases(source, (0x7376a, 0x7378a))


def remove_resume_cases(source, resumes):
    for pc in resumes:
        source = source.replace(f"    case 0x{pc:x}u: goto L_{pc:x};\n", "", 1)
    return source


def remove_resume_entries(source, function, resumes):
    for pc in resumes:
        source = source.replace(f"  {{0x{pc | 1:08x}u, swd_f_{function:08x}, 0}},\n", "", 1)
    return source


def port_battle_toggle_buttons(lifted, module, got):
    regions = menu_array_regions(module, got, TOGGLE_BUTTON_BINDINGS)
    init_path = lifted / "swd_funcs_013.c"
    source = replace_instructions(init_path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x71a68, 0x71a6c, 0x72650, 0x72652), ""),
        0x71a70: click(AUTO, 0x71a74),
        0x71a74: "r0 = 1;\nL_71a74_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
        0x72658: click(RETREAT, 0x7265c),
        0x7265c: "r0 = 1;\nL_7265c_handled:\nr3 = LD32(sp + 0x8u);",
    })
    include = '#include "swd_decls.h"\n'
    source = source.replace(include, include + '#include "swd_menu_button.h"\n', 1)
    write_changed(init_path, install_images(source).encode("utf-8"))

    draw_path = lifted / "swd_funcs_014.c"
    source = replace_instructions(draw_path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x7840e, 0x78410, 0x78412, 0x78414, 0x78418, 0x78440,
                         0x78462, 0x78464, 0x78466, 0x78468, 0x7846a,
                         0x78688, 0x7868a, 0x7868c, 0x7868e, 0x78690), ""),
        0x78416: f"r6 = (uint32_t){RETREAT}.width;",
        0x7841a: f"r3 = (uint32_t){AUTO}.width;",
        0x7841c: f"r7 = (uint32_t){RETREAT}.height;",
        0x78432: f"swd_draw_menu_button(&{RETREAT}, (int32_t)r1, (int32_t)r2);",
        0x7843c: f"r3 = (uint32_t){AUTO}.width;",
        0x78446: f"swd_draw_menu_button(&{AUTO}, (int32_t)r1, (int32_t)r2);",
        0x7844a: f"r6 = {RETREAT}.label != NULL;",
        0x78452: f"r5 = {AUTO}.label != NULL;",
        0x7846c: render_label(0x78470),
        0x78470: f"swd_set_menu_button_label(&{AUTO}, r0, 14, 25);\n"
                 f"swd_draw_menu_button_label(&{AUTO});\n{{ RC_TICK(); goto L_780f6; }}",
        0x78692: render_label(0x78696),
        0x78696: f"swd_set_menu_button_label(&{RETREAT}, r0, 14, 25);\n"
                 f"swd_draw_menu_button_label(&{RETREAT});\n{{ RC_TICK(); goto L_78452; }}",
    })
    source = source.replace(include, include + '#include "swd_menu_button.h"\n', 1)
    source = remove_resume_cases(source, (0x78436, 0x7844a))
    write_changed(draw_path, source.encode("utf-8"))

    table_path = lifted / "swd_table.c"
    source = table_path.read_text(encoding="utf-8")
    source = remove_resume_entries(source, 0x780d4, (0x78436, 0x7844a))
    source = remove_resume_entries(source, 0x7354c, (0x7376a, 0x7378a))
    write_changed(table_path, source.encode("utf-8"))
    return regions


def root_button_images(button, resume):
    return (f'swd_load_menu_button_images(&{button}, "MainButton.png", "MainButtonClick.png", "MainButtonN.png");\n'
            f"if (!r0) goto L_{resume:x};\n" + render_label(resume))


def port_root_dialog_buttons(lifted, module, got):
    regions = menu_array_regions(module, got, ROOT_BUTTON_BINDINGS)
    start, stop = 0xb9c44, 0xb9c64
    if any(start <= read_word(module.initial, address, 4) - module.base < stop for address in module.initial):
        raise ValueError("Static reference to the root button destructor")
    path = lifted / "swd_funcs_026.c"
    source = FUNCTION.sub(lambda function: "" if int(function[2], 16) == start else function[0],
                          path.read_text(encoding="utf-8"))
    source = replace_instructions(source, {
        **dict.fromkeys((0xb9c76, 0xb9c86, 0xb9c88, 0xb9c90, 0xb9ca6,
                         0xb9d94, 0xb9d96, 0xb9d98, 0xb9da2, 0xb9dac, 0xb9dae, 0xb9db2,
                         0xb9db4, 0xb9db8, 0xb9dba, 0xb9dbc, 0xb9dbe, 0xb9dc0, 0xb9dc2,
                         0xb9dc4, 0xb9dc8, 0xb9dca, 0xb9dcc, 0xb9dce, 0xb9dde, 0xb9de0,
                         0xb9de2, 0xb9de4, 0xb9de6, 0xb9de8, 0xb9dea, 0xb9dec, 0xb9df0,
                         0xb9f3c, 0xb9f3e, 0xb9f40, 0xb9f42, 0xb9f50, 0xb9f52), ""),
        0xb9c8e: f"r7 = (uint32_t){NEW_GAME}.width;",
        0xb9c9e: f"swd_draw_menu_button(&{NEW_GAME}, (int32_t)r1, (int32_t)r2);",
        0xb9ca2: f"r2 = (uint32_t){NEW_GAME}.height;",
        0xb9cae: f"swd_draw_menu_button(&{LOAD_GAME}, (int32_t)r1, (int32_t)r2);",
        0xb9d9c: f"if ({NEW_GAME}.initialized) goto L_b9df4_done;",
        0xb9daa: root_button_images(NEW_GAME, 0xb9dd2),
        0xb9dd2: f"swd_set_menu_button_label(&{NEW_GAME}, r0, -1, -1);\nr0 = 0x670u;",
        0xb9dda: root_button_images(LOAD_GAME, 0xb9df4),
        0xb9df4: f"swd_set_menu_button_label(&{LOAD_GAME}, r0, -1, -1);\nL_b9df4_done:\nsp = sp + 0x1cu;",
        0xb9f44: click(NEW_GAME, 0xb9f48),
        0xb9f48: "r0 = 1;\nL_b9f48_handled:\nr8 = r0;",
        0xb9f56: click(LOAD_GAME, 0xb9f5a),
        0xb9f5a: "r0 = 1;\nL_b9f5a_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
    })
    source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_menu_button.h"\n', 1)
    source = remove_resume_cases(source, (0xb9ca2, 0xb9cb2))
    write_changed(path, source.encode("utf-8"))
    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:swd_f_000b9c44|0xb9c45u|0x19406cu|0xfffffd70u)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Old root button reference in {path.name}")
    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8").replace("void swd_f_000b9c44(rc_state *s);\n", "", 1)
    write_changed(decls, source.encode("utf-8"))
    table = lifted / "swd_table.c"
    source = re.sub(r"^  \{0x[0-9a-f]+u, swd_f_000b9c44, [^\n]+\n", "",
                    table.read_text(encoding="utf-8"), flags=re.M)
    write_changed(table, remove_resume_entries(source, 0xb9c64, (0xb9ca2, 0xb9cb2)).encode("utf-8"))
    return regions | {(start, stop - start)}


def retire_unused_main_menu_buttons(lifted, module, got):
    slot = UNUSED_MENU_BUTTONS_SLOT
    regions = menu_array_regions(module, got, {
        slot: ("mainMenuButtons", "", 0x140, ((0x2b478, SWD_GOT_BASE),)),
    })
    start = UNUSED_MENU_BUTTONS_DESTRUCTOR
    stop = 0x57248
    if any(start <= read_word(module.initial, address, 4) - module.base < stop for address in module.initial):
        raise ValueError("Static reference to the unused menu button destructor")
    shard = lifted / "swd_funcs_008.c"
    source = FUNCTION.sub(lambda function: "" if int(function[2], 16) == start else function[0],
                          shard.read_text(encoding="utf-8"))
    write_changed(shard, source.encode("utf-8"))
    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:swd_f_00057228|0x57229u|0x12bf28u|0xffffee0cu)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Live reference to the unused menu buttons in {path.name}")
    for name, pattern in (
        ("swd_decls.h", r"^void swd_f_00057228\(rc_state \*s\);\n"),
        ("swd_table.c", r"^  \{0x[0-9a-f]+u, swd_f_00057228, [^\n]+\n"),
    ):
        path = lifted / name
        source = re.sub(pattern, "", path.read_text(encoding="utf-8"), flags=re.M)
        write_changed(path, source.encode("utf-8"))
    return regions | {(start, stop - start)}
