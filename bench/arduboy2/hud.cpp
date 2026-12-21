#include "benchmark.h"

namespace {
volatile unsigned int score = 5183;
#ifdef AVM_BENCH_RUNTIME
constexpr uint8_t title_glyph_count = 'V' - ' ' + 1;
const auto AVM_PROGMEM title_font = []() constexpr {
    constexpr uint8_t columns[] = {
#include "../../runtime/lib/font_5x7_columns.inc"
    };
    struct Font {
        uint8_t header[3];
        avm_font_glyph_t glyphs[title_glyph_count];
        uint8_t images[title_glyph_count][20];
    } font{};
    font.header[0] = 16;
    font.header[1] = ' ';
    font.header[2] = title_glyph_count;
    for(uint8_t glyph = 0; glyph < title_glyph_count; ++glyph) {
        const uint16_t offset = sizeof(font.glyphs) + glyph * 20;
        font.glyphs[glyph] = {14, -14, 10, 0,
                              {uint8_t(offset), uint8_t(offset >> 8)}, 12};
        for(uint8_t col = 0; col < 5; ++col) {
            const uint8_t source = columns[glyph * 5 + col];
            uint16_t doubled = 0;
            for(uint8_t row = 0; row < 7; ++row)
                if(source & (1u << row))
                    doubled |= 3u << (2 * row);
            font.images[glyph][col * 2] = font.images[glyph][col * 2 + 1] = uint8_t(doubled);
            font.images[glyph][10 + col * 2] = font.images[glyph][11 + col * 2] = uint8_t(doubled >> 8);
        }
    }
    return font;
}();
#else
volatile size_t written;
#endif
}

#ifndef AVM_BENCH_RUNTIME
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
#endif

bool score_text()
{
    benchmark_clear();
#ifdef AVM_BENCH_RUNTIME
    avm_set_text_font(AVM_FONT_5X7);
    benchmark_break();
    const auto score_end = avm_draw_textf(0, 7, "SCORE %u", score);
    const auto room_end = avm_draw_textf(0, 18, "ROOM %X", 0x2Eu);
    const auto hp_end = avm_draw_textf(0, 29, "HP %u/%u", 17u, 24u);
    benchmark_break();
    return score_end.x == 60 && room_end.x == 42 && hp_end.x == 48;
#else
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
#endif
}

bool dialog_text()
{
    benchmark_clear();
#ifdef AVM_BENCH_RUNTIME
    avm_set_text_font(AVM_FONT_5X7);
    benchmark_break();
    const auto end = avm_draw_text(0, 7, "THE BRIDGE IS OUT.\nFOLLOW THE RIVER TO T\nHE OLD MILL.");
    benchmark_break();
    return end.x == 72 && end.baseline_y == 23;
#else
    arduboy.setTextSize(1);
    arduboy.setTextWrap(true);
    benchmark_break();
    written = arduboy.print(F("THE BRIDGE IS OUT.\nFOLLOW THE RIVER TO THE OLD MILL."));
    benchmark_break();
    arduboy.setTextWrap(false);
    return written == 52 && arduboy.getCursorY() == 16;
#endif
}

bool title_text()
{
    benchmark_clear();
#ifdef AVM_BENCH_RUNTIME
    avm_set_text_font(reinterpret_cast<const avm_font_t AVM_PROGMEM *>(&title_font));
    benchmark_break();
    const auto title_end = avm_draw_text(9, 26, "MOON CAVE");
    avm_set_text_font(AVM_FONT_5X7);
    const auto prompt_end = avm_draw_text(39, 49, "PRESS A");
    benchmark_break();
    return title_end.x == 117 && prompt_end.x == 81;
#else
    arduboy.setTextSize(2);
    arduboy.setCursor(9, 12);
    benchmark_break();
    written = arduboy.print(F("MOON CAVE"));
    arduboy.setTextSize(1);
    arduboy.setCursor(39, 42);
    written += arduboy.print(F("PRESS A"));
    benchmark_break();
    return written == 16 && arduboy.getCursorX() == 81;
#endif
}
