#pragma once

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint16_t amount;
    uint16_t percentage;
    uint16_t mastered;
    uint16_t experience_to_next_level;
    uint16_t level;
} SwdFameValue;

typedef struct SwdFameEntry {
    struct SwdFameEntry* next;
    uint16_t id;
    SwdFameValue value;
    uint8_t saved_fields[2];
} SwdFameEntry;

typedef struct {
    // The sentinel ID holds the entry count and participates in some lookups.
    SwdFameEntry sentinel;
} SwdFameList;

extern SwdFameList swd_encounter_counts;
extern SwdFameList swd_weapon_fame;
extern SwdFameList swd_item_fame;

uint16_t swd_encounter_count(uint16_t id);
void swd_add_encounter_count(uint16_t id, uint16_t count);
void swd_set_encounter_count(uint16_t id, uint16_t count);
int16_t swd_record_weapon_use(uint16_t id, uint16_t limit, uint16_t bonus);
const SwdFameEntry* swd_find_item_fame(uint16_t id);
SwdFameEntry* swd_append_item_fame(SwdFameEntry* tail, uint16_t id);
SwdFameEntry* swd_add_item_experience(SwdFameEntry* from, uint16_t id, uint16_t limit, uint16_t award);
void swd_clear_fame_list(SwdFameList* list);
size_t swd_write_fame_section(uint8_t* output, const SwdFameList* list);
size_t swd_read_fame_section(const uint8_t* input, size_t size, SwdFameList* list);

#ifdef __cplusplus
}
#endif
