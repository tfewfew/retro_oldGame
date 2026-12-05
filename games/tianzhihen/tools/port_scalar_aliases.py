"""Find copies of scalar addresses in registers and private frame slots."""

from collections import defaultdict
import re

from layout_ir import MASK, apply_instruction, instructions, trace
from port_got_frames import private_frame


REGISTER_COPY = re.compile(r"r\d+ = (r\d+);")
STACK_SAVE = re.compile(r"ST32\(\(r13 \+ 0x[0-9a-f]+u\), r\d+\);")
STACK_RESTORE = re.compile(r"r\d+ = LD32\(\(r13 \+ 0x[0-9a-f]+u\)\);")


def scalar_address(value, targets, displacements):
    if value is None:
        return None
    if value.terms == (("module", 1),):
        return targets.get(value.offset)
    if not value.terms:
        return displacements.get(value.offset & MASK)
    return None


def address_aliases(module, entry, entries, body, targets, displacements):
    code, labels = instructions(body)
    frame = private_frame(code, labels, body, entries, entry)
    blocks = trace(code, labels, module.imports, frame=frame)
    stack_accesses = defaultdict(list)
    aliases = {}

    for start, (end, incoming) in blocks.items():
        if incoming is None:
            continue
        state = incoming.copy()
        for step in code[start:end]:
            if copy := REGISTER_COPY.fullmatch(step.text):
                value = state.registers.get(copy[1])
                if symbol := scalar_address(value, targets, displacements):
                    aliases[step.line] = symbol

            def record(kind, op, args, current):
                if frame is None or kind != "memory":
                    return
                mode, width, _, _, address, stored = args
                if address is not None and address.terms == (("sp", 1),):
                    offset = address.offset
                    value = current.stack.get(offset) if mode == "read" else stored
                    stack_accesses[offset].append((step.line, step.text, op, width, value))

            state = apply_instruction(step, state, module.imports, record, frame=frame)

    # Treat the whole frame word as private storage. A spill can be removed
    # only when every overlapping access uses the same address and no path
    # reads before the address has been saved.
    removed_stores = set()
    for offset, accesses in stack_accesses.items():
        words = {value for _, _, _, _, value in accesses}
        if len(words) != 1 or not any(op == "ST32" for _, _, op, _, _ in accesses):
            continue
        value, = words
        symbol = scalar_address(value, targets, displacements)
        if not symbol:
            continue
        if any(other != offset and other < offset + 4 and any(other + width > offset for _, _, _, width, _ in uses)
               for other, uses in stack_accesses.items()):
            continue
        if any(width != 4 or not (STACK_SAVE if op == "ST32" else STACK_RESTORE).fullmatch(text)
               for _, text, op, width, _ in accesses):
            continue
        removed_stores.update(line for line, _, op, _, _ in accesses if op == "ST32")
        aliases.update((line, symbol) for line, _, op, _, _ in accesses if op == "LD32")
    return aliases, removed_stores
