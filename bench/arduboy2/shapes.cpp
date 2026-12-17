#include "benchmark.h"

namespace {
enum class Shape { triangle, circle, rounded_rectangle, rectangle };

template<Shape shape, bool filled>
bool render_shapes()
{
    arduboy.clear();
    benchmark_break();
    // Eight nonoverlapping 32x32 cells. Vary dimensions within each workload.
    for(uint8_t i = 0; i < 8; ++i) {
        const int16_t x = (i & 3) * 32;
        const int16_t y = (i >> 2) * 32;
        const uint8_t w = 20 + (i & 3) * 2;
        const uint8_t h = 19 + (i >> 2) * 4;
        if(shape == Shape::triangle) {
            if(filled)
                arduboy.fillTriangle(x + 4, y + 4, x + w, y + 6, x + 13, y + h + 4);
            else
                arduboy.drawTriangle(x + 4, y + 4, x + w, y + 6, x + 13, y + h + 4);
        } else if(shape == Shape::circle) {
            if(filled)
                arduboy.fillCircle(x + 15, y + 15, 5 + i);
            else
                arduboy.drawCircle(x + 15, y + 15, 5 + i);
        } else if(shape == Shape::rounded_rectangle) {
            if(filled)
                arduboy.fillRoundRect(x + 3, y + 4, w, h, 3 + (i & 3));
            else
                arduboy.drawRoundRect(x + 3, y + 4, w, h, 3 + (i & 3));
        } else {
            if(filled)
                arduboy.fillRect(x + 3, y + 4, w, h);
            else
                arduboy.drawRect(x + 3, y + 4, w, h);
        }
    }
    benchmark_break();

    for(uint8_t i = 0; i < 8; ++i) {
        const uint8_t x = (i & 3) * 32;
        const uint8_t y = (i >> 2) * 32;
        const uint8_t edge_x = x + (shape == Shape::triangle ? 4 : 15);
        const uint8_t edge_y = y + (shape == Shape::circle ? 10 - i : 4);
        if(!arduboy.getPixel(edge_x, edge_y) || arduboy.getPixel(x, y) ||
           arduboy.getPixel(x + 15, y + 15) != filled)
            return false;
    }
    return true;
}
}

bool outline_triangles() { return render_shapes<Shape::triangle, false>(); }
bool filled_triangles() { return render_shapes<Shape::triangle, true>(); }
bool outline_circles() { return render_shapes<Shape::circle, false>(); }
bool filled_circles() { return render_shapes<Shape::circle, true>(); }
bool outline_rounded_rectangles() { return render_shapes<Shape::rounded_rectangle, false>(); }
bool filled_rounded_rectangles() { return render_shapes<Shape::rounded_rectangle, true>(); }
bool outline_rectangles() { return render_shapes<Shape::rectangle, false>(); }
bool filled_rectangles() { return render_shapes<Shape::rectangle, true>(); }
