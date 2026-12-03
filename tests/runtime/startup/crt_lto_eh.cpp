#include <avm.h>
#include <avm/runtime.h>
#include <cstdlib>

namespace {
struct Cleanup {
    ~Cleanup() { avm_debug_putc('D'); }
};

volatile int exception_value = 3;

__attribute__((noinline)) void raise() {
    if (int value = exception_value)
        throw value;
}

void done() {
    avm_debug_putc('T');
}
}

extern "C" void setup(void) {}

extern "C" void avm_halt(void) {
    avm_debug_putc('\n');
    __avm_debug_break();
    for (;;) {}
}

extern "C"
#ifdef CRT_NOINLINE
__attribute__((noinline))
#endif
void loop(void) {
    try {
        Cleanup cleanup;
        raise();
    } catch (int value) {
        avm_debug_putc('0' + value);
    }
    if (std::atexit(done) != 0)
        std::abort();
    // Keep a normal return path so the ordinary inliner can evaluate the
    // cost of inlining into the recurring loop in _start.
    if (avm_millis() != 65535)
        std::exit(0);
}
