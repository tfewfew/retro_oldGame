"""Keep the active map-role paths and pathfinder outputs in named records."""

import re

from port_android import FUNCTION
from port_company_paths import new_path
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ROLE_PATH_SLOT = 0xe0328
ROLE_PATH_NAME = "swd_map_objects.role_paths"
ROLE_PATH_BINDINGS = {
    ROLE_PATH_SLOT: ("Path", ROLE_PATH_NAME, 0x97e0,
                     ((0x97a18, 0x9795c), (0x97b04, 0x97a26), (0x97c7c, 0x97b6a),
                      (0xbc3fc, 0xbc35e), (0xcd9e8, 0xcd8a0),
                      *((pc, SWD_GOT_BASE) for pc in (
                          0x987fc, 0xbc97c, 0xbcb50, 0xbce00, 0xbd40c, 0xbe1b0, 0xbee94,
                          0xc08f8, 0xc1518, 0xca0b0, 0xcbd74, 0xcdf78, 0xcea5c, 0xcfd40)))),
}


def field(index, member):
    return f"{ROLE_PATH_NAME}[{index}].{member}"


def read(register, index, member, signed_type=None):
    value = field(index, member)
    if signed_type:
        value = f"(uint32_t)(int32_t)({signed_type}){value}"
    return f"{register} = {value};"


def store(index, member, register, type_name="uint16_t"):
    return f"{field(index, member)} = ({type_name}){register};"


def read_step(register, path, step):
    return f"{register} = swd_map_role_path_step({path}, {step});"


def clear_path(pc, index):
    return f"r14 = B + {pc + 5:#x}u; swd_clear_map_role_path({index});"


ACTOR_MOVEMENT = {
    # Path creation keeps the selected index in r4 across the pathfinder call.
    **dict.fromkeys((0x97950, 0x97958, 0x9795a, 0x97972, 0x9798a, 0x979a0,
                     0x979b0, 0x979b6, 0x979ba, 0x979e6, 0x979ec), ""),
    0x97970: read("r2", "r4", "role_id"),
    0x979be: new_path(0x979be, field("r4", "steps")),
    0x979f0: store("r4", "arrival_animation", "r6", "int16_t"),
    0x979f2: store("r4", "arrival_speed", "r6", "int16_t"),
    0x979f4: store("r4", "arrival_direction", "r6", "int16_t"),
    0x979f6: store("r4", "role_id", "r9"),
    0x979fa: store("r4", "target_x", "r12"),
    0x979fe: store("r4", "target_y", "r11"),
    0x97a02: store("r4", "cursor", "r1"),
    0x97a04: read("r3", "r4", "flags"),
    0x97a0e: store("r4", "flags", "r3", "uint8_t"),
    # Direction updates retain the selected record index in r5.
    **dict.fromkeys((0x97a20, 0x97a22, 0x97a24, 0x97a26, 0x97a2c, 0x97a5a,
                     0x97a68, 0x97adc, 0x97ae2, 0x97af8), ""),
    0x97a34: read("r1", "r2", "role_id"),
    0x97a3a: read("r4", "r2", "flags"),
    0x97a5e: "r5 = r2;",
    0x97a62: read("r2", "r5", "cursor"),
    0x97a6a: read_step("r7", "r5", "r2"),
    0x97a70: read("r14", "r5", "retry_count"),
    0x97a8e: read("r12", "r5", "cursor"),
    0x97a96: store("r5", "step_y", "r2", "int16_t"),
    0x97a98: store("r5", "step_x", "r2", "int16_t"),
    0x97aa6: store("r5", "cursor", "r12"),
    0x97aaa: read("r12", "r5", "retry_count"),
    0x97ab2: store("r5", "retry_count", "r12", "uint8_t"),
    0x97ac0: read("r7", "r5", "cursor"),
    0x97aca: store("r5", "retry_count", "r3", "uint8_t"),
    0x97acc: store("r5", "cursor", "r7"),
    0x97ace: store("r5", "step_x", "r4", "int16_t"),
    0x97ad0: store("r5", "step_y", "r2", "int16_t"),
    0x97ae6: read("r3", "r2", "cursor"),
    0x97af0: store("r2", "cursor", "r3"),
    0x97afa: clear_path(0x97afa, "r5"),
    # Random movement uses r6 for either the matching record or a free one.
    **dict.fromkeys((0x97b5c, 0x97b66, 0x97b68, 0x97b6e, 0x97b74, 0x97b8e, 0x97bb4,
                     0x97bbc, 0x97bc2, 0x97bcc, 0x97bce, 0x97bee, 0x97bf6), ""),
    0x97b7c: read("r1", "r2", "role_id"),
    0x97b82: read("r1", "r2", "flags"),
    0x97bb2: read("r2", "r3", "role_id"),
    0x97bd2: store("r6", "role_id", "r4"),
    0x97bd4: store("r6", "cursor", "r1"),
    0x97bd6: store("r6", "target_x", "r1"),
    0x97bd8: store("r6", "target_y", "r1"),
    0x97bda: read("r3", "r6", "flags"),
    0x97bdc: store("r6", "steps[0]", "r12", "uint8_t"),
    0x97be8: store("r6", "flags", "r3", "uint8_t"),
    0x97c12: "if (fz || fn != fv) { " + store("r6", "steps[0]", "r5", "uint8_t") + " }",
    0x97c14: "if (!fz && fn == fv) { " + read("r5", "r6", "steps[0]") + " }",
    0x97c1c: read("r3", "r6", "retry_count"),
    0x97c3a: store("r6", "cursor", "r3"),
    0x97c3e: read("r4", "r6", "retry_count"),
    0x97c42: store("r6", "step_y", "r2", "int16_t"),
    0x97c4a: store("r6", "step_x", "r2", "int16_t"),
    0x97c4c: store("r6", "retry_count", "r4", "uint8_t"),
    0x97c56: store("r6", "cursor", "r0"),
    0x97c58: store("r6", "retry_count", "r0", "uint8_t"),
    0x97c5e: store("r6", "step_x", "r2", "int16_t"),
    0x97c60: store("r6", "step_y", "r3", "int16_t"),
    0x97c66: read("r3", "r6", "cursor"),
    0x97c76: store("r6", "cursor", "r3"),
    # The script runner cancels movement and clears any queued destination.
    **dict.fromkeys((0x9807e, 0x9808c, 0x9809a, 0x980a2, 0x980a6,
                     0x984e6, 0x984ea, 0x9854a, 0x9854e), ""),
    0x98098: read("r2", "r5", "role_id"),
    0x980aa: read("r3", "r5", "flags"),
    0x984f0: read("r1", "r5", "cursor"),
    0x984f6: "r2 = r1;",
    0x984fa: read_step("r0", "r5", "r2"),
    0x98552: clear_path(0x98552, "r5"),
    0x9855e: store("r5", "queued_role_id", "r3"),
    0x98560: store("r5", "queued_cursor", "r3"),
    0x98562: store("r5", "queued_x", "r3"),
    0x98564: store("r5", "queued_y", "r3"),
    0x98566: read("r3", "r5", "flags"),
}

