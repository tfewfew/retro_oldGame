"""Restore the typed animation records used by overlays and save previews."""

from port_events import replace_instructions
from port_menu_animations import DIRECT_ADDRESS, INSTRUCTION, replace_field_access
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


DIALOGUE_BUTTON = "swd_overlay_animations->dialogue_button"
ALTERNATE_DIALOGUE_BUTTON = "swd_overlay_animations->dialogue_button_alternate"
DIALOGUE_BUTTON_ANIMATIONS = {
    0xdffa4: ("DlgButton", DIALOGUE_BUTTON, 0xd8,
              ((0x5bccc, SWD_GOT_BASE), (0xc494c, SWD_GOT_BASE), (0xccf78, SWD_GOT_BASE))),
    0xe0b70: ("DlgButton2", ALTERNATE_DIALOGUE_BUTTON, 0xd8,
              ((0xc4950, SWD_GOT_BASE), (0xccf7c, SWD_GOT_BASE))),
}

DIALOGUE_BUTTON_EDITS = {
    9: {
        0x5b434: "",
        0x5b448: "",
        0x5b44c: f"r0 = swd_game_offset(&{DIALOGUE_BUTTON});",
        0x5b45e: f"{DIALOGUE_BUTTON}.file_id = r1;",
        0x5b460: f"{DIALOGUE_BUTTON}.action_id = r2;",
        0x5b596: "r1 = swd_game_offset(swd_drawing_device);",
    },
    28: {
        **dict.fromkeys((0xc3e1c, 0xc3e24, 0xc3e3a, 0xc3e3c, 0xc3e3e, 0xc3e40,
                         0xc4326, 0xc44b8, 0xc44c8, 0xc4cc0, 0xc4cd0, 0xc4fe4, 0xc5144), ""),
        0xc432a: f"r1 = {DIALOGUE_BUTTON}.frame_id;",
        0xc432e: f"r0 = {DIALOGUE_BUTTON}.frame_file_id;",
        0xc4340: f"r6 = (uint32_t){DIALOGUE_BUTTON}.offset_x;",
        0xc4350: f"r1 = (uint32_t){DIALOGUE_BUTTON}.offset_y;",
        0xc44ba: f"r0 = swd_game_offset(&{DIALOGUE_BUTTON});",
        0xc44ca: f"r0 = swd_game_offset(&{ALTERNATE_DIALOGUE_BUTTON});",
        0xc4cc4: f"r1 = {ALTERNATE_DIALOGUE_BUTTON}.frame_id;",
        0xc4cc8: f"r0 = {ALTERNATE_DIALOGUE_BUTTON}.frame_file_id;",
        0xc4cde: f"r7 = (uint32_t){ALTERNATE_DIALOGUE_BUTTON}.offset_x;",
        0xc4cec: f"r1 = (uint32_t){ALTERNATE_DIALOGUE_BUTTON}.offset_y;",
        **dict.fromkeys((0xc4fe6, 0xc5146), f"r4 = {DIALOGUE_BUTTON}.action_id;"),
        **dict.fromkeys((0xc4fe8, 0xc5148), "r2 = 0;"),
        **dict.fromkeys((0xc4fea, 0xc514a), f"r3 = {DIALOGUE_BUTTON}.file_id;"),
        **dict.fromkeys((0xc4fee, 0xc514e), f"r4 = {DIALOGUE_BUTTON}.sequence_id;"),
    },
    29: {
        **dict.fromkeys((0xcc812, 0xcc818, 0xcc81a, 0xcc81e, 0xcc822,
                         0xcc828, 0xcc82c, 0xcc830, 0xcc834, 0xcc85a, 0xcc860, 0xcc862), ""),
        0xcc824: f"r14 = B + 0xcc829u; {DIALOGUE_BUTTON} = (SwdActData){{0}};",
        0xcc836: f"r14 = B + 0xcc83bu; {ALTERNATE_DIALOGUE_BUTTON} = (SwdActData){{0}};",
        **dict.fromkeys((0xcc83a, 0xcc848), f"r0 = swd_game_offset(&{DIALOGUE_BUTTON});"),
        **dict.fromkeys((0xcc840, 0xcc86e), f"r0 = swd_game_offset(&{ALTERNATE_DIALOGUE_BUTTON});"),
        0xcc850: f"{DIALOGUE_BUTTON}.file_id = r3;",
        0xcc854: f"{DIALOGUE_BUTTON}.action_id = r2;",
        0xcc858: f"{ALTERNATE_DIALOGUE_BUTTON}.file_id = r3;",
        0xcc85e: f"{ALTERNATE_DIALOGUE_BUTTON}.action_id = r2;",
        0xccebc: f"r4 = {DIALOGUE_BUTTON}.action_id;",
        0xccebe: f"r5 = {DIALOGUE_BUTTON}.sequence_id;",
        0xccedc: f"r5 = {DIALOGUE_BUTTON}.action_id;",
        0xccede: f"r4 = {DIALOGUE_BUTTON}.sequence_id;",
        **dict.fromkeys((0xccec0, 0xccee0), "r2 = 0;"),
        **dict.fromkeys((0xccec2, 0xccee2), f"r3 = {DIALOGUE_BUTTON}.file_id;"),
    },
}


