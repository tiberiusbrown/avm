#ifndef AVM_ARDUBOY2_FONT_H
#define AVM_ARDUBOY2_FONT_H

#include <avm/pgmspace.h>
#include "font_5x7_layout.h"

template<unsigned glyphs>
struct Arduboy2Font2x {
    uint8_t bytes[2 + glyphs * 20];
};

extern const uint8_t PROGMEM arduboy2_raw_font[];
extern const Arduboy2Font2x<AVM_FONT_5X7_COUNT> PROGMEM arduboy2_ascii_font_2x;
extern const Arduboy2Font2x<256> PROGMEM arduboy2_raw_font_2x;

#endif
