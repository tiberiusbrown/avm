#include "../../support/c/stack_alignment.h"

static int check(unsigned char *p, uintptr_t alignment)
{
    uintptr_t address = observed_address(p);
    return (address != (uintptr_t)p || (address & (alignment - 1)) != 0 ||
            *p != 42);
}

static int check_dynamic(unsigned count)
{
    _Alignas(8) unsigned char bytes[count];
    bytes[count - 1] = 19;
    return check(bytes, 8) || bytes[count - 1] != 19;
}

int avm_test_main(void)
{
    _Alignas(16) unsigned char buffer[16];
    _Alignas(2) unsigned char a, b;
    volatile unsigned count = 7;
    struct aligned_record record = { 5 };
    buffer[15] = 23;
    return check_record(record) || record.value != 5 ||
           check(buffer, 16) || check(&a, 2) || check(&b, 2) ||
           check_dynamic(count) || a != 42 || b != 42 || buffer[15] != 23;
}
