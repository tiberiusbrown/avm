#include <Arduboy2.h>
#include "arduboy2_shape_sprites.h"

// Compatibility implementations can call other annotated entry points.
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

// Dispatch once per shape so its inner loops see a constant color.
template<uint8_t other_color = INVERT, class Draw>
void with_shape_color(uint8_t color, Draw draw)
{
    if(color == WHITE)
        draw.template operator()<WHITE>();
    else if(color == BLACK)
        draw.template operator()<BLACK>();
    else if constexpr(other_color != INVERT) {
        if(color == INVERT)
            draw.template operator()<INVERT>();
        else
            draw.template operator()<other_color>();
    } else
        draw.template operator()<INVERT>();
}

template<bool steep, uint8_t color>
void draw_line(int16_t x, int16_t y, int16_t end_x, int16_t sx, int16_t sy,
               uint16_t major, uint16_t minor)
{
    constexpr int16_t limit = steep ? HEIGHT : WIDTH;
    const int16_t first = x < 0 ? 0 : (x >= limit ? limit - 1 : x);
    const int16_t last = end_x < 0 ? 0 : (end_x >= limit ? limit - 1 : end_x);
    // Skip the offscreen major-axis steps without changing the line's phase.
    // The half-length bias advances the minor axis on ties in either direction.
    auto span = [=](int16_t start, int16_t end, int16_t row) {
        const int16_t low = sx > 0 ? start : end;
        const uint8_t size = (sx > 0 ? end - start : start - end) + 1;
        if constexpr(steep)
            Arduboy2Base::drawFastVLine(row, low, size, color);
        else
            Arduboy2Base::drawFastHLine(low, row, size, color);
    };
    if(!minor) {
        span(first, last, y);
        return;
    }

    uint16_t error = major / 2u;
    if(first != x) {
        const uint16_t skipped = sx > 0 ? uint16_t(first) - uint16_t(x)
                                       : uint16_t(x) - uint16_t(first);
        const uint32_t phase = uint32_t(skipped) * minor + error;
        const uint16_t offset = phase / major;
        y = sy > 0 ? uint16_t(y) + offset : uint16_t(y) - offset;
        error = phase % major;
    }

    x = first;
    int16_t run = first;
    const uint16_t wrap = major - minor;
    for(;;) {
        if(x == last) {
            span(run, x, y);
            return;
        }
        if(error >= wrap) {
            span(run, x, y);
            run = x + sx;
            y += sy;
            error -= wrap;
        } else {
            error += minor;
        }
        x += sx;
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

void Arduboy2Base::beginDoFirst()
{
    boot();
    display();
    audio.begin();
}

bool Arduboy2Base::bootLogoShell(void (&drawLogo)(int16_t))
{
    return animateBootLogo(drawLogo, 15);
}

bool Arduboy2Base::animateBootLogo(void (&drawLogo)(int16_t), uint8_t frame_delay)
{
    if(!readShowBootLogoFlag())
        return false;

    for(int16_t y = -15; y <= 24; ++y) {
        if(pressed(RIGHT_BUTTON))
            return false;
        display(CLEAR_BUFFER);
        drawLogo(y);
        display();
        delayShort(frame_delay);
    }
    delayShort(400);
    return true;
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

namespace {
template<uint8_t color>
void draw_rect(int16_t x, int16_t y, uint8_t w, uint8_t h)
{
    Arduboy2Base::drawFastHLine(x, y, w, color);
    if constexpr(color == INVERT) {
        if(h > 1)
            Arduboy2Base::drawFastHLine(x, y + h - 1, w, color);
        if(h > 2) {
            Arduboy2Base::drawFastVLine(x, y + 1, h - 2, color);
            if(w > 1)
                Arduboy2Base::drawFastVLine(x + w - 1, y + 1, h - 2, color);
        }
    } else {
        Arduboy2Base::drawFastHLine(x, y + h - 1, w, color);
        Arduboy2Base::drawFastVLine(x, y, h, color);
        Arduboy2Base::drawFastVLine(x + w - 1, y, h, color);
    }
}
}

void Arduboy2Base::drawRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                           uint8_t color)
{
    if(!w || !h || x >= WIDTH || y >= HEIGHT || x <= -int16_t(w) || y <= -int16_t(h))
        return;

    if(color == WHITE)
        draw_rect<WHITE>(x, y, w, h);
    else if(color == BLACK)
        draw_rect<BLACK>(x, y, w, h);
    else
        draw_rect<INVERT>(x, y, w, h);
}

namespace {
template<uint8_t color>
void line(int16_t x0, int16_t y0, int16_t x1, int16_t y1)
{
    if((x0 < 0 && x1 < 0) || (x0 >= WIDTH && x1 >= WIDTH) ||
       (y0 < 0 && y1 < 0) || (y0 >= HEIGHT && y1 >= HEIGHT))
        return;

    const uint16_t dx = x0 < x1 ? uint16_t(x1) - uint16_t(x0) : uint16_t(x0) - uint16_t(x1);
    const uint16_t dy = y0 < y1 ? uint16_t(y1) - uint16_t(y0) : uint16_t(y0) - uint16_t(y1);
    const int16_t sx = x0 < x1 ? 1 : -1;
    const int16_t sy = y0 < y1 ? 1 : -1;
    if(dx >= dy)
        draw_line<false, color>(x0, y0, x1, sx, sy, dx, dy);
    else
        draw_line<true, color>(y0, x0, y1, sy, sx, dy, dx);
}
}

void Arduboy2Base::drawLine(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                           uint8_t color)
{
    with_shape_color(color > INVERT ? WHITE : color, [&]<uint8_t ink>() {
        line<ink>(x0, y0, x1, y1);
    });
}

void Arduboy2Base::drawTriangle(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                               int16_t x2, int16_t y2, uint8_t color)
{
    with_shape_color(color > INVERT ? WHITE : color, [&]<uint8_t ink>() {
        line<ink>(x0, y0, x1, y1);
        line<ink>(x1, y1, x2, y2);
        line<ink>(x2, y2, x0, y0);
    });
}

namespace {
using namespace arduboy2_shapes;

template<bool corner>
const uint8_t PROGMEM *shape_sprite(const SpriteBank<corner> PROGMEM &bank, uint8_t radius)
{
    return bank.bytes + bank.offsets[radius - 1];
}

void draw_shape_sprite(int16_t x, int16_t y, const uint8_t PROGMEM *sprite,
                       uint8_t frame, uint8_t color)
{
    if(color == WHITE)
        Sprites::drawSelfMasked(x, y, sprite, frame);
    else
        Sprites::drawErase(x, y, sprite, frame);
}

void draw_corner_sprites(int16_t x, int16_t y, uint8_t w, uint8_t h, uint8_t radius,
                         const uint8_t PROGMEM *sprite, uint8_t color)
{
    draw_shape_sprite(x, y, sprite, 0, color);
    draw_shape_sprite(x + w - radius, y, sprite, 1, color);
    draw_shape_sprite(x, y + h - radius, sprite, 2, color);
    draw_shape_sprite(x + w - radius, y + h - radius, sprite, 3, color);
}

void triangle_span(int16_t a, int16_t b, int16_t y, uint8_t color)
{
    const int16_t left = a < b ? a : b;
    const int16_t right = a < b ? b : a;
    if(left >= WIDTH || right < 0)
        return;
    const int16_t start = left < 0 ? 0 : left;
    const int16_t end = right >= WIDTH ? WIDTH - 1 : right;
    Arduboy2Base::drawFastHLine(start, y, end - start + 1, color);
}

struct TriangleEdge {
    uint16_t x, step, remainder, wrap;
    uint16_t error = 0;
    int16_t direction;

    TriangleEdge(Point top, Point bottom, int16_t row)
        : x(top.x), direction(bottom.x < top.x ? -1 : 1)
    {
        const uint16_t distance = direction < 0 ? uint16_t(top.x) - uint16_t(bottom.x)
                                                : uint16_t(bottom.x) - uint16_t(top.x);
        const uint16_t height = uint16_t(bottom.y) - uint16_t(top.y);
        step = distance / height;
        remainder = distance % height;
        wrap = height - remainder;
        if(row != top.y) {
            const uint32_t phase = uint32_t(distance) * uint16_t(uint16_t(row) - uint16_t(top.y));
            const uint16_t offset = phase / height;
            x = direction < 0 ? x - offset : x + offset;
            error = phase % height;
        }
        if(direction < 0)
            step = 0u - step;
    }

    void advance()
    {
        x += step;
        // Compare before adding to avoid overflowing the 16-bit remainder.
        if(error >= wrap) {
            error -= wrap;
            x += direction;
        } else {
            error += remainder;
        }
    }
};
}

namespace {
template<uint8_t color>
void drawRoundRect_impl(int16_t x, int16_t y, uint8_t w, uint8_t h,
                                uint8_t radius)
{
    const Bounds bounds = clip(x, y, w, h);
    if(bounds.left >= bounds.right || bounds.top >= bounds.bottom)
        return;
    radius = corner_radius(w, h, radius);
    if(!radius || w == 2 || h == 2) {
        Arduboy2Base::drawRect(x, y, w, h, color);
        return;
    }

    const int16_t left = x + radius, right = x + w - radius - 1;
    const int16_t top = y + radius, bottom = y + h - radius - 1;
    Arduboy2Base::drawFastHLine(left, y, w - 2 * radius, color);
    Arduboy2Base::drawFastHLine(left, y + h - 1, w - 2 * radius, color);
    Arduboy2Base::drawFastVLine(x, top, h - 2 * radius, color);
    Arduboy2Base::drawFastVLine(x + w - 1, top, h - 2 * radius, color);

    if(radius == 1)
        return;
    if(color <= WHITE && radius <= sprite_radius_limit) {
        draw_corner_sprites(x, y, w, h, radius, shape_sprite(corner_outlines, radius), color);
        return;
    }

    auto corners = [=](int16_t dx, int16_t dy) {
        Arduboy2Base::drawPixel(left - dx, top - dy, color);
        Arduboy2Base::drawPixel(right + dx, top - dy, color);
        Arduboy2Base::drawPixel(left - dx, bottom + dy, color);
        Arduboy2Base::drawPixel(right + dx, bottom + dy, color);
    };
    walk_corner(radius, [&](int16_t dx, int16_t dy) {
        corners(dx, dy);
        if(dx != dy)
            corners(dy, dx);
    }, [](int16_t, int16_t) {});
}
}

void Arduboy2Base::drawRoundRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                                uint8_t radius, uint8_t color)
{
    with_shape_color<INVERT + 1>(color, [&]<uint8_t ink>() {
        drawRoundRect_impl<ink>(x, y, w, h, radius);
    });
}

namespace {
template<uint8_t color>
void fillRoundRect_impl(int16_t x, int16_t y, uint8_t w, uint8_t h,
                                uint8_t radius)
{
    const Bounds bounds = clip(x, y, w, h);
    if(bounds.left >= bounds.right || bounds.top >= bounds.bottom)
        return;
    radius = corner_radius(w, h, radius);
    if(!radius || w == 2) {
        Arduboy2Base::fillRect(x, y, w, h, color);
        return;
    }
    const int16_t left = x + radius, right = x + w - radius - 1;
    const int16_t top = y + radius;
    const uint8_t middle = h - 2 * radius;
    Arduboy2Base::fillRect(left, y, w - 2 * radius, h, color);

    if(color <= WHITE && filled_corner_uses_sprite(radius)) {
        Arduboy2Base::fillRect(x, top, radius, middle, color);
        Arduboy2Base::fillRect(x + w - radius, top, radius, middle, color);
        draw_corner_sprites(x, y, w, h, radius, shape_sprite(filled_corners, radius), color);
        return;
    }

    auto sides = [=](int16_t dx, int16_t dy) {
        Arduboy2Base::drawFastVLine(left - dx, top - dy, middle + 2 * dy, color);
        Arduboy2Base::drawFastVLine(right + dx, top - dy, middle + 2 * dy, color);
    };
    walk_corner(radius, sides, sides);
}
}

void Arduboy2Base::fillRoundRect(int16_t x, int16_t y, uint8_t w, uint8_t h,
                                uint8_t radius, uint8_t color)
{
    with_shape_color(color, [&]<uint8_t ink>() {
        fillRoundRect_impl<ink>(x, y, w, h, radius);
    });
}

namespace {
template<uint8_t color>
void fillTriangle_impl(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                                int16_t x2, int16_t y2)
{
    Point top(x0, y0), middle(x1, y1), bottom(x2, y2);
    auto order = [](Point &a, Point &b) {
        if(a.y > b.y) {
            const Point first = a;
            a = b;
            b = first;
        }
    };
    order(top, middle);
    order(middle, bottom);
    order(top, middle);
    if(top.y >= HEIGHT || bottom.y < 0)
        return;

    if(top.y == bottom.y) {
        const int16_t left = x0 < x1 ? x0 : x1;
        const int16_t right = x0 > x1 ? x0 : x1;
        triangle_span(left < x2 ? left : x2, right > x2 ? right : x2, top.y, color);
        return;
    }

    const int16_t first = top.y < 0 ? 0 : top.y;
    const int16_t last = bottom.y >= HEIGHT ? HEIGHT - 1 : bottom.y;
    TriangleEdge long_edge(top, bottom, first);
    auto rasterize = [&](Point a, Point b, int16_t row, int16_t end) {
        TriangleEdge short_edge(a, b, row);
        for(; row <= end; ++row) {
            triangle_span(long_edge.x, short_edge.x, row, color);
            long_edge.advance();
            short_edge.advance();
        }
    };
    if(first < middle.y || middle.y == bottom.y) {
        const int16_t upper_end = middle.y == bottom.y ? middle.y : middle.y - 1;
        rasterize(top, middle, first, last < upper_end ? last : upper_end);
    }
    const int16_t lower_start = first < middle.y ? middle.y : first;
    if(middle.y != bottom.y && lower_start <= last)
        rasterize(middle, bottom, lower_start, last);
}
}

void Arduboy2Base::fillTriangle(int16_t x0, int16_t y0, int16_t x1, int16_t y1,
                                int16_t x2, int16_t y2, uint8_t color)
{
    with_shape_color(color, [&]<uint8_t ink>() {
        fillTriangle_impl<ink>(x0, y0, x1, y1, x2, y2);
    });
}

namespace {
template<uint8_t color>
void drawCircle_impl(int16_t cx, int16_t cy, uint8_t radius)
{
    if(!radius) {
        Arduboy2Base::drawPixel(cx, cy, color);
        return;
    }

    int16_t y = radius;
    int16_t error = 1 - y;
    for(int16_t x = 0; x <= y; ++x) {
        Arduboy2Base::drawPixel(cx + x, cy + y, color);
        Arduboy2Base::drawPixel(cx + x, cy - y, color);
        if(x) {
            Arduboy2Base::drawPixel(cx - x, cy + y, color);
            Arduboy2Base::drawPixel(cx - x, cy - y, color);
        }
        if(x != y) {
            Arduboy2Base::drawPixel(cx + y, cy + x, color);
            Arduboy2Base::drawPixel(cx - y, cy + x, color);
            if(x) {
                Arduboy2Base::drawPixel(cx + y, cy - x, color);
                Arduboy2Base::drawPixel(cx - y, cy - x, color);
            }
        }
        if(error >= 0)
            error -= 2 * --y;
        error += 2 * x + 3;
    }
}
}

void Arduboy2Base::drawCircle(int16_t cx, int16_t cy, uint8_t radius, uint8_t color)
{
    if(cx < -int16_t(radius) || cx >= WIDTH + radius ||
       cy < -int16_t(radius) || cy >= HEIGHT + radius)
        return;
    if(color <= WHITE && radius && radius <= sprite_radius_limit) {
        draw_shape_sprite(cx - radius, cy - radius, shape_sprite(circle_outlines, radius), 0, color);
        return;
    }
    with_shape_color(color > INVERT ? WHITE : color, [&]<uint8_t ink>() {
        drawCircle_impl<ink>(cx, cy, radius);
    });
}

void Arduboy2Base::fillCircle(int16_t cx, int16_t cy, uint8_t radius, uint8_t color)
{
    if(cx < -int16_t(radius) || cx >= WIDTH + radius ||
       cy < -int16_t(radius) || cy >= HEIGHT + radius)
        return;

    if(color <= WHITE && radius && radius <= sprite_radius_limit) {
        draw_shape_sprite(cx - radius, cy - radius, shape_sprite(filled_circles, radius), 0, color);
        return;
    }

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