MAP_UPDATE = {
    **dict.fromkeys((0xc99e0, 0xc9a6e, 0xc9a72, 0xc9a76, 0xc9aaa, 0xc9b1a, 0xc9b70,
                     0xcbd28, 0xcbd2a, 0xcbd2e, 0xcbd3c, 0xcbd44, 0xcbd48), ""),
    0xc9a6a: "r4 = 0;",
    0xc9a98: read("r12", "r4", "step_x", "int16_t"),
    0xc9a9c: read("r14", "r4", "step_y", "int16_t"),
    0xc9ab8: read_step("r2", "r4", "r2"),
    0xc9b16: "r4 += 1u;",
    0xc9b1e: "(void)ADDS(r4, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xc9b22: read("r5", "r4", "role_id"),
    0xc9b2e: read("r2", "r4", "cursor"),
    0xc9b5e: read("r14", "r4", "flags"),
    0xc9b6c: "r4 += 1u;",
    0xc9b74: "(void)ADDS(r4, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xc9c8e: read("r2", "r4", "target_x"),
    0xc9cdc: read("r3", "r4", "cursor"),
    0xc9cf0: store("r4", "cursor", "r3"),
    0xca120: read("r2", "r4", "target_y"),
    0xca12e: read("r2", "r4", "arrival_animation", "int16_t"),
    0xca146: read("r2", "r4", "arrival_speed", "int16_t"),
    0xca15a: read("r2", "r4", "arrival_direction", "int16_t"),
    0xca166: read("r2", "r4", "flags", "int8_t"),
    0xcbd3a: read("r1", "r2", "role_id"),
    0xcbd4c: read("r1", "r2", "target_x"),
    0xcbd4e: read("r3", "r2", "target_y"),
}

