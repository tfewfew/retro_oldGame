#include "swd_sdl_abi.h"

#include <cstdio>
#include <mutex>
#include <string>
#include <vector>

#include <android/log.h>
#include <sys/stat.h>
#include <unistd.h>

#include "swd_aot.h"
#include "swd_files.h"
#include "swd_runtime.h"
#include "swd_rw_stream.h"

namespace swd {
namespace {
std::mutex stream_mutex;

constexpr std::uint32_t kRead = 0x80000000u;
constexpr std::uint32_t kWrite = 0x40000000u;
constexpr std::uint32_t kOpenExisting = 3u;
constexpr std::uint32_t kOpenAlways = 4u;

const char* DiskMode(const char* path, std::uint32_t access, std::uint32_t disposition) {
    if (!(access & kWrite)) {
        return "rb";
    }
    if (disposition == kOpenExisting) {
        return "rb+";
    }
    if (!(access & kRead)) {
        return "wb";
    }
    if (disposition == kOpenAlways) {
        // The original mode selection probes readability before opening for update.
        if (auto* probe = std::fopen(path, "rb")) {
            std::fclose(probe);
            return "rb+";
        }
    }
    return "wb+";
}

RwStream OpenDiskFile(const char* path, std::uint32_t access, std::uint32_t disposition) {
    auto* file = std::fopen(path, DiskMode(path, access, disposition));
    if (!file) {
        return {};
    }
    RwStream stream(SDL_RWFromFP(file, SDL_TRUE));
    if (!stream) {
        std::fclose(file);
        return {};
    }
    return stream;
}

RwStream OpenGameFile(const char* path, std::uint32_t access, std::uint32_t disposition) {
    const auto name = ReadGameString(path);
    if (!name) {
        return {};
    }
    if (!name->empty()) {
        return OpenDiskFile(name->data(), access, disposition);
    }
    const auto* tag = MappedBuffer(path, 2);
    if (!tag || tag[1] != std::byte{1}) {
        return {};
    }
    const auto entry = SelectedObbEntry();
    return OpenArchiveStream(entry.c_str());
}

SwdFileTransfer TransferStream(SDL_RWops* stream, void* buffer, std::size_t length, bool write) {
    auto* data = MappedBuffer(buffer, length);
    if (!stream || (length && !data)) {
        return {SIZE_MAX, 0};
    }
    const bool archive = stream->type != SDL_RWOPS_STDFILE;
    if (archive && write) {
        return {SIZE_MAX, 0};
    }
    std::size_t count = 0;
    if (length) {
        count = write ? SDL_RWwrite(stream, data, 1, length) : SDL_RWread(stream, data, 1, length);
    }
    return {count, archive ? count != 0 : count == length};
}

void* LoadPointer(const std::uint8_t* storage) {
    void* pointer;
    std::memcpy(&pointer, storage, sizeof(pointer));
    return pointer;
}

void StorePointer(std::uint8_t* storage, void* pointer) {
    std::memcpy(storage, &pointer, sizeof(pointer));
}

}  // namespace
}  // namespace swd

