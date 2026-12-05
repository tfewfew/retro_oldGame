"""Recover standalone scalar and pointer objects with nonescaping addresses."""

from collections import defaultdict, deque
import re
import sqlite3

from layout_ir import COMMENT, OPERATION, split_arguments
from port_static_branches import read_word
from scan_layouts import SCHEMA, function_bodies, scan
from source_inputs import HERE, SWD_GOT_BASE, write_changed


# These symbols have only fixed-width accesses to the standalone object. The
# GOT definition supplies their original addresses, sizes, and initial bytes.
INTEGERS = frozenset("""
    protiscrk __lzo_init_done pxla gmask pxlb bmask rmask g_r_shift r_r_shift
    Mask5 iPicTop iPicLeft ColorSlot ShadowConst inEvent __DebugText __NC_View
    lastTime bCount PrevMagicType bWinMenu mItem_Flag Menu_Posx BgPosY bgmove
    fightcount bgtop objectstep zScroll BgPosZ FlashRate LuckAllCount DeathCount
    DeathCount1 Trainer TargetRole BgDark TargetRole1 MsgId isGetCommand1
    isGetCommand2 LockDown BgActive ShowGhit ShowGhit1 isHit2 isMove CanFlip
    rCount Read_Next pcc GhostTarget MaxMagicDelay MaxCountTime isMoveScreen
    sMove sMoveCount ScrollOn StartTime Wait2Command PreActRole GetHitMan
    isTrainSpell sx sy tx ty gig_random_pos_reg mousexz bmpDstIdx bmpOrgIdx
    bmpDstIdxa bmpOrgIdxa ScrIdxTemp psChoosable keyreg BMBASEdif BMBASEreg
    ghKeyreg ghlv2_show PvSort WordTypeSpeedLow HALT_INP WordsTypeSpeedLow
    SpotViewDestX GammaEffFrames PlayTerminate sDW1 performance Debugtrace
    gSSPtr RoleAmbientBaseB gStreamFadeTemp MechuAniFrame gWordSpeed lastFrameTick
    Phase2
""".split())
POINTERS = frozenset("""
    SCR_start parlePhasePtr8 DrawDestBottom g_NODE_POOL hFight ltObj
    MonsterBlendTable bmpOrg gSimScreen
""".split())
SCALAR_GLOBALS = {symbol: "swd_" + symbol.lstrip("_") for symbol in INTEGERS | POINTERS}

REGISTERS = {f"r{i}": 1 << i for i in range(15)}
ALL_REGISTERS = sum(REGISTERS.values())
REGISTER = re.compile(r"\br(?:1[0-4]|[0-9])\b")
DEFINITION = re.compile(r"\b(r(?:1[0-4]|[0-9])) =(?![=])")
JUMP = re.compile(r"\bgoto (L_[\da-f]+|L_exit)\b")
LABEL = re.compile(r"^\s*(L_[\da-f]+|L_exit):")
SETUP = re.compile(r"r\d+ = (?:\(B \+ (0x[\da-f]+)u\)\s*|(0x[\da-f]+)u);")
TRANSFER = re.compile(r"\b(?:CALLX?|EXIT|UNSUP|SVC|RC_SYNC_OUT)\(")
CONDITIONAL = re.compile(r"\b(?:if|switch)\b")
ARITHMETIC_OPERAND = re.compile(r"[rB0-9a-fx+() <>*u-]+")
COMPARE_IMMEDIATE = re.compile(r"^\s*\(void\)ADDS\(r\d+, 0x[0-9a-f]+u, 1\);$", re.M)


def register_bits(names):
    bits = 0
    for name in names:
        bits |= REGISTERS[name]
    return bits


