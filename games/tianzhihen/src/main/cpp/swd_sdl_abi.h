#pragma once

#include <SDL.h>

#include <algorithm>
#include <bit>
#include <cstring>
#include <limits>
#include <memory>
#include <type_traits>

#include "armbat/guest_container.h"
#include "armbat/guest_heap.h"
#include "armbat/hle.h"
#include "swd_android.h"

namespace armbat {
class GuestStdio;
}

namespace swd::sdl {
using armbat::HleCall;
using armbat::HleRegistry;

template<class T>
bool Read(Address address, T& value) {
    const auto* bytes = Mapped(address, sizeof(value));
    if (!bytes) {
        return false;
    }
    std::memcpy(&value, bytes, sizeof(value));
    return true;
}

template<class T>
bool Write(Address address, const T& value) {
    auto* bytes = Mapped(address, sizeof(value), true);
    if (!bytes) {
        return false;
    }
    std::memcpy(bytes, &value, sizeof(value));
    return true;
}

template<class T>
T* Memory(Address address, std::size_t count = 1) {
    if (count > UINT32_MAX / sizeof(T)) {
        return nullptr;
    }
    return reinterpret_cast<T*>(Mapped(address, count * sizeof(T), !std::is_const_v<T>));
}

inline int Int(Address word) {
    return std::bit_cast<int>(word);
}

// SDL callbacks can arrive on an SDL-created host thread or reenter from an import.
std::uint64_t InvokeCallback(Address entry, std::initializer_list<Address> words);
Address CopyStaticString(const char* text);

class Allocation {
public:
    ~Allocation() { Reset(); }
    explicit Allocation(armbat::GuestHeap* heap = nullptr) : heap_(heap) {}
    Allocation(const Allocation&) = delete;
    Allocation& operator=(const Allocation&) = delete;

    bool Resize(std::size_t size) {
        if (size > UINT32_MAX) {
            return false;
        }
        if (size <= capacity_) {
            return true;
        }
        auto& heap = heap_ ? *heap_ : Game()->Heap();
        const auto next = address_ ? heap.Reallocate(address_, size) : heap.Allocate(size);
        if (!next) {
            return false;
        }
        address_ = next;
        capacity_ = size;
        return true;
    }
    Address Get() const { return address_; }
    Address Take() {
        const auto address = address_;
        address_ = 0;
        capacity_ = 0;
        return address;
    }
    void Reset() {
        if (address_) {
            auto& heap = heap_ ? *heap_ : Game()->Heap();
            heap.Release(Take());
        }
    }
private:
    armbat::GuestHeap* heap_;
    Address address_ = 0;
    std::size_t capacity_ = 0;
};

void RegisterAudio(HleRegistry& registry);
void RegisterRw(HleRegistry& registry, armbat::GuestStdio& stdio);
void RegisterSurfaces(HleRegistry& registry);

// Native consumers borrow an SDL_RWops for the duration of one SDL API call.
// SDL closes the underlying stream itself when the API's freesrc is set.
struct Stream;
class RwBorrow {
public:
    explicit RwBorrow(Address address);
    ~RwBorrow();
    RwBorrow(const RwBorrow&) = delete;
    RwBorrow& operator=(const RwBorrow&) = delete;
    SDL_RWops* Get();
private:
    std::shared_ptr<Stream> stream_;
};

Address AdoptSurface(SDL_Surface* surface, Address pixels = 0);
SDL_Surface* SurfaceForRead(Address address);
}  // namespace swd::sdl
