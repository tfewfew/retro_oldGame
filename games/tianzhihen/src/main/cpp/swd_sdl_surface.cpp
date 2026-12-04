#include "swd_surface.h"

#include "swd_sdl_abi.h"

#include "rc_runtime.h"
#include "swd_display.h"

#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstring>
#include <memory>
#include <mutex>
#include <unordered_map>

namespace swd::sdl {
namespace {
struct Surface32 {
    Uint32 flags;
    Uint32 reserved;
    int w, h, pitch;
    Address pixels;
    Uint32 reserved_userdata;
    int locked;
    Address lock_data;
    SDL_Rect clip_rect;
    Address map;
    int refcount;
};
static_assert(sizeof(SDL_Rect) == 16);
static_assert(sizeof(Surface32) == 60 && offsetof(Surface32, pixels) == 20 &&
              offsetof(Surface32, clip_rect) == 36 && offsetof(Surface32, refcount) == 56);

struct Surface {
    explicit Surface(SDL_Surface* surface, Address pixels)
        : native(surface), external_pixels(pixels),
          pixels(&Game()->SurfacePixels()) {}
    ~Surface() { if (native) { SDL_FreeSurface(native); } }

    Address PixelAddress() const { return external_pixels ? external_pixels : pixels.Get(); }

    SDL_Surface* native;
    Address external_pixels;
    Allocation object, pixels;
};

std::mutex surfaces_mutex;
std::unordered_map<Address, std::unique_ptr<Surface>> surfaces;

Surface* Find(Address address) {
    const std::lock_guard lock(surfaces_mutex);
    const auto found = surfaces.find(address);
    return found == surfaces.end() ? nullptr : found->second.get();
}

std::size_t PixelBytes(const SDL_Surface& surface) {
    if (surface.pitch <= 0 || surface.h <= 0) {
        return 0;
    }
    return std::size_t{static_cast<unsigned>(surface.pitch)} * surface.h;
}

bool MovePixelsToArena(Surface& surface) {
    auto& native = *surface.native;
    const auto bytes = PixelBytes(native);
    if (surface.external_pixels || !bytes) {
        return true;
    }
    if (!native.pixels || !surface.pixels.Resize(bytes)) {
        return false;
    }
    auto* pixels = Mapped(surface.pixels.Get(), bytes, true);
    if (!pixels) {
        return false;
    }
    std::memcpy(pixels, native.pixels, bytes);
    if (!(native.flags & SDL_PREALLOC)) {
        SDL_free(native.pixels);
    }
    native.pixels = pixels;
    native.flags |= SDL_PREALLOC;
    SDL_SetSurfaceRLE(&native, 0);
    return true;
}

bool Publish(Surface& surface) {
    const auto& native = *surface.native;
    const bool first_view = surface.object.Get() == 0;
    if (!surface.object.Resize(sizeof(Surface32))) {
        return false;
    }

    const auto flags = surface.pixels.Get() ? native.flags & ~SDL_PREALLOC : native.flags;
    Surface32 previous{};
    previous.refcount = 1;
    if (!first_view) {
        Read(surface.object.Get(), previous);
    }
    // SDL's blit map can retain a native surface after the caller frees its
    // view. Keep the caller's references independent of SDL's internal count.
    const Surface32 data{flags, 0, native.w, native.h, native.pitch,
                         surface.PixelAddress(), 0, native.locked, 0, native.clip_rect,
                         0, previous.refcount};
    return Write(surface.object.Get(), data);
}

SDL_Surface* Prepare(Surface& surface) {
    auto* native = surface.native;
    Surface32 data{};
    Read(surface.object.Get(), data);
    native->clip_rect = data.clip_rect;
    return native;
}

void Free(Address address) {
    const std::lock_guard lock(surfaces_mutex);
    const auto found = surfaces.find(address);
    if (found == surfaces.end()) {
        return;
    }
    Surface32 view{};
    Read(address, view);
    if (view.flags & SDL_DONTFREE) {
        return;
    }
    if (view.refcount > 1) {
        Write(address + offsetof(Surface32, refcount), view.refcount - 1);
        return;
    }
    surfaces.erase(found);
}

}  // namespace

Address AdoptSurface(SDL_Surface* native, Address pixels) {
    if (!native) {
        return 0;
    }
    auto surface = std::make_unique<Surface>(native, pixels);
    if (!MovePixelsToArena(*surface) || !Publish(*surface)) {
        return 0;
    }
    const auto address = surface->object.Get();
    const std::lock_guard lock(surfaces_mutex);
    surfaces.emplace(address, std::move(surface));
    return address;
}

}  // namespace swd::sdl

