// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#include "armbat/kernel_helpers.h"
#include "armbat/guest_arena.h"
#include <cstring>

namespace armbat {
bool InstallKernelHelpers(GuestArena& arena) {
    if (!arena.Map(kKernelHelpersAddress, 0x1000)) return false;
    constexpr std::uint32_t version = 5;
    std::memcpy(arena.Ptr(0xffff0ff0), &version, sizeof(version));
    return true;
}
}
