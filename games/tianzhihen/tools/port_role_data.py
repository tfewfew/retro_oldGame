"""Port the owned and active battle record pointers in ROLE."""
import re

from port_events import replace_instructions


# Word accesses to ROLE's first, second and fourth slots, traced through
# member receivers and the indexed manrole and msrole arrays.
ROLE_DATA_SITES = {
    "party_copy": (
        0x7e77a, 0x7e7be, 0x7e7e6, 0x7e7f0, 0x7e860, 0x7e92c, 0x7e944, 0x7e94e, 0x7e958,
        0x7e962, 0x7e96c, 0x7e978, 0x7e988, 0x7e99c, 0x7ea0a, 0x7ea22, 0x7ea2c, 0x7ea36,
        0x7ea40, 0x7ea4a, 0x7ea5c, 0x7ea68, 0x7eb24, 0x7eb44, 0x7eb5c, 0x7eb74, 0x7eb8c,
        0x7eba4, 0x7ebb2, 0x7ebcc, 0x7ebdc, 0x7ebea, 0x7ec82, 0x7ec8c, 0x7ec96, 0x7eca0,
        0x7ecb2, 0x7ecc2, 0x7ece6, 0x7ed06, 0x7ed0e, 0x7ed32, 0x7ed52, 0x7ed6a, 0x7eda6,
        0x7edd8, 0x7efca, 0x7efe4, 0x7f006, 0x7f0f2, 0x7f0fe, 0x7f10a, 0x7f116, 0x7f122,
        0x7f12e, 0x7f140, 0x7f148, 0x7f15a, 0x7f162, 0x7f17e, 0x7f198, 0x7f1ae, 0x7f1c4,
        0x7f3ec, 0x7f45a, 0x7f4ce, 0x7fc26, 0x80e80, 0x8233a, 0x851f0, 0x851fa, 0x8567c,
        0x8573e, 0x85800, 0x858a6, 0x85944, 0x85baa, 0x85d02, 0x85dc4, 0x85ed0, 0x85f40,
        0x85f7c, 0x85fcc, 0x85fe2, 0x86068, 0x860a6, 0x864e6, 0x86508, 0x8652c, 0x86550,
        0x86572, 0x899a8, 0x8b456, 0x8b45e, 0x8b466, 0x8ca8c, 0x90bd6, 0x90bde, 0x90be6,
        0x90bf0, 0x94b58, 0x94dc6, 0x94dec, 0x94ed0, 0x94f02, 0x94f14, 0x94f26, 0x95094,
        0x956ea, 0x9570a, 0x95720, 0x95736, 0x95c06, 0x9665e, 0x967f2, 0x968b0, 0x96b38,
        0x96c14, 0x96c76, 0x96ede,
    ),
    "active_party_data": (
        0x7e7c0, 0x7e7f6, 0x7e808, 0x7e81a, 0x7e82c, 0x7e83e, 0x7e850, 0x7e86a, 0x7e9a2,
        0x7ea70, 0x7ebf0, 0x7eda8, 0x7edda, 0x7edee, 0x7ee72, 0x7eed4, 0x800d2, 0x80252,
        0x8025a, 0x803a8, 0x803f2, 0x805ba, 0x809d0, 0x809ea, 0x80a04, 0x80bdc, 0x80bea,
        0x8278a, 0x86012, 0x86034, 0x860a4, 0x860b2, 0x860d0, 0x860f0, 0x8622a, 0x86250,
        0x86282, 0x86290, 0x867ee, 0x899aa, 0x89acc, 0x8b3de, 0x8b3ea, 0x8b3f0, 0x8b3f6,
        0x8b3fc, 0x8b400, 0x8b42c, 0x8b43a, 0x8df8e, 0x8e0fa, 0x8f22c, 0x8f232, 0x8f244,
        0x8f24a, 0x8f25c, 0x8f270, 0x8fc24, 0x8fc2e, 0x8fc38, 0x90882, 0x908b2, 0x908d4,
        0x908f6, 0x90918, 0x9158e, 0x91c1a, 0x93fc4, 0x94310, 0x9431c, 0x944ec, 0x944f8,
        0x94546, 0x94552, 0x945a0, 0x945ac, 0x9460e, 0x9461a, 0x951a2, 0x951aa, 0x951ba,
        0x951c2, 0x951d2, 0x951da, 0x951ea, 0x951f8, 0x95206, 0x952ee, 0x95346, 0x9576c,
    ),
    "opponent_data": (
        0x7e8c0, 0x7e8c8, 0x7e8ce, 0x7e926, 0x7e942, 0x7e94c, 0x7e956, 0x7e960, 0x7e96a,
        0x7e976, 0x7e990, 0x7e99a, 0x7ea96, 0x7ea9e, 0x7eaa4, 0x7eb16, 0x7eba2, 0x7ebac,
        0x7ebca, 0x7ebe8, 0x85f50, 0x86934, 0x86a68, 0x86a6e, 0x86a7e, 0x86a84, 0x86ab4, 0x86ae8,
        0x86b1c, 0x86b24, 0x86b32, 0x86b44, 0x86b4a, 0x86b8e, 0x86bce, 0x86bd6, 0x86be4,
        0x870fe, 0x875fa, 0x8761e, 0x8765a, 0x87678, 0x8768e, 0x8772c, 0x87738, 0x8778a,
        0x877e8, 0x877fa, 0x8782a, 0x87848, 0x87876, 0x87b0e, 0x87b22, 0x87b38, 0x87b48,
        0x87b5c, 0x87b6e, 0x87b7a, 0x87b9c, 0x87bcc, 0x87bd4, 0x87bdc, 0x87be4, 0x87bec,
        0x87c08, 0x87c10, 0x87c18, 0x87c20, 0x87c28, 0x87c30, 0x87c44, 0x87c4c, 0x87c54,
        0x87c5c, 0x87c6c, 0x87c76, 0x87c90, 0x87cb6, 0x87cd4, 0x87ec8, 0x87ed0, 0x87f08,
        0x899b4, 0x89c6c, 0x8a682, 0x8b40a, 0x8b412, 0x8b470, 0x8b482, 0x8b48c, 0x8b4a0,
        0x8c744, 0x8cb24, 0x8fc06, 0x8fc1a, 0x8fe80, 0x901e4, 0x901f8, 0x9020a, 0x9021e,
        0x90244, 0x90298, 0x902a6, 0x902bc, 0x902c4, 0x90350, 0x90376, 0x9039c, 0x903ae,
        0x903bc, 0x903ce, 0x903dc, 0x904e8, 0x90a3a, 0x90a4c, 0x90a5e, 0x90a70, 0x90a82,
        0x91e22, 0x93dec, 0x93df6, 0x9468c, 0x94698, 0x946aa, 0x946b6, 0x946c8, 0x946d4,
        0x946e6, 0x946f2, 0x94704, 0x94710, 0x94c02, 0x95052, 0x95076, 0x950a8, 0x9524a,
        0x952a0, 0x952ae, 0x952ba, 0x952c6, 0x9591e, 0x95ae0, 0x95b1e, 0x95b5c, 0x95c3e,
        0x95c7a, 0x95cf2, 0x95d94, 0x95dba, 0x95e62, 0x95ed2, 0x95f14, 0x95f4e, 0x95fc6,
        0x96016, 0x96090, 0x960ee, 0x96112, 0x9612c, 0x96156, 0x961cc, 0x961de, 0x961f8,
        0x96224, 0x962a6, 0x962f0, 0x96338, 0x96364, 0x963e6, 0x97032, 0x9718a, 0x971e4,
        0x97322, 0x974c4, 0x974da,
    ),
}

