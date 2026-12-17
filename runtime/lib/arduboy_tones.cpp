#include <ArduboyTones.h>
#include <avm/audio.h>

namespace {
bool (*output_enabled)();
/* tone() plays from here, so it must outlive the call. */
uint16_t tone_sequence[2 * MAX_TONES + 1];

/* A callback that mutes through the master volume, as Arduboy2's does, leaves
   playback running silently. Any other refusal plays nothing. */
bool audible()
{
    if(!output_enabled || output_enabled() || avm_audio_get_volume() == 0)
        return true;
    avm_tones_stop(AVM_TONES_VOICE(AVM_TONES_EFFECT));
    return false;
}

void play(uint8_t length)
{
    tone_sequence[length] = TONES_END;
    if(audible())
        avm_tones_play_ram(AVM_TONES_EFFECT, tone_sequence);
}
}

ArduboyTones::ArduboyTones(bool (*outputEnabled)())
{
    output_enabled = outputEnabled;
}

void ArduboyTones::tone(ArduboyToneFrequency frequency, uint16_t duration)
{
    tone_sequence[0] = frequency.period;
    tone_sequence[1] = duration;
    play(2);
}

void ArduboyTones::tone(ArduboyToneFrequency frequency1, uint16_t duration1,
                        ArduboyToneFrequency frequency2, uint16_t duration2)
{
    tone_sequence[0] = frequency1.period;
    tone_sequence[1] = duration1;
    tone_sequence[2] = frequency2.period;
    tone_sequence[3] = duration2;
    play(4);
}

void ArduboyTones::tone(ArduboyToneFrequency frequency1, uint16_t duration1,
                        ArduboyToneFrequency frequency2, uint16_t duration2,
                        ArduboyToneFrequency frequency3, uint16_t duration3)
{
    tone_sequence[0] = frequency1.period;
    tone_sequence[1] = duration1;
    tone_sequence[2] = frequency2.period;
    tone_sequence[3] = duration2;
    tone_sequence[4] = frequency3.period;
    tone_sequence[5] = duration3;
    play(6);
}

void ArduboyTones::tones(uint16_t const AVM_PROGMEM *sequence)
{
    if(audible())
        avm_tones_play(AVM_TONES_EFFECT, sequence);
}

void ArduboyTones::tonesInRAM(uint16_t *sequence)
{
    if(audible())
        avm_tones_play_ram(AVM_TONES_EFFECT, sequence);
}

void ArduboyTones::noTone()
{
    avm_tones_stop(AVM_TONES_VOICE(AVM_TONES_EFFECT));
}

void ArduboyTones::volumeMode(uint8_t mode)
{
    avm_tones_volume_mode(mode);
}

bool ArduboyTones::playing()
{
    return avm_tones_playing() & AVM_TONES_VOICE(AVM_TONES_EFFECT);
}
