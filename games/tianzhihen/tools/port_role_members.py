"""Replace four-byte ROLE references at their traced read and write sites."""

import re

from port_events import replace_instructions
from port_role_data import ACCESS, direct_dereferences


# Each group records the original field offset and the offset from the base
# register used by the instruction. Some functions keep an interior address.
MEMBER_SITES = (
    (0x2858, 0x18, (
        0x84972, 0x8510a, 0x86f78, 0x89882, 0x8a50a, 0x8a5e2, 0x8a6be, 0x8b7b4, 0x8b93e,
        0x8b9c4, 0x8b9f6, 0x8ba3e, 0x8bb54, 0x8bb80, 0x8bbe6, 0x8bc02, 0x8bc34, 0x8bc76,
        0x8c0d2, 0x8cc76, 0x8ccc2, 0x8cd7e, 0x8ce30, 0x8d0f4, 0x8d2a0, 0x8d2d8, 0x8f764,
        0x910f6, 0x91222, 0x912cc, 0x914de, 0x914f4, 0x915dc, 0x915f2, 0x91768, 0x9177e,
        0x918f0, 0x91940, 0x91976, 0x919e2, 0x91a44, 0x91ad8,
    )),
    (0x285c, 0x1c, (
        0x80fb8, 0x81014, 0x817ee, 0x81820, 0x81950, 0x81f2a, 0x81f84, 0x82042, 0x82066,
        0x82180, 0x8225a, 0x82278, 0x824ac, 0x8250c, 0x825c0, 0x825e2, 0x82648, 0x827fc,
        0x82876, 0x82908, 0x82a6a, 0x82b46, 0x82b64, 0x82bda, 0x82c36, 0x82eb4, 0x82f9c,
        0x82fd6, 0x83232, 0x832c6, 0x83360, 0x83494, 0x83628, 0x83694, 0x83710, 0x83f12,
        0x842fe, 0x84488, 0x845ac, 0x845f0, 0x846e6, 0x84882, 0x84ebe, 0x8526e, 0x8536c,
        0x8538a, 0x861c0, 0x86408, 0x8641c, 0x865f2, 0x866d2, 0x866f2, 0x8675e, 0x86e22,
        0x86f76, 0x8704e, 0x879b2, 0x879f8, 0x87a32, 0x898e2, 0x898fe, 0x89904, 0x899a2,
        0x8a1c8, 0x8a314, 0x8a37c, 0x8a454, 0x8a466, 0x8a47a, 0x8b6c6, 0x8b748, 0x8b8b8,
        0x8bafa, 0x8bd34, 0x8c088, 0x8c1a2, 0x8c298, 0x8c6b6, 0x8c6c6, 0x8c838, 0x8c9ca,
        0x8cff0, 0x8e818, 0x8e86e, 0x8e916, 0x8e94a, 0x8e9ec, 0x8f2d6, 0x8f49c, 0x8f4ee,
        0x8f514, 0x8f5be, 0x8f6ac, 0x8f760, 0x917dc, 0x958dc,
    )),
    (0x2860, 0x20, (
        0x8d802, 0x8d876, 0x8d8ac, 0x8ff52,
    )),
    (0x2864, 0x24, (
        0x82984, 0x8d23e, 0x8e7fe, 0x9141c,
    )),
    (0x2868, 0x28, (
        0x81168, 0x811c8, 0x81250, 0x81262,
    )),
    (0x286c, 0x2c, (
        0x80d58, 0x80d6c, 0x80da8, 0x8f834, 0x8f84e, 0x8f88c,
    )),
    (0x2870, 0x30, (
        0x84208, 0x86fd6, 0x8af20, 0x8b176, 0x8f7f8, 0x9151e, 0x9429a, 0x942fa, 0x943e6,
        0x944c0, 0x94530, 0x9458a, 0x945e4, 0x94650, 0x94752, 0x974f4,
    )),
    (0x3198, 0x18, (
        0x73c2c, 0x74ae4, 0x7e898, 0x7fbe2, 0x7fdc8, 0x7fe1c, 0x7fe9c, 0x7fea8, 0x7febe,
        0x7fedc, 0x7ff2a, 0x7ff7a, 0x8000c, 0x80078, 0x800c6, 0x8010e, 0x80124, 0x801c4,
        0x802f6,
    )),
    (0x3198, 0x0, (
        0x7fdf8, 0x7fe4e, 0x7ff34, 0x7ff5a, 0x7ff5e, 0x8003c, 0x800a8, 0x802fe,
    )),
    (0x319c, 0x1c, (
        0x7e89a, 0x7fbe0,
    )),
    (0x31a0, 0x20, (
        0x78cdc, 0x7e88c, 0x802b2, 0x80372, 0x8049c, 0x8050e, 0x8056a, 0x80584, 0x805fa,
        0x806da, 0x8077a, 0x807da, 0x807f2, 0x8085a, 0x80892, 0x80982, 0x809a2, 0x80a20,
        0x80a60, 0x80b0e, 0x80b1a, 0x80b3a, 0x80b50, 0x80b8e, 0x80b94, 0x80c0e, 0x80c3a,
        0x80c64, 0x80cd0, 0x80cfa, 0x851b6, 0x86816, 0x86828, 0x868d6,
    )),
    (0x31a0, 0x0, (
        0x80384, 0x804d0, 0x80536, 0x8060a, 0x8063e, 0x80642, 0x80654, 0x8068a, 0x8069a,
        0x8069e, 0x806e4, 0x8070e, 0x80712, 0x80790, 0x808f8, 0x80930, 0x80a78, 0x80ac0,
        0x80adc, 0x80aec, 0x80b46, 0x80c26, 0x80c8a, 0x80cac, 0x80cfe, 0x80d30, 0x80d34,
        0x8683c, 0x86864, 0x86872, 0x86892, 0x868b2, 0x868c6,
    )),
    (0x31a4, 0x24, (
        0x7e88e, 0x802b0, 0x868ce,
    )),
    (0x31a8, 0x28, (
        0x8033a, 0x80350, 0x80444, 0x80542, 0x807c8, 0x80970, 0x80a56, 0x80b20, 0x80bba,
        0x80bcc, 0x80cb4, 0x851b2, 0x851be, 0x864b4,
    )),
)

