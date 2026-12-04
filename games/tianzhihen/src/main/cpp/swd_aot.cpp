#include "armbat/swd_aot.h"

#include <algorithm>
#include <array>
#include <atomic>
#include <climits>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <mutex>
#include <optional>
#include <string>
#include <string_view>

#include <sys/stat.h>

#include "armbat/guest_arena.h"
#include "armbat/log.h"
#include "playfield.h"
#include "swd_files.h"

extern "C" {
extern const rc_module swd_module;
std::uint8_t* g_mem = nullptr;
}

namespace {
struct Module {
    const rc_module& code;
    std::uint32_t exec_size;
    std::atomic<std::uint32_t> base{0};
};

Module modules[] = {
    {swd_module, 0xdd468},
};
std::atomic<const armbat::GuestArena*> arena_owner{nullptr};
std::mutex registration;
std::mutex obb_entry_mutex;
std::string obb_entry;

std::optional<std::string_view> ReadPath(std::uint32_t address) {
    const auto* arena = arena_owner.load(std::memory_order_acquire);
    if (!arena || !address || address >= arena->Size()) {
        return std::nullopt;
    }
    const std::uint64_t limit = std::min<std::uint64_t>(
        PATH_MAX, arena->Size() - address);
    const auto* path = reinterpret_cast<const char*>(arena->Ptr(address));
    for (std::uint64_t length = 0; length < limit; ++length) {
        if (!arena->IsMapped(address + length)) {
            break;
        }
        if (path[length] == '\0') {
            return std::string_view(path, length);
        }
    }
    return std::nullopt;
}

bool ReadFileStatus(std::uint32_t address, struct stat& status) {
    const auto path = ReadPath(address);
    return path && !path->empty() && stat(path->data(), &status) == 0;
}

std::string_view TrimArchiveFilename(std::string_view filename) {
    while (!filename.empty() && static_cast<unsigned char>(filename.front()) <= ' ') {
        filename.remove_prefix(1);
    }
    while (!filename.empty() && static_cast<unsigned char>(filename.back()) <= ' ') {
        filename.remove_suffix(1);
    }
    return filename;
}

// libSWD3E.so globals from the fingerprinted Android release. PlayConsole
// projects Role[MainActor].x/y to the 640x480 playfield by subtracting gView.x/y.
constexpr std::uint32_t kMainActor = 0x1093ac;
constexpr std::uint32_t kRoles = 0xf7748;
constexpr int kRoleCount = 300;
constexpr std::uint32_t kView = 0xece28;
constexpr std::uint32_t kInputLocked = 0xeb698;
constexpr std::uint32_t kUiMode = 0x1080ac;
constexpr std::uint32_t kStackGuard = 0xdf494;

Module* FindModule(std::uint32_t pc) {
    for (Module& module : modules) {
        const auto base = module.base.load(std::memory_order_acquire);
        if (base && (pc & ~1U) - base < module.exec_size) {
            return &module;
        }
    }
    return nullptr;
}
}  // namespace

