#include <avm/tones.h>

/* Interpreter-private SRAM contract: docs/audio.md, "Tone mode", and
   interp/interp.asm. Update these addresses with any layout change. The voice
   records reuse AVMS state, so they are meaningful only in tone mode. */
#define TONES_MODE (*(uint8_t const volatile *)0x0a27)
#define TONES_STATUS0 (*(uint8_t const volatile *)0x0a39)
#define TONES_STATUS1 (*(uint8_t const volatile *)0x0a44)
#define TONES_STATUS2 (*(uint8_t const volatile *)0x0a62)

/* Bit 23 of a legacy play source selects SRAM. */
#define TONES_RAM_SOURCE 0x800000UL

void __avm_tones_play(uint32_t source, uint8_t voice);
void __avm_tones_play_flash(uint16_t const AVM_PROGMEM *sequence, uint8_t voice);

void avm_tones_play(uint8_t voice, uint16_t const AVM_PROGMEM *sequence) {
    __avm_tones_play_flash(sequence, voice);
}

void avm_tones_play_ram(uint8_t voice, uint16_t const *sequence) {
    __avm_tones_play(TONES_RAM_SOURCE | (uintptr_t)sequence, voice);
}

uint8_t avm_tones_playing(void) {
    if(!TONES_MODE)
        return 0;
    uint8_t voices = 0;
    if(TONES_STATUS0)
        voices |= AVM_TONES_VOICE(AVM_TONES_MELODY);
    if(TONES_STATUS1)
        voices |= AVM_TONES_VOICE(AVM_TONES_HARMONY);
    if(TONES_STATUS2)
        voices |= AVM_TONES_VOICE(AVM_TONES_EFFECT);
    return voices;
}
