#include "swd_sdl_abi.h"

#include "armbat/guest_stdio.h"
#include "swd_native_sdl.h"

#include <cerrno>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <unistd.h>

namespace swd::sdl {
namespace {
struct Rw32 {
    Address size, seek, read, write, close;
    Uint32 type;
    Address hidden[9];
};
static_assert(sizeof(Rw32) == 60 && offsetof(Rw32, hidden) == 24);

struct Region {
    int fd = -1;
    Sint64 offset = 0, length = 0, position = 0;
    ~Region() { if (fd >= 0) { close(fd); } }
};

struct Stream {
    SDL_RWops* native = nullptr;
    std::unique_ptr<Region> region;
    armbat::GuestStdio* stdio = nullptr;
    Address file = 0, memory_base = 0;
    std::mutex mutex;
};

std::mutex streams_mutex;
std::unordered_map<Address, std::shared_ptr<Stream>> streams;

std::shared_ptr<Stream> Find(Address key) {
    const std::lock_guard lock(streams_mutex);
    const auto found = streams.find(key);
    return found == streams.end() ? nullptr : found->second;
}

void Insert(Address key, std::shared_ptr<Stream> stream) {
    const std::lock_guard lock(streams_mutex);
    streams.insert_or_assign(key, std::move(stream));
}

int Release(Address key, bool close_backend) {
    std::shared_ptr<Stream> stream;
    {
        const std::lock_guard lock(streams_mutex);
        auto found = streams.find(key);
        if (found != streams.end()) {
            stream = std::move(found->second);
            streams.erase(found);
        }
    }
    int result = 0;
    if (stream) {
        const std::lock_guard lock(stream->mutex);
        if (stream->native) {
            if (close_backend) {
                result = SDL_RWclose(stream->native);
            } else {
                SDL_FreeRW(stream->native);
            }
            stream->native = nullptr;
        }
        if (close_backend && stream->stdio) {
            result = stream->stdio->CloseStream(stream->file);
        }
        stream->region.reset();
    }
    Game()->Heap().Release(key);
    return result;
}

void Return64(HleCall& call, Sint64 value) {
    const auto words = std::bit_cast<std::uint64_t>(value);
    call.ReturnPair(words, words >> 32);
}

Sint64 Offset(HleCall& call) {
    // AAPCS aligns the 64-bit second argument to r2:r3. whence is on the stack.
    return std::bit_cast<Sint64>(std::uint64_t{call.Arg(2)} | (std::uint64_t{call.Arg(3)} << 32));
}

std::unique_ptr<Region> OpenRegion(const char* path) {
    auto region = std::make_unique<Region>();
    region->fd = OpenAndroidResource(path, &region->offset, &region->length);
    return region->fd >= 0 ? std::move(region) : nullptr;
}

Rw32 View(HleRegistry& registry, Uint32 type) {
    return {registry.Resolve("SDL32_RWsize"), registry.Resolve("SDL32_RWseek"),
            registry.Resolve("SDL32_RWread"), registry.Resolve("SDL32_RWwrite"),
            registry.Resolve("SDL32_RWclose"), type, {}};
}

Address Adopt(std::shared_ptr<Stream> stream, const Rw32& view) {
    Allocation object;
    if (!object.Resize(sizeof(view)) || !Write(object.Get(), view)) {
        if (stream->native) {
            SDL_RWclose(stream->native);
        }
        return 0;
    }
    const auto address = object.Take();
    Insert(address, std::move(stream));
    return address;
}

void PublishCursor(Address address, const Stream& stream) {
    if (stream.memory_base) {
        const auto& memory = stream.native->hidden.mem;
        const auto offset = static_cast<Address>(memory.here - memory.base);
        Write(address + offsetof(Rw32, hidden) + sizeof(Address), stream.memory_base + offset);
    }
}

Sint64 Size(Address address) {
    const auto stream = Find(address);
    if (!stream) {
        return -1;
    }
    const std::lock_guard lock(stream->mutex);
    if (stream->region) {
        return stream->region->length;
    }
    return stream->native ? SDL_RWsize(stream->native) : -1;
}

Sint64 Seek(Address address, Sint64 offset, int whence) {
    const auto stream = Find(address);
    if (!stream || whence < RW_SEEK_SET || whence > RW_SEEK_END) {
        return -1;
    }
    const std::lock_guard lock(stream->mutex);
    if (auto* region = stream->region.get()) {
        const auto base = whence == RW_SEEK_CUR ? region->position :
                          whence == RW_SEEK_END ? region->length : 0;
        Sint64 position = 0;
        if (__builtin_add_overflow(base, offset, &position)) {
            return -1;
        }
        region->position = std::clamp(position, Sint64{0}, region->length);
        return region->position;
    }
    if (!stream->native) {
        return -1;
    }
    const auto result = SDL_RWseek(stream->native, offset, whence);
    PublishCursor(address, *stream);
    return result;
}

std::size_t Transfer(Address address, void* buffer, std::size_t size, std::size_t count, bool write) {
    const auto stream = Find(address);
    if (!stream || !size || !count || !buffer) {
        return 0;
    }
    const std::lock_guard lock(stream->mutex);
    if (auto* region = stream->region.get()) {
        if (write) {
            return 0;
        }
        const auto bytes = std::min<std::uint64_t>(size * count, region->length - region->position);
        std::size_t done = 0;
        while (done < bytes) {
            const auto received = pread(region->fd, static_cast<std::byte*>(buffer) + done,
                                        bytes - done, region->offset + region->position);
            if (received < 0 && errno == EINTR) {
                continue;
            }
            if (received <= 0) {
                break;
            }
            done += received;
            region->position += received;
        }
        return done / size;
    }
    if (stream->native) {
        const auto result = write ? SDL_RWwrite(stream->native, buffer, size, count)
                                  : SDL_RWread(stream->native, buffer, size, count);
        PublishCursor(address, *stream);
        return result;
    }
    return 0;
}

void TransferCall(HleCall& call, bool write) {
    const Address size = call.Arg(2), count = call.Arg(3);
    const auto bytes = std::uint64_t{size} * count;
    auto* buffer = bytes <= UINT32_MAX ? Mapped(call.Arg(1), bytes, !write) : nullptr;
    call.Return(Transfer(call.Arg(0), buffer, size, count, write));
}

Address Key(SDL_RWops* rw) {
    return static_cast<Address>(reinterpret_cast<std::uintptr_t>(rw->hidden.unknown.data1));
}

Sint64 BorrowSize(SDL_RWops* rw) {
    const auto key = Key(rw);
    Rw32 guest{};
    if (!Read(key, guest) || !guest.size) {
        return -1;
    }
    if (guest.size == Game()->Imports().Resolve("SDL32_RWsize")) {
        return Size(key);
    }
    return std::bit_cast<Sint64>(InvokeCallback(guest.size, {key}));
}

Sint64 BorrowSeek(SDL_RWops* rw, Sint64 offset, int whence) {
    const auto key = Key(rw);
    Rw32 guest{};
    if (!Read(key, guest) || !guest.seek) {
        return -1;
    }
    if (guest.seek == Game()->Imports().Resolve("SDL32_RWseek")) {
        return Seek(key, offset, whence);
    }
    const auto words = std::bit_cast<std::uint64_t>(offset);
    return std::bit_cast<Sint64>(InvokeCallback(guest.seek,
        {key, 0, static_cast<Address>(words), static_cast<Address>(words >> 32), Address(whence)}));
}

std::size_t BorrowTransfer(SDL_RWops* rw, void* buffer, std::size_t size, std::size_t count,
                           bool write) {
    const auto key = Key(rw);
    Rw32 guest{};
    if (!size || !count || count > UINT32_MAX / size || !Read(key, guest)) {
        return 0;
    }
    const auto entry = write ? guest.write : guest.read;
    if (!entry) {
        return 0;
    }
    if (entry == Game()->Imports().Resolve(write ? "SDL32_RWwrite" : "SDL32_RWread")) {
        return Transfer(key, buffer, size, count, write);
    }
    const auto bytes = size * count;
    Allocation scratch;
    if (!scratch.Resize(bytes)) {
        return 0;
    }
    auto* data = Mapped(scratch.Get(), bytes, true);
    if (write) {
        std::memcpy(data, buffer, bytes);
    }
    const auto objects = std::min<std::size_t>(count, static_cast<Address>(
        InvokeCallback(entry, {key, scratch.Get(), static_cast<Address>(size),
                               static_cast<Address>(count)})));
    if (!write) {
        std::memcpy(buffer, data, objects * size);
    }
    return objects;
}

int BorrowClose(SDL_RWops* rw) {
    const auto key = Key(rw);
    Rw32 guest{};
    if (!Read(key, guest) || !guest.close) {
        return -1;
    }
    if (guest.close == Game()->Imports().Resolve("SDL32_RWclose")) {
        return Release(key, true);
    }
    return Int(InvokeCallback(guest.close, {key}));
}

template<class T>
void AddReader(HleRegistry& registry, const char* name, T (*read)(SDL_RWops*)) {
    registry.Add(name, [read](HleCall& call) {
        RwBorrow stream(call.Arg(0));
        call.Return(stream.Get() ? read(stream.Get()) : 0);
    });
}
}  // namespace

RwBorrow::RwBorrow(Address address) : rw_(nullptr) {
    Rw32 guest{};
    if (!Read(address, guest)) {
        return;
    }
    rw_ = SDL_AllocRW();
    if (rw_) {
        rw_->type = SDL_RWOPS_UNKNOWN;
        rw_->hidden.unknown.data1 = reinterpret_cast<void*>(std::uintptr_t{address});
        rw_->size = BorrowSize;
        rw_->seek = BorrowSeek;
        rw_->read = [](SDL_RWops* rw, void* buffer, std::size_t size, std::size_t count) {
            return BorrowTransfer(rw, buffer, size, count, false);
        };
        rw_->write = [](SDL_RWops* rw, const void* buffer, std::size_t size, std::size_t count) {
            return BorrowTransfer(rw, const_cast<void*>(buffer), size, count, true);
        };
        rw_->close = BorrowClose;
    }
}

RwBorrow::~RwBorrow() {
    if (rw_) {
        SDL_FreeRW(rw_);
    }
}

void RegisterRw(HleRegistry& registry, armbat::GuestStdio& stdio) {
    registry.Add("SDL32_RWsize", [](HleCall& call) { Return64(call, Size(call.Arg(0))); });
    registry.Add("SDL32_RWseek", [](HleCall& call) {
        Return64(call, Seek(call.Arg(0), Offset(call), Int(call.Arg(4))));
    });
    registry.Add("SDL32_RWread", [](HleCall& call) { TransferCall(call, false); });
    registry.Add("SDL32_RWwrite", [](HleCall& call) { TransferCall(call, true); });
    registry.Add("SDL32_RWclose", [](HleCall& call) { call.Return(Release(call.Arg(0), true)); });
    registry.Add("SDL_AllocRW", [](HleCall& call) {
        Allocation object;
        const Rw32 empty{};
        call.Return(object.Resize(sizeof(empty)) && Write(object.Get(), empty) ? object.Take() : 0);
    });
    registry.Add("SDL_FreeRW", [](HleCall& call) {
        if (call.Arg(0)) {
            Release(call.Arg(0), false);
        }
        call.Return(0);
    });
    registry.Add("SDL_RWFromFile", [&registry](HleCall& call) {
        const auto path = ReadGameString(call.Arg(0));
        const auto mode = ReadGameString(call.Arg(1));
        if (!path || path->empty() || !mode || mode->empty()) {
            call.Return(0);
            return;
        }
        auto stream = std::make_shared<Stream>();
        const std::string mapped = Game()->MapPath(std::string(*path));
        std::FILE* file = std::fopen(mapped.c_str(), mode->data());
        if (!file && path->front() != '/') {
            const auto* files = SDL_AndroidGetInternalStoragePath();
            if (files) {
                file = std::fopen((std::string(files) + "/" + std::string(*path)).c_str(), mode->data());
            }
        }
        if (file) {
            stream->native = SDL_RWFromFP(file, SDL_TRUE);
            if (!stream->native) {
                std::fclose(file);
            }
        } else if (mode->front() == 'r' && mode->find('+') == std::string_view::npos) {
            stream->region = OpenRegion(path->data());
        }
        if (!stream->native && !stream->region) {
            SDL_SetError("Couldn't open %s", path->data());
            call.Return(0);
            return;
        }
        const auto type = stream->region ? SDL_RWOPS_JNIFILE : SDL_RWOPS_STDFILE;
        call.Return(Adopt(std::move(stream), View(registry, type)));
    });
    registry.Add("SDL_RWFromFP", [&registry, &stdio](HleCall& call) {
        const auto key = call.Arg(0);
        auto* file = stdio.BorrowStream(key);
        auto stream = std::make_shared<Stream>();
        stream->native = file ? SDL_RWFromFP(file, SDL_FALSE) : nullptr;
        if (call.Arg(1)) {
            stream->stdio = &stdio;
            stream->file = key;
        }
        Rw32 view = View(registry, SDL_RWOPS_STDFILE);
        view.hidden[0] = call.Arg(1) != 0;
        view.hidden[1] = key;
        call.Return(stream->native ? Adopt(std::move(stream), view) : 0);
    });
    registry.Add("SDL_RWFromMem", [&registry](HleCall& call) {
        const auto base = call.Arg(0);
        const auto size = Int(call.Arg(1));
        auto* buffer = size > 0 ? Mapped(base, size, true) : nullptr;
        auto stream = std::make_shared<Stream>();
        stream->native = buffer ? SDL_RWFromMem(buffer, size) : nullptr;
        stream->memory_base = base;
        Rw32 view = View(registry, SDL_RWOPS_MEMORY);
        view.hidden[0] = view.hidden[1] = base;
        view.hidden[2] = base + size;
        call.Return(stream->native ? Adopt(std::move(stream), view) : 0);
    });

    registry.Add("Android_JNI_FileOpen", [](HleCall& call) {
        const auto path = ReadGameString(call.Arg(1));
        auto region = path && Mapped(call.Arg(0), sizeof(Rw32), true) ? OpenRegion(path->data()) : nullptr;
        if (!region) {
            call.Return(-1);
            return;
        }
        auto stream = std::make_shared<Stream>();
        stream->region = std::move(region);
        Insert(call.Arg(0), std::move(stream));
        call.Return(0);
    });
    registry.AddAlias("Android_JNI_FileSize", "SDL32_RWsize");
    registry.AddAlias("Android_JNI_FileSeek", "SDL32_RWseek");
    registry.AddAlias("Android_JNI_FileRead", "SDL32_RWread");
    registry.AddAlias("Android_JNI_FileClose", "SDL32_RWclose");

    AddReader(registry, "SDL_ReadBE16", SDL_ReadBE16);
    AddReader(registry, "SDL_ReadBE32", SDL_ReadBE32);
    AddReader(registry, "SDL_ReadLE16", SDL_ReadLE16);
    AddReader(registry, "SDL_ReadLE32", SDL_ReadLE32);
}
}  // namespace swd::sdl
