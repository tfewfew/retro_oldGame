"""Lower the menu's selected handlers to native callback objects."""

from collections import defaultdict
import re

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_scalar_globals import SETUP, dead_setups
from port_static_branches import read_word
from scan_layouts import function_bodies
from source_inputs import SWD_GOT_BASE, write_changed


MENU_HANDLER_SLOTS = (0xe046c, 0xe0470, 0xe0474, 0xe0478, 0xe047c, 0xe0480, 0xe0484, 0xe0488,
                      0xe048c, 0xe0490, 0xe04b0, 0xe04b8, 0xe04d4, 0xe0798)
MENU_TABLES = {
    0xe06bc: "swd_MainConstructTable",
    0xe0890: "swd_MainRenderTable",
    0xe08b0: "swd_MainDestructTable",
}
MENU_ENTRY_RECT_SLOT = 0xe0ba8
MENU_ENTRY_RECT_BINDING = "swd_menu_entry_rect"
UNUSED_MISSION_CURSOR_SLOT = 0xe09ac
MENU_MEMBER_BINDINGS = {
    0xe066c: ("member_list", "swd_menu_members.ids", 16, ((0xa0cc8, 0xa0c9a), (0xa0ce8, 0xa0cda))),
    0xe0670: ("member_total", "swd_menu_members.count", 4, ((0xa0ccc, 0xa0c9e), (0xa244c, 0xa2446))),
}


def retire_unused_mission_cursor(lifted, module, got):
    record = got[UNUSED_MISSION_CURSOR_SLOT]
    if ((record.symbol, record.size) != ("pmm", 4)
            or read_word(module.initial, record.target, record.size)):
        raise ValueError("Unexpected mission cursor storage")
    pools = (0xb4948, 0xb4c68)
    for pool in pools:
        if read_word(module.initial, pool, 4) != (record.offset - SWD_GOT_BASE) & MASK:
            raise ValueError(f"Unexpected mission cursor displacement at {pool:#x}")

    # The three calls only set a pointer. ViewMissionCalc reads the mission
    # buffer and page index directly, and no code reads the saved cursor.
    path = lifted / "swd_funcs_025.c"
    source = path.read_text(encoding="utf-8")
    source = replace_instructions(source, dict.fromkeys((0xb48f6, 0xb48fa, 0xb48fc, 0xb48fe,
                                                       0xb4c04, 0xb4c08, 0xb4c0a, 0xb4c0c,
                                                       0xb4c26, 0xb4c30, 0xb4c32, 0xb4c34), ""))
    start = source.index("/* _Z11GotoMissioniPtPS_ */\n")
    end = source.index("/* _Z15SystemArrowDownv */\n", start)
    write_changed(path, (source[:start] + source[end:]).encode("utf-8"))
    path = lifted / "swd_decls.h"
    source = path.read_text(encoding="utf-8").replace("void swd_f_000b4814(rc_state *s);\n", "")
    write_changed(path, source.encode("utf-8"))
    path = lifted / "swd_table.c"
    source = path.read_text(encoding="utf-8").replace(
        '  {0x000b4815u, swd_f_000b4814, "_Z11GotoMissioniPtPS_"},\n', "")
    write_changed(path, source.encode("utf-8"))
    return {(record.offset, 4), (record.target, 4), *((pool, 4) for pool in pools)}