using namespace swd::sdl;

SDL_Surface* swd_surface_native(Uint32 address) {
    auto* surface = Find(address);
    return surface ? Prepare(*surface) : nullptr;
}

Uint8 swd_surface_bpp(Uint32 address) {
    const auto* surface = Find(address);
    return surface ? surface->native->format->BytesPerPixel : 0;
}

Uint32 swd_surface_glyph_data(Uint32 address) {
    const auto* surface = Find(address);
    if (!surface || !surface->native->userdata) {
        return 0;
    }
    const auto offset = reinterpret_cast<std::uintptr_t>(surface->native->userdata) -
                        reinterpret_cast<std::uintptr_t>(g_mem);
    return offset <= UINT32_MAX ? static_cast<Uint32>(offset) : 0;
}

void swd_surface_set_glyph_data(Uint32 address, Uint32 glyph) {
    if (const auto* surface = Find(address)) {
        // The glyph record is allocated and freed by GRPfont or its caller.
        surface->native->userdata = glyph ? swd::Mapped(glyph, 12, true) : nullptr;
    }
}

Uint32 swd_surface_from_pixels(Uint32 base, int width, int height, int depth, int pitch,
                              Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha) {
    const auto bytes = height > 0 && pitch > 0
        ? std::uint64_t{static_cast<unsigned>(pitch)} * height : 0;
    auto* pixels = bytes && bytes <= UINT32_MAX ? swd::Mapped(base, bytes, true) : nullptr;
    if (!pixels) {
        return 0;
    }
    return AdoptSurface(SDL_CreateRGBSurfaceFrom(pixels, width, height, depth, pitch,
                                                  red, green, blue, alpha), base);
}

int swd_surface_blit(Uint32 source, Uint32 source_rect, Uint32 target, Uint32 target_rect) {
    auto* input = swd_surface_native(source);
    auto* output = Find(target);
    const int status = input && output
        ? SDL_UpperBlit(input, Memory<const SDL_Rect>(source_rect),
                        Prepare(*output), Memory<SDL_Rect>(target_rect)) : -1;
    if (status == 0) {
        Publish(*output);
    }
    return status;
}

int swd_surface_set_color_key(Uint32 address, int enabled, Uint32 key) {
    auto* surface = Find(address);
    const int status = surface ? SDL_SetColorKey(Prepare(*surface),
        surface->pixels.Get() ? int(enabled != 0) : enabled, key) : -1;
    if (status == 0) {
        Publish(*surface);
    }
    return status;
}

int swd_surface_fill(Uint32 address, Uint32 rect, Uint32 color) {
    auto* surface = Find(address);
    const int status = surface
        ? SDL_FillRect(Prepare(*surface), Memory<const SDL_Rect>(rect), color) : -1;
    if (status == 0) {
        Publish(*surface);
    }
    return status;
}

int swd_surface_lock(Uint32 address) {
    auto* surface = Find(address);
    const int status = surface ? SDL_LockSurface(Prepare(*surface)) : -1;
    if (status == 0 && !Publish(*surface)) {
        SDL_UnlockSurface(surface->native);
        return -1;
    }
    return status;
}

void swd_surface_unlock(Uint32 address) {
    if (auto* surface = Find(address)) {
        SDL_UnlockSurface(Prepare(*surface));
        Publish(*surface);
    }
}

void swd_surface_free(Uint32 address) {
    Free(address);
}

