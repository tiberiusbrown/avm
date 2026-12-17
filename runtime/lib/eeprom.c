#include <avr/eeprom.h>

/* Native ATmega32U4 EEPROM registers in AVM's mapped low data space. */
#define EECR (*(volatile uint8_t *)0x3f)
#define EEDR (*(volatile uint8_t *)0x40)
#define EEARL (*(volatile uint8_t *)0x41)
#define EEARH (*(volatile uint8_t *)0x42)

enum {
    EEPROM_READ_ENABLE = 1u << 0,
    EEPROM_WRITE_BUSY = 1u << 1,
};

uint8_t eeprom_read_byte(const uint8_t *address)
{
    const uintptr_t offset = (uintptr_t)address & E2END;
    while(EECR & EEPROM_WRITE_BUSY) {}
    EEARL = (uint8_t)offset;
    EEARH = (uint8_t)(offset >> 8);
    EECR = EEPROM_READ_ENABLE;
    return EEDR;
}

void eeprom_update_byte(uint8_t *address, uint8_t value)
{
    if(eeprom_read_byte(address) == value)
        return;

    // The read leaves the address selected and the erase-and-write mode set.
    EEDR = value;
    __asm__ volatile("sys eeprom_program" ::: "memory");
}