MENU_ENTRY_RECT_EDITS = {
    "swd_funcs_028.c": {
        0xc6d60: "",
        0xc6d62: "",
        0xc6d64: "r3 = swd_menu_entry_rect.idle_frames;",
        0xc6d68: "swd_menu_entry_rect.idle_frames = r3;",
        0xc6d84: "r1 = swd_menu_entry_rect.horizontal_offset;",
        0xc6e10: "",
        0xc6e12: "",
        0xc6e14: "r2 = swd_menu_entry_rect.horizontal_offset;",
        0xc6e1e: "swd_menu_entry_rect.horizontal_offset = r3;",
        0xc6e44: "r3 = swd_menu_entry_rect.horizontal_offset;",
        0xc6e52: "swd_menu_entry_rect.horizontal_offset = r3;",
        0xc6e94: "swd_menu_entry_rect.horizontal_offset = r2;",
    },
    "swd_funcs_029.c": {
        0xcc960: "",
        0xcc97a: "",
        0xcc97e: "swd_menu_entry_rect.width = r0; swd_menu_entry_rect.height = r1;",
        0xcc982: "swd_menu_entry_rect.horizontal_offset = r6;",
        0xcc984: "swd_menu_entry_rect.idle_frames = r4;",
    },
}
MOUSE_LOAD = 0x9f584
MOUSE_CALL = 0x9f586
# Console30 keeps the GOT base in r5 across the callback and resumes at
# internal labels. The general trace cannot recover r5 at every resume.
CONSOLE_READS = (
    (0xe0474, 0x9f5b6, "r3", 0x9f5b8, 0x9f5ba, 0x9f5bc),
    (0xe0478, 0x9f5c8, "r3", 0x9f5ce, 0x9f5d0, 0x9f5d2),
    (0xe047c, 0x9f624, "r3", 0x9f626, 0x9f628, 0x9f62a),
    (0xe0478, 0x9f634, "r3", 0x9f636, 0x9f638, 0x9f63a),
    (0xe0480, 0x9f656, "r3", 0x9f658, 0x9f65a, 0x9f65c),
    (0xe0484, 0x9f670, "r3", 0x9f672, 0x9f674, 0x9f676),
    (0xe0488, 0x9f68a, "r1", 0x9f69a, 0x9f69c, 0x9f69e),
    (0xe048c, 0x9f6b4, "r1", 0x9f6c4, 0x9f6c6, 0x9f6c8),
    (0xe0490, 0x9f6d4, "r3", 0x9f6d6, 0x9f6d8, 0x9f6da),
)
CONSOLE_SOURCE = "swd_funcs_021.c"
TABLE_READS = (
    ("swd_funcs_022.c", 0xe06bc, 0xa2308, 0xa230c),
    ("swd_funcs_024.c", 0xe06bc, 0xae7d8, 0xae7dc),
    ("swd_funcs_024.c", 0xe0890, 0xae98e, 0xae992),
    ("swd_funcs_024.c", 0xe08b0, 0xae90e, 0xae912),
)
# The three action values come from the last register definitions on each
# incoming path to the shared stores in SetVFunctionGroup.
ACTION_TAILS = (
    (0x9fe76, 0x9fe70, 0x9fe6a, 0x9fe74),
    (0x9fee0, 0x9fedc, 0x9fed6, 0x9fee0),
    (0x9ff68, 0x9ff62, 0x9ff5c, 0x9ff66),
    (0x9ffe2, 0x9ffdc, 0x9ffd6, 0x9ffe0),
    (0xa004e, 0xa0048, 0xa0042, 0xa004c),
    (0xa00b0, 0xa00aa, 0xa00a4, 0xa00ae),
    (0xa011c, 0xa0116, 0xa0110, 0xa011a),
    (0xa017e, 0xa0178, 0xa0172, 0xa017c),
    (0xa01e0, 0xa01da, 0xa01d4, 0xa01de),
)
ACTION_STORES = {0x9fee2, 0x9fee8, 0x9feee}
MOUSE_TRANSFERS = (
    ("swd_funcs_022.c", 0xa7974, 0xa7976, 0xa7978, "r1", "fMouseMain", "fTempPtr"),
    ("swd_funcs_023.c", 0xa8a8c, 0xa8a8e, 0xa8a90, "r0", "fTempPtr", "fMouseMain"),
    ("swd_funcs_023.c", 0xa8c0e, 0xa8c10, 0xa8c12, "r0", "fTempPtr", "fMouseMain"),
)


def callback_name(symbol):
    mangled = re.fullmatch(r"_Z(\d+)([a-zA-Z_]\w*)", symbol)
    if mangled is None:
        raise ValueError(f"Unexpected menu callback symbol {symbol}")
    return "swd_menu_" + mangled[2][:int(mangled[1])]


def menu_bindings(got):
    return {**{slot: "swd_" + got[slot].symbol for slot in MENU_HANDLER_SLOTS}, **MENU_TABLES}


