#include "swd_sdl_abi.h"

#include <mutex>
#include <unordered_map>

#include "armbat/guest_stdio.h"
#include "armbat/handles.h"
#include "rc_runtime.h"
#include "swd_files.h"
#include "swd_rw_stream.h"

namespace swd {
namespace {
armbat::GuestStdio* disk_files;
std::mutex archive_files_mutex;
std::unordered_map<Address, RwStream> archive_files;

Address OpenArchiveFile() {
    const auto entry = SelectedObbEntry();
    auto stream = OpenArchiveStream(entry.c_str());
    if (!stream) {
        return 0;
    }
    const std::lock_guard lock(archive_files_mutex);
    const auto handle = armbat::RegisterHostHandle(stream.get());
    archive_files.emplace(handle, std::move(stream));
    return handle;
}

SDL_RWops* FindArchiveFile(Address handle) {
    const auto found = archive_files.find(handle);
    return found == archive_files.end() ? nullptr : found->second.get();
}

Address OpenDiskFile(const char* path, std::uint32_t access, std::uint32_t disposition) {
    constexpr auto kRead = 0x80000000u;
    constexpr auto kWrite = 0x40000000u;
    constexpr auto kOpenExisting = 3u;
    constexpr auto kOpenAlways = 4u;
    if (!(access & kWrite)) {
        return disk_files->OpenStream(path, "rb");
    }
    if (disposition == kOpenExisting) {
        return disk_files->OpenStream(path, "rb+");
    }
    if (!(access & kRead)) {
        return disk_files->OpenStream(path, "wb");
    }
    if (disposition == kOpenAlways) {
        // The original mode selection probes readability before opening for update.
        if (auto* probe = std::fopen(path, "rb")) {
            std::fclose(probe);
            return disk_files->OpenStream(path, "rb+");
        }
    }
    return disk_files->OpenStream(path, "wb+");
}

bool TransferFile(Address handle, Address buffer, std::uint32_t length, Address transferred, bool write) {
    auto* data = Mapped(buffer, length, !write);
    if (length && !data) {
        return false;
    }
    const std::lock_guard lock(archive_files_mutex);
    std::size_t count = 0;
    if (auto* archive = FindArchiveFile(handle)) {
        if (write) {
            return false;
        }
        count = SDL_RWread(archive, data, 1, length);
        sdl::Write(transferred, static_cast<std::uint32_t>(count));
        return count != 0;
    }
    if (auto* file = disk_files->BorrowStream(handle); file && length) {
        count = write ? std::fwrite(data, 1, length, file) : std::fread(data, 1, length, file);
    }
    sdl::Write(transferred, static_cast<std::uint32_t>(count));
    return count == length;
}

std::int64_t TellFile(Address handle) {
    const std::lock_guard lock(archive_files_mutex);
    if (auto* archive = FindArchiveFile(handle)) {
        return SDL_RWtell(archive);
    }
    auto* file = disk_files->BorrowStream(handle);
    return file ? ftello(file) : -1;
}

std::int64_t SeekFile(Address handle, std::int64_t offset, int whence) {
    const std::lock_guard lock(archive_files_mutex);
    if (auto* archive = FindArchiveFile(handle)) {
        return SDL_RWseek(archive, offset, whence);
    }
    if (auto* file = disk_files->BorrowStream(handle)) {
        return fseeko(file, offset, whence) == 0 ? 0 : -1;
    }
    return -1;
}

std::int64_t FileSize(Address handle) {
    const std::lock_guard lock(archive_files_mutex);
    if (auto* archive = FindArchiveFile(handle)) {
        return SDL_RWsize(archive);
    }
    auto* file = disk_files->BorrowStream(handle);
    if (!file) {
        return -1;
    }
    const auto position = ftello(file);
    if (position < 0 || fseeko(file, 0, SEEK_END) != 0) {
        return -1;
    }
    const auto size = ftello(file);
    return fseeko(file, position, SEEK_SET) == 0 ? size : -1;
}

bool CloseFile(Address handle) {
    const std::lock_guard lock(archive_files_mutex);
    const auto archive = archive_files.find(handle);
    if (archive == archive_files.end()) {
        return disk_files->CloseStream(handle) == 0;
    }
    armbat::UnregisterHostHandle(handle);
    archive_files.erase(archive);
    return true;
}

void Return(rc_state* state, std::uint32_t value) {
    state->r[0] = value;
    rc_set_pc(state, state->r[14]);
}
}  // namespace

void InitializeGameFiles(armbat::GuestStdio& stdio) {
    disk_files = &stdio;
}
}  // namespace swd

extern "C" {
void swd_f_000d0b70(rc_state* state) {
    const auto name = swd::ReadGameString(state->r[0]);
    if (!name) {
        swd::Return(state, 0);
    } else if (name->empty()) {
        const auto* tag = swd::Mapped(state->r[0], 2);
        swd::Return(state, tag && tag[1] == std::byte{1} ? swd::OpenArchiveFile() : 0);
    } else {
        std::uint32_t disposition = 0;
        swd::sdl::Read(state->r[13], disposition);
        swd::Return(state, swd::OpenDiskFile(name->data(), state->r[1], disposition));
    }
}

void swd_f_000d0d00(rc_state* state) {
    swd::Return(state, swd::TransferFile(state->r[0], state->r[1], state->r[2], state->r[3], false));
}

void swd_f_000d0ddc(rc_state* state) {
    swd::Return(state, swd::TransferFile(state->r[0], state->r[1], state->r[2], state->r[3], true));
}

void swd_f_000d0ed4(rc_state* state) {
    swd::Return(state, static_cast<std::uint32_t>(swd::TellFile(state->r[0])));
}

void swd_f_000d0f54(rc_state* state) {
    const auto position = swd::SeekFile(state->r[0], swd::sdl::Int(state->r[1]), swd::sdl::Int(state->r[3]));
    swd::Return(state, static_cast<std::uint32_t>(position));
}

void swd_f_000d0ff4(rc_state* state) {
    swd::Return(state, swd::CloseFile(state->r[0]));
}

void swd_f_000d10d0(rc_state* state) {
    swd::Return(state, static_cast<std::uint32_t>(swd::FileSize(state->r[0])));
}
}  // extern "C"
