#include "swd_surface.h"

#include "swd_sdl_abi.h"

#include "rc_runtime.h"
#include "swd_display.h"
#include "swd_input.h"
#include "swd_menu_button.h"
#include "swd_runtime.h"

#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstring>
#include <memory>
#include <mutex>
#include <unordered_map>
#include <utility>
#include <vector>

namespace swd::sdl {
namespace {
using SurfacePtr = std::unique_ptr<SDL_Surface, decltype(&SDL_FreeSurface)>;

struct Surface {
    explicit Surface(SurfacePtr surface)
        : pixels(&SurfacePixelHeap()), native(std::move(surface)) {}

    // The old game owners still carry an opaque value in a four-byte slot.
    Allocation reference, pixels;
    SurfacePtr native;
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
    if (!bytes) {
        return true;
    }
    if (!native.pixels || !surface.pixels.Resize(bytes)) {
        return false;
    }
    auto* pixels = surface.pixels.Get();
    std::memcpy(pixels, native.pixels, bytes);
    if (!(native.flags & SDL_PREALLOC)) {
        SDL_free(native.pixels);
    }
    native.pixels = pixels;
    native.flags |= SDL_PREALLOC;
    SDL_SetSurfaceRLE(&native, 0);
    return true;
}

void Free(Address address) {
    const std::lock_guard lock(surfaces_mutex);
    const auto found = surfaces.find(address);
    if (found != surfaces.end() && !(found->second->native->flags & SDL_DONTFREE)) {
        surfaces.erase(found);
    }
}

std::unique_ptr<Surface> TakeGlyph(Address address) {
    const std::lock_guard lock(surfaces_mutex);
    auto entry = surfaces.extract(address);
    if (entry.empty()) {
        return {};
    }
    auto glyph = std::move(entry.mapped());
    glyph->reference.Reset();
    return glyph;
}

}  // namespace

Address AdoptSurface(SDL_Surface* native, bool borrowed_pixels) {
    if (!native) {
        return 0;
    }
    SurfacePtr owned(native, SDL_FreeSurface);
    auto surface = std::make_unique<Surface>(std::move(owned));
    if ((!borrowed_pixels && !MovePixelsToArena(*surface)) || !surface->reference.Resize(1)) {
        return 0;
    }
    const auto address = ToGameOffset(surface->reference.Get());
    const std::lock_guard lock(surfaces_mutex);
    surfaces.emplace(address, std::move(surface));
    return address;
}

}  // namespace swd::sdl

using namespace swd::sdl;

struct SwdButtonLabel {
    std::vector<std::unique_ptr<Surface>> glyphs;
    int32_t width = 0;
};

void swd_set_menu_button_label(SwdMenuButton* button, Uint32 glyph_list, int32_t x, int32_t y) {
    delete std::exchange(button->label, nullptr);
    button->label_x = x;
    button->label_y = y;
    if (!glyph_list) {
        return;
    }
    auto label = std::make_unique<SwdButtonLabel>();
    auto* list = Memory<Uint32>(glyph_list);
    if (!list) {
        return;
    }
    const auto capacity = swd::ReadableGameBytes(list) / sizeof(*list);
    for (std::size_t i = 0; i < capacity && list[i]; ++i) {
        if (auto surface = TakeGlyph(list[i])) {
            swd_heap_release(std::exchange(surface->native->userdata, nullptr));
            label->width += surface->native->w;
            label->glyphs.push_back(std::move(surface));
        }
    }
    swd_heap_release(list);
    button->label = label.release();
}

void swd_draw_menu_button_label(const SwdMenuButton* button) {
    if (!button->normal || !button->label || button->label->glyphs.empty()) {
        return;
    }
    const auto& label = *button->label;
    int32_t x = button->x + button->label_x;
    int32_t y = button->y + button->label_y;
    if (button->label_x == -1) {
        x = button->x + (button->normal->w - label.width) / 2;
        y = button->y + (button->normal->h - label.glyphs.front()->native->h) / 2;
    }
    for (const auto& glyph : label.glyphs) {
        swd_surface_draw_at(glyph->native.get(), x, y);
        x += glyph->native->w;
    }
}

static_assert(sizeof(SwdSurfaceOwner) == 0x14 && offsetof(SwdSurfaceOwner, surface) == 0xc &&
              offsetof(SwdSurfaceOwner, pixels_offset) == 4 && offsetof(SwdSurfaceOwner, legacy_flags) == 8);

