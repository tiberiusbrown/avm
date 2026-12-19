
arduboy2_text.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 arduboy2_text.cpp
00000000 l    d  .text._ZN8Arduboy25beginEv	00000000 .text._ZN8Arduboy25beginEv
00000000 l    d  .text._ZN8Arduboy25clearEv	00000000 .text._ZN8Arduboy25clearEv
00000000 l    d  .text._ZN8Arduboy213bootLogoExtraEv	00000000 .text._ZN8Arduboy213bootLogoExtraEv
00000000 l    d  .text._ZN8Arduboy25printEPKc	00000000 .text._ZN8Arduboy25printEPKc
00000000 l    d  .text._ZN8Arduboy28drawCharEiihhhh	00000000 .text._ZN8Arduboy28drawCharEiihhhh
00000000 l    d  .text._ZN8Arduboy25writeEh	00000000 .text._ZN8Arduboy25writeEh
00000000 l    d  .text._ZN8Arduboy25writeEPKhj	00000000 .text._ZN8Arduboy25writeEPKhj
00000000 l    d  .text._ZN8Arduboy25printEPU3AS1Kc	00000000 .text._ZN8Arduboy25printEPU3AS1Kc
00000000 l    d  .text._ZN8Arduboy25printEli	00000000 .text._ZN8Arduboy25printEli
00000000 l    d  .text._ZN8Arduboy25printEmi	00000000 .text._ZN8Arduboy25printEmi
00000000 l    d  .text._ZN8Arduboy25printEdi	00000000 .text._ZN8Arduboy25printEdi
00000000 l    d  .rodata..L.avm.flashstr.0	00000000 .rodata..L.avm.flashstr.0
00000000 l    d  .rodata..L.avm.flashstr.1	00000000 .rodata..L.avm.flashstr.1
00000000 l    d  .rodata..L.avm.flashstr.2	00000000 .rodata..L.avm.flashstr.2
00000000 l    d  .rodata..L.avm.flashstr.3	00000000 .rodata..L.avm.flashstr.3
00000000 l    d  .rodata..L.avm.flashstr.4	00000000 .rodata..L.avm.flashstr.4
00000000 l    d  .rodata..L.avm.flashstr.5	00000000 .rodata..L.avm.flashstr.5
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000         *UND*	00000000 __avm_framebuffer
00000000 g     F .text._ZN8Arduboy25beginEv	0000000e Arduboy2::begin()
00000000         *UND*	00000000 Arduboy2Base::begin()
00000000 g     O .data._ZN8Arduboy28cursor_yE	00000002 Arduboy2::cursor_y
00000000 g     O .data._ZN8Arduboy28cursor_xE	00000002 Arduboy2::cursor_x
00000000 g     F .text._ZN8Arduboy25clearEv	0000000e Arduboy2::clear()
00000000         *UND*	00000000 Arduboy2Base::clear()
00000000 g     F .text._ZN8Arduboy213bootLogoExtraEv	00000052 Arduboy2::bootLogoExtra()
00000000         *UND*	00000000 Arduboy2Base::readShowUnitNameFlag()
00000000         *UND*	00000000 Arduboy2Base::readUnitName(char*)
00000000 g     O .data._ZN8Arduboy28text_rawE	00000001 Arduboy2::text_raw
00000000 g     F .text._ZN8Arduboy25printEPKc	00000106 Arduboy2::print(char const*)
00000000         *UND*	00000000 Arduboy2Core::delayShort(unsigned int)
00000000 g     O .data._ZN8Arduboy29text_sizeE	00000001 Arduboy2::text_size
00000000 g     O .data._ZN8Arduboy29text_wrapE	00000001 Arduboy2::text_wrap
00000000 g     O .data._ZN8Arduboy210text_colorE	00000001 Arduboy2::text_color
00000000 g     O .data._ZN8Arduboy215text_backgroundE	00000001 Arduboy2::text_background
00000000 g     F .text._ZN8Arduboy28drawCharEiihhhh	00000312 Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00000000         *UND*	00000000 _avm_font_5x7_storage
00000000         *UND*	00000000 arduboy2_raw_font
00000000         *UND*	00000000 Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
00000000         *UND*	00000000 arduboy2_ascii_font_2x
00000000         *UND*	00000000 arduboy2_raw_font_2x
00000000 g     F .text._ZN8Arduboy25writeEh	000000c1 Arduboy2::write(unsigned char)
00000000 g     F .text._ZN8Arduboy25writeEPKhj	000000fa Arduboy2::write(unsigned char const*, unsigned int)
00000000 g     F .text._ZN8Arduboy25printEPU3AS1Kc	00000167 Arduboy2::print(char const AS1*)
00000000 g     F .text._ZN8Arduboy25printEli	0000004e Arduboy2::print(long, int)
00000000 g     F .text._ZN8Arduboy25printEmi	000001c3 Arduboy2::print(unsigned long, int)
00000000         *UND*	00000000 __avm_udivmodsi4
00000000 g     F .text._ZN8Arduboy25printEdi	00000048 Arduboy2::print(double, int)

