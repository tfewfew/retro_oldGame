"""Keep the interpreter's opcode diagnostics in native script state."""

from port_events import replace_instructions
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


SCRIPT_TRACE_BINDINGS = {
    0xe0a70: ("lastOpCode", "swd_script_trace.last_opcode", 0xbd3d0),
    0xe0a74: ("lastTalkOp", "swd_script_trace.last_dialogue_opcode", 0xbd3e0),
}

SCRIPT_BLOCKED_BINDINGS = {
    0xe037c: ("gTextTransferDisable", "swd_script_blocked_messages[SWD_SCRIPT_TRANSFER_BLOCKED]",
              (0x9a2f0, 0x9b9f8, 0xad134, 0xaff04, 0xc214c, 0xccf88)),
    0xe0380: ("gTextEscapeDisable", "swd_script_blocked_messages[SWD_SCRIPT_ESCAPE_BLOCKED]",
              (0x9a2f4, 0x9b9fc, 0xad138, 0xaff08, 0xbeefc, 0xccf84)),
}


def port_script_trace(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pool) in SCRIPT_TRACE_BINDINGS.items():
        record = got[slot]
        aliases = {address for address in module.initial
                   if read_word(module.initial, address, 4) == module.base + record.target}
        if (record.symbol != symbol or record.size != 4 or aliases != {slot}
                or read_word(module.initial, record.target, 4)
                or read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff):
            raise ValueError(f"Unexpected script trace storage for {symbol}")
        regions.update(((slot, 4), (record.target, 4), (pool, 4)))
    edits = {
        **dict.fromkeys((0xbd0c4, 0xbd0e0, 0xbd0e2, 0xbd0ea, 0xbd0f0, 0xbd0fc, 0xbd102,
                         0xbec7a, 0xbec92, 0xbf868), ""),
        0xbd10a: "swd_script_trace.last_opcode = r4;",
        0xbec7e: "swd_script_trace.last_dialogue_opcode = r4;",
        0xbf86a: "r3 = swd_script_trace.last_dialogue_opcode;",
    }
    path = lifted / "swd_funcs_027.c"
    source = path.read_text(encoding="utf-8")
    include = '#include "swd_game_state.h"\n'
    if include not in source:
        source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
    write_changed(path, replace_instructions(source, edits).encode("utf-8"))
    return regions


def port_script_blocked_messages(lifted, module, got):
    regions = set()
    for slot, (symbol, _, pools) in SCRIPT_BLOCKED_BINDINGS.items():
        record = got[slot]
        aliases = {address for address in module.initial
                   if read_word(module.initial, address, 4) == module.base + record.target}
        if record.symbol != symbol or record.size != 4 or aliases != {slot} or read_word(module.initial, record.target, 4):
            raise ValueError(f"Unexpected blocked message storage for {symbol}")
        for pool in pools:
            if read_word(module.initial, pool, 4) != (slot - SWD_GOT_BASE) & 0xffffffff:
                raise ValueError(f"Unexpected blocked message address at {pool:#x}")
            regions.add((pool, 4))
        regions.update(((slot, 4), (record.target, 4)))

    transfer = "swd_script_blocked_messages[SWD_SCRIPT_TRANSFER_BLOCKED]"
    escape = "swd_script_blocked_messages[SWD_SCRIPT_ESCAPE_BLOCKED]"
    selected = "swd_script_blocked_messages[r9]"
    edits = {
        "swd_funcs_020.c": {
            **dict.fromkeys((0x999b8, 0x999bc, 0x999be, 0x999c0, 0x999c6, 0x999ca, 0x999cc,
                             0x999ce, 0x999d4, 0x999d8, 0x9a1f6, 0x9a202, 0x9b830, 0x9b832,
                             0x9b86c, 0x9b86e), ""),
            0x999c2: f"r14 = B + 0x999c7u; swd_heap_release({transfer}); r0 = 0;",
            0x999d0: f"r14 = B + 0x999d5u; swd_heap_release({escape}); r0 = 0;",
            0x999dc: f"{transfer} = NULL;",
            0x999de: f"{escape} = NULL;",
            0x9a1fa: f"{transfer} = NULL;",
            0x9a20a: f"{escape} = NULL;",
            0x9a23c: f"{escape} = (char*)swd_game_pointer(m, r0);",
            0x9a27a: f"{transfer} = (char*)swd_game_pointer(m, r0);",
            0x9b836: f"r3 = swd_game_offset({transfer});",
            0x9b872: f"r3 = swd_game_offset({escape});",
        },
        "swd_funcs_024.c": {
            **dict.fromkeys((0xacc50, 0xacc56, 0xacc60, 0xacc64, 0xafa70, 0xafa76, 0xafa7e, 0xafa82), ""),
            0xacc5a: f"r9 = swd_game_offset({transfer});",
            0xacc68: f"r9 = swd_game_offset({escape});",
            0xafa78: f"r10 = swd_game_offset({transfer});",
            0xafa84: f"r10 = swd_game_offset({escape});",
        },
        "swd_funcs_027.c": {
            **dict.fromkeys((0xbeb34, 0xbeb3c, 0xbeb60, 0xc16c0, 0xc16ca), ""),
            0xbeb40: f"r0 = {selected} != NULL;",
            0xbeb4a: f"r14 = B + 0xbeb4fu; swd_heap_release({selected}); r0 = 0;",
            0xbeb4e: "{ uint32_t r_ = SWD_SCRIPT_BLOCK_MESSAGE_SIZE; NZ(r_); r0 = r_; }",
            0xbeb50: f"r14 = B + 0xbeb55u; {selected} = swd_allocate_zeroed_buffer((int32_t)r0); "
                     f"r0 = swd_game_offset({selected});",
            0xbeb58: "",
            0xbeb66: f"r14 = B + 0xbeb6bu; r0 = swd_game_offset("
                     f"swd_text_copy({selected}, (const char*)swd_game_pointer(m, r1)));",
            0xc2250: f"r14 = B + 0xc2255u; swd_heap_release({selected}); r0 = 0;",
            0xc2254: f"{selected} = NULL;",
        },
        "swd_funcs_029.c": {
            **dict.fromkeys((0xcc884, 0xcc898, 0xcc8a4, 0xcc8ae), ""),
            0xcc8ac: f"{transfer} = NULL;",
            0xcc8b2: f"{escape} = NULL;",
        },
    }
    for file, changes in edits.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8")
        for header in ("swd_game_state.h", "swd_runtime.h"):
            include = f'#include "{header}"\n'
            if include not in source:
                source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))
    return regions
