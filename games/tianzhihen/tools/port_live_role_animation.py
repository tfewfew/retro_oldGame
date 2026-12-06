"""Use the embedded native animation of each live map role."""

import re

from port_events import replace_instructions
from port_role_animation_receiver import FIELDS
from source_inputs import write_changed


READ = re.compile(r"\b(LDS?(?:8|16|32))\(\((r\d+) ([+\-]) (0x[\da-f]+)u\)\)")
WRITE = re.compile(r"\b(ST(?:8|16|32))\(\((r\d+) ([+\-]) (0x[\da-f]+)u\), (r\d+)\);")
START = 0x40


# Original instruction sites that access an embedded live-role animation.
LIVE_ANIMATION_FIELDS = {
    7: {
        (0x0, False): (0x53e92, 0x5473a,),
        (0x8, False): (0x53e8e, 0x54130, 0x54484, 0x54508, 0x54736, 0x54a40, 0x54a8e, 0x54af2, 0x54b26,),
        (0x8, True): (0x53e7a, 0x5414e, 0x5448e, 0x544a0, 0x54722, 0x54a4c, 0x54afe,),
        (0xc, False): (0x54132, 0x544b0,),
        (0x20, True): (0x54a50, 0x54afc,),
        (0x2c, False): (0x53046, 0x53080, 0x530f8, 0x5325e, 0x532ba, 0x535c2, 0x53e2e, 0x546da,),
        (0x30, False): (0x53048, 0x53074, 0x53100, 0x5326e, 0x532c0, 0x535c8, 0x53e36, 0x546dc,),
        (0x34, False): (0x53dd0, 0x53e96, 0x544a4, 0x5473e, 0x549ca, 0x54a46, 0x54a96, 0x54af6, 0x54b2a,),
        (0x34, True): (0x53e78, 0x54720, 0x54a58, 0x54b02,),
        (0x38, False): (0x544a2,),
        (0x3c, True): (0x54a54, 0x54b00,),
        (0x44, True): (0x53e7c, 0x5413c, 0x544ac, 0x544bc, 0x54724, 0x54a5c, 0x54af8,),
    },
    19: {
        (0x0, False): (0x97f42, 0x98250, 0x98312, 0x9836e, 0x98448, 0x985c6,),
        (0x0, True): (0x97f0c,),
        (0x8, False): (0x97f3e, 0x9824c, 0x9830e, 0x9836a, 0x98444, 0x985c2,),
        (0x8, True): (0x97c16, 0x97c6c, 0x97f1a, 0x982f8,),
        (0x2c, False): (0x9799a, 0x97a74, 0x97c1e,),
        (0x30, False): (0x979a6, 0x97a76, 0x97c2c,),
        (0x34, False): (0x97e70, 0x97f46, 0x98254, 0x98316, 0x98372, 0x9844c, 0x985ca,),
        (0x34, True): (0x97f26, 0x98354,),
    },
    20: {
        (0x0, False): (0x98c54, 0x98c6e, 0x98cae, 0x9b54e,),
        (0x8, False): (0x98caa, 0x9b55e,),
        (0x8, True): (0x989b8, 0x989d8, 0x98b3e,),
        (0x2c, False): (0x9897c, 0x98a26,),
        (0x30, False): (0x9897e, 0x98a2a,),
        (0x34, False): (0x98b4a, 0x98cb2, 0x9b56e,),
        (0x34, True): (0x98b4c, 0x98bc6,),
    },
    21: {
        (0x0, False): (0xa0bfc,),
    },
    24: {
        (0x0, False): (0xb0e8c,),
        (0x34, False): (0xb0b28,),
    },
    26: {
        (0x0, True): (0xbb004, 0xbb2f4, 0xbb8e8, 0xbb988,),
        (0x8, True): (0xbb2fc, 0xbb992,),
        (0x10, True): (0xbb00e, 0xbb8ee, 0xbb98c,),
        (0x14, True): (0xbb024, 0xbb900, 0xbb98e,),
        (0x4c, True): (0xbb014, 0xbb8f0,),
        (0x90, True): (0xbb334,),
    },
    27: {
        (0x0, False): (0xbbfcc, 0xbc23e, 0xbc27e, 0xbcf5e, 0xbd304, 0xbdb84, 0xbfa10, 0xc1e58, 0xc1e82,
                       0xc1eb2, 0xc21da, 0xc295a, 0xc2b12, 0xc2b7a, 0xc2c10, 0xc2c6c, 0xc3066, 0xc3088,),
        (0x0, True): (0xbc66c, 0xc0246,),
        (0x8, False): (0xbbc60, 0xbbdac, 0xbbfc8, 0xbc052, 0xbc114, 0xbc23a, 0xbc252, 0xbc282, 0xbcf48,
                       0xbd300, 0xbdb7c, 0xbfa0c, 0xc1d60, 0xc1e54, 0xc1e7e, 0xc1eae, 0xc21d4, 0xc2956,
                       0xc2b0e, 0xc2b78, 0xc2c0c, 0xc2c6a, 0xc3062, 0xc3086,),
        (0x8, True): (0xbbfb4, 0xbc120, 0xbc264, 0xbc67e, 0xbd720, 0xc03c2, 0xc09dc, 0xc276a, 0xc2b32,
                      0xc2bc0, 0xc2e9c,),
        (0xc, True): (0xbecf6, 0xbf844, 0xc23f8,),
        (0x10, False): (0xbbe00,),
        (0x14, False): (0xbbe10,),
        (0x1c, False): (0xc2b28,),
        (0x20, False): (0xc2762, 0xc2b2e, 0xc2e96,),
        (0x20, True): (0xbc122, 0xbc260, 0xbd4ac, 0xc05da, 0xc2770, 0xc2eac,),
        (0x2c, False): (0xbbcec, 0xbbf7c, 0xbc3d2, 0xbc5a6, 0xbcada, 0xc0384, 0xc038c,),
        (0x30, False): (0xbbcee, 0xbbf7e, 0xbc3d6, 0xbc5b0, 0xbcade, 0xc0386, 0xc0392,),
        (0x34, False): (0xbbfd0, 0xbc11a, 0xbc242, 0xbc256, 0xbc286, 0xbcf32, 0xbd308, 0xbdb8a, 0xbfa14,
                        0xc1d6a, 0xc1e5c, 0xc1e86, 0xc1eb6, 0xc21e0, 0xc295e, 0xc2b16, 0xc2b84, 0xc2c14,
                        0xc2c76, 0xc306a, 0xc3092,),
        (0x34, True): (0xbbfb2, 0xbc134, 0xbc25c, 0xbc690, 0xbc91e, 0xbef70, 0xc03c0, 0xc03c8, 0xc27b6,
                       0xc2b34, 0xc2ea4,),
        (0x38, True): (0xbecf8, 0xbf846, 0xc23fe,),
        (0x3c, False): (0xc27ae, 0xc2b30, 0xc2e9e,),
        (0x3c, True): (0xbc124, 0xbc262, 0xbd4b0, 0xc05dc, 0xc27bc, 0xc2eae,),
        (0x40, False): (0xbf508,),
        (0x42, True): (0xbdb16,),
        (0x44, True): (0xbbfb6, 0xbc11c, 0xbc266, 0xbdb12, 0xbdb62, 0xbe2ae, 0xbef72, 0xc027c, 0xc0312,
                       0xc03da, 0xc062a, 0xc09de, 0xc0d5e,),
        (0x48, False): (0xbf774, 0xc01b4,),
        (0x48, True): (0xbc6f0, 0xbc744, 0xbcaba, 0xbd76a, 0xbf77e, 0xc01c0, 0xc02fc, 0xc0624, 0xc2506,
                       0xc2c42,),
        (0x4a, False): (0xbbdf6,),
        (0x4c, False): (0xbbdf2,),
        (0x58, True): (0xbdb4a,),
    },
    28: {
        (0x0, False): (0xc6130, 0xc661e, 0xc66be,),
        (0x8, False): (0xc66c4,),
        (0x10, False): (0xc6182,),
        (0x18, False): (0xc6132,),
        (0x34, False): (0xc66ca,),
        (0x4a, False): (0xc613c,),
        (0x4c, False): (0xc6140,),
    },
    29: {
        (0x0, False): (0xc8164, 0xc836c, 0xc9c44, 0xc9d82, 0xca282,),
        (0x0, True): (0xca13e,),
        (0x8, False): (0xc9c3c, 0xc9d7c, 0xca27e,),
        (0x8, True): (0xca156,),
        (0x10, False): (0xc8204, 0xc84ce, 0xc850c, 0xc855e, 0xc862c,),
        (0x14, False): (0xc821c, 0xc82de, 0xc84d2, 0xc851a, 0xc8562, 0xc85ca, 0xc8644,),
        (0x18, False): (0xc8186,),
        (0x2c, False): (0xc9d3c, 0xca5e2, 0xca6ea,),
        (0x30, False): (0xc9d40, 0xca5fa, 0xca6dc,),
        (0x34, False): (0xc9c4a, 0xc9d86, 0xca052, 0xca286,),
        (0x34, True): (0xc9ada, 0xc9bec, 0xca162,),
        (0x44, False): (0xc9a8a, 0xc9bc2,),
        (0x44, True): (0xca17a,),
        (0x48, True): (0xca138,),
        (0x4a, False): (0xc8494,),
        (0x4c, False): (0xc817c,),
        (0x58, False): (0xc8170,),
        (0x58, True): (0xc84ae,),
        (0x90, False): (0xc81be,),
        (0x91, False): (0xc81c8,),
        (0x91, True): (0xc834c,),
        (0x92, False): (0xc81da,),
        (0x97, False): (0xc9a94,),
    },
    30: {
        (0x0, True): (0xce54e, 0xced96,),
        (0x8, False): (0xcd9ca,),
        (0x8, True): (0xcd9b0, 0xce556, 0xceda4,),
        (0x20, False): (0xcd9aa,),
        (0x20, True): (0xcd97e, 0xcd996,),
        (0x2c, False): (0xcf2e8,),
        (0x30, False): (0xcf2ea,),
        (0x34, False): (0xcd9d4,),
        (0x34, True): (0xcd9b8, 0xce56c, 0xcedb2,),
        (0x3c, False): (0xcd9b2,),
        (0x3c, True): (0xcd980, 0xcd99c,),
        (0x44, True): (0xcd9a0,),
        (0x48, True): (0xcd956,),
        (0x90, True): (0xce55e,),
        (0x92, True): (0xce566,),
    },
}

