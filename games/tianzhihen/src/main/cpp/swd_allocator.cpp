#include "swd_allocator.h"

#include <algorithm>
#include <cstring>
#include <iterator>
#include <new>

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
    blocks_.emplace(base_, Block{size_, false});
    return true;
}

std::uint32_t GameAllocator::AllocateLocked(std::uint32_t size) {
    const auto match = std::find_if(blocks_.begin(), blocks_.end(), [size](const auto& entry) {
        return !entry.second.used && entry.second.size >= size;
    });
    if (match == blocks_.end()) {
        return 0;
    }
    const auto address = match->first;
    const auto remaining = match->second.size - size;
    if (remaining) {
        blocks_.emplace(address + size, Block{remaining, false});
    }
    match->second = {size, true};
    return address;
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
    auto next = std::next(block);
    if (next != blocks_.end() && !next->second.used) {
        block->second.size += next->second.size;
        blocks_.erase(next);
    }
    if (block != blocks_.begin()) {
        auto previous = std::prev(block);
        if (!previous->second.used) {
            previous->second.size += block->second.size;
            blocks_.erase(block);
            return;
        }
    }
    block->second.used = false;
}

bool GameAllocator::Release(std::uint32_t address) {
    const std::lock_guard guard(mutex_);
    const auto block = blocks_.find(address);
    if (block == blocks_.end() || !block->second.used) {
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
    const auto block = blocks_.find(address);
    if (block == blocks_.end() || !block->second.used) {
        return 0;
    }
    const auto previous_size = block->second.size;
    if (aligned == previous_size) {
        return address;
    }
    const auto next = std::next(block);
    if (next != blocks_.end() && !next->second.used &&
        std::uint64_t{previous_size} + next->second.size >= aligned) {
        auto remainder = blocks_.extract(next);
        remainder.mapped().size = previous_size + remainder.mapped().size - aligned;
        if (remainder.mapped().size) {
            remainder.key() = address + aligned;
            blocks_.insert(std::move(remainder));
        }
        block->second.size = aligned;
        return address;
    }
    if (aligned < previous_size) {
        try {
            blocks_.emplace(address + aligned, Block{previous_size - aligned, false});
            block->second.size = aligned;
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
