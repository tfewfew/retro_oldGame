"""Conservative address tracing for the C emitted by droidlift."""
import ast
from collections import deque
from dataclasses import dataclass
from functools import lru_cache
import re

REGISTER = re.compile(r"(?:r(?:1[0-4]|[0-9])|[avwtrc][0-9]*_)")
REGISTER_REFERENCE = re.compile(r"\b" + REGISTER.pattern + r"\b")
INTEGER = re.compile(r"\b(0[xX][0-9a-fA-F]+|[0-9]+)[uUlL]+\b")
CAST = re.compile(r"\(\s*(?:u?int(?:8|16|32|64)_t|unsigned|int|size_t)\s*\)")
COMMENT = re.compile(r"/\*.*?\*/")
PC = re.compile(r"/\*([0-9a-f]+)\*/")
LABEL = re.compile(r"^\s*(L_[0-9a-f]+):")
BRANCH = re.compile(r"\bgoto (L_[0-9a-f]+)\b")
OPERATION = re.compile(r"\b(LDS?(?:8|16|32)|ST(?:8|16|32)|rc_(?:ld|st)(?:8|16|32|64)|STREX_|CALLX?|SVC|EXIT|UNSUP)(?:_WITH_OUTPUT)?\s*\(")
ASSIGNMENT = re.compile(r"(?<![\w.])(" + REGISTER.pattern + r")\s*=(?!=)\s*")
LITERAL = re.compile(r"/\*\s*=([0-9a-f]+)\s*\*/")
MASK = (1 << 32) - 1
VOLATILE = ("r0", "r1", "r2", "r3", "r12", "r14")
NATIVE_CONSTANTS = {"SWD_STREAM_SLOT_SIZE": 8}


def signed32(value):
    return ((value + (1 << 31)) & MASK) - (1 << 31)


@dataclass(frozen=True, slots=True)
class Address:
    offset: int = 0
    terms: tuple = ()

    @classmethod
    def root(cls, name):
        return cls(0, ((name, 1),))

    def add(self, other):
        terms = dict(self.terms)
        for name, factor in other.terms:
            terms[name] = signed32(terms.get(name, 0) + factor)
        return Address(signed32(self.offset + other.offset),
                       tuple(sorted((key, value) for key, value in terms.items() if value)))

    def scale(self, factor):
        return Address(signed32(self.offset * factor),
                       tuple((name, value) for name, coefficient in self.terms
                             if (value := signed32(coefficient * factor))))

    def text(self):
        terms = [name if factor == 1 else f"{factor}*{name}" for name, factor in self.terms]
        if self.offset or not terms:
            terms.append(f"{'-' if self.offset < 0 else ''}0x{abs(self.offset):x}")
        return " + ".join(terms)


@lru_cache(maxsize=32768)
def expression(text):
    cleaned = INTEGER.sub(r"\1", CAST.sub("", text)).strip()
    try:
        return ast.parse(cleaned, mode="eval").body
    except (ValueError, SyntaxError):
        return None


def evaluate(node, registers, read=None):
    if isinstance(node, ast.Constant) and type(node.value) is int:
        return Address(signed32(node.value))
    if isinstance(node, ast.Name):
        if node.id in NATIVE_CONSTANTS:
            return Address(NATIVE_CONSTANTS[node.id])
        return registers.get(node.id)
    if isinstance(node, ast.UnaryOp):
        value = evaluate(node.operand, registers, read)
        if value is not None:
            if isinstance(node.op, ast.Invert):
                return value.scale(-1).add(Address(-1))
            if isinstance(node.op, ast.USub):
                return value.scale(-1)
        return None
    if isinstance(node, ast.BinOp):
        left = evaluate(node.left, registers, read)
        right = evaluate(node.right, registers, read)
        if left is None or right is None:
            return None
        if isinstance(node.op, ast.Add):
            return left.add(right)
        if isinstance(node.op, ast.Sub):
            return left.add(right.scale(-1))
        if isinstance(node.op, ast.Mult):
            if not left.terms:
                return right.scale(left.offset)
            if not right.terms:
                return left.scale(right.offset)
        if isinstance(node.op, ast.LShift) and not right.terms and 0 <= right.offset < 32:
            return left.scale(1 << right.offset)
        if not left.terms and not right.terms:
            if isinstance(node.op, ast.BitAnd):
                return Address(signed32(left.offset & right.offset))
            if isinstance(node.op, ast.BitOr):
                return Address(signed32(left.offset | right.offset))
            if isinstance(node.op, ast.BitXor):
                return Address(signed32(left.offset ^ right.offset))
        if isinstance(node.op, ast.BitOr) and not right.terms and right.offset == 1:
            if left.terms == (("module", 1),):
                return Address(left.offset | 1, left.terms)
        return None
    if isinstance(node, ast.Call) and isinstance(node.func, ast.Name):
        name = node.func.id
        if name == "rc_memory_offset" and len(node.args) == 2:
            return evaluate(node.args[1], registers, read)
        if name == "SWD_STATIC_IMPORT_ADDR" and len(node.args) == 1:
            return evaluate(node.args[0], registers, read)
        if name == "SWD_HOST_IMPORT_ADDR" and len(node.args) == 1 and isinstance(node.args[0], ast.Name):
            return Address.root(f"import[{node.args[0].id}]")
        if name == "ADDS" and len(node.args) == 3:
            args = [evaluate(arg, registers, read) for arg in node.args]
            if all(arg is not None for arg in args):
                return args[0].add(args[1]).add(args[2])
        if read is not None and name in ("LD32", "rc_ld32"):
            address = evaluate(node.args[-1], registers, read)
            return read(address) if address is not None else None
    return None


