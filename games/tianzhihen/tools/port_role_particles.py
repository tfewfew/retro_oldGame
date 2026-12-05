"""Port ROLE's particle descriptors and the effect's shared particle pool."""

import re

from port_events import replace_instructions


def primary(register):
    return f"((SwdBattleRole*)(m + {register}))->particle"


def indexed(register, index):
    return f"((SwdBattleRole*)(m + {register}))->party_particles[{index}]"


def descriptor(register):
    return f"((SwdParticleEffect*)(m + {register}))"


def reset(register, resume):
    restore_result = f" r0 = {register};" if register != "r0" else ""
    return f"r14 = B + {resume:#x}u; swd_reset_particle_effect((SwdParticleEffect*)(m + {register}));{restore_result}"


ROLE_PARTICLES = {
    0x80d3c: {
        0x80d64: f"r0 = swd_game_offset(&{primary('r4')});",
        0x80d68: reset("r0", 0x80d6d),
    },
    0x81b74: {
        0x81b86: f"r7 = swd_game_offset(&{primary('r0')});",
        0x81bc4: "",
        0x81bc8: "",
        0x81bca: "",
        0x81bce: "",
        0x81bd0: "",
        0x81bd2: "",
        0x81bd4: reset("r7", 0x81bd9),
    },
    0x851dc: {
        0x851e2: "r4 = r0; swd_reset_role_particles((SwdBattleRole*)(m + r4));",
    },
    0x87c68: {
        0x87c6a: "r4 = r0; swd_reset_role_particles((SwdBattleRole*)(m + r4));",
    },
    0x8f814: {
        0x8f820: "r5 = r1; if (r5 >= SWD_BATTLE_PARTY_CAPACITY) goto L_8f92a;",
        0x8f83c: "",
        0x8f83e: f"r5 = swd_game_offset(&{indexed('r4', 'r5')});",
        0x8f842: "",
        0x8f844: "",
        0x8f846: "",
        0x8f84a: reset("r5", 0x8f84f),
        0x8f85c: "r1 = ADDS(r5, 0u, 0);",
        0x8f86a: "r3 = r1 + 0x14u;",
        0x8f87e: "r11 = r1 + 0x34u;",
        0x8f886: f"{descriptor('r1')}->pixels = (uint16_t*)swd_game_pointer(m, r0);",
        0x8f890: f"{descriptor('r1')}->width = (uint16_t)r7;",
        0x8f896: f"{descriptor('r1')}->height = (uint16_t)r7;",
        0x8f89c: f"{descriptor('r1')}->x = (int32_t)r7;",
        0x8f8a2: f"{descriptor('r1')}->y = (int32_t)r7;",
        0x8f8ba: f"{descriptor('r1')}->target_x = (int32_t)r7;",
    },
    0x8f934: {
        0x8f934: "",
        0x8f938: "",
        0x8f948: "if (r1 >= SWD_BATTLE_PARTY_CAPACITY) { r0 = 0; goto L_8f992; }\n"
                 f"r5 = ADDS(swd_game_offset(&{indexed('r0', 'r1')}), 0u, 0);",
        0x8f94e: "r1 = r5 + 0x14u;",
        0x8f952: "r6 = r5;",
        0x8f956: "r12 = r5 + 0x34u;",
        0x8f97c: "",
        0x8f980: "",
        0x8f982: "",
        0x8f986: "",
        0x8f988: "",
        0x8f98a: "",
        0x8f98c: reset("r6", 0x8f991),
    },
    0x91b98: {
        **{pc: f"{reg} = swd_game_offset(&{primary('r4')});" for pc, reg in (
            (0x92bf0, "r6"), (0x92d94, "r6"), (0x936f2, "r6"), (0x93850, "r0"),
            (0x93a6a, "r6"), (0x93b7a, "r6"),
        )},
        **{pc: f"r1 = swd_game_offset({primary('r4')}.pixels);" for pc in (0x92be2, 0x92d8a, 0x936e4)},
        0x93774: "",
        0x93778: "",
        0x9377a: "",
        0x93796: "",
        0x93798: "",
        0x9379c: "",
        0x9379e: f"swd_reset_particle_effect(&{primary('r4')}); RC_TICK(); goto L_93340;",
        0x93842: "",
        0x93846: "",
        0x93848: "",
        0x939fc: "",
        0x939fe: "",
        0x93a02: "",
        0x93a04: f"swd_reset_particle_effect(&{primary('r4')}); RC_TICK(); goto L_93312;",
        **{pc: reset("r0", resume) for pc, resume in (
            (0x92d9c, 0x92da1), (0x93856, 0x9385b), (0x93a72, 0x93a77), (0x93b82, 0x93b87),
        )},
    },
}

# These accesses resolve to the primary descriptor in the three routines above.
# Its remaining fields are scalar particle state.
PRIMARY_FIELDS = {
    0x04: ("width", "uint16_t"), 0x06: ("height", "uint16_t"),
    0x08: ("x", "int32_t"), 0x0c: ("y", "int32_t"),
    0x10: ("target_x", "int32_t"), 0x14: ("target_width", "int32_t"),
    0x18: ("target_y", "int32_t"), 0x1c: ("target_height", "int32_t"),
    0x20: ("field_20", "uint16_t"), 0x22: ("field_22", "uint16_t"),
    0x24: ("field_24", "uint16_t"), 0x26: ("field_26", "uint16_t"),
    0x28: ("flags", "uint16_t"),
    0x2c: ("field_2c[0]", "uint32_t"), 0x30: ("field_2c[1]", "uint32_t"),
    0x34: ("field_2c[2]", "uint32_t"),
}

