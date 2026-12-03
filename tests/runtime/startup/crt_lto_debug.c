#include <avm.h>

/* With a small code section, the two AVM address spaces overlap near _start. */
static const unsigned char flash_window[2048] = {'S'};
static volatile unsigned char flash_offset;

void setup(void) {
    const volatile unsigned char *bytes = flash_window;
    __avm_debug_putc(bytes[flash_offset]);
}

void loop(void) {
    __avm_debug_putc('L');
    __avm_debug_break();
}
