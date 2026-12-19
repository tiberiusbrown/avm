#include "avm_argument_abi.h"

#define DEFINE_UNSIGNED(N) \
    unsigned read_unsigned_##N(unsigned _BitInt(N) value) { return value; }
#define DEFINE_SIGNED(N) \
    int read_signed_##N(_BitInt(N) value) { return value; }
#define DEFINE_STACK(N) \
    int stack_##N(unsigned long long, unsigned _BitInt(N) value, \
                  unsigned char a, unsigned char b, unsigned char c) \
    { \
        return value == (1ULL << ((N) - 1)) && a == 7 && b == 8 && c == 9; \
    }

REGISTER_WIDTHS(DEFINE_UNSIGNED)
SIGNED_WIDTHS(DEFINE_SIGNED)
STACK_WIDTHS(DEFINE_STACK)

int check_stack_wide(unsigned long long, unsigned _BitInt(33) a,
                     unsigned char sentinel_a, _BitInt(41) b,
                     unsigned char sentinel_b, unsigned _BitInt(49) c,
                     unsigned char sentinel_c)
{
    return a == 0x1abcdee12ULL && sentinel_a == 0x5a &&
           b == -0xe112345678LL && sentinel_b == 0xa5 &&
           c == 0x1a1b212345678ULL && sentinel_c == 0x69;
}

int check_last17(unsigned long long, unsigned _BitInt(17) value)
{
    return value == 0x12345;
}

unsigned long masked_program_address(unsigned long offset)
{
    return ((unsigned long)mask_target + offset) & 0xffffffUL;
}
