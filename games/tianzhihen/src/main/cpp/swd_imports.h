#pragma once

#include "rc_gen.h"

#ifdef __cplusplus
#include <string>

extern "C" {
#endif

enum SwdHostImport {
#define SWD_HOST_BINDING(id, name, required) id,
#include "swd_import_names.inc"
#undef SWD_HOST_BINDING
    SwdHostImportCount,
};

extern uint32_t swd_host_imports[SwdHostImportCount];
extern const uint8_t swd_import_pages[0x700];

uint32_t swd_read_import_range(const uint8_t* memory, uint32_t address, uint32_t width);
uint32_t swd_native_sdl_target(uint32_t address);

#ifdef __cplusplus
}
#endif

#define SWD_HOST_IMPORT_ADDR(id) swd_host_imports[id]
#define SWD_STATIC_IMPORT_ADDR(address) \
    ((address) >= 0x06000000u && (address) < 0x06100000u ? swd_native_sdl_target(address) : (address))

static inline uint32_t swd_read_word(const uint8_t* memory, uint32_t address, uint32_t width) {
    const uint32_t page = (address >> 12) - 0x6000u;
    if (__builtin_expect(page < 0x700u && swd_import_pages[page], 0)) {
        return swd_read_import_range(memory, address, width);
    }
    uint32_t value = 0;
    memcpy(&value, memory + address, width);
    return value;
}

#undef LD8
#undef LD16
#undef LD32
#undef LDS8
#undef LDS16
#define LD8(a) swd_read_word(m, (a), 1)
#define LD16(a) swd_read_word(m, (a), 2)
#define LD32(a) swd_read_word(m, (a), 4)
#define LDS8(a) ((uint32_t)(int32_t)(int8_t)LD8(a))
#define LDS16(a) ((uint32_t)(int32_t)(int16_t)LD16(a))

#ifdef __cplusplus
namespace armbat {
class HleRegistry;
bool SwdBindHostImports(const HleRegistry& registry, std::string* error);
}  // namespace armbat
#endif
