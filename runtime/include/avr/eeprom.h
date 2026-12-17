#ifndef AVM_AVR_EEPROM_H
#define AVM_AVR_EEPROM_H

#include <stdint.h>

#define E2END 0x03ff

#ifdef __cplusplus
extern "C" {
#endif

/* Pointers encode byte offsets into the ATmega32U4 EEPROM. Reads and updates
 * wait for any pending write. An update starts a write only for a changed byte. */
uint8_t eeprom_read_byte(const uint8_t *address);
void eeprom_update_byte(uint8_t *address, uint8_t value);

#ifdef __cplusplus
}
#endif

#endif
