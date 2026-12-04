#include "armbat/swd_aot.h"

#include <algorithm>
#include <array>
#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <mutex>

#include "armbat/guest_arena.h"
#include "armbat/log.h"
#include "playfield.h"

extern "C" {
extern const rc_module sdl_module, image_module, mixer_module, ttf_module, smpeg_module, swd_module;
std::uint8_t* g_mem = nullptr;
}

namespace {
struct Module {
    const rc_module& code;
    std::uint32_t exec_size;
    std::atomic<std::uint32_t> base{0};
};

Module modules[] = {
    {sdl_module, 0xb3d78},
    {image_module, 0x33eb4},
    {mixer_module, 0x0bf9c},
    {ttf_module, 0x6850c},
    {swd_module, 0xdd468},
    {smpeg_module, 0x335a0},
};
std::atomic<const armbat::GuestArena*> arena_owner{nullptr};
std::mutex registration;

// libSWD3E.so globals from the fingerprinted Android release. PlayConsole
// projects Role[MainActor].x/y to the 640x480 playfield by subtracting gView.x/y.
constexpr std::uint32_t kMainActor = 0x1093ac;
constexpr std::uint32_t kRoles = 0xf7748;
constexpr int kRoleCount = 300;
constexpr std::uint32_t kView = 0xece28;
constexpr std::uint32_t kInputLocked = 0xeb698;
constexpr std::uint32_t kUiMode = 0x1080ac;

struct Import {
    const char* module;
    std::uint32_t offset;
    const char* symbol;
    bool weak;
};
constexpr Import imports[] = {
#include "swd-imports.inc"
};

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

bool AotAuditImports(const GuestArena& arena) {
    unsigned resolved = 0, weak_null = 0, invalid = 0;
    for (const auto& entry : imports) {
        const auto module = std::find_if(std::begin(modules), std::end(modules), [&](const auto& m) {
            return std::strcmp(m.code.soname, entry.module) == 0;
        });
        const auto base = module == std::end(modules) ? 0 : module->base.load();
        const auto slot = base + entry.offset;
        std::uint32_t value = 0;
        if (base && arena.IsMapped(slot, sizeof(value))) {
            std::memcpy(&value, arena.Ptr(slot), sizeof(value));
            if (value && arena.IsMapped(value & ~1u)) {
                ++resolved;
                continue;
            }
            if (!value && entry.weak) {
                ++weak_null;
                continue;
            }
        }
        ++invalid;
        ARMBAT_LOG_ERROR("SwdAot", "invalid import: %s %s slot=%08x target=%08x",
                         entry.module, entry.symbol, slot, value);
    }
    ARMBAT_LOG_INFO("SwdAot", "imports: %u mapped, %u weak null, %u invalid",
                    resolved, weak_null, invalid);
    return invalid == 0;
}

// Called on the guest game thread through SetGameMode after a gameplay tick.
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

extern "C" int rc_call(rc_state* state, std::uint32_t ret, std::uint32_t sp) {
    // Propagate the saved guest state to the CPU dispatcher. The generated
    // entry table also contains the return addresses used to resume callers.
    return rc_get_pc(state) != ret || state->r[13] != sp;
}

extern "C" void rc_bad_entry(rc_state* state) {
    ARMBAT_LOG_ERROR("SwdAot", "invalid entry at %08x", rc_get_pc(state));
    std::abort();
}
