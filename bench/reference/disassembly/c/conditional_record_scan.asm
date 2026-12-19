
conditional_record_scan.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 c4 1f 21              ldi16	r4, 0x211f
 f0 f0 92              stm16	[0x192], r4
 c0 0f                 ldi8	r4, 0xf
 f0 b0 8c              stm8	[0x18c], r4
 c4 1e 20              ldi16	r4, 0x201e
 f0 f0 8a              stm16	[0x18a], r4
 c0 0e                 ldi8	r4, 0xe
 f0 b0 84              stm8	[0x184], r4
 c0 0d                 ldi8	r4, 0xd
 f0 b0 7c              stm8	[0x17c], r4
 c4 1c 1e              ldi16	r4, 0x1e1c
 f0 f0 7a              stm16	[0x17a], r4
 c4 1b 1d              ldi16	r4, 0x1d1b
 f0 f0 72              stm16	[0x172], r4
 c0 0b                 ldi8	r4, 0xb
 f0 b0 6c              stm8	[0x16c], r4
 c4 1a 1c              ldi16	r4, 0x1c1a
 f0 f0 6a              stm16	[0x16a], r4
 c0 0a                 ldi8	r4, 0xa
 f0 b0 64              stm8	[0x164], r4
 c4 19 1b              ldi16	r4, 0x1b19
 f0 f0 62              stm16	[0x162], r4
 c0 09                 ldi8	r4, 0x9
 f0 b0 5c              stm8	[0x15c], r4
 c4 17 19              ldi16	r4, 0x1917
 f0 f0 52              stm16	[0x152], r4
 c0 07                 ldi8	r4, 0x7
 f0 b0 4c              stm8	[0x14c], r4
 c4 16 18              ldi16	r4, 0x1816
 f0 f0 4a              stm16	[0x14a], r4
 c0 06                 ldi8	r4, 0x6
 f0 b0 44              stm8	[0x144], r4
 c4 15 17              ldi16	r4, 0x1715
 f0 f0 42              stm16	[0x142], r4
 c0 05                 ldi8	r4, 0x5
 f0 b0 3c              stm8	[0x13c], r4
 c4 14 16              ldi16	r4, 0x1614
 f0 f0 3a              stm16	[0x13a], r4
 c0 04                 ldi8	r4, 0x4
 f0 b0 34              stm8	[0x134], r4
 c0 03                 ldi8	r4, 0x3
 f0 b0 2c              stm8	[0x12c], r4
 c4 12 14              ldi16	r4, 0x1412
 f0 f0 2a              stm16	[0x12a], r4
 c0 01                 ldi8	r4, 0x1
 f0 b0 1c              stm8	[0x11c], r4
 c4 10 12              ldi16	r4, 0x1210
 f0 f0 1a              stm16	[0x11a], r4
 f0 02 10              ldi8	r2, 0x10
 f0 a8 94              stm8	[0x194], r2
 f2 30                 sub	r0, r0
 f0 a0 74              stm8	[0x174], r0
 f0 a0 54              stm8	[0x154], r0
 c4 13 15              ldi16	r4, 0x1513
 f0 f0 32              stm16	[0x132], r4
 f0 a0 24              stm8	[0x124], r0
 c5 11 13              ldi16	r5, 0x1311
 f0 f4 22              stm16	[0x122], r5
 f0 f0 82              stm16	[0x182], r4
 f0 f4 5a              stm16	[0x15a], r5
 d7 01                 sys	debug_break
<L0>:
 f0 d0 00              ldm16	r4, [0x100]
 e1 91 00              call16	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 02              ldm16	r4, [0x102]
 e1 85 00              call16	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f0 d0 04              ldm16	r4, [0x104]
 d5 7a                 call8	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 06              ldm16	r4, [0x106]
 d5 6f                 call8	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f0 d0 08              ldm16	r4, [0x108]
 d5 64                 call8	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 0a              ldm16	r4, [0x10a]
 d5 59                 call8	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f0 d0 0c              ldm16	r4, [0x10c]
 d5 4e                 call8	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 0e              ldm16	r4, [0x10e]
 d5 43                 call8	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f0 d0 10              ldm16	r4, [0x110]
 d5 38                 call8	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 12              ldm16	r4, [0x112]
 d5 2d                 call8	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f0 d0 14              ldm16	r4, [0x114]
 d5 22                 call8	record_at
 f1 0c                 mov	r1, r4
 f1 71                 zext8	r1
 f2 08                 add	r1, r0
 f0 d0 16              ldm16	r4, [0x116]
 d5 17                 call8	record_at
 f1 04                 mov	r0, r4
 f1 70                 zext8	r0
 f2 01                 add	r0, r1
 f4 b2                 dec16	r2
 f4 a2                 tst8	r2
 db 73 ff              brne16	-0x8d <L0>
 f0 e0 18              stm16	[0x118], r0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

