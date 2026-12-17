#ifndef AVM_ARDUBOY_TONES_H
#define AVM_ARDUBOY_TONES_H

/* The ArduboyTones interface over <avm/tones.h>. All sounds use the effect
   voice. Sequences have the ArduboyTones layout, {note, milliseconds} pairs
   ending with TONES_END or TONES_REPEAT, but a note is a period in
   microseconds: write it as a NOTE_ name, or as AVM_TONES_HZ(frequency).
   tone() takes frequencies in hertz as usual, or NOTE_ names.

   A sound started while the output callback returns false is not played. With
   Arduboy2's audio.enabled, muted sequences instead advance silently. */

#include <stdint.h>
#include <avm/tones.h>
#include <ArduboyTonesPitches.h>

#define TONES_END AVM_TONES_END
#define TONES_REPEAT AVM_TONES_REPEAT
#define TONE_HIGH_VOLUME AVM_TONES_LOUD

#define VOLUME_IN_TONE AVM_TONES_VOLUME_PER_NOTE
#define VOLUME_ALWAYS_NORMAL AVM_TONES_VOLUME_NORMAL
#define VOLUME_ALWAYS_HIGH AVM_TONES_VOLUME_HIGH

#define MAX_TONES 3

/* What tone() accepts: a frequency in hertz, with TONE_HIGH_VOLUME optionally
   added, or a note. */
struct ArduboyToneFrequency {
    uint16_t period;

    constexpr ArduboyToneFrequency(uint16_t frequency) : period(from_hertz(frequency)) {}
    constexpr ArduboyToneFrequency(ArduboyToneNote note) : period(note.period) {}

private:
    static constexpr uint16_t from_hertz(uint16_t value)
    {
        const uint16_t hz = value & ~TONE_HIGH_VOLUME;
        const uint16_t period = AVM_TONES_HZ(hz);
        return period ? uint16_t(period | (value & TONE_HIGH_VOLUME)) : 0;
    }
};

class ArduboyTones {
public:
    explicit ArduboyTones(bool (*outputEnabled)());

    /* A duration of 0 plays until noTone() or another sound. */
    static void tone(ArduboyToneFrequency frequency, uint16_t duration = 0);
    static void tone(ArduboyToneFrequency frequency1, uint16_t duration1,
                     ArduboyToneFrequency frequency2, uint16_t duration2);
    static void tone(ArduboyToneFrequency frequency1, uint16_t duration1,
                     ArduboyToneFrequency frequency2, uint16_t duration2,
                     ArduboyToneFrequency frequency3, uint16_t duration3);
    static void tones(uint16_t const AVM_PROGMEM *sequence);
    /* The array is read while it plays. */
    static void tonesInRAM(uint16_t *sequence);
    static void noTone();
    static void volumeMode(uint8_t mode);
    static bool playing();
};

#endif
