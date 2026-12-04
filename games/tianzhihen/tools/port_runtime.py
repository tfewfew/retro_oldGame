"""Replace pinned C runtime imports and allocator locks with direct ARM64 calls."""
import re

from port_events import replace_instructions


# Each row describes the original import slot and its ARM PLT entry.
CALL_IMPORTS = {
    "swd": {
        "SDL_free": (0xe0cf8, 0x2a648), "memset": (0xe0d18, 0x2a6a8),
        "memcmp": (0xe0d20, 0x2a6c0), "memcpy": (0xe0d24, 0x2a6cc),
        "memmove": (0xe0d28, 0x2a6d8), "malloc": (0xe0d44, 0x2a72c),
        "realloc": (0xe0d48, 0x2a738), "free": (0xe0d4c, 0x2a744),
        "calloc": (0xe0d70, 0x2a7b0), "SDL_malloc": (0xe0dbc, 0x2a894),
        "SDL_memcpy": (0xe0e84, 0x2aaec), "SDL_memset": (0xe0eec, 0x2ac24),
        "SDL_strdup": (0xe0cf4, 0x2a63c), "strcpy": (0xe0d14, 0x2a69c),
        "strlen": (0xe0d58, 0x2a768), "SDL_strlcpy": (0xe0f34, 0x2acfc),
        "strcat": (0xe0f80, 0x2ade0), "atoi": (0xe0f84, 0x2adec),
        "strcmp": (0xe0f88, 0x2adf8), "strstr": (0xe0f98, 0x2ae28),
        "cos": (0xe0d2c, 0x2a6e4), "sin": (0xe0d30, 0x2a6f0),
        "floor": (0xe0d34, 0x2a6fc), "sqrt": (0xe0d38, 0x2a708),
        "tan": (0xe0da0, 0x2a840), "sqrtf": (0xe0f8c, 0x2ae04),
        "time": (0xe0d00, 0x2a660), "difftime": (0xe0f90, 0x2ae10),
        "lrand48": (0xe0d9c, 0x2a834), "srand48": (0xe0da4, 0x2a84c),
        "truncate": (0xe0d54, 0x2a75c), "close": (0xe0f9c, 0x2ae34),
        "putchar": (0xe0f70, 0x2adb0),
        "__stack_chk_fail": (0xe0d1c, 0x2a6b4), "exit": (0xe0d40, 0x2a720),
        "puts": (0xe0d94, 0x2a81c), "abort": (0xe0d98, 0x2a828),
        "__assert2": (0xe0fe8, 0x2af18), "raise": (0xe0ff8, 0x2af48),
        "IMG_Load_RW": (0xe0ec4, 0x2abac),
        "__aeabi_atexit": (0xe0d6c, 0x2a7a4),
    },
}

# The Thumb veneers contain a state switch followed by an ARM branch.
CALL_VENEERS = {
    "swd": {
        0xd4b80: "memcmp", 0xd4b90: "memcpy", 0xd4ba0: "memmove",
        0xd4bb0: "memset", 0xd4bc0: "realloc", 0xd4bd0: "free",
        0xd4cf0: "strcpy", 0xd4d00: "strlen", 0xd4d10: "strcat",
        0xd4be0: "__aeabi_atexit",
    },
}

