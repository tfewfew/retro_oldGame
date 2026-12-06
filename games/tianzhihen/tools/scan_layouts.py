"""Index the checked-in lifted memory accesses and calls without reading an ELF."""
import argparse
from collections import Counter, defaultdict
from dataclasses import dataclass, field
import json
from pathlib import Path
import re
import shutil
import sqlite3
import subprocess

from layout_ir import (Address, OPERATION, REGISTER_REFERENCE, State, apply_instruction,
                       evaluate, expression, instructions, trace)
from port_got_frames import private_frame


CPP = Path(__file__).resolve().parents[1] / "src/main/cpp"
FUNCTION = re.compile(
    r"^(?:static )?void (\w+_f_([0-9a-f]+)(?:_body)?)\(rc_state \*s(?:, \w+ \*?\w+)?\) \{$",
)
TYPED_FUNCTION = re.compile(r"^(?:static )?void (\w+)\(rc_state \*s(?:, [^)]*)?\)(?: \{)?$")
LIFTED_BLOCK = re.compile(r"^L_([0-9a-f]+): RC_BLOCK\(")
ORIGINAL_ENTRY = re.compile(r"\w+_f_([0-9a-f]+)(?:_\w+)?$")
ENTRY = re.compile(r'\{(0x[0-9a-f]+)u, (\w+), (?:"([^"]*)"|0)\}')
IMAGE = re.compile(r'\{"([^"]+)", (0x[0-9a-f]+), (0x[0-9a-f]+), [^\n]+? (\w+)_contents,')
SECTION = re.compile(r"constexpr (?:Static\w+ |std::uint8_t )(\w+)\[\] = \{\n(.*?)\n\};", re.S)
BYTES = re.compile(r"\{(0x[0-9a-f]+), (\w+_data_\d+)\}")
IMPORT = re.compile(r'\{(0x[0-9a-f]+), (0x[0-9a-f]+), "([^"]+)", (false|true)\}')
EXPORT = re.compile(r'\{"([^"]+)", (0x[0-9a-f]+), (false|true)\}')

SCHEMA = """
CREATE TABLE modules (module TEXT PRIMARY KEY, soname TEXT, base INTEGER, size INTEGER);
CREATE TABLE imports (module TEXT, offset INTEGER, addend INTEGER, symbol TEXT, weak INTEGER,
    PRIMARY KEY (module, offset));
CREATE TABLE exports (module TEXT, offset INTEGER, symbol TEXT, is_function INTEGER);
CREATE TABLE functions (function TEXT PRIMARY KEY, module TEXT, offset INTEGER, symbol TEXT,
    file TEXT, line INTEGER);
CREATE TABLE entry_points (module TEXT, offset INTEGER, function TEXT, symbol TEXT,
    PRIMARY KEY (module, offset));
CREATE TABLE memory (function TEXT, pc INTEGER, line INTEGER, operation TEXT, mode TEXT,
    width INTEGER, signed INTEGER, raw_address TEXT, reach TEXT, origin TEXT, address TEXT,
    root TEXT, offset INTEGER, syntactic_offset INTEGER, literal_pool INTEGER,
    global_symbol TEXT, initial_word INTEGER, stored_value TEXT);
CREATE TABLE control (function TEXT, pc INTEGER, line INTEGER, operation TEXT, reach TEXT,
    target_expression TEXT, target TEXT, callee TEXT, target_symbol TEXT, target_import TEXT,
    resume_expression TEXT, arg0 TEXT, arg1 TEXT, arg2 TEXT, arg3 TEXT, sp TEXT, stack_words TEXT);
CREATE INDEX memory_function ON memory (function, pc);
CREATE INDEX memory_global ON memory (global_symbol);
CREATE INDEX control_callee ON control (callee);
CREATE INDEX exports_symbol ON exports (symbol);
CREATE TABLE demangled (symbol TEXT PRIMARY KEY, name TEXT);
CREATE VIEW initial_symbol_candidates AS
    SELECT m.function, m.pc, m.offset AS slot, e.module AS target_module, e.offset AS target_offset,
        e.symbol, e.is_function
    FROM memory m JOIN modules base
        ON m.initial_word >= base.base AND m.initial_word < base.base + base.size
    JOIN exports e ON e.module = base.module AND e.offset = m.initial_word - base.base
    WHERE m.mode = 'read' AND m.origin = 'module';
CREATE VIEW argument_fields AS
    SELECT function, root AS argument, offset, width, signed, mode, COUNT(*) AS sites
    FROM memory WHERE origin = 'argument'
    GROUP BY function, argument, offset, width, signed, mode;
CREATE VIEW direct_argument_flows AS
    SELECT c.function AS caller, c.pc, c.callee, f.argument, f.offset, f.width, f.mode,
        CASE f.argument WHEN 'arg0' THEN c.arg0 WHEN 'arg1' THEN c.arg1
            WHEN 'arg2' THEN c.arg2 WHEN 'arg3' THEN c.arg3 END AS caller_value
    FROM control c JOIN argument_fields f ON f.function = c.callee
    WHERE c.operation IN ('CALL', 'CALLX');
"""


