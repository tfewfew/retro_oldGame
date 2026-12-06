"""Move ROLE's borrowed battle data references into native pointer fields."""
import re

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


COUNT_BAR_FIELDS = {
    0xdfad8: ("Zoomx", 12, "scale_x"),
    0xdfadc: ("Zoomy", 12, "scale_y"),
    0xdfae0: ("AlphaVal", 12, "alpha"),
    0xdfbc8: ("isShowCountName", 3, "visibility"),
}

COUNT_BAR_FLASH_SLOT = 0xdfa40
COUNT_BAR_FLASH_BINDING = "swd_battle_count_bars[].flash_frame"

EFFECT_HIT_SLOT = 0xdff5c
EFFECT_HIT_BINDING = "swd_battle_effect_hit"
UNUSED_MONSTER_TEAM_SLOT = 0xdffc0
EXTENDED_COMMAND_IDS_SLOT = 0xdfc80
EXTENDED_COMMAND_IDS_BINDING = "swd_extended_command_ids"

RESET_ONLY_BATTLE_OBJECTS = {
    0xdfc9c: ("bgact", 0x98, (0x59e74, 0x5bc28)),
    0xdfcbc: ("HitNumber", 0x20, (0x59ea0,)),
    0xdfcc0: ("HitNumberAll", 0x3c0, (0x59ea4,)),
    0xdfcc8: ("LimitPos", 0x28, (0x59eac,)),
    0xdff3c: ("lMem", 0x8, (0x5bc48,)),
    0xdff60: ("NpcOn", 0x8, (0x5bc74,)),
    0xdff6c: ("EnterFight", 0x6, (0x5bc80,)),
}

NUMBER_ROLL_BINDINGS = {
    0xdfaa0: ("MaxBarNum", 4, 2, "digit_count"),
    0xdfaa4: ("MaxLaBarNum", 4, 0x505, "digits[].max_value"),
    0xdfaa8: ("LaBar", 1, 0, "stopped_digits"),
    0xdfaac: ("BarDelay", 4, 0, "digits[].delay"),
    0xdfab0: ("LaBarCount", 4, 0, "digits[].rolling_value"),
    0xdfab4: ("BarNum", 4, 0, "digits[].value"),
}

COUNT_BAR_ANIMATION_FIELDS = {
    0xdfbd4: ("DownToShowPos_Limit", "limit_target_position"),
    0xdfbd8: ("PrevShowPos_Limit", "limit_displayed_position"),
    0xdfbdc: ("PrevNowNum", "hp.previous_value"),
    0xdfbe0: ("DownToHpNum", "hp.displayed_delta"),
    0xdfbe4: ("AvgHpDownNum", "hp.step"),
    0xdfbe8: ("DownToShowPos", "hp.target_position"),
    0xdfbec: ("PrevShowPos", "hp.displayed_position"),
    0xdfbf0: ("PrevNowNum_Mp", "mp.previous_value"),
    0xdfbf4: ("DownToHpNum_Mp", "mp.displayed_delta"),
    0xdfbf8: ("AvgMpDownNum", "mp.step"),
    0xdfbfc: ("DownToShowPos_Mp", "mp.target_position"),
    0xdfc00: ("PrevShowPos_Mp", "mp.displayed_position"),
    0xdfc04: ("PrevNowNum_Tp", "tp.previous_value"),
    0xdfc08: ("DownToHpNum_Tp", "tp.displayed_delta"),
    0xdfc0c: ("AvgTpDownNum", "tp.step"),
    0xdfc10: ("DownToShowPos_Tp", "tp.target_position"),
    0xdfc14: ("PrevShowPos_Tp", "tp.displayed_position"),
}


def retire_reset_only_battle_objects(lifted, module, got):
    regions = set()
    for slot, (symbol, size, pools) in RESET_ONLY_BATTLE_OBJECTS.items():
        record = got[slot]
        aliases = {address for address in module.initial if
                   module.base + record.target <= read_word(module.initial, address, 4) <
                   module.base + record.target + size}
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected reset-only battle storage for {symbol}")
        displacement = (slot - SWD_GOT_BASE) & MASK
        for pool in pools:
            if read_word(module.initial, pool, 4) != displacement:
                raise ValueError(f"Unexpected reset-only battle address at {pool:#x}")
            regions.add((pool, 4))
        regions.update(((slot, 4), (record.target, size)))

    reset_sites = {
        "swd_funcs_008.c": (0x5993c, 0x59944, 0x59948, 0x5994a, 0x59ae6, 0x59b2e,
                            0x59a26, 0x59a56, 0x59aae, 0x59ab2, 0x59ab4, 0x59ab8, 0x59aba, 0x59abc,
                            0x59ac0, 0x59ac4, 0x59ac8, 0x59acc, 0x59ad0, 0x59ad2, 0x59ada,
                            0x59ae0, 0x59b00, 0x59b04, 0x59b06, 0x59b0a, 0x59b0c, 0x59b10,
                            0x59b14, 0x59b18, 0x59b1c, 0x59b20, 0x59b24, 0x59b28, 0x59b2c),
        "swd_funcs_009.c": (0x5afde, 0x5afe6, 0x5afea, 0x5afec, 0x5afee,
                            0x5b084, 0x5b0e0, 0x5b0e4, 0x5b0e6, 0x5b1b2, 0x5b1c2, 0x5b1d0, 0x5b1d6,
                            0x5b1ee, 0x5b212, 0x5b216, 0x5b218, 0x5b674, 0x5b67a),
    }
    for file, pcs in reset_sites.items():
        path = lifted / file
        source = replace_instructions(path.read_text(encoding="utf-8"), dict.fromkeys(pcs, ""))
        write_changed(path, source.encode("utf-8"))
    return regions


