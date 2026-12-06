"""Move the two bottle selections to native records and pass them by pointer."""

import re

from port_battle_toggle_buttons import remove_resume_cases, remove_resume_entries
from port_events import replace_instructions
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


BOTTLE_SLOT_BINDINGS = {
    0xe0704: ("slot", "swd_bottle_slots", 0x168,
              tuple((pc, SWD_GOT_BASE) for pc in (0xa41a0, 0xa4978, 0xa4b4c, 0xa4bec, 0xa4c90, 0xa4d34,
                                                 0xa4dd8, 0xa4e8c, 0xa4f3c, 0xa5428, 0xa5bd4, 0xa5f24,
                                                 0xa6730))),
}

EXCHANGE_ENTRY = 0xa49b4
EXCHANGE_RESUMES_REMOVED = (0xa49f6, 0xa4a0e, 0xa4a22)


def port_bottle_exchange(source):
    signature = "void swd_f_000a49b4(rc_state *s) {"
    replacement = (
        "static void swd_exchange_bottle_slot(rc_state *s, SwdBottleSlot* selection);\n\n"
        + signature + "\n  swd_exchange_bottle_slot(s, NULL);\n}\n\n"
        "static void swd_exchange_bottle_slot(rc_state *s, SwdBottleSlot* selection) {"
    )
    source = source.replace(signature, replacement, 1)
    resume = "  if (rc_entry_offset(s, B) != 0xa49b4u)"
    source = source.replace(resume, (
        resume + "\n    memcpy(&selection, sp + 0x8u, sizeof(selection));\n"
        "  if (!selection) { rc_bad_entry(s); return; }\n" + resume
    ), 1)
    return remove_resume_cases(source, EXCHANGE_RESUMES_REMOVED)