def menu_function_bindings(lifted):
    table = lifted / "swd_menu_callbacks.c"
    if not table.is_file():
        return {}
    return {int(entry, 16): name for name, entry in re.findall(
        r"^const rc_func (swd_menu_\w+) = \{(0x[0-9a-f]+)u, ", table.read_text(encoding="utf-8"), re.M)}


def require_instruction(source, pc, statement):
    pattern = rf"^  /\*{pc:x}\*/ (?:/\* =[0-9a-f]+ \*/ )?{re.escape(statement)}$"
    if not re.search(pattern, source, re.M):
        raise ValueError(f"Changed menu GOT reference at {pc:#x}")


def port_menu_members(lifted, module, got):
    regions = set()
    for slot, (symbol, _, size, pools) in MENU_MEMBER_BINDINGS.items():
        record = got[slot]
        aliases = {address for address in module.initial
                   if record.target <= read_word(module.initial, address, 4) - module.base < record.target + size}
        if (record.symbol != symbol or record.size != size or aliases != {slot}
                or read_word(module.initial, record.target, size)):
            raise ValueError(f"Unexpected menu party storage for {symbol}")
        for pool, base in pools:
            if read_word(module.initial, pool, 4) != (slot - base) & MASK:
                raise ValueError(f"Unexpected menu party address at {pool:#x}")
            regions.add((pool, 4))
        regions.update(((slot, 4), (record.target, size)))

    edits = {
        "swd_funcs_021.c": {
            **dict.fromkeys((0xa0c8c, 0xa0c90, 0xa0c96, 0xa0c98, 0xa0c9a, 0xa0c9c,
                             0xa0ca0, 0xa0ca2, 0xa0ca4, 0xa0cd4, 0xa0cd6, 0xa0cd8), ""),
            0xa0c9e: "for (unsigned i = 0; i < SWD_MENU_MEMBER_CAPACITY; ++i) swd_menu_members.ids[i] = -1;",
            0xa0ca6: "swd_menu_members.count = r2;",
            0xa0cb2: "r3 = swd_menu_members.count;",
            0xa0cb6: "swd_menu_members.count = r2;",
            0xa0cb8: "swd_menu_members.ids[r3] = (int32_t)r4;",
            0xa0cc2: "r0 = swd_menu_members.count;",
            0xa0cda: "r0 = (uint32_t)swd_menu_members.ids[r0];",
        },
        "swd_funcs_022.c": {
            0xa2440: "",
            0xa2442: "",
            0xa2444: "",
            0xa2446: "r0 = swd_menu_members.count;",
        },
    }
    for file, changes in edits.items():
        path = lifted / file
        source = path.read_text(encoding="utf-8")
        include = '#include "swd_game_objects.h"\n'
        if include not in source:
            source = source.replace('#include "swd_decls.h"\n', '#include "swd_decls.h"\n' + include, 1)
        write_changed(path, replace_instructions(source, changes).encode("utf-8"))
    return regions


def port_menu_entry_rect(lifted, module, got):
    record = got[MENU_ENTRY_RECT_SLOT]
    if record.symbol != "gMenuEntryRect" or record.size != 16 or read_word(module.initial, record.target, record.size):
        raise ValueError("Unexpected menu entry rectangle storage")
    for name, edits in MENU_ENTRY_RECT_EDITS.items():
        path = lifted / name
        source = path.read_text(encoding="utf-8")
        source = replace_instructions(source, edits)
        if '#include "swd_game_objects.h"' not in source:
            source = source.replace('#include "swd_decls.h"\n',
                                    '#include "swd_decls.h"\n#include "swd_game_objects.h"\n', 1)
        write_changed(path, source.encode("utf-8"))
    return {(MENU_ENTRY_RECT_SLOT, 4), (record.target, record.size), (0xc6eac, 4), (0xccf94, 4)}


def native_invocation(source, edits, native, load, call):
    callback = f"callback_{load:x}"
    ret = f"B + {call + 3:#x}u"
    require_instruction(source, call, f"{{ uint32_t t_ = r3; r14 = {ret}; CALLX(t_, {ret}); }}")
    edits[load] = (f"const rc_func* {callback} = {native}; "
                   f"r3 = {callback} ? B + {callback}->addr : 0u;")
    edits[call] = (f"r14 = {ret}; if ({callback}) {{ CALL({callback}->fn, r3, {ret}); }} "
                   f"else {{ CALLX(0u, {ret}); }}")


