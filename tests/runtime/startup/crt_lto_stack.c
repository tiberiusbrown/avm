#include <avm.h>

unsigned char crt_lto_read_frame(const unsigned char *frame, unsigned size);

__attribute__((noinline)) static unsigned char stack_helper(void) {
    unsigned char frame[48];
    frame[0] = 'H';
    frame[sizeof(frame) - 1] = 0;
    return crt_lto_read_frame(frame, sizeof(frame));
}

void setup(void) {}

void loop(void) {
    for (;;) {
        avm_debug_putc(stack_helper());
        avm_debug_putc('\n');
        __avm_debug_break();
    }
}
