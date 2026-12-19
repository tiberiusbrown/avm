
arduboy2_eeprom.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 arduboy2_eeprom.cpp
00000000 l    d  .text._ZN13Arduboy2Audio5beginEv	00000000 .text._ZN13Arduboy2Audio5beginEv
00000000 l    d  .text._ZN13Arduboy2Audio9saveOnOffEv	00000000 .text._ZN13Arduboy2Audio9saveOnOffEv
00000000 l    d  .text._ZN12Arduboy2Base10readUnitIDEv	00000000 .text._ZN12Arduboy2Base10readUnitIDEv
00000000 l    d  .text._ZN12Arduboy2Base11writeUnitIDEj	00000000 .text._ZN12Arduboy2Base11writeUnitIDEj
00000000 l    d  .text._ZN12Arduboy2Base12readUnitNameEPc	00000000 .text._ZN12Arduboy2Base12readUnitNameEPc
00000000 l    d  .text._ZN12Arduboy2Base13writeUnitNameEPKc	00000000 .text._ZN12Arduboy2Base13writeUnitNameEPKc
00000000 l    d  .text._ZN12Arduboy2Base20readShowBootLogoFlagEv	00000000 .text._ZN12Arduboy2Base20readShowBootLogoFlagEv
00000000 l    d  .text._ZN12Arduboy2Base21writeShowBootLogoFlagEb	00000000 .text._ZN12Arduboy2Base21writeShowBootLogoFlagEb
00000000 l    d  .text._ZN12Arduboy2Base20readShowUnitNameFlagEv	00000000 .text._ZN12Arduboy2Base20readShowUnitNameFlagEv
00000000 l    d  .text._ZN12Arduboy2Base21writeShowUnitNameFlagEb	00000000 .text._ZN12Arduboy2Base21writeShowUnitNameFlagEb
00000000 l    d  .text._ZN12Arduboy2Base24readShowBootLogoLEDsFlagEv	00000000 .text._ZN12Arduboy2Base24readShowBootLogoLEDsFlagEv
00000000 l    d  .text._ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb	00000000 .text._ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text._ZN13Arduboy2Audio5beginEv	00000015 Arduboy2Audio::begin()
00000000         *UND*	00000000 eeprom_read_byte
00000000         *UND*	00000000 Arduboy2Audio::on()
00000000         *UND*	00000000 Arduboy2Audio::off()
00000000 g     F .text._ZN13Arduboy2Audio9saveOnOffEv	0000000d Arduboy2Audio::saveOnOff()
00000000         *UND*	00000000 avm_audio_get_volume
00000000         *UND*	00000000 eeprom_update_byte
00000000 g     F .text._ZN12Arduboy2Base10readUnitIDEv	00000017 Arduboy2Base::readUnitID()
00000000 g     F .text._ZN12Arduboy2Base11writeUnitIDEj	00000016 Arduboy2Base::writeUnitID(unsigned int)
00000000 g     F .text._ZN12Arduboy2Base12readUnitNameEPc	000000a4 Arduboy2Base::readUnitName(char*)
00000000 g     F .text._ZN12Arduboy2Base13writeUnitNameEPKc	00000064 Arduboy2Base::writeUnitName(char const*)
00000000 g     F .text._ZN12Arduboy2Base20readShowBootLogoFlagEv	0000000c Arduboy2Base::readShowBootLogoFlag()
00000000 g     F .text._ZN12Arduboy2Base21writeShowBootLogoFlagEb	0000001f Arduboy2Base::writeShowBootLogoFlag(bool)
00000000 g     F .text._ZN12Arduboy2Base20readShowUnitNameFlagEv	00000006 Arduboy2Base::readShowUnitNameFlag()
00000000 g     F .text._ZN12Arduboy2Base21writeShowUnitNameFlagEb	0000001a Arduboy2Base::writeShowUnitNameFlag(bool)
00000000 g     F .text._ZN12Arduboy2Base24readShowBootLogoLEDsFlagEv	0000000c Arduboy2Base::readShowBootLogoLEDsFlag()
00000000 g     F .text._ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb	0000001f Arduboy2Base::writeShowBootLogoLEDsFlag(bool)

Disassembly of section .text._ZN13Arduboy2Audio5beginEv:

<Arduboy2Audio::begin()>:
 c0 02                 ldi8	r4, 0x2
		R_AVM_ALIGN	*ABS*+0x81
 e3 00 00 00           callf	_ZN13Arduboy2Audio5beginEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 80                    tst8	r4
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN13Arduboy2Audio5beginEv
		R_AVM_FAR24	.text._ZN13Arduboy2Audio5beginEv+0x11
<L0>:
 e2 00 00 00           jmpf	_ZN13Arduboy2Audio5beginEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Audio::on()
 e2 00 00 00           jmpf	_ZN13Arduboy2Audio5beginEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Audio::off()

