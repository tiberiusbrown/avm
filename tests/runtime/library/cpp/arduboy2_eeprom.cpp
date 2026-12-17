#include <Arduboy2.h>
#include <avr/eeprom.h>
#include <string.h>

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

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
    return 0;
}