Disassembly of section .text._ZN8Arduboy25beginEv:

<Arduboy2::begin()>:
 e3 00 00 00           callf	_ZN8Arduboy25beginEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::begin()
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 ef                    ret

Disassembly of section .text._ZN8Arduboy25clearEv:

<Arduboy2::clear()>:
 e3 00 00 00           callf	_ZN8Arduboy25clearEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::clear()
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 ef                    ret

Disassembly of section .text._ZN8Arduboy213bootLogoExtraEv:

<Arduboy2::bootLogoExtra()>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 d6 f9                 adjsp	-0x7
 e3 00 00 00           callf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::readShowUnitNameFlag()
 c1 01                 ldi8	r5, 0x1
 f1 05                 mov	r0, r5
 81                    and	r4, r5
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_FAR24	.text._ZN8Arduboy213bootLogoExtraEv+0x4d
<L0>:
 f0 14 00              leasp	r4, 0x0
 e3 00 00 00           callf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::readUnitName(char*)
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_FAR24	.text._ZN8Arduboy213bootLogoExtraEv+0x4d
<L1>:
 c0 38                 ldi8	r4, 0x38
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 c0 32                 ldi8	r4, 0x32
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 41 00 00           ldm8u	r1, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f0 48 00 00           stm8	[0x0], r0
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f0 15 00              leasp	r5, 0x0
 e3 00 00 00           callf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::print(char const*)
 f0 49 00 00           stm8	[0x0], r1
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 a0                    xor	r4, r4
 d7 1d                 sys	display
 c4 e8 03              ldi16	r4, 0x3e8
 e3 00 00 00           callf	_ZN8Arduboy213bootLogoExtraEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Core::delayShort(unsigned int)
 d6 07                 adjsp	0x7
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

Disassembly of section .text._ZN8Arduboy25printEPKc:

<Arduboy2::print(char const*)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f1 05                 mov	r0, r5
 ed c0 20              ld8u	r6, [r0+0]
 f4 a6                 tst8	r6
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xfb
<L0>:
 f2 42                 sub	r2, r2
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f1 0a                 mov	r1, r2
 04                    mov	r5, r4
 f4 a8                 inc16	r0
 ce 0d                 cmpi.s8	r6, 0xd
 c3 01                 ldi8	r7, 0x1
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x67
<L1>:
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x5b
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 14                    add	r5, r4
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f4 a9                 inc16	r1
 ed c0 20              ld8u	r6, [r0+0]
 f4 a6                 tst8	r6
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xfd
<L2>:
 04                    mov	r5, r4
 f4 a8                 inc16	r0
 ce 0d                 cmpi.s8	r6, 0xd
 c3 01                 ldi8	r7, 0x1
 d0 04                 breq8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x67
<L3>:
 01                    mov	r4, r5
 83                    and	r4, r7
 f4 a4                 tst8	r4
 f1 22                 mov	r4, r2
 d1 04                 brne8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x41
<L4>:
 ce 0a                 cmpi.s8	r6, 0xa
 d0 04                 breq8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x78
<L5>:
 87                    and	r5, r7
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x2c
<L6>:
 f0 52 00 00           ldm16	r2, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_wrap
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xb7
<L7>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 c5 fb ff              ldi16	r5, 0xfffb
 f4 40                 stsp16	[sp+0x0], r4
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 53 00 00           ldm16	r3, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f5 2e                 cmp	r7, r2
 d3 04                 brslt8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xc5
<L8>:
 f4 01                 ldsp16	r5, [sp+0x0]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 27                 add	r5, r3
 f2 42                 sub	r2, r2
 f0 5a 00 00           stm16	[0x0], r2
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xc7
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f4 41                 stsp16	[sp+0x0], r5
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0xc7
 f1 27                 mov	r5, r3
 f0 47 00 00           ldm8u	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_color
 f0 43 00 00           ldm8u	r3, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_background
 d6 fe                 adjsp	-0x2
 f4 08                 ldsp16	r4, [sp+0x2]
 f1 34                 stsp8	[sp+0x1], r4
 f0 2b 00              stsp8	[sp+0x0], r3
 f1 22                 mov	r4, r2
 e3 00 00 00           callf	_ZN8Arduboy25printEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f3 14                 mulu8.w	r5, r4
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 11                    add	r4, r5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f2 42                 sub	r2, r2
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPKc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPKc+0x41
 f2 39                 sub	r1, r1
 f1 21                 mov	r4, r1
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text._ZN8Arduboy28drawCharEiihhhh:

<Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e4                 adjsp	-0x1c
 f4 5b                 stsp16	[sp+0x6], r7
 f1 1c                 mov	r3, r4
 f0 1f 28              ldsp8u	r7, [sp+0x28]
 f0 19 27              ldsp8u	r1, [sp+0x27]
 f4 69                 stsp16	[sp+0xa], r5
 cd 40                 cmpi.s8	r5, 0x40
 d3 04                 brslt8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L0>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d9 04                 brsge8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L1>:
 f4 a7                 tst8	r7
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L2>:
 02                    mov	r4, r6
 c8 81                 addi.s8	r4, -0x7f
 f1 74                 zext8	r4
 06                    mov	r5, r6
 ca e0                 addi.s8	r6, -0x20
 f0 00 a1              ldi8	r0, 0xa1
 f4 43                 stsp16	[sp+0x0], r7
 c3 1f                 ldi8	r7, 0x1f
 f5 20                 cmp	r4, r0
 fc 37                 cmov.ult	r6, r7
 f0 40 00 00           ldm8u	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f4 a0                 tst8	r0
 fb 75                 cmov.ne	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 c4 00 00              ldi16	r4, 0x0
		R_AVM_PROG_LO16	_avm_font_5x7_storage+0x29c
 c1 00                 ldi8	r5, 0x0
		R_AVM_PROG_HI8	_avm_font_5x7_storage+0x29c
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	arduboy2_raw_font
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	arduboy2_raw_font
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 21                 mov	r4, r1
 f4 1a                 ldsp16	r6, [sp+0x6]
 92                    or	r4, r6
 cf 01                 cmpi.s8	r7, 0x1
 d0 04                 breq8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0xc1
<L3>:
 cc 02                 cmpi.s8	r4, 0x2
 d2 04                 brult8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0xc1
<L4>:
 f0 0f fb              cmpi.s8	r3, -0x5
 d9 04                 brsge8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L5>:
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f9                 cmpi.s8	r4, -0x7
 d9 04                 brsge8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L6>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d1 04                 brne8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0xa3
<L7>:
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 06                 ldi8	r6, 0x6
 c3 08                 ldi8	r7, 0x8
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e3 00 00 00           callf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
 d6 01                 adjsp	0x1
 f4 22                 ldsp16	r6, [sp+0x8]
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 d0 04                 breq8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x1b0
<L8>:
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 33 10              ldsp16	r3, [sp+0x10]
 d7 20                 sys	draw_sprite_self_masked
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
 cf 02                 cmpi.s8	r7, 0x2
 d0 04                 breq8	0x4 <L9>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x133
<L9>:
 cc 02                 cmpi.s8	r4, 0x2
 d2 04                 brult8	0x4 <L10>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x133
<L10>:
 f0 0f f5              cmpi.s8	r3, -0xb
 d9 04                 brsge8	0x4 <L11>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L11>:
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f1                 cmpi.s8	r4, -0xf
 d9 04                 brsge8	0x4 <L12>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L12>:
 c4 00 00              ldi16	r4, 0x0
		R_AVM_PROG_LO16	arduboy2_ascii_font_2x
 c1 00                 ldi8	r5, 0x0
		R_AVM_PROG_HI8	arduboy2_ascii_font_2x
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	arduboy2_raw_font_2x
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	arduboy2_raw_font_2x
 f4 a0                 tst8	r0
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d1 04                 brne8	0x4 <L13>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x115
<L13>:
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 0c                 ldi8	r6, 0xc
 c3 10                 ldi8	r7, 0x10
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e3 00 00 00           callf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
 d6 01                 adjsp	0x1
 f4 22                 ldsp16	r6, [sp+0x8]
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 d0 04                 breq8	0x4 <L14>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x2ff
<L14>:
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 d7 20                 sys	draw_sprite_self_masked
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
 c5 fa ff              ldi16	r5, 0xfffa
 f3 37                 mulsu8.w	r5, r7
 f5 27                 cmp	r5, r3
 d3 04                 brslt8	0x4 <L15>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L15>:
 07                    mov	r5, r7
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f4 2b                 ldsp16	r7, [sp+0xa]
 3b                    cmp	r6, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 d3 04                 brslt8	0x4 <L16>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L16>:
 f4 1a                 ldsp16	r6, [sp+0x6]
 f5 0e                 cmp	r1, r6
 f8 0e                 cset.ne	r6
 f4 52                 stsp16	[sp+0x4], r6
 f0 39 0c              stsp16	[sp+0xc], r1
 d1 04                 brne8	0x4 <L17>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x1be
<L17>:
 cc 02                 cmpi.s8	r4, 0x2
 d2 04                 brult8	0x4 <L18>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x1be
