# Arduboy2 cycle comparison

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. AVM uses the SDK wrapper (O2), and native AVR uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot. Rows are sorted by descending AVM / AVR ratio.

Break overhead was 35 AVM cycles and 1 native AVR cycles.

| Workload | Native AVR cycles | AVM cycles | AVM / AVR |
| --- | ---: | ---: | ---: |
| Particle simulation and pixel plotting | 1899 | 47784 | 25.16x |
| Fixed-point platform movement | 3498 | 82581 | 23.61x |
| Input release and held-state checks | 105 | 2247 | 21.40x |
| Headerless bitmap icons | 21939 | 400117 | 18.24x |
| External-mask actors | 24305 | 418108 | 17.20x |
| Enemy pursuit and hitbox checks | 13601 | 221449 | 16.28x |
| Input press and action dispatch | 179 | 2181 | 12.18x |
| Triangle outlines | 41456 | 485626 | 11.71x |
| Axis-aligned and diagonal lines | 25489 | 209281 | 8.21x |
| Floating-point platform movement | 20186 | 120263 | 5.96x |
| Filled triangles | 122414 | 514000 | 4.20x |
| Lines, circles and health bars | 57371 | 136665 | 2.38x |
| Rounded rectangle outlines | 32989 | 76832 | 2.33x |
| Rectangle outlines | 21049 | 34431 | 1.64x |
| Score HUD and integer formatting | 133500 | 186777 | 1.40x |
| Wrapped dialog text | 262101 | 342444 | 1.31x |
| Fullscreen white fill | 2829 | 3618 | 1.28x |
| Circle outlines | 26074 | 32629 | 1.25x |
| Animated plus-mask actors | 23129 | 25930 | 1.12x |
| OLED transfer and framebuffer clear | 18450 | 18623 | 1.01x |
| Scrolling tile background | 92170 | 83155 | 0.90x |
| Scaled title text | 166623 | 117857 | 0.71x |
| Complete scrolling game frame | 161987 | 95822 | 0.59x |
| Self-masked effects and erase | 36065 | 20531 | 0.57x |
| Filled rounded rectangles | 203415 | 78588 | 0.39x |
| Filled circles | 136250 | 33589 | 0.25x |
| Filled rectangles | 181929 | 19227 | 0.11x |
