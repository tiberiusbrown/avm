#include <stdint.h>

enum { BITMAP_WIDTH = 64, BITMAP_HEIGHT = 32, ROW_BYTES = BITMAP_WIDTH / 8 };

static uint8_t bitmaps[2][BITMAP_HEIGHT * ROW_BYTES];
static volatile uint16_t packed_row_window_checksum;

// Bits outside the bitmap are set. Interior windows can skip edge clipping.
__attribute__((noinline)) static uint16_t row_window(const uint8_t *bitmap,
    uint8_t row, int16_t left, uint8_t width)
{
    uint16_t mask = width == 13 ? 0x1fff : 0x7fff;
    if (row >= BITMAP_HEIGHT || left <= -(int16_t)width || left >= BITMAP_WIDTH)
        return mask;

    if (left >= 0 && left + width <= BITMAP_WIDTH) {
        const uint8_t *source = bitmap + (uint16_t)row * ROW_BYTES + (left >> 3);
        uint8_t shift = left & 7;
        uint16_t bits = source[0];
        if (shift + width > 8)
            bits |= (uint16_t)source[1] << 8;
        bits >>= shift;
        if (shift + width > 16)
            bits |= (uint16_t)source[2] << (16 - shift);
        return bits & mask;
    }

    uint8_t first = left < 0 ? (uint8_t)-left : 0;
    uint8_t end = left + width > BITMAP_WIDTH ? (uint8_t)(BITMAP_WIDTH - left) : width;
    uint8_t x = (uint8_t)(left + first);
    uint8_t shift = x & 7;
    uint8_t count = end - first;
    const uint8_t *source = bitmap + (uint16_t)row * ROW_BYTES + (x >> 3);
    uint16_t bits = source[0];
    if (shift + count > 8)
        bits |= (uint16_t)source[1] << 8;
    bits >>= shift;
    if (shift + count > 16)
        bits |= (uint16_t)source[2] << (16 - shift);
    uint16_t run = (uint16_t)((1u << count) - 1);
    uint16_t valid = (uint16_t)(run << first);
    return (uint16_t)((mask & ~valid) | ((bits & run) << first));
}

static const struct {
    uint8_t row;
    int8_t left;
} windows[] = {
    { 0,  0}, { 7, 17}, {14, 34}, {21,  3}, {28, 20}, { 3, 37},
    {10,  6}, {17, 23}, {24, 40}, {31,  9}, { 6, 26}, {13, 43},
    {20, 12}, {27, 29}, { 2, 46}, { 9, 15}, {16, 32}, {23, 49},
    {30, 18}, { 5, 35}, {12,  4}, {19, 21}, {26, 38}, { 1,  7},
    { 8, -4}, {28, 51}, {15, 59}, {31, 63}, { 2,-15}, { 4, 64},
    {32,  9}, {23,-13},
};

int avm_test_main(void)
{
    for (uint16_t i = 0; i < sizeof(bitmaps[0]); ++i) {
        bitmaps[0][i] = (uint8_t)((i * 37u) ^ (i >> 3));
        bitmaps[1][i] = (uint8_t)((i * 53u) ^ (i >> 2) ^ 0xa5u);
    }

    __avm_debug_break();

    uint16_t checksum = 0;
    for (uint8_t i = 0; i < sizeof(windows) / sizeof(windows[0]); ++i) {
        checksum += row_window(bitmaps[0], windows[i].row, windows[i].left, 13);
        checksum += row_window(bitmaps[1], windows[i].row, windows[i].left, 15);
    }
    packed_row_window_checksum = checksum;

    __avm_debug_break();
    return 0;
}