namespace {
SDL_Surface* CreateSurfaceFromPixels(void* pixels, int width, int height, int depth, int pitch,
                                     Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha) {
    const auto bytes = height > 0 && pitch > 0
        ? std::uint64_t{static_cast<unsigned>(height)} * pitch : 0;
    auto* mapped = bytes && bytes <= UINT32_MAX && pixels ? swd::MappedBuffer(pixels, bytes) : nullptr;
    return mapped ? SDL_CreateRGBSurfaceFrom(mapped, width, height, depth, pitch,
                                             red, green, blue, alpha) : nullptr;
}
}  // namespace

void swd_surface_init_owner(SwdSurfaceOwner* owner) {
    *owner = {};
}

void swd_surface_release_owner(SwdSurfaceOwner* owner) {
    if (owner->owns_surface) {
        SDL_FreeSurface(owner->surface);
    }
    if (owner->pixels_offset) {
        swd_heap_release(swd::ToNativePointer(owner->pixels_offset));
    }
    owner->surface = nullptr;
    owner->pixels_offset = 0;
    owner->owns_surface = 0;
}

void swd_surface_create_offscreen(SwdSurfaceOwner* owner, Uint32 pixels_offset, int width, int height,
                                  int depth, int pitch, Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha,
                                  int use_color_key, Uint32 color_key) {
    auto* pixels = swd::ToNativePointer(pixels_offset);
    SurfacePtr surface(CreateSurfaceFromPixels(pixels, width, height, depth, pitch, red, green, blue, alpha),
                       SDL_FreeSurface);
    if (!surface || (use_color_key && SDL_SetColorKey(surface.get(), SDL_RLEACCEL, color_key) < 0)) {
        surface.reset();
        swd_heap_release(pixels);
        return;
    }
    owner->pixels_offset = pixels_offset;
    owner->owns_surface = 1;
    owner->surface = surface.release();
}

int swd_surface_create_back_buffer(void* pixels, int width, int height, int depth,
                                   Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha) {
    auto* target = swd_display_targets();
    const auto pitch = std::int64_t{width} * (depth / 8);
    if (!target || pitch <= 0 || pitch > INT32_MAX) {
        return 0;
    }
    auto* surface = CreateSurfaceFromPixels(pixels, width, height, depth, static_cast<int>(pitch),
                                            red, green, blue, alpha);
    if (!surface) {
        return 0;
    }
    SDL_FreeSurface(target->back_surface);
    target->back_surface = surface;
    return 1;
}

SDL_Surface* swd_surface_back_buffer() {
    const auto* target = swd_display_targets();
    return target ? target->back_surface : nullptr;
}

Uint32 swd_surface_pixel_offset(const SDL_Surface* surface) {
    return surface ? swd::ToGameOffset(surface->pixels) : 0;
}

SDL_Surface* swd_surface_native(Uint32 address) {
    const auto* surface = Find(address);
    return surface ? surface->native.get() : nullptr;
}

Uint8 swd_surface_bpp(Uint32 address) {
    const auto* surface = swd_surface_native(address);
    return surface ? surface->format->BytesPerPixel : 0;
}

Uint32 swd_surface_pixels(Uint32 address) {
    return swd_surface_pixel_offset(swd_surface_native(address));
}

Uint32 swd_surface_glyph_data(Uint32 address) {
    const auto* surface = swd_surface_native(address);
    return surface ? swd::ToGameOffset(surface->userdata) : 0;
}

void swd_surface_set_glyph_data(Uint32 address, Uint32 glyph) {
    if (auto* surface = swd_surface_native(address)) {
        // The glyph record is allocated and freed by GRPfont or its caller.
        surface->userdata = glyph ? swd::Mapped(glyph, 12) : nullptr;
    }
}

int swd_surface_blit(Uint32 source, Uint32 source_rect, Uint32 target, Uint32 target_rect) {
    return swd_surface_blit_native(swd_surface_native(source), Memory<const SDL_Rect>(source_rect),
                                   swd_surface_native(target), Memory<SDL_Rect>(target_rect));
}

int swd_surface_blit_native(SDL_Surface* source, const SDL_Rect* source_rect,
                            SDL_Surface* target, SDL_Rect* target_rect) {
    return source && target ? SDL_UpperBlit(source, source_rect, target, target_rect) : -1;
}

int swd_surface_set_color_key(Uint32 address, int enabled, Uint32 key) {
    auto* surface = Find(address);
    return surface ? SDL_SetColorKey(surface->native.get(),
        surface->pixels.Get() ? int(enabled != 0) : enabled, key) : -1;
}

int swd_surface_fill(Uint32 address, Uint32 rect, Uint32 color) {
    auto* surface = swd_surface_native(address);
    return surface ? SDL_FillRect(surface, Memory<const SDL_Rect>(rect), color) : -1;
}

int swd_surface_lock(Uint32 address) {
    auto* surface = swd_surface_native(address);
    return surface ? SDL_LockSurface(surface) : -1;
}

