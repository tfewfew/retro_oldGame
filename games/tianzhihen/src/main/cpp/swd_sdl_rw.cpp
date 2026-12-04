#include "swd_sdl_abi.h"

#include "armbat/guest_stdio.h"
#include "swd_files.h"
#include "swd_native_sdl.h"
#include "swd_rw_stream.h"
#include "rc_runtime.h"

#include <cerrno>
#include <memory>
#include <mutex>
#include <sys/stat.h>
#include <unordered_map>
#include <unistd.h>

namespace swd {
namespace {
struct Region {
    int fd = -1;
    Sint64 offset = 0, length = 0, position = 0;
    std::mutex mutex;

    ~Region() {
        if (fd >= 0) {
            close(fd);
        }
    }
};

Region& GetRegion(SDL_RWops* rw) {
    return *static_cast<Region*>(rw->hidden.unknown.data1);
}
}  // namespace

RwStream OpenArchiveStream(const char* entry) {
    auto region = std::make_unique<Region>();
    region->fd = OpenAndroidResource(entry, &region->offset, &region->length);
    if (region->fd < 0) {
        return {};
    }
    auto* rw = SDL_AllocRW();
    if (!rw) {
        return {};
    }
    rw->type = SDL_RWOPS_UNKNOWN;
    rw->hidden.unknown.data1 = region.release();
    rw->size = [](SDL_RWops* context) { return GetRegion(context).length; };
    rw->seek = [](SDL_RWops* context, Sint64 offset, int whence) -> Sint64 {
        if (whence < RW_SEEK_SET || whence > RW_SEEK_END) {
            return -1;
        }
        auto& region = GetRegion(context);
        const std::lock_guard lock(region.mutex);
        const auto base = whence == RW_SEEK_CUR ? region.position :
                          whence == RW_SEEK_END ? region.length : 0;
        Sint64 position;
        if (__builtin_add_overflow(base, offset, &position)) {
            return -1;
        }
        region.position = std::clamp(position, Sint64{0}, region.length);
        return region.position;
    };
    rw->read = [](SDL_RWops* context, void* buffer, std::size_t size, std::size_t count) {
        if (!size || !count || !buffer || count > SIZE_MAX / size) {
            return std::size_t{0};
        }
        auto& region = GetRegion(context);
        const std::lock_guard lock(region.mutex);
        const auto bytes = std::min<std::uint64_t>(size * count, region.length - region.position);
        std::size_t done = 0;
        while (done < bytes) {
            const auto received = pread(region.fd, static_cast<std::byte*>(buffer) + done,
                                        bytes - done, region.offset + region.position);
            if (received < 0 && errno == EINTR) {
                continue;
            }
            if (received <= 0) {
                break;
            }
            done += received;
            region.position += received;
        }
        return done / size;
    };
    rw->write = [](SDL_RWops*, const void*, std::size_t, std::size_t) { return std::size_t{0}; };
    rw->close = [](SDL_RWops* context) {
        delete &GetRegion(context);
        SDL_FreeRW(context);
        return 0;
    };
    return RwStream(rw);
}
}  // namespace swd

namespace swd::sdl {
struct Stream {
    SDL_RWops* native = nullptr;
    SDL_RWops* callbacks = nullptr;
    armbat::GuestStdio* stdio = nullptr;
    Address key = 0, file = 0, memory_base = 0;
    std::mutex mutex;

    ~Stream() {
        if (native) {
            SDL_RWclose(native);
        }
        if (callbacks) {
            SDL_FreeRW(callbacks);
        }
    }
};

namespace {
struct Rw32 {
    Address size, seek, read, write, close;
    Uint32 type;
    Address hidden[9];
};
static_assert(sizeof(Rw32) == 60 && offsetof(Rw32, hidden) == 24);

std::mutex streams_mutex;
std::unordered_map<Address, std::shared_ptr<Stream>> streams;
HleRegistry* rw_imports = nullptr;

std::shared_ptr<Stream> Find(Address key) {
    const std::lock_guard lock(streams_mutex);
    const auto found = streams.find(key);
    return found == streams.end() ? nullptr : found->second;
}

void Insert(Address key, std::shared_ptr<Stream> stream) {
    const std::lock_guard lock(streams_mutex);
    stream->key = key;
    streams.insert_or_assign(key, std::move(stream));
}

int Release(Address key) {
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
            result = SDL_RWclose(stream->native);
            stream->native = nullptr;
        }
        if (stream->stdio) {
            result = stream->stdio->CloseStream(stream->file);
        }
        Game()->Heap().Release(key);
    }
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

Rw32 View(HleRegistry& registry, Uint32 type) {
    return {registry.Resolve("SDL32_RWsize"), registry.Resolve("SDL32_RWseek"),
            registry.Resolve("SDL32_RWread"), registry.Resolve("SDL32_RWwrite"),
            registry.Resolve("SDL32_RWclose"), type, {}};
}

Address Adopt(std::shared_ptr<Stream> stream, const Rw32& view) {
    Allocation object;
    if (!object.Resize(sizeof(view)) || !Write(object.Get(), view)) {
        return 0;
    }
    const auto address = object.Take();
    Insert(address, std::move(stream));
    return address;
}

void PublishCursor(const Stream& stream) {
    if (stream.memory_base) {
        const auto& memory = stream.native->hidden.mem;
        const auto offset = static_cast<Address>(memory.here - memory.base);
        Write(stream.key + offsetof(Rw32, hidden) + sizeof(Address), stream.memory_base + offset);
    }
}

Sint64 Size(Stream& stream) {
    const std::lock_guard lock(stream.mutex);
    return stream.native ? SDL_RWsize(stream.native) : -1;
}

Sint64 Seek(Stream& stream, Sint64 offset, int whence) {
    const std::lock_guard lock(stream.mutex);
    if (!stream.native) {
        return -1;
    }
    const auto result = SDL_RWseek(stream.native, offset, whence);
    PublishCursor(stream);
    return result;
}

std::size_t Transfer(Stream& stream, void* buffer, std::size_t size, std::size_t count, bool write) {
    if (!size || !count || !buffer || count > SIZE_MAX / size) {
        return 0;
    }
    const std::lock_guard lock(stream.mutex);
    if (stream.native) {
        const auto result = write ? SDL_RWwrite(stream.native, buffer, size, count)
                                  : SDL_RWread(stream.native, buffer, size, count);
        PublishCursor(stream);
        return result;
    }
    return 0;
}

void TransferCall(HleCall& call, bool write) {
    const Address size = call.Arg(2), count = call.Arg(3);
    const auto bytes = std::uint64_t{size} * count;
    auto* buffer = bytes <= UINT32_MAX ? Mapped(call.Arg(1), bytes, !write) : nullptr;
    const auto stream = Find(call.Arg(0));
    call.Return(stream ? Transfer(*stream, buffer, size, count, write) : 0);
}

Stream& FromRw(SDL_RWops* rw) {
    return *static_cast<Stream*>(rw->hidden.unknown.data1);
}

template<class T>
void AddReader(HleRegistry& registry, const char* name, T (*read)(SDL_RWops*)) {
    registry.Add(name, [read](HleCall& call) {
        RwBorrow stream(call.Arg(0));
        call.Return(stream.Get() ? read(stream.Get()) : 0);
    });
}
}  // namespace