def group_actions(console, module, got, edits, define):
    statements = {int(pc, 16): COMMENT.sub("", code).strip() for pc, code in
                  re.findall(r"^  /\*([0-9a-f]+)\*/ (.*)$", console, re.M)}
    jumps = {pc for pc, text in statements.items() if "goto L_9fee2;" in text}
    if jumps != {end for end, _, _, render in ACTION_TAILS if render != end}:
        raise ValueError("Changed SetVFunctionGroup action branches")
    require_instruction(console, 0x9fdb4, "r4 = 0x40f1cu;")
    require_instruction(console, 0x9fdb8, "r4 = r4 + (B + 0x9fdbcu);")
    for end, execute, cancel, render in ACTION_TAILS:
        execute_value = re.fullmatch(r"r2 = \(B \+ (0x[0-9a-f]+)u\);", statements[execute])
        if not execute_value:
            raise ValueError(f"Changed execute binding at {execute:#x}")
        targets = [int(execute_value[1], 16)]
        for register, pc in (("r5", cancel), ("r1", render)):
            match = re.fullmatch(rf"{register} = (0x[0-9a-f]+)u;", statements[pc])
            if not match:
                raise ValueError(f"Changed menu callback displacement at {pc:#x}")
            slot = (SWD_GOT_BASE + int(match[1], 16)) & MASK
            record = got[slot]
            if record.kind != "FUNCTION" or read_word(module.initial, slot, 4) != module.base + record.target:
                raise ValueError(f"Unexpected menu callback target at {slot:#x}")
            targets.append(record.target)
        for pc in (execute, cancel, render):
            edits[pc] = ""
        fields = ("swd_fExecute", "swd_fCancel", "swd_fRenderWorkSpace")
        assignments = " ".join(f"{name} = {define(target)};" for name, target in zip(fields, targets, strict=True))
        edits[end] = assignments if end == render else assignments + " " + statements[end]
    for pc in ACTION_STORES | {0x9fee4, 0x9fee6, 0x9feea, 0x9feec}:
        edits[pc] = ""
    # These temporaries held table displacements on exit from the void setter.
    edits[0x9feee] = "r0 = 0u; r1 = 0u; r2 = 0u; r3 = 0u;"


