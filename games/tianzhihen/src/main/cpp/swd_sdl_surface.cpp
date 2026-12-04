#include "swd_sdl_abi.h"

#include <array>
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

bool Publish(Surface& surface, bool copy_pixels) {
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

    Address pixels = surface.external_pixels;
    const auto bytes = PixelBytes(native);
    if (!pixels && bytes && native.pixels) {
        if (!surface.pixels.Resize(bytes)) {
            return false;
        }
        pixels = surface.pixels.Get();
        if (copy_pixels) {
            std::memcpy(Mapped(pixels, bytes, true), native.pixels, bytes);
        }
    }
    Surface32 previous{};
    previous.refcount = 1;
    if (!first_view) {
        Read(surface.object.Get(), previous);
    }
    // SDL's blit map can retain a native surface after the caller frees its
    // view. Keep the caller's references independent of SDL's internal count.
    const Surface32 data{native.flags, surface.format.Get(), native.w, native.h, native.pitch,
                         pixels, previous.userdata, native.locked, 0, native.clip_rect,
                         0, previous.refcount};
    return Write(surface.object.Get(), data);
}

SDL_Surface* Prepare(Surface& surface) {
    auto* native = surface.native;
    Surface32 data{};
    Read(surface.object.Get(), data);
    if (!surface.external_pixels && native->pixels && data.pixels) {
        const auto bytes = PixelBytes(*native);
        if (const auto* pixels = Mapped(data.pixels, bytes)) {
            std::memcpy(native->pixels, pixels, bytes);
        }
    }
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

void MapRgb(HleCall& call) {
    PixelFormat32 view{};
    if (!Read(call.Arg(0), view)) {
        call.Return(0);
        return;
    }
    SDL_PixelFormat format{};
    format.format = view.format;
    format.BitsPerPixel = view.bits_per_pixel;
    format.BytesPerPixel = view.bytes_per_pixel;
    format.Rmask = view.rmask;
    format.Gmask = view.gmask;
    format.Bmask = view.bmask;
    format.Amask = view.amask;
    format.Rloss = view.rloss;
    format.Gloss = view.gloss;
    format.Bloss = view.bloss;
    format.Aloss = view.aloss;
    format.Rshift = view.rshift;
    format.Gshift = view.gshift;
    format.Bshift = view.bshift;
    format.Ashift = view.ashift;
    SDL_Palette palette{};
    if (Palette32 colors{}; Read(view.palette, colors) && colors.ncolors > 0) {
        palette.ncolors = colors.ncolors;
        palette.colors = Memory<SDL_Color>(colors.colors, colors.ncolors);
        format.palette = palette.colors ? &palette : nullptr;
    }
    call.Return(SDL_MapRGB(&format, call.Arg(1), call.Arg(2), call.Arg(3)));
}
}  // namespace

Address AdoptSurface(SDL_Surface* native, Address pixels) {
    if (!native) {
        return 0;
    }
    auto surface = std::make_unique<Surface>(native, pixels);
    if (!Publish(*surface, true)) {
        return 0;
    }
    const auto address = surface->object.Get();
    const std::lock_guard lock(surfaces_mutex);
    surfaces.emplace(address, std::move(surface));
    return address;
}

SDL_Surface* SurfaceForRead(Address address) {
    auto* surface = Find(address);
    return surface ? Prepare(*surface) : nullptr;
}

void RegisterSurfaces(HleRegistry& registry) {
    registry.Add("SDL_CreateRGBSurface", [](HleCall& call) {
        call.Return(AdoptSurface(SDL_CreateRGBSurface(call.Arg(0), Int(call.Arg(1)),
            Int(call.Arg(2)), Int(call.Arg(3)), call.Arg(4), call.Arg(5), call.Arg(6), call.Arg(7))));
    });
    registry.Add("SDL_CreateRGBSurfaceFrom", [](HleCall& call) {
        const auto base = call.Arg(0);
        const int height = Int(call.Arg(2)), pitch = Int(call.Arg(4));
        const auto bytes = height > 0 && pitch > 0 ? std::uint64_t{static_cast<unsigned>(pitch)} * height : 0;
        auto* pixels = bytes && bytes <= UINT32_MAX ? Mapped(base, bytes, true) : nullptr;
        auto* surface = pixels ? SDL_CreateRGBSurfaceFrom(pixels, Int(call.Arg(1)), height,
            Int(call.Arg(3)), pitch, call.Arg(5), call.Arg(6), call.Arg(7), call.Arg(8)) : nullptr;
        call.Return(AdoptSurface(surface, base));
    });
    registry.Add("SDL_ConvertSurfaceFormat", [](HleCall& call) {
        auto* source = SurfaceForRead(call.Arg(0));
        call.Return(AdoptSurface(source ? SDL_ConvertSurfaceFormat(source, call.Arg(1), call.Arg(2)) : nullptr));
    });
    registry.Add("SDL_FreeSurface", [](HleCall& call) {
        Free(call.Arg(0));
        call.Return(0);
    });
    registry.Add("SDL_LockSurface", [](HleCall& call) {
        auto* surface = Find(call.Arg(0));
        const int status = surface ? SDL_LockSurface(Prepare(*surface)) : -1;
        if (status == 0 && !Publish(*surface, true)) {
            SDL_UnlockSurface(surface->native);
            call.Return(-1);
            return;
        }
        call.Return(status);
    });
    registry.Add("SDL_UnlockSurface", [](HleCall& call) {
        if (auto* surface = Find(call.Arg(0))) {
            SDL_UnlockSurface(Prepare(*surface));
            Publish(*surface, true);
        }
        call.Return(0);
    });
    registry.Add("SDL_SetColorKey", [](HleCall& call) {
        auto* surface = Find(call.Arg(0));
        const int status = surface ? SDL_SetColorKey(Prepare(*surface), Int(call.Arg(1)), call.Arg(2)) : -1;
        if (status == 0) {
            Publish(*surface, true);
        }
        call.Return(status);
    });
    registry.Add("SDL_FillRect", [](HleCall& call) {
        auto* surface = Find(call.Arg(0));
        const auto* rect = Memory<const SDL_Rect>(call.Arg(1));
        const int status = surface ? SDL_FillRect(Prepare(*surface), rect, call.Arg(2)) : -1;
        if (status == 0) {
            Publish(*surface, true);
        }
        call.Return(status);
    });
    registry.Add("SDL_UpperBlit", [](HleCall& call) {
        auto* source = SurfaceForRead(call.Arg(0));
        auto* target = Find(call.Arg(2));
        const auto* source_rect = Memory<const SDL_Rect>(call.Arg(1));
        auto* target_rect = Memory<SDL_Rect>(call.Arg(3));
        const int status = source && target ? SDL_UpperBlit(source, source_rect,
                                                            Prepare(*target), target_rect) : -1;
        if (status == 0) {
            Publish(*target, true);
        }
        call.Return(status);
    });
    registry.Add("SDL_LoadBMP_RW", [](HleCall& call) {
        RwBorrow input(call.Arg(0));
        call.Return(AdoptSurface(input.Get() ? SDL_LoadBMP_RW(input.Get(), Int(call.Arg(1))) : nullptr));
    });
    registry.Add("SDL_MapRGB", MapRgb);
}
}  // namespace swd::sdl
