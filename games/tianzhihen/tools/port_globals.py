"""Use native storage for the recovered game state shared with the runner."""

from collections import Counter, defaultdict
import re

from layout_ir import COMMENT, OPERATION, memory_operation, split_arguments


# Each original GOT slot points to the corresponding object in the data image.
# The access counts pin the original release, including the extra sites below.
GLOBALS = {
    0xdf4c8: ("FONT_USE_GB", 0x194a04, ("use_gb_font",), 6, 6),
    0xdf800: ("MainActor", 0x1093ac, ("main_actor",), 45, 76),
    0xdf89c: ("UImode", 0x1080ac, ("ui_mode",), 36, 56),
    0xdf95c: ("inAppBackroung", 0x129b80, ("in_background",), 8, 8),
    0xdf960: ("EXT_PAUSE", 0x129b81, ("extension_paused",), 4, 6),
    0xdf984: ("SLmode", 0x191d18, ("save_load_mode",), 18, 23),
    0xdf988: ("__ExtendMode", 0xeb688, ("extension_mode",), 23, 27),
    0xdf98c: ("extFunc", 0xeb67c, ("extension_function",), 17, 17),
    0xdf990: ("exec", 0xeb678, ("extension_running",), 19, 21),
    0xdf9ac: ("_INPUTABLE", 0xeb698, ("input_lock",), 5, 6),
    0xdf9b0: ("gView", 0xece28, ("viewport.left", "viewport.top", "viewport.right",
                                 "viewport.bottom"), 44, 143),
}

# These tables are zero-initialized in the source image; only their GOT words
# hold addresses. The native allocation is indexed with sizeof the record.
ROLE_BUFFERS = {
    0xdfaf0: ("msrole", 0x13812c, "swd_battle_participants->monsters", 175),
    0xdfaf4: ("manrole", 0x1718dc, "swd_battle_participants->party", 200),
}
ROLE_RECORD_TYPES = {"2dfc": "SwdBattleRole", "3218": "SwdBattlePartyMember"}
ROLE_STRIDE = re.compile(r"(\br\d+ = )0x(2dfc|3218)u;")

# At these joins the GOT base was restored from the original frame. The
# signed literal added to that base identifies the slot in the pinned image.
GOT_AT_JOIN = {
    0x99b78: 0xdf800, 0xce4f4: 0xdf800, 0x99cb2: 0xdf89c, 0xc424c: 0xdf9ac,
    0x99950: 0xdf988, 0x99954: 0xdf984,
    0xc4816: 0xdf9b0, 0xc4ec8: 0xdf9b0, 0xcb334: 0xdf9b0, 0xcb3fa: 0xdf9b0,
    0xcb4b2: 0xdf9b0, 0xcb728: 0xdf9b0,
}

