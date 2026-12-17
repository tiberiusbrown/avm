#ifndef AVM_ARDUBOY2_BENCHMARK_H
#define AVM_ARDUBOY2_BENCHMARK_H

#include <Arduboy2.h>

#ifdef __AVM__
#include <avm.h>
// Benchmarks deliberately exercise the unaccelerated drawing paths.
#pragma clang diagnostic ignored "-Wuser-defined-warnings"
#endif

extern Arduboy2 arduboy;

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
