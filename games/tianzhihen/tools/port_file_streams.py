"""Carry native streams through the pinned standalone file call sites."""

import re

from port_events import replace_instructions
from port_runtime import DIRECT_CALL


FILE_OPEN = 0xd0b70
FILE_CLOSE = 0xd0ff4
FILE_OPERATIONS = {
    0xd0d00: "swd_store_transfer_count(swd_read_file({stream}, swd_game_pointer(m, r1), r2), "
             "swd_game_pointer(m, r3))",
    0xd0ddc: "swd_store_transfer_count(swd_write_file({stream}, swd_game_pointer(m, r1), r2), "
             "swd_game_pointer(m, r3))",
    0xd0ed4: "SDL_RWtell({stream})",
    0xd0f54: "swd_seek_file({stream}, (int32_t)r1, (int32_t)r3)",
    0xd10d0: "swd_file_size({stream})",
}
OPEN_ACT, OPEN_TSW = 0x50bb4, 0x51fc4
RETIRED_STREAM_ENTRIES = (FILE_OPEN, FILE_CLOSE, *FILE_OPERATIONS, OPEN_ACT, OPEN_TSW,
                          0x520d8, 0x5241c)
RETIRED_STREAM_GLOBALS = ("all_act", "all_tsw", "hFile", "hFile1", "hFile2")
RETIRED_STREAM_SLOTS = (0xdf8c8, 0xdf920, 0xe0240, 0xe0300, 0xe0304)

# The appended pointer lives between the saved registers and the caller's
# original arguments. The original local-frame offsets stay unchanged.
# Entries are prologue PC, register save size, local frame size, pop count.
OWNED_FRAMES = {
    0x305ec: (0x305ec, 36, 0x92c, 2),
    0x50bf0: (0x50bf0, 28, 0x24, 1),
    0x50d84: (0x50d84, 32, 0x60, 1),
    0x512f8: (0x512f8, 20, 0x0c, 1),
    0x521a0: (0x521a0, 32, 0x78, 1),
    0x523ec: (0x523ec, 24, 0x00, 2),
    0x52570: (0x52570, 28, 0x1c, 2),
    0x525d4: (0x525d4, 24, 0x18, 2),
    0x6ac14: (0x6ac14, 16, 0x18, 1),
    0x6ac68: (0x6ac68, 16, 0x18, 2),
    0x6acc8: (0x6acc8, 20, 0x1c, 2),
    0x6ad1c: (0x6ad1c, 36, 0x24, 2),
}
BORROWED_FRAMES = {
    0x510ec: (0x510ec, 36, 0x54, 1),
    0x51280: (0x51280, 28, 0x1c, 1),
    0x51fe4: (0x51fe4, 24, 0x08, 2),
    0x52084: (0x52084, 20, 0x0c, 1),
    0x5224c: (0x5224c, 28, 0x14, 3),
    0x52310: (0x52310, 28, 0x74, 1),
    0x52434: (0x52434, 36, 0x54, 3),
    0x526bc: (0x526bc, 28, 0x14, 3),
    0x52788: (0x52788, 28, 0x74, 1),
}
FRAMES = {**OWNED_FRAMES, **BORROWED_FRAMES}

# These instructions load an additional argument from above the saved frame.
STACK_ARGUMENTS = {
    0x510ec: (0x51160, 0x78),
    0x51280: (0x512a2, 0x38),
    0x6ad1c: (0x6ad40, 0x48),
}

FIGHT = "swd_fight_dialogue_stream"
MONSTER = "swd_monster_data_stream"
LEVEL = "swd_level_data_stream"
SHARED_STREAMS = {
    0x505d8: "swd_resource_stream(swd_tsw_streams, r10)",
    0x7a1f8: FIGHT, 0x7a2e8: FIGHT, 0x7a620: FIGHT,
    0x87f74: MONSTER, 0x880f4: MONSTER, 0x883c8: MONSTER,
    0x887f0: LEVEL, 0x88984: LEVEL,
}
ARRAY_ARGUMENTS = {
    0x5073e: "swd_resource_stream(swd_tsw_streams, r7)",
    0x507f0: "swd_resource_stream(swd_tsw_streams, r6)",
    0x5137e: "swd_resource_stream(swd_act_streams, r1)",
    0x5146e: "swd_resource_stream(swd_act_streams, r1)",
}
ARRAY_OPENS = {
    **{pc: f"swd_tsw_streams[{i}]" for i, pc in enumerate(
        (0x5060e, 0x50626, 0x50638, 0x5064a, 0x5065c, 0x5066e))},
    **{pc: f"swd_act_streams[{i}]" for sites in (
        (0x513a8, 0x513bc, 0x513cc, 0x513dc, 0x513ec, 0x513fc),
        (0x5157e, 0x51596, 0x515a8, 0x515ba, 0x515cc, 0x515de))
       for i, pc in enumerate(sites)},
}

