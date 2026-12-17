#include <ArduboyPlaytune.h>
#include <avm/audio.h>

namespace {
constexpr uint8_t score_voices =
    AVM_TONES_VOICE(AVM_TONES_MELODY) | AVM_TONES_VOICE(AVM_TONES_HARMONY);

bool (*output_enabled)();
uint16_t tone_sequence[3];

/* As in arduboy_tones.cpp: muting through the master volume keeps playback. */
bool audible()
{
    return !output_enabled || output_enabled() || avm_audio_get_volume() == 0;
}
}

ArduboyPlaytune::ArduboyPlaytune(bool (*outputEnabled)())
{
    output_enabled = outputEnabled;
}

void ArduboyPlaytune::playScore(uint16_t const AVM_PROGMEM *melody,
                                uint16_t const AVM_PROGMEM *harmony)
{
    stopScore();
    if(!audible())
        return;
    avm_tones_play(AVM_TONES_MELODY, melody);
    if(harmony)
        avm_tones_play(AVM_TONES_HARMONY, harmony);
}

void ArduboyPlaytune::stopScore()
{
    avm_tones_stop(score_voices);
}

void ArduboyPlaytune::closeChannels()
{
    avm_audio_disable();
}

bool ArduboyPlaytune::playing()
{
    return avm_tones_playing() & score_voices;
}

void ArduboyPlaytune::tone(uint16_t frequency, uint32_t duration)
{
    if(!audible())
        return;
    tone_sequence[0] = AVM_TONES_HZ(frequency);
    tone_sequence[1] = duration > 0xffff ? 0xffff : uint16_t(duration);
    tone_sequence[2] = AVM_TONES_END;
    avm_tones_play_ram(AVM_TONES_EFFECT, tone_sequence);
}