ADVANCE = {
    7: (0x53e80, 0x54728, 0x54a64, 0x54b06,),
    19: (0x97f2e, 0x97f92, 0x9823a, 0x982fc, 0x98358, 0x98432,),
    20: (0x98c4e,),
    27: (0xbbfba, 0xbc136, 0xbc26a, 0xbd2e8, 0xbdb1a, 0xbdb66, 0xc01c6, 0xc0280, 0xc0316, 0xc03de,
         0xc062e, 0xc2af6, 0xc2b64, 0xc2bc2, 0xc2c56, 0xc2eb0,),
    29: (0xc9b02, 0xc9bf6, 0xc9c2e, 0xca26c,),
    30: (0xcd982,),
}


SPECIAL = {
    7: {
        0x54a84: "r3 = swd_map_role_from_original_address(B, r6 + r14 - 0x40u)->animation.file_id;",
        0x54b1e: "r2 = swd_map_role_from_original_address(B, r3 - 0x20u)->actor_id;",
        0x54b20: "r3 = swd_map_role_from_original_address(B, r8 + r14 - 0x40u)->animation.file_id;",
    },
    26: {
        **dict.fromkeys((0xbafa6, 0xbafac, 0xbafb6, 0xbafc0,
                         0xbb2ce, 0xbb2d2, 0xbb2d8, 0xbb2da, 0xbb366), ""),
        0xbafc4: "r5 = swd_map_role_original_address(B, &swd_map_objects.roles[r5]);",
        0xbafd0: "r14 = B + 0xbafd5u;\n"
                 "swd_map_role_from_original_address(B, r5)->animation = (SwdActData){0};",
        0xbafd6: "r14 = B + 0xbafdbu;\n"
                 "swd_reset_animation_high_part(&swd_map_role_from_original_address(B, r5)->animation);\n"
                 "r2 = UINT32_MAX; r3 = 0; NZ(r3);",
        0xbb86a: "r14 = B + 0xbb86fu;\n"
                 "swd_map_role_from_original_address(B, r4)->animation = (SwdActData){0};",
        0xbb870: "r14 = B + 0xbb875u;\n"
                 "swd_reset_animation_high_part(&swd_map_role_from_original_address(B, r4)->animation);\n"
                 "r2 = UINT32_MAX; r3 = 0; NZ(r3);",
        0xbb2de: "r0 = swd_map_role_original_address(B, &swd_map_objects.roles[r0]);",
    },
    27: {
        0xc046a: "swd_map_role_from_original_address(B, r6 + r3 - 0x40u)->animation.file_id = r2;",
        0xc11ec: "r6 = r2 * r3 + r6; r9 = swd_map_role_from_original_address(B, r6)->animation.action_id;",
        0xc1d5e: "r3 = swd_map_role_from_original_address(B, r6 + r5 - 0x40u)->animation.file_id;",
        0xc2b2c: "swd_map_role_from_original_address(B, r6 + r3 - 0x40u)->animation.file_id = r2;",
        0xc2b36: "r14 = B + 0xc2b3bu;\n"
                 "swd_reset_animation_high_part(&swd_map_role_from_original_address(B, r5 - 0x40u)->animation);\n"
                 "r2 = UINT32_MAX; r3 = 0; NZ(r3);",
    },
    28: {
        0xc60fc: "",
        0xc51e4: "",
        0xc51ea: "r14 = B + 0xc51efu;\n"
                 "CALL_WITH_OUTPUT(swd_advance_animation, B + 0x51629u, B + 0xc51efu, "
                 "&swd_map_objects.roles[r3].animation);",
        0xc5212: "",
        0xc5216: "r6 = swd_map_objects.roles[r3].animation.action_id;",
        0xc521a: "r5 = swd_map_objects.roles[r3].animation.sequence_id;\n"
                 "r3 = swd_map_objects.roles[r3].animation.file_id;",
        0xc521e: "",
        0xc6944: "",
        0xc6958: "r3 = role->animation.draw_flags;",
        0xc6970: "r3 = (uint32_t)role->animation.offset_x;",
        0xc6972: "r2 = (uint32_t)role->animation.offset_y;",
    },
    30: {
        **dict.fromkeys((0xce522, 0xce526, 0xce530, 0xce668, 0xce66e, 0xce670, 0xce67c), ""),
        0xce538: "r12 = swd_map_role_original_address(B, &swd_map_objects.roles[r2]);",
        0xcd514: "r3 = animation->file_id;",
        0xcd52e: "r5 = animation->action_id;",
        0xcd530: "r6 = animation->sequence_id;",
        0xcd534: "r3 = animation->file_id;",
        0xcd9cc: "r3 = swd_map_objects.roles[r9].animation.file_id;",
        0xce562: "rc_st16(swd_map_role_from_original_address(B, r12)->animation.state_5a + 0xcu, r2);",
    },
}


