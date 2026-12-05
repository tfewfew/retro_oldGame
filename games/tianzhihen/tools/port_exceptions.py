"""Replace the pinned GNU ARM exception runtime with native C++ throws and cleanup."""
NATIVE_EXCEPTIONS = (
    0xd2ee4, 0xd2ef4, 0xd34ac, 0xd3b90, 0xd3bb8,
)
LEGACY_EXCEPTION_CODE = range(0xd1a28, 0xd3bc0, 2)
LEGACY_RTTI_DATA = range(0xded30, 0xdf32c)
LEGACY_RTTI_SLOTS = (0xe0c7c, 0xe0c80, *range(0xe0c88, 0xe0cbc, 4), 0xe6718)
REMOVED_EXCEPTIONS = (
    0x2af24, 0x2af30, 0x2af3c, 0x2af54, 0x2b7e4, 0x2b814,
    *(address for address in LEGACY_EXCEPTION_CODE if address not in NATIVE_EXCEPTIONS),
    *range(0xd3d78, 0xd4b5c, 2),  # ARM EHABI unwinder.
)
EXCEPTION_IMPORTS = {
    0xe0cc8: "__gnu_Unwind_Find_exidx", 0xe0ffc: "__gnu_Unwind_Find_exidx",
    0xe0fec: "dlopen", 0xe0ff0: "dlsym", 0xe0ff4: "dlclose",
}
# The two old exception constructors loaded the DSO handle through .data.
# The old EHABI unwinder used .ARM.exidx and the end marker at .rodata.
EXCEPTION_SECTION_SLOTS = (0xe0c84, 0xe0ccc, 0xe0cd0)
EXCEPTION_SECTION_POOLS = (0x2b810, 0x2b87c, 0xd3ec0, 0xd3ec4)
EXCEPTION_DATA_WORDS = (
    0xded20, 0xded24,  # Old allocator mutex and exception TLS initializers.
    0xe0cbc, 0xe0cc0, 0xe0cc4, 0xe0cd4, 0xe671c,  # Retired personality and terminate targets.
    *EXCEPTION_SECTION_SLOTS, *EXCEPTION_SECTION_POOLS,
)
