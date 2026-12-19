
string_strnlen_p.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 f0 6e 16              enter	0x16
 f2 42                 sub	r2, r2
 c0 20                 ldi8	r4, 0x20
 d7 01                 sys	debug_break
 c6 9f 0d              ldi16	r6, 0xd9f
 c3 00                 ldi8	r7, 0x0
 f0 7f 06              stsp32	[sp+0x6], q3
 c6 bf 0d              ldi16	r6, 0xdbf
 c3 00                 ldi8	r7, 0x0
 f0 7f 12              stsp32	[sp+0x12], q3
 c6 df 0d              ldi16	r6, 0xddf
 c3 00                 ldi8	r7, 0x0
 f0 7f 0e              stsp32	[sp+0xe], q3
 c6 ff 0d              ldi16	r6, 0xdff
 c3 00                 ldi8	r7, 0x0
 f0 7f 0a              stsp32	[sp+0xa], q3
<L0>:
 50                    stsp16	[sp+0x0], r4
 c4 00 01              ldi16	r4, 0x100
 f1 1c                 mov	r3, r4
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 7a                    stsp16	[sp+0x2], r6
 f4 53                 stsp16	[sp+0x4], r7
 f0 7a 06              ldsp32	q2, [sp+0x6]
 aa                    xor	r6, r6
 f0 30 02              ldsp16	r0, [sp+0x2]
 f1 0f                 mov	r1, r7
 e8                    callp	q0
 f2 22                 add	r4, r2
 70                    stsp16	[sp+0x2], r4
 f1 23                 mov	r4, r3
 f7 22                 ld16	r2, [r4+]
 f5 33                 ld8u	r3, [r4]
 f0 78 06              ldsp32	q0, [sp+0x6]
 f2 68                 mov32	q2, q0
 c2 08                 ldi8	r6, 0x8
 e9                    callp	q1
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 22                 ld16	r2, [r4+]
 f5 33                 ld8u	r3, [r4]
 f2 68                 mov32	q2, q0
 c2 20                 ldi8	r6, 0x20
 e9                    callp	q1
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f0 79 12              ldsp32	q1, [sp+0x12]
 f2 69                 mov32	q2, q1
 aa                    xor	r6, r6
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 08                 ldi8	r6, 0x8
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 20                 ldi8	r6, 0x20
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f0 79 0e              ldsp32	q1, [sp+0xe]
 f2 69                 mov32	q2, q1
 aa                    xor	r6, r6
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 08                 ldi8	r6, 0x8
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 20                 ldi8	r6, 0x20
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f0 79 0a              ldsp32	q1, [sp+0xa]
 f2 69                 mov32	q2, q1
 aa                    xor	r6, r6
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 08                 ldi8	r6, 0x8
 e8                    callp	q0
 35                    ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 70                    stsp16	[sp+0x2], r4
 c4 00 01              ldi16	r4, 0x100
 f7 20                 ld16	r0, [r4+]
 f5 31                 ld8u	r1, [r4]
 f2 69                 mov32	q2, q1
 c2 20                 ldi8	r6, 0x20
 e8                    callp	q0
 f1 14                 mov	r2, r4
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f2 15                 add	r2, r5
 f4 b4                 dec16	r4
 80                    tst8	r4
 db 31 ff              brne16	-0xcf <L0>
 f0 e8 03              stm16	[0x103], r2
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 f0 6f 16              leave	0x16

<strnlen_P>:
 f0 6e 00              enter	0x0
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 f6 2e                 tst16	r6
 d0 12                 breq8	0x12 <L1>
<L0>:
 f1 14                 mov	r2, r4
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 f0 60 a4              ldp8u	r5, [q1]
 85                    tst8	r5
 d0 06                 breq8	0x6 <L1>
 f4 ac                 inc16	r4
 38                    cmp	r6, r4
 d1 ef                 brne8	-0x11 <L0>
 02                    mov	r4, r6
<L1>:
 f0 6f 00              leave	0x0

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
