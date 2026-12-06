"""Move the primary role records to source-owned typed storage."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ARRAY = "swd_main_roles"
ROLE_STORAGE_BINDINGS = {
    0xdffd4: (
        "MainRole", ARRAY, 0xf0,
        ((0xa7d54, 0xa7cf2), (0xa7ff0, 0xa7f36), (0xa8150, 0xa8076),
         *((pc, SWD_GOT_BASE) for pc in (0x5bd40, 0x68888, 0x75720, 0x758d8, 0x76314, 0x764a8,
                                         0x76d64, 0x9a344, 0x9b9b4, 0xa1654, 0xa1dd8, 0xa5c0c,
                                         0xa7e48, 0xadcc8, 0xb1544, 0xb3700, 0xb41a0, 0xb74b4,
                                         0xbeea4, 0xccfc4))),
    ),
}

ROLE_FIELDS = {
    0: "experience", 4: "hp", 6: "mp", 8: "tp", 0xa: "max_hp", 0xc: "max_mp", 0xe: "max_tp",
    **{0x10 + 2 * index: f"attributes[{index}]" for index in range(8)},
    0x20: "next_level_experience", 0x24: "status", 0x26: "battle_base_attributes[0]",
    0x28: "battle_base_attributes[1]", 0x2c: "level", 0x37: "primary_attribute",
}
SIGNED_ROLE_FIELDS = {4, 6, 8, 0xa, 0xc, 0xe, 0x24, 0x37}

BASE = re.compile(r"^  (/\*[0-9a-f]+\*/ r\d+ = )\(B \+ 0x129f04u\) /\* MainRole \*/;\n", re.M)
DISPLACEMENT = re.compile(r"^  /\*[0-9a-f]+\*/ /\* =[0-9a-f]+ \*/ r\d+ = 0xfffff2fcu;\n", re.M)


def read_field(op, field):
    if op == "LDS8" or op == "LDS16":
        return f"(uint32_t)(int32_t){field}"
    if op == "LD8" or op == "LD16":
        return f"(uint{op[2:]}_t){field}"
    return field


def role_field_edits(source, offsets):
    """Use field names at established role-record receivers and field subranges."""
    edits = {}
    for pc, bias in offsets.items():
        match = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
        if match is None:
            raise ValueError(f"Missing player attribute instruction at {pc:#x}")

        def field(register, offset):
            address = register if not bias else f"{register} - {bias:#x}u"
            return f"((SwdManData*)(m + ({address})))->{ROLE_FIELDS[int(offset, 16) + bias]}"

        def write_field(access):
            signed = int(access[3], 16) + bias in SIGNED_ROLE_FIELDS
            value_type = f"{'int' if signed else 'uint'}{access[1]}_t"
            return f"{field(access[2], access[3])} = ({value_type}){access[4]}"

        code = re.sub(r"\b(LDS?(?:8|16|32))\(\((r\d+) \+ (0x[0-9a-f]+)u\)\)",
                      lambda access: read_field(access[1], field(access[2], access[3])), match[1])
        code = re.sub(r"\bST(8|16|32)\(\((r\d+) \+ (0x[0-9a-f]+)u\), (r\d+)\)",
                      write_field, code)
        if code == match[1]:
            raise ValueError(f"Unrecognized player field access at {pc:#x}")
        edits[pc] = code
    return edits


TYPED_FIELDS = {
    13: dict.fromkeys((
        0x75530, 0x7559e, 0x755a0, 0x755ba, 0x755c0, 0x755c8, 0x755ca, 0x755e4, 0x755ec, 0x755f2,
        0x755f6, 0x755f8, 0x75616, 0x75620, 0x75626, 0x75630, 0x75648, 0x7565c, 0x7566e, 0x75674,
        0x7568c, 0x75690, 0x75696, 0x757f8, 0x757fc, 0x757fe, 0x7582a, 0x7583e, 0x75850, 0x75852,
        0x75856, 0x7585e, 0x75864, 0x75876, 0x75878, 0x7587a, 0x75886, 0x75888, 0x75896, 0x76738,
        0x7674c, 0x76760, 0x76774, 0x76786, 0x76798, 0x767aa, 0x767fe, 0x76878, 0x76884,
        0x76960, 0x769e4, 0x76a8a, 0x76b1e, 0x76b9c, 0x76c20,
    ), 0) | dict.fromkeys((0x7569c, 0x756a2, 0x756be, 0x756c2, 0x756ca, 0x7589a, 0x7589c, 0x758a4,
                          0x758bc, 0x758c2, 0x758c6, 0x768cc), 0x18) |
          dict.fromkeys((0x75810, 0x75828, 0x7582c, 0x7583c, 0x75840, 0x7584e, 0x76898, 0x7689a), 8) |
          dict.fromkeys((0x768a0, 0x768d6, 0x768d8), 0x10),
    21: dict.fromkeys((0xa17a0, 0xa17aa, 0xa17ea, 0xa17ee, 0xa1820, 0xa1824, 0xa1796, 0xa18ae,
                       0xa18e4, 0xa191c, 0xa1922, 0xa194e, 0xa1954, 0xa1978, 0xa197e, 0xa19aa,
                       0xa19dc, 0xa1a00, 0xa1a24, 0xa1a48), 0),
    23: dict.fromkeys((0xa7f42, 0xa7f46, 0xa7f5a, 0xa7f5e, 0xa7f78, 0xa7f80,
                       0xa7fb2, 0xa7fb6, 0xa7fca, 0xa7fce, 0xa7fe0, 0xa7fe4, 0xa8090), 0),
    24: dict.fromkeys((0xad812, 0xad816, 0xada28, 0xada2c, 0xadabe, 0xadae0, 0xadae4, 0xadb22,
                       0xadb4c, 0xadb50, 0xadb72, 0xadba4, 0xadbea, 0xadc0c, 0xadc10,
                       0xadc7a, 0xadc9a, 0xadc9e), 0),
    25: dict.fromkeys((0xb3db4, 0xb3dfa, 0xb3e3a, 0xb3e7a), 0),
    27: dict.fromkeys((0xbe6b8, 0xbe6ba, 0xbe6be, 0xbe6c0, 0xbe6c4, 0xbe6ca, 0xbe6ce, 0xbe6d8,
                       0xbe6dc, 0xbe6e4, 0xbe6e6, 0xbe6f0, 0xbe6f8, 0xbe6fa, 0xbe704, 0xbe714,
                       0xbe72c, 0xbe736, 0xbe738, 0xbe742, 0xc2a1c, 0xc2a20, 0xc2a2c), 0) | {0xbe712: 0x20},
}


def effect_call(resume, index):
    return (f"r14 = B + {resume | 1:#x}u; CALL_WITH_OUTPUT(swd_apply_role_item_effect, "
            f"B + 0xb6859u, B + {resume | 1:#x}u, &{ARRAY}[{index}]);")


EDITS = {
    9: {
        **dict.fromkeys((0x5b83c, 0x5b848, 0x5b86c, 0x5b874, 0x5b87c), ""),
        0x5b886: "r14 = B + 0x5b88bu; RC_DIRECT_CALL(B + 0x7e6e9u, B + 0x5b88bu, "
                 f"swd_f_0007e6e8_body(s, &swd_party_placements[r6], &swd_role_battle_progress[r2], &{ARRAY}[r2]));",
    },
    11: {
        **dict.fromkeys((0x68086, 0x6808a, 0x6808e), ""),
        0x68092: f"r1 = {ARRAY}[r2].level;",
    },
    13: {
        **dict.fromkeys((0x75486, 0x7548a, 0x7548e, 0x754bc, 0x754c0, 0x75750, 0x75756,
                         0x7609c, 0x7609e, 0x760a4, 0x760ac, 0x760b0, 0x76270, 0x76276,
                         0x7642e, 0x76436, 0x7643e), ""),
        0x75492: f"r3 = {ARRAY}[r0].level;",
        0x754c4: f"r1 = {ARRAY}[r12].experience;",
        0x754c8: f"r3 = swd_game_offset(&{ARRAY}[r12]);",
        0x7550c: "r7 = LD32(sp + 0x24u);\n"
                 "swd_capture_role_level_stats(&swd_previous_level_stats, (const SwdManData*)(m + r7));",
        0x75758: f"r6 = swd_game_offset(&{ARRAY}[r0]);",
        0x7575c: f"r10 = {ARRAY}[r0].level;",
        0x757b4: "swd_capture_role_level_stats(&swd_previous_level_stats, (const SwdManData*)(m + r6));",
        0x7580c: "((SwdManData*)(m + r6))->experience = r2;\nr0 += 8u;",
        0x760b6: f"r1 = {ARRAY}[r1].level;",
        0x7627a: f"r1 = {ARRAY}[r2].experience;",
        0x76280: f"{ARRAY}[r2].experience = r1;",
        0x76446: f"r3 = {ARRAY}[r3].level;",
    },
    15: {
        **dict.fromkeys((0x7e6f6, 0x7e708, 0x7e774, 0x7e776, 0x7e77c, 0x7e77e, 0x7e780, 0x7e784,
                         0x7e786, 0x7e78a, 0x7e78e, 0x7e792, 0x7e796, 0x7e79a, 0x7e79e, 0x7e7a0,
                         0x7e7a2, 0x7e7a4, 0x7e7aa, 0x7e7b2, 0x7e7b4, 0x7e7b6, 0x7e7ba), ""),
        0x7e77a: "((SwdBattleRole*)(m + r4))->party->copy = *role_data;",
        0x7e7c0: "((SwdBattleRole*)(m + r4))->party->active = role_data;",
    },
    20: {
        **dict.fromkeys((0x99dd8, 0x99dde, 0x99de0, 0x99df0, 0x99df2, 0x99df6, 0x99dfa, 0x99dfe,
                         0x99e02, 0x99e06, 0x9b5ac, 0x9b5b2), ""),
        0x99de2: f"r14 = B + 0x99de7u; swd_memory_move({ARRAY}, m + r1, sizeof(SwdManData) * SWD_MENU_MEMBER_CAPACITY);",
        0x99dee: "for (unsigned i = 0; i < SWD_MENU_MEMBER_CAPACITY; ++i) {\n"
                 f"  {ARRAY}[i].battle_base_attributes[0] = 0;\n  {ARRAY}[i].battle_base_attributes[1] = 0;\n}}",
        0x9b5b6: f"r14 = B + 0x9b5bbu; swd_memory_move(m + r0, {ARRAY}, sizeof(SwdManData) * SWD_MENU_MEMBER_CAPACITY);",
    },
    21: {
        **dict.fromkeys((0xa0fdc, 0xa0fe2, 0xa0fe4, 0xa0ffa, 0xa114e, 0xa1160), ""),
        0xa1000: "r5 = r14;",
        **{pc: f"{register} = (uint32_t)(int32_t){ARRAY}[r5].{field};" for pc, register, field in (
            (0xa1018, "r3", "hp"), (0xa101c, "r1", "max_hp"), (0xa105e, "r3", "mp"), (0xa1062, "r1", "max_mp"),
            (0xa1098, "r3", "tp"), (0xa109c, "r1", "max_tp"), (0xa1198, "r2", "hp"), (0xa119c, "r3", "max_hp"),
            (0xa11c8, "r2", "mp"), (0xa11cc, "r3", "max_mp"), (0xa11ee, "r2", "tp"), (0xa11f2, "r3", "max_tp"),
            (0xa1224, "r3", "status"),
        )},
        0xa113a: f"r1 = {ARRAY}[r5].level;",
        0xa1152: f"r3 = {ARRAY}[r6].experience;",
        0xa1166: f"r2 = {ARRAY}[r5].level;",
        0xa116a: f"r3 = {ARRAY}[r6].experience;",
    },
    22: {0xa5bb0: "", 0xa5bb4: f"r2 = {ARRAY}[0].level;"},
    23: dict.fromkeys((0xa7cec, 0xa7cee, 0xa7f24, 0xa7f32, 0xa8064, 0xa8072), ""),
    24: {
        **dict.fromkeys((0xad9c2, 0xad9c4, 0xad9c8, 0xb11f8, 0xb11fa, 0xb11fe,
                         0xb141c, 0xb141e, 0xb1452, 0xb1454, 0xb148e, 0xb1490, 0xb149e), ""),
        0xad9cc: effect_call(0xad9d0, "r0"),
        0xb1202: effect_call(0xb1206, "r0"),
        0xb1420: effect_call(0xb1424, "3"),
        0xb1456: effect_call(0xb145a, "2"),
        0xb1492: effect_call(0xb1496, "1"),
        0xb14a0: effect_call(0xb14a4, "0"),
    },
    29: {
        **dict.fromkeys((0xccb7a, 0xccb82, 0xccb88, 0xccb96, 0xccba4), ""),
        **{pc: f"r14 = B + {pc + 5:#x}u; swd_load_role_template(&{ARRAY}[{index}], m + r1);"
           for index, pc in enumerate((0xccb84, 0xccb92, 0xccba0, 0xccbae))},
    },
}


def port_battle_role_loader(source):
    source = source.replace("SwdManData2* progress) {", "SwdManData2* progress, SwdManData* role_data) {", 1)
    source = source.replace("sp -= sizeof(output) + sizeof(progress);",
                            "sp -= sizeof(output) + sizeof(progress) + sizeof(role_data);", 1)
    source = source.replace("  memcpy(sp + sizeof(output), &progress, sizeof(progress));\n",
                            "  memcpy(sp + sizeof(output), &progress, sizeof(progress));\n"
                            "  memcpy(sp + sizeof(output) + sizeof(progress), &role_data, sizeof(role_data));\n", 1)
    source = source.replace("sp + 36u + sizeof(output) + sizeof(progress));",
                            "sp + 36u + sizeof(output) + sizeof(progress) + sizeof(role_data));", 1)
    return source.replace("  swd_f_0007e6e8_body(s, output, progress);",
                          "  SwdManData* role_data;\n"
                          "  memcpy(&role_data, s->stack + 0x30u + sizeof(output) + sizeof(progress), sizeof(role_data));\n"
                          "  swd_f_0007e6e8_body(s, output, progress, role_data);", 1)


def port_role_item_effect(source):
    start = source.index("void swd_f_000b6858(rc_state *s) {")
    end = source.index("\n}\n", start) + 2
    effect = source[start:end]
    effect = effect.replace(
        "void swd_f_000b6858(rc_state *s) {",
        "void swd_f_000b6858(rc_state *s) {\n  swd_apply_role_item_effect(s, NULL);\n}\n\n"
        "void swd_apply_role_item_effect(rc_state *s, SwdManData* role) {", 1,
    ).replace(
        "  if (rc_entry_offset(s, B) != 0xb6858u) switch",
        "  if (rc_entry_offset(s, B) != 0xb6858u) memcpy(&role, sp + 0x14u, sizeof(role));\n"
        "  if (rc_entry_offset(s, B) != 0xb6858u) switch", 1,
    )
    effect = replace_instructions(effect + "\n", {
        0xb685c: "if (!role) role = (SwdManData*)(m + r0);",
        0xb685e: "sp -= 0x14u + sizeof(role);\nmemcpy(sp + 0x14u, &role, sizeof(role));",
        0xb68da: "sp += 0x14u + sizeof(role);",
        0xb6a16: "sp += 0x14u + sizeof(role);",
    }).rstrip("\n")
    effect = re.sub(r"\b(LDS?16)\(\(r4 \+ (0x[0-9a-f]+)u\)\)",
                    lambda access: read_field(access[1], f"role->{ROLE_FIELDS[int(access[2], 16)]}"), effect)
    def store_field(access):
        offset = int(access[1], 16)
        value_type = "int16_t" if offset in SIGNED_ROLE_FIELDS else "uint16_t"
        return f"role->{ROLE_FIELDS[offset]} = ({value_type}){access[2]}"

    effect = re.sub(r"\bST16\(\(r4 \+ (0x[0-9a-f]+)u\), (r\d+)\)", store_field, effect)
    return source[:start] + effect + source[end:]


def port_main_role_storage(lifted, module, got):
    regions = menu_array_regions(module, got, ROLE_STORAGE_BINDINGS)
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        shard = int(path.stem.rsplit("_", 1)[1])
        source = path.read_text(encoding="utf-8")
        edits = dict(EDITS.get(shard, ()))
        edits.update(role_field_edits(source, TYPED_FIELDS.get(shard, {})))
        if shard == 15:
            source = port_battle_role_loader(source)
        if shard == 25:
            source = port_role_item_effect(source)
        if shard == 30:
            source = source.replace("(SwdManData*)(m + B + 0x129f04u)", ARRAY)
        source = replace_instructions(source, edits)
        source = BASE.sub(rf"\g<1>swd_game_offset({ARRAY});\n", source)
        source = DISPLACEMENT.sub("", source)
        if re.search(r"\b(?:0x129f04u|0xfffff2fcu|MainRole)\b", source):
            raise ValueError(f"Legacy player storage in {path.name}")
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace(
        "struct SwdManData2;\n", "struct SwdManData;\nstruct SwdManData2;\n", 1,
    ).replace(
        "struct SwdManData2* progress);", "struct SwdManData2* progress, struct SwdManData* role_data);", 1,
    ).replace(
        "void swd_f_000b6858(rc_state *s);\n",
        "void swd_f_000b6858(rc_state *s);\nvoid swd_apply_role_item_effect(rc_state *s, struct SwdManData* role);\n",
        1,
    )
    write_changed(path, source.encode("utf-8"))
    return regions