def split_arguments(text, start):
    """Read a macro invocation, leaving the caller to examine nested invocations."""
    depth = 0
    first = start
    arguments = []
    for pos in range(start, len(text)):
        character = text[pos]
        if character == "(":
            depth += 1
        elif character == ")":
            if depth == 0:
                return arguments + [text[first:pos].strip()]
            depth -= 1
        elif character == "," and depth == 0:
            arguments.append(text[first:pos].strip())
            first = pos + 1
    raise ValueError(f"Unterminated invocation in {text!r}")


def assignment_rhs(text, start):
    depth = 0
    for pos in range(start, len(text)):
        character = text[pos]
        if character in "([":
            depth += 1
        elif character in ")]":
            depth -= 1
        elif depth == 0 and character in ";,}":
            return text[start:pos].strip()
    return text[start:].strip()


@dataclass(slots=True)
class Instruction:
    pc: int | None
    line: int
    text: str
    actions: tuple
    branches: tuple
    falls_through: bool
    literal: int | None


def instructions(lines):
    labels = {}
    code = []
    for number, line in lines:
        if match := LABEL.match(line):
            labels[match[1]] = len(code)
        anchor = PC.search(line)
        text = re.sub(r"\bsp\b", "r13", COMMENT.sub("", line)).strip()
        if not anchor and not (OPERATION.search(text) or labels and BRANCH.search(text)):
            continue
        pc = int(anchor[1], 16) if anchor else None
        literal = LITERAL.search(line)
        actions = []
        # An access on the right side sees the original value of its destination.
        for match in ASSIGNMENT.finditer(text):
            rhs = assignment_rhs(text, match.end())
            actions.append((match.end() + len(rhs), "set", (match[1], rhs)))
        for match in OPERATION.finditer(text):
            args = split_arguments(text, match.end())
            if match[0].startswith("CALL_WITH_OUTPUT"):
                args = args[:3]
            actions.append((match.start(), match[1], tuple(args)))
        actions.sort(key=lambda item: item[0])
        conditional = text.startswith("if ")
        terminates = not conditional and (
            text.startswith("switch ") or BRANCH.search(text) or
            any(op in ("EXIT", "UNSUP") for _, op, _ in actions)
        )
        code.append(Instruction(pc, number, text, tuple(actions), tuple(BRANCH.findall(text)),
                                not terminates, int(literal[1], 16) if literal else None))
    return code, labels


def memory_operation(operation, args):
    if operation == "STREX_":
        return "compare_exchange", int(re.search(r"\d+", args[0])[0]) // 8, False, args[1]
    if operation in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP", "set"):
        return None
    width = int(re.search(r"\d+", operation)[0]) // 8
    write = operation.startswith(("ST", "rc_st"))
    return "write" if write else "read", width, operation.startswith("LDS"), args[0]


@dataclass(slots=True)
class State:
    registers: dict
    stack: dict

    def copy(self):
        return State(dict(self.registers), dict(self.stack))

    def meet(self, other):
        registers = {key: value for key, value in self.registers.items()
                     if other.registers.get(key) == value}
        stack = {key: value for key, value in self.stack.items()
                 if other.stack.get(key) == value}
        return State(registers, stack)


