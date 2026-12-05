#include "swd_aot.h"

#include <algorithm>
#include <array>
#include <cerrno>
#include <climits>
#include <cstdlib>
#include <cstring>
#include <iterator>
#include <map>
#include <mutex>
#include <new>
#include <optional>
#include <span>
#include <stdexcept>
#include <string>
#include <string_view>
#include <system_error>

#include <android/log.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#include "swd_allocator.h"
#include "swd_files.h"
#include "swd_runtime.h"
#include "static_images.h"

extern "C" {
extern const rc_module swd_module;
std::uint8_t* g_mem = nullptr;
std::uint32_t swd_stack_canary;
}

namespace {
using swd::Address;

constexpr Address kStackBase = 0x00800000;
constexpr Address kStackSize = 1u << 20;
constexpr std::size_t kStackEndPadding = 64;
constexpr Address kReturnAddress = 0x00f00000;
constexpr Address kHeapBase = 0x02000000;
constexpr std::size_t kHeapSize = 64u << 20;
constexpr Address kPixelsBase = 0x10000000;
constexpr std::size_t kPixelsSize = 128u << 20;
constexpr Address kSnapshotsStart = 0x20000000;
constexpr Address kSnapshotsEnd = 0xc0000000;
constexpr std::size_t kOffsetSpaceSize = std::size_t{1} << 32;

struct StorageRange {
    std::size_t start, end;
};

struct GameStorage {
    const std::size_t page_size = static_cast<std::size_t>(getpagesize());
    std::array<StorageRange, 4> regions{};
    std::span<std::uint8_t> stack;
    swd::GameAllocator heap;
    swd::GameAllocator pixels;
    std::mutex snapshots_mutex;
    std::map<std::size_t, std::size_t> snapshots;
};

GameStorage& Storage() {
    // Native resources share this storage for the lifetime of the game process.
    static auto* const storage = new GameStorage;
    return *storage;
}

std::size_t PageEnd(std::size_t offset, std::size_t page_size) {
    return (offset + page_size - 1) & ~(page_size - 1);
}

std::size_t ReadableBytes(Address offset) {
    if (!g_mem || !offset) {
        return 0;
    }
    auto& storage = Storage();
    if (offset < kSnapshotsStart) {
        for (const auto& region : storage.regions) {
            if (region.start <= offset && offset < region.end) {
                return region.end - offset;
            }
        }
    } else if (offset < kSnapshotsEnd) {
        const std::lock_guard lock(storage.snapshots_mutex);
        const auto next = storage.snapshots.upper_bound(offset);
        if (next != storage.snapshots.begin()) {
            const auto [start, end] = *std::prev(next);
            if (offset < end) {
                return end - offset;
            }
        }
    }
    return 0;
}

bool DiscardSnapshot(std::size_t start, std::size_t end) {
    // Keep the span reserved while discarding all of its committed pages.
    return mmap(g_mem + start, end - start, PROT_NONE,
                MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED | MAP_NORESERVE, -1, 0) != MAP_FAILED;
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
    const auto page_size = storage.page_size;
    const auto& image = SwdStaticImages().front();
    const auto image_start = image.base & ~(page_size - 1);
    const auto image_end = PageEnd(std::size_t{image.base} + image.size, page_size);
    storage.regions = {{
        {kStackBase, kStackBase + kStackSize},
        {kHeapBase, kHeapBase + kHeapSize},
        {image_start, image_end},
        {kPixelsBase, kPixelsBase + kPixelsSize},
    }};
    // Lifted code still indexes its data with offsets relative to this base.
    auto* memory = static_cast<std::uint8_t*>(mmap(nullptr, kOffsetSpaceSize, PROT_NONE,
        MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0));
    if (memory == MAP_FAILED) {
        throw std::system_error(errno, std::generic_category(), "Reserve Tianzhihen game storage");
    }
    try {
        for (const auto& [start, end] : storage.regions) {
            if (mprotect(memory + start, end - start, PROT_READ | PROT_WRITE) != 0) {
                throw std::system_error(errno, std::generic_category(), "Commit Tianzhihen game storage");
            }
        }
        storage.heap.Initialize(reinterpret_cast<std::byte*>(memory + kHeapBase), kHeapSize);
        storage.pixels.Initialize(reinterpret_cast<std::byte*>(memory + kPixelsBase), kPixelsSize);
    } catch (...) {
        munmap(memory, kOffsetSpaceSize);
        throw;
    }
    storage.stack = {memory + kStackBase, kStackSize - kStackEndPadding};
    for (const auto& content : image.contents) {
        std::memcpy(memory + image.base + content.offset, content.data.data(), content.data.size());
    }
    swd_stack_canary = arc4random();
    swd_base = image.base;
    g_mem = memory;
}

std::byte* ToNativePointer(Address offset) {
    return offset && g_mem ? reinterpret_cast<std::byte*>(g_mem + offset) : nullptr;
}

Address ToGameOffset(const void* pointer) {
    if (!pointer || !g_mem) {
        return 0;
    }
    const auto offset = reinterpret_cast<std::uintptr_t>(pointer) -
                        reinterpret_cast<std::uintptr_t>(g_mem);
    return offset < kOffsetSpaceSize ? static_cast<Address>(offset) : 0;
}

GameAllocator& GameHeap() { return Storage().heap; }
GameAllocator& SurfacePixelHeap() { return Storage().pixels; }

std::byte* MapDiskSnapshot(int descriptor, std::size_t size) {
    if (!g_mem || descriptor < 0 || !size || size > kSnapshotsEnd - kSnapshotsStart) {
        return nullptr;
    }
    auto& storage = Storage();
    const auto length = PageEnd(size, storage.page_size);
    const std::lock_guard lock(storage.snapshots_mutex);
    std::size_t start = kSnapshotsStart;
    for (const auto& [next_start, next_end] : storage.snapshots) {
        if (next_start - start >= length) {
            break;
        }
        start = next_end;
    }
    if (length > kSnapshotsEnd - start) {
        return nullptr;
    }
    const auto end = start + length;
    decltype(storage.snapshots)::iterator entry;
    try {
        entry = storage.snapshots.emplace(start, end).first;
    } catch (const std::bad_alloc&) {
        return nullptr;
    }
    auto* bytes = g_mem + start;
    if (mprotect(bytes, length, PROT_READ | PROT_WRITE) != 0) {
        storage.snapshots.erase(entry);
        return nullptr;
    }
    // Keep the snapshot valid if a save is truncated after it is opened.
    for (std::size_t filled = 0; filled < size;) {
        const auto count = pread(descriptor, bytes + filled, size - filled, static_cast<off_t>(filled));
        if (count < 0 && errno == EINTR) {
            continue;
        }
        if (count < 0) {
            if (DiscardSnapshot(start, end)) {
                storage.snapshots.erase(entry);
            }
            return nullptr;
        }
        if (count == 0) {
            break;  // Fresh anonymous pages already contain zeroes.
        }
        filled += static_cast<std::size_t>(count);
    }
    return reinterpret_cast<std::byte*>(bytes);
}

void UnmapDiskSnapshot(void* address, std::size_t size) {
    auto& storage = Storage();
    const auto start = ToGameOffset(address);
    const std::lock_guard lock(storage.snapshots_mutex);
    const auto entry = storage.snapshots.find(start);
    if (entry != storage.snapshots.end() && size <= kSnapshotsEnd - kSnapshotsStart &&
        entry->second - start == PageEnd(size, storage.page_size) && DiscardSnapshot(start, entry->second)) {
        storage.snapshots.erase(entry);
    }
}

std::size_t ReadableGameBytes(const void* pointer) {
    return ReadableBytes(ToGameOffset(pointer));
}

std::byte* Mapped(Address address, std::size_t size) {
    return size && size <= ReadableBytes(address) ? ToNativePointer(address) : nullptr;
}

std::byte* MappedBuffer(void* pointer, std::size_t size) {
    if (!pointer || !size) {
        return nullptr;
    }
    const auto offset = ToGameOffset(pointer);
    return offset || pointer == g_mem ? Mapped(offset, size) : static_cast<std::byte*>(pointer);
}

const std::byte* MappedBuffer(const void* pointer, std::size_t size) {
    return MappedBuffer(const_cast<void*>(pointer), size);
}

std::optional<std::string_view> ReadGameString(Address address) {
    const auto available = std::min<std::size_t>(ReadableBytes(address), PATH_MAX);
    if (!available) {
        return std::nullopt;
    }
    const auto* bytes = reinterpret_cast<const char*>(ToNativePointer(address));
    const auto* end = static_cast<const char*>(std::memchr(bytes, 0, available));
    return end ? std::optional(std::string_view(bytes, end - bytes)) : std::nullopt;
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
        __android_log_print(ANDROID_LOG_ERROR, "SwdAot", "Call %08x stopped at %p (link=%08x)",
                        entry, reinterpret_cast<void*>(pc), registers_.link);
        throw std::runtime_error("Tianzhihen game call failed");
    }
    return registers_.r[0];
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

extern "C" void swd_copy_selected_obb_entry(char* output, std::size_t capacity) {
    if (!output || !capacity) {
        return;
    }
    const std::lock_guard held(obb_entry_mutex);
    if (obb_entry.size() >= capacity) {
        output[0] = '\0';
        return;
    }
    std::memcpy(output, obb_entry.c_str(), obb_entry.size() + 1);
}

extern "C" void swd_copy_obb_entry(char* output, std::size_t capacity) {
    swd_copy_selected_obb_entry(reinterpret_cast<char*>(swd::MappedBuffer(output, capacity)), capacity);
}

extern "C" void rc_bad_entry(rc_state* state) {
    __android_log_print(ANDROID_LOG_ERROR, "SwdAot", "invalid entry at %p", reinterpret_cast<void*>(state->pc));
    std::abort();
}
