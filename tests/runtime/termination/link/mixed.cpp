#include <stdlib.h>
struct G { ~G(); };
G::~G() { asm volatile("" : : "r"(this) : "memory"); }
G g;
// An empty handler would be deleted along with its registration.
int main() { return atexit(+[]{ asm volatile(""); }); }
