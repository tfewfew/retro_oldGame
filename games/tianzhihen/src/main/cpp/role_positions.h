#ifndef SWD_ROLE_POSITIONS_H
#define SWD_ROLE_POSITIONS_H

#include <string.h>

#include "swd_game_objects.h"

typedef struct {
    uint8_t* x;
    uint8_t* y;
} SwdRolePositionOutput;

static inline uint16_t swd_copy_position(const SwdRolePosition* source, SwdRolePositionOutput output) {
    SwdRolePosition position;
    memcpy(&position.x, &source->x, sizeof(position.x));
    memcpy(output.x, &position.x, sizeof(position.x));
    // Preserve load/store order if the x output points into the source y field.
    memcpy(&position.y, &source->y, sizeof(position.y));
    memcpy(output.y, &position.y, sizeof(position.y));
    return (uint16_t)position.y;
}

#endif
