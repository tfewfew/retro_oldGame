#pragma once

#include <array>
#include <atomic>
#include <cstddef>
#include <cstdint>
#include <optional>
#include <shared_mutex>
#include <unordered_map>
#include <mutex>

namespace armbat {

enum class HaltReason : std::uint32_t {
    CacheInvalidation = 2,
    MemoryAbort = 4,
    UserDefined1 = 1u << 24,
    UserDefined2 = 1u << 25,
    UserDefined3 = 1u << 26,
};

constexpr bool HasHalt(HaltReason state, HaltReason reason) {
    return (static_cast<std::uint32_t>(state) & static_cast<std::uint32_t>(reason)) != 0;
}

// These frames hold the state expected by the translated functions.
// They have no instruction decoder, code cache, or execution backend.
class LiftedFrame {
public:
    auto& Regs() { return regs_; }
    auto& ExtRegs() { return ext_; }
    std::uint32_t Cpsr() const { return cpsr_; }
    std::uint32_t Fpscr() const { return fpscr_; }
    void SetCpsr(std::uint32_t value) { cpsr_ = value; }
    void SetFpscr(std::uint32_t value) { fpscr_ = value; }
    void SetExecuting(bool value) { running_.store(value); }
    bool IsExecuting() const { return running_.load(); }

    void HaltExecution(HaltReason value = HaltReason::UserDefined1) {
        halt_.fetch_or(static_cast<std::uint32_t>(value));
    }
    void ClearHalt(HaltReason value) {
        halt_.fetch_and(~static_cast<std::uint32_t>(value));
    }
    HaltReason Halted() const {
        return static_cast<HaltReason>(halt_.load());
    }

    void InvalidateCacheRange(std::uint32_t, std::size_t) {}
    void ClearCache() {}
    void Reset() {
        regs_.fill(0);
        ext_.fill(0);
        cpsr_ = 0x10;
        fpscr_ = 0;
        halt_.store(0);
    }

private:
    std::array<std::uint32_t, 16> regs_{};
    std::array<std::uint32_t, 64> ext_{};
    std::uint32_t cpsr_ = 0x10;
    std::uint32_t fpscr_ = 0;
    std::atomic<bool> running_{false};
    std::atomic<std::uint32_t> halt_{0};
};

inline std::shared_mutex lifted_thunk_mutex;
inline std::unordered_map<std::uint32_t, std::uint32_t> lifted_thunks;
inline std::uint32_t lifted_setjmp, lifted_longjmp;

inline void RegisterLiftedThunk(std::uint32_t address, std::uint32_t svc) {
    const std::unique_lock lock(lifted_thunk_mutex);
    lifted_thunks.insert_or_assign(address, svc);
}

inline std::optional<std::uint32_t> LiftedThunk(std::uint32_t address) {
    const std::shared_lock lock(lifted_thunk_mutex);
    const auto it = lifted_thunks.find(address);
    return it == lifted_thunks.end() ? std::nullopt : std::optional{it->second};
}

}  // namespace armbat
