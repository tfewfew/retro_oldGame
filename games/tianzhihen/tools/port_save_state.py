"""Use the native save checksums, menu mode and selected slot index."""

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


SAVE_STATE_BINDINGS = {
    0xe0350: ("slPTR", "swd_selected_save_index", 4, (
        (0x98d1c, 0x98ce0), (0x98d40, 0x98d2c), (0x995f8, 0x995bc),
        *((pc, SWD_GOT_BASE) for pc in (0x9b128, 0x9b284, 0x9bd60, 0x9c674)),
    )),
    0xe035c: ("sums1", "swd_save_primary_checksum", 12,
              tuple((pc, SWD_GOT_BASE) for pc in (0x994d8, 0x9a2e8, 0x9b97c))),
    0xe0368: ("SLm", "swd_save_menu_mode", 4,
              tuple((pc, SWD_GOT_BASE) for pc in (0x9a2bc, 0x9b11c, 0x9b968, 0x9bd38, 0x9c654))),
    0xe0378: ("sums2", "swd_save_secondary_checksum", 12,
              tuple((pc, SWD_GOT_BASE) for pc in (0x9a2ec, 0x9b980))),
}

PRIMARY = "swd_save_primary_checksum"
SECONDARY = "swd_save_secondary_checksum"


def reset_checksum(state, sum_register):
    return (f"{state} = (SwdGameChecksum){{.rolling = (uint16_t)r1, "
            f".multiplier = (uint16_t)r2, .increment = (uint16_t)r3, .sum = {sum_register}}};")


def checksum_buffer(pc, state, buffer="swd_game_pointer(m, r1)"):
    return f"r14 = B + {pc + 5:#x}u; swd_checksum_add_buffer((uint8_t*)&{state}, {buffer}, r2);"


CHECKSUM_EDITS = {
    **dict.fromkeys((
        0x990ae, 0x990c4, 0x990c8, 0x990cc, 0x990d0, 0x992a2, 0x9944c,
        0x9998a, 0x99992, 0x9999e, 0x999a0, 0x999a2, 0x999a4, 0x999a8, 0x999aa, 0x999ac, 0x999ae, 0x999b0,
        0x99aca, 0x99d1c, 0x99d92, 0x9a220, 0x9b382, 0x9b38a, 0x9b39a, 0x9b39e,
        0x9b3a2, 0x9b3a4, 0x9b3a6, 0x9b3a8, 0x9b3ac, 0x9b3b0, 0x9b3b2, 0x9b3b4,
        0x9b4ba, 0x9b4f6, 0x9b6fc, 0x9b8cc, 0x9b8d8, 0x9b8e2,
    ), ""),
    0x990d4: reset_checksum(PRIMARY, "r10"),
    0x999a6: reset_checksum(PRIMARY, "r6"),
    0x999b2: reset_checksum(SECONDARY, "r6"),
    0x9b3a0: reset_checksum(PRIMARY, "r5"),
    0x9b3ae: reset_checksum(SECONDARY, "r5"),
    **{pc: checksum_buffer(pc, PRIMARY) for pc in (0x992a8, 0x99456, 0x99ad0)},
    **{pc: checksum_buffer(pc, PRIMARY, "swd_game_flags") for pc in (0x99d22, 0x9b4bc)},
    **{pc: checksum_buffer(pc, SECONDARY) for pc in (0x99d98, 0x9a226, 0x9b6fe, 0x9b8ce)},
    0x9b4fc: checksum_buffer(0x9b4fc, PRIMARY, "swd_map_objects.role_resource"),
    0x9b8dc: f"r1 = {PRIMARY}.sum;",
    0x9b8e6: f"r1 = {SECONDARY}.sum;",
}

