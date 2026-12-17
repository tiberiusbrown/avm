#include <Arduboy2.h>
#include <avr/eeprom.h>

namespace {
// Keep the native Arduboy2 layout so existing device settings are readable.
constexpr uintptr_t system_flags = 1;
constexpr uintptr_t audio_on_off = 2;
constexpr uintptr_t unit_id = 8;
constexpr uintptr_t unit_name = 10;
constexpr uint8_t show_name = 1u << 0;
constexpr uint8_t show_logo = 1u << 1;
constexpr uint8_t show_logo_leds = 1u << 2;

uint8_t read_byte(uintptr_t offset)
{
    return eeprom_read_byte(reinterpret_cast<const uint8_t *>(offset));
}

void update_byte(uintptr_t offset, uint8_t value)
{
    eeprom_update_byte(reinterpret_cast<uint8_t *>(offset), value);
}

void write_flag(uint8_t mask, bool value)
{
    const uint8_t previous = read_byte(system_flags);
    update_byte(system_flags, value ? previous | mask : previous & ~mask);
}
}

void Arduboy2Audio::begin()
{
    if(read_byte(audio_on_off))
        on();
    else
        off();
}

void Arduboy2Audio::saveOnOff()
{
    update_byte(audio_on_off, enabled());
}

uint16_t Arduboy2Base::readUnitID()
{
    const uint8_t low = read_byte(unit_id);
    return low | (uint16_t(read_byte(unit_id + 1)) << 8);
}

void Arduboy2Base::writeUnitID(uint16_t id)
{
    update_byte(unit_id, uint8_t(id));
    update_byte(unit_id + 1, uint8_t(id >> 8));
}

uint8_t Arduboy2Base::readUnitName(char *name)
{
    uint8_t length = 0;
    for(; length < ARDUBOY_UNIT_NAME_LEN; ++length) {
        const uint8_t value = read_byte(unit_name + length);
        if(value == 0 || value == 0xff)
            break;
        name[length] = char(value);
    }
    name[length] = '\0';
    return length;
}

void Arduboy2Base::writeUnitName(const char *name)
{
    for(uint8_t i = 0; i < ARDUBOY_UNIT_NAME_LEN; ++i) {
        const uint8_t value = *name;
        update_byte(unit_name + i, value);
        if(value)
            ++name;
    }
}

bool Arduboy2Base::readShowBootLogoFlag()
{
    return read_byte(system_flags) & show_logo;
}

void Arduboy2Base::writeShowBootLogoFlag(bool value)
{
    write_flag(show_logo, value);
}

bool Arduboy2Base::readShowUnitNameFlag()
{
    return read_byte(system_flags) & show_name;
}

void Arduboy2Base::writeShowUnitNameFlag(bool value)
{
    write_flag(show_name, value);
}

bool Arduboy2Base::readShowBootLogoLEDsFlag()
{
    return read_byte(system_flags) & show_logo_leds;
}

void Arduboy2Base::writeShowBootLogoLEDsFlag(bool value)
{
    write_flag(show_logo_leds, value);
}