FIELD_MOVEMENT = {
    # Resuming a queued path looks up the slot in r2 and retains it in r7.
    **dict.fromkeys((0xbc356, 0xbc35a, 0xbc35c, 0xbc35e, 0xbc364, 0xbc37c, 0xbc384,
                     0xbc3a0, 0xbc3ae, 0xbc3d8, 0xbc3f0), ""),
    0xbc36c: read("r1", "r2", "role_id"),
    0xbc372: read("r1", "r2", "flags"),
    0xbc388: "r7 = r2;",
    0xbc38c: read("r2", "r7", "queued_role_id"),
    0xbc39c: read("r3", "r7", "queued_role_id"),
    0xbc3a8: store("r7", "role_id", "r3"),
    0xbc3ac: read("r3", "r7", "queued_x"),
    0xbc3b2: read("r5", "r7", "queued_y"),
    0xbc3b6: store("r7", "cursor", "r2"),
    0xbc3ba: store("r7", "target_x", "r3"),
    0xbc3bc: store("r7", "target_y", "r5"),
    0xbc3be: read("r8", "r7", "flags"),
    0xbc3c2: "r8 &= 0xfffffff0u;",
    0xbc3c8: "r8 |= 0x1u;",
    0xbc3cc: store("r7", "flags", "r8", "uint8_t"),
    0xbc3dc: new_path(0xbc3dc, field("r7", "steps")),
    0xbc3f2: clear_path(0xbc3f2, "r7"),
    # Moving to specified map coordinates selects a record in r4 or r9.
    **dict.fromkeys((0xbc45a, 0xbc464, 0xbc474, 0xbc47c, 0xbc482, 0xbc486, 0xbc488,
                     0xbc4bc, 0xbc4c2, 0xbc4d6, 0xbc53e, 0xbc544, 0xbc550, 0xbc552,
                     0xbc5a8, 0xbc5b2, 0xbc5b6, 0xbc5ba, 0xbc5ce, 0xbc614, 0xbc632,
                     0xbc65a, 0xbc65c, 0xbc660, 0xbc66e, 0xbc672, 0xbc680, 0xbc684,
                     0xbc692, 0xbc698, 0xbc6e0, 0xbc6e6, 0xbc742, 0xbc862, 0xbc86e, 0xbc90e), ""),
    0xbc472: read("r2", "r4", "role_id"),
    0xbc48c: read("r0", "r4", "flags"),
    0xbc4d0: read("r1", "r4", "cursor"),
    0xbc4d8: read_step("r14", "r4", "r1"),
    0xbc556: store("r4", "arrival_animation", "r7", "int16_t"),
    0xbc558: store("r4", "arrival_speed", "r12", "int16_t"),
    0xbc562: store("r4", "arrival_direction", "r7", "int16_t"),
    0xbc564: store("r4", "role_id", "r10"),
    0xbc568: store("r4", "target_x", "r12"),
    0xbc56c: store("r4", "target_y", "r8"),
    0xbc570: store("r4", "cursor", "r14"),
    0xbc574: read("r3", "r4", "flags"),
    0xbc586: store("r4", "flags", "r3", "uint8_t"),
    0xbc598: "r9 = r4;",
    0xbc5c0: new_path(0xbc5c0, field("r9", "steps")),
    0xbc5d8: read("r1", "r9", "cursor"),
    0xbc622: store("r14", "cursor", "r0"),
    0xbc63a: read_step("r3", "r14", "r1"),
    0xbc664: read("r3", "r4", "arrival_animation", "int16_t"),
    0xbc676: read("r3", "r4", "arrival_speed", "int16_t"),
    0xbc688: read("r3", "r4", "arrival_direction", "int16_t"),
    0xbc6aa: store("r4", "cursor", "r1"),
    0xbc6d8: store("r4", "flags", "r3", "uint8_t"),
    0xbc6f8: store("r4", "step_x", "r3", "int16_t"),
    0xbc6fa: store("r4", "step_y", "r3", "int16_t"),
    0xbc74a: store("r9", "step_x", "r3", "int16_t"),
    0xbc74c: store("r9", "step_y", "r3", "int16_t"),
    0xbc86c: read("r2", "r4", "role_id"),
    0xbc886: read("r0", "r4", "target_x"),
    0xbc888: store("r4", "arrival_animation", "r12", "int16_t"),
    0xbc890: store("r4", "arrival_speed", "r7", "int16_t"),
    0xbc898: store("r4", "arrival_direction", "r12", "int16_t"),
    0xbc89c: read("r14", "r4", "role_id"),
    0xbc8a0: read("r1", "r4", "target_y"),
    0xbc8a2: store("r4", "queued_x", "r0"),
    0xbc8a4: store("r4", "queued_role_id", "r14"),
    0xbc8a8: store("r4", "queued_y", "r1"),
    0xbc8ac: "if (!fz) { " + read("r3", "r4", "flags") + " }",
    0xbc8b2: "if (!fz) { " + store("r4", "flags", "r3", "uint8_t") + " }",
    # Stepping an active role path keeps the record index in r4.
    **dict.fromkeys((0xbc9b6, 0xbc9bc, 0xbc9be, 0xbc9c4, 0xbc9dc, 0xbc9e2,
                     0xbc9f8, 0xbca26, 0xbca2c, 0xbca8c, 0xbca90), ""),
    0xbc9cc: read("r2", "r4", "role_id"),
    0xbc9d2: read("r2", "r4", "flags"),
    0xbc9f0: read("r3", "r4", "cursor"),
    0xbc9fa: read_step("r10", "r4", "r2"),
    0xbca10: read("r0", "r4", "retry_count"),
    0xbca18: store("r4", "cursor", "r3"),
    0xbca22: store("r4", "retry_count", "r0", "uint8_t"),
    0xbca3c: read("r6", "r4", "cursor"),
    0xbca3e: store("r4", "retry_count", "r5", "uint8_t"),
    0xbca44: store("r4", "step_x", "r1", "int16_t"),
    0xbca46: store("r4", "cursor", "r6"),
    0xbca48: store("r4", "step_y", "r3", "int16_t"),
    0xbca62: read("r2", "r4", "target_x"),
    0xbca6e: read("r2", "r4", "target_y"),
    0xbcaa2: read("r7", "r4", "target_x"),
    0xbcaa6: read("r4", "r4", "target_y"),
    0xbcaf0: read("r5", "r4", "cursor"),
    0xbcb06: store("r4", "cursor", "r5"),
    0xbcb0a: read("r5", "r4", "retry_count"),
    0xbcb10: store("r4", "retry_count", "r5", "uint8_t"),
    # Stopping movement saves the interrupted destination for the next path.
    **dict.fromkeys((0xbcca6, 0xbccaa, 0xbccae, 0xbccee), ""),
    0xbcca8: "r4 = 0;",
    0xbccb2: "r4 += 1u;",
    0xbccb6: "(void)ADDS(r4, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xbccba: read("r3", "r4", "role_id"),
    0xbccc0: read("r3", "r4", "flags"),
    0xbcce4: read("r2", "r4", "cursor"),
    0xbccf0: "{ uint32_t c_ = ((r1 >> 4) & 1); uint32_t r_ = (r1 << 28); NZ(r_); fc = c_; r0 = r_; }\n"
             "r5 = swd_map_role_path_step(r4, r2);",
    0xbccf6: "",
    0xbcddc: read("r2", "r4", "cursor"),
    0xbcdde: read("r1", "r4", "target_x"),
    0xbcde0: read("r3", "r4", "target_y"),
    0xbcde6: store("r4", "queued_role_id", "r5"),
    0xbcdec: store("r4", "queued_x", "r1"),
    0xbcdee: store("r4", "cursor", "r2"),
    0xbcdf0: store("r4", "queued_y", "r3"),
}

