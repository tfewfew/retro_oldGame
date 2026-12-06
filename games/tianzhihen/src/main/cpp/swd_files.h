#pragma once

#include <stddef.h>
#include <stdint.h>
#include <string.h>

#include <SDL_rwops.h>

#ifdef __cplusplus
extern "C" {
#endif

enum { SWD_OBB_ENTRY_CAPACITY = 1024 };
extern char swd_file_scratch[SWD_OBB_ENTRY_CAPACITY];

enum { SWD_FILE_DIRECTORY_CAPACITY = 1024, SWD_FILE_PATH_CAPACITY = 2048 };
typedef struct {
    char working[SWD_FILE_PATH_CAPACITY];
    char main[SWD_FILE_DIRECTORY_CAPACITY];
    char language[SWD_FILE_DIRECTORY_CAPACITY];
    char cache[SWD_FILE_DIRECTORY_CAPACITY];
    char saves[SWD_FILE_DIRECTORY_CAPACITY];
    char settings[SWD_FILE_DIRECTORY_CAPACITY];
    char music[SWD_FILE_DIRECTORY_CAPACITY];
    char resources[SWD_FILE_DIRECTORY_CAPACITY];
    char video[SWD_FILE_DIRECTORY_CAPACITY];
    char actions[SWD_FILE_DIRECTORY_CAPACITY];
    char separator;
    char mapping[SWD_FILE_DIRECTORY_CAPACITY];
} SwdFilePaths;

extern SwdFilePaths* swd_file_paths;

int swd_file_exists(const char* path);
uint64_t swd_file_last_modified(const char* path);
int swd_select_obb_entry(const char* directory, const char* filename);
void swd_copy_selected_obb_entry(char* output, size_t capacity);
void swd_copy_obb_entry(char* output, size_t capacity);

SDL_COMPILE_TIME_ASSERT(swd_cfile_pointer_size, sizeof(SDL_RWops*) == 8);

// cFILE is embedded in four-byte-aligned game objects.
typedef struct SwdFile {
    uint8_t stream[sizeof(SDL_RWops*)];
    uint32_t file_size;
    uint8_t mapping[sizeof(void*)], view[sizeof(void*)];
    uint8_t filename[sizeof(char*)];
    uint8_t mapped_length[sizeof(size_t)];
    uint8_t reserved_2c[0x34];
    uint8_t field_60;
    uint8_t reserved_61[3];
    uint32_t field_64, field_68, field_6c, field_70, field_74;
    uint8_t field_78, field_79, field_7a;
} SwdFile;

extern SwdFile* swd_role_file;
extern SwdFile* swd_lmf_file;
extern SwdFile* swd_path_file;
extern SwdFile* swd_talk_file;
extern SwdFile* swd_pixel_mapping_file;
extern SwdFile* swd_mechu_animation_file;
extern SwdFile* swd_auxiliary_file;

SDL_COMPILE_TIME_ASSERT(swd_file_size, sizeof(SwdFile) == 0x7c);
SDL_COMPILE_TIME_ASSERT(swd_file_flags, offsetof(SwdFile, field_60) == 0x60 &&
                        offsetof(SwdFile, field_7a) == 0x7a);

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

SDL_RWops* swd_open_file(const char* path, uint32_t access, uint32_t disposition);
SDL_RWops* swd_open_asset_stream(const char* path);
SDL_RWops* swd_open_resource_stream(const char* name);
void swd_copy_game_file(SDL_RWops* source, const char* destination);
SDL_RWops* swd_open_act_stream(const char* path);
uint32_t swd_image_load(SDL_RWops* stream);
struct SDL_Surface* swd_load_resource_image(const char* name);
int swd_close_cfile(uint8_t* file);
int swd_close_file(SDL_RWops* stream);
int swd_close_stream_slot(uint8_t* slot);
void swd_close_resource_streams(SDL_RWops** streams);
typedef struct {
    size_t count;
    int succeeded;
} SwdFileTransfer;

SwdFileTransfer swd_read_file(SDL_RWops* stream, void* buffer, size_t length);
SwdFileTransfer swd_write_file(SDL_RWops* stream, const void* buffer, size_t length);
int swd_store_transfer_count(SwdFileTransfer result, void* destination);
Sint64 swd_seek_file(SDL_RWops* stream, Sint64 offset, int whence);
Sint64 swd_file_size(SDL_RWops* stream);
void* swd_map_disk_file(SDL_RWops* stream, size_t* size, int* descriptor);
void swd_unmap_disk_file(void* address, size_t size);
void* swd_file_mapping(const uint8_t* file);
size_t swd_file_mapping_size(const uint8_t* file);
void swd_store_file_mapping(uint8_t* file, void* mapping, size_t length);
void* swd_file_view(const uint8_t* file);
void swd_store_file_view(uint8_t* file, void* view);
void swd_release_file_view(uint8_t* file);
void* swd_file_mapping_view(uint8_t* file, size_t offset, size_t length);
char* swd_file_name(const uint8_t* file);
void swd_store_file_name(uint8_t* file, char* filename);
int swd_truncate_file(const char* path, uint64_t length);

#ifdef __cplusplus
}

#include <string>

namespace swd {
std::string SelectedObbEntry();
}
#endif