<record_at>:
 f0 d8 1a              ldm16	r6, [0x11a]
 38                    cmp	r6, r4
 d0 73                 breq8	0x73 <L15>
<L0>:
 f0 d8 22              ldm16	r6, [0x122]
 38                    cmp	r6, r4
 d0 76                 breq8	0x76 <L16>
<L1>:
 f0 d8 2a              ldm16	r6, [0x12a]
 38                    cmp	r6, r4
 d0 7a                 breq8	0x7a <L17>
<L2>:
 f0 d8 32              ldm16	r6, [0x132]
 38                    cmp	r6, r4
 d0 7f                 breq8	0x7f <L18>
<L3>:
 f0 d8 3a              ldm16	r6, [0x13a]
 38                    cmp	r6, r4
 da 83 00              breq16	0x83 <L19>
<L4>:
 f0 d8 42              ldm16	r6, [0x142]
 38                    cmp	r6, r4
 da 87 00              breq16	0x87 <L20>
<L5>:
 f0 d8 4a              ldm16	r6, [0x14a]
 38                    cmp	r6, r4
 da 8b 00              breq16	0x8b <L21>
<L6>:
 f0 d8 52              ldm16	r6, [0x152]
 38                    cmp	r6, r4
 da 8f 00              breq16	0x8f <L22>
<L7>:
 f0 d8 5a              ldm16	r6, [0x15a]
 38                    cmp	r6, r4
 da 93 00              breq16	0x93 <L23>
<L8>:
 f0 d8 62              ldm16	r6, [0x162]
 38                    cmp	r6, r4
 da 97 00              breq16	0x97 <L24>
<L9>:
 f0 d8 6a              ldm16	r6, [0x16a]
 38                    cmp	r6, r4
 da 9b 00              breq16	0x9b <L25>
<L10>:
 f0 d8 72              ldm16	r6, [0x172]
 38                    cmp	r6, r4
 da 9f 00              breq16	0x9f <L26>
<L11>:
 f0 d8 7a              ldm16	r6, [0x17a]
 38                    cmp	r6, r4
 da a3 00              breq16	0xa3 <L27>
<L12>:
 f0 d8 82              ldm16	r6, [0x182]
 38                    cmp	r6, r4
 da a7 00              breq16	0xa7 <L28>
<L13>:
 f0 d8 8a              ldm16	r6, [0x18a]
 38                    cmp	r6, r4
 da ab 00              breq16	0xab <L29>
<L14>:
 f0 94 94              ldm8u	r5, [0x194]
 c2 0f                 ldi8	r6, 0xf
 c7 ff ff              ldi16	r7, 0xffff
 f4 a5                 tst8	r5
 fb 37                 cmov.eq	r6, r7
 f0 d4 92              ldm16	r5, [0x192]
 34                    cmp	r5, r4
 02                    mov	r4, r6
 fb 67                 cmov.ne	r4, r7
 ef                    ret
<L15>:
 f0 94 1c              ldm8u	r5, [0x11c]
 f4 a5                 tst8	r5
 d0 86                 breq8	-0x7a <L0>
 a0                    xor	r4, r4
 ef                    ret
<L16>:
 f0 94 24              ldm8u	r5, [0x124]
 f4 a5                 tst8	r5
 d0 83                 breq8	-0x7d <L1>
 c0 01                 ldi8	r4, 0x1
 ef                    ret
<L17>:
 f0 94 2c              ldm8u	r5, [0x12c]
 f4 a5                 tst8	r5
 da 7e ff              breq16	-0x82 <L2>
 c0 02                 ldi8	r4, 0x2
 ef                    ret
<L18>:
 f0 94 34              ldm8u	r5, [0x134]
 f4 a5                 tst8	r5
 da 79 ff              breq16	-0x87 <L3>
 c0 03                 ldi8	r4, 0x3
 ef                    ret
<L19>:
 f0 94 3c              ldm8u	r5, [0x13c]
 f4 a5                 tst8	r5
 da 75 ff              breq16	-0x8b <L4>
 c0 04                 ldi8	r4, 0x4
 ef                    ret
<L20>:
 f0 94 44              ldm8u	r5, [0x144]
 f4 a5                 tst8	r5
 da 71 ff              breq16	-0x8f <L5>
 c0 05                 ldi8	r4, 0x5
 ef                    ret
<L21>:
 f0 94 4c              ldm8u	r5, [0x14c]
 f4 a5                 tst8	r5
 da 6d ff              breq16	-0x93 <L6>
 c0 06                 ldi8	r4, 0x6
 ef                    ret
