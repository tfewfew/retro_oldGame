"""Use the native map role ID in lookup, row ordering and actor subsystems."""

import re

from port_events import replace_instructions
from source_inputs import write_changed


def create_role(address, value):
    return f"swd_map_role_from_original_address(B, {address})->actor_id = (uint16_t){value};"


CREATE = {
    26: {
        0xbafe0: create_role("r5", "r14"),
        0xbb33e: create_role("r0", "r6"),
        0xbb8ba: create_role("r4", "r0"),
    },
    29: {
        0xc8184: "r2 = role->actor_id;",
        0xc8586: "r2 = role->actor_id;",
    },
    30: {0xce540: create_role("r12", "r1")},
}

ARRAY_ID_READS = {
    7: (0x53e90, 0x53eba, 0x54738, 0x54764, 0x54a8c),
    19: (0x97f40, 0x97fb2, 0x9824e, 0x98310, 0x9836c, 0x98446, 0x9853e, 0x985c4),
    20: (0x98b2c, 0x98cac),
    24: (0xb0b7e, 0xb0b8e, 0xb0c56, 0xb0c70),
    27: (0xbbfca, 0xbbfea, 0xbc23c, 0xbc27c, 0xbc52a, 0xbc6c6, 0xbc788, 0xbc842,
         0xbc8f2, 0xbca98, 0xbcd38, 0xbcdc0, 0xbd302, 0xbdb80, 0xbe562, 0xbfa0e, 0xc066e,
         0xc11a4, 0xc1d3a, 0xc1d66, 0xc1e56, 0xc1e80, 0xc1eb0, 0xc21dc, 0xc2674, 0xc2684,
         0xc2958, 0xc2b10, 0xc2b80, 0xc2c0e, 0xc2c72, 0xc3064, 0xc308e),
    28: (0xc6684, 0xc6692, 0xc66b6, 0xc66ec),
    29: (0xc9b4a, 0xc9c40, 0xc9d5c, 0xc9d7e, 0xc9f2a, 0xc9fc2, 0xca186, 0xca280),
    30: (0xcdeea, 0xcdefa, 0xce5ce, 0xce5f2, 0xced5e, 0xcedba),
}

ID_LOAD = re.compile(r"\bLD16\(\((r\d+) \+ (0x[\da-f]+)u\)\)")


def load_id(source, pc):
    instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
    if instruction is None:
        raise ValueError(f"Missing role ID access at {pc:#x}")

    def named_id(match):
        register, displacement = match.groups()
        adjustment = int(displacement, 16) - 0x24
        receiver = f"{register} + {adjustment:#x}u" if adjustment else register
        return f"swd_map_role_from_original_address(B, {receiver})->actor_id"

    updated, count = ID_LOAD.subn(named_id, instruction[1])
    if count != 1:
        raise ValueError(f"Unexpected role ID access at {pc:#x}")
    return updated

LOOKUP = """void swd_f_000cb01c(rc_state *s) {
  RC_TICK();
  s->r[0] = swd_find_map_role_index(s->r[0], swd_gManMuch);
  rc_return(s);
}

/* _Z16RoleIndex_2_GUIDj */
void swd_f_000cb060(rc_state *s) {
  RC_TICK();
  uint32_t index = s->r[0];
  s->r[0] = index < SWD_MAP_ROLE_CAPACITY ? swd_map_objects.roles[index].actor_id : UINT16_MAX;
  rc_return(s);
}

"""


def port_role_identity(lifted):
    for shard in sorted(CREATE.keys() | ARRAY_ID_READS.keys()):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        edits = {pc: load_id(source, pc) for pc in ARRAY_ID_READS.get(shard, ())}
        source = replace_instructions(source, edits | CREATE.get(shard, {}))
        if shard == 29:
            start = source.index("void swd_f_000cb01c(rc_state *s) {\n")
            end = source.index("/* _Z12Guid_2_IndextPj */\n", start)
            source = source[:start] + LOOKUP + source[end:]
        write_changed(path, source.encode("utf-8"))