SCRIPT_MOVEMENT = {
    **dict.fromkeys((0xbd3ae, 0xbd3b8, 0xbd3bc, 0xbd41a, 0xbd41e,
                     0xbd4bc, 0xbd4c4, 0xbd4cc, 0xbd4d0, 0xbd4d4, 0xbd4e0,
                     0xbd7ca, 0xbd7ce, 0xbd7da, 0xbd7e6, 0xbe542, 0xbe568, 0xbe574, 0xbe588, 0xbe58c,
                     0xc0852, 0xc0860, 0xc08fe, 0xc0c9c, 0xc0cac, 0xc0cb4,
                     0xc1caa, 0xc1cae, 0xc1ce2, 0xc1ce6, 0xc1cf0, 0xc1d44, 0xc1d48), ""),
    0xbd420: read("r2", "r3", "role_id"),
    0xbd426: clear_path(0xbd426, "r3"),
    0xbd4d6: read("r3", "r3", "role_id"),
    0xbd4de: read("r3", "LD32(sp + 0xf8u)", "flags"),
    0xbd4ea: clear_path(0xbd4ea, "LD32(sp + 0xf8u)"),
    0xbd7d2: read("r3", "0", "role_id"),
    0xbd7e2: read("r1", "r3", "role_id"),
    0xbe58e: read("r2", "r3", "role_id"),
    0xbe594: clear_path(0xbe594, "r3"),
    0xc090a: read("r0", "r5", "role_id"),
    0xc0912: read("r0", "r5", "flags"),
    0xc0cc0: read("r0", "r5", "role_id"),
    0xc0cc8: read("r0", "r5", "flags"),
    0xc1cb2: read("r2", "r3", "flags"),
    0xc1cea: read("r4", "r0", "cursor"),
    0xc1cf2: read_step("r14", "r0", "r4"),
    0xc1d4c: clear_path(0xc1d4c, "r3"),
    0xc2ef0: store("r3", "queued_role_id", "r2"),
    0xc2ef2: store("r3", "queued_cursor", "r2"),
    0xc2ef4: store("r3", "queued_x", "r2"),
    0xc2ef6: store("r3", "queued_y", "r2"),
    0xc2ef8: read("r2", "r3", "flags"),
}