def port_bottle_slots(lifted, module, got):
    regions = menu_array_regions(module, got, BOTTLE_SLOT_BINDINGS)
    path = lifted / "swd_funcs_022.c"
    source = path.read_text(encoding="utf-8")
    start = source.index("\n", source.rindex("#include ")) + 1
    source = source[:start] + '#include "swd_bottle_slots.h"\n' + source[start:]
    source = port_bottle_exchange(source)

    # The shared classifier also receives regular inventory records. Its inputs
    # are the race and the kind flags, independent of either record layout.
    classifier = re.compile(r"^void swd_f_000a4514\(rc_state \*s\) \{.*?^\}", re.M | re.S)
    source, changes = classifier.subn(
        "void swd_f_000a4514(rc_state *s) {\n"
        "  RC_LOCALS(swd_base);\n"
        "  RC_SYNC_IN();\n"
        "  RC_TICK();\n"
        "  r0 = swd_live_stock_matches_kind((uint16_t)LD16(r0 + 0x62u), LD32(r0 + 0x2cu), r1);\n"
        "  EXIT(r14);\n"
        "L_exit:\n"
        "  RC_SYNC_OUT();\n"
        "  rc_set_pc(s, npc);\n"
        "}", source, count=1)
    if changes != 1:
        raise ValueError("Missing live stock classifier")

    edits = {
        # Destruction and initialization of the two owned selections.
        **dict.fromkeys((0xa408e, 0xa4090, 0xa4096, 0xa4098, 0xa409c, 0xa409e, 0xa40a2, 0xa40a6,
                         0xa40a8, 0xa40ac, 0xa40ae, 0xa40b0, 0xa40b2, 0xa40b6, 0xa40be,
                         0xa4844, 0xa4850), ""),
        0xa4092: "swd_clear_bottle_slots();",
        0xa40bc: "r14 = B + 0xa40c3u; r2 = 0xb4u; NZ(r2); r0 = 0;",
        0xa4852: "swd_bottle_slots[0].item_id = (uint16_t)r2;",
        0xa4854: "swd_bottle_slots[1].item_id = (uint16_t)r2;",
        # The blending routine calculates from the two named selections.
        **dict.fromkeys((0xa4278, 0xa4282, 0xa4ba6, 0xa4ba8, 0xa4baa, 0xa4c4a, 0xa4c4c, 0xa4c4e,
                         0xa4cee, 0xa4cf0, 0xa4cf2, 0xa4d92, 0xa4d94, 0xa4d96, 0xa4e4c, 0xa4e4e,
                         0xa4e50, 0xa4efe, 0xa4f00, 0xa4f02, 0xa5acc, 0xa5ace, 0xa5ad0, 0xa5e8e,
                         0xa5e90, 0xa5e92), ""),
        0xa42b0: "r2 = swd_bottle_slots[0].item_id;",
        0xa42b8: "r0 = swd_bottle_slots[0].quantity;",
        0xa42bc: "r2 = swd_bottle_slots[1].item_id;",
        0xa42c6: "r0 = swd_bottle_slots[1].quantity;",
        0xa42fc: "r4 = swd_bottle_slots[0].item_id;",
        0xa42fe: "r5 = swd_bottle_slots[1].item_id;",
        0xa433e: "r5 = swd_bottle_slots[0].race;",
        0xa4358: "r12 = swd_bottle_slots[0].level;",
        0xa435c: "r4 = swd_bottle_slots[1].race;",
        0xa4360: "r7 = swd_bottle_slots[1].level;",
        # Move one item out of the selected stock node. Keep the pointer in
        # the frame when the shared list operations transfer through dispatch.
        **dict.fromkeys((0xa49bc, 0xa49ca, 0xa49de, 0xa49e6, 0xa49ec, 0xa49ee, 0xa49f0,
                         0xa49f6, 0xa49f8, 0xa49fc, 0xa4a00, 0xa4a02, 0xa4a04, 0xa4a06, 0xa4a0a,
                         0xa4a0e, 0xa4a10, 0xa4a14, 0xa4a16, 0xa4a1a, 0xa4a1e, 0xa4a22,
                         0xa4a28, 0xa4a2a, 0xa4a2c, 0xa4a64, 0xa4a68, 0xa4a6a,
                         0xa4af6, 0xa4afc, 0xa4b0c, 0xa4b14, 0xa4b1a), ""),
        0xa49ba: "sp -= 0x8u + sizeof(selection);\nmemcpy(sp + 0x8u, &selection, sizeof(selection));",
        0xa49d2: "r14 = B + 0xa49d7u; r0 = swd_live_stock_matches_kind(selection->race, selection->kind_flags, r1);",
        0xa49d8: "r6 = selection->item_id;",
        0xa49f2: "r14 = B + 0xa49f7u; swd_select_bottle_item(selection, m, swd_game_pointer(m, r5));\nr0 = 0;",
        0xa4a54: "sp += 0x8u + sizeof(selection);",
        0xa4a5a: "r14 = B + 0xa4a5fu; swd_release_bottle_description(selection); r0 = 0;",
        0xa4a6c: "selection->item_id = (uint16_t)r2;",
        0xa4a6e: "selection->quantity = (uint16_t)r3;",
        0xa4a80: "sp += 0x8u + sizeof(selection);",
        0xa4b02: "r14 = B + 0xa4b07u; CALL_WITH_OUTPUT(swd_exchange_bottle_slot, B + 0xa49b5u, B + 0xa4b07u, &swd_bottle_slots[0]);",
        0xa4b1c: "r14 = B + 0xa4b21u; CALL_WITH_OUTPUT(swd_exchange_bottle_slot, B + 0xa49b5u, B + 0xa4b21u, &swd_bottle_slots[1]);",
        # Return selections to the appropriate stock lists.
        **dict.fromkeys((0xa5964, 0xa596c, 0xa5972, 0xa59a8, 0xa59b2, 0xa59c0, 0xa59f2, 0xa59fc), ""),
        0xa5978: "r14 = B + 0xa597du;\n"
                 "r0 = swd_live_stock_matches_kind(swd_bottle_slots[0].race, swd_bottle_slots[0].kind_flags, r1);",
        0xa597c: "r1 = swd_bottle_slots[0].item_id;",
        0xa599e: "r2 = swd_bottle_slots[0].item_id;",
        0xa59ac: "r14 = B + 0xa59b1u; swd_release_bottle_description(&swd_bottle_slots[0]); r0 = 0;",
        0xa59ba: "swd_bottle_slots[0].item_id = (uint16_t)r3;",
        0xa59c4: "r14 = B + 0xa59c9u;\n"
                 "r0 = swd_live_stock_matches_kind(swd_bottle_slots[1].race, swd_bottle_slots[1].kind_flags, r1);",
        0xa59c8: "r1 = swd_bottle_slots[1].item_id;",
        0xa59e6: "r2 = swd_bottle_slots[1].item_id;",
        0xa59f6: "r14 = B + 0xa59fbu; swd_release_bottle_description(&swd_bottle_slots[1]); r0 = 0;",
        0xa5a04: "swd_bottle_slots[1].item_id = (uint16_t)r3;",
        # Draw each selection with its own icon, race, level and name.
        **dict.fromkeys((0xa5348, 0xa5350, 0xa624c, 0xa625a, 0xa6262, 0xa6264, 0xa6266,
                         0xa626e, 0xa6316, 0xa6318, 0xa63a0), ""),
        0xa5358: "r3 = swd_bottle_slots[0].icon_id;",
        0xa539e: "r2 = swd_bottle_slots[1].icon_id;",
        0xa627a: "r2 = swd_bottle_slots[0].level;",
        0xa627e: "r3 = swd_bottle_slots[1].level;",
        0xa628e: "r2 = swd_bottle_slots[r9].item_id;",
        0xa62a0: "r3 = swd_bottle_slots[r9].icon_id;",
        0xa62d2: "r14 = swd_bottle_slots[r9].race;",
        0xa62de: "r3 = swd_bottle_slots[r9].level;",
        0xa631c: "r14 = B + 0xa6321u;\n"
                 "r0 = (uint32_t)swd_format_into(swd_text_buffers->menu_text, sizeof(swd_text_buffers->menu_text),\n"
                 '                               "%-12s", swd_bottle_slots[r9].name);',
    }
    source = replace_instructions(source, edits)
    write_changed(path, source.encode("utf-8"))

    table = lifted / "swd_table.c"
    source = remove_resume_entries(table.read_text(encoding="utf-8"), EXCHANGE_ENTRY, EXCHANGE_RESUMES_REMOVED)
    write_changed(table, source.encode("utf-8"))

    for path in lifted.glob("swd_funcs_*.c"):
        if re.search(r"\b(?:0x193218u|0xfffffa2cu)\b", path.read_text(encoding="utf-8")):
            raise ValueError(f"Legacy bottle slot access in {path.name}")
    return regions