void swd_surface_unlock(Uint32 address) {
    if (auto* surface = swd_surface_native(address)) {
        SDL_UnlockSurface(surface);
    }
}

void swd_surface_free(Uint32 address) {
    Free(address);
}

extern "C" void swd_f_00035574(rc_state* state) {
    const auto* owner = Memory<const SwdSurfaceOwner>(state->r[0]);
    auto* surface = owner ? owner->surface : nullptr;
    state->r[0] = surface && (!SDL_MUSTLOCK(surface) || SDL_LockSurface(surface) == 0)
        ? swd::ToGameOffset(surface->pixels) : 0;
    rc_return(state);
}

extern "C" void swd_f_00035598(rc_state* state) {
    const auto* owner = Memory<const SwdSurfaceOwner>(state->r[0]);
    if (auto* surface = owner ? owner->surface : nullptr; surface && SDL_MUSTLOCK(surface)) {
        SDL_UnlockSurface(surface);
    }
    rc_return(state);
}

namespace {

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
    if (surface && x >= 0 && x < surface->w && y >= 0 && y < surface->h &&
        surface->pitch > 0 && (static_cast<unsigned>(x) + 1) <=
            static_cast<unsigned>(surface->pitch) / Bytes &&
        swd::MappedBuffer(state->stack, sizeof(Uint32))) {
        const auto color = rc_ld32(state->stack);
        const SurfaceLock lock(surface, Lock);
        if (lock) {
            static_assert(std::endian::native == std::endian::little);
            auto* pixel = static_cast<Uint8*>(surface->pixels) +
                static_cast<std::size_t>(y) * surface->pitch + static_cast<unsigned>(x) * Bytes;
            std::memcpy(pixel, &color, Bytes);
        }
    }
    rc_return(state);
}

}  // namespace

extern "C" void swd_f_0004b3cc(rc_state* state) {
    CopySurfaceRows(swd_surface_native(state->r[0]), Memory<const SDL_Rect>(state->r[1]),
                    swd_surface_native(state->r[2]), Memory<const SDL_Rect>(state->r[3]));
    rc_return(state);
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
    rc_return(state);
}

namespace {
constexpr swd::Address kUpdateBackBuffer = 0x4cf29;

SDL_Surface* WrappedSurface(swd::Address owner) {
    const auto* object = Memory<const SwdSurfaceOwner>(owner);
    return object ? object->surface : nullptr;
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
    const auto source = state->r[1];
    rc_jump_offset(state, draw_rectangles ? state->link : swd_base + kUpdateBackBuffer);

    auto* target = swd_display_targets();
    auto* surface = swd_surface_native(source);
    if (!target || !target->renderer || !surface) {
        return;
    }

    std::unique_ptr<SDL_Texture, decltype(&SDL_DestroyTexture)> temporary(nullptr, SDL_DestroyTexture);
    if (surface != target->back_surface) {
        temporary.reset(SDL_CreateTextureFromSurface(target->renderer, surface));
    }
    auto* texture = surface == target->back_surface ? target->frame_texture : temporary.get();
    Upload(texture, *surface);
    if (draw_rectangles && texture) {
        SDL_RenderClear(target->renderer);
        SDL_RenderCopy(target->renderer, texture, Memory<const SDL_Rect>(state->r[2]),
                       Memory<const SDL_Rect>(state->r[3]));
        SDL_RenderPresent(target->renderer);
    }
}
}  // namespace

extern "C" void swd_f_0004b398(rc_state* state) {
    if (auto* owner = Memory<SwdSurfaceOwner>(state->r[0])) {
        swd_surface_release_owner(owner);
    }
    state->r[0] = 0;
    rc_return(state);
}

extern "C" void swd_f_0004b470(rc_state* state) {
    auto* surface = WrappedSurface(state->r[2]);
    if (!surface) {
        surface = swd_surface_back_buffer();
    }
    state->r[0] = surface ? static_cast<Uint32>(SDL_LockSurface(surface)) : UINT32_MAX;
    rc_return(state);
}

extern "C" void swd_f_0004b488(rc_state* state) {
    auto* surface = WrappedSurface(state->r[0]);
    if (!surface) {
        surface = swd_surface_back_buffer();
    }
    if (surface) {
        SDL_UnlockSurface(surface);
    }
    state->r[0] = 0;
    rc_return(state);
}

extern "C" void swd_f_0004cd2c(rc_state* state) {
    auto* surface = swd_surface_back_buffer();
    state->r[0] = surface ? static_cast<Uint32>(SDL_LockSurface(surface)) : UINT32_MAX;
    rc_return(state);
}

extern "C" void swd_f_0004cd34(rc_state* state) {
    if (auto* surface = swd_surface_back_buffer()) {
        SDL_UnlockSurface(surface);
    }
    state->r[0] = 0;
    rc_return(state);
}

