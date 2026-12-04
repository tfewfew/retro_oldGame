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

// Both cFILE and translated frames can place stream storage at a four-byte
// boundary. Copy the complete native pointer without an aligned pointer access.
static inline SDL_RWops* swd_load_stream(const uint8_t* slot) {
    SDL_RWops* stream;
    memcpy(&stream, slot, sizeof(stream));
    return stream;
}

static inline void swd_store_stream(uint8_t* slot, SDL_RWops* stream) {
    memcpy(slot, &stream, sizeof(stream));
}

enum { SWD_STREAM_SLOT_SIZE = sizeof(SDL_RWops*), SWD_RESOURCE_STREAM_COUNT = 6 };
extern SDL_RWops* swd_act_streams[SWD_RESOURCE_STREAM_COUNT];
extern SDL_RWops* swd_tsw_streams[SWD_RESOURCE_STREAM_COUNT];
extern SDL_RWops* swd_fight_dialogue_stream;
extern SDL_RWops* swd_monster_data_stream;
extern SDL_RWops* swd_level_data_stream;

static inline SDL_RWops* swd_resource_stream(SDL_RWops* const* streams, uint32_t index) {
    return index < SWD_RESOURCE_STREAM_COUNT ? streams[index] : NULL;
}

SDL_RWops* swd_open_file(uint32_t path, uint32_t access, uint32_t disposition);
SDL_RWops* swd_open_asset_stream(uint32_t path);
void swd_copy_game_file(SDL_RWops* source, const char* destination);
SDL_RWops* swd_open_act_stream(uint32_t path);
uint32_t swd_image_load(SDL_RWops* stream);
int swd_close_cfile(uint8_t* file);
int swd_close_file(SDL_RWops* stream);
int swd_close_stream_slot(uint8_t* slot);
void swd_close_resource_streams(SDL_RWops** streams);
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
