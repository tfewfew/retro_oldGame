"""Give each combatant's pending HP, MP and TP changes typed storage."""

import re

from port_events import replace_instructions
from port_result_outputs import port_result_routines
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


DAMAGE_BINDINGS = {
    0xdff50: ("ShowAllHit1", "hp", 0x78, (0x5bc60, 0x5d128, 0x5e0ac, 0x5eda8, 0x5f788,
                                         0x62768, 0x66e30, 0x677f4, 0x68820)),
    0xe0068: ("ShowAllMp", "mp", 0x78, (0x5e0b0, 0x5edac, 0x66e34, 0x6782c)),
    0xe006c: ("ShowAllTp", "tp", 0x78, (0x5e0b4, 0x5edb0, 0x66e38, 0x67830)),
}

HEALING_BINDINGS = {
    0xdfffc: ("HealTp", "healed_tp", 2, ()),
    0xe0004: ("HealMp", "healed_mp", 2, ()),
    0xdfc68: ("ShowPosY", "display_y", 0x78, (0x590f8, 0x592e0, 0x596cc, 0x5a440)),
}

DISPLAY_ORDER_BINDINGS = {
    0xdfc6c: ("ShowPosNum", "display_order", 0x78, (0x590fc, 0x592e8, 0x596d0, 0x5a44c, 0x5ff7c, 0x607d8)),
    0xdfc70: ("isShowing", "display_order_used", 0x1e, (0x592e4, 0x596d4, 0x5a454)),
    0xdfc7c: ("RealMonster", "monster_order", 0x50, (0x6ce64, 0x6d778, 0x6f134, 0x6fd68, 0x70a58, 0x73520)),
}

CURRENT_OPPONENT_SLOT = 0xe00ac
CURRENT_OPPONENT_BINDING = "swd_current_opponent"
MONSTER_AI_SLOT = 0xdfc8c
MONSTER_AI_BINDING = "swd_monster_ai_commands"