def port_battle_effect_hit(lifted, module, got):
    record = got[EFFECT_HIT_SLOT]
    aliases = {
        address for address in module.initial
        if record.target <= read_word(module.initial, address, 4) - module.base < record.target + record.size
    }
    if (record.symbol != "EffectHit" or record.size != 30 * 4 or aliases != {EFFECT_HIT_SLOT}
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected battle effect hit storage")
    pools = (0x5bc6c, 0x634f8, 0x68814)
    displacement = (EFFECT_HIT_SLOT - SWD_GOT_BASE) & MASK
    for pool in pools:
        if read_word(module.initial, pool, 4) != displacement:
            raise ValueError(f"Unexpected battle effect hit address at {pool:#x}")

    edits = {
        "swd_funcs_009.c": {
            0x5b18c: "",
            0x5b196: "",
            0x5b19a: "r14 = B + 0x5b19fu; memset(swd_battle_effect_hit, -1, sizeof(swd_battle_effect_hit));",
        },
        "swd_funcs_010.c": {
            0x63202: "",
            0x6320e: "",
            0x63210: "swd_battle_effect_hit[r7] = r7;",
        },
        "swd_funcs_011.c": {
            0x67d12: "",
            0x67d16: "",
            0x67d18: "r3 = swd_battle_effect_hit[r5];",
            0x67e34: "swd_battle_effect_hit[r5] = r3;",
        },
    }
    for file, changes in edits.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8")
        include = '#include "swd_game_objects.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))
    return {(EFFECT_HIT_SLOT, 4), (record.target, record.size), *((pool, 4) for pool in pools)}


def retire_monster_team_output(lifted, module, got):
    record = got[UNUSED_MONSTER_TEAM_SLOT]
    pool = 0x5bd10
    aliases = {address for address in module.initial
               if read_word(module.initial, address, 4) == module.base + record.target}
    if (record.symbol != "MaxMsTeam" or record.size != 4 or aliases != {UNUSED_MONSTER_TEAM_SLOT}
            or read_word(module.initial, record.target, 4)
            or read_word(module.initial, pool, 4) != (UNUSED_MONSTER_TEAM_SLOT - SWD_GOT_BASE) & MASK):
        raise ValueError("Unexpected unused monster team output")

    # The one caller ignores the file loader's borrowed pointer into the battle field.
    for file, pcs in {
        "swd_funcs_009.c": (0x5b5ca, 0x5b5d2),
        "swd_funcs_011.c": (0x6acce, 0x6ad04),
    }.items():
        path = lifted / file
        source = replace_instructions(path.read_text(encoding="utf-8"), dict.fromkeys(pcs, ""))
        write_changed(path, source.encode("utf-8"))
    return {(UNUSED_MONSTER_TEAM_SLOT, 4), (record.target, 4), (pool, 4)}


def port_extended_command_ids(lifted, module, got):
    record = got[EXTENDED_COMMAND_IDS_SLOT]
    pools = (0x59e44, 0x5bc44, 0x6bfa0, 0x6d758, 0x6e71c, 0x6e948,
             0x6f01c, 0x70a50, 0x71658, 0x786cc)
    aliases = {address for address in module.initial if
               record.target <= read_word(module.initial, address, 4) - module.base < record.target + record.size}
    if (record.symbol != "ExCommandNo" or record.size != 8 or aliases != {EXTENDED_COMMAND_IDS_SLOT}
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected extended battle command storage")
    displacement = (EXTENDED_COMMAND_IDS_SLOT - SWD_GOT_BASE) & MASK
    for pool in pools:
        if read_word(module.initial, pool, 4) != displacement:
            raise ValueError(f"Unexpected extended battle command address at {pool:#x}")

    reset = "memset(swd_extended_command_ids, 0, sizeof(swd_extended_command_ids));"
    edits = {
        8: {0x597f6: "", 0x599e4: "", 0x599ec: "", 0x599ee: reset},
        9: {0x5b07e: "", 0x5b0a2: "", 0x5b0ae: "", 0x5b0b0: reset},
        12: {
            **dict.fromkeys((0x6b786, 0x6b790, 0x6b7c0, 0x6d096, 0x6d48a, 0x6e5b6, 0x6e5bc,
                             0x6e7f4, 0x6e7fa, 0x6eb28, 0x6eb5a, 0x6eb62, 0x6eb66, 0x6eb6a,
                             0x6eb6c, 0x6eb72, 0x703d8, 0x703de, 0x70e80, 0x70e94, 0x70e9a,
                             0x70ea8, 0x70eae, 0x70ed2, 0x70ede, 0x70ee4, 0x713a4, 0x7155a), ""),
            0x6b79a: "r3 = swd_extended_command_id(r8 - 5u);",
            0x6eb76: reset,
            0x70eb0: "r2 = swd_extended_command_id(r4 - 5u);",
            0x6ed38: "swd_extended_command_ids[0] = (uint16_t)r2;",
            0x6ef4a: "swd_extended_command_ids[1] = (uint16_t)r2;",
            **{pc: f"swd_extended_command_ids[{index}] = (uint16_t)r1;" for pc, index in (
                (0x6ec06, "r10"), (0x6ecec, "r7"), (0x6eda8, "r10"), (0x6ef0c, "r7"),
            )},
            **{pc: f"{register} = swd_extended_command_id({index});" for pc, register, index in (
                (0x6d48e, "r0", "r0"), (0x6e5be, "r6", "r6"), (0x6e5e4, "r7", "r7"),
                (0x6e604, "r0", "r0"), (0x6e622, "r3", "r3"), (0x6e7fc, "r6", "r6"),
                (0x6e81e, "r7", "r7"), (0x6e83a, "r0", "r0"), (0x6e856, "r3", "r3"),
                (0x6ec72, "r1", "r9"), (0x703e0, "r2", "r1"), (0x713aa, "r8", "r12"),
                (0x71566, "r8", "r9"),
            )},
        },
        14: {0x781b0: "", 0x781d6: "", 0x78260: "", 0x7826a: "r1 = swd_extended_command_id(r5 - 5u);"},
    }
    for shard, changes in edits.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        include = '#include "swd_game_objects.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))
    return {(EXTENDED_COMMAND_IDS_SLOT, 4), (record.target, record.size), *((pool, 4) for pool in pools)}


def port_count_bar_animation(lifted, module, got):
    regions = set()
    displacements = {}
    for slot, (symbol, _) in COUNT_BAR_ANIMATION_FIELDS.items():
        record = got[slot]
        aliases = {address for address in module.initial if
                   module.base + record.target <= read_word(module.initial, address, 4) <
                   module.base + record.target + record.size}
        if (record.symbol != symbol or record.size != 10 * 4 or aliases != {slot}
                or read_word(module.initial, record.target, record.size)):
            raise ValueError(f"Unexpected battle count animation storage for {symbol}")
        displacements[(slot - SWD_GOT_BASE) & MASK] = slot
        regions.update(((slot, 4), (record.target, record.size)))

    # The drawing loop keeps its member index in r9. It reused its private
    # frame for array bases and indexed positions between the draw calls.
    draw = dict.fromkeys((
        0x58348, 0x5834c, 0x58350, 0x58354, 0x58384, 0x5839c, 0x583aa, 0x583c8, 0x583de, 0x583e0,
        0x58424, 0x58428, 0x5842c, 0x58430, 0x58432, 0x58466, 0x5846c, 0x5847a,
        0x584aa, 0x584c2, 0x584d0, 0x584ee, 0x58504, 0x58506, 0x5854a, 0x5854e, 0x58552,
        0x58556, 0x58558, 0x58572, 0x585ae, 0x585c4, 0x585cc, 0x585f0, 0x58606, 0x58608,
        0x5864e, 0x58652, 0x58656, 0x5865a, 0x5865c, 0x58676,
        0x58900, 0x58912, 0x58916, 0x58922, 0x58926, 0x58932, 0x58936,
        0x589de, 0x589e0, 0x589fe, 0x58a00, 0x58a1c, 0x58a1e,
        0x58a40, 0x58a48, 0x58a76, 0x58aa4, 0x58ad2, 0x58aec, 0x58afe,
        0x58b0e, 0x58b34, 0x58b58, 0x58b60, 0x58b90, 0x58bbc,
    ), "")
    for member, reads, writes in (
        ("limit_target_position", {0x58358: "r2", 0x58a4c: "r2", 0x58b64: "r2"}, {0x58be6: "r2"}),
        ("limit_displayed_position", {0x5835c: "r3", 0x58a4e: "r3", 0x58b66: "r3"},
         {0x58a5c: "r3", 0x58b74: "r3"}),
        ("hp.previous_value", {0x58388: "r3"}, {0x583cc: "r12", 0x58b04: "r3"}),
        ("mp.previous_value", {0x584ae: "r3"}, {0x584f2: "r12", 0x58af4: "r3"}),
        ("tp.previous_value", {0x585b2: "r3"}, {0x585f4: "r12", 0x58b16: "r3"}),
        ("hp.displayed_delta", {0x58476: "r2", 0x58908: "r2", 0x58938: "r3"},
         dict.fromkeys((0x583a6, 0x583f2, 0x58a2e, 0x58b08), "r3")),
        ("mp.displayed_delta", {0x58584: "r1", 0x58928: "r3"},
         dict.fromkeys((0x584cc, 0x58518, 0x58a10, 0x58af8), "r3")),
        ("tp.displayed_delta", {0x58684: "r1", 0x58918: "r3"},
         dict.fromkeys((0x585c8, 0x5861c, 0x589f0, 0x58b1a), "r3")),
        ("hp.step", {0x583e4: "r1", 0x58a22: "r2"}, {0x583d0: "r0"}),
        ("mp.step", {0x5850a: "r1", 0x58a04: "r2"}, {0x584f6: "r0"}),
        ("tp.step", {0x5860c: "r1", 0x589e4: "r2"}, {0x585f8: "r0"}),
        ("hp.target_position", {0x58436: "r2", 0x58ad8: "r2", 0x58b3a: "r2"}, {0x58c24: "r6"}),
        ("mp.target_position", {0x5855c: "r2", 0x58a7c: "r2", 0x58bc2: "r2"}, {0x58ca2: "r6"}),
        ("tp.target_position", {0x58660: "r2", 0x58aaa: "r2", 0x58b96: "r2"}, {0x58cde: "r6"}),
        ("hp.displayed_position", {0x5843a: "r3", 0x58ad6: "r3", 0x58b38: "r3"},
         {0x58ae8: "r3", 0x58b48: "r3"}),
        ("mp.displayed_position", {0x58560: "r3", 0x58a7a: "r3", 0x58bc0: "r3"},
         {0x58a8c: "r3", 0x58bd0: "r3"}),
        ("tp.displayed_position", {0x58664: "r3", 0x58aa8: "r3", 0x58b94: "r3"},
         {0x58aba: "r3", 0x58ba4: "r3"}),
    ):
        field = f"swd_battle_count_bars[r9].{member}"
        draw.update({pc: f"{register} = {field};" for pc, register in reads.items()})
        draw.update({pc: f"{field} = {register};" for pc, register in writes.items()})

    # Replace the unrolled per-field initialization of the ten party slots.
    for pc, first, rest, end, member in (
        (0x59a22, (0x59a2a, 0x59a2c, 0x59a30, 0x59a32), 0x59a36, 0x59a52, "hp.displayed_delta"),
        (0x59a54, (0x59a5a, 0x59a5c, 0x59a60, 0x59a62), 0x59a64, 0x59a80, "hp.previous_value"),
        (0x59b40, (0x59b42, 0x59b44, 0x59b48, 0x59b4a), 0x59b4c, 0x59b68, "mp.displayed_delta"),
        (0x59b6a, (0x59b6e, 0x59b70, 0x59b74, 0x59b76), 0x59b78, 0x59b94, "mp.previous_value"),
    ):
        draw.update(dict.fromkeys((*first, *range(rest, end + 1, 4)), ""))
        draw[pc] = ("for (unsigned i = 0; i < SWD_BATTLE_PARTY_CAPACITY; ++i)\n"
                    f"  swd_battle_count_bars[i].{member} = r4;")

    # FGT initialization uses r8 as the member index. Later uses of r6
    # select a member through EnterMan, after r6 has been reassigned.
    initialize = dict.fromkeys((
        0x5b9b2, 0x5b9c0, 0x5b9c2, 0x5b9ca, 0x5b9cc, 0x5b9d6, 0x5b9d8, 0x5b9e2,
        0x5b9e4, 0x5b9ea, 0x5b9ec, 0x5b9f0, 0x5b9f2, 0x5b9f6, 0x5b9f8, 0x5b9fc, 0x5b9fe,
        0x5ba04, 0x5ba08, 0x5ba1c, 0x5ba38, 0x5ba42, 0x5ba72, 0x5ba88, 0x5ba8e, 0x5bac4,
        0x5badc, 0x5bb0c, 0x5bb14,
    ), "")
    for pc, member, register in (
        (0x5ba5c, "hp.previous_value", "r1"), (0x5ba6e, "hp.target_position", "r3"),
        (0x5ba76, "hp.displayed_position", "r3"), (0x5ba9c, "mp.previous_value", "r2"),
        (0x5bac0, "mp.target_position", "r3"), (0x5bac8, "mp.displayed_position", "r3"),
        (0x5bae2, "tp.previous_value", "r2"), (0x5bb08, "tp.target_position", "r2"),
        (0x5bb0e, "tp.displayed_position", "r2"), (0x5bb16, "limit_target_position", "r2"),
        (0x5bb1a, "limit_displayed_position", "r2"),
    ):
        initialize[pc] = f"swd_battle_count_bars[r8].{member} = {register};"

    script = {
        0x7c104: "",
        0x7c110: "swd_battle_count_bars[r0].hp.previous_value = r5;",
        0x7c132: "",
        0x7c136: "swd_battle_count_bars[r2].mp.previous_value = r1;",
    }
    paths = {"swd_funcs_008.c": draw, "swd_funcs_009.c": initialize, "swd_funcs_014.c": script}
    for name, edits in paths.items():
        path = lifted / name
        source = path.read_text(encoding="utf-8")
        for pc, pool, value in re.findall(
                r"^  /\*([0-9a-f]+)\*/ /\* =([0-9a-f]+) \*/ r\d+ = (0x[0-9a-f]+)u;$", source, re.M):
            value, pool = int(value, 16), int(pool, 16)
            if value in displacements:
                if read_word(module.initial, pool, 4) != value:
                    raise ValueError(f"Unexpected battle count animation displacement at {pool:#x}")
                edits[int(pc, 16)] = ""
                regions.add((pool, 4))
        write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return regions


def port_count_bar_flash(lifted, module, got):
    record = got[COUNT_BAR_FLASH_SLOT]
    if record.symbol != "CountBarPos" or record.size != 10 * 4 or read_word(module.initial, record.target, record.size):
        raise ValueError("Unexpected party count-bar flash storage")
    regions = {(COUNT_BAR_FLASH_SLOT, 4), (record.target, record.size)}
    displacement = (COUNT_BAR_FLASH_SLOT - SWD_GOT_BASE) & MASK
    for pool, value in ((0x552cc, 0x8a7b0), (0x58e4c, displacement),
                        (0x59e9c, displacement), (0x65440, displacement)):
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected party count-bar displacement at {pool:#x}")
        regions.add((pool, 4))

    draw = {
        **dict.fromkeys((0x55282, 0x5528c, 0x5528e, 0x58d24, 0x58d26, 0x58d56, 0x58d5e, 0x58d94,
                         0x58d9c, 0x599f4, 0x59a86, 0x59a88, 0x59a8c, 0x59a8e,
                         *range(0x59a90, 0x59ab0, 4)), ""),
        0x55290: "r3 = swd_battle_count_bars[r9].flash_frame;",
        0x58d2a: "r3 = swd_battle_count_bars[r9].flash_frame;",
        0x58d64: "r3 = swd_battle_count_bars[r0].flash_frame;",
        0x58d6a: "swd_battle_count_bars[r0].flash_frame = r3;",
        0x59a82: "for (unsigned i = 0; i < SWD_BATTLE_PARTY_CAPACITY; ++i)\n"
                 "  swd_battle_count_bars[i].flash_frame = r4;",
    }
    reset = {0x651ae: "", 0x651c0: "", 0x651c8: "swd_battle_count_bars[r5].flash_frame = r3;"}
    for name, edits in (("swd_funcs_008.c", draw), ("swd_funcs_010.c", reset)):
        path = lifted / name
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_battle_number_roll(lifted, module, got):
    regions = set()
    displacements = set()
    for slot, (symbol, size, initial, _) in NUMBER_ROLL_BINDINGS.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != size
                or read_word(module.initial, record.target, size) != initial):
            raise ValueError(f"Unexpected battle number roll storage for {symbol}")
        regions.update(((slot, 4), (record.target, size)))
        displacements.add((slot - SWD_GOT_BASE) & MASK)
    for pool, value in ((0x566b8, 0x893ee), (0x56718, 0x8a614),
                        (0x56750, 0x8936c), (0x56754, 0x89364)):
        if read_word(module.initial, pool, 4) != value:
            raise ValueError(f"Unexpected battle number roll literal at {pool:#x}")
        regions.add((pool, 4))

    roll = "swd_battle_number_roll"
    edits = {
        **dict.fromkeys((0x566ac, 0x566ae, 0x566b0, 0x566bc, 0x566c0, 0x566c4, 0x566f8, 0x5670a,
                         0x56728, 0x5672a, 0x5672e, 0x56734, 0x56736, 0x56738, 0x5673a,
                         0x567ae, 0x567cc, 0x567d0, 0x567e4, 0x567e6, 0x5682c, 0x56870,
                         0x568aa, 0x568ac, 0x568b0, 0x568b2, 0x568c8, 0x568cc, 0x568d0,
                         0x56906, 0x56908, 0x56918, 0x56922, 0x56926, 0x56938, 0x56940,
                         0x5696e, 0x56972, 0x569ac, 0x569b4, 0x569b8, 0x569ba, 0x569bc,
                         0x569c6, 0x569fe, 0x56a10, 0x56a78, 0x56ab4), ""),
        0x566b2: f"{roll}.digit_count = (int32_t)r0 > SWD_BATTLE_NUMBER_DIGITS ? SWD_BATTLE_NUMBER_DIGITS : r0;",
        0x566fc: f"{roll}.digit_count = r0;",
        0x5670e: f"{roll}.digit_count = r0;",
        0x5673c: f"for (unsigned digit = 0; digit < SWD_BATTLE_NUMBER_DIGITS; ++digit)\n"
                 f"  {roll}.digits[digit].max_value = digit < 2 ? 5 : 0;",
        0x5673e: f"{roll}.digit_count = r1;",
        0x56844: f"r1 = r1 < SWD_BATTLE_NUMBER_DIGITS ? (uint32_t)(int32_t)(int8_t){roll}.digits[r1].delay : 0u;",
        0x56854: f"{roll}.stopped_digits = r2;",
        0x569b2: f"{roll}.stopped_digits = r4;",
        0x569b6: f"for (unsigned digit = 0; digit < SWD_BATTLE_NUMBER_DIGITS; ++digit) {{\n"
                 f"  {roll}.digits[digit].value = 0;\n"
                 f"  {roll}.digits[digit].delay = 0;\n"
                 "}",
    }
    for register, pcs in (
        ("r3", (0x567b2, 0x56800, 0x56836, 0x568ea, 0x56960, 0x569ce)),
        ("r2", (0x569be, 0x56a12, 0x56ab6)), ("r1", (0x56a7a,)),
    ):
        edits.update({pc: f"{register} = {roll}.digit_count;" for pc in pcs})
    for pc, register, cast in (
        (0x567d2, "r3", "(uint32_t)(int32_t)(int8_t)"), (0x5680a, "r3", "(uint32_t)(int32_t)(int8_t)"),
        (0x5683e, "r2", ""), (0x568b4, "r1", "(uint32_t)(int32_t)(int8_t)"), (0x56964, "r2", ""),
    ):
        edits[pc] = f"{register} = {cast}{roll}.stopped_digits;"
    for index, pc in enumerate((0x566c6, 0x566d4, 0x566e2, 0x566ea)):
        edits[pc] = f"r1 = {roll}.digits[{index}].max_value;"
    for index, pc in enumerate((0x566d0, 0x566de, 0x5670c, 0x566fa)):
        write = f"{roll}.digits[{index}].max_value = r1;"
        edits[pc] = f"if ((fz || fn != fv)) {{ {write} }}" if index < 2 else write
    for field, index, register, signed, pcs in (
        ("delay", "r4", "r3", False, (0x567ee, 0x568de)),
        ("rolling_value", "r4", "r1", True, (0x567e8,)),
        ("rolling_value", "r4", "r1", False, (0x568d2,)),
        ("rolling_value", "r4", "r0", False, (0x5690a, 0x56928)),
        ("max_value", "r4", "r1", True, (0x5690c, 0x5692c)),
        ("value", "r4", "r1", True, (0x5682e, 0x56948)),
        ("value", 0, "r4", True, (0x56872,)),
        ("value", 0, "r2", False, (0x56a00,)),
        ("value", 1, "r2", True, (0x56878,)),
        ("value", 1, "r1", True, (0x56a18, 0x56abc)),
        ("value", 1, "r0", True, (0x56a80,)),
        ("value", 2, "r2", True, (0x56884, 0x56a8c)),
        ("value", 2, "r1", True, (0x56a24,)),
        ("value", 2, "r0", True, (0x56ad4,)),
        ("value", 3, "r3", True, (0x56890, 0x56a30, 0x56a98, 0x56ae4)),
    ):
        cast = "(uint32_t)(int32_t)(int8_t)" if signed else ""
        edits.update({pc: f"{register} = {cast}{roll}.digits[{index}].{field};" for pc in pcs})
    for field, register, pcs in (
        ("delay", "r3", (0x567fc, 0x568e8)),
        ("rolling_value", "r1", (0x5691c, 0x5693c)),
        ("rolling_value", "r0", (0x569d0,)),
        ("value", "r1", (0x568d4,)),
    ):
        edits.update({pc: f"{roll}.digits[r4].{field} = {register};" for pc in pcs})

    path = lifted / "swd_funcs_008.c"
    source = path.read_text(encoding="utf-8")
    for pc, pool, value in re.findall(
            r"^  /\*([0-9a-f]+)\*/ /\* =([0-9a-f]+) \*/ r\d+ = (0x[0-9a-f]+)u;$", source, re.M):
        value, pool = int(value, 16), int(pool, 16)
        if value in displacements:
            if read_word(module.initial, pool, 4) != value:
                raise ValueError(f"Unexpected battle number roll displacement at {pool:#x}")
            edits[int(pc, 16)] = ""
            regions.add((pool, 4))
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return regions


MENU_BAR_FIELDS = {
    0xdfa58: ("Max_Bar_Count", "max_count", (0x55fdc, 0x709fc, 0x734a0, 0x78f74, 0x79380)),
    0xdfa5c: ("bar_step", "step", (0x55fe0,)),
    0xdfa60: ("Cur_Bar_Count", "current_count", (0x55fe4, 0x734a8, 0x78f7c, 0x79388)),
    0xdfa64: ("Cur_Bar_Pos", "position", (0x55fe8,)),
    0xdfa68: ("Bar_Pu2", "upper_end", (0x55fec, 0x6bf68, 0x725ec)),
    0xdfa6c: ("Bar_Pu1", "upper_start", (0x55ff0, 0x6bf64)),
    0xdfa70: ("Bar_Pd1", "lower_start", (0x55ff4, 0x6bf6c, 0x725f0)),
    0xdfa74: ("Bar_Pd2", "lower_end", (0x55ff8, 0x6bf70)),
}

MENU_BAR_ACCESS = {
    "swd_funcs_008.c": {
        **dict.fromkeys((0x55d1c, 0x55d24, 0x55de4, 0x55e08, 0x55e44, 0x55e56, 0x55e94, 0x55e96,
                         0x55e98, 0x55e9a, 0x55e9c, 0x55ea2, 0x55ea6, 0x55ebe, 0x55ecc, 0x55ede,
                         0x55ee2, 0x55ee8, 0x55eec, 0x55ef8), ""),
        0x55e58: "r10 = swd_battle_menu_bar.max_count;",
        0x55ea0: "swd_battle_menu_bar.step = r0;",
        0x55ea8: "r3 = swd_battle_menu_bar.current_count;",
        0x55eba: "swd_battle_menu_bar.position = r1;",
        0x55eda: "swd_battle_menu_bar.upper_start = r9;",
        0x55ee6: "swd_battle_menu_bar.upper_end = r1;",
        0x55ef2: "swd_battle_menu_bar.lower_start = r5;",
        0x55efc: "swd_battle_menu_bar.lower_end = r12;",
        0x55f2a: "r1 = swd_battle_menu_bar.position;",
    },
    "swd_funcs_012.c": {
        **dict.fromkeys((0x6b61c, 0x6b620, 0x6b628, 0x6b62c, 0x6b636, 0x6b63a, 0x6b644, 0x6b648,
                         0x6b886, 0x6b88a, 0x6b892, 0x6b896, 0x6b8a0, 0x6b8a4, 0x6b8ac, 0x6b8b0,
                         0x6bb1a, 0x6bb1e, 0x6bb26, 0x6bb2a, 0x6bb34, 0x6bb38, 0x6bb42, 0x6bb46,
                         0x70008, 0x7001a), ""),
        0x6b622: "r2 = swd_battle_menu_bar.upper_start;",
        0x6b62e: "r2 = swd_battle_menu_bar.upper_end;",
        0x6b63c: "r2 = swd_battle_menu_bar.lower_start;",
        0x6b64a: "r2 = swd_battle_menu_bar.lower_end;",
        0x6b88c: "r2 = swd_battle_menu_bar.upper_start;",
        0x6b898: "r2 = swd_battle_menu_bar.upper_end;",
        0x6b8a6: "r2 = swd_battle_menu_bar.lower_start;",
        0x6b8b2: "r2 = swd_battle_menu_bar.lower_end;",
        0x6bb20: "r3 = swd_battle_menu_bar.upper_start;",
        0x6bb2c: "r3 = swd_battle_menu_bar.upper_end;",
        0x6bb3a: "r3 = swd_battle_menu_bar.lower_start;",
        0x6bb48: "r3 = swd_battle_menu_bar.lower_end;",
        0x7001e: "swd_battle_menu_bar.max_count = r1;",
    },
    "swd_funcs_013.c": {
        **dict.fromkeys((0x72010, 0x72018, 0x72024, 0x72028, 0x72d60, 0x72d6a, 0x72d6c, 0x72d76,
                         0x72f0e, 0x72f18, 0x72f1a, 0x72f26), ""),
        0x7201e: "r2 = swd_battle_menu_bar.upper_end;",
        0x7202c: "r2 = swd_battle_menu_bar.lower_start;",
        0x72d72: "swd_battle_menu_bar.max_count = r5;",
        0x72d84: "swd_battle_menu_bar.current_count = r0;",
        0x72f22: "swd_battle_menu_bar.max_count = r5;",
        0x72f34: "swd_battle_menu_bar.current_count = r0;",
    },
    "swd_funcs_014.c": {
        **dict.fromkeys((0x78b82, 0x78b8a, 0x78b90, 0x78b98, 0x7913c, 0x79142, 0x79146, 0x7914e), ""),
        0x78b92: "swd_battle_menu_bar.max_count = r0;",
        0x78bac: "swd_battle_menu_bar.current_count = r0;",
        0x79148: "swd_battle_menu_bar.max_count = r7;",
        0x7915e: "swd_battle_menu_bar.current_count = r0;",
    },
}


def port_battle_menu_bar(lifted, module, got):
    regions = {(0x55fd0, 4)}
    for slot, (symbol, _, pools) in MENU_BAR_FIELDS.items():
        record = got[slot]
        if record.symbol != symbol or record.size != 4 or read_word(module.initial, record.target, 4):
            raise ValueError(f"Unexpected battle menu bar storage for {symbol}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & MASK:
                raise ValueError(f"Unexpected displacement for {symbol} at {pool:#x}")
        regions.update(((slot, 4), (record.target, 4), *((pool, 4) for pool in pools)))
    for filename, edits in MENU_BAR_ACCESS.items():
        path = lifted / filename
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return regions


# ShowScaleCountBar receives the same party index used by the caller to
# read and update visibility. Keep the animation and visibility together.
COUNT_BAR_EDITS = {
    "swd_funcs_008.c": {
        0x56e52: ("r14 = 0xffffee00u;", ""),
        0x56e5c: ("r2 = 0xffffee04u;", ""),
        0x56e70: ("r9 = (B + 0x12be3cu) ;", ""),
        0x56e76: ("r8 = (B + 0x12be30u) ;", ""),
        0x56e7e: ("r2 = LD32((r9 + (r4 << 2)));", "r2 = swd_battle_count_bars[r4].scale_x;"),
        0x56e82: ("r3 = LD32((r8 + (r4 << 2)));", "r3 = swd_battle_count_bars[r4].scale_y;"),
        0x56ec6: ("r1 = 0xffffee08u;", ""),
        0x56ec8: ("r3 = LD32((r8 + (r4 << 2)));", "r3 = swd_battle_count_bars[r4].scale_y;"),
        0x56ecc: ("r2 = LD32((r9 + (r4 << 2)));", "r2 = swd_battle_count_bars[r4].scale_x;"),
        0x56ed2: ("ST32((r8 + (r4 << 2)), r3);", "swd_battle_count_bars[r4].scale_y = r3;"),
        0x56ed8: ("ST32((r9 + (r4 << 2)), r2);", "swd_battle_count_bars[r4].scale_x = r2;"),
        0x56edc: ("r3 = (B + 0x12be48u) ;", ""),
        0x56ee4: ("if ((fn == fv)) { ST32((r9 + (r4 << 2)), r6); }",
                  "if ((fn == fv)) { swd_battle_count_bars[r4].scale_x = r6; }"),
        0x56eec: ("r1 = LD32((r3 + (r4 << 2)));", "r1 = swd_battle_count_bars[r4].alpha;"),
        0x56ef2: ("if ((fn == fv)) { ST32((r3 + (r4 << 2)), r6); }",
                  "if ((fn == fv)) { swd_battle_count_bars[r4].alpha = r6; }"),
        0x56efa: ("if ((fn == fv)) { ST32((r8 + (r4 << 2)), r6); }",
                  "if ((fn == fv)) { swd_battle_count_bars[r4].scale_y = r6; }"),
        0x56efe: ("if ((fn != fv)) { ST32((r3 + (r4 << 2)), r1); }",
                  "if ((fn != fv)) { swd_battle_count_bars[r4].alpha = r1; }"),
        0x582ee: ("r3 = 0xffffeef0u;", ""),
        0x582f2: ("r3 = (B + 0x12c0b0u) ;", ""),
        0x582f6: ("r3 = LD8((r9 + r3));", "r3 = swd_battle_count_bars[r9].visibility;"),
        0x588d8: ("r3 = 0xffffeef0u;", ""),
        0x588dc: ("r6 = (B + 0x12c0b0u) ;", ""),
        0x588e0: ("r3 = LD8((r9 + r6));", "r3 = swd_battle_count_bars[r9].visibility;"),
        0x588fa: ("ST8((r6 + r9), r0);", "swd_battle_count_bars[r9].visibility = (uint8_t)r0;"),
        0x5893e: ("r3 = 0xffffeef0u;", ""),
        0x58942: ("r3 = (B + 0x12c0b0u) ;", ""),
        0x58946: ("r12 = LD8((r3 + r9));", "r12 = swd_battle_count_bars[r9].visibility;"),
    },
    "swd_funcs_010.c": {
        0x650fe: ("r3 = 0xffffeef0u;", ""),
        0x65100: ("r3 = (B + 0x12c0b0u) ;", ""),
        0x65104: ("ST8((r3 + r5), r6);", "swd_battle_count_bars[r5].visibility = (uint8_t)r6;"),
    },
}
COUNT_BAR_POOLS = {0x56f14: 0xdfad8, 0x56f18: 0xdfadc, 0x56f28: 0xdfae0, 0x58dcc: 0xdfbc8, 0x65438: 0xdfbc8}


def port_battle_count_bars(lifted, module, got):
    regions = set()
    targets = set()
    for slot, (symbol, size, _) in COUNT_BAR_FIELDS.items():
        record = got[slot]
        target = record.target
        aliases = {address for address in module.initial
                   if module.base + target <= read_word(module.initial, address, 4) < module.base + target + size}
        if record.symbol != symbol or record.size != size or aliases != {slot} or read_word(module.initial, target, size):
            raise ValueError(f"Unexpected count-bar storage for {symbol}")
        regions.update(((slot, 4), (target, size)))
        targets.update(range(target, target + size))
    for address, slot in COUNT_BAR_POOLS.items():
        if read_word(module.initial, address, 4) != (slot - SWD_GOT_BASE) & MASK:
            raise ValueError(f"Unexpected count-bar displacement at {address:#x}")
        regions.add((address, 4))
    old = re.compile(rf"\b0x(?:{'|'.join(f'{target:x}' for target in sorted(targets))})u\b")
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        if edits := COUNT_BAR_EDITS.get(path.name):
            for pc, (expected, _) in edits.items():
                original = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)
                if original is None or COMMENT.sub("", original[1]).strip() != expected:
                    raise ValueError(f"Changed count-bar instruction at {pc:#x}")
            source = replace_instructions(source, {pc: replacement for pc, (_, replacement) in edits.items()})
            write_changed(path, source.encode("utf-8"))
        if match := old.search(COMMENT.sub("", source)):
            raise ValueError(f"Old count-bar reference {match[0]} in {path.name}")
    return regions


LIMIT_ACCESS = {
    0x586a8: ("r3 = LD32((r6 + 0x8u));", ""),
    0x586aa: ("r3 = LD32((r3 + 0x0u));", "r3 = ((const SwdBattleRole*)(m + r6))->party->man_data2->limit;"),
    0x58bde: ("r2 = LD32((r6 + 0x8u));", ""),
    0x58be4: ("r2 = LD32((r2 + 0x0u));", "r2 = ((const SwdBattleRole*)(m + r6))->party->man_data2->limit;"),
    0x5baf0: ("r4 = LD32((r4 + 0x8u));", "const SwdManData2* man_data2 = ((const SwdBattleRole*)(m + r4))->party->man_data2;"),
    0x5bb12: ("r2 = LD32((r4 + 0x0u));", "r2 = man_data2->limit;"),
    0x7812a: ("r3 = LD32((r0 + 0x8u));", ""),
    0x7812c: ("r3 = LD32((r3 + 0x0u));", "r3 = ((const SwdBattleRole*)(m + r0))->party->man_data2->limit;"),
    0x7e7c4: ("ST32((r4 + 0x8u), r2);",
              "((SwdBattleRole*)(m + r4))->party->man_data2 = (SwdManData2*)swd_game_pointer(m, r2);"),
    0x8df70: ("r3 = LD32((r0 + 0x8u));", "SwdManData2* man_data2 = ((const SwdBattleRole*)(m + r0))->party->man_data2;"),
    0x8df78: ("if (fz) { ST32((r3 + 0x0u), r2); }", "if (fz) { man_data2->limit = r2; }"),
    0x8df7e: ("ST32((r3 + 0x0u), r1);", "man_data2->limit = r1;"),
    0x8df84: ("r2 = LD32((r3 + 0x0u));", "r2 = man_data2->limit;"),
    0x8df9a: ("if ((fn == fv)) { ST32((r3 + 0x0u), r2); }", "if ((fn == fv)) { man_data2->limit = r2; }"),
    0x8dfd8: ("ST32((r3 + 0x0u), r2);", "man_data2->limit = r2;"),
    0x8dfe4: ("r3 = LD32((r0 + 0x8u));", "man_data2 = ((const SwdBattleRole*)(m + r0))->party->man_data2;"),
    0x8dfe6: ("r2 = LD32((r3 + 0x0u));", "r2 = man_data2->limit;"),
    0x8dff4: ("ST32((r3 + 0x0u), r1);", "man_data2->limit = r1;"),
    0x8e00c: ("r3 = LD32((r0 + 0x8u));", ""),
    0x8e00e: ("r0 = LD32((r3 + 0x0u));", "r0 = ((const SwdBattleRole*)(m + r0))->party->man_data2->limit;"),
}

# Include both incoming paths at the shared AssignMagic checks. They use
# the same receiver, which remains in r4 across calls and branches.
GHOST_ACCESS = {
    0x7ec80: (0x7ec84,),
    0x7ec8a: (0x7ec8e,),
    0x7ec94: (0x7ec98,),
    0x7ec9e: (0x7eca2,),
    0x7eca8: (0x7ecaa,),
    0x7ecda: (0x7ecdc,),
    0x7ed26: (0x7ed28,),
    0x7ed7c: (0x7ed7e, 0x7ed80),
    0x7ed8c: (0x7ed8e,),
    0x85598: (0x8559a,),
    0x855ce: (0x855d0,),
    0x855f8: (0x855fa,),
    0x85640: (0x85642,),
    0x8570a: (0x8570e,),
    0x857d0: (0x857d2,),
    0x8583a: (0x8583c,),
    0x8587c: (0x85888,),
    0x858da: (0x858dc,),
    0x8591a: (0x85926,),
    0x8598a: (0x8598e,),
    0x859bc: (0x859c0,),
    0x859d8: (0x858e4,),
    0x859f2: (0x859f6,),
    0x85a26: (0x85a2a,),
    0x85a42: (0x85846,),
    0x85c80: (0x85c82,),
    0x85d70: (0x85d74,),
}
GHOST_STORE = 0x7ec64
GHOST_FIELDS = {
    "0x10u": "initial_health", "0xc8u": "field_c8",
    "0xf0u": "stats[0]", "0xf4u": "stats[1]", "0xfcu": "stats[3]", "0x100u": "stats[4]",
    "0x104u": "health", "0x10cu": "field_10c",
    "0x118u": "magic_ids[0]", "0x11cu": "magic_ids[1]", "0x120u": "magic_ids[2]",
    "(r2 << 2)": "magic_ids[r2 - 0x46u]",
}


def port_battle_role_source(source):
    changes = {}
    instructions = {int(pc, 16): code for pc, code in re.findall(
        r"^  /\*([0-9a-f]+)\*/ (.*)$", source, re.M)}
    for pc, (before, after) in LIMIT_ACCESS.items():
        if pc in instructions:
            if instructions[pc] != before:
                raise ValueError(f"Unexpected _TAG_MAN2 access at {pc:#x}")
            changes[pc] = after
    if GHOST_STORE in instructions:
        if instructions[GHOST_STORE] != "ST32((r4 + 0x10u), r14);":
            raise ValueError(f"Unexpected cGHOST assignment at {GHOST_STORE:#x}")
        changes[GHOST_STORE] = "((SwdBattleRole*)(m + r4))->party->ghost = (SwdGhost*)swd_game_pointer(m, r14);"
    for pc, consumers in GHOST_ACCESS.items():
        if pc not in instructions:
            continue
        load = re.fullmatch(r"(r\d+) = LD32\(\((r\d+) \+ 0x10u\)\);", instructions[pc])
        if not load:
            raise ValueError(f"Unexpected cGHOST pointer read at {pc:#x}")
        register, owner = load.groups()
        changes[pc] = ""
        for consumer in consumers:
            use = re.fullmatch(
                rf"(?:(r\d+) = )?(LD16|LD32|ST32)\(\({register} \+ "
                r"(0x[0-9a-f]+u|\(r\d+ << 2\))\)(?:, (r\d+))?\);",
                instructions.get(consumer, ""))
            if not use:
                raise ValueError(f"Unexpected cGHOST data access at {consumer:#x}")
            target, operation, offset, value = use.groups()
            member = f"((const SwdBattleRole*)(m + {owner}))->party->ghost"
            field = f"{member}->{GHOST_FIELDS[offset]}"
            if operation == "ST32":
                changes[consumer] = f"{field} = {value};"
            elif operation == "LD16":
                changes[consumer] = f"{target} = (uint16_t){field};"
            else:
                changes[consumer] = f"{target} = {field};"
    return replace_instructions(source, changes)
