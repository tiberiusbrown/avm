#ifndef AVM_TESTS_STACK_ALIGNMENT_H
#define AVM_TESTS_STACK_ALIGNMENT_H

#include <stdint.h>

struct aligned_record {
    _Alignas(8) unsigned char value;
};

uintptr_t observed_address(unsigned char *p);
int check_record(struct aligned_record record);

#endif
