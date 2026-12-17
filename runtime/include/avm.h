#ifndef _AVM_RUNTIME_AVM_H
#define _AVM_RUNTIME_AVM_H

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

/* Debugging */

AVM_SYS_INLINE void avm_debug_putc(uint8_t value)
{
    __avm_debug_putc(value);
}

AVM_SYS_INLINE int16_t avm_debug_printfv(char const* fmt, va_list args)
{
    return __avm_debug_printfv(fmt, args);
}

#define avm_debug_printf __avm_debug_printf

AVM_SYS_INLINE int16_t avm_debug_printfv_P(char const AVM_PROGMEM* fmt, va_list args)
{
    return __avm_debug_printfv_P(fmt, args);
}

#define avm_debug_printf_P __avm_debug_printf_P

AVM_SYS_INLINE void avm_debug_break(void)
{
    __avm_debug_break();
}

/* Time */

AVM_SYS_INLINE uint16_t avm_millis(void)
{
    return __avm_millis();
}

AVM_SYS_INLINE uint32_t avm_millis32(void)
{
    return __avm_millis32();
}

/* Rates from 4 to 255 Hz are supported; 0 to 3 Hz clamp to 4 Hz. */
void avm_set_frame_rate(uint8_t rate_hz);
void avm_set_frame_duration(uint8_t duration_ms);
bool avm_next_frame();
/* Block until the next frame is due. */
void avm_wait_frame(void);

/* Display */

AVM_CONSTANT bool AVM_CLEAR_BUFFER = true;
AVM_CONSTANT uint8_t AVM_DISPLAY_UNKNOWN = 0;
AVM_CONSTANT uint8_t AVM_DISPLAY_SSD1306 = 1;
AVM_CONSTANT uint8_t AVM_DISPLAY_SSD1309 = 2;
AVM_CONSTANT uint8_t AVM_DISPLAY_SH1106 = 3;

/* Logical visible dimensions and the interpreter's configured controller. */
AVM_SYS_INLINE uint16_t avm_get_system_width(void)
{
    return __avm_get_system_width();
}

AVM_SYS_INLINE uint16_t avm_get_system_height(void)
{
    return __avm_get_system_height();
}

AVM_SYS_INLINE uint8_t avm_get_system_display_type(void)
{
    return __avm_get_system_display_type();
}

/* Send n RAM bytes as controller commands, including parameter bytes.
 * Blocks until complete; leaves RAM unchanged. Zero length is a no-op.
 * The caller is responsible for preserving/restoring controller settings
 * needed by avm_display(). Commands are not validated or translated. */
AVM_SYS_INLINE void avm_send_display_command(uint8_t const* cmd, size_t n)
{
    __avm_send_display_command(cmd, n);
}

AVM_SYS_INLINE void avm_display(bool clear)
{
    __avm_display(clear);
}

/* Explicit-pointer sprite drawing */

AVM_SYS_INLINE void avm_draw_sprite_overwrite(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_overwrite(x, y, sprite, frame);
}

AVM_SYS_INLINE void avm_draw_sprite_plus_mask(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_plus_mask(x, y, sprite, frame);
}

AVM_SYS_INLINE void avm_draw_sprite_self_masked(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_self_masked(x, y, sprite, frame);
}

AVM_SYS_INLINE void avm_draw_sprite_erase(
    int16_t x,
    int16_t y,
    void const AVM_PROGMEM *sprite,
    uint16_t frame)
{
    __avm_draw_sprite_erase(x, y, sprite, frame);
}

/* Selected-sprite drawing */

AVM_SYS_INLINE void avm_set_sprite(void const AVM_PROGMEM *sprite)
{
    __avm_set_sprite(sprite);
}

AVM_SYS_INLINE void avm_draw_overwrite(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_overwrite(x, y, frame);
}

AVM_SYS_INLINE void avm_draw_plus_mask(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_plus_mask(x, y, frame);
}

AVM_SYS_INLINE void avm_draw_self_masked(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_self_masked(x, y, frame);
}

AVM_SYS_INLINE void avm_draw_erase(
    int16_t x,
    int16_t y,
    uint16_t frame)
{
    __avm_draw_erase(x, y, frame);
}

