#pragma once

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// The lifted callers use the txttemp and txttmp scratch buffers.
enum { SWD_OBB_ENTRY_CAPACITY = 1024 };

int swd_file_exists(uint32_t path);
uint64_t swd_file_last_modified(uint32_t path);
int swd_select_obb_entry(uint32_t directory, uint32_t filename);
void swd_copy_obb_entry(uint32_t output, uint32_t capacity);

#ifdef __cplusplus
}

#include <string>

namespace armbat {
class GuestStdio;
}

namespace swd {
std::string SelectedObbEntry();
void InitializeGameFiles(armbat::GuestStdio& stdio);
}
#endif
