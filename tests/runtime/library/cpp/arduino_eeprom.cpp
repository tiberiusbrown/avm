// The Arduino EEPROM object, reached only through <Arduboy2.h> as sketches do.
#include <Arduboy2.h>
#include <string.h>

#define CHECK(condition) do { if(!(condition)) return __LINE__; } while(0)

namespace {
struct Record {
    uint8_t id;
    int level;
    unsigned long score;
};

uint8_t raw(int index)
{
    return eeprom_read_byte(reinterpret_cast<const uint8_t *>(index));
}
}

extern "C" int avm_test_main()
{
    constexpr int base = EEPROM_STORAGE_SPACE_START;
    const auto &control = *reinterpret_cast<const volatile uint8_t *>(0x3f);
    constexpr uint8_t write_busy = 1u << 1;

    CHECK(EEPROM.length() == 1024);
    CHECK(EEPROM.read(base) == 0xff && EEPROM[E2END] == 0xff);

    EEPROM.write(base, 0x12);
    CHECK(EEPROM.read(base) == 0x12 && raw(base) == 0x12);
    EEPROM.write(base, 0x12);
    CHECK(!(control & write_busy));
    EEPROM.update(base, 0x34);
    CHECK(raw(base) == 0x34);
    EEPROM.update(base, 0x34);
    CHECK(!(control & write_busy));

    EEPROM[base] = 10;
    EEPROM[base] += 5;
    EEPROM[base] -= 1;
    EEPROM[base] *= 3;
    EEPROM[base] /= 2;
    CHECK(EEPROM[base] == 21);
    EEPROM[base] %= 8;
    EEPROM[base] <<= 4;
    EEPROM[base] >>= 1;
    EEPROM[base] |= 0x81;
    EEPROM[base] &= 0x0f;
    EEPROM[base] ^= 0x03;
    // 21 % 8 = 5, then 0x50, 0x28, 0xa9, 0x09 and 0x0a.
    CHECK(raw(base) == 0x0a);
    CHECK(EEPROM[base]++ == 10 && raw(base) == 11);
    CHECK(EEPROM[base]-- == 11 && raw(base) == 10);
    CHECK(++EEPROM[base] == 11);
    CHECK(--EEPROM[base] == 10);
    EEPROM[base + 1] = EEPROM[base];
    CHECK(raw(base + 1) == 10);

    const Record saved = {34, -2, 0x12345678};
    CHECK(&EEPROM.put(base + 8, saved) == &saved);
    CHECK(raw(base + 8) == 34 && raw(base + 9) == 0xfe && raw(base + 10) == 0xff);
    CHECK(raw(base + 11) == 0x78 && raw(base + 14) == 0x12);
    CHECK(raw(base + 8 + sizeof(Record)) == 0xff);
    Record loaded = {};
    CHECK(&EEPROM.get(base + 8, loaded) == &loaded);
    CHECK(memcmp(&loaded, &saved, sizeof(Record)) == 0);
    EEPROM.put(base + 8, saved);
    CHECK(!(control & write_busy));

    EEPROM.write(E2END, 0x5a);
    int count = 0;
    uint8_t last = 0;
    for(EEPtr p = EEPROM.begin(); p != EEPROM.end(); ++p) {
        last = *p;
        ++count;
    }
    CHECK(count == 1024 && last == 0x5a);
    return 0;
}
