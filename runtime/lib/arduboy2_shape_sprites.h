#ifndef AVM_ARDUBOY2_SHAPE_SPRITES_H
#define AVM_ARDUBOY2_SHAPE_SPRITES_H

namespace arduboy2_shapes {
// Walk one octant of a midpoint circle. Closing an outer column reports its
// greatest extent, so filled corners visit each column once.
template<class Inner, class Outer>
constexpr void walk_corner(uint8_t radius, Inner inner, Outer outer)
{
    int16_t x = 0, y = radius;
    int16_t error = 1 - y;
    while(x < y) {
        if(error >= 0) {
            outer(y, x);
            error -= 2 * --y;
        }
        ++x;
        error += 2 * x + 1;
        if(x <= y)
            inner(x, y);
    }
}

constexpr uint16_t frame_size(uint8_t size)
{
    return size * ((size + 7u) / 8);
}

constexpr uint16_t bank_size(bool corner)
{
    uint16_t size = 0;
    for(uint8_t r = 1; r <= sprite_radius_limit; ++r)
        size += 2 + (corner ? 4 * frame_size(r) : frame_size(2 * r + 1));
    return size;
}

template<bool corner>
struct SpriteBank {
    uint16_t offsets[sprite_radius_limit];
    uint8_t bytes[bank_size(corner)];
};

template<bool corner, bool filled>
constexpr SpriteBank<corner> make_sprites()
{
    SpriteBank<corner> bank{};
    uint16_t next = 0;
    for(uint8_t r = 1; r <= sprite_radius_limit; ++r) {
        const uint8_t size = corner ? r : 2 * r + 1;
        const uint16_t stride = frame_size(size);
        bank.offsets[r - 1] = next;
        bank.bytes[next++] = size;
        bank.bytes[next++] = size;
        auto pixel = [&](uint8_t frame, uint8_t x, uint8_t y) {
            bank.bytes[next + frame * stride + (y / 8) * size + x] |= 1u << (y & 7);
        };

        if constexpr(corner) {
            auto quadrants = [&](uint8_t x, uint8_t y) {
                pixel(0, r - x, r - y);
                pixel(1, x - 1, r - y);
                pixel(2, r - x, y - 1);
                pixel(3, x - 1, y - 1);
            };
            if constexpr(filled) {
                auto column = [&](int16_t x, int16_t extent) {
                    for(uint8_t y = 1; y <= extent; ++y)
                        quadrants(x, y);
                };
                walk_corner(r, column, column);
            } else {
                walk_corner(r, [&](int16_t x, int16_t y) {
                    quadrants(x, y);
                    quadrants(y, x);
                }, [](int16_t, int16_t) {});
            }
        } else if constexpr(filled) {
            for(int16_t y = -r; y <= r; ++y)
                for(int16_t x = -r; x <= r; ++x)
                    if(x * x + y * y <= r * r)
                        pixel(0, r + x, r + y);
        } else {
            int16_t y = r;
            int16_t error = 1 - y;
            for(int16_t x = 0; x <= y; ++x) {
                pixel(0, r + x, r + y);
                pixel(0, r - x, r + y);
                pixel(0, r + x, r - y);
                pixel(0, r - x, r - y);
                pixel(0, r + y, r + x);
                pixel(0, r - y, r + x);
                pixel(0, r + y, r - x);
                pixel(0, r - y, r - x);
                if(error >= 0)
                    error -= 2 * --y;
                error += 2 * x + 3;
            }
        }
        next += (corner ? 4 : 1) * stride;
    }
    return bank;
}

constexpr SpriteBank<false> PROGMEM circle_outlines = make_sprites<false, false>();
constexpr SpriteBank<false> PROGMEM filled_circles = make_sprites<false, true>();
constexpr SpriteBank<true> PROGMEM corner_outlines = make_sprites<true, false>();
constexpr SpriteBank<true> PROGMEM filled_corners = make_sprites<true, true>();
}

#endif
