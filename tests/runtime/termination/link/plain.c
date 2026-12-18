#include <stdlib.h>
static void f(void) { __asm__ volatile(""); } /* empty handlers are deleted */
int main(void) { return atexit(f); }
