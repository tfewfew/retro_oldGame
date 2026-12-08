"""Replace the three battle command button arrays and their receiver arithmetic."""

import re

from port_android import FUNCTION
from port_battle_toggle_buttons import block, click, remove_resume_cases, remove_resume_entries
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


PRIMARY = "swd_battle_primary_buttons"
EXTENDED = "swd_battle_extended_buttons"
OBSOLETE = "swd_battle_obsolete_buttons"

COMMAND_BUTTON_BINDINGS = {
    0xdfaec: ("mainCommandButton", PRIMARY, 0x1c0,
              tuple((pc, SWD_GOT_BASE) for pc in (0x2b44c, 0x575a4, 0x6bf9c, 0x71660, 0x786b0))),
    0xdfae8: ("ExCommandButton", EXTENDED, 0x100,
              tuple((pc, SWD_GOT_BASE) for pc in (0x2b46c, 0x6bf98, 0x7165c, 0x737cc, 0x786c4))),
    0xe01a8: ("ObsoltCommandButton", OBSOLETE, 0x80,
              tuple((pc, SWD_GOT_BASE) for pc in (0x2b4f8, 0x6c5e4, 0x71694, 0x737b0, 0x786d8))),
}

# These routines only ran as ELF destructors. GameResources owns the arrays now.
DESTRUCTORS = {0x57248: 0x57278, 0x57278: 0x57298, 0x7352c: 0x7354c}

RESUMES = {
    0x57300: (0x574be, 0x574de, 0x574fe, 0x5751e, 0x5753e, 0x5755e, 0x5757e),
    0x6b3b4: (0x6b7ae, 0x6b7dc, 0x6c1f2, 0x6c210, 0x6c21a),
    0x7354c: (0x73640, 0x7365a, 0x736fa, 0x73714, 0x7372e, 0x7374a),
    0x780d4: (0x7823e, 0x782de, 0x78340, 0x78394, 0x784ba),
}

DRAW_PRIMARY = f"{PRIMARY}[r5]"
DRAW_EXTENDED = f"{EXTENDED}[r5 - 5u]"
DRAW_OBSOLETE = f"{OBSOLETE}[r8 - 1u]"
CURSOR_RESUMES = (0x7835a, 0x7835c)


def cut_initialization(source, first, last, name):
    start = source.index(f"  /*{first:x}*/")
    stop = source.index(block(last), start)
    return source[:start] + f"  /*{first:x}*/ swd_load_battle_{name}_buttons();\n" + source[stop:]


def port_selection(source):
    return replace_instructions(source, {
        **dict.fromkeys((0x6b77a, 0x6b782, 0x6b78a, 0x6b78c, 0x6b794, 0x6b7aa, 0x6b7b8, 0x6b7bc,
                         0x6b7d8, 0x6c1ee, 0x6c200, 0x6c208, 0x6c20c, 0x6c216,
                         0x70e88, 0x70e8e, 0x70e98, 0x70e9c, 0x70ea0, 0x70ea4, 0x70eaa, 0x70ebe,
                         0x70ecc, 0x70ece, 0x70ed4, 0x70ed8, 0x70edc, 0x70ee2, 0x70ef4,
                         0x71208, 0x7120c, 0x71210, 0x71254, 0x71392), ""),
        0x6b7a8: f"r0 = r8 - 5u < SWD_BATTLE_EXTENDED_BUTTON_COUNT && "
                 f"swd_menu_button_under_pointer(&{EXTENDED}[r8 - 5u]);",
        0x6b7d6: f"r0 = swd_menu_button_under_pointer(&{PRIMARY}[r8]);",
        0x6c1ec: f"r0 = r8 < SWD_BATTLE_PRIMARY_BUTTON_COUNT && swd_menu_button_under_pointer(&{PRIMARY}[r8]);",
        0x6c20a: f"r0 = swd_menu_button_under_pointer(&{OBSOLETE}[0]);",
        0x6c212: f"r0 = swd_menu_button_under_pointer(&{OBSOLETE}[1]);",
        0x70ec0: click(f"{EXTENDED}[r4 - 5u]", 0x70ec4),
        0x70ec4: "r0 = 1;\nL_70ec4_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
        0x70ef6: click(f"{PRIMARY}[r4]", 0x70efa),
        0x70efa: "r0 = 1;\nL_70efa_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
        0x71212: click(f"{OBSOLETE}[0]", 0x71216),
        0x71216: "r0 = 1;\nL_71216_handled:\nif (!r0) goto L_71254;",
        0x71258: click(f"{OBSOLETE}[1]", 0x7125c),
        0x7125c: "r0 = 1;\nL_7125c_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
        0x71394: click(f"{PRIMARY}[r4]", 0x71398, "r4 < SWD_BATTLE_PRIMARY_BUTTON_COUNT"),
        0x71398: "r0 = 1;\nL_71398_handled:\n(void)ADDS(r0, 0xffffffffu, 1);",
    })


