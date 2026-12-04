#include "swd_sdl_abi.h"

#include <cstdio>
#include <mutex>

#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>

#include "armbat/guest_memory.h"
#include "rc_runtime.h"
#include "swd_files.h"
#include "swd_rw_stream.h"

namespace swd {
namespace {
std::mutex standalone_files_mutex;

Address ArenaAddress(SDL_RWops* stream) {
    return stream ? static_cast<Address>(reinterpret_cast<std::uintptr_t>(stream) -
                                         reinterpret_cast<std::uintptr_t>(g_mem)) : 0;
}

SDL_RWops* AllocateArenaStream() {
    const auto address = Game()->Heap().Allocate(sizeof(SDL_RWops));
    auto* stream = address ? sdl::Memory<SDL_RWops>(address) : nullptr;
    if (!stream && address) {
        Game()->Heap().Release(address);
    }
    return stream;
}

void ReleaseArenaStream(SDL_RWops* stream) {
    *stream = {};
    Game()->Heap().Release(ArenaAddress(stream));
}

int CloseArenaDiskStream(SDL_RWops* stream) {
    const int status = std::fclose(stream->hidden.stdio.fp);
    ReleaseArenaStream(stream);
    return status;
}

SDL_RWops* ArenaStream(Address address) {
    if (Game()->Heap().UsableSize(address) < sizeof(SDL_RWops)) {
        return nullptr;
    }
    auto* stream = sdl::Memory<SDL_RWops>(address);
    return stream && (stream->type == SDL_RWOPS_UNKNOWN ||
           (stream->type == SDL_RWOPS_STDFILE && stream->close == CloseArenaDiskStream))
        && stream->close ? stream : nullptr;
}

const char* DiskMode(const char* path, std::uint32_t access, std::uint32_t disposition) {
    constexpr auto kRead = 0x80000000u;
    constexpr auto kWrite = 0x40000000u;
    constexpr auto kOpenExisting = 3u;
    constexpr auto kOpenAlways = 4u;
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

RwStream OpenGameFile(Address path, std::uint32_t access, std::uint32_t disposition, bool arena) {
    const auto name = ReadGameString(path);
    if (!name) {
        return {};
    }
    if (name->empty()) {
        const auto* tag = Mapped(path, 2);
        if (!tag || tag[1] != std::byte{1}) {
            return {};
        }
        const auto entry = SelectedObbEntry();
        return arena ? OpenArchiveStream(entry.c_str(), AllocateArenaStream, ReleaseArenaStream)
                     : OpenArchiveStream(entry.c_str());
    }
    auto* file = std::fopen(name->data(), DiskMode(name->data(), access, disposition));
    if (!file) {
        return {};
    }
    RwStream stream(SDL_RWFromFP(file, SDL_TRUE));
    if (!stream) {
        std::fclose(file);
        return {};
    }
    if (!arena) {
        return stream;
    }
    auto* storage = AllocateArenaStream();
    if (!storage) {
        return {};
    }
    // Use SDL's stdio operations on the in-place SDL_RWops. The close routine
    // releases the same arena allocation that holds the native fields.
    *storage = *stream;
    storage->close = CloseArenaDiskStream;
    SDL_FreeRW(stream.release());
    return RwStream(storage);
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

void Return(rc_state* state, std::uint32_t value) {
    state->r[0] = value;
    rc_set_pc(state, state->r[14]);
}
}  // namespace
}  // namespace swd

extern "C" {
SDL_RWops* swd_open_file(std::uint32_t path, std::uint32_t access, std::uint32_t disposition) {
    return swd::OpenGameFile(path, access, disposition, false).release();
}

int swd_close_cfile(std::uint8_t* file) {
    auto* stream = swd_cfile_stream(file);
    swd_cfile_set_stream(file, nullptr);
    return !stream || SDL_RWclose(stream) == 0;
}

int swd_read_file(SDL_RWops* stream, std::uint32_t buffer, std::uint32_t length, std::uint32_t transferred) {
    return swd::TransferStream(stream, buffer, length, transferred, false);
}

int swd_write_file(SDL_RWops* stream, std::uint32_t buffer, std::uint32_t length, std::uint32_t transferred) {
    return swd::TransferStream(stream, buffer, length, transferred, true);
}

Sint64 swd_seek_file(SDL_RWops* stream, Sint64 offset, int whence) {
    if (!stream) {
        return -1;
    }
    const auto position = SDL_RWseek(stream, offset, whence);
    return position >= 0 && stream->type == SDL_RWOPS_STDFILE ? 0 : position;
}

Sint64 swd_file_size(SDL_RWops* stream) {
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

void swd_f_000d0b70(rc_state* state) {
    std::uint32_t disposition = 0;
    swd::sdl::Read(state->r[13], disposition);
    auto stream = swd::OpenGameFile(state->r[0], state->r[1], disposition, true);
    swd::Return(state, swd::ArenaAddress(stream.release()));
}

void swd_f_000d0d00(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    swd::Return(state, swd_read_file(swd::ArenaStream(state->r[0]), state->r[1], state->r[2], state->r[3]));
}

void swd_f_000d0ddc(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    swd::Return(state, swd_write_file(swd::ArenaStream(state->r[0]), state->r[1], state->r[2], state->r[3]));
}

void swd_f_000d0ed4(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    auto* stream = swd::ArenaStream(state->r[0]);
    swd::Return(state, static_cast<std::uint32_t>(stream ? SDL_RWtell(stream) : -1));
}

void swd_f_000d0f54(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    const auto position = swd_seek_file(swd::ArenaStream(state->r[0]), swd::sdl::Int(state->r[1]),
                                        swd::sdl::Int(state->r[3]));
    swd::Return(state, static_cast<std::uint32_t>(position));
}

void swd_f_000d0ff4(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    auto* stream = swd::ArenaStream(state->r[0]);
    swd::Return(state, stream && SDL_RWclose(stream) == 0);
}

void swd_f_000d10d0(rc_state* state) {
    const std::lock_guard lock(swd::standalone_files_mutex);
    auto* stream = swd::ArenaStream(state->r[0]);
    swd::Return(state, static_cast<std::uint32_t>(swd_file_size(stream)));
}
}  // extern "C"