DIRECT_OPERATIONS = {
    "malloc": "r0 = swd_heap_allocate(r0);",
    "calloc": "r0 = swd_heap_zero_allocate(r0, r1);",
    "realloc": "r0 = swd_heap_resize(r0, r1);",
    "free": "swd_heap_release(r0); r0 = 0;",
    "memset": "r0 = swd_memory_fill(r0, (int)r1, r2);",
    # The previous libc implementation also supported overlapping memcpy.
    "memcpy": "r0 = swd_memory_move(r0, r1, r2);",
    "memmove": "r0 = swd_memory_move(r0, r1, r2);",
    "memcmp": "r0 = (uint32_t)swd_memory_compare(r0, r1, r2);",
    "memchr": "r0 = swd_memory_find(r0, (int)r1, r2);",
    "strlen": "r0 = (uint32_t)swd_text_length(r0);",
    "strcmp": "r0 = (uint32_t)swd_text_compare(r0, r1);",
    "strncmp": "r0 = (uint32_t)swd_text_compare_count(r0, r1, r2);",
    "strncasecmp": "r0 = (uint32_t)swd_text_compare_case(r0, r1, r2);",
    "strchr": "r0 = swd_text_find(r0, (int)r1);",
    "strrchr": "r0 = swd_text_find_last(r0, (int)r1);",
    "strstr": "r0 = swd_text_find_string(r0, r1);",
    "strcpy": "r0 = swd_text_copy(r0, r1);",
    "strncpy": "r0 = swd_text_copy_count(r0, r1, r2);",
    "strlcpy": "r0 = (uint32_t)swd_text_copy_bounded(r0, r1, r2);",
    "strcat": "r0 = swd_text_append(r0, r1);",
    "strdup": "r0 = swd_text_duplicate(r0);",
    "isspace": "r0 = isspace((int)r0) != 0;",
    "atoi": "r0 = swd_text_atoi(r0);",
    "atol": "r0 = swd_text_atol(r0);",
    "strtol": "r0 = swd_text_strtol(r0, (int)r2);",
    "strtod": "swd_double_to_words(swd_text_strtod(r0), &r0, &r1);",
    **{name: f"swd_double_to_words({name}(swd_double_from_words(r0, r1)), &r0, &r1);"
       for name in ("ceil", "cos", "floor", "sin", "sqrt", "tan")},
    "pow": "swd_double_to_words(pow(swd_double_from_words(r0, r1), "
           "swd_double_from_words(r2, r3)), &r0, &r1);",
    "frexp": "swd_double_to_words(swd_math_frexp(swd_double_from_words(r0, r1), r2), &r0, &r1);",
    "modf": "swd_double_to_words(swd_math_modf(swd_double_from_words(r0, r1), r2), &r0, &r1);",
    "sqrtf": "r0 = swd_float_to_word(sqrtf(swd_float_from_word(r0)));",
    "time": "r0 = swd_time_now(r0);",
    "difftime": "swd_double_to_words(difftime((int32_t)r0, (int32_t)r1), &r0, &r1);",
    "lrand48": "r0 = (uint32_t)lrand48();",
    "srand48": "srand48((long)r0);",
    "truncate": "r0 = (uint32_t)swd_truncate_file(r0, r1);",
    "close": "r0 = (uint32_t)close((int32_t)r0);",
    "putchar": "r0 = (uint32_t)putchar((int)r0);",
    "puts": "r0 = (uint32_t)puts(swd_format_string(r0));",
    "abort": "abort();",
    "exit": "exit((int32_t)r0);",
    "raise": "r0 = (uint32_t)raise((int32_t)r0);",
    "__assert2": "__assert2(swd_format_string(r0), (int32_t)r1, swd_format_string(r2), swd_format_string(r3));",
    "__stack_chk_fail": "__stack_chk_fail();",
    "IMG_Load_RW": "r0 = swd_image_load(r0, (int32_t)r1);",
    # These registrations belonged to the original ELF's .fini_array. The
    # runner owns shutdown through the native game scope.
    "__aeabi_atexit": "r0 = 0;",
}

# The ARM signed helpers truncate toward zero and wrap INT_MIN / -1. On
# division by zero, __aeabi_idiv0 raises SIGFPE and returns raise's status if
# the signal handler returns. The divmod entry leaves the zero divisor in r1.
DIVISION = {
    0xd3be0: "r0 = r1 ? r0 / r1 : (uint32_t)raise(SIGFPE);",
    0xd3c70: "swd_unsigned_divmod(&r0, &r1);",
    0xd3c8c: "r0 = r1 ? (uint32_t)((int64_t)(int32_t)r0 / (int32_t)r1) : (uint32_t)raise(SIGFPE);",
    0xd3d50: "swd_signed_divmod(&r0, &r1);",
    0xd3d6c: "r0 = (uint32_t)raise(SIGFPE);",
}
REPLACEMENTS = {
    module: {
        address: DIRECT_OPERATIONS[symbol.removeprefix("SDL_")]
        for address, symbol in (
            *((entry, symbol) for symbol, (_, entry) in imports.items()),
            *CALL_VENEERS[module].items(),
        )
    }
    for module, imports in CALL_IMPORTS.items()
}
REPLACEMENTS["swd"].update(DIVISION)

PTHREAD_IMPORTS = {
    0xe0fc4: "pthread_mutex_destroy", 0xe0fc8: "pthread_mutex_lock",
    0xe0fcc: "pthread_mutex_unlock", 0xe0fd0: "pthread_mutex_init",
    0xe0fd4: "pthread_setspecific", 0xe0fd8: "pthread_getspecific",
    0xe0fdc: "pthread_key_create", 0xe0fe4: "pthread_key_delete",
}

NATIVE_RUNTIME = {
    "swd": (0x2bac4, 0x2baec, 0x2bb4c, 0x2bb90, 0xd20d0),
}
REMOVED_RUNTIME = {
    module: (*replacements, *(entry + 4 for entry in CALL_VENEERS[module]))
    for module, replacements in REPLACEMENTS.items()
}
REMOVED_RUNTIME["swd"] += (
    0x2a60c, 0x2a618, 0x2af60,
    0x2a654, 0x2a66c,
    0x2a774, 0x2a780, 0x2a78c,
    0x2ae4c, 0x2ae64, 0x2ae70, 0x2ae88,
    *range(0x2aeac, 0x2af0d, 12),
    0xd1d5c, 0xd1d68, 0xd208c, 0xd278c, 0xd27b8, 0xd4b70, 0xd4b74, 0xd4d20, 0xd4d24,
)
RUNTIME_IMPORTS = {
    **{(module, slot): symbol
       for module, imports in CALL_IMPORTS.items()
       for symbol, (slot, _) in imports.items()},
    **{("swd", slot): symbol for slot, symbol in PTHREAD_IMPORTS.items()},
    ("swd", 0xe0fe0): "munmap",  # Sole caller released the old exception TLS pool.
    ("swd", 0xe0d04): "localtime",
    ("swd", 0xe0d5c): "open",
    ("swd", 0xe0cfc): "__android_log_print",
    ("swd", 0xe0ce4): "__cxa_atexit",
    ("swd", 0xe0ce8): "__cxa_finalize",
    ("swd", 0xe0d60): "lseek",
    ("swd", 0xe0d64): "mmap",
    ("swd", 0xe0fa4): "fread",
    ("swd", 0xe0fac): "fwrite",
    ("swd", 0xe0fb0): "ftell",
    ("swd", 0xe0fb8): "fseek",
}

