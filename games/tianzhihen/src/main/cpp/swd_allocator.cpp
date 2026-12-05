#include "swd_allocator.h"

#include <algorithm>
#include <cstring>
#include <iterator>
#include <limits>
#include <new>
#include <utility>

namespace swd {
namespace {

constexpr std::size_t kAlignment = 16;

std::size_t AlignedSize(std::size_t size) {
    if (size > std::numeric_limits<std::size_t>::max() - (kAlignment - 1)) {
        return 0;
    }
    return std::max(kAlignment, (size + kAlignment - 1) & ~(kAlignment - 1));
}

}  // namespace

void GameAllocator::Initialize(std::byte* base, std::size_t size) {
    free_.emplace(base, size);
}

std::byte* GameAllocator::AllocateLocked(std::size_t size) {
    const auto match = std::find_if(free_.begin(), free_.end(), [size](const auto& entry) {
        return entry.second >= size;
    });
    if (match == free_.end()) {
        return nullptr;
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

void GameAllocator::ResizeFreeBlock(Blocks::iterator block, std::byte* address, std::size_t size) {
    auto node = free_.extract(block);
    if (size) {
        node.key() = address;
        node.mapped() = size;
        free_.insert(std::move(node));
    }
}

std::byte* GameAllocator::Allocate(std::size_t size) {
    const auto aligned = AlignedSize(size);
    if (!aligned) {
        return nullptr;
    }
    const std::lock_guard guard(mutex_);
    try {
        return AllocateLocked(aligned);
    } catch (const std::bad_alloc&) {
        return nullptr;
    }
}

void GameAllocator::ReleaseLocked(Blocks::iterator block) {
    // Reuse the allocated node so releasing a block needs no allocation.
    auto node = allocated_.extract(block);
    const auto address = node.key();
    auto next = free_.lower_bound(address);
    if (next != free_.end() && address + node.mapped() == next->first) {
        node.mapped() += next->second;
        next = free_.erase(next);
    }
    if (next != free_.begin()) {
        const auto previous = std::prev(next);
        if (previous->first + previous->second == address) {
            previous->second += node.mapped();
            return;
        }
    }
    free_.insert(next, std::move(node));
}

bool GameAllocator::Release(std::byte* address) {
    const std::lock_guard guard(mutex_);
    const auto block = allocated_.find(address);
    if (block == allocated_.end()) {
        return false;
    }
    ReleaseLocked(block);
    return true;
}

std::byte* GameAllocator::Reallocate(std::byte* address, std::size_t size) {
    if (!address) {
        return Allocate(size);
    }
    if (!size) {
        Release(address);
        return nullptr;
    }
    const auto aligned = AlignedSize(size);
    if (!aligned) {
        return nullptr;
    }

    const std::lock_guard guard(mutex_);
    const auto block = allocated_.find(address);
    if (block == allocated_.end()) {
        return nullptr;
    }
    const auto previous_size = block->second;
    if (aligned == previous_size) {
        return address;
    }
    const auto next = free_.find(address + previous_size);
    if (next != free_.end() && previous_size + next->second >= aligned) {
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
            std::memcpy(replacement, address, previous_size);
            ReleaseLocked(block);
        }
        return replacement;
    } catch (const std::bad_alloc&) {
        return nullptr;
    }
}

}  // namespace swd
