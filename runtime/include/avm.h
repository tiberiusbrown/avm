#ifndef _AVM_RUNTIME_AVM_H
#define _AVM_RUNTIME_AVM_H

/** @file
 *  @brief Core AVM game APIs and includes for audio, tile maps, and flash data.
 */

/** @defgroup avm_runtime Runtime API
 *  The native C and C++ game interface. Include `<avm.h>` for the core API.
 *  See the [runtime guide](../README.md) for examples and memory limits.
 */

#include <stdarg.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#include <avm/framebuffer.h>
#include <avm/audio.h>
#include <avm/pgmspace.h>
#include <avm/tilemap.h>
#include <avm/tones.h>

#define AVM_SYS_INLINE static __inline__

#ifdef __cplusplus
#define AVM_CONSTANT constexpr
extern "C" {
#else
#define AVM_CONSTANT static const
#endif

/** @defgroup avm_debug_api Debug output
 *  @ingroup avm_runtime
 *  Write diagnostics to the debug stream or stop in the debugger.
 *  @{
 */

/** Write one byte to the debug stream. */
AVM_SYS_INLINE void avm_debug_putc(uint8_t value)
{
    __avm_debug_putc(value);
}

/** Write formatted diagnostics from a `va_list` and an ordinary format string.
 *  @return Bytes emitted, or -1 on an invalid format or count overflow.
 *  @see avm_debug_printfv_P
 */
AVM_SYS_INLINE int16_t avm_debug_printfv(char const* fmt, va_list args)
{
    return __avm_debug_printfv(fmt, args);
}

#define avm_debug_printf __avm_debug_printf

/** Write formatted diagnostics using a program-memory format string.
 *  @return Bytes emitted, or -1 on an invalid format or count overflow.
 */
AVM_SYS_INLINE int16_t avm_debug_printfv_P(char const AVM_PROGMEM* fmt, va_list args)
{
    return __avm_debug_printfv_P(fmt, args);
}

/** Format variadic arguments directly to the debug stream using a flash format.
 *  Returns the emitted byte count or -1 on error. Use `%S` for a program-memory
 *  string argument and `%s` for an ordinary string, with either format type.
 */
#define avm_debug_printf_P __avm_debug_printf_P

/** Request a debugger stop at this point in guest execution. */
AVM_SYS_INLINE void avm_debug_break(void)
{
    __avm_debug_break();
}

/** @} */

/** @defgroup avm_timing_api Timing and frame pacing
 *  @ingroup avm_runtime
 *  Configure a frame interval, then wait or poll for each frame.
 *  @{
 */

/** Return elapsed milliseconds since startup modulo 2^16. */
AVM_SYS_INLINE uint16_t avm_millis(void)
{
    return __avm_millis();
}

/** Return elapsed milliseconds since startup modulo 2^32. */
AVM_SYS_INLINE uint32_t avm_millis32(void)
{
    return __avm_millis32();
}

/** Set the frame interval to `1000 / rate_hz` whole milliseconds.
 *  @param rate_hz Rate in hertz. Values below 4 are treated as 4 Hz.
 */
void avm_set_frame_rate(uint8_t rate_hz);

/** Set the frame interval in milliseconds. Zero removes the wait. */
void avm_set_frame_duration(uint8_t duration_ms);

/** Start a frame if it is due. While waiting, a call can idle for one tick.
 *  @return True when a new frame starts.
 */
bool avm_next_frame();

/** Wait for the next frame and record its start time. */
void avm_wait_frame(void);

/** @} */

/** @defgroup avm_display_api Display and framebuffer
 *  @ingroup avm_runtime
 *  Draw into the 128×64 monochrome framebuffer, then present it on the OLED.
 *  @{
 */

/** Pass to avm_display() to clear the framebuffer after transfer. */
AVM_CONSTANT bool AVM_CLEAR_BUFFER = true;
/** Unknown display controller. */
AVM_CONSTANT uint8_t AVM_DISPLAY_UNKNOWN = 0;
/** SSD1306 display controller. */
AVM_CONSTANT uint8_t AVM_DISPLAY_SSD1306 = 1;
/** SSD1309 display controller. */
AVM_CONSTANT uint8_t AVM_DISPLAY_SSD1309 = 2;
/** SH1106 display controller. */
AVM_CONSTANT uint8_t AVM_DISPLAY_SH1106 = 3;

/** Return the configured logical display width in pixels. */
AVM_SYS_INLINE uint16_t avm_get_system_width(void)
{
    return __avm_get_system_width();
}

/** Return the configured logical display height in pixels. */
AVM_SYS_INLINE uint16_t avm_get_system_height(void)
{
    return __avm_get_system_height();
}

/** Return the configured controller as an `AVM_DISPLAY_*` value. */
AVM_SYS_INLINE uint8_t avm_get_system_display_type(void)
{
    return __avm_get_system_display_type();
}

/** Send raw command and parameter bytes to the configured OLED controller.
 *  The transfer blocks until complete. Preserve or restore the controller
 *  settings needed by avm_display().
 *  @param cmd Buffer in RAM.
 *  @param n Number of bytes. Zero performs no transfer.
 */
AVM_SYS_INLINE void avm_send_display_command(uint8_t const* cmd, size_t n)
{
    __avm_send_display_command(cmd, n);
}

/** Transfer the complete framebuffer to the OLED.
 *  @param clear Pass AVM_CLEAR_BUFFER to zero the buffer after presenting, or
 *  `false` to retain it for the next draw.
 */
AVM_SYS_INLINE void avm_display(bool clear)
{
    __avm_display(clear);
}

/** @} */

/** @defgroup avm_sprite_api Sprites
 *  @ingroup avm_runtime
 *  A flash sprite sheet starts with its byte-sized width and height, followed
 *  by packed frames numbered from zero. Pixels are stored in eight-row pages,
 *  with one byte per column. Coordinates refer to the top left and are clipped
 *  to the framebuffer. Each requested frame must be present in the sheet.
 *  @{
 */

/** Draw a frame from a program-memory sheet, replacing both pixel colors. */
AVM_SYS_INLINE void avm_draw_sprite_overwrite(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_overwrite(x, y, sprite, frame);
}

/** Draw a frame using interleaved image and mask bytes.
 *  A set mask bit selects the corresponding image bit. Every set image bit
 *  must have its mask bit set. Final-page padding in both planes must be zero.
 */
AVM_SYS_INLINE void avm_draw_sprite_plus_mask(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_plus_mask(x, y, sprite, frame);
}

/** Set the pixels selected by a frame's image bits.
 *  Final-page padding must be zero.
 */
AVM_SYS_INLINE void avm_draw_sprite_self_masked(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_self_masked(x, y, sprite, frame);
}

/** Clear the pixels selected by a frame's image bits.
 *  Final-page padding must be zero.
 */
AVM_SYS_INLINE void avm_draw_sprite_erase(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_erase(x, y, sprite, frame);
}

/** Read a program-memory sheet's header and select it for later draws. */
AVM_SYS_INLINE void avm_set_sprite(void const AVM_PROGMEM *sprite)
{
    __avm_set_sprite(sprite);
}

/** Draw a frame from the selected sheet in overwrite mode. */
AVM_SYS_INLINE void avm_draw_overwrite(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_overwrite(x, y, frame);
}

/** Draw an interleaved image-and-mask frame from the selected sheet. */
AVM_SYS_INLINE void avm_draw_plus_mask(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_plus_mask(x, y, frame);
}

/** Set pixels from a frame in the selected sheet. */
AVM_SYS_INLINE void avm_draw_self_masked(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_self_masked(x, y, frame);
}

/** Clear pixels from a frame in the selected sheet. */
AVM_SYS_INLINE void avm_draw_erase(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_erase(x, y, frame);
}

/** @} */

/** Set pixels in a clipped rectangle. Empty or offscreen rectangles do nothing.
 *  @ingroup avm_display_api
 *  @param x Left edge in pixels.
 *  @param y Top edge in pixels.
 *  @param width Width in pixels.
 *  @param height Height in pixels.
 */
AVM_SYS_INLINE void avm_draw_filled_rect_white(
    int16_t x,
    int16_t y,
    uint8_t width,
    uint8_t height)
{
    __avm_draw_filled_rect_white(x, y, width, height);
}

/** Clear pixels in a clipped rectangle.
 *  @ingroup avm_display_api
 *  @see avm_draw_filled_rect_white
 */
AVM_SYS_INLINE void avm_draw_filled_rect_black(
    int16_t x,
    int16_t y,
    uint8_t width,
    uint8_t height)
{
    __avm_draw_filled_rect_black(x, y, width, height);
}

/** @defgroup avm_input_api Buttons
 *  @ingroup avm_runtime
 *  Use a live sample for held buttons. Call avm_poll_buttons() once per frame
 *  before checking button transitions.
 *  @{
 */

/** A button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_A = (1 << 3);
/** B button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_B = (1 << 2);
/** Up button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_U = (1 << 7);
/** Down button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_D = (1 << 4);
/** Left button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_L = (1 << 5);
/** Right button mask. */
AVM_CONSTANT uint8_t AVM_BUTTON_R = (1 << 6);

/** Sample the current button mask. A set bit denotes a held button. */
AVM_SYS_INLINE uint8_t avm_buttons(void)
{
    return __avm_buttons();
}

/** Test whether every button in the mask is currently held. */
AVM_SYS_INLINE bool avm_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) == buttons;
}
/** Test whether any button in the mask is currently held. */
AVM_SYS_INLINE bool avm_any_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) != 0;
}
/** Test whether all buttons in the mask are currently released. */
AVM_SYS_INLINE bool avm_not_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) == 0;
}

