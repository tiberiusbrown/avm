#include "benchmark.h"

namespace {
const uint8_t tiles[] PROGMEM = {
    8, 8,
    0x11, 0x00, 0x44, 0x00, 0x11, 0x00, 0x44, 0x00,
    0xff, 0xc1, 0x81, 0x91, 0x81, 0x89, 0x81, 0xff,
    0x80, 0xc0, 0x90, 0xa0, 0xd0, 0xa0, 0xc0, 0x80,
    0x84, 0x4a, 0x21, 0x10, 0x10, 0x21, 0x4a, 0x84,
};
const uint8_t actors[] PROGMEM = {
    8, 8,
    0x00, 0x3c, 0x18, 0x7e, 0x6a, 0xff, 0x7e, 0xff,
    0x5e, 0xff, 0x7e, 0xff, 0x18, 0x7e, 0x00, 0x3c,
    0x08, 0x1c, 0x18, 0x3e, 0x5a, 0xff, 0x7e, 0xff,
    0x6e, 0xff, 0x7e, 0xff, 0x18, 0x3e, 0x08, 0x1c,
};
const uint8_t effect[] PROGMEM = {8, 8, 0x00, 0x42, 0x24, 0x18, 0x18, 0x24, 0x42, 0x00};
const uint8_t image[] PROGMEM = {8, 8, 0x00, 0x18, 0x6a, 0x7e, 0x5e, 0x7e, 0x18, 0x00};
const uint8_t mask[] PROGMEM = {0x3c, 0x7e, 0xff, 0xff, 0xff, 0xff, 0x7e, 0x3c};
const uint8_t heart[] PROGMEM = {0x06, 0x0f, 0x1f, 0x3e, 0x3e, 0x1f, 0x0f, 0x06};
volatile uint8_t scroll = 3;
}

bool tile_background()
{
    arduboy.clear();
    benchmark_break();
    const uint8_t offset = scroll;
    for(uint8_t row = 0; row < 8; ++row) {
        for(uint8_t col = 0; col < 17; ++col)
            Sprites::drawOverwrite(col * 8 - offset, row * 8, tiles, (col + row) & 3);
    }
    benchmark_break();
    return !arduboy.getPixel(0, 0) && arduboy.getPixel(5, 0);
}

bool animated_actors()
{
    arduboy.fillScreen(WHITE);
    benchmark_break();
    for(uint8_t i = 0; i < 32; ++i) {
        const int16_t x = (i & 7) * 17 - 3;
        const int16_t y = (i / 8) * 16 + 3;
        Sprites::drawPlusMask(x, y, actors, i & 1);
    }
    benchmark_break();
    return !arduboy.getPixel(0, 3) && arduboy.getPixel(0, 4);
}

bool sprite_effects()
{
    arduboy.clear();
    benchmark_break();
    for(uint8_t i = 0; i < 16; ++i) {
        const int16_t x = (i & 7) * 16;
        const int16_t y = 3 + (i / 8) * 21;
        SpritesB::drawSelfMasked(x, y, effect, 0);
        SpritesB::drawErase(x + 2, y, effect, 0);
    }
    benchmark_break();
    return arduboy.getPixel(1, 4) && !arduboy.getPixel(0, 3);
}

// These two workloads intentionally time the compatibility fallbacks on AVM.
#ifdef __AVM__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wuser-defined-warnings"
#endif
bool separate_masks()
{
    arduboy.fillScreen(WHITE);
    benchmark_break();
    for(uint8_t i = 0; i < 16; ++i)
        Sprites::drawExternalMask((i & 7) * 16, 5 + (i / 8) * 17, image, mask, 0, 0);
    benchmark_break();
    return !arduboy.getPixel(3, 5) && arduboy.getPixel(3, 6);
}

bool raw_bitmaps()
{
    arduboy.clear();
    benchmark_break();
    for(uint8_t i = 0; i < 20; ++i)
        arduboy.drawBitmap((i % 10) * 11 - 3, 2 + (i / 10) * 13, heart, 8, 8);
    benchmark_break();
    return arduboy.getPixel(0, 7) && !arduboy.getPixel(6, 7);
}
#ifdef __AVM__
#pragma clang diagnostic pop
#endif
