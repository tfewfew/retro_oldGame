#pragma once

#include <cstddef>
#include <map>
#include <mutex>

namespace swd {

class GameAllocator {
public:
    void Initialize(std::byte* base, std::size_t size);
    std::byte* Allocate(std::size_t size);
    std::byte* Reallocate(std::byte* address, std::size_t size);
    bool Release(std::byte* address);

private:
    using Blocks = std::map<std::byte*, std::size_t>;

    std::byte* AllocateLocked(std::size_t size);
    void ReleaseLocked(Blocks::iterator block);
    void ResizeFreeBlock(Blocks::iterator block, std::byte* address, std::size_t size);

    Blocks allocated_;
    Blocks free_;
    std::mutex mutex_;
};

}  // namespace swd
