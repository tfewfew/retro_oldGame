"""Replace the original rendering dispatch words with native function pointers."""

import re

from layout_ir import COMMENT, MASK
from port_events import replace_instructions
from port_static_branches import read_word
from scan_layouts import function_bodies
from source_inputs import SWD_GOT_BASE, write_changed


FX_TABLE_SLOT = 0xdf70c
FX_CALLBACK_SLOTS = range(0xdf710, 0xdf7ac, 4)
INIT = "swd_f_000352b4"
INIT_CALL = "r14 = B + 0x3554bu; CALL(swd_f_000352b4, B + 0x352b5u, B + 0x3554bu);"
DISPATCH_CALLS = ((0x3598e, 0x3599c, 0x359a4, 0x359a8, "r5", 0x359ab),
                  (0x35b1c, 0x35b2c, 0x35b34, 0x35b38, "r7", 0x35b3b))


def fx_bindings(got):
    names = {FX_TABLE_SLOT: "swd_fx_callbacks"}
    for slot in FX_CALLBACK_SLOTS:
        symbol = got[slot].symbol
        length, = re.match(r"_Z(\d+)", symbol).groups()
        stem = symbol[2 + len(length):][:int(length)]
        names[slot] = f"swd_fx_{stem}"
    return names


def port_fx_callbacks(db, module, lifted, got):
    table = got[FX_TABLE_SLOT]
    callbacks = {got[slot].target: slot for slot in FX_CALLBACK_SLOTS}
    if table.symbol != "FxTable" or table.size != 256 * 4 or len(callbacks) != len(FX_CALLBACK_SLOTS):
        raise ValueError("Unexpected FxTable shape")
    names = fx_bindings(got)
    addresses = {module.base + table.target: FX_TABLE_SLOT}
    addresses.update((module.base + target, slot) for target, slot in callbacks.items())
    references = {address for address in module.initial if read_word(module.initial, address, 4) in addresses}
    if (references != names.keys() or any(read_word(module.initial, slot, 4) != address
                                         for address, slot in addresses.items())
            or any(module.initial.get(address, 0) for address in range(table.target, table.target + table.size))):
        raise ValueError("Unexpected static reference to a blitter callback or nonzero FxTable")

    entries = {}
    for offset, value, width in db.execute("""
        SELECT offset, stored_value, width FROM memory
        WHERE function = ? AND origin = 'module' AND mode = 'write' ORDER BY pc
    """, (INIT,)):
        if width != 4 or not table.target <= offset < table.target + table.size or (offset - table.target) % 4:
            raise ValueError(f"Unexpected FxTable initializer store at {offset:#x}")
        match = re.fullmatch(r"module \+ (0x[0-9a-f]+)", value or "")
        target = int(match[1], 16) if match else 0
        index = (offset - table.target) // 4
        if target not in callbacks or index in entries:
            raise ValueError(f"Unexpected FxTable initializer value {value} at index {index}")
        entries[index] = target
    if len(entries) != 51 or set(entries.values()) != callbacks.keys():
        raise ValueError("Unexpected set of FxTable initializer entries")

    declarations = [f"static const rc_func {names[slot]} = {{{target:#x}u, swd_f_{target & ~1:08x}, 0}};"
                    for target, slot in callbacks.items()]
    declarations += ["", "static const rc_func* const swd_fx_callbacks[256] = {"]
    declarations += [f"    [{index:#x}] = &{names[callbacks[target]]}," for index, target in sorted(entries.items())]
    declarations += ["};", ""]
    changes = {0x35546: "r14 = B + 0x3554bu;"}
    for displacement, address, load, call, index, resume in DISPATCH_CALLS:
        changes.update(dict.fromkeys((displacement, address, load), ""))
        continuation = f"B + {resume:#x}u"
        changes[call] = (f"{{ const rc_func* callback = {index} < sizeof(swd_fx_callbacks) / sizeof(*swd_fx_callbacks) "
                         f"? swd_fx_callbacks[{index}] : 0; "
                         f"r14 = {continuation}; "
                         f"if (callback) {{ CALL(callback->fn, B + callback->addr, {continuation}); }} "
                         f"else {{ CALLX(0u, {continuation}); }} }}")

    stale_addresses = set(names) | {table.target, *((slot - SWD_GOT_BASE) & MASK for slot in names)}
    stale = re.compile(r"\b0x(?:" + "|".join(f"{value:x}" for value in sorted(stale_addresses)) + r")u\b")
    callback_literal = re.compile(r"=\s*\(B \+ 0x(?:" + "|".join(f"{target:x}" for target in sorted(callbacks))
                                  + r")u\)")
    for path in sorted(lifted.glob("swd_funcs_*.c")):
        source = path.read_text(encoding="utf-8")
        updated = source
        if INIT_CALL in source:
            lines = source.splitlines(keepends=True)
            _, _, start, body = next(item for item in function_bodies(iter(enumerate(source.splitlines(), 1)))
                                     if item[0] == INIT)
            end = start + len(body) + 1
            lines[start - 2:end] = ["\n".join(declarations) + "\n"]
            updated = replace_instructions("".join(lines), changes)
        # ViewMissionCalc adds this same numeric literal to its own PC to
        # reach mission state at 0x193c78. It never addresses the GOT word.
        mission_addend = "  /*b4522*/ /* =b456c */ r3 = 0xdf74cu;\n"
        mission_base = "  /*b4528*/ r3 = r3 + (B + 0xb452cu);\n"
        code = updated.replace(mission_addend, "") if mission_base in updated else updated
        code = COMMENT.sub("", code)
        if stale.search(code) or callback_literal.search(code) or INIT in code:
            raise ValueError(f"Remaining FxTable address or initializer in {path.name}")
        if updated != source:
            write_changed(path, updated.encode("utf-8"))

    for name in ("swd_decls.h", "swd_table.c"):
        path = lifted / name
        source = path.read_text(encoding="utf-8")
        lines = [line for line in source.splitlines(keepends=True) if INIT not in line]
        if len(lines) + 1 != len(source.splitlines()):
            raise ValueError(f"Unexpected FxTable initializer declaration count in {name}")
        write_changed(path, "".join(lines).encode("utf-8"))
    print(f"FxTable and {len(callbacks)} native blitter callbacks across {len(entries)} entries")
    return {(table.target, table.size), *((slot, 4) for slot in names)}