/** Update the previous and current samples used for transition checks. */
void avm_poll_buttons(void);
/** Test for a released-to-held transition since the previous poll. Pass one button bit. */
bool avm_just_pressed(uint8_t button);
/** Test for a held-to-released transition since the previous poll. Pass one button bit. */
bool avm_just_released(uint8_t button);

/** @} */

/** Sleep until the next millisecond clock tick.
 *  @ingroup avm_timing_api
 */
AVM_SYS_INLINE void avm_idle(void)
{
    __avm_idle();
}

/** @defgroup avm_random_api Random numbers
 *  @ingroup avm_runtime
 *  The game generator shares its state with C `rand()` and `srand()`.
 *  @{
 */

/** Sample a seed from the device and return it without reseeding the generator. */
AVM_SYS_INLINE uint16_t avm_generate_random_seed(void)
{
    return __avm_generate_random_seed();
}

/** Seed the generator for a repeatable sequence. A zero seed maps to a nonzero seed. */
void avm_set_random_seed(uint16_t seed);
/** Seed the generator with a new device sample. */
void avm_init_random_seed(void);
/** Advance the generator and return its next 16-bit result. */
uint16_t avm_random(void);

/** @} */

/** @defgroup avm_save_api Persistent saves
 *  @ingroup avm_runtime
 *  Store game data in its FX save sector. Pass a nonempty buffer entirely
 *  within guest RAM. Keep the record size stable across compatible versions.
 *  @{
 */

