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
  arduboy.audio.saveOnOff(); // expected-error {{AVM has no Arduboy system EEPROM}}
  arduboy.drawCompressed(0, 0, nullptr); // expected-error {{AVM does not decode Arduboy compressed bitmaps}}
}

void test_slow_arduboy2(const uint8_t PROGMEM *bitmap, const uint8_t PROGMEM *mask)
{
  Arduboy2::drawBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawBitmap renders in AVM guest code}}
  Arduboy2::drawSlowXYBitmap(0, 0, bitmap, 8, 8); // expected-warning {{drawSlowXYBitmap renders in AVM guest code}}
  Sprites::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  SpritesB::drawExternalMask(0, 0, bitmap, mask, 0, 0); // expected-warning {{drawExternalMask renders in AVM guest code}}
  Sprites::drawPlusMask(0, 0, bitmap, 0);
}