def port_menu_callbacks(db, module, lifted, got):
    names = menu_bindings(got)
    fields = {got[slot].target: slot for slot in names}
    refs = defaultdict(set)
    for address in module.initial:
        refs[read_word(module.initial, address, 4) - module.base].add(address)
    for target, slot in fields.items():
        expected_size = 32 if slot in MENU_TABLES else 4
        if (got[slot].size != expected_size or read_word(module.initial, target, expected_size)
                or refs[target] != {slot}):
            raise ValueError(f"Unexpected storage for {got[slot].symbol}")

    functions = {}
    edits = defaultdict(dict)

    def define(target):
        function, symbol = module.entries[target]
        name = callback_name(symbol)
        functions[target] = (function, name)
        return f"&{name}"

    sources = {file: (lifted / file).read_text(encoding="utf-8") for file in
               {CONSOLE_SOURCE, *(read[0] for read in TABLE_READS), *(read[0] for read in MOUSE_TRANSFERS)}}
    console = sources[CONSOLE_SOURCE]
    group_actions(console, module, got, edits[CONSOLE_SOURCE], define)
    transfers = {}
    for file, load, clear, assign, register, source, target in MOUSE_TRANSFERS:
        callback = f"callback_{load:x}"
        edits[file][load] = (f"const rc_func* {callback} = swd_{source}; "
                             f"{register} = {callback} ? B + {callback}->addr : 0u;")
        edits[file][clear] = f"swd_{source} = 0;"
        discard_addresses = " r1 = 0u; r2 = 0u;" if target == "fMouseMain" else ""
        edits[file][assign] = f"swd_{target} = {callback};{discard_addresses}"
        transfers[load] = ("LD32", source)
        transfers[clear] = ("ST32", source)
        transfers[assign] = ("ST32", target)

    direct_reads = {
        MOUSE_LOAD: ("fMouseSub", MOUSE_CALL),
        0x9f57a: ("fMouseMain", 0x9f57e),
        0xa1fe8: ("fRenderWorkSpace", 0xa1fea),
    }
    table_counts = defaultdict(set)
    for addr, slot in fields.items():
        for file, pc, op, width, offset, stored in db.execute("""
            SELECT f.file, m.pc, m.operation, m.width, m.offset, m.stored_value
            FROM memory m JOIN functions f USING (function)
            WHERE m.origin = 'module' AND m.offset < ? AND m.offset + m.width > ?
            ORDER BY m.pc, m.rowid
        """, (addr + got[slot].size, addr)):
            label = got[slot].symbol
            if op == "LD32" and pc in direct_reads and label == direct_reads[pc][0]:
                native_invocation(sources[file], edits[file], names[slot], pc, direct_reads[pc][1])
                continue
            if pc in transfers and (op, label) == transfers.pop(pc):
                continue
            if pc in ACTION_STORES and op == "ST32" and file == CONSOLE_SOURCE:
                continue
            if op == "ST32" and width == 4 and stored == "0x0" and slot not in MENU_TABLES:
                edits[file][pc] = f"{names[slot]} = 0;"
                continue
            match = re.fullmatch(r"module \+ (0x[0-9a-f]+)", stored or "")
            if op != "ST32" or width != 4 or match is None:
                raise ValueError(f"Unresolved menu callback {label} at {pc:#x}")
            name = names[slot]
            if slot in MENU_TABLES:
                if file != "swd_funcs_024.c" or (offset - addr) % 4:
                    raise ValueError(f"Unexpected {label} entry write at {pc:#x}")
                index = (offset - addr) // 4
                if index in table_counts[slot]:
                    raise ValueError(f"Repeated {label} entry at {index}")
                table_counts[slot].add(index)
                name = f"{name}[{index}]"
            edits[file][pc] = f"{name} = {define(int(match[1], 16))};"
    if (len({name for _, name in functions.values()}) != len(functions) or transfers
            or any(table_counts[slot] != set(range(7)) for slot in MENU_TABLES)
            or any(not any(pc in changes for changes in edits.values()) for pc in direct_reads)):
        raise ValueError("Incomplete or ambiguous menu callback definitions")

    for file, slot, load, call in TABLE_READS:
        require_instruction(sources[file], load, "r3 = LD32((r3 + (r2 << 2)));")
        array = names[slot]
        entry = f"r2 < sizeof({array}) / sizeof(*{array}) ? {array}[r2] : 0"
        native_invocation(sources[file], edits[file], entry, load, call)
    # MainReset returns void and only used its volatile registers to populate
    # the former address tables. The saved registers are restored as before.
    edits["swd_funcs_024.c"][0xae62e] += " r0 = 0u; r1 = 0u; r2 = 0u; r3 = 0u; r12 = 0u;"
    # The equip handler is assigned at 0xa231c. The next call, PLAYWAVE,
    # takes r0/r1 and overwrites its scratch r2 before using it.
    equip = sources["swd_funcs_022.c"]
    require_instruction(equip, 0xa2312, "/* =a243c */ r2 = 0xfffff898u;")
    require_instruction(equip, 0xa231a, "r2 = (B + 0xa8cc9u);")
    require_instruction(equip, 0xa22b0, "r14 = B + 0xa22b5u; CALL(swd_f_00045c40, B + 0x45c41u, B + 0xa22b5u);")
    wave = (lifted / "swd_funcs_004.c").read_text(encoding="utf-8")
    require_instruction(wave, 0x45c4c, "r2 = r0;")
    edits["swd_funcs_022.c"].update(dict.fromkeys((0xa2312, 0xa231a), ""))

    for slot, displacement, register, slot_load, load, call in CONSOLE_READS:
        suffix = (slot - SWD_GOT_BASE) & MASK
        originals = ((displacement, f"{register} = {suffix:#x}u;"),
                     (slot_load, f"r3 = LD32((r5 + {register}));"),
                     (load, "r3 = LD32((r3 + 0x0u));"))
        for pc, statement in originals:
            require_instruction(console, pc, statement)
        edits[CONSOLE_SOURCE][displacement] = "r1 = 0u;" if register == "r1" else ""
        edits[CONSOLE_SOURCE][slot_load] = ""
        native_invocation(console, edits[CONSOLE_SOURCE], names[slot], load, call)

    function_slots = {slot: record.target for slot, record in got.items()
                      if record.kind == "FUNCTION" and record.target in functions}
    field_literals = {(slot - SWD_GOT_BASE) & MASK: got[slot].target for slot in names}
    fn_literals = {(slot - SWD_GOT_BASE) & MASK: target for slot, target in function_slots.items()}
    live_function_slots = set()
    old_fields = ({offset for target, slot in fields.items() for offset in range(target, target + got[slot].size, 4)}
                  | field_literals.keys() | names.keys())

    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        updated = replace_instructions(source, edits.get(path.name, {}))
        if path.name in edits:
            lines = updated.splitlines(keepends=True)
            numbered = ((i, line.rstrip("\n")) for i, line in enumerate(lines, 1))
            for function, _, _, body in function_bodies(numbered):
                setups = {}
                for i, (_, line) in enumerate(body):
                    if match := SETUP.fullmatch(COMMENT.sub("", line).strip()):
                        original = int(match[1] or match[2], 16)
                        if original in (fields.keys() | functions.keys() if match[1]
                                        else field_literals.keys() | fn_literals.keys()):
                            setups[i] = original
                if setups:
                    unused = dead_setups([line for _, line in body], setups)
                    active = {setups[i] for i in setups.keys() - unused}
                    if active.intersection(old_fields):
                        raise ValueError(f"Remaining menu field address in {function}: {sorted(active & old_fields)}")
                    for i in unused:
                        lines[body[i][0] - 1] = ""
            updated = "".join(lines).replace('#include "swd_decls.h"\n',
                                             '#include "swd_decls.h"\n#include "swd_menu_callbacks.h"\n', 1)
        code = COMMENT.sub("", updated)
        numbers = {int(text, 16) for text in re.findall(r"\b0x([0-9a-f]+)u\b", code)}
        if references := old_fields & numbers:
            raise ValueError(f"Remaining menu field literal in {path.name}: {sorted(references)}")
        encoded = {int(text, 16) for text in re.findall(r"=\s*\(?B \+ (0x[0-9a-f]+)u", code)}
        live_function_slots.update(slot for slot, target in function_slots.items()
                                   if slot in numbers or ((slot - SWD_GOT_BASE) & MASK) in numbers
                                   or target in encoded)
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    banner = "// Generated by port_menu_callbacks.py from the pinned release.\n"
    storage = [f"const rc_func* {name}{'[8]' if slot in MENU_TABLES else ''};" for slot, name in names.items()]
    declarations = [f"extern {declaration}" for declaration in storage]
    declarations.extend(f"extern const rc_func {name};" for _, name in functions.values())
    header = banner + '#pragma once\n\n#include "rc_runtime.h"\n\n' + "\n".join(declarations) + "\n"
    definitions = storage
    definitions.extend(f"const rc_func {name} = {{{target:#x}u, {function}, 0}};"
                       for target, (function, name) in functions.items())
    source = banner + '#include "swd_decls.h"\n#include "swd_menu_callbacks.h"\n\n' + "\n".join(definitions) + "\n"
    write_changed(lifted / "swd_menu_callbacks.h", header.encode("utf-8"))
    write_changed(lifted / "swd_menu_callbacks.c", source.encode("utf-8"))
    retired_functions = {slot for slot, target in function_slots.items()
                         if slot not in live_function_slots and refs[target] == {slot}}
    print(f"{len(MENU_HANDLER_SLOTS)} native menu handlers, {len(MENU_TABLES)} callback tables, "
          f"{len(retired_functions)} retired menu function words")
    return ({(addr, got[slot].size) for addr, slot in fields.items()}
            | {(slot, 4) for slot in names.keys() | retired_functions})
