"""Use typed roll menu state and pass clipping bounds by native pointer."""

import re

from port_android import FUNCTION
from port_battle_toggle_buttons import remove_resume_cases, remove_resume_entries
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_ROLL_MENU_BINDINGS = {
    0xe01a4: ("FightRollMenu", "swd_battle_roll_menu", 0x48,
              tuple((pc, SWD_GOT_BASE) for pc in (0x2b504, 0x6bff0, 0x725a8, 0x734a4, 0x737c8,
                                                 0x73d8c, 0x74114, 0x74494, 0x78f78, 0x79384))),
}

FIELDS = {
    0x00: "press_x",
    0x04: "previous_drag_y",
    0x08: "previous_focus_y",
    0x0c: "interaction",
    0x10: "visible_rows",
    0x14: "row_height",
    0x18: "focused_item",
    0x1c: "window_rows",
    0x20: "first_visible_item",
    0x24: "focused_row",
    0x28: "horizontal_offset",
    0x2c: "vertical_drag",
    0x30: "vertical_offset",
    0x34: "scroll_delta",
    0x38: "bounds.x",
    0x3c: "bounds.y",
    0x40: "bounds.w",
    0x44: "bounds.h",
}

READ_MEMBER = re.compile(r"LD32\(\(r[04] \+ 0x([0-9a-f]+)u\)\)")
WRITE_MEMBER = re.compile(r"ST32\(\(r[04] \+ 0x([0-9a-f]+)u\), (r\d+)\);")

TYPED_METHODS = {
    0x9ecd0: ("swd_roll_menu_update_focus", 0x9ecd0, (0x9ed4e, 0x9ed66)),
    0x9ed74: ("swd_roll_menu_focus", None, ()),
    0x9edc0: ("swd_roll_menu_check_drag", 0x9edc2, (0x9ede2, 0x9ee7a, 0x9ee7e)),
    0x9ee8c: ("swd_roll_menu_scroll", 0x9ee8c, (0x9ef30,)),
}


def call_with_menu(function, target, resume):
    return (f"r14 = B + {resume | 1:#x}u; "
            f"CALL_WITH_OUTPUT({function}, B + {target | 1:#x}u, B + {resume | 1:#x}u, &swd_battle_roll_menu);")


def call_with_clip(resume):
    return (f"r14 = B + {resume | 1:#x}u; CALL_WITH_OUTPUT(swd_show_font_with_clip, B + 0x494f1u, "
            f"B + {resume | 1:#x}u, &swd_battle_roll_menu.bounds);")


def instruction(source, pc):
    match = re.search(rf"^  /\*{pc:x}\*/ (.*?)$", source, re.M)
    if not match:
        raise ValueError(f"Missing roll menu instruction at {pc:#x}")
    return match[1]


def port_roll_method(function):
    entry = int(function[2], 16)
    if entry not in TYPED_METHODS:
        return function[0]
    name, push, pops = TYPED_METHODS[entry]
    source = function[0]
    signature = f"void swd_f_{entry:08x}(rc_state *s) {{"
    with_flag = entry == 0x9ecd0
    extra_parameter = ", uint8_t* changed" if with_flag else ""
    legacy_argument = ", swd_game_pointer(s->memory, s->r[2])" if with_flag else ""
    declaration = f"void {name}(rc_state *s, SwdRollMenu* menu{extra_parameter})"
    source = source.replace(signature, (
        (declaration + ";\n\n" if with_flag else "") + signature + "\n"
        f"  SwdRollMenu* menu = rc_entry_offset(s, swd_base) == {entry:#x}u\n"
        "      ? (SwdRollMenu*)swd_game_pointer(s->memory, s->r[0]) : NULL;\n"
        f"  {name}(s, menu{legacy_argument});\n"
        "}\n\n" + declaration + " {"
    ), 1)
    if push is None:
        return replace_instructions(source, {
            0x9ed78: "",
            0x9ed7c: "r14 = B + 0x9ed81u; RC_DIRECT_CALL(B + 0x9ecd1u, B + 0x9ed81u, "
                     "swd_roll_menu_update_focus(s, menu, sp + 0x7u));",
        })

    source = READ_MEMBER.sub(lambda match: f"menu->{FIELDS[int(match[1], 16)]}", source)
    source = WRITE_MEMBER.sub(lambda match: f"menu->{FIELDS[int(match[1], 16)]} = {match[2]};", source)
    size = "sizeof(menu)" + (" + sizeof(changed)" if with_flag else "")
    put_flag = "\nmemcpy(sp + sizeof(menu), &changed, sizeof(changed));" if with_flag else ""
    get_flag = "    memcpy(&changed, sp + sizeof(menu), sizeof(changed));\n" if with_flag else ""
    source = replace_instructions(source, {
        push: instruction(source, push) + f"\nsp -= {size};\nmemcpy(sp, &menu, sizeof(menu));" + put_flag,
        **{pc: f"sp += {size};\n" + instruction(source, pc) for pc in pops},
    })
    resume = f"  if (rc_entry_offset(s, B) != {entry:#x}u)"
    source = source.replace(resume, resume + " {\n    memcpy(&menu, sp, sizeof(menu));\n" + get_flag + "  }\n" + resume, 1)
    if with_flag:
        source = replace_instructions(source, {
            0x9ecd6: "*changed = (uint8_t)r3;",
            0x9ecd8: "",
            0x9ed44: "if (!fz) { r3 = *changed; }",
            0x9ed46: "*changed = (uint8_t)r3;",
            0x9ed5e: "*changed = (uint8_t)r3;",
        })
    return source


