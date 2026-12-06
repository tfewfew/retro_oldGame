"""Name the per-role battle gauge and skill training state."""

import re

from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


ARRAY = "swd_role_battle_progress"
BATTLE_PROGRESS_BINDINGS = {
    0xdfb3c: (
        "MainRole2", ARRAY, 0x180,
        tuple((pc, SWD_GOT_BASE) for pc in (0x5776c, 0x5bd48, 0x5ff4c, 0x61a30, 0x626cc, 0x6342c,
                                           0x75ac8, 0x7632c, 0x9a378, 0x9b9ec, 0xccfc8)),
    ),
}


def read(register, index, field):
    return f"{register} = {ARRAY}[{index}].{field};"


def write(index, field, value):
    return f"{ARRAY}[{index}].{field} = {value};"


def progress_read(register, index):
    return read(register, index, "skill_progress")


def progress_write(index, value):
    return write(index, "skill_progress", value)


EDITS = {
    0: {
        0x2eba0: "if (!buffer && !r1) goto L_2eba6;",
        0x2ebb6: "r0 = (uint32_t)swd_store_transfer_count(\n"
                 "  swd_write_file(swd_load_stream(m + r4), buffer ? buffer : swd_game_pointer(m, r1), r2),\n"
                 "  swd_game_pointer(m, r3));",
    },
    8: {
        **dict.fromkeys((0x57716, 0x57718, 0x5771a, 0x5771e), ""),
        0x57720: f"r14 = B + 0x57725u; memset({ARRAY}, 0, sizeof({ARRAY}));",
    },
    9: {
        **dict.fromkeys((0x5b838, 0x5b84a, 0x5b84e, 0x5b878, 0x5b880, 0x5b882, 0x5f834, 0x5f846, 0x5f862), ""),
        0x5b886: "r14 = B + 0x5b88bu; RC_DIRECT_CALL(B + 0x7e6e9u, B + 0x5b88bu, "
                 f"swd_f_0007e6e8_body(s, &swd_party_placements[r6], &{ARRAY}[r2]));",
        0x5f856: "r6 = 0u;",
        0x5f868: progress_read("r2", "r6"),
        0x5f890: read("r2", "r6", "skill_requirement"),
        0x5f8b8: read("r2", "r6", "next_skill"),
        0x5f8de: "r3 = 0x28au;\nr6 += 1u;",
    },
    10: {
        **dict.fromkeys((0x61020, 0x61032, 0x6103c, 0x61042, 0x61044, 0x61048,
                         0x610f4, 0x61104, 0x61110, 0x61114, 0x614b8, 0x614c4, 0x614d2,
                         0x61b0e, 0x61b1a, 0x61b1c, 0x61b22, 0x61b24, 0x61b28,
                         0x61ba8, 0x61baa, 0x61bae, 0x61eb6, 0x61ec8, 0x61ed2, 0x61ed8, 0x61eda, 0x61ede,
                         0x6202e, 0x62040, 0x62042, 0x62048, 0x6204a, 0x6204e,
                         0x627f0, 0x62800, 0x62810, 0x62814, 0x628c0,
                         0x6359c, 0x635a0, 0x635aa, 0x635ac, 0x63628, 0x6362a, 0x6362e,
                         0x63e8e, 0x63e94, 0x63e96), ""),
        0x614d6: "r3 = r2;",
        0x628c4: "r8 = r3;",
        **{pc: progress_read("r2", "r3") for pc in (0x6104c, 0x61b2c, 0x61bb2, 0x61ee2, 0x62052,
                                                   0x62818, 0x63632, 0x63e9a)},
        **{pc: progress_write("r3", "r2") for pc in (0x61050, 0x61b30, 0x61bb6, 0x61ee6, 0x62056,
                                                    0x6281c, 0x63636, 0x63e9e)},
        **{pc: read("r2", "r3", "next_skill") for pc in (0x61118, 0x614da, 0x635a4)},
        **{pc: "if (!fz) { " + progress_read("r2", "r3") + " }" for pc in (0x6111e, 0x614e0, 0x635b0)},
        **{pc: "if (!fz) { " + progress_write("r3", "r2") + " }" for pc in (0x61122, 0x614e4, 0x635b6)},
        0x628c8: progress_read("r3", "r8"),
        0x628ce: progress_write("r8", "r3"),
    },
    13: {
        **dict.fromkeys((0x75954, 0x7595e, 0x75966, 0x75968, 0x7596a, 0x7598c, 0x75990, 0x759a0,
                         0x759b4, 0x759bc, 0x759c2, 0x759c8, 0x759d8, 0x759da, 0x759f8, 0x75a0c,
                         0x75a24, 0x75a38, 0x75a42, 0x75a4a, 0x75a54, 0x75a74, 0x75a86,
                         0x76232, 0x76234, 0x76238, 0x7623a), ""),
        0x7596e: read("r1", "r3", "next_skill"),
        0x75994: read("r1", "r3", "next_skill"),
        0x759cc: write("r3", "skill_requirement", "r0"),
        0x759ce: write("r3", "next_skill", "r9"),
        0x759de: progress_read("r0", "r3"),
        0x759e0: read("r1", "r3", "skill_requirement"),
        0x759e6: read("r1", "r3", "next_skill"),
        0x75a50: f"r1 = (uint16_t){ARRAY}[r2].next_skill;",
        0x75a8e: "r12 = r3;",
        0x75a94: progress_write("r12", "r4"),
        0x75a98: write("r12", "skill_requirement", "r0"),
        0x75aa2: write("r12", "next_skill", "r2"),
        0x75ab0: write("r12", "next_skill", "r3"),
        0x7623e: read("r1", "r2", "next_skill"),
        0x76248: progress_read("r1", "r2"),
        0x7624c: progress_write("r2", "r3"),
        0x76258: "if ((!fz && fn == fv)) { " + progress_write("r2", "r1") + " }",
    },
    15: {
        0x7e6e8: "sp -= sizeof(output) + sizeof(progress);\n"
                 "memcpy(sp, &output, sizeof(output));\nmemcpy(sp + sizeof(output), &progress, sizeof(progress));",
        0x7e6f8: "",
        0x7e7bc: "",
        0x7e7c4: "((SwdBattleRole*)(m + r4))->party->man_data2 = progress;",
    },
    20: {
        **dict.fromkeys((0x9a164, 0x9a166, 0x9a16a, 0x9b7ba, 0x9b7c6), ""),
        0x9a16c: f"r14 = B + 0x9a171u; swd_memory_move({ARRAY}, swd_game_pointer(m, r1), sizeof({ARRAY}));",
        0x9b7bc: f"r2 = sizeof({ARRAY});",
        0x9b7ca: "r14 = B + 0x9b7cfu; CALL_WITH_OUTPUT(swd_write_native_file_buffer, B + 0x2eb95u, "
                 f"B + 0x9b7cfu, {ARRAY});",
    },
    29: {
        **dict.fromkeys((0xccbb2, 0xccbb6, 0xccbb8, 0xccbba, 0xccbbe, 0xccbc4, 0xccbc8, 0xccbca,
                         0xccbd0, 0xccbd4, 0xccbd6, 0xccbdc, 0xccbe0, 0xccbe2), ""),
        **{pc: f"r14 = B + {pc + 5:#x}u; {ARRAY}[{index}] = (SwdManData2){{0}};"
           for index, pc in enumerate((0xccbc0, 0xccbcc, 0xccbd8, 0xccbe4))},
    },
}


