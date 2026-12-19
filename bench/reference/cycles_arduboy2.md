# Arduboy2 cycle comparison

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. AVM uses the SDK wrapper (O2), and native AVR uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot. Rows are sorted by descending AVM / AVR ratio.

Break overhead was 35 AVM cycles and 1 native AVR cycles.

| Workload | Native AVR cycles | AVM cycles | AVM / AVR |
| --- | ---: | ---: | ---: |
| Particle simulation and pixel plotting | 1899 | 47784 | 25.16x |
| Fixed-point platform movement | 3498 | 80847 | 23.11x |
| Input release and held-state checks | 105 | 2247 | 21.40x |
| Headerless bitmap icons | 21939 | 397017 | 18.10x |
| External-mask actors | 24305 | 408412 | 16.80x |
| Enemy pursuit and hitbox checks | 13601 | 215329 | 15.83x |
| Input press and action dispatch | 179 | 2181 | 12.18x |
| Triangle outlines | 41456 | 478258 | 11.54x |
| Axis-aligned and diagonal lines | 25489 | 206329 | 8.09x |
| Floating-point platform movement | 20186 | 114713 | 5.68x |
| Filled triangles | 122414 | 512912 | 4.19x |
| Lines, circles and health bars | 57371 | 133909 | 2.33x |
| Rounded rectangle outlines | 32989 | 74936 | 2.27x |
| Rectangle outlines | 21049 | 32247 | 1.53x |
| Score HUD and integer formatting | 133500 | 174716 | 1.31x |
| Fullscreen white fill | 2829 | 3618 | 1.28x |
| Wrapped dialog text | 262101 | 320412 | 1.22x |
| Circle outlines | 26074 | 30733 | 1.18x |
| Animated plus-mask actors | 23129 | 25930 | 1.12x |
| OLED transfer and framebuffer clear | 18450 | 18623 | 1.01x |
| Scrolling tile background | 92170 | 83155 | 0.90x |
| Scaled title text | 166623 | 110859 | 0.67x |
| Self-masked effects and erase | 36065 | 20531 | 0.57x |
| Complete scrolling game frame | 161987 | 91017 | 0.56x |
| Filled rounded rectangles | 203415 | 76692 | 0.38x |
| Filled circles | 136250 | 31693 | 0.23x |
| Filled rectangles | 181929 | 17467 | 0.10x |