<L22>:
 f0 94 54              ldm8u	r5, [0x154]
 f4 a5                 tst8	r5
 da 69 ff              breq16	-0x97 <L7>
 c0 07                 ldi8	r4, 0x7
 ef                    ret
<L23>:
 f0 94 5c              ldm8u	r5, [0x15c]
 f4 a5                 tst8	r5
 da 65 ff              breq16	-0x9b <L8>
 c0 08                 ldi8	r4, 0x8
 ef                    ret
<L24>:
 f0 94 64              ldm8u	r5, [0x164]
 f4 a5                 tst8	r5
 da 61 ff              breq16	-0x9f <L9>
 c0 09                 ldi8	r4, 0x9
 ef                    ret
<L25>:
 f0 94 6c              ldm8u	r5, [0x16c]
 f4 a5                 tst8	r5
 da 5d ff              breq16	-0xa3 <L10>
 c0 0a                 ldi8	r4, 0xa
 ef                    ret
<L26>:
 f0 94 74              ldm8u	r5, [0x174]
 f4 a5                 tst8	r5
 da 59 ff              breq16	-0xa7 <L11>
 c0 0b                 ldi8	r4, 0xb
 ef                    ret
<L27>:
 f0 94 7c              ldm8u	r5, [0x17c]
 f4 a5                 tst8	r5
 da 55 ff              breq16	-0xab <L12>
 c0 0c                 ldi8	r4, 0xc
 ef                    ret
<L28>:
 f0 94 84              ldm8u	r5, [0x184]
 f4 a5                 tst8	r5
 da 51 ff              breq16	-0xaf <L13>
 c0 0d                 ldi8	r4, 0xd
 ef                    ret
<L29>:
 f0 94 8c              ldm8u	r5, [0x18c]
 f4 a5                 tst8	r5
 da 4d ff              breq16	-0xb3 <L14>
 c0 0e                 ldi8	r4, 0xe
 ef                    ret

<memset>:
 0c                    mov	r7, r4
 d7 11                 sys	memset
 03                    mov	r4, r7
 ef                    ret

<__avm_umulhisi3>:
 d6 fc                 adjsp	-0x4
 0d                    mov	r7, r5
 f4 43                 stsp16	[sp+0x0], r7
 08                    mov	r6, r4
 f3 1b                 mulu8.w	r6, r7
 f4 4a                 stsp16	[sp+0x2], r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 1c                 mulu8.w	r7, r4
 fa 78                 lsr16i	r4, 0x8
 08                    mov	r6, r4
 f3 19                 mulu8.w	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f3 11                 mulu8.w	r4, r5
 04                    mov	r5, r4
 fa 88                 lsr16i	r5, 0x8
 16                    add	r5, r6
 0b                    mov	r6, r7
 fa 98                 lsr16i	r6, 0x8
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 09                 ldsp16	r5, [sp+0x2]
 14                    add	r5, r4
 34                    cmp	r5, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 fa 68                 lsl16i	r7, 0x8
 1d                    add	r7, r5
 3d                    cmp	r7, r5
 f8 15                 cset.ult	r5
 14                    add	r5, r4
 03                    mov	r4, r7
 d6 04                 adjsp	0x4
 ef                    ret

<__avm_mulsi3>:
 b1                    push16	r1
 b0                    push16	r0
 d6 f8                 adjsp	-0x8
 f1 05                 mov	r0, r5
 04                    mov	r5, r4
 fa 8f                 lsr16i	r5, 0xf
 f2 24                 add	r5, r0
 f4 59                 stsp16	[sp+0x6], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 f4 49                 stsp16	[sp+0x2], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fe 2e                 mul16	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 04                    mov	r5, r4
 f3 16                 mulu8.w	r5, r6
 f4 41                 stsp16	[sp+0x0], r5
 06                    mov	r5, r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 3c                 mulsu8.w	r7, r4
 f4 53                 stsp16	[sp+0x4], r7
 fa 78                 lsr16i	r4, 0x8
 0c                    mov	r7, r4
 f3 2d                 muls8.w	r7, r5
 f3 32                 mulsu8.w	r4, r6
 04                    mov	r5, r4
 fa c8                 asr16i	r5, 0x8
 17                    add	r5, r7
 f4 12                 ldsp16	r6, [sp+0x4]
 fa d8                 asr16i	r6, 0x8
 19                    add	r6, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 03                 ldsp16	r7, [sp+0x0]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 fa 48                 lsl16i	r5, 0x8
 1d                    add	r7, r5
 3d                    cmp	r7, r5
 f8 15                 cset.ult	r5
 14                    add	r5, r4
 03                    mov	r4, r7
 d6 08                 adjsp	0x8
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret
