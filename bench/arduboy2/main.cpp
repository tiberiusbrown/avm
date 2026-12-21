#include "benchmark.h"

#ifdef AVM_BENCH_RUNTIME
static_assert(AVM_BUTTON_R == 0x40 && AVM_BUTTON_A == 0x08,
              "The emulator trace uses the standard Arduboy2 button mask");
enum class DirectWork { logic, framebuffer, unavailable };
#else
Arduboy2 arduboy;
static_assert(RIGHT_BUTTON == 0x40 && A_BUTTON == 0x08,
              "The emulator trace uses the standard Arduboy2 button mask");
#endif

#define WORKLOAD(function, label, buttons, direct) bool function();
#include "workloads.inc"
#undef WORKLOAD

int main()
{
#ifndef __AVM__
    init();
#endif
#ifndef AVM_BENCH_RUNTIME
    arduboy.boot();
#endif

    // Adjacent markers calibrate the instrumentation for each executable.
    benchmark_break();
    benchmark_break();

#ifdef AVM_BENCH_RUNTIME
#define WORKLOAD(function, label, buttons, direct)              \
    if constexpr (DirectWork::direct != DirectWork::unavailable) { \
        if(!function()) return 1;                               \
    }
#else
#define WORKLOAD(function, label, buttons, direct) if(!function()) return 1;
#endif
#include "workloads.inc"
#undef WORKLOAD

    // The host requires this marker after every workload has checked its result.
    benchmark_break();
    return 0;
}
