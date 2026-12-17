#include <string.h>

void test(char *dst) {
  const char *ram = nullptr;
  const char AVM_PROGMEM *flash = nullptr;
  (void)strlen(ram);
  (void)strlen(flash); // expected-error {{no matching function for call to '__avm_cpp_strlen'}}
  (void)memcpy(dst, ram, 1);
  (void)memcpy(dst, flash, 1); // expected-error {{no matching function for call to '__avm_cpp_memcpy'}}
  (void)strlen_P(flash);
  (void)memcpy_P(dst, flash, 1);
  static_assert(sizeof(flash) == 3, "program pointers retain all 24 bits");
  (void)strlen(nullptr);
  (void)memcpy(dst, nullptr, 1);
}

#include <Arduboy2.h>

void test_unsupported_arduboy2(Arduboy2 &arduboy, const uint8_t PROGMEM *bitmap)
{
  arduboy.setRGBled(0, 0, 0); // expected-error {{AVM guests have no RGB LED control}}
  arduboy.SPItransfer(42); // expected-error {{AVM guests have no direct SPI access}}
  (void)arduboy.cpuLoad(); // expected-error {{AVM frame pacing does not measure cpuLoad}}
  arduboy.paint8Pixels(0); // expected-error {{AVM presents the shared framebuffer}}
  arduboy.paintScreen(bitmap); // expected-error {{AVM cannot paint the display independently of the framebuffer}}
  arduboy.paintScreen(arduboy.getBuffer(), true); // expected-error {{AVM cannot paint the display independently of the framebuffer}}
  arduboy.blank(); // expected-error {{AVM cannot blank the display independently of the framebuffer}}
  arduboy.bootLogoCompressed(); // expected-error {{AVM does not decode the compressed Arduboy logo}}
  arduboy.drawCompressed(0, 0, nullptr); // expected-error {{AVM does not decode Arduboy compressed bitmaps}}
}

void draw_logo(int16_t);

void test_arduboy2_fallbacks(Arduboy2 &arduboy)
{
  (void)arduboy.nextFrameDEV(); // expected-warning {{nextFrameDEV uses nextFrame}}
  arduboy.beginDoFirst(); // expected-warning {{beginDoFirst uses AVM startup}}
  arduboy.audio.begin(); // expected-warning {{audio.begin applies the saved mute setting}}
  arduboy.audio.saveOnOff(); // expected-warning {{audio.saveOnOff stores the mute setting}}
  (void)arduboy.bootLogoShell(draw_logo); // expected-warning {{bootLogoShell animates the supplied logo}}
  arduboy.bootLogo(); // expected-warning {{bootLogo animates without LED effects}}
  arduboy.bootLogoText(); // expected-warning {{bootLogoText animates without LED effects}}
  arduboy.bootLogoExtra(); // expected-warning {{bootLogoExtra displays the saved unit name}}
  arduboy.drawTriangle(0, 0, 8, 0, 0, 8); // expected-warning {{drawTriangle renders with drawLine}}
  arduboy.drawRoundRect(0, 0, 8, 8, 2, INVERT); // expected-warning {{drawRoundRect rasterizes its corners in AVM guest code}}
  arduboy.fillRoundRect(0, 0, 8, 8, 2); // expected-warning {{fillRoundRect rasterizes its corners in AVM guest code}}
  arduboy.fillTriangle(0, 0, 8, 0, 0, 8); // expected-warning {{fillTriangle computes its scanlines in AVM guest code}}
  (void)arduboy.print(1.25L, 2); // expected-warning {{print formats long double through the AVM double overload}}
}

void test_slow_arduboy2(const uint8_t PROGMEM *bitmap, const uint8_t PROGMEM *mask)
{
  Arduboy2::drawPixel(0, 0); // expected-warning {{drawPixel renders in AVM guest code}}
  (void)Arduboy2::getPixel(0, 0); // expected-warning {{getPixel reads the framebuffer in AVM guest code}}
  Arduboy2::drawLine(0, 0, 8, 8); // expected-warning {{drawLine computes visible spans in AVM guest code}}
  Arduboy2::drawCircle(8, 8, 4, INVERT); // expected-warning {{drawCircle renders in AVM guest code}}
  Arduboy2::fillCircle(8, 8, 17); // expected-warning {{fillCircle renders in AVM guest code}}
  Arduboy2::drawBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawBitmap renders in AVM guest code}}
  Arduboy2::drawSlowXYBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawSlowXYBitmap renders in AVM guest code}}
  Sprites::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  SpritesB::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  Arduboy2::fillScreen(INVERT); // expected-warning {{fillScreen with inversion renders in AVM guest code}}
  Arduboy2::fillRect(0, 0, 8, 8, INVERT); // expected-warning {{fillRect with inversion renders in AVM guest code}}
  Arduboy2::drawRect(0, 0, 8, 8, INVERT); // expected-warning {{drawRect with inversion renders in AVM guest code}}
  Arduboy2::drawFastHLine(0, 0, 8, INVERT); // expected-warning {{drawFastHLine with inversion renders in AVM guest code}}
  Arduboy2::drawFastVLine(0, 0, 8, INVERT); // expected-warning {{drawFastVLine with inversion renders in AVM guest code}}
  Arduboy2::drawChar(0, 0, 'A', WHITE, BLACK, 3); // expected-warning {{drawChar with scaling or inversion renders in AVM guest code}}
  Arduboy2::drawChar(0, 0, 'A', INVERT, BLACK, 1); // expected-warning {{drawChar with scaling or inversion renders in AVM guest code}}
  Arduboy2::drawChar(0, 0, 'A', WHITE, INVERT, 1); // expected-warning {{drawChar with scaling or inversion renders in AVM guest code}}
}

void test_accelerated_arduboy2(const uint8_t PROGMEM *bitmap)
{
  Arduboy2::fillScreen();
  Arduboy2::fillRect(0, 0, 8, 8, BLACK);
  Arduboy2::drawRect(0, 0, 8, 8);
  Arduboy2::drawFastHLine(0, 0, 8);
  Arduboy2::drawFastVLine(0, 0, 8, BLACK);
  Arduboy2::drawLine(0, 0, 8, 0);
  Arduboy2::drawCircle(8, 8, 4);
  Arduboy2::fillCircle(8, 8, 4, BLACK);
  Arduboy2::drawRoundRect(0, 0, 8, 8, 4);
  Arduboy2::fillRoundRect(0, 0, 8, 8, 4);
  Arduboy2::drawChar(0, 0, 'A', WHITE, BLACK, 1);
  Arduboy2::drawChar(0, 0, 'A', WHITE, BLACK, 2);
  Arduboy2::setTextRawMode(true);
  (void)Arduboy2::getTextRawMode();
  Sprites::drawPlusMask(0, 0, bitmap, 0);
}
