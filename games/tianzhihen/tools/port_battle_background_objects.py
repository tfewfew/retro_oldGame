"""Give battle background objects native frame pointers and typed animation fields."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_BACKGROUND_OBJECT_BINDINGS = {
    0xdfb1c: ("BgObj", "swd_battle_background_objects", 0x920,
              tuple((pc, SWD_GOT_BASE) for pc in (0x576e0, 0x57eb0, 0x59e30))),
}


def background(register):
    return f"((SwdBattleBackgroundObject*)swd_game_pointer(m, {register}))"


def frame(register, index):
    return f"{background(register)}->frames[{index}]"


def current_frame(register):
    return frame(register, f"{background(register)}->animation.frame_id")


def port_battle_background_objects(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_BACKGROUND_OBJECT_BINDINGS)
    load_object = background("r4")
    show_object = background("r8")
    edits = {
        0x56f9a: f"{load_object}->x = (int32_t)r11;",
        0x56fa2: f"{load_object}->file_id = (uint16_t)r10;",
        0x56fa6: f"{load_object}->y = (int32_t)r3;",
        0x56fac: f"r1 = {load_object}->animation.script_cursor;",
        0x56fb4: f"r5 = {load_object}->file_id;",
        0x56fb8: f"{load_object}->animation.file_id = r5;",
        0x56fbc: f"{load_object}->animation.action_id = r6;",
        0x56fc6: f"r3 = {load_object}->animation.wave;",
        0x56fcc: f"{load_object}->wave = r3;",
        0x56fd0: f"r2 = {load_object}->animation.frame_id;",
        0x56fe4: f"r1 = {load_object}->animation.frame_file_id;",
        0x56ff0: "{ SwdBattleBackgroundFrame* output = &" + current_frame("r4") + ";\n"
                 "  output->pixels = (uint16_t*)swd_game_pointer(m, LD32(r7));\n"
                 "  output->width = (uint16_t)LD16(r7 + 12u);\n"
                 "  output->height = (uint16_t)LD16(r7 + 14u); }",
        **dict.fromkeys((0x56fe8, 0x56ff2, 0x56ff6, 0x56ffa, 0x56ffc, 0x57000, 0x5700c, 0x57012, 0x5701a), ""),
        0x5700e: f"r3 = {load_object}->animation.frame_id;",
        0x57022: f"r5 = swd_game_offset({frame('r4', 'r3')}.pixels);",
        0x57036: f"r1 = {load_object}->animation.script_cursor;",
        0x57040: "{ uint32_t r_ = sizeof(SwdActData); NZ(r_); r2 = r_; }",
        0x5705a: f"r3 = {show_object}->file_id;",
        0x5706c: f"{show_object}->animation.file_id = r3;",
        0x5706e: f"{show_object}->animation.action_id = r4;",
        0x57074: f"r2 = {show_object}->animation.frame_id;",
        0x5707a: f"r7 = (uint32_t){show_object}->x;",
        0x57082: f"r6 = (uint32_t){show_object}->animation.offset_x;",
        0x57092: f"r1 = {show_object}->wave;",
        0x5709a: f"r5 = {show_object}->animation.draw_flags;",
        0x5709e: f"swd_PicBuffer16 = (uint8_t*){frame('r8', 'r2')}.pixels;",
        0x570b0: f"r6 = (uint32_t){show_object}->y;",
        0x570b4: f"r7 = (uint32_t){show_object}->animation.offset_y;",
        0x570b8: f"r2 = {current_frame('r8')}.width;",
        0x570bc: f"r3 = {current_frame('r8')}.height;",
        0x570c6: f"r0 = {show_object}->animation.finished;",
        0x570f4: f"r3 = {load_object}->file_id;",
        0x57108: "{ uint32_t r_ = sizeof(SwdActData); NZ(r_); r2 = r_; }",
        0x57116: f"r1 = {load_object}->animation.script_cursor;",
        0x5711a: f"{load_object}->animation.frame_delay = (uint16_t)r5;",
        0x5711e: f"{load_object}->animation.default_frame_delay = (uint16_t)r5;",
        0x57126: f"r3 = {load_object}->file_id;",
        0x5712c: f"{load_object}->animation.action_id = r5;",
        0x5712e: f"{load_object}->animation.file_id = r3;",
        0x5713a: f"r1 = {load_object}->animation.frame_id;",
        0x57176: f"if ((!fz && fn == fv)) {{ r1 = swd_game_offset({frame('r4', 'r1')}.pixels); }}",
        0x5717c: f"if ((fz || fn != fv)) {{ r1 = swd_game_offset({frame('r4', 'r1')}.pixels); }}",
        0x57188: f"r1 = {load_object}->animation.frame_id;",
        0x57192: f"r14 = {load_object}->animation.draw_flags;",
        0x5719e: f"r1 = (uint32_t){load_object}->animation.offset_x;",
        0x571a0: f"swd_PicBuffer16 = (uint8_t*){current_frame('r4')}.pixels;",
        0x571a4: f"r0 = (uint32_t){load_object}->x;",
        0x571a8: f"r11 = (uint32_t){load_object}->y;",
        0x571b0: f"r2 = {current_frame('r4')}.width;",
        0x571b4: f"r3 = {current_frame('r4')}.height;",
        0x571b8: f"r12 = (uint32_t){load_object}->animation.offset_y;",
        0x571ca: f"r1 = {load_object}->animation.script_cursor;",
        0x571ce: f"{load_object}->animation.frame_delay = (uint16_t)r5;",
        0x571d2: f"{load_object}->animation.default_frame_delay = (uint16_t)r5;",
        0x571dc: "{ uint32_t r_ = sizeof(SwdActData); NZ(r_); r2 = r_; }",
        **dict.fromkeys((0x5707e, 0x5708e, 0x57096, 0x570ac, 0x57156, 0x5715c, 0x57168, 0x5716c,
                         0x5718c, 0x57196, 0x571ac), ""),
        **{pc: f"{register} = {register} + (uint32_t)sizeof(SwdBattleBackgroundObject);"
           for pc, register in ((0x57674, "r4"), (0x57698, "r9"), (0x57a62, "r11"), (0x57b1a, "r6"),
                                (0x57be2, "r5"), (0x57cea, "r5"), (0x57dd6, "r5"), (0x597bc, "r4"))},
    }
    path = lifted / "swd_funcs_008.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), edits)
    receiver = re.compile(r"\(B \+ 0x131b28u\) /\* BgObj \*/")
    source, count = receiver.subn("swd_game_offset(swd_battle_background_objects)", source)
    if count != 7:
        raise ValueError("Battle background object receivers changed")
    start = source.index("L_571f0: RC_BLOCK(0x571f0u);")
    end = source.index("L_exit:", start)
    source = source[:start] + f"""L_571f0: RC_BLOCK(0x571f0u);
  /*571f0*/ swd_release_battle_background_object({background('r0')});
  r1 = 0;
  r2 = sizeof(SwdActData);
  (void)ADDS(1u, 0xfffffffeu, 1);
  NZ(r2);
  EXIT(r14);
""" + source[end:]
    write_changed(path, source.encode("utf-8"))
    return regions
