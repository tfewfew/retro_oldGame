// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#pragma once

#include <cstddef>
#include <cstdint>
#include <set>
#include <string>
#include <string_view>
#include <vector>

#include "armbat/guest_arena.h"

namespace armbat {

class A32Machine;
struct StaticImage;

// A mapped static image. Addresses use the original 32-bit data layout.
struct LoadedLibrary {
    const StaticImage* static_image = nullptr;
    std::string soname;
    std::string path;  // host path, empty for embedded images
    std::vector<std::string> needed;
    std::uint32_t base = 0;
    std::uint32_t image_size = 0;
    std::uint32_t entry = 0;
    std::uint32_t init_array = 0;
    std::uint32_t init_array_size = 0;
    // .ARM.exidx (PT_ARM_EXIDX): the unwinder table C++ exceptions need,
    // as a guest address plus a count of 8-byte entries.
    std::uint32_t exidx = 0;
    std::uint32_t exidx_count = 0;
};

// Looks up static exports and runs the image's translated constructors.
class StaticLoader {
public:
    explicit StaticLoader(GuestArena& arena) : arena_(arena) {}

    // Returns the guest address of an exported symbol, or 0.
    std::uint32_t Sym(const LoadedLibrary& lib, std::string_view name) const;

    // Every defined function the image exports, with its guest address. The JNI
    // bridge uses it to find Java_* entry points without having to parse a dex.
    std::vector<std::pair<std::string, std::uint32_t>> Exports(const LoadedLibrary& lib) const;

    void AddHostLibrary(std::string soname) {
        host_libraries_.insert(std::move(soname));
    }
    bool IsHostLibrary(std::string_view soname) const {
        return host_libraries_.contains(soname);
    }

    // Calls DT_INIT and every DT_INIT_ARRAY entry with (argc, argv, envp), the
    // way bionic does. Constructors that only take no arguments ignore the
    // registers; the ones written for __libc_init do not.
    bool RunInitializers(A32Machine& machine, const LoadedLibrary& lib, std::string* error);

    // The initializer the machine is running right now. A failure during static
    // construction is only diagnosable with the constructor that was executing.
    std::uint32_t LastInitializer() const { return last_initializer_; }
    std::uint32_t LastInitializerIndex() const { return last_initializer_index_; }
    std::uint32_t LastInitializerCount() const { return last_initializer_count_; }

private:
    std::uint32_t last_initializer_ = 0;
    std::uint32_t last_initializer_index_ = 0;
    std::uint32_t last_initializer_count_ = 0;

    GuestArena& arena_;
    std::set<std::string, std::less<>> host_libraries_;
};

// Marks the libraries every Android app links against as host-provided, so
// DT_NEEDED entries for them are accepted and their symbols come from HLE.
void AddSystemLibraries(StaticLoader& loader);

}  // namespace armbat
