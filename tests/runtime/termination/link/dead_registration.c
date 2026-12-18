#include <stdlib.h>
static void f(void) { __asm__ volatile(""); } /* empty handlers are deleted */
void dead(void) { atexit(f); }
int main(void) { return 0; }