<L18>:
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 06                 ldi8	r6, 0x6
 03                    mov	r4, r7
 f3 12                 mulu8.w	r4, r6
 f0 30 0b              ldsp16	r0, [sp+0xb]
 f2 24                 add	r5, r0
 cd 40                 cmpi.s8	r5, 0x40
 c3 40                 ldi8	r7, 0x40
 fd 3d                 cmov.slt	r7, r5
 f2 23                 add	r4, r3
 c2 80                 ldi8	r6, 0x80
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 a5                    xor	r5, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 01                    mov	r4, r5
 fd 63                 cmov.sge	r4, r3
 28                    sub	r6, r4
 f1 76                 zext8	r6
 f0 0c 01              cmpi.s8	r0, 0x1
 f4 55                 stsp16	[sp+0x5], r5
 fd 68                 cmov.sge	r5, r0
 2d                    sub	r7, r5
 f1 77                 zext8	r7
 e3 00 00 00           callf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
 f4 07                 ldsp16	r7, [sp+0x1]
 d6 01                 adjsp	0x1
 c2 05                 ldi8	r6, 0x5
 f4 20                 ldsp16	r4, [sp+0x8]
 f3 12                 mulu8.w	r4, r6
 a5                    xor	r5, r5
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x1ce
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 33 10              ldsp16	r3, [sp+0x10]
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x309
 c2 05                 ldi8	r6, 0x5
 c0 06                 ldi8	r4, 0x6
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 0d                 cmp	r1, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f3 16                 mulu8.w	r5, r6
 fb 74                 cmov.ne	r6, r4
 01                    mov	r4, r5
 a5                    xor	r5, r5
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f7 62                 add32	q0, q2
 c0 02                 ldi8	r4, 0x2
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3d 18              stsp16	[sp+0x18], r5
 f1 22                 mov	r4, r2
 23                    sub	r4, r7
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 76                 zext8	r6
 f1 26                 mov	r5, r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 f0 3e 14              stsp16	[sp+0x14], r6
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d9 04                 brsge8	0x4 <L19>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L19>:
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x229
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 ad                 inc16	r5
 f1 15                 mov	r2, r5
 f1 72                 zext8	r2
 f0 36 14              ldsp16	r6, [sp+0x14]
 f5 16                 cmp	r2, r6
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 f4 03                 ldsp16	r7, [sp+0x0]
 d2 04                 brult8	0x4 <L20>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L20>:
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d9 04                 brsge8	0x4 <L21>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x30b
<L21>:
 f4 79                 stsp16	[sp+0xe], r5
 f0 3a 08              stsp16	[sp+0x8], r2
 f0 34 12              ldsp16	r4, [sp+0x12]
 f5 22                 cmp	r4, r2
 d3 04                 brslt8	0x4 <L22>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x203
<L22>:
 f4 39                 ldsp16	r5, [sp+0xe]
 01                    mov	r4, r5
 f1 74                 zext8	r4
 cc 05                 cmpi.s8	r4, 0x5
 d2 04                 brult8	0x4 <L23>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x25a
<L23>:
 01                    mov	r4, r5
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f0 34 16              ldsp16	r4, [sp+0x16]
 f0 35 18              ldsp16	r5, [sp+0x18]
 f7 6e                 add32	q3, q2
 f0 60 8c              ldp8u	r4, [q3]
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x25b
 a0                    xor	r4, r4
 f0 00 08              ldi8	r0, 0x8
 f4 2a                 ldsp16	r6, [sp+0xa]
 c5 ff ff              ldi16	r5, 0xffff
 f4 13                 ldsp16	r7, [sp+0x4]
 a7                    xor	r5, r7
 f4 a4                 tst8	r4
 f8 07                 cset.eq	r7
 8d                    and	r7, r5
 f4 a7                 tst8	r7
 d0 04                 breq8	0x4 <L24>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x203
<L24>:
 f1 16                 mov	r2, r6
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 15                 add	r2, r5
 c1 fe                 ldi8	r5, 0xfe
 f1 0c                 mov	r1, r4
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 f0 03 01              ldi8	r3, 0x1
 d1 04                 brne8	0x4 <L25>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x2ad
<L25>:
 f1 2d                 mov	r7, r1
 ac                    xor	r7, r4
 f9 ec                 and	r7, r3
 f4 a7                 tst8	r7
 d0 04                 breq8	0x4 <L26>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x2ad