def number(text):
    return int(text, 16)


@dataclass
class Module:
    name: str
    soname: str
    base: int
    size: int
    imports: dict = field(default_factory=dict)
    globals: dict = field(default_factory=dict)
    entries: dict = field(default_factory=dict)
    initial: dict = field(default_factory=dict)

    def initial_word(self, offset):
        values = [self.initial.get(offset + i) for i in range(4)]
        return int.from_bytes(bytes(values), "little") if None not in values else None


def catalog(db, image_path=CPP / "static_images.cpp", lifted=CPP / "lifted"):
    text = image_path.read_text(encoding="utf-8")
    sections = dict(SECTION.findall(text))
    modules = {}
    for soname, base, size, name in IMAGE.findall(text):
        module = Module(name, soname, number(base), number(size))
        modules[name] = module
        db.execute("INSERT INTO modules VALUES (?, ?, ?, ?)",
                   (name, soname, module.base, module.size))
        for offset, addend, symbol, weak in IMPORT.findall(sections.get(name + "_imports", "")):
            module.imports[number(offset)] = symbol
            db.execute("INSERT INTO imports VALUES (?, ?, ?, ?, ?)",
                       (name, number(offset), number(addend), symbol, weak == "true"))
        export_data = sections.get(name + "_exports")
        if export_data is None:
            export_data = (lifted / f"{name}_static_symbols.txt").read_text(encoding="utf-8")
        for symbol, address, is_function in EXPORT.findall(export_data):
            offset = number(address) - module.base
            db.execute("INSERT INTO exports VALUES (?, ?, ?, ?)",
                       (name, offset, symbol, is_function == "true"))
            if is_function == "false":
                module.globals.setdefault(offset, []).append(symbol)
        for offset, key in BYTES.findall(sections[name + "_contents"]):
            data = re.findall(r"0x([0-9a-f]{2})\b", sections[key])
            module.initial.update(enumerate(map(number, data), number(offset)))
        for offset, function, symbol in ENTRY.findall(
                (lifted / f"{name}_table.c").read_text(encoding="utf-8")):
            module.entries[number(offset)] = (function, symbol or None)
            db.execute("INSERT INTO entry_points VALUES (?, ?, ?, ?)",
                       (name, number(offset), function, symbol or None))
    return modules


def function_bodies(lines):
    for line_number, text in lines:
        match = FUNCTION.match(text) or TYPED_FUNCTION.match(text)
        if not match:
            continue
        body = []
        for body_number, statement in lines:
            if statement == "}":
                break
            body.append((body_number, statement))
        if match.re == FUNCTION:
            yield match[1], number(match[2]), line_number, body
            continue
        for _, statement in body:
            if entry := LIFTED_BLOCK.match(statement):
                yield match[1], number(entry[1]), line_number, body
                break
        else:
            if entry := ORIGINAL_ENTRY.fullmatch(match[1]):
                yield match[1], number(entry[1]), line_number, body


