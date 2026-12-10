# Dazzle Dash

Dazzle Dash 1.1 is a 50 Hz Arduboy platformer with a 12-level campaign and
individual level practice. The AVM port uses the original maps, sprites,
and sound cues from Peter Brown's ABC game.

## FX data size

| Package | FX data member | Uncompressed size |
| --- | --- | ---: |
| Original ABC 1.1 | `game.bin` | 69,888 bytes (68.25 KiB) |
| AVM 1.1 for FX and FX-C | `fxdata.bin` | 68,352 bytes (66.75 KiB) |

The AVM payload is **1,536 bytes smaller (2.20%)**. The two AVM packages contain
identical FX data. The comparison measures the game payloads inside the
`.arduboy` archives and excludes interpreter firmware and save data.

## Porting notes

The C port keeps the ABC player physics and camera, the 50 Hz game loop, and
both campaign and level practice modes. Sprite sheets and tile maps are
converted to AVM draw formats, and the original two tone channels use AVM audio
streams. Campaign checkpoints, records, and the sound setting use AVM
persistent storage. A level clear earns its time bonus even with zero pickups.

Ardens verification loaded all 12 levels, completed Sleepy Meadow using game
controls on both device variants, and checked scoring, pause, audio, and
campaign save and restore. Six AVM regression suites passed.

## Controls

- Left and Right move. Hold A to jump higher. Up and Down look around.
- B pauses during a level and goes back in menus. A selects a menu item.
- Level Select starts a practice run and displays each level's high score and
  best time. Practice records are saved independently of campaign progress.
- The campaign saves at level completion and on a lost life. The AVM build
  uses a fresh save format.

## Build

Enable the examples and build the game from the AVM repository root.

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo -DAVM_BUILD_EXAMPLES=ON
cmake --build build --config RelWithDebInfo --parallel --target dazzle_dash_port
```

The project can also build against an installed AVM SDK.

```sh
cmake -S projects/dazzle_dash_port -B build/dazzle-dash-sdk \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo -DAVM_SDK_ROOT=/path/to/avm-sdk
cmake --build build/dazzle-dash-sdk --config RelWithDebInfo --parallel
```

The build refreshes [the Arduboy FX package](dazzle_dash_port.arduboy) and
[the Arduboy FX-C package](dazzle_dash_port.fxc.arduboy) here. Both packages
contain the same AVM game and have firmware for their respective devices.
The game ELF stays in the build directory as `dazzle_dash_port_game.elf`.

## Assets

The build uses checked-in AVM assets. Regeneration uses Pillow, the AVM audio
compiler in this checkout, and the original ABC `examples/platformer` folder.

```sh
python3 projects/dazzle_dash_port/import_assets.py /path/to/abc/examples/platformer
```

Programming by Peter Brown. Tiles and sprites by Kenney. Levels by Luke Brown
and Peter Brown. [Original ABC source](https://github.com/tiberiusbrown/abc/tree/896b5d6d/examples/platformer) · [ABC license](LICENSE.md)