extern "C" void swd_f_00030be4(rc_state* state) {
    auto* source = WrappedSurface(state->r[1]);
    auto* target = swd_surface_back_buffer();
    const auto* stack = swd::MappedBuffer(state->stack, 2 * sizeof(Uint32));
    if (!source || !target || !stack) {
        state->r[0] = UINT32_MAX;
    } else {
        const auto* words = reinterpret_cast<const Uint8*>(stack);
        SDL_Rect rect{Int(state->r[2]), Int(state->r[3]), Int(rc_ld32(words)), Int(rc_ld32(words + 4))};
        if (source->format->BytesPerPixel == target->format->BytesPerPixel) {
            CopySurfaceRows(source, nullptr, target, &rect);
            state->r[0] = 0;
        } else {
            state->r[0] = static_cast<Uint32>(SDL_UpperBlit(source, nullptr, target, &rect));
        }
    }
    rc_return(state);
}

extern "C" void swd_f_00030c28(rc_state* state) {
    auto* surface = WrappedSurface(state->r[1]);
    Uint32 color = 0;
    Read(state->r[0] + 0x68, color);
    if (surface) {
        SDL_SetColorKey(surface, SDL_RLEACCEL, color);
    }
    state->r[0] = surface ? static_cast<Uint32>(SDL_FillRect(surface, nullptr, color)) : UINT32_MAX;
    rc_return(state);
}

extern "C" void swd_f_00030c48(rc_state* state) {
    auto* surface = WrappedSurface(state->r[1]);
    state->r[0] = surface ? static_cast<Uint32>(SDL_FillRect(surface, nullptr, 0)) : UINT32_MAX;
    rc_return(state);
}

extern "C" void swd_f_0004c884(rc_state* state) {
    auto* source = swd_surface_native(state->r[3]);
    if (source) {
        state->r[0] = static_cast<Uint32>(swd_surface_draw_at(source, Int(state->r[1]), Int(state->r[2])));
    }
    rc_return(state);
}

extern "C" int swd_surface_draw_at(SDL_Surface* source, int x, int y) {
    SDL_Rect destination{x, y, 0, 0};
    return swd_surface_blit_native(source, nullptr, swd_surface_back_buffer(), &destination);
}

extern "C" void swd_f_0004d7bc(rc_state* state) {
    swd_clear_display_banners();
    rc_return(state);
}

extern "C" void swd_f_0004cf3c(rc_state* state) {
    rc_return(state);
    auto* source = WrappedSurface(state->r[2]);
    if (!source) {
        return;
    }
    auto* back = swd_surface_back_buffer();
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
        rc_jump_offset(state, swd_base + kUpdateBackBuffer);
    }
}

extern "C" void swd_f_0004cd3c(rc_state* state) {
    const auto* target = swd_display_targets();
    state->r[0] = target && target->renderer
        ? static_cast<Uint32>(SDL_SetRenderDrawColor(target->renderer, 0, 0, 0, 255)) : 0;
    rc_return(state);
}

extern "C" void swd_f_0004d014(rc_state* state) {
    UpdateSurface(state, false);
}

extern "C" void swd_f_0004d058(rc_state* state) {
    UpdateSurface(state, true);
}

extern "C" void swd_f_0004cec0(rc_state* state) {
    rc_return(state);
    if (!swd_frame_pending) {
        return;
    }
    swd_frame_pending = 0;

    const auto* target = swd_display_targets();
    if (!target || !target->renderer || !target->frame_texture) {
        return;
    }
    auto* back = target->back_surface;
    auto* upload = target->upload_surface;
    if (!back || !back->pixels || !upload || !upload->pixels) {
        return;
    }
    SDL_UpperBlit(back, nullptr, upload, nullptr);
    Upload(target->frame_texture, *upload);
    SDL_RenderClear(target->renderer);
    SDL_RenderCopy(target->renderer, target->frame_texture, nullptr, nullptr);
    const int selection = swd_root_menu_selection();
    if (selection != 0) {
        // RootDialog lays out its title buttons in the logical 640 by 480 viewport.
        const SDL_Rect focus{184, selection == SWD_ROOT_NEW_GAME ? 279 : 337, 272, 38};
        Uint8 red, green, blue, alpha;
        SDL_GetRenderDrawColor(target->renderer, &red, &green, &blue, &alpha);
        SDL_SetRenderDrawColor(target->renderer, 248, 215, 126, 255);
        SDL_RenderDrawRect(target->renderer, &focus);
        SDL_SetRenderDrawColor(target->renderer, red, green, blue, alpha);
    }
    SDL_RenderPresent(target->renderer);
    state->r[0] = 0;
}