OLD_SLOT = {"party_copy": "0", "active_party_data": "4", "opponent_data": "c"}
FIELDS = {pc: field for field, sites in ROLE_DATA_SITES.items() for pc in sites}
ACCESS = re.compile(r"^  /\*([0-9a-f]+)\*/ (.*)$")


# The copy cursor stays native for the entire copy. The original flag-setting
# increment fed no branch before the source-cursor comparison at 0x7e7a0.
NATIVE_PATHS = {
    0x7e77a: ("r2 = LD32((r4 + 0x0u));",
              "uint8_t* party_copy_cursor = (uint8_t*)&((SwdBattleRole*)(m + r4))->party->copy;"),
    0x7e784: ("r2 = ADDS(r2, 0x10u, 0);", "party_copy_cursor += 0x10u;"),
    **{pc: (f"ST32((r2 {offset}), {value});", f"ST32((party_copy_cursor {offset}), {value});")
       for pc, offset, value in (
           (0x7e78e, "- 0x10u", "r12"), (0x7e792, "- 0xcu", "r7"),
           (0x7e796, "- 0x8u", "r0"), (0x7e79a, "- 0x4u", "r1"),
           (0x7e7b4, "+ 0x4u", "r0"), (0x7e7b6, "+ 0x0u", "r12"), (0x7e7ba, "+ 0x8u", "r3"),
       )},
    0x7e7c0: ("ST32((r4 + 0x4u), r10);",
              "((SwdBattleRole*)(m + r4))->party->active = (SwdManData*)swd_game_pointer(m, r10);"),
    0x7e7be: ("r3 = LD32((r4 + 0x0u));", ""),
    0x7e7c6: ("r0 = LD16((r3 + 0x1eu));",
               "r0 = ((const SwdBattleRole*)(m + r4))->party->copy.attributes[7];"),
    0x7e7e6: ("r3 = LD32((r4 + 0x0u));", ""),
    0x7e7e8: ("r1 = LD16((r3 + 0x10u));",
               "SwdBattlePartyData* party = ((SwdBattleRole*)(m + r4))->party;\n"
               "r1 = party->copy.attributes[0];"),
    0x7e7ee: ("ST16((r3 + 0x26u), r1);", "party->copy.battle_base_attributes[0] = (uint16_t)r1;"),
    0x7e7f0: ("r3 = LD32((r4 + 0x0u));", ""),
    0x7e7f2: ("r1 = LD16((r3 + 0x12u));", "r1 = party->copy.attributes[1];"),
    0x7e7f4: ("ST16((r3 + 0x28u), r1);", "party->copy.battle_base_attributes[1] = (uint16_t)r1;"),
    0x7e7f6: ("r3 = LD32((r4 + 0x4u));", "SwdManData* active = party->active;"),
    **{pc: ("if ((!fz && fn == fv)) { r3 = LD32((r4 + 0x4u)); }", "")
       for pc in (0x7e808, 0x7e81a, 0x7e82c, 0x7e83e, 0x7e850)},
    **{pc: (f"r1 = LDS16((r3 + {offset:#x}u));", f"r1 = (uint32_t)(int32_t)active->{field};")
       for pc, offset, field in ((0x7e7f8, 0xa, "max_hp"), (0x7e80a, 4, "hp"), (0x7e81c, 0xc, "max_mp"),
                                 (0x7e82e, 6, "mp"), (0x7e840, 0xe, "max_tp"), (0x7e852, 8, "tp"))},
    **{pc: (f"if ((!fz && fn == fv)) {{ ST16((r3 + {offset:#x}u), r2); }}",
            f"if ((!fz && fn == fv)) {{ active->{field} = (int16_t)r2; }}")
       for pc, offset, field in ((0x7e800, 0xa, "max_hp"), (0x7e812, 4, "hp"), (0x7e824, 0xc, "max_mp"),
                                 (0x7e836, 6, "mp"), (0x7e848, 0xe, "max_tp"), (0x7e85a, 8, "tp"))},
    0x7e860: ("r3 = LD32((r4 + 0x0u));", ""),
    0x7e862: ("r3 = LDS16((r3 + 0x24u));", "r3 = (uint32_t)(int32_t)party->copy.status;"),
    0x7e86a: ("r3 = LD32((r4 + 0x4u));", ""),
    0x7e86c: ("r3 = LDS16((r3 + 0x4u));", "r3 = (uint32_t)(int32_t)active->hp;"),
    **{pc: (f"ST32((r4 + 0x4u), {value});",
            "{ SwdBattlePartyData* party = ((SwdBattleRole*)(m + r4))->party; party->active = &party->copy; }")
       for pc, value in ((0x7e9a2, "r2"), (0x7ea70, "r3"), (0x7ebf0, "r3"),
                         (0x7eda8, "r3"), (0x7edda, "r3"))},
    **{pc: (f"{target} = LD32((r4 + 0x0u));", "")
       for pc, target in ((0x7e99c, "r2"), (0x7ea68, "r3"), (0x7ebea, "r3"), (0x7eda6, "r3"), (0x7edd8, "r3"))},
    0x7ea6a: ("r2 = LD16((r3 + 0x1eu));",
               "r2 = ((const SwdBattleRole*)(m + r4))->party->copy.attributes[7];"),
    0x851f0: ("r0 = LD32((r4 + 0x0u));", "SwdBattleRole* role = (SwdBattleRole*)(m + r4);"),
    0x851f2: ("if (r0 == 0) goto L_851fc;", "if (!role->party) { r0 = 0; goto L_851fc; }"),
    0x851f4: ("{ r14 = B + 0x851f9u; swd_heap_release(swd_game_pointer(m, r0)); r0 = 0; }",
               "r14 = B + 0x851f9u; swd_heap_release(role->party); r0 = 0;"),
    0x851fa: ("ST32((r4 + 0x0u), r3);", "role->party = NULL;"),
    0x87c6c: ("r0 = LD32((r0 + 0xcu));", "SwdBattleRole* role = (SwdBattleRole*)(m + r0);"),
    0x87c6e: ("if (r0 == 0) goto L_87c78;", "if (!role->opponent_data) { r0 = 0; goto L_87c78; }"),
    0x87c70: ("{ r14 = B + 0x87c75u; swd_heap_release(swd_game_pointer(m, r0)); r0 = 0; }",
               "r14 = B + 0x87c75u; swd_heap_release(role->opponent_data); r0 = 0;"),
    0x87c76: ("ST32((r4 + 0xcu), r3);", "role->opponent_data = NULL;"),
    0x93dec: ("r0 = LD32((r6 + 0xcu));", "SwdBattleRole* role = (SwdBattleRole*)(m + r6);"),
    0x93dee: ("if (r0 == 0) goto L_93df8;", "if (!role->opponent_data) { r0 = 0; goto L_93df8; }"),
    0x93df0: ("{ r14 = B + 0x93df5u; swd_heap_release(swd_game_pointer(m, r0)); r0 = 0; }",
               "r14 = B + 0x93df5u; swd_heap_release(role->opponent_data); r0 = 0;"),
    0x93df6: ("ST32((r6 + 0xcu), r3);", "role->opponent_data = NULL;"),
    0x899a8: ("r2 = LD32((r0 + 0x0u));", "const SwdBattleRole* role = (const SwdBattleRole*)(m + r0);"),
    0x899aa: ("r0 = LD32((r0 + 0x4u));", ""),
    0x899b0: ("if (!fz) { r0 = r2; }",
               "r0 = swd_game_offset(fz ? swd_battle_active_party_data(role) : swd_battle_party_copy(role));"),
}

