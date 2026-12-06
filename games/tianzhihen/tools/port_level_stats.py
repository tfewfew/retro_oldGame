"""Replace the battle level-up scratch records with native stat snapshots."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


PREVIOUS = "swd_previous_level_stats"
CURRENT = "swd_current_level_stats"
TARGET = "swd_target_level_stats"
LEVEL_STAT_BINDINGS = {
    0xe0208: ("lvMan", PREVIOUS, 0x3c, tuple((pool, SWD_GOT_BASE) for pool in (0x7572c, 0x758e0, 0x76d5c))),
    0xe020c: ("cMan", CURRENT, 0x3c, tuple((pool, SWD_GOT_BASE) for pool in (0x75730, 0x758e4))),
    0xe0210: ("tMan", TARGET, 0x3c, tuple((pool, SWD_GOT_BASE) for pool in (0x75734, 0x758e8))),
}


def port_level_stats(lifted, module, got):
    regions = menu_array_regions(module, got, LEVEL_STAT_BINDINGS)
    changes = dict.fromkeys((
        0x754d4, 0x754da, 0x754e2, 0x754e8, 0x754ee, 0x754f2, 0x754f4, 0x754fa, 0x75500, 0x75504,
        0x75506, 0x75512, 0x75514, 0x75516, 0x75518, 0x7551a, 0x7551c, 0x7551e, 0x75522, 0x75524,
        0x7553a, 0x7554a, 0x75550, 0x75554, 0x75574, 0x75582, 0x755a4, 0x755b8, 0x755c6, 0x755d8,
        0x755e8, 0x75604, 0x7560a, 0x75624, 0x75628, 0x75666, 0x7566c, 0x75698,
        0x75774, 0x7577a, 0x75780, 0x75782, 0x75784, 0x75786, 0x75788, 0x7579a, 0x757a4, 0x757ae,
        0x757b6, 0x757ba, 0x757bc, 0x757be, 0x757c2, 0x757c4, 0x757c8, 0x757cc, 0x757d0,
        0x757dc, 0x757e8, 0x765d8, 0x765e0,
    ), "")
    for pc, continuation, stats in (
        (0x754e4, 0x754e9, PREVIOUS), (0x754f6, 0x754fb, CURRENT), (0x75508, 0x7550d, TARGET),
        (0x7579c, 0x757a1, PREVIOUS), (0x757a6, 0x757ab, CURRENT), (0x757b0, 0x757b5, TARGET),
    ):
        changes[pc] = f"r14 = B + {continuation:#x}u; {stats} = (SwdLevelStats){{0}};"
    changes[0x7550c] = (f"r7 = LD32(sp + 0x24u); "
                         f"swd_read_level_stats(&{PREVIOUS}, swd_game_pointer(m, r7 + 0xau), LD8(r7 + 0x2cu));")
    changes[0x757b4] = (f"swd_read_level_stats(&{PREVIOUS}, "
                         "swd_game_pointer(m, r6 + 0xau), LD8(r6 + 0x2cu));")
    for pc, continuation, stats, flag in (
        (0x7553c, 0x75541, CURRENT, "&swd_isNewMagic"),
        (0x7554c, 0x75551, TARGET, "&swd_isNewMagic"),
        (0x757de, 0x757e3, CURRENT, "sp + 0x10u"),
        (0x757ea, 0x757ef, TARGET, "sp + 0x10u"),
    ):
        changes[pc] = (f"r14 = B + {continuation:#x}u; CALL_WITH_OUTPUT(swd_f_00088984_body, "
                       f"B + 0x88985u, B + {continuation:#x}u, "
                       f"((SwdLevelLoadOutputs){{&{stats}, {flag}}}));")

    for stats, field, sites in (
        (CURRENT, "max_hp", ((0x7556e, "r6"), (0x75812, "r12"))),
        (CURRENT, "max_mp", ((0x7558c, "r14"), (0x7581e, "r12"))),
        (CURRENT, "max_tp", ((0x755b0, "r14"), (0x75830, "r3"))),
        (CURRENT, "experience", ((0x757f6, "r2"),)),
        (CURRENT, "attributes[0]", ((0x755cc, "r7"), (0x75844, "r11"))),
        (CURRENT, "attributes[1]", ((0x75612, "r14"), (0x7586c, "r12"))),
        (CURRENT, "attributes[2]", ((0x7562e, "r6"), (0x75868, "r3"))),
        (CURRENT, "attributes[3]", ((0x75636, "r1"), (0x7587e, "r2"))),
        (CURRENT, "attributes[4]", ((0x75676, "r2"), (0x7588a, "r2"))),
        (CURRENT, "attributes[5]", ((0x756ac, "r14"), (0x758b0, "r12"))),
        (CURRENT, "attributes[6]", ((0x756b0, "r1"), (0x758b4, "r1"))),
        (CURRENT, "attributes[7]", ((0x756b4, "r12"), (0x758a2, "r3"))),
        (TARGET, "max_hp", ((0x75566, "r7"), (0x75804, "r11"))),
        (TARGET, "max_mp", ((0x75570, "r12"), (0x75818, "r2"))),
        (TARGET, "max_tp", ((0x75596, "r12"), (0x75822, "r11"))),
        (TARGET, "experience", ((0x75562, "r1"), (0x757ee, "r1"))),
        (TARGET, "level", ((0x7555e, "r2"), (0x757f0, "r12"))),
        (TARGET, "attributes[0]", ((0x755c2, "r12"), (0x75836, "r12"))),
        (TARGET, "attributes[1]", ((0x755da, "r7"), (0x7584a, "r2"))),
        (TARGET, "attributes[2]", ((0x755f4, "r7"), (0x7585c, "r0"))),
        (TARGET, "attributes[3]", ((0x7560e, "r7"), (0x7587c, "r0"))),
        (TARGET, "attributes[4]", ((0x75670, "r6"), (0x75882, "r3"))),
        (TARGET, "attributes[5]", ((0x7567a, "r7"), (0x75890, "r12"))),
        (TARGET, "attributes[6]", ((0x75680, "r6"), (0x758aa, "r7"))),
        (TARGET, "attributes[7]", ((0x75684, "r1"), (0x75898, "r3"))),
        (PREVIOUS, "max_hp", ((0x76866, "r12"),)),
        (PREVIOUS, "max_mp", ((0x7686a, "r5"),)),
        (PREVIOUS, "max_tp", ((0x768a6, "r2"),)),
        (PREVIOUS, "attributes[0]", ((0x76662, "r2"), (0x7676c, "r1"), (0x768c0, "r0"))),
        (PREVIOUS, "attributes[1]", ((0x7668c, "r2"), (0x7677e, "r1"), (0x768c8, "r5"))),
        (PREVIOUS, "attributes[2]", ((0x766b6, "r2"), (0x76790, "r1"), (0x768dc, "r12"))),
        (PREVIOUS, "attributes[3]", ((0x766e0, "r2"), (0x767a2, "r1"), (0x768e0, "r5"))),
        (PREVIOUS, "attributes[4]", ((0x768f6, "r0"),)),
        (PREVIOUS, "attributes[5]", ((0x768e8, "r12"),)),
    ):
        changes.update({pc: f"{register} = {stats}.{field};" for pc, register in sites})

    for field, reads in (
        ("max_hp", ((0x765e4, "r2"), (0x76726, "r1"))),
        ("max_mp", ((0x7660e, "r2"), (0x76744, "r1"))),
        ("max_tp", ((0x76638, "r2"), (0x76758, "r1"))),
    ):
        changes.update({pc: f"{register} = (uint32_t)(int32_t)(int16_t){PREVIOUS}.{field};"
                        for pc, register in reads})

    path = lifted / "swd_funcs_013.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), changes)
    write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_017.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x88992, 0x88a7c, 0x88a7e, 0x88a82, 0x88a84, 0x88a88, 0x88a8c, 0x88a90,
                         0x88a94, 0x88a96, 0x88a9c, 0x88aa0, 0x88aa4, 0x88aa6, 0x88aaa, 0x88aae,
                         0x88ab2, 0x88ab6, 0x88aba, 0x88abe, 0x88ac2), ""),
        0x88a76: "swd_read_level_stats(output.stats, swd_game_pointer(m, r4), (uint8_t)r10);",
        0x88b12: "*output.learned_skill = (uint8_t)r2;",
    })
    source = source.replace("void swd_f_00088984_body(rc_state *s, uint8_t *output)",
                            "void swd_f_00088984_body(rc_state *s, SwdLevelLoadOutputs output)", 1)
    source = source.replace("void swd_f_00088984(rc_state *s)\n{\n  uint8_t *output;",
                            "void swd_f_00088984(rc_state *s)\n{\n  SwdLevelLoadOutputs output;", 1)
    write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    source = header.read_text(encoding="utf-8").replace(
        "void swd_f_00088984_body(rc_state *s, uint8_t *output);",
        "struct SwdLevelLoadOutputs;\n"
        "void swd_f_00088984_body(rc_state *s, struct SwdLevelLoadOutputs output);",
        1,
    )
    write_changed(header, source.encode("utf-8"))
    return regions
