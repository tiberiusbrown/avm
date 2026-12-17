#include <Arduboy2.h>
#include <string.h>

namespace {
constexpr uint8_t default_audio_gain = 128;
uint8_t saved_audio_gain = default_audio_gain;

struct Bounds {
    int16_t left, top, right, bottom;
};

Bounds clip(int16_t x, int16_t y, uint8_t w, uint8_t h)
{
    if(x >= WIDTH || y >= HEIGHT || x <= -int16_t(w) || y <= -int16_t(h))
        return {};
    const int16_t right = x + w;
    const int16_t bottom = y + h;
    return {x < 0 ? 0 : x, y < 0 ? 0 : y,
            right > WIDTH ? WIDTH : right, bottom > HEIGHT ? HEIGHT : bottom};
}

uint8_t &pixel_byte(uint8_t x, uint8_t y)
{
    return __avm_framebuffer[(y / 8) * WIDTH + x];
}
}

uint16_t Arduboy2Base::frameCount;
Arduboy2Audio Arduboy2Base::audio;

void Arduboy2Audio::on()
{
    if(!enabled())
        avm_audio_volume(saved_audio_gain);
}

void Arduboy2Audio::off()
{
    const auto gain = avm_audio_get_volume();
    if(gain) {
        saved_audio_gain = gain;
        avm_audio_volume(0);
    }
}

void Arduboy2Core::delayShort(uint16_t ms)
{
    const uint16_t start = avm_millis();
    while(uint16_t(avm_millis() - start) < ms)
        avm_idle();
}

void Arduboy2Base::begin()
{
    boot();
    frameCount = 0;
    clear();
}

bool Arduboy2Base::nextFrame()
{
    if(!avm_next_frame())
        return false;

    ++frameCount;
    return true;
}

void Arduboy2Base::waitNoButtons()
{
    while(buttonsState())
        idle();
}

void Arduboy2Base::clear()
{
    memset(__avm_framebuffer, 0, sizeof(__avm_framebuffer));
}

void Arduboy2Base::fillScreen(uint8_t color)
{
    fillRect(0, 0, WIDTH, HEIGHT, color);
}

void Arduboy2Base::drawPixel(int16_t x, int16_t y, uint8_t color)
{
    if(uint16_t(x) >= WIDTH || uint16_t(y) >= HEIGHT)
        return;

    auto &byte = pixel_byte(x, y);
    const uint8_t bit = 1u << (y & 7);
    if(color == BLACK)
        byte &= ~bit;
    else if(color == INVERT)
        byte ^= bit;
    else
        byte |= bit;
}

uint8_t Arduboy2Base::getPixel(uint8_t x, uint8_t y)
{
    if(x >= WIDTH || y >= HEIGHT)
        return BLACK;
    return (pixel_byte(x, y) >> (y & 7)) & 1u;
}

void Arduboy2Base::fillRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                           uint8_t color)
{
    if(color == WHITE) {
        avm_draw_filled_rect_white(x, y, w, h);
        return;
    }
    if(color == BLACK) {
        avm_draw_filled_rect_black(x, y, w, h);
        return;
    }

    const Bounds b = clip(x, y, w, h);
    for(int16_t row = b.top; row < b.bottom;) {
        const int16_t end = (row | 7) + 1;
        const int16_t next = end < b.bottom ? end : b.bottom;
        const uint8_t mask = ((1u << (next - row)) - 1u) << (row & 7);
        auto *page = &pixel_byte(0, row);
        for(int16_t col = b.left; col < b.right; ++col)
            page[col] ^= mask;
        row = next;
    }
}

void Arduboy2Base::drawRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                           uint8_t color)
{
    if(!w || !h || x >= WIDTH || y >= HEIGHT || x <= -int16_t(w) || y <= -int16_t(h))
        return;

    drawFastHLine(x, y, w, color);
    if(h > 1)
        drawFastHLine(x, y + h - 1, w, color);
    if(h > 2) {
        drawFastVLine(x, y + 1, h - 2, color);
        if(w > 1)
            drawFastVLine(x + w - 1, y + 1, h - 2, color);
    }
}

void Arduboy2Base::drawLine(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                           uint8_t color)
{
    if((x0 < 0 && x1 < 0) || (x0 >= WIDTH && x1 >= WIDTH) ||
       (y0 < 0 && y1 < 0) || (y0 >= HEIGHT && y1 >= HEIGHT))
        return;

    const int32_t dx = x0 < x1 ? int32_t(x1) - x0 : int32_t(x0) - x1;
    const int32_t dy = y0 < y1 ? int32_t(y0) - y1 : int32_t(y1) - y0;
    const int16_t sx = x0 < x1 ? 1 : -1;
    const int16_t sy = y0 < y1 ? 1 : -1;
    int32_t error = dx + dy;
    for(;;) {
        drawPixel(x0, y0, color);
        if(x0 == x1 && y0 == y1)
            return;
        const int32_t twice = 2 * error;
        if(twice >= dy) {
            error += dy;
            x0 += sx;
        }
        if(twice <= dx) {
            error += dx;
            y0 += sy;
        }
    }
}

