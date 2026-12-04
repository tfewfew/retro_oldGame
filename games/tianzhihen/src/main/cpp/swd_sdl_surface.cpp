#include "swd_surface.h"

#include "swd_sdl_abi.h"

#include "rc_runtime.h"
#include "swd_display.h"

#include <memory>
#include <mutex>
#include <unordered_map>

namespace swd::sdl {
namespace {
struct Surface32 {
    Uint32 flags;
    Address format;
    int w, h, pitch;
    Address pixels, userdata;
    int locked;
    Address lock_data;
    SDL_Rect clip_rect;
    Address map;
    int refcount;
};
static_assert(sizeof(SDL_Rect) == 16);
static_assert(sizeof(Surface32) == 60 && offsetof(Surface32, pixels) == 20 &&
              offsetof(Surface32, clip_rect) == 36 && offsetof(Surface32, refcount) == 56);

struct PixelFormat32 {
    Uint32 format;
    Address palette;
    Uint8 bits_per_pixel, bytes_per_pixel, padding[2];
    Uint32 rmask, gmask, bmask, amask;
    Uint8 rloss, gloss, bloss, aloss, rshift, gshift, bshift, ashift;
    int refcount;
    Address next;
};
static_assert(sizeof(PixelFormat32) == 44 && offsetof(PixelFormat32, rmask) == 12);

struct Palette32 {
    int ncolors;
    Address colors;
    Uint32 version;
    int refcount;
};
static_assert(sizeof(Palette32) == 16 && offsetof(Palette32, colors) == 4);

struct Surface {
    explicit Surface(SDL_Surface* surface, Address pixels)
        : native(surface), external_pixels(pixels),
          palette_capacity(surface->format->palette ? surface->format->palette->ncolors : 0),
          pixels(&Game()->SurfacePixels()) {}
    ~Surface() { if (native) { SDL_FreeSurface(native); } }

    SDL_Surface* native;
    Address external_pixels;
    int palette_capacity;
    Allocation object, pixels, format, palette, colors;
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
    const auto& format = *native.format;
    const bool first_view = surface.object.Get() == 0;
    if (!surface.object.Resize(sizeof(Surface32)) || !surface.format.Resize(sizeof(PixelFormat32))) {
        return false;
    }
    if (const auto* palette = format.palette) {
        const auto size = static_cast<std::size_t>(surface.palette_capacity) * sizeof(SDL_Color);
        if (!surface.palette.Resize(sizeof(Palette32)) || !surface.colors.Resize(size)) {
            return false;
        }
        if (size) {
            std::memcpy(Mapped(surface.colors.Get(), size, true), palette->colors, size);
        }
        Write(surface.palette.Get(), Palette32{palette->ncolors, surface.colors.Get(),
                                               palette->version, palette->refcount});
    }
    const PixelFormat32 view{format.format, surface.palette.Get(), format.BitsPerPixel,
        format.BytesPerPixel, {}, format.Rmask, format.Gmask, format.Bmask, format.Amask,
        format.Rloss, format.Gloss, format.Bloss, format.Aloss,
        format.Rshift, format.Gshift, format.Bshift, format.Ashift, format.refcount, 0};
    Write(surface.format.Get(), view);

    const auto pixels = surface.external_pixels ? surface.external_pixels : surface.pixels.Get();
    const auto flags = surface.pixels.Get() ? native.flags & ~SDL_PREALLOC : native.flags;
    Surface32 previous{};
    previous.refcount = 1;
    if (!first_view) {
        Read(surface.object.Get(), previous);
    }
    // SDL's blit map can retain a native surface after the caller frees its
    // view. Keep the caller's references independent of SDL's internal count.
    const Surface32 data{flags, surface.format.Get(), native.w, native.h, native.pitch,
                         pixels, previous.userdata, native.locked, 0, native.clip_rect,
                         0, previous.refcount};
    return Write(surface.object.Get(), data);
}

SDL_Surface* Prepare(Surface& surface) {
    auto* native = surface.native;
    Surface32 data{};
    Read(surface.object.Get(), data);
    native->clip_rect = data.clip_rect;
    if (auto* palette = native->format->palette) {
        Palette32 view{};
        if (Read(surface.palette.Get(), view) && view.ncolors >= 0 &&
            view.ncolors <= surface.palette_capacity) {
            if (const auto* colors = Memory<const SDL_Color>(view.colors, view.ncolors)) {
                if (view.version != palette->version || view.ncolors != palette->ncolors ||
                    std::memcmp(palette->colors, colors, view.ncolors * sizeof(SDL_Color)) != 0) {
                    palette->ncolors = view.ncolors;
                    SDL_SetPaletteColors(palette, colors, 0, view.ncolors);
                }
            }
        }
    }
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

extern "C" void swd_f_0004ccf4(rc_state* state) {
    auto* source = swd_surface_native(state->r[1]);
    state->r[0] = 0;
    if (source) {
        const auto& format = *source->format;
        auto* copy = SDL_CreateRGBSurface(0, source->w, source->h, format.BitsPerPixel,
                                         format.Rmask, format.Gmask, format.Bmask, format.Amask);
        if (copy) {
            SDL_UpperBlit(source, nullptr, copy, nullptr);
            state->r[0] = AdoptSurface(copy);
        }
    }
    rc_set_pc(state, state->r[14]);
}

namespace {
constexpr swd::Address kBackBuffer = 0x04;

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
    constexpr swd::Address kUpdateBackBuffer = 0x4cf29;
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