Disassembly of section .text._ZN13Arduboy2Audio9saveOnOffEv:

<Arduboy2Audio::saveOnOff()>:
 e3 00 00 00           callf	_ZN13Arduboy2Audio9saveOnOffEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 80                    tst8	r4
 f8 0d                 cset.ne	r5
 c0 02                 ldi8	r4, 0x2
 e2 00 00 00           jmpf	_ZN13Arduboy2Audio9saveOnOffEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte

Disassembly of section .text._ZN12Arduboy2Base10readUnitIDEv:

<Arduboy2Base::readUnitID()>:
 b0                    push16	r0
		R_AVM_ALIGN	*ABS*+0x81
 c0 08                 ldi8	r4, 0x8
 e3 00 00 00           callf	_ZN12Arduboy2Base10readUnitIDEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 c0 09                 ldi8	r4, 0x9
 e3 00 00 00           callf	_ZN12Arduboy2Base10readUnitIDEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 fa 38                 lsl16i	r4, 0x8
 f9 81                 or	r4, r0
 b8                    pop16	r0
 ef                    ret

Disassembly of section .text._ZN12Arduboy2Base11writeUnitIDEj:

<Arduboy2Base::writeUnitID(unsigned int)>:
 d6 fe                 adjsp	-0x2
		R_AVM_ALIGN	*ABS*+0x81
 50                    stsp16	[sp+0x0], r4
 04                    mov	r5, r4
 95                    zext8	r5
 c0 08                 ldi8	r4, 0x8
 e3 00 00 00           callf	_ZN12Arduboy2Base11writeUnitIDEj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 25                    ldsp16	r5, [sp+0x0]
 fa 88                 lsr16i	r5, 0x8
 c0 09                 ldi8	r4, 0x9
 d6 02                 adjsp	0x2
 e2 00 00 00           jmpf	_ZN12Arduboy2Base11writeUnitIDEj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte

Disassembly of section .text._ZN12Arduboy2Base12readUnitNameEPc:

<Arduboy2Base::readUnitName(char*)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b1                    push16	r1
 b0                    push16	r0
 f1 04                 mov	r0, r4
 c0 0a                 ldi8	r4, 0xa
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 f2 39                 sub	r1, r1
 f4 b4                 dec16	r4
 90                    zext8	r4
 f0 02 fd              ldi8	r2, 0xfd
 f5 14                 cmp	r2, r4
 f1 21                 mov	r4, r1
 d8 04                 bruge8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L0>:
 ee a0 20              st8	[r0+0], r5
 c0 0b                 ldi8	r4, 0xb
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 09                    mov	r6, r5
 f4 b6                 dec16	r6
 9a                    zext8	r6
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L1>:
 ee a0 21              st8	[r0+1], r5
 c0 0c                 ldi8	r4, 0xc
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 c0 02                 ldi8	r4, 0x2
 09                    mov	r6, r5
 f4 b6                 dec16	r6
 9a                    zext8	r6
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L2>:
 ee a0 22              st8	[r0+2], r5
 c0 0d                 ldi8	r4, 0xd
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 c0 03                 ldi8	r4, 0x3
 09                    mov	r6, r5
 f4 b6                 dec16	r6
 9a                    zext8	r6
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L3>:
 ee a0 23              st8	[r0+3], r5
 c0 0e                 ldi8	r4, 0xe
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 c0 04                 ldi8	r4, 0x4
 09                    mov	r6, r5
 f4 b6                 dec16	r6
 9a                    zext8	r6
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L4>:
 ee a0 24              st8	[r0+4], r5
 c0 0f                 ldi8	r4, 0xf
 e3 00 00 00           callf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 04                    mov	r5, r4
 c0 05                 ldi8	r4, 0x5
 09                    mov	r6, r5
 f4 b6                 dec16	r6
 9a                    zext8	r6
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12Arduboy2Base12readUnitNameEPc
		R_AVM_FAR24	.text._ZN12Arduboy2Base12readUnitNameEPc+0x9b
<L5>:
 ee a0 25              st8	[r0+5], r5
 c0 06                 ldi8	r4, 0x6
 f2 04                 add	r0, r4
 ee 20 20              st8	[r0+0], r1
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

Disassembly of section .text._ZN12Arduboy2Base13writeUnitNameEPKc:

