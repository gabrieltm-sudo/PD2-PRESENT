#ifndef REF_H
#define REF_H

#include <stdint.h>

typedef struct {
    uint16_t high;
    uint64_t low;
} present80_key_t;

uint64_t present_encrypt(uint64_t state, present80_key_t key);

#endif
