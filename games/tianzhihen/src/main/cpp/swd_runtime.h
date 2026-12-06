#pragma once

#include <stddef.h>
#include <stdint.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif

extern uint32_t swd_stack_canary;
extern const char* swd_traditional_font_name;
extern const char* swd_default_font_name;

void* swd_heap_allocate(size_t size);
void* swd_heap_zero_allocate(size_t count, size_t size);
void* swd_heap_resize(void* address, size_t size);
void swd_heap_release(void* address);
void* swd_allocate_or_throw(size_t size);
void* swd_try_allocate(size_t size);
void* swd_allocate_zeroed_buffer(int32_t size);
void* swd_try_zeroed_buffer(int32_t size);

typedef struct {
    uint16_t rolling, multiplier, increment, reserved;
    uint32_t sum;
} SwdGameChecksum;

void swd_checksum_add_byte(uint8_t* state, uint8_t byte);
void swd_checksum_add_halfword(uint8_t* state, uint16_t value);
void swd_checksum_add_word(uint8_t* state, uint32_t value);
void swd_checksum_add_buffer(uint8_t* state, const void* buffer, size_t size);

void* swd_memory_move(void* destination, const void* source, size_t size);
void* swd_memory_fill(void* destination, int value, size_t size);
int swd_memory_compare(const void* left, const void* right, size_t size);
const void* swd_memory_find(const void* address, int value, size_t size);

size_t swd_text_length(const char* address);
int swd_text_compare(const char* left, const char* right);
int swd_text_compare_count(const char* left, const char* right, size_t count);
int swd_text_compare_case(const char* left, const char* right, size_t count);
const char* swd_text_find(const char* address, int value);
const char* swd_text_find_last(const char* address, int value);
const char* swd_text_find_string(const char* address, const char* needle);
char* swd_text_copy(char* destination, const char* source);
char* swd_text_copy_count(char* destination, const char* source, size_t count);
size_t swd_text_copy_bounded(char* destination, const char* source, size_t capacity);
char* swd_text_append(char* destination, const char* source);
char* swd_text_duplicate(const char* address);
uint32_t swd_text_atoi(const char* address);
uint32_t swd_text_atol(const char* address);
uint32_t swd_text_strtol(const char* address, int base);
double swd_text_strtod(const char* address);

double swd_math_frexp(double value, void* exponent_address);
double swd_math_modf(double value, void* integer_address);
uint32_t swd_time_now(void* address);
uint32_t swd_game_offset(const void* pointer);
const char* swd_format_string(const char* address);
uint32_t swd_debug_log(const char* title, const char* text);
void swd_log_popup(const char* format, const char* conversions, ...);
int swd_format_into(char* address, size_t capacity, const char* format, ...)
    __attribute__((format(printf, 3, 4)));
int swd_format_output(char* address, const char* format, ...)
    __attribute__((format(printf, 2, 3)));
void __stack_chk_fail(void) __attribute__((noreturn));
void swd_unsigned_divmod(uint32_t* dividend, uint32_t* divisor);
void swd_signed_divmod(uint32_t* dividend, uint32_t* divisor);

#ifdef __cplusplus
}
#endif

static inline uint8_t* swd_game_pointer(uint8_t* base, uint32_t offset) {
    return offset ? base + offset : NULL;
}

static inline double swd_double_from_words(uint32_t low, uint32_t high) {
    const uint64_t bits = (uint64_t)low | ((uint64_t)high << 32);
    double value;
    memcpy(&value, &bits, sizeof(value));
    return value;
}

static inline void swd_double_to_words(double value, uint32_t* low, uint32_t* high) {
    uint64_t bits;
    memcpy(&bits, &value, sizeof(bits));
    *low = (uint32_t)bits;
    *high = (uint32_t)(bits >> 32);
}

static inline float swd_float_from_word(uint32_t bits) {
    float value;
    memcpy(&value, &bits, sizeof(value));
    return value;
}

static inline uint32_t swd_float_to_word(float value) {
    uint32_t bits;
    memcpy(&bits, &value, sizeof(bits));
    return bits;
}