void Arduboy2Base::drawCircle(int16_t cx, int16_t cy, uint8_t radius, uint8_t color)
{
    if(cx < -int16_t(radius) || cx >= WIDTH + radius ||
       cy < -int16_t(radius) || cy >= HEIGHT + radius)
        return;
    if(!radius) {
        drawPixel(cx, cy, color);
        return;
    }

    int16_t y = radius;
    int16_t error = 1 - y;
    for(int16_t x = 0; x <= y; ++x) {
        drawPixel(cx + x, cy + y, color);
        drawPixel(cx + x, cy - y, color);
        if(x) {
            drawPixel(cx - x, cy + y, color);
            drawPixel(cx - x, cy - y, color);
        }
        if(x != y) {
            drawPixel(cx + y, cy + x, color);
            drawPixel(cx - y, cy + x, color);
            if(x) {
                drawPixel(cx + y, cy - x, color);
                drawPixel(cx - y, cy - x, color);
            }
        }
        if(error >= 0)
            error -= 2 * --y;
        error += 2 * x + 3;
    }
}

void Arduboy2Base::fillCircle(int16_t cx, int16_t cy, uint8_t radius, uint8_t color)
{
    if(cx < -int16_t(radius) || cx >= WIDTH + radius ||
       cy < -int16_t(radius) || cy >= HEIGHT + radius)
        return;

    const int32_t squared_radius = int32_t(radius) * radius;
    int16_t x = radius;
    for(int16_t y = 0; y <= radius; ++y) {
        while(int32_t(x) * x + int32_t(y) * y > squared_radius)
            --x;
        const int16_t left = cx - x < 0 ? 0 : cx - x;
        const int16_t right = cx + x >= WIDTH ? WIDTH - 1 : cx + x;
        if(left <= right) {
            drawFastHLine(left, cy + y, right - left + 1, color);
            if(y)
                drawFastHLine(left, cy - y, right - left + 1, color);
        }
    }
}

namespace {
void draw_bitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                 uint8_t w, uint8_t h, uint8_t color)
{
    const Bounds b = clip(x, y, w, h);
    for(int16_t col = b.left; col < b.right; ++col) {
        const auto *column = bitmap + (col - x);
        for(int16_t row = b.top; row < b.bottom;) {
            const uint16_t source_y = row - y;
            uint8_t bits = column[(source_y / 8) * w] >> (source_y & 7);
            const int16_t next = row + (8 - (source_y & 7));
            do {
                if(bits & 1)
                    Arduboy2Base::drawPixel(col, row, color);
                bits >>= 1;
            } while(++row < b.bottom && row < next);
        }
    }
}

} // namespace

void Arduboy2Base::drawBitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                             uint8_t w, uint8_t h, uint8_t color)
{
    draw_bitmap(x, y, bitmap, w, h, color);
}

void Arduboy2Base::drawSlowXYBitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                                   uint8_t w, uint8_t h, uint8_t color)
{
    const Bounds b = clip(x, y, w, h);
    const uint8_t stride = (w + 7u) / 8;
    for(int16_t row = b.top; row < b.bottom; ++row) {
        const auto *line = bitmap + uint16_t(row - y) * stride;
        for(int16_t col = b.left; col < b.right; ++col) {
            const uint16_t source_x = col - x;
            if(line[source_x / 8] & (0x80u >> (source_x & 7)))
                drawPixel(col, row, color);
        }
    }
}

void Sprites::drawExternalMask(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                               const uint8_t PROGMEM *mask, uint8_t frame,
                               uint8_t mask_frame)
{
    const uint8_t w = bitmap[0], h = bitmap[1];
    const uint32_t stride = uint16_t(w) * ((h + 7u) / 8);
    draw_bitmap(x, y, mask + stride * mask_frame, w, h, BLACK);
    draw_bitmap(x, y, bitmap + 2 + stride * frame, w, h, WHITE);
}

bool Arduboy2Base::collide(Point point, Rect rect)
{
    return point.x >= rect.x && point.x < int32_t(rect.x) + rect.width &&
           point.y >= rect.y && point.y < int32_t(rect.y) + rect.height;
}

bool Arduboy2Base::collide(Rect a, Rect b)
{
    return a.width && a.height && b.width && b.height &&
           a.x < int32_t(b.x) + b.width && b.x < int32_t(a.x) + a.width &&
           a.y < int32_t(b.y) + b.height && b.y < int32_t(a.y) + a.height;
}