/** Write a record and wait for the flash operation to finish.
 *  @param buffer Record to write.
 *  @param size Record length in bytes.
 */
AVM_SYS_INLINE void avm_save(const void *buffer, size_t size)
{
    __avm_save(buffer, size);
}

/** Load the newest complete record of the requested size.
 *  @return True when loaded. On failure, the buffer remains unchanged.
 */
AVM_SYS_INLINE bool avm_load(void *buffer, size_t size)
{
    return __avm_load(buffer, size);
}

/** Test whether the first save header matches a record size in bytes.
 *  Use avm_load() to check whether a complete record can be restored.
 */
AVM_SYS_INLINE bool avm_save_exists(size_t size)
{
    return __avm_save_exists(size);
}

/** @} */

/** @defgroup avm_text_api Text and fonts
 *  @ingroup avm_runtime
 *  Select a font before drawing. Text positions use a baseline in pixels.
 *  A newline resets x to its starting position and advances one line height.
 *  @{
 */

/** Packed seven-byte glyph record in a program-memory font. */
typedef struct __attribute__((packed)) {
  uint8_t h; /**< Glyph height in pixels. */
  int8_t  yoff; /**< Top edge relative to the baseline. */
  uint8_t w; /**< Glyph width in pixels. */
  int8_t  xoff; /**< Left edge relative to the cursor. */
  uint8_t image_offset[2]; /**< Little-endian offset from the glyph-table base, `font + 3`. */
  uint8_t xadv; /**< Horizontal cursor advance in pixels. */
} avm_font_glyph_t;

