# AVMS score format and hardware PWM audio

AVMS (`.avms`) is AVM's text format for music and sequenced sound effects.
The asset compiler, [`tools/avm_music.py`](../tools/avm_music.py), resolves
notes, instruments, envelopes, and effects into timed pitch, volume, waveform, pulse-duty,
and noise-seed updates. The device plays that binary stream; it does not parse
AVMS or calculate musical effects during playback.

This page documents both the source language and its playback format:

- [Getting started with AVMS](#getting-started-with-avms)
- [Asset compiler and exports](#asset-compiler-and-exports)
- [AVMS file structure and score settings](#avms-file-structure-and-score-settings)
- [Channels, notes, and rhythm](#channels-notes-and-rhythm)
- [Phrases, repeats, and ties](#phrases-repeats-and-ties)
- [Instruments and sound settings](#instruments-and-sound-settings)
- [Envelopes, gates, and releases](#envelopes-gates-and-releases)
- [Offline musical effects](#offline-musical-effects)
- [Composition and timing rules](#composition-and-timing-rules)
- [Diagnostics and troubleshooting](#diagnostics-and-troubleshooting)
- [API, channels, and ownership](#api-channels-and-ownership)
- [Pulse, triangle, sawtooth, and noise synthesis](#pulse-triangle-sawtooth-and-noise-synthesis)
- [Binary stream format](#binary-stream-format)
- [Timers, atomic publication, and memory](#timers-atomic-publication-and-memory)
- [Tone mode](#tone-mode)
- [Demo, validation and limits](#demo-validation-and-limits)

For arrangement, mix levels, and composing for the Arduboy speaker, see the
[music composition guide](music_composition_guide.md).

AVM has three identical pulse/triangle/sawtooth oscillators and one noise
oscillator. Timer1 synthesizes at 15625 Hz (default) or 7812.5 Hz. Timer4 drives
the differential PC6/PC7 speaker outputs with a 250 kHz hardware PWM carrier.
Pulse waveform duty and Timer4's output compare duty are different quantities.

Simple square-wave music and beeps, as ArduboyTones and ArduboyPlaytune play
them, use the separate [tone mode](#tone-mode) instead. It needs no asset
compiler and no synthesis interrupt.

## Getting started with AVMS

A complete one-shot song can be one line:

```text
channel 0 { c4 d e g }
```

This uses the defaults: tempo 120 quarter-note beats per minute, octave 4,
quarter-note durations, pulse duty 128 (50%), volume 24, and full-length gates.
It plays C4, D4, E4, and G4, then ends. **In a channel sequence, the number in
`c4` is the duration denominator, not the octave.** Set the octave with
`octave 4`; use apostrophes and commas for individual octave shifts.

Here is a complete four-channel song. Save it as `song.avms` and compile it
using the commands in the next section. Each channel contains one 4/4 measure.

```text
title "A small loop"
description "Pulse melody, arpeggiated harmony, bass, and noise percussion"
tempo 120
meter 4/4
volume 75%
automation 8ms

envelope pluck {
    points 0ms:0%, 8ms:100%, 80ms:60%
    release 24ms:0%
}
instrument lead { duty 25% volume 12 envelope pluck gate 90% }
instrument bass { duty 50% volume 8 gate 80% }
instrument hat { wave noise volume 3 note_cut { after 32ms } }
phrase melody { c8 d e g e4 r4 | }

channel 0 lead octave 4 { melody }
channel 1 octave 3 {
    duty 12.5% volume 6
    arpeggio { offsets 0,4,7 step 40ms }
    c2 g2 |
}
channel 2 bass octave 2 { c2 g2 | }
channel 3 hat octave 6 { repeat 8 { c16 r16 } | }
```

For a sound effect, add `sfx` before the definitions and declare channel 1,
channel 3, or both. This complete `pickup.avms` claims both SFX slots for
240 ms of written score time, even while either part is silent:

```text
sfx
automation 8ms
instrument zap {
    duty 25% volume 12
    frequency_slide { delta -1200cents over 160ms }
    volume_slide { to 0 over 180ms }
    note_cut { after 180ms }
}
instrument burst {
    wave noise volume 6
    noise_retrigger { every 16ms seed 37 }
    note_cut { after 60ms }
}
channel 1 zap octave 5 { c:240ms }
channel 3 burst octave 4 { c:80ms r:160ms }
```

## Asset compiler and exports

`tools/avm_music.py` uses only Python's standard library and is installed in
the SDK's bin directory. Run it from the repository root, or invoke the
installed script using its installed path:

```sh
python tools/avm_music.py song.avms song.bin --stats
python tools/avm_music.py song.avms song.h --name song
python tools/avm_music.py pickup.avms pickup.h --name pickup --stats
```

| Argument | Meaning |
| --- | --- |
| `source` | UTF-8 AVMS input file |
| `output` | Output path; missing parent directories are created |
| `--name IDENTIFIER` | Emit a C/C++ program-memory asset named `IDENTIFIER` |
| `--automation-ms N` | Override the score's smooth automation interval; integer multiple of 4, at least 4 |
| `--stats` | Print byte, event, pitch, volume, duty, and noise-retrigger counts to standard error; `volume max` also reports its percentage and peak combined amplitude |
| `--max-updates N` | Set the compiler's generated-update budget; default 2,000,000; 0 disables the guard |

The output is raw binary unless `--name` is supplied, regardless of filename
extension. Thus an output named `song.h` still needs `--name song`. An export
name must be a valid identifier such as `song` or `pickup_sound`.

Generated headers include `<avm/audio.h>` and declare the asset with
`AVM_PROGMEM`. Include them in guest C or C++ code and pass the exported names
directly to the playback API:

```c
#include "song.h"
#include "pickup.h"

void start_music(void) {
    avm_audio_music_volume(255);
    avm_audio_music_loop(1);
    avm_audio_play(song);
}

void play_pickup(void) {
    avm_audio_sfx(pickup);
}
```

Near the beginning, each generated header reports `Compiled audio size: N bytes.`
The count is exactly `len(data)`: stream
headers, events, and terminal commands, excluding final `uint64_t` padding.
Raw binary exports and the existing opt-in `--stats` output are unchanged.

`avm_audio_play` selects music; `avm_audio_sfx` selects one-shot SFX. Both use
the same compiler-validated ownership-byte stream format. The
compiler derives the ownership byte from the declared channels and uses the
score's `sfx` setting to enforce one-shot channels 1/3. The filename does not determine the stream type. Playback enables
output and advances automatically at interpreter safe points.

The Python entry points are:

```python
from tools.avm_music import compile_source, c_array

stats = {}
data = compile_source(
    "channel 0 { c4 d e g }",
    filename="song.avms",
    automation_ms=None,
    max_updates=2_000_000,
    statistics=stats,
)
header = c_array(data, "song")
```

`compile_source` returns `bytes`; `filename` labels diagnostics, `None` for
`automation_ms` uses the score setting, and `statistics` is an optional
dictionary populated with counts. Use `max_updates=None` to disable the API
budget; the CLI maps `--max-updates 0` to this value. The `events` statistic
counts resolved update records before insertion of long-wait Continue records
and the terminal End command.

`c_array` exports packed little-endian `uint64_t` words with at most seven
trailing zero bytes. Large C/C++ exports also use a single array in 24-bit
program memory, including arrays larger than 64 KB or with more than 65,535 elements.
No 64 KB asset-size cap is introduced; streams and program addresses remain
24-bit. The End command makes export padding inert.

Migration: remove top-level `loop` directives and recompile existing scores.
Older binaries containing terminal Loop (`02`) are no longer supported. Call
`avm_audio_music_loop(1)` before playback wherever music previously looped.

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

Spaces, tabs, and line breaks separate tokens. Semicolons are optional
separators; braces delimit blocks. `//` begins a comment through the end of the
line. Quoted text uses double quotes and supports escapes such as `\"` and `\n`.
Use the lowercase keywords and exact unit spellings shown here, including
`Hz`. Note letters may be uppercase or lowercase. Definition names are case
sensitive; use identifiers beginning with a letter or underscore, followed by
letters, digits, or underscores.

### Score settings

Each setting may occur at most once.

| Setting | Default | Meaning and constraints |
| --- | --- | --- |
| `tempo 120` | `120` | Positive quarter-note BPM; integers, decimals, and fractions such as `1250/13` are accepted |
| `meter 4/4` | `4/4` | Positive whole-note fraction defining a measure for `\|` checks; `3/4` is three quarter-note beats |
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
| `c''4`, `c,,4` | Two octaves above or below; marks may be repeated |
| `octave 5` | Change the base octave for subsequent notes |
| `r4`, `s4` | Quarter rest; `r` and `s` are equivalent |
| `e` | E with the inherited duration |
| `c4.`, `c4..` | Dotted or double-dotted quarter note |
| `c8*2/3` | Eighth-note duration multiplied by 2/3; useful for tuplets |
| `c:48ms`, `r:3ticks` | Explicit note or rest duration |
| `c8@bell` | Eighth-note C using the complete `bell` instrument for this note |
| `c4 ~ c4` | Two quarter notes joined into one attack and effect timeline |
| `\|` | Verify that the current position is an exact measure boundary |

Notated pitches must resolve to MIDI 24..95 (C1..B6); `octave` accepts 1..6.
An apostrophe or comma shifts only its own note. For example,
`octave 4 c'4 d4` plays C5 followed by D4. Accidentals carry across an octave
boundary in the usual way, provided the resulting pitch is in range. There
are no key signatures or automatic carry-over of accidentals.

In effect endpoints such as `frequency_slide { to g4 over 100ms }`, `g4`
instead names the absolute pitch G4. Endpoint pitches use scientific pitch
notation (`c4`, `f#3`, `bb2`) or a positive frequency such as `440Hz`.

### Note tuning

The oscillators are plain phase accumulators with no band limiting. Pulse samples
that contain an edge hold the fraction of their interval spent high (see the
synthesis section), which removes most of the beating of a hard-edged pulse. At the
15625 Hz synthesis rate a few pitches still lie within a few hertz of 15625 / N for a
whole number N of samples per period, and there the remaining quantization of that
fraction, and of the amplitude the voice rounds it to, beats faintly against the real
partials. G6 is the worst note at exact equal temperament (the roughness metric is the
15 to 120 Hz amplitude modulation around the fundamental; averaged over duties and
amplitudes it is 2.8% for G6 and 0.4% over C4..B6).

To avoid this, the compiler tunes every written note in two layers:

- **A universal shift of -5 cents.** Every note, including those below F3, is
  five cents flat of equal temperament at A = 440 Hz, so A4 sounds at about
  438.7 Hz before its correction. Intervals between notes are unaffected. The
  shift widens each note's search window, and it pays: deriving the whole table at
  every shift from -30 to +30 cents (`tools/avm_note_tuning.py --shifts`), -5 cents
  gives the lowest mean roughness over C4..B6, and -7 to -4 cents is a plateau.
  Without it the mean is about a fifth higher and the worst case about 60% higher.
- **A per-note correction of at most six cents** (`NOTE_TUNING_CENTS`), moving
  each note off whatever pitch still beats. Notes below F3 have 60 or more
  samples per period and no such beating, so they keep only the universal shift.
  Corrections, in cents (octaves are rows):

| Octave | C | C# | D | D# | E | F | F# | G | G# | A | A# | B |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 3 | 0 | 0 | 0 | 0 | 0 | -5 | -5 | -1 | 0 | +5 | 0 | -1 |
| 4 | -3 | 0 | -4 | 0 | 0 | -5 | -6 | 0 | +3 | -5 | 0 | -1 |
| 5 | -4 | -4 | +1 | 0 | 0 | +3 | -6 | -2 | +6 | -5 | +1 | +1 |
| 6 | -3 | -4 | +1 | 0 | +4 | +3 | -6 | -2 | +6 | +3 | +6 | +5 |

The table is derived on the exact model of the interrupt, including the rounding of
each sample to whole output steps at the voice's amplitude, which is coarser than the
8-bit edge fraction at the volumes the scores mostly use; a model without that
rounding does not predict the roughness of the real output (with it, the model matches
the emulated interrupt output to within 0.01 point). It averages over pulse duties of
12.5%, 25%, 37.5% and 50% and nine amplitudes from 4 to 31. Across C4..B6 the modelled
roughness falls from a 0.41% mean (2.8% worst note) at equal temperament to 0.17%
(0.57% worst). A note is therefore within 11 cents of equal temperament
at A = 440 Hz, and simultaneous notes differ from the equal-tempered interval by
at most twelve cents, which is below the usual threshold for hearing a note out
of tune.

Both layers belong to the written pitch, so they apply to plain notes, to every
note of an `arpeggio`, to `glissando` steps, and to note names used as
`frequency_slide` or `glissando` endpoints. Slides, vibrato and other offsets
then move relative to the tuned note. Frequencies written in Hz are exact and
are never adjusted, and noise ignores pitch. The direct-tone calls
(`avm_audio_tone`, `avm_audio_tone_pulse`, `avm_audio_tone_triangle`) use the
same pitches through the runtime table in `runtime/lib/note_increments.inc`.

`GLOBAL_TUNING_CENTS` and `NOTE_TUNING_CENTS` live in
[`tools/avm_music.py`](../tools/avm_music.py) and are derived together by
[`tools/avm_note_tuning.py`](../tools/avm_note_tuning.py) (needs NumPy and SciPy;
`--check` verifies the committed table). After changing either, regenerate
`runtime/lib/note_increments.inc` from `note_increment(24..95)`, recompile
scores, and run `tests/audio/test_tuning.py`, which keeps the compiler and the
runtime table in step. Scores compiled before the tuning was added play correctly
but keep their exact equal-temperament pitches until recompiled.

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
reseed. The command replaces the 16-bit noise state using the table-free seed
mapping below, preserving the increment and its gate. It also works while stopped.
It requires channel 3. `noise_retrigger off` disables it for later notes.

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

The default compiler budget is two million generated updates. Raise it with
`--max-updates N`, disable it with `--max-updates 0`, or pass `None` through
the Python API. The budget guards generation before duplicate controls are
removed, so it is not the same as the final event count.

Fast modulation increases binary size and foreground FX/service work. Four
changing extended controls every tick alone require about 2500 bytes/s.
Phrases/repeats expand into ordinary events; long silent or held intervals use
Continue records. No envelope, slide, LFO calculation, or musical effect counter
runs on AVR. Noise reseeding is the explicit transient synthesis command.

## Diagnostics and troubleshooting

Compiler diagnostics include the source filename, line, and column. Invalid
source makes the CLI exit with an error instead of writing a new asset.

| Symptom or diagnostic | What to check |
| --- | --- |
| Pitch is in the wrong octave | In a sequence `c4` is a quarter note; use `octave` and apostrophe/comma shifts |
| `note duration must be a power of two` | Use `c4`, `c8`, etc.; use `*2/3` for tuplets or `:48ms` for explicit time |
| Effect does not change the previous note | Move its directive before that note; directives configure later onsets |
| Later notes retain unexpected settings | Phrases/repeats share state; use `use NAME` or explicit channel settings to restore it |
| A note override loses modulation | `@instrument` selects a complete sound, replacing channel effects for that note |
| `bar line does not fall on a complete measure` | Sum exact written durations against `meter`; `\|` checks rather than pads time |
| Tied notes are rejected | Match resolved pitch and complete sound settings; connect adjacent sounded notes |
| Multiple base pitch effects conflict | Disable the previous slide/arpeggio/glissando before selecting another |
| Noise or duty effect uses the wrong channel | Noise/retrigger requires 3; duty modulation requires 0..2 |
| Music disappears during a silent SFX part | Declared SFX channels retain ownership through rests and volume zero |
| A short rest still contains sound | The previous release may overlap it; adjust gate/release or use a hard cut |
| Repeated notes sound joined | Phase is continuous; shape attacks or reduce gate for separation |
| Automation is inaudible or stepped | Check 4 ms timing and integer volume/duty/pitch quantization; adjust depth or interval |
| `automation exceeds update budget` | Reduce duration/density or explicitly raise `--max-updates` |
| Output `.h` contains binary data | Supply `--name IDENTIFIER` to request a C/C++ export |
| Old asset fails playback | Recompile the AVMS source; older magic-header assets are incompatible and are not detected by the AVR |

Use the checked-in [music](../projects/audio_demo/music.avms),
[SFX](../projects/audio_demo/effect.avms),
[effect showcase](../projects/audio_demo/effects.avms), and
[tremolo score](../projects/audio_demo/tremolo.avms) as longer examples.
The parser and encoder in [`avm_music.py`](../tools/avm_music.py), plus
[score tests](../tests/audio/test_score.py) and
[effect tests](../tests/audio/test_effects.py), provide executable examples of
syntax, timing, and validation.

## API, channels, and ownership

Include `<avm/audio.h>` or `<avm.h>`. Playback advances automatically at interpreter
safe points; no guest update call is needed. All program pointers are packed
24-bit AVM program pointers, with no 16-bit asset-length limit.

| Channel | Convention | Oscillator | Sequenced SFX |
| --- | --- | --- | --- |
| 0 | Melody | Pulse | Never stolen |
| 1 | Harmony/countermelody | Pulse | Tonal slot |
| 2 | Bass | Pulse | Never stolen |
| 3 | Percussion | Noise | Noise slot |

`avm_audio_play(song)` and `avm_audio_sfx(effect)` start streams and enable
output. There is one one-shot SFX stream, which replaces any previous effect.
An effect owns only its declared slots, including during rests or volume zero.
Undeclared slots remain available to music. Music advances underneath SFX;
End/stop restores its current pitch, volume, waveform, and duty atomically. Oscillators
and phases are shared: there is no hidden fifth oscillator or saved music phase.

`avm_audio_tone(MIDI_note, amplitude, dur_ms)` plays a pulse tone with duty
128 on the default tonal sound-effect channel, physical channel 1. Amplitude
is masked to 0..31, and MIDI outside 24..95 mutes the tone. Its MIDI lookup
table lives in guest program storage and is linked only if this API is used.

`avm_audio_tone_pulse(MIDI_note, amplitude, duty, dur_ms)` accepts a pulse duty
threshold; 128 is 50%. `avm_audio_tone_triangle(MIDI_note, amplitude, dur_ms)`
selects a triangle waveform with no duty. Each also has a `_ticks` variant:
`avm_audio_tone_ticks`, `avm_audio_tone_pulse_ticks`, and
`avm_audio_tone_triangle_ticks`, with the same arguments except that the final
argument is a duration in 4 ms audio ticks.

The header provides `AVM_NOTE_C1` through `AVM_NOTE_B6` for all supported
MIDI pitches (24..95), using scientific pitch notation: middle C is
`AVM_NOTE_C4` (60), and `AVM_NOTE_A4` is 69. Accidentals use `S` for sharp
and `B` for flat, with equivalent aliases such as `AVM_NOTE_CS4` and
`AVM_NOTE_DB4`. For example, `avm_audio_tone(AVM_NOTE_A4, 20, 100)` plays
A4 for 100 ms.

Both duration forms take `uint16_t`. Milliseconds round up to ticks in the guest
runtime without overflow: 1..4 ms becomes one tick, 5 ms becomes two, and
65535 ms becomes 16384 ticks. The tick variants support up to 65535 ticks
(262.14 seconds). Zero duration latches until `avm_audio_stop_sfx()` or
replacement. Existing callers must supply the new duration argument; use zero
to retain latched behavior. These calls replace any previous SFX or direct tone.
On expiry, SFX ownership is released and the current underlying music controls
are restored. Music pause does not pause the tone countdown. Timing follows
audio tick boundaries, so elapsed time can be almost 4 ms shorter than the
rounded duration, with additional latency from interpreter safe-point servicing.

All six share SYS command 10, which takes the channel explicitly and a raw
uint16 phase increment; the guest runtime converts MIDI notes to increments
and always passes channel 1. Command 10 reads pulse duty from the high byte of
`r4`, waveform from bit 5 of `r6`, and duration ticks from `r0`. The internal
raw wrapper moves its fourth ordinary ABI argument from `r7` into
`r0` before selecting command 10 in `r7`, saving and restoring the callee-saved
`r0` on the guest stack (two bytes). SYS preserves these registers. The
interpreter reuses the SFX wait field for the countdown; direct tones never
consume an event cursor.

`avm_audio_stop`, `avm_audio_pause`, `avm_audio_resume`, `avm_audio_stop_sfx`,
`avm_audio_enable`, `avm_audio_disable`, and `avm_audio_rate` retain their APIs.
Pause freezes and mutes music while SFX runs; stop mutes only music. Disable
stops both streams and timers and leaves the speaker pins low; the PLL remains
enabled. End/stop otherwise leaves timers running at neutral output.
`avm_audio_status()` returns music-playing bit 0, music-paused bit 1, SFX bit 2.

`avm_audio_music_loop(enabled)` sets whether music rewinds at End. Zero disables
looping; any nonzero value enables it. The default is disabled. Changes preserve
playback position and phase; disabling finishes the current pass. Enabling
looping after music ends does not restart it. The setting persists across play,
stop, pause, and disable/enable. SFX always stops at End. Set this option before
`avm_audio_play` when starting a song with a particular playback policy.

`avm_audio_volume` sets one shared output gain. Gain accepts 0..255, defaults
to 128, and persists across stop/pause/disable: 32 is unity, 128 is 400%,
255 is 796.875%. Master changes leave individual attenuation and prepared
channel amplitudes intact, including at mute. The ISR applies gain once,
after the voices and noise are added, rounds to the nearest output sample
(ties toward positive), then saturates. Muting preserves phase and ownership,
and the oscillators keep running.

`avm_audio_music_volume` and `avm_audio_sfx_volume` independently attenuate
their streams: 0 mutes, 255 is full volume (the default), and 128 is approximately
half volume. SFX attenuation includes direct tones. These settings persist
across play, stop, pause and disable/enable without changing the master gain.
Foreground preparation rounds `channel_volume * attenuation / 255` to the
existing 0..31 amplitude range before mixing. Quiet
channels therefore have coarse fade steps. A stream volume of zero stops the
voices that stream owns, which saves their synthesis time and freezes their phase
or noise state until they are audible again. The noise voice also stops whenever
its amplitude is zero for any other reason, but a tonal voice keeps running, so
its phase keeps its relation to the other voices. Desired channel volumes,
playback timing and ownership are preserved; muted SFX still owns its slots,
and release restores the current attenuated music. Changes affect already
playing notes through the usual atomic control publication.

`avm_audio_get_music()` returns the original 24-bit music asset pointer while
playing or paused, or null when stopped. `avm_audio_get_volume()`,
`avm_audio_get_music_volume()` and `avm_audio_get_sfx_volume()` read the current
shared gain and independent attenuations. These runtime getters read existing
audio RAM directly without additional interpreter code or persistent SRAM.

Additional RAM-backed getters expose the remaining playback settings and fade
queue:

| Getter | Result |
| --- | --- |
| `avm_audio_get_rate()` | Rate selector, `AVM_AUDIO_RATE_8KHZ` or `AVM_AUDIO_RATE_16KHZ`. |
| `avm_audio_get_music_loop()` | Raw music loop byte; any nonzero value means enabled. |
| `avm_audio_get_fade_volume()` | Saved attenuation for the pending fade; zero means no fade is active. |
| `avm_audio_get_fade_song()` | Queued 24-bit music pointer while a fade is active; null otherwise, even if stale pointer bytes remain. |

With no fade active, `avm_audio_play_fade(song)` calls ordinary PLAY immediately
if music is stopped. For playing or paused music, it saves the current music
attenuation in `fade_volume` and the requested 24-bit asset pointer in `fade_song`. While
`fade_volume` is nonzero, each elapsed 4 ms control tick lowers music
attenuation by one and prepares updated channel gains. Reaching zero restores
the saved attenuation, clears `fade_volume` and starts the queued asset through
the normal PLAY initialization path. The slope is always 250 gain steps/second:
255 takes 1020 ms, 128 takes 512 ms, and zero starts immediately at zero gain.
The game and display continue updating, with no guest-side fade loop. The
master gain, SFX gain and SFX ownership are unaffected.

A new request during a fade replaces only the queued song. It keeps the
original saved attenuation and the current fade progress, so repeated calls
neither lower the eventual restore gain nor restart the fade. An active fade
takes priority over the runtime's stopped-music check: if the current song
ends before handoff, a replacement request still updates that pending fade.
Immediate music PLAY and stop cancel the queue at the current attenuation.
Disable cancels the queue and restores the saved music attenuation.
Pause freezes music sequencing but does not
freeze the fade clock. If the current song ends, a pending fade still runs.
The raw interpreter queue command (SYS audio command 16) also queues while
stopped; the public runtime wrapper checks the current RAM status and uses
ordinary PLAY for an immediate initial start. Normal elapsed-time catch-up
subtracts all due gain steps, commits the resulting state, and advances a newly
started song only by ticks remaining after the handoff. No per-sample ISR work
is added, and there is one queued pointer rather than an allocated playlist.

## Pulse, triangle, sawtooth, and noise synthesis

Each tonal oscillator has a uint16 phase, uint16 increment, uint8 duty, and
an amplitude 0..31. Foreground publishes the selected owner's attenuated channel
volume in the voice's [control byte](#timers-atomic-publication-and-memory);
master gain is applied after mixing. Control `0xFF` stops a voice: the ISR
skips the oscillator and preserves its phase. Inactive owners and zero increments
use this value, and so does every voice of an owner whose attenuation volume is
zero; such a voice costs no synthesis time and resumes from the phase it stopped
at. A tonal voice that is silent for another reason (channel volume zero, an
attenuated product that rounds to zero, or shared master zero) keeps running and
advancing its phase. Phases are never aligned deliberately, but this keeps two
voices that play the same pitches and rests at a constant offset, whatever their
envelopes do. The noise voice has no such relation and also stops whenever its
attenuated amplitude is zero; shared master zero only mutes the completed output.
The stream format is unchanged. A running voice advances its phase and forms its
sample.
Duty is 0..255, default 128 (exact 50%). Percentages use a 256-step cycle:
12.5%=32, 25%=64, 50%=128; 100% clamps to 255. The pulse is high while the phase
is below `duty * 256`. Duty 0 is always negative; 255 has one negative phase bin,
shorter than a sample at any playable pitch, so it only dents the samples that
contain it. These extremes can introduce DC and are useful chiefly as effect endpoints.

A pulse sample is the average of the ideal waveform over the sample interval, not
its value at one instant. A hard-edged pulse sampled at a point can place an edge
only on a whole sample, and the edge timing then jitters in a pattern that depends on the
pitch; the harmonics above half the synthesis rate fold back as alias lines, and when
a note sits near `rate/N` for a small whole number `N` those lines land within a few hertz
of its real partials and beat, which is audible as roughness. Averaging over the interval
places each edge exactly and gives the folded harmonics a first-order low-pass whose nulls
fall on multiples of the sample rate, which is where those beating lines come from. A sample
that contains no edge is +127 (wholly high) or -127 (wholly low), as before. A sample that
contains one edge is `(f & 0xFE) - 127`, where `f` is the high fraction of the
interval in 0..255:

* **Rising edge** (the phase wrapped this sample): `f = covered(min(phase, threshold))`,
  where `phase` is the new phase and `threshold` is `duty * 256`. When the phase
  reaches or passes the threshold after wrapping, the whole high portion fits
  in the sample. Its fraction comes from the single product `duty * R` because
  the threshold's low byte is zero.
* **Falling edge** (no wrap, and `phase - threshold < increment`): `f = 255 - covered(phase - threshold)`.
* `covered(x) = (x * R) >> 8` modulo 256, where `R = floor(65536 / increment)` is the
  voice's 8-bit reciprocal. Foreground computes it with the pitch (below) and publishes it
  with the increment. `R` is zero for increments below 257 (about 61 Hz at 15625 Hz), where an
  edge lands within 0.4 percent of a sample boundary anyway; both edges are then delayed
  by one sample, which preserves the pulse width. The product is formed from two byte
  multiplications, `hi(x)*R` (its low byte) and `lo(x)*R` (its high byte), so `covered` is
  within one of `x*R/256`. Because `x` is always below the increment, `x*R/256` stays below 256.

The model places at most one edge in a sample, which holds while the increment stays
below both `duty * 256` and `65536 - duty * 256`; the highest notated pitch (B6) at a duty
below 12.5% exceeds the first limit, and a duty above 87.5% exceeds the second at the
highest pitches. Outside those limits the value stays bounded (`f` is always 0..255) but
is only approximate. At 7812.5 Hz the doubled increments are used the same way.

The value stays within `254/R + 2` of the exact area average (on the 254-step scale)
wherever one edge falls in a sample, because flooring `65536/increment` loses up to `1/R`
of the fraction: at most 3 steps at the lowest pitches, 6 at C4, 10 at C5, 19 at C6 and 38
at B6, where a period is only 7 samples long and `R` is 7 (the measured worst case over
C4..B6 is 29). Measured
on the emulated interrupt output for every note C4..B6 at duties of 12.5%, 25%, 37.5% and
50%, the 15 to 120 Hz amplitude modulation around the fundamental that this beating
produces (the metric `tools/avm_note_tuning.py` uses) falls from a mean of 1.22% and a
maximum of 13.58% for point-sampled pulses to a mean of 0.11% and a maximum of 0.70% at
voice volume 24 (see [benchmark notes](../bench/README.md) for volumes 8 and 15). The
worst note is G6 at 25% to 50% duty, where `R` is 10; a 16-bit reciprocal measured
0.1% to 0.2% there.

For triangle, let `h = phase >> 8`. If bit 7 is set, complement all eight
bits, then compute `sample = 2*h - 127`. Equivalently,
`sample = 2*min(phase_high, 255-phase_high) - 127`. The 256 bins run from
-127 to +127 and back symmetrically, duplicating the two endpoints. AVR
`SBRC/COM/LSL/SUBI` generates this in four cycles for either half of the phase.
Sawtooth computes `sample = phase_high - 128`: phase bytes 0, 64, 128, 192,
and 255 yield -128, -64, 0, 64, and 127. Its downward wrap is instantaneous.
The ISR reads each voice's control byte once: bit 7 skips a stopped voice, bit 5 selects
triangle or saw, and bit 6 then selects saw. Including phase advancement, selection and
accumulation, an active triangle voice costs **35 cycles** and a saw voice
**31**, independent of phase, amplitude, and duty. A pulse voice costs
**28** when the sample is wholly high, **31** when it is wholly low (**43** when the
high bytes of the time past the threshold and of the increment tie), **54** with a rising
edge (**45** when clamped to the threshold) and **68** with a falling edge. Each stopped
voice takes **5 cycles**. The triangle, saw and edge paths are out of line, after the
interrupt's `RETI`, and use only the registers
the interrupt already saves. A single shared edge routine for the three voices would save only about 18
bytes: the voice-dependent loads cannot be shared (the voice data are separate arrays), the
four free registers cannot hold the two products and their operands without one more
saved register, so the shared part is a handful of instructions behind an `RCALL`/`RET`
that costs 12 more cycles per edge. At the 0.09 to 0.13 edge samples per interrupt
of the shipped songs, that is about 1.1 cycles per interrupt on average, and it was not
adopted. Wave changes preserve all phase bits, including controls during a sustained
note, with no new per-sample lookup.

The pulse fast paths are 16-bit compares of the phase against the threshold, so no sample
that contains an edge is classified from the high byte alone. They use no table, LPM, or
Z register. Samples round as `floor(sample * amplitude / 128 + 0.5)`. For the +127 and -127
of a sample without an edge, that is exactly `+amplitude` and `-amplitude`, which the ISR adds
or subtracts directly; edge, triangle and saw samples use FMULSU. The voices accumulate in one
byte biased by 32. At the default gain 128 the PWM duty is four times that byte, clipped to
0..255; other gains remove the bias before scaling around the PWM center 128.

Foreground publishes each tonal voice's reciprocal `R` with its increment, while staging a
packet. The staged byte from the previous pass is kept whenever it is still the floor for
the new increment, which is the case exactly when `0 <= 65536 - increment*R < increment`
(one 16x8 multiplication, about 20 cycles); otherwise it divides, with an 8-iteration
restoring division of `2^16` (about 110 cycles). A pitch change therefore divides only
when it has moved by about `1/R` of itself (1.7% at C4, 3.3% at C5, 6.7% at C6), so
vibrato rarely does. Increments of 256 or less, including the zero of a voice with no pitch
or no playing owner, stage zero; a voice stopped by a volume keeps its increment and
reciprocal. The
reciprocal is staged in three bytes beside the update controls and the interrupt copies
them with the controls, so a voice never sees an increment without its own `R`. Committing
one tonal voice's packet takes 420 cycles with an unchanged or vibrato-sized pitch step,
526 with a new pitch and 384 for silence. Servicing a four-voice note with three new pitches
takes 1685 cycles and a volume-only update 1268.

Noise uses a 16-bit LFSR recurrence. On each **active** synthesis
sample it shifts the full word left, then XORs bit zero once for each of bits
7 and 6 of the **shifted high byte** (shifted word bits 15 and 14):

```c
uint16_t noise_next(uint16_t state) {
    uint16_t shifted = (uint16_t)(state << 1);
    return shifted ^ (((shifted >> 15) ^ (shifted >> 14)) & 1u);
}
```

Bit 15 of the new state selects negative amplitude; otherwise amplitude is
positive. The nonzero main cycle has 32,767 states, starting at `0x0002`.
Initialization sets `0x0001`, which enters that cycle after one update.
At both 7,812.5 and 15,625 Hz there is one transition per active sample, so
8 kHz mode evolves half as fast in wall time. Increment magnitude has no effect.

A stopped voice (control `0xFF`) skips advancement and mixing in **5 cycles**.
An attenuated amplitude of zero stops the noise voice, so the LFSR holds its
state until the voice is audible again. This stopped freeze is an intentional
AVM optimization. The active block costs **20 cycles**, independent of state,
amplitude and pitch. It forms the feedback bit by adding `0x40` to the shifted
high byte, which leaves bit 15 xor bit 14 in bit 7. It uses the existing ISR
registers and preserves the biased byte accumulator.

Explicit AVMS seeds remain one byte in `1..63`. For seed `s`, the state is
`s | ((uint16_t)swap8(s) << 8)`, where `swap8(s)` exchanges the two nibbles.
AVR implements this with `STS`, `SWAP`, `STS`; there is no lookup table.
All 63 states are distinct and nonzero and enter the same periodic cycle.
They select deterministic starting sequences, not polynomials or frequencies.
Examples: 1 maps to `1001`, 8 to `8008`, 16 to `0110`, 37 to `5225`, and
63 to `F33F`. Seed 37's first post-update states are
`A44B 4897 912F 225E 44BD 897B 12F6 25EC`, with negative selection bits
`1 0 1 0 0 1 0 0`.

PLAY, STOP, pause/resume, looping, volume/pitch updates, sample-rate changes
and SFX ownership changes preserve the state unless an explicit retrigger is
accepted. Stopping, pausing and a zero attenuated amplitude freeze evolution;
shared master zero does not. Full interpreter/
audio initialization resets to `0001`. A pending retrigger replaces both bytes
before the next synthesis sample, even while stopped. Hidden music retriggers
are discarded while SFX owns noise; SFX release never replays discarded seeds.
A later audible music retrigger works normally. Tonal-only SFX release does
not cancel a simultaneous audible music retrigger.

The desktop renderer precomputes the 32,767-state cycle starting at `0002` and
a state-to-index dictionary, only on the host. Its cursor denotes the next
post-update state, so the transient startup/seed states need no extra flag.
Initialization indexes `noise_next(0001)`; retriggers index
`noise_next(seed_state(s))`. Vectorized rendering and skipped excerpts
advance that cursor by the number of **active** samples in each event span;
stopped spans, including muted ones, leave it unchanged. This preserves loops,
retriggers and muted intervals without a Python sample loop to skip noise
prefixes. No cycle table
is exported in firmware or assets.

AVM retains its existing Timer1 synthesis, Timer4 PWM, tonal oscillators,
mix, gain and clipping. Its seed mapping is table-free.
See [benchmark notes](../bench/README.md) for measured resources and timing.

## Binary stream format

The source language compiles to a header followed by variable-length timed
records. All hexadecimal values below denote individual bytes. There is no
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

## Timers, atomic publication, and memory

Timer1 uses CTC, prescaler 8, TOP 255/127. Timer0 remains an independent 1 kHz
clock, prescaler 64, TOP 249, and publishes a saturating pending tick every
4 ms. AVMS output leaves Timer3 stopped with its speaker pin released; only
[tone mode](#tone-mode) drives it. Timer4 uses the
64 MHz PLL clock, TOP 255, and the existing complementary differential outputs.
Startup clears inherited power gates/interrupts. Sample generation never uses
SPI or floating point.

Every Timer1 interrupt writes the held PWM sample first, at 18 CPU cycles from
the compare deadline plus acceptance delay. It then accepts pending controls
and synthesizes the successor. Neither rate nor duty alters that store timing.
It writes only the low byte of the duty: `TC4H` stays zero because only startup
and enabling output write it.
Timer1 COMPA wins simultaneous pending arbitration over Timer0; an already
running Timer0 ISR is not preempted. The unchanged startup/rate-switch sequence
seeds Timer1 from Timer0, placing deadlines 64..120 cycles apart modulo 128.

`SYS_IDLE` lets the interpreter go back to sleep after each sample interrupt
and resume the guest when Timer0 advances the millisecond clock. It processes
pending sequencer ticks before resuming guest execution. [Idle service](arch.md#4924-idle)

The live latch is 15 bytes: four `(increment, control)` triples and
three duty bytes. The interrupt also copies the three
staged reciprocal bytes when it applies a packet. Each control byte is:

| Control bits | Meaning |
| --- | --- |
| 7 | Voice stopped. Foreground writes the whole byte as `0xFF` |
| 5..6 | Tonal waveform: `00` pulse, `01` triangle, `11` saw; zero for noise |
| 0..4 | Attenuated amplitude 0..31; a published running noise voice has 1..31 |

Desired music/SFX voices remain four-byte records: increment low/high,
volume/waveform, duty. Bits 5..6 of desired volume retain the waveform, which
foreground copies into a running tonal voice's control; only the lower
five bits contribute to prepared amplitude. Foreground chooses each current
music/SFX owner and waits for acknowledgement before reusing the staging
buffer (15 bytes and the three reciprocal bytes); one descriptor-byte store publishes the whole packet.
Enabling output publishes the desired state too, so idle voices are stopped
before the first play.
Bit 7 means ready, bits 0..5 contain optional seed 1..63 (zero means no reseed),
bit 6 is unused. Timer1 copies all controls then reseeds before the next sample.
Transient commands are not retained with desired state. Foreground never
writes live noise while Timer1 can run. IRQ-disabled/stopped output applies
packets directly; rate switching explicitly carries no reseed command.
Public SYS audio operations and normal audio service enter with interrupts
enabled. Their foreground atomic sections use `CLI`/`SEI` for tick draining,
output enable/disable and rate changes. Native `SREG` is not
saved just to retain its I bit. The low-level packet commit helpers still
support direct application with interrupts disabled, without enabling them;
this does not extend the public SYS entry contract.
SFX release restores the current music waveform, including changes made while
music was hidden. Pause/resume and rate changes retain waveform state and
phase; stop silences the owner. Direct tones initialize pulse and duty 128.

The following is the complete interpreter-private timer/audio RAM layout from
`interp/interp.asm`. Addresses are hexadecimal AVR data-space addresses;
all multi-byte integers and 24-bit image-relative program pointers are
little-endian and byte-aligned. Persistent state occupies 101 bytes. Startup
clears it, and the audio initialization in the startup path then sets the nonzero
defaults noted below.

| Address(es) | Assembler symbol | Bytes | Encoding / purpose |
| --- | --- | ---: | --- |
| `0A15` | `data_audio_ticks_pending` / `data_audio_begin` | 1 | Pending elapsed 4 ms ticks, saturating at 255; Timer0 increments and foreground atomically drains it. |
| `0A16` | `data_boot_hold` | 1 | Timer0's bootloader-chord hold count, sampled every 32 ms; release clears it, count 48 triggers reset. |
| `0A17` | `data_audio_volume` | 1 | Shared post-mix gain 0..255, 32=unity; default 128. |
| `0A18..0A23` | `data_audio_controls` | 12 | Four live three-byte `(uint16 increment, uint8 control)` records in physical channel order. A control holds amplitude and tonal waveform, or 255 for stopped. All zero at startup. |
| `0A24..0A26` | `data_audio_duty` | 3 | Live pulse thresholds for channels 0..2, each 0..255; default 128. |
| `0A27` | `data_audio_duty_spare` / `data_tones_mode` | 1 | Nonzero while [tone mode](#tone-mode) owns the speaker. |
| `0A28..0A2D` | `data_audio_phases` | 6 | Three tonal uint16 phases for channels 0..2; advance modulo 65536, initially zero. |
| `0A2E..0A2F` | `data_audio_noise` | 2 | Little-endian 16-bit LFSR state; startup `0001`. |
| `0A30` | `data_audio_noise_spare` / `data_tones_volume_mode` | 1 | Tone volume mode: 0 per note (default), 1 always normal, 2 always high. |
| `0A31..0A40` | `data_audio_music_notes` | 16 | Four desired four-byte voice records, physical channel order; format below. |
| `0A41..0A48` | `data_audio_sfx_notes` | 8 | Two desired four-byte voice records: tonal slot then noise slot; direct tonal commands can route the tonal slot to channels 0..2. |
| `0A49..0A52` | `data_audio_music` | 10 | Music stream record; all fields below. |
| `0A53..0A59` | `data_audio_sfx` | 7 | SFX stream record; all fields below. |
| `0A5A..0A68` | `data_audio_update_controls` | 15 | Unpublished staging records: four live-format triples followed by three pulse thresholds. |
| `0A69` | `data_audio_update_spare` | 1 | Reserved, unused; retains all subsequent addresses. |
| `0A6A` | `data_audio_update` | 1 | Publication descriptor: bit 7 ready, bits 0..5 optional noise seed 1..63 (zero means no reseed), bit 6 unused; zero acknowledges consumption. |
| `0A6B` | `data_audio_sample` | 1 | Held biased PWM sample 0..255; 128 is silence. Primed to 128 when enabling output, then replaced by Timer1 synthesis. |
| `0A6C` | `data_audio_rate` | 1 | Synthesis rate selector: 0=7812.5 Hz, 1=15625 Hz (default). |
| `0A6D` | `data_audio_music_loop` | 1 | Zero stops music at End; any nonzero value rewinds. Default zero. |
| `0A6E..0A70` | `data_audio_recip` | 3 | Each tonal voice's live reciprocal `floor(65536 / increment)` (zero below 257), published with its increment. |
| `0A71` | `data_audio_music_volume` | 1 | Independent music attenuation: 0=mute, 255=full volume (default). |
| `0A72` | `data_audio_sfx_volume` | 1 | Independent SFX/direct-tone attenuation, same range and default. |
| `0A73` | `data_audio_fade_volume` | 1 | Saved music attenuation; nonzero arms the fade. Zero means no queued fade. Cleared at startup, handoff or cancellation. |
| `0A74..0A76` | `data_audio_fade_song` | 3 | Queued image-relative music asset pointer, little-endian uint24; meaningful only while the fade is armed. Retained after handoff/cancellation. |
| `0A77..0A79` | `data_audio_update_recip` | 3 | Staged reciprocals, copied with the update controls; the byte also serves as the cache that the staging validity test reads. |
| `0A7A` | `data_audio_end` / `data_end_private` | 0 | Exclusive persistent-state end and beginning of aliased call-lifetime workspace. |

Desired voice records have a canonical 15625 Hz uint16 increment at offsets
0..1 (zero means note-off), a volume/wave byte at offset 2 and pulse duty at
offset 3. The volume/wave byte uses bits 0..4 for volume 0..31 and bits 5..6
for pulse `00`, triangle `20`, or saw `60`; bit 7 is clear after parsing the
stream's optional extension. Noise does not use waveform or duty. PLAY
initializes its bank to pitch off, volume 24, pulse and duty 128; these desired
values remain separate from rate-scaled live increments and attenuated live
amplitudes. Hidden music continues updating its desired bank while SFX owns a
voice. Phase and LFSR belong to synthesis, not to either stream.

Both stream records use these fields; only music has `AUDIO_START`:

| Offset / symbol | Music address(es) | SFX address(es) | Bytes | Encoding / purpose |
| --- | --- | --- | ---: | --- |
| 0 / `AUDIO_CURSOR` | `0A49..0A4B` | `0A53..0A55` | 3 | Image-relative cursor to the next event payload; advances only by consumed bytes. |
| 3 / `AUDIO_WAIT` | `0A4C..0A4D` | `0A56..0A57` | 2 | Remaining 4 ms ticks: sequenced event waits use 1..256; direct tones use 1..65535, or zero to latch. Paused music freezes its wait. |
| 5 / `AUDIO_STATUS` | `0A4E` | `0A58` | 1 | Music: 0 stopped, 1 playing, 2 paused. SFX: 0 stopped, 1 sequencing, 2 direct tone with no event advancement (zero wait latches; nonzero wait counts down to release). |
| 6 / `AUDIO_MASK` | `0A4F` | `0A59` | 1 | Physical ownership bits 0..3. Sequenced SFX uses bits 1 and/or 3; direct tones select one channel. Muting retains ownership. |
| 7 / `AUDIO_START` | `0A50..0A52` | — | 3 | Original image-relative music asset pointer, including its ownership header; retained across pause/stop and used to rewind past the header. |

The audio service's complete transient workspace aliases the formatter/text
workspace. It is valid only during nonnested foreground audio work; no timer
ISR accesses these scratch bytes:

| Address(es) | Assembler symbol | Bytes | Encoding / purpose |
| --- | --- | ---: | --- |
| `0A7A` | `data_audio_dirty` | 1 | Nonzero if sequencing or a fade changed desired controls/gains and needs a commit; cleared on service entry. |
| `0A7B` | `data_audio_reseed` | 1 | Transient pending audible noise seed 1..63, or zero for no retrigger; cleared on service/command entry and when preparing publication. |
| `0A7C..0A8D` | `data_audio_event` | 18 | Maximum music event read-ahead (`AUDIO_EVENT_BYTES`): mask, eight pitch bytes, eight extended-control bytes and next delta. SFX reads at most ten bytes. Only consumed bytes advance the cursor. |

Foreground owns desired banks, stream records, gains, rate/loop settings,
fade volume/song and staging bytes. It waits for acknowledgement before reusing staging and
publishes the descriptor in one byte store. `audio_apply_update` copies the 15
staged latch bytes and the three reciprocals before acknowledging, and maps any nonzero
masked seed to both LFSR bytes. A zero seed preserves the state. Timer1
normally applies packets after the fixed PWM store; foreground applies them directly only with synthesis unavailable or
interrupts disabled. Timer1 updates phases, LFSR and the held sample. Initialization, output restart and explicit control operations also
write the state described above under their documented synchronization rules.

Replacing `fade_song` is a foreground SYS transaction, not a guest-side
multi-instruction pointer store. Audio service runs before the queue handler;
it cannot consume the queue again until that handler finishes and dispatch
resumes. Timer ISRs do not read or modify `fade_song` or `fade_volume`. They
may therefore interrupt its three byte stores without consuming a torn
24-bit pointer, and no additional interrupt mask is needed. The runtime wrapper
always uses this SYS path for an active fade, even if the old song has ended.

The runtime getters in `runtime/lib/audio_state.c` depend on this layout.
`avm_audio_get_music()` reads status and returns that start pointer when playing
or paused, or null when stopped, even if the retained start bytes are nonzero.
The volume getters read `0A17`, `0A71` and `0A72` as unsigned bytes. These are
volatile reads of existing state, with no SYS service or duplicated storage.
Rate and looping getters read `0A6C` and `0A6D`;
the fade getters read its saved gain at `0A73` and guarded 24-bit pointer at
`0A74..0A76`. The reciprocals are internal prepared values with no getter.
Only foreground sequencing/control changes the stream status and start pointer;
timer ISRs do not write them. A layout change must update these runtime getters
and their tests together with the interpreter. The runtime and interpreter in
a packaged SDK must agree on these addresses.

Audio occupies 0A15..0A79, private end 0A7A. Existing 72-byte formatter/text
scratch ends at 0AC2, leaving 62 bytes for native stack. Audio aliases 20 scratch
bytes: dirty, transient reseed and 18-byte event buffer; persistent state and
the pending packet never alias scratch. Guest memory addresses are unchanged.
Assembler assertions retain the single-SRAM-page and minimum-stack constraints.
Timer1 uses 8 stack bytes including interrupt PC, 10 while calling the fixed
copier. It preserves r0/r1/r20/r21/r26 and SREG; r27 and Z are untouched even on the
pending path. The foreground
preserves borrowed VM state and guest flags. All-stopped output takes 76 cycles at the
default gain 128, 77 at unity gain and 79 at other gains. At the default gain,
with no voice stopped and no pulse edge, the interrupt takes 163..209 cycles
ordinary and at most 297 with a pending packet, at either sample rate. The worst
case, every pulse voice on a falling edge with a pending packet, is 373 cycles at the
default gain and 393 at gain 255, below the shortest 1024-cycle sample interval. Over
the seven game songs the interrupt averages 138 to 161 cycles at 15625 Hz.
PWM writes complete at 18 cycles at both rates. FX, FX-C and Mini
firmware is 28,516 bytes, leaving 1,180 bytes below the 29,696-byte boundary.
The audio command dispatcher uses a 21-entry jump table. Command 15 and
values above 20 share a return path. All commands first drain pending time
atomically. With no ticks to process the service returns in 13 cycles,
including when a fade or a tone sequence is active.
Independent attenuation adds 44 flash bytes and two SRAM bytes. Preparing a
four-active-voice packet adds at most 44 cycles (2.75 us at 16 MHz), with no
additional sample-interrupt work. At 250 packets/s this adds 0.069 percentage
points of CPU utilization.
See [benchmark notes](../bench/README.md) for gain timings.

The compact FX reader performs one interruptible burst per due event with
24-bit cursors and actual-consumption advancement, preserving speculative
instruction-fetch transactions. The seek hook costs four cycles without a tick.
Long native calls/straight-line bytecode can delay service: the old controls
remain audible, then catch-up commits only the resulting state. Intermediate
transitions/reseeds cannot be recovered. Pending time saturates at 255 ticks
(1020 ms). Audio needs frequent safe points for rapid effects.

## Tone mode

Tone mode plays note sequences as plain square waves, for ArduboyTones and
ArduboyPlaytune style music. Timer3 and Timer4 toggle the speaker pins in
hardware, so there is no synthesis interrupt: Timer1 stays off, and the
interpreter only reprograms the timers from the same 4 ms service that advances
AVMS streams.

`<avm/tones.h>` (also included by `<avm.h>`) provides:

| Function | SYS 0x38 command | Effect |
| --- | ---: | --- |
| `avm_tones_play(voice, sequence)` | 20 | Play a sequence anywhere in the 24-bit program address space, replacing what the voice played. |
| `avm_tones_play_ram(voice, sequence)` | 17 | The same from RAM. The array is read while it plays. |
| `avm_tones_stop(mask)` | 18 | Stop the voices in the mask; `AVM_TONES_ALL` stops all three. |
| `avm_tones_volume_mode(mode)` | 19 | Follow each note's loudness (default), or force normal or high volume. |
| `avm_tones_playing()` | none | Mask of the voices that are playing or holding a note. |

Existing images can still use command 17 for flash addresses below `0x800000`
or for SRAM with bit 23 set. Games built with the new `avm_tones_play` wrapper
need firmware that supports command 20.

```c
#include <avm/tones.h>

static const uint16_t AVM_PROGMEM jingle[] = {
    AVM_TONES_HZ(523), 120,
    AVM_TONES_HZ(659), 120,
    AVM_TONES_REST, 40,
    AVM_TONES_HZ(784) | AVM_TONES_LOUD, 300,
    AVM_TONES_END,
};

avm_tones_play(AVM_TONES_MELODY, jingle);
```

### Voices and output

| Voice | Constant | Output |
| ---: | --- | --- |
| 0 | `AVM_TONES_MELODY` | Timer4 on PC7 |
| 1 | `AVM_TONES_HARMONY` | Timer3 on PC6 |
| 2 | `AVM_TONES_EFFECT` | Replaces the melody on Timer4 while it plays |

The melody keeps advancing underneath an effect. A high-volume note drives PC6
and PC7 in antiphase, which only happens while the harmony voice is silent.

### Sequences

A sequence is pairs of little-endian `uint16` values, `{period, duration}`,
ending with `AVM_TONES_END` (`0x8000`) or `AVM_TONES_REPEAT` (`0x8001`).

- The period is in microseconds, 1..32767; `AVM_TONES_HZ()` converts a
  frequency. 0 is a rest, and bit 15 (`AVM_TONES_LOUD`) requests high volume.
  The high-volume 1-microsecond encoding (`0x8001`) is reserved for repetition.
- The duration is in milliseconds. 0 holds the note until the voice is stopped
  or given another sequence.
- Notes change on 4 ms ticks, so a change can be up to 4 ms late. The excess is
  taken from the next note, so tempo does not drift. A note shorter than the
  service interval may not be heard.
- `AVM_TONES_REPEAT` rewinds the sequence. A sequence that starts with it is
  empty and stops the voice.

Voices started by separate calls can be one tick apart. As with AVMS streams,
long native calls can delay service. Timer3 follows the period to the
microsecond; Timer4 rounds it to about one part in 512.

### Ownership and volume

Tone and AVMS playback exclude each other. The first tone played stops music and
SFX and cancels a queued fade. Playing music, SFX or a direct tone stops all
tone voices, and so does `avm_audio_disable()`. `avm_audio_enable()` does
nothing in tone mode. `avm_audio_volume(0)` mutes tones without stopping them;
any other value leaves them at full level. The music and SFX attenuations and
the synthesis rate are kept for AVMS and do not affect tones.

### ArduboyTones and ArduboyPlaytune

`<ArduboyTones.h>` provides the `ArduboyTones` class on the effect voice.
Sequences differ from ArduboyTones: each frequency is a period. The `NOTE_`
names from `ArduboyTonesPitches.h` are periods of a distinct type, so arrays
written with them carry over; wrap numeric frequencies in array data in
`AVM_TONES_HZ()`. The `tone()` arguments accept either hertz or `NOTE_` names,
but a `NOTE_` value first stored in a plain integer is read as hertz.

`<ArduboyPlaytune.h>` provides `ArduboyPlaytune` with `playScore(melody,
harmony)` on the melody and harmony voices, and `tone()` on the effect voice.
A score is two tone sequences instead of Playtune byte code. Convert existing
scores with:

```sh
python3 tools/avm_playtune.py score.cpp -o score.h
```

The header defines `NAME_melody` (Playtune channel 1) and `NAME_harmony`
(channel 0) for each score array `NAME`. Other channels are dropped with a
warning. `toneMutesScore(true)` is not supported: `tone()` replaces only the
melody, and the compiler warns.

In both classes, a sound started while the output callback returns false is not
played, except that with the master volume at 0, as after `audio.off()` in
Arduboy2, it advances silently.

### Interpreter state

Tone mode reuses AVMS RAM, which is why the two exclude each other. Each voice
is an 11-byte record `{cursor:u24, start:u24, wait_ms:u16, status:u8,
period:u16}`. Status bit 0 indicates a playing voice, bit 1 indicates a held
note and bit 7 selects SRAM for the active voice. A stopped voice has status
zero. Voices 0 and 1 are at `0A31` and `0A3C`, over the desired voice banks,
and voice 2 is at `0A5A`, over the staging records.
`runtime/lib/tones_state.c` reads the mode byte and the status bytes at `0A39`,
`0A44` and `0A62` directly; change it together with the interpreter.

A timer that goes silent is stopped with its counter cleared, so that the next
note starts at once instead of counting past a smaller TOP and wrapping.
Leaving tone mode restores Timer4's TOP of 255.

## Demo, validation and limits

`projects/audio_demo/music.avms` retains Sunlit Garden's 39.936-second form,
with pulse melody/vibrato on 0, pulse harmony on 1, triangle bass on 2 and noise on 3.
`effect.avms` demonstrates simultaneous pitch/volume/duty slides, cut and
retrigger. `effects.avms` additionally demonstrates arpeggio and glissando.
A triggers SFX; B pauses; Up changes rate. Left/right switch between Sunlit
Garden and four MIDI imports with wraparound, preserving pause and rate.
Build `audio_demo_assets` then
`avm_audio_demo`; the checked-in package is `projects/audio_demo/audio_demo.arduboy`.

See [benchmark notes](../bench/README.md) for measured resource results.
`avm_audio_tests_run` uses Ardens' AVR instruction emulator for samples,
sequencing, ownership, publication races, SPI and native-stack checks, plus
Python compiler tests and Mini/FX-C assembly. `avm_tests_run` adds all interpreter
and guest C/C++ fixtures. The exported C asset traverses all 22,000 attacks beyond
64 KB; the C++ export receives a start/advancement smoke check.

The comprehensive audio target runs independent `core-isa`, `core-audio`, `demo`,
`playlist-assets`, `formatter`, `export-c`, and `export-cpp` processes in parallel
when build parallelism permits. Each uses its own emulator. Individual groups
can also be run with `avm_audio_tests --suite <name> <interpreter.hex>
<interpreter.lst> <guest.bin>`; these are partitions of the same suite, not
coverage tiers. A single-job build runs every group serially.

The demo checks a 100 ms default-rate smoke and a 400 ms effect/pause/resume/rate
integration. Playlist validation directly executes the real audio APIs against
all five compiled music assets, checking eight starts and paused/rate state;
it no longer validates demo-specific button navigation or playlist rendering.
Phase alignment retains all 1,152 startup/rate-switch configurations and exact
gap/counter/prescaler checks, without prolonged live timer continuations.

The [three-waveform example](../examples/tonal_waveforms.avms) plays pulse,
triangle, and saw concurrently and compiles with the normal AVMS command.

Fast arpeggios/LFOs, sawtooth, and narrow pulses can alias at either synthesis rate;
useful smooth modulation needs several automation samples per period. Keep
tonal increments below 16384 for the 8 kHz Nyquist limit, or 32768 at 16 kHz;
harmonics above 3906.25 Hz at 7812.5 Hz or 7812.5 Hz at 15625 Hz fold back.
These oscillators are not band-limited: saw has every harmonic, pulse also has
strong high harmonics, and triangle's odd harmonics decay faster. Higher
sampling reduces aliasing but does not remove it. Quantization limits small/slow modulation.
Abrupt duty/cut/ownership changes can click. Four loud voices can clip.

These checks are simulator verification. Physical Arduboy listening, speaker
polarity, PLL/carrier timing, analog DC/click behavior, power draw and FX-C/Mini
pad routing still need hardware validation. Mini needs an added speaker.
