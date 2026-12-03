#include <avm.h>
#include <avm/runtime.h>
#include <stdlib.h>

volatile unsigned char crt_lto_setups;
unsigned char crt_lto_read_frame(const unsigned char *frame, unsigned size);
extern const unsigned char __avm_crt_termination_phase[2];

static void terminate(void) {
    avm_debug_putc('T');
}

void avm_halt(void) {
    avm_debug_putc('\n');
    __avm_debug_break();
    for (;;) {}
}

#ifdef CRT_PRESERVE_NONE
__attribute__((preserve_none))
#endif
#ifdef CRT_NOINLINE
__attribute__((noinline))
#endif
void setup(void) {
#ifdef CRT_SETUP_STORAGE
    unsigned char frame[46];
    uintptr_t phase = (uintptr_t)__avm_crt_termination_phase;
    uintptr_t frame_start = (uintptr_t)frame;
    if (frame_start < phase + 2 && phase < frame_start + sizeof(frame))
        abort();
    frame[0] = 'S';
    frame[sizeof(frame) - 1] = 0;
#endif
    if (atexit(terminate) != 0)
        abort();
#ifdef CRT_SETUP_STORAGE
    avm_debug_putc(crt_lto_read_frame(frame, sizeof(frame)));
#else
    avm_debug_putc('S');
#endif
    ++crt_lto_setups;
}