def port_role_shadow_receiver(source):
    declaration = "void swd_f_000c693c(rc_state *s) {"
    receiver = "void swd_draw_map_role_shadow(rc_state *s, const SwdMapRole* role) {"
    continuation = """void swd_f_000c693c(rc_state *s) {
  swd_draw_map_role_shadow(s, NULL);
}

"""
    source = source.replace(declaration, receiver, 1)
    marker = "/* _Z17ClearScreenBorderPv */\n"
    return source.replace(marker, continuation + marker, 1)


def live_animation_field(source, pc, offset, write):
    instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
    if instruction is None:
        raise ValueError(f"Missing live map-role animation instruction at {pc:#x}")

    def named_field(match):
        opcode, register, operator, displacement, *values = match.groups()
        width = int(re.search(r"\d+", opcode)[0])
        field = FIELDS[width, offset]
        adjustment = (1 if operator == "+" else -1) * int(displacement, 16) - START - offset
        receiver = register
        if adjustment:
            receiver += f" {'+' if adjustment > 0 else '-'} {abs(adjustment):#x}u"
        role = ("role" if 0xc60f8 <= pc < 0xc61a4 or 0xc8118 <= pc < 0xc8680 else
                f"swd_map_role_from_original_address(B, {receiver})")
        member = f"{role}->animation.{field}"
        if write:
            integer = "int32_t" if field in ("offset_x", "offset_y") else f"uint{width}_t"
            return f"{member} = ({integer}){values[0]};"
        if opcode.startswith("LDS"):
            return f"(uint32_t)(int32_t)(int{width}_t){member}"
        return f"(uint32_t){member}"

    updated, count = (WRITE if write else READ).subn(named_field, instruction[1])
    if count != 1:
        raise ValueError(f"Unexpected map-role animation access at {pc:#x}")
    return updated


def port_live_role_animation(lifted):
    for shard in sorted(LIVE_ANIMATION_FIELDS.keys() | ADVANCE.keys() | SPECIAL.keys()):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        edits = dict(SPECIAL.get(shard, {}))
        for (offset, write), sites in LIVE_ANIMATION_FIELDS.get(shard, {}).items():
            for pc in sites:
                edits[pc] = live_animation_field(source, pc, offset, write)
        for pc in ADVANCE.get(shard, ()):
            return_pc = pc + 5
            edits[pc] = (f"r14 = B + {return_pc:#x}u;\n"
                         f"CALL_WITH_OUTPUT(swd_advance_animation, B + 0x51629u, B + {return_pc:#x}u, "
                         "&swd_map_role_from_original_address(B, r0 - 0x40u)->animation);")
        source = replace_instructions(source, edits)
        if shard == 7:
            source = source.replace("ST32(r4 + 0x74u, step.facing);",
                                    "swd_map_role_from_original_address(B, r4)->animation.sequence_id = step.facing;", 1)
        if shard == 28:
            source = port_role_shadow_receiver(source)
        write_changed(path, source.encode("utf-8"))
