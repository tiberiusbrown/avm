#include <stdint.h>

static volatile uint16_t words[12];
static volatile uint16_t fallthrough_value;
static volatile uint16_t alternate_value;
static volatile uint16_t alternate_factor;
static volatile uint16_t partial_results[12];
static volatile uint16_t join_result;

__attribute__((noinline)) static uint16_t update(uint16_t seed)
{
    // Keep the sampled words live across the branch so the selected value spills.
    uint16_t word0 = words[0];
    uint16_t word1 = words[1];
    uint16_t word2 = words[2];
    uint16_t word3 = words[3];
    uint16_t word4 = words[4];
    uint16_t word5 = words[5];
    uint16_t word6 = words[6];
    uint16_t word11 = words[11];
    uint16_t word8 = words[8];
    uint16_t word9 = words[9];
    uint16_t word10 = words[10];
    uint16_t word7 = words[7];
    uint16_t value;
    if (seed & 16u) {
        join_result = seed;
        value = fallthrough_value;
    } else {
        value = alternate_value;
        join_result = (uint16_t)((unsigned)alternate_factor * word1);
    }

    seed ^= word0;
    seed ^= word2;
    seed = (uint16_t)((unsigned)seed * word4);
    partial_results[5] = (uint16_t)(seed + word5);
    seed ^= word10;
    partial_results[11] = (uint16_t)(seed + word11);
    partial_results[1] = (uint16_t)(value + word1);
    seed = (uint16_t)(seed + word9);
    seed = (uint16_t)(seed + value);
    partial_results[7] = (uint16_t)(seed + word7);
    seed = (uint16_t)((unsigned)seed * word3);
    seed ^= word8;
    seed ^= word6;
    return seed;
}

int avm_test_main(void)
{
    for (uint16_t i = 0; i < 12; ++i)
        words[i] = (uint16_t)(1u + i * 541u);
    fallthrough_value = 148;
    alternate_value = 27;
    alternate_factor = 332;

    __avm_debug_break();

    uint16_t seed = 1;
    for (uint16_t i = 0; i < 128; ++i)
        seed = update((uint16_t)(seed + i));
    join_result = seed;

    __avm_debug_break();
    return seed == 2422u ? 0 : 1;
}
