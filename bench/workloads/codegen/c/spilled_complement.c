#include <stdint.h>

enum { WORDS = 96 };

static uint16_t previous[WORDS];
static uint16_t clear_masks[WORDS];
static uint16_t set_masks[WORDS];
static uint16_t changes[WORDS];
static volatile uint16_t spilled_complement_result;

// The four cursors and loop count keep the complement mask under register
// pressure. Private spill cleanup can replace its reload and XOR with NOT16.
__attribute__((noinline))
void patch_changes(uint16_t *restrict output, const uint16_t *old_bits,
                   const uint16_t *clear_bits, const uint16_t *set_bits,
                   uint8_t count)
{
    for (uint8_t i = 0; i < count; ++i) {
        uint16_t old = old_bits[i];
        uint16_t updated = (old & (uint16_t)~clear_bits[i]) | set_bits[i];
        output[i] = updated ^ old;
    }
}

int avm_test_main(void)
{
    for (uint8_t i = 0; i < WORDS; ++i) {
        previous[i] = i * 733u + 0x9255u;
        clear_masks[i] = i * 137u ^ 0xa53cu;
        set_masks[i] = i * 103u ^ 0x3189u;
    }

    __avm_debug_break();

    patch_changes(changes, previous, clear_masks, set_masks, WORDS);
    uint16_t checksum = 0;
    for (uint8_t i = 0; i < WORDS; ++i)
        checksum += changes[i];
    spilled_complement_result = checksum;

    __avm_debug_break();
    return 0;
}