# The remaining aliases were followed across calls and register spills.
# Keys include the operand because a single instruction can load two fields.
RESTORED_LOADS = {
    (0x52e82, "ST8", "(r3 + 0x0u)"): (0xdf960, 0),
    (0x53df0, "LD32", "(r6 + 0x0u)"): (0xdf800, 0),
    (0x540bc, "LD32", "(r7 + 0x0u)"): (0xdf800, 0),
    (0x540ec, "LD32", "(r4 + 0x0u)"): (0xdf800, 0),
    (0x54542, "LD32", "(r6 + 0x0u)"): (0xdf800, 0),
    (0x549ba, "LD32", "(r6 + 0x0u)"): (0xdf800, 0),
    (0x99952, "ST32", "(r3 + 0x0u)"): (0xdf988, 0),
    (0x99956, "LD32", "(r3 + 0x0u)"): (0xdf984, 0),
    (0x99b84, "LD32", "(r7 + 0x0u)"): (0xdf800, 0),
    (0x99c1c, "LD32", "(r12 + 0x0u)"): (0xdf800, 0),
    (0x9a132, "LD32", "(r10 + 0x0u)"): (0xdf800, 0),
    (0x9aeda, "LD32", "(r7 + 0x0u)"): (0xdf990, 0),
    (0x9aff2, "LD32", "(r7 + 0x0u)"): (0xdf990, 0),
    (0xce504, "ST32", "(r1 + 0x0u)"): (0xdf800, 0),
    (0x99cb4, "ST32", "(r3 + 0x0u)"): (0xdf89c, 0),
    (0xc424e, "ST32", "(r3 + 0x0u)"): (0xdf9ac, 0),
    (0xbc4b4, "LD32", "(r12 + 0x0u)"): (0xdf800, 0),
    (0xbc726, "LD32", "(r12 + 0x0u)"): (0xdf800, 0),
    (0xbc77c, "LD32", "(r6 + 0x0u)"): (0xdf800, 0),
    (0xbc900, "LD32", "(r6 + 0x0u)"): (0xdf800, 0),
    (0xc07a6, "LD32", "(r12 + 0x8u)"): (0xdf9b0, 8),
    (0xc07e4, "LD32", "(r12 + 0xcu)"): (0xdf9b0, 12),
    (0xc2804, "LD32", "(r12 + 0x0u)"): (0xdf9b0, 0),
    (0xc2808, "LD32", "(r12 + 0x4u)"): (0xdf9b0, 4),
    (0xc7fde, "LD32", "(r6 + 0x4u)"): (0xdf9b0, 4),
    (0xc7fe0, "LD32", "(r6 + 0x0u)"): (0xdf9b0, 0),
    # The first actor pass spills MainActor. The second pass reuses that
    # stack slot for a drawing buffer, so match only the two actor reads.
    (0xc9b0e, "LD32", "(r7 + 0x0u)"): (0xdf800, 0),
    (0xc9c5c, "LD32", "(r7 + 0x0u)"): (0xdf800, 0),
    # PicPaintShow2 keeps the viewport's address in its frame across cutscenes.
    (0xc9f06, "ST32", "(r12 + 0x0u)"): (0xdf9b0, 0),
    (0xc9f1c, "ST32", "(r12 + 0x4u)"): (0xdf9b0, 4),
    (0xc9f0e, "ST32", "(r12 + 0x8u)"): (0xdf9b0, 8),
    (0xc9f18, "ST32", "(r12 + 0xcu)"): (0xdf9b0, 12),
    (0xca19e, "LD32", "(r5 + 0x0u)"): (0xdf9b0, 0),
    (0xca1a0, "LD32", "(r5 + 0x4u)"): (0xdf9b0, 4),
    (0xcb4be, "LD32", "(r9 + 0x0u)"): (0xdf9b0, 0),
    (0xcb4d8, "LD32", "(r9 + 0x4u)"): (0xdf9b0, 4),
    (0xcb72a, "LD32", "(r3 + 0x0u)"): (0xdf9b0, 0),
    (0xcb72c, "LD32", "(r3 + 0x4u)"): (0xdf9b0, 4),
    **{(pc, "LD32", f"a_ + {offset}u"): (0xdf9b0, offset)
       for pc in (0xc4826, 0xc4ece, 0xcb338, 0xcb406) for offset in (0, 4)},
}

ALIAS_ROOTS = {f"load[module + {slot:#x}]": slot for slot in GLOBALS}


