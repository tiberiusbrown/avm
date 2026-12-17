#include <Arduboy2.h>
#include <limits.h>

namespace {
Arduboy2 arduboy;
const uint8_t PROGMEM bitmap[] = {0x05, 0x02};
const uint8_t PROGMEM xy_bitmap[] = {0x80, 0x40};
const uint8_t PROGMEM sprite[] = {2, 3, 0x00, 0x00, 0x01, 0x02};
const uint8_t PROGMEM plus_mask[] = {2, 3, 0x01, 0x07, 0x02, 0x07};
const uint8_t PROGMEM mask[] = {0x00, 0x00, 0x07, 0x07};
}

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

static int check_graphics()
{
    static_assert(Arduboy2::width() == 128 && Arduboy2::height() == 64);
    static_assert(sizeof(Arduboy2::sBuffer) == 1024);
    static_assert(sizeof(const uint8_t PROGMEM *) == 3);
    static_assert(A_BUTTON == AVM_BUTTON_A && B_BUTTON == AVM_BUTTON_B);
    static_assert(UP_BUTTON == AVM_BUTTON_U && DOWN_BUTTON == AVM_BUTTON_D);
    static_assert(LEFT_BUTTON == AVM_BUTTON_L && RIGHT_BUTTON == AVM_BUTTON_R);
    arduboy.begin();
    CHECK(arduboy.getBuffer() == __avm_framebuffer);
    Arduboy2::sBuffer[128] = 2;
    CHECK(arduboy.getPixel(0, 9));
    arduboy.drawPixel(0, 9, INVERT);
    CHECK(arduboy.getBuffer()[128] == 0);
    arduboy.drawPixel(-1, 9);
    arduboy.drawPixel(0, 64);
    CHECK(!arduboy.getPixel(128, 0) && !arduboy.getPixel(0, 64));

    arduboy.fillRect(-2, 7, 4, 3);
    CHECK(arduboy.getPixel(0, 7) && arduboy.getPixel(1, 9));
    CHECK(!arduboy.getPixel(2, 7) && !arduboy.getPixel(0, 10));
    arduboy.fillRect(0, 8, 1, 2, INVERT);
    CHECK(!arduboy.getPixel(0, 8) && !arduboy.getPixel(0, 9));
    CHECK(arduboy.getPixel(0, 7) && arduboy.getPixel(1, 8));
    arduboy.drawRect(5, 5, 1, 3, INVERT);
    CHECK(arduboy.getPixel(5, 5) && arduboy.getPixel(5, 6) && arduboy.getPixel(5, 7));
    arduboy.drawLine(-2, -2, 2, 2);
    CHECK(arduboy.getPixel(0, 0) && arduboy.getPixel(2, 2) && !arduboy.getPixel(1, 2));
    arduboy.drawCircle(16, 16, 3, INVERT);
    CHECK(arduboy.getPixel(16, 13) && arduboy.getPixel(19, 16) && !arduboy.getPixel(16, 16));
    arduboy.fillCircle(16, 16, 3);
    CHECK(arduboy.getPixel(16, 16) && !arduboy.getPixel(19, 19));
    CHECK(arduboy.collide(Point(6, 7), Rect(6, 6, 2, 2)));
    CHECK(!arduboy.collide(Rect(0, 0, 5, 5), Rect(5, 0, 4, 4)));

    arduboy.clear();
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wuser-defined-warnings"
    arduboy.drawBitmap(-1, 6, bitmap, 2, 3);
    CHECK(arduboy.getPixel(0, 7) && !arduboy.getPixel(0, 6));
    arduboy.drawSlowXYBitmap(10, 10, xy_bitmap, 2, 2);
#pragma clang diagnostic pop
    CHECK(arduboy.getPixel(10, 10) && arduboy.getPixel(11, 11));
    CHECK(!arduboy.getPixel(11, 10));

    arduboy.fillRect(24, 7, 2, 4);
    Sprites::drawOverwrite(24, 7, sprite, 1);
    CHECK(arduboy.getPixel(24, 7) && !arduboy.getPixel(24, 8));
    CHECK(arduboy.getPixel(25, 8) && arduboy.getPixel(25, 10));
    SpritesB::drawErase(24, 7, sprite, 1);
    CHECK(!arduboy.getPixel(24, 7) && !arduboy.getPixel(25, 8));
    SpritesB::drawSelfMasked(24, 7, sprite, 1);
    CHECK(arduboy.getPixel(24, 7) && arduboy.getPixel(25, 8));
    arduboy.fillRect(24, 7, 2, 4);
    Sprites::drawPlusMask(24, 7, plus_mask, 0);
    CHECK(!arduboy.getPixel(25, 7) && arduboy.getPixel(25, 8));
    arduboy.fillRect(24, 7, 2, 4);
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wuser-defined-warnings"
    Sprites::drawExternalMask(24, 7, sprite, mask, 1, 1);
#pragma clang diagnostic pop
    CHECK(arduboy.getPixel(24, 7) && !arduboy.getPixel(25, 7));
    CHECK(arduboy.getPixel(25, 8) && arduboy.getPixel(25, 10));

    return 0;
}

