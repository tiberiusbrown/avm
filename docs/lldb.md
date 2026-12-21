# Debugging an AVM game with LLDB

Use the SDK's `avm-lldb` to debug an AVM ELF in the bundled Ardens emulator.
It uses the ELF's symbols and debug information and launches the game with
the matching interpreter. Keep the SDK directories together so the debugger
can find the firmware and packager.

## Start a session

Build the game with `-g` and keep the `.elf` file. The SDK's
`avm_add_program()` already adds `-g`. With the SDK's `bin` directory on your
path, open the ELF from the [SDK quickstart](../README.md).

```sh
avm-lldb build/my_game/my_game.elf
```

Set a breakpoint before starting the game. For the SDK's default startup,
`main` is a good first stop. In a sketch, use `setup` instead.

```text
(lldb) breakpoint set --name main
(lldb) run
(lldb) thread backtrace
(lldb) next
(lldb) frame variable
```

| Command | Use |
| --- | --- |
| `breakpoint set --name update_player` | Stop in a named function. |
| `breakpoint set --file game.c --line 16` | Stop at a source line that contains executable code. |
| `breakpoint list` | Check which locations resolved. |
| `step`, `next`, `finish` | Step into a call, step over it, or finish the current function. |
| `continue` | Resume to the next stop. |
| `thread step-inst`, `disassemble --frame` | Step one AVM instruction or show the current function's instructions. |
| `frame variable`, `target variable`, `register read` | Inspect locals, globals, or AVM registers. |
| `expr x + 2` | Evaluate an expression in the current frame. Assignments can write existing guest RAM. |

Expressions can read typed data and program-memory pointers. Guest function
calls in expressions are unavailable. In an optimized game, variables may be
unavailable or move between registers and memory. If a line breakpoint stays
pending, try a nearby executable line or disassemble the function and set
an instruction breakpoint. If the ELF was built in a different checkout,
use `settings set target.source-map /old/game /new/game`.

Repeatable inspections can run in batch mode.

```sh
avm-lldb --batch -o "breakpoint set --name main" -o run -o "thread backtrace" build/my_game/my_game.elf
```

## Drive the controls and capture the screen

Use the `avm` commands while the emulator is stopped. If it is running,
press Ctrl-C or use `process interrupt`. This sequence holds Right and A
for 250 ms, continues holding Right for another 100 ms, and then releases
both buttons.

```text
(lldb) avm button press RIGHT A
(lldb) avm run-for 250ms
(lldb) avm button release A
(lldb) avm run-for 100ms
(lldb) avm button set
```

The button names are `UP`, `RIGHT`, `LEFT`, `DOWN`, `A`, and `B`.
`avm button set` replaces the entire held set, and `avm button status`
reports it. `avm run-for` accepts whole `cycles`, `ms`, or `s` at the
emulated 16 MHz clock. It stops at an AVM instruction boundary, so the
actual stop may be just past the deadline. `avm time` reports the current
cycle and `avm stop` reports the stop reason. `avm realtime on` paces execution
to wall time while preserving emulated timing. For conditional breakpoints,
use `continue` instead of `avm run-for`.

For a screenshot in the game's coordinate orientation, stop after drawing
and before the framebuffer is cleared, then capture it.

```text
(lldb) avm display save screen.pgm --mode logical
```

| Capture mode | What it reads |
| --- | --- |
| `logical` | The 128×64 guest framebuffer. With `avm_display(AVM_CLEAR_BUFFER)`, stop before the display call to capture the drawn frame. |
| `visible` | Ardens's rendered view of the OLED, including display filtering. This mode is the default. |
| `controller` | Raw OLED controller RAM. With normal initialization, segment remapping makes this view horizontally mirrored. |

`avm display capture` is an alias for `avm display save`. Each command writes
a grayscale PGM, refuses to overwrite an existing file, and reports the
capture cycle and path. Capturing leaves emulated time unchanged.

## Inspect memory and watch writes

Use `frame variable` or `expr` for typed objects. For a raw byte read, use
`0x01000000 + address` for data space and `0x02000000 + address` for
program space. For example, `memory read --size 1 --count 8 0x01000500`
reads the first eight framebuffer bytes. Code breakpoints use the AVM
program address. Program memory is read-only.

`watchpoint set variable score` watches a named variable with a memory
location. To watch a raw guest address, use `avm watch write 0x500 1`,
which watches the first byte of the framebuffer. `avm watch read` and
`avm watch readwrite` are also available. Use the raw guest data address
with these commands. `avm watch delete ID` removes a watch. Watchpoints
cover guest RAM `0x100`–`0x9ff` and stop at the next AVM instruction
boundary. `avm stop` includes the access address, type, value, and cycle.

## Replay a sequence of inputs

Save this as `inputs.json` to hold Right for 250 ms and then release it.

```json
{
  "version": 1,
  "events": [
    {"cycle": 0, "pressed": ["RIGHT"]},
    {"cycle": 4000000, "pressed": []}
  ]
}
```

```text
(lldb) avm replay load inputs.json
(lldb) avm replay run
```

Cycles are offsets from the stop where you load the replay and must be in
nondecreasing order. Each event replaces the entire held-button set. Use
`avm replay status` to inspect progress, `avm replay pause` to mark a stopped
replay as paused, `avm replay resume` to continue an interrupted replay, and
`avm replay abort` to discard it. A relaunch clears the schedule.
`avm replay export session.json` records the input changes actually applied
since launch, with timing relative to the first change.

Exports record the build and initial peripheral state. Reload them at the
same point in a fresh run of the same build to reproduce the timing. Replay
files carry inputs and launch identity. They do not restore RAM, EEPROM, or
FX saves. To take a cycle profile or reuse the schedule across builds, see
the [profiling guide](profiling.md).
