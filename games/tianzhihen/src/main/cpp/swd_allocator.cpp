#include "swd_allocator.h"

#include <algorithm>
#include <cstring>
#include <iterator>
#include <new>
#include <utility>

#include "armbat/guest_arena.h"

namespace swd {
namespace {

constexpr std::uint32_t kAlignment = 16;

std::uint32_t AlignedSize(std::uint32_t size) {
    if (size > UINT32_MAX - (kAlignment - 1)) {
        return 0;
    }
    return std::max(kAlignment, (size + kAlignment - 1) & ~(kAlignment - 1));
}

}  // namespace

GameAllocator::GameAllocator(armbat::GuestArena& arena, std::uint32_t base, std::uint32_t size)
    : arena_(arena), base_(base), size_(size) {}

bool GameAllocator::Initialize() {
    if (!arena_.Map(base_, size_)) {
        return false;
    }
    free_.emplace(base_, size_);
    return true;
}

std::uint32_t GameAllocator::AllocateLocked(std::uint32_t size) {
    const auto match = std::find_if(free_.begin(), free_.end(), [size](const auto& entry) {
        return entry.second >= size;
    });
    if (match == free_.end()) {
        return 0;
    }
    const auto address = match->first;
    const auto remaining = match->second - size;
    if (!remaining) {
        allocated_.insert(free_.extract(match));
    } else {
        allocated_.emplace(address, size);
        ResizeFreeBlock(match, address + size, remaining);
    }
    return address;
}

void GameAllocator::ResizeFreeBlock(Blocks::iterator block, std::uint32_t address, std::uint32_t size) {
    auto node = free_.extract(block);
    if (size) {
        node.key() = address;
        node.mapped() = size;
        free_.insert(std::move(node));
    }
}

std::uint32_t GameAllocator::Allocate(std::uint32_t size) {
    const auto aligned = AlignedSize(size);
    if (!aligned) {
        return 0;
    }
    const std::lock_guard guard(mutex_);
    try {
        return AllocateLocked(aligned);
    } catch (const std::bad_alloc&) {
        return 0;
    }
}

void GameAllocator::ReleaseLocked(Blocks::iterator block) {
    // Reuse the allocated node so releasing a block needs no allocation.
    auto node = allocated_.extract(block);
    const auto address = node.key();
    auto next = free_.lower_bound(address);
    if (next != free_.end() && std::uint64_t{address} + node.mapped() == next->first) {
        node.mapped() += next->second;
        next = free_.erase(next);
    }
    if (next != free_.begin()) {
        const auto previous = std::prev(next);
        if (std::uint64_t{previous->first} + previous->second == address) {
            previous->second += node.mapped();
            return;
        }
    }
    free_.insert(next, std::move(node));
}

bool GameAllocator::Release(std::uint32_t address) {
    const std::lock_guard guard(mutex_);
    const auto block = allocated_.find(address);
    if (block == allocated_.end()) {
        return false;
    }
    ReleaseLocked(block);
    return true;
}

std::uint32_t GameAllocator::Reallocate(std::uint32_t address, std::uint32_t size) {
    if (!address) {
        return Allocate(size);
    }
    if (!size) {
        Release(address);
        return 0;
    }
    const auto aligned = AlignedSize(size);
    if (!aligned) {
        return 0;
    }

    const std::lock_guard guard(mutex_);
    const auto block = allocated_.find(address);
    if (block == allocated_.end()) {
        return 0;
    }
    const auto previous_size = block->second;
    if (aligned == previous_size) {
        return address;
    }
    const auto next = free_.find(address + previous_size);
    if (next != free_.end() && std::uint64_t{previous_size} + next->second >= aligned) {
        ResizeFreeBlock(next, address + aligned, previous_size + next->second - aligned);
        block->second = aligned;
        return address;
    }
    if (aligned < previous_size) {
        try {
            free_.emplace(address + aligned, previous_size - aligned);
            block->second = aligned;
        } catch (const std::bad_alloc&) {
            // The existing block still satisfies the smaller request.
        }
        return address;
    }
    try {
        const auto replacement = AllocateLocked(aligned);
        if (replacement) {
            std::memcpy(arena_.Ptr(replacement), arena_.Ptr(address), previous_size);
            ReleaseLocked(block);
        }
        return replacement;
    } catch (const std::bad_alloc&) {
        return 0;
    }
}

}  // namespace swd
