# Profiling an AVM game

Use the SDK's `avm-prof` to find the parts of your game that use the most
emulated cycles. It runs the game in the SDK's Ardens emulator and uses the
ELF to attribute the costs to functions and source lines.

## Record and read a profile

Build the game with optimizations and `-g`. The default settings in
`avm_add_program()` enable both. With the SDK's `bin` directory on your path,
record a five-second window from the [SDK quickstart](../README.md).

```sh
avm-prof record build/my_game/my_game.elf --warmup 1s --for 5s -o run.avmp
avm-prof report run.avmp --top 10 --html profile.html
```

Open `profile.html` in a browser. It contains function totals, annotated
source, and AVM disassembly. The `.avmp` file holds the samples and source
information available at recording time. You can generate another report
from it after moving the ELF.

`--warmup` advances the emulated game before counting cycles. Omit it to
measure from AVM entry. Durations accept whole `cycles`, `ms`, or `s`.
Choose unused output filenames. If the game stops before the requested
window ends, the recorder writes an incomplete profile with the stop reason
and exits with status 2.

## Interpret the results

Elapsed cycles measure the time between AVM instructions on the emulated
16 MHz AVR. Each interval can include native interpreter work, interrupts,
and idle time. At 16 MHz, 16,000 cycles are one millisecond, and a 16 ms
frame interval spans 256,000 cycles. The recorder may end a little beyond its
requested time because stopping occurs at an AVM instruction boundary.

- Start with the function table and look at execution counts as well as cycle
  totals. A large total can come from a cheap function called many times.
- Time under `avm_wait_frame` or `avm_next_frame` can include time spent
  waiting for the clock. Inspect work on update and draw paths when looking
  for a frame's computational cost.
- Optimizations can inline functions or move instructions between lines.
  Use inline-call information and the instruction view to verify the source
  attribution. When source paths have moved, use `--source-map OLD=NEW`
  when recording or generating a report.
- Add `--native` to `record` to see AVR interpreter routine costs and the
  split between active and idle cycles. This is another view of the same
  execution window. Read its totals independently from the AVM source totals.

## Compare two builds

Keep an ELF for each version and choose a reproducible workload. For example,
profile the same menu navigation or the same few seconds of gameplay. Use a
[button replay](lldb.md) so both runs see the
same input at the same emulated cycles. The standalone profiler schedules
replay offsets from game entry, including any events during warmup.

If your schedule came from `avm replay export`, remove the launch binding
with the following command. Align the input offsets with where you want the
sequence to start in the standalone run.

```sh
avm-prof inputs portable exported.json -o inputs.json
```

```sh
avm-prof record before.elf --warmup 1s --for 5s --replay inputs.json -o before.avmp
avm-prof record after.elf --warmup 1s --for 5s --replay inputs.json -o after.avmp
avm-prof diff before.avmp after.avmp --html diff.html
```

Use the same SDK, input events, warmup, and recording duration where
possible. The diff reports changes in the firmware, input schedule, initial
peripherals, and final display before showing cycle differences. Check these
when two versions appear to have done different work. Functions match by
linkage name and compilation unit. Source-line comparisons become tentative
when the recorded source content differs.

## Profile a section in LLDB

When a breakpoint is a better start marker than a warmup duration, stop
there in [avm-lldb](lldb.md) and start the profile. You can use multiple
steps or timed runs in the same window.

```text
(lldb) avm profile start
(lldb) avm run-for 250ms
(lldb) avm profile stop
(lldb) avm profile report --top 10
(lldb) avm profile save section.avmp
```

Use `avm profile start --native` to collect AVR routine costs as well, or
`avm profile status` to inspect an active collection. Relaunching the game
resets the profile. Use `avm-prof report section.avmp --html section.html`
to get the browser view of an interactive capture.
