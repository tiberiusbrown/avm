// Simple 5x7 printable-ASCII font for the AVM text runtime.
//
// Character range: 0x20 (' ') through 0x7e ('~').
// Bitmap format: one page per glyph, five column bytes, bit 0 at the top.
// Coordinates: glyphs are rendered from baseline_y - 7 through baseline_y - 1.
// image_offset is relative to the glyph-table base (font object + 3).
//
// Usage:
//   set_text_font((const avm_font_t AVM_PROGMEM *)&avm_font_5x7);
//
// The cast is needed because the concrete storage type includes the trailing
// glyph-image array, while avm_font_t represents the variable-length prefix.

#include <stddef.h>
#include <stdint.h>

#include <avm.h>

#include "font_5x7_layout.h"

#define AVM_U16_LE(value)                                                     \
        (uint8_t)((value) & 0xffu),                                           \
        (uint8_t)(((value) >> 8) & 0xffu)

#define AVM_FONT_5X7_OFFSET(index)                                            \
    (AVM_FONT_5X7_IMAGE_BASE + ((index) - AVM_FONT_5X7_FIRST) * AVM_FONT_5X7_IMAGE_BYTES)

#define AVM_FONT_5X7_GLYPH(code)                                             \
    7, -7, 5, 0, AVM_U16_LE(AVM_FONT_5X7_OFFSET((uint32_t)(code))), 6

#define AVM_FONT_5X7_SPACE(code)                                             \
    0, 0, 0, 0, AVM_U16_LE(AVM_FONT_5X7_OFFSET((uint32_t)(code))), 6

