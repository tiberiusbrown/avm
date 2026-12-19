#include <stdint.h>

#include "test_hex_output.h"

static __attribute__((noinline)) int16_t shifted_clamp(int32_t input)
{
    int32_t value = input >> 8;
    if (value > INT16_MAX)
        return INT16_MAX;
    if (value < INT16_MIN)
        return INT16_MIN;
    return (int16_t)value;
}

static const struct {
    int32_t input;
    int16_t expected;
} cases[] = {
    {INT32_MIN, INT16_MIN},
    {-INT32_C(0x800001), INT16_MIN},
    {-INT32_C(0x800000), INT16_MIN},
    {-INT32_C(0x7fffff), INT16_MIN},
    {-INT32_C(0x7fff00), INT16_MIN + 1},
    {-257, -2},
    {-256, -1},
    {-1, -1},
    {0, 0},
    {255, 0},
    {256, 1},
    {INT32_C(0x7ffeff), INT16_MAX - 1},
    {INT32_C(0x7fffff), INT16_MAX},
    {INT32_C(0x800000), INT16_MAX},
    {INT32_C(0x800001), INT16_MAX},
    {INT32_MAX, INT16_MAX},
};

int avm_test_main(void)
{
    for (uint16_t i = 0; i < sizeof(cases) / sizeof(cases[0]); ++i) {
        if (shifted_clamp(cases[i].input) != cases[i].expected) {
            test_line16("FAIL", i);
            return 1;
        }
    }
    return 0;
}
