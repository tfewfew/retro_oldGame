#include "swd_random.h"

#include <array>
#include <bit>
#include <cstddef>

#include "rc_runtime.h"

namespace swd {
namespace {
constexpr std::size_t kLag = 147;
constexpr std::size_t kPoolSize = 250;
constexpr std::uint32_t kRange = 65535;

struct RandomState {
    std::size_t cursor = 0;
    std::uint32_t seed = 1;
    std::array<std::uint32_t, kPoolSize> pool{
        15301, 57764, 10921, 56345, 19316, 43154, 54727, 49252, 32360, 49582,
        26124, 25833, 34404, 11030, 26232, 13965, 16051, 63635, 55860, 5184,
        15931, 39782, 16845, 11371, 38624, 10328, 9139, 1684, 48668, 59388,
        13297, 1364, 56028, 15687, 63279, 27771, 5277, 44628, 31973, 46977,
        16327, 23408, 36065, 52272, 33610, 61549, 58364, 3472, 21367, 56357,
        56345, 54035, 7712, 55884, 39774, 10241, 50164, 47995, 1718, 46887,
        47892, 6010, 29575, 54972, 30458, 21966, 54449, 10387, 4492, 644,
        57031, 41607, 61820, 54588, 40849, 54052, 59875, 43128, 50370, 44691,
        286, 12071, 3574, 61384, 15592, 45677, 9711, 23022, 35256, 45493,
        48913, 146, 9053, 5881, 36635, 43280, 53464, 8529, 34344, 64955,
        38266, 12730, 101, 16208, 12607, 58921, 22036, 8221, 31337, 11984,
        20290, 26734, 19552, 48, 31940, 43448, 34762, 53344, 60664, 12809,
        57318, 17436, 44730, 19375, 30, 17425, 14117, 5416, 23853, 55783,
        57995, 32074, 26526, 2192, 11447, 11, 53446, 35152, 64610, 64883,
        26899, 25357, 7667, 3577, 39414, 51161, 4, 58427, 57342, 58557,
        53233, 1066, 29237, 36808, 19370, 17493, 37568, 3, 61468, 38876,
        17586, 64937, 21716, 56472, 58160, 44955, 55221, 63880, 1, 32200,
        62066, 22911, 24090, 10438, 40783, 36364, 14999, 2489, 43284, 9898,
        39612, 9245, 593, 34857, 41054, 30162, 65497, 53340, 27209, 45417,
        37497, 4612, 58397, 52910, 56313, 62716, 22377, 40310, 15190, 34471,
        64005, 18090, 11326, 50839, 62901, 59284, 5580, 15231, 9467, 13161,
        58500, 7259, 317, 50968, 2962, 23006, 32280, 6994, 18751, 5148,
        52739, 49370, 51892, 18552, 52264, 54031, 2804, 17360, 1919, 19639,
        2323, 9448, 43821, 11022, 45500, 31509, 49180, 35598, 38883, 19754,
        987, 11521, 55494, 38056, 20664, 2629, 50986, 31009, 54043, 59743,
    };

    std::uint32_t NextSeed() {
        seed = seed * 0x015a4e35u + 1u;
        return (seed >> 16) & 0x7fff;
    }

    std::uint32_t Next() {
        const auto lookahead = (cursor + kPoolSize - kLag) % pool.size();
        auto& current = pool[cursor];
        const auto result = current ^= pool[lookahead];
        cursor = (cursor + 1) % pool.size();
        return result;
    }

    void Initialize(std::uint32_t value) {
        cursor = 0;
        seed = value;
        for (auto& word : pool) {
            word = NextSeed();
        }
        for (auto& word : pool) {
            if (NextSeed() > 0x4000) {
                word |= 0x8000;
            }
        }
        std::uint32_t mask = 0xffff;
        std::size_t index = 3;
        for (std::uint32_t bit = 0x8000; bit; bit >>= 1) {
            pool[index] = (pool[index] & mask) | bit;
            index += 11;
            mask >>= 1;
        }
    }
};

RandomState random;

void Return(rc_state* state) {
    rc_set_pc(state, state->r[14]);
}
}  // namespace

void SeedRandom(std::uint32_t seed) {
    random.Initialize(seed);
}

std::uint32_t RandomBelow(std::uint32_t limit) {
    if (!limit || limit > kRange) {
        return 0;
    }
    const auto ceiling = kRange - kRange % limit;
    std::uint32_t value;
    do {
        random.Next();
        value = random.Next();
    } while (value >= ceiling);
    return value % limit;
}
}  // namespace swd

extern "C" {

void swd_f_0002e49c(rc_state* state) {
    state->r[0] = swd::random.Next();
    swd::Return(state);
}

void swd_f_0002e500(rc_state* state) {
    state->r[0] = swd::RandomBelow(state->r[0]);
    state->r[1] = state->r[0];
    swd::Return(state);
}

void swd_f_0002e580(rc_state* state) {
    const double value = swd::random.Next() * 0x1p-16;
    const auto bits = std::bit_cast<std::uint64_t>(value);
    state->r[0] = static_cast<std::uint32_t>(bits);
    state->r[1] = static_cast<std::uint32_t>(bits >> 32);
    state->ext[14] = state->r[0];
    state->ext[15] = state->r[1];
    swd::Return(state);
}

void swd_f_0002e5e8(rc_state* state) {
    state->r[0] = swd::random.NextSeed();
    swd::Return(state);
}

void swd_f_0002e60c(rc_state* state) {
    swd::random.seed = state->r[0];
    swd::Return(state);
}

void swd_f_0002e61c(rc_state* state) {
    swd::SeedRandom(state->r[0]);
    state->r[0] = swd::random.pool[124];
    swd::Return(state);
}

}  // extern "C"
