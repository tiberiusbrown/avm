#include <avm.h>
#include <avm/runtime.h>
#include <stdlib.h>

void crt_lto_escape(int (*entry)(void));

static void terminate(void) {
    avm_debug_putc('T');
}

#ifdef CRT_ESCAPE_ENTRY
int main(void);
#endif

__attribute__((constructor)) static void construct(void) {
#ifdef CRT_ESCAPE_ENTRY
    crt_lto_escape(main);
#endif
    if (atexit(terminate) != 0)
        abort();
    avm_debug_putc('C');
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
int main(void) {
    __avm_debug_putc('M');
    return 0;
}
