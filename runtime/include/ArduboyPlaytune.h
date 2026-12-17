#ifndef AVM_ARDUBOY_PLAYTUNE_H
#define AVM_ARDUBOY_PLAYTUNE_H

/* The ArduboyPlaytune interface over <avm/tones.h>. A score is not Playtune
   byte code but one tone sequence per channel; tools/avm_playtune.py converts a
   Playtune score into the two arrays that playScore() takes. Channel 1 plays on
   the melody voice, which tone() interrupts, and channel 0 on the harmony voice.

   A score or tone started while the output callback returns false is not
   played. With Arduboy2's audio.enabled, a muted score instead advances
   silently. */

#include <stdint.h>
#include <avm/tones.h>

#ifndef PIN_SPEAKER_1
#define PIN_SPEAKER_1 5
#define PIN_SPEAKER_2 13
#endif

class ArduboyPlaytune {
public:
    explicit ArduboyPlaytune(bool (*outputEnabled)());

    /* The speaker pins are fixed. */
    static void initChannel(uint8_t) {}
    static void playScore(uint16_t const AVM_PROGMEM *melody,
                          uint16_t const AVM_PROGMEM *harmony = nullptr);
    static void stopScore();
    static void closeChannels();
    /* Whether the score is playing. */
    static bool playing();
    /* A frequency in hertz for a duration in milliseconds, 0 until stopped. */
    static void tone(uint16_t frequency, uint32_t duration);
    static void toneMutesScore(bool mute)
        __attribute__((diagnose_if(mute, "tone() replaces only the melody channel; the harmony channel keeps playing", "warning")));
};

inline void ArduboyPlaytune::toneMutesScore(bool) {}

#endif