namespace armbat {
bool AotRegister(GuestArena& arena, std::uint32_t base, const char* name) {
    for (Module& module : modules) {
        if (std::strcmp(name, module.code.soname) != 0) {
            continue;
        }
        const std::lock_guard held(registration);
        const GuestArena* owner = arena_owner.load(std::memory_order_relaxed);
        // Each game process owns one container. Generated direct
        // calls embed a module base shared by all threads in that container.
        if ((owner && owner != &arena) || (*module.code.base && *module.code.base != base)) {
            return false;
        }
        if (!owner) {
            g_mem = reinterpret_cast<std::uint8_t*>(arena.Base());
            arena_owner.store(&arena, std::memory_order_release);
        }
        if (!*module.code.base) {
            *module.code.base = base;
        }
        // Lifted functions put their local buffers and canaries in the game
        // arena. Keep an independent word available to those stack checks.
        const std::uint32_t guard = arc4random();
        std::memcpy(arena.Ptr(base + kStackGuard), &guard, sizeof(guard));
        module.base.store(base, std::memory_order_release);
        ARMBAT_LOG_INFO("SwdAot", "mapped %s at %08x (%u entries)", name, base, module.code.count);
        return true;
    }
    return false;
}

void AotUnmap(GuestArena& arena, std::uint32_t base, std::uint32_t length) {
    if (arena_owner.load(std::memory_order_acquire) != &arena) {
        return;
    }
    for (auto& module : modules) {
        const auto mapped = module.base.load(std::memory_order_relaxed);
        if (mapped && base < std::uint64_t{mapped} + module.exec_size &&
            mapped < std::uint64_t{base} + length) {
            module.base.store(0, std::memory_order_release);
        }
    }
}

rc_fn AotLookup(const GuestArena& arena, std::uint32_t pc) {
    if (arena_owner.load(std::memory_order_acquire) != &arena) {
        return nullptr;
    }
    if (const Module* module = FindModule(pc)) {
        const auto offset = pc - *module->code.base;
        const auto* first = module->code.funcs;
        const auto* end = first + module->code.count;
        const auto* found = std::lower_bound(first, end, offset, [](const rc_func& fn, auto addr) {
            return fn.addr < addr;
        });
        return found != end && found->addr == offset ? found->fn : nullptr;
    }
    return nullptr;
}

// Called on the game thread when publishing an input snapshot.
int AotPlayerScreenPosition() {
    const auto* arena = arena_owner.load(std::memory_order_acquire);
    const auto module = std::find_if(std::begin(modules), std::end(modules),
        [](const auto& entry) { return &entry.code == &swd_module; });
    const auto base = module->base.load(std::memory_order_acquire);
    if (!arena || !base) {
        return -1;
    }
    const auto read = [&]<typename T>(std::uint32_t offset, T& value) {
        const auto address = base + offset;
        if (!arena->IsMapped(address, sizeof(value))) {
            return false;
        }
        std::memcpy(&value, arena->Ptr(address), sizeof(value));
        return true;
    };
    std::int32_t input_locked, ui_mode, actor;
    swd::Viewport viewport;
    if (!read(kInputLocked, input_locked) || input_locked != 0 ||
        !read(kUiMode, ui_mode) || ui_mode != 0 ||
        !read(kMainActor, actor) || actor < 0 || actor >= kRoleCount || !read(kView, viewport)) {
        return -1;
    }
    const auto role_position = kRoles + actor * sizeof(swd::RoleRecordLayout) +
        offsetof(swd::RoleRecordLayout, position);
    swd::WorldPosition position;
    if (!read(role_position, position)) {
        return -1;
    }
    const auto screen = swd::ProjectToPlayfield(position, viewport);
    return screen ? (screen->y << 16) | screen->x : -1;
}
}  // namespace armbat

extern "C" int swd_file_exists(std::uint32_t path) {
    struct stat status;
    return ReadFileStatus(path, status);
}

extern "C" std::uint64_t swd_file_last_modified(std::uint32_t path) {
    struct stat status;
    if (!ReadFileStatus(path, status)) {
        return 0;
    }
    return static_cast<std::uint64_t>(status.st_mtim.tv_sec) * 1000 +
        status.st_mtim.tv_nsec / 1000000;
}

extern "C" int swd_select_obb_entry(std::uint32_t directory, std::uint32_t filename) {
    const auto dir = ReadPath(directory);
    const auto name = ReadPath(filename);
    const std::lock_guard held(obb_entry_mutex);
    obb_entry.clear();
    if (!dir || !name) {
        return 0;
    }
    const auto trimmed = TrimArchiveFilename(*name);
    if (dir->size() + !dir->empty() + trimmed.size() >= SWD_OBB_ENTRY_CAPACITY) {
        return 0;
    }
    if (!dir->empty()) {
        obb_entry.assign(*dir);
        obb_entry.push_back('/');
    }
    obb_entry.append(trimmed);
    return 1;
}

std::string swd::SelectedObbEntry() {
    const std::lock_guard held(obb_entry_mutex);
    return obb_entry;
}

extern "C" void swd_copy_obb_entry(std::uint32_t output, std::uint32_t capacity) {
    const auto* arena = arena_owner.load(std::memory_order_acquire);
    if (!arena || !output || !capacity) {
        return;
    }
    const auto end = std::uint64_t{output} + capacity;
    if (end > arena->Size() || arena->AccessibleEnd(output, end) < end) {
        return;
    }
    const std::lock_guard held(obb_entry_mutex);
    // Both lifted consumers pass a 1 KiB scratch buffer.
    auto* destination = g_mem + output;
    if (obb_entry.size() >= capacity) {
        destination[0] = '\0';
        return;
    }
    std::memcpy(destination, obb_entry.c_str(), obb_entry.size() + 1);
}

extern "C" int rc_call(rc_state* state, std::uint32_t ret, std::uint32_t sp) {
    // Propagate the saved guest state to the CPU dispatcher. The generated
    // entry table also contains the return addresses used to resume callers.
    return rc_get_pc(state) != ret || state->r[13] != sp;
}

extern "C" void rc_bad_entry(rc_state* state) {
    ARMBAT_LOG_ERROR("SwdAot", "invalid entry at %08x", rc_get_pc(state));
    std::abort();
}