def port_font_clipping(function):
    if int(function[2], 16) != 0x494f0:
        return function[0]
    source = function[0].replace("void swd_f_000494f0(rc_state *s) {",
                                 "void swd_f_000494f0(rc_state *s) {\n"
                                 "  swd_show_font_with_clip(s, NULL);\n}\n\n"
                                 "void swd_show_font_with_clip(rc_state *s, const SDL_Rect* clip) {", 1)
    resume = "  if (rc_entry_offset(s, B) != 0x494f0u)"
    source = source.replace(resume, resume + "\n    memcpy(&clip, sp + 0x3cu, sizeof(clip));\n" + resume, 1)
    return replace_instructions(source, {
        0x494f4: "sp -= 0x3cu + sizeof(clip);",
        0x494fa: "r11 = LD32(sp + 0x60u + sizeof(clip));",
        0x49502: "r7 = LD16(sp + 0x64u + sizeof(clip));",
        0x49506: "r8 = LD16(sp + 0x68u + sizeof(clip));",
        0x4950a: "if (!clip) clip = (const SDL_Rect*)swd_game_pointer(m, LD32(sp + 0x6cu + sizeof(clip)));\n"
                 "memcpy(sp + 0x3cu, &clip, sizeof(clip));",
        **dict.fromkeys((0x49520, 0x49600, 0x49642), "sp += 0x3cu + sizeof(clip);"),
        0x4954c: "if (!clip) goto L_49648;\nmemcpy(swd_game_pointer(m, r6), clip, sizeof(*clip));",
        **dict.fromkeys((0x49550, 0x49552, 0x49556, 0x49558, 0x4955c, 0x4955e,
                         0x49562, 0x49564, 0x49568), ""),
    })


FIELD_READS = {
    12: {
        "bounds.y": ((0x6bda6, "r1"), (0x6be06, "r2"), (0x6be60, "r1")),
        "bounds.h": ((0x6bdae, "r6"), (0x6be0e, "r6"), (0x6be6a, "r0")),
    },
    13: {
        "horizontal_offset": ((0x71cf0, "r3"), (0x739fc, "r3")),
        "vertical_offset": ((0x72d78, "r0"), (0x72f28, "r0"), (0x73a66, "r3"), (0x73f90, "r3"), (0x74310, "r3")),
        "row_height": ((0x72d7a, "r1"), (0x72f2a, "r1"), (0x73a6c, "r2"), (0x73f92, "r2"), (0x74312, "r2")),
        "bounds.x": ((0x73a9a, "r1"),),
        "bounds.y": ((0x73a70, "r3"), (0x73ca2, "r2"), (0x73f96, "r3"), (0x7407a, "r2"), (0x74316, "r3"), (0x743fa, "r2")),
        "bounds.h": ((0x73a84, "r2"), (0x73ca4, "r3"), (0x73fa8, "r2"), (0x7407c, "r3"), (0x74328, "r2"), (0x743fc, "r3")),
    },
    14: {
        "horizontal_offset": ((0x78bb8, "r3"),),
        "vertical_offset": ((0x78b9a, "r0"), (0x78c12, "r3"), (0x79152, "r0"), (0x791be, "r7")),
        "row_height": ((0x78b9e, "r1"), (0x78c1e, "r2"), (0x79154, "r1"), (0x791c2, "r2")),
        "bounds.y": ((0x78c26, "r3"), (0x78e0a, "r2"), (0x791c6, "r3"), (0x792a6, "r2")),
        "bounds.h": ((0x78c3a, "r2"), (0x78e0e, "r3"), (0x791d8, "r2"), (0x792a8, "r3")),
    },
}

CLIPPED_CALLS = {
    13: ((0x73afa, 0x73afe), (0x73b42, 0x73b46), (0x73ce8, 0x73cec),
         (0x73fe6, 0x73fea), (0x7401c, 0x74020), (0x740aa, 0x740ae),
         (0x74366, 0x7436a), (0x7439c, 0x743a0), (0x74428, 0x7442c)),
    14: ((0x78d8e, 0x78d92), (0x78db6, 0x78dba), (0x78e5c, 0x78e60), (0x78ef2, 0x78ef6),
         (0x7920e, 0x79212), (0x79248, 0x7924c), (0x792d6, 0x792da)),
}

