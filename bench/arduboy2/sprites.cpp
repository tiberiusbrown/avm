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
#ifdef AVM_BENCH_RUNTIME
constexpr auto tile_map = [] {
    struct Map { uint8_t entries[8 * 17]; } map{};
    for(uint8_t row = 0; row < 8; ++row)
        for(uint8_t col = 0; col < 17; ++col)
            map.entries[row * 17 + col] = (col + row) & 3;
    return map;
}();
#else
const uint8_t image[] PROGMEM = {8, 8, 0x00, 0x18, 0x6a, 0x7e, 0x5e, 0x7e, 0x18, 0x00};
const uint8_t mask[] PROGMEM = {0x3c, 0x7e, 0xff, 0xff, 0xff, 0xff, 0x7e, 0x3c};
#endif
const uint8_t heart[] PROGMEM = {
#ifdef AVM_BENCH_RUNTIME
    8, 8,
#endif
    0x06, 0x0f, 0x1f, 0x3e, 0x3e, 0x1f, 0x0f, 0x06,
};
volatile uint8_t scroll = 3;
}

bool tile_background()
{
    benchmark_clear();
    benchmark_break();
    const uint8_t offset = scroll;
#ifdef AVM_BENCH_RUNTIME
    avm_set_sprite(tiles);
    avm_draw_tilemap_u8_overwrite(-int16_t(offset), 0, tile_map.entries, 17, 8, 17);
#else
    for(uint8_t row = 0; row < 8; ++row) {
        for(uint8_t col = 0; col < 17; ++col)
            Sprites::drawOverwrite(col * 8 - offset, row * 8, tiles, (col + row) & 3);
    }
#endif
    benchmark_break();
    return !benchmark_pixel(0, 0) && benchmark_pixel(5, 0);
}

bool animated_actors()
{
    benchmark_fill();
    benchmark_break();
#ifdef AVM_BENCH_RUNTIME
    avm_set_sprite(actors);
#endif
    for(uint8_t i = 0; i < 32; ++i) {
        const int16_t x = (i & 7) * 17 - 3;
        const int16_t y = (i / 8) * 16 + 3;
#ifdef AVM_BENCH_RUNTIME
        avm_draw_plus_mask(x, y, i & 1);
#else
        Sprites::drawPlusMask(x, y, actors, i & 1);
#endif
    }
    benchmark_break();
    return !benchmark_pixel(0, 3) && benchmark_pixel(0, 4);
}

bool sprite_effects()
{
    benchmark_clear();
    benchmark_break();
#ifdef AVM_BENCH_RUNTIME
    avm_set_sprite(effect);
#endif
    for(uint8_t i = 0; i < 16; ++i) {
        const int16_t x = (i & 7) * 16;
        const int16_t y = 3 + (i / 8) * 21;
#ifdef AVM_BENCH_RUNTIME
        avm_draw_self_masked(x, y, 0);
        avm_draw_erase(x + 2, y, 0);
#else
        SpritesB::drawSelfMasked(x, y, effect, 0);
        SpritesB::drawErase(x + 2, y, effect, 0);
#endif
    }
    benchmark_break();
    return benchmark_pixel(1, 4) && !benchmark_pixel(0, 3);
}

#ifndef AVM_BENCH_RUNTIME
bool separate_masks()
{
    benchmark_fill();
    benchmark_break();
    for(uint8_t i = 0; i < 16; ++i)
        Sprites::drawExternalMask((i & 7) * 16, 5 + (i / 8) * 17, image, mask, 0, 0);
    benchmark_break();
    return !benchmark_pixel(3, 5) && benchmark_pixel(3, 6);
}
#endif

bool raw_bitmaps()
{
    benchmark_clear();
    benchmark_break();
#ifdef AVM_BENCH_RUNTIME
    avm_set_sprite(heart);
    for(uint8_t i = 0; i < 20; ++i)
        avm_draw_self_masked((i % 10) * 11 - 3, 2 + (i / 10) * 13, 0);
#else
    for(uint8_t i = 0; i < 20; ++i)
        arduboy.drawBitmap((i % 10) * 11 - 3, 2 + (i / 10) * 13, heart, 8, 8);
#endif
    benchmark_break();
    return benchmark_pixel(0, 7) && !benchmark_pixel(6, 7);
}
