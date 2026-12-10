#include "game.h"

extern const AVM_PROGMEM uint8_t lasertank_catalog[];

static_assert(sizeof(Level) == 21, "level catalog record layout");

Level const AVM_PROGMEM *level_record(uint8_t set, uint16_t level)
{
    uint16_t index = level_sets[set].first + level;
    return (Level const AVM_PROGMEM *)(lasertank_catalog + index * sizeof(Level));
}

uint8_t const AVM_PROGMEM *level_data(uint8_t const AVM_PROGMEM *offset)
{
    const unsigned _BitInt(24) address = read16(offset) | ((unsigned _BitInt(24))offset[2] << 16);
    return lasertank_catalog + address;
}

#include "graphics.inc"
#include "sets.inc"
#include "sounds.inc"

static const AVM_PROGMEM char difficulty_0[] = "Tutorial";
static const AVM_PROGMEM char difficulty_1[] = "Kids";
static const AVM_PROGMEM char difficulty_2[] = "Easy";
static const AVM_PROGMEM char difficulty_3[] = "Medium";
static const AVM_PROGMEM char difficulty_4[] = "Hard";
static const AVM_PROGMEM char difficulty_5[] = "Deadly";

char const AVM_PROGMEM *const AVM_PROGMEM difficulties[6] = {
    difficulty_0, difficulty_1, difficulty_2, difficulty_3, difficulty_4, difficulty_5,
};

typedef struct {
    uint8_t const AVM_PROGMEM *primary, *secondary;
} Tone;

static const AVM_PROGMEM Tone tones[] = {
    [SFX_SHOOT] = { shoot_primary, shoot_secondary },
    [SFX_MOVE] = { move_primary, move_secondary },
    [SFX_VICTORY] = { victory_primary, NULL },
    [SFX_DEFEAT] = { defeat_primary, NULL },
    [SFX_TUNNEL] = { tunnel_primary, tunnel_secondary },
    [SFX_REFLECT] = { reflect_primary, reflect_secondary },
    [SFX_PUSH] = { push_primary, push_secondary },
    [SFX_MOVER] = { mover_primary, mover_secondary },
    [SFX_BREAK] = { break_primary, break_secondary },
};

void apply_sound_setting(void)
{
    if (save.sound)
        avm_audio_enable();
    else
        avm_audio_disable();
}

void play_sound(Sound sound)
{
    if (!save.sound)
        return;
    Tone const AVM_PROGMEM *tone = &tones[sound];
    uint8_t status = avm_audio_status();
    if (tone->secondary && ((status & 4) == 0 || (status & 1) != 0))
        avm_audio_sfx(tone->secondary);
    else
        avm_audio_play(tone->primary);
}
