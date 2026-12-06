"""Restore native storage for battle spell, shadow and explosion animations."""

from port_events import replace_instructions
from port_menu_animations import DIRECT_ADDRESS
from port_menu_arrays import menu_array_regions
from source_inputs import SWD_GOT_BASE, write_changed


BATTLE_ANIMATION_BINDINGS = {
    0xdfb94: ("magic_act", "swd_battle_animations->primary", 0x11d0,
              tuple((pc, SWD_GOT_BASE) for pc in (0x580b4, 0x59e64, 0x5ae74, 0x5d134, 0x5e070,
                                                  0x5ed80, 0x66e2c, 0x6781c))),
    0xdfba4: ("magic_act1", "swd_battle_animations->secondary", 0x11d0,
              tuple((pc, SWD_GOT_BASE) for pc in (0x580cc, 0x5aec8, 0x5e0d0, 0x5eddc))),
    0xdfbb0: ("ShadowAct", "swd_battle_animations->shadows", 0x11d0,
              ((0x581ac, SWD_GOT_BASE), (0x59e68, SWD_GOT_BASE))),
    0xe0074: ("bombact", "swd_battle_animations->explosions", 0xbe0, ((0x5e0d4, SWD_GOT_BASE),)),
}


def actor(register):
    return f"((SwdActData*)swd_game_pointer(m, {register}))"


def fill_animation(pc, member):
    return (f"r14 = B + {pc + 5:#x}u; r0 = swd_game_offset(swd_memory_fill("
            f"swd_battle_animations->{member}, (int)r1, r2));")


BATTLE_ANIMATION_EDITS = {
    8: {
        0x57f56: "swd_battle_animations->primary[r5].file_id = r1;",
        0x58120: "swd_battle_animations->shadows[r5].file_id = r6;",
        0x58124: "swd_battle_animations->shadows[r5].action_id = r10;",
        0x598e8: "r2 = sizeof(swd_battle_animations->primary);",
        0x59902: fill_animation(0x59902, "primary"),
        0x5990c: "r2 = sizeof(swd_battle_animations->shadows);",
        0x59912: fill_animation(0x59912, "shadows"),
    },
    9: {
        0x5ac4e: f"r0 = {actor('r8')}->frame_id;",
        0x5ac52: f"r1 = {actor('r8')}->finished;",
        0x5ac68: f"r6 = {actor('r8')}->finished;",
        0x5ad16: f"r3 = {actor('r8')}->draw_flags;",
        0x5ad2a: f"{actor('r8')}->draw_flags = r5;",
        0x5ad3a: f"r3 = (uint32_t){actor('r8')}->offset_x;",
        0x5ad4a: f"{actor('r8')}->offset_x = (int32_t)r3;",
        0x5ae2e: fill_animation(0x5ae2e, "secondary"),
        0x5ae58: f"r5 = {actor('r8')}->draw_flags;",
        0x5c940: "swd_battle_animations->primary[0].action_id = r2;",
        0x5c944: "swd_battle_animations->primary[0].file_id = r3;",
        0x5c9d6: fill_animation(0x5c9d6, "primary"),
        0x5de38: f"{actor('r2')}->file_id = r0;",
        0x5de3a: f"{actor('r2')}->action_id = r6;",
    },
    11: {pc: fill_animation(pc, "primary")
         for pc in (0x66458, 0x665f4, 0x666ce, 0x667fa, 0x668d0, 0x66960, 0x66a82,
                    0x66d50, 0x67138, 0x671b4, 0x6724c, 0x6733e)},
}


def port_battle_animations(lifted, module, got):
    regions = menu_array_regions(module, got, BATTLE_ANIMATION_BINDINGS)
    names = {got[slot].target: (symbol, binding) for slot, (symbol, binding, _, _) in BATTLE_ANIMATION_BINDINGS.items()}
    seen = set()

    def named_animation(match):
        target = int(match[1], 16)
        if target not in names:
            return match[0]
        symbol, binding = names[target]
        if symbol != match[2]:
            raise ValueError(f"Unexpected battle animation at {target:#x}")
        seen.add(target)
        return f"swd_game_offset({binding})"

    for shard, edits in BATTLE_ANIMATION_EDITS.items():
        path = lifted / f"swd_funcs_{shard:03}.c"
        source = DIRECT_ADDRESS.sub(named_animation, path.read_text(encoding="utf-8"))
        source = replace_instructions(source, edits)
        write_changed(path, source.encode("utf-8"))
    if seen != names.keys():
        raise ValueError("Battle animation references changed")
    return regions