def port_dialogue_button_animations(lifted, module, got):
    regions = menu_array_regions(module, got, DIALOGUE_BUTTON_ANIMATIONS)
    for shard, edits in DIALOGUE_BUTTON_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        for header in ("swd_game_objects.h", "swd_runtime.h", "swd_surface.h"):
            include = f'#include "{header}"\n'
            if include not in source and (header != "swd_surface.h" or shard == 9):
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, source.encode("utf-8"))
    return regions


OVERLAY_ANIMATIONS = {
    0xe0364: ("RoleAct", "save_previews", "save_previews[0][0]", 0x4c0, (0x9ae0c,)),
    0xe0b18: ("HEAD_SIGN", "head_signs", "head_signs[0]", 0x720, (0xbfbf8, 0xca094, 0xccf8c)),
    0xe0b60: ("NUMBER", "number", "number", 0x98, (0xc3c34, 0xccf80)),
    0xe0bc8: ("Cloud", "cloud", "cloud", 0x98, (0xc7e24, 0xc80f8, 0xccfa8, 0xcea14)),
    0xe0bdc: ("BirdAct", "birds", "birds[0]", 0x260, (0xc89a0, 0xccfb0)),
    0xe0c08: ("actSpotView", "spotlight", "spotlight", 0x98, (0xc9360, 0xccf98)),
    0xe0c1c: ("DialogFrame", "dialogue_frames", "dialogue_frames[0]", 0x260, (0xcb75c, 0xccfa0)),
    0xe0c20: ("DialogMini", "dialogue_icons", "dialogue_icons[0]", 0x260, (0xcb778, 0xccfa4)),
    0xe0c34: ("actMenuEntryPoint", "menu_entry", "menu_entry", 0x98, (0xccf90,)),
    0xe0c38: ("actNowLoading", "loading_caption", "loading_caption", 0x98, (0xccf9c, 0xcd33c, 0xcea00)),
    0xe0c3c: ("actNowLoadingRole", "loading_role", "loading_role", 0x98, (0xcd330,)),
}

OVERLAY_ANIMATION_NAMES = {slot: f"swd_overlay_animations->{field}"
                           for slot, (_, field, _, _, _) in OVERLAY_ANIMATIONS.items()}