def draw(button):
    return (f"swd_draw_menu_button(&{button}, (int32_t)r1, (int32_t)r2);\n"
            f"if (swd_selectitem == r5 + 1u && {button}.normal) {{\n"
            "  ST32(sp + 0x28u, r1 - 10u); ST32(sp + 0x2cu, r2 - 8u);\n"
            "}")


def port_cursor(source):
    # Draw the down-right sword from all_sys.tsw above the chosen button after
    # the whole grid is painted. The coordinates live in spare frame slots.
    source = replace_instructions(source, {
        0x781e4: "ST32(sp + 0x1cu, r12); ST32(sp + 0x28u, UINT32_MAX);",
        0x78356: """if (LD32(sp + 0x28u) == UINT32_MAX) goto L_7835c_done;
r0 = 9036u; r1 = 5u;
r14 = B + 0x7835bu; CALL(swd_f_00050a5c, B + 0x50a5du, B + 0x7835bu);""",
        0x7835a: """L_7835a: RC_BLOCK(0x7835au);
if (!r0) goto L_7835c_done;
{
  const SwdAnimationFrame* frame = (const SwdAnimationFrame*)(m + r0);
  if (!frame->image_offset) goto L_7835c_done;
  ST32(sp + 0x30u, swd_game_offset(swd_PicBuffer16));
  swd_PicBuffer16 = swd_game_pointer(m, frame->image_offset);
  r0 = LD32(sp + 0x28u); r1 = LD32(sp + 0x2cu);
  r2 = frame->width; r3 = frame->height;
  ST32(sp, 0); ST32(sp + 4u, 0);
  r14 = B + 0x7835du; CALL(swd_f_000357c8, B + 0x357c9u, B + 0x7835du);
}""",
        0x7835c: """L_7835c: RC_BLOCK(0x7835cu);
swd_PicBuffer16 = swd_game_pointer(m, LD32(sp + 0x30u));
L_7835c_done:
r3 = (uint32_t)(int32_t)(int8_t)swd_ForceCommandMenu;
(void)ADDS(r3, 0xfffffffeu, 1);
if (fz) { goto L_784ca; }""",
    })
    cases = "".join(f"    case 0x{pc:x}u: goto L_{pc:x};\n" for pc in CURSOR_RESUMES)
    source = source.replace("    case 0x783a4u: goto L_783a4;\n",
                            cases + "    case 0x783a4u: goto L_783a4;\n", 1)
    return source.replace('#include "swd_decls.h"\n',
                          '#include "swd_decls.h"\n#include "swd_animation_cache.h"\n', 1)


