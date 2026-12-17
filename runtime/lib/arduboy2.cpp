#include <Arduboy2.h>

// The compatibility renderers deliberately call the guest pixel primitive.
#pragma clang diagnostic ignored "-Wuser-defined-warnings"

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

template<bool steep>
void draw_line(int16_t x, int16_t y, int16_t sx, int16_t sy,
               uint16_t major, uint16_t minor, uint8_t color)
{
    // This bias advances the minor axis on a tie, in either direction.
    uint16_t error = uint16_t(major - 1u) / 2u;
    for(uint16_t remaining = major;; --remaining) {
        if constexpr(steep)
            Arduboy2Base::drawPixel(y, x, color);
        else
            Arduboy2Base::drawPixel(x, y, color);
        if(!remaining)
            return;
        x += sx;
        if(error < minor) {
            y += sy;
            error = major - (minor - error);
        } else {
            error -= minor;
        }
    }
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
    // The native rectangle service unrolls stores across full pages.
    avm_draw_filled_rect_black(0, 0, WIDTH, HEIGHT);
}

void Arduboy2Base::fillScreen(uint8_t color)
{
    if(color == WHITE) {
        avm_draw_filled_rect_white(0, 0, WIDTH, HEIGHT);
    } else if(color == BLACK) {
        clear();
    } else {
        // Work a word at a time without aliasing the byte array.
        for(size_t i = 0; i < sizeof(__avm_framebuffer); i += sizeof(uint32_t)) {
            uint32_t word;
            __builtin_memcpy(&word, __avm_framebuffer + i, sizeof(word));
            word = ~word;
            __builtin_memcpy(__avm_framebuffer + i, &word, sizeof(word));
        }
    }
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

    const uint16_t dx = x0 < x1 ? uint16_t(x1) - uint16_t(x0) : uint16_t(x0) - uint16_t(x1);
    const uint16_t dy = y0 < y1 ? uint16_t(y1) - uint16_t(y0) : uint16_t(y0) - uint16_t(y1);
    const int16_t sx = x0 < x1 ? 1 : -1;
    const int16_t sy = y0 < y1 ? 1 : -1;
    if(dx >= dy)
        draw_line<false>(x0, y0, sx, sy, dx, dy, color);
    else
        draw_line<true>(y0, x0, sy, sx, dy, dx, color);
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

    uint16_t x_squared = uint16_t(radius) * radius;
    uint16_t remaining = x_squared;
    int16_t x = radius;
    for(int16_t y = 0;; ++y) {
        while(x_squared > remaining) {
            x_squared -= 2 * x - 1;
            --x;
        }
        const int16_t left = cx - x < 0 ? 0 : cx - x;
        const int16_t right = cx + x >= WIDTH ? WIDTH - 1 : cx + x;
        if(left <= right) {
            drawFastHLine(left, cy + y, right - left + 1, color);
            if(y)
                drawFastHLine(left, cy - y, right - left + 1, color);
        }
        if(y == radius)
            break;
        // Subtract the change in y squared to keep r squared minus y squared.
        remaining -= 2 * y + 1;
    }
}

namespace {
template<bool masked>
void blend_bitmap_byte(uint8_t &dst, uint8_t image, uint8_t coverage, uint8_t color)
{
    if constexpr(masked)
        dst = (dst & ~coverage) | image;
    else if(color == BLACK)
        dst &= ~image;
    else if(color == INVERT)
        dst ^= image;
    else
        dst |= image;
}

template<bool masked>
void draw_bitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                 uint8_t w, uint8_t h, uint8_t color, const uint8_t PROGMEM *mask)
{
    const Bounds b = clip(x, y, w, h);
    if(b.left >= b.right || b.top >= b.bottom)
        return;

    const uint8_t shift = uint16_t(y) & 7u;
    const uint8_t scale = 1u << shift;
    const uint8_t width = b.right - b.left;
    const uint8_t first_row = (b.top - y) & ~7;
    const uint8_t first_col = b.left - x;

    // A source page maps to one or two framebuffer pages. Mask padding in the
    // last source page before shifting, and skip destination pages offscreen.
    // Read groups of columns with one flash transaction while keeping stack
    // use independent of the size of the bitmap.
    constexpr uint8_t chunk_size = 8;
    uint8_t pixels[chunk_size];
    uint8_t coverage[chunk_size];
    for(uint16_t row = first_row; y + int16_t(row) < b.bottom; row += 8) {
        const int16_t page_y = y + int16_t(row) - shift;
        const uint8_t valid = h - row >= 8 ? 0xff : (1u << (h - row)) - 1u;
        auto *low = page_y >= 0 ? &pixel_byte(b.left, page_y) : nullptr;
        auto *high = shift && page_y + 8 < HEIGHT ? &pixel_byte(b.left, page_y + 8) : nullptr;

        const uint16_t offset = (row / 8) * w + first_col;
        for(uint8_t start = 0; start < width; start += chunk_size) {
            const uint8_t count = width - start < chunk_size ? width - start : chunk_size;
            memcpy_P(pixels, bitmap + (offset + start), count);
            if constexpr(masked)
                memcpy_P(coverage, mask + (offset + start), count);

            for(uint8_t col = 0; col < count; ++col) {
                const uint16_t image = uint16_t(uint8_t(pixels[col] & valid)) * scale;
                uint16_t bits = 0;
                if constexpr(masked)
                    bits = uint16_t(uint8_t(coverage[col] & valid)) * scale;
                if(low)
                    blend_bitmap_byte<masked>(low[start + col], image, bits, color);
                if(high)
                    blend_bitmap_byte<masked>(high[start + col], image >> 8, bits >> 8, color);
            }
        }
    }
}

bool overlaps(int16_t a, uint8_t a_size, int16_t b, uint8_t b_size)
{
    if(a < b)
        return uint16_t(uint16_t(b) - uint16_t(a)) < a_size;
    return uint16_t(uint16_t(a) - uint16_t(b)) < b_size;
}

} // namespace

void Arduboy2Base::drawBitmap(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                             uint8_t w, uint8_t h, uint8_t color)
{
    draw_bitmap<false>(x, y, bitmap, w, h, color, nullptr);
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
    draw_bitmap<true>(x, y, bitmap + 2 + stride * frame, w, h, WHITE,
                      mask + stride * mask_frame);
}

bool Arduboy2Base::collide(Point point, Rect rect)
{
    return point.x >= rect.x && uint16_t(uint16_t(point.x) - uint16_t(rect.x)) < rect.width &&
           point.y >= rect.y && uint16_t(uint16_t(point.y) - uint16_t(rect.y)) < rect.height;
}

bool Arduboy2Base::collide(Rect a, Rect b)
{
    return a.width && a.height && b.width && b.height &&
           overlaps(a.x, a.width, b.x, b.width) && overlaps(a.y, a.height, b.y, b.height);
}