<Arduboy2Base::writeUnitName(char const*)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b1                    push16	r1
 b0                    push16	r0
 f1 04                 mov	r0, r4
 ed 20 20              ld8u	r1, [r0+0]
 c0 0a                 ldi8	r4, 0xa
 f1 25                 mov	r5, r1
 e3 00 00 00           callf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 f4 a1                 tst8	r1
 f8 09                 cset.ne	r1
 f2 08                 add	r1, r0
 ed 02 20              ld8u	r0, [r1+0]
 c0 0b                 ldi8	r4, 0xb
 f1 24                 mov	r5, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 f4 a0                 tst8	r0
 f8 0a                 cset.ne	r2
 f2 11                 add	r2, r1
 ed 04 20              ld8u	r0, [r2+0]
 c0 0c                 ldi8	r4, 0xc
 f1 24                 mov	r5, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 f4 a0                 tst8	r0
 f8 09                 cset.ne	r1
 f2 0a                 add	r1, r2
 ed 02 20              ld8u	r0, [r1+0]
 c0 0d                 ldi8	r4, 0xd
 f1 24                 mov	r5, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 f4 a0                 tst8	r0
 f8 0a                 cset.ne	r2
 f2 11                 add	r2, r1
 ed 04 20              ld8u	r0, [r2+0]
 c0 0e                 ldi8	r4, 0xe
 f1 24                 mov	r5, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
 f4 a0                 tst8	r0
 f8 0c                 cset.ne	r4
 f2 22                 add	r4, r2
 44                    ld8u	r5, [r4]
 c0 0f                 ldi8	r4, 0xf
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 e2 00 00 00           jmpf	_ZN12Arduboy2Base13writeUnitNameEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte

Disassembly of section .text._ZN12Arduboy2Base20readShowBootLogoFlagEv:

<Arduboy2Base::readShowBootLogoFlag()>:
 c0 01                 ldi8	r4, 0x1
		R_AVM_ALIGN	*ABS*+0x81
 e3 00 00 00           callf	_ZN12Arduboy2Base20readShowBootLogoFlagEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 c1 02                 ldi8	r5, 0x2
 81                    and	r4, r5
 f4 8c                 lsr16.1	r4
 ef                    ret

Disassembly of section .text._ZN12Arduboy2Base21writeShowBootLogoFlagEb:

<Arduboy2Base::writeShowBootLogoFlag(bool)>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 f2 39                 sub	r1, r1
 c1 02                 ldi8	r5, 0x2
 80                    tst8	r4
 fb 4d                 cmov.ne	r1, r5
 f0 00 01              ldi8	r0, 0x1
 f1 20                 mov	r4, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base21writeShowBootLogoFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 c1 fd                 ldi8	r5, 0xfd
 84                    and	r5, r4
 f9 a5                 or	r5, r1
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 b9                    pop16	r1
 e2 00 00 00           jmpf	_ZN12Arduboy2Base21writeShowBootLogoFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte

Disassembly of section .text._ZN12Arduboy2Base20readShowUnitNameFlagEv:

<Arduboy2Base::readShowUnitNameFlag()>:
 c0 01                 ldi8	r4, 0x1
		R_AVM_ALIGN	*ABS*+0x81
 e2 00 00 00           jmpf	_ZN12Arduboy2Base20readShowUnitNameFlagEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte

Disassembly of section .text._ZN12Arduboy2Base21writeShowUnitNameFlagEb:

<Arduboy2Base::writeShowUnitNameFlag(bool)>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 f1 04                 mov	r0, r4
 f0 01 01              ldi8	r1, 0x1
 f1 21                 mov	r4, r1
 e3 00 00 00           callf	_ZN12Arduboy2Base21writeShowUnitNameFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 c1 fe                 ldi8	r5, 0xfe
 84                    and	r5, r4
 f9 a1                 or	r5, r0
 f1 21                 mov	r4, r1
 b8                    pop16	r0
 b9                    pop16	r1
 e2 00 00 00           jmpf	_ZN12Arduboy2Base21writeShowUnitNameFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte

Disassembly of section .text._ZN12Arduboy2Base24readShowBootLogoLEDsFlagEv:

<Arduboy2Base::readShowBootLogoLEDsFlag()>:
 c0 01                 ldi8	r4, 0x1
		R_AVM_ALIGN	*ABS*+0x81
 e3 00 00 00           callf	_ZN12Arduboy2Base24readShowBootLogoLEDsFlagEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 c1 04                 ldi8	r5, 0x4
 81                    and	r4, r5
 fa 72                 lsr16i	r4, 0x2
 ef                    ret

Disassembly of section .text._ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb:

<Arduboy2Base::writeShowBootLogoLEDsFlag(bool)>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 f2 39                 sub	r1, r1
 c1 04                 ldi8	r5, 0x4
 80                    tst8	r4
 fb 4d                 cmov.ne	r1, r5
 f0 00 01              ldi8	r0, 0x1
 f1 20                 mov	r4, r0
 e3 00 00 00           callf	_ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_read_byte
 c1 fb                 ldi8	r5, 0xfb
 84                    and	r5, r4
 f9 a5                 or	r5, r1
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 b9                    pop16	r1
 e2 00 00 00           jmpf	_ZN12Arduboy2Base25writeShowBootLogoLEDsFlagEb
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	eeprom_update_byte
