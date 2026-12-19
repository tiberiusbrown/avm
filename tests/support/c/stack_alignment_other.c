#include "stack_alignment.h"

uintptr_t observed_address(unsigned char *p)
{
    *p = 42;
    return (uintptr_t)p;
}

int check_record(struct aligned_record record)
{
    return record.value != 5 || (observed_address(&record.value) & 7) != 0;
}
