#include "benchmark.h"

namespace {
volatile uint8_t input_result;
volatile uint16_t logic_result;
volatile float platform_float_result;
volatile uint8_t start_x = 30;

struct Actor {
    int16_t x, y;
    int8_t dx, dy;
};
}

bool button_press()
{
#ifdef AVM_BENCH_RUNTIME
    avm_poll_buttons();
    benchmark_break();
    avm_poll_buttons();
    uint8_t actions = 0;
    if(avm_pressed(AVM_BUTTON_R) && avm_not_pressed(AVM_BUTTON_L))
        actions |= 1;
    if(avm_just_pressed(AVM_BUTTON_A) && avm_any_pressed(AVM_BUTTON_A | AVM_BUTTON_B))
        actions |= 2;
    input_result = actions | (avm_buttons() == (AVM_BUTTON_R | AVM_BUTTON_A) ? 4 : 0);
#else
    arduboy.pollButtons();
    benchmark_break();
    arduboy.pollButtons();
    uint8_t actions = 0;
    if(arduboy.pressed(RIGHT_BUTTON) && arduboy.notPressed(LEFT_BUTTON))
        actions |= 1;
    if(arduboy.justPressed(A_BUTTON) && arduboy.anyPressed(A_BUTTON | B_BUTTON))
        actions |= 2;
    input_result = actions | (arduboy.buttonsState() == (RIGHT_BUTTON | A_BUTTON) ? 4 : 0);
#endif
    benchmark_break();
    return input_result == 7;
}

bool button_release()
{
    // The preceding input case leaves the last polled sample pressed.
    benchmark_break();
#ifdef AVM_BENCH_RUNTIME
    avm_poll_buttons();
    input_result = (avm_just_released(AVM_BUTTON_A) ? 1 : 0) |
                   (avm_just_released(AVM_BUTTON_R) ? 2 : 0) |
                   (avm_not_pressed(AVM_BUTTON_A | AVM_BUTTON_R) ? 4 : 0);
#else
    arduboy.pollButtons();
    input_result = (arduboy.justReleased(A_BUTTON) ? 1 : 0) |
                   (arduboy.justReleased(RIGHT_BUTTON) ? 2 : 0) |
                   (arduboy.notPressed(A_BUTTON | RIGHT_BUTTON) ? 4 : 0);
#endif
    benchmark_break();
    return input_result == 7;
}

bool enemy_turn()
{
    Actor enemies[10];
    for(uint8_t i = 0; i < 10; ++i)
        enemies[i] = Actor{int16_t(start_x + 4 * i), int16_t(21 + (i & 3) * 5), 0, 0};
    const Rect player(50, 30, 8, 8);
    benchmark_break();
    uint16_t hits = 0;
    for(uint8_t turn = 0; turn < 6; ++turn) {
        for(auto &enemy : enemies) {
            enemy.x += enemy.x < player.x ? 1 : -1;
            enemy.y += enemy.y < player.y ? 1 : -1;
            if(benchmark_collide(Rect(enemy.x, enemy.y, 5, 5), player))
                ++hits;
        }
    }
    logic_result = hits + enemies[0].x;
    benchmark_break();
    return logic_result == 61;
}

bool platform_physics()
{
    // Coordinates and velocities use six fractional bits (1 pixel = 64).
    int16_t x = int16_t(start_x) * 64, y = 42 * 64;
    int16_t vx = 108, vy = -250;
    const Rect platform(0, 49, 128, 8);
    benchmark_break();
    for(uint8_t tick = 0; tick < 24; ++tick) {
        x += vx;
        y += vy;
        vy += 34;
        vx -= vx > 24 ? 3 : 0;
        if(vy > 0 && benchmark_collide(Rect(x / 64, y / 64, 6, 7), platform)) {
            y = (platform.y - 7) * 64;
            vy = 0;
        }
    }
    logic_result = uint16_t(x + y);
    benchmark_break();
    return logic_result == 6406;
}

bool platform_physics_float()
{
    // Express the fixed-point case in pixels. The six-bit fractions are
    // exactly representable in binary32.
    float x = start_x, y = 42.0f;
    float vx = 108.0f / 64.0f, vy = -250.0f / 64.0f;
    const Rect platform(0, 49, 128, 8);
    benchmark_break();
    for(uint8_t tick = 0; tick < 24; ++tick) {
        x += vx;
        y += vy;
        vy += 34.0f / 64.0f;
        vx -= vx > 24.0f / 64.0f ? 3.0f / 64.0f : 0.0f;
        if(vy > 0 && benchmark_collide(Rect(int16_t(x), int16_t(y), 6, 7), platform)) {
            y = platform.y - 7;
            vy = 0;
        }
    }
    platform_float_result = x + y;
    benchmark_break();
    return platform_float_result == 6406.0f / 64.0f;
}

bool particle_update()
{
    Actor particles[24];
    for(uint8_t i = 0; i < 24; ++i)
        particles[i] = Actor{int16_t(start_x + i / 4), int16_t(20 + i % 5),
                             int8_t(i % 7 - 3), int8_t(i % 5 - 4)};
    benchmark_clear();
    benchmark_break();
    for(auto &particle : particles) {
        particle.x += particle.dx;
        particle.y += ++particle.dy;
#ifdef AVM_BENCH_RUNTIME
        avm_draw_filled_rect_white(particle.x, particle.y, 1, 1);
#else
        arduboy.drawPixel(particle.x, particle.y);
#endif
    }
    benchmark_break();
    return benchmark_pixel(27, 17) && !benchmark_pixel(0, 0);
}
