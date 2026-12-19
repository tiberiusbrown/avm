#include <avm/pgmspace.h>
#include <stdint.h>

typedef uint16_t (*dispatch_handler)(uint16_t);

_Static_assert(sizeof(dispatch_handler) == 3, "24-bit function pointers");

static uint16_t advance_state(uint16_t state)
{
    return (uint16_t)(state + 0x1234u);
}

static uint16_t toggle_state(uint16_t state)
{
    return (uint16_t)(state ^ 0x5a3cu);
}

static uint16_t rotate_state(uint16_t state)
{
    return (uint16_t)((state << 1) | (state >> 15));
}

static dispatch_handler const AVM_PROGMEM handlers[] = {
    [1] = advance_state,
    [8] = toggle_state,
    [94] = rotate_state,
    [127] = toggle_state,
    [228] = advance_state,
    [256] = rotate_state,
    [263] = toggle_state,
    [271] = advance_state,
};

static volatile uint16_t window_indices[] = {
    1, 94, 5, 256, 259, 127, 8, 228, 95, 255, 271, 263, 31, 0,
};
static volatile uint16_t packed_dispatch_result;

int avm_test_main(void)
{
    __avm_debug_break();

    uint16_t checksum = 0x37a9u;
    for (uint8_t repeat = 0; repeat < 16; ++repeat) {
        for (uint8_t i = 0; i < sizeof window_indices / sizeof window_indices[0]; ++i) {
            dispatch_handler handler = handlers[window_indices[i]];
            if (handler)
                checksum = handler(checksum);
        }
    }
    packed_dispatch_result = checksum;

    __avm_debug_break();
    return 0;
}