/** Three-byte font header followed by glyph records and page-major images. */
typedef struct __attribute__((packed)) {
  uint8_t line_height; /**< Baseline advance for a newline, in pixels. */
  uint8_t glyph_first; /**< First character code. */
  uint8_t num_glyphs; /**< Number of consecutive glyph records. */
  uint8_t data[]; /**< Glyph table followed by image data. */
} avm_font_t;

/* Built-in fonts, including the ABC font collection. */
extern uint8_t const AVM_PROGMEM _avm_font_5x7_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_br4_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_br5_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_br5d_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_br5n_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_adafruit_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_bangalor_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_berkelium1541_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_berkelium64_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_birchleaf_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_blackletter_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_blockkie_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_bserif_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_chunkysans6_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_chunkysans8_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_dungeon_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_faithless_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_glasgow_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_gothicpixels_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_gothicpixels2_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_laika_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_m5x7_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_monogram_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_monogramitalic_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_oldstyle_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixcon_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixdor_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixel5_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixelgeorgia_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixelgeorgiabold_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixeloidsans_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixeloidsansbold_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixeltimes_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixeltimesbold_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_pixolletta_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_rainyhearts_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_retron2000_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_scimono_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_scrawl_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_signature_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_simplipixa_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_slabserif_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_thirddimension_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_tubeofcorn_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_uibold_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_uicondensed_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_upheaval_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_venice_storage[];
extern uint8_t const AVM_PROGMEM _avm_font_volter_storage[];

/** @name Common built-in fonts
 *  Program-memory font pointers for avm_set_text_font(). See the
 *  [font notices](../font-notices.md) for sources and license terms.
 *  @{
 */

/** Fixed-width 5×7 ASCII font. */
#define AVM_FONT_5X7 ((avm_font_t const AVM_PROGMEM*)_avm_font_5x7_storage)
/** Variable-width four-pixel font with a five-pixel line height. */
#define AVM_FONT_BR4 ((avm_font_t const AVM_PROGMEM*)_avm_font_br4_storage)
/** Variable-width five-pixel font with a six-pixel line height. */
#define AVM_FONT_BR5 ((avm_font_t const AVM_PROGMEM*)_avm_font_br5_storage)
/** Printable ASCII font with descenders and a seven-pixel line height. */
#define AVM_FONT_BR5D ((avm_font_t const AVM_PROGMEM*)_avm_font_br5d_storage)
/** Variable-width five-pixel font with a six-pixel line height. */
#define AVM_FONT_BR5N ((avm_font_t const AVM_PROGMEM*)_avm_font_br5n_storage)
/** @} */

/** @name Additional built-in fonts
 *  @note See the font notices for sources and license terms.
 *  @{
 */