/* Filled rectangles */

AVM_SYS_INLINE void avm_draw_filled_rect_white(
    int16_t x,
    int16_t y,
    uint8_t width,
    uint8_t height)
{
    __avm_draw_filled_rect_white(x, y, width, height);
}

AVM_SYS_INLINE void avm_draw_filled_rect_black(
    int16_t x,
    int16_t y,
    uint8_t width,
    uint8_t height)
{
    __avm_draw_filled_rect_black(x, y, width, height);
}

/* Platform services */

AVM_CONSTANT uint8_t AVM_BUTTON_A = (1 << 3);
AVM_CONSTANT uint8_t AVM_BUTTON_B = (1 << 2);
AVM_CONSTANT uint8_t AVM_BUTTON_U = (1 << 7);
AVM_CONSTANT uint8_t AVM_BUTTON_D = (1 << 4);
AVM_CONSTANT uint8_t AVM_BUTTON_L = (1 << 5);
AVM_CONSTANT uint8_t AVM_BUTTON_R = (1 << 6);

AVM_SYS_INLINE uint8_t avm_buttons(void)
{
    return __avm_buttons();
}

AVM_SYS_INLINE bool avm_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) == buttons;
}
AVM_SYS_INLINE bool avm_any_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) != 0;
}
AVM_SYS_INLINE bool avm_not_pressed(uint8_t buttons)
{
    return (avm_buttons() & buttons) == 0;
}

void avm_poll_buttons(void);
bool avm_just_pressed(uint8_t button);
bool avm_just_released(uint8_t button);

/* Sleep until the next millisecond clock tick. */
AVM_SYS_INLINE void avm_idle(void)
{
    __avm_idle();
}

AVM_SYS_INLINE uint16_t avm_generate_random_seed(void)
{
    return __avm_generate_random_seed();
}

/* All random APIs, including rand()/srand(), share this generator state. */
void avm_set_random_seed(uint16_t seed);
void avm_init_random_seed(void);
uint16_t avm_random(void);

/* Persistent save data in the game's FX save sector.
   Pass a nonempty buffer entirely within guest RAM. Load returns false and
   leaves the buffer untouched when no record of the requested size exists. */

AVM_SYS_INLINE void avm_save(const void *buffer, size_t size)
{
    __avm_save(buffer, size);
}

AVM_SYS_INLINE bool avm_load(void *buffer, size_t size)
{
    return __avm_load(buffer, size);
}

AVM_SYS_INLINE bool avm_save_exists(size_t size)
{
    return __avm_save_exists(size);
}

/* Text drawing */

typedef struct __attribute__((packed)) {
  uint8_t h;
  int8_t  yoff;
  uint8_t w;
  int8_t  xoff;
  uint8_t image_offset[2]; /* Relative to the glyph-table base: font + 3. */
  uint8_t xadv;
} avm_font_glyph_t;

/* The packed program-space object contains this three-byte header, followed by
   num_glyphs avm_font_glyph_t records and then the page-major glyph images. */
