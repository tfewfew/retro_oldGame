"""Lower the menu's selected handlers to native callback objects."""

from collections import defaultdict
import re

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_scalar_globals import SETUP, dead_setups
from port_static_branches import read_word
from scan_layouts import function_bodies
from source_inputs import SWD_GOT_BASE, write_changed


MENU_HANDLER_SLOTS = (0xe0470, 0xe0474, 0xe0480, 0xe0484, 0xe0488, 0xe048c, 0xe04b0, 0xe04b8)
MOUSE_LOAD = 0x9f584
MOUSE_CALL = 0x9f586
# Console30 keeps the GOT base in r5 across the callback and resumes at
# internal labels. The general trace cannot recover r5 at every resume.
CONSOLE_READS = (
    (0xe0474, 0x9f5b6, "r3", 0x9f5b8, 0x9f5ba, 0x9f5bc),
    (0xe0480, 0x9f656, "r3", 0x9f658, 0x9f65a, 0x9f65c),
    (0xe0484, 0x9f670, "r3", 0x9f672, 0x9f674, 0x9f676),
    (0xe0488, 0x9f68a, "r1", 0x9f69a, 0x9f69c, 0x9f69e),
    (0xe048c, 0x9f6b4, "r1", 0x9f6c4, 0x9f6c6, 0x9f6c8),
)
CONSOLE_SOURCE = "swd_funcs_021.c"


def callback_name(symbol):
    mangled = re.fullmatch(r"_Z(\d+)([a-zA-Z_]\w*)", symbol)
    if mangled is None:
        raise ValueError(f"Unexpected menu callback symbol {symbol}")
    return "swd_menu_" + mangled[2][:int(mangled[1])]


def menu_bindings(got):
    return {slot: "swd_" + got[slot].symbol for slot in MENU_HANDLER_SLOTS}


def menu_function_bindings(lifted):
    table = lifted / "swd_menu_callbacks.c"
    if not table.is_file():
        return {}
    return {int(entry, 16): name for name, entry in re.findall(
        r"^const rc_func (swd_menu_\w+) = \{(0x[0-9a-f]+)u, ", table.read_text(encoding="utf-8"), re.M)}


def require_console_instruction(source, pc, statement):
    pattern = rf"^  /\*{pc:x}\*/ (?:/\* =[0-9a-f]+ \*/ )?{re.escape(statement)}$"
    if not re.search(pattern, source, re.M):
        raise ValueError(f"Changed Console30 GOT reference at {pc:#x}")


def native_invocation(source, edits, native, load, call):
    callback = f"callback_{load:x}"
    ret = f"B + {call + 3:#x}u"
    require_console_instruction(source, call, f"{{ uint32_t t_ = r3; r14 = {ret}; CALLX(t_, {ret}); }}")
    edits[load] = (f"const rc_func* {callback} = {native}; "
                   f"r3 = {callback} ? B + {callback}->addr : 0u;")
    edits[call] = (f"r14 = {ret}; if ({callback}) {{ CALL({callback}->fn, r3, {ret}); }} "
                   f"else {{ CALLX(0u, {ret}); }}")


def port_menu_callbacks(db, module, lifted, got):
    names = menu_bindings(got)
    fields = {got[slot].target: slot for slot in names}
    refs = defaultdict(set)
    for address in module.initial:
        refs[read_word(module.initial, address, 4) - module.base].add(address)
    for target, slot in fields.items():
        if got[slot].size != 4 or read_word(module.initial, target, 4) or refs[target] != {slot}:
            raise ValueError(f"Unexpected storage for {got[slot].symbol}")

    functions = {}
    edits = defaultdict(dict)
    console = (lifted / CONSOLE_SOURCE).read_text(encoding="utf-8")
    for addr, slot in fields.items():
        for file, pc, op, width, stored in db.execute("""
            SELECT f.file, m.pc, m.operation, m.width, m.stored_value
            FROM memory m JOIN functions f USING (function)
            WHERE m.origin = 'module' AND m.offset = ?
        """, (addr,)):
            if op == "LD32" and file == CONSOLE_SOURCE and pc == MOUSE_LOAD and got[slot].symbol == "fMouseSub":
                native_invocation(console, edits[file], names[slot], MOUSE_LOAD, MOUSE_CALL)
                continue
            match = re.fullmatch(r"module \+ (0x[0-9a-f]+)", stored or "")
            if op != "ST32" or width != 4 or match is None:
                raise ValueError(f"Unresolved menu callback {got[slot].symbol} at {pc:#x}")
            target = int(match[1], 16)
            function, symbol = module.entries[target]
            name = callback_name(symbol)
            functions[target] = (function, name)
            edits[file][pc] = f"{names[slot]} = &{name};"
    if len({name for _, name in functions.values()}) != len(functions) or MOUSE_LOAD not in edits[CONSOLE_SOURCE]:
        raise ValueError("Incomplete or ambiguous menu callback definitions")

    for slot, displacement, register, slot_load, load, call in CONSOLE_READS:
        suffix = (slot - SWD_GOT_BASE) & MASK
        originals = ((displacement, f"{register} = {suffix:#x}u;"),
                     (slot_load, f"r3 = LD32((r5 + {register}));"),
                     (load, "r3 = LD32((r3 + 0x0u));"))
        for pc, statement in originals:
            require_console_instruction(console, pc, statement)
        edits[CONSOLE_SOURCE][displacement] = "r1 = 0u;" if register == "r1" else ""
        edits[CONSOLE_SOURCE][slot_load] = ""
        native_invocation(console, edits[CONSOLE_SOURCE], names[slot], load, call)

    function_slots = {slot: record.target for slot, record in got.items()
                      if record.kind == "FUNCTION" and record.target in functions}
    field_literals = {(slot - SWD_GOT_BASE) & MASK: got[slot].target for slot in names}
    fn_literals = {(slot - SWD_GOT_BASE) & MASK: target for slot, target in function_slots.items()}
    live_function_slots = set()
    old_fields = fields.keys() | field_literals.keys() | names.keys()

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
    declarations = [f"extern const rc_func* {name};" for name in names.values()]
    declarations.extend(f"extern const rc_func {name};" for _, name in functions.values())
    header = banner + '#pragma once\n\n#include "rc_runtime.h"\n\n' + "\n".join(declarations) + "\n"
    definitions = [f"const rc_func* {name};" for name in names.values()]
    definitions.extend(f"const rc_func {name} = {{{target:#x}u, {function}, 0}};"
                       for target, (function, name) in functions.items())
    source = banner + '#include "swd_decls.h"\n#include "swd_menu_callbacks.h"\n\n' + "\n".join(definitions) + "\n"
    write_changed(lifted / "swd_menu_callbacks.h", header.encode("utf-8"))
    write_changed(lifted / "swd_menu_callbacks.c", source.encode("utf-8"))
    retired_functions = {slot for slot, target in function_slots.items()
                         if slot not in live_function_slots and refs[target] == {slot}}
    print(f"{len(fields)} native menu handlers and {len(retired_functions)} retired menu function words")
    return {(addr, 4) for addr in fields.keys() | names.keys() | retired_functions}
