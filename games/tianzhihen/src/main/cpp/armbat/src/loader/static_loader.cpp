// Adapted from Armbat for Tianzhihen's static ARM64 runtime.
#include "armbat/static_loader.h"

#include <cstring>
#include "armbat/a32_machine.h"
#include "static_images.h"

namespace armbat {

std::uint32_t StaticLoader::Sym(const LoadedLibrary& library, std::string_view name) const {
    return library.static_image->Symbol(name);
}

std::vector<std::pair<std::string, std::uint32_t>> StaticLoader::Exports(
    const LoadedLibrary& library) const {
    std::vector<std::pair<std::string, std::uint32_t>> exports;
    for (const auto& symbol : library.static_image->exports) {
        if (symbol.function) {
            exports.emplace_back(symbol.name, symbol.address);
        }
    }
    return exports;
}

void AddSystemLibraries(StaticLoader& loader) {
    for (const char* soname : {"libc.so", "libm.so", "libdl.so", "liblog.so", "libandroid.so",
                              "libstdc++.so", "libc++_shared.so", "libz.so", "libGLESv1_CM.so",
                              "libGLESv2.so", "libEGL.so", "libOpenSLES.so"}) {
        loader.AddHostLibrary(soname);
    }
}

bool StaticLoader::RunInitializers(A32Machine& machine, const LoadedLibrary& lib, std::string* error) {
    // A constructor may call dlopen, which appends to the loader's container.
    // Copy everything this function needs before the first guest instruction runs.
    const std::uint32_t entry = lib.entry;
    const std::uint32_t init_array = lib.init_array;
    const std::uint32_t count = lib.init_array_size / sizeof(std::uint32_t);
    last_initializer_count_ = count;

    // bionic passes (argc, argv, envp) to initializers. Constructors that take no
    // arguments ignore the registers, but code written for __libc_init reads them.
    const std::initializer_list<std::uint32_t> arguments{0, 0, 0};
    // dlopen itself runs inside an HLE call, i.e. while the guest is executing.
    // dynarmic refuses to re-enter a running Jit, so a load triggered from guest
    // code has to go through the nested (second Jit) path.
    const bool nested = machine.Executing();
    const auto invoke = [&machine, &arguments, nested](std::uint32_t fn) {
        machine.ClearError();
        if (nested) {
            machine.CallNested(fn, arguments);
        } else {
            machine.CallFunction(fn, arguments);
        }
    };

    if (entry != 0) {
        if (!arena_.IsMapped(entry, 4)) {
            if (error) *error = "DT_INIT outside the loaded image";
            return false;
        }
        last_initializer_ = entry;
        last_initializer_index_ = 0;
        // LastError is sticky by design: a fault must not be overwritten by the
        // next entry. Everything that runs several entries has to clear it.
        invoke(entry);
        if (!machine.LastError().empty()) {
            if (error) *error = machine.LastError();
            return false;
        }
    }

    for (std::uint32_t i = 0; i < count; ++i) {
        const std::uint32_t slot = init_array + i * sizeof(std::uint32_t);
        if (!arena_.IsMapped(slot, 4)) {
            if (error) *error = "DT_INIT_ARRAY entry outside the loaded image";
            return false;
        }
        std::uint32_t fn = 0;
        std::memcpy(&fn, arena_.Ptr(slot), sizeof(fn));
        if (fn == 0 || fn == 0xFFFFFFFFu) {
            continue;
        }
        if (!arena_.IsMapped(fn, 4)) {
            if (error) *error = "initializer points outside the loaded image";
            return false;
        }
        last_initializer_ = fn;
        last_initializer_index_ = i + 1;
        invoke(fn);
        if (!machine.LastError().empty()) {
            if (error) *error = machine.LastError();
            return false;
        }
    }
    return true;
}

}  // namespace armbat
