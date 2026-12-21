# Music and sound effects for AVM games

The AVM runtime plays music and sound effects while your game draws and
responds to input. Choose a playback API based on the sound you want.

| Playback mode | Sound and CPU cost |
| --- | --- |
| Synthesized audio, `avm_audio_*` | Mix pulse, triangle, sawtooth, and noise for arranged music and effects. A Timer1 interrupt runs for every output sample, taking CPU time from the game. |
| Hardware tone mode, `avm_tones_*` | Play square-wave sequences with lower CPU usage. Timers toggle the speaker pins while the CPU advances the note sequences on 4 ms service ticks. |

Use `avm_music.py` to compile AVMS music and effects for `avm_audio_play()`
or `avm_audio_sfx()`. `avm_audio_tone()` generates a single note without an
asset and uses the same synthesis mixer, so it can play over AVMS music.
Use [tone mode](#tone-mode) for simple beeps or square-wave music when the game
needs more CPU time for rendering or updates. The two modes share the speaker.

- [Get started with AVMS](#getting-started-with-avms) and
  [export assets for your game](#asset-compiler-and-exports)
- [Play and mix audio](#api-channels-and-ownership)
- [Budget CPU time for audio](#audio-cpu-budget)
- [Write a score](#avms-file-structure-and-score-settings), including
  [notes](#channels-notes-and-rhythm), [instruments](#instruments-and-sound-settings),
  [envelopes](#envelopes-gates-and-releases), and [effects](#offline-musical-effects)
- [Use tone mode](#tone-mode) and [port existing sound assets](#arduboytones-and-arduboyplaytune)
- [Troubleshoot audio](#diagnostics-and-troubleshooting) or
  [read the binary stream format](#binary-stream-format)

## Getting started with AVMS

Save this melody as `song.avms`.

```text
tempo 120
channel 0 octave 4 { c4 d e g }
```

In a channel, `c4` is a C quarter note. `octave 4` sets its pitch octave.
The D, E, and G inherit the quarter-note duration. The default voice is a
50% pulse at volume 24. The notes play once unless you enable music looping
at runtime.

Save a separate file as `pickup.avms` for a short sound effect.

```text
sfx
channel 1 octave 5 { volume 10 e:48ms g:80ms }
```

`sfx` limits the score to the effect slots, channel 1 for tonal sound and
channel 3 for noise. When the effect ends, music on its slots becomes audible
again. For larger scores, see the [audio demo assets](https://github.com/tiberiusbrown/avm/tree/master/projects/audio_demo)
and the [music composition guide](music_composition_guide.md).

## Asset compiler and exports

The SDK installs `avm_music.py` in `bin/`. Run it with Python 3 and substitute
your SDK path below. The compiler uses the Python standard library.

```sh
python3 /path/to/avm-sdk/bin/avm_music.py song.avms song.h --name song
python3 /path/to/avm-sdk/bin/avm_music.py pickup.avms pickup.h --name pickup --stats
```

`--name` emits a C or C++ header with an `AVM_PROGMEM` asset and a comment
giving its compiled stream size. Choose a valid C identifier. Omit `--name`
to write a raw stream. The extension does not choose the output format.
`--stats` reports byte and update counts. `--automation-ms N` overrides the
sampling interval for smooth effects. It accepts multiples of 4 ms.
`--max-updates N` adjusts the compiler's update budget, which defaults to
2,000,000. Pass zero to disable the guard.

Include the generated headers and call these functions from your game.

```c
#include <avm.h>
#include "song.h"
#include "pickup.h"

void start_music(void)
{
    avm_audio_music_loop(1);
    avm_audio_play(song);
}

void play_pickup(void)
{
    avm_audio_sfx(pickup);
}
```

Call `start_music()` when entering a screen or level and `play_pickup()` on
the event you want to mark. Playback advances automatically. Keep the score
and generated header together and regenerate the header after editing the score.

## API, channels, and ownership

Include `<avm/audio.h>` or `<avm.h>`. Channels 0, 1, and 2 can play pulse,
triangle, or sawtooth. Channel 3 generates noise. Putting the melody on 0
and bass on 2 keeps those voices available while effects play.

| Channel | Suggested part | During an effect |
| --- | --- | --- |
| 0 | Melody | Music keeps the voice. |
| 1 | Harmony or countermelody | A tonal effect can take this voice. |
| 2 | Bass | Music keeps the voice. |
| 3 | Percussion | A noise effect can take this voice. |

One music stream and one effect can play together. The effect replaces any
previous effect and owns its declared voices through rests and muted notes.
Music advances in the background. Ending or stopping the effect restores
the music's current sound on those voices.

| Function | Effect |
| --- | --- |
| `avm_audio_play(song)` | Start or replace music and enable audio. |
| `avm_audio_music_loop(enabled)` | Enable with a nonzero value. The default is off. Disabling finishes the current pass. The setting persists across songs. |
| `avm_audio_play_fade(song)` | Fade the current music out, restore its saved attenuation, then start the queued song. The fade drops one attenuation step per 4 ms and starts immediately when music is stopped or attenuation is zero. Calling it during a fade changes the queued song without restarting the fade. |
| `avm_audio_pause()`, `avm_audio_resume()`, `avm_audio_stop()` | Control music while leaving effects active. The fade clock keeps advancing during a pause. |
| `avm_audio_sfx(effect)`, `avm_audio_stop_sfx()` | Start or stop the current effect. |
| `avm_audio_enable()`, `avm_audio_disable()` | Enable output, or stop both streams and disable output. Disabling also clears a queued fade. |
| `avm_audio_status()` | Bit 0 reports music playing, bit 1 music paused, and bit 2 an effect playing. |
| `avm_audio_get_music()` | The active or paused music asset, or null when stopped. |
| `avm_audio_get_music_loop()`, `avm_audio_get_fade_volume()`, `avm_audio_get_fade_song()` | Inspect looping and pending fade state. A fade getter returns zero or null when there is no pending fade. |

### Play a single-note effect

`avm_audio_tone(AVM_NOTE_A4, 20, 100)` plays A4 with amplitude 20 for about
100 ms on channel 1. It uses the effect slot and keeps the music running.
Use `avm_audio_tone_triangle(note, amplitude, ms)` for a triangle or
`avm_audio_tone_pulse(note, amplitude, duty, ms)` for configurable pulse duty.
All three accept a MIDI note from 24 through 95 (`AVM_NOTE_C1` through
`AVM_NOTE_B6`) and an amplitude from 0 through 31. Amplitudes use the low five
bits. Pitches outside the range mute the tone. Duration rounds up to 4 ms
ticks. The `_ticks` versions take that unit directly and a duration of zero
holds until replacement or `avm_audio_stop_sfx()`.

### Set volume and synthesis rate

| Setting | Values |
| --- | --- |
| `avm_audio_volume(gain)` | Shared gain after mixing. 0 mutes, 32 gives unity gain, and 128 is the default. Higher gain can clip. |
| `avm_audio_music_volume(level)` | Music attenuation from 0 to 255. The default, 255, is full level. |
| `avm_audio_sfx_volume(level)` | Effect and direct-tone attenuation from 0 to 255. The default is 255. |
| `avm_audio_rate(rate)` | `AVM_AUDIO_RATE_16KHZ` runs at 15,625 Hz and is the default. `AVM_AUDIO_RATE_8KHZ` runs at 7,812.5 Hz. Both retain playback position. |

The corresponding getters are `avm_audio_get_volume()`,
`avm_audio_get_music_volume()`, `avm_audio_get_sfx_volume()`, and
`avm_audio_get_rate()`. Muting with a volume control preserves sequencing
and ownership, so an effect can still take a music slot while muted.
Individual channels have only 32 amplitude steps. At low volumes, small
envelopes or fades can sound stepped. Leave headroom when an effect and music
play together, even when each score uses automatic volume.

## Audio CPU budget

Synthesized audio runs at 15,625 samples per second by default. At a 16 MHz
CPU clock that is one synthesis interrupt per 1,024 cycles, in addition to
sequencing and flash reads for note and control changes. In one Ardens
benchmark of four songs, synthesis averaged 165–182 cycles per interrupt,
or about **16–18% of CPU time for synthesis alone**. The cost varies with
the active voices, waveforms, and density of updates. [Benchmark measurements](https://github.com/tiberiusbrown/avm/blob/master/bench/README.md#8-bit-reciprocal-and-per-note-tuning-for-area-sampled-pulses)

`AVM_AUDIO_RATE_8KHZ` halves the interrupt frequency to 7,812.5 Hz. Use it
when the game needs more CPU headroom and the lower-rate sound is acceptable.
`avm_audio_volume(0)` mutes the mix while synthesis and playback continue.
Call `avm_audio_disable()` when you want to stop playback and free the sample
interrupt budget.

Tone mode uses Timer3 and Timer4 to generate the square waves without
running the Timer1 synthesis interrupt. The CPU still advances the voices,
reads new notes, and updates timers as part of the 4 ms service. A sustained
note needs no CPU work for each waveform edge. To measure either mode in your
game, record the same scene and input replay with the native view enabled
in the [profiler](profiling.md).

## AVMS file structure and score settings

An AVMS file consists of score settings, reusable definitions, and one or more
channel blocks. All score settings must precede the first definition or channel.
Definitions and channels may then appear in any order; references are resolved
after parsing, so a definition may be used before it appears in the file.

```text
// Score settings
tempo 120
meter 4/4

// Reusable definitions
envelope soft { points 0ms:0%, 12ms:100% release 40ms:0% }
effect shimmer { lfo { target pitch depth 25cents period 160ms } }
instrument lead { volume 12 envelope soft effects shimmer }
phrase riff { c8 d e g }

// Concurrent channel sequences
channel 0 lead octave 4 { repeat 4 { riff } }
channel 2 octave 2 { c1 }
```

Spaces, tabs, and line breaks separate tokens. A semicolon also separates
tokens, and braces delimit blocks. `//` begins a comment through the end of the
line. Use double quotes for strings. Inside a string, a backslash can escape a
double quote or precede `n` to represent a newline.
Use the lowercase keywords and exact unit spellings shown here, including
`Hz`. Note letters may be uppercase or lowercase. Definition names are case
sensitive; use identifiers beginning with a letter or underscore, followed by
letters, digits, or underscores.

### Score settings

Each setting may occur at most once.

| Setting | Default | Meaning and constraints |
| --- | --- | --- |
| `tempo 120` | `120` | Positive quarter-note BPM; integers, decimals, and fractions such as `1250/13` are accepted |
| `meter 4/4` | `4/4` | Positive whole-note fraction defining a measure for bar checks. `3/4` is three quarter-note beats. |
| `volume 75%` or `volume max` | `100%` | Song-wide volume scaling after volume effects and before rounding/clamping to 0..31. Numeric values require `%` and must be nonnegative; `max` selects automatic scaling as described below |
| `automation 8ms` | `8ms` | Smooth automation sampling interval; positive multiple of 4 ms |
| `sfx` | Music | Produce one-shot SFX; only channels 1 and/or 3 may be declared |
| `title "Name"` | Absent | Descriptive source text; not stored in the binary |
| `description "Text"` | Absent | Descriptive source text; not stored in the binary |

Tempo and meter are fixed for the whole score. Meter checks written bar lines;
it does not insert rests, accents, or bar lines. At least one channel is
required. Music needs at least 8 ms of written duration; SFX needs at least 4 ms.
Looping is selected at playback with `avm_audio_music_loop`, never in AVMS.
Place `tempo` before settings using musical times, such as `automation 1/64`,
so those times use the intended tempo when parsed.

Use score `volume` to balance entire songs: `volume 50%` halves their computed
channel amplitudes, `volume 0%` mutes them while preserving timing, and values
above `100%` boost them up to the 0..31 channel limit. Decimals and fractions,
such as `volume 87.5%` or `volume 250/3%`, are accepted. This also applies to SFX,
including release tails. Inside instruments, channels, and phrases, `volume`
still sets the integer base amplitude 0..31. Score volume is compiled into the
stream; the shared runtime output gain applies afterward.

### Automatic score volume

`volume max` chooses one constant multiplier for the entire score to reach
the highest safe quantized level under a conservative clipping bound. It can
boost quiet scores or attenuate loud ones. The multiplier applies after all
volume effects and before rounding, preserving dynamics and channel balance
subject to integer amplitude quantization. It works for music and SFX; silent
scores remain silent. Omit `%` after `max`.

```text
volume max
channel 0 { volume 20 c:500ms }
channel 1 { volume 10 e:500ms }
```

The compiler evaluates simultaneous channel activity on the final 4 ms event
timeline, including envelopes, volume slides, tremolo, volume LFOs, gates,
rests, cuts, and release tails. It selects the highest common scale interval
whose rounded channel amplitudes sum to at most **31** at every event, without
saturating individual channels. Channel peaks that occur at different times
do not consume the budget together. The example produces amplitudes 21 and
10; four equal simultaneous voices produce 7 each, since rounding them to
8 each would exceed the budget. Quantization can leave some headroom unused.

This bound guarantees clipping-free playback of the score **in isolation**
at the default master gain **128 (4x)**.
It is independent of oscillator phase, waveform, and synthesis rate, including
later loop traversals. The combined signed amplitude remains within -31..31,
or -124..124 after the default gain. Concurrent music, SFX, or direct tones,
and increased master gain require their own mix headroom.

With `--stats`, `volume_percent` reports the selected multiplier as a percentage
and `peak_volume` reports the largest sum of simultaneous rounded amplitudes.
For a silent score these are 100 and 0. All scaling is compiled into ordinary
volume controls; playback uses the existing stream format and runtime gain.

### Time and numeric values

Numeric fields generally accept integers, decimals, and rational fractions;
fields documented as integers reject fractional values. A leading `+` or `-`
is accepted where the field's range permits it. Time values use:

| Form | Meaning | Example at tempo 120 |
| --- | --- | --- |
| `48ms` | Milliseconds | 48 ms |
| `0.25s` | Seconds | 250 ms |
| `3ticks` | 4 ms ticks | 12 ms |
| `1/8` | Fraction of a whole note | 250 ms |
| `1` | One whole note | 2000 ms |

These forms apply to explicit note/rest times, envelope points, and effect
durations. A unitless time is always a whole-note fraction, including `1`;
it is not milliseconds or quarter-note beats. Time cannot be negative.
Envelope levels and gates accept either fractions (`1/2`, `0.5`) or
percentages (`50%`); duty and LFO percentages have their own scales below.

## Channels, notes, and rhythm

### Channel declarations

The declaration syntax is `channel NUMBER [INSTRUMENT] [octave OCTAVE] { ... }`,
where bracketed parts are optional. Declare each physical channel at most once:

```text
instrument lead { volume 12 duty 25% }
channel 0 lead octave 5 { c4 d e g }
channel 2 octave 2 { c2 g2 }
```

All channel timelines start at score time zero and play concurrently. Within
each channel, notes and rests advance a single monophonic timeline. A channel
without an instrument uses the default sound settings. Initial octave is 4
and initial inherited duration is a quarter note, independently per channel.

The declared channels determine binary ownership, even if a channel contains
only rests. Pulse/triangle/sawtooth hardware is fixed to channels 0..2, noise to channel 3;
the `wave` setting does not reroute a voice. Use `wave noise` for noise
instruments. Channel 3 note tokens retain their duration and full uint16
increments, but only zero versus nonzero gates noise. Every active synthesis
sample clocks noise once; changing pitch does not change its timbre or clock.
Frequency slides, pitch LFOs, arpeggios and glissando remain accepted and emit
the same increment updates. Use volume, envelopes, gates and explicit retriggers
for percussion character.

The score length is the longest written channel timeline. Shorter parts become
silent after their sounding notes and release tails finish. Rests at the end
still contribute to written duration. All music uses that fixed boundary,
whether played once or repeated; final releases are truncated there. Write
trailing rests to allow releases to finish. SFX retains final release tails
beyond its written duration.

### Note and rest syntax

A sequence note has this form:

```text
LETTER [# or b] [octave marks] [duration and dots] [:explicit_time] [*multiplier] [@instrument]
```

Keep the letter, accidental, octave marks, duration, and dots together as one
token, as in `c#'8.`. Use either a duration denominator or an explicit `:time`.
The accidental and octave marks precede the duration; the multiplier precedes
`@instrument`.

| Notation | Meaning |
| --- | --- |
| `c4` | C at the current octave, quarter note |
| `c#8`, `db8` | C sharp or D flat, eighth note; accidentals apply to this note only |
| `c'8`, `c,8` | One octave above or below the current octave, eighth note |
| Two apostrophes or two commas | Two octaves above or below. Repeat the marks for a larger shift. |
| `octave 5` | Change the base octave for subsequent notes |
| `r4`, `s4` | Quarter rest; `r` and `s` are equivalent |
| `e` | E with the inherited duration |
| `c4.`, `c4..` | Dotted or double-dotted quarter note |
| `c8*2/3` | Eighth-note duration multiplied by 2/3; useful for tuplets |
| `c:48ms`, `r:3ticks` | Explicit note or rest duration |
| `c8@bell` | Eighth-note C using the complete `bell` instrument for this note |
| `c4 ~ c4` | Two quarter notes joined into one attack and effect timeline |
| Bar marker | Verify that the current position is an exact measure boundary |

Notated pitches must resolve to MIDI 24..95 (C1..B6); `octave` accepts 1..6.
An apostrophe or comma shifts only its own note. For example,
`octave 4 c'4 d4` plays C5 followed by D4. Accidentals carry across an octave
boundary in the usual way, provided the resulting pitch is in range. There
are no key signatures or automatic carry-over of accidentals.

In effect endpoints such as `frequency_slide { to g4 over 100ms }`, `g4`
instead names the absolute pitch G4. Endpoint pitches use scientific pitch
notation (`c4`, `f#3`, `bb2`) or a positive frequency such as `440Hz`.

### Note tuning

The compiler adjusts named notes slightly to reduce audible beating. It
starts five cents below equal temperament at A = 440 Hz and applies an
additional correction of up to six cents per note. Named effect endpoints,
arpeggios, and glissando steps use the tuned pitches, as do the direct-tone
APIs. Values written in `Hz` bypass the note-tuning adjustment. On the
noise channel, note pitch gates the sound and timbre comes from its volume,
envelope, synthesis rate, and retrigger settings.

### Durations and inheritance

A note duration denominator must be a positive power of two: `1` whole,
`2` half, `4` quarter, `8` eighth, `16` sixteenth, and so on. At tempo `BPM`,
an undotted duration `N` lasts `4 * 60000 / (BPM * N)` milliseconds.
One dot multiplies by 3/2, two by 7/4, three by 15/8. Dots require an explicit
denominator: write `c8.` rather than `c.`.

An explicit denominator updates the channel's inherited duration, including
its dots. Notes and rests both participate in inheritance:

```text
channel 0 { c4 d8 e r2 }
```

At tempo 120, this is C for 500 ms, D for 250 ms, E for 250 ms, and a
1000 ms rest. An explicit `:time` or `*multiplier` affects that item only;
neither changes the inherited duration beyond any written denominator:

```text
channel 0 { c8*2/3 d c:48ms e }
```

Here D and E are ordinary eighth notes. Three copies of `c8*2/3` occupy the
same written time as one quarter note. Every final note/rest duration must
be at least 4 ms, including after multiplication. Written timestamps use exact
rational arithmetic; the compiler rounds absolute positions to playback ticks
after constructing the timeline.

### Rests, articulation, and bars

A rest advances written time and starts no note or effect timeline. It cannot
have an accidental, octave marks, an instrument override, or a tie. A preceding
release tail may continue during the rest. To silence a note earlier, shorten
its gate or use `note_cut` as appropriate.

Repeated notes such as `c8 c8` produce separate onsets and restart envelopes
and note-relative effects, while oscillator phase remains continuous. Use a
tie when you want one sustained attack. With a flat envelope and a 100% gate,
adjacent identical notes can sound continuous; use an envelope or a shorter
gate for audible separation.

Bar lines consume no time and check the exact written position from the start
of the channel. At `meter 3/4`, `c4. d8 e4 |` is valid. An incomplete final
measure is accepted if no bar line checks it. Explicit millisecond durations
are also checked exactly, before 4 ms quantization.

## Phrases, repeats, and ties

Define a reusable sequence with `phrase NAME { ... }`, then invoke its name
as a sequence item. `repeat COUNT { ... }` expands its body a positive integer
number of times. Both constructs can contain notes, rests, settings, effects,
bar checks, other phrases, and nested repeats:

```text
phrase riff { c8 d e g }
phrase answer { e4 d }
channel 0 octave 4 {
    repeat 2 { riff answer | }
    octave 5
    riff answer |
}
```

Expansion happens at compile time. Phrases and repeats share the caller's
octave, inherited duration, sound settings, and current time. Changes made
inside them persist afterward and into later repeat iterations. They do not
introduce a local scope or consume less binary space simply by reusing source
text. Recursive phrases, including indirect recursion, are rejected. Phrase
names cannot conflict with note notation or sequence commands; `riff` is valid,
while `c`, `r4`, and `repeat` are not.

`~` must connect adjacent sounded notes with the same resolved pitch and
complete sound settings. Their durations merge into one note; the envelope,
gate fraction, slides, arpeggio, LFO phase, retriggers, and note cut all use the
combined lifetime. A rest, changed instrument setting, different pitch, or
missing following note makes the tie invalid. For example:

```text
channel 0 {
    lfo { target pitch depth 25cents period 160ms }
    c4 ~ c4
    r2
}
```

This holds C for a half note with one vibrato timeline, followed by a half rest.

## Instruments and sound settings

An instrument is a named set of sound settings and optional effects:

```text
instrument bell {
    wave pulse
    duty 12.5%
    volume 12
    gate 80%
}
channel 0 bell { c4 d e g }
```

| Setting | Default | Meaning |
| --- | --- | --- |
| `wave pulse` | `pulse` | `pulse` (alias `square`), `triangle`, or `saw` on channels 0..2; `noise` requires channel 3 |
| `volume 12` | `24` | Integer base amplitude 0..31, before envelope/effects and runtime master gain |
| `duty 25%` | `128` | Pulse threshold, raw value or percent of 256; rounded and clamped to 0..255 |
| `gate 80%` | `100%` | Fraction of written note duration before release begins; greater than 0 and at most 100% |
| `envelope soft` | Flat at 100%, no release | Select a named envelope |
| `effects shimmer` | No bundle | Apply a named effect bundle; repeat the directive to apply additional bundles |
| An effect directive | Disabled | Add one of the effects documented below |

Each ordinary instrument field and each individual effect target may be set
once in an instrument. Multiple `effects NAME` directives are allowed.
Octave and note duration belong to channel notation, so `octave` is set on
the channel rather than inside an instrument.

Pulse duty uses a 256-step cycle: `12.5%` = 32, `25%` = 64, and `50%` = 128.
`100%` clamps to 255. Duty 0 is always negative; duty 255 retains one negative
phase bin. Use ordinary intermediate duties for musical tones. Static duty is
meaningful during pulse synthesis on channels 0..2; noise does not use it.
Triangle and sawtooth retain the current duty threshold and ignore it during synthesis.
Changing duty while either is selected updates that stored threshold;
switching back to pulse uses it. Each tonal channel selects its own waveform,
with pulse as the default. Channel 3 always synthesizes noise.

```text
instrument bass { wave saw volume 9 }
channel 2 bass octave 2 { c4 duty 25% c4 wave pulse c4 wave triangle c4 wave saw c4 }
```

Waveform directives and instrument selections apply to following notes.
Waveform changes preserve oscillator phase, as pitch and duty changes do.
An oscillator's `wave triangle` is independent of `lfo { wave triangle ... }`
or tremolo: those nested `wave` fields select offline modulation curves.

### Selecting and overriding sounds

Inside a channel or phrase, `volume`, `duty`, `wave`, `gate`, and `envelope`
change the current sound for subsequent notes. They take the same values as
instrument fields. `use NAME` replaces the complete current sound with the
named instrument, including its effects. `octave` changes notation separately.

```text
instrument lead { duty 25% volume 12 }
instrument bell { duty 12.5% volume 8 }
channel 0 lead octave 4 {
    c8
    volume 6 d8
    e8@bell
    f8
    use lead g4
    octave 5 c4
}
```

Here D and F use the lead sound at volume 6; only E uses `bell`. `use lead`
restores volume 12 for G. `@bell` replaces all sound settings for its note,
including effects, rather than layering them over the current channel sound.
Neither `use` nor `@instrument` resets octave or inherited duration. To return
to a flat envelope, select an instrument whose envelope is unspecified;
`envelope off` is not a special command.

### Reusable effect bundles and precedence

An `effect` definition holds effect directives; apply it with `effects NAME`
inside an instrument, channel, or phrase:

```text
effect shimmer {
    lfo { target pitch depth 25cents period 160ms }
    lfo { target duty depth 6.25% period 240ms wave triangle }
}
instrument lead {
    effects shimmer
    volume 12
    lfo { target pitch depth 12cents period 200ms }
}
channel 0 lead {
    c2
    lfo pitch off
    d2
}
```

Bundles contain effects, including `off` directives, and cannot contain sound
fields or nested `effects NAME` applications. Each effect target may occur
once per bundle. Instrument bundles apply in listed order, with later bundles
overriding earlier values for the same effect. Explicit instrument effects
then override bundled effects, regardless of their textual position in the
instrument. Channel directives and bundle applications update the current
sound in sequence order. `use` replaces that sound; a per-note `@instrument`
uses the selected instrument instead of all channel overrides.

In this example the instrument's pitch depth is 12 cents, its duty LFO comes
from `shimmer`, and D disables only the pitch LFO. Each enabled effect restarts
at each new onset, except the absolute phase reference of `phase song` LFOs
and tremolo. Settings written after a note affect later notes, even though the
earlier note may still have a sounding release tail.

## Envelopes, gates, and releases

Define an envelope and select it with `envelope NAME`:

```text
envelope soft {
    points 0ms:0%, 12ms:100%, 80ms:65%
    release 40ms:0%
    curve linear
}
instrument pad { volume 12 envelope soft gate 75% }
channel 0 pad { c:200ms r:100ms }
```

| Envelope field | Default | Meaning and constraints |
| --- | --- | --- |
| `points TIME:LEVEL, ...` | `0ms:100%` | Attack/decay contour from note onset; first time must be zero, later times strictly increasing |
| `release TIME:LEVEL, ...` | No release | Contour from the gate boundary; times strictly positive and increasing; last level must be zero |
| `curve linear` | `linear` | `linear` interpolates; `step` holds the previous level until the next breakpoint; applies to points and release |
| `tremolo { ... }` | None | Multiply the envelope by attenuating tremolo, as described below |
| `sustain` | Last point already held | Optional standalone marker; takes no value and does not change the contour |

Each field may appear once. Levels are fractions 0..1 or percentages 0..100%.
After the last `points` breakpoint, its level sustains until the gate boundary.
An empty `envelope flat { }` is equivalent to a constant 100% contour without
release. There is no implicit amplitude ramp in firmware.

Gate is measured against the full written note duration, including tied
segments. In the example, the gate boundary is at 150 ms (75% of 200 ms).
Release begins at the envelope's actual level at 150 ms and reaches zero
40 ms later. The next written item still starts at 200 ms. If the note ends
during its attack, the release starts from that partially attained level,
without jumping to the contour's final sustain level.

With no release, the note is silenced at its gate boundary. With a release,
the tail may extend beyond the written note and into rests. The next sounded
note on that channel cancels the tail. Music truncates final tails at the
longest written channel duration, including terminal rests. SFX retains final
tails beyond its written duration. A hard `note_cut` cancels the release immediately.

Envelope breakpoints always contribute candidate control times. Linear
segments also use smooth automation samples; `curve step` keeps abrupt changes
at its breakpoints. The contour multiplies the base volume or volume-slide
value, then other amplitude effects apply. Small changes can disappear after
rounding to the 0..31 channel-volume range.

## Offline musical effects

Effects may be written in instruments, effect bundles, channel sequences, or
phrases. Place a directive before the note it modifies. A channel directive
persists for subsequent notes and restarts its timeline at each onset. `off`
disables that effect for subsequent notes:

```text
channel 0 {
    frequency_slide { delta -100cents over 120ms }
    c4 d4
    frequency_slide off
    e2
}
```

Every effect has a braced parameter block, except its `off` form. Fields may
appear in any order; semicolons are optional. Ordinary effect fields must not
be repeated. All time values accept `ms`, `s`, `ticks`, or unitless whole-note
fractions. Smooth changes are sampled offline; discrete boundaries are also
included independently of the automation interval.

### Volume, frequency, and duty slides

Slides require `over` and exactly one of `to` or `delta`. Optional `from`
selects the starting value; otherwise the current note's base value is used.
`over` must be at least 4 ms. The endpoint holds until the note stops. A slide
restarts for every note and does not glide automatically from the previous
note's final state.

| Directive | Example | Values and behavior |
| --- | --- | --- |
| `volume_slide` | `volume_slide { from 24 to 0 over 200ms }` | Linear base-volume ramp; values clamp to 0..31 before multiplying the envelope |
| Relative volume | `volume_slide { delta -12 over 1/8 }` | Start from the selected instrument/channel volume; add a raw volume delta |
| `frequency_slide` | `frequency_slide { to g4 over 240ms }` | Absolute note or positive Hz endpoint; default `curve log` moves uniformly in musical pitch |
| Relative frequency | `frequency_slide { delta -600cents over 300ms }` | Pitch delta in `cents`, `semitone`, or `semitones`, within -96..96 semitones |
| Linear frequency | `frequency_slide { from 800Hz to 100Hz over 200ms curve linear }` | Linear interpolation in Hz; `from` also accepts an absolute pitch such as `g4` |
| `duty_slide` | `duty_slide { from 50% to 12.5% over 180ms }` | Linear pulse threshold ramp; raw values or percentages of 256 |
| Relative duty | `duty_slide { delta -32 over 120ms }` | Add a raw threshold delta; percentage deltas are also accepted |

Only frequency slides accept `curve`, either `log` or `linear`. With both
`from` and `delta`, the delta is relative to `from`. Volume/duty deltas are
additive; a pitch delta changes frequency by the corresponding musical
interval. Final sounding increments clamp to 1..65535, so frequency effects
may go beyond the C1..B6 range of written notes. Duty rounds and clamps to
0..255. Duty slides require a tonal channel.

### Arpeggio

```text
channel 1 octave 3 {
    arpeggio { offsets 0,4,7 step 40ms repeat }
    c2
    arpeggio { offsets 0,-12 step 32ms once }
    g2
}
```

`offsets` and `step` are required. Supply 2..16 comma-separated integer
semitone offsets, each in -71..71, relative to the written note. The first
offset sounds at onset; the next sounds after one `step`, which must be at
least 4 ms. `repeat` is the default; `once` traverses the list once and holds
its last pitch. Choose at most one of these flags. Resulting notes clamp to
C1..B6. Pitch switches preserve oscillator phase and do not restart the
amplitude envelope. `arpeggio off` returns later notes to ordinary pitch.

### Glissando

```text
channel 0 {
    glissando { direction down step 1semitone every 32ms to c3 }
    c2
    glissando off
    e2
}
```

`every` is required and must be at least 4 ms. Optional `direction` is `up`
(default) or `down`. Optional `step` defaults to 1 semitone; it may be a
positive fractional value up to 71, with an optional `semitone`/`semitones`
suffix. The written pitch sounds at onset and moves one step per interval.
Generated steps clamp to C1..B6. Optional `to` accepts an absolute pitch or
positive Hz target in the chosen direction; the slide stops there and holds.
Steps do not restart the envelope. `glissando off` disables it for later notes.

### Hard note cut

`note_cut { after 120ms }` silences pitch and volume at the specified time
from onset, leaving written rhythm unchanged. `after` is required and may be
zero (`after 0ms` makes the note silent). A cut cancels release, modulation,
and retriggers for that note; later LFO samples cannot turn it back on.
`note_cut off` lets subsequent notes use their ordinary gate and release.

### Pitch, duty, and volume LFOs

An LFO is centered modulation added to the current control, or applied as a
musical interval for pitch. It requires `target`, `depth`, and either `period`
or `rate`:

```text
instrument moving {
    volume 12 duty 25%
    lfo { target pitch depth 25cents period 160ms }
    lfo { target duty depth 12.5% period 240ms wave triangle phase song }
    lfo { target volume depth 4 rate 5Hz wave square }
}
channel 0 moving { c2 d2 }
```

| Field | Values and defaults |
| --- | --- |
| `target` | Required: `pitch`, `duty`, or `volume` |
| `depth` for pitch | Required, nonnegative cents or semitones; maximum 9600 cents / 96 semitones |
| `depth` for duty | Required, raw delta 0..256 or percentage 0..100% of 256 |
| `depth` for volume | Required, raw delta 0..31 or percentage 0..100% of 31 |
| `period` | Full cycle duration, at least 8 ms |
| `rate` | Alternative to `period`: positive frequency followed by `Hz`; resulting period must be at least 8 ms |
| `wave` | `sine` (default), `triangle`, or `square` |
| `phase` | `note` (default) restarts phase at onset; `song` uses absolute score time |

Sine begins at zero and rises; triangle begins at -1; square begins at +1
for its first half-cycle, then -1. Depth is the excursion on either side of
the base: `depth 25cents` ranges from -25 to +25 cents, and duty `depth 12.5%`
means a threshold excursion of ±32. Pitch modulation follows the base pitch
transform, duty modulation follows the duty slide, and volume modulation adds
after the envelope and tremolo. Final controls clamp to their legal ranges.

One LFO per target can run at a time, alongside LFOs for the other targets.
Noise accepts pitch and volume LFOs; pitch updates retain their encoding but
do not alter noise timbre. Duty LFOs require channels 0..2.
`lfo pitch off`, `lfo duty off`, and `lfo volume off` disable one target;
`lfo off` disables all three for later notes. Song-relative phase does not
advance another channel's timeline; each channel evaluates the same absolute
score clock. It restarts with the precompiled pattern on a loop.

### Attenuating tremolo

`tremolo` multiplies volume by an attenuation factor. It is accepted inside
an envelope as well as in instruments, channels, phrases, and effect bundles:

```text
envelope pulsing {
    points 0ms:100%
    tremolo { period 1/8 depth 30% wave sine phase song }
}
instrument pad { volume 12 envelope pulsing }
channel 0 pad { c1 }
```

Supply either `period` or `rate ...Hz`, with a period at least 8 ms. Optional
`depth` defaults to 25% and accepts a fraction 0..1 or percentage 0..100%.
`wave` defaults to `sine` and also accepts `triangle` or `square`; `phase`
defaults to `note` and also accepts `song`.

At depth 30%, the multiplier ranges from 70% to 100%. Sine and triangle start
at full level, reach maximum attenuation halfway through the cycle, and return
to full level at the end. Square is full level for the first half and attenuated
for the second. These phases differ from the centered LFO waves. An envelope
tremolo and a sound-setting tremolo multiply if both are present. `tremolo off`
disables the sound-setting tremolo for later notes; an envelope's own tremolo
remains part of that envelope.

### Noise retrigger

```text
instrument roll {
    wave noise volume 6
    noise_retrigger { every 16ms seed 37 onset yes }
    note_cut { after 120ms }
}
channel 3 roll { c:160ms r:80ms }
```

`every` and `seed` are required. The interval must be at least 4 ms and the
seed an integer 1..63. Optional `onset` defaults to `yes`, reseeding at onset
and each interval afterward. `onset no` waits one interval before the first
reseed. Retriggers reset the noise pattern to the same starting point for a given
seed and preserve the note's gate. Use them on channel 3.
`noise_retrigger off` disables them for later notes.

Retriggering runs for the note's sounding lifetime, including release, until
a cut, a new note, release completion, or the music boundary. Rests start no
retrigger timeline themselves, but an existing release can keep retriggering
during a rest. Seed commands are emitted even when the seed and other controls
are unchanged. A music reseed hidden by SFX ownership is discarded at runtime.

### Combining effects

Only one of `frequency_slide`, `arpeggio`, and `glissando` may be active on
a note. Turn the old transform off before enabling another in a channel:

```text
channel 1 {
    arpeggio { offsets 0,4,7 step 40ms }
    c2
    arpeggio off
    glissando { direction down every 32ms to g3 }
    c2
}
```

Any one base pitch transform can combine with pitch LFO, duty slide/LFO,
envelope, volume slide, tremolo, volume LFO, and note cut. Noise may also
retrigger, but cannot use duty modulation. This complete example layers
several tonal effects:

```text
automation 8ms
envelope soft { points 0ms:0%, 12ms:100%, 80ms:65% release 40ms:0% }
instrument laser {
    wave pulse duty 25% volume 12 envelope soft
    frequency_slide { delta -1200cents over 240ms }
    volume_slide { to 4 over 240ms }
    lfo { target pitch depth 12cents period 160ms }
    lfo { target duty wave triangle depth 6.25% period 240ms }
    note_cut { after 280ms }
}
channel 1 laser { c:400ms }
```

## Composition and timing rules

### Control processing order

The compiler evaluates each note in this order:

1. Resolve the written note, selected instrument, and channel/per-note settings.
2. Apply one base pitch transform, then the pitch LFO.
3. Apply base duty or duty slide, then the duty LFO on tonal channels.
4. Clamp base volume or volume slide to 0..31 and multiply by the envelope.
5. Multiply by envelope tremolo and sound-setting tremolo, if present.
6. Add the volume LFO, then multiply volume by the score-wide `volume` percentage
   or the constant multiplier selected by `volume max`.
7. Round and clamp the resulting controls.
8. Silence pitch and volume at the effective stop time.

The effective stop is the gate plus release duration, shortened by the next
sounded note, a hard cut, or the fixed music boundary. Effects continue through release
until that stop. Ties extend one lifetime; rests advance time without starting
effects. The shared runtime gain applies later, after the voices and noise are added.

### Sampling and tick quantization

Smooth automation defaults to 8 ms. `automation 4ms` or `--automation-ms 4`
selects finer sampling; the interval must be a positive multiple of 4 ms.
Samples lie on the absolute score-time grid. Onsets, stop/gate boundaries,
slide endpoints, envelope breakpoints, arpeggio steps, glissando steps, and
noise retriggers add their own candidate times, independently of that grid,
while the note remains active.

Absolute source positions round to the nearest 4 ms tick; half ticks round up.
For an update at source time `t` milliseconds, its first-traversal stream
position is `floor(t / 4 + 1/2) + 1` ticks. The extra tick gives every stream
a minimum 4 ms initial wait. At tempo 120, eight consecutive eighth notes
start at ticks 1, 64, 126, 189, 251, 314, 376, and 439. Their timing alternates
around the 250 ms ideal without accumulating rounding drift.

Coincident channel changes merge into one event. If several changes on the
same channel round to the same tick, their values are resolved in source-time
order; at the same source time an old note's off precedes the next onset.
A cut/off removes an earlier seed/onset at that quantized position. Unchanged
quantized controls are omitted, but explicit onsets remain pitch updates and
noise seeds are never deduplicated. The binary preserves phase on every pitch
and duty update.

### End and loop boundaries

Every compiled stream terminates with End (`01`). Music schedules End at
the rounded longest written channel duration, including terminal rests, with
a minimum of two ticks (8 ms). A 500 ms music note starts at 4 ms and reaches
End at 500 ms. Releases and updates at or beyond that terminal tick are
omitted; a separate off record is unnecessary.

At music End, the interpreter either stops or rewinds according to the current
`avm_audio_music_loop` setting. A 2000 ms song reaches End at tick 500; when
looping, its next first event is at tick 501, so consecutive pattern onsets
are 2000 ms apart. Rewind restores all owned initial pitch/volume/waveform/duty
controls and restarts precompiled song-relative modulation. Oscillator phase
and ordinary noise state persist; only explicit noise retriggers reseed.

SFX always stops at End, one tick after the rounded maximum of written duration
and final release completion. A 500 ms SFX note without release starts at 4 ms
and reaches End at 504 ms. The runtime music-loop setting never affects SFX.

### Asset size and runtime cost

The compiler's update budget applies before duplicate controls are removed,
so the final event count can be smaller than the number of generated updates.

Fast modulation increases asset size and how often the interpreter reads
new events. Phrases and repeats expand into events. Try a larger automation
interval or simpler effects if an asset becomes too large or audio competes
with frame updates. Use `--stats` to track the byte count.

## Tone mode

Tone mode plays timer-driven square waves with no per-sample synthesis
interrupt. Use `<avm/tones.h>` or `<avm.h>` for simple tunes and beeps with a
smaller CPU cost. You can start on the
melody, harmony, or effect voice. An effect takes the melody's output while
the melody keeps advancing underneath.

```c
#include <avm/tones.h>

static const uint16_t AVM_PROGMEM jingle[] = {
    AVM_TONES_HZ(523), 120,
    AVM_TONES_HZ(659), 120,
    AVM_TONES_REST, 40,
    AVM_TONES_HZ(784) | AVM_TONES_LOUD, 300,
    AVM_TONES_END,
};

void play_jingle(void)
{
    avm_tones_play(AVM_TONES_MELODY, jingle);
}
```

A note is a pair of `uint16_t` values, a period in microseconds and a duration
in milliseconds. Use `AVM_TONES_HZ(hz)` to convert a frequency to a period
and `AVM_TONES_REST` for silence. Put `AVM_TONES_END` or `AVM_TONES_REPEAT`
at the end without a duration. A zero duration holds a note until the voice
stops or is replaced. A repeat marker at the beginning simply stops the voice.
`AVM_TONES_LOUD` requests high volume for a note and uses both speaker pins
when harmony is silent. Use it with periods of at least 2 microseconds.

| Function | Effect |
| --- | --- |
| `avm_tones_play(voice, sequence)` | Start an `AVM_PROGMEM` sequence on `AVM_TONES_MELODY`, `AVM_TONES_HARMONY`, or `AVM_TONES_EFFECT`. |
| `avm_tones_play_ram(voice, sequence)` | Start a RAM sequence. Keep the array valid until the voice stops or is replaced. |
| `avm_tones_stop(mask)`, `avm_tones_playing()` | Stop selected voices or query which are playing. Use `AVM_TONES_VOICE(voice)` to make a mask or `AVM_TONES_ALL` for every voice. |
| `avm_tones_volume_mode(mode)` | Use `AVM_TONES_VOLUME_PER_NOTE`, `AVM_TONES_VOLUME_NORMAL`, or `AVM_TONES_VOLUME_HIGH` to honor or override per-note loudness. |

Tone sequences and synthesized audio use the speaker exclusively. Starting
one stops the other. `avm_audio_disable()` also stops tones.
`avm_audio_volume(0)` mutes the speaker while a tone sequence advances.
Any other master volume leaves tone output at full level. Notes advance
on 4 ms service ticks, so a note shorter than 4 ms may be inaudible.

### ArduboyTones and ArduboyPlaytune

`<ArduboyTones.h>` uses the effect voice. Note values from
`ArduboyTonesPitches.h` already encode periods for AVM. When porting arrays
with numeric frequencies, wrap each frequency with `AVM_TONES_HZ()`.
The class's `tone()` accepts either Hertz or typed `NOTE_` constants. If a
`NOTE_` value is first stored in a plain integer, `tone()` interprets it as
Hertz.

`<ArduboyPlaytune.h>` uses two tone sequences for `playScore(melody, harmony)`.
Convert an existing source file containing Playtune byte arrays.

```sh
python3 /path/to/avm-sdk/bin/avm_playtune.py score.cpp -o score.h
```

The generated header defines `NAME_melody` and `NAME_harmony` for each input
array named `NAME`. These correspond to Playtune channels 1 and 0. The
converter warns when dropping other channels. The wrapper's `tone()` uses
the effect voice and replaces only the melody.

## Diagnostics and troubleshooting

The compiler reports errors with a source filename, line, and column.
Check the generated header's size comment or recompile with `--stats` when
diagnosing effects that generate many updates.

| Symptom | What to check |
| --- | --- |
| The game is silent | Call the correct start function with a compiled asset. Check music pause, gain, and effect attenuation. |
| Music stops when a sound starts | Use an AVMS effect or a direct synthesized tone to mix with AVMS music. Starting timer-driven tone mode stops the synthesized streams. |
| A silent effect part hides music | Remove a channel from the SFX score if it should remain available to music. Declared SFX channels own their slots through rests. |
| A note is in the wrong octave | In a channel, `c4` specifies a quarter-note duration. Set pitch with `octave 4` or an octave shift. |
| A bar line fails validation | Match the written duration to `meter`. The bar marker checks the measure without inserting rests. |
| A note override loses an effect | `@instrument` selects that instrument's complete sound for the note. Put required effects on the selected instrument. |
| A short rest still contains sound | Check the preceding note's gate and release. Shorten the release or add a hard cut. |
| The output header contains binary bytes | Pass `--name IDENTIFIER` to request a C/C++ header. |
| An older asset plays incorrectly | Recompile the original AVMS score with the current SDK. Remove any old top-level `loop` directive and use `avm_audio_music_loop(1)` in game code. |

## Binary stream format

When writing an asset tool, use the following format for a complete stream.
The compiler writes an ownership byte followed by variable-length timed records. All hexadecimal values below denote individual bytes. There is no
stored type/version magic, tempo, meter, title, instrument table, source phrase, or asset length;
all musical decisions have already been resolved to control updates.

### Stream headers and pitches

| Stream | Header bytes | Owned physical channels |
| --- | --- | --- |
| Music | `MASK` | Bits 0..3 of `MASK`; nonzero, with no other bits set |
| Tonal SFX | `02` | 1 |
| Noise SFX | `08` | 3 |
| Combined SFX | `0A` | 1 and 3 |

The PLAY/SFX API selects the stream kind. The compiler validates ownership,
updates, waveform values and seeds; the AVR trusts its output. Recompile all
older assets, including A5/D1–D3 assets: their magic bytes are no longer part
of the format, and the AVR does not detect incompatible or malformed data.
Pitches are
little-endian uint16 increments with zero meaning off, encoded for 15625 Hz:
`round(frequency_Hz * 65536 / 15625)`, where the frequency of a MIDI note
includes its [tuning correction](#note-tuning). At 7812.5 Hz foreground preparation
doubles increments, saturating at 65535; desired state remains canonical.
All uint16 increments are legal. MIDI source notation covers C1..B6.
Pitch and duty updates preserve phase, including repeated notes and loops.

### Music events

After the ownership byte, an update record is `delta, change_mask, pitches..., controls...`.
Each selected pitch is two bytes; each selected control is one or two bytes.

| Physical channel | Ownership bit | Pitch-update bit | Control-update bit |
| --- | --- | --- | --- |
| 0 | `01` | `01` | `10` |
| 1 | `02` | `02` | `20` |
| 2 | `04` | `04` | `40` |
| 3 | `08` | `08` | `80` |

OR the relevant bits to make each mask. Emit all selected pitches in ascending
channel order, followed by all selected controls in ascending channel order.
For example, an event updating both pitch and control for channels 0 and 2
has change mask `55` and payload order `pitch0, pitch2, control0, control2`.
An update may mention only owned channels. Unselected controls retain their
previous values; a pitch-only update does not reset volume, waveform, or duty.

Initial desired volume is 24, duty 128, waveform pulse, pitch off. Every compiler-generated
first event initializes the pitch and control of every owned voice, including
tonal waveform and duty, even when the voice starts with a rest. This also establishes the
complete initial controls at loop entry.

### Control bytes

| Control bits | Meaning |
| --- | --- |
| 0..4 | Volume 0..31 |
| 5, channels 0..2 | Non-pulse selection |
| 6, channels 0..2 | Saw selection; valid only with bit 5 set |
| 5..6, channel 3 | Reserved; both must be zero |
| 7, channels 0..2 | One unsigned duty byte follows |
| 7, channel 3 | One nonzero seed byte 1..63 follows; retrigger noise |

A volume/waveform control is one byte. A duty or seed update is two bytes and
also carries the currently selected volume and tonal waveform. Optional bytes immediately follow
their own control byte, before the next channel's control. Noise never
interprets the extension as duty. Seed-only changes still publish a packet.
For example `00 11 2E 07 87 40` waits one tick, sets voice 0 to increment
1838, volume 7, and duty 64. `00 80 8A 25` reseeds noise with 37 at volume 10.
`00 10 27` selects triangle at volume 7 on channel 0; `00 10 67` selects saw;
`00 10 07` switches back to pulse. All retain duty and phase. Wave encodings
are pulse `00`, triangle `20`, and saw `60`; the compiler rejects `40`.
Waveform selection adds no extension byte. A change in
waveform emits a control update even if volume and duty are unchanged.

### Sound-effect events

SFX uses the same ownership-byte header and physical event masks as music.
An update record is `delta, change_mask, pitches..., controls...`:

| Flag bit | Hex mask | Payload |
| --- | --- | --- |
| 1 | `02` | Tonal pitch for physical channel 1, uint16 little-endian |
| 3 | `08` | Noise pitch for physical channel 3, uint16 little-endian |
| 5 | `20` | Tonal control and optional duty extension |
| 7 | `80` | Noise control and optional seed extension |

Emit only selected fields, in the table's order: tonal pitch, noise pitch,
tonal control/extension, noise control/extension. Control-byte encoding is
identical to music. The compiler restricts SFX to its declared channels 1
and/or 3 and emits only their physical field bits.
`02 00 22 85 0E 8C 20` starts a tonal effect on voice 1 at increment 3717,
volume 12, duty 32. Append `00 00 01` to end it one tick later.

### Timing and commands

Every delta byte means value+1 ticks (1..256), each tick 4 ms. There are no
zero-time records: `00` waits 4 ms and `FF` waits 1024 ms. The first event
waits at least 4 ms. A delta is relative to the preceding record, including
commands. Longer waits are split into Continue records plus the remaining
delta. For example, `FF 00 00` holds the current state for 256 ticks.

A zero change mask or zero SFX flags selects a command record
`delta, 00, command`, with no pitch or control payload:

| Command | Byte | Behavior |
| --- | --- | --- |
| Continue | `00` | Keep current state, then read the next record |
| End | `01` | Music: stop or rewind according to runtime setting; SFX: stop and release |

Each command consumes positive time. End releases SFX ownership and restores
the current music controls on those slots. Music End either silences music
or rewinds to the first delta, skipping the ownership byte. Rewind replays the
first delta as well as the events. There is no terminal Loop command (`02`).
The compiler emits only Continue and End commands. The AVR does not validate headers, ownership,
waveform values, seeds or commands; malformed streams have undefined behavior.
Source phrases and repeats are expanded by the compiler, so the runtime has
no phrase-call format, call stack or phrase-validity checks.

### Worked binary example

This source plays A4 for one quarter note at the default tempo 120:

```text
channel 0 { volume 7 duty 25% a4 }
```

Its entire compiled stream is:

```hex
01 00 11 2E 07 87 40 7B 00 01
```

| Byte offsets (zero-based) | Bytes | Interpretation |
| --- | --- | --- |
| 0 | `01` | Own channel 0; the API selects music |
| 1 | `00` | Wait 1 tick (4 ms) |
| 2 | `11` | Update channel 0 pitch and control |
| 3..4 | `2E 07` | Increment `0x072E` = 1838, A4 at 438.2 Hz (the [tuned](#note-tuning) pitch) |
| 5..6 | `87 40` | Volume 7 with extension flag; duty 64 = 25% |
| 7 | `7B` | Wait 124 ticks (496 ms) after the onset |
| 8..9 | `00 01` | Command record: End, at 500 ms from stream start |

### Reader limits

Maximum read-ahead at a due event includes the next delta: music 18 bytes
(mask 1 + pitches 8 + extended controls 8 + next delta 1); SFX 10 bytes
(flags 1 + pitches 4 + extended controls 4 + next delta 1). The current delta
has already been consumed. Only actual bytes consumed advance the 24-bit FX
cursor; unused read-ahead is discarded. No length is passed, so a truncated
stream cannot be reliably distinguished from adjacent program data. Supply
complete assets. End prevents trailing C-export padding from being used.
