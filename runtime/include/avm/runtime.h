#ifndef AVM_RUNTIME_H
#define AVM_RUNTIME_H

/** @file
 *  @brief Guest termination.
 */

#ifdef __cplusplus
extern "C" {
#endif

/** Halt the guest immediately without running normal termination callbacks.
 *  @ingroup avm_runtime
 */
__attribute__((noreturn)) void avm_halt(void);

#ifdef __cplusplus
} // extern "C"
#endif

#endif // AVM_RUNTIME_H
