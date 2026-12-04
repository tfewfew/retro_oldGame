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
GameAllocator& GameHeap();
GameAllocator& SurfacePixelHeap();
armbat::GuestMemory& GameMappings();

// Owned by the SDL game thread. The remaining generated routines use this
// calling convention for game offsets, saved registers and continuations.
class GameCode {
public:
    Address Call(Address offset, std::initializer_list<Address> arguments = {});

private:
    rc_state registers_{};
};

int RunGame();
int PlayerScreenPosition();
void InitializeGameObjects();
void InitializeMusicManager();
void QueueVolume(int volume);
void ApplyPendingVolume();

}  // namespace swd
