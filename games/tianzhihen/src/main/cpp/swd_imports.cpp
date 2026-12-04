#include "swd_imports.h"

#include <algorithm>
#include <iterator>

#include "armbat/guest_arena.h"
#include "armbat/hle.h"
#include "armbat/log.h"
#include "armbat/swd_aot.h"
#include "swd_native_sdl.h"

namespace {
struct ImportBinding {
    std::uint32_t address;
    std::uint32_t static_target;
    SwdHostImport host;
    bool weak;

    std::uint32_t Target() const {
        return host == SwdHostImportCount ? SWD_STATIC_IMPORT_ADDR(static_target) : swd_host_imports[host];
    }
};

struct HostImport {
    const char* name;
    bool required;
};
constexpr HostImport host_imports[] = {
#define SWD_HOST_BINDING(id, name, required) {name, required},
#include "swd_import_names.inc"
#undef SWD_HOST_BINDING
};
static_assert(std::size(host_imports) == SwdHostImportCount);
}  // namespace

extern "C" {
uint32_t swd_host_imports[SwdHostImportCount]{};
#include "swd_import_bindings.inc"
}

extern "C" uint32_t swd_read_import_range(const uint8_t* memory, uint32_t address, uint32_t width) {
    uint32_t value = 0;
    memcpy(&value, memory + address, width);
    const auto end = address + width;
    auto first = std::lower_bound(std::begin(import_bindings), std::end(import_bindings), address & ~3u,
        [](const ImportBinding& binding, std::uint32_t key) { return binding.address < key; });
    for (; first != std::end(import_bindings) && first->address < end; ++first) {
        const auto start = std::max(first->address, address);
        const auto count = std::min(first->address + 4u, end) - start;
        const auto target = first->Target();
        memcpy(reinterpret_cast<uint8_t*>(&value) + (start - address),
               reinterpret_cast<const uint8_t*>(&target) + (start - first->address), count);
    }
    return value;
}

namespace armbat {
bool SwdBindHostImports(const HleRegistry& registry, std::string* error) {
    for (std::size_t index = 0; index < std::size(host_imports); ++index) {
        const auto& import = host_imports[index];
        const auto address = registry.Resolve(import.name);
        if (!address && import.required) {
            *error = std::string("unresolved native import: ") + import.name;
            return false;
        }
        swd_host_imports[index] = address;
    }
    return swd::BindNativeSdl(registry, error);
}

bool AotAuditImports(const GuestArena& arena) {
    unsigned linked = 0, host = 0, weak_null = 0;
    for (const auto& binding : import_bindings) {
        const auto target = binding.Target();
        std::uint32_t old_word = 0;
        if (!arena.IsMapped(binding.address, sizeof(old_word))) {
            return false;
        }
        std::memcpy(&old_word, arena.Ptr(binding.address), sizeof(old_word));
        if (old_word || (target ? !arena.IsMapped(target & ~1u) : !binding.weak)) {
            ARMBAT_LOG_ERROR("SwdAot", "invalid import address=%08x old=%08x target=%08x",
                             binding.address, old_word, target);
            return false;
        }
        if (!target) {
            ++weak_null;
        } else if (binding.host == SwdHostImportCount && !swd::IsNativeSdlAddress(binding.static_target)) {
            ++linked;
        } else {
            ++host;
        }
    }
    ARMBAT_LOG_INFO("SwdAot", "imports: %u static, %u host, %u weak null, zero guest slot writes",
                    linked, host, weak_null);
    return true;
}
}  // namespace armbat
