"""Move localized battle and character menu labels to native pointer arrays."""

from layout_ir import MASK
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


MENU_LABELS = {
    0xdfb00: ("MagicTypeName", "swd_magic_type_names", 3, (0x57594,)),
    0xdfb04: ("ItemTypeName", "swd_item_type_names", 4, (0x57598,)),
    0xdfb0c: ("CommandName", "swd_battle_command_names", 5, (0x575a0, 0x786d0)),
    0xe042c: ("Attribute5", "swd_character_attribute_names", 5, (0xa1678, 0xa1e0c)),
}

BATTLE_COMMAND_LABELS = {
    0xdfc2c: ("ExCommandName", "swd_extended_command_names", 8, (0x58e30, 0x737a8, 0x786f0)),
    0xe0080: ("pMsItem", "swd_selected_opponent", 1, (0x5e0f4, 0x77f38)),
    0xe01ec: ("AttributeName", "swd_opponent_attribute_names", 5, (0x73794, 0x77f44)),
    0xe01f0: ("ObsoltCommand", "swd_obsolete_command_names", 2, (0x737ac, 0x786d4)),
}

CHARGE_COMMAND_LABELS = {
    0xe01f8: ("ChargeCommand", "swd_charge_command_names", 2, (0x737c0, 0x79bfc)),
}

ATTRIBUTE_COMMAND_LABELS = {
    0xe01f4: ("AttrCommand", "swd_attribute_command_names", 5, (0x737b4, 0x78704)),
}

SELECTED_COMMAND_LABELS = {
    0xdfb08: ("MagicItemName", "swd_magic_item_names", 21, (0x5759c, 0x6f03c)),
    0xdfcb4: ("ExCommand", "swd_selected_command_names", 4, (0x59e8c, 0x5bc40, 0x6e188,
             0x6e450, 0x6f020, 0x6fcec, 0x70a10, 0x7166c, 0x786c0)),
}

UNUSED_ITEM_NAMES_SLOT = 0xdfca8


def label_regions(module, got, labels):
    regions = set()
    for slot, (symbol, _, count, pools) in labels.items():
        record = got[slot]
        size = count * 4
        aliases = {
            address for address in module.initial
            if record.target <= read_word(module.initial, address, 4) - module.base < record.target + size
        }
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected menu labels for {symbol}")
        displacement = (slot - SWD_GOT_BASE) & MASK
        for pool in pools:
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected {symbol} address at {pool:#x}")
            regions.add((pool, 4))
        regions.update(((slot, 4), (record.target, size)))
    return regions


def apply_label_edits(lifted, edits, initializers):
    for file, binding, stores in initializers:
        for index, pc in enumerate(stores):
            edits[file][pc] = f"{binding}[{index}] = (const char*)swd_game_pointer(m, r0);"
    for file, changes in edits.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8")
        for header in ("swd_game_objects.h", "swd_runtime.h"):
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))


def port_menu_labels(lifted, module, got):
    regions = label_regions(module, got, MENU_LABELS)
    if read_word(module.initial, 0x9f32c, 4) != 0xe042c - 0x9f276:
        raise ValueError("Unexpected character attribute address")
    regions.add((0x9f32c, 4))

    edits = {
        "swd_funcs_008.c": dict.fromkeys((0x57334, 0x5733c, 0x5735c, 0x5735e, 0x5745e, 0x57460), ""),
        "swd_funcs_014.c": {
            0x781ee: "",
            0x781f8: "",
            0x78200: "r8 = swd_game_offset(swd_battle_command_names[r5]);",
        },
        "swd_funcs_021.c": {
            **dict.fromkeys((0x9f26e, 0x9f272, 0x9f274, 0xa12de, 0xa12e6, 0xa19a6, 0xa19b2), ""),
            0xa12f8: "r3 = swd_game_offset(swd_character_attribute_names[r0]);",
            0xa19b6: "r3 = swd_game_offset(swd_character_attribute_names[r14]);",
        },
    }
    initializers = (
        ("swd_funcs_008.c", "swd_magic_type_names", (0x5733e, 0x57348, 0x57352)),
        ("swd_funcs_008.c", "swd_item_type_names", (0x57360, 0x5736a, 0x57374, 0x5737e)),
        ("swd_funcs_008.c", "swd_battle_command_names", (0x57462, 0x5746c, 0x57476, 0x57480, 0x5749e)),
        ("swd_funcs_021.c", "swd_character_attribute_names", (0x9f27a, 0x9f284, 0x9f28e, 0x9f298, 0x9f2aa)),
    )
    apply_label_edits(lifted, edits, initializers)
    return regions


