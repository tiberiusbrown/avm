#include "benchmark.h"

namespace {
volatile unsigned int score = 5183;
volatile size_t written;
}

bool vector_hud()
{
    arduboy.clear();
    benchmark_break();
    for(uint8_t i = 0; i < 4; ++i) {
        arduboy.drawRect(1, 2 + 10 * i, 45, 6);
        arduboy.fillRect(2, 3 + 10 * i, 40 - 8 * i, 4);
    }
    arduboy.drawLine(56, 5, 121, 41);
    arduboy.drawLine(121, 41, 83, 56);
    arduboy.drawCircle(86, 19, 12);
    arduboy.fillCircle(112, 20, 7);
    benchmark_break();
    return arduboy.getPixel(25, 3) && !arduboy.getPixel(44, 33) &&
           arduboy.getPixel(86, 7) && arduboy.getPixel(112, 20);
}

bool score_text()
{
    arduboy.clear();
    arduboy.setTextSize(1);
    arduboy.setTextWrap(false);
    benchmark_break();
    arduboy.setCursor(0, 0);
    written = arduboy.print(F("SCORE "));
    written += arduboy.print(score);
    arduboy.setCursor(0, 11);
    written += arduboy.print(F("ROOM "));
    written += arduboy.print(0x2E, HEX);
    arduboy.setCursor(0, 22);
    written += arduboy.print(F("HP "));
    written += arduboy.print(17);
    written += arduboy.print(F("/24"));
    benchmark_break();
    return written == 25 && arduboy.getCursorX() == 48;
}

bool dialog_text()
{
    arduboy.clear();
    arduboy.setTextSize(1);
    arduboy.setTextWrap(true);
    benchmark_break();
    written = arduboy.print(F("THE BRIDGE IS OUT.\nFOLLOW THE RIVER TO THE OLD MILL."));
    benchmark_break();
    arduboy.setTextWrap(false);
    return written == 52 && arduboy.getCursorY() == 16;
}

bool title_text()
{
    arduboy.clear();
    arduboy.setTextSize(2);
    arduboy.setCursor(9, 12);
    benchmark_break();
    written = arduboy.print(F("MOON CAVE"));
    arduboy.setTextSize(1);
    arduboy.setCursor(39, 42);
    written += arduboy.print(F("PRESS A"));
    benchmark_break();
    return written == 16 && arduboy.getCursorX() == 81;
}
