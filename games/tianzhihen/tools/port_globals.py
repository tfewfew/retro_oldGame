"""Use native storage for the recovered game state shared with the runner."""

from collections import Counter, defaultdict
import re

from layout_ir import COMMENT, OPERATION, memory_operation, split_arguments
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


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

# GOT slot, object offset, original symbol, native pointer, and read/write counts.
BLIT_GLOBALS = {
    0xdf698: (0x109f28, "xSlopeFactor", False, 15, 2),
    0xdf6a4: (0x109ecc, "wpPicLineStart", True, 8, 16),
    0xdf6c8: (0x109ec8, "wpPicLinePtr", True, 42, 39),
}

# These instructions only copy the address of a blitter global. The private
# frame trace follows spill slots separately from the pixel cursors they name.
BLIT_ADDRESS_SPILLS = {
    0x33dd0, 0x345be, 0x34dee, 0x38ab2, 0x394a2, 0x39d4e, 0x39e16,
    0x3af54, 0x3b010, 0x3b6a2,
}
BLIT_ADDRESS_RESTORES = {
    0x33dd2, 0x34060, 0x340b0, 0x345c0, 0x34920, 0x34960, 0x34df2, 0x34f54,
    0x34fba, 0x38ab4, 0x38e4a, 0x38ec2, 0x397e2, 0x3984a, 0x39e52, 0x39ea4,
    0x3a5be, 0x3ac14, 0x3b046, 0x3b084, 0x3b21c, 0x3b28e, 0x3b9de, 0x3ba58,
}
BLIT_ADDRESS_COPIES = {0x33f26, 0x33f42, 0x38bf8}

# These tables are zero-initialized in the source image; only their GOT words
# hold addresses. The native allocation is indexed with sizeof the record.
ROLE_BUFFERS = {
    0xdfaf0: ("msrole", 0x13812c, "swd_battle_participants->monsters", 182),
    0xdfaf4: ("manrole", 0x1718dc, "swd_battle_participants->party", 214),
}
ROLE_RECORD_TYPES = {"2dfc": "SwdBattleRole", "3218": "SwdBattlePartyMember"}
ROLE_STRIDE = re.compile(r"(\br\d+ = )0x(2dfc|3218)u;")