<L26>:
 f4 03                 ldsp16	r7, [sp+0x0]
 f2 17                 add	r2, r7
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 d0 04                 breq8	0x4 <L27>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x28e
<L27>:
 f4 11                 ldsp16	r5, [sp+0x4]
 94                    or	r5, r4
 f9 ac                 and	r5, r3
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L28>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x2e6
<L28>:
 f0 0e 40              cmpi.s8	r2, 0x40
 c3 40                 ldi8	r7, 0x40
 fd 3a                 cmov.slt	r7, r2
 a5                    xor	r5, r5
 ce 01                 cmpi.s8	r6, 0x1
 fd 6e                 cmov.sge	r5, r6
 37                    cmp	r5, r7
 d3 04                 brslt8	0x4 <L29>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x2e6
<L29>:
 f9 8c                 and	r4, r3
 f4 a4                 tst8	r4
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 1a                 ldsp16	r6, [sp+0x6]
 fb 66                 cmov.ne	r4, r6
 d6 ff                 adjsp	-0x1
 f1 30                 stsp8	[sp+0x0], r4
 2d                    sub	r7, r5
 f4 24                 ldsp16	r4, [sp+0x9]
 f4 06                 ldsp16	r6, [sp+0x1]
 e3 00 00 00           callf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
 d6 01                 adjsp	0x1
 f4 a0                 tst8	r0
 d1 04                 brne8	0x4 <L30>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x203
<L30>:
 f0 0e 40              cmpi.s8	r2, 0x40
 f1 2a                 mov	r6, r2
 f1 21                 mov	r4, r1
 d9 04                 brsge8	0x4 <L31>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x260
<L31>:
 e2 00 00 00           jmpf	_ZN8Arduboy28drawCharEiihhhh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy28drawCharEiihhhh+0x203
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 d7 21                 sys	draw_sprite_erase
 d6 1c                 adjsp	0x1c
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text._ZN8Arduboy25writeEh:

<Arduboy2::write(unsigned char)>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 cd 0d                 cmpi.s8	r5, 0xd
 d0 04                 breq8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x18
<L0>:
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0xba
<L1>:
 cd 0a                 cmpi.s8	r5, 0xa
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x41
<L2>:
 f4 a4                 tst8	r4
 d0 04                 breq8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x41
<L3>:
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 14                    add	r5, r4
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0xba
 f1 0d                 mov	r1, r5
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_wrap
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x80
<L4>:
 f0 46 00 00           ldm8u	r6, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 c5 fb ff              ldi16	r5, 0xfffb
 f4 42                 stsp16	[sp+0x0], r6
 f3 36                 mulsu8.w	r5, r6
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 50 00 00           ldm16	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 3c                    cmp	r7, r4
 d3 04                 brslt8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x8e
<L5>:
 f4 01                 ldsp16	r5, [sp+0x0]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 24                 add	r5, r0
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x90
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f4 41                 stsp16	[sp+0x0], r5
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEh+0x90
 f1 24                 mov	r5, r0
 f0 47 00 00           ldm8u	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_color
 f0 40 00 00           ldm8u	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_background
 d6 fe                 adjsp	-0x2
 f4 0a                 ldsp16	r6, [sp+0x2]
 f1 36                 stsp8	[sp+0x1], r6
 f0 28 00              stsp8	[sp+0x0], r0
 f1 29                 mov	r6, r1
 e3 00 00 00           callf	_ZN8Arduboy25writeEh
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f3 14                 mulu8.w	r5, r4
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 11                    add	r4, r5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 c0 01                 ldi8	r4, 0x1
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

Disassembly of section .text._ZN8Arduboy25writeEPKhj:

<Arduboy2::write(unsigned char const*, unsigned int)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 0d                 mov	r1, r5
 f4 42                 stsp16	[sp+0x0], r6
 f6 2e                 tst16	r6
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xf1
<L0>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f2 30                 sub	r0, r0
 f0 33 00              ldsp16	r3, [sp+0x0]
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x3e
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 14                    add	r5, r4
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 d1 04                 brne8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xf1
<L1>:
 04                    mov	r5, r4
 f0 6c c3              ld8u	r6, [r1+]
 ce 0d                 cmpi.s8	r6, 0xd
 c3 01                 ldi8	r7, 0x1
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x57
<L2>:
 83                    and	r4, r7
 f4 a4                 tst8	r4
 f1 20                 mov	r4, r0
 d1 04                 brne8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x34
<L3>:
 ce 0a                 cmpi.s8	r6, 0xa
 d0 04                 breq8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x68
<L4>:
 87                    and	r5, r7
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x1f
<L5>:
 f0 52 00 00           ldm16	r2, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_wrap
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xa8
<L6>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 f0 00 80              ldi8	r0, 0x80
 f2 05                 add	r0, r5
 f0 57 00 00           ldm16	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f5 02                 cmp	r0, r2
 d3 04                 brslt8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xb6
