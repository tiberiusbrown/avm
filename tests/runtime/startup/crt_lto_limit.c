#include <avm.h>

static volatile unsigned char index_byte;

void setup(void) {}

#ifndef CRT_OVERSIZED_FRAME
__attribute__((noinline))
#endif
static void emit_limit(void) {
    avm_debug_putc('L');
    avm_debug_putc('\n');
    __avm_debug_break();
}

void loop(void) {
    volatile unsigned char frame[CRT_FRAME_BYTES];
    unsigned char index = index_byte;
    if (index < sizeof(frame))
        frame[index] = index;
    emit_limit();
}
