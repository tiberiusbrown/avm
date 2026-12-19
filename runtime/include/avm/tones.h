#ifndef AVM_TONES_H
#define AVM_TONES_H
#include <stdint.h>
#include <avm/pgmspace.h>
#ifdef __cplusplus
extern "C" {
#endif
/* Square-wave tones driven by the hardware timers, with no synthesis interrupt.
   Tone playback and <avm/audio.h> playback exclude each other: starting either
   one stops the other. avm_audio_volume(0) mutes tones without stopping them,
   any other volume leaves them at full level, and avm_audio_disable() ends tone
   mode. See docs/audio.md, "Tone mode".

   A sequence is pairs of uint16 values, {period in microseconds, duration in
   milliseconds}, ending with AVM_TONES_END or AVM_TONES_REPEAT. A period of 0
   rests, bit 15 (AVM_TONES_LOUD) requests high volume, and a duration of 0 holds
   the note until it is replaced or stopped. A sequence that starts with
   AVM_TONES_REPEAT is empty and stops the voice. */

/* Three voices. The effect voice replaces the melody voice on its speaker pin
   while it plays; the melody keeps advancing underneath. */
enum { AVM_TONES_MELODY = 0, AVM_TONES_HARMONY = 1, AVM_TONES_EFFECT = 2 };
/* Masks for avm_tones_stop() and avm_tones_playing(). */
#define AVM_TONES_VOICE(voice) (1u << (voice))
#define AVM_TONES_ALL 7u

#define AVM_TONES_REST 0u
#define AVM_TONES_END 0x8000u
#define AVM_TONES_REPEAT 0x8001u
/* OR into a period of 2 microseconds or more. The 1-microsecond loud period
   is reserved for AVM_TONES_REPEAT. A loud note drives both speaker pins in
   antiphase unless the harmony voice is sounding. */
#define AVM_TONES_LOUD 0x8000u
/* Period of a frequency in hertz. 0 is a rest, and frequencies below 31 Hz are
   raised to the longest period. */
#define AVM_TONES_HZ(hz) \
    ((uint16_t)((hz) == 0 ? 0UL : (hz) < 31 ? 32767UL : 1000000UL / (hz)))

/* Start a sequence in program storage on a voice, replacing what it played. */
void avm_tones_play(uint8_t voice, uint16_t const AVM_PROGMEM *sequence);
/* The same for a sequence in RAM, which is read as it plays: it must stay valid
   until the voice stops or is given another sequence. */
void avm_tones_play_ram(uint8_t voice, uint16_t const *sequence);
/* Stop the voices in the mask. */
void avm_tones_stop(uint8_t voices);
/* Mask of the voices that are playing or holding a note. */
uint8_t avm_tones_playing(void);
enum {
    AVM_TONES_VOLUME_PER_NOTE = 0,
    AVM_TONES_VOLUME_NORMAL = 1,
    AVM_TONES_VOLUME_HIGH = 2,
};
/* Follow each note's AVM_TONES_LOUD bit (default), or override it. */
void avm_tones_volume_mode(uint8_t mode);
#ifdef __cplusplus
}
#endif
#endif