def port_navigation(source):
    return replace_instructions(source, {
        # Use the existing direction actions once for each SDL keydown.
        0x71aee: """r7 = swd_game_offset(swd_input_device);
switch (swd_take_battle_menu_direction()) {
case SWD_MENU_UP: goto L_71d92;
case SWD_MENU_DOWN: goto L_71b2e;
case SWD_MENU_LEFT: goto L_71b74;
case SWD_MENU_RIGHT: goto L_71bda;
}""",
        0x71afc: "r2 = swd_battle_command_menu_active() ? 0 : swd_action_keys[4].state;",
        0x71b4c: "r2 = swd_battle_command_menu_active() ? 0 : swd_action_keys[3].state;",
        0x71bb2: "r3 = swd_battle_command_menu_active() ? 0 : swd_action_keys[5].state;",
        0x71da8: "r3 = swd_battle_command_menu_active() ? 0 : swd_action_keys[6].state;",
    })


def render_label(text, color, resume):
    return (f"r1 = {text};\nif (!r1) goto L_{resume:x}_done;\n"
            f"r2 = {color}; r0 = swd_game_offset(swd_large_font);\n"
            f"r14 = B + {resume | 1:#x}u; CALL(swd_f_000496d0, B + 0x496d1u, B + {resume | 1:#x}u);")


def draw_label(button, x, y, resume):
    return (f"swd_set_menu_button_label(&{button}, r0, {x}, {y});\n"
            f"swd_draw_menu_button_label(&{button});\nL_{resume:x}_done:")


def port_rendering(source):
    selected_name = "swd_game_offset(swd_selected_command_names[r5 - 5u])"
    return replace_instructions(source, {
        **dict.fromkeys((0x7813c, 0x7814a, 0x7819c, 0x781a0, 0x781b8, 0x781ce, 0x781de, 0x781f2,
                         0x78226, 0x78242, 0x78244, 0x78246, 0x78248, 0x7824a, 0x78250, 0x78258,
                         0x7825c, 0x7827c, 0x782a6, 0x782ac, 0x782e2, 0x782e4, 0x782e8, 0x782ea,
                         0x782ec, 0x7830e, 0x78342, 0x78346, 0x78348, 0x7834a, 0x7834c, 0x7834e,
                         0x7836e, 0x78370, 0x78378, 0x7837e, 0x78398, 0x7839a, 0x7839c, 0x7839e,
                         0x783a0, 0x783a8, 0x7849a), ""),
        0x78150: f"r5 = (uint32_t){PRIMARY}[0].width;",
        0x78152: f"r1 = (uint32_t){PRIMARY}[0].height;",
        0x7820c: f"r1 = (uint32_t){DRAW_PRIMARY}.height;",
        0x78214: f"r0 = (uint32_t){DRAW_PRIMARY}.width;",
        0x78222: f"{DRAW_PRIMARY}.enabled = 0;",
        0x7823a: draw(DRAW_PRIMARY),
        0x78240: render_label("r8", f"r0 ? LD32(r0) : ({DRAW_PRIMARY}.enabled ? 0x00ffffffu : 0x007f7f7fu)", 0x7824e),
        0x7824e: draw_label(DRAW_PRIMARY, 18, 46, 0x7824e) + "\nr5 = ADDS(r5, 0x1u, 0);",
        0x782a8: f"r2 = (uint32_t){DRAW_EXTENDED}.height;",
        0x782b0: f"r1 = (uint32_t){DRAW_EXTENDED}.width;",
        0x782be: f"{DRAW_EXTENDED}.enabled = (uint8_t)r3;",
        0x782da: draw(DRAW_EXTENDED),
        0x782de: render_label(selected_name, "LD32(sp + 0x40u)", 0x782f0),
        0x782f0: draw_label(DRAW_EXTENDED, 18, 46, 0x782f0) + "\n{ RC_TICK(); goto L_7824e_done; }",
        0x782fe: f"{DRAW_EXTENDED}.enabled = 0;",
        0x78308: "if (fz) { RC_TICK(); goto L_7824e_done; }",
        0x78310: f"r2 = (uint32_t){DRAW_EXTENDED}.height;",
        0x78314: f"r1 = (uint32_t){DRAW_EXTENDED}.width;",
        0x7833c: draw(DRAW_EXTENDED),
        0x78340: render_label(selected_name, "LD32(sp + 0x44u)", 0x78352),
        0x78352: draw_label(DRAW_EXTENDED, 18, 46, 0x78352) + "\n{ RC_TICK(); goto L_7824e_done; }",
        0x7837c: f"r3 = (uint32_t){OBSOLETE}[r8].height;",
        0x78390: f"swd_draw_menu_button(&{DRAW_OBSOLETE}, (int32_t)r1, (int32_t)r2);",
        0x78394: render_label("swd_game_offset(swd_obsolete_command_names[r8 - 1u])", "LD32(sp + 0x40u)", 0x783a4),
        0x783a4: draw_label(DRAW_OBSOLETE, 14, 42, 0x783a4) + "\n(void)ADDS(r8, 0xfffffffdu, 1);",
        0x78476: "if (r5 >= SWD_BATTLE_PRIMARY_BUTTON_COUNT) goto L_7824e_done;",
        0x7848e: f"r2 = (uint32_t){DRAW_PRIMARY}.height;",
        0x78494: f"r1 = (uint32_t){DRAW_PRIMARY}.width;",
        0x78496: f"{DRAW_PRIMARY}.enabled = (uint8_t)r0;",
        0x784b6: draw(DRAW_PRIMARY),
    })


