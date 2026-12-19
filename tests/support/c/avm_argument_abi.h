#ifndef AVM_TESTS_ARGUMENT_ABI_H
#define AVM_TESTS_ARGUMENT_ABI_H

// Keep the matrix independent of the arithmetic oracle. Every check crosses
// a translation unit boundary, with a separate frame for each argument size.
#define REGISTER_WIDTHS(M) \
    M(1) M(2) M(3) M(4) M(5) M(6) M(7) M(8) \
    M(9) M(10) M(11) M(12) M(13) M(14) M(15) M(16)

#define STACK_WIDTHS(M) \
    REGISTER_WIDTHS(M) \
    M(17) M(18) M(19) M(20) M(21) M(22) M(23) M(24) \
    M(25) M(26) M(27) M(28) M(29) M(30) M(31) M(32) \
    M(33) M(34) M(35) M(36) M(37) M(38) M(39) M(40) \
    M(41) M(42) M(43) M(44) M(45) M(46) M(47) M(48) \
    M(49) M(50) M(51) M(52) M(53) M(54) M(55) M(56) \
    M(57) M(58) M(59) M(60) M(61) M(62) M(63) M(64)

#define SIGNED_WIDTHS(M) M(9) M(10) M(11) M(12) M(13) M(14) M(15)

#define DECLARE_UNSIGNED(N) unsigned read_unsigned_##N(unsigned _BitInt(N));
#define DECLARE_SIGNED(N) int read_signed_##N(_BitInt(N));
#define DECLARE_STACK(N) \
    int stack_##N(unsigned long long, unsigned _BitInt(N), \
                  unsigned char, unsigned char, unsigned char);

REGISTER_WIDTHS(DECLARE_UNSIGNED)
SIGNED_WIDTHS(DECLARE_SIGNED)
STACK_WIDTHS(DECLARE_STACK)

int check_stack_wide(unsigned long long, unsigned _BitInt(33), unsigned char,
                     _BitInt(41), unsigned char, unsigned _BitInt(49), unsigned char);
int check_last17(unsigned long long, unsigned _BitInt(17));
unsigned long masked_program_address(unsigned long);
void mask_target(void);

#endif