MEMBERS = {
    0x2858: ("SwdBattleRole", "frames.current", "SwdAnimationFrame*"),
    0x285c: ("SwdBattleRole", "frames.effect", "SwdAnimationFrame*"),
    0x2860: ("SwdBattleRole", "frames.shadow", "SwdAnimationFrame*"),
    0x2864: ("SwdBattleRole", "frames.body_effect", "SwdAnimationFrame*"),
    0x2868: ("SwdBattleRole", "frames.weapon", "SwdAnimationFrame*"),
    0x286c: ("SwdBattleRole", "frames.dodge", "SwdAnimationFrame*"),
    0x2870: ("SwdBattleRole", "name", "const char*"),
    0x3198: ("SwdBattlePartyMember", "inventory.magic_cursor", "SwdItemProperty*"),
    0x319c: ("SwdBattlePartyMember", "inventory.magic_head", "SwdItemProperty*"),
    0x31a0: ("SwdBattlePartyMember", "inventory.item_cursor", "SwdItemProperty*"),
    0x31a4: ("SwdBattlePartyMember", "inventory.item_head", "SwdItemProperty*"),
    0x31a8: ("SwdBattlePartyMember", "inventory.selected_item", "SwdItemProperty*"),
}

FIELDS = {pc: (offset, operand) for offset, operand, sites in MEMBER_SITES for pc in sites}


def member(register, offset, operand):
    kind, field, _ = MEMBERS[offset]
    bias = offset - operand
    base = f"({register} - {bias:#x}u)" if bias else register
    return f"(({kind}*)(m + {base}))->{field}"


