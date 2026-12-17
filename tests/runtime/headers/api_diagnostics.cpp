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

void test_unsupported_arduboy2(Arduboy2 &arduboy)
{
  arduboy.setRGBled(0, 0, 0); // expected-error {{AVM guests have no RGB LED control}}
  arduboy.SPItransfer(42); // expected-error {{AVM guests have no direct SPI access}}
  arduboy.setTextRawMode(true); // expected-error {{AVM Arduboy2 text uses printable ASCII}}
  arduboy.audio.saveOnOff(); // expected-error {{AVM audio does not use the Arduboy2 EEPROM setting}}
  arduboy.drawCompressed(0, 0, nullptr); // expected-error {{AVM does not decode Arduboy compressed bitmaps}}
}

void test_slow_arduboy2(const uint8_t PROGMEM *bitmap, const uint8_t PROGMEM *mask)
{
  Arduboy2::drawPixel(0, 0); // expected-warning {{drawPixel renders in AVM guest code}}
  (void)Arduboy2::getPixel(0, 0); // expected-warning {{getPixel reads the framebuffer in AVM guest code}}
  Arduboy2::drawLine(0, 0, 8, 8); // expected-warning {{drawLine renders in AVM guest code}}
  Arduboy2::drawCircle(8, 8, 4); // expected-warning {{drawCircle renders in AVM guest code}}
  Arduboy2::fillCircle(8, 8, 4); // expected-warning {{fillCircle renders in AVM guest code}}
  Arduboy2::drawBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawBitmap renders in AVM guest code}}
  Arduboy2::drawSlowXYBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawSlowXYBitmap renders in AVM guest code}}
  Sprites::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  SpritesB::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  Arduboy2::fillScreen(INVERT); // expected-warning {{fillScreen with inversion renders in AVM guest code}}
  Arduboy2::fillRect(0, 0, 8, 8, INVERT); // expected-warning {{fillRect with inversion renders in AVM guest code}}
  Arduboy2::drawRect(0, 0, 8, 8, INVERT); // expected-warning {{drawRect with inversion renders in AVM guest code}}
  Arduboy2::drawFastHLine(0, 0, 8, INVERT); // expected-warning {{drawFastHLine with inversion renders in AVM guest code}}
  Arduboy2::drawFastVLine(0, 0, 8, INVERT); // expected-warning {{drawFastVLine with inversion renders in AVM guest code}}
  Arduboy2::drawChar(0, 0, 'A', WHITE, BLACK, 2); // expected-warning {{drawChar with scaling or inversion renders in AVM guest code}}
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
  Arduboy2::drawChar(0, 0, 'A', WHITE, BLACK, 1);
  Sprites::drawPlusMask(0, 0, bitmap, 0);
}
