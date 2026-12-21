//===--- pgmspace.h - AVM program-space convenience API -----------------===//

#ifndef __AVM_PGMSPACE_H
#define __AVM_PGMSPACE_H

/** @file
 *  @brief Declare, read, and copy explicit program-memory assets.
 */

/** @defgroup avm_flash_api Program memory
 *  @ingroup avm_runtime
 *  Objects declared with AVM_PROGMEM live in the 24-bit program address space.
 *  Keep the qualifier on pointers to those objects. For binary `_P` functions,
 *  the source or second input is in program memory. Copy and tokenization
 *  destinations must be writable ordinary memory.
 *  @{
 */

#include <stddef.h>
#include <stdint.h>

/** Declare a program-memory object or qualify the pointee of a program pointer. */
#define AVM_PROGMEM __attribute__((address_space(1)))
/** Compatibility spelling of AVM_PROGMEM. */
#define PROGMEM AVM_PROGMEM

/** Return a program-memory pointer to a string literal. */
#define AVM_PSTR(s) __builtin_avm_flash_string(s)
/** Compatibility spelling of AVM_PSTR(). */
#define PSTR(s) AVM_PSTR(s)
/** Arduino-style spelling of AVM_PSTR(). */
#define F(s) AVM_PSTR(s)

#ifdef __cplusplus
extern "C" {
#endif

/** Copy `size` bytes from program memory and return `dst`. */
void* memcpy_P(void* dst, void const AVM_PROGMEM* src, size_t size);
/** Compare `size` bytes with a program-memory byte range. */
int memcmp_P(void const* lhs, void const AVM_PROGMEM* rhs, size_t size);
/** Compare an ordinary string with a program-memory string. */
int strcmp_P(char const* lhs, char const AVM_PROGMEM* rhs);
/** Return the length of a program-memory string, excluding its terminator. */
size_t strlen_P(char const AVM_PROGMEM* str);
/** Copy up to `size` string bytes, padding the remaining bytes with zeros. */
char* strncpy_P(char* dst, char const AVM_PROGMEM* src, size_t size);
/** Append up to `size` source characters and a terminating zero. */
char* strncat_P(char* dst, char const AVM_PROGMEM* src, size_t size);
/** Copy a program-memory string including its terminator. */
char* strcpy_P(char* dst, char const AVM_PROGMEM* src);
/** Append a program-memory string, including its terminator, to `dst`. */
char* strcat_P(char* dst, char const AVM_PROGMEM* src);

// Unary searches return pointers in program memory. Binary _P functions
// keep their first input in RAM and read their second input from program memory.
/** Find the first occurrence of a byte in a program-memory range, or return null. */
const void AVM_PROGMEM* memchr_P(const void AVM_PROGMEM* src, int value, size_t size);
/** Find the first occurrence of a character in a program-memory string. */
const char AVM_PROGMEM* strchr_P(const char AVM_PROGMEM* str, int value);
/** Find the last occurrence of a character in a program-memory string. */
const char AVM_PROGMEM* strrchr_P(const char AVM_PROGMEM* str, int value);
/** Measure a program-memory string, scanning up to `size` bytes. */
size_t strnlen_P(const char AVM_PROGMEM* str, size_t size);
/** Compare up to `size` characters against a program-memory string. */
int strncmp_P(const char* lhs, const char AVM_PROGMEM* rhs, size_t size);
/** Find a substring using a program-memory needle. */
char* strstr_P(const char* str, const char AVM_PROGMEM* needle);
/** Find the first character matching a program-memory set. */
char* strpbrk_P(const char* str, const char AVM_PROGMEM* accept);
/** Measure the leading span of characters in a program-memory set. */
size_t strspn_P(const char* str, const char AVM_PROGMEM* accept);
/** Measure the leading span of characters outside a program-memory set. */
size_t strcspn_P(const char* str, const char AVM_PROGMEM* reject);
/** Tokenize a mutable string using delimiters in program memory. */
char* strtok_P(char* str, const char AVM_PROGMEM* delimiters);
/** Tokenize with program-memory delimiters and caller-owned tokenization state. */
char* strtok_rP(char* str, const char AVM_PROGMEM* delimiters, char** saveptr);

/** @} */

#ifdef __cplusplus
}
#endif

#if !defined(AVM_PGMSPACE_IMPLEMENTATION) && \
    !defined(AVM_STRING_NO_BUILTIN_MACROS)
#define memcpy_P(dst, src, size) __avm_memcpy_P((dst), (src), (size))
#define memcmp_P(lhs, rhs, size) __avm_memcmp_P((lhs), (rhs), (size))
#define strcmp_P(lhs, rhs) __avm_strcmp_P((lhs), (rhs))
#define strlen_P(str) __avm_strlen_P((str))
#define strncpy_P(dst, src, size) __avm_strncpy_P((dst), (src), (size))
#define strncat_P(dst, src, size) __avm_strncat_P((dst), (src), (size))
#define strcat_P(dst, src) strncat_P((dst), (src), SIZE_MAX)
#endif

#endif // __AVM_PGMSPACE_H
