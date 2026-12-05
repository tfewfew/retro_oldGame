/*
 * Execution state for the statically recompiled Tianzhihen code.
 * The instruction and stack cursors are native addresses. Values saved by
 * the original game, including links in its frames, occupy 32-bit words.
 */
#ifndef RC_RUNTIME_H
#define RC_RUNTIME_H

#include <stdint.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct rc_state {
  uint8_t *memory;
  uint8_t *stack;
  uintptr_t pc;
  uint32_t r[13];
  uint32_t link;
  uint32_t cpsr;
  uint32_t ext[64]; /* s0..s63 as words (d0..d31) */
  uint32_t fpscr;
} rc_state;

#define RC_CPSR_T (1u << 5)
#define RC_CPSR_NZCV 0xF0000000u

typedef void (*rc_fn)(rc_state *s);

/* One recompiled function. addr is the ELF virtual address (bit 0 set for
 * Thumb); it runs at *module->base + addr. */
typedef struct rc_func {
  uint32_t addr;
  rc_fn fn;
  const char *name;
} rc_func;

/* The functions recompiled from one library, sorted by addr. */
typedef struct rc_module {
  const char *soname;
  uint32_t *base; /* guest address the library is loaded at; set by the loader */
  const rc_func *funcs;
  uint32_t count;
} rc_module;

/* Address region shared with the native game object implementations. */
extern uint8_t *g_mem;

/* A function was entered at an address that is not one of its entries. */
void rc_bad_entry(rc_state *s);

static inline uintptr_t rc_instruction_address(const rc_state *s, uint32_t offset) {
  return (uintptr_t)s->memory + offset;
}

/* Bit 0 of the instruction address distinguishes the two entry modes. */
static inline void rc_set_pc(rc_state *s, uintptr_t pc) {
  s->pc = pc;
  s->cpsr = (pc & 1) ? (s->cpsr | RC_CPSR_T) : (s->cpsr & ~RC_CPSR_T);
}

static inline uint32_t rc_entry_offset(const rc_state *s, uint32_t module) {
  return (uint32_t)((s->pc & ~(uintptr_t)1) - rc_instruction_address(s, module));
}

static inline void rc_jump_offset(rc_state *s, uint32_t offset) {
  rc_set_pc(s, rc_instruction_address(s, offset));
}

static inline void rc_return(rc_state *s) {
  rc_jump_offset(s, s->link);
}

static inline uint32_t rc_memory_offset(const rc_state *s, const uint8_t *address) {
  return (uint32_t)((uintptr_t)address - (uintptr_t)s->memory);
}

/* ---- Native memory access -------------------------------------------------- */

static inline uint32_t rc_ld8(const uint8_t *a) { return *a; }
static inline uint32_t rc_ld16(const uint8_t *a) {
  uint16_t v;
  memcpy(&v, a, sizeof(v));
  return v;
}
static inline uint32_t rc_ld32(const uint8_t *a) {
  uint32_t v;
  memcpy(&v, a, sizeof(v));
  return v;
}
static inline void rc_st8(uint8_t *a, uint32_t v) { *a = (uint8_t)v; }
static inline void rc_st16(uint8_t *a, uint32_t v) {
  uint16_t h = (uint16_t)v;
  memcpy(a, &h, sizeof(h));
}
static inline void rc_st32(uint8_t *a, uint32_t v) { memcpy(a, &v, sizeof(v)); }

/* ---- ALU helpers ----------------------------------------------------------- */

/* AddWithCarry() from the ARM ARM: a + b + cin with carry and overflow out. */
static inline uint32_t rc_addc(uint32_t a, uint32_t b, uint32_t cin, uint32_t *c, uint32_t *v) {
  uint64_t u = (uint64_t)a + b + cin;
  uint32_t r = (uint32_t)u;
  *c = (uint32_t)(u >> 32);
  *v = ((a ^ r) & (b ^ r)) >> 31;
  return r;
}

static inline uint32_t rc_ror(uint32_t v, uint32_t n) {
  n &= 31;
  return n ? (v >> n) | (v << (32 - n)) : v;
}

static inline uint32_t rc_rbit(uint32_t v) {
  v = ((v >> 1) & 0x55555555u) | ((v & 0x55555555u) << 1);
  v = ((v >> 2) & 0x33333333u) | ((v & 0x33333333u) << 2);
  v = ((v >> 4) & 0x0F0F0F0Fu) | ((v & 0x0F0F0F0Fu) << 4);
  return __builtin_bswap32(v);
}

/* Shift_C() for a register-specified amount (bottom byte of Rs): type 0 LSL,
 * 1 LSR, 2 ASR, 3 ROR. */
static inline uint32_t rc_shift_reg(uint32_t v, uint32_t type, uint32_t n, uint32_t cin,
                                    uint32_t *cout) {
  n &= 0xff;
  if (n == 0) {
    *cout = cin;
    return v;
  }
  switch (type) {
  case 0:
    if (n < 32) {
      *cout = (v >> (32 - n)) & 1;
      return v << n;
    }
    *cout = n == 32 ? (v & 1) : 0;
    return 0;
  case 1:
    if (n < 32) {
      *cout = (v >> (n - 1)) & 1;
      return v >> n;
    }
    *cout = n == 32 ? (v >> 31) : 0;
    return 0;
  case 2:
    if (n < 32) {
      *cout = (v >> (n - 1)) & 1;
      return (uint32_t)((int32_t)v >> n);
    }
    *cout = v >> 31;
    return (uint32_t)((int32_t)v >> 31);
  default:
    n &= 31;
    if (n == 0) {
      *cout = v >> 31;
      return v;
    }
    *cout = (v >> (n - 1)) & 1;
    return rc_ror(v, n);
  }
}

#ifdef __cplusplus
}
#endif

#endif
