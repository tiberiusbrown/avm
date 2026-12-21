#include "benchmark.h"

namespace {
enum class Shape { triangle, circle, rounded_rectangle, rectangle };

template<Shape shape, bool filled>
bool render_shapes()
{
    benchmark_clear();
    benchmark_break();
    // Eight nonoverlapping 32x32 cells. Vary dimensions within each workload.
    for(uint8_t i = 0; i < 8; ++i) {
        const int16_t x = (i & 3) * 32;
        const int16_t y = (i >> 2) * 32;
        const uint8_t w = 20 + (i & 3) * 2;
        const uint8_t h = 19 + (i >> 2) * 4;
#ifdef AVM_BENCH_RUNTIME
        static_assert(shape == Shape::rectangle);
        if(filled) {
            avm_draw_filled_rect_white(x + 3, y + 4, w, h);
        } else {
            avm_draw_filled_rect_white(x + 3, y + 4, w, 1);
            avm_draw_filled_rect_white(x + 3, y + h + 3, w, 1);
            avm_draw_filled_rect_white(x + 3, y + 5, 1, h - 2);
            avm_draw_filled_rect_white(x + w + 2, y + 5, 1, h - 2);
        }
#else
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
#endif
    }
    benchmark_break();

    for(uint8_t i = 0; i < 8; ++i) {
        const uint8_t x = (i & 3) * 32;
        const uint8_t y = (i >> 2) * 32;
        const uint8_t edge_x = x + (shape == Shape::triangle ? 4 : 15);
        const uint8_t edge_y = y + (shape == Shape::circle ? 10 - i : 4);
        if(!benchmark_pixel(edge_x, edge_y) || benchmark_pixel(x, y) ||
           benchmark_pixel(x + 15, y + 15) != filled)
            return false;
    }
    return true;
}
}

#ifndef AVM_BENCH_RUNTIME
bool outline_triangles() { return render_shapes<Shape::triangle, false>(); }
bool filled_triangles() { return render_shapes<Shape::triangle, true>(); }
bool outline_circles() { return render_shapes<Shape::circle, false>(); }
bool filled_circles() { return render_shapes<Shape::circle, true>(); }
bool outline_rounded_rectangles() { return render_shapes<Shape::rounded_rectangle, false>(); }
bool filled_rounded_rectangles() { return render_shapes<Shape::rounded_rectangle, true>(); }
#endif
bool outline_rectangles() { return render_shapes<Shape::rectangle, false>(); }
bool filled_rectangles() { return render_shapes<Shape::rectangle, true>(); }

#ifndef AVM_BENCH_RUNTIME
bool lines()
{
    arduboy.clear();
    benchmark_break();
    for(uint8_t row = 0; row < 4; ++row) {
        const int16_t y = row * 16;
        arduboy.drawLine(3, y + 4, 28, y + 4);
        arduboy.drawLine(37, y + 2, 37, y + 14);
        arduboy.drawLine(67, y + 2, 92, y + 13);
        arduboy.drawLine(104, y + 14, 99, y + 2);
    }
    benchmark_break();
    for(uint8_t row = 0; row < 4; ++row) {
        const uint8_t y = row * 16;
        if(!arduboy.getPixel(16, y + 4) || !arduboy.getPixel(37, y + 8) ||
           !arduboy.getPixel(67, y + 2) || !arduboy.getPixel(92, y + 13) ||
           !arduboy.getPixel(99, y + 2) || !arduboy.getPixel(104, y + 14) ||
           arduboy.getPixel(64, y))
            return false;
    }
    return true;
}
#endif