RwBorrow::RwBorrow(Address address) : stream_(Find(address)) {
    if (!stream_) {
        return;
    }
    const std::lock_guard lock(stream_->mutex);
    if (stream_->callbacks) {
        return;
    }
    auto* rw = SDL_AllocRW();
    if (!rw) {
        return;
    }
    rw->type = SDL_RWOPS_UNKNOWN;
    rw->hidden.unknown.data1 = stream_.get();
    rw->size = [](SDL_RWops* context) { return Size(FromRw(context)); };
    rw->seek = [](SDL_RWops* context, Sint64 offset, int whence) {
        return Seek(FromRw(context), offset, whence);
    };
    rw->read = [](SDL_RWops* context, void* buffer, std::size_t size, std::size_t count) {
        return Transfer(FromRw(context), buffer, size, count, false);
    };
    rw->write = [](SDL_RWops* context, const void* buffer, std::size_t size, std::size_t count) {
        return Transfer(FromRw(context), const_cast<void*>(buffer), size, count, true);
    };
    rw->close = [](SDL_RWops* context) { return Release(FromRw(context).key); };
    stream_->callbacks = rw;
}

RwBorrow::~RwBorrow() = default;

SDL_RWops* RwBorrow::Get() {
    return stream_ ? stream_->callbacks : nullptr;
}

void RegisterRw(HleRegistry& registry, armbat::GuestStdio& stdio) {
    rw_imports = &registry;
    registry.Add("SDL32_RWsize", [](HleCall& call) {
        const auto stream = Find(call.Arg(0));
        Return64(call, stream ? Size(*stream) : -1);
    });
    registry.Add("SDL32_RWseek", [](HleCall& call) {
        const auto stream = Find(call.Arg(0));
        Return64(call, stream ? Seek(*stream, Offset(call), Int(call.Arg(4))) : -1);
    });
    registry.Add("SDL32_RWread", [](HleCall& call) { TransferCall(call, false); });
    registry.Add("SDL32_RWwrite", [](HleCall& call) { TransferCall(call, true); });
    registry.Add("SDL32_RWclose", [](HleCall& call) { call.Return(Release(call.Arg(0))); });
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
        Uint32 type = SDL_RWOPS_STDFILE;
        if (file) {
            stream->native = SDL_RWFromFP(file, SDL_TRUE);
            if (!stream->native) {
                std::fclose(file);
            }
        } else if (mode->front() == 'r' && mode->find('+') == std::string_view::npos) {
            stream->native = OpenArchiveStream(path->data()).release();
            type = SDL_RWOPS_JNIFILE;
        }
        if (!stream->native) {
            SDL_SetError("Couldn't open %s", path->data());
            call.Return(0);
            return;
        }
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

    AddReader(registry, "SDL_ReadBE16", SDL_ReadBE16);
    AddReader(registry, "SDL_ReadBE32", SDL_ReadBE32);
    AddReader(registry, "SDL_ReadLE16", SDL_ReadLE16);
    AddReader(registry, "SDL_ReadLE32", SDL_ReadLE32);
}

Address OpenGameReadStream(Address name) {
    const auto path = ReadGameString(name);
    if (!path) {
        return 0;
    }
    auto stream = std::make_shared<Stream>();
    Uint32 type = SDL_RWOPS_STDFILE;
    const auto* sentinel = Mapped(name, 2);
    if (path->empty() && sentinel && sentinel[1] == std::byte{1}) {
        const auto entry = SelectedObbEntry();
        stream->native = OpenArchiveStream(entry.c_str()).release();
        type = SDL_RWOPS_JNIFILE;
    } else if (auto* file = std::fopen(path->data(), "rb")) {
        stream->native = SDL_RWFromFP(file, SDL_TRUE);
        if (!stream->native) {
            std::fclose(file);
        }
    }
    if (!stream->native) {
        return 0;
    }
    return Adopt(std::move(stream), View(*rw_imports, type));
}
}  // namespace swd::sdl

extern "C" void swd_f_0004c7a8(rc_state* state) {
    state->r[0] = swd::sdl::OpenGameReadStream(state->r[0]);
    rc_set_pc(state, state->r[14]);
}