# Thumb emits these pointer steps and array limits as two immediate operations.
# Substitute the first part using the native size and leave the second operation
# in place so any condition flags it produces still feed the original branch.
SPLIT_ROLE_STRIDES = (
    ("0x3200u", "+", "sizeof(SwdBattlePartyMember)", "0x18u", (
        0x5774c, 0x58242, 0x58ebe, 0x590de, 0x59784, 0x5acb8, 0x5cec8, 0x5cf30, 0x5e1e8,
        0x5e240, 0x5e93e, 0x5eec6, 0x5f260, 0x5f2d8, 0x5f3ee, 0x5f41a, 0x5f4b2, 0x5f508,
        0x5fa1e, 0x604b2, 0x60864, 0x60b0c, 0x60d12, 0x61f86, 0x620f0, 0x6302c, 0x64574,
        0x64ce8, 0x654aa, 0x656f6, 0x65b30, 0x65ba4, 0x65c10, 0x65d1a, 0x66356, 0x66ade,
        0x66fc2, 0x67896, 0x678d4, 0x678e2, 0x6793c, 0x6797c, 0x6798c, 0x679ea, 0x67a2c,
        0x67a3c, 0x67a9e, 0x67ae0, 0x67af0, 0x67b4e, 0x67b8c, 0x67b9a, 0x67bea, 0x67c28,
        0x67c3a, 0x68220, 0x6834a, 0x684a8, 0x6856a, 0x689f2, 0x69dea, 0x69e54, 0x6b948,
        0x6c450, 0x6cce4, 0x6d5e4, 0x6d6e8, 0x6de72, 0x6f4f2, 0x6f8ba, 0x6fff0, 0x72e2a,
        0x75438, 0x7591a, 0x75b22, 0x7605c, 0x77b0c, 0x7ab1c, 0x7b10e, 0x7b94a, 0x7ba18,
        0x7ba98, 0x7bcaa, 0x7bcfe, 0x7c8f6, 0x7c9f8, 0x7cb96, 0x7cce2, 0x7d7ac, 0x7d862,
        0x7e4a2,
    )),
    ("0x2dc0u", "+", "sizeof(SwdBattleRole)", "0x3cu", (
        0x57732, 0x58f08, 0x590a0, 0x59756, 0x5adf2, 0x5c422, 0x5c990, 0x5e360, 0x5e606,
        0x5e620, 0x5eb84, 0x5eef8, 0x5f1ca, 0x5f290, 0x5f30a, 0x5f3a4, 0x5f568, 0x5f994,
        0x5fd1e, 0x604d0, 0x6090a, 0x60938, 0x61d12, 0x61fe8, 0x62128, 0x621fc, 0x623d8,
        0x62b06, 0x62d5e, 0x63060, 0x631e8, 0x638be, 0x6406c, 0x64088, 0x645a2, 0x6482e,
        0x64864, 0x64f12, 0x65140, 0x65304, 0x65680, 0x657ae, 0x657ce, 0x657da, 0x6589e,
        0x658bc, 0x658c8, 0x65954, 0x65a68, 0x65acc, 0x66098, 0x6619e, 0x6670a, 0x669a0,
        0x66eac, 0x67fba, 0x685ca, 0x69578, 0x695b2, 0x695c0, 0x6977c, 0x697c4, 0x69df6,
        0x69e60, 0x6bbe6, 0x6c0da, 0x6c91c, 0x6ca08, 0x6d1d0, 0x6d3a0, 0x6de48, 0x6f4c0,
        0x6ffc4, 0x70d34, 0x732ea, 0x75fbe, 0x77a68, 0x7ab72, 0x7b9a6, 0x7b9e8, 0x7baf2,
        0x7bd1a, 0x7c8c2, 0x7c98a, 0x7ccb6, 0x7d7ca, 0x7d880, 0x7e120, 0x7e2a4, 0x7e2ea,
        0x7e472,
    )),
    ("0x3200u", "-", "sizeof(SwdBattlePartyMember)", "0x18u",
     (0x572d0, 0x572da, 0x64fd6, 0x64fe6, 0x6b988, 0x6b998, 0x6cdbc)),
    ("0x2dc0u", "-", "sizeof(SwdBattleRole)", "0x3cu", (0x572a4, 0x572b0, 0x6bc16, 0x6c10c)),
    ("0x1f400u", "+", "sizeof(swd_battle_participants->party)", "0xf0u",
     (0x57744, 0x604aa, 0x7b104, 0x7bca0, 0x7bcea, 0x7cb8c, 0x7d7a4, 0x7d85a)),
    ("0x39400u", "+", "sizeof(swd_battle_participants->monsters)", "0x3b0u",
     (0x57728, 0x604c6, 0x7e110, 0x7e29a, 0x7e2d4)),
    ("0x1c200u", "+", "sizeof(swd_battle_participants->party) - sizeof(SwdBattlePartyMember)",
     "0xd8u", (0x572cc,)),
    ("0x36800u", "+", "sizeof(swd_battle_participants->monsters) - sizeof(SwdBattleRole)",
     "0x1b4u", (0x572a0,)),
)
SPLIT_STRIDES_BY_PC = {
    pc: (word, operator, size, tail)
    for word, operator, size, tail, sites in SPLIT_ROLE_STRIDES for pc in sites
}
SPLIT_STRIDE = re.compile(r"^(  /\*([0-9a-f]+)\*/ r\d+ = r\d+) ([+-]) (0x[0-9a-f]+u);$", re.M)

