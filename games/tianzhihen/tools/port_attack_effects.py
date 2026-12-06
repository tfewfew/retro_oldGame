"""Pass special attacks and their effect checks a typed effect pointer."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from port_result_outputs import port_result_routines
from source_inputs import SWD_GOT_BASE, write_changed


SPECIAL_EFFECT = "swd_special_attack_effect"
ATTACK_EFFECT_BINDINGS = {
    0xe00ec: ("atk", SPECIAL_EFFECT, 0x2c, ((0x61a5c, SWD_GOT_BASE),)),
}


def effect_call(target, resume, argument):
    return (f"r14 = B + {resume:#x}u; RC_DIRECT_CALL(B + {target | 1:#x}u, B + {resume:#x}u, "
            f"swd_f_{target:08x}_body(s, {argument}));")


CHECK_EFFECT = {
    **dict.fromkeys((0x94002, 0x94022, 0x9406a, 0x940a6, 0x940c6), "r5 = effect->status_flags;"),
    **dict.fromkeys((0x9408a, 0x94152), "r0 = effect->status_flags;"),
    **dict.fromkeys((0x9410e, 0x94160, 0x9416a), "r3 = effect->status_flags;"),
    **dict.fromkeys((0x94038, 0x9405e, 0x9407e, 0x940dc), "r0 = effect->secondary_flags;"),
    **dict.fromkeys((0x940ea, 0x94172), "r3 = effect->secondary_flags;"),
    0x94018: "r5 = effect->secondary_flags;",
    0x9404a: "r6 = effect->status_flags;",
    0x940ae: "r6 = effect->secondary_flags;",
}

ADD_EFFECT = {
    0x94196: "",
    0x94198: "r4 = effect->secondary_flags;",
    0x941ae: "r3 = effect->effect_flags;",
    0x941c6: "",
    0x941c8: effect_call(0x93ff4, 0x941cd, "effect"),
    **dict.fromkeys((0x941e8, 0x94234), "r2 = effect->secondary_flags;"),
    **dict.fromkeys((0x941f6, 0x9423c), "r2 = effect->effect_flags;"),
    **dict.fromkeys((0x94204, 0x94354), "r3 = effect->secondary_flags;"),
    0x94222: "r2 = effect->duration;",
    0x9422e: "r2 = effect->effect_parameter;",
    0x94246: "if (fn) { r2 = effect->effect_kind; }",
    0x94252: "r3 = effect->effect_kind;",
    **dict.fromkeys((0x94290, 0x943f6), "r3 = effect->duration;"),
    0x948ae: "r5 = effect->duration;",
}

SET_EFFECT = {
    0x94b10: "",
    0x94b24: "r3 = effect->effect_flags;",
    0x94b36: effect_call(0x93ff4, 0x94b3b, "effect"),
    **dict.fromkeys((0x94b20, 0x94b56, 0x94c00), "r3 = effect->status_flags;"),
    **dict.fromkeys((0x94ca2, 0x94cb8), "r1 = effect->status_flags;"),
    **dict.fromkeys((0x94cf2, 0x94cfe), "r2 = effect->status_flags;"),
    0x94c88: "r0 = effect->duration;",
    0x94ca6: "r1 = effect->duration;",
    **dict.fromkeys((0x94ce2, 0x94cea), "r2 = effect->duration;"),
    **dict.fromkeys((0x94cae, 0x94cf8), "r1 = effect->effect_parameter;"),
}

SPECIAL_ATTACKS = {
    **dict.fromkeys((0x61330, 0x6134a, 0x6134c, 0x6134e, 0x61352, 0x61354, 0x61356, 0x6135a, 0x6135e,
                     0x61362, 0x61366, 0x6136a, 0x6136e, 0x61372, 0x61376, 0x615aa, 0x615ba, 0x615bc,
                     0x615c0, 0x615c2, 0x615c4, 0x615c8, 0x615cc, 0x615d0, 0x615d4, 0x615d8, 0x615dc,
                     0x615e0, 0x615e4, 0x615f2, 0x616ca, 0x616d8, 0x616da, 0x616de, 0x616e0, 0x616e2,
                     0x616e6, 0x616ea, 0x616ee, 0x616f2, 0x616f6, 0x616fa, 0x616fe, 0x61702, 0x61710,
                     0x618ee, 0x618fc, 0x618fe, 0x61902, 0x61904, 0x61906, 0x6190a, 0x6190e, 0x61912,
                     0x61916, 0x6191a, 0x6191e, 0x61922, 0x61926, 0x6193e), ""),
    **dict.fromkeys((0x61348, 0x615b8, 0x616d6, 0x618fa), f"{SPECIAL_EFFECT} = (SwdAttackEffect){{0}};"),
    **dict.fromkeys((0x61608, 0x61728), f"{SPECIAL_EFFECT}.duration = (uint8_t)r3;"),
    0x61378: effect_call(0x94b00, 0x6137d, f"&{SPECIAL_EFFECT}"),
    0x61600: f"{SPECIAL_EFFECT}.secondary_flags = r6;",
    0x6160c: effect_call(0x94188, 0x61611, f"&{SPECIAL_EFFECT}"),
    0x61724: f"{SPECIAL_EFFECT}.secondary_flags = r2;",
    0x6172c: effect_call(0x94188, 0x61731, f"&{SPECIAL_EFFECT}"),
}


def port_attack_effects(lifted, module, got):
    regions = menu_array_regions(module, got, ATTACK_EFFECT_BINDINGS)
    routines = {
        0x93ff4: ("const SwdAttackEffect", 16, (0x94096, 0x940a0, 0x940b6, 0x940ba, 0x940fe,
                 0x9410c, 0x9411c, 0x94128, 0x94134, 0x94142, 0x94146, 0x9417e, 0x94186), CHECK_EFFECT),
        0x94188: ("const SwdAttackEffect", 0x24 + 36, (0x9426e, 0x942d0), ADD_EFFECT),
        0x94b00: ("const SwdAttackEffect", 0x14 + 36, (0x94b44,), SET_EFFECT),
    }
    port_result_routines(lifted, routines, (19,), encoded_outputs=dict.fromkeys(routines, 1), parameter="effect")

    path = lifted / "swd_funcs_010.c"
    source = replace_instructions(path.read_text(encoding="utf-8"), SPECIAL_ATTACKS)
    includes_end = source.index("\n", source.rindex("#include ")) + 1
    declaration = f"\nstatic SwdAttackEffect {SPECIAL_EFFECT};\n"
    write_changed(path, (source[:includes_end] + declaration + source[includes_end:]).encode("utf-8"))
    return regions
