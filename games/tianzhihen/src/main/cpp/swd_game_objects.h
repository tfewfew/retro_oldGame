#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct SwdFile SwdFile;
typedef struct SwdButton SwdButton;
typedef struct SwdWater SwdWater;
typedef struct SwdFont SwdFont;
typedef struct SwdEffect SwdEffect;

void swd_initialize_file(SwdFile* file);
void swd_initialize_button(SwdButton* button);
void swd_initialize_water(SwdWater* water, uint32_t width, uint32_t height,
                          uint32_t x, uint32_t y, uint32_t map_width, uint32_t map_height);
int swd_set_font_screen_size(SwdFont* font, uint32_t width, uint32_t height);
void swd_set_font_view(SwdFont* font, int32_t left, int32_t top, int32_t right, int32_t bottom);
void swd_set_font_background(SwdFont* font, uint16_t color);
uint32_t swd_effect_fly_rows(SwdEffect* effect, uint32_t width, uint32_t height);
uint32_t swd_effect_screen_rows(SwdEffect* effect, uint32_t width, uint32_t height);
void swd_effect_view(SwdEffect* effect, int32_t left, int32_t top, int32_t width, int32_t height);

#ifdef __cplusplus
}
#endif
