#include "benchmark.h"

Arduboy2 arduboy;

static_assert(RIGHT_BUTTON == 0x40 && A_BUTTON == 0x08,
              "The emulator trace uses the standard Arduboy2 button mask");

#define WORKLOAD(function, label, buttons) bool function();
#include "workloads.inc"
#undef WORKLOAD

extern "C" int main()
{
#ifndef __AVM__
    init();
#endif
    arduboy.boot();

    // Adjacent markers calibrate the instrumentation for each executable.
    benchmark_break();
    benchmark_break();

#define WORKLOAD(function, label, buttons) if(!function()) return 1;
#include "workloads.inc"
#undef WORKLOAD

    // The host requires this marker after every workload has checked its result.
    benchmark_break();
    return 0;
}
