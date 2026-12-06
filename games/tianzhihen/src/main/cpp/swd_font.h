#pragma once

#include <stdint.h>

#include <SDL_rwops.h>

#ifdef __cplusplus
extern "C" {
#endif

enum SwdFontQuality { SWD_FONT_SOLID, SWD_FONT_SHADED, SWD_FONT_BLENDED };

enum { SWD_FONT_TEXT_BUFFER_CAPACITY = 4096 };
extern char* swd_font_text_buffer;

int swd_font_initialize(void);
void swd_font_quit(void);
void swd_font_initialize_owner(uint8_t* owner);
void swd_font_release_owner(uint8_t* owner);
int swd_font_has_face(const uint8_t* owner, int alternate);
void swd_font_close_face(uint8_t* owner, int alternate);
int swd_font_open(uint8_t* owner, int alternate, SDL_RWops* input, int size);
uint32_t swd_font_render(const uint8_t* owner, int alternate, enum SwdFontQuality quality,
                         uint32_t text, uint32_t foreground, uint32_t background);

#ifdef __cplusplus
}
#endif