def classify(address):
    if address is None:
        return "unresolved", None
    if not address.terms:
        return "constant", None
    if len(address.terms) != 1 or address.terms[0][1] != 1:
        return "indexed", None
    root = address.terms[0][0]
    if root == "module":
        return "module", root
    if root == "sp":
        return "stack", root
    if root.startswith("arg"):
        return "argument", root
    if root.startswith(("load[", "import[")):
        return "dereference", root
    return "register", root


def display(address):
    return address.text() if address is not None else None


def evaluate_target(raw, state):
    return evaluate(expression(raw), state.registers)


def target_details(module, op, args, state):
    raw = args[1] if op == "CALL" else args[0]
    target = evaluate_target(raw, state)
    callee = args[0] if op == "CALL" else None
    symbol = None
    binding = None
    if op in ("CALL", "CALLX", "EXIT") and target is not None:
        if target.terms == (("module", 1),):
            callee, symbol = module.entries.get(target.offset, (callee, None))
            if symbol and symbol.endswith("@plt"):
                binding = symbol.removesuffix("@plt")
        elif target.offset == 0 and len(target.terms) == 1:
            root, factor = target.terms[0]
            if factor == 1 and root.startswith("import["):
                binding = root.removeprefix("import[").removesuffix("]")
    resume = args[-1] if op in ("CALL", "CALLX", "SVC") else None
    return raw, display(target), callee, symbol, binding, resume


def scan_function(db, module, name, body, frame=None):
    code, labels = instructions(body)
    if frame is not None:
        entries, entry = frame
        frame = private_frame(code, labels, body, entries, entry)
    blocks = trace(code, labels, module.imports, frame=frame)
    memory = []
    control = []
    seen = Counter()
    for start, (end, incoming) in blocks.items():
        reach = "entry" if incoming is not None else "unreached"
        state = incoming.copy() if incoming is not None else State({"B": Address.root("module")}, {})
        for step in code[start:end]:
            step_reach = reach if step.pc is not None else "unanchored"

            def emit(kind, operation, args, current):
                seen[operation] += 1
                if kind == "memory":
                    mode, width, sign, raw, address, stored = args
                    origin, root = classify(address)
                    offset = address.offset if address is not None else None
                    syntax = None
                    if address is None:
                        raw_registers = {reg.group(): Address.root(reg.group())
                                         for reg in REGISTER_REFERENCE.finditer(raw)}
                        raw_registers["B"] = Address.root("module")
                        syntax = evaluate(expression(raw), raw_registers)
                    slot = origin == "module"
                    symbol = (module.imports.get(offset) or
                              "|".join(module.globals.get(offset, ()))) if slot else None
                    initial = module.initial_word(offset) if slot and width == 4 else None
                    memory.append((name, step.pc, step.line, operation, mode, width, sign,
                                   raw, step_reach, origin, display(address), root, offset,
                                   syntax.offset if syntax is not None else None, step.literal,
                                   symbol or None, initial, display(stored)))
                else:
                    registers = current.registers
                    stack = json.dumps({offset: value.text() for offset, value in current.stack.items()},
                                       sort_keys=True) if current.stack else None
                    control.append((name, step.pc, step.line, operation, step_reach,
                                    *target_details(module, operation, args, current),
                                    *(display(registers.get(f"r{i}")) for i in range(4)),
                                    display(registers.get("r13")), stack))

            state = apply_instruction(step, state, module.imports, emit, frame)
    db.executemany("INSERT INTO memory VALUES (" + ",".join("?" * 18) + ")", memory)
    db.executemany("INSERT INTO control VALUES (" + ",".join("?" * 17) + ")", control)
    return seen