/** Built-in program-memory font for avm_set_text_font(). */
#define AVM_FONT_ADAFRUIT ((avm_font_t const AVM_PROGMEM*)_avm_font_adafruit_storage)
#define AVM_FONT_BANGALOR ((avm_font_t const AVM_PROGMEM*)_avm_font_bangalor_storage)
#define AVM_FONT_BERKELIUM1541 ((avm_font_t const AVM_PROGMEM*)_avm_font_berkelium1541_storage)
#define AVM_FONT_BERKELIUM64 ((avm_font_t const AVM_PROGMEM*)_avm_font_berkelium64_storage)
#define AVM_FONT_BIRCHLEAF ((avm_font_t const AVM_PROGMEM*)_avm_font_birchleaf_storage)
#define AVM_FONT_BLACKLETTER ((avm_font_t const AVM_PROGMEM*)_avm_font_blackletter_storage)
#define AVM_FONT_BLOCKKIE ((avm_font_t const AVM_PROGMEM*)_avm_font_blockkie_storage)
#define AVM_FONT_BSERIF ((avm_font_t const AVM_PROGMEM*)_avm_font_bserif_storage)
#define AVM_FONT_CHUNKYSANS6 ((avm_font_t const AVM_PROGMEM*)_avm_font_chunkysans6_storage)
#define AVM_FONT_CHUNKYSANS8 ((avm_font_t const AVM_PROGMEM*)_avm_font_chunkysans8_storage)
#define AVM_FONT_DUNGEON ((avm_font_t const AVM_PROGMEM*)_avm_font_dungeon_storage)
#define AVM_FONT_FAITHLESS ((avm_font_t const AVM_PROGMEM*)_avm_font_faithless_storage)
#define AVM_FONT_GLASGOW ((avm_font_t const AVM_PROGMEM*)_avm_font_glasgow_storage)
#define AVM_FONT_GOTHICPIXELS ((avm_font_t const AVM_PROGMEM*)_avm_font_gothicpixels_storage)
#define AVM_FONT_GOTHICPIXELS2 ((avm_font_t const AVM_PROGMEM*)_avm_font_gothicpixels2_storage)
#define AVM_FONT_LAIKA ((avm_font_t const AVM_PROGMEM*)_avm_font_laika_storage)
#define AVM_FONT_M5X7 ((avm_font_t const AVM_PROGMEM*)_avm_font_m5x7_storage)
#define AVM_FONT_MONOGRAM ((avm_font_t const AVM_PROGMEM*)_avm_font_monogram_storage)
#define AVM_FONT_MONOGRAMITALIC ((avm_font_t const AVM_PROGMEM*)_avm_font_monogramitalic_storage)
#define AVM_FONT_OLDSTYLE ((avm_font_t const AVM_PROGMEM*)_avm_font_oldstyle_storage)
#define AVM_FONT_PIXCON ((avm_font_t const AVM_PROGMEM*)_avm_font_pixcon_storage)
#define AVM_FONT_PIXDOR ((avm_font_t const AVM_PROGMEM*)_avm_font_pixdor_storage)
#define AVM_FONT_PIXEL5 ((avm_font_t const AVM_PROGMEM*)_avm_font_pixel5_storage)
#define AVM_FONT_PIXELGEORGIA ((avm_font_t const AVM_PROGMEM*)_avm_font_pixelgeorgia_storage)
#define AVM_FONT_PIXELGEORGIABOLD ((avm_font_t const AVM_PROGMEM*)_avm_font_pixelgeorgiabold_storage)
#define AVM_FONT_PIXELOIDSANS ((avm_font_t const AVM_PROGMEM*)_avm_font_pixeloidsans_storage)
#define AVM_FONT_PIXELOIDSANSBOLD ((avm_font_t const AVM_PROGMEM*)_avm_font_pixeloidsansbold_storage)
#define AVM_FONT_PIXELTIMES ((avm_font_t const AVM_PROGMEM*)_avm_font_pixeltimes_storage)
#define AVM_FONT_PIXELTIMESBOLD ((avm_font_t const AVM_PROGMEM*)_avm_font_pixeltimesbold_storage)
#define AVM_FONT_PIXOLLETTA ((avm_font_t const AVM_PROGMEM*)_avm_font_pixolletta_storage)
#define AVM_FONT_RAINYHEARTS ((avm_font_t const AVM_PROGMEM*)_avm_font_rainyhearts_storage)
#define AVM_FONT_RETRON2000 ((avm_font_t const AVM_PROGMEM*)_avm_font_retron2000_storage)
#define AVM_FONT_SCIMONO ((avm_font_t const AVM_PROGMEM*)_avm_font_scimono_storage)
#define AVM_FONT_SCRAWL ((avm_font_t const AVM_PROGMEM*)_avm_font_scrawl_storage)
#define AVM_FONT_SIGNATURE ((avm_font_t const AVM_PROGMEM*)_avm_font_signature_storage)
#define AVM_FONT_SIMPLIPIXA ((avm_font_t const AVM_PROGMEM*)_avm_font_simplipixa_storage)
#define AVM_FONT_SLABSERIF ((avm_font_t const AVM_PROGMEM*)_avm_font_slabserif_storage)
#define AVM_FONT_THIRDDIMENSION ((avm_font_t const AVM_PROGMEM*)_avm_font_thirddimension_storage)
#define AVM_FONT_TUBEOFCORN ((avm_font_t const AVM_PROGMEM*)_avm_font_tubeofcorn_storage)
#define AVM_FONT_UIBOLD ((avm_font_t const AVM_PROGMEM*)_avm_font_uibold_storage)
#define AVM_FONT_UICONDENSED ((avm_font_t const AVM_PROGMEM*)_avm_font_uicondensed_storage)
#define AVM_FONT_UPHEAVAL ((avm_font_t const AVM_PROGMEM*)_avm_font_upheaval_storage)
#define AVM_FONT_VENICE ((avm_font_t const AVM_PROGMEM*)_avm_font_venice_storage)
#define AVM_FONT_VOLTER ((avm_font_t const AVM_PROGMEM*)_avm_font_volter_storage)

