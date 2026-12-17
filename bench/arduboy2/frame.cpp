#include "benchmark.h"

namespace {
const uint8_t player[] PROGMEM = {8, 8, 0x30, 0x7a, 0x75, 0x3f, 0x3f, 0x75, 0x7a, 0x30};
volatile int16_t player_x = 48;
volatile uint8_t points = 2;
}

bool display_transfer()
{
    arduboy.fillScreen(WHITE);
    arduboy.fillRect(12, 18, 43, 13, BLACK);
    benchmark_break();
    arduboy.display(CLEAR_BUFFER);
    benchmark_break();
    return !arduboy.getPixel(0, 0) && !arduboy.getPixel(127, 63);
}

bool game_frame()
{
    int16_t x = player_x;
    uint8_t stars = points;
    arduboy.pollButtons();
    const Rect pickup(53, 39, 5, 5);
    benchmark_break();

    arduboy.pollButtons();
    if(arduboy.pressed(RIGHT_BUTTON))
        x += 3;
    const uint8_t y = arduboy.justPressed(A_BUTTON) ? 36 : 40;
    if(arduboy.collide(Rect(x, y, 8, 8), pickup))
        ++stars;
    player_x = x;
    points = stars;

    arduboy.clear();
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

    benchmark_break();
    return player_x == 51 && points == 3 && arduboy.getPixel(51, 40);
}

bool framebuffer_fill()
{
    arduboy.clear();
    benchmark_break();
    arduboy.fillScreen(WHITE);
    benchmark_break();
    for(uint16_t i = 0; i < sizeof(Arduboy2::sBuffer); ++i)
        if(arduboy.getBuffer()[i] != 0xff)
            return false;
    return true;
}