static int check_text_and_display()
{
    arduboy.clear();
    arduboy.fillRect(0, 0, 6, 8);
    CHECK(arduboy.print(F("L")) == 1 && arduboy.getCursorX() == 6);
    CHECK(arduboy.getPixel(0, 0) && !arduboy.getPixel(5, 7));
    arduboy.drawChar(8, 1, 'L', WHITE, BLACK, 2);
    CHECK(arduboy.getPixel(9, 1) && arduboy.getPixel(8, 14));
    CHECK(!arduboy.getPixel(10, 1) && !arduboy.getPixel(8, 15));
    arduboy.drawChar(8, 1, 'L', INVERT, INVERT, 2);
    CHECK(!arduboy.getPixel(9, 1) && !arduboy.getPixel(8, 14));
    CHECK(!arduboy.getPixel(10, 1));
    arduboy.setCursor(123, 16);
    arduboy.setTextWrap(true);
    CHECK(arduboy.print('L') == 1 && arduboy.getCursorX() == 129);
    CHECK(arduboy.print('L') == 1 && arduboy.getCursorX() == 6 && arduboy.getCursorY() == 24);
    CHECK(arduboy.println(255, HEX) == 4 && arduboy.getCursorX() == 0);
    CHECK(arduboy.print(ULONG_MAX, BIN) == 32);
    CHECK(arduboy.print(LONG_MIN) == 11);
    CHECK(arduboy.print(8, OCT) == 2 && arduboy.print(8, 3) == 2);
    CHECK(arduboy.print(1.25, 2) == 4);
    arduboy.setTextWrap(false);
    arduboy.setCursor(0, 40);
    arduboy.print(-27);
    arduboy.print(' ');
    arduboy.print(0xaf, HEX);
    arduboy.print(' ');
    arduboy.print(1.25, 2);
    arduboy.setCursor(0, 48);
    arduboy.print(F("-27 AF 1.25"));
    const auto *buffer = arduboy.getBuffer();
    for(uint8_t x = 0; x < 66; ++x)
        CHECK(buffer[5 * WIDTH + x] == buffer[6 * WIDTH + x]);

    arduboy.displayOff();
    arduboy.sendLCDCommand(0xe3);
    arduboy.flipVertical(true);
    arduboy.flipHorizontal(true);
    arduboy.invert(true);
    arduboy.allPixelsOn(true);
    arduboy.displayOn();
    CHECK(arduboy.getPixel(0, 0));
    arduboy.flipVertical(false);
    arduboy.flipHorizontal(false);
    arduboy.invert(false);
    arduboy.allPixelsOn(false);
    arduboy.display(CLEAR_BUFFER);
    CHECK(!arduboy.getPixel(0, 0));

    return 0;
}

extern "C" int avm_test_main()
{
    if(check_graphics() || check_text_and_display())
        return 1;

    arduboy.setFrameRate(100);
    const uint16_t start = avm_millis();
    while(!arduboy.nextFrame()) {}
    CHECK((uint16_t)(avm_millis() - start) >= 9);
    CHECK(arduboy.frameCount == 1 && !arduboy.everyXFrames(2));
    while(!arduboy.nextFrame()) {}
    CHECK(arduboy.frameCount == 2 && arduboy.everyXFrames(2));

    avm_audio_volume(80);
    arduboy.audio.off();
    CHECK(!arduboy.audio.enabled());
    arduboy.audio.toggle();
    CHECK(arduboy.audio.enabled() && avm_audio_get_volume() == 80);
    return 0;
}
