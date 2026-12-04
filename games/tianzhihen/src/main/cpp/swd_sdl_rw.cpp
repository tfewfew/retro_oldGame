#include "swd_rw_stream.h"

#include "swd_native_sdl.h"

#include <algorithm>
#include <cerrno>
#include <cstddef>
#include <memory>
#include <mutex>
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
        auto& region = GetRegion(context);
        delete &region;
        SDL_FreeRW(context);
        return 0;
    };
    return RwStream(rw);
}
}  // namespace swd
