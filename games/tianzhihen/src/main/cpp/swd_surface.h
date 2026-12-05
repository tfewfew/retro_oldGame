#pragma once

#include <SDL_surface.h>

#ifdef __cplusplus
extern "C" {
#endif

SDL_Surface* swd_surface_native(Uint32 surface);
Uint8 swd_surface_bpp(Uint32 surface);
Uint32 swd_surface_pixels(Uint32 surface);
Uint32 swd_surface_glyph_data(Uint32 surface);
void swd_surface_set_glyph_data(Uint32 surface, Uint32 glyph);
Uint32 swd_surface_from_pixels(Uint32 pixels, int width, int height, int depth, int pitch,
                               Uint32 red, Uint32 green, Uint32 blue, Uint32 alpha);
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
