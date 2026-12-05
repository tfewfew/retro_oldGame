#pragma once

#include <initializer_list>

#include "rc_runtime.h"
#include "swd_android.h"

namespace armbat {
class GuestArena;
class GuestMemory;
}

namespace swd {

class GameAllocator;

void InitializeGameStorage();
armbat::GuestArena& GameArena();
std::byte* ToNativePointer(Address offset);
Address ToGameOffset(const void* pointer);
std::byte* MappedBuffer(void* pointer, std::size_t size, bool writable = false);
const std::byte* MappedBuffer(const void* pointer, std::size_t size);
GameAllocator& GameHeap();
GameAllocator& SurfacePixelHeap();
armbat::GuestMemory& GameMappings();

// Owned by the SDL game thread. Arguments are encoded into the original
// word slots only when a native caller enters a translated routine.
class GameCode {
public:
    class Argument {
    public:
        Argument(std::uint32_t word) : value_(word) {}
        static Argument Pointer(const void* address);
        std::uint32_t Word() const;

    private:
        Argument(std::uintptr_t value, bool pointer) : value_(value), pointer_(pointer) {}
        std::uintptr_t value_;
        bool pointer_ = false;
    };

    std::uint32_t Call(Address entry, std::initializer_list<Argument> arguments = {});

private:
    rc_state registers_{};
};

int RunGame();
void InitializeGameObjects();
void ReleaseBattleParticipants();
void InitializeMusicManager();
void QueueVolume(int volume);
void ApplyPendingVolume();

}  // namespace swd