OVERLAY_EDITS = {
    20: {
        0x9962c: "r5 = ADDS(r5, (uint32_t)sizeof(SwdActData), 0);",
        0x99646: "r4 = swd_game_offset(swd_overlay_animations->save_previews[1]);",
        0x9964a: "r10 = swd_game_offset(swd_overlay_animations->save_previews + 2);",
        0x99656: "r4 = ADDS(r4, (uint32_t)sizeof(SwdActData), 0);",
        0x9ac9c: "r2 = sizeof(swd_overlay_animations->save_previews[0]);",
        0x9acc6: "r10 = r10 + (uint32_t)sizeof(SwdActData);",
    },
    29: {
        0xc883c: "swd_overlay_animations->birds[r6].action_id = r3;",
        0xc883e: "r0 = swd_game_offset(&swd_overlay_animations->birds[r6]);",
        0xc8844: "r1 = swd_overlay_animations->birds[r6].frame_id;",
        0xc8848: "r0 = swd_overlay_animations->birds[r6].frame_file_id;",
        0xc8852: "r12 = swd_overlay_animations->birds[r6 - 1u].draw_flags;",
        0xc8880: "r1 = (uint32_t)swd_overlay_animations->birds[r6 - 1u].offset_x;",
        0xc8888: "r1 = (uint32_t)swd_overlay_animations->birds[r6 - 1u].offset_y;",
        0xcb248: "r6 = swd_game_offset(swd_overlay_animations->dialogue_frames);",
        **{pc: f"r2 = swd_overlay_animations->dialogue_frames[{index}].file_id;"
           for index, pc in enumerate((0xcb24a, 0xcb252, 0xcb25c, 0xcb266))},
        0xcb290: "r0 = swd_game_offset(&swd_overlay_animations->dialogue_frames[r4]);",
        0xcb5e8: "r3 = swd_game_offset(swd_overlay_animations->dialogue_icons);",
        0xcb5ea: "r3 = swd_game_offset(&swd_overlay_animations->dialogue_icons[r4]);",
        0xcc88e: "r14 = B + 0xcc893u; memset(&swd_overlay_animations->number, 0, sizeof(SwdActData));",
        0xcc8a8: "r2 = sizeof(swd_overlay_animations->head_signs);",
        0xcc8b8: "r6 = swd_game_offset(swd_overlay_animations->head_signs + SWD_HEAD_SIGN_COUNT);",
        0xcc8be: "r14 = B + 0xcc8c3u; memset(swd_overlay_animations->head_signs, 0, "
                 "sizeof(swd_overlay_animations->head_signs));",
        0xcc8c4: "r4 = ADDS(r4, (uint32_t)sizeof(SwdActData), 0);",
        **{pc: f"r0 = swd_game_offset(&swd_overlay_animations->head_signs[{index}]);"
           for index, pc in enumerate((0xca1a8, 0xca1b2, 0xca24e, 0xca23c, 0xca22a, 0xca218,
                                       0xca206, 0xca1f4, 0xca1e2, 0xca1d0, 0xca1be, 0xca25a))},
        **{pc: f"r0 = swd_game_offset(&swd_overlay_animations->{field}[{index}]);"
           for field, pcs in (("dialogue_frames", (0xcc9ae, 0xcc9b4, 0xcc9bc, 0xcc9c4)),
                              ("dialogue_icons", (0xcc9e0, 0xcc9e6, 0xcc9ee, 0xcc9f6)),
                              ("birds", (0xcca78, 0xcca7e, 0xcca86, 0xcca8e)))
           for index, pc in enumerate(pcs)},
    },
    30: {
        0xcd2ae: "r3 = swd_game_offset(&swd_overlay_animations->loading_role);",
        0xcd2b8: "swd_overlay_animations->loading_role.action_id = r5;",
        0xcd2ba: "swd_overlay_animations->loading_role.sequence_id = r4;",
        0xcd2bc: "swd_overlay_animations->loading_role.file_id = r6;",
        0xcd308: "r0 = swd_game_offset(&swd_overlay_animations->loading_caption);",
        0xcd310: "r0 = swd_game_offset(&swd_overlay_animations->loading_role);",
    },
}


def port_overlay_animations(lifted, module, got):
    bindings = {
        slot: (symbol, OVERLAY_ANIMATION_NAMES[slot], size, tuple((pool, SWD_GOT_BASE) for pool in pools))
        for slot, (symbol, _, _, size, pools) in OVERLAY_ANIMATIONS.items()
    }
    save_previews = bindings[0xe0364]
    bindings[0xe0364] = (*save_previews[:3], (*save_previews[3], (0x9967c, 0x9960e)))
    regions = menu_array_regions(module, got, bindings)
    addresses = {got[slot].target: (symbol, element) for slot, (symbol, _, element, _, _) in OVERLAY_ANIMATIONS.items()}
    addressed = set()

    def named_address(match):
        target = int(match[1], 16)
        if target not in addresses:
            return match[0]
        symbol, element = addresses[target]
        if symbol != match[2]:
            raise ValueError(f"Unexpected overlay animation at {target:#x}")
        addressed.add(symbol)
        return f"swd_game_offset(&swd_overlay_animations->{element})"

    for path in sorted(lifted.glob("swd_funcs_*.c")):
        shard = int(path.stem[-3:])
        source = path.read_text(encoding="utf-8")
        updated = DIRECT_ADDRESS.sub(named_address, source)
        fields = {pc: (field, operation, offset) for field, operation, offset, sites in FIELD_ACCESSES.get(shard, ())
                  for pc in sites}
        if fields:
            lines = []
            for line in updated.splitlines(keepends=True):
                if (instruction := INSTRUCTION.match(line)) and (pc := int(instruction[1], 16)) in fields:
                    field, operation, offset = fields.pop(pc)
                    line = replace_field_access(line, f"swd_overlay_animations->{field}", operation, offset)
                lines.append(line)
            if fields:
                raise ValueError(f"Missing overlay animation accesses in {path.name}")
            updated = "".join(lines)
        if edits := OVERLAY_EDITS.get(shard):
            updated = replace_instructions(updated, edits)
        if updated != source:
            for header in ("swd_runtime.h", "swd_game_objects.h"):
                include = f'#include "{header}"\n'
                if include not in updated:
                    updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
            write_changed(path, updated.encode("utf-8"))
    if addressed != {symbol for symbol, _ in addresses.values()} - {"actNowLoadingRole"}:
        raise ValueError("Overlay animation references changed")
    return regions


