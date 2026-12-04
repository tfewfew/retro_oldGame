#pragma once

#include <pthread.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif

extern pthread_mutex_t swd_allocator_chunks_mutex;
extern pthread_mutex_t swd_allocator_pools_mutex;
extern pthread_mutex_t swd_malloc_handler_mutex;

uint32_t swd_image_load(uint32_t address, int freesrc);

uint32_t swd_heap_allocate(size_t size);
uint32_t swd_heap_zero_allocate(size_t count, size_t size);
uint32_t swd_heap_resize(uint32_t address, size_t size);
void swd_heap_release(uint32_t address);
void swd_throw_bad_alloc(void) __attribute__((noreturn));

uint32_t swd_memory_move(uint32_t destination, uint32_t source, size_t size);
uint32_t swd_memory_fill(uint32_t destination, int value, size_t size);
int swd_memory_compare(uint32_t left, uint32_t right, size_t size);
uint32_t swd_memory_find(uint32_t address, int value, size_t size);

size_t swd_text_length(uint32_t address);
int swd_text_compare(uint32_t left, uint32_t right);
int swd_text_compare_count(uint32_t left, uint32_t right, size_t count);
int swd_text_compare_case(uint32_t left, uint32_t right, size_t count);
uint32_t swd_text_find(uint32_t address, int value);
uint32_t swd_text_find_last(uint32_t address, int value);
uint32_t swd_text_find_string(uint32_t address, uint32_t needle);
uint32_t swd_text_copy(uint32_t destination, uint32_t source);
uint32_t swd_text_copy_count(uint32_t destination, uint32_t source, size_t count);
size_t swd_text_copy_bounded(uint32_t destination, uint32_t source, size_t capacity);
uint32_t swd_text_append(uint32_t destination, uint32_t source);
uint32_t swd_text_duplicate(uint32_t address);
uint32_t swd_text_atoi(uint32_t address);
uint32_t swd_text_atol(uint32_t address);
uint32_t swd_text_strtol(uint32_t address, int base);
double swd_text_strtod(uint32_t address);

double swd_math_frexp(double value, uint32_t exponent_address);
double swd_math_modf(double value, uint32_t integer_address);
uint32_t swd_time_now(uint32_t address);
const char* swd_format_string(uint32_t address);
void swd_log_popup(uint32_t format_address, uint32_t arguments);
int swd_format_into(uint32_t address, size_t capacity, const char* format, ...)
    __attribute__((format(printf, 3, 4)));
int swd_format_output(uint32_t address, const char* format, ...)
    __attribute__((format(printf, 2, 3)));
void __stack_chk_fail(void) __attribute__((noreturn));
void swd_unsigned_divmod(uint32_t* dividend, uint32_t* divisor);
void swd_signed_divmod(uint32_t* dividend, uint32_t* divisor);

#ifdef __cplusplus
}
#endif

typedef struct SwdThreadPool {
    uint32_t bins[16];
    struct SwdThreadPool* next;
    pthread_mutex_t mutex;
} SwdThreadPool;

static inline pthread_mutex_t* swd_thread_pool_mutex(uint8_t* pool) {
    return &((SwdThreadPool*)pool)->mutex;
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