for allocation, store, fill, link_allocate, link_fill in (
        (0x7e8b4, 0x7e8c0, 0x7e8c2, 0x7e8b9, 0x7e8c7),
        (0x7ea8a, 0x7ea96, 0x7ea98, 0x7ea8f, 0x7ea9d)):
    NATIVE_PATHS[allocation] = (
        f"{{ r14 = B + {link_allocate:#x}u; r0 = swd_game_offset(swd_allocate_zeroed_buffer((int32_t)r0)); }}",
        f"r14 = B + {link_allocate:#x}u; ((SwdBattleRole*)(m + r4))->opponent_data = "
        "(SwdOpponentData*)swd_allocate_zeroed_buffer(sizeof(SwdOpponentData));",
    )
    NATIVE_PATHS[store] = ("ST32((r4 + 0xcu), r0);", "")
    NATIVE_PATHS[fill] = (
        f"{{ r14 = B + {link_fill:#x}u; r0 = swd_game_offset(swd_memory_fill(swd_game_pointer(m, r0), (int)r1, r2)); }}",
        f"r14 = B + {link_fill:#x}u;",
    )


def direct_dereferences(lines, start, register, pointer):
    """Use a native pointer until the lifted register is overwritten in this block."""
    uses = {}
    reference = re.compile(rf"\b{register}\b")
    address = re.compile(rf"(\b(?:LDS?(?:8|16|32)|ST(?:8|16|32))\(\({register})( [+-] 0x[0-9a-f]+u\)\s*[,\)])")
    assignment = f"{register} = "
    for line in lines[start:]:
        match = ACCESS.fullmatch(line)
        if not match:
            break
        pc, code = int(match[1], 16), match[2]
        if pc in NATIVE_PATHS or re.search(r"\b(?:CALLX?|EXIT|UNSUP|goto|return)\b", code):
            break
        overwritten = code.startswith(assignment)
        rhs = code[len(assignment):] if overwritten else code
        if reference.search(rhs):
            updated = address.sub(lambda m: m[1].removesuffix(register) + pointer + m[2], rhs)
            if reference.search(updated):
                break
            uses[pc] = (assignment if overwritten else "") + updated
        if overwritten:
            return uses
    return {}


