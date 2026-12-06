"""Store follower paths by party index and pass the pathfinder its native byte buffer."""

from port_events import replace_instructions
from port_result_outputs import port_result_routines
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


COMPANY_PATH_SLOT = 0xe0344
COMPANY_PATH_BINDING = "swd_map_objects.company_paths"
COMPANY_PATH_POOLS = (0x98bdc, 0xca0cc, 0xcdf8c, 0xcea68, 0xcee5c)


def new_path(pc, output):
    return (f"r14 = B + {pc + 5:#x}u;\n"
            f"CALL_WITH_OUTPUT(swd_f_0004fa7c_body, B + 0x4fa7du, B + {pc + 5:#x}u, {output});")


COMPANY_PATH = "swd_map_objects.company_paths"
FOLLOWER_PATH = f"{COMPANY_PATH}[r8]"
FOLLOWER_MOVEMENT = {
    **dict.fromkeys((0x9893c, 0x98940, 0x98948, 0x9894a, 0x9894c, 0x9894e, 0x98952, 0x9895c, 0x9896a,
                     0x98990, 0x989ec, 0x98a14, 0x98a1c, 0x98a2c, 0x98a3e, 0x98a46, 0x98a52, 0x98a7a,
                     0x98a7c, 0x98a84, 0x98ad0, 0x98af4, 0x98af6, 0x98b08), ""),
    0x9893a: "if (r8 >= SWD_COMPANY_CAPACITY) goto L_989dc;",
    0x98954: f"r2 = {FOLLOWER_PATH}.role_id;",
    0x9895e: f"r3 = {FOLLOWER_PATH}.state;",
    0x98964: f"r3 = {FOLLOWER_PATH}.cursor;",
    0x9896c: f"r3 = swd_company_path_step(&{FOLLOWER_PATH}, r3);",
    0x98998: f"r2 = {FOLLOWER_PATH}.cursor;",
    0x9899a: f"{FOLLOWER_PATH}.offset_y = (int16_t)r3;",
    0x9899c: f"{FOLLOWER_PATH}.offset_x = (int16_t)r3;",
    0x989a6: f"{FOLLOWER_PATH}.cursor = (uint16_t)r1;",
    0x989c4: f"r4 = {FOLLOWER_PATH}.state;",
    0x989ce: f"{FOLLOWER_PATH}.cursor = (uint16_t)r7;",
    0x989d2: f"{FOLLOWER_PATH}.state = (uint8_t)r4;",
    0x989d6: f"{FOLLOWER_PATH}.offset_x = (int16_t)r2;",
    0x989da: f"{FOLLOWER_PATH}.offset_y = (int16_t)r3;",
    0x989ee: f"r14 = B + 0x989f3u;\nmemset(&{FOLLOWER_PATH}, 0xff, sizeof({FOLLOWER_PATH}));",
    0x98a32: new_path(0x98a32, f"{FOLLOWER_PATH}.steps"),
    0x98a40: f"r3 = {FOLLOWER_PATH}.cursor;",
    0x98a48: f"r4 = swd_company_path_step(&{FOLLOWER_PATH}, r3);",
    0x98a4c: f"{FOLLOWER_PATH}.role_id = (uint16_t)r4;",
    0x98a5c: f"r2 = {FOLLOWER_PATH}.flags;",
    0x98a5e: f"{FOLLOWER_PATH}.start_x = (int16_t)r9;",
    0x98a68: f"{FOLLOWER_PATH}.start_y = (int16_t)r6;",
    0x98a6e: f"{FOLLOWER_PATH}.cursor = (uint16_t)r3;",
    0x98a70: f"{FOLLOWER_PATH}.flags = (uint8_t)r2;",
    0x98a72: f"{FOLLOWER_PATH}.state = (uint8_t)r3;",
    0x98aa4: f"r2 = {FOLLOWER_PATH}.cursor;",
    0x98abe: f"{FOLLOWER_PATH}.cursor = (uint16_t)r0;",
    0x98ad8: f"r1 = swd_company_path_step(&{FOLLOWER_PATH}, r2);",
    0x98b10: f"{FOLLOWER_PATH}.cursor = (uint16_t)r2;",
}