def retired_damage_regions(module, got, bindings):
    regions = set()
    for slot, (symbol, _, size, pools) in bindings.items():
        record = got[slot]
        if (record.symbol != symbol or record.size != size or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected battle damage storage for {symbol}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected damage displacement for {symbol} at {pool:#x}")
        regions.update(((slot, 4), (record.target, size), *((pool, 4) for pool in pools)))
    return regions


def port_battle_damage(lifted, module, got):
    regions = retired_damage_regions(module, got, DAMAGE_BINDINGS)
    calculations = {
        **dict.fromkeys((0x5b134, 0x5b160, 0x5c8fe, 0x5c906, 0x5d6c4, 0x5d6d2, 0x5d6d8,
                         0x5d6e0, 0x5d6f2, 0x5d702, 0x5e324, 0x5e32a, 0x5e332, 0x5e334,
                         0x5e342, 0x5e34e, 0x5eb0e, 0x5eb12, 0x5eb18, 0x5eb1a, 0x5eb26,
                         0x5eb30, 0x5f1ee, 0x5f200), ""),
        0x5d6e4: "r2 = swd_battle_damage.hp[r5];",
        0x5d6ee: "swd_battle_damage.hp[r5] = r1;",
        0x5d6fe: "swd_battle_damage.mp[r5] = r12;",
        0x5d70a: "swd_battle_damage.tp[r5] = r7;",
        0x5e338: "r2 = swd_battle_damage.hp[r11 >> 2];",
        0x5e33e: "swd_battle_damage.hp[r11 >> 2] = r2;",
        0x5e348: "swd_battle_damage.mp[r11 >> 2] = r0;",
        0x5e350: "swd_battle_damage.tp[r11 >> 2] = r0;",
        0x5eb1c: "r12 = swd_battle_damage.hp[r9 >> 2];",
        0x5eb22: "swd_battle_damage.hp[r9 >> 2] = r12;",
        0x5eb2c: "swd_battle_damage.mp[r9 >> 2] = r2;",
        0x5eb36: "swd_battle_damage.tp[r9 >> 2] = r1;",
        0x5f204: "swd_battle_damage.hp[r10 >> 2] = r14;",
    }
    battle_actions = dict.fromkeys((0x62184, 0x6218c, 0x62350, 0x62358), "")
    effects = {
        **dict.fromkeys((0x6645c, 0x66464, 0x6646a, 0x66472, 0x66478, 0x66480,
                         0x6652a, 0x66548, 0x6654a, 0x6654c, 0x6658a, 0x66592, 0x665a8, 0x665e2,
                         0x667a0, 0x667a4, 0x667a6, 0x667ba, 0x667fe, 0x6692a, 0x66934,
                         0x66936, 0x66938, 0x66a8c, 0x66a90, 0x66a9a, 0x66aa0, 0x66aa6, 0x66aae,
                         0x66b80, 0x66b88, 0x66b9e, 0x66ba0, 0x66ba2, 0x66ba4, 0x66ba6, 0x66ba8,
                         0x66bba, 0x66bc4, 0x66bda, 0x66bf0, 0x66c06, 0x66db4, 0x66dbc, 0x66dc6,
                         0x66dc8, 0x66dce, 0x66dd2, 0x66dd4, 0x66dd6, 0x66dde, 0x66de0,
                         0x66e96, 0x66e9e, 0x66ef8, 0x66efc, 0x67000, 0x67004, 0x67020,
                         0x67028, 0x67032, 0x6705e, 0x6707a, 0x670f2, 0x6713c, 0x67218, 0x6722c,
                         0x6722e, 0x67230, 0x6729e, 0x672a4, 0x672a8, 0x672ac, 0x672ae, 0x672b0,
                         0x67344, 0x6734e, 0x67356, 0x67364, 0x6736a, 0x6736e, 0x67372, 0x67374,
                         0x67376, 0x673f6, 0x673fe, 0x6742e, 0x6743c, 0x67442, 0x67448, 0x6744a,
                         0x674ac, 0x674ae, 0x674b4, 0x674c0, 0x674c2, 0x674c4, 0x674ca, 0x674cc,
                         0x674d2, 0x674d6, 0x674dc, 0x674de, 0x674ee, 0x6756c, 0x67686, 0x6768e,
                         0x67690, 0x676b4, 0x676fe, 0x67742, 0x6774e, 0x67d4c, 0x67d66), ""),
        0x66596: "r3 = swd_battle_damage.hp[0];",
        0x665ac: "r1 = swd_battle_damage.hp[0];",
        0x665be: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.hp[0];",
        0x665ee: "swd_battle_damage.hp[0] = r3;",
        0x667cc: "swd_battle_damage.hp[r12 >> 2] = r11;",
        0x66958: "swd_battle_damage.hp[0] = r3;",
        0x66bc8: "r3 = swd_battle_damage.hp[r8 >> 2];",
        0x66be0: "r1 = swd_battle_damage.hp[r8 >> 2];",
        0x66bfa: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.hp[r8 >> 2];",
        0x66c0c: "swd_battle_damage.hp[r8 >> 2] = r0;",
        0x66e7a: "swd_battle_damage.tp[r8 >> 2] = r9;",
        0x66e9a: "swd_battle_damage.hp[r8 >> 2] = r9;",
        0x66ea2: "swd_battle_damage.mp[r8 >> 2] = r9;",
        0x66efe: "r1 = swd_battle_damage.hp[r8 >> 2];",
        0x66f02: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.mp[r8 >> 2];",
        0x66f06: "r3 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.tp[r8 >> 2];",
        0x67008: "r3 = swd_battle_damage.hp[r11 >> 2];",
        0x67084: "r3 = swd_battle_damage.hp[r11 >> 2];",
        0x67098: "r1 = swd_battle_damage.hp[r11 >> 2];",
        0x670ac: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.hp[r11 >> 2];",
        0x670d8: "swd_battle_damage.hp[r11 >> 2] = r10;",
        0x67246: "swd_battle_damage.hp[0] = r3;",
        0x672b2: "r1 = swd_battle_damage.hp[r5 >> 2];",
        0x672b4: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.mp[r5 >> 2];",
        0x672b6: "r3 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.tp[r5 >> 2];",
        0x67378: "r1 = swd_battle_damage.hp[r11 >> 2];",
        0x6737c: "r2 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.mp[r11 >> 2];",
        0x67380: "r3 = (uint32_t)(int32_t)(int16_t)swd_battle_damage.tp[r11 >> 2];",
        0x673e4: "r1 = swd_battle_damage.hp[r11 >> 2];",
        0x6744c: "r1 = swd_battle_damage.hp[r12 >> 2];",
        0x674e0: "r1 = swd_battle_damage.hp[0];",
        0x67574: "r1 = swd_battle_damage.hp[0];",
        0x67694: "r1 = swd_battle_damage.hp[0];",
        0x67756: "r1 = swd_battle_damage.hp[r8 >> 2];",
        0x67d6c: "swd_battle_damage.hp[r5] = r2;",
    }
    for edits, fills in (
        (calculations, {"hp": (0x5b164, 0x5c908)}),
        (battle_actions, {"hp": (0x6218e, 0x6235a)}),
        (effects, {"hp": (0x66466, 0x66804, 0x66a92, 0x67142, 0x67348),
                   "mp": (0x66474, 0x66aa2, 0x67352), "tp": (0x66482, 0x66ab2, 0x6735c)}),
    ):
        for field, pcs in fills.items():
            array = f"swd_battle_damage.{field}"
            for pc in pcs:
                edits[pc] = f"r14 = B + {pc + 5:#x}u; memset({array}, (int)r1, sizeof({array}));"

    for callee, sites in (
        (0x5c4c4, ((0x6654e, "0"), (0x66baa, "r8 >> 2"), (0x67036, "r11 >> 2"))),
        (0x8272c, ((0x6658c, "0"), (0x66bbe, "r8 >> 2"), (0x6707e, "r11 >> 2"))),
    ):
        for pc, index in sites:
            effects[pc] = (f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_f_{callee:08x}_body, "
                           f"B + {callee | 1:#x}u, B + {pc + 5:#x}u, &swd_battle_damage.hp[{index}]);")

    for shard, edits in ((9, calculations), (10, battle_actions), (11, effects)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        headers = '#include "swd_decls.h"\n#include "swd_battle_damage.h"\n'
        if shard == 9:
            headers += "\nSwdBattleDamage swd_battle_damage;\n"
        source = source.replace('#include "swd_decls.h"\n', headers, 1)
        write_changed(path, source.encode("utf-8"))

    port_result_routines(lifted, {
        0x5c4c4: ("uint32_t", 28 + 0x14, (0x5c4e4,), {
            0x5c4ce: "r4 = *output;",
            0x5c4d0: "",
            0x5c53e: "*output = r1;",
            0x5c584: "*output = r1;",
        }),
        0x8272c: ("uint32_t", 16, (0x82740, 0x8277c), {
            0x82734: "",
            0x82768: "r1 = *output;",
            0x8277a: "*output = r3;",
        }),
    }, (9, 16), {0x5c4c4: 0, 0x8272c: 1})
    return regions


def port_battle_healing(lifted, module, got):
    regions = retired_damage_regions(module, got, HEALING_BINDINGS)
    positions = {
        **dict.fromkeys((0x59054, 0x5905a, 0x5905e, 0x59080, 0x590c0, 0x5912e, 0x59140, 0x59186,
                         0x591aa, 0x59356, 0x5935a, 0x59364, 0x59368, 0x59434, 0x59664, 0x5a116, 0x5a186), ""),
        0x59060: "r14 = B + 0x59065u; memset(swd_battle_damage.display_y, 0, sizeof(swd_battle_damage.display_y));",
        0x590aa: "swd_battle_damage.display_y[r5 - 1] = r2;",
        0x590e8: "swd_battle_damage.display_y[r5 - 1] = r2;",
        0x5918c: "r6 = swd_battle_display_y(r1);",
        0x591a0: "r6 = swd_battle_display_y(SWD_BATTLE_DAMAGE_CAPACITY);",
        0x591b4: "r0 = swd_battle_display_y(r3);",
        0x5936c: "r12 = swd_battle_display_y(r9);",
        0x59380: "r3 = swd_battle_display_y(r6);",
        0x593a2: "r2 = swd_battle_display_y(r2);",
        0x593b4: "r0 = swd_battle_display_y(r0);",
        0x59430: "r11 = swd_battle_display_y(r9);",
        0x5943a: "r2 = swd_battle_display_y(r3);",
        0x5945c: "r2 = swd_battle_display_y(SWD_BATTLE_DAMAGE_CAPACITY);",
        0x59604: "r6 = swd_battle_display_y(r0);",
        0x59668: "r2 = swd_battle_display_y(r3);",
        0x5967c: "r2 = swd_battle_display_y(SWD_BATTLE_DAMAGE_CAPACITY);",
        0x5a18a: "r14 = B + 0x5a18fu; memset(swd_battle_damage.display_y, 0, sizeof(swd_battle_damage.display_y));",
    }
    party_coordinates = (0x59148, 0x59150, 0x59156, 0x5915c, 0x59162, 0x59168, 0x5916e, 0x59174, 0x5917a, 0x59180)
    positions.update({pc: f"r3 = swd_battle_damage.display_y[{idx}];" for idx, pc in enumerate(party_coordinates, 20)})
    coordinates = ((0x593da, "r6"), (0x593e8, "r0"), (0x593f8, "r2"), (0x59406, "r3"), (0x593f0, "r6"),
                   (0x59400, "r0"), (0x59410, "r2"), (0x59412, "r3"), (0x59414, "r6"), (0x59416, "r0"))
    positions.update({pc: f"{reg} = swd_battle_damage.display_y[{idx}];"
                      for idx, (pc, reg) in enumerate(coordinates, 20)})
    calculations = dict.fromkeys((0x5d66a, 0x5d66c, 0x5e398, 0x5e39a, 0x5e8ca, 0x5e8cc, 0x5eabc, 0x5eabe), "")
    actions = {
        0x612a6: "r6 = 0;",
        0x61c9e: "r6 = 1;",
        0x612aa: "",
        0x61ca2: "",
        0x612de: "if (r6) swd_battle_damage.healed_tp = (uint16_t)r2;\n"
                 "else swd_battle_damage.healed_mp = (uint16_t)r2;",
    }
    effects = dict.fromkeys((0x6656a, 0x6656e, 0x665d4, 0x665de, 0x666a6, 0x666aa, 0x666b2, 0x666b8,
                             0x668aa, 0x668ae, 0x668b4, 0x668b8, 0x66d12, 0x66d16, 0x66d38, 0x66d3c,
                             0x66dc0, 0x66dc4, 0x66e84, 0x66e8e, 0x67074, 0x67078, 0x670c6, 0x670ce,
                             0x67222, 0x67224, 0x67228, 0x6722a, 0x6731a, 0x67334, 0x673e8, 0x673f0,
                             0x674ba, 0x674be, 0x674d0, 0x67506, 0x67512, 0x67570, 0x6757c, 0x675c6,
                             0x675d2, 0x6762a, 0x67632, 0x67696, 0x6769e, 0x676ae, 0x676b0, 0x6773e, 0x67740), "")
    accesses = (
        (calculations, "mp", (0x5c582, 0x5ca52, 0x5cc42, 0x5e400, 0x5ec0a, 0x5ecee),
         (0x5cff4, 0x5d6b0, 0x5d6dc, 0x5d978, 0x5d98e, 0x5e314, 0x5e3ca, 0x5e3de, 0x5e526, 0x5eafa, 0x5ebea, 0x5eccc),
         (0x5e43a, 0x5ecb8)),
        (calculations, "tp", (0x5c53c, 0x5ca56, 0x5cc3c, 0x5e43c, 0x5ebda, 0x5ecbc),
         (0x5cff8, 0x5d6ba, 0x5d9b2, 0x5d9c8, 0x5e31c, 0x5e402, 0x5e41c, 0x5e530, 0x5eb04, 0x5ebbe, 0x5ec9a),
         (0x5d9e2,)),
        (actions, "mp", (0x622bc, 0x629b8, 0x630a0), (0x612b4, 0x612ca), ()),
        (actions, "tp", (0x622c0, 0x629b4, 0x630a4), (0x61cac, 0x61cc6), ()),
        (effects, "mp", (0x6642c, 0x665e8, 0x666c6, 0x667c6, 0x668ca, 0x66954, 0x66a52, 0x66c78,
                         0x66d48, 0x66e8a, 0x670ca, 0x671a4, 0x6723e, 0x67336),
         (0x67188, 0x673ec, 0x6750e, 0x67578, 0x675ce, 0x6762e, 0x6769a, 0x6775a), ()),
        (effects, "tp", (0x66434, 0x665e6, 0x666ca, 0x667d0, 0x668c8, 0x6695c, 0x66a5a, 0x66c84,
                         0x66d4a, 0x66e92, 0x670d2, 0x671ac, 0x67244, 0x6733a),
         (0x6718c, 0x673f2, 0x67514, 0x6757e, 0x675d4, 0x67634, 0x676a0, 0x6775e), ()),
    )
    for edits, sites in ((calculations, (0x5d66e, 0x5e39c, 0x5e8ce, 0x5eac0)),
                         (actions, (0x612ac, 0x618a2, 0x61ca4, 0x624b0, 0x62b6c, 0x6321a))):
        for pc in sites:
            edits[pc] = (f"r14 = B + {pc + 5:#x}u; CALL_WITH_OUTPUT(swd_f_000964bc_body, B + 0x964bdu, "
                         f"B + {pc + 5:#x}u, ((SwdHealingOutputs){{&swd_battle_damage.healed_mp, "
                         "&swd_battle_damage.healed_tp}));")

    slots = {f"{(slot - SWD_GOT_BASE) & 0xffffffff:x}": slot for slot in (0xdfffc, 0xe0004)}
    for shard, edits in ((8, positions), (9, calculations), (10, actions), (11, effects)):
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = path.read_text(encoding="utf-8")
        for access_edits, field, stores, signed_reads, unsigned_reads in accesses:
            if access_edits is not edits:
                continue
            native = f"swd_battle_damage.healed_{field}"
            for pc in stores:
                pattern = rf"^  /\*{pc:x}\*/ ST16\(\(r\d+ \+ 0x0u\), (r\d+)\);$"
                edits[pc] = f"{native} = (uint16_t){re.search(pattern, source, re.M)[1]};"
            for pc in (*signed_reads, *unsigned_reads):
                pattern = rf"^  /\*{pc:x}\*/ (r\d+) = LDS?16\(\(r\d+ \+ 0x0u\)\);$"
                conversion = "(uint32_t)(int32_t)(int16_t)" if pc in signed_reads else ""
                edits[pc] = f"{re.search(pattern, source, re.M)[1]} = {conversion}{native};"

        addresses = re.finditer(r"^  /\*([0-9a-f]+)\*/ r\d+ = \(B \+ 0x12c56[ce]u\) /\* Heal(?:Mp|Tp) \*/;$", source, re.M)
        for match in addresses:
            edits.setdefault(int(match[1], 16), "")
        literals = re.finditer(r"^  /\*([0-9a-f]+)\*/ /\* =([0-9a-f]+) \*/ r\d+ = 0x([0-9a-f]+)u;$", source, re.M)
        for match in literals:
            if match[3] in slots:
                pc, pool, value = (int(part, 16) for part in match.groups())
                if read_word(module.initial, pool, 4) != value:
                    raise ValueError(f"Unexpected healing displacement at {pool:#x}")
                edits.setdefault(pc, "")
                regions.add((pool, 4))

        source = replace_instructions(source, edits)
        if '#include "swd_battle_damage.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_battle_damage.h"\n', 1)
        write_changed(path, source.encode("utf-8"))

    header = lifted / "swd_decls.h"
    header_source = header.read_text(encoding="utf-8").replace('#include "rc_gen.h"\n',
                                                               '#include "rc_gen.h"\n#include "swd_battle_damage.h"\n', 1)
    write_changed(header, header_source.encode("utf-8"))
    port_result_routines(lifted, {
        0x964bc: ("SwdHealingOutputs", 36 + 0x5c, (0x96764, 0x96ad0, 0x96b34), {
            0x964c8: "", 0x964ce: "",
            0x964d6: "*output.mp = (uint16_t)r3;", 0x964dc: "*output.tp = (uint16_t)r3;",
            0x966ac: "*output.mp = (uint16_t)r12;", 0x966b4: "*output.tp = (uint16_t)r12;",
            0x96734: "*output.mp = (uint16_t)r3;", 0x9673c: "*output.tp = (uint16_t)r3;",
            0x96aac: "*output.mp = (uint16_t)r11;", 0x96ab0: "*output.tp = (uint16_t)r12;",
            0x96d16: "*output.mp = (uint16_t)r12;", 0x96d3e: "*output.tp = (uint16_t)r11;",
        }),
    }, (19,), aggregate_outputs={
        0x964bc: "(SwdHealingOutputs){(uint16_t*)(s->memory + s->r[2]), (uint16_t*)(s->memory + s->r[3])}",
    })
    return regions


def port_battle_display_order(lifted, module, got):
    regions = retired_damage_regions(module, got, DISPLAY_ORDER_BINDINGS)
    order = "swd_battle_damage.display_order"
    used = "swd_battle_damage.display_order_used"
    monsters = "swd_battle_damage.monster_order"
    display = {
        **dict.fromkeys((0x59064, 0x5906a, 0x59134, 0x5913a, 0x59144, 0x59146, 0x5914c,
                         0x5928c, 0x592a0, 0x592a4, 0x592a8, 0x592aa, 0x592ac, 0x592b0, 0x592b4,
                         0x592b8, 0x592bc, 0x592ce, 0x592d0, 0x5935e, 0x59362, 0x59366, 0x59370,
                         0x59372, 0x59374, 0x5937e, 0x593aa, 0x593c8, 0x593ea, 0x59598, 0x595b0,
                         0x595b6, 0x595bc, 0x595c0, 0x595c2, 0x595c8, 0x595ce, 0x595d4, 0x595d8,
                         0x595dc, 0x59642, 0x596a6, 0x596a8, 0x596f2, 0x596f6, 0x596f8, 0x59702,
                         0x59708, 0x5970a, 0x5a18e, 0x5a198, 0x5a19e, 0x5a1a6, 0x5a1ac, 0x5a1b2,
                         0x5a1b6, 0x5a1b8, 0x5a1ba, 0x5a1be, 0x5a1c2, 0x5a1c6, 0x5a1ca), ""),
        0x5906e: f"r14 = B + 0x59073u; memset({order}, 0, sizeof({order}));",
        0x5928e: f"{used}[r1] = (uint8_t)r10;",
        0x59292: f"{order}[r8] = r1;",
        0x592c0: f"memset({used}, 0, SWD_BATTLE_DAMAGE_CAPACITY);",
        0x5939e: f"r2 = {order}[0];",
        0x593b0: f"r0 = {order}[r4];",
        0x593ce: f"{order}[r4] = r6;",
        0x593d2: f"{used}[r6] = (uint8_t)r0;",
        0x595a0: f"{used}[r3] = (uint8_t)r0;",
        0x595a2: f"{order}[r1] = r3;",
        0x595ba: "r3 = UINT32_MAX;",
        0x595c4: "r1 = SWD_BATTLE_DAMAGE_CAPACITY - 1;",
        0x595e0: f"memset({used}, 0, SWD_BATTLE_DAMAGE_CAPACITY);",
        0x595e8: f"r2 = {order}[++r3];",
        0x5964a: f"{used}[r6] = (uint8_t)r2;",
        0x5964c: f"{used}[r9] = (uint8_t)r2;",
        0x59650: f"{order}[r1] = r6;",
        0x59658: f"{order}[r3] = r9;",
        0x596aa: f"r14 = B + 0x596afu; memmove({order} + (r0 >> 2), {order} + (r1 >> 2), r2);",
        0x596fa: "r3 = UINT32_MAX;",
        0x596fc: "r4 = SWD_BATTLE_DAMAGE_CAPACITY - 1;",
        0x596fe: f"r2 = {order}[++r3];",
        0x5970c: f"{monsters}[r0] = r2;",
        0x5a19a: f"r14 = B + 0x5a19fu; memset({order}, 0, sizeof({order}));",
        0x5a1ce: f"memset({used}, 0, SWD_BATTLE_DAMAGE_CAPACITY);",
    }
    for pc, reg, index in ((0x59192, "r2", "r1"), (0x591b0, "r0", "r3"), (0x59452, "r6", "r3"),
                           (0x59600, "r6", "r0"), (0x5966e, "r6", "r3")):
        display[pc] = f"{reg} = {used}[{index}];"
    for reg, sites in (
        ("r3", (0x591cc, 0x591e0, 0x591f4, 0x59208, 0x5921c, 0x59230, 0x59244, 0x59258, 0x5926c, 0x59280)),
        ("r0", (0x59484, 0x594a0, 0x594bc, 0x594d8, 0x594f4, 0x59510, 0x5952c, 0x59548, 0x59564, 0x59580)),
    ):
        for index, pc in enumerate(sites, 20):
            display[pc] = f"{reg} = {used}[{index}];"

    monster_selection = dict.fromkeys((0x6c8a4, 0x6c8b6, 0x6c990, 0x6c9a2, 0x6d12c, 0x6d15c, 0x6d302,
                                       0x6d328, 0x6f098, 0x6f0a0, 0x6fab2, 0x6faba, 0x70572, 0x70580,
                                       0x705e0, 0x705f2, 0x70638, 0x70642), "")
    for pc, output, index in ((0x6c8be, "r0", "r0"), (0x6c8e0, "r2", "r2"), (0x6c9aa, "r0", "r0"),
                              (0x6c9cc, "r2", "r2"), (0x6d168, "r0", "r0"), (0x6d18e, "r1", "r14"),
                              (0x6d338, "r0", "r0"), (0x6d35e, "r1", "r14"), (0x6f0a4, "r3", "r14"),
                              (0x6fabc, "r0", "r12"), (0x7058e, "r0", "r0"), (0x70604, "r0", "r0"),
                              (0x7064a, "r2", "r1")):
        monster_selection[pc] = f"{output} = {monsters}[{index}];"
    edits_by_shard = {
        8: display,
        9: {**dict.fromkeys((0x5fbbe, 0x5fbc2, 0x5fbce, 0x5fbd4), ""), 0x5fbda: f"r2 = {order}[r7];"},
        10: {0x6060a: "", 0x6061a: "r4 = 0;", 0x60656: f"r0 = {order}[r4++];",
             **{pc: f"r0 = {order}[r4 - 1];" for pc in (0x60632, 0x6063c, 0x6066c, 0x6067c, 0x60770)},
             **{pc: f"r3 = {order}[r4 - 1];" for pc in (0x60792, 0x607ae)}},
        11: {**dict.fromkeys((0x68fc4, 0x68fc8, 0x68fca, 0x68fcc), ""), 0x68fdc: f"r0 = {order}[r4];"},
        12: monster_selection,
        13: {0x73294: "", 0x7329c: "", 0x7329e: f"r0 = {monsters}[r1];"},
    }
    for shard, edits in edits_by_shard.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))
    return regions | {(0x59724, 4), (0x59728, 4), (0x69010, 4)}