def collect_accesses(db):
    accesses = defaultdict(lambda: defaultdict(list))
    aliases = Counter()
    values = Counter()
    role_buffers = Counter()
    for file, line, pc, op, raw, origin, root, offset in db.execute("""
        SELECT f.file,m.line,m.pc,m.operation,m.raw_address,m.origin,m.root,m.offset
        FROM memory m JOIN functions f USING(function)
        ORDER BY f.file,m.line,m.rowid
    """):
        slot = offset if origin == "module" and (offset in GLOBALS or offset in ROLE_BUFFERS) else GOT_AT_JOIN.get(pc)
        location = RESTORED_LOADS.get((pc, op, raw))
        if location is None and root in ALIAS_ROOTS:
            location = (ALIAS_ROOTS[root], offset)
        replacement = None
        if slot in ROLE_BUFFERS:
            if op != "LD32":
                raise ValueError(f"Unexpected ROLE buffer use at {file}:{line}")
            role_buffers[slot] += 1
            replacement = ROLE_BUFFERS[slot][2]
        elif slot is not None and op == "LD32":
            aliases[slot] += 1
            replacement = "0u"
        if location is not None:
            slot, offset = location
            fields = GLOBALS[slot][2]
            if offset is None or offset < 0 or offset % 4 or offset // 4 >= len(fields):
                raise ValueError(f"Unexpected global field at {file}:{line}")
            values[slot] += 1
            replacement = fields[offset // 4]
        accesses[file][line].append((op, raw, replacement))
    for slot, (symbol, _, _, expected_aliases, expected_values) in GLOBALS.items():
        if (aliases[slot], values[slot]) != (expected_aliases, expected_values):
            raise ValueError(f"{symbol}: expected {expected_aliases} pointer loads and {expected_values} "
                             f"value accesses, found {aliases[slot]} and {values[slot]}")
    for slot, (symbol, _, _, expected_aliases) in ROLE_BUFFERS.items():
        if role_buffers[slot] != expected_aliases:
            raise ValueError(f"{symbol}: expected {expected_aliases} pointer loads, found {role_buffers[slot]}")
    return accesses, sum(aliases.values()), sum(values.values()), sum(role_buffers.values())


def rewrite_line(line, accesses):
    masked = COMMENT.sub(lambda match: " " * len(match[0]), line)
    ops = [match for match in OPERATION.finditer(masked)
           if match[1] not in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP")]
    for match, (op, raw, replacement) in reversed(list(zip(ops, accesses, strict=True))):
        if replacement is None:
            continue
        args = split_arguments(masked, match.end())
        mode, width, signed, operand = memory_operation(op, args)
        if match[1] != op or raw != operand:
            raise ValueError(f"Changed global access: {line.strip()}")
        if replacement.startswith("swd_battle_participants->"):
            text = f"rc_memory_offset(s, (const uint8_t*){replacement})"
        elif replacement == "0u":
            text = "0u"
        elif mode == "write":
            text = f"SWD_GAME_WRITE({replacement}, {args[-1]})"
        elif mode == "read":
            text = f"SWD_GAME_READ({replacement})"
            if width < 4:
                narrow = f"{'int' if signed else 'uint'}{8 * width}_t"
                text = f"(uint32_t)({narrow}){text}"
        else:
            raise ValueError(f"Unsupported operation on {replacement}: {op}")
        end = match.end()
        depth = 1
        while depth:
            depth += (masked[end] == "(") - (masked[end] == ")")
            end += 1
        line = line[:match.start()] + text + line[end:]
    return line


def port_game_globals(db, lifted, image_path):
    files, aliases, values, role_buffers = collect_accesses(db)
    strides = Counter()

    def replace_stride(match):
        strides[match[2]] += 1
        return f"{match[1]}(uint32_t)sizeof({ROLE_RECORD_TYPES[match[2]]});"

    for file, accesses in files.items():
        replacements = {line: items for line, items in accesses.items()
                        if any(replacement is not None for _, _, replacement in items)}
        path = lifted / file
        source = path.read_text(encoding="utf-8").splitlines(keepends=True)
        for line, items in replacements.items():
            source[line - 1] = rewrite_line(source[line - 1], items)
        updated = ROLE_STRIDE.sub(replace_stride, "".join(source))
        if "SWD_GAME_" in updated:
            updated = updated.replace('#include "swd_decls.h"\n',
                                      '#include "swd_decls.h"\n#include "swd_game_state.h"\n', 1)
        if ("swd_battle_participants->" in updated or any(f"sizeof({kind})" in updated
                                                        for kind in ROLE_RECORD_TYPES.values())):
            if '#include "swd_game_objects.h"' not in updated:
                updated = updated.replace('#include "swd_decls.h"\n',
                                          '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        path.write_text(updated, encoding="utf-8", newline="\n")

    if strides != {"2dfc": 158, "3218": 229}:
        raise ValueError(f"Unexpected ROLE record strides: {strides}")
    image = image_path.read_text(encoding="utf-8")
    base, = db.execute("SELECT base FROM modules WHERE module = 'swd'").fetchone()
    for symbol, offset, *_ in (*GLOBALS.values(), *ROLE_BUFFERS.values()):
        row = f'    {{"{symbol}", {base + offset:#x}, false}},\n'
        if image.count(row) != 1:
            raise ValueError(f"Expected one static data export for {symbol}")
        image = image.replace(row, "")
    image_path.write_text(image, encoding="utf-8", newline="\n")
    print(f"{len(GLOBALS)} native game globals, {aliases} old pointer loads removed, "
          f"{values} direct value accesses")
    print(f"{role_buffers} native ROLE buffer references, {sum(strides.values())} native record strides")
    return {("swd", slot) for slot in (*GLOBALS, *ROLE_BUFFERS)}
