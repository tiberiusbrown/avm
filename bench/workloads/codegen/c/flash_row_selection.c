#include <avm/pgmspace.h>
#include <stdint.h>

enum { ROW_COUNT = 13, MAX_RADIUS = 6 };

// Each entry is a 13-bit row of a circular light mask.
static const uint16_t AVM_PROGMEM light_masks[MAX_RADIUS + 1][ROW_COUNT] = {
    {0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0040,
     0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000},
    {0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x00e0, 0x00e0,
     0x00e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000},
    {0x0000, 0x0000, 0x0000, 0x0000, 0x00e0, 0x01f0, 0x01f0,
     0x01f0, 0x00e0, 0x0000, 0x0000, 0x0000, 0x0000},
    {0x0000, 0x0000, 0x0000, 0x00e0, 0x01f0, 0x03f8, 0x03f8,
     0x03f8, 0x01f0, 0x00e0, 0x0000, 0x0000, 0x0000},
    {0x0000, 0x0000, 0x01f0, 0x03f8, 0x07fc, 0x07fc, 0x07fc,
     0x07fc, 0x07fc, 0x03f8, 0x01f0, 0x0000, 0x0000},
    {0x0000, 0x01f0, 0x03f8, 0x07fc, 0x0ffe, 0x0ffe, 0x0ffe,
     0x0ffe, 0x0ffe, 0x07fc, 0x03f8, 0x01f0, 0x0000},
    {0x01f0, 0x07fc, 0x0ffe, 0x0ffe, 0x1fff, 0x1fff, 0x1fff,
     0x1fff, 0x1fff, 0x0ffe, 0x0ffe, 0x07fc, 0x01f0},
};

static inline uint16_t light_mask(uint8_t radius, uint8_t row)
{
    switch (radius) {
    case 0: return light_masks[0][row];
    case 1: return light_masks[1][row];
    case 2: return light_masks[2][row];
    case 3: return light_masks[3][row];
    case 4: return light_masks[4][row];
    case 5: return light_masks[5][row];
    default: return light_masks[MAX_RADIUS][row];
    }
}

static __attribute__((noinline)) void mask_visible_rows(uint16_t sight[ROW_COUNT],
    uint8_t radius, uint8_t first_row, uint8_t end_row, uint16_t columns)
{
    for (uint8_t row = 0; row < ROW_COUNT; ++row) {
        if (row < first_row || row >= end_row) {
            sight[row] = 0;
            continue;
        }
        sight[row] &= columns & light_mask(radius, row);
    }
}

static volatile struct {
    uint8_t radius;
    uint8_t first_row;
    uint8_t end_row;
    uint16_t columns;
} views[] = {
    {0, 0, 13, 0x1fff}, {1, 3, 13, 0x1ffc}, {2, 0,  7, 0x0fff},
    {3, 2, 11, 0x1ff8}, {4, 0, 13, 0x1fff}, {5, 4, 13, 0x1ffc},
    {6, 0, 13, 0x1fff}, {7, 0, 10, 0x07ff}, {255, 10, 13, 0x1fff},
    {4, 7,  7, 0x1fff},
};

static volatile uint16_t flash_row_selection_result;

int avm_test_main(void)
{
    __avm_debug_break();

    uint16_t checksum = 0;
    for (uint8_t repeat = 0; repeat < 16; ++repeat) {
        for (uint8_t view = 0; view < sizeof views / sizeof views[0]; ++view) {
            uint16_t sight[ROW_COUNT];
            for (uint8_t row = 0; row < ROW_COUNT; ++row)
                sight[row] = 0x1fffu ^ (1u << row);

            mask_visible_rows(sight, views[view].radius, views[view].first_row,
                views[view].end_row, views[view].columns);

            uint16_t sum = 0;
            for (uint8_t row = 0; row < ROW_COUNT; ++row)
                sum += sight[row];
            checksum += sum;
        }
    }
    flash_row_selection_result = checksum;

    __avm_debug_break();
    return 0;
}
