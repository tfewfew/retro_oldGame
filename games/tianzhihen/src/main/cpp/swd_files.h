#pragma once

#include <stdint.h>
#include <string.h>

#include <SDL_rwops.h>

#ifdef __cplusplus
extern "C" {
#endif

// The lifted callers use the txttemp and txttmp scratch buffers.
enum { SWD_OBB_ENTRY_CAPACITY = 1024 };

int swd_file_exists(uint32_t path);
uint64_t swd_file_last_modified(uint32_t path);
int swd_select_obb_entry(uint32_t directory, uint32_t filename);
void swd_copy_obb_entry(uint32_t output, uint32_t capacity);

SDL_COMPILE_TIME_ASSERT(swd_cfile_pointer_size, sizeof(SDL_RWops*) == 8);

// cFILE can be embedded at a four-byte boundary. The first eight bytes hold
// its owning stream pointer, so use memcpy for pointer loads and stores.
static inline SDL_RWops* swd_cfile_stream(const uint8_t* file) {
    SDL_RWops* stream;
    memcpy(&stream, file, sizeof(stream));
    return stream;
}

static inline void swd_cfile_set_stream(uint8_t* file, SDL_RWops* stream) {
    memcpy(file, &stream, sizeof(stream));
}

SDL_RWops* swd_open_file(uint32_t path, uint32_t access, uint32_t disposition);
int swd_close_cfile(uint8_t* file);
int swd_read_file(SDL_RWops* stream, uint32_t buffer, uint32_t length, uint32_t transferred);
int swd_write_file(SDL_RWops* stream, uint32_t buffer, uint32_t length, uint32_t transferred);
Sint64 swd_seek_file(SDL_RWops* stream, Sint64 offset, int whence);
Sint64 swd_file_size(SDL_RWops* stream);
uint32_t swd_map_disk_file(SDL_RWops* stream, uint32_t* size, int* descriptor);
void swd_unmap_disk_file(uint32_t address, uint32_t size);
int swd_truncate_file(uint32_t path, uint32_t length);

#ifdef __cplusplus
}

#include <string>

namespace swd {
std::string SelectedObbEntry();
}
#endif
