# AVM runtime guide

Include `<avm.h>` to use the AVM game APIs from C or C++. The SDK driver
links the startup code and runtime libraries when you build a game. The
[SDK quickstart](../README.md) shows how to set up
CMake and write a game loop.

## Game runtime reference

| Task | Reference |
| --- | --- |
| Build and start a game | [Compile, link, and package](#compile-link-and-package) |
| Pace the game and read controls | [Timing and input](#timing-and-input) |
| Put graphics on screen | [Display and framebuffer](#display-and-framebuffer), [Sprites and tile maps](#sprites-and-tile-maps), [Text](#text) |
| Store and read assets | [RAM and program memory](#ram-and-program-memory) |
| Play music and effects | [Audio](#audio) |
| Save progress and vary gameplay | [Persistent saves and EEPROM](#persistent-saves-and-eeprom), [Random numbers](#random-numbers) |
| Diagnose a problem | [Debugging and crash reports](#debugging-and-crash-reports) |
| Use standard libraries or port a sketch | [C and C++ libraries](#c-and-c-libraries), [Arduboy2 compatibility](#arduboy2-compatibility) |

## Compile, link, and package

Write an `int main(void)` in C or `int main()` in C++. The loader initializes
global data and the framebuffer, and the default startup runs C++
constructors before calling `main`. A return from `main` runs normal
termination routines and halts the game. `avm_halt()` from
`<avm/runtime.h>` stops execution immediately. There is no command line on the
device. If you define `main(int argc, char **argv)`, `argc` is zero and
`argv[0]` is null.

| `avm_add_program()` argument | Effect |
| --- | --- |
| `SOURCES` | C, C++, or assembly sources to compile. |
| `INCLUDE_DIRS` | Additional header search paths. Relative paths are based on the directory containing the call. |
| `DEPENDS` | Extra build dependencies, such as generated assets. |
| `COMPILE_OPTIONS`, `LINK_OPTIONS` | Extra arguments for the respective driver invocation. The helper compiles with `-O2 -g` by default. |
| `STARTUP` | Selects the startup object. The default `crt0.o` calls `main`. For a sketch, choose `crt0_sketch.o`. |
| `BUILD_DIR` | Output directory. The default is a subdirectory named after the target in the CMake build directory. |
| `PACKAGE`, `TITLE` | Package the linked ELF as `<target>.fx.arduboy` and `<target>.fxc.arduboy` and optionally set the game title. |

The target also produces `<target>.elf` for debugging and `<target>.bin` for
development. With `PACKAGE`, the two packages share the game data and contain
the firmware for their respective devices. To use full link-time
optimization, pass `-flto=full` in both `COMPILE_OPTIONS` and `LINK_OPTIONS`.
The driver selects the LTO version of the standard startup object at link
time. Use `LINK_OPTIONS -Wl,--avm-print-stack-usage` to see the proven stack
peak and whether the linker found a complete bound. Recursion and indirect
calls can leave the bound incomplete. [Stack analysis](https://github.com/tiberiusbrown/avm/blob/master/docs/stack-analysis.md)

With the SDK's `bin` directory on your path, you can also build without CMake.

```sh
avm-clang -O2 -g game.c -o game.elf
avm-image game.elf --title "My Arduboy Game" -o game.fx.arduboy
```

`avm-clang` finds the installed sysroot and writes both `game.elf` and
`game.bin` when linking. `avm-image` defaults to the bundled FX firmware for
`.arduboy` outputs. Use `--interpreter` with `bin/avm/interp.fxc.hex` to
package for FX-C. To customize a package, use `--author`, `--description`,
`--genre`, `--game-version`, and `--screenshot path/to/image.png`.

## Timing and input

| Function | Use |
| --- | --- |
| `avm_set_frame_rate(hz)` | Set frame duration to `1000 / hz` whole milliseconds. The input range is 4–255 Hz. Values below 4 are treated as 4. For example, 60 gives a 16 ms interval. |
| `avm_set_frame_duration(ms)` | Set the interval explicitly as a `uint8_t`. Zero removes the wait. |
| `avm_wait_frame()` | Wait until the next frame is due, sleeping between clock ticks as needed. If a frame is already due, start it immediately. |
| `avm_next_frame()` | Return true when it is time to start a frame. While the frame is pending, the call may idle briefly before returning false. |
| `avm_idle()` | Sleep until the next millisecond clock tick. |
| `avm_millis()`, `avm_millis32()` | Read elapsed milliseconds since runtime startup as unsigned 16-bit or 32-bit values. Use unsigned subtraction for intervals shorter than a full wrap. |

A typical loop waits for a frame, samples input, updates game state, draws,
and presents. Use `avm_buttons()` to sample all held buttons at once. The
result is a bit mask of `AVM_BUTTON_U`, `AVM_BUTTON_D`, `AVM_BUTTON_L`,
`AVM_BUTTON_R`, `AVM_BUTTON_A`, and `AVM_BUTTON_B`. Combine bits with `|`.
`avm_pressed(mask)` tests whether all specified buttons are currently held,
`avm_any_pressed(mask)` tests whether any are held, and
`avm_not_pressed(mask)` tests whether none are held. Each call reads the live
button state.

For one action per press or release, call `avm_poll_buttons()` once per frame
before `avm_just_pressed(button)` or `avm_just_released(button)`. Those helpers
compare the last two samples. Pass one button bit per check. Holding a button
across frames repeats a held-state action and gives only one press edge.

## Display and framebuffer

The display is 128×64 monochrome. Coordinates start at the top left and
increase right and down. Draw calls write to a shared 1,024-byte framebuffer
that starts cleared. `avm_display(false)` sends the buffer to the OLED and
keeps its contents. `avm_display(AVM_CLEAR_BUFFER)` sends it, then clears it
for the next frame. If you render the whole scene every frame, the latter lets
each new frame start with a blank buffer.

`avm_draw_filled_rect_white(x, y, width, height)` sets pixels and
`avm_draw_filled_rect_black(...)` clears them. Positions are signed 16-bit
coordinates. Sizes are unsigned bytes. The runtime clips to the display and
ignores empty rectangles. These operations use the native interpreter
drawing routines.

For custom drawing, `<avm/framebuffer.h>` declares `__avm_framebuffer`. Each
page is 128 bytes and covers eight rows. Pixel `(x, y)` uses byte
`(y >> 3) * 128 + x` and bit `y & 7`, with the least significant bit at the
top of the page. Clip coordinates before accessing the array.

`avm_get_system_width()` and `avm_get_system_height()` report the configured
logical dimensions. `avm_get_system_display_type()` returns
`AVM_DISPLAY_SSD1306`, `AVM_DISPLAY_SSD1309`, `AVM_DISPLAY_SH1106`, or
`AVM_DISPLAY_UNKNOWN`. For controller-specific features,
`avm_send_display_command(bytes, n)` sends command and parameter bytes
synchronously. Provide a RAM buffer and preserve or restore the addressing
settings needed by `avm_display()`. A zero-length send has no effect.
[Display command contract](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#4930-send_display_command)

## Sprites and tile maps

A sprite in `AVM_PROGMEM` begins with two bytes for width and height. Frame
zero follows the header, with any other frames packed immediately after it.
A single-plane frame takes `width * ((height + 7) / 8)` bytes, in page order
with one byte per column. Frame indices start at zero. Pass an index with a
complete frame in the asset.

Call `avm_draw_sprite_<mode>(x, y, sprite, frame)` to supply the sheet with
each draw. For repeated draws, call `avm_set_sprite(sprite)` to select the
sheet, then `avm_draw_<mode>(x, y, frame)` for each frame. Either form
positions the sprite by its top-left pixel and clips it to the framebuffer.
Explicit-pointer draws leave the selected sheet in place.

| Mode suffix | Pixel operation and format |
| --- | --- |
| `overwrite` | Replace the rectangle with the image, including black pixels. Ignore padding bits after the last row. |
| `self_masked` | Set pixels wherever the image has a 1. Set final-page padding bits to zero. |
| `erase` | Clear pixels wherever the image has a 1. Set final-page padding bits to zero. |
| `plus_mask` | Interleave each image byte with its mask byte. Where a mask bit is 1, take the image bit. All image bits must be covered by mask bits. Set final-page padding bits to zero in both planes. |

For tile maps, select a sheet with `avm_set_sprite()` and pass an ordinary
pointer to the first map entry. A map can be writable RAM or an immutable
`const` array in the flash window. Use an ordinary array for the map and
`AVM_PROGMEM` for the sprite sheet.

Each map draw takes `(x, y, tiles, cols, rows, stride)`. It draws a
`cols`-by-`rows` window, with entry `tiles[row * stride + col]` selecting the
frame. `stride` is the number of entries between row starts, usually the
full map width. It can be negative for a backwards row step. Use negative
screen coordinates to scroll a partially visible first tile. Supply readable
entries for every visited row, including horizontally clipped tiles. The draw
ends at the first row below the screen. Tile placement uses 16-bit coordinates
that wrap on overflow.

| Function pattern | Entry format |
| --- | --- |
| `avm_draw_tilemap_<mode>` | `uint16_t` frame indices. |
| `avm_draw_tilemap_u8_<mode>` | `uint8_t` frame indices. |
| Either form with `_skip` | Skip an all-ones entry (`0xFF` or `0xFFFF`). |
| `avm_draw_tilemap_ex(x, y, tiles, cols, rows, stride, mode, tiles_u16, skip_all_ones)` | Choose the mode and entry options at runtime. Use `AVM_DRAW_MODE_OVERWRITE`, `AVM_DRAW_MODE_PLUS_MASK`, `AVM_DRAW_MODE_SELF_MASKED`, or `AVM_DRAW_MODE_ERASE`. |

[Sprite and tile-map format details](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#4921-sprite-selection-and-drawing-services)

## Text

Select a font with `avm_set_text_font(font)` before drawing. Startup selects
white-transparent drawing with no font. `AVM_FONT_5X7` is a fixed-width ASCII
font. `AVM_FONT_BR4` is a compact variable-width font with a five-pixel line
height and a limited character set. `AVM_FONT_BR5` and `AVM_FONT_BR5N` use a
six-pixel line height. `AVM_FONT_BR5D` provides printable ASCII, descenders,
and a seven-pixel line height. The header lists the additional
`AVM_FONT_*` choices. Custom `avm_font_t` assets live in program memory and
contain a packed header, a table of `avm_font_glyph_t` records, and page-major
bitmaps. [Font layout](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#4928-text-state-and-text-drawing-services)
· [Font notices](font-notices.md)

`avm_set_text_mode()` accepts `AVM_TEXT_WHITE_TRANSPARENT` to set glyph pixels,
`AVM_TEXT_BLACK_TRANSPARENT` to clear glyph pixels, or `AVM_TEXT_OVERWRITE`
to write both colors within each glyph's bitmap. Clear the background
explicitly when you need to erase a whole text cell.

| Function | Input |
| --- | --- |
| `avm_draw_text(x, baseline_y, text)` | NUL-terminated ordinary string. Use `avm_draw_text_P` for an explicit program-memory string in C. |
| `avm_draw_textf(x, baseline_y, format, ...)` | Formatted text. Use `avm_draw_textf_P` for a program-memory format string in C. |
| `avm_draw_textfv(x, baseline_y, format, args)` | Formatted text from a `va_list`. Use `avm_draw_textfv_P` for a program-memory format string in C. |
| `avm_text_width(text)`, `avm_text_width_P(text)` | Measure cursor advance without drawing. For multiline strings, the result is the last line's advance. |

C++ also overloads the unsuffixed names for program-memory strings. All draw
variants return the final `avm_text_cursor_t` with `x` and `baseline_y`. A
newline returns the cursor to the starting x and advances by the font's line
height. Missing glyphs have zero advance. With no selected font, drawing
returns the original cursor. Use `%s` for an ordinary string and `%S` for an
`AVM_PROGMEM` string, regardless of where the format string lives. The drawing
formatter emits directly to the framebuffer and stops at an invalid
conversion. [Formatting syntax](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#49272-accepted-format-grammar)

```c
#include <avm.h>

void draw_score(unsigned score)
{
    avm_set_text_font(AVM_FONT_5X7);
    avm_draw_textf(0, 7, "Score %u", score);
    avm_draw_text_P(0, 18, AVM_PSTR("A: Start"));
}
```

## RAM and program memory

Globals and heap allocations share 1 KiB of writable RAM. Automatic variables
and call frames share a separate 256-byte stack. Keep large mutable arrays
out of local stack frames. The display buffer has its own space.

The toolchain places eligible immutable globals and string literals into a
62,720-byte read-only flash window accessible with ordinary pointers. Runtime
initialization and writable subobjects keep an object in RAM. Use
`AVM_PROGMEM`, also spelled `PROGMEM`, for explicit program-space assets such
as sprites, fonts, and audio. `AVM_PSTR("text")`, `PSTR("text")`, and
`F("text")` produce program-space string pointers. Preserve the qualifier on
pointer parameters and return values.

Ordinary data pointers, `size_t`, and `int` are 16 bits. Program and function
pointers are 24 bits. `long` is 32 bits and `long long` is 64 bits. The target
is little-endian with byte alignment. Use fixed-width fields and explicit
encoding for assets or save files shared with host tools. [Memory and ABI](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#part-ii--memory-pointers-and-data-representation)

`<avm/pgmspace.h>` provides copies and comparisons for program storage,
including `memcpy_P`, `memcmp_P`, `strcmp_P`, and string length, copy, append,
search, and tokenization functions. For binary operations, the `_P` operand
is the program-space source or second input. Unary searches such as
`memchr_P` and `strchr_P` return program-space pointers. C++ offers
program-space overloads for common `<string.h>` operations. For example, C
can copy a sprite or string into a RAM buffer with
`memcpy_P(destination, source, byte_count)`.

## Audio

`<avm.h>` includes two playback APIs. `<avm/audio.h>` mixes synthesized music,
noise, and effects with a CPU interrupt per sample at 15,625 Hz by default.
The `avm_audio_tone()` family uses that same mixer. `<avm/tones.h>` uses
hardware timers for square waves, leaving the CPU to service its note
sequences on 4 ms ticks and freeing the per-sample interrupt budget. See the
[audio guide](../docs/audio.md) for measured CPU costs, score authoring, and
playback controls.

Use `avm_audio_play(song)` and `avm_audio_sfx(effect)` with generated
program-memory assets. `avm_audio_tone(AVM_NOTE_A4, 20, 100)` plays a
short effect without an asset. `avm_audio_stop_sfx()` releases the effect
while music continues. For square-wave sequences, use
`avm_tones_play(voice, sequence)` or `avm_tones_play_ram(voice, sequence)`.
Starting sequenced tones stops synthesized playback, and starting synthesized
playback releases the sequenced tone voices.

## Persistent saves and EEPROM

| Function | Use |
| --- | --- |
| `avm_save(buffer, size)` | Write a nonempty RAM buffer to the game's FX save sector and wait for the flash operation. |
| `avm_load(buffer, size)` | Restore the newest complete matching record. Returns false and leaves the buffer alone if no record can be loaded. |
| `avm_save_exists(size)` | Check whether the first record header matches the requested size. Use `avm_load` to check whether data can actually be restored. |

The packager includes an erased `fxsave.bin` when the linked game uses a
persistence service. The device or emulator must have that save sector
available. Keep the byte count stable between versions and validate a
version byte before interpreting loaded data. A write with a different
record size can erase the old log. Save at meaningful checkpoints because
flash operations can block the game. [Persistent storage contract](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md#4926-persistent-save-services)

```c
#include <avm.h>

void save_high_score(uint16_t score)
{
    uint8_t record[] = {1, (uint8_t)score, (uint8_t)(score >> 8)};
    avm_save(record, sizeof record);
}

uint16_t load_high_score(void)
{
    uint8_t record[3];
    if (avm_load(record, sizeof record) && record[0] == 1)
        return (uint16_t)record[1] | ((uint16_t)record[2] << 8);
    return 0;
}
```

`<EEPROM.h>` and `<avr/eeprom.h>` access the device's internal EEPROM, which
is shared with native sketches and other games. `eeprom_read_byte` and
`eeprom_update_byte` take pointers that encode byte offsets through `E2END`.
Updates program only changed bytes. Use per-game FX saves for progress and
reserve the shared Arduboy2 bytes for device settings.

## Random numbers

Call `avm_init_random_seed()` once to seed the game generator from the device,
then use `avm_random()` for a 16-bit result. For repeatable level generation,
call `avm_set_random_seed(seed)` with a known seed. A zero seed is mapped to
a fixed nonzero seed. `avm_generate_random_seed()` samples the hardware and
returns a seed without changing the generator. The C `srand()` and `rand()`
functions share the same state.

## Debugging and crash reports

- `avm_debug_putc(byte)` emits one byte to the debug stream.
- `avm_debug_printf(format, ...)` and `avm_debug_printfv(format, args)` emit
  formatted diagnostics directly. Use the `_P` variants for program-space
  formats in C, or the overloaded versions in C++. They return the emitted
  byte count or `-1` on a format error or count overflow.
- `avm_debug_break()` asks the debugger to stop execution. Keep the ELF and
  build with `-g` for source-level inspection.
- The default fatal trap reporter displays the reason, program counter,
  stack pointer, and registers. The packager includes crash metadata by
  default. Function names come from ELF symbols and source lines from debug
  information. Keep the matching ELF when reporting a crash.

[Debugger guide](../docs/lldb.md) · [Profiling guide](../docs/profiling.md)

## C and C++ libraries

The SDK supplies C headers and libraries and freestanding libc++ headers.
The default C++ language mode is C++23. The driver defaults to hosted
compilation semantics for `main` and library builtins. Device I/O and memory
still follow the limits below. [C23 support gaps](https://github.com/tiberiusbrown/avm/blob/master/docs/c23-compliance-gaps.md)
· [C++23 support gaps](https://github.com/tiberiusbrown/avm/blob/master/docs/cpp23-compliance-gaps.md)

- **Memory.** `malloc`, `calloc`, `realloc`, and `free` use space left after
  the game's static data. A failed allocation returns null without setting
  `errno`. `aligned_alloc` supports only alignment 1. The SDK provides
  replaceable C++ `new` and `delete`. The `new` path links exception support
  and can raise the stack bound, even if your game code never throws.
- **Math.** `float`, `double`, and `long double` all use binary32 precision.
  The rounding mode is fixed. `<math.h>` reports errors through `errno`,
  and floating-point exception flags are unavailable. [Math guide](https://github.com/tiberiusbrown/avm/blob/master/runtime/lib/math/README.md)
- **Text and I/O.** The runtime uses the fixed `"C"` locale. Narrow
  `stdout` and `stderr` write unbuffered to the debug endpoint. `stdin`
  has no device input backend and reaches EOF after any pushback. File
  opening and filesystem operations fail with `ENOSYS`. `snprintf` and
  `vsnprintf` work with ordinary formats, and `snprintf_P` and
  `vsnprintf_P` accept program-space formats. A null-terminated text buffer
  can be drawn with `avm_draw_text`.
- **Clocks.** `clock()` and `std::chrono::steady_clock` read elapsed time
  with millisecond resolution. Calendar conversions use UTC. The device
  has no real-time calendar clock, so `time()` cannot supply the current date.
- **C++ options.** Enable exceptions with `-fexceptions` and run-time type
  information with `-frtti` when needed. Both default to off, as does
  thread-safe initialization of local statics. Exception handling and dynamic
  allocation can use a substantial portion of the 256-byte stack. Review the
  linker's stack summary for the resulting game.

## Arduboy2 compatibility

For an existing sketch, include `<Arduboy2.h>` in a C++ source file and use
`STARTUP crt0_sketch.o`. Define `extern "C" void setup()` and
`extern "C" void loop()`. The startup calls `setup` once, then calls
`loop` repeatedly.

The wrapper supports frame pacing, input, framebuffer drawing and display,
sprites, text, unit settings, and EEPROM. The framebuffer returned by
`getBuffer()` is the same buffer used by the AVM drawing API. Bitmap and
sprite pointers use `PROGMEM`. Frequent sprite draws can use the interpreter's
native sprite routines. To port separate image and mask data to native
plus-mask mode, interleave their bytes.

Some wrapper calls emit compile-time diagnostics when they take a slower
guest drawing path or have reduced hardware behavior. Direct AVR register
access, bootloader functions, raw SPI, RGB LEDs, and Arduino libraries that
assume native AVR execution require changes. Use the AVM APIs for those
device interactions. The tone wrappers use AVM's sequence format.
[Audio guide for porting ArduboyTones and ArduboyPlaytune assets](../docs/audio.md)
