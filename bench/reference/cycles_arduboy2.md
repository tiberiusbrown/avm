# Arduboy2 cycle comparison

> **For new games, prefer the [native AVM runtime APIs](../../runtime/README.md).**

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. Native Arduboy2 uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Both AVM builds use O2. The wrapper uses the Arduboy2 API, and the runtime build calls the AVM APIs directly. Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot. The two AVM builds are checked for identical framebuffer and OLED output on shared graphics workloads.

The direct runtime uses a batched tile map, sprite headers on bitmaps, and explicit line breaks for the dialog. The 2× title glyphs are stored at their rendered size. A dash marks a drawing workload without a comparable direct runtime primitive. AVM has no external-mask sprite routine. Its plus-mask routines use interleaved image and mask bytes. Rows are sorted by descending wrapper / native ratio.

Adjacent-break overhead in cycles was 1 on native AVR, 35 with the AVM wrapper, and 35 with the AVM runtime.

| Workload | Native Arduboy2 cycles | AVM Arduboy2 wrapper cycles | AVM runtime cycles | Wrapper / native | Runtime / native |
| --- | ---: | ---: | ---: | ---: | ---: |
| Particle simulation and pixel plotting | 1899 | 47784 | 24987 | 25.16x | 13.16x |
| Fixed-point platform movement | 3498 | 80847 | 23433 | 23.11x | 6.70x |
| Input release and held-state checks | 105 | 2247 | 2247 | 21.40x | 21.40x |
| Headerless bitmap icons | 21939 | 397097 | 10869 | 18.10x | 0.50x |
| External-mask actors | 24305 | 408732 | — | 16.82x | — |
| Enemy pursuit and hitbox checks | 13601 | 215329 | 57422 | 15.83x | 4.22x |
| Input press and action dispatch | 179 | 2181 | 2181 | 12.18x | 12.18x |
| Triangle outlines | 41456 | 478002 | — | 11.53x | — |
| Axis-aligned and diagonal lines | 25489 | 205625 | — | 8.07x | — |
| Floating-point platform movement | 20186 | 114713 | 62370 | 5.68x | 3.09x |
| Filled triangles | 122414 | 513152 | — | 4.19x | — |
| Lines, circles and health bars | 57371 | 133093 | — | 2.32x | — |
| Rounded rectangle outlines | 32989 | 74680 | — | 2.26x | — |
| Rectangle outlines | 21049 | 32247 | 11805 | 1.53x | 0.56x |
| Score HUD and integer formatting | 133500 | 174716 | 17372 | 1.31x | 0.13x |
| Fullscreen white fill | 2829 | 3618 | 2832 | 1.28x | 1.00x |
| Wrapped dialog text | 262101 | 320412 | 25271 | 1.22x | 0.10x |
| Circle outlines | 26074 | 30733 | — | 1.18x | — |
| Animated plus-mask actors | 23129 | 25930 | 22666 | 1.12x | 0.98x |
| OLED transfer and framebuffer clear | 18450 | 18623 | 18657 | 1.01x | 1.01x |
| Scrolling tile background | 92170 | 83155 | 62734 | 0.90x | 0.68x |
| Scaled title text | 166623 | 110859 | 12232 | 0.67x | 0.07x |
| Self-masked effects and erase | 36065 | 20531 | 17301 | 0.57x | 0.48x |
| Complete scrolling game frame | 161987 | 91017 | 34937 | 0.56x | 0.22x |
| Filled rounded rectangles | 203415 | 76692 | — | 0.38x | — |
| Filled circles | 136250 | 31693 | — | 0.23x | — |
| Filled rectangles | 181929 | 17467 | 6012 | 0.10x | 0.03x |