def port_battle_command_labels(lifted, module, got):
    regions = label_regions(module, got, BATTLE_COMMAND_LABELS)
    opponent = "swd_game_offset(swd_selected_opponent)"
    edits = {
        "swd_funcs_008.c": {
            0x587dc: "",
            0x587ec: "",
            0x58800: "r4 = swd_game_offset(swd_extended_command_name(r4));",
        },
        "swd_funcs_009.c": {
            0x5dad8: "",
            0x5dae2: "",
            0x5dae4: "swd_selected_opponent = (SwdOpponentData*)swd_game_pointer(m, r0);",
        },
        "swd_funcs_013.c": dict.fromkeys((0x7355c, 0x7356a, 0x735b0, 0x735b2, 0x73606, 0x73608), ""),
        "swd_funcs_014.c": {
            **dict.fromkeys((0x77d94, 0x77daa, 0x77dfa, 0x77e14, 0x77e18,
                             0x7836c, 0x78376, 0x7837a, 0x784d4, 0x784fc), ""),
            0x77dc0: f"r7 = {opponent};",
            **dict.fromkeys((0x77e1c, 0x77e56, 0x77e6c, 0x77ed6, 0x77ef4), f"r3 = {opponent};"),
            # The sixth iteration originally loaded the selected opponent slot,
            # immediately after the five attribute label words.
            0x77e94: f"r7 = r4 - 1u < 5u ? swd_game_offset(swd_opponent_attribute_names[r4 - 1]) : {opponent};",
            0x78394: "r3 = swd_game_offset(r8 <= 2u ? swd_obsolete_command_names[r8 - 1] "
                     ": swd_extended_command_names[0]);",
            0x78512: "r14 = swd_game_offset(swd_extended_command_name(r5));",
            0x78548: "r7 = swd_game_offset(swd_extended_command_name(r5 - 1));",
        },
    }
    initializers = (
        ("swd_funcs_013.c", "swd_opponent_attribute_names", (0x7357e, 0x73588, 0x73592, 0x7359c, 0x735a6)),
        ("swd_funcs_013.c", "swd_extended_command_names",
         (0x735b6, 0x735c0, 0x735ca, 0x735d4, 0x735de, 0x735e8, 0x735f2, 0x735fc)),
        ("swd_funcs_013.c", "swd_obsolete_command_names", (0x7360c, 0x73620)),
    )
    apply_label_edits(lifted, edits, initializers)
    return regions


def port_charge_command_labels(lifted, module, got):
    regions = label_regions(module, got, CHARGE_COMMAND_LABELS)
    edits = {
        "swd_funcs_013.c": dict.fromkeys((0x736a6, 0x736a8), ""),
        "swd_funcs_014.c": {
            0x79ac0: "",
            0x79ac6: "",
            0x79acc: "r3 = swd_game_offset(swd_charge_command_names[r5]);",
            0x79b2c: "r3 = swd_game_offset(swd_charge_command_names[0]);",
            0x79b6a: "r3 = swd_game_offset(swd_charge_command_names[r5]);",
            0x79bb0: "r3 = swd_game_offset(swd_charge_command_names[0]);",
        },
    }
    initializers = (("swd_funcs_013.c", "swd_charge_command_names", (0x736ac, 0x736c0)),)
    apply_label_edits(lifted, edits, initializers)
    return regions


def port_attribute_command_labels(lifted, module, got):
    regions = label_regions(module, got, ATTRIBUTE_COMMAND_LABELS)
    edits = {
        "swd_funcs_013.c": dict.fromkeys((0x73662, 0x7366c), ""),
        "swd_funcs_014.c": {
            0x785da: "",
            0x785dc: "",
            0x785e8: "r14 = swd_game_offset(swd_attribute_command_names[r5]);",
            0x78650: "r1 = swd_game_offset(swd_attribute_command_names[r5 - 1u]);",
        },
    }
    # The loop increments r5 before drawing the selected label a second time.
    initializers = (("swd_funcs_013.c", "swd_attribute_command_names",
                     (0x73674, 0x7367e, 0x73688, 0x73692, 0x7369c)),)
    apply_label_edits(lifted, edits, initializers)
    return regions