# The old pointers are either dead after their operation has been rewritten
# or were saved into a legacy array or global. The branches keep their tests
# with a native null check in place of the original pointer word.
STREAM_CHANGES = {
    0x505d8: {
        **dict.fromkeys((0x50612, 0x50614, 0x50618, 0x5061c, 0x5061e, 0x5062a, 0x50630,
                         0x5063c, 0x50642, 0x5064e, 0x50654, 0x50660, 0x50666, 0x50672,
                         0x50676, 0x5068a, 0x50690, 0x50698, 0x506a0), ""),
        0x506c0: "r10 += 1u;",
    },
    0x50718: dict.fromkeys((0x5072e, 0x50738), ""),
    0x5075c: dict.fromkeys((0x507e0, 0x507ec), ""),
    0x50b4c: {
        **dict.fromkeys((0x50b50, 0x50b52, 0x50b56, 0x50b58, 0x50b5a, 0x50b5c,
                         0x50b5e, 0x50b62, 0x50b66, 0x50b68, 0x50b6c), ""),
        0x50b54: "swd_close_resource_streams(swd_tsw_streams); r3 = 0;",
    },
    0x5133c: dict.fromkeys((0x51356, 0x51358, 0x51372, 0x513ac, 0x513b0, 0x513b4,
                           0x513c4, 0x513d4, 0x513e4, 0x513f4, 0x51406), ""),
    0x51438: dict.fromkeys((0x5144c, 0x51458, 0x51466), ""),
    0x5152c: dict.fromkeys((0x51582, 0x51586, 0x5158c, 0x5159e, 0x515b0, 0x515c2,
                           0x515d4, 0x515e6), ""),
    0x51f2c: {
        **dict.fromkeys((0x51f3c, 0x51f3e, 0x51f40, 0x51f42, 0x51f44, 0x51f46, 0x51f4a,
                         0x51f4e, 0x51f50), ""),
        0x51f3a: "swd_close_resource_streams(swd_act_streams); r5 = 0;",
    },
    0x7a1f8: dict.fromkeys((0x7a242, 0x7a244, 0x7a252, 0x7a254, 0x7a26c, 0x7a278,
                           0x7a282, 0x7a2b4), ""),
    0x7a2e8: dict.fromkeys((0x7a31c, 0x7a326, 0x7a32e), ""),
    0x7a620: {
        0x7a626: "",
        0x7a628: "r0 = swd_fight_dialogue_stream != NULL;",
        0x7a632: "",
    },
    0x87f74: {
        **dict.fromkeys((0x87f8e, 0x87fa6, 0x87fb4, 0x87fc0, 0x87fca, 0x87fec, 0x880a8, 0x880aa), ""),
        0x87f90: "r0 = swd_monster_data_stream != NULL;",
    },
    0x880f4: {
        **dict.fromkeys((0x8810e, 0x88128, 0x88132, 0x88148, 0x88152, 0x88178, 0x88210, 0x88212), ""),
        0x88110: "r0 = swd_monster_data_stream != NULL;",
    },
    0x883c8: {
        **dict.fromkeys((0x88400, 0x8842c, 0x8843a, 0x88446, 0x88450, 0x88472, 0x887ca, 0x887cc), ""),
        0x88402: "r0 = swd_monster_data_stream != NULL;",
    },
    0x887f0: dict.fromkeys((0x888f4, 0x888f8, 0x8891e, 0x8892e, 0x88938, 0x88942), ""),
    0x88984: dict.fromkeys((0x88b70, 0x88b74, 0x88ba0, 0x88bac, 0x88bb2, 0x88bbe), ""),
    0x88c00: {
        0x88c06: "",
        0x88c08: "r0 = swd_monster_data_stream != NULL;",
        0x88c12: "",
        0x88c18: "",
        0x88c1a: "r0 = swd_level_data_stream != NULL;",
        0x88c24: "",
    },
}

STREAM_CALL = re.compile(r"^  /\*([0-9a-f]+)\*/ (" + DIRECT_CALL.pattern + r")$", re.M)


