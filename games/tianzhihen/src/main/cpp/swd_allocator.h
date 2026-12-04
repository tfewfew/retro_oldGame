#pragma once

#include <cstdint>
#include <map>
#include <mutex>

namespace armbat {
class GuestArena;
}

namespace swd {

// The game still addresses payloads by arena offset. Allocation metadata
// lives in native memory and never occupies bytes in a game buffer.
class GameAllocator {
public:
    GameAllocator(armbat::GuestArena& arena, std::uint32_t base, std::uint32_t size);

    bool Initialize();
    std::uint32_t Allocate(std::uint32_t size);
    std::uint32_t Reallocate(std::uint32_t address, std::uint32_t size);
    bool Release(std::uint32_t address);

private:
    using Blocks = std::map<std::uint32_t, std::uint32_t>;

    std::uint32_t AllocateLocked(std::uint32_t size);
    void ReleaseLocked(Blocks::iterator block);
    void ResizeFreeBlock(Blocks::iterator block, std::uint32_t address, std::uint32_t size);

    armbat::GuestArena& arena_;
    std::uint32_t base_, size_;
    Blocks allocated_;
    Blocks free_;
    std::mutex mutex_;
};

}  // namespace swd
