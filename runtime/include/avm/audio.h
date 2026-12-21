#ifndef AVM_AUDIO_H
#define AVM_AUDIO_H

/** @file
 *  @brief Synthesized music, sound effects, and direct tones.
 */

#include <stdint.h>
#include <avm/pgmspace.h>
#ifdef __cplusplus
extern "C" {
#endif
/** @defgroup avm_audio_api Synthesized audio
 *  @ingroup avm_runtime
 *  Timer1 mixes samples on the AVR at 15,625 Hz by default or 7,812.5 Hz.
 *  Each sample interrupt takes CPU time from the game. Lowering the rate
 *  halves the interrupt frequency. The avm_audio_tone() family uses this
 *  mixer too. For lower CPU use with plain square waves, see @ref avm_tones_api.
 *
 *  Playback advances automatically while the game runs. Music may use all
 *  four channels. A sound effect can take tonal channel 1, noise channel 3,
 *  or both, and retains those slots through rests. Music keeps advancing
 *  underneath. The [audio guide](../../../docs/audio.md) covers asset
 *  compilation and measured CPU costs.
 *  @{
 */

/** Start or replace music and enable synthesized playback.
 *  @param song A complete AVMS music stream in program memory.
 */
void avm_audio_play(void const AVM_PROGMEM *song);
/** Fade the current music out and play a queued song.
 *  The current attenuation drops by one every 4 ms, then the original level
 *  is restored when the new song starts. If a fade is already active, this
 *  replaces the queued song and preserves the remaining fade time. Music
 *  starts immediately when stopped or at zero attenuation without a pending
 *  fade. Play, stop, and disable cancel a pending fade.
 *  @param song A complete AVMS music stream in program memory.
 */
void avm_audio_play_fade(void const AVM_PROGMEM *song);
/** Return the pending fade's saved attenuation, or zero if inactive. */
uint8_t avm_audio_get_fade_volume(void);
/** Return the queued program-memory song, or null if no fade is active. */
void const AVM_PROGMEM *avm_audio_get_fade_song(void);
/** Return the active or paused music asset, or null when stopped. */
void const AVM_PROGMEM *avm_audio_get_music(void);
/** Set whether music repeats at its end. The default is disabled.
 *  Disabling finishes the current pass. The setting applies across songs.
 *  @param enabled Zero disables looping and any other value enables it.
 */
void avm_audio_music_loop(uint8_t enabled);
/** Return the loop setting. Any nonzero value enables repetition. */
uint8_t avm_audio_get_music_loop(void);
/** Replace the active effect with a one-shot AVMS effect in program memory. */
void avm_audio_sfx(void const AVM_PROGMEM *effect);
/** Stop music and cancel its queued fade. Effects can continue playing. */
void avm_audio_stop(void);
/** Pause and silence music. Effects and pending fades continue. */
void avm_audio_pause(void);
/** Resume paused music. */
void avm_audio_resume(void);
/** Set shared output gain after mixing. Zero mutes and 32 is unity.
 *  The default is 128. Playback timing and ownership are preserved.
 */
void avm_audio_volume(uint8_t volume);
/** Set music attenuation before mixing. Zero mutes and 255 is full volume.
 *  Channel amplitudes are rounded to 0–31. The default is 255.
 */
void avm_audio_music_volume(uint8_t volume);
/** Set attenuation for effects and direct tones. Zero mutes and 255 is full volume.
 *  The default is 255. Muted effects retain their slots and timing.
 */
void avm_audio_sfx_volume(uint8_t volume);
/** Return the shared output gain. */
uint8_t avm_audio_get_volume(void);
/** Return the current music attenuation. */
uint8_t avm_audio_get_music_volume(void);
/** Return the current effect and direct-tone attenuation. */
uint8_t avm_audio_get_sfx_volume(void);
/** Enable synthesized output. Starting music or an effect also enables it. */
void avm_audio_enable(void);
/** Stop both streams and disable output. If a fade is queued, cancel it and
 *  restore the saved music attenuation. Also stops timer-driven tones.
 */
void avm_audio_disable(void);
/** Available synthesis rates. */
enum {
    AVM_AUDIO_RATE_8KHZ = 0, /**< 7,812.5 Hz. */
    AVM_AUDIO_RATE_16KHZ = 1 /**< 15,625 Hz. This is the default. */
};
/** Set the synthesis rate. Playback position and phase are preserved.
 *  @param rate AVM_AUDIO_RATE_8KHZ or AVM_AUDIO_RATE_16KHZ. Other values are ignored.
 */
void avm_audio_rate(uint8_t rate);
/** Return the selected synthesis rate as an `AVM_AUDIO_RATE_*` value. */
uint8_t avm_audio_get_rate(void);
/** Stop the active effect or direct tone and release its slots to music. */
void avm_audio_stop_sfx(void);
/** Return playback state bits. Bit 0 is music playing, bit 1 is music paused,
 *  and bit 2 is an effect playing.
 */
uint8_t avm_audio_status(void);
/** MIDI note constants for C1–B6 (24–95). S denotes sharp and B denotes flat.
 *  Middle C is AVM_NOTE_C4 (60). Use these with the direct tone functions.
 */
enum {
    AVM_NOTE_C1 = 24, /**< Lowest supported note. */
    AVM_NOTE_CS1 = 25, /**< C sharp in octave 1. */
    AVM_NOTE_DB1 = AVM_NOTE_CS1, /**< D flat in octave 1. */
    AVM_NOTE_D1 = 26, /**< D in octave 1. */
    AVM_NOTE_DS1 = 27, /**< D sharp in octave 1. */
    AVM_NOTE_EB1 = AVM_NOTE_DS1, /**< E flat in octave 1. */
    AVM_NOTE_E1 = 28, /**< E in octave 1. */
    AVM_NOTE_F1 = 29, /**< F in octave 1. */
    AVM_NOTE_FS1 = 30, /**< F sharp in octave 1. */
    AVM_NOTE_GB1 = AVM_NOTE_FS1, /**< G flat in octave 1. */
    AVM_NOTE_G1 = 31, /**< G in octave 1. */
    AVM_NOTE_GS1 = 32, /**< G sharp in octave 1. */
    AVM_NOTE_AB1 = AVM_NOTE_GS1, /**< A flat in octave 1. */
    AVM_NOTE_A1 = 33, /**< A in octave 1. */
    AVM_NOTE_AS1 = 34, /**< A sharp in octave 1. */
    AVM_NOTE_BB1 = AVM_NOTE_AS1, /**< B flat in octave 1. */
    AVM_NOTE_B1 = 35, /**< B in octave 1. */

    AVM_NOTE_C2 = 36, /**< C in octave 2. */
    AVM_NOTE_CS2 = 37, /**< C sharp in octave 2. */
    AVM_NOTE_DB2 = AVM_NOTE_CS2, /**< D flat in octave 2. */
    AVM_NOTE_D2 = 38, /**< D in octave 2. */
    AVM_NOTE_DS2 = 39, /**< D sharp in octave 2. */
    AVM_NOTE_EB2 = AVM_NOTE_DS2, /**< E flat in octave 2. */
    AVM_NOTE_E2 = 40, /**< E in octave 2. */
    AVM_NOTE_F2 = 41, /**< F in octave 2. */
    AVM_NOTE_FS2 = 42, /**< F sharp in octave 2. */
    AVM_NOTE_GB2 = AVM_NOTE_FS2, /**< G flat in octave 2. */
    AVM_NOTE_G2 = 43, /**< G in octave 2. */
    AVM_NOTE_GS2 = 44, /**< G sharp in octave 2. */
    AVM_NOTE_AB2 = AVM_NOTE_GS2, /**< A flat in octave 2. */
    AVM_NOTE_A2 = 45, /**< A in octave 2. */
    AVM_NOTE_AS2 = 46, /**< A sharp in octave 2. */
    AVM_NOTE_BB2 = AVM_NOTE_AS2, /**< B flat in octave 2. */
    AVM_NOTE_B2 = 47, /**< B in octave 2. */

    AVM_NOTE_C3 = 48, /**< C in octave 3. */
    AVM_NOTE_CS3 = 49, /**< C sharp in octave 3. */
    AVM_NOTE_DB3 = AVM_NOTE_CS3, /**< D flat in octave 3. */
    AVM_NOTE_D3 = 50, /**< D in octave 3. */
    AVM_NOTE_DS3 = 51, /**< D sharp in octave 3. */
    AVM_NOTE_EB3 = AVM_NOTE_DS3, /**< E flat in octave 3. */
    AVM_NOTE_E3 = 52, /**< E in octave 3. */
    AVM_NOTE_F3 = 53, /**< F in octave 3. */
    AVM_NOTE_FS3 = 54, /**< F sharp in octave 3. */
    AVM_NOTE_GB3 = AVM_NOTE_FS3, /**< G flat in octave 3. */
    AVM_NOTE_G3 = 55, /**< G in octave 3. */
    AVM_NOTE_GS3 = 56, /**< G sharp in octave 3. */
    AVM_NOTE_AB3 = AVM_NOTE_GS3, /**< A flat in octave 3. */
    AVM_NOTE_A3 = 57, /**< A in octave 3. */
    AVM_NOTE_AS3 = 58, /**< A sharp in octave 3. */
    AVM_NOTE_BB3 = AVM_NOTE_AS3, /**< B flat in octave 3. */
    AVM_NOTE_B3 = 59, /**< B in octave 3. */

    AVM_NOTE_C4 = 60, /**< Middle C. */
    AVM_NOTE_CS4 = 61, /**< C sharp in octave 4. */
    AVM_NOTE_DB4 = AVM_NOTE_CS4, /**< D flat in octave 4. */
    AVM_NOTE_D4 = 62, /**< D in octave 4. */
    AVM_NOTE_DS4 = 63, /**< D sharp in octave 4. */
    AVM_NOTE_EB4 = AVM_NOTE_DS4, /**< E flat in octave 4. */
    AVM_NOTE_E4 = 64, /**< E in octave 4. */
    AVM_NOTE_F4 = 65, /**< F in octave 4. */
    AVM_NOTE_FS4 = 66, /**< F sharp in octave 4. */
    AVM_NOTE_GB4 = AVM_NOTE_FS4, /**< G flat in octave 4. */
    AVM_NOTE_G4 = 67, /**< G in octave 4. */
    AVM_NOTE_GS4 = 68, /**< G sharp in octave 4. */
    AVM_NOTE_AB4 = AVM_NOTE_GS4, /**< A flat in octave 4. */
    AVM_NOTE_A4 = 69, /**< A above middle C. */
    AVM_NOTE_AS4 = 70, /**< A sharp in octave 4. */
    AVM_NOTE_BB4 = AVM_NOTE_AS4, /**< B flat in octave 4. */
    AVM_NOTE_B4 = 71, /**< B in octave 4. */

    AVM_NOTE_C5 = 72, /**< C in octave 5. */
    AVM_NOTE_CS5 = 73, /**< C sharp in octave 5. */
    AVM_NOTE_DB5 = AVM_NOTE_CS5, /**< D flat in octave 5. */
    AVM_NOTE_D5 = 74, /**< D in octave 5. */
    AVM_NOTE_DS5 = 75, /**< D sharp in octave 5. */
    AVM_NOTE_EB5 = AVM_NOTE_DS5, /**< E flat in octave 5. */
    AVM_NOTE_E5 = 76, /**< E in octave 5. */
    AVM_NOTE_F5 = 77, /**< F in octave 5. */
    AVM_NOTE_FS5 = 78, /**< F sharp in octave 5. */
    AVM_NOTE_GB5 = AVM_NOTE_FS5, /**< G flat in octave 5. */
    AVM_NOTE_G5 = 79, /**< G in octave 5. */
    AVM_NOTE_GS5 = 80, /**< G sharp in octave 5. */
    AVM_NOTE_AB5 = AVM_NOTE_GS5, /**< A flat in octave 5. */
    AVM_NOTE_A5 = 81, /**< A in octave 5. */
    AVM_NOTE_AS5 = 82, /**< A sharp in octave 5. */
    AVM_NOTE_BB5 = AVM_NOTE_AS5, /**< B flat in octave 5. */
    AVM_NOTE_B5 = 83, /**< B in octave 5. */

    AVM_NOTE_C6 = 84, /**< C in octave 6. */
    AVM_NOTE_CS6 = 85, /**< C sharp in octave 6. */
    AVM_NOTE_DB6 = AVM_NOTE_CS6, /**< D flat in octave 6. */
    AVM_NOTE_D6 = 86, /**< D in octave 6. */
    AVM_NOTE_DS6 = 87, /**< D sharp in octave 6. */
    AVM_NOTE_EB6 = AVM_NOTE_DS6, /**< E flat in octave 6. */
    AVM_NOTE_E6 = 88, /**< E in octave 6. */
    AVM_NOTE_F6 = 89, /**< F in octave 6. */
    AVM_NOTE_FS6 = 90, /**< F sharp in octave 6. */
    AVM_NOTE_GB6 = AVM_NOTE_FS6, /**< G flat in octave 6. */
    AVM_NOTE_G6 = 91, /**< G in octave 6. */
    AVM_NOTE_GS6 = 92, /**< G sharp in octave 6. */
    AVM_NOTE_AB6 = AVM_NOTE_GS6, /**< A flat in octave 6. */
    AVM_NOTE_A6 = 93, /**< A in octave 6. */
    AVM_NOTE_AS6 = 94, /**< A sharp in octave 6. */
    AVM_NOTE_BB6 = AVM_NOTE_AS6, /**< B flat in octave 6. */
    AVM_NOTE_B6 = 95, /**< Highest supported note. */
};
/** Replace the effect with a 50% duty pulse tone on channel 1.
 *  Expiry restores the current music on that channel.
 *  @param note MIDI note 24–95. Out-of-range values mute the tone.
 *  @param amplitude Amplitude from 0–31. The low five bits are used.
 *  @param dur_ms Duration in milliseconds, rounded up to 4 ms ticks. Zero holds
 *  until the tone is stopped or replaced.
 */
void avm_audio_tone(uint8_t note, uint8_t amplitude, uint16_t dur_ms);
/** Play a direct triangle tone for a duration in milliseconds. */
void avm_audio_tone_triangle(uint8_t note, uint8_t amplitude, uint16_t dur_ms);
/** Play a direct pulse tone with a duty threshold from 0–255, where 128 is 50%. */
void avm_audio_tone_pulse(uint8_t note, uint8_t amplitude, uint8_t duty, uint16_t dur_ms);
/** Play a 50% duty pulse tone for a duration in 4 ms ticks. Zero holds the tone. */
void avm_audio_tone_ticks(uint8_t note, uint8_t amplitude, uint16_t dur_ticks);
/** Play a triangle tone for a duration in 4 ms ticks. Zero holds the tone. */
void avm_audio_tone_triangle_ticks(uint8_t note, uint8_t amplitude, uint16_t dur_ticks);
/** Play a custom-duty pulse tone for a duration in 4 ms ticks. Zero holds the tone. */
void avm_audio_tone_pulse_ticks(uint8_t note, uint8_t amplitude, uint8_t duty, uint16_t dur_ticks);

/** @} */

#ifdef __cplusplus
}
#endif
#endif
