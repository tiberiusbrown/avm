# AVM

The Arduboy Virtual Machine (AVM) SDK lets you write games in C or C++ for
Arduboy FX and FX-C. It compiles your game to bytecode and bundles it with
interpreter firmware in an `.arduboy` package. You can play the package in
Ardens or install it on a device with FX flash.

## Get the SDK

Download the `avm-sdk-*` archive for your computer from the
[AVM releases](https://github.com/tiberiusbrown/avm/releases) and extract it.
The release workflow builds SDKs for Linux (x86-64 and ARM64), Windows (x86-64),
and macOS (Apple silicon). Keep the extracted directories together. The tools
find the sysroot and firmware relative to their own location.

For the project below, install CMake 3.20 or newer and a build tool for your
CMake generator, such as Ninja. The SDK includes the compiler and firmware, so
you can build the game without installing the Arduino IDE or an AVR toolchain.
If you already have an AVM source build, `cmake --build build --config RelWithDebInfo --parallel --target avm_sdk_install`
installs the SDK under `build/avm-sdk-install`.

| SDK location | What it provides |
| --- | --- |
| `bin/` | The `avm-clang` C/C++ driver, `avm-ld` linker, `avm-image` packager, and tools for assembly, archives, and inspecting ELF files. |
| `bin/avm/` | Interpreter firmware for Arduboy FX (`interp.hex`) and FX-C (`interp.fxc.hex`). |
| `sysroot/` | Target headers and libraries, startup code, the C runtime, freestanding C++ headers, Arduboy2 compatibility, and AVM APIs for graphics, input, audio, and saves. |
| `share/avm/cmake/` | The CMake package that provides `avm_add_program()`. |
| `bin/avm-lldb`, `bin/avm-prof` | Source-level debugging and cycle profiling in the bundled Ardens emulator integration. Included in release SDKs. |
| `bin/avm_music.py`, `bin/avm_playtune.py` | Optional Python tools for compiling music and sound effects and converting ArduboyPlaytune scores. |

## Create an Arduboy game

In a new project directory, save the following as `game.c`. It uses the native
AVM runtime from `<avm.h>`. Use Left and Right to move the square across the
screen.

```c
#include <avm.h>

int main(void)
{
    const uint8_t size = 8;
    const int16_t max_x = (int16_t)avm_get_system_width() - size;
    const int16_t y = ((int16_t)avm_get_system_height() - size) / 2;
    int16_t x = max_x / 2;

    avm_set_frame_rate(60);
    for (;;) {
        avm_wait_frame();
        const uint8_t buttons = avm_buttons();
        if ((buttons & AVM_BUTTON_L) && x > 0)
            --x;
        if ((buttons & AVM_BUTTON_R) && x < max_x)
            ++x;

        avm_draw_filled_rect_white(x, y, size, size);
        avm_display(AVM_CLEAR_BUFFER);
    }
}
```

Save this `CMakeLists.txt` next to it. `LANGUAGES NONE` lets the SDK helper
invoke AVM Clang directly. The default startup calls `main()`. Each call to
`avm_display(AVM_CLEAR_BUFFER)` shows the frame and clears the buffer for the
next one.

```cmake
cmake_minimum_required(VERSION 3.20)
project(MyArduboyGame LANGUAGES NONE)
find_package(AVM CONFIG REQUIRED)

avm_add_program(my_game
    SOURCES game.c
    PACKAGE
    TITLE "My Arduboy Game"
)
```

From the project directory, replace `/path/to/avm-sdk` with the path to the
extracted SDK. On Windows, for example, use `C:/dev/avm-sdk`.

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo -DAVM_DIR="/path/to/avm-sdk/share/avm/cmake"
cmake --build build --config RelWithDebInfo --parallel --target my_game
```

Add more source files to `SOURCES` and project header directories to
`INCLUDE_DIRS` as your game grows.

## Run and package the game

| File under `build/my_game/` | Use |
| --- | --- |
| `my_game.fx.arduboy` | Play or distribute this package for Arduboy FX. |
| `my_game.fxc.arduboy` | Play or distribute this package for Arduboy FX-C. |
| `my_game.elf` | Keep this for debugging, profiling, or repackaging. It contains the linked game and debug symbols. |
| `my_game.bin` | Load this raw game image alongside the matching interpreter during development. |

Both packages contain the same game image as `fxdata.bin` and the interpreter
firmware for their respective devices. Drag `my_game.fx.arduboy` into the
[Ardens player](https://tiberiusbrown.github.io/Ardens/player.html) to try
the game. On hardware, install the matching package with an FX-compatible tool
that loads both the interpreter firmware and the FX data.

To step through your game, open the ELF with `avm-lldb` and set a breakpoint
on `main`. Use `avm-prof` to measure where a frame spends its
cycles. [Debugger guide](docs/lldb.md) · [Profiling guide](docs/profiling.md)

## Performance

Native Arduboy2 games execute AVR instructions directly. AVM fetches and
interprets bytecode from FX flash, so tight loops for physics, collisions, or
per-pixel drawing can cost considerably more. The runtime draws sprites,
tile maps, and filled rectangles in native AVR code.

| Workload | Native Arduboy2 cycles | AVM Arduboy2 wrapper cycles | Direct AVM runtime cycles |
| --- | ---: | ---: | ---: |
| Fixed-point platform movement | 3,498 | 80,847 | 23,433 |
| Animated plus-mask actors | 23,129 | 25,930 | 22,666 |
| Score HUD and integer formatting | 133,500 | 174,716 | 17,372 |
| OLED transfer and framebuffer clear | 18,450 | 18,623 | 18,657 |
| Complete scrolling game frame | 161,987 | 91,017 | 34,937 |

The workloads were measured in Ardens with interrupts disabled. The direct
build uses equivalent drawing and game logic, including batched tile maps
and whole-string formatting where applicable.
[Cycle comparison](https://github.com/tiberiusbrown/avm/blob/master/bench/reference/cycles_arduboy2.md)

- **Sprites.** The wrapper's `Sprites` and `SpritesB` calls can use the same native
  renderer as the AVM sprite APIs. Reuse a sheet with `avm_set_sprite()` and
  draw a visible map window with one `avm_draw_tilemap_*` call. For frequently
  drawn bitmaps or separate masks, convert the assets to sprite sheets or
  interleaved plus-mask data to use the native renderer.
- **Text.** The wrapper's `print()` manages the cursor and wrapping per character.
  Black-and-white glyphs at 1× or 2× use native sprites. Larger and inverted
  glyphs use guest drawing. `avm_draw_text()` renders a whole string in one
  call, and `avm_draw_textf()` formats directly into the draw without a
  temporary output buffer. Choose a font at the size you want and provide
  line breaks explicitly.
- **Music and sound.** Hardware tone mode uses timers to generate square waves
  and spends CPU time on note sequencing. Synthesized audio mixes each sample
  in an interrupt. In a four-song benchmark, synthesis alone averaged
  **16–18% of the CPU** at the default rate. The 8 kHz option halves the
  interrupt frequency. [Audio CPU costs](docs/audio.md)
- **RAM and flash.** Keep frequently accessed state in RAM. Reads from FX
  flash pay SPI setup costs, including ordinary `const` data in the flash
  window. In one benchmark, copying 256 bytes took 1,585 cycles from RAM and
  4,576 from FX flash. Stream assets through native drawing calls or copy
  contiguous data in blocks to spread the setup cost over more bytes.
  [Instruction timings](https://github.com/tiberiusbrown/avm/blob/master/bench/reference/cycles_instruction.txt)

A 16 ms frame has 256,000 cycles at 16 MHz. Profile a busy scene with the
audio mode you plan to ship. [Profiling guide](docs/profiling.md)

## What the hardware means for your game

- **Code and assets live in FX flash.** The AVR runs the interpreter, which
  reads AVM bytecode from external flash. The runtime uses native AVR routines
  for operations such as sprite drawing and audio. Prefer those APIs for work
  you do every frame. An original Arduboy needs an FX flash upgrade to run AVM
  games.
- **Budget writable memory.** Globals and heap allocations share 1 KiB of RAM.
  There is a separate 256-byte stack and a built-in 1 KiB framebuffer for the
  128×64 display. Keep local arrays and call chains small. To get a stack
  usage summary at link time, add `LINK_OPTIONS -Wl,--avm-print-stack-usage`
  to `avm_add_program()`.
- **Keep assets in flash.** The toolchain puts eligible `const` globals and
  string literals in a read-only flash window. Declare sprite sheets, fonts,
  and audio assets with `AVM_PROGMEM` where the runtime expects a program-memory
  pointer, and preserve that qualifier in pointers to those assets.
- **Use the target's data sizes.** `int` and ordinary data pointers are 16 bits.
  Program-memory and function pointers are 24 bits. AVM is little-endian with
  byte-aligned types. Use explicit layouts and fixed-width types for asset
  formats and save files shared with host tools.
- **Use runtime APIs for device access.** `<avm.h>` provides graphics, input,
  timing, audio, and per-game saves through the interpreter. The SDK also
  provides Arduboy2 compatibility for porting existing sketches.

The [AVM runtime guide](runtime/README.md) covers the
native APIs, asset formats, startup, and C and C++ library support. See the
[AVM architecture](https://github.com/tiberiusbrown/avm/blob/master/docs/arch.md) for the full memory model and the
[audio guide](docs/audio.md) for sound and music.
The [audio demo](https://github.com/tiberiusbrown/avm/tree/master/projects/audio_demo)
and [LaserTank port](https://github.com/tiberiusbrown/avm/tree/master/projects/lasertank_port)
show how to build larger projects with the installed SDK.

Browse the [online SDK guides](https://tiberiusbrown.github.io/avm/) and
[runtime API reference](https://tiberiusbrown.github.io/avm/group__avm__runtime.html).
To build the site locally, run `doxygen Doxyfile` from the repository root
with Doxygen 1.9.8 or newer and open `build/docs/html/index.html`.