extern "C" {
SDL_RWops* swd_act_streams[SWD_RESOURCE_STREAM_COUNT]{};
SDL_RWops* swd_tsw_streams[SWD_RESOURCE_STREAM_COUNT]{};
SDL_RWops* swd_fight_dialogue_stream = nullptr;
SDL_RWops* swd_monster_data_stream = nullptr;
SDL_RWops* swd_level_data_stream = nullptr;
char swd_file_scratch[SWD_OBB_ENTRY_CAPACITY]{};

SDL_RWops* swd_open_file(const char* path, std::uint32_t access, std::uint32_t disposition) {
    return swd::OpenGameFile(path, access, disposition).release();
}

SDL_RWops* swd_open_asset_stream(const char* path) {
    return swd_open_file(path, swd::kRead, swd::kOpenExisting);
}

SDL_RWops* swd_open_resource_stream(const char* name) {
    const auto filename = swd::ReadGameString(name);
    const auto directory = swd::ReadGameString(swd_file_paths->resources);
    if (!filename || !directory) {
        return nullptr;
    }
    std::string path(*directory);
    if (!path.empty() && path.back() != '/') {
        path.push_back('/');
    }
    path.append(*filename);
    if (swd_file_exists(path.c_str())) {
        return swd_open_asset_stream(path.c_str());
    }
    if (swd_select_obb_entry("Resource", name) != 1) {
        return nullptr;
    }
    const auto entry = swd::SelectedObbEntry();
    return swd::OpenArchiveStream(entry.c_str()).release();
}

void swd_copy_game_file(SDL_RWops* source, const char* destination) {
    swd::RwStream input(source);
    if (!input) {
        __android_log_print(ANDROID_LOG_DEBUG, "SWD3E DebugLog", "FileCopy: unable to open source");
        return;
    }
    if (!destination || !*destination) {
        return;
    }
    const auto size = swd_file_size(input.get());
    std::vector<std::byte> data;
    if (size <= 0 || static_cast<Uint64>(size) > data.max_size()) {
        return;
    }
    data.resize(static_cast<std::size_t>(size));
    if (SDL_RWread(input.get(), data.data(), 1, data.size()) != data.size()) {
        return;
    }
    input.reset();
    // CREATE_ALWAYS with read/write access. Read fully before truncating.
    constexpr Uint32 kCreateAlways = 2;
    auto output = swd::OpenDiskFile(destination, swd::kRead | swd::kWrite, kCreateAlways);
    if (output) {
        SDL_RWwrite(output.get(), data.data(), 1, data.size());
    }
}

SDL_RWops* swd_open_act_stream(const char* path) {
    auto* stream = swd_open_asset_stream(path);
    if (!stream) {
        __android_log_print(ANDROID_LOG_DEBUG, "SWD3E DebugLog", "OpenAct - Open error!\r\n");
    }
    return stream;
}

int swd_close_file(SDL_RWops* stream) {
    const std::lock_guard lock(swd::stream_mutex);
    return stream && SDL_RWclose(stream) == 0;
}

int swd_close_stream_slot(std::uint8_t* slot) {
    auto* stream = swd_load_stream(slot);
    swd_store_stream(slot, nullptr);
    return swd_close_file(stream);
}

void swd_close_resource_streams(SDL_RWops** streams) {
    for (int index = 0; index < SWD_RESOURCE_STREAM_COUNT; ++index) {
        swd_close_file(streams[index]);
        streams[index] = nullptr;
    }
}

int swd_close_cfile(std::uint8_t* file) {
    auto* stream = swd_load_stream(file);
    swd_store_stream(file, nullptr);
    return !stream || swd_close_file(stream);
}

SwdFileTransfer swd_read_file(SDL_RWops* stream, void* buffer, std::size_t length) {
    const std::lock_guard lock(swd::stream_mutex);
    return swd::TransferStream(stream, buffer, length, false);
}

SwdFileTransfer swd_write_file(SDL_RWops* stream, const void* buffer, std::size_t length) {
    const std::lock_guard lock(swd::stream_mutex);
    return swd::TransferStream(stream, const_cast<void*>(buffer), length, true);
}

int swd_store_transfer_count(SwdFileTransfer result, void* destination) {
    if (result.count != SIZE_MAX) {
        const auto count = static_cast<std::uint32_t>(result.count);
        if (auto* output = swd::MappedBuffer(destination, sizeof(count))) {
            std::memcpy(output, &count, sizeof(count));
        }
    }
    return result.succeeded;
}

Sint64 swd_seek_file(SDL_RWops* stream, Sint64 offset, int whence) {
    const std::lock_guard lock(swd::stream_mutex);
    if (!stream) {
        return -1;
    }
    const auto position = SDL_RWseek(stream, offset, whence);
    return position >= 0 && stream->type == SDL_RWOPS_STDFILE ? 0 : position;
}

Sint64 swd_file_size(SDL_RWops* stream) {
    const std::lock_guard lock(swd::stream_mutex);
    if (!stream) {
        return -1;
    }
    if (stream->type != SDL_RWOPS_STDFILE) {
        return SDL_RWsize(stream);
    }
    const auto position = SDL_RWtell(stream);
    if (position < 0) {
        return -1;
    }
    const auto size = SDL_RWseek(stream, 0, RW_SEEK_END);
    return size >= 0 && SDL_RWseek(stream, position, RW_SEEK_SET) >= 0 ? size : -1;
}

void* swd_map_disk_file(SDL_RWops* stream, std::size_t* size, int* descriptor) {
    *size = 0;
    *descriptor = -1;
    if (!stream || stream->type != SDL_RWOPS_STDFILE || !stream->hidden.stdio.fp) {
        return nullptr;
    }
    *descriptor = fileno(stream->hidden.stdio.fp);
    struct stat status{};
    if (*descriptor < 0 || fstat(*descriptor, &status) != 0 || status.st_size <= 0 ||
        static_cast<std::uint64_t>(status.st_size) > UINT32_MAX) {
        return nullptr;
    }
    *size = static_cast<std::size_t>(status.st_size);
    return swd::MapDiskSnapshot(*descriptor, *size);
}

void swd_unmap_disk_file(void* address, std::size_t size) {
    swd::UnmapDiskSnapshot(address, size);
}

void* swd_file_mapping(const std::uint8_t* file) {
    return swd::LoadPointer(file + offsetof(SwdFile, mapping));
}

std::size_t swd_file_mapping_size(const std::uint8_t* file) {
    std::size_t length;
    std::memcpy(&length, file + offsetof(SwdFile, mapped_length), sizeof(length));
    return length;
}

void swd_store_file_mapping(std::uint8_t* file, void* mapping, std::size_t length) {
    swd::StorePointer(file + offsetof(SwdFile, mapping), mapping);
    std::memcpy(file + offsetof(SwdFile, mapped_length), &length, sizeof(length));
}

void* swd_file_view(const std::uint8_t* file) {
    return swd::LoadPointer(file + offsetof(SwdFile, view));
}

void swd_store_file_view(std::uint8_t* file, void* view) {
    swd::StorePointer(file + offsetof(SwdFile, view), view);
}

void swd_release_file_view(std::uint8_t* file) {
    swd_heap_release(swd_file_view(file));
    swd_store_file_view(file, nullptr);
}

void* swd_file_mapping_view(std::uint8_t* file, std::size_t offset, std::size_t length) {
    const auto file_size = swd_file_mapping_size(file);
    auto* mapping = static_cast<std::byte*>(swd_file_mapping(file));
    auto* view = mapping && offset <= file_size && length <= file_size - offset
        ? mapping + offset : nullptr;
    swd_store_file_view(file, view);
    return view;
}

char* swd_file_name(const std::uint8_t* file) {
    char* filename;
    std::memcpy(&filename, file + offsetof(SwdFile, filename), sizeof(filename));
    return filename;
}

void swd_store_file_name(std::uint8_t* file, char* filename) {
    std::memcpy(file + offsetof(SwdFile, filename), &filename, sizeof(filename));
}

int swd_truncate_file(const char* path, std::uint64_t length) {
    const auto name = swd::ReadGameString(path);
    return name && length <= INT64_MAX ? truncate(name->data(), static_cast<off_t>(length)) : -1;
}

}  // extern "C"