OLD_ADDRESS_SITES = {
    12: (0x6bda2, 0x6bda4, 0x6be02, 0x6be04, 0x6be58, 0x6be5c, 0x6be78),
    13: (0x71cc6, 0x71cce, 0x71cd6, 0x71cf8, 0x71d08, 0x71d18, 0x72d64, 0x72d74, 0x72f12, 0x72f24,
         0x736b8, 0x736c6, 0x736ca, 0x736cc, 0x736ce, 0x736d0, 0x736d2,
         0x739f8, 0x739fa, 0x73ac4, 0x73ac8, 0x73aec, 0x73af2, 0x73b2c, 0x73b34, 0x73cc6, 0x73cd8,
         0x73f88, 0x73f8e, 0x73fb4, 0x73fbe, 0x73fc6, 0x73fce, 0x74006, 0x74010, 0x74098, 0x740a8,
         0x74308, 0x7430e, 0x74334, 0x7433e, 0x74346, 0x7434e, 0x74386, 0x74390, 0x74418, 0x74426),
    14: (0x78b84, 0x78b94, 0x78d72, 0x78d7e, 0x78da4, 0x78e24, 0x78e2a, 0x78e4c, 0x78e56,
         0x78eb8, 0x78ebc, 0x78ee4, 0x78eee, 0x78f04, 0x78f08, 0x78f24, 0x78f2a,
         0x79140, 0x7914a, 0x79182, 0x79186, 0x7918a, 0x791d6, 0x791fc, 0x79202,
         0x7923a, 0x79244, 0x792a4, 0x792cc, 0x792d4),
}

TYPED_CALLS = {
    12: {
        0x6bdbe: call_with_menu("swd_roll_menu_focus", 0x9ed74, 0x6bdc2),
        0x6be1e: call_with_menu("swd_roll_menu_focus", 0x9ed74, 0x6be22),
    },
    13: {
        0x71cda: call_with_menu("swd_roll_menu_check_drag", 0x9edc0, 0x71cde),
        0x71cfa: "r0 = 0; NZ(r0);",
        0x71d0a: "r0 = 0; NZ(r0);",
        0x71d1c: call_with_menu("swd_roll_menu_scroll", 0x9ee8c, 0x71d20),
        0x736d4: "swd_initialize_roll_menu(&swd_battle_roll_menu, (SDL_Rect){\n"
                 "  (int32_t)swd_lookup_battle_list_bounds[0], (int32_t)swd_lookup_battle_list_bounds[1],\n"
                 "  (int32_t)swd_lookup_battle_list_bounds[2], (int32_t)swd_lookup_battle_list_bounds[3],\n"
                 "}, 26u, 7u);",
    },
}


def port_battle_roll_menu(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_ROLL_MENU_BINDINGS)
    for shard in (5, 12, 13, 14, 21):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if shard == 5:
            source = FUNCTION.sub(port_font_clipping, source)
        elif shard == 21:
            source = FUNCTION.sub(port_roll_method, source)
        else:
            edits = dict.fromkeys(OLD_ADDRESS_SITES[shard], "")
            edits.update({pc: f"{register} = (uint32_t)swd_battle_roll_menu.{field};"
                          for field, sites in FIELD_READS[shard].items() for pc, register in sites})
            edits.update({pc: call_with_clip(resume) for pc, resume in CLIPPED_CALLS.get(shard, ())})
            edits.update(TYPED_CALLS.get(shard, {}))
            source = replace_instructions(source, edits)
        if shard != 5:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_roll_menu.h"\n', 1)
        if shard == 13:
            source = remove_resume_cases(source, (0x71cfe, 0x71d0e, 0x736d8))
        write_changed(path, source.encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x1910bcu|0xfffff4ccu|FightRollMenu)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy roll menu reference in {path.name}")
    decls = lifted / "swd_decls.h"
    source = decls.read_text(encoding="utf-8")
    source = source.replace("extern uint32_t swd_base;", "struct SDL_Rect;\nstruct SwdRollMenu;\nextern uint32_t swd_base;", 1)
    for entry, (name, _, _) in TYPED_METHODS.items():
        if entry == 0x9ecd0:
            continue
        declaration = f"void swd_f_{entry:08x}(rc_state *s);\n"
        source = source.replace(declaration, declaration + f"void {name}(rc_state *s, struct SwdRollMenu* menu);\n", 1)
    source = source.replace("void swd_f_000494f0(rc_state *s);\n",
                            "void swd_f_000494f0(rc_state *s);\n"
                            "void swd_show_font_with_clip(rc_state *s, const struct SDL_Rect* clip);\n", 1)
    write_changed(decls, source.encode("utf-8"))
    table = lifted / "swd_table.c"
    source = remove_resume_entries(table.read_text(encoding="utf-8"), 0x7195c, (0x71cfe, 0x71d0e))
    source = remove_resume_entries(source, 0x7354c, (0x736d8,))
    write_changed(table, source.encode("utf-8"))
    return regions