LOCK_CALLS = {
    0xd1d94: {
        0xd1db8: "pthread_mutex_lock(&swd_malloc_handler_mutex)",
        0xd1dc0: "pthread_mutex_unlock(&swd_malloc_handler_mutex)",
    },
    0xd1df8: {
        0xd1e02: "pthread_mutex_lock(&swd_malloc_handler_mutex)",
        0xd1e10: "pthread_mutex_unlock(&swd_malloc_handler_mutex)",
    },
    0xd1e20: {
        0xd1e2e: "pthread_mutex_lock(&swd_allocator_chunks_mutex)",
        0xd1e46: "pthread_mutex_unlock(&swd_allocator_chunks_mutex); EXIT(r14)",
    },
    0xd2028: {
        0xd203c: "pthread_mutex_lock(&swd_allocator_chunks_mutex)",
        0xd2056: "pthread_mutex_unlock(&swd_allocator_chunks_mutex)",
    },
    0xd21b8: {
        0xd222a: "pthread_mutex_unlock(&swd_allocator_pools_mutex)",
        0xd2238: "pthread_mutex_lock(&swd_allocator_pools_mutex)",
        0xd225e: "pthread_mutex_unlock(&swd_allocator_pools_mutex)",
    },
    0xd2374: {
        0xd238e: "pthread_mutex_lock(swd_thread_pool_mutex(m + r6))",
        0xd23a8: "pthread_mutex_unlock(swd_thread_pool_mutex(m + r6))",
    },
    0xd23cc: {
        0xd23e2: "pthread_mutex_lock(swd_thread_pool_mutex(m + r6))",
        0xd23f8: "pthread_mutex_unlock(swd_thread_pool_mutex(m + r0)); EXIT(r14)",
    },
}

# Remove calculations of old mutex addresses. Keep the pool base across the
# register restore in the deallocation tail call.
LOCK_ARGUMENTS = {
    0xd1d94: {0xd1da0: "", 0xd1da4: "", 0xd1db6: "", 0xd1dbe: ""},
    0xd1df8: {0xd1dfc: "", 0xd1dfe: "", 0xd1e00: "", 0xd1e08: ""},
    0xd1e20: {0xd1e24: "", 0xd1e28: "", 0xd1e2c: "", 0xd1e34: ""},
    0xd2028: {0xd202e: "", 0xd2036: "", 0xd2052: "", 0xd2054: ""},
    0xd21b8: {0xd21d6: "", 0xd2212: "", 0xd221a: "", 0xd2228: "", 0xd2230: "",
              0xd2232: "", 0xd2258: "", 0xd225c: ""},
    0xd2374: {0xd2380: "", 0xd238c: "", 0xd23a6: ""},
    0xd23cc: {0xd23d8: "r7 = r2;", 0xd23de: ""},
}

DIRECT_CALL = re.compile(
    r"(r14 = B \+ 0x[0-9a-f]+u; )CALL\(\w+_f_([0-9a-f]+), "
    r"B \+ 0x[0-9a-f]+u, B \+ 0x[0-9a-f]+u\);"
)
TAIL_CALL = re.compile(r"EXIT\(\(B \+ 0x([0-9a-f]+)u\)\);")


def replace_direct_calls(source, replacements):
    def direct_call(match):
        replacement = replacements.get(int(match[2], 16))
        return "{ " + match[1] + replacement + " }" if replacement is not None else match[0]

    def tail_call(match):
        replacement = replacements.get(int(match[1], 16) & ~1)
        return "{ " + replacement + " EXIT(r14); }" if replacement is not None else match[0]

    return TAIL_CALL.sub(tail_call, DIRECT_CALL.sub(direct_call, source))


def port_runtime_source(source, module, address):
    if module == "swd" and address in LOCK_CALLS:
        changes = dict(LOCK_ARGUMENTS[address])
        for pc, call in LOCK_CALLS[address].items():
            instruction = re.search(rf"^  /\*{pc:x}\*/ (.*)$", source, re.M)[1]
            direct = DIRECT_CALL.fullmatch(instruction)
            changes[pc] = (direct[1] if direct else "") + f"r0 = (uint32_t){call};"
        source = replace_instructions(source, changes)
    return replace_direct_calls(source, REPLACEMENTS[module])
