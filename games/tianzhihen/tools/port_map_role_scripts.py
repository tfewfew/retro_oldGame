"""Use named live-actor movement and dialogue state."""

import re

from port_events import replace_instructions
from source_inputs import write_changed


ROLE_FIELDS = {
    0x14: ("dialogue_file_offset", 32),
    0x18: ("movement_cursor", 32),
    0x1c: ("movement_script", 16),
    0x1e: ("dialogue_script", 16),
    0x20: ("dialogue_cursor", 16),
    0x22: ("movement_wait", 16),
    0x26: ("dialogue_phase", 16),
}

# Original program counters for confirmed live map-role field accesses.
LIVE_ROLE_SCRIPTS = {
    7: {
        (0x14, False): (0x53eb4, 0x5475e,),
        (0x1e, False): (0x53242, 0x53eb8, 0x54762,),
        (0x20, False): (0x53eb6, 0x54760,),
        (0x26, False): (0x53e22,),
    },
    19: {
        (0x18, False): (0x97cc6, 0x97d92, 0x97dae, 0x97dfe, 0x97ea4, 0x97f28, 0x97fa2, 0x97fe8, 0x98012,
                        0x98028, 0x98066, 0x980c6, 0x98142, 0x981ac, 0x98216, 0x9822c, 0x98278, 0x98298,
                        0x982d6, 0x982f0, 0x9833a, 0x9834c, 0x983ce, 0x983e2, 0x98420, 0x98492, 0x985fe,
                        0x986f6, 0x987a8,),
        (0x18, True): (0x97b44, 0x97d9a, 0x97db6, 0x97e0c, 0x97ea8, 0x97f2c, 0x97fb0, 0x97fec, 0x9801a,
                       0x98038, 0x9806c, 0x980d2, 0x980da, 0x98148, 0x981b2, 0x98220, 0x98234, 0x98280,
                       0x982a2, 0x982e4, 0x982fa, 0x9832c, 0x98332, 0x98342, 0x98356, 0x983d6, 0x983ea,
                       0x98424, 0x9849a, 0x98606, 0x9870e, 0x98712, 0x987ac,),
        (0x1c, False): (0x97b32, 0x97cc0,),
        (0x1c, True): (0x980dc, 0x9832a,),
        (0x22, False): (0x98224, 0x98384,),
        (0x22, True): (0x98340, 0x9838c, 0x9842a,),
        (0x26, False): (0x97a54, 0x97bfe,),
    },
    20: {
        (0x1c, False): (0x98c36,),
        (0x26, False): (0x98c30,),
    },
    27: {
        (0x14, False): (0xbbfde,),
        (0x18, True): (0xbd502, 0xbd804,),
        (0x1c, True): (0xbd500, 0xbd808,),
        (0x1e, False): (0xbbde6, 0xbbfe6, 0xc17e6,),
        (0x1e, True): (0xbf226,),
        (0x20, False): (0xbbfe2,),
        (0x26, False): (0xbbdec, 0xbbf50, 0xbe4f8,),
        (0x26, True): (0xbfe76, 0xbfe9e,),
    },
    28: {
        (0x1c, False): (0xc6700,),
        (0x1e, False): (0xc66f6,),
    },
    29: {
        (0x14, False): (0xc9d4e,),
        (0x1e, False): (0xc8366, 0xc9d56,),
        (0x20, False): (0xc9d52,),
        (0x26, False): (0xc9a80,),
    },
    30: {
        (0x14, True): (0xce5a4,),
        (0x18, True): (0xce598, 0xced9c,),
        (0x1c, False): (0xcde5a,),
        (0x1c, True): (0xce590, 0xcedaa,),
        (0x1e, True): (0xcdf5c, 0xce588, 0xceda0,),
        (0x20, True): (0xce5ac,),
        (0x26, True): (0xce5a0,),
    },
    31: {
        (0x26, True): (0xd17e6,),
    },
}

# These functions already carry the typed role as a local or an argument.
DIRECT_RECEIVERS = {0x97cc0, 0x97cc6, 0xc8366}