def port_role_members(source, pending):
    lines = source.splitlines()
    changes = {}
    for index, line in enumerate(lines):
        match = ACCESS.fullmatch(line)
        if not match:
            continue
        pc, instruction = int(match[1], 16), match[2]
        if pc not in FIELDS:
            continue
        pending.remove(pc)
        offset, operand = FIELDS[pc]
        _, _, pointer_type = MEMBERS[offset]
        address = rf"\((r\d+) \+ {operand:#x}u\)"
        if load := re.search(rf"(r\d+) = LD32\({address}\);", instruction):
            destination, base = load.groups()
            field = member(base, offset, operand)
            pointer = f"role_member_{pc:x}"
            uses = (direct_dereferences(lines, index + 1, destination, pointer)
                    if load[0] == instruction and not pointer_type.startswith("const ") else {})
            if uses and not uses.keys() & (FIELDS.keys() | changes.keys()):
                changes[pc] = f"uint8_t* {pointer} = (uint8_t*){field};"
                changes.update(uses)
            else:
                changes[pc] = instruction.replace(load[0], f"{destination} = swd_game_offset({field});")
        elif store := re.search(rf"ST32\({address}, (r\d+)\);", instruction):
            base, value = store.groups()
            field = member(base, offset, operand)
            changes[pc] = instruction.replace(store[0], f"{field} = ({pointer_type})swd_game_pointer(m, {value});")
        else:
            raise ValueError(f"Unexpected ROLE member instruction at {pc:#x}: {instruction}")
    return replace_instructions(source, changes)