def port_role_data_source(source, pending):
    lines = source.splitlines()
    changes = {}
    for index, line in enumerate(lines):
        match = ACCESS.fullmatch(line)
        if not match:
            continue
        pc, instruction = int(match[1], 16), match[2]
        if pc in NATIVE_PATHS:
            original, native = NATIVE_PATHS[pc]
            if instruction != original:
                raise ValueError(f"Unexpected ROLE instruction at {pc:#x}")
            pending.remove(pc)
            changes[pc] = native
            continue
        if pc not in FIELDS:
            continue
        field = FIELDS[pc]
        load = re.search(rf"(r\d+) = LD32\(\((r\d+) \+ 0x{OLD_SLOT[field]}u\)\);", instruction)
        if not load:
            raise ValueError(f"Unexpected {field} access at {pc:#x}")
        pending.remove(pc)
        register, owner = load.groups()
        role = f"(const SwdBattleRole*)(m + {owner})"
        member = f"({role})->opponent_data" if field == "opponent_data" else f"swd_battle_{field}({role})"
        pointer = f"role_data_{pc:x}"
        uses = (direct_dereferences(lines, index + 1, register, pointer)
                if load[0] == instruction else {})
        if uses and not uses.keys() & changes.keys():
            changes[pc] = f"uint8_t* {pointer} = (uint8_t*){member};"
            changes.update(uses)
        else:
            # The value still crosses a lifted call, block, or stack slot.
            changes[pc] = instruction.replace(load[0], f"{register} = swd_game_offset({member});")
    return replace_instructions(source, changes)
