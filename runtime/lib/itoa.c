#include <stdlib.h>

/* Digits are produced least significant first and then reversed in place. */
static void reverse(char *first, char *last)
{
    while(first < --last) {
        const char swap = *first;
        *first++ = *last;
        *last = swap;
    }
}

/* Instantiate at each ABI width so itoa keeps 16-bit division. */
#define DEFINE_CONVERSION(name, type) \
char *name(type value, char *str, int radix) \
{ \
    char *out = str; \
    if(radix >= 2 && radix <= 36) { \
        unsigned type magnitude = (unsigned type)value; \
        if(radix == 10 && value < 0) { \
            *out++ = '-'; \
            magnitude = 0 - magnitude; \
        } \
        char *const digits = out; \
        do { \
            const unsigned type quotient = magnitude / (unsigned int)radix; \
            const unsigned int digit = (unsigned int)magnitude - \
                (unsigned int)quotient * (unsigned int)radix; \
            *out++ = (char)(digit < 10 ? '0' + digit : 'a' - 10 + digit); \
            magnitude = quotient; \
        } while(magnitude); \
        reverse(digits, out); \
    } \
    *out = '\0'; \
    return str; \
}

DEFINE_CONVERSION(itoa, int)
DEFINE_CONVERSION(ltoa, long)
