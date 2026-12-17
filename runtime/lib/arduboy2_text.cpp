#include <Arduboy2.h>
#include <stdio.h>

#include "arduboy2_font.h"

int16_t Arduboy2::cursor_x;
int16_t Arduboy2::cursor_y;
uint8_t Arduboy2::text_color = WHITE;
uint8_t Arduboy2::text_background = BLACK;
uint8_t Arduboy2::text_size = 1;
bool Arduboy2::text_wrap;
bool Arduboy2::text_raw;

void Arduboy2::begin()
{
    Arduboy2Base::begin();
    setCursor(0, 0);
}

void Arduboy2::clear()
{
    Arduboy2Base::clear();
    setCursor(0, 0);
}

void Arduboy2::bootLogoExtra()
{
    char name[ARDUBOY_UNIT_NAME_BUFFER_SIZE];
    if(!readShowUnitNameFlag() || !readUnitName(name))
        return;

    setCursor(50, 56);
    const bool raw = text_raw;
    text_raw = true;
    print(name);
    text_raw = raw;
    display();
    delayShort(1000);
}

void Arduboy2::drawChar(int16_t x, int16_t y, uint8_t c, uint8_t color, uint8_t bg,
                       uint8_t size)
{
    if(!size || x >= WIDTH || y >= HEIGHT)
        return;

    auto *sprite = arduboy2_raw_font;
    uint8_t frame = c;
    if(!text_raw) {
        if(c < ' ' || c > '~')
            c = '?';
        frame = c - AVM_FONT_5X7_FIRST;
        // The default font carries a sprite header immediately before its images.
        sprite = _avm_font_5x7_storage + offsetof(avm_font_t, data) +
                 AVM_FONT_5X7_IMAGE_BASE - 2;
    }
    if(size == 1 && color <= WHITE && bg <= WHITE) {
        if(x <= -6 || y <= -8)
            return;
        if(bg != color)
            fillRect(x, y, 6, 8, bg);
        if(color == WHITE)
            Sprites::drawSelfMasked(x, y, sprite, frame);
        else
            Sprites::drawErase(x, y, sprite, frame);
        return;
    }

    if(size == 2 && color <= WHITE && bg <= WHITE) {
        if(x <= -12 || y <= -16)
            return;
        const auto *scaled = text_raw ? arduboy2_raw_font_2x.bytes : arduboy2_ascii_font_2x.bytes;
        if(bg != color)
            fillRect(x, y, 12, 16, bg);
        if(color == WHITE)
            Sprites::drawSelfMasked(x, y, scaled, frame);
        else
            Sprites::drawErase(x, y, scaled, frame);
        return;
    }

    if(x <= -6 * size || y <= -8 * size)
        return;

    // Solid black and white can paint the background in one native call.
    // Inverted colors must still paint each pixel at most once.
    bool draw_background = bg != color;
    if(draw_background && color <= WHITE && bg <= WHITE) {
        const int16_t left = x < 0 ? 0 : x;
        const int16_t top = y < 0 ? 0 : y;
        const int16_t right = x + 6 * size;
        const int16_t bottom = y + 8 * size;
        fillRect(left, top, (right > WIDTH ? WIDTH : right) - left,
                 (bottom > HEIGHT ? HEIGHT : bottom) - top, bg);
        draw_background = false;
    }

    // Draw the scaled sprite in vertical runs of the same color. Clip each
    // run to fit the byte-sized dimensions of the native rectangle services.
    const auto *image = sprite + 2 + 5 * frame;
    const uint8_t columns = draw_background ? 6 : 5;
    for(uint8_t col = 0; col < columns; ++col) {
        const int16_t column_x = x + col * size;
        if(column_x >= WIDTH)
            break;
        if(column_x <= -int16_t(size))
            continue;

        uint8_t bits = col < 5 ? image[col] : 0;
        uint8_t rows = 8;
        int16_t bottom = y;
        while(rows && bottom < HEIGHT) {
            const bool foreground = bits & 1u;
            if(!bits && !draw_background)
                break;
            const int16_t top = bottom;
            do {
                bits >>= 1;
                bottom += size;
            } while(--rows && bool(bits & 1u) == foreground);
            if(!foreground && !draw_background)
                continue;

            const int16_t clipped_top = top < 0 ? 0 : top;
            const int16_t clipped_bottom = bottom > HEIGHT ? HEIGHT : bottom;
            if(clipped_top < clipped_bottom)
                fillRect(column_x, clipped_top, size, clipped_bottom - clipped_top,
                         foreground ? color : bg);
        }
    }
}

