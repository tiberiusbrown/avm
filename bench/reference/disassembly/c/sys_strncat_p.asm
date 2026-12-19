
sys_strncat_p.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 d7 01                 sys	debug_break
 f0 04 9a 0d           ldi16	r0, 0xd9a
 f0 01 00              ldi8	r1, 0x0
 c4 04 01              ldi16	r4, 0x104
 f0 d4 74              ldm16	r5, [0x174]
 f2 6a                 mov32	q3, q0
 d7 17                 sys	strncat_p
 c6 9e 0d              ldi16	r6, 0xd9e
 c3 00                 ldi8	r7, 0x0
 c4 78 01              ldi16	r4, 0x178
 f0 d4 00              ldm16	r5, [0x100]
 55                    stsp16	[sp+0x0], r5
 d7 17                 sys	strncat_p
 c4 80 01              ldi16	r4, 0x180
 f0 d8 00              ldm16	r6, [0x100]
 f2 6a                 mov32	q3, q0
 d7 17                 sys	strncat_p
 c4 14 01              ldi16	r4, 0x114
 f0 d4 00              ldm16	r5, [0x100]
 25                    ldsp16	r5, [sp+0x0]
 d7 17                 sys	strncat_p
 c6 9f 0d              ldi16	r6, 0xd9f
 c3 00                 ldi8	r7, 0x0
 c4 2c 01              ldi16	r4, 0x12c
 f0 d4 02              ldm16	r5, [0x102]
 d7 17                 sys	strncat_p
 c4 44 01              ldi16	r4, 0x144
 f0 d4 00              ldm16	r5, [0x100]
 f2 6a                 mov32	q3, q0
 d7 17                 sys	strncat_p
 f0 90 1e              ldm8u	r4, [0x11e]
 f0 94 82              ldm8u	r5, [0x182]
 14                    add	r5, r4
 f0 90 37              ldm8u	r4, [0x137]
 11                    add	r4, r5
 f0 94 66              ldm8u	r5, [0x166]
 14                    add	r5, r4
 c9 06                 addi.s8	r5, 0x6
 f0 f4 76              stm16	[0x176], r5
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<memset>:
 0c                    mov	r7, r4
 d7 11                 sys	memset
 03                    mov	r4, r7
 ef                    ret

<__avm_umulhisi3>:
 d6 fc                 adjsp	-0x4
 0d                    mov	r7, r5
 5f                    stsp16	[sp+0x0], r7
 08                    mov	r6, r4
 f3 1b                 mulu8.w	r6, r7
 7a                    stsp16	[sp+0x2], r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 1c                 mulu8.w	r7, r4
 fa 78                 lsr16i	r4, 0x8
 08                    mov	r6, r4
 f3 19                 mulu8.w	r6, r5
 25                    ldsp16	r5, [sp+0x0]
 f3 11                 mulu8.w	r4, r5
 04                    mov	r5, r4
 fa 88                 lsr16i	r5, 0x8
 16                    add	r5, r6
 0b                    mov	r6, r7
 fa 98                 lsr16i	r6, 0x8
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 35                    ldsp16	r5, [sp+0x2]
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
 75                    stsp16	[sp+0x2], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
 35                    ldsp16	r5, [sp+0x2]
 fe 2e                 mul16	r5, r6
 75                    stsp16	[sp+0x2], r5
 04                    mov	r5, r4
 f3 16                 mulu8.w	r5, r6
 f4 51                 stsp16	[sp+0x4], r5
 06                    mov	r5, r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 3c                 mulsu8.w	r7, r4
 5f                    stsp16	[sp+0x0], r7
 fa 78                 lsr16i	r4, 0x8
 0c                    mov	r7, r4
 f3 2d                 muls8.w	r7, r5
 f3 32                 mulsu8.w	r4, r6
 04                    mov	r5, r4
 fa c8                 asr16i	r5, 0x8
 17                    add	r5, r7
 2a                    ldsp16	r6, [sp+0x0]
 fa d8                 asr16i	r6, 0x8
 19                    add	r6, r5
 35                    ldsp16	r5, [sp+0x2]
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 13                 ldsp16	r7, [sp+0x4]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 f4 19                 ldsp16	r5, [sp+0x6]
 11                    add	r4, r5
 25                    ldsp16	r5, [sp+0x0]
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
