"""Pass battle movement control points directly to the spline evaluator."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from source_inputs import write_changed


CURVE_POINTS_SLOT = 0xe0320
CURVE_POINTS_BINDING = "battle_curve_points"


def port_battle_curve_points(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        CURVE_POINTS_SLOT: ("vect", CURVE_POINTS_BINDING, 0x28, (0x91b8c,)),
    })

    actor = lifted / "swd_funcs_018.c"
    source = replace_instructions(actor.read_text(encoding="utf-8"), {
        **dict.fromkeys((0x9162e, 0x91630, 0x91642, 0x9169a, 0x916a4, 0x916b0, 0x916b6,
                         0x916ba, 0x916c0, 0x916c2, 0x916c6, 0x916d0, 0x916e8), ""),
        0x91652: "battle_curve_points[1].x = (int16_t)r3;",
        0x9165c: "battle_curve_points[0].x = (int16_t)r3;",
        0x91660: "battle_curve_points[7].x = (int16_t)r3;",
        0x91668: "battle_curve_points[2].x = (int16_t)r2;",
        0x91670: "battle_curve_points[6].x = (int16_t)r2;",
        0x9167c: "battle_curve_points[2].y = (int16_t)r2;",
        0x9168a: "battle_curve_points[4].x = (int16_t)r2;",
        0x91690: "battle_curve_points[1].y = (int16_t)r12;",
        0x91696: "battle_curve_points[0].y = (int16_t)r12;",
        0x9169e: "battle_curve_points[4].y = (int16_t)r12;",
        0x916a8: "battle_curve_points[3].x = (int16_t)r3;",
        0x916ac: "battle_curve_points[5].x = (int16_t)r3;",
        0x916cc: "battle_curve_points[7].y = (int16_t)r12;",
        0x916de: "battle_curve_points[8] = battle_curve_points[1];",
        0x916e4: "battle_curve_points[5].y = (int16_t)r2;",
        0x916ea: "battle_curve_points[3].y = (int16_t)r7;",
        0x916ee: "battle_curve_points[6].y = (int16_t)r7;",
        0x916f2: "r7 = (uint16_t)battle_curve_points[2].x | (uint32_t)(uint16_t)battle_curve_points[2].y << 16;",
        0x916fa: "battle_curve_points[9] = battle_curve_points[2];",
        0x916fe: "{\n"
                 "  const uint32_t segment = LD32(sp + 0x34u) - 3u;\n"
                 "  const SwdBattleScriptOutputs output = {sp + 0x40u, sp + 0x44u};\n"
                 "  r14 = B + 0x91703u;\n"
                 "  RC_DIRECT_CALL(B + 0x7a359u, B + 0x91703u,\n"
                 "                 swd_f_0007a358_points(s, output, battle_curve_points + segment));\n"
                 "}",
    })
    entry = "  if (rc_entry_offset(s, B) != 0x90f14u) switch (rc_entry_offset(s, B)) {"
    source = source.replace(entry, "  SwdCurvePoint battle_curve_points[10];\n" + entry, 1)
    write_changed(actor, source.encode("utf-8"))

    curve = lifted / "swd_funcs_014.c"
    source = replace_instructions(curve.read_text(encoding="utf-8"), {
        0x7a364: "r1 = (uint32_t)(int32_t)points[0].x;",
        0x7a368: "",
        0x7a36c: "r3 = (uint32_t)(int32_t)points[0].y;",
        0x7a372: "",
        0x7a378: "",
        0x7a380: "r3 = (uint32_t)(int32_t)points[1].x;",
        0x7a384: "r5 = (uint32_t)(int32_t)points[1].y;",
        0x7a396: "r3 = (uint32_t)(int32_t)points[2].x;",
        0x7a39a: "r7 = (uint32_t)(int32_t)points[2].y;",
        0x7a3aa: "r3 = (uint32_t)(int32_t)points[3].x;",
        0x7a3ae: "r6 = (uint32_t)(int32_t)points[3].y;",
    })
    body = "void swd_f_0007a358_body(rc_state *s, SwdBattleScriptOutputs output)"
    typed = "void swd_f_0007a358_points(rc_state *s, SwdBattleScriptOutputs output, const SwdCurvePoint* points)"
    source = source.replace(body + " {", typed + " {", 1)
    dispatch = "void swd_f_0007a358(rc_state *s)\n"
    source = source.replace(dispatch,
                            body + "\n"
                            "{\n"
                            "  if (rc_entry_offset(s, swd_base) != 0x7a358u) {\n"
                            "    swd_f_0007a358_points(s, output, NULL);\n"
                            "    return;\n"
                            "  }\n"
                            "  const uint32_t addresses[4] = {s->r[3], rc_ld32(s->stack),\n"
                            "                                 rc_ld32(s->stack + 4u), rc_ld32(s->stack + 8u)};\n"
                            "  SwdCurvePoint points[4];\n"
                            "  for (unsigned i = 0; i < 4; ++i) {\n"
                            "    const uint8_t* source = s->memory + addresses[i];\n"
                            "    points[i] = (SwdCurvePoint){(int16_t)rc_ld16(source), (int16_t)rc_ld16(source + 2u)};\n"
                            "  }\n"
                            "  swd_f_0007a358_points(s, output, points);\n"
                            "}\n\n" + dispatch, 1)
    write_changed(curve, source.encode("utf-8"))

    declarations = lifted / "swd_decls.h"
    source = declarations.read_text(encoding="utf-8").replace(body + ";", body + ";\n" + typed + ";", 1)
    write_changed(declarations, source.encode("utf-8"))
    return regions
