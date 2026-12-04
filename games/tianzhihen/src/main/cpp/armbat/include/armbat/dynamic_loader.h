// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#pragma once

#include <cstddef>
#include <cstdint>
#include <deque>
#include <mutex>
#include <string>
#include <string_view>
#include <vector>

#include "armbat/static_loader.h"

namespace armbat {

class A32Machine;
class GuestArena;
class HleRegistry;

// Runtime loading for guest libraries: dlopen/dlsym on top of StaticLoader.
//
// Every module gets its own base inside the arena; the base doubles as the
// dlopen handle. Symbols are searched in the module itself, then across all
// modules opened so far.
class DynamicLoader {
public:
    DynamicLoader(A32Machine& machine, GuestArena& arena, StaticLoader& loader);

    std::uint32_t Open(const std::string& name, std::string* error);

    std::uint32_t Symbol(std::uint32_t handle, std::string_view name) const;

    // Exported by any module opened so far; used to satisfy imports.
    std::uint32_t Resolve(std::string_view name) const;

    // dlopen, dlsym, dlclose, dlerror.
    void RegisterFunctions(HleRegistry& registry);

    std::uint32_t OpenStatic(const StaticImage& image, HleRegistry& hle, std::string* error);

    std::size_t Count() const { return libraries_.size(); }

    // The images opened so far, in load order. The JNI bridge walks their
    // exports to find the Java_* entry points of the archive.
    //
    // A deque, not a vector: a constructor loaded by dlopen may itself call
    // dlopen, so the container has to keep its elements in place.
    const std::deque<LoadedLibrary>& Libraries() const { return libraries_; }

private:
    void RememberError(std::string message);
    void ForgetError();

    A32Machine& machine_;
    GuestArena& arena_;
    StaticLoader& loader_;
    // Recursive because a constructor may call dlopen while the loader is
    // already inside its own list update. Never held across RunInitializers.
    mutable std::recursive_mutex mutex_;
    std::deque<LoadedLibrary> libraries_;
    std::string last_error_;
    std::uint32_t error_address_ = 0;
};

}  // namespace armbat
