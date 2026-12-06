"""Remove the orphaned reader and storage for the old recall frame queue."""

import re

from port_android import FUNCTION
from port_static_branches import read_word
from source_inputs import SWD_GOT_BASE, write_changed


RECALL_CACHE_SLOTS = {
    0xdff10: ("Read_Ok", 1, 0x5ae80),
    0xdff14: ("rCount", 4, 0x5ae84),
    0xdff18: ("sCount", 4, 0x5ae88),
    0xdff1c: ("thMem", 200 * 4, 0x5aea0),
    0xdff20: ("Read_Next", 1, 0x5aed0),
    0xdff24: ("pcc", 4, 0x5aed4),
    0xdff28: ("rcc", 4, 0x5aed8),
}

RECALL_CODE = range(0x5ac18, 0x5aedc)
RECALL_FUNCTION = "swd_f_0005ac18"
RECALL_SYMBOL = "_Z12RecallMagic1R4ROLEiib"


def retire_recall_frame_queue(lifted, module, got):
    regions = {(RECALL_CODE.start, len(RECALL_CODE))}
    storage = {}
    for slot, (symbol, size, pool) in RECALL_CACHE_SLOTS.items():
        record = got[slot]
        if ((record.symbol, record.size) != (symbol, size)
                or read_word(module.initial, record.target, size)
                or read_word(module.initial, pool, 4) not in (0, (slot - SWD_GOT_BASE) & 0xffffffff)):
            raise ValueError(f"Unexpected recall frame storage for {symbol}")
        storage[slot] = range(record.target, record.target + size)
        regions.update(((slot, 4), (record.target, size)))

    for address in module.initial:
        word = read_word(module.initial, address, 4)
        target = word - module.base
        if ((target & ~1) in RECALL_CODE or
                any(target in span and address != slot for slot, span in storage.items())):
            raise ValueError(f"Static reference to the retired recall reader or storage at {address:#x}")

    path = lifted / "swd_funcs_009.c"
    source = path.read_text(encoding="utf-8")
    match = next(function for function in FUNCTION.finditer(source)
                 if int(function[2], 16) == RECALL_CODE.start)
    remaining = source[:match.start()] + source[match.end():]
    names = "|".join(re.escape(f"swd_{name}") for name, _, _ in RECALL_CACHE_SLOTS.values())
    retired_names = re.compile(rf"\b(?:{RECALL_FUNCTION}|{RECALL_SYMBOL}|{names})\b")
    operands = re.compile(r"\b0x([0-9a-f]+)u?\b")
    for shard in lifted.glob("swd_funcs_*.c"):
        text = remaining if shard == path else shard.read_text(encoding="utf-8")
        targets = (int(found, 16) for found in operands.findall(text))
        if retired_names.search(text) or any(target in RECALL_CODE or target - module.base in RECALL_CODE
                                             for target in targets):
            raise ValueError(f"Source reference to the retired recall reader or storage in {shard.name}")
    write_changed(path, remaining.encode("utf-8"))

    for filename, pattern in (
        ("swd_table.c", rf"^  \{{0x[0-9a-f]+u, {RECALL_FUNCTION}, [^\n]+\n"),
        ("swd_decls.h", rf"^void {RECALL_FUNCTION}\(rc_state \*s\);\n"),
        ("swd_scalar_globals.c", rf"^\w+ (?:{names}) = [^\n]+\n"),
        ("swd_scalar_globals.h", rf"^extern \w+ (?:{names});\n"),
        ("swd_static_symbols.txt", rf'^    \{{"{RECALL_SYMBOL}", [^\n]+\n'),
    ):
        path = lifted / filename
        if path.exists():
            text = path.read_text(encoding="utf-8")
            write_changed(path, re.sub(pattern, "", text, flags=re.M).encode("utf-8"))
    return regions