size_t Arduboy2::write(uint8_t c)
{
    if(c == '\r' && !text_raw)
        return 1;

    const bool newline = c == '\n' && !text_raw;
    if(newline || (text_wrap && cursor_x > WIDTH - 5 * text_size)) {
        cursor_x = 0;
        cursor_y = uint16_t(cursor_y) + 8u * text_size;
    }
    if(!newline) {
        drawChar(cursor_x, cursor_y, c, text_color, text_background, text_size);
        cursor_x = uint16_t(cursor_x) + 6u * text_size;
    }
    return 1;
}

size_t Arduboy2::write(const uint8_t *buffer, size_t size)
{
    for(size_t i = 0; i < size; ++i)
        write(buffer[i]);
    return size;
}

size_t Arduboy2::print(const char *str)
{
    size_t count = 0;
    while(*str)
        count += write(*str++);
    return count;
}

size_t Arduboy2::print(const char PROGMEM *str)
{
    size_t remaining = strlen_P(str);
    size_t count = remaining;
    uint8_t buffer[16];
    while(remaining >= sizeof(buffer)) {
        memcpy_P(buffer, str, sizeof(buffer));
        write(buffer, sizeof(buffer));
        str += sizeof(buffer);
        remaining -= sizeof(buffer);
    }
    // Include the terminator in the final copy. If strlen_P wrapped its
    // 16-bit count, this byte is nonzero and printing continues from it.
    memcpy_P(buffer, str, remaining + 1);
    write(buffer, remaining);
    if(buffer[remaining]) {
        str += remaining;
        for(char c; (c = *str++);)
            count += write(c);
    }
    return count;
}

size_t Arduboy2::print(long value, int base)
{
    if(base != DEC)
        return print((unsigned long)value, base);

    char text[12];
    const int count = snprintf_P(text, sizeof(text), F("%ld"), value);
    return count < 0 ? 0 : write(reinterpret_cast<const uint8_t *>(text), count);
}

size_t Arduboy2::print(unsigned long value, int base)
{
    if(!base)
        return write((uint8_t)value);
    if(base < 2 || base > 36)
        base = DEC;

    char text[33];
    const char PROGMEM *format;
    switch(base) {
    case BIN: format = F("%lb"); break;
    case OCT: format = F("%lo"); break;
    case DEC: format = F("%lu"); break;
    case HEX: format = F("%lX"); break;
    default: {
        // AVM's formatter has no conversion specifier for other radices.
        size_t pos = sizeof(text);
        do {
            const uint8_t digit = value % (unsigned int)base;
            text[--pos] = digit < 10 ? '0' + digit : 'A' + (digit - 10);
            value /= (unsigned int)base;
        } while(value);
        return write(reinterpret_cast<const uint8_t *>(text + pos), sizeof(text) - pos);
    }
    }

    const int count = snprintf_P(text, sizeof(text), format, value);
    return count < 0 ? 0 : write(reinterpret_cast<const uint8_t *>(text), count);
}

size_t Arduboy2::print(double value, int digits)
{
    // A binary32 value can have 39 whole digits. Leave room for a minus
    // sign, decimal point, nine fractional digits, and the terminator.
    char text[51];
    if(digits < 0)
        digits = 0;
    if(digits > 9)
        digits = 9;
    const int count = snprintf_P(text, sizeof(text), F("%.*f"), digits, value);
    return count < 0 ? 0 : write(reinterpret_cast<const uint8_t *>(text), count);
}
