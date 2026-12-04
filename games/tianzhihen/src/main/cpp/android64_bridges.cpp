#include "android64_bridges.h"
#include "lifted_frame.h"

#include "armbat/a32_machine.h"
#include "armbat/guest_arena.h"
#include "armbat/hle.h"
#include "armbat/log.h"

#include <algorithm>
#include <array>
#include <bit>
#include <cerrno>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <vector>

#include <dlfcn.h>
#include <sched.h>
#include <semaphore.h>
#include <signal.h>
#include <zlib.h>

namespace armbat {
namespace {

void ReturnErrno(HleCall& call, int result) {
    if (result == -1) {
        const int error = errno;
        call.CopyOut(call.ErrnoCell(), &error, sizeof(error));
    }
    call.Return(result);
}

struct ExitCallback {
    std::uint32_t function, object, dso;
};

struct ZStream32 {
    std::uint32_t next_in, avail_in, total_in, next_out, avail_out, total_out;
    std::uint32_t message, state, allocate, release, opaque, data_type, adler, reserved;
};
static_assert(sizeof(ZStream32) == 56);

struct ZBridge {
    z_stream host{};
    HleRegistry* registry = nullptr;
    std::uint32_t allocate = 0, release = 0, opaque = 0;
};

void* ZAllocate(void* opaque, unsigned count, unsigned size) {
    auto& bridge = *static_cast<ZBridge*>(opaque);
    auto* const machine = CurrentGuestMachine();
    if (!machine) {
        return nullptr;
    }
    const auto address = machine->CallNestedPreservingRegisters(
        bridge.allocate, {bridge.opaque, count, size});
    HleCall call(*machine, bridge.registry->Arena());
    return address ? call.Mapped(address, std::uint64_t(count) * size) : nullptr;
}

void ZFree(void* opaque, void* host) {
    auto& bridge = *static_cast<ZBridge*>(opaque);
    auto* const machine = CurrentGuestMachine();
    if (host && machine) {
        const auto base = reinterpret_cast<std::uintptr_t>(bridge.registry->Arena().Base());
        machine->CallNestedPreservingRegisters(bridge.release,
            {bridge.opaque, static_cast<std::uint32_t>(
                reinterpret_cast<std::uintptr_t>(host) - base)});
    }
}

using Streams = std::unordered_map<std::uint32_t, std::unique_ptr<ZBridge>>;

bool CopyZStreamOut(HleCall& call, HleRegistry& registry, std::uint32_t address,
                    ZStream32& guest, const z_stream& host) {
    if (guest.next_in) {
        guest.next_in += guest.avail_in - host.avail_in;
    }
    if (guest.next_out) {
        guest.next_out += guest.avail_out - host.avail_out;
    }
    guest.avail_in = host.avail_in;
    guest.avail_out = host.avail_out;
    guest.total_in = host.total_in;
    guest.total_out = host.total_out;
    guest.message = 0;
    if (host.msg) {
        const auto length = std::strlen(host.msg) + 1;
        guest.message = registry.AllocateData(length);
        call.CopyOut(guest.message, host.msg, length);
    }
    guest.state = host.state ? address : 0;
    guest.data_type = host.data_type;
    guest.adler = host.adler;
    guest.reserved = host.reserved;
    return call.CopyOut(address, &guest, sizeof(guest));
}

void RegisterZlib(HleRegistry& registry) {
    const auto streams = std::make_shared<Streams>();
    const auto mutex = std::make_shared<std::mutex>();
    for (const bool deflating : {false, true}) {
        registry.Add(deflating ? "deflateInit2_" : "inflateInit_",
                     [&, streams, mutex, deflating](HleCall& call) {
            // Capture the stream address before zlib enters the game's allocator.
            const auto address = call.Arg(0);
            ZStream32 guest{};
            std::string version;
            if (call.Arg(deflating ? 7 : 2) != sizeof(guest) ||
                !call.ReadCString(call.Arg(deflating ? 6 : 1), version, 50) ||
                version.empty() || version.front() != ZLIB_VERSION[0]) {
                ARMBAT_LOG_ERROR("SwdAot", "zlib init version/size: got size=%u version=%s",
                    call.Arg(deflating ? 7 : 2), version.c_str());
                call.Return(Z_VERSION_ERROR);
                return;
            }
            if (!call.CopyIn(address, &guest, sizeof(guest)) ||
                (bool(guest.allocate) != bool(guest.release))) {
                ARMBAT_LOG_ERROR("SwdAot", "zlib init stream=%08x allocate=%08x release=%08x",
                    address, guest.allocate, guest.release);
                call.Return(Z_STREAM_ERROR);
                return;
            }
            auto bridge = std::make_unique<ZBridge>();
            bridge->registry = &registry;
            bridge->allocate = guest.allocate;
            bridge->release = guest.release;
            bridge->opaque = guest.opaque;
            if (bridge->allocate) {
                bridge->host.zalloc = ZAllocate;
                bridge->host.zfree = ZFree;
                bridge->host.opaque = bridge.get();
            }
            auto& host = bridge->host;
            host.avail_in = guest.avail_in;
            host.avail_out = guest.avail_out;
            const int result = deflating ?
                deflateInit2(&host, call.Arg(1), call.Arg(2), call.Arg(3), call.Arg(4), call.Arg(5)) :
                inflateInit(&host);
            CopyZStreamOut(call, registry, address, guest, host);
            if (result == Z_OK) {
                const std::lock_guard lock(*mutex);
                streams->insert_or_assign(address, std::move(bridge));
            }
            call.Return(result);
        });
    }

    const auto apply = [&, streams, mutex](HleCall& call, const char* name, auto operation,
                                         bool uses_buffers, bool remove) {
        const auto address = call.Arg(0);
        const auto flush = static_cast<int>(call.Arg(1));
        ZBridge* bridge;
        {
            const std::lock_guard lock(*mutex);
            const auto it = streams->find(address);
            bridge = it != streams->end() ? it->second.get() : nullptr;
        }
        ZStream32 guest{};
        if (!bridge || !call.CopyIn(address, &guest, sizeof(guest))) {
            ARMBAT_LOG_ERROR("SwdAot", "zlib %s has no valid stream %08x", name, address);
            call.Return(Z_STREAM_ERROR);
            return;
        }
        auto& host = bridge->host;
        host.next_in = guest.next_in ? reinterpret_cast<Bytef*>(
            call.Mapped(guest.next_in, uses_buffers ? guest.avail_in : 0)) : nullptr;
        host.next_out = guest.next_out ? reinterpret_cast<Bytef*>(
            call.Mapped(guest.next_out, uses_buffers ? guest.avail_out : 0)) : nullptr;
        host.avail_in = guest.avail_in;
        host.avail_out = guest.avail_out;
        if (uses_buffers &&
            ((guest.avail_in && !host.next_in) || (guest.avail_out && !host.next_out))) {
            ARMBAT_LOG_ERROR("SwdAot", "zlib %s unmapped buffer stream=%08x in=%08x+%u out=%08x+%u",
                name, address, guest.next_in, guest.avail_in, guest.next_out, guest.avail_out);
            call.Return(Z_STREAM_ERROR);
            return;
        }
        const int result = operation(host, flush);
        if (result < 0 && result != Z_BUF_ERROR) {
            ARMBAT_LOG_ERROR("SwdAot", "zlib %s stream=%08x in=%08x+%u out=%08x+%u flush=%u ret=%d %s",
                name, address, guest.next_in, guest.avail_in, guest.next_out,
                guest.avail_out, flush, result, host.msg ? host.msg : "");
        }
        CopyZStreamOut(call, registry, address, guest, host);
        if (remove) {
            const std::lock_guard lock(*mutex);
            streams->erase(address);
        }
        call.Return(result);
    };
    registry.Add("inflate", [apply](HleCall& call) {
        apply(call, "inflate", [](z_stream& stream, int flush) { return inflate(&stream, flush); },
              true, false);
    });
    registry.Add("deflate", [apply](HleCall& call) {
        apply(call, "deflate", [](z_stream& stream, int flush) { return deflate(&stream, flush); },
              true, false);
    });
    for (const auto& [name, native] : std::array{
             std::pair{"inflateReset", &inflateReset}, std::pair{"deflateReset", &deflateReset},
             std::pair{"inflateEnd", &inflateEnd}, std::pair{"deflateEnd", &deflateEnd}}) {
        registry.Add(name, [apply, name, native, remove = std::strstr(name, "End") != nullptr](HleCall& call) {
            apply(call, name, [native](z_stream& stream, int) { return native(&stream); }, false, remove);
        });
    }
    for (const auto& [name, native] :
         std::array{std::pair{"adler32", &adler32}, std::pair{"crc32", &crc32}}) {
        registry.Add(name, [native](HleCall& call) {
            const auto* bytes = reinterpret_cast<const Bytef*>(call.Mapped(call.Arg(1), call.Arg(2)));
            call.Return(native(call.Arg(0), bytes, call.Arg(2)));
        });
    }
}

}  // namespace

void RegisterAndroid64Bridges(HleRegistry& registry) {
    registry.Add("setjmp", [](HleCall&) { std::abort(); });
    registry.Add("longjmp", [](HleCall&) { std::abort(); });
    lifted_setjmp = registry.Resolve("setjmp");
    lifted_longjmp = registry.Resolve("longjmp");
    const auto callbacks = std::make_shared<std::vector<ExitCallback>>();
    const auto mutex = std::make_shared<std::mutex>();
    const auto on_exit = [callbacks, mutex](std::uint32_t fn, std::uint32_t obj, std::uint32_t dso) {
        const std::lock_guard lock(*mutex);
        callbacks->push_back({fn, obj, dso});
    };
    registry.Add("__aeabi_atexit", [on_exit](HleCall& call) {
        on_exit(call.Arg(1), call.Arg(0), call.Arg(2));
        call.Return(0);
    });
    registry.Add("__cxa_atexit", [on_exit](HleCall& call) {
        on_exit(call.Arg(0), call.Arg(1), call.Arg(2));
        call.Return(0);
    });
    registry.Add("__cxa_finalize", [callbacks, mutex](HleCall& call) {
        const auto dso = call.Arg(0);
        for (;;) {
            ExitCallback callback{};
            {
                const std::lock_guard lock(*mutex);
                auto found = std::find_if(callbacks->rbegin(), callbacks->rend(),
                    [dso](const ExitCallback& entry) { return !dso || entry.dso == dso; });
                if (found == callbacks->rend()) {
                    break;
                }
                callback = *found;
                callbacks->erase(std::next(found).base());
            }
            call.Machine().CallNested(callback.function, {callback.object});
        }
    });
    registry.Add("atol", [](HleCall& call) {
        std::string text;
        if (call.ReadCString(call.Arg(0), text, 4096)) {
            const long number = std::strtol(text.c_str(), nullptr, 10);
            call.Return(std::clamp(number, long(INT32_MIN), long(INT32_MAX)));
        }
    });
    registry.Add("strlcat", [](HleCall& call) {
        std::string source;
        auto* target = reinterpret_cast<char*>(call.Mapped(call.Arg(0), call.Arg(2)));
        if (target && call.ReadCString(call.Arg(1), source, 1 << 20)) {
            call.Return(strlcat(target, source.c_str(), call.Arg(2)));
        }
    });
    registry.Add("putchar", [](HleCall& call) { ReturnErrno(call, ::putchar(call.Arg(0))); });
    registry.Add("scalbn", [](HleCall& call) {
        const auto packed = call.Arg(0) | (std::uint64_t(call.Arg(1)) << 32);
        const auto result = std::bit_cast<std::uint64_t>(
            std::scalbn(std::bit_cast<double>(packed), static_cast<int>(call.Arg(2))));
        call.ReturnPair(result, result >> 32);
    });
    registry.Add("modf", [](HleCall& call) {
        const auto packed = call.Arg(0) | (std::uint64_t(call.Arg(1)) << 32);
        double integer;
        const auto result = std::bit_cast<std::uint64_t>(std::modf(std::bit_cast<double>(packed), &integer));
        call.CopyOut(call.Arg(2), &integer, sizeof(integer));
        call.ReturnPair(result, result >> 32);
    });
    registry.Add("sched_get_priority_min", [](HleCall& call) {
        ReturnErrno(call, ::sched_get_priority_min(call.Arg(0)));
    });
    registry.Add("sched_get_priority_max", [](HleCall& call) {
        ReturnErrno(call, ::sched_get_priority_max(call.Arg(0)));
    });
    registry.Add("pthread_sigmask", [](HleCall& call) {
        auto& machine = call.Machine();
        const auto before = static_cast<std::uint32_t>(machine.BlockedSignals());
        std::uint32_t mask = 0;
        if ((call.Arg(1) && !call.CopyIn(call.Arg(1), &mask, sizeof(mask))) ||
            (call.Arg(2) && !call.CopyOut(call.Arg(2), &before, sizeof(before)))) {
            call.Return(EFAULT);
            return;
        }
        if (call.Arg(1)) {
            mask &= ~(1u << (SIGKILL - 1) | 1u << (SIGSTOP - 1));
            switch (call.Arg(0)) {
            case SIG_BLOCK: machine.SetBlockedSignals(before | mask); break;
            case SIG_UNBLOCK: machine.SetBlockedSignals(before & ~mask); break;
            case SIG_SETMASK: machine.SetBlockedSignals(mask); break;
            default: call.Return(EINVAL); return;
            }
        }
        call.Return(0);
    });

    using Semaphores = std::unordered_map<std::uint32_t, std::shared_ptr<sem_t>>;
    const auto semaphores = std::make_shared<Semaphores>();
    registry.Add("sem_init", [semaphores, mutex](HleCall& call) {
        auto sem = std::shared_ptr<sem_t>(new sem_t{}, [](sem_t* value) {
            sem_destroy(value);
            delete value;
        });
        const int result = sem_init(sem.get(), call.Arg(1), call.Arg(2));
        if (!result) {
            const std::lock_guard lock(*mutex);
            (*semaphores)[call.Arg(0)] = std::move(sem);
        }
        ReturnErrno(call, result);
    });
    const auto semaphore = [semaphores, mutex](std::uint32_t address) {
        const std::lock_guard lock(*mutex);
        const auto it = semaphores->find(address);
        return it == semaphores->end() ? std::shared_ptr<sem_t>{} : it->second;
    };
    for (const auto& [name, native] :
         std::array{std::pair{"sem_wait", &sem_wait}, std::pair{"sem_post", &sem_post},
                    std::pair{"sem_trywait", &sem_trywait}}) {
        registry.Add(name, [semaphore, native](HleCall& call) {
            const auto sem = semaphore(call.Arg(0));
            if (!sem) {
                errno = EINVAL;
            }
            ReturnErrno(call, sem ? native(sem.get()) : -1);
        });
    }
    registry.Add("sem_getvalue", [semaphore](HleCall& call) {
        const auto sem = semaphore(call.Arg(0));
        int value = 0;
        if (!sem) {
            errno = EINVAL;
        }
        const int result = sem ? sem_getvalue(sem.get(), &value) : -1;
        if (!result) {
            call.CopyOut(call.Arg(1), &value, sizeof(value));
        }
        ReturnErrno(call, result);
    });
    registry.Add("sem_destroy", [semaphores, mutex](HleCall& call) {
        const std::lock_guard lock(*mutex);
        call.Return(semaphores->erase(call.Arg(0)) ? 0 : EINVAL);
    });

    registry.Add("glBlendFuncSeparateOES", [](HleCall& call) {
        using Function = void (*)(unsigned, unsigned, unsigned, unsigned);
        static const auto symbol = reinterpret_cast<Function>(
            dlsym(dlopen("libGLESv1_CM.so", RTLD_NOW | RTLD_LOCAL), "glBlendFuncSeparateOES"));
        if (symbol) {
            symbol(call.Arg(0), call.Arg(1), call.Arg(2), call.Arg(3));
        } else {
            ARMBAT_LOG_ERROR("SwdAot", "host glBlendFuncSeparateOES unavailable");
            call.Machine().Stop();
        }
    });
    registry.Add("glDrawTexfOES", [](HleCall& call) {
        using Function = void (*)(float, float, float, float, float);
        static const auto symbol = reinterpret_cast<Function>(
            dlsym(dlopen("libGLESv1_CM.so", RTLD_NOW | RTLD_LOCAL), "glDrawTexfOES"));
        if (symbol) {
            symbol(std::bit_cast<float>(call.Arg(0)), std::bit_cast<float>(call.Arg(1)),
                   std::bit_cast<float>(call.Arg(2)), std::bit_cast<float>(call.Arg(3)),
                   std::bit_cast<float>(call.Arg(4)));
        } else {
            ARMBAT_LOG_ERROR("SwdAot", "host glDrawTexfOES unavailable");
            call.Machine().Stop();
        }
    });
    RegisterZlib(registry);
}

}  // namespace armbat
