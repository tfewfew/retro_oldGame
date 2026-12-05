"""Recognize caller-local spills that cannot alias indirect game stores."""

import re

from layout_ir import Address, COMMENT, OPERATION, evaluate, expression, split_arguments


STACK_NAMES = re.compile(r"\b(?:r13|a_|w_)\b")
STACK_OPERAND = re.compile(r"\b(?:r13|a_)(?: [+-] \d+u| [+-] 0x[0-9a-f]+u)?\b")
STACK_MOVE = re.compile(
    r"(?:uint8_t \*(?:a_|w_) = \(?r13(?: [+-] (?:0x[0-9a-f]+|\d+)u)?\)?;"
    r"|r13 = (?:w_|r13 [+-] (?:0x[0-9a-f]+|\d+)u);)"
)
LOCAL_DEQUE = re.compile(r"r0 = rc_memory_offset\(s, r13\)(?: \+ (?:0x[0-9a-f]+|\d+)u)?;")
R0 = re.compile(r"\br0\b")
DEQUE_CONSTRUCTOR = "swd_f_00036500"
DEQUE_BYTES = 0x28


def stack_operand(operand):
    # A stack cursor plus a literal can address a local, but cannot escape it.
    value = evaluate(expression(operand), {name: Address.root(name) for name in ("r13", "a_")})
    return value is not None and value.terms in ((("r13", 1),), (("a_", 1),))


def private_frame(code, labels, body, entries, entry):
    """Return audited stack-writing callees, or None for an exposed frame."""
    if not 0x31100 <= entry < 0x48944:
        return None
    indexed_lines = {step.line for step in code}
    if any(line not in indexed_lines and re.search(r"\bsp\b", COMMENT.sub("", text))
           for line, text in body):
        return None
    exposed = []
    calls = []
    for index, instruction in enumerate(code):
        statement = instruction.text
        if LOCAL_DEQUE.fullmatch(statement):
            exposed.append(index)
            continue
        for _, operation, arguments in instruction.actions:
            if operation in ("CALLX", "SVC", "UNSUP"):
                return None
            if operation == "CALL":
                if not re.fullmatch(r"B \+ 0x[0-9a-f]+u", arguments[-1]):
                    return None
                resume = int(arguments[-1][4:-1], 16) & ~1
                calls.append((index, arguments[0], resume))
        if not ("r13" in statement or "uint8_t *a_" in statement or "uint8_t *w_" in statement):
            continue
        for match in reversed(list(OPERATION.finditer(statement))):
            if match[1] in ("CALL", "EXIT"):
                continue
            operand = split_arguments(statement, match.end())[0]
            if STACK_OPERAND.search(operand) and stack_operand(operand):
                start = statement.index(operand, match.end())
                statement = statement[:start] + "0" + statement[start + len(operand):]
        if STACK_NAMES.search(STACK_MOVE.sub("", statement)):
            return None
    if entries - {entry, *(resume for _, _, resume in calls)}:
        return None
    if not exposed:
        return {}
    # The deque constructor writes its 0x28-byte destination and freshly
    # allocated buffers. Its returned alias must be overwritten locally.
    if len(exposed) != 1 or len(calls) != 1 or calls[0][1] != DEQUE_CONSTRUCTOR:
        return None
    start, (call_index, _, _) = exposed[0], calls[0]
    targets = set(labels.values())
    if (start >= call_index or not code[call_index].text.startswith("r14 = ")
            or any(start < target <= call_index for target in targets)
            or any(R0.search(step.text) or step.branches or not step.falls_through
                   for step in code[start + 1:call_index])):
        return None
    for index, step in enumerate(code[call_index + 1:], call_index + 1):
        if step.branches or not step.falls_through or (index > call_index + 1 and index in targets):
            break
        if R0.search(step.text):
            if (not re.search(r"\bif\b", step.text) and len(R0.findall(step.text)) == 1
                    and any(op == "set" and args[0] == "r0" for _, op, args in step.actions)):
                return {DEQUE_CONSTRUCTOR: DEQUE_BYTES}
            break
    return None