MAP_LIFETIME = {
    **dict.fromkeys((0xcd890, 0xcd89c, 0xcd89e, 0xcd8a2, 0xcd8ac, 0xcd8b0,
                     0xcd8e4, 0xcd8ea, 0xcd8f4, 0xcd93e, 0xcd950,
                     0xcde60, 0xcde64, 0xcde66, 0xcde72, 0xcde7c, 0xcde9c, 0xcdf2e,
                     0xce1e2, 0xce1ea, 0xce1ee, 0xce1f0, 0xce1f2,
                     0xcfd12, 0xcfd16, 0xcfd1a, 0xcfd1c, 0xcfd1e), ""),
    0xcd8b4: "(void)ADDS(r10 + 1u, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xcd8bc: read("r3", "r10", "role_id"),
    0xcd8ee: read("r0", "r10", "cursor"),
    0xcd8f6: read_step("r14", "r10", "r0"),
    0xcd954: "(void)ADDS(r10, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xcde62: "{ uint32_t r_ = 0u; NZ(r_); r2 = r_; }",
    0xcde70: read("r1", "r2", "role_id"),
    0xcde80: "r5 = r2;",
    0xcde94: read("r2", "r5", "cursor"),
    0xcde9e: read_step("r14", "r5", "r2"),
    0xcdf30: clear_path(0xcdf30, "r5"),
    0xce1e6: "r8 = 0;",
    0xce1f6: clear_path(0xce1f6, "r8++"),
    0xce1fa: "(void)ADDS(r8, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
    0xcfd14: "r4 = 0;",
    0xcfd22: clear_path(0xcfd22, "r4++"),
    0xcfd26: "(void)ADDS(r4, ~(uint32_t)SWD_MAP_ROLE_PATH_COUNT, 1);",
}


def port_map_role_paths(lifted, module, got):
    regions = menu_array_regions(module, got, ROLE_PATH_BINDINGS)
    for shard, edits in (
        (19, ACTOR_MOVEMENT), (27, FIELD_MOVEMENT | SCRIPT_MOVEMENT), (29, MAP_UPDATE), (30, MAP_LIFETIME),
    ):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        for call in ({19: (0x979be,), 27: (0xbc3dc, 0xbc5c0)}.get(shard, ())):
            old_output = new_path(call, "swd_game_pointer(m, LD32(sp + 0xcu))").splitlines()[1]
            source = source.replace(f"  {old_output}\n", "", 1)
        source = replace_instructions(source, edits)
        if '#include "swd_map_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n#include "swd_map_objects.h"\n', 1)
        if shard == 29:
            source = FUNCTION.sub(lambda match: "" if match[2] == "000cc0f8" else match[0], source)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace("void swd_f_000cc0f8(rc_state *s);\n", "")
    write_changed(path, source.encode("utf-8"))
    path = lifted / "swd_table.c"
    source = re.sub(r"^  \{0x000cc0f9u, swd_f_000cc0f8, [^\n]+\n", "", path.read_text(encoding="utf-8"), flags=re.M)
    write_changed(path, source.encode("utf-8"))
    return regions