def extend_frame(source, function):
    entry, saved, locals_size, exits = FRAMES[function]
    start = rf"(^  /\*{entry:x}\*/[^\n]+)"
    prologue = re.search(start, source, re.M)[0]
    decrement = f"r13 - {saved}u"
    if prologue.count(decrement) != 2:
        raise ValueError(f"Unexpected stream frame prologue at {entry:#x}")
    updated = prologue.replace(decrement, decrement + " - SWD_STREAM_SLOT_SIZE")
    owned = function in OWNED_FRAMES
    if owned:
        updated += f"\n  swd_store_stream(m + r13 + {saved}u, NULL);"
    source = source.replace(prologue, updated, 1)

    def extend_pop(match):
        release = f"swd_close_stream_slot(m + r13 + {saved}u); " if owned else ""
        return "{ " + release + match[1] + " + SWD_STREAM_SLOT_SIZE"

    pop = rf"\{{ (uint32_t a_ = r13; uint32_t w_ = \(r13 \+ {saved}u)"
    source, count = re.subn(pop, extend_pop, source)
    if count != exits:
        raise ValueError(f"Unexpected stream frame epilogues at {entry:#x}: {count}")
    if function in STACK_ARGUMENTS:
        pc, offset = STACK_ARGUMENTS[function]
        instruction = re.search(rf"^  /\*{pc:x}\*/ ([^\n]+)", source, re.M)[1]
        source = replace_instructions(source, {
            pc: instruction.replace(f"r13 + {offset:#x}u", f"r13 + {offset:#x}u + SWD_STREAM_SLOT_SIZE"),
        })
    slot = f"(m + r13 + {saved + locals_size:#x}u)"
    return source, slot


def port_standalone_streams(source, function, resumes):
    slot = None
    if function in FRAMES:
        source, slot = extend_frame(source, function)
    shared = SHARED_STREAMS.get(function)
    stream = f"swd_load_stream{slot}" if slot else shared

    def port_call(match):
        pc = int(match[1], 16)
        target = int(match[4], 16)
        if function == 0x88c00:
            operand = MONSTER if pc == 0x88c0c else LEVEL
        else:
            operand = ARRAY_ARGUMENTS.get(pc, stream)
        unmodified = match[2]
        if target in BORROWED_FRAMES:
            if not operand:
                raise ValueError(f"No native file argument at {pc:#x}")
            command = ("{ SDL_RWops* input = " + operand + "; "
                       "swd_store_stream(m + r13 - SWD_STREAM_SLOT_SIZE, input); "
                       "r0 = input != NULL; " + unmodified + " }")
        elif target in (FILE_OPEN, OPEN_ACT, OPEN_TSW):
            opener = {FILE_OPEN: "swd_open_file(r0, r1, LD32(r13))",
                      OPEN_ACT: "swd_open_act_stream(r0)",
                      OPEN_TSW: "swd_open_asset_stream(r0)"}[target]
            if assigned := ARRAY_OPENS.get(pc, shared):
                command = f"{{ {assigned} = {opener}; r0 = {assigned} != NULL; }}"
            elif slot:
                command = f"{{ swd_store_stream{slot[:-1]}, {opener}); r0 = {stream} != NULL; }}"
            else:
                raise ValueError(f"No native stream storage at {pc:#x}")
        elif target == FILE_CLOSE:
            if pc in (0x50b5e, 0x51f46):
                command = ""
            elif slot:
                command = f"r0 = (uint32_t)swd_close_stream_slot{slot};"
            elif operand:
                command = f"{{ r0 = (uint32_t)swd_close_file({operand}); {operand} = NULL; }}"
            else:
                raise ValueError(f"No native stream to close at {pc:#x}")
        elif target in FILE_OPERATIONS:
            if not operand:
                raise ValueError(f"No native stream at {pc:#x}")
            command = f"r0 = (uint32_t){FILE_OPERATIONS[target].format(stream=operand)};"
        else:
            return match[0]
        if target not in BORROWED_FRAMES:
            resume = int(re.search(r"B \+ 0x([0-9a-f]+)u;", match[3])[1], 16)
            resumes[function].add(resume)
            if command:
                command = match[3] + command
        return f"  /*{pc:x}*/ {command}"

    source = STREAM_CALL.sub(port_call, source)
    if changes := STREAM_CHANGES.get(function):
        source = replace_instructions(source, changes)
    for resume in resumes.get(function, ()):
        block = resume & ~1
        source = source.replace(f"    case 0x{block:x}u: goto L_{block:x};\n", "")
    return source
