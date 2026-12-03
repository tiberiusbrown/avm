#include <avm.h>
#include <stdlib.h>

extern volatile unsigned char crt_lto_setups;
static volatile unsigned char loops;

#ifdef CRT_SETUP_STORAGE
unsigned char crt_lto_read_frame(const unsigned char *frame, unsigned size);

__attribute__((noinline)) static void emit_loop_count(unsigned char count) {
    unsigned char frame[52];
    frame[0] = '0';
    frame[sizeof(frame) - 1] = count;
    avm_debug_putc(crt_lto_read_frame(frame, sizeof(frame)));
}
#endif

#ifdef CRT_PRESERVE_NONE
__attribute__((preserve_none))
#endif
#ifdef CRT_NOINLINE
__attribute__((noinline))
#endif
void loop(void) {
    unsigned char count = ++loops;
#ifdef CRT_SETUP_STORAGE
    emit_loop_count(count);
#else
    avm_debug_putc('0' + count);
#endif
    if (count < 3)
        return;
    if (crt_lto_setups != 1)
        avm_debug_putc('!');
    exit(0);
}
