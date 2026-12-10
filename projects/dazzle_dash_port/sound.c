#include "game.h"

#include "sounds.inc"

typedef struct {
    uint8_t const AVM_PROGMEM *primary;
    uint8_t const AVM_PROGMEM *secondary;
} Tone;

static const AVM_PROGMEM Tone tones[] = {
    [SOUND_JUMP] = { jump_primary, jump_secondary },
    [SOUND_MOB_JUMP] = { mob_jump_primary, mob_jump_secondary },
    [SOUND_SPRING] = { spring_primary, NULL },
    [SOUND_COIN] = { coin_primary, NULL },
    [SOUND_SUPERCOIN] = { supercoin_primary, supercoin_secondary },
    [SOUND_KEY] = { key_primary, key_secondary },
    [SOUND_LEVEL_START] = { level_start_primary, NULL },
    [SOUND_DAMAGE] = { damage_primary, damage_secondary },
    [SOUND_HEAL] = { heal_primary, heal_secondary },
    [SOUND_DEATH] = { death_primary, death_secondary },
    [SOUND_LEVEL_COMPLETE] = { level_complete_primary, NULL },
};

void apply_sound_setting(void)
{
    if (records.sound_on)
        avm_audio_enable();
    else
        avm_audio_disable();
}

void play_sound(Sound sound)
{
    if (!records.sound_on)
        return;
    if (sound == SOUND_TALLY) {
        avm_audio_tone(AVM_NOTE_G4, 16, 12);
        return;
    }
    // The original has two tone channels. Primary cues replace the first
    // channel, while other cues use the second unless only the first is free.
    Tone const AVM_PROGMEM *tone = &tones[sound];
    uint8_t status = avm_audio_status();
    if (tone->secondary && ((status & 4) == 0 || (status & 1) != 0))
        avm_audio_sfx(tone->secondary);
    else
        avm_audio_play(tone->primary);
}