<L7>:
 f4 09                 ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 17                    add	r5, r7
 f2 42                 sub	r2, r2
 f0 5a 00 00           stm16	[0x0], r2
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xb7
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f4 49                 stsp16	[sp+0x2], r5
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0xb7
 07                    mov	r5, r7
 f0 47 00 00           ldm8u	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_color
 f0 40 00 00           ldm8u	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_background
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f1 22                 mov	r4, r2
 e3 00 00 00           callf	_ZN8Arduboy25writeEPKhj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f3 14                 mulu8.w	r5, r4
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 11                    add	r4, r5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f2 30                 sub	r0, r0
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 d0 04                 breq8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25writeEPKhj
		R_AVM_FAR24	.text._ZN8Arduboy25writeEPKhj+0x3e
<L8>:
 f4 00                 ldsp16	r4, [sp+0x0]
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text._ZN8Arduboy25printEPU3AS1Kc:

<Arduboy2::print(char const AS1*)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ea                 adjsp	-0x16
 f2 67                 mov32	q1, q3
 d7 15                 sys	strlen_p
 f1 0c                 mov	r1, r4
 f0 0d 10              cmpi.s8	r1, 0x10
 f4 50                 stsp16	[sp+0x4], r4
 d8 04                 bruge8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x3b
<L0>:
 f0 10 06              leasp	r0, 0x6
 f1 20                 mov	r4, r0
 f2 6b                 mov32	q3, q1
 c1 10                 ldi8	r5, 0x10
 d7 10                 sys	memcpy_p
 f1 24                 mov	r5, r0
 c2 10                 ldi8	r6, 0x10
 e3 00 00 00           callf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::write(unsigned char const*, unsigned int)
 c0 10                 ldi8	r4, 0x10
 a5                    xor	r5, r5
 f7 66                 add32	q1, q2
 f0 09 f0              addi.s8	r1, -0x10
 f0 0d 10              cmpi.s8	r1, 0x10
 d2 04                 brult8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x17
<L1>:
 f1 25                 mov	r5, r1
 f4 ad                 inc16	r5
 f0 10 06              leasp	r0, 0x6
 f1 20                 mov	r4, r0
 f2 6b                 mov32	q3, q1
 d7 10                 sys	memcpy_p
 f1 24                 mov	r5, r0
 f1 29                 mov	r6, r1
 e3 00 00 00           callf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::write(unsigned char const*, unsigned int)
 f2 01                 add	r0, r1
 ed 80 20              ld8u	r4, [r0+0]
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x15b
<L2>:
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f7 66                 add32	q1, q2
 f0 60 c4              ldp8u	r6, [q1]
 f4 a6                 tst8	r6
 d1 04                 brne8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x15b
<L3>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f0 31 04              ldsp16	r1, [sp+0x4]
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x89
 a0                    xor	r4, r4
 f0 31 04              ldsp16	r1, [sp+0x4]
 f4 a9                 inc16	r1
 f0 60 c4              ldp8u	r6, [q1]
 f4 a6                 tst8	r6
 d1 04                 brne8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x15e
<L4>:
 f0 39 04              stsp16	[sp+0x4], r1
 f2 61                 mov32	q0, q1
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 ce 0d                 cmpi.s8	r6, 0xd
 c1 01                 ldi8	r5, 0x1
 d0 04                 breq8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0xa9
<L5>:
 0c                    mov	r7, r4
 8d                    and	r7, r5
 f4 a7                 tst8	r7
 d1 04                 brne8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x78
<L6>:
 ce 0a                 cmpi.s8	r6, 0xa
 d0 04                 breq8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0xd3
<L7>:
 81                    and	r4, r5
 f4 a4                 tst8	r4
 d0 04                 breq8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0xd3
<L8>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 14                    add	r5, r4
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 a0                    xor	r4, r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x79
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_wrap
 f4 a5                 tst8	r5
 f0 31 04              ldsp16	r1, [sp+0x4]
 f4 40                 stsp16	[sp+0x0], r4
 d1 04                 brne8	0x4 <L9>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x119
<L9>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 50 00 00           ldm16	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f4 00                 ldsp16	r4, [sp+0x0]
 3c                    cmp	r7, r4
 d3 04                 brslt8	0x4 <L10>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x127
<L10>:
 f4 09                 ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 24                 add	r5, r0
 a0                    xor	r4, r4
 f4 40                 stsp16	[sp+0x0], r4
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x129
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f4 49                 stsp16	[sp+0x2], r5
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x129
 f1 24                 mov	r5, r0
 f0 47 00 00           ldm8u	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_color
 f0 40 00 00           ldm8u	r0, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_background
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f4 08                 ldsp16	r4, [sp+0x2]
 e3 00 00 00           callf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f3 14                 mulu8.w	r5, r4
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 11                    add	r4, r5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 e2 00 00 00           jmpf	_ZN8Arduboy25printEPU3AS1Kc
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEPU3AS1Kc+0x7c
 f0 31 04              ldsp16	r1, [sp+0x4]
 f1 21                 mov	r4, r1
 d6 16                 adjsp	0x16
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text._ZN8Arduboy25printEli:

