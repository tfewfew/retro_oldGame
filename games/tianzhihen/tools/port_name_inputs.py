"""Keep the name-entry input and focus pointers in a native menu object."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


NAME_INPUT_BINDINGS = {
    0xe0938: ("gcLIobj_FamilyName", "swd_name_inputs.family_name", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xb20fc, 0xb264c, 0xb3174, 0xc213c, 0xc96b4))),
    0xe093c: ("gcLIobj_Focus", "swd_name_inputs.focus", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xb2100, 0xb2640, 0xb3178, 0xc2148, 0xc96b0))),
    0xe0940: ("gcLIobj_Name", "swd_name_inputs.given_name", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xb2104, 0xb2650, 0xb317c, 0xc2140, 0xc96b8))),
    0xe0944: ("gcLIobj_PetName", "swd_name_inputs.pet_name", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0xb2108, 0xb263c, 0xb3180, 0xc2144, 0xc96bc))),
}


def load(register, field):
    return f"{register} = swd_game_offset(swd_name_inputs.{field});"


def store(field, register):
    return f"swd_name_inputs.{field} = (SwdLineInput*)swd_game_pointer(m, {register});"


NAME_INPUT_EDITS = {
    25: {
        **dict.fromkeys((0xb20b0, 0xb20b2, 0xb20b4, 0xb20b6, 0xb20c0, 0xb20c2, 0xb20ca, 0xb20cc,
                         0xb20dc, 0xb20de, 0xb20e6, 0xb20e8, 0xb2588, 0xb258a, 0xb258c, 0xb258e,
                         0xb2d12, 0xb2d18, 0xb2d1c, 0xb2d20, 0xb2d32, 0xb2d3a, 0xb2d4c, 0xb2d54), ""),
        0xb20b8: load("r0", "family_name"),
        0xb20ba: load("r2", "focus"),
        0xb20c4: load("r4", "given_name"),
        0xb20ce: load("r3", "pet_name"),
        0xb20d4: "if (fz) swd_name_inputs.focus = swd_name_inputs.family_name;",
        0xb20e0: load("r3", "given_name"),
        0xb20e2: "swd_name_inputs.focus = swd_name_inputs.given_name;",
        0xb20ea: load("r3", "pet_name"),
        0xb20ec: "swd_name_inputs.focus = swd_name_inputs.pet_name;",
        0xb2586: load("r2", "pet_name"),
        0xb2590: store("focus", "r2"),
        0xb2600: load("r2", "family_name"),
        0xb2604: load("r2", "given_name"),
        0xb2d22: load("r0", "family_name"),
        0xb2d26: load("r1", "focus"),
        0xb2d36: load("r1", "focus"),
        0xb2d3e: load("r0", "given_name"),
        0xb2d50: load("r1", "focus"),
        0xb2d56: load("r0", "pet_name"),
        0xb2d72: load("r0", "focus"),
        0xb2f24: load("r0", "family_name"),
        0xb2f78: load("r0", "given_name"),
        0xb2f84: load("r0", "pet_name"),
        0xb2f8e: load("r9", "family_name"),
        0xb2fa4: load("r8", "given_name"),
        0xb2fba: load("r7", "pet_name"),
        0xb2fce: "swd_name_inputs = (SwdNameInputs){0};",
    },
    27: {
        **dict.fromkeys((0xc15ec, 0xc15f4, 0xc15fa, 0xc161a, 0xc1620, 0xc1646, 0xc164c,
                         0xc1650, 0xc1652, 0xc165a), ""),
        0xc15f8: store("family_name", "r7"),
        0xc1624: store("given_name", "r7"),
        0xc1656: load("r1", "family_name"),
        0xc1658: store("pet_name", "r5"),
        0xc165e: "swd_name_inputs.focus = swd_name_inputs.family_name;",
    },
    29: {
        **dict.fromkeys((0xc9400, 0xc9402, 0xc9404, 0xc9406, 0xc940a, 0xc940e, 0xc9416, 0xc941a,
                         0xc9496, 0xc94a0, 0xc94ac, 0xc94b4, 0xc94c4, 0xc94c6, 0xc94dc,
                         0xc94e6, 0xc9670, 0xc9676, 0xc9682, 0xc9684, 0xc9686, 0xc9688,
                         0xc968c, 0xc9690, 0xc963c, 0xc9640, 0xc9644), ""),
        0xc9410: load("r2", "focus"),
        0xc9412: load("r0", "family_name"),
        0xc9438: load("r0", "given_name"),
        0xc943a: load("r1", "focus"),
        0xc944e: load("r0", "pet_name"),
        0xc9450: load("r1", "focus"),
        0xc945e: load("r0", "focus"),
        0xc94b0: f"if (fc && !fz) {{ {load('r0', 'family_name')} }}",
        0xc94ba: f"if (!fc || fz) {{ {load('r1', 'family_name')} }}",
        0xc94be: "if (!fc || fz) swd_name_inputs.focus = swd_name_inputs.family_name;",
        0xc94cc: f"if (!fc || fz) {{ {load('r2', 'given_name')} }}",
        0xc94ce: "if (!fc || fz) swd_name_inputs.focus = swd_name_inputs.given_name;",
        0xc94e2: load("r2", "focus"),
        0xc94ee: load("r3", "given_name"),
        0xc94f6: load("r3", "pet_name"),
        0xc9500: f"if (fz) {{ {store('focus', 'r0')} }}",
        0xc955e: load("r0", "family_name"),
        0xc95d4: load("r0", "given_name"),
        0xc95e8: load("r0", "pet_name"),
        0xc95f4: load("r10", "family_name"),
        0xc960a: load("r10", "given_name"),
        0xc9620: load("r10", "pet_name"),
        0xc9648: "swd_name_inputs = (SwdNameInputs){0};",
        0xc967a: load("r3", "pet_name"),
        0xc967e: "swd_name_inputs.focus = swd_name_inputs.pet_name;",
        0xc9694: load("r0", "family_name"),
        0xc969c: store("focus", "r3"),
    },
}


def port_name_inputs(lifted, module, got):
    regions = menu_array_regions(module, got, NAME_INPUT_BINDINGS)
    for shard, edits in NAME_INPUT_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        start = source.index("\n", source.rindex("#include ")) + 1
        additions = '#include "swd_menu_state.h"\n'
        if shard == 25:
            additions += "\nSwdNameInputs swd_name_inputs;\n"
        write_changed(path, (source[:start] + additions + source[start:]).encode("utf-8"))
    return regions