def port_battle_command_buttons(lifted, module, got):
    regions = menu_array_regions(module, got, COMMAND_BUTTON_BINDINGS)
    for start, stop in DESTRUCTORS.items():
        if any(start <= read_word(module.initial, address, 4) - module.base < stop for address in module.initial):
            raise ValueError(f"Static reference to the retired battle button destructor at {start:#x}")
        regions.add((start, stop - start))

    for shard in (8, 12, 13, 14):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if shard in (8, 13):
            source = FUNCTION.sub(lambda match: "" if int(match[2], 16) in DESTRUCTORS else match[0], source)
        if shard == 8:
            source = replace_instructions(source, dict.fromkeys((0x5748a, 0x5748e, 0x57492, 0x57494, 0x57496,
                                                                 0x57498, 0x5749a, 0x5749c), ""))
            source = cut_initialization(source, 0x574a0, 0x5757e, "primary")
        if shard == 12:
            source = port_selection(source)
        if shard == 13:
            source = port_navigation(source)
            source = replace_instructions(source, dict.fromkeys((0x73616, 0x7361a, 0x7361c, 0x7361e), ""))
            source = cut_initialization(source, 0x73622, 0x7365a, "obsolete")
            source = cut_initialization(source, 0x736d8, 0x7374a, "extended")
        if shard == 14:
            source = port_cursor(port_rendering(source))
        include = '#include "swd_menu_button.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        for resumes in RESUMES.values():
            source = remove_resume_cases(source, resumes)
        write_changed(path, source.encode("utf-8"))

    names = "|".join(f"swd_f_{start:08x}" for start in DESTRUCTORS)
    stale = re.compile(rf"\b(?:{names}|0x137e68u|0x12cae0u|0x191138u|0xffffee14u|0xffffee10u|0xfffff4d0u)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if stale.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Old battle command button reference in {path.name}")
    decls = lifted / "swd_decls.h"
    source = re.sub(rf"^void (?:{names})\(rc_state \*s\);\n", "",
                    decls.read_text(encoding="utf-8"), flags=re.M)
    write_changed(decls, source.encode("utf-8"))
    table = lifted / "swd_table.c"
    source = re.sub(rf"^  \{{0x[0-9a-f]+u, (?:{names}), [^\n]+\n", "",
                    table.read_text(encoding="utf-8"), flags=re.M)
    for function, resumes in RESUMES.items():
        source = remove_resume_entries(source, function, resumes)
    entries = "".join(f"  {{0x{pc | 1:08x}u, swd_f_000780d4, 0}},\n" for pc in CURSOR_RESUMES)
    anchor = "  {0x000783a5u, swd_f_000780d4, 0},\n"
    source = source.replace(anchor, entries + anchor, 1)
    write_changed(table, source.encode("utf-8"))
    return regions
