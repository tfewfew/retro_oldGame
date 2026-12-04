#include "swd_aot.h"

#include <algorithm>
#include <climits>
#include <cstdlib>
#include <cstring>
#include <iterator>
#include <mutex>
#include <optional>
#include <stdexcept>
#include <string>
#include <string_view>

#include <sys/stat.h>

#include "armbat/guest_arena.h"
#include "armbat/guest_heap.h"
#include "armbat/guest_memory.h"
#include "armbat/log.h"
#include "playfield.h"
#include "swd_files.h"
#include "swd_game_state.h"
#include "static_images.h"

extern "C" {
extern const rc_module swd_module;
std::uint8_t* g_mem = nullptr;
}

namespace {
using swd::Address;

constexpr Address kStackBase = 0x00800000;
constexpr Address kStackSize = 1u << 20;
constexpr Address kStackTop = kStackBase + kStackSize - 64;
constexpr Address kReturnAddress = 0x00f00000;
constexpr Address kStackGuard = 0xdf494;

struct GameStorage {
    armbat::GuestArena arena;
    armbat::GuestHeap heap{arena, 0x02000000, 64u << 20};
    armbat::GuestHeap pixels{arena, 0x10000000, 128u << 20};
    armbat::GuestMemory mappings{arena, 0x20000000, 0xc0000000, 0xc0000000, 0xc0000000};
};

GameStorage& Storage() {
    // The game process owns the arena for the lifetime of the native resources.
    static auto* const storage = new GameStorage;
    return *storage;
}

std::mutex obb_entry_mutex;
std::string obb_entry;

bool ReadFileStatus(std::uint32_t address, struct stat& status) {
    const auto path = swd::ReadGameString(address);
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
constexpr std::uint32_t kRoles = 0xf7748;
constexpr std::uint32_t kRoleCount = 300;

rc_fn FindGameFunction(Address pc) {
    const auto offset = pc - swd_base;
    const auto* first = swd_module.funcs;
    const auto* end = first + swd_module.count;
    const auto* found = std::lower_bound(first, end, offset, [](const rc_func& fn, Address addr) {
        return fn.addr < addr;
    });
    return found != end && found->addr == offset ? found->fn : nullptr;
}

}  // namespace

namespace swd {

void InitializeGameStorage() {
    auto& storage = Storage();
    auto& arena = storage.arena;
    if (!arena.Ok()) {
        throw std::runtime_error(arena.Error());
    }
    const auto& image = armbat::SwdStaticImages().front();
    if (!arena.Map(kStackBase, kStackSize) || !arena.Map(image.base, image.size)) {
        throw std::runtime_error("Unable to map Tianzhihen game storage");
    }
    std::string error;
    if (!storage.heap.Init(&error) || !storage.pixels.Init(&error)) {
        throw std::runtime_error(error);
    }
    for (const auto& content : image.contents) {
        std::memcpy(arena.Ptr(image.base + content.offset), content.data.data(), content.data.size());
    }
    const std::uint32_t guard = arc4random();
    std::memcpy(arena.Ptr(image.base + kStackGuard), &guard, sizeof(guard));
    swd_base = image.base;
    g_mem = reinterpret_cast<std::uint8_t*>(arena.Base());
}

armbat::GuestArena& GameArena() { return Storage().arena; }
armbat::GuestHeap& GameHeap() { return Storage().heap; }
armbat::GuestHeap& SurfacePixelHeap() { return Storage().pixels; }
armbat::GuestMemory& GameMappings() { return Storage().mappings; }

std::byte* Mapped(Address address, std::size_t size, bool writable) {
    auto& arena = GameArena();
    if (!address || !size || size > arena.Size() - address || !arena.IsMapped(address, size)) {
        return nullptr;
    }
    const auto end = std::uint64_t{address} + size;
    if (writable && arena.AccessibleEnd(address, end) < end) {
        return nullptr;
    }
    return arena.Ptr(address);
}

std::optional<std::string_view> ReadGameString(Address address) {
    const auto* bytes = reinterpret_cast<const char*>(Mapped(address, 1));
    if (!bytes) {
        return std::nullopt;
    }
    for (std::size_t size = 0; size < PATH_MAX && std::uint64_t{address} + size <= UINT32_MAX; ++size) {
        if (!Mapped(address + size, 1)) {
            break;
        }
        if (!bytes[size]) {
            return std::string_view(bytes, size);
        }
    }
    return std::nullopt;
}

Address GameCode::Call(Address offset, std::initializer_list<Address> arguments) {
    std::fill(std::begin(registers_.r), std::end(registers_.r), 0);
    const auto register_count = std::min<std::size_t>(arguments.size(), 4);
    std::copy_n(arguments.begin(), register_count, registers_.r);

    const auto bytes = (arguments.size() - register_count) * sizeof(Address);
    if (bytes > kStackTop - kStackBase) {
        throw std::runtime_error("Tianzhihen entry arguments exceed the game stack");
    }
    registers_.r[13] = (kStackTop - bytes) & ~Address{7};
    if (bytes) {
        std::memcpy(GameArena().Ptr(registers_.r[13]), arguments.begin() + register_count, bytes);
    }
    registers_.r[14] = kReturnAddress;
    registers_.cpsr = 0x10;
    Address pc = swd_base + offset;
    rc_set_pc(&registers_, pc);
    while (pc != kReturnAddress) {
        const auto function = FindGameFunction(pc);
        if (function) {
            function(&registers_);
            const auto next = rc_get_pc(&registers_);
            if (next != pc) {
                pc = next;
                continue;
            }
        }
        ARMBAT_LOG_ERROR("SwdAot", "Call %08x stopped at %08x (lr=%08x)",
                        offset, pc, registers_.r[14]);
        throw std::runtime_error("Tianzhihen game call failed");
    }
    return registers_.r[0];
}

int PlayerScreenPosition() {
    if (SWD_GAME_READ(input_lock) != 0 || SWD_GAME_READ(ui_mode) != 0) {
        return -1;
    }
    const auto actor = SWD_GAME_READ(main_actor);
    if (actor >= kRoleCount) {
        return -1;
    }
    const Viewport viewport{{static_cast<std::int32_t>(SWD_GAME_READ(viewport.left)),
                             static_cast<std::int32_t>(SWD_GAME_READ(viewport.top))}};
    const auto offset = kRoles + actor * sizeof(RoleRecordLayout) + offsetof(RoleRecordLayout, position);
    WorldPosition position;
    const auto* bytes = Mapped(swd_base + offset, sizeof(position));
    if (!bytes) {
        return -1;
    }
    std::memcpy(&position, bytes, sizeof(position));
    const auto screen = ProjectToPlayfield(position, viewport);
    return screen ? (screen->y << 16) | screen->x : -1;
}
}  // namespace swd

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
    const auto dir = swd::ReadGameString(directory);
    const auto name = swd::ReadGameString(filename);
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
    auto* destination = reinterpret_cast<char*>(swd::Mapped(output, capacity, true));
    if (!destination) {
        return;
    }
    const std::lock_guard held(obb_entry_mutex);
    // Both lifted consumers pass a 1 KiB scratch buffer.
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