uint8_t const AVM_PROGMEM _avm_font_5x7_storage[] = {
    8,
    (uint8_t)AVM_FONT_5X7_FIRST,
    (uint8_t)AVM_FONT_5X7_COUNT,

    AVM_FONT_5X7_SPACE(0x20), // 0x20 ' '
    AVM_FONT_5X7_GLYPH(0x21), // 0x21 '!'
    AVM_FONT_5X7_GLYPH(0x22), // 0x22 '"'
    AVM_FONT_5X7_GLYPH(0x23), // 0x23 '#'
    AVM_FONT_5X7_GLYPH(0x24), // 0x24 '$'
    AVM_FONT_5X7_GLYPH(0x25), // 0x25 '%'
    AVM_FONT_5X7_GLYPH(0x26), // 0x26 '&'
    AVM_FONT_5X7_GLYPH(0x27), // 0x27 apostrophe
    AVM_FONT_5X7_GLYPH(0x28), // 0x28 '('
    AVM_FONT_5X7_GLYPH(0x29), // 0x29 ')'
    AVM_FONT_5X7_GLYPH(0x2a), // 0x2a '*'
    AVM_FONT_5X7_GLYPH(0x2b), // 0x2b '+'
    AVM_FONT_5X7_GLYPH(0x2c), // 0x2c ','
    AVM_FONT_5X7_GLYPH(0x2d), // 0x2d '-'
    AVM_FONT_5X7_GLYPH(0x2e), // 0x2e '.'
    AVM_FONT_5X7_GLYPH(0x2f), // 0x2f '/'
    AVM_FONT_5X7_GLYPH(0x30), // 0x30 '0'
    AVM_FONT_5X7_GLYPH(0x31), // 0x31 '1'
    AVM_FONT_5X7_GLYPH(0x32), // 0x32 '2'
    AVM_FONT_5X7_GLYPH(0x33), // 0x33 '3'
    AVM_FONT_5X7_GLYPH(0x34), // 0x34 '4'
    AVM_FONT_5X7_GLYPH(0x35), // 0x35 '5'
    AVM_FONT_5X7_GLYPH(0x36), // 0x36 '6'
    AVM_FONT_5X7_GLYPH(0x37), // 0x37 '7'
    AVM_FONT_5X7_GLYPH(0x38), // 0x38 '8'
    AVM_FONT_5X7_GLYPH(0x39), // 0x39 '9'
    AVM_FONT_5X7_GLYPH(0x3a), // 0x3a ':'
    AVM_FONT_5X7_GLYPH(0x3b), // 0x3b ';'
    AVM_FONT_5X7_GLYPH(0x3c), // 0x3c '<'
    AVM_FONT_5X7_GLYPH(0x3d), // 0x3d '='
    AVM_FONT_5X7_GLYPH(0x3e), // 0x3e '>'
    AVM_FONT_5X7_GLYPH(0x3f), // 0x3f '?'
    AVM_FONT_5X7_GLYPH(0x40), // 0x40 '@'
    AVM_FONT_5X7_GLYPH(0x41), // 0x41 'A'
    AVM_FONT_5X7_GLYPH(0x42), // 0x42 'B'
    AVM_FONT_5X7_GLYPH(0x43), // 0x43 'C'
    AVM_FONT_5X7_GLYPH(0x44), // 0x44 'D'
    AVM_FONT_5X7_GLYPH(0x45), // 0x45 'E'
    AVM_FONT_5X7_GLYPH(0x46), // 0x46 'F'
    AVM_FONT_5X7_GLYPH(0x47), // 0x47 'G'
    AVM_FONT_5X7_GLYPH(0x48), // 0x48 'H'
    AVM_FONT_5X7_GLYPH(0x49), // 0x49 'I'
    AVM_FONT_5X7_GLYPH(0x4a), // 0x4a 'J'
    AVM_FONT_5X7_GLYPH(0x4b), // 0x4b 'K'
    AVM_FONT_5X7_GLYPH(0x4c), // 0x4c 'L'
    AVM_FONT_5X7_GLYPH(0x4d), // 0x4d 'M'
    AVM_FONT_5X7_GLYPH(0x4e), // 0x4e 'N'
    AVM_FONT_5X7_GLYPH(0x4f), // 0x4f 'O'
    AVM_FONT_5X7_GLYPH(0x50), // 0x50 'P'
    AVM_FONT_5X7_GLYPH(0x51), // 0x51 'Q'
    AVM_FONT_5X7_GLYPH(0x52), // 0x52 'R'
    AVM_FONT_5X7_GLYPH(0x53), // 0x53 'S'
    AVM_FONT_5X7_GLYPH(0x54), // 0x54 'T'
    AVM_FONT_5X7_GLYPH(0x55), // 0x55 'U'
    AVM_FONT_5X7_GLYPH(0x56), // 0x56 'V'
    AVM_FONT_5X7_GLYPH(0x57), // 0x57 'W'
    AVM_FONT_5X7_GLYPH(0x58), // 0x58 'X'
    AVM_FONT_5X7_GLYPH(0x59), // 0x59 'Y'
    AVM_FONT_5X7_GLYPH(0x5a), // 0x5a 'Z'
    AVM_FONT_5X7_GLYPH(0x5b), // 0x5b '['
    AVM_FONT_5X7_GLYPH(0x5c), // 0x5c backslash
    AVM_FONT_5X7_GLYPH(0x5d), // 0x5d ']'
    AVM_FONT_5X7_GLYPH(0x5e), // 0x5e '^'
    AVM_FONT_5X7_GLYPH(0x5f), // 0x5f '_'
    AVM_FONT_5X7_GLYPH(0x60), // 0x60 '`'
    AVM_FONT_5X7_GLYPH(0x61), // 0x61 'a'
    AVM_FONT_5X7_GLYPH(0x62), // 0x62 'b'
    AVM_FONT_5X7_GLYPH(0x63), // 0x63 'c'
    AVM_FONT_5X7_GLYPH(0x64), // 0x64 'd'
    AVM_FONT_5X7_GLYPH(0x65), // 0x65 'e'
    AVM_FONT_5X7_GLYPH(0x66), // 0x66 'f'
    AVM_FONT_5X7_GLYPH(0x67), // 0x67 'g'
    AVM_FONT_5X7_GLYPH(0x68), // 0x68 'h'
    AVM_FONT_5X7_GLYPH(0x69), // 0x69 'i'
    AVM_FONT_5X7_GLYPH(0x6a), // 0x6a 'j'
    AVM_FONT_5X7_GLYPH(0x6b), // 0x6b 'k'
    AVM_FONT_5X7_GLYPH(0x6c), // 0x6c 'l'
    AVM_FONT_5X7_GLYPH(0x6d), // 0x6d 'm'
    AVM_FONT_5X7_GLYPH(0x6e), // 0x6e 'n'
    AVM_FONT_5X7_GLYPH(0x6f), // 0x6f 'o'
    AVM_FONT_5X7_GLYPH(0x70), // 0x70 'p'
    AVM_FONT_5X7_GLYPH(0x71), // 0x71 'q'
    AVM_FONT_5X7_GLYPH(0x72), // 0x72 'r'
    AVM_FONT_5X7_GLYPH(0x73), // 0x73 's'
    AVM_FONT_5X7_GLYPH(0x74), // 0x74 't'
    AVM_FONT_5X7_GLYPH(0x75), // 0x75 'u'
    AVM_FONT_5X7_GLYPH(0x76), // 0x76 'v'
    AVM_FONT_5X7_GLYPH(0x77), // 0x77 'w'
    AVM_FONT_5X7_GLYPH(0x78), // 0x78 'x'
    AVM_FONT_5X7_GLYPH(0x79), // 0x79 'y'
    AVM_FONT_5X7_GLYPH(0x7a), // 0x7a 'z'
    AVM_FONT_5X7_GLYPH(0x7b), // 0x7b '{'
    AVM_FONT_5X7_GLYPH(0x7c), // 0x7c '|'
    AVM_FONT_5X7_GLYPH(0x7d), // 0x7d '}'
    AVM_FONT_5X7_GLYPH(0x7e), // 0x7e '~'

    // Two-byte sprite header followed by one frame per glyph. The font
    // offsets still point directly at the columns used by AVM text drawing.
    5, 7,

#include "font_5x7_columns.inc"
};

#undef AVM_FONT_5X7_SPACE
#undef AVM_FONT_5X7_GLYPH
#undef AVM_FONT_5X7_OFFSET
#undef AVM_U24_LE
