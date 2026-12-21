#ifndef AVM_ARDUBOY2_BENCHMARK_H
#define AVM_ARDUBOY2_BENCHMARK_H

#ifndef AVM_BENCH_RUNTIME
#include <Arduboy2.h>
extern Arduboy2 arduboy;
#endif

#ifdef __AVM__
#include <avm.h>
// Benchmarks deliberately exercise the unaccelerated drawing paths.
#pragma clang diagnostic ignored "-Wuser-defined-warnings"
#endif

#ifdef AVM_BENCH_RUNTIME
struct Rect {
    int16_t x, y;
    uint8_t width, height;
};

inline bool benchmark_collide(Rect a, Rect b)
{
    return a.x < b.x + b.width && b.x < a.x + a.width &&
           a.y < b.y + b.height && b.y < a.y + a.height;
}
#else
constexpr auto benchmark_collide = static_cast<bool (*)(Rect, Rect)>(Arduboy2Base::collide);
#endif

inline void benchmark_clear()
{
#ifdef AVM_BENCH_RUNTIME
    avm_draw_filled_rect_black(0, 0, 128, 64);
#else
    arduboy.clear();
#endif
}

inline void benchmark_fill()
{
#ifdef AVM_BENCH_RUNTIME
    avm_draw_filled_rect_white(0, 0, 128, 64);
#else
    arduboy.fillScreen(WHITE);
#endif
}

inline bool benchmark_pixel(uint8_t x, uint8_t y)
{
#ifdef AVM_BENCH_RUNTIME
    return __avm_framebuffer[(y >> 3) * 128 + x] & (1u << (y & 7));
#else
    return arduboy.getPixel(x, y);
#endif
}

// Keep memory operations on their original side of the timing marker.
__attribute__((always_inline)) inline void benchmark_break()
{
#ifdef __AVM__
    asm volatile("" ::: "memory");
    avm_debug_break();
    asm volatile("" ::: "memory");
#else
    asm volatile("break" ::: "memory");
#endif
}

#endif
