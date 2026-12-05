#include "swd_aot.h"

#include <algorithm>
#include <climits>
#include <cstdlib>
#include <cstring>
#include <iterator>
#include <mutex>
#include <optional>
#include <span>
#include <stdexcept>
#include <string>
#include <string_view>

#include <sys/stat.h>

#include "armbat/guest_arena.h"
#include "armbat/guest_memory.h"
#include "armbat/log.h"
#include "playfield.h"
#include "swd_allocator.h"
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
constexpr std::size_t kStackEndPadding = 64;
constexpr Address kReturnAddress = 0x00f00000;
constexpr Address kStackGuard = 0xdf494;
constexpr Address kHeapBase = 0x02000000;
constexpr std::size_t kHeapSize = 64u << 20;
constexpr Address kPixelsBase = 0x10000000;
constexpr std::size_t kPixelsSize = 128u << 20;

struct GameStorage {
    armbat::GuestArena arena;
    std::span<std::uint8_t> stack;
    swd::GameAllocator heap;
    swd::GameAllocator pixels;
    armbat::GuestMemory mappings{arena, 0x20000000, 0xc0000000, 0xc0000000, 0xc0000000};
};

GameStorage& Storage() {
    // The game process owns the arena for the lifetime of the native resources.
    static auto* const storage = new GameStorage;
    return *storage;
}

std::mutex obb_entry_mutex;
std::string obb_entry;

bool ReadFileStatus(const char* address, struct stat& status) {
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

rc_fn FindGameFunction(std::uintptr_t pc, std::uintptr_t module) {
    const auto offset = pc - module;
    const auto* first = swd_module.funcs;
    const auto* end = first + swd_module.count;
    const auto* found = std::lower_bound(first, end, offset, [](const rc_func& fn, std::uintptr_t addr) {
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
    if (!arena.Map(kHeapBase, kHeapSize) || !arena.Map(kPixelsBase, kPixelsSize)) {
        throw std::runtime_error("Unable to map Tianzhihen game heaps");
    }
    storage.stack = {reinterpret_cast<std::uint8_t*>(arena.Ptr(kStackBase)), kStackSize - kStackEndPadding};
    storage.heap.Initialize(arena.Ptr(kHeapBase), kHeapSize);
    storage.pixels.Initialize(arena.Ptr(kPixelsBase), kPixelsSize);
    for (const auto& content : image.contents) {
        std::memcpy(arena.Ptr(image.base + content.offset), content.data.data(), content.data.size());
    }
    const std::uint32_t guard = arc4random();
    std::memcpy(arena.Ptr(image.base + kStackGuard), &guard, sizeof(guard));
    swd_base = image.base;
    g_mem = reinterpret_cast<std::uint8_t*>(arena.Base());
}

armbat::GuestArena& GameArena() { return Storage().arena; }

std::byte* ToNativePointer(Address offset) {
    return offset ? GameArena().Ptr(offset) : nullptr;
}

Address ToGameOffset(const void* pointer) {
    if (!pointer) {
        return 0;
    }
    const auto offset = reinterpret_cast<std::uintptr_t>(pointer) -
                        reinterpret_cast<std::uintptr_t>(GameArena().Base());
    return offset <= UINT32_MAX ? static_cast<Address>(offset) : 0;
}

GameAllocator& GameHeap() { return Storage().heap; }
GameAllocator& SurfacePixelHeap() { return Storage().pixels; }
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

std::byte* MappedBuffer(void* pointer, std::size_t size, bool writable) {
    if (!pointer || !size) {
        return nullptr;
    }
    const auto offset = ToGameOffset(pointer);
    return offset || pointer == g_mem ? Mapped(offset, size, writable) : static_cast<std::byte*>(pointer);
}

const std::byte* MappedBuffer(const void* pointer, std::size_t size) {
    return MappedBuffer(const_cast<void*>(pointer), size);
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

std::optional<std::string_view> ReadGameString(const char* pointer) {
    if (!pointer) {
        return std::nullopt;
    }
    if (const auto offset = ToGameOffset(pointer); offset || pointer == reinterpret_cast<const char*>(g_mem)) {
        return ReadGameString(offset);
    }
    const auto length = strnlen(pointer, PATH_MAX);
    return length < PATH_MAX ? std::optional(std::string_view(pointer, length)) : std::nullopt;
}

GameCode::Argument GameCode::Argument::Pointer(const void* address) {
    return Argument(reinterpret_cast<std::uintptr_t>(address), true);
}

std::uint32_t GameCode::Argument::Word() const {
    if (pointer_ && value_) {
        const auto offset = ToGameOffset(reinterpret_cast<const void*>(value_));
        if (!offset) {
            throw std::invalid_argument("Tianzhihen pointer is outside the game memory");
        }
        return offset;
    }
    return static_cast<std::uint32_t>(value_);
}

std::uint32_t GameCode::Call(Address entry, std::initializer_list<Argument> arguments) {
    const auto stack = Storage().stack;
    const auto register_count = std::min<std::size_t>(arguments.size(), 4);
    const auto stack_words = arguments.size() - register_count;
    if (stack_words > stack.size() / sizeof(std::uint32_t)) {
        throw std::runtime_error("Tianzhihen entry arguments exceed the game stack");
    }
    const auto stack_bytes = stack_words * sizeof(std::uint32_t);

    registers_.memory = g_mem;
    registers_.stack = stack.data() + ((stack.size() - stack_bytes) & ~std::size_t{7});
    std::fill(std::begin(registers_.r), std::end(registers_.r), 0);
    for (std::size_t index = 0; index < register_count; ++index) {
        registers_.r[index] = arguments.begin()[index].Word();
    }
    for (std::size_t index = 0; index < stack_words; ++index) {
        rc_st32(registers_.stack + index * sizeof(std::uint32_t), arguments.begin()[register_count + index].Word());
    }
    registers_.link = kReturnAddress;
    registers_.cpsr = 0x10;
    const auto module = rc_instruction_address(&registers_, swd_base);
    const auto stop = rc_instruction_address(&registers_, kReturnAddress);
    rc_set_pc(&registers_, module + entry);
    while (registers_.pc != stop) {
        const auto pc = registers_.pc;
        const auto* frame = registers_.stack;
        const auto function = FindGameFunction(pc, module);
        if (function) {
            function(&registers_);
            if (registers_.pc != pc || registers_.stack != frame) {
                continue;
            }
        }
        ARMBAT_LOG_ERROR("SwdAot", "Call %08x stopped at %p (link=%08x)",
                        entry, reinterpret_cast<void*>(pc), registers_.link);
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

extern "C" std::uint32_t swd_game_offset(const void* pointer) {
    return swd::ToGameOffset(pointer);
}

extern "C" int swd_file_exists(const char* path) {
    struct stat status;
    return ReadFileStatus(path, status);
}

extern "C" std::uint64_t swd_file_last_modified(const char* path) {
    struct stat status;
    if (!ReadFileStatus(path, status)) {
        return 0;
    }
    return static_cast<std::uint64_t>(status.st_mtim.tv_sec) * 1000 +
        status.st_mtim.tv_nsec / 1000000;
}

extern "C" int swd_select_obb_entry(const char* directory, const char* filename) {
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

extern "C" void swd_copy_obb_entry(char* output, std::size_t capacity) {
    auto* destination = reinterpret_cast<char*>(swd::MappedBuffer(output, capacity, true));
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

extern "C" void rc_bad_entry(rc_state* state) {
    ARMBAT_LOG_ERROR("SwdAot", "invalid entry at %p", reinterpret_cast<void*>(state->pc));
    std::abort();
}
