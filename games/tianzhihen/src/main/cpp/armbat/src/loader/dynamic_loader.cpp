// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#include "armbat/swd_aot.h"
#include "static_images.h"
#include "armbat/dynamic_loader.h"

#include <android/log.h>

#include "armbat/log.h"

#include <algorithm>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iterator>
#include <string>
#include <utility>
#include <vector>

#include "armbat/a32_machine.h"
#include "armbat/guest_arena.h"
#include "armbat/guest_modules.h"
#include "armbat/hle.h"

namespace armbat {
namespace {

constexpr std::uint32_t kBaseStep = 0x00100000;  // 1 MiB between modules
constexpr std::size_t kMaxImage = 256u << 20;
constexpr std::uint32_t kPageSize = 4096;

// Handles that are not guest addresses. dlsym accepts both, and the virtual one
// stands for the libraries the host provides (libc.so, libm.so, ...) rather than
// for one loaded image.
constexpr std::uint32_t kGlobalHandle = 0xFFFFFFFEu;   // dlopen(NULL)
constexpr std::uint32_t kVirtualHandle = 0xFFFFFFFDu;  // libc.so and friends

std::uint32_t AlignUp(std::uint32_t value) {
    return (value + kPageSize - 1) & ~(kPageSize - 1);
}

std::string Basename(std::string_view path) {
    const std::size_t slash = path.find_last_of('/');
    return std::string(slash == std::string_view::npos ? path : path.substr(slash + 1));
}

}  // namespace

DynamicLoader::DynamicLoader(A32Machine& machine, GuestArena& arena, StaticLoader& loader)
    : machine_(machine), arena_(arena), loader_(loader) {}

std::uint32_t DynamicLoader::Open(const std::string& path, std::string* error) {
    const std::string name = Basename(path);
    const std::lock_guard lock(mutex_);
    for (const auto& existing : libraries_) {
        if (existing.soname == name) {
            return existing.base;
        }
    }
    if (loader_.IsHostLibrary(name)) {
        return kVirtualHandle;
    }
    if (error) {
        *error = "no static module named " + name;
    }
    return 0;
}

std::uint32_t DynamicLoader::OpenStatic(const StaticImage& image, std::string* error) {
    for (const auto name : image.dependencies) {
        if (!loader_.IsHostLibrary(name) &&
            std::none_of(libraries_.begin(), libraries_.end(),
                         [name](const auto& lib) { return lib.soname == name; })) {
            *error = std::string("missing dependency ") + name;
            return 0;
        }
    }
    const auto length = AlignUp(image.size);
    if (!arena_.Map(image.base, length)) {
        *error = "cannot allocate the static memory image";
        return 0;
    }
    for (const auto& content : image.contents) {
        std::memcpy(arena_.Ptr(image.base + content.offset), content.data.data(), content.data.size());
    }
    LoadedLibrary loaded;
    loaded.soname = image.soname;
    loaded.base = image.base;
    loaded.image_size = image.size;
    loaded.entry = image.init ? image.base + image.init : 0;
    loaded.init_array = image.init_array ? image.base + image.init_array : 0;
    loaded.init_array_size = image.init_array_size;
    loaded.static_image = &image;
    if (!AotRegister(arena_, image.base, image.soname)) {
        *error = "no matching compiled ARM64 module";
        arena_.Unmap(image.base, length);
        return 0;
    }
    libraries_.push_back(loaded);
    RegisterGuestModuleMapping(image.base, image.size, image.soname);
    if (!loader_.RunInitializers(machine_, loaded, error)) {
        libraries_.pop_back();
        AotUnmap(arena_, image.base, length);
        arena_.Unmap(image.base, length);
        return 0;
    }
    ARMBAT_LOG_INFO("SwdAot", "%s initialized, %u constructors",
                    image.soname, image.init_array_size / 4);
    return image.base;
}

std::uint32_t DynamicLoader::Symbol(std::uint32_t handle, std::string_view name) const {
    if (handle == 0 || handle == kGlobalHandle || handle == kVirtualHandle ||
        handle == 0xFFFFFFFFu) {
        return Resolve(name);
    }
    const std::lock_guard lock(mutex_);
    for (const LoadedLibrary& library : libraries_) {
        if (library.base == handle) {
            return loader_.Sym(library, name);
        }
    }
    return 0;
}

std::uint32_t DynamicLoader::Resolve(std::string_view name) const {
    const std::lock_guard lock(mutex_);
    for (const LoadedLibrary& library : libraries_) {
        const std::uint32_t address = loader_.Sym(library, name);
        if (address != 0) {
            return address;
        }
    }
    return 0;
}

void DynamicLoader::RememberError(std::string message) {
    const std::lock_guard lock(mutex_);
    last_error_ = std::move(message);
}

void DynamicLoader::ForgetError() {
    const std::lock_guard lock(mutex_);
    last_error_.clear();
}

void DynamicLoader::RegisterFunctions(HleRegistry& registry) {
    registry.Add("dlopen", [this](HleCall& call) {
        if (call.Arg(0) == 0) {
            // dlopen(NULL): the global scope, not a file called "0".
            ForgetError();
            call.Return(kGlobalHandle);
            return;
        }
        std::string path;
        if (!call.ReadCString(call.Arg(0), path, 4096)) {
            RememberError("dlopen: path outside the guest image");
            call.Return(0);
            return;
        }
        std::string error;
        const std::uint32_t handle = Open(path, &error);
        if (handle == 0) {
            const std::string message = error.empty() ? "dlopen failed" : error;
            RememberError(message);
            ARMBAT_LOG_ERROR("Armbat", "dlopen %s failed: %s", path.c_str(),
                                message.c_str());
        } else {
            ForgetError();
        }
        call.Return(handle);
    });

    registry.Add("dlsym", [this, &registry](HleCall& call) {
        std::string name;
        if (!call.ReadCString(call.Arg(1), name, 1024)) {
            RememberError("dlsym: name outside the guest image");
            call.Return(0);
            return;
        }
        std::uint32_t address = Symbol(call.Arg(0), name);
        if (address == 0) {
            // RTLD_DEFAULT and the virtual handles (libc.so, libm.so, ...) are
            // served by HLE, not by a loaded image.
            address = registry.Resolve(name);
        }
        if (address == 0) {
            RememberError("undefined symbol '" + name + "'");
        } else {
            ForgetError();
        }
        call.Return(address);
    });

    registry.Add("dlclose", [this](HleCall& call) {
        // Modules stay mapped: real programs occasionally keep pointers into a
        // "closed" library, and unmapping guest code from a live JIT cache is
        // not something we support yet.
        ForgetError();
        call.Return(0);
    });

    registry.Add("dlerror", [this, &registry](HleCall& call) {
        std::string message;
        {
            const std::lock_guard lock(mutex_);
            message.swap(last_error_);
        }
        if (message.empty()) {
            call.Return(0);
            return;
        }
        const std::uint32_t size = static_cast<std::uint32_t>(message.size() + 1);
        const std::uint32_t address = registry.AllocateData(size);
        if (address == 0) {
            call.Return(0);
            return;
        }
        if (!call.CopyOut(address, message.c_str(), size)) {
            registry.ReleaseData(address);
            call.Return(0);
            return;
        }
        if (error_address_ != 0) {
            registry.ReleaseData(error_address_);
        }
        error_address_ = address;
        call.Return(address);
    });

}

}  // namespace armbat