PARTICLE_POINTERS = {
    "pixels": ("SwdParticleEffect", "uint16_t", 0, (0x47cae, 0x47fdc)),
    "first": ("SwdParticleEffect", "SwdParticle", 0x50, (0x47cac, 0x48006, 0x482ae, 0x48528)),
    "last": ("SwdParticleEffect", "SwdParticle", 0x54, (0x47cbe, 0x482b4, 0x4852c)),
    "previous": ("SwdParticle", "SwdParticle", 0x30, (
        0x47e7a, 0x4806e, 0x48082, 0x48084, 0x4808e, 0x48094, 0x482aa, 0x482b2, 0x48532, 0x48538,
    )),
    "next": ("SwdParticle", "SwdParticle", 0x34, (
        0x47e64, 0x47e68, 0x47e76, 0x47e7c, 0x47e7e, 0x47e80,
        0x47f24, 0x47f5c, 0x48070, 0x48078, 0x48080, 0x4808c, 0x48090, 0x481c8,
        0x4828c, 0x482ac, 0x48534,
    )),
}

POOL_FIELDS = {
    0x47c74: {
        0x47c76: "",
        0x47c78: "",
        0x47c7a: "swd_release_particle_pool(); r0 = 0;",
        0x47c7c: "",
        0x47c7e: "",
        0x47c80: "",
        0x47c82: "",
        0x47c86: "",
        0x47c88: "",
        0x47c8a: "",
    },
    0x47c94: {
        0x47cd2: "",
        0x47cd8: "",
        0x47cda: "",
        0x47e1c: "",
        0x47e1e: "r2 = swd_game_offset(swd_particle_pool);",
        0x47e6a: "",
        0x47e6c: "swd_particle_pool = (SwdParticle*)swd_game_pointer(m, r3);",
        0x47e6e: "{ uint32_t r_ = sizeof(SwdParticle); NZ(r_); r2 = r_; }",
        # r5 is the new tail. Its next member has just been cleared.
        0x47e82: "",
        0x47e84: f"{descriptor('r4')}->last = (SwdParticle*)swd_game_pointer(m, r5);",
        0x47f1e: "{ uint32_t r_ = sizeof(SwdParticle); NZ(r_); r0 = r_; }",
        0x47f58: "r5 = swd_game_offset(swd_particle_pool);",
        0x47f5e: "swd_particle_pool = (SwdParticle*)swd_game_pointer(m, r2);",
        0x47f64: "{ uint32_t r_ = sizeof(SwdParticle); NZ(r_); r2 = r_; }",
        0x47f6a: f"{descriptor('r4')}->first = {descriptor('r4')}->last = (SwdParticle*)swd_game_pointer(m, r5);",
        0x47f6e: "{ uint32_t r_ = sizeof(SwdParticle); NZ(r_); r0 = r_; }",
    },
    0x47fc8: {
        0x48086: "r3 = swd_game_offset(swd_particle_pool);",
        0x4809c: "swd_particle_pool = (SwdParticle*)swd_game_pointer(m, r6);",
        0x48530: "r3 = swd_game_offset(swd_particle_pool);",
        0x48540: "swd_particle_pool = (SwdParticle*)swd_game_pointer(m, r6);",
    },
}


def pointer_access(line, offset, owner, field, value_type):
    operand = rf"\(\((r\d+) \+ {offset:#x}u\)\)"
    if match := re.fullmatch(rf"(r\d+) = LD32{operand};", line):
        result, base = match.groups()
        return f"{result} = swd_game_offset((({owner}*)(m + {base}))->{field});"
    if match := re.fullmatch(rf"ST32\(\((r\d+) \+ {offset:#x}u\), (r\d+)\);", line):
        base, value = match.groups()
        return f"(({owner}*)(m + {base}))->{field} = ({value_type}*)swd_game_pointer(m, {value});"
    raise ValueError(f"Unexpected {owner}.{field} access: {line}")


def port_role_particles(source, address):
    changes = dict(ROLE_PARTICLES.get(address, POOL_FIELDS.get(address, {})))
    if not changes:
        return source
    for match in re.finditer(r"^  /\*([a-f0-9]+)\*/ (.+)$", source, re.M):
        pc, line = int(match[1], 16), match[2]
        if pc in changes:
            continue
        if address in (0x80d3c, 0x81b74, 0x91b98):
            field = re.search(r"\(r4 \+ (0xf[0-9a-f]{2})u\)", line)
            if not field:
                continue
            offset = int(field[1], 16) - 0xf94
            if not 0 <= offset < 0x58:
                continue
            if offset == 0:
                changes[pc] = pointer_access(line, 0xf94, "SwdBattleRole", "particle.pixels", "uint16_t")
                continue
            member, value_type = PRIMARY_FIELDS[offset]
            typed_field = f"{primary('r4')}.{member}"
            if store := re.fullmatch(r"ST(?:16|32)\(.+, (r\d+)\);", line):
                changes[pc] = f"{typed_field} = ({value_type}){store[1]};"
            elif load := re.fullmatch(r"(r\d+) = LD(?:16|32)\(.+\);", line):
                changes[pc] = f"{load[1]} = (uint32_t){typed_field};"
            else:
                raise ValueError(f"Unexpected particle scalar access at {pc:#x}: {line}")
        elif address in POOL_FIELDS:
            for field, (owner, value_type, offset, sites) in PARTICLE_POINTERS.items():
                if pc in sites:
                    changes[pc] = pointer_access(line, offset, owner, field, value_type)
                    break
    source = replace_instructions(source, changes)
    if address == 0x47c74:
        for block in (0x47c7e, 0x47c86, 0x47c8c):
            source = source.replace(f"L_{block:x}: RC_BLOCK({block:#x}u);\n", "")
    return source