FOLLOWER_UPDATE = {
    **dict.fromkeys((0xc9b88, 0xc9b8c, 0xc9ba4, 0xc9bb4, 0xc9bbc, 0xc9c0e, 0xc9c12), ""),
    0xc9bbe: f"r12 = swd_company_path_step(&{COMPANY_PATH}[r4], r3);",
    0xc9bca: f"r2 = (uint16_t){COMPANY_PATH}[r4].offset_x;",
    0xc9bd2: f"r0 = (uint16_t){COMPANY_PATH}[r4].offset_y;",
    0xc9c14: f"r5 = r4 < SWD_COMPANY_CAPACITY ? {COMPANY_PATH}[r4].role_id : 0xffffu;",
    0xc9c1a: f"r3 = {COMPANY_PATH}[r4].cursor;",
    0xc9f68: f"r2 = {COMPANY_PATH}[r4].cursor;",
    0xc9f78: f"{COMPANY_PATH}[r4].cursor = (uint16_t)r2;",
}

FOLLOWER_LIFETIME = {
    **dict.fromkeys((0xcdf36, 0xcdf3c, 0xcdf48, 0xcdf4a,
                     0xce214, 0xce220, 0xce224, 0xce228, 0xce22a, 0xce232, 0xce234,
                     0xcecac, 0xcecae, 0xcecb6, 0xcecb8, 0xcecbc, 0xcecc2,
                     0xcecf0, 0xcecf8, 0xced6c, 0xcedfa, 0xcedfc, 0xcee00, 0xcee02, 0xcee06), ""),
    0xcdf4e: f"r14 = B + 0xcdf53u;\nmemset(&{COMPANY_PATH}[r3], 0xff, sizeof({COMPANY_PATH}[r3]));",
    0xce22e: f"r14 = B + 0xce233u;\nmemset({COMPANY_PATH}, 0xff, sizeof({COMPANY_PATH}));",
    0xcecbe: f"r1 = {COMPANY_PATH}[r9].cursor;",
    0xcecf2: f"r3 = {COMPANY_PATH}[r9].cursor;",
    0xcecfa: f"r0 = swd_company_path_step(&{COMPANY_PATH}[r9], r3);",
    0xced72: f"r14 = B + 0xced77u;\nmemset(&{COMPANY_PATH}[r9], 0xff, sizeof({COMPANY_PATH}[r9]));",
    0xcee0a: f"r14 = B + 0xcee0fu;\nmemmove({COMPANY_PATH} + r9, {COMPANY_PATH} + r10, "
             f"r6 * sizeof({COMPANY_PATH}[0]));\n"
             f"memset(&{COMPANY_PATH}[SWD_COMPANY_CAPACITY - 1], 0xff, sizeof({COMPANY_PATH}[0]));",
}


def port_company_paths(lifted, module, got):
    record = got[COMPANY_PATH_SLOT]
    if (record.symbol, record.size, read_word(module.initial, record.target, record.size)) != ("CompanyPath", 0x10e0, 0):
        raise ValueError("Unexpected follower path storage")
    for pool in COMPANY_PATH_POOLS:
        if read_word(module.initial, pool, 4) != (record.offset - SWD_GOT_BASE) & 0xffffffff:
            raise ValueError(f"Unexpected follower path displacement at {pool:#x}")

    port_result_routines(lifted, {
        0x4fa7c: ("uint8_t", 36 + 12, (0x4faac, 0x4fac8, 0x4fb60), {
            0x4fa86: "r6 = LD32(sp + 0x30u + sizeof(output));",
            0x4fa8a: "r7 = LD32(sp + 0x34u + sizeof(output));",
            0x4fa8e: "r4 = 0;",
            0x4fa96: "r1 = LD32(sp + 0x38u + sizeof(output));",
            0x4fa9a: "output[0] = UINT8_MAX;",
            0x4fb44: "if (r4 == SWD_MAP_PATH_STEP_CAPACITY - 1u) goto L_4fb4e;\n"
                     "output[r4++] = (uint8_t)r0;",
            0x4fb52: "output[r4] = UINT8_MAX;",
        }),
    }, (7,))

    existing_buffer = "swd_game_pointer(m, LD32(sp + 0xcu))"
    edits_by_shard = {
        7: {},
        19: {0x979be: new_path(0x979be, existing_buffer)},
        20: FOLLOWER_MOVEMENT,
        27: {pc: new_path(pc, existing_buffer) for pc in (0xbc3dc, 0xbc5c0)},
        29: FOLLOWER_UPDATE,
        30: FOLLOWER_LIFETIME,
    }
    for shard, edits in edits_by_shard.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return {(record.offset, 4), (record.target, record.size), *((pool, 4) for pool in COMPANY_PATH_POOLS)}