def update_progress_loader(source):
    source = source.replace(
        "void swd_f_0007e6e8_body(rc_state *s, const struct SwdBattleActorPlacement *output)",
        "void swd_f_0007e6e8_body(rc_state *s, const struct SwdBattleActorPlacement *output, SwdManData2* progress)",
        1,
    )
    # Both private arguments are above the original 48-byte frame on resume.
    return source.replace(
        "  swd_f_0007e6e8_body(s, output);",
        "  SwdManData2* progress;\n"
        "  memcpy(&progress, s->stack + 0x30u + sizeof(output), sizeof(progress));\n"
        "  swd_f_0007e6e8_body(s, output, progress);",
        1,
    ).replace("/*7e878*/ { uint8_t *a_ = sp; uint8_t *w_ = (sp + 36u + sizeof(output));",
              "/*7e878*/ { uint8_t *a_ = sp; uint8_t *w_ = (sp + 36u + sizeof(output) + sizeof(progress));", 1)


def port_role_battle_progress(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_PROGRESS_BINDINGS)
    for shard, edits in EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        if shard == 0:
            source = source.replace(
                "void swd_f_0002eb94(rc_state *s) {",
                "void swd_f_0002eb94(rc_state *s) {\n  swd_write_native_file_buffer(s, NULL);\n}\n\n"
                "void swd_write_native_file_buffer(rc_state *s, const void* buffer) {", 1,
            )
        if shard == 15:
            source = update_progress_loader(source)
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))

    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace(
        "struct SwdBattleActorPlacement;\n", "struct SwdBattleActorPlacement;\nstruct SwdManData2;\n", 1,
    ).replace(
        "void swd_f_0002eb94(rc_state *s);\n",
        "void swd_f_0002eb94(rc_state *s);\nvoid swd_write_native_file_buffer(rc_state *s, const void* buffer);\n",
        1,
    ).replace(
        "void swd_f_0007e6e8_body(rc_state *s, const struct SwdBattleActorPlacement *output);",
        "void swd_f_0007e6e8_body(rc_state *s, const struct SwdBattleActorPlacement *output, struct SwdManData2* progress);",
        1,
    )
    write_changed(path, source.encode("utf-8"))

    legacy = re.compile(r"\b(?:0x129d84u|0xffffee64u|MainRole2)\b")
    for path in lifted.glob("swd_funcs_*.c"):
        if legacy.search(path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy role battle progress access in {path.name}")
    return regions