# At these joins the GOT base was restored from the original frame. The
# signed literal added to that base identifies the slot in the pinned image.
GOT_AT_JOIN = {
    0x99b78: 0xdf800, 0xce4f4: 0xdf800, 0x99cb2: 0xdf89c, 0xc424c: 0xdf9ac,
    0x99950: 0xdf988, 0x99954: 0xdf984,
    0xc4816: 0xdf9b0, 0xc4ec8: 0xdf9b0, 0xcb334: 0xdf9b0, 0xcb3fa: 0xdf9b0,
    0xcb4b2: 0xdf9b0, 0xcb728: 0xdf9b0,
    **dict.fromkeys((0x5b692, 0x5bbe2, 0x5f94e, 0x5fc68, 0x6955a, 0x69772, 0x697ba), 0xdfaf0),
    **dict.fromkeys((0x5b840, 0x5b91e, 0x5bbb2, 0x5bda2, 0x5be16, 0x5f9f8, 0x68124,
                     0x686da, 0x689e6, 0x68ab0, 0x68b30, 0x68b6a, 0x68eb8, 0x7e13c), 0xdfaf4),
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
    split_strides = set(SPLIT_STRIDES_BY_PC)

    def replace_split_stride(match):
        start, pc_text, operator, word = match.groups()
        pc = int(pc_text, 16)
        if pc not in SPLIT_STRIDES_BY_PC:
            return match[0]
        old_word, old_operator, size, tail = SPLIT_STRIDES_BY_PC[pc]
        if (word, operator) != (old_word, old_operator):
            raise ValueError(f"Changed split ROLE stride at {pc:#x}: {match[0]}")
        split_strides.remove(pc)
        return f"{start} {operator} (uint32_t)({size} - {tail});"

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
        updated = SPLIT_STRIDE.sub(replace_split_stride, updated)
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
    if split_strides:
        raise ValueError(f"Missing split ROLE strides: {sorted(hex(pc) for pc in split_strides)}")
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
    print(f"{role_buffers} native ROLE buffer references, "
          f"{sum(strides.values()) + len(SPLIT_STRIDES_BY_PC)} native record strides and bounds")
    return {("swd", slot) for slot in (*GLOBALS, *ROLE_BUFFERS)}


def port_blit_globals(db, module, lifted):
    accesses = defaultdict(dict)
    retired = set()
    displacements = set()
    for slot, (offset, symbol, pointer, reads, writes) in BLIT_GLOBALS.items():
        if read_word(module.initial, offset, 4) != 0:
            raise ValueError(f"Unexpected initial value for {symbol}")
        address = module.base + offset
        references = {start for start in module.initial if read_word(module.initial, start, 4) == address}
        if references != {slot}:
            raise ValueError(f"Unexpected static references to {symbol}: {sorted(references)}")
        counts = Counter()
        for file, line, pc, op, raw in db.execute("""
            SELECT f.file, m.line, m.pc, m.operation, m.raw_address
            FROM memory m JOIN functions f USING(function)
            WHERE m.origin = 'module' AND m.offset < ? AND m.offset + m.width > ?
        """, (offset + 4, offset)):
            if op not in ("LD32", "ST32") or not re.fullmatch(r"\(r\d+ \+ 0x0u\)", raw):
                raise ValueError(f"Unexpected {symbol} access at {pc:#x}")
            if line in accesses[file]:
                raise ValueError(f"Multiple blitter accesses at {file}:{line}")
            counts[op] += 1
            accesses[file][line] = (pc, op, raw, symbol, pointer)
        if counts != {"LD32": reads, "ST32": writes}:
            raise ValueError(f"Unexpected {symbol} access counts: {counts}")
        retired.update(((slot, 4), (offset, 4)))
        displacements.add((slot - SWD_GOT_BASE) & 0xffffffff)

    remaining_copies = BLIT_ADDRESS_SPILLS | BLIT_ADDRESS_RESTORES | BLIT_ADDRESS_COPIES
    addresses = "|".join(f"{value:#x}u" for value in sorted(displacements | {p for p, _ in retired}))
    setup = re.compile(rf"r\d+ = (?:\(B \+ (?:{addresses})\)\s*|(?:{addresses}));")
    old_reference = re.compile(rf"\b(?:{addresses})\b")
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        lines = source.splitlines(keepends=True)
        rewrites = accesses.get(path.name, {})
        for index, line in enumerate(lines, 1):
            if access := rewrites.get(index):
                pc, op, raw, symbol, pointer = access
                if op == "LD32":
                    value = f"swd_game_offset({symbol})" if pointer else symbol
                    expected = rf"(  /\*{pc:x}\*/ r\d+ = )LD32\({re.escape(raw)}\);\n"
                    replacement = rf"\g<1>{value};\n"
                else:
                    expected = rf"(  /\*{pc:x}\*/ )ST32\({re.escape(raw)}, (r\d+)\);\n"
                    value = r"swd_game_pointer(m, \2)" if pointer else r"\2"
                    replacement = rf"\g<1>{symbol} = {value};\n"
                lines[index - 1], count = re.subn(expected, replacement, line)
                if count != 1:
                    raise ValueError(f"Changed {symbol} instruction at {pc:#x}")
                continue
            if not (anchor := re.match(r"^  /\*([0-9a-f]+)\*/", line)):
                continue
            pc = int(anchor[1], 16)
            statement = COMMENT.sub("", line).strip()
            if pc in remaining_copies:
                if pc in BLIT_ADDRESS_SPILLS:
                    copy = r"ST32\(\(sp \+ 0x[0-9a-f]+u\), r\d+\);"
                elif pc in BLIT_ADDRESS_RESTORES:
                    copy = r"r\d+ = LD32\(\(sp \+ 0x[0-9a-f]+u\)\);"
                else:
                    copy = r"r\d+ = r\d+;"
                if not re.fullmatch(copy, statement):
                    raise ValueError(f"Changed blitter address copy at {pc:#x}")
                remaining_copies.remove(pc)
                lines[index - 1] = ""
            elif setup.fullmatch(statement):
                lines[index - 1] = ""
        updated = "".join(lines)
        if old_reference.search(COMMENT.sub("", updated)):
            raise ValueError(f"Old blitter address remains in {path.name}")
        if rewrites and '#include "swd_game_state.h"' not in updated:
            updated = updated.replace('#include "swd_decls.h"\n',
                                      '#include "swd_decls.h"\n#include "swd_game_state.h"\n', 1)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))
    if remaining_copies:
        raise ValueError(f"Missing blitter address copies: {sorted(map(hex, remaining_copies))}")
    print(f"{len(BLIT_GLOBALS)} native blitter globals, "
          f"{sum(map(len, accesses.values()))} direct value accesses")
    return retired
