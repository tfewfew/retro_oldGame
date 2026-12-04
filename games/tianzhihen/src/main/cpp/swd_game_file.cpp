#include "swd_sdl_abi.h"

#include <cstdio>
#include <mutex>
#include <vector>

#include <android/log.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#include "armbat/guest_memory.h"
#include "swd_files.h"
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

RwStream OpenGameFile(Address path, std::uint32_t access, std::uint32_t disposition) {
    const auto name = ReadGameString(path);
    if (!name) {
        return {};
    }
    if (!name->empty()) {
        return OpenDiskFile(name->data(), access, disposition);
    }
    const auto* tag = Mapped(path, 2);
    if (!tag || tag[1] != std::byte{1}) {
        return {};
    }
    const auto entry = SelectedObbEntry();
    return OpenArchiveStream(entry.c_str());
}

bool TransferStream(SDL_RWops* stream, Address buffer, std::uint32_t length,
                    Address transferred, bool write) {
    auto* data = Mapped(buffer, length, !write);
    if (!stream || (length && !data)) {
        return false;
    }
    const bool archive = stream->type != SDL_RWOPS_STDFILE;
    if (archive && write) {
        return false;
    }
    std::size_t count = 0;
    if (length) {
        count = write ? SDL_RWwrite(stream, data, 1, length) : SDL_RWread(stream, data, 1, length);
    }
    sdl::Write(transferred, static_cast<std::uint32_t>(count));
    return archive ? count != 0 : count == length;
}

}  // namespace
}  // namespace swd

extern "C" {
SDL_RWops* swd_act_streams[SWD_RESOURCE_STREAM_COUNT]{};
SDL_RWops* swd_tsw_streams[SWD_RESOURCE_STREAM_COUNT]{};
SDL_RWops* swd_fight_dialogue_stream = nullptr;
SDL_RWops* swd_monster_data_stream = nullptr;
SDL_RWops* swd_level_data_stream = nullptr;

SDL_RWops* swd_open_file(std::uint32_t path, std::uint32_t access, std::uint32_t disposition) {
    return swd::OpenGameFile(path, access, disposition).release();
}

SDL_RWops* swd_open_asset_stream(std::uint32_t path) {
    return swd_open_file(path, swd::kRead, swd::kOpenExisting);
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

SDL_RWops* swd_open_act_stream(std::uint32_t path) {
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

int swd_read_file(SDL_RWops* stream, std::uint32_t buffer, std::uint32_t length, std::uint32_t transferred) {
    const std::lock_guard lock(swd::stream_mutex);
    return swd::TransferStream(stream, buffer, length, transferred, false);
}

int swd_write_file(SDL_RWops* stream, std::uint32_t buffer, std::uint32_t length, std::uint32_t transferred) {
    const std::lock_guard lock(swd::stream_mutex);
    return swd::TransferStream(stream, buffer, length, transferred, true);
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

std::uint32_t swd_map_disk_file(SDL_RWops* stream, std::uint32_t* size, int* descriptor) {
    *size = 0;
    *descriptor = -1;
    if (!stream || stream->type != SDL_RWOPS_STDFILE || !stream->hidden.stdio.fp) {
        return UINT32_MAX;
    }
    *descriptor = fileno(stream->hidden.stdio.fp);
    struct stat status{};
    if (*descriptor < 0 || fstat(*descriptor, &status) != 0 || status.st_size <= 0 ||
        static_cast<std::uint64_t>(status.st_size) > UINT32_MAX) {
        return UINT32_MAX;
    }
    *size = static_cast<std::uint32_t>(status.st_size);
    const auto address = swd::Game()->Memory().Map(0, *size, MAP_PRIVATE, *descriptor, 0, nullptr);
    return address ? address : UINT32_MAX;
}

void swd_unmap_disk_file(std::uint32_t address, std::uint32_t size) {
    if (address && address != UINT32_MAX && size) {
        swd::Game()->Memory().Unmap(address, size);
    }
}

int swd_truncate_file(std::uint32_t path, std::uint32_t length) {
    const auto name = swd::ReadGameString(path);
    return name ? truncate(name->data(), static_cast<off_t>(length)) : -1;
}

}  // extern "C"
