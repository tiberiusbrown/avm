#ifndef AVM_TONES_H
#define AVM_TONES_H

/** @file
 *  @brief Timer-driven square-wave note sequences.
 */

#include <stdint.h>
#include <avm/pgmspace.h>
#ifdef __cplusplus
extern "C" {
#endif
/** @defgroup avm_tones_api Square-wave tone sequences
 *  @ingroup avm_runtime
 *  Hardware timers toggle the speaker pins. The CPU services the sequence on
 *  4 ms ticks and updates timers when notes change. Tone mode leaves the
 *  per-sample synthesis interrupt off, so it uses less CPU than
 *  @ref avm_audio_api.
 *
 *  A sequence contains pairs of `uint16_t` values for period in microseconds
 *  and duration in milliseconds. Finish with AVM_TONES_END or AVM_TONES_REPEAT.
 *  A zero duration holds the note until it is replaced or stopped. Starting
 *  sequenced tones stops synthesized audio, and starting synthesized audio
 *  stops the sequence voices. `avm_audio_volume(0)` mutes playback without
 *  stopping it. See the [audio guide](../../../docs/audio.md).
 *  @{
 */

/** Voices accepted by avm_tones_play() and avm_tones_play_ram(). */
enum {
    AVM_TONES_MELODY = 0, /**< Melody voice. */
    AVM_TONES_HARMONY = 1, /**< Harmony voice. */
    AVM_TONES_EFFECT = 2 /**< Takes the melody output while melody keeps advancing. */
};
/** Convert a voice index to a mask for avm_tones_stop() and avm_tones_playing(). */
#define AVM_TONES_VOICE(voice) (1u << (voice))
/** Mask of all three voices. */
#define AVM_TONES_ALL 7u

/** Rest period. Pair with a duration. */
#define AVM_TONES_REST 0u
/** End a sequence. This marker has no duration. */
#define AVM_TONES_END 0x8000u
/** Repeat a sequence from the start. As the first entry, this stops the voice. */
#define AVM_TONES_REPEAT 0x8001u
/** OR into a period of at least 2 microseconds to request high volume.
 *  A loud note drives both speaker pins when harmony is silent.
 */
#define AVM_TONES_LOUD 0x8000u
/** Convert a frequency in hertz to a period in microseconds.
 *  Zero produces a rest. Positive frequencies below 31 Hz use the longest period.
 */
#define AVM_TONES_HZ(hz) \
    ((uint16_t)((hz) == 0 ? 0UL : (hz) < 31 ? 32767UL : 1000000UL / (hz)))

/** Start a program-memory sequence on a voice, replacing its current sequence. */
void avm_tones_play(uint8_t voice, uint16_t const AVM_PROGMEM *sequence);
/** Start a RAM sequence on a voice. Keep the array valid until it stops or is replaced. */
void avm_tones_play_ram(uint8_t voice, uint16_t const *sequence);
/** Stop the voices in the mask. */
void avm_tones_stop(uint8_t voices);
/** Return a mask of voices that are playing or holding a note. */
uint8_t avm_tones_playing(void);
/** Volume modes accepted by avm_tones_volume_mode(). */
enum {
    AVM_TONES_VOLUME_PER_NOTE = 0, /**< Honor each note's AVM_TONES_LOUD bit. */
    AVM_TONES_VOLUME_NORMAL = 1, /**< Force normal volume. */
    AVM_TONES_VOLUME_HIGH = 2, /**< Force high volume. */
};
/** Select the tone volume mode. The default is AVM_TONES_VOLUME_PER_NOTE. */
void avm_tones_volume_mode(uint8_t mode);

/** @} */

#ifdef __cplusplus
}
#endif
#endif
