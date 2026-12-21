#include "benchmark.h"

namespace {
const uint8_t player[] PROGMEM = {8, 8, 0x30, 0x7a, 0x75, 0x3f, 0x3f, 0x75, 0x7a, 0x30};
volatile int16_t player_x = 48;
volatile uint8_t points = 2;
}

bool display_transfer()
{
    benchmark_fill();
#ifdef AVM_BENCH_RUNTIME
    avm_draw_filled_rect_black(12, 18, 43, 13);
    benchmark_break();
    avm_display(AVM_CLEAR_BUFFER);
#else
    arduboy.fillRect(12, 18, 43, 13, BLACK);
    benchmark_break();
    arduboy.display(CLEAR_BUFFER);
#endif
    benchmark_break();
    return !benchmark_pixel(0, 0) && !benchmark_pixel(127, 63);
}

bool game_frame()
{
    int16_t x = player_x;
    uint8_t stars = points;
#ifdef AVM_BENCH_RUNTIME
    avm_set_text_font(AVM_FONT_5X7);
    avm_poll_buttons();
#else
    arduboy.pollButtons();
#endif
    const Rect pickup(53, 39, 5, 5);
    benchmark_break();

#ifdef AVM_BENCH_RUNTIME
    avm_poll_buttons();
    if(avm_pressed(AVM_BUTTON_R))
        x += 3;
    const uint8_t y = avm_just_pressed(AVM_BUTTON_A) ? 36 : 40;
#else
    arduboy.pollButtons();
    if(arduboy.pressed(RIGHT_BUTTON))
        x += 3;
    const uint8_t y = arduboy.justPressed(A_BUTTON) ? 36 : 40;
#endif
    if(benchmark_collide(Rect(x, y, 8, 8), pickup))
        ++stars;
    player_x = x;
    points = stars;

    benchmark_clear();
#ifdef AVM_BENCH_RUNTIME
    avm_draw_filled_rect_white(0, 48, 128, 16);
    for(uint8_t i = 0; i < 10; ++i)
        avm_draw_filled_rect_black(i * 13, 51 + (i & 3), 8, 1);
    avm_set_sprite(player);
    avm_draw_self_masked(x, y, 0);
    for(uint8_t i = 0; i < 4; ++i)
        avm_draw_self_masked(i * 28 + 12, 18 + (i & 1) * 9, 0);
    avm_draw_textf(0, 7, "STARS %u", unsigned(stars));
    avm_display(false);
#else
    arduboy.fillRect(0, 48, 128, 16);
    for(uint8_t i = 0; i < 10; ++i)
        arduboy.drawFastHLine(i * 13, 51 + (i & 3), 8, BLACK);
    Sprites::drawSelfMasked(x, y, player, 0);
    for(uint8_t i = 0; i < 4; ++i)
        Sprites::drawSelfMasked(i * 28 + 12, 18 + (i & 1) * 9, player, 0);
    arduboy.setCursor(0, 0);
    arduboy.print(F("STARS "));
    arduboy.print(stars);
    arduboy.display();
#endif

    benchmark_break();
    return player_x == 51 && points == 3 && benchmark_pixel(51, 40);
}

bool framebuffer_fill()
{
    benchmark_clear();
    benchmark_break();
    benchmark_fill();
    benchmark_break();
#ifdef AVM_BENCH_RUNTIME
    for(auto byte : __avm_framebuffer)
        if(byte != 0xff)
            return false;
#else
    for(uint16_t i = 0; i < sizeof(Arduboy2::sBuffer); ++i)
        if(arduboy.getBuffer()[i] != 0xff)
            return false;
#endif
    return true;
}
