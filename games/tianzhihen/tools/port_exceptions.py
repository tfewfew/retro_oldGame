"""Replace the pinned GNU ARM exception runtime with native C++ throws and cleanup."""
NATIVE_EXCEPTIONS = (
    0xd2ee4, 0xd2ef4, 0xd34ac, 0xd3b90, 0xd3bb8,
)
REMOVED_EXCEPTIONS = (
    0x2af24, 0x2af30, 0x2af3c, 0x2af54, 0x2b7e4, 0x2b814, 0xd1ac8, 0xd1aec, 0xd1b9c, 0xd1ba0,
    0xd3418, 0xd342c, 0xd3450,
    *range(0xd246c, 0xd2698, 2),  # Personality and cleanup ABI.
    *range(0xd285c, 0xd2c0c, 2),  # Old exception TLS, throw, catch and exception_ptr.
    *range(0xd2f50, 0xd3340, 2),  # Exception table and action decoding.
    *range(0xd3d78, 0xd4b5c, 2),  # ARM EHABI unwinder.
)
EXCEPTION_IMPORTS = {
    0xe0cc8: "__gnu_Unwind_Find_exidx", 0xe0ffc: "__gnu_Unwind_Find_exidx",
    0xe0fec: "dlopen", 0xe0ff0: "dlsym", 0xe0ff4: "dlclose",
}
EXCEPTION_DATA_WORDS = (
    0xded20, 0xded24,  # Old allocator mutex and exception TLS initializers.
    0xe0cbc, 0xe0cc0, 0xe0cc4, 0xe0cd4, 0xe671c,  # Retired personality and terminate targets.
)
