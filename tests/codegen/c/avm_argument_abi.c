#include "../../support/c/avm_argument_abi.h"

#define CHECK(expression) do { if (!(expression)) return __LINE__; } while (0)

#define CHECK_UNSIGNED(N) \
    CHECK(read_unsigned_##N(1U << ((N) - 1)) == (1U << ((N) - 1)));

#define CHECK_SIGNED(N) do { \
    const int sign_bit = 1 << ((N) - 1); \
    CHECK(read_signed_##N(sign_bit - 1) == sign_bit - 1); \
    CHECK(read_signed_##N(-sign_bit) == -sign_bit); \
} while (0);

// The first argument fills r4-r7. The three trailing bytes detect stores
// of a full register past the end of the packed slot, even for i33.
#define CHECK_STACK(N) \
    CHECK(stack_##N(0, 1ULL << ((N) - 1), 7, 8, 9));

void mask_target(void) {}

// Keep this call in its own frame so writing past the last argument can
// overwrite the saved return address.
static __attribute__((noinline)) int check_trailing_argument(void)
{
    return check_last17(0, 0x12345);
}

int avm_test_main(void)
{
    REGISTER_WIDTHS(CHECK_UNSIGNED)
    SIGNED_WIDTHS(CHECK_SIGNED)
    STACK_WIDTHS(CHECK_STACK)
    CHECK(read_unsigned_9(0x1ab) == 0x1ab);
    CHECK(check_stack_wide(0, 0x1abcdee12ULL, 0x5a, -0xe112345678LL, 0xa5,
                           0x1a1b212345678ULL, 0x69));
    CHECK(masked_program_address(0x01000000UL) == (unsigned long)mask_target);
    CHECK(check_trailing_argument());
    return 0;
}