def port_current_opponent(lifted, module, got):
    regions = retired_damage_regions(module, got, {
        CURRENT_OPPONENT_SLOT: ("pMs", CURRENT_OPPONENT_BINDING, 4,
                                (0x5ff60, 0x61aa0, 0x63fe8, 0x6467c, 0x65474, 0x68f94)),
    })
    edits_by_shard = {
        9: {
            0x5f946: "", 0x5f950: "",
            0x5f968: "swd_current_opponent = (SwdOpponentData*)swd_game_pointer(m, r0);",
            0x5f99e: "r6 = swd_game_offset(swd_current_opponent);",
        },
        10: {
            **dict.fromkeys((0x61974, 0x61976, 0x638de, 0x638e6, 0x64102, 0x6410a, 0x65324, 0x6532e), ""),
            **{pc: "swd_current_opponent = (SwdOpponentData*)swd_game_pointer(m, r0);"
               for pc in (0x6197a, 0x638ec, 0x6410c, 0x65336)},
        },
        11: {
            **dict.fromkeys((0x68d24, 0x68d26, 0x68d28, 0x68edc), ""),
            **{pc: "swd_current_opponent = (SwdOpponentData*)swd_game_pointer(m, r0);"
               for pc in (0x68d2c, 0x68ee6)},
        },
    }
    for shard, edits in edits_by_shard.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))
    return regions