MENU_EDITS = {
    **dict.fromkeys((
        0x98cd4, 0x98cdc, 0x98cde, 0x98d24, 0x98d28, 0x98d2a, 0x995b2, 0x995b8, 0x995ba,
        0x998cc, 0x998d8, 0x9aede, 0x9aee0, 0x9afc8, 0x9afd4, 0x9b156, 0x9b164, 0x9b30c, 0x9b33e,
        0x9bb56, 0x9bb88, 0x9bc8e, 0x9bc94, 0x9bd96, 0x9bd9c,
        0x9bf68, 0x9bf6c, 0x9c0cc, 0x9c0d0, 0x9c126, 0x9c12a, 0x9c1d6, 0x9c1da, 0x9c250, 0x9c254,
        0x9c368, 0x9c36a, 0x9c3a0, 0x9c3a2, 0x9c3bc, 0x9c3be, 0x9c4e6, 0x9c4f0, 0x9c4f8,
        0x9c57a, 0x9c57c, 0x9c5f4,
    ), ""),
    **{pc: f"{register} = swd_selected_save_index;" for pc, register in {
        0x98cec: "r0", 0x98d32: "r2", 0x9afda: "r0", 0x9b16a: "r2", 0x9bf6e: "r2", 0x9c0d2: "r2",
        0x9c12c: "r2", 0x9c1dc: "r2", 0x9c256: "r0", 0x9c36c: "r3", 0x9c3a4: "r0", 0x9c3c0: "r0",
        0x9c4fc: "r11", 0x9c57e: "r0", 0x9c590: "r1", 0x9c596: "r1", 0x9c5da: "r1", 0x9c5e0: "r1",
        0x9c5f8: "r3",
    }.items()},
    **{pc: f"swd_selected_save_index = {register};" for pc, register in {
        0x995bc: "r4", 0x9bc96: "r3", 0x9bf74: "r12", 0x9c0d8: "r12", 0x9c0f2: "r0", 0x9c132: "r12",
        0x9c1e2: "r12", 0x9c1fc: "r0", 0x9c26a: "r0", 0x9c3b2: "r1", 0x9c528: "r3",
    }.items()},
    **{pc: f"{register} = swd_save_menu_mode;" for pc, register in {
        0x9aee4: "r3", 0x9b1c0: "r2", 0x9bda2: "r10", 0x9bdd6: "r2", 0x9bf46: "r3", 0x9bf5c: "r3",
        0x9bfd2: "r3", 0x9c07e: "r3", 0x9c0c2: "r3", 0x9c11a: "r3", 0x9c1a6: "r3", 0x9c1cc: "r3",
        0x9c23a: "r3", 0x9c374: "r3", 0x9c444: "r3", 0x9c4ac: "r3", 0x9c538: "r3", 0x9c56c: "r3",
        0x9c592: "r3", 0x9c598: "r3", 0x9c5dc: "r3", 0x9c5e2: "r3",
    }.items()},
    **{pc: f"swd_save_menu_mode = {register};" for pc, register in {
        0x998da: "r6", 0x9b342: "r5", 0x9bb8c: "r3", 0x9c036: "r3", 0x9c05e: "r3", 0x9c22a: "r3",
        0x9c3da: "r3", 0x9c58c: "r3", 0x9c5c0: "r9", 0x9c61e: "r2", 0x9c63a: "r2",
    }.items()},
    **{pc: "if (!fz && fn == fv) { swd_save_menu_mode = r3; }" for pc in (0x9bfe8, 0x9c10a, 0x9c1bc, 0x9c214)},
    0x9c090: "if (fz) { swd_save_menu_mode = r2; }",
    0x9bb8c: "swd_save_menu_mode = r3; (void)swd_take_save_menu_direction();",
    # The load list starts at automatic slot 0. The save list starts at slot 1.
    0x9bf7c: "if (fn != fv || (fz && SWD_GAME_READ(extension_running) != 1)) { goto L_9c25e; }",
    0x9c13a: "if (fn != fv || (fz && SWD_GAME_READ(extension_running) != 1)) { goto L_9c3ac; }",
    0x9c508: "r2 = (uint32_t)((int32_t)r2 >> 6) - r0;\n"
             "{\n"
             "  const SwdSaveSlot* slot = swd_save_slot((int32_t)r2);\n"
             "  if (!slot) goto L_9c538;\n"
             "  r3 = (uint32_t)slot->index;\n"
             "}",
}


def port_save_state(lifted, module, got):
    regions = menu_array_regions(module, got, SAVE_STATE_BINDINGS)
    path = lifted / "swd_funcs_020.c"
    source = path.read_text(encoding="utf-8")
    obsolete_slot_read = (
        "  r3 = swd_game_offset(swd_save_slot((int32_t)r2));\n"
        "  if (!r3) goto L_9c538;\n"
        "  r2 = LD32(sp + 4u);\n"
        "  r3 = LD32(r3);\n"
    )
    if source.count(obsolete_slot_read) != 1:
        raise ValueError("Unexpected save list selection")
    source = replace_instructions(source.replace(obsolete_slot_read, ""), CHECKSUM_EDITS | MENU_EDITS)
    start = source.index("\n", source.rindex("#include ")) + 1
    declarations = """
static SwdGameChecksum swd_save_primary_checksum;
static SwdGameChecksum swd_save_secondary_checksum;
static uint32_t swd_save_menu_mode;
static uint32_t swd_selected_save_index;
"""
    write_changed(path, (source[:start] + declarations + source[start:]).encode("utf-8"))
    return regions
