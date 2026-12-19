#include <stdint.h>

#include "test_hex_output.h"

#define NOINLINE __attribute__((noinline))

static volatile uint16_t input;

static NOINLINE uint16_t check_bytes(const uint8_t *bytes, uint16_t seed,
                                    uint8_t step)
{
    uint16_t failures = 0;
    uint8_t expected = (uint8_t)seed;
    for(uint8_t i = 0; i < 23; ++i) {
        failures += bytes[i] != expected;
        expected = (uint8_t)(expected + step);
    }
    return failures;
}

static NOINLINE uint16_t bytes_forward(uint16_t seed)
{
    uint8_t bytes[23];
    for(uint8_t i = 0; i < 23; ++i)
        bytes[i] = (uint8_t)(seed + (uint16_t)i * 13u);
    return check_bytes(bytes, seed, 13);
}

static NOINLINE uint16_t bytes_reverse(uint16_t seed)
{
    uint8_t bytes[23];
    for(uint8_t i = 0; i < 23; ++i)
        bytes[i] = (uint8_t)(seed - (uint16_t)i * 29u);
    return check_bytes(bytes, seed, (uint8_t)-29);
}

static NOINLINE uint16_t check_words(const uint16_t *words, uint16_t seed)
{
    uint16_t failures = 0;
    uint16_t expected = (uint16_t)(seed + 32760u);
    for(uint8_t i = 0; i < 9; ++i) {
        failures += words[i] != expected;
        expected = (uint16_t)(expected + 7u);
    }
    return failures;
}

static NOINLINE uint16_t words_forward(uint16_t seed)
{
    uint16_t words[9];
    for(uint8_t i = 0; i < 9; ++i)
        words[i] = (uint16_t)(seed + 32760u + (uint16_t)i * 7u);
    return check_words(words, seed);
}

static NOINLINE uint16_t check_shared(const uint8_t *bytes, uint16_t seed)
{
    return bytes[0] != (uint8_t)(seed + 117u) ||
           bytes[1] != (uint8_t)(seed - 126u) ||
           bytes[2] != (uint8_t)(seed + 143u);
}

static NOINLINE uint16_t shared_value(uint16_t seed, uint16_t *full)
{
    uint8_t bytes[3];
    bytes[0] = (uint8_t)(seed + 117u);
    uint16_t value = (uint16_t)(seed - 126u);
    bytes[1] = (uint8_t)value;
    bytes[2] = (uint8_t)(seed + 143u);
    *full = value;
    return check_shared(bytes, seed);
}

enum { stream_length = 64, buffer_length = 2 * stream_length + 3 };

static NOINLINE uint16_t update_streams(uint8_t *left, uint8_t *right)
{
    uint16_t checksum = 0;
    for(uint8_t i = 0; i < stream_length; ++i) {
        uint8_t a = left[i];
        uint8_t b = right[i];
        left[i] = (uint8_t)(a + b);
        right[i] = (uint8_t)(b ^ left[i]);
        checksum = (uint16_t)(checksum + left[i] + right[i]);
    }
    return checksum;
}

static NOINLINE uint16_t check_aliasing(uint8_t left, uint8_t right)
{
    static uint8_t bytes[buffer_length];
    static volatile uint8_t expected[buffer_length];
    for(uint16_t i = 0; i < buffer_length; ++i) {
        uint8_t initial = (uint8_t)(i * 19u + 3u);
        bytes[i] = initial;
        expected[i] = initial;
    }

    // Use ordered volatile accesses for the oracle. For equal indices the
    // second store replaces the byte that contributes twice to the checksum.
    uint16_t checksum = 0;
    for(uint16_t l = left, r = right; l < left + stream_length; ++l, ++r) {
        uint8_t a = expected[l];
        uint8_t b = expected[r];
        uint8_t sum = (uint8_t)(a + b);
        uint8_t mixed = (uint8_t)(b ^ sum);
        expected[l] = sum;
        expected[r] = mixed;
        checksum = (uint16_t)(checksum + mixed + (l == r ? mixed : sum));
    }

    uint16_t failures = update_streams(bytes + left, bytes + right) != checksum;
    for(uint16_t i = 0; i < buffer_length; ++i)
        failures += bytes[i] != expected[i];
    return failures;
}

int avm_test_main(void)
{
    static const uint16_t seeds[] = {
        0, 1, 127, 128, 255, 256, 0x2345, 0x7fff, 0x8000, 0xff80, 0xffff
    };
    uint16_t failures = 0;
    for(uint8_t i = 0; i < sizeof(seeds) / sizeof(seeds[0]); ++i) {
        input = seeds[i];
        uint16_t seed = input;
        failures += bytes_forward(seed);
        failures += bytes_reverse(seed);
        failures += words_forward(seed);
        uint16_t full;
        failures += shared_value(seed, &full);
        failures += full != (uint16_t)(seed - 126u);
    }
    failures += check_aliasing(1, 1);
    failures += check_aliasing(1, 2);
    failures += check_aliasing(2, 1);
    failures += check_aliasing(1, stream_length + 2);
    test_line16("failures", failures);
    return failures != 0;
}
