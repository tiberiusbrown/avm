#ifndef AVM_ARDUBOY_SPRITES_H
#define AVM_ARDUBOY_SPRITES_H

#include <avm.h>

class Sprites {
public:
    static void drawOverwrite(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                              uint8_t frame)
    {
        avm_draw_sprite_overwrite(x, y, bitmap, frame);
    }

    static void drawSelfMasked(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                               uint8_t frame)
    {
        avm_draw_sprite_self_masked(x, y, bitmap, frame);
    }

    static void drawErase(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                          uint8_t frame)
    {
        avm_draw_sprite_erase(x, y, bitmap, frame);
    }

    static void drawPlusMask(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                             uint8_t frame)
    {
        avm_draw_sprite_plus_mask(x, y, bitmap, frame);
    }

    static void drawExternalMask(int16_t x, int16_t y, const uint8_t PROGMEM *bitmap,
                                 const uint8_t PROGMEM *mask, uint8_t frame,
                                 uint8_t mask_frame)
        __attribute__((diagnose_if(true,
            "drawExternalMask renders in AVM guest code; interleave the image and mask and use drawPlusMask for frequent draws",
            "warning")));
};

#endif