<Arduboy2::print(long, int)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 d6 f0                 adjsp	-0x10
 f0 34 17              ldsp16	r4, [sp+0x17]
 cc 0a                 cmpi.s8	r4, 0xa
 d0 04                 breq8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEli
		R_AVM_FAR24	.text._ZN8Arduboy25printEli+0x3a
<L0>:
 f4 42                 stsp16	[sp+0x0], r6
 f4 4b                 stsp16	[sp+0x2], r7
 f0 12 00              leasp	r2, 0x0
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.0
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.0
 f0 14 04              leasp	r4, 0x4
 c1 0c                 ldi8	r5, 0xc
 d7 30                 sys	vsnprintf_p
 08                    mov	r6, r4
 f6 2e                 tst16	r6
 d9 04                 brsge8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEli
		R_AVM_FAR24	.text._ZN8Arduboy25printEli+0x48
<L1>:
 f0 15 04              leasp	r5, 0x4
 f1 06                 mov	r0, r6
 e3 00 00 00           callf	_ZN8Arduboy25printEli
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::write(unsigned char const*, unsigned int)
 f1 20                 mov	r4, r0
 e2 00 00 00           jmpf	_ZN8Arduboy25printEli
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEli+0x49
 d6 fe                 adjsp	-0x2
 f4 40                 stsp16	[sp+0x0], r4
 e3 00 00 00           callf	_ZN8Arduboy25printEli
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::print(unsigned long, int)
 d6 02                 adjsp	0x2
 e2 00 00 00           jmpf	_ZN8Arduboy25printEli
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEli+0x49
 a0                    xor	r4, r4
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 ba                    pop16	r2
 ef                    ret

Disassembly of section .text._ZN8Arduboy25printEmi:

<Arduboy2::print(unsigned long, int)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 c9                 adjsp	-0x37
 f2 63                 mov32	q0, q3
 f0 34 42              ldsp16	r4, [sp+0x42]
 f6 2c                 tst16	r4
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x3d
<L0>:
 04                    mov	r5, r4
 c9 db                 addi.s8	r5, -0x25
 c2 0a                 ldi8	r6, 0xa
 cd dd                 cmpi.s8	r5, -0x23
 fc 26                 cmov.ult	r4, r6
 cc 0a                 cmpi.s8	r4, 0xa
 d3 04                 brslt8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x82
<L1>:
 cc 02                 cmpi.s8	r4, 0x2
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x10a
<L2>:
 cc 08                 cmpi.s8	r4, 0x8
 d0 04                 breq8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x9b
<L3>:
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.2
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.2
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x118
 c0 01                 ldi8	r4, 0x1
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_raw
 f1 70                 zext8	r0
 f1 10                 mov	r2, r0
 f0 0c 0d              cmpi.s8	r0, 0xd
 d0 04                 breq8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x58
<L4>:
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x141
<L5>:
 f0 0e 0a              cmpi.s8	r2, 0xa
 d0 04                 breq8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x148
<L6>:
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x148
<L7>:
 a5                    xor	r5, r5
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f0 56 00 00           ldm16	r6, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 19                    add	r6, r5
 f0 5e 00 00           stm16	[0x0], r6
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x141
 cc 0a                 cmpi.s8	r4, 0xa
 d1 04                 brne8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x113
<L8>:
 cc 10                 cmpi.s8	r4, 0x10
 d0 04                 breq8	0x4 <L9>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x9b
<L9>:
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.4
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.4
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x118
 f0 03 21              ldi8	r3, 0x21
 a5                    xor	r5, r5
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 3b 0c              stsp16	[sp+0xc], r3
 d6 fe                 adjsp	-0x2
 f0 14 0a              leasp	r4, 0xa
 f4 40                 stsp16	[sp+0x0], r4
 f0 38 10              stsp16	[sp+0x10], r0
 f0 39 12              stsp16	[sp+0x12], r1
 f2 68                 mov32	q2, q0
 f4 0a                 ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 e3 00 00 00           callf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f4 22                 ldsp16	r6, [sp+0x8]
 f4 2b                 ldsp16	r7, [sp+0xa]
 02                    mov	r4, r6
 c1 30                 ldi8	r5, 0x30
 91                    or	r4, r5
 f1 16                 mov	r2, r6
 f0 0a 37              addi.s8	r2, 0x37
 f0 00 0a              ldi8	r0, 0xa
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 fc 14                 cmov.ult	r2, r4
 f4 b3                 dec16	r3
 f0 16 16              leasp	r6, 0x16
 f2 2b                 add	r6, r3
 f3 0a                 st8	[r6], r2
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f0 69 08              cmp32	q0, q2
 f0 30 04              ldsp16	r0, [sp+0x4]
 f0 31 06              ldsp16	r1, [sp+0x6]
 d2 04                 brult8	0x4 <L10>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0xa3