def port_battle_script_outputs(lifted):
    routines = {
        0x7a358: ("SwdBattleScriptOutputs", 28 + 8 + 0x44, (0x7a444,), {
            0x7a362: "", 0x7a370: "",
            0x7a368: "r5 = LD32(sp + 0x68u + sizeof(output));",
            0x7a372: "r7 = LD32(sp + 0x6cu + sizeof(output));",
            0x7a378: "r6 = LD32(sp + 0x70u + sizeof(output));",
            0x7a436: "rc_st32(output.first, s->ext[14]);",
            0x7a43a: "rc_st32(output.second, s->ext[15]);",
        }),
        0x8fbfc: ("SwdBattleScriptOutputs", 0, (), {
            0x8fc0e: "rc_st32(output.first, r4);",
            0x8fc18: "rc_st32(output.first, r3);",
            0x8fc20: "rc_st32(output.second, r3);",
            0x8fc2c: "rc_st32(output.second, r3);",
            0x8fc34: "rc_st32(output.first, r3);",
        }),
    }
    port_result_routines(lifted, routines, (14, 18), aggregate_outputs={
        entry: "(SwdBattleScriptOutputs){s->memory + s->r[1], s->memory + s->r[2]}" for entry in routines
    })


def port_monster_ai_commands(lifted, module, got):
    commands = MONSTER_AI_BINDING
    regions = retired_damage_regions(module, got, {
        MONSTER_AI_SLOT: ("MsAI", commands, 0x28, (0x59e50, 0x627b8, 0x68880, 0x7bfa8, 0x7e5d8)),
    })
    # These spill slots also carry unrelated values on other branches.
    # Remove only the saves and reloads on the monster-command paths.
    removed = {
        8: (0x5987e, 0x5988c, 0x5988e, 0x59890, 0x59896, 0x59898,
            0x5989c, 0x598a0, 0x598a4, 0x598a8, 0x598ac, 0x598b0, 0x598b4),
        10: (0x62604, 0x62614),
        11: (0x68056, 0x68062, 0x68064, 0x6840a, 0x68432, 0x6863e, 0x6866a, 0x6867a),
        14: (0x7b460, 0x7b46a, 0x7b46c, 0x7b4b0, 0x7b4e8, 0x7daf2, 0x7db02, 0x7db04,
             0x7db38, 0x7db4a, 0x7dbd2, 0x7dbdc, 0x7dbde, 0x7dc20, 0x7dc2c, 0x7df0a,
             0x7df18, 0x7e084, 0x7e238, 0x7e370, 0x7e418, 0x7e420),
    }
    reads = {
        10: ((0x62656, "r2", "r3"),),
        11: ((0x68066, "r2", "r11"), (0x68640, "r1", "r11"),
             (0x6866c, "r2", "r11"), (0x6867c, "r2", "r11")),
        14: ((0x7b4ec, "r2", "r3"), (0x7dc42, "r1", "r3"),
             (0x7df32, "r14", "r2"), (0x7e08a, "r2", "r3")),
    }
    writes = {
        10: ((0x62616, "r10", "r0"), (0x62638, "r3", "r1"),
             (0x62664, "r3", "r2"), (0x63404, "r10", "r12")),
        11: ((0x68434, "r5", "r3"),),
        14: ((0x7b46e, "r2", "r1"), (0x7b4b2, "r3", "r0"), (0x7b4f8, "r3", "r2"),
             (0x7db06, "r2", "r1"), (0x7db4c, "r3", "r1"), (0x7db60, "r3", "r2"),
             (0x7dbe0, "r3", "r1"), (0x7dc2e, "r0", "r5"), (0x7dc4e, "r3", "r1"),
             (0x7df22, "r2", "r5"), (0x7df2a, "r2", "r14"), (0x7df3e, "r2", "r14"),
             (0x7e092, "r3", "r2"), (0x7e244, "r2", "r0"), (0x7e378, "r1", "r2"),
             (0x7e422, "r1", "r0")),
    }
    for shard, addresses in removed.items():
        edits = dict.fromkeys(addresses, "")
        edits.update({pc: f"{out} = {commands}[{index}];" for pc, out, index in reads.get(shard, ())})
        edits.update({pc: f"{commands}[{index}] = (uint16_t){value};"
                      for pc, index, value in writes.get(shard, ())})
        if shard == 8:
            edits[0x59894] = f"memset({commands}, 0, sizeof({commands}));"
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = replace_instructions(path.read_text(encoding="utf-8"), edits)
        write_changed(path, source.encode("utf-8"))

    path = lifted / "swd_funcs_009.c"
    marker = "SwdBattleDamage swd_battle_damage;\n"
    source = path.read_text(encoding="utf-8").replace(
        marker, marker + f"uint16_t {commands}[SWD_BATTLE_MONSTER_CAPACITY];\n", 1)
    write_changed(path, source.encode("utf-8"))
    return regions
