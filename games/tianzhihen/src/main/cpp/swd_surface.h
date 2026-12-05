#pragma once

#include <SDL_surface.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct __attribute__((packed, aligned(4))) SwdSurfaceOwner {
    Uint32 reserved_00;
    Uint32 pixels_offset; // Pixel allocation in the game's address space.
    Uint8 legacy_flags;
    Uint8 owns_surface;
    Uint8 reserved_0a[2];
    SDL_Surface* surface;
} SwdSurfaceOwner;

void swd_surface_init_owner(SwdSurfaceOwner* owner);
void swd_surface_release_owner(SwdSurfaceOwner* owner);
void swd_surface_create_offscreen(SwdSurfaceOwner* owner, Uint32 pixels_offset, int width, int height,
                                  int depth, int pitch, Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha,
                                  int use_color_key, Uint32 color_key);
int swd_surface_create_back_buffer(void* pixels, int width, int height, int depth,
                                   Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha);
SDL_Surface* swd_surface_back_buffer(void);
int swd_surface_blit_native(SDL_Surface* source, const SDL_Rect* source_rect,
                            SDL_Surface* target, SDL_Rect* target_rect);
int swd_surface_draw_at(SDL_Surface* source, int x, int y);
Uint32 swd_surface_pixel_offset(const SDL_Surface* surface);

SDL_Surface* swd_surface_native(Uint32 surface);
Uint8 swd_surface_bpp(Uint32 surface);
Uint32 swd_surface_pixels(Uint32 surface);
Uint32 swd_surface_glyph_data(Uint32 surface);
void swd_surface_set_glyph_data(Uint32 surface, Uint32 glyph);
int swd_surface_blit(Uint32 source, Uint32 source_rect, Uint32 target, Uint32 target_rect);
int swd_surface_set_color_key(Uint32 surface, int enabled, Uint32 key);
int swd_surface_fill(Uint32 surface, Uint32 rect, Uint32 color);
int swd_surface_lock(Uint32 surface);
void swd_surface_unlock(Uint32 surface);
void swd_surface_free(Uint32 surface);

static inline Uint32 swd_surface_width(Uint32 surface) {
    const SDL_Surface* native = swd_surface_native(surface);
    return native ? (Uint32)native->w : 0;
}

static inline Uint32 swd_surface_height(Uint32 surface) {
    const SDL_Surface* native = swd_surface_native(surface);
    return native ? (Uint32)native->h : 0;
}

static inline Uint32 swd_surface_pitch(Uint32 surface) {
    const SDL_Surface* native = swd_surface_native(surface);
    return native ? (Uint32)native->pitch : 0;
}

#ifdef __cplusplus
}
#endif