/** @} */

/** Pixel operation applied within each glyph's bitmap. */
typedef enum {
  AVM_TEXT_OVERWRITE = 0, /**< Apply both glyph colors. */
  AVM_TEXT_WHITE_TRANSPARENT = 2, /**< Set pixels wherever the glyph bit is set. */
  AVM_TEXT_BLACK_TRANSPARENT = 3, /**< Clear pixels wherever the glyph bit is set. */
} avm_text_mode_t;

/** Cursor position after a draw. */
typedef struct {
  int16_t x; /**< Horizontal position in pixels. */
  int16_t baseline_y; /**< Baseline position in pixels. */
} avm_text_cursor_t;

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
__avm_text_cursor_from_u32(uint32_t packed) {
  avm_text_cursor_t result;
  result.x = (int16_t)(uint16_t)packed;
  result.baseline_y = (int16_t)(uint16_t)(packed >> 16);
  return result;
}

/** Select a program-memory font. A null pointer deselects the current font. */
AVM_SYS_INLINE void
avm_set_text_font(avm_font_t const AVM_PROGMEM *font) {
  __avm_set_text_font(font);
}

/** Select the pixel operation for subsequent text draws. */
AVM_SYS_INLINE void avm_set_text_mode(avm_text_mode_t mode) {
  __avm_set_text_mode((uint8_t)mode);
}

/** Draw a NUL-terminated string with the selected font and drawing mode.
 *  @param x Starting x position in pixels.
 *  @param baseline_y Starting baseline in pixels.
 *  @param str String in the ordinary data address space.
 *  @return Final cursor. If no font is selected the cursor stays unchanged.
 */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text(int16_t x, int16_t baseline_y, char const *str) {
  return __avm_text_cursor_from_u32(
      __avm_draw_text(x, baseline_y, str));
}

/** Draw a NUL-terminated program-memory string and return the final cursor. */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text_P(int16_t x, int16_t baseline_y, char const AVM_PROGMEM* str) {
  return __avm_text_cursor_from_u32(
      __avm_draw_text_P(x, baseline_y, str));
}

/* Drawing at the most negative coordinates rejects every glyph while still
   advancing the text cursor. The unsigned subtraction handles x wraparound. */
/** Measure the horizontal advance of the last line without drawing. */
__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width(char const *str) {
  return (uint16_t)avm_draw_text(INT16_MIN, INT16_MIN, str).x -
         (uint16_t)INT16_MIN;
}

/** Measure the last line of a program-memory string without drawing. */
__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width_P(char const AVM_PROGMEM *str) {
  return (uint16_t)avm_draw_text_P(INT16_MIN, INT16_MIN, str).x -
         (uint16_t)INT16_MIN;
}