def dead_setups(lines, setups):
    """Check address definitions after their indexed consumers have been replaced."""
    labels = {label[1]: i for i, line in enumerate(lines) if (label := LABEL.match(line))}
    predecessors = [[] for _ in lines]
    live_in = [0] * len(lines)
    steps = []
    for i, line in enumerate(lines):
        statement = COMMENT.sub("", line).strip()
        uses = register_bits(REGISTER.findall(DEFINITION.sub("", statement)))
        conditional = CONDITIONAL.search(statement)
        defines = 0 if conditional else register_bits(DEFINITION.findall(statement))
        if TRANSFER.search(statement):
            uses |= ALL_REGISTERS & ~defines
        edges = {labels[label] for label in JUMP.findall(statement) if label in labels}
        if i + 1 < len(lines) and (conditional or not (edges or "EXIT(" in statement or "return;" in statement)):
            edges.add(i + 1)
        for successor in edges:
            predecessors[successor].append(i)
        steps.append((uses, defines, edges))

    work = deque(reversed(range(len(lines))))
    while work:
        i = work.popleft()
        uses, defines, edges = steps[i]
        live_out = 0
        for successor in edges:
            live_out |= live_in[successor]
        required = uses | (live_out & ~defines)
        if i in setups and not live_out & defines:
            required = live_out
        if required != live_in[i]:
            live_in[i] = required
            work.extend(predecessors[i])
    return {i for i in setups if all(not live_in[n] & steps[i][1] for n in steps[i][2])}


def direct_access(line, accesses):
    masked = COMMENT.sub(lambda comment: " " * len(comment[0]), line)
    changes = []
    after = 0
    for op, raw, symbol, width in accesses:
        match = next((match for match in OPERATION.finditer(masked, after)
                      if match[1] == op and split_arguments(masked, match.end())[0] == raw), None)
        if match is None:
            raise ValueError(f"Changed {symbol} access: {line.strip()}")
        args = split_arguments(masked, match.end())
        after = match.end()
        depth = 1
        while depth:
            depth += (masked[after] == "(") - (masked[after] == ")")
            after += 1
        name = SCALAR_GLOBALS[symbol]
        if op.startswith("ST"):
            value = args[-1]
            if symbol in POINTERS:
                value = f"swd_game_pointer(m, {value})"
            text = f"{name} = {value}"
        elif symbol in POINTERS:
            text = f"({name} ? rc_memory_offset(s, {name}) : 0u)"
        elif op.startswith("LDS"):
            text = f"(uint32_t)(int32_t)(int{width * 8}_t){name}"
        elif width < 4:
            text = f"(uint32_t){name}"
        else:
            text = name
        changes.append((match.start(), after, text))
    for start, end, text in reversed(changes):
        line = line[:start] + text + line[end:]
    return line


