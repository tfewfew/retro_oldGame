#ifndef SWD_ROLE_POSITIONS_H
#define SWD_ROLE_POSITIONS_H

#include <stddef.h>
#include <stdint.h>
#include <string.h>

typedef struct {
    int16_t x;
    int16_t y;
} SwdRolePosition;

// Recovered portion of the C++ ROLE layout. There are fields beyond this prefix.
typedef struct {
    uint8_t unknown_0000[0xeea];
    SwdRolePosition position;
    uint8_t unknown_0eee[0x18];
    SwdRolePosition alternate_position;
    uint8_t unknown_0f0a[0x1acc];
    uint16_t alternate_position_active;
} SwdRolePositionLayout;

_Static_assert(sizeof(SwdRolePosition) == 4, "ROLE position size");
_Static_assert(offsetof(SwdRolePosition, y) == 2, "ROLE y offset");
_Static_assert(offsetof(SwdRolePositionLayout, position) == 0xeea, "ROLE::GetPos");
_Static_assert(offsetof(SwdRolePositionLayout, alternate_position) == 0xf06, "ROLE::GetPos1");
_Static_assert(offsetof(SwdRolePositionLayout, alternate_position_active) == 0x29d6,
               "ROLE::GetAbsXy selector");

typedef struct {
    const uint8_t* x;
    const uint8_t* y;
} SwdRolePositionSource;

typedef struct {
    uint8_t* x;
    uint8_t* y;
} SwdRolePositionOutput;

static inline uint16_t swd_copy_position(SwdRolePositionSource source, SwdRolePositionOutput output) {
    SwdRolePosition position;
    memcpy(&position.x, source.x, sizeof(position.x));
    memcpy(output.x, &position.x, sizeof(position.x));
    // Preserve load/store order if the x output points into the source y field.
    memcpy(&position.y, source.y, sizeof(position.y));
    memcpy(output.y, &position.y, sizeof(position.y));
    return (uint16_t)position.y;
}

static inline SwdRolePositionSource swd_role_position_source(const uint8_t* memory, uint32_t position) {
    const uint32_t y = position + offsetof(SwdRolePosition, y);
    return (SwdRolePositionSource){memory + position, memory + y};
}

#endif