extern "C" void swd_f_00035574(rc_state* state) {
    swd::Address address = 0;
    Read(state->r[0], address);
    const auto* surface = Find(address);
    state->r[0] = surface && (!SDL_MUSTLOCK(surface->native) || swd_surface_lock(address) == 0)
        ? surface->PixelAddress() : 0;
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_00035598(rc_state* state) {
    swd::Address address = 0;
    Read(state->r[0], address);
    if (const auto* surface = Find(address); surface && SDL_MUSTLOCK(surface->native)) {
        swd_surface_unlock(address);
    }
    rc_set_pc(state, state->r[14]);
}

namespace {

using SurfacePtr = std::unique_ptr<SDL_Surface, decltype(&SDL_FreeSurface)>;

SurfacePtr CopySurface(SDL_Surface* source) {
    SurfacePtr copy(nullptr, SDL_FreeSurface);
    if (source) {
        const auto& format = *source->format;
        copy.reset(SDL_CreateRGBSurface(0, source->w, source->h, format.BitsPerPixel,
                                        format.Rmask, format.Gmask, format.Bmask, format.Amask));
        if (copy) {
            SDL_UpperBlit(source, nullptr, copy.get(), nullptr);
        }
    }
    return copy;
}

class SurfaceLock {
public:
    SurfaceLock(SDL_Surface* surface, bool lock)
        : surface_(surface), locked_(surface && lock && SDL_MUSTLOCK(surface)),
          ready_(surface && (!locked_ || SDL_LockSurface(surface) == 0)) {}
    ~SurfaceLock() {
        if (locked_ && ready_) {
            SDL_UnlockSurface(surface_);
        }
    }
    SurfaceLock(const SurfaceLock&) = delete;
    SurfaceLock& operator=(const SurfaceLock&) = delete;
    explicit operator bool() const { return ready_ && surface_->pixels; }

private:
    SDL_Surface* surface_;
    bool locked_;
    bool ready_;
};

void CopySurfaceRows(SDL_Surface* source, const SDL_Rect* source_rect,
                     SDL_Surface* target, const SDL_Rect* target_rect) {
    if (!source || !target || source->pitch <= 0 || target->pitch <= 0) {
        return;
    }
    const SDL_Rect input = source_rect ? *source_rect : SDL_Rect{0, 0, source->w, source->h};
    const SDL_Rect output = target_rect ? *target_rect : SDL_Rect{0, 0, target->w, target->h};
    if (input.x < 0 || input.y < 0) {
        return;
    }
    const int x = std::max(output.x, 0);
    const int y = std::max(output.y, 0);
    const auto bpp = target->format->BytesPerPixel;
    if (!bpp) {
        return;
    }
    // SampleBlit treats the source height as a bottom coordinate when a
    // rectangle is supplied and clips negative destination x against its width.
    const auto width = std::min<std::int64_t>({
        input.w, std::int64_t{output.w} + std::min(output.x, 0),
        std::int64_t{target->w} - x, std::int64_t{source->pitch / bpp} - input.x,
        std::int64_t{target->pitch / bpp} - x,
    });
    const auto rows = std::min<std::int64_t>({
        std::int64_t{input.h} - input.y, std::int64_t{source->h} - input.y,
        std::int64_t{target->h} - y,
    });
    if (width <= 0 || rows <= 0) {
        return;
    }

    const SurfaceLock source_lock(source, true);
    const SurfaceLock target_lock(target, true);
    if (!source_lock || !target_lock) {
        return;
    }
    const auto* in = static_cast<const Uint8*>(source->pixels) +
        std::size_t{static_cast<unsigned>(input.y)} * source->pitch + input.x * bpp;
    auto* out = static_cast<Uint8*>(target->pixels) +
        std::size_t{static_cast<unsigned>(y)} * target->pitch + x * bpp;
    for (std::size_t row = 0; row < static_cast<std::size_t>(rows); ++row) {
        std::memmove(out + row * target->pitch, in + row * source->pitch, width * bpp);
    }
}

template<unsigned Bytes, bool Lock>
void PutPixel(rc_state* state) {
    const auto x = Int(state->r[2]);
    const auto y = Int(state->r[3]);
    auto* surface = swd_surface_native(state->r[1]);
    Uint32 color;
    if (surface && x >= 0 && x < surface->w && y >= 0 && y < surface->h &&
        surface->pitch > 0 && (static_cast<unsigned>(x) + 1) <=
            static_cast<unsigned>(surface->pitch) / Bytes &&
        Read(state->r[13], color)) {
        const SurfaceLock lock(surface, Lock);
        if (lock) {
            static_assert(std::endian::native == std::endian::little);
            auto* pixel = static_cast<Uint8*>(surface->pixels) +
                static_cast<std::size_t>(y) * surface->pitch + static_cast<unsigned>(x) * Bytes;
            std::memcpy(pixel, &color, Bytes);
        }
    }
    rc_set_pc(state, state->r[14]);
}

}  // namespace

extern "C" void swd_f_0004b3cc(rc_state* state) {
    CopySurfaceRows(swd_surface_native(state->r[0]), Memory<const SDL_Rect>(state->r[1]),
                    swd_surface_native(state->r[2]), Memory<const SDL_Rect>(state->r[3]));
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_0004cd5c(rc_state* state) { PutPixel<4, false>(state); }
extern "C" void swd_f_0004cd74(rc_state* state) { PutPixel<3, false>(state); }
extern "C" void swd_f_0004cd94(rc_state* state) { PutPixel<2, false>(state); }
extern "C" void swd_f_0004cdac(rc_state* state) { PutPixel<1, false>(state); }
extern "C" void swd_f_0004cdc0(rc_state* state) { PutPixel<4, true>(state); }
extern "C" void swd_f_0004ce00(rc_state* state) { PutPixel<3, true>(state); }
extern "C" void swd_f_0004ce40(rc_state* state) { PutPixel<2, true>(state); }
extern "C" void swd_f_0004ce80(rc_state* state) { PutPixel<1, true>(state); }

extern "C" void swd_f_0004ccf4(rc_state* state) {
    state->r[0] = AdoptSurface(CopySurface(swd_surface_native(state->r[1])).release());
    rc_set_pc(state, state->r[14]);
}

namespace {
constexpr swd::Address kDisplayGlobalSlot = 0xdf4e0;
constexpr swd::Address kBackBuffer = 0x04;
constexpr swd::Address kUpdateBackBuffer = 0x4cf29;

SDL_Surface* WrappedSurface(swd::Address owner) {
    swd::Address address = 0;
    Read(owner, address);
    return swd_surface_native(address);
}

struct BlitRectangle {
    std::int32_t left, top;
    std::uint16_t right, right_high, bottom, bottom_high;

    SDL_Rect ToSdl() const {
        return {static_cast<std::int16_t>(left), static_cast<std::int16_t>(top),
                Int(right - static_cast<Uint32>(left)), Int(bottom - static_cast<Uint32>(top))};
    }
};
static_assert(sizeof(BlitRectangle) == 16 && offsetof(BlitRectangle, bottom) == 12);

void Upload(SDL_Texture* texture, const SDL_Surface& surface) {
    int width, height;
    if (texture && surface.pixels &&
        SDL_QueryTexture(texture, nullptr, nullptr, &width, &height) == 0 &&
        width <= surface.w && height <= surface.h) {
        SDL_UpdateTexture(texture, nullptr, surface.pixels, surface.pitch);
    }
}

void UpdateSurface(rc_state* state, bool draw_rectangles) {
    using namespace swd::sdl;
    const auto display = state->r[0];
    const auto source = state->r[1];
    rc_set_pc(state, draw_rectangles ? state->r[14] : swd_base + kUpdateBackBuffer);

    auto* target = swd_primary_display_target(display);
    swd::Address back_buffer;
    auto* surface = swd_surface_native(source);
    if (!target || !target->renderer || !surface || !Read(display + kBackBuffer, back_buffer)) {
        return;
    }

    std::unique_ptr<SDL_Texture, decltype(&SDL_DestroyTexture)> temporary(nullptr, SDL_DestroyTexture);
    if (source != back_buffer) {
        temporary.reset(SDL_CreateTextureFromSurface(target->renderer, surface));
    }
    auto* texture = source == back_buffer ? target->frame_texture : temporary.get();
    Upload(texture, *surface);
    if (draw_rectangles && texture) {
        SDL_RenderClear(target->renderer);
        SDL_RenderCopy(target->renderer, texture, Memory<const SDL_Rect>(state->r[2]),
                       Memory<const SDL_Rect>(state->r[3]));
        SDL_RenderPresent(target->renderer);
    }
}
}  // namespace

extern "C" void swd_f_0004c884(rc_state* state) {
    auto* source = swd_surface_native(state->r[3]);
    if (source) {
        auto* target = WrappedSurface(state->r[0] + kBackBuffer);
        SDL_Rect destination{Int(state->r[1]), Int(state->r[2]),
                             Int(state->r[1] + static_cast<Uint32>(source->w)),
                             Int(state->r[2] + static_cast<Uint32>(source->h))};
        state->r[0] = target ? static_cast<Uint32>(SDL_UpperBlit(source, nullptr, target, &destination))
                             : UINT32_MAX;
    }
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_0004cf3c(rc_state* state) {
    rc_set_pc(state, state->r[14]);
    auto* source = WrappedSurface(state->r[2]);
    if (!source) {
        return;
    }
    swd::Address display = 0;
    Read(swd_base + kDisplayGlobalSlot, display);
    auto* back = display ? WrappedSurface(display + kBackBuffer) : nullptr;
    auto* target = WrappedSurface(state->r[0]);
    if (!target || !target->pixels) {
        target = back;
    }
    if (!target) {
        return;
    }

    BlitRectangle from{}, to{};
    const bool has_from = Read(state->r[3], from);
    const bool has_to = Read(state->r[1], to);
    const SDL_Rect source_rect = from.ToSdl();
    const SDL_Rect target_rect = to.ToSdl();
    SurfacePtr copy(nullptr, SDL_FreeSurface);
    if (source == target) {
        copy = CopySurface(source);
    }
    CopySurfaceRows(copy ? copy.get() : source, has_from ? &source_rect : nullptr,
                    target, has_to ? &target_rect : nullptr);
    if (target == back) {
        state->r[0] = display;
        rc_set_pc(state, swd_base + kUpdateBackBuffer);
    }
}

extern "C" void swd_f_0004cd3c(rc_state* state) {
    const auto* target = swd_primary_display_target(state->r[0]);
    state->r[0] = target && target->renderer
        ? static_cast<Uint32>(SDL_SetRenderDrawColor(target->renderer, 0, 0, 0, 255)) : 0;
    rc_set_pc(state, state->r[14]);
}

extern "C" void swd_f_0004d014(rc_state* state) {
    UpdateSurface(state, false);
}

extern "C" void swd_f_0004d058(rc_state* state) {
    UpdateSurface(state, true);
}

extern "C" void swd_f_0004cec0(rc_state* state) {
    using swd::Address;
    using swd::sdl::Read;

    rc_set_pc(state, state->r[14]);
    const Address display = state->r[0];
    constexpr Address kFramePending = 0x5f;

    auto* pending = swd::sdl::Memory<Uint8>(display + kFramePending);
    if (!pending || !*pending) {
        return;
    }
    *pending = 0;

    Address back_buffer;
    const auto* target = swd_primary_display_target(display);
    if (!target || !target->renderer || !target->frame_texture ||
        !Read(display + kBackBuffer, back_buffer)) {
        return;
    }
    auto* back = swd_surface_native(back_buffer);
    auto* upload = target->upload_surface;
    if (!back || !back->pixels || !upload || !upload->pixels) {
        return;
    }
    SDL_UpperBlit(back, nullptr, upload, nullptr);
    Upload(target->frame_texture, *upload);
    SDL_RenderClear(target->renderer);
    SDL_RenderCopy(target->renderer, target->frame_texture, nullptr, nullptr);
    SDL_RenderPresent(target->renderer);
    state->r[0] = 0;
}