def scan(db, image_path=CPP / "static_images.cpp", lifted=CPP / "lifted", *, trace_got_frames=False):
    modules = catalog(db, image_path, lifted)
    entries_by_function = defaultdict(set)
    if trace_got_frames:
        for module in modules.values():
            for offset, (function, _) in module.entries.items():
                entries_by_function[function].add(offset & ~1)
    counts = defaultdict(Counter)
    for path in sorted([*lifted.glob("*_funcs_*.c"), *lifted.glob("*_funcs_*.cpp")]):
        module = modules[path.name.split("_funcs_")[0]]
        text = path.read_text(encoding="utf-8")
        expected = Counter(OPERATION.findall(re.sub(r"/\*.*?\*/", "", text, flags=re.S)))
        seen = Counter()
        for name, offset, line, body in function_bodies(iter(enumerate(text.splitlines(), 1))):
            targets = [module.entries[entry] for entry in (offset, offset | 1) if entry in module.entries]
            symbol = next((label for function, label in targets if function == name and label), None)
            db.execute("INSERT INTO functions VALUES (?, ?, ?, ?, ?, ?)",
                       (name, module.name, offset, symbol, path.name, line))
            frame = (entries_by_function[name], offset) if trace_got_frames else None
            seen.update(scan_function(db, module, name, body, frame))
        if expected != seen:
            raise ValueError(f"{path.name} does not reconcile: source {expected}, indexed {seen}")
        counts[module.name].update(seen)
    return counts


def summary(db, counts):
    rows = db.execute("""
        SELECT m.module, COUNT(DISTINCT f.file), COUNT(*)
        FROM modules m JOIN functions f USING (module) GROUP BY m.module
    """)
    totals = {name: {"files": files, "functions": functions, "operations": dict(counts[name])}
              for name, files, functions in rows}
    for name, values in totals.items():
        values["memory"] = sum(count for op, count in counts[name].items()
                               if op not in ("CALL", "CALLX", "SVC", "EXIT", "UNSUP"))
        values["origins"] = dict(db.execute("""
            SELECT origin, COUNT(*) FROM memory JOIN functions USING(function)
            WHERE module = ? GROUP BY origin
        """, (name,)))
        values["reach"] = dict(db.execute("""
            SELECT reach, COUNT(*) FROM memory JOIN functions USING(function)
            WHERE module = ? GROUP BY reach
        """, (name,)))
    return {
        "modules": totals,
        "dispatch_entries": db.execute("SELECT COUNT(*) FROM entry_points").fetchone()[0],
        "imports": db.execute("SELECT COUNT(*) FROM imports").fetchone()[0],
        "data_exports": db.execute("SELECT COUNT(*) FROM exports WHERE NOT is_function").fetchone()[0],
        "resolved_indirect_calls": db.execute("""
            SELECT COUNT(*) FROM control WHERE operation = 'CALLX'
            AND (callee IS NOT NULL OR target_import IS NOT NULL)
        """).fetchone()[0],
    }


def demangle(db, cxxfilt):
    symbols = [symbol for symbol, in db.execute("""
        SELECT symbol FROM functions WHERE symbol GLOB '_Z*'
        UNION SELECT symbol FROM exports WHERE symbol GLOB '_Z*' ORDER BY symbol
    """)]
    if not symbols:
        return
    result = subprocess.run([cxxfilt], input="\n".join(symbols) + "\n",
                            encoding="utf-8", stdout=subprocess.PIPE, check=True)
    db.executemany("INSERT INTO demangled VALUES (?, ?)",
                   zip(symbols, result.stdout.splitlines(), strict=True))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True, help="directory for SQLite index and JSON totals")
    parser.add_argument("--cxxfilt", default=shutil.which("llvm-cxxfilt") or shutil.which("c++filt"),
                        help="optional C++ symbol demangler, for example the NDK llvm-cxxfilt")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    target = args.output / "layouts.sqlite3"
    temporary = target.with_suffix(".tmp")
    temporary.unlink(missing_ok=True)
    db = sqlite3.connect(temporary)
    try:
        db.executescript(SCHEMA)
        with db:
            counts = scan(db)
            if args.cxxfilt:
                demangle(db, args.cxxfilt)
            result = summary(db, counts)
    finally:
        db.close()
    temporary.replace(target)
    report = json.dumps(result, indent=2, sort_keys=True) + "\n"
    (args.output / "summary.json").write_text(report, encoding="utf-8")
    print(report, end="")


if __name__ == "__main__":
    main()