<L10>:
 f0 00 22              ldi8	r0, 0x22
 f4 30                 ldsp16	r4, [sp+0xc]
 f2 34                 sub	r0, r4
 06                    mov	r5, r6
 f1 28                 mov	r6, r0
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x136
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.1
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.1
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x118
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.3
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.3
 f0 38 12              stsp16	[sp+0x12], r0
 f0 39 14              stsp16	[sp+0x14], r1
 f0 12 12              leasp	r2, 0x12
 f0 14 16              leasp	r4, 0x16
 c1 21                 ldi8	r5, 0x21
 d7 30                 sys	vsnprintf_p
 08                    mov	r6, r4
 f6 2e                 tst16	r6
 d9 04                 brsge8	0x4 <L11>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x140
<L11>:
 f0 15 16              leasp	r5, 0x16
 f1 06                 mov	r0, r6
 e3 00 00 00           callf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::write(unsigned char const*, unsigned int)
 f1 20                 mov	r4, r0
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x141
 a0                    xor	r4, r4
 d6 37                 adjsp	0x37
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 f1 04                 mov	r0, r4
 f0 53 00 00           ldm16	r3, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_wrap
 f4 a5                 tst8	r5
 d1 04                 brne8	0x4 <L12>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x186
<L12>:
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 c5 fb ff              ldi16	r5, 0xfffb
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 51 00 00           ldm16	r1, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 f5 2f                 cmp	r7, r3
 d3 04                 brslt8	0x4 <L13>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x192
<L13>:
 04                    mov	r5, r4
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 25                 add	r5, r1
 f2 4b                 sub	r3, r3
 f0 5b 00 00           stm16	[0x0], r3
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x194
 f0 44 00 00           ldm8u	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f0 55 00 00           ldm16	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_y
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x194
 f1 25                 mov	r5, r1
 f0 47 00 00           ldm8u	r7, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_color
 f0 46 00 00           ldm8u	r6, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_background
 d6 fe                 adjsp	-0x2
 f1 34                 stsp8	[sp+0x1], r4
 f1 32                 stsp8	[sp+0x0], r6
 f1 23                 mov	r4, r3
 f1 2a                 mov	r6, r2
 e3 00 00 00           callf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 45 00 00           ldm8u	r5, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::text_size
 f3 14                 mulu8.w	r5, r4
 f0 54 00 00           ldm16	r4, [0x0]
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 11                    add	r4, r5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	Arduboy2::cursor_x
 f1 20                 mov	r4, r0
 e2 00 00 00           jmpf	_ZN8Arduboy25printEmi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN8Arduboy25printEmi+0x141

Disassembly of section .text._ZN8Arduboy25printEdi:

<Arduboy2::print(double, int)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b1                    push16	r1
 b0                    push16	r0
 d6 c7                 adjsp	-0x39
 f0 35 42              ldsp16	r5, [sp+0x42]
 f4 4a                 stsp16	[sp+0x2], r6
 f4 53                 stsp16	[sp+0x4], r7
 f2 39                 sub	r1, r1
 cd 01                 cmpi.s8	r5, 0x1
 f1 29                 mov	r6, r1
 fd 75                 cmov.sge	r6, r5
 c1 09                 ldi8	r5, 0x9
 ce 09                 cmpi.s8	r6, 0x9
 fd 2e                 cmov.slt	r5, r6
 f4 41                 stsp16	[sp+0x0], r5
 f0 12 00              leasp	r2, 0x0
 c6 00 00              ldi16	r6, 0x0
		R_AVM_PROG_LO16	.rodata..L.avm.flashstr.5
 c3 00                 ldi8	r7, 0x0
		R_AVM_PROG_HI8	.rodata..L.avm.flashstr.5
 f0 14 06              leasp	r4, 0x6
 c1 33                 ldi8	r5, 0x33
 d7 30                 sys	vsnprintf_p
 f1 04                 mov	r0, r4
 f6 28                 tst16	r0
 d9 04                 brsge8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN8Arduboy25printEdi
		R_AVM_FAR24	.text._ZN8Arduboy25printEdi+0x40
<L0>:
 f0 15 06              leasp	r5, 0x6
 f1 28                 mov	r6, r0
 e3 00 00 00           callf	_ZN8Arduboy25printEdi
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	Arduboy2::write(unsigned char const*, unsigned int)
 f1 08                 mov	r1, r0
 f1 21                 mov	r4, r1
 d6 39                 adjsp	0x39
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret
