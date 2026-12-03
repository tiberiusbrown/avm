#include <avm.h>

#ifdef CRT_PRESERVE_NONE
__attribute__((preserve_none))
#endif
#ifdef CRT_NOINLINE
__attribute__((noinline))
#endif
int avm_test_main(void) {
    avm_debug_putc('H');
    return 0;
}