def stack_offset(address):
    return address.offset if address is not None and address.terms == (("sp", 1),) else None


def forget_aliased_words(state, frame, write_start=None, write_size=0):
    top = stack_offset(state.registers.get("r13")) if frame else None
    if top is None:
        state.stack.clear()
        return
    state.stack = {offset: value for offset, value in state.stack.items()
                   if top <= offset and offset + 4 <= 0
                   and (write_start is None or offset + 4 <= write_start
                        or offset >= write_start + write_size)}


def apply_instruction(instruction, state, imports, emit=None, frame=None):
    before = state.copy() if instruction.text.startswith("if ") else None

    def read_address(address):
        offset = stack_offset(address)
        if offset is not None and offset in state.stack:
            return state.stack[offset]
        if address.terms == (("module", 1),) and address.offset in imports:
            return Address.root(f"import[{imports[address.offset]}]")
        text = address.text()
        if len(text) < 160 and text.count("load[") < 2:
            return Address.root(f"load[{text}]")
        return None

    def value(text):
        return evaluate(expression(text), state.registers, read_address)

    locals_used = []
    for _, operation, args in instruction.actions:
        if operation == "set":
            register, rhs = args
            result = value(rhs)
            if result is None:
                state.registers.pop(register, None)
            else:
                state.registers[register] = result
            if register.endswith("_"):
                locals_used.append(register)
            continue
        if operation in ("CALL", "CALLX", "SVC"):
            if emit is not None:
                emit("call", operation, args, state)
            call = frame.get(args[0]) if frame is not None and operation == "CALL" else None
            location = stack_offset(state.registers.get("r0")) if call else None
            if call and location is not None:
                forget_aliased_words(state, True, location, call)
            else:
                # Unknown callees can also write the caller's outgoing stack arguments.
                state.stack.clear()
            for register in VOLATILE:
                state.registers.pop(register, None)
            site = f"{instruction.pc:x}" if instruction.pc is not None else f"line{instruction.line}"
            state.registers["r0"] = Address.root(f"return@{site}")
            continue
        if operation in ("EXIT", "UNSUP"):
            if emit is not None:
                emit("exit", operation, args, state)
            continue
        mode, width, sign, source = memory_operation(operation, args)
        address = value(source)
        stored = value(args[-1]) if mode != "read" else None
        if emit is not None:
            emit("memory", operation, (mode, width, sign, source, address, stored), state)
        if mode != "read":
            offset = stack_offset(address)
            if offset is None:
                if address is None or address.terms != (("module", 1),):
                    forget_aliased_words(state, frame is not None)
            else:
                for remembered in tuple(state.stack):
                    if remembered < offset + width and offset < remembered + 4:
                        del state.stack[remembered]
                if mode == "write" and width == 4 and stored is not None:
                    state.stack[offset] = stored
    for register in locals_used:
        state.registers.pop(register, None)
    return state if before is None else state.meet(before)


def trace(code, labels, imports, frame=None):
    """Infer entry states per basic block, joining conflicting paths as unknown."""
    if not code:
        return {}
    heads = {0, *(index for index in labels.values() if index < len(code))}
    for index, step in enumerate(code[:-1]):
        if step.branches or not step.falls_through:
            heads.add(index + 1)
    heads = sorted(heads)
    end = dict(zip(heads, heads[1:] + [len(code)]))
    start = State({"B": Address.root("module"), "r13": Address.root("sp"),
                   **{f"r{i}": Address.root(f"arg{i}") for i in range(4)},
                   **{f"r{i}": Address.root(f"entry-r{i}") for i in range(4, 13)}}, {})
    incoming = {0: start}
    work = deque([0])
    while work:
        head = work.popleft()
        state = incoming[head].copy()
        for step in code[head:end[head]]:
            state = apply_instruction(step, state, imports, frame=frame)
        last = code[end[head] - 1]
        targets = {labels[branch] for branch in last.branches
                   if branch in labels and labels[branch] < len(code)}
        if last.falls_through and end[head] < len(code):
            targets.add(end[head])
        for successor in sorted(targets):
            previous = incoming.get(successor)
            merged = state if previous is None else previous.meet(state)
            if merged != previous:
                incoming[successor] = merged
                work.append(successor)
    return {head: (end[head], incoming.get(head)) for head in heads}
