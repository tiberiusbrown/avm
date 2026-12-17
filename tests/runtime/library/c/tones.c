// Tone mode, checked through the timer registers it programs.
#include <avm.h>

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)
#define REG(address) (*(uint8_t const volatile *)(address))

#define DDRC_ REG(0x27)
#define TIMSK1_ REG(0x6f)
#define TCCR3A_ REG(0x90)
#define TCCR3B_ REG(0x91)
#define TCNT3L_ REG(0x94)
#define TCNT3H_ REG(0x95)
#define OCR3AL_ REG(0x98)
#define OCR3AH_ REG(0x99)
#define TCCR4A_ REG(0xc0)
#define TCCR4B_ REG(0xc1)
#define OCR4C_ REG(0xd1)

enum { OFF = 0, NORMAL = 0x82, DIFFERENTIAL = 0x42 };

static void wait_ms(uint16_t ms) {
    uint16_t start = avm_millis();
    while((uint16_t)(avm_millis() - start) < ms) {}
}
// Start timing just after a millisecond edge.
static uint16_t edge(void) {
    uint16_t before = avm_millis(), now;
    while((now = avm_millis()) == before) {}
    return now;
}
static void wait_until(uint16_t start, uint16_t ms) {
    while((uint16_t)(avm_millis() - start) < ms) {}
}

static uint16_t ocr3a(void) {
    return (uint16_t)(OCR3AL_ | (uint16_t)OCR3AH_ << 8);
}
// Timer4 holds a period of N microseconds as TOP = (N-1) >> (prescaler - 7).
static int timer4_is(uint8_t output, uint8_t prescaler, uint16_t top) {
    wait_ms(8); // Running timers take a new TOP at the end of a period.
    return TCCR4A_ == output && TCCR4B_ == prescaler && OCR4C_ == (uint8_t)top;
}

static const uint16_t AVM_PROGMEM two_notes[] = {1000, 100, 500, 100, AVM_TONES_END};
static const uint16_t AVM_PROGMEM repeating[] = {1000, 40, 500, 40, AVM_TONES_REPEAT};
static const uint8_t AVM_PROGMEM song[] = {
    1, 0, 0x11, 0x49, 0x04, 0x87, 0x80, 250, 0, 1
};

static uint16_t melody[2], harmony[2], effect[2];
static void hold(uint8_t voice, uint16_t *buffer, uint16_t period) {
    buffer[0] = period;
    buffer[1] = 0;
    avm_tones_play_ram(voice, buffer);
}

__attribute__((noinline)) static int check_voices(void) {
    CHECK(avm_tones_playing() == 0);
    avm_tones_stop(AVM_TONES_ALL); // Nothing to stop outside tone mode.
    CHECK(avm_tones_playing() == 0);

    hold(AVM_TONES_MELODY, melody, 1000);
    CHECK(avm_tones_playing() == 1 && avm_audio_status() == 0);
    CHECK((DDRC_ & 0xc0) == 0xc0 && TIMSK1_ == 0);
    CHECK(timer4_is(NORMAL, 7, 999));
    CHECK(TCCR3A_ == 0 && TCCR3B_ == 0);
    hold(AVM_TONES_MELODY, melody, 1000 | AVM_TONES_LOUD);
    CHECK(timer4_is(DIFFERENTIAL, 7, 999));

    // A second output rules out the antiphase drive.
    hold(AVM_TONES_HARMONY, harmony, 2000);
    CHECK(avm_tones_playing() == 3);
    CHECK(TCCR3A_ == 0x43 && TCCR3B_ == 0x1a && ocr3a() == 1999);
    CHECK(timer4_is(NORMAL, 7, 999));

    hold(AVM_TONES_EFFECT, effect, 500);
    CHECK(avm_tones_playing() == 7);
    CHECK(timer4_is(NORMAL, 7, 499));
    avm_audio_rate(AVM_AUDIO_RATE_8KHZ); // Must not disturb the effect voice.
    avm_audio_enable();
    CHECK(avm_tones_playing() == 7 && TIMSK1_ == 0);
    CHECK(timer4_is(NORMAL, 7, 499));
    avm_audio_rate(AVM_AUDIO_RATE_16KHZ);
    avm_tones_stop(AVM_TONES_VOICE(AVM_TONES_EFFECT));
    CHECK(avm_tones_playing() == 3);
    CHECK(timer4_is(NORMAL, 7, 999));

    // A stopped timer is left with a zero counter.
    avm_tones_stop(AVM_TONES_VOICE(AVM_TONES_HARMONY));
    CHECK(TCCR3A_ == 0 && TCCR3B_ == 0 && TCNT3L_ == 0 && TCNT3H_ == 0);
    CHECK(timer4_is(DIFFERENTIAL, 7, 999));

    avm_tones_volume_mode(AVM_TONES_VOLUME_NORMAL);
    CHECK(timer4_is(NORMAL, 7, 999));
    hold(AVM_TONES_MELODY, melody, 1000);
    avm_tones_volume_mode(AVM_TONES_VOLUME_HIGH);
    CHECK(timer4_is(DIFFERENTIAL, 7, 999));
    avm_tones_volume_mode(AVM_TONES_VOLUME_PER_NOTE);
    CHECK(timer4_is(NORMAL, 7, 999));

    avm_audio_volume(0);
    CHECK(timer4_is(OFF, 0, 999) && avm_tones_playing() == 1);
    avm_audio_volume(128);
    CHECK(timer4_is(NORMAL, 7, 999));

    // Long periods select a slower prescaler, short ones keep every bit.
    hold(AVM_TONES_MELODY, melody, 30000);
    CHECK(timer4_is(NORMAL, 12, 29999 >> 5));
    hold(AVM_TONES_MELODY, melody, 1025);
    CHECK(timer4_is(NORMAL, 8, 1024 >> 1));
    hold(AVM_TONES_MELODY, melody, 100);
    CHECK(timer4_is(NORMAL, 7, 99));
    hold(AVM_TONES_MELODY, melody, AVM_TONES_REST);
    CHECK(timer4_is(OFF, 0, 99) && avm_tones_playing() == 1);
    avm_tones_stop(AVM_TONES_ALL);
    CHECK(avm_tones_playing() == 0);
    return 0;
}