typedef struct __attribute__((packed)) {
  uint8_t line_height;
  uint8_t glyph_first;
  uint8_t num_glyphs;
  uint8_t data[]; /* glyph table and image data */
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

#define AVM_FONT_5X7 ((avm_font_t const AVM_PROGMEM*)_avm_font_5x7_storage)
#define AVM_FONT_BR4 ((avm_font_t const AVM_PROGMEM*)_avm_font_br4_storage)
#define AVM_FONT_BR5 ((avm_font_t const AVM_PROGMEM*)_avm_font_br5_storage)
#define AVM_FONT_BR5D ((avm_font_t const AVM_PROGMEM*)_avm_font_br5d_storage)
#define AVM_FONT_BR5N ((avm_font_t const AVM_PROGMEM*)_avm_font_br5n_storage)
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

typedef enum {
  AVM_TEXT_OVERWRITE = 0,
  AVM_TEXT_WHITE_TRANSPARENT = 2,
  AVM_TEXT_BLACK_TRANSPARENT = 3,
} avm_text_mode_t;

typedef struct {
  int16_t x;
  int16_t baseline_y;
} avm_text_cursor_t;

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
__avm_text_cursor_from_u32(uint32_t packed) {
  avm_text_cursor_t result;
  result.x = (int16_t)(uint16_t)packed;
  result.baseline_y = (int16_t)(uint16_t)(packed >> 16);
  return result;
}

AVM_SYS_INLINE void
avm_set_text_font(avm_font_t const AVM_PROGMEM *font) {
  __avm_set_text_font(font);
}

AVM_SYS_INLINE void avm_set_text_mode(avm_text_mode_t mode) {
  __avm_set_text_mode((uint8_t)mode);
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text(int16_t x, int16_t baseline_y, char const *str) {
  return __avm_text_cursor_from_u32(
      __avm_draw_text(x, baseline_y, str));
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text_P(int16_t x, int16_t baseline_y, char const AVM_PROGMEM* str) {
  return __avm_text_cursor_from_u32(
      __avm_draw_text_P(x, baseline_y, str));
}

/* Drawing at the most negative coordinates rejects every glyph while still
   advancing the text cursor. The unsigned subtraction handles x wraparound. */
__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width(char const *str) {
  return (uint16_t)avm_draw_text(INT16_MIN, INT16_MIN, str).x -
         (uint16_t)INT16_MIN;
}

__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width_P(char const AVM_PROGMEM *str) {
  return (uint16_t)avm_draw_text_P(INT16_MIN, INT16_MIN, str).x -
         (uint16_t)INT16_MIN;
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv(int16_t x, int16_t baseline_y, char const *fmt, va_list args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textfv(x, baseline_y, fmt, args));
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv_P(int16_t x, int16_t baseline_y, char const AVM_PROGMEM* fmt,
              va_list args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textfv_P(x, baseline_y, fmt, args));
}

/* A C function cannot forward unnamed arguments without constructing a
   va_list. Expand the true-variadic compiler builtin directly at the caller. */
#ifndef __cplusplus
#define avm_draw_textf(...)                                                   \
  __avm_text_cursor_from_u32(__avm_draw_textf(__VA_ARGS__))
#endif
#define avm_draw_textf_P(...)                                                 \
  __avm_text_cursor_from_u32(__avm_draw_textf_P(__VA_ARGS__))

#ifdef __cplusplus
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_text(int16_t x, int16_t y, char const AVM_PROGMEM* str) {
  return avm_draw_text_P(x, y, str);
}

__attribute__((always_inline)) AVM_SYS_INLINE uint16_t
avm_text_width(char const AVM_PROGMEM* str) {
  return avm_text_width_P(str);
}

__attribute__((always_inline)) AVM_SYS_INLINE avm_text_cursor_t
avm_draw_textfv(int16_t x, int16_t y, char const AVM_PROGMEM* fmt,
                va_list args) {
  return avm_draw_textfv_P(x, y, fmt, args);
}

// The builtin receives the expanded argument pack at the caller. Its
// ellipsis performs the usual default argument promotions.
template<class... Args>
__attribute__((always_inline)) inline avm_text_cursor_t
avm_draw_textf(int16_t x, int16_t y, char const* fmt, Args... args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textf(x, y, fmt, args...));
}

template<class... Args>
__attribute__((always_inline)) inline avm_text_cursor_t
avm_draw_textf(int16_t x, int16_t y, char const AVM_PROGMEM* fmt,
               Args... args) {
  return __avm_text_cursor_from_u32(
      __avm_draw_textf_P(x, y, fmt, args...));
}
#undef avm_debug_printf
__attribute__((always_inline)) AVM_SYS_INLINE int16_t
avm_debug_printfv(char const AVM_PROGMEM* fmt, va_list args) {
    return avm_debug_printfv_P(fmt, args);
}
template<class... Args>
__attribute__((always_inline)) inline int16_t
avm_debug_printf(char const* fmt, Args... args) {
    return __avm_debug_printf(fmt, args...);
}
template<class... Args>
__attribute__((always_inline)) inline int16_t
avm_debug_printf(char const AVM_PROGMEM* fmt, Args... args) {
    return __avm_debug_printf_P(fmt, args...);
}
#endif

#endif
