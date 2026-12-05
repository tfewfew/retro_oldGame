"""Find copies of scalar addresses in registers and private frame slots."""

from collections import defaultdict
import re

from layout_ir import MASK, apply_instruction, instructions, trace
from port_got_frames import private_frame


REGISTER_COPY = re.compile(r"r\d+ = (r\d+);")
STACK_WORD = r"(?:r13|\(r13 \+ 0x[0-9a-f]+u\))"
STACK_SAVE = re.compile(rf"ST32\({STACK_WORD}, r\d+\);")
STACK_RESTORE = re.compile(rf"r\d+ = LD32\({STACK_WORD}\);")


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

    # Compilers reuse a frame word for multiple values. Remove a spill only
    # when every use of the word has a known value and a full-word access.
    # An unknown value can be a join between the deleted store and another
    # path, so no store to that word can be removed in that case.
    removed_stores = set()
    for offset, accesses in stack_accesses.items():
        if any(other != offset and other < offset + 4 and any(other + width > offset for _, _, _, width, _ in uses)
               for other, uses in stack_accesses.items()):
            continue
        if any(value is None or width != 4 or not (STACK_SAVE if op == "ST32" else STACK_RESTORE).fullmatch(text)
               for _, text, op, width, value in accesses):
            continue
        saved = {value for _, _, op, _, value in accesses if op == "ST32"}
        for line, _, op, _, value in accesses:
            if value not in saved or not (symbol := scalar_address(value, targets, displacements)):
                continue
            if op == "ST32":
                removed_stores.add(line)
            else:
                aliases[line] = symbol
    return aliases, removed_stores
