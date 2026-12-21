#ifndef AVM_FRAMEBUFFER_H
#define AVM_FRAMEBUFFER_H

/** @file
 *  @brief Direct access to the game framebuffer.
 */

#ifdef __cplusplus
extern "C" {
#endif

/** The shared 128×64 monochrome framebuffer.
 *  Pixel `(x, y)` uses bit `y & 7` in byte `(y >> 3) * 128 + x`.
 *  @ingroup avm_display_api
 *  @see avm_display
 */
extern unsigned char __avm_framebuffer[1024];

#ifdef __cplusplus
}
#endif

#endif
