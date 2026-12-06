"""Use the map script actor directly for dialogue and scripted movement."""

import re

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MAP_SCRIPT_ACTOR_SLOT = 0xdf97c
MAP_SCRIPT_ACTOR_BINDING = "swd_map_objects.script_actor"

FIELDS = {
    0x04: "position.x",
    0x08: "position.y",
    0x10: "actor_flags",
    0x14: "file_offset",
    0x1e: "script_number",
    0x20: "cursor",
    0x24: "actor_id",
    0x26: "dialogue_phase",
}

DIRECT_ACCESSES = {
    7: (0x53b2a, 0x53dde, 0x53ebe, 0x53ec0, 0x53ec2, 0x53ec4, 0x53ec6, 0x5401a, 0x54118, 0x54264,
        0x54330, 0x54768, 0x5476a, 0x5476c, 0x5476e, 0x54770, 0x548d4, 0x5499c, 0x549a0,
        0x549b6, 0x549b8, 0x549c8, 0x549e0, 0x549e6),
    21: (0xa0c20, 0xa0c24, 0xa0c2c, 0xa0c2e, 0xa0c30, 0xa0c32, 0xa0c34),
    24: (0xb0ea4, 0xb0ea6, 0xb0ea8, 0xb0eaa, 0xb0eac, 0xb0eb0, 0xb0eb4),
    27: (0xbbbfc, 0xbbc2c, 0xbbcb4, 0xbbd52, 0xbbd94, 0xbbff2, 0xbbff6, 0xbbffa, 0xbbffe, 0xbc002,
         0xbc006, 0xbc00a, 0xbc0dc, 0xbc0e0, 0xbc0fc, 0xbc100, 0xbc104, 0xbc108, 0xbc10c),
    28: (0xc5200, 0xc646e, 0xc6472, 0xc6d72, 0xc6d7c, 0xc6e84),
    29: (0xc835c, 0xc97e2, 0xc97e8, 0xc9b58, 0xc9d1e, 0xc9d5a, 0xc9d64, 0xc9d66, 0xc9d68, 0xc9d6a, 0xc9d6e),
    30: (0xceb84, 0xceb86, 0xceb88, 0xceb8a, 0xceb8e),
    31: (0xd1778, 0xd17f8, 0xd17fa, 0xd1802, 0xd1806, 0xd1808, 0xd180c, 0xd180e,
         0xd187e, 0xd1880, 0xd1882, 0xd1886, 0xd188a),
}

ACTOR = MAP_SCRIPT_ACTOR_BINDING


def port_accesses(source, receiver):
    def load(match):
        return f"{ACTOR}.{FIELDS[int(match[1], 16)]}"

    def store(match):
        return f"{ACTOR}.{FIELDS[int(match[2], 16)]} = (uint{match[1]}_t){match[3]}"

    source = re.sub(rf"LD(?:16|32)\(\({receiver} \+ 0x([a-f0-9]+)u\)\)", load, source)
    return re.sub(rf"ST(16|32)\(\({receiver} \+ 0x([a-f0-9]+)u\), (r\d+)\)", store, source)


def port_map_script_actor(lifted, module, got):
    record = got[MAP_SCRIPT_ACTOR_SLOT]
    if (record.symbol, record.size, record.target) != ("TalkDummy", 0xd8, 0xf7670):
        raise ValueError("Unexpected map script actor storage")

    clear_actor = "swd_clear_map_script_actor(); r0 = 0;"
    read_script_offset = (f"r0 = (uint32_t)swd_read_file(swd_load_stream(swd_talk_file), "
                          f"&{ACTOR}.file_offset, sizeof({ACTOR}.file_offset)).succeeded;")
    edits_by_shard = {
        5: {
            0x49b66: "",
            **{pc: f"r3 = {ACTOR}.cursor;" for pc in (0x49b7e, 0x49b98, 0x49bb4)},
            **{pc: f"{ACTOR}.cursor = (uint16_t)r3;" for pc in (0x49b86, 0x49b9c, 0x49bbc)},
        },
        20: {0x99bfa: "", 0x99bfe: "r14 = B + 0x99c03u; " + clear_actor},
        27: {
            0xbcb80: f"{ACTOR}.file_offset = r1;",
            0xbcb8a: f"{ACTOR}.cursor = (uint16_t)r3;",
            0xbcbd2: "",
            0xbcc10: "",
            0xbcc16: "r14 = B + 0xbcc1bu; " + read_script_offset,
            0xbcc1a: f"r1 = {ACTOR}.file_offset;",
            0xbcc20: f"{ACTOR}.cursor = (uint16_t)r3;",
            0xbd090: "",
            0xbd092: f"r0 = {ACTOR}.actor_id;",
            0xbd28e: "",
            0xbd292: "r14 = B + 0xbd297u; " + read_script_offset,
            0xbd538: "r14 = B + 0xbd53du; " + clear_actor,
            0xbeda0: "",
            0xc06ea: "",
        },
        28: {0xc51fc: ""},
        30: {0xcfd0e: "r14 = B + 0xcfd13u; " + clear_actor},
        31: {0xd1776: "", 0xd17f0: "", 0xd17f6: ""},
    }
    direct_address = re.compile(r"^  /\*([a-f0-9]+)\*/ r\d+ = \(B \+ 0xf7670u\) /\* TalkDummy \*/;\n", re.M)
    displacement = (record.offset - SWD_GOT_BASE) & 0xffffffff
    got_literals = re.compile(rf"^  /\*([a-f0-9]+)\*/ /\* =([a-f0-9]+) \*/ r\d+ = {displacement:#x}u;\n", re.M)
    regions = {(record.offset, 4), (record.target, record.size)}
    include = '#include "swd_map_objects.h"\n'
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        shard = int(path.stem.rsplit("_", 1)[1])
        source = path.read_text(encoding="utf-8")
        edits = edits_by_shard.get(shard, {}).copy()
        edits.update({int(match[1], 16): "" for match in direct_address.finditer(source)})
        for match in got_literals.finditer(source):
            edits[int(match[1], 16)] = ""
            pool = int(match[2], 16)
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected script actor displacement at {pool:#x}")
            regions.add((pool, 4))

        for pc in DIRECT_ACCESSES.get(shard, ()):
            original = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)[1]
            edits[pc] = port_accesses(original, r"r\d+")
            if edits[pc] == original:
                raise ValueError(f"Missing script actor field at {pc:#x}")

        if shard == 7:
            source = source.replace("LD16((B + 0xf7670u) + 0x24u) != 0xffffu; /* TalkDummy */",
                                    f"{ACTOR}.actor_id != UINT16_MAX;")
        if shard == 27:
            start = source.index("void swd_f_000bd088(rc_state *s)")
            source = source[:start] + port_accesses(source[start:], "r11")
        if edits:
            source = replace_instructions(source, edits)
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
            write_changed(path, source.encode("utf-8"))
    return regions
