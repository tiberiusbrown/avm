#include <Arduboy2.h>
#include <avr/eeprom.h>
#include <string.h>

// Exercise the warning-only compatibility paths as well as byte storage.
#pragma clang diagnostic ignored "-Wuser-defined-warnings"

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

namespace {
struct LogoAccess : Arduboy2Base {
    using Arduboy2Base::drawLogoBitmap;
    using Arduboy2Base::drawLogoSpritesSelfMasked;
    using Arduboy2Base::drawLogoSpritesOverwrite;
    using Arduboy2Base::drawLogoSpritesBSelfMasked;
    using Arduboy2Base::drawLogoSpritesBOverwrite;
};

[[gnu::noinline]] int check_logos()
{
    for(uint8_t i = 0; i < sizeof(LogoAccess::arduboy_logo); ++i)
        CHECK(LogoAccess::arduboy_logo[i] == LogoAccess::arduboy_logo_sprite[i + 2]);
    LogoAccess::clear();
    LogoAccess::drawLogoBitmap(24);
    CHECK(LogoAccess::getBuffer()[3 * WIDTH + 20] == 0xf0);

    LogoAccess::fillScreen(WHITE);
    LogoAccess::drawLogoSpritesSelfMasked(24);
    CHECK(LogoAccess::getBuffer()[3 * WIDTH + 20] == 0xff);
    LogoAccess::drawLogoSpritesOverwrite(24);
    CHECK(LogoAccess::getBuffer()[3 * WIDTH + 20] == 0xf0);
    LogoAccess::clear();
    LogoAccess::drawLogoSpritesBSelfMasked(24);
    CHECK(LogoAccess::getBuffer()[3 * WIDTH + 20] == 0xf0);
    LogoAccess::fillScreen(WHITE);
    LogoAccess::drawLogoSpritesBOverwrite(24);
    CHECK(LogoAccess::getBuffer()[3 * WIDTH + 20] == 0xf0);

    Arduboy2 arduboy;
    arduboy.writeShowBootLogoFlag(false);
    arduboy.setCursor(0, 0);
    arduboy.bootLogo();
    arduboy.bootLogoSpritesSelfMasked();
    arduboy.bootLogoSpritesOverwrite();
    arduboy.bootLogoSpritesBSelfMasked();
    arduboy.bootLogoSpritesBOverwrite();
    arduboy.bootLogoText();
    CHECK(arduboy.getCursorX() == 0 && LogoAccess::getBuffer()[0] == 0xff);

    arduboy.writeShowBootLogoFlag(true);
    arduboy.writeShowUnitNameFlag(true);
    arduboy.writeUnitName("FX");
    const bool skip = arduboy.pressed(RIGHT_BUTTON);
    arduboy.bootLogo();
    CHECK(arduboy.getCursorX() == (skip ? 0 : 62));
    if(!skip)
        CHECK(arduboy.getBuffer()[3 * WIDTH + 20] == 0xf0);
    arduboy.setCursor(0, 0);
    arduboy.bootLogoText();
    CHECK(arduboy.getCursorX() == (skip ? 0 : 62));
    CHECK(!arduboy.getTextRawMode() && arduboy.getTextSize() == 1);
    if(!skip)
        CHECK(arduboy.getPixel(23, 28));
    return 0;
}

uint8_t logo_frames;
int16_t logo_y;

void draw_logo(int16_t y)
{
    ++logo_frames;
    logo_y = y;
}

[[gnu::noinline]] int check_startup()
{
    Arduboy2 arduboy;
    const auto *mute_setting = reinterpret_cast<const uint8_t *>(2);
    avm_audio_volume(80);
    arduboy.audio.off();
    arduboy.audio.saveOnOff();
    CHECK(eeprom_read_byte(mute_setting) == 0);
    arduboy.audio.on();
    arduboy.frameCount = 7;
    arduboy.fillScreen(WHITE);
    arduboy.beginDoFirst();
    CHECK(!arduboy.audio.enabled() && arduboy.frameCount == 7);
    CHECK(arduboy.getBuffer()[0] == 0xff && arduboy.getBuffer()[1023] == 0xff);

    arduboy.audio.on();
    arduboy.audio.saveOnOff();
    CHECK(eeprom_read_byte(mute_setting) == 1);
    arduboy.audio.off();
    arduboy.audio.begin();
    CHECK(avm_audio_get_volume() == 80);

    arduboy.writeShowBootLogoFlag(false);
    CHECK(!arduboy.bootLogoShell(draw_logo) && logo_frames == 0);
    arduboy.writeShowBootLogoFlag(true);
    const bool skip = arduboy.pressed(RIGHT_BUTTON);
    CHECK(arduboy.bootLogoShell(draw_logo) == !skip);
    CHECK(logo_frames == (skip ? 0 : 40) && logo_y == (skip ? 0 : 24));

    arduboy.writeUnitName("FX");
    arduboy.writeShowUnitNameFlag(false);
    arduboy.setCursor(0, 0);
    arduboy.bootLogoExtra();
    CHECK(arduboy.getCursorX() == 0 && arduboy.getCursorY() == 0);
    arduboy.writeShowUnitNameFlag(true);
    arduboy.bootLogoExtra();
    CHECK(arduboy.getCursorX() == 62 && arduboy.getCursorY() == 56);
    return 0;
}
}