/** Draw from an ordinary format string and a `va_list`.
 *  Returns the final cursor. The formatter uses `%s` for ordinary strings
 *  and `%S` for explicit program-memory strings.
 */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv(int16_t x, int16_t baseline_y, char const *fmt, va_list args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textfv(x, baseline_y, fmt, args));
}

/** Draw from a program-memory format string and a `va_list`. */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv_P(int16_t x, int16_t baseline_y, char const AVM_PROGMEM* fmt,
              va_list args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textfv_P(x, baseline_y, fmt, args));
}

/* A C function cannot forward unnamed arguments without constructing a
   va_list. Expand the true-variadic compiler builtin directly at the caller. */
#ifndef __cplusplus
/** Draw formatted text from an ordinary format string and return the final cursor. */
#define avm_draw_textf(...)                                                   \
  __avm_text_cursor_from_u32(__avm_draw_textf(__VA_ARGS__))
#endif
/** Draw formatted text from a program-memory format string and return the final cursor.
 *  Pass x, baseline y, the format string, and its arguments in that order.
 */
#define avm_draw_textf_P(...)                                                 \
  __avm_text_cursor_from_u32(__avm_draw_textf_P(__VA_ARGS__))

/** @} */

#ifdef __cplusplus
}

/** Draw a program-memory string with the selected font.
 *  @ingroup avm_text_api
 *  @see avm_draw_text_P
 */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text(int16_t x, int16_t y, char const AVM_PROGMEM* str) {
  return avm_draw_text_P(x, y, str);
}

/** Measure the last line of a program-memory string.
 *  @ingroup avm_text_api
 */
__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width(char const AVM_PROGMEM* str) {
  return avm_text_width_P(str);
}

/** Draw from a program-memory format string and a `va_list`.
 *  @ingroup avm_text_api
 *  @see avm_draw_textfv_P
 */
__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv(int16_t x, int16_t y, char const AVM_PROGMEM* fmt,
                va_list args) {
  return avm_draw_textfv_P(x, y, fmt, args);
}

// The builtin receives the expanded argument pack at the caller. Its
// ellipsis performs the usual default argument promotions.
/** Draw formatted text from an ordinary format string and return the final cursor.
 *  C accepts the same call syntax through a macro.
 *  @ingroup avm_text_api
 */
template<class... Args>
__attribute__((always_inline)) inline avm_text_cursor_t
avm_draw_textf(int16_t x, int16_t y, char const* fmt, Args... args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textf(x, y, fmt, args...));
}

/** Draw formatted text from a program-memory format string and return the final cursor.
 *  In C, use avm_draw_textf_P().
 *  @ingroup avm_text_api
 */
template<class... Args>
__attribute__((always_inline)) inline avm_text_cursor_t
avm_draw_textf(int16_t x, int16_t y, char const AVM_PROGMEM* fmt,
               Args... args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textf_P(x, y, fmt, args...));
}
#undef avm_debug_printf
/** Write diagnostics using a flash format string and a `va_list`.
 *  @ingroup avm_debug_api
 *  @see avm_debug_printfv_P
 */
__attribute__((always_inline)) AVM_SYS_INLINE int16_t
avm_debug_printfv(char const AVM_PROGMEM* fmt, va_list args) {
    return avm_debug_printfv_P(fmt, args);
}
/** Write diagnostics using an ordinary format string and variadic arguments.
 *  C accepts the same call syntax through a macro.
 *  @ingroup avm_debug_api
 *  @return Bytes emitted, or -1 on an invalid format or count overflow.
 */
template<class... Args>
__attribute__((always_inline)) inline int16_t
avm_debug_printf(char const* fmt, Args... args) {
    return __avm_debug_printf(fmt, args...);
}
/** Write diagnostics using a program-memory format string and variadic arguments.
 *  In C, use avm_debug_printf_P().
 *  @ingroup avm_debug_api
 *  @return Bytes emitted, or -1 on an invalid format or count overflow.
 */
template<class... Args>
__attribute__((always_inline)) inline int16_t
avm_debug_printf(char const AVM_PROGMEM* fmt, Args... args) {
    return __avm_debug_printf_P(fmt, args...);
}
#endif

#endif
