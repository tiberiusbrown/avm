# Arduboy2 cycle comparison

Elapsed ATmega32U4 cycles in Ardens after subtracting adjacent-break overhead. AVM uses the SDK wrapper (O2), and native AVR uses Arduboy2 6.0.0 with Arduino AVR Core 1.8.6 (avr-g++ -O2). Boot, workload setup, and result checks are outside the timed intervals. Interrupts are disabled after boot.

Break overhead was 35 AVM cycles and 1 native AVR cycles.

| Workload | Native AVR cycles | AVM cycles | AVM / AVR |
| --- | ---: | ---: | ---: |
| Input press and action dispatch | 179 | 2307 | 12.89x |
| Input release and held-state checks | 105 | 2355 | 22.43x |
| Enemy pursuit and hitbox checks | 13601 | 268743 | 19.76x |
| Fixed-point platform movement | 3498 | 102989 | 29.44x |
| Particle simulation and pixel plotting | 1899 | 47784 | 25.16x |
| Scrolling tile background | 92170 | 83155 | 0.90x |
| Animated plus-mask actors | 23129 | 25930 | 1.12x |
| Self-masked effects and erase | 36065 | 20531 | 0.57x |
| External-mask actors | 24305 | 3015842 | 124.08x |
| Headerless bitmap icons | 21939 | 1675213 | 76.36x |
| Lines, circles and health bars | 57371 | 527371 | 9.19x |
| Score HUD and integer formatting | 133500 | 199534 | 1.49x |
| Wrapped dialog text | 262101 | 381830 | 1.46x |
| Scaled title text | 166623 | 834707 | 5.01x |
| OLED transfer and framebuffer clear | 18450 | 18625 | 1.01x |
| Complete scrolling game frame | 161987 | 102805 | 0.63x |