def port_scalar_globals(lifted, image_path, module, got):
    objects = {record.symbol: (slot, record) for slot, record in got.items() if record.symbol in SCALAR_GLOBALS}
    if objects.keys() != SCALAR_GLOBALS.keys():
        raise ValueError(f"Missing scalar definitions: {sorted(SCALAR_GLOBALS.keys() - objects.keys())}")
    targets = {record.target: name for name, (_, record) in objects.items()}
    literals = {(slot - SWD_GOT_BASE) & 0xffffffff: name for name, (slot, _) in objects.items()}
    regions = {(slot, 4) for slot, _ in objects.values()} | {(r.target, r.size) for _, r in objects.values()}
    old_addresses = literals.keys() | {address for address, _ in regions}
    address_literals = "|".join(f"{address:x}" for address in sorted(old_addresses))
    stale = re.compile(rf"\b0x0*(?:{address_literals})[uUlL]*\b", re.I)

    with sqlite3.connect(":memory:") as db:
        db.executescript(SCHEMA)
        scan(db, image_path, lifted, trace_got_frames=True)
        accesses = defaultdict(lambda: defaultdict(list))
        declarations = []
        definitions = []
        references = defaultdict(set)
        for address in module.initial:
            value = read_word(module.initial, address, 4) - module.base
            if value in targets:
                references[value].add(address)
        for symbol, (slot, record) in sorted(objects.items(), key=lambda item: item[1][0]):
            offset, width = record.target, record.size
            if record.kind != "OBJECT" or width not in (1, 2, 4) or references[offset] != {slot}:
                raise ValueError(f"Unexpected storage or alias of {symbol}")
            init = read_word(module.initial, offset, width)
            if symbol in POINTERS and (init or width != 4):
                raise ValueError(f"Unexpected pointer initializer for {symbol}")
            c_type = "uint8_t*" if symbol in POINTERS else f"uint{width * 8}_t"
            value = "0" if symbol in POINTERS else f"{init:#x}u"
            name = SCALAR_GLOBALS[symbol]
            declarations.append(f"extern {c_type} {name};")
            definitions.append(f"{c_type} {name} = {value};")
            rows = db.execute("""
                SELECT m.rowid,f.file,m.line,m.pc,m.offset,m.width,m.operation,m.raw_address
                FROM memory m JOIN functions f USING (function)
                WHERE m.origin = 'module' AND m.offset < ? AND m.offset + m.width > ?
                ORDER BY f.file,m.line,m.rowid
            """, (offset + width, offset)).fetchall()
            if not rows:
                raise ValueError(f"Missing scalar access to {symbol}")
            for order, file, line, pc, address, size, op, raw in rows:
                if (address != offset or size != width or not re.fullmatch(r"(?:LDS?|ST)(?:8|16|32)", op)
                        or not ARITHMETIC_OPERAND.fullmatch(raw)):
                    raise ValueError(f"Unexpected {symbol} access at {pc:#x}")
                accesses[file][line].append((order, op, raw, symbol, width))

    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        lines = source.splitlines(keepends=True)
        replacements = accesses.get(path.name, {})
        for line, operations in replacements.items():
            lines[line - 1] = direct_access(lines[line - 1], (item[1:] for item in sorted(operations)))
        numbered = ((i, line.rstrip("\n")) for i, line in enumerate(lines, 1))
        for function, _, _, body in function_bodies(numbered):
            setups = {}
            for i, (_, line) in enumerate(body):
                if match := SETUP.fullmatch(COMMENT.sub("", line).strip()):
                    symbol = (targets if match[1] else literals).get(int(match[1] or match[2], 16))
                    if symbol:
                        setups[i] = symbol
            if setups:
                unused = dead_setups([line for _, line in body], setups)
                if setups.keys() != unused:
                    live = sorted({setups[i] for i in setups.keys() - unused})
                    raise ValueError(f"Remaining scalar addresses in {function}: {live}")
                for i in unused:
                    lines[body[i][0] - 1] = ""
        updated = "".join(lines)
        # A discarded ADDS result updates only flags. Its immediate cannot
        # contribute to a later address calculation.
        code = COMPARE_IMMEDIATE.sub("", COMMENT.sub("", updated))
        if match := stale.search(code):
            raise ValueError(f"Old scalar address {match[0]} remains in {path.name}")
        if replacements:
            includes = '#include "swd_scalar_globals.h"\n'
            if '#include "swd_runtime.h"' not in updated:
                includes += '#include "swd_runtime.h"\n'
            updated = updated.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + includes, 1)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    for path in (*HERE.glob("swd_*.cpp"), *HERE.glob("swd_*.h")):
        if match := stale.search(COMMENT.sub("", path.read_text(encoding="utf-8"))):
            raise ValueError(f"Old scalar address {match[0]} remains in {path.name}")
    banner = "// Generated by port_scalar_globals.py from the pinned release.\n"
    header = banner + "#pragma once\n\n#include <stdint.h>\n\n" + "\n".join(declarations) + "\n"
    source = banner + '#include "swd_scalar_globals.h"\n\n' + "\n".join(definitions) + "\n"
    write_changed(lifted / "swd_scalar_globals.h", header.encode("utf-8"))
    write_changed(lifted / "swd_scalar_globals.c", source.encode("utf-8"))
    print(f"{len(objects)} native scalar and pointer globals, "
          f"{sum(len(items) for file in accesses.values() for items in file.values())} direct value accesses")
    return regions
