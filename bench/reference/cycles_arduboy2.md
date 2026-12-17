# Arduboy2 cycle comparison

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. AVM uses the SDK wrapper (O2), and native AVR uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot. Rows are sorted by descending AVM / AVR ratio.

Break overhead was 35 AVM cycles and 1 native AVR cycles.

| Workload | Native AVR cycles | AVM cycles | AVM / AVR |
| --- | ---: | ---: | ---: |
| Particle simulation and pixel plotting | 1899 | 47784 | 25.16x |
| Fixed-point platform movement | 3498 | 85479 | 24.44x |
| Triangle outlines | 41456 | 947508 | 22.86x |
| Input release and held-state checks | 105 | 2355 | 22.43x |
| Circle outlines | 26074 | 576428 | 22.11x |
| Headerless bitmap icons | 21939 | 415139 | 18.92x |
| External-mask actors | 24305 | 441500 | 18.16x |
| Enemy pursuit and hitbox checks | 13601 | 228559 | 16.80x |
| Filled triangles | 122414 | 1994934 | 16.30x |
| Input press and action dispatch | 179 | 2307 | 12.89x |
| Rounded rectangle outlines | 32989 | 302470 | 9.17x |
| Lines, circles and health bars | 57371 | 341991 | 5.96x |
| Scaled title text | 166623 | 530846 | 3.19x |
| Rectangle outlines | 21049 | 51039 | 2.42x |
| Filled circles | 136250 | 272884 | 2.00x |
| Score HUD and integer formatting | 133500 | 194915 | 1.46x |
| Wrapped dialog text | 262101 | 371355 | 1.42x |
| Fullscreen white fill | 2829 | 3636 | 1.29x |
| Animated plus-mask actors | 23129 | 25930 | 1.12x |
| OLED transfer and framebuffer clear | 18450 | 18625 | 1.01x |
| Scrolling tile background | 92170 | 83155 | 0.90x |
| Filled rounded rectangles | 203415 | 167506 | 0.82x |
| Complete scrolling game frame | 161987 | 99078 | 0.61x |
| Self-masked effects and erase | 36065 | 20531 | 0.57x |
| Filled rectangles | 181929 | 19371 | 0.11x |
