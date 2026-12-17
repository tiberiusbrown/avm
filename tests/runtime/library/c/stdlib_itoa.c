#include <limits.h>
#include <stdlib.h>
#include <string.h>

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

static char *(*volatile itoa_call)(int, char *, int) = itoa;
static char *(*volatile ltoa_call)(long, char *, int) = ltoa;

/* 32 binary digits, the terminator, and a guard byte. */
static char buffer[34];

static int int_is(int value, int radix, const char *expected)
{
    memset(buffer, '#', sizeof(buffer));
    return itoa_call(value, buffer, radix) == buffer &&
        strcmp(buffer, expected) == 0 && buffer[strlen(expected) + 1] == '#';
}

static int long_is(long value, int radix, const char *expected)
{
    memset(buffer, '#', sizeof(buffer));
    return ltoa_call(value, buffer, radix) == buffer &&
        strcmp(buffer, expected) == 0 && buffer[strlen(expected) + 1] == '#';
}

/* strtol is an independent inverse for every radix. */
static int round_trips(long value)
{
    for(int radix = 2; radix <= 36; ++radix) {
        ltoa_call(value, buffer, radix);
        if(radix == 10) {
            if(strtol(buffer, 0, radix) != value) return 0;
        } else if(strtoul(buffer, 0, radix) != (unsigned long)value)
            return 0;
        itoa_call((int)value, buffer, radix);
        if(radix == 10) {
            if(strtol(buffer, 0, radix) != (int)value) return 0;
        } else if(strtoul(buffer, 0, radix) != (unsigned int)value)
            return 0;
    }
    return 1;
}

int avm_test_main(void)
{
    CHECK(int_is(0, 10, "0"));
    CHECK(int_is(7, 10, "7"));
    CHECK(int_is(-1, 10, "-1"));
    CHECK(int_is(INT_MAX, 10, "32767"));
    CHECK(int_is(INT_MIN, 10, "-32768"));
    CHECK(int_is(-1, 16, "ffff"));
    CHECK(int_is(INT_MIN, 8, "100000"));
    CHECK(int_is(-1, 2, "1111111111111111"));
    CHECK(int_is(35, 36, "z"));

    CHECK(long_is(0, 10, "0"));
    CHECK(long_is(LONG_MAX, 10, "2147483647"));
    CHECK(long_is(LONG_MIN, 10, "-2147483648"));
    CHECK(long_is(65536L, 10, "65536"));
    CHECK(long_is(-1, 16, "ffffffff"));
    CHECK(long_is(LONG_MIN, 2, "10000000000000000000000000000000"));
    CHECK(long_is(-1, 36, "1z141z3"));

    CHECK(int_is(123, 1, ""));
    CHECK(int_is(123, 37, ""));
    CHECK(long_is(123, 0, ""));
    CHECK(long_is(123, -10, ""));

    CHECK(round_trips(0));
    CHECK(round_trips(1));
    CHECK(round_trips(-12345L));
    CHECK(round_trips(123456789L));
    CHECK(round_trips(LONG_MIN));
    return 0;
}