__attribute__((noinline)) static int check_sequences(void) {
    uint16_t start = edge();
    avm_tones_play(AVM_TONES_MELODY, two_notes);
    wait_until(start, 50);
    CHECK(TCCR4A_ == NORMAL && OCR4C_ == (uint8_t)999);
    wait_until(start, 150);
    CHECK(avm_tones_playing() == 1 && OCR4C_ == (uint8_t)499);
    wait_until(start, 215);
    CHECK(avm_tones_playing() == 0 && TCCR4A_ == 0 && TCCR4B_ == 0);

    start = edge();
    avm_tones_play(AVM_TONES_HARMONY, repeating);
    wait_until(start, 20);
    CHECK(ocr3a() == 999);
    wait_until(start, 60);
    CHECK(ocr3a() == 499);
    wait_until(start, 100); // Second pass.
    CHECK(ocr3a() == 999);
    wait_until(start, 460); // Sixth pass, second note.
    CHECK(avm_tones_playing() == 2 && ocr3a() == 499);
    avm_tones_stop(AVM_TONES_ALL);

    // 25 notes of 6 ms last 150 ms: the 4 ms tick does not round each one up.
    static uint16_t brief[51];
    for(uint8_t i = 0; i < 25; ++i) {
        brief[2 * i] = 1000;
        brief[2 * i + 1] = 6;
    }
    brief[50] = AVM_TONES_END;
    start = edge();
    avm_tones_play_ram(AVM_TONES_EFFECT, brief);
    wait_until(start, 130);
    CHECK(avm_tones_playing() == 4);
    wait_until(start, 170);
    CHECK(avm_tones_playing() == 0);

    // avm_idle() also advances the sequences.
    avm_tones_play(AVM_TONES_MELODY, two_notes);
    start = avm_millis();
    while((uint16_t)(avm_millis() - start) < 230)
        avm_idle();
    CHECK(avm_tones_playing() == 0);
    return 0;
}

__attribute__((noinline)) static int check_handoff(void) {
    hold(AVM_TONES_HARMONY, harmony, 2000);
    hold(AVM_TONES_MELODY, melody, 30000);
    avm_audio_tone(AVM_NOTE_A4, 16, 0);
    CHECK(avm_tones_playing() == 0 && avm_audio_status() == 4);
    CHECK(TCCR3A_ == 0 && TCCR3B_ == 0);
    CHECK(TCCR4A_ == DIFFERENTIAL && TCCR4B_ == 1 && OCR4C_ == 255);

    hold(AVM_TONES_MELODY, melody, 1000);
    CHECK(avm_tones_playing() == 1 && avm_audio_status() == 0 && TIMSK1_ == 0);
    CHECK(timer4_is(NORMAL, 7, 999));

    avm_audio_play(song);
    CHECK(avm_tones_playing() == 0 && avm_audio_status() == 1);
    CHECK(TIMSK1_ != 0 && OCR4C_ == 255);
    hold(AVM_TONES_EFFECT, effect, 500);
    CHECK(avm_tones_playing() == 4 && avm_audio_status() == 0);
    CHECK(avm_audio_get_music() == 0);

    avm_audio_disable();
    CHECK(avm_tones_playing() == 0 && TCCR4A_ == 0 && TCCR3A_ == 0);
    return 0;
}

int avm_test_main(void) {
    int result = check_voices();
    if(!result)
        result = check_sequences();
    if(!result)
        result = check_handoff();
    return result;
}
