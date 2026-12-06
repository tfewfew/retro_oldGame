"""Restore the battle party's two command queues as native arrays."""

from port_battle_damage import retired_damage_regions
from port_events import replace_instructions
from source_inputs import write_changed


CURRENT = "swd_party_command_queue"
DEFERRED = "swd_deferred_party_command_queue"
COMMAND_QUEUE_BINDINGS = {
    0xdfc60: ("ManCommandList", CURRENT, 0x28, (0x59030, 0x59e40, 0x5f7e4, 0x5ff74, 0x646fc,
                                            0x653dc, 0x6a408, 0x6e44c, 0x7e60c)),
    0xdfc84: ("BakManCommandList", DEFERRED, 0x28, (0x59e48, 0x5f7e8, 0x6a40c)),
}


def port_battle_command_queues(lifted, module, got):
    regions = retired_damage_regions(module, got, COMMAND_QUEUE_BINDINGS)
    clear_sequences = (
        (8, CURRENT, 0x58fd2, (0x58f9e, 0x58fc6, 0x58fcc, 0x58fce, 0x58fd4, 0x58fd8,
                              0x58fdc, 0x58fe0, 0x58fe4, 0x58fe8, 0x58fec, 0x58ff0, 0x58ff4)),
        (8, CURRENT, 0x59814, (0x597ee, 0x5980a, 0x5980e, 0x59810, 0x59816, 0x5981a,
                              0x5981e, 0x59822, 0x59826, 0x5982a, 0x5982e, 0x59832, 0x59836)),
        (8, DEFERRED, 0x59854, (0x5983c, 0x5984c, 0x5984e, 0x59850, 0x59856, 0x59858,
                               *range(0x5985c, 0x59875, 4))),
        (9, CURRENT, 0x5f60e, (0x5f5dc, 0x5f604, 0x5f608, 0x5f60a, 0x5f610,
                              *range(0x5f614, 0x5f631, 4))),
        (9, DEFERRED, 0x5f63a, (0x5f5e4, 0x5f632, 0x5f634, 0x5f636, 0x5f63c,
                               *range(0x5f63e, 0x5f65b, 4))),
        (10, CURRENT, 0x64a8e, (0x64a6c, 0x64a84, 0x64a88, 0x64a8a, 0x64a90,
                               *range(0x64a92, 0x64aaf, 4))),
        (14, CURRENT, 0x7de00, (0x7ddd8, 0x7ddf6, 0x7ddfa, 0x7ddfc, 0x7de02,
                               *range(0x7de04, 0x7de21, 4))),
    )
    edits = {shard: {} for shard in (8, 9, 10, 11, 12, 14)}
    for shard, array, clear, addresses in clear_sequences:
        edits[shard].update(dict.fromkeys(addresses, ""))
        edits[shard][clear] = f"memset({array}, 0, sizeof({array})); (void)ADDS(4u, 4u, 0);"
    for shard, pc, value in ((10, 0x64a8e, "r6"), (14, 0x7de00, "r5")):
        edits[shard][pc] = (f"for (unsigned i = 0; i < SWD_BATTLE_PARTY_CAPACITY; ++i) {CURRENT}[i] = {value};\n"
                             "(void)ADDS(4u, 4u, 0);")

    edits[9].update({
        **dict.fromkeys((0x5aaa0, 0x5aaa4, 0x5aaa6, 0x5aac2, 0x5aac6, 0x5aac8, 0x5aaca,
                         0x5fb22, 0x5fb28, 0x5fb36, 0x5fb3a), ""),
        0x5aaac: f"r5 = {CURRENT}[0];",
        0x5aacc: f"r14 = B + 0x5aad1u;\n"
                 f"if (r2 > 2u && r2 <= SWD_BATTLE_PARTY_CAPACITY + 1u)\n"
                 f"  memmove({CURRENT}, {CURRENT} + 1, (r2 - 2u) * sizeof({CURRENT}[0]));",
        0x5fb46: f"r2 = r7 < SWD_BATTLE_PARTY_CAPACITY ? {CURRENT}[r7] : 0u;",
    })
    edits[10].update({
        **dict.fromkeys((0x64412, 0x64414, 0x644ca, 0x644cc, 0x644ce, 0x644d2, 0x644d4,
                         0x644d6, 0x644d8, 0x644da), ""),
        0x644dc: f"r14 = B + 0x644e1u; memmove({CURRENT} + r3, {CURRENT} + r3 + 1,\n"
                 f"  (SWD_BATTLE_PARTY_CAPACITY - 1u - r3) * sizeof({CURRENT}[0]));",
        0x644e2: f"{CURRENT}[SWD_BATTLE_PARTY_CAPACITY - 1] = 0;",
    })
    edits[11].update(dict.fromkeys((0x6a1dc, 0x6a1e6, 0x6a1fa, 0x6a1fc, 0x6a32c, 0x6a32e,
                                   0x6a426, 0x6a42e, 0x6a430, 0x6a446, 0x6a448, 0x6a44a), ""))
    edits[12].update(dict.fromkeys((0x6e22a, 0x6e22c, 0x6e46e, 0x6e470, 0x6e472), ""))

    constant_reads = (
        (10, CURRENT, "r2", (0x64416, 0x64420, 0x6442c, 0x64438, 0x64444, 0x64450, 0x6445c, 0x64468, 0x64474)),
        (11, DEFERRED, "r7", (0x6a1fe, 0x6a208, *range(0x6a214, 0x6a269, 0xc))),
        (11, DEFERRED, "r0", tuple(range(0x6a330, 0x6a381, 0xa))),
        (11, CURRENT, "r6", (0x6a44c, 0x6a456, 0x6a462, 0x6a46e, *range(0x6a478, 0x6a4ab, 0xa))),
        (12, CURRENT, "r2", (0x6e22e, 0x6e23c, 0x6e248, 0x6e254, 0x6e260, 0x6e26c, 0x6e276, 0x6e280, 0x6e28a)),
        (12, CURRENT, "r1", tuple(range(0x6e474, 0x6e4c5, 0xa))),
    )
    for shard, array, output, addresses in constant_reads:
        edits[shard].update({pc: f"{output} = {array}[{index}];" for index, pc in enumerate(addresses)})
    for shard, array, address in ((10, CURRENT, 0x64480), (11, DEFERRED, 0x6a388),
                                  (12, CURRENT, 0x6e292), (12, CURRENT, 0x6e4ce)):
        edits[shard][address] = f"r3 = {array}[9];"

    edits[11].update({
        0x6a1d4: "r2 = swd_MaxManNumber; if (r2 > SWD_BATTLE_PARTY_CAPACITY) r2 = SWD_BATTLE_PARTY_CAPACITY;",
        0x6a1d8: "if (r2 <= 1u) goto L_6a3b4;",
        0x6a1f2: f"r4 = {CURRENT}[r3];",
        0x6a272: f"{DEFERRED}[r7] = r0;",
        0x6a276: f"{CURRENT}[r3] = r12;",
        0x6a3c0: f"{DEFERRED}[r3] = r1;",
        0x6a41e: "r1 = swd_MaxManNumber; if (r1 > SWD_BATTLE_PARTY_CAPACITY) r1 = SWD_BATTLE_PARTY_CAPACITY;",
        0x6a422: "if (r1 <= 1u) goto L_6a560;",
        0x6a43e: f"r4 = {DEFERRED}[r3];",
        0x6a4b4: f"{CURRENT}[r6] = r0;",
        0x6a4b8: f"{DEFERRED}[r3] = r7;",
    })
    slides = (
        (CURRENT, "r4", ((0x6a280, "r7", "r3"), (0x6a290, "r9", "r7"), (0x6a2a0, "r8", "r9"),
                         (0x6a2b0, "r9", "r8"), (0x6a2c0, "r8", "r9"), (0x6a2d0, "r9", "r8"),
                         (0x6a2e0, "r8", "r9"), (0x6a2f0, "r9", "r8"), (0x6a300, "r8", "r9"),
                         (0x6a312, "r4", "r8"))),
        (DEFERRED, "r6", ((0x6a4c2, "r4", "r3"), (0x6a4d2, "r8", "r4"), (0x6a4e2, "r12", "r8"),
                          (0x6a4f2, "r8", "r12"), (0x6a502, "r12", "r8"), (0x6a512, "r8", "r12"),
                          (0x6a522, "r12", "r8"), (0x6a532, "r8", "r12"), (0x6a542, "r12", "r8"))),
    )
    for array, value, accesses in slides:
        for pc, source_index, dest_index in accesses:
            edits[11][pc] = f"{value} = {array}[{source_index}];"
            edits[11][pc + 4] = f"{array}[{dest_index}] = {value};"
    edits[11][0x6a554] = f"r4 = {DEFERRED}[r6];"
    edits[11][0x6a558] = f"{DEFERRED}[r12] = r4;"
    edits[12][0x6e2da] = f"{CURRENT}[r3] = r1;"

    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), changes)
        write_changed(path, source.encode("utf-8"))
    return regions | {(pc, 4) for pc in (0x5aaec, 0x6a590, 0x6a594, 0x6e4fc)}
