# Arduboy2 cycle comparison

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. AVM uses the SDK wrapper (O2), and native AVR uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot. Rows are sorted by descending AVM / AVR ratio.

Break overhead was 35 AVM cycles and 1 native AVR cycles.

| Workload | Native AVR cycles | AVM cycles | AVM / AVR |
| --- | ---: | ---: | ---: |
| Particle simulation and pixel plotting | 1899 | 47784 | 25.16x |
| Fixed-point platform movement | 3498 | 85479 | 24.44x |
| Input release and held-state checks | 105 | 2355 | 22.43x |
| Headerless bitmap icons | 21939 | 415139 | 18.92x |
| External-mask actors | 24305 | 441500 | 18.16x |
| Enemy pursuit and hitbox checks | 13601 | 228559 | 16.80x |
| Input press and action dispatch | 179 | 2307 | 12.89x |
| Triangle outlines | 41456 | 504202 | 12.16x |
| Axis-aligned and diagonal lines | 25489 | 216049 | 8.48x |
| Floating-point platform movement | 20186 | 126360 | 6.26x |
| Filled triangles | 122414 | 539776 | 4.41x |
| Lines, circles and health bars | 57371 | 139279 | 2.43x |
| Rounded rectangle outlines | 32989 | 79584 | 2.41x |
| Rectangle outlines | 21049 | 34575 | 1.64x |
| Score HUD and integer formatting | 133500 | 190843 | 1.43x |
| Wrapped dialog text | 262101 | 349824 | 1.33x |
| Fullscreen white fill | 2829 | 3636 | 1.29x |
| Circle outlines | 26074 | 33509 | 1.29x |
| Animated plus-mask actors | 23129 | 25930 | 1.12x |
| OLED transfer and framebuffer clear | 18450 | 18625 | 1.01x |
| Scrolling tile background | 92170 | 83155 | 0.90x |
| Scaled title text | 166623 | 120573 | 0.72x |
| Complete scrolling game frame | 161987 | 97207 | 0.60x |
| Self-masked effects and erase | 36065 | 20531 | 0.57x |
| Filled rounded rectangles | 203415 | 80476 | 0.40x |
| Filled circles | 136250 | 34613 | 0.25x |
| Filled rectangles | 181929 | 19371 | 0.11x |
