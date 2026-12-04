"""Lower allocator calls to native functions and pass node sizes by value."""

from port_events import replace_instructions
from port_runtime import replace_direct_calls


HEAP_CALLS = {
    0x2e43c: "r0 = swd_allocate_zeroed_buffer((int32_t)r0);",
    0x2e468: "r0 = swd_try_zeroed_buffer((int32_t)r0);",
    0x2e490: "r0 = swd_heap_resize(r0, r1);",
    0x2e494: "swd_heap_release(r0); r0 = 0;",
    0xd1a10: "swd_heap_release(r0); r0 = 0;",
    0xd1a18: "swd_heap_release(r0); r0 = 0;",
    0xd1b18: "r0 = swd_allocate_or_throw(r0);",
    0xd1b60: "r0 = swd_try_allocate(r0);",
    0xd1b84: "r0 = swd_allocate_or_throw(r0);",
    0xd1b98: "r0 = swd_try_allocate(r0);",
    0xd2088: "swd_heap_release(r0); r0 = 0;",
}

RETIRED_HEAP_ENTRIES = (
    *HEAP_CALLS, 0xd2084, 0xd1d94, 0xd1df8, 0xd1e20, 0xd1e54, 0xd1fe0, 0xd2028,
    0xd20d0, 0xd21b8, 0xd22b8, 0xd230c, 0xd234c, 0xd2374, 0xd23cc,
    0xd2454, 0xd2458, 0xd245c, 0xd2460, 0xd2464, 0xd2468,
)
HEAP_DATA_WORDS = range(0x198620, 0x198680, 4)


def node_allocations(*calls):
    return {
        call: ("24u", (call - 8, call - 6, call - 4))
        for call in calls
    }


# These call sites never observe the rounded size through the old reference.
NODE_CALLS = {
    0x2f374: node_allocations(0x2f392, 0x2f3e2, 0x2f414),
    0x2f8e4: node_allocations(0x2f902, 0x2f952, 0x2f984),
    0x30064: node_allocations(0x30082, 0x300d2, 0x30104),
    0x36500: {
        0x36528: ("32u", (0x36504, 0x36508, 0x3650c, 0x36514)),
        0x3653c: ("128u", (0x3652e, 0x36530, 0x36538)),
    },
    0x3bc64: {0x3bcd0: ("((r0 + 7u) & ~7u)", (0x3bcc8, 0x3bcce))},
    0x3bd78: {0x3bdbe: ("128u", (0x3bdb6, 0x3bdb8, 0x3bdba))},
    0x4513c: {0x4556c: ("128u", (0x45564, 0x45566, 0x4556a))},
    0x456dc: {0x45ac0: ("128u", (0x45ab8, 0x45aba, 0x45abe))},
    0x9a500: node_allocations(0x9a51e, 0x9a56e, 0x9a5a0),
}


def port_heap_source(source, address, resumes):
    changes = {}
    for pc, (size, preparation) in NODE_CALLS.get(address, {}).items():
        changes.update(dict.fromkeys(preparation, ""))
        changes[pc] = f"r14 = B + 0x{pc + 5:x}u; r0 = swd_allocate_or_throw({size});"
        resumes.add(pc + 5)
    if changes:
        source = replace_instructions(source, changes)
    return replace_direct_calls(source, HEAP_CALLS, resumes)
