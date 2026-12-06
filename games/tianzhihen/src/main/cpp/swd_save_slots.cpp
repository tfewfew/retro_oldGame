#include <array>
#include <cstring>
#include <map>
#include <memory>
#include <new>

#include "swd_aot.h"
#include "swd_game_objects.h"
#include "swd_runtime.h"

extern "C" {
std::uint8_t swd_game_flags[SWD_GAME_FLAG_BYTES]{};
std::uint32_t swd_game_variables[SWD_GAME_VARIABLE_COUNT]{};
}

namespace {
std::map<std::int32_t, SwdSaveSlot*> slots;

// Older save files store the flag bytes as an LZO1X block.
class FlagDecoder {
public:
    FlagDecoder(const std::uint8_t* source, std::size_t length)
        : input_(source), remaining_(length) {}

    bool Decode() {
        unsigned token;
        if (!ReadByte(token)) {
            return false;
        }
        unsigned literals_before_match = 0;
        if (token > 17) {
            literals_before_match = token - 17;
            if (!CopyLiterals(literals_before_match) || !ReadByte(token)) {
                return false;
            }
        }
        for (;;) {
            if (token < 16 && literals_before_match == 0) {
                std::size_t length = token;
                if (!ExtendLength(length, 15) || !CopyLiterals(length + 3) || !ReadByte(token)) {
                    return false;
                }
                literals_before_match = 4;
            }
            std::size_t length;
            std::size_t distance;
            unsigned trailing;
            unsigned offset;
            if (token >= 64) {
                if (!ReadByte(offset)) {
                    return false;
                }
                length = (token >> 5) + 1;
                distance = 1 + ((token >> 2) & 7) + (offset << 3);
                trailing = token & 3;
            } else if (token >= 16) {
                const bool long_distance = token < 32;
                const unsigned length_mask = long_distance ? 7 : 31;
                length = token & length_mask;
                unsigned high;
                if (!ExtendLength(length, length_mask) || !ReadByte(offset) || !ReadByte(high)) {
                    return false;
                }
                length += 2;
                distance = (offset >> 2) + (high << 6);
                if (long_distance) {
                    distance += (token & 8) << 11;
                    if (distance == 0) {
                        return remaining_ == 0;
                    }
                    distance += 0x4000;
                } else {
                    ++distance;
                }
                trailing = offset & 3;
            } else {
                if (!ReadByte(offset)) {
                    return false;
                }
                const bool follows_literal_run = literals_before_match >= 4;
                length = follows_literal_run ? 3 : 2;
                distance = 1 + (token >> 2) + (offset << 2);
                if (follows_literal_run) {
                    distance += 0x800;
                }
                trailing = token & 3;
            }
            if (distance > size_ || length > bytes_.size() - size_) {
                return false;
            }
            // A match can overlap the bytes it produces.
            while (length--) {
                bytes_[size_] = bytes_[size_ - distance];
                ++size_;
            }
            if (!CopyLiterals(trailing) || !ReadByte(token)) {
                return false;
            }
            literals_before_match = trailing;
        }
    }

    std::uint32_t Restore() const {
        std::memcpy(swd_game_flags, bytes_.data(), size_);
        return static_cast<std::uint32_t>(size_);
    }

private:
    bool ReadByte(unsigned& value) {
        if (!remaining_) {
            return false;
        }
        value = *input_++;
        --remaining_;
        return true;
    }

    bool ExtendLength(std::size_t& length, unsigned base) {
        if (length) {
            return true;
        }
        unsigned value;
        while (ReadByte(value)) {
            length += value ? base + value : 255;
            if (length > bytes_.size()) {
                return false;
            }
            if (value) {
                return true;
            }
        }
        return false;
    }

    bool CopyLiterals(std::size_t length) {
        if (length > remaining_ || length > bytes_.size() - size_) {
            return false;
        }
        std::memcpy(bytes_.data() + size_, input_, length);
        size_ += length;
        input_ += length;
        remaining_ -= length;
        return true;
    }

    const std::uint8_t* input_;
    std::size_t remaining_;
    std::array<std::uint8_t, SWD_GAME_FLAG_BYTES> bytes_;
    std::size_t size_ = 0;
};

// The save reader and preview retain the numeric offsets through the status.
static_assert(offsetof(SwdSaveSlot, party_preview) == 0x4 &&
              offsetof(SwdSaveSlot, status) == 0x34 &&
              offsetof(SwdSaveSlot, thumbnail_pixels) == 0x298);

void ClearSaveSlot(SwdSaveSlot& slot) {
    swd_heap_release(slot.thumbnail_pixels);
    swd_heap_release(slot.timestamp_text);
    swd_heap_release(slot.location_text);
    swd_heap_release(slot.progress_data);
    swd_heap_release(slot.play_time_text);
    slot = {};
}
}

extern "C" int swd_restore_compressed_flags(const std::uint8_t* source, std::size_t length,
                                             void* restored_size) {
    const auto* input = swd::MappedBuffer(source, length);
    auto* output_size = swd::MappedBuffer(restored_size, sizeof(std::uint32_t));
    if (!output_size) {
        return -1;
    }
    std::uint32_t count = 0;
    FlagDecoder decoder(reinterpret_cast<const std::uint8_t*>(input), length);
    const bool decoded = input && decoder.Decode();
    if (decoded) {
        count = decoder.Restore();
    }
    std::memcpy(output_size, &count, sizeof(count));
    return decoded ? 0 : -1;
}

extern "C" SwdSaveSlot* swd_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    return slot != slots.end() ? slot->second : nullptr;
}

extern "C" SwdSaveSlot* swd_prepare_save_slot(std::int32_t index) {
    if (auto* slot = swd_save_slot(index)) {
        ClearSaveSlot(*slot);
        return slot;
    }
    auto* storage = swd_allocate_or_throw(sizeof(SwdSaveSlot));
    std::unique_ptr<SwdSaveSlot, decltype(&swd_heap_release)> slot(
        new (storage) SwdSaveSlot{}, swd_heap_release);
    slots.emplace(index, slot.get());
    return slot.release();
}

extern "C" void swd_discard_save_slot(std::int32_t index) {
    const auto slot = slots.find(index);
    if (slot != slots.end()) {
        ClearSaveSlot(*slot->second);
        swd_heap_release(slot->second);
        slots.erase(slot);
    }
}
