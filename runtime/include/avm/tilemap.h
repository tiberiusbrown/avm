//===--- tilemap.h - AVM tile map drawing ---------------------------------===//

#ifndef __AVM_TILEMAP_H
#define __AVM_TILEMAP_H

/** @file
 *  @brief Draw tile-map windows using a selected AVM sprite sheet.
 */

#include <stdbool.h>
#include <stdint.h>

/** @defgroup avm_tilemap_api Tile maps
 *  @ingroup avm_runtime
 *  Draw a window of map entries with the sprite sheet selected by avm_set_sprite().
 *
 * Entry `tiles[row * stride + col]` is the frame drawn at
 * `(x + col * width, y + row * height)`, using the selected sheet's tile size.
 * The result matches draws in row-major order up to the first row below the
 * framebuffer. Coordinate arithmetic wraps modulo 65536.
 *
 * The `avm_draw_tilemap_<mode>` variants use `uint16_t` entries, and the
 * `avm_draw_tilemap_u8_<mode>` variants use `uint8_t` entries. The `_skip`
 * suffix skips all-ones entries (`0xFFFF` or `0xFF`).
 * @{
 */

/** Blend modes shared by sprite and tile-map draws. */
typedef enum {
    AVM_DRAW_MODE_OVERWRITE = 0, /**< Replace both colors. */
    AVM_DRAW_MODE_PLUS_MASK = 1, /**< Replace pixels selected by a separate mask. */
    AVM_DRAW_MODE_SELF_MASKED = 2, /**< Set pixels selected by the image. */
    AVM_DRAW_MODE_ERASE = 3, /**< Clear pixels selected by the image. */
} avm_draw_mode_t;

/* Arguments of the __avm_draw_tilemap builtin: the grid dimensions share one
   word, and the flags hold the draw mode in the low byte. */
#define __AVM_TILEMAP_DIMS(cols, rows) \
    ((uint16_t)((uint16_t)(uint8_t)(rows) << 8 | (uint8_t)(cols)))
#define __AVM_TILEMAP_U16 0x0100u
#define __AVM_TILEMAP_SKIP 0x0200u
#define __AVM_TILEMAP_FLAGS(mode, tiles_u16, skip)    \
    ((uint16_t)((uint8_t)(mode) |                     \
                ((tiles_u16) ? __AVM_TILEMAP_U16 : 0) | \
                ((skip) ? __AVM_TILEMAP_SKIP : 0)))

#ifdef __cplusplus
extern "C" {
#endif

/** Draw a tile-map window with run-time selection of the entry type and drawing mode.
 *  @param x Left edge of the first tile in pixels.
 *  @param y Top edge of the first tile in pixels.
 *  @param tiles Ordinary pointer to the first map entry in RAM or the read-only flash window.
 *  @param cols Number of columns to draw.
 *  @param rows Number of rows to draw.
 *  @param stride Distance in entries between row starts. Negative values step backwards.
 *  @param mode Pixel operation for each tile.
 *  @param tiles_u16 Use `uint16_t` entries when true and `uint8_t` entries otherwise.
 *  @param skip_all_ones Skip the all-ones value for the selected entry type when true.
 */
static __inline__ void avm_draw_tilemap_ex(
    int16_t x,
    int16_t y,
    void const* tiles,
    uint8_t cols,
    uint8_t rows,
    int16_t stride,
    avm_draw_mode_t mode,
    bool tiles_u16,
    bool skip_all_ones)
{
    __avm_draw_tilemap(x, y, tiles, __AVM_TILEMAP_DIMS(cols, rows),
        (uint16_t)stride, __AVM_TILEMAP_FLAGS(mode, tiles_u16, skip_all_ones));
}

/* The named functions, one per mode, entry width and skip behavior. */
#define __AVM_TILEMAP_FUNCTION(name, entry, mode, tiles_u16, skip)    \
    static __inline__ void name(                                     \
        int16_t x,                                                   \
        int16_t y,                                                   \
        entry const* tiles,                                          \
        uint8_t cols,                                                \
        uint8_t rows,                                                \
        int16_t stride)                                              \
    {                                                                \
        __avm_draw_tilemap(x, y, tiles, __AVM_TILEMAP_DIMS(cols, rows), \
            (uint16_t)stride, __AVM_TILEMAP_FLAGS(mode, tiles_u16, skip)); \
    }
#define __AVM_TILEMAP_FAMILY(suffix, mode)                                       \
    __AVM_TILEMAP_FUNCTION(avm_draw_tilemap_##suffix, uint16_t, mode, 1, 0)      \
    __AVM_TILEMAP_FUNCTION(avm_draw_tilemap_##suffix##_skip, uint16_t, mode, 1, 1) \
    __AVM_TILEMAP_FUNCTION(avm_draw_tilemap_u8_##suffix, uint8_t, mode, 0, 0)    \
    __AVM_TILEMAP_FUNCTION(                                                      \
        avm_draw_tilemap_u8_##suffix##_skip, uint8_t, mode, 0, 1)

/** @name Named tile-map functions
 *  The name selects the draw mode, entry width, and whether to skip all-ones entries.
 *  @{
 */
/** Draw a tile-map window using the options in the function name.
 *  See avm_draw_tilemap_ex() for coordinates, map layout, and stride.
 */
__AVM_TILEMAP_FAMILY(overwrite, AVM_DRAW_MODE_OVERWRITE)
__AVM_TILEMAP_FAMILY(plus_mask, AVM_DRAW_MODE_PLUS_MASK)
__AVM_TILEMAP_FAMILY(self_masked, AVM_DRAW_MODE_SELF_MASKED)
__AVM_TILEMAP_FAMILY(erase, AVM_DRAW_MODE_ERASE)
/** @} */
/** @} */

#undef __AVM_TILEMAP_FAMILY
#undef __AVM_TILEMAP_FUNCTION

#ifdef __cplusplus
}
#endif

#endif /* __AVM_TILEMAP_H */
