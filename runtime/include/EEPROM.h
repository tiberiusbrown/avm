#ifndef AVM_ARDUINO_EEPROM_H
#define AVM_ARDUINO_EEPROM_H

/* The Arduino EEPROM library interface over <avr/eeprom.h>. Indices are byte
 * offsets into the device EEPROM, shared with native sketches. Every store goes
 * through eeprom_update_byte, so a byte is programmed only when it changes. */

#include <stdint.h>
#include <avr/eeprom.h>

struct EERef {
    EERef(int index) : index(index) {}

    uint8_t operator*() const
    {
        return eeprom_read_byte(reinterpret_cast<const uint8_t *>(index));
    }
    operator uint8_t() const { return **this; }

    EERef &operator=(const EERef &other) { return *this = *other; }
    EERef &operator=(uint8_t value)
    {
        eeprom_update_byte(reinterpret_cast<uint8_t *>(index), value);
        return *this;
    }
    EERef &update(uint8_t value) { return *this = value; }

    EERef &operator+=(uint8_t value) { return *this = **this + value; }
    EERef &operator-=(uint8_t value) { return *this = **this - value; }
    EERef &operator*=(uint8_t value) { return *this = **this * value; }
    EERef &operator/=(uint8_t value) { return *this = **this / value; }
    EERef &operator%=(uint8_t value) { return *this = **this % value; }
    EERef &operator^=(uint8_t value) { return *this = **this ^ value; }
    EERef &operator&=(uint8_t value) { return *this = **this & value; }
    EERef &operator|=(uint8_t value) { return *this = **this | value; }
    EERef &operator<<=(uint8_t value) { return *this = **this << value; }
    EERef &operator>>=(uint8_t value) { return *this = **this >> value; }

    EERef &operator++() { return *this += 1; }
    EERef &operator--() { return *this -= 1; }
    uint8_t operator++(int)
    {
        const uint8_t previous = **this;
        ++*this;
        return previous;
    }
    uint8_t operator--(int)
    {
        const uint8_t previous = **this;
        --*this;
        return previous;
    }

    int index;
};

struct EEPtr {
    EEPtr(int index) : index(index) {}

    operator int() const { return index; }
    EEPtr &operator=(int value)
    {
        index = value;
        return *this;
    }
    bool operator!=(const EEPtr &other) const { return index != other.index; }
    EERef operator*() const { return index; }

    EEPtr &operator++()
    {
        ++index;
        return *this;
    }
    EEPtr &operator--()
    {
        --index;
        return *this;
    }
    EEPtr operator++(int) { return index++; }
    EEPtr operator--(int) { return index--; }

    int index;
};

struct EEPROMClass {
    EERef operator[](int index) const { return index; }
    uint8_t read(int index) const { return *EERef(index); }
    void write(int index, uint8_t value) const { EERef{index} = value; }
    void update(int index, uint8_t value) const { EERef{index} = value; }

    EEPtr begin() const { return 0; }
    EEPtr end() const { return length(); }
    uint16_t length() const { return E2END + 1; }

    /* Copy the object representation, which must be trivially copyable. */
    template <typename T>
    T &get(int index, T &value) const
    {
        uint8_t *bytes = reinterpret_cast<uint8_t *>(&value);
        for(unsigned int i = 0; i < sizeof(T); ++i)
            bytes[i] = *EERef(index + i);
        return value;
    }

    template <typename T>
    const T &put(int index, const T &value) const
    {
        const uint8_t *bytes = reinterpret_cast<const uint8_t *>(&value);
        for(unsigned int i = 0; i < sizeof(T); ++i)
            EERef(index + i) = bytes[i];
        return value;
    }
};

__attribute__((unused)) static EEPROMClass EEPROM;

#endif
