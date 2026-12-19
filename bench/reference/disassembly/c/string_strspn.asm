
string_strspn.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f2 30                 sub	r0, r0
 c0 20                 ldi8	r4, 0x20
 d7 01                 sys	debug_break
<L0>:
 50                    stsp16	[sp+0x0], r4
 f0 06 02 01           ldi16	r2, 0x102
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f0 07 05 01           ldi16	r3, 0x105
 f1 23                 mov	r4, r3
 c5 00 0b              ldi16	r5, 0xb00
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 04 0b              ldi16	r5, 0xb04
 eb                    callp	q3
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 03 0b              ldi16	r5, 0xb03
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f0 07 25 01           ldi16	r3, 0x125
 f1 23                 mov	r4, r3
 c5 00 0b              ldi16	r5, 0xb00
 eb                    callp	q3
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 04 0b              ldi16	r5, 0xb04
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 03 0b              ldi16	r5, 0xb03
 eb                    callp	q3
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f0 07 45 01           ldi16	r3, 0x145
 f1 23                 mov	r4, r3
 c5 00 0b              ldi16	r5, 0xb00
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 04 0b              ldi16	r5, 0xb04
 eb                    callp	q3
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 03 0b              ldi16	r5, 0xb03
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f0 07 65 01           ldi16	r3, 0x165
 f1 23                 mov	r4, r3
 c5 00 0b              ldi16	r5, 0xb00
 eb                    callp	q3
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 f1 22                 mov	r4, r2
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c5 04 0b              ldi16	r5, 0xb04
 eb                    callp	q3
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 f0 6c d5              ld16	r6, [r2+]
 ed e4 20              ld8u	r7, [r2+0]
 f1 23                 mov	r4, r3
 c5 03 0b              ldi16	r5, 0xb03
 eb                    callp	q3
 f1 04                 mov	r0, r4
 20                    ldsp16	r4, [sp+0x0]
 f2 01                 add	r0, r1
 f4 b4                 dec16	r4
 80                    tst8	r4
 db 2f ff              brne16	-0xd1 <L0>
 f0 e0 00              stm16	[0x100], r0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<strspn>:
 b1                    push16	r1
 b0                    push16	r0
 f5 31                 ld8u	r1, [r4]
 f4 a1                 tst8	r1
 f1 04                 mov	r0, r4
 d0 16                 breq8	0x16 <L3>
<L0>:
 09                    mov	r6, r5
<L1>:
 4e                    ld8u	r7, [r6]
 f5 2d                 cmp	r7, r1
 d0 07                 breq8	0x7 <L2>
 f4 ae                 inc16	r6
 8f                    tst8	r7
 d1 f6                 brne8	-0xa <L1>
 d4 09                 jmp8	0x9 <L3>
<L2>:
 ed 20 21              ld8u	r1, [r0+1]
 f4 a8                 inc16	r0
 f4 a1                 tst8	r1
 d1 ea                 brne8	-0x16 <L0>
<L3>:
 f2 34                 sub	r0, r4
 f1 20                 mov	r4, r0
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
