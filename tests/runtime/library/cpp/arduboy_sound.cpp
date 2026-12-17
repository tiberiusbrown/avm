// The ArduboyTones and ArduboyPlaytune interfaces over tone mode.
#include <Arduboy2.h>
#include <ArduboyPlaytune.h>
#include <ArduboyTones.h>

#pragma clang diagnostic ignored "-Wuser-defined-warnings"

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

namespace {
Arduboy2 arduboy;
bool switched_on = true;
bool sound_switch() { return switched_on; }

ArduboyTones sound(sound_switch);
ArduboyPlaytune tunes(sound_switch);

const uint16_t PROGMEM notes[] = {
    NOTE_C4, 40, NOTE_A4 + TONE_HIGH_VOLUME, 40, NOTE_REST, 20, TONES_END
};
uint16_t ram_notes[] = {NOTE_A5H, 30, AVM_TONES_HZ(1000), 30, TONES_REPEAT};
const uint16_t PROGMEM score_melody[] = {1000, 0, TONES_END};
const uint16_t PROGMEM score_harmony[] = {2000, 0, TONES_END};

static_assert(NOTE_C4 == 3822 && NOTE_A4 == 2273 && NOTE_A4H == (2273 | 0x8000));
static_assert(NOTE_REST + TONE_HIGH_VOLUME == 0 && NOTE_C0 == 32767);
static_assert(ArduboyToneFrequency(440).period == 2272);
static_assert(ArduboyToneFrequency(NOTE_A4).period == 2273);
static_assert(ArduboyToneFrequency(440 + TONE_HIGH_VOLUME).period == (2272 | 0x8000));
static_assert(ArduboyToneFrequency(0).period == 0 && ArduboyToneFrequency(16).period == 32767);

void wait_ms(uint16_t ms)
{
    const uint16_t start = avm_millis();
    while(uint16_t(avm_millis() - start) < ms) {}
}

uint8_t reg(uintptr_t address)
{
    return *reinterpret_cast<const volatile uint8_t *>(address);
}
bool timer4_is(uint8_t output, uint8_t prescaler, uint16_t top)
{
    return reg(0xc0) == output && reg(0xc1) == prescaler && reg(0xd1) == uint8_t(top);
}
uint16_t ocr3a() { return uint16_t(reg(0x98) | reg(0x99) << 8); }

constexpr uint8_t normal = 0x82, differential = 0x42;

[[gnu::noinline]] int check_tones()
{
    sound.tone(1000, 60);
    CHECK(sound.playing() && timer4_is(normal, 7, 999));
    wait_ms(90);
    CHECK(!sound.playing());

    sound.tone(NOTE_A4);
    wait_ms(10);
    CHECK(timer4_is(normal, 9, 2272 >> 2));
    sound.tone(440);
    wait_ms(10);
    CHECK(timer4_is(normal, 9, 2271 >> 2));
    sound.tone(1000 + TONE_HIGH_VOLUME);
    wait_ms(10);
    CHECK(timer4_is(differential, 7, 999));
    sound.volumeMode(VOLUME_ALWAYS_NORMAL);
    wait_ms(10);
    CHECK(timer4_is(normal, 7, 999));
    sound.volumeMode(VOLUME_IN_TONE);
    sound.noTone();
    CHECK(!sound.playing());

    // Names and frequencies mix in one call.
    sound.tone(NOTE_C6, 30, 1000, 30);
    wait_ms(10);
    CHECK(timer4_is(normal, 7, 955));
    wait_ms(35);
    CHECK(timer4_is(normal, 7, 999));
    wait_ms(35);
    CHECK(!sound.playing());
    sound.tone(2000, 30, NOTE_REST, 30, 1000, 30);
    wait_ms(10);
    CHECK(timer4_is(normal, 7, 499));
    wait_ms(35);
    CHECK(sound.playing() && reg(0xc0) == 0);
    wait_ms(30);
    CHECK(timer4_is(normal, 7, 999));
    wait_ms(30);
    CHECK(!sound.playing());

    sound.tones(notes);
    wait_ms(10);
    CHECK(timer4_is(normal, 9, 3821 >> 2));
    wait_ms(40);
    CHECK(timer4_is(differential, 9, 2272 >> 2));
    wait_ms(65);
    CHECK(!sound.playing());

    sound.tonesInRAM(ram_notes);
    wait_ms(10);
    CHECK(timer4_is(differential, 8, 1135 >> 1));
    wait_ms(65); // Into the second pass.
    CHECK(sound.playing() && timer4_is(differential, 8, 1135 >> 1));
    sound.noTone();
    CHECK(!sound.playing());
    return 0;
}

[[gnu::noinline]] int check_mute()
{
    // A refusal by the game's own switch plays nothing.
    sound.tone(1000);
    switched_on = false;
    sound.tone(2000);
    CHECK(!sound.playing());
    sound.tones(notes);
    CHECK(!sound.playing());
    tunes.playScore(score_melody, score_harmony);
    CHECK(!tunes.playing());

    // Muting the master volume, as audio.off() does, keeps playback going.
    arduboy.audio.off();
    sound.tone(1000);
    wait_ms(10);
    CHECK(sound.playing() && reg(0xc0) == 0);
    switched_on = true;
    arduboy.audio.on();
    wait_ms(10);
    CHECK(timer4_is(normal, 7, 999));
    sound.noTone();
    return 0;
}

[[gnu::noinline]] int check_playtune()
{
    tunes.initChannel(PIN_SPEAKER_1);
    tunes.initChannel(PIN_SPEAKER_2);
    tunes.playScore(score_melody, score_harmony);
    wait_ms(10);
    CHECK(tunes.playing() && !sound.playing());
    CHECK(timer4_is(normal, 7, 999) && ocr3a() == 1999);
    tunes.tone(4000, 40);
    wait_ms(10);
    CHECK(timer4_is(normal, 7, 249) && ocr3a() == 1999);
    wait_ms(50);
    CHECK(timer4_is(normal, 7, 999) && tunes.playing());
    tunes.stopScore();
    CHECK(!tunes.playing() && reg(0x90) == 0);

    // A score without a second channel stops the previous harmony.
    tunes.playScore(score_melody, score_harmony);
    tunes.playScore(score_melody);
    CHECK(avm_tones_playing() == AVM_TONES_VOICE(AVM_TONES_MELODY));
    tunes.closeChannels();
    CHECK(!tunes.playing() && reg(0xc0) == 0);
    return 0;
}
}

extern "C" int avm_test_main()
{
    arduboy.boot();
    int result = check_tones();
    if(!result)
        result = check_mute();
    if(!result)
        result = check_playtune();
    return result;
}