MOVEMENT_DEBUG = {
    **dict.fromkeys((0x540d2, 0x540d4, 0x540d6), ""),
    0x540da: "if (!fz) { r9 = swd_map_objects.roles[r3].dialogue_script; }",
}

SCRIPT_DIALOGUE = {
    **dict.fromkeys((0xbfa2c, 0xbfa36, 0xbfa3a, 0xbfa3c), ""),
    0xbfa40: "if (!fz) { swd_map_objects.roles[r3].dialogue_phase = (uint16_t)r7; }",
}

DIALOGUE_RENDERING = {
    **dict.fromkeys((0xc4220, 0xc4224, 0xc422a, 0xc422e, 0xc4232,
                     0xc47e4, 0xc47e6, 0xc47ee, 0xc4d20, 0xc4d24, 0xc4d28, 0xc51e8), ""),
    0xc4234: "r2 = swd_map_objects.roles[r3].flags;",
    0xc47f8: "r2 = r3;",
    0xc4812: "r5 = swd_map_objects.roles[r2].position.y;",
    0xc4814: "r2 = swd_map_objects.roles[r2].position.x;",
    0xc4d2c: "swd_map_objects.roles[r2].dialogue_phase = (uint16_t)r3;",
    0xc51e4: "r0 = swd_map_role_original_address(B, &swd_map_objects.roles[r3]) + 0x40u;",
    0xc5212: "r5 = swd_map_role_original_address(B, &swd_map_objects.roles[r3]);",
    0xc5218: "r2 = swd_map_objects.roles[r3].actor_id;",
}

ROLE_DIAGNOSTIC = {
    0xcd9c4: "",
    0xcd9c6: "",
    0xcd9d0: "r2 = swd_map_objects.roles[r9].actor_id;",
}

SPECIAL = {7: MOVEMENT_DEBUG, 27: SCRIPT_DIALOGUE, 28: DIALOGUE_RENDERING, 30: ROLE_DIAGNOSTIC}

READ = re.compile(r"\b(LDS?(?:16|32))\(\((r\d+) ([+\-]) (0x[\da-f]+)u\)\)")
WRITE = re.compile(r"\b(ST(?:16|32))\(\((r\d+) ([+\-]) (0x[\da-f]+)u\), (r\d+)\);")


def port_script_field(source, pc, offset, write):
    instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
    if instruction is None:
        raise ValueError(f"Missing map role script field at {pc:#x}")
    field, width = ROLE_FIELDS[offset]

    def replace(match):
        opcode, register, operator, displacement, *values = match.groups()
        if int(opcode[-2:]) != width:
            raise ValueError(f"Unexpected {opcode} for {field} at {pc:#x}")
        adjustment = (1 if operator == "+" else -1) * int(displacement, 16) - offset
        receiver = register
        if adjustment:
            receiver += f" {'+' if adjustment > 0 else '-'} {abs(adjustment):#x}u"
        role = ("role" if pc in DIRECT_RECEIVERS else
                f"swd_map_role_from_original_address(B, {receiver})")
        if write:
            return f"{role}->{field} = (uint{width}_t){values[0]};"
        if opcode.startswith("LDS"):
            return f"(uint32_t)(int32_t)(int{width}_t){role}->{field}"
        return f"{role}->{field}"

    pattern = WRITE if write else READ
    updated, count = pattern.subn(replace, instruction[1])
    if count != 1:
        raise ValueError(f"Unexpected access to {field} at {pc:#x}")
    return updated


def port_map_role_scripts(lifted):
    for shard in sorted(LIVE_ROLE_SCRIPTS.keys() | SPECIAL.keys()):
        path = lifted / f"swd_funcs_{shard:03d}.c"
        source = path.read_text(encoding="utf-8")
        edits = dict(SPECIAL.get(shard, {}))
        for (offset, write), sites in LIVE_ROLE_SCRIPTS.get(shard, {}).items():
            for pc in sites:
                edits[pc] = port_script_field(source, pc, offset, write)
        source = replace_instructions(source, edits)
        write_changed(path, source.encode("utf-8"))