ROLE_NATIVE_INSTRUCTIONS = {
    0x47a20: {
        0x47a26: "r6 = ((const SwdRoleZoom*)(m + r7))->width;",
        0x47a3c: "r4 = ((const SwdRoleZoom*)(m + r7))->height;",
        0x47a40: "r5 = ((const SwdRoleZoom*)(m + r7))->alpha_red;",
        0x47a46: "r6 = swd_game_offset(((const SwdRoleZoom*)(m + r7))->pixels);",
        0x47a54: "r1 = ((const SwdRoleZoom*)(m + r7))->alpha_green;",
        0x47a64: "r8 = (uint32_t)((const SwdRoleZoom*)(m + r7))->scale_x;",
        0x47a72: "r5 = ((const SwdRoleZoom*)(m + r7))->alpha_blue;",
        0x47a74: "r3 = (uint32_t)((const SwdRoleZoom*)(m + r7))->scale_y;",
        0x47a76: "r6 = (uint32_t)((const SwdRoleZoom*)(m + r7))->x;",
        0x47a90: "r4 = (uint32_t)((const SwdRoleZoom*)(m + r7))->angle;",
        0x47ab6: "r1 = (uint32_t)((const SwdRoleZoom*)(m + r7))->y;",
        0x47b3e: "r1 = ((const SwdRoleZoom*)(m + r7))->width;",
        0x47b98: "r3 = ((const SwdRoleZoom*)(m + r7))->flags;",
    },
    0x896fc: {
        0x89700: "SwdBattleRole* role = (SwdBattleRole*)(m + r0);",
        0x89704: "if (!role->owned_buffer) goto L_89710;",
        0x89706: "r14 = B + 0x8970bu; swd_heap_release(role->owned_buffer);",
        0x8970a: "",
        0x8970c: "role->owned_buffer = NULL;",
    },
    # Take_Actdata reads the numeric action fields inside each smoke node.
    # The node and the link that owns it use native pointers.
    0x8fecc: {
        0x8fed0: "SwdBattleRole* role = (SwdBattleRole*)(m + r0);",
        0x8fed4: "",
        0x8fedc: "",
        0x8fee2: "r14 = B + 0x8fee7u; SwdRoleSmoke* smoke = swd_allocate_zeroed_buffer(sizeof(SwdRoleSmoke));",
        0x8fee6: "",
        0x8fee8: "",
        0x8feea: "",
        0x8feec: "",
        0x8fef0: "",
        0x8fef2: "rc_st32(smoke->action, r6);",
        0x8fef4: "rc_st32(smoke->action + 8u, r5);",
        0x8fef6: "smoke->x = (int16_t)r9;",
        0x8fefa: "smoke->y = (int16_t)r8;",
        0x8fefe: "smoke->next = role->smoke; role->smoke = smoke;",
    },
    0x8ff04: {
        0x8ff08: "r10 = r0;",
        0x8ff0e: "r4 = swd_game_offset(((const SwdBattleRole*)(m + r10))->smoke);",
        0x8ff54: "r14 = (uint32_t)((const SwdRoleSmoke*)(m + r4))->frame_counter;",
        0x8ff6c: "r11 = (uint32_t)(int32_t)((const SwdRoleSmoke*)(m + r4))->x;",
        0x8ff72: "r12 = (uint32_t)(int32_t)((const SwdRoleSmoke*)(m + r4))->y;",
        0x8ff8c: "r3 = (uint32_t)((const SwdRoleSmoke*)(m + r4))->frame_counter;",
        0x8ff98: "if (fn == fv) ((SwdRoleSmoke*)(m + r4))->frame_counter = (int32_t)r3;",
        0x8ff9c: "if (fn != fv) ((SwdRoleSmoke*)(m + r4))->frame_counter = (int32_t)r9;",
        0x8ffa0: "if (fn != fv) ((SwdRoleSmoke*)(m + r4))->finished = (int8_t)r8;",
        0x8ffa4: "r4 = swd_game_offset(((const SwdRoleSmoke*)(m + r4))->next);",
        0x8ffa8: "r0 = ADDS(r4, offsetof(SwdRoleSmoke, action), 0);",
        0x8ffb8: "SwdRoleSmoke** link = &((SwdBattleRole*)(m + r10))->smoke;",
        0x8ffbc: "SwdRoleSmoke* smoke = *link;",
        0x8ffc0: "",
        0x8ffc2: "if (!smoke) { RC_TICK(); goto L_8ffb2; }",
        0x8ffc4: "r3 = (uint32_t)(int32_t)smoke->finished;",
        0x8ffcc: "link = &smoke->next;",
        0x8ffce: "smoke = *link;",
        0x8ffd2: "*link = smoke->next;",
        0x8ffd4: "",
        0x8ffd8: "r14 = B + 0x8ffddu; swd_heap_release(smoke); r0 = 0;",
        0x8ffdc: "smoke = *link;",
    },
    0x91b98: {
        0x9216c: "r5 = (uint32_t)((const SwdBattleRole*)(m + r4))->zoom.scale_x;",
        0x92170: "r2 = swd_game_offset(&((SwdBattleRole*)(m + r4))->zoom);",
        0x92174: "r0 = (uint32_t)((const SwdBattleRole*)(m + r4))->zoom.scale_y;",
        **{pc: f"((SwdBattleRole*)(m + r4))->zoom.{field} = {value};" for pc, field, value in (
            (0x9217a, "alpha_red", "r1"), (0x92180, "alpha_green", "r1"), (0x92186, "alpha_blue", "r1"),
            (0x9218a, "scale_x", "(int32_t)r5"), (0x9218e, "scale_y", "(int32_t)r0"),
            (0x937a4, "scale_x", "(int32_t)r3"), (0x937a8, "scale_y", "(int32_t)r3"),
            (0x937bc, "pivot_x", "(int32_t)r3"), (0x937c2, "pivot_y", "(int32_t)r3"),
            (0x937c8, "width", "(uint16_t)r3"), (0x937ce, "height", "(uint16_t)r3"),
            (0x937d4, "y", "(int32_t)r6"), (0x937d8, "flags", "(uint16_t)r5"),
            (0x937e0, "x", "(int32_t)r3"), (0x937f2, "flags", "(uint16_t)r3"),
            (0x937fa, "angle", "(int32_t)r3"),
        )},
        0x937ea: "r3 = ((const SwdBattleRole*)(m + r4))->zoom.flags;",
        0x93816: "{ SwdRoleZoom* zoom = &((SwdBattleRole*)(m + r4))->zoom; "
                 "uint16_t* pixels = (uint16_t*)swd_game_pointer(m, r0); "
                 "if (zoom->pixels != pixels) swd_heap_release(zoom->pixels); zoom->pixels = pixels; }",
    },
}

ROLE_MEMBER_RESUMES = {0x8fecc: (0x8fef1,)}


def port_role_instructions(source, address):
    if changes := ROLE_NATIVE_INSTRUCTIONS.get(address):
        source = replace_instructions(source, changes)
    for resume in ROLE_MEMBER_RESUMES.get(address, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
