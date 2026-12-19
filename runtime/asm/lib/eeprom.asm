
eeprom.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 eeprom.c
00000000 l    d  .text.eeprom_read_byte	00000000 .text.eeprom_read_byte
00000000 l    d  .text.eeprom_update_byte	00000000 .text.eeprom_update_byte
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.eeprom_read_byte	0000001f eeprom_read_byte
00000000 g     F .text.eeprom_update_byte	00000030 eeprom_update_byte

Disassembly of section .text.eeprom_read_byte:

<eeprom_read_byte>:
 c1 3f                 ldi8	r5, 0x3f
 c2 02                 ldi8	r6, 0x2
 4d                    ld8u	r7, [r5]
 8e                    and	r7, r6
 8f                    tst8	r7
 d0 04                 breq8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	eeprom_read_byte
		R_AVM_FAR24	.text.eeprom_read_byte+0x4
<L0>:
 c2 41                 ldi8	r6, 0x41
 58                    st8	[r6], r4
 fa 78                 lsr16i	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 88                    and	r6, r4
 c0 42                 ldi8	r4, 0x42
 52                    st8	[r4], r6
 c0 01                 ldi8	r4, 0x1
 54                    st8	[r5], r4
 c0 40                 ldi8	r4, 0x40
 40                    ld8u	r4, [r4]
 ef                    ret

Disassembly of section .text.eeprom_update_byte:

<eeprom_update_byte>:
 b0                    push16	r0
 f0 00 3f              ldi8	r0, 0x3f
 c3 02                 ldi8	r7, 0x2
 ed c0 20              ld8u	r6, [r0+0]
 8b                    and	r6, r7
 8a                    tst8	r6
 d0 04                 breq8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	eeprom_update_byte
		R_AVM_FAR24	.text.eeprom_update_byte+0x6
<L0>:
 c2 41                 ldi8	r6, 0x41
 58                    st8	[r6], r4
 fa 78                 lsr16i	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 88                    and	r6, r4
 c0 42                 ldi8	r4, 0x42
 52                    st8	[r4], r6
 c0 01                 ldi8	r4, 0x1
 ee 80 20              st8	[r0+0], r4
 c0 40                 ldi8	r4, 0x40
 48                    ld8u	r6, [r4]
 39                    cmp	r6, r5
 d1 04                 brne8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	eeprom_update_byte
		R_AVM_FAR24	.text.eeprom_update_byte+0x2e
<L1>:
 51                    st8	[r4], r5
 d7 3f                 sys	eeprom_program
 b8                    pop16	r0
 ef                    ret
