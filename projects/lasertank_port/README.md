# LaserTank

This AVM port of Peter Brown’s ABC game includes all 2,250 puzzles across the
standard set and three tutorial sets. It preserves their hints, authors,
difficulty labels, and original high-score listings.

## FX data size

| Package | Game data member | Uncompressed size |
| --- | --- | ---: |
| Original ABC 1.0 | `game.bin` | 625,664 bytes (611 KiB) |
| AVM 1.0 for FX and FX-C | `fxdata.bin` | 590,080 bytes (576.25 KiB) |

The AVM payload is **35,584 bytes smaller (5.69%)**. Both AVM packages contain
identical game data. The comparison measures the game data members of the
`.arduboy` archives.

## Controls and porting notes

- D-pad turns and moves the tank. A fires. Reach a flag to complete the puzzle.
- Tap B to pause. Hold B and use the D-pad to pan in Normal and Small views.
  The pause menu offers one-action Undo, hints, and display and sound settings.
- Level selection uses Up and Down for adjacent levels and Left and Right
  for 100-level jumps.

The C implementation uses a 30 Hz frame cap, native AVM tilemap drawing, and
AVM audio streams. The catalog stays in program space as one binary asset
with 24-bit offsets. The live board and undo snapshot use packed tile layers
so they fit beside the AVM save data for settings and completed levels.

Ardens loaded all 2,250 boards on both device variants and matched them
against the ABC source. Both variants completed the first Basic Objects
tutorial in 30 moves and passed pause, undo, laser, tunnel, and save checks
with native bounds checks enabled.

## Build

Enable the examples from the AVM repository root.

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo -DAVM_BUILD_EXAMPLES=ON
cmake --build build --config RelWithDebInfo --parallel --target lasertank_port
```

The project can also build against an installed AVM SDK.

```sh
cmake -S projects/lasertank_port -B build/lasertank-sdk \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo -DAVM_SDK_ROOT=/path/to/avm-sdk
cmake --build build/lasertank-sdk --config RelWithDebInfo --parallel
```

Both builds refresh the playable copies here and keep the ELF in the build
directory as `lasertank_port_game.elf`.
[Arduboy FX](lasertank_port.arduboy) · [Arduboy FX-C](lasertank_port.fxc.arduboy)

The build uses checked-in assets. Regeneration uses Pillow, the AVM audio
compiler, and the original ABC checkout.

```sh
python3 projects/lasertank_port/import_assets.py /path/to/arduboy_lasertank
```

Original game by Jim Kindley and JEK Software. The Arduboy port is by Peter
Brown. [Original Arduboy source](https://github.com/tiberiusbrown/arduboy_lasertank)
· [Port license](LICENSE.md)