FIELD_ACCESSES = {
    28: (
        ("number.action_id", "ST32", 0x8, (0xc3a28, 0xc3a8c, 0xc3aca, 0xc3b02, 0xc3b3e, 0xc3bb0,)),
        ("number.file_id", "ST32", 0x0, (0xc3a2c, 0xc3c22,)),
        ("number.frame_file_id", "LD16", 0x4a, (0xc3a96, 0xc3ad4, 0xc3b10, 0xc3b4c, 0xc3bba,)),
        ("number.frame_id", "LD16", 0x4c, (0xc3a92, 0xc3ad0, 0xc3b0c, 0xc3b48, 0xc3bb6,)),
        ("number.sequence_id", "ST32", 0x34, (0xc3a32, 0xc3c24,)),
    ),
    29: (
        ("birds[0].file_id", "ST32", 0x0, (0xccaa6,)),
        ("birds[1].file_id", "ST32", 0x0, (0xcca9a,)),
        ("birds[2].file_id", "ST32", 0x0, (0xcca9e,)),
        ("birds[3].file_id", "ST32", 0x0, (0xccaa2,)),
        ("cloud.action_id", "ST32", 0x8, (0xc7cb2, 0xc7e8e, 0xcca64,)),
        ("cloud.draw_flags", "LD32", 0x18, (0xc7ffa,)),
        ("cloud.file_id", "ST32", 0x0, (0xc7cae, 0xc7e90, 0xcca60,)),
        ("cloud.frame_file_id", "LD16", 0x4a, (0xc7cbe, 0xc7e9a,)),
        ("cloud.frame_id", "LD16", 0x4c, (0xc7cba, 0xc7e9e,)),
        ("cloud.ghost", "LD8", 0x92, (0xc7d0c,)),
        ("cloud.offset_x", "LD32", 0x10, (0xc7d38, 0xc7fe2,)),
        ("cloud.offset_y", "LD32", 0x14, (0xc7d4a, 0xc7ff0,)),
        ("dialogue_frames[0].action_id", "ST32", 0x8, (0xcca1a,)),
        ("dialogue_frames[0].file_id", "ST32", 0x0, (0xcca0a,)),
        ("dialogue_frames[1].action_id", "ST32", 0x8, (0xcca28,)),
        ("dialogue_frames[1].file_id", "ST32", 0x0, (0xcca12,)),
        ("dialogue_frames[2].action_id", "ST32", 0x8, (0xcca2c,)),
        ("dialogue_frames[2].file_id", "ST32", 0x0, (0xcca24,)),
        ("dialogue_frames[3].action_id", "ST32", 0x8, (0xcca30,)),
        ("dialogue_frames[3].file_id", "ST32", 0x0, (0xcca20,)),
        ("dialogue_icons[0].action_id", "ST32", 0x8, (0xcca42,)),
        ("dialogue_icons[0].file_id", "ST32", 0x0, (0xcca34,)),
        ("dialogue_icons[1].action_id", "ST32", 0x8, (0xcca44,)),
        ("dialogue_icons[1].file_id", "ST32", 0x0, (0xcca36,)),
        ("dialogue_icons[2].action_id", "ST32", 0x8, (0xcca48,)),
        ("dialogue_icons[2].file_id", "ST32", 0x0, (0xcca3a,)),
        ("dialogue_icons[3].action_id", "ST32", 0x8, (0xcca4c,)),
        ("dialogue_icons[3].file_id", "ST32", 0x0, (0xcca3e,)),
        ("head_signs[0].action_id", "ST32", 0x8, (0xcc950,)),
        ("head_signs[0].file_id", "LD32", 0x0, (0xc999e,)),
        ("head_signs[0].file_id", "ST32", 0x0, (0xcc8e8,)),
        ("head_signs[10].action_id", "ST32", 0x8, (0xcc948,)),
        ("head_signs[10].file_id", "LD32", 0x0, (0xc993a,)),
        ("head_signs[10].file_id", "ST32", 0x0, (0xcc91e,)),
        ("head_signs[11].action_id", "ST32", 0x8, (0xcc94c,)),
        ("head_signs[11].file_id", "LD32", 0x0, (0xc9930,)),
        ("head_signs[11].file_id", "ST32", 0x0, (0xcc922,)),
        ("head_signs[1].action_id", "ST32", 0x8, (0xcc928,)),
        ("head_signs[1].file_id", "LD32", 0x0, (0xc9994,)),
        ("head_signs[1].file_id", "ST32", 0x0, (0xcc8ea,)),
        ("head_signs[2].action_id", "ST32", 0x8, (0xcc92e,)),
        ("head_signs[2].file_id", "LD32", 0x0, (0xc998a, 0xca244,)),
        ("head_signs[2].file_id", "ST32", 0x0, (0xcc8f0,)),
        ("head_signs[3].action_id", "ST32", 0x8, (0xcc932,)),
        ("head_signs[3].file_id", "LD32", 0x0, (0xc9980, 0xca232,)),
        ("head_signs[3].file_id", "ST32", 0x0, (0xcc8f8,)),
        ("head_signs[4].action_id", "ST32", 0x8, (0xcc938,)),
        ("head_signs[4].file_id", "LD32", 0x0, (0xc9976, 0xca220,)),
        ("head_signs[4].file_id", "ST32", 0x0, (0xcc8fe,)),
        ("head_signs[5].action_id", "ST32", 0x8, (0xcc952,)),
        ("head_signs[5].file_id", "LD32", 0x0, (0xc996c, 0xca20e,)),
        ("head_signs[5].file_id", "ST32", 0x0, (0xcc904,)),
        ("head_signs[6].action_id", "ST32", 0x8, (0xcc8da,)),
        ("head_signs[6].file_id", "LD32", 0x0, (0xc9962, 0xca1fc,)),
        ("head_signs[6].file_id", "ST32", 0x0, (0xcc90a,)),
        ("head_signs[7].action_id", "ST32", 0x8, (0xcc8de,)),
        ("head_signs[7].file_id", "LD32", 0x0, (0xc9958, 0xca1ea,)),
        ("head_signs[7].file_id", "ST32", 0x0, (0xcc912,)),
        ("head_signs[8].action_id", "ST32", 0x8, (0xcc940,)),
        ("head_signs[8].file_id", "LD32", 0x0, (0xc994e, 0xca1d8,)),
        ("head_signs[8].file_id", "ST32", 0x0, (0xcc916,)),
        ("head_signs[9].action_id", "ST32", 0x8, (0xcc944,)),
        ("head_signs[9].file_id", "LD32", 0x0, (0xc9944, 0xca1c6,)),
        ("head_signs[9].file_id", "ST32", 0x0, (0xcc91a,)),
        ("menu_entry.action_id", "ST32", 0x8, (0xcc964,)),
        ("menu_entry.file_id", "ST32", 0x0, (0xcc974,)),
        ("spotlight.action_id", "ST32", 0x8, (0xc924a, 0xc92b6,)),
        ("spotlight.file_id", "ST32", 0x0, (0xc9248,)),
        ("spotlight.frame_file_id", "LD16", 0x4a, (0xc9254, 0xc92c0,)),
        ("spotlight.frame_id", "LD16", 0x4c, (0xc9250, 0xc92bc,)),
    ),
    30: (
        ("loading_caption.action_id", "ST32", 0x8, (0xcdfdc,)),
        ("loading_caption.file_id", "ST32", 0x0, (0xcdfd8,)),
        ("loading_caption.offset_x", "ST32", 0x10, (0xcdfe0,)),
        ("loading_caption.offset_y", "ST32", 0x14, (0xcdfe2,)),
        ("loading_caption.sequence_id", "ST32", 0x34, (0xcdfde,)),
    ),
}