extern "C" int avm_test_main()
{
    auto *const flags = reinterpret_cast<uint8_t *>(1);
    auto *const user_slot = reinterpret_cast<uint8_t *>(EEPROM_STORAGE_SPACE_START);
    auto *const last_slot = reinterpret_cast<uint8_t *>(E2END);
    auto &control = *reinterpret_cast<const volatile uint8_t *>(0x3f);
    constexpr uint8_t write_busy = 1u << 1;

    char name[ARDUBOY_UNIT_NAME_BUFFER_SIZE];
    CHECK(Arduboy2::readUnitID() == 0xffff);
    CHECK(Arduboy2::readUnitName(name) == 0 && name[0] == '\0');
    CHECK(Arduboy2::readShowBootLogoFlag());
    CHECK(Arduboy2::readShowUnitNameFlag());
    CHECK(Arduboy2::readShowBootLogoLEDsFlag());

    CHECK(eeprom_read_byte(user_slot) == 0xff && eeprom_read_byte(last_slot) == 0xff);
    eeprom_update_byte(user_slot, 0x5a);
    eeprom_update_byte(last_slot, 0x36);
    CHECK(eeprom_read_byte(user_slot) == 0x5a && eeprom_read_byte(last_slot) == 0x36);
    eeprom_update_byte(last_slot, 0x36);
    CHECK(!(control & write_busy));
    eeprom_update_byte(last_slot, 0xff);
    CHECK(eeprom_read_byte(last_slot) == 0xff);

    Arduboy2::writeUnitID(0xabcd);
    CHECK(Arduboy2::readUnitID() == 0xabcd);
    CHECK(eeprom_read_byte(reinterpret_cast<const uint8_t *>(8)) == 0xcd &&
          eeprom_read_byte(reinterpret_cast<const uint8_t *>(9)) == 0xab);
    Arduboy2::writeUnitName("AVM12345");
    CHECK(Arduboy2::readUnitName(name) == ARDUBOY_UNIT_NAME_LEN);
    CHECK(strcmp(name, "AVM123") == 0);
    Arduboy2::writeUnitName("FX");
    CHECK(Arduboy2::readUnitName(name) == 2 && strcmp(name, "FX") == 0);
    CHECK(eeprom_read_byte(reinterpret_cast<const uint8_t *>(12)) == 0 &&
          eeprom_read_byte(reinterpret_cast<const uint8_t *>(15)) == 0);
    Arduboy2::writeUnitName("");
    CHECK(Arduboy2::readUnitName(name) == 0 && name[0] == '\0');
    CHECK(eeprom_read_byte(user_slot) == 0x5a && Arduboy2::readUnitID() == 0xabcd);

    eeprom_update_byte(flags, 0xa7);
    Arduboy2::writeShowBootLogoFlag(false);
    CHECK(!Arduboy2::readShowBootLogoFlag() && eeprom_read_byte(flags) == 0xa5);
    Arduboy2::writeShowUnitNameFlag(false);
    CHECK(!Arduboy2::readShowUnitNameFlag() && eeprom_read_byte(flags) == 0xa4);
    Arduboy2::writeShowBootLogoLEDsFlag(false);
    CHECK(!Arduboy2::readShowBootLogoLEDsFlag() && eeprom_read_byte(flags) == 0xa0);
    Arduboy2::writeShowBootLogoFlag(true);
    Arduboy2::writeShowUnitNameFlag(true);
    Arduboy2::writeShowBootLogoLEDsFlag(true);
    CHECK(Arduboy2::readShowBootLogoFlag() && Arduboy2::readShowUnitNameFlag() &&
          Arduboy2::readShowBootLogoLEDsFlag() && eeprom_read_byte(flags) == 0xa7);
    const int startup = check_startup();
    return startup ? startup : check_logos();
}