def port_selected_command_labels(lifted, module, got):
    regions = label_regions(module, got, SELECTED_COMMAND_LABELS | {
        UNUSED_ITEM_NAMES_SLOT: ("Iname", None, 60, (0x59e80, 0x5bc14)),
    })
    clear = "memset(swd_selected_command_names, 0, sizeof(swd_selected_command_names));"
    edits = {
        "swd_funcs_008.c": {
            **dict.fromkeys((0x57388, 0x5738a, 0x59960, 0x5997a, 0x599c0,
                             0x599d2, 0x599d4, 0x599dc, 0x599de, 0x599e2), ""),
            0x5997e: "r14 = B + 0x59983u;",
            0x599d6: clear,
            0x599da: "(void)ADDS(4u, 4u, 0);",
        },
        "swd_funcs_009.c": {
            **dict.fromkeys((0x5afa8, 0x5b032, 0x5b07a, 0x5b08a, 0x5b092,
                             0x5b09a, 0x5b09c, 0x5b0a0), ""),
            0x5b036: "r14 = B + 0x5b03bu;",
            0x5b094: clear,
            0x5b098: "(void)ADDS(4u, 4u, 0);",
        },
        "swd_funcs_012.c": dict.fromkeys((
            0x6eb36, 0x6eb44, 0x6eb48, 0x6eb4a, 0x6eb52, 0x6eb54, 0x6eb58,
            0x6ebe6, 0x6ebf4, 0x6ec00, 0x6ec02, 0x6ec0e, 0x6ec10, 0x6ecda, 0x6ece8, 0x6ecf4, 0x6ecf8,
            0x6ed3c, 0x6ed94, 0x6ed9c, 0x6eda4, 0x6edb0, 0x6ee8e, 0x6eeda,
            0x6eef8, 0x6ef00, 0x6ef08, 0x6ef14, 0x6ef48, 0x6ef76, 0x6eff8,
            0x7052c, 0x7053e, 0x706ac, 0x707e6, 0x707f8, 0x70fe0, 0x710ee, 0x712ee,
            0x70540, 0x706b2, 0x70ff4, 0x71104, 0x712fc,
        ), ""),
        "swd_funcs_014.c": {
            **dict.fromkeys((0x78198, 0x781c4, 0x78254), ""),
            # The main command loop also draws the first magic-item name.
            0x78200: "r8 = swd_game_offset(r5 == 5u ? swd_magic_item_names[0] : swd_battle_command_names[r5]);",
            **{pc: f"{reg} = swd_game_offset(swd_selected_command_names[r5 - 5u]);"
               for pc, reg in ((0x782de, "r3"), (0x782fa, "r3"), (0x78342, "r3"), (0x78478, "r8"))},
        },
    }
    commands = edits["swd_funcs_012.c"]
    for base, copy, store, flags, rest in (
        (0x6dce2, 0x6dcea, 0x6dcec, 0x6dcf0, (0x6dcc6, 0x6dcf2, 0x6dcf6, 0x6dcfa)),
        (0x6e29c, 0x6e29e, 0x6e2a0, 0x6e2a4, (0x6e296, 0x6e2a6, 0x6e2a8, 0x6e2ac)),
        (0x6f54a, 0x6f54c, 0x6f54e, 0x6f552, (0x6f540, 0x6f554, 0x6f556, 0x6f55a)),
        (0x6fbee, 0x6fbf0, 0x6fbf2, 0x6fbf6, (0x6fbde, 0x6fbf8, 0x6fbfa, 0x6fbfe)),
        (0x70066, 0x70068, 0x7006a, 0x7006e, (0x7005a, 0x70070, 0x70072, 0x70076)),
    ):
        commands.update(dict.fromkeys((base, copy, *rest), ""))
        commands[store] = clear
        commands[flags] = "(void)ADDS(4u, 4u, 0);"
    commands[0x6eb4c] = clear
    commands[0x6eb50] = "(void)ADDS(4u, 4u, 0);"
    for pc in (0x70542, 0x706b4, 0x70ff8, 0x71108, 0x712fe):
        commands[pc] = f"r14 = B + {pc + 5:#x}u; {clear}"
    for pc, element, item in ((0x6ec0a, "r10", "r2"), (0x6ecf0, "r7", "r3"),
                              (0x6edac, "r10", "r3"), (0x6ef10, "r7", "r3")):
        commands[pc] = f"swd_selected_command_names[{element}] = swd_equipment_command_name({item});"
    for pc, element in ((0x6ed46, "0"), (0x6ee9c, "r10"), (0x6eee6, "r7"),
                        (0x6ef4e, "1"), (0x6ef7a, "r10"), (0x6effe, "r7")):
        commands[pc] = f"swd_selected_command_names[{element}] = (const char*)swd_game_pointer(m, r0);"

    initializers = (("swd_funcs_008.c", "swd_magic_item_names", range(0x5738c, 0x57455, 10)),)
    apply_label_edits(lifted, edits, initializers)
    return regions
