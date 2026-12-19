
string_strrchr.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f8                 adjsp	-0x8
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 c5 05 01              ldi16	r5, 0x105
 c0 01                 ldi8	r4, 0x1
 21                    sub	r4, r5
 f4 50                 stsp16	[sp+0x4], r4
 c6 02 01              ldi16	r6, 0x102
 f1 03                 mov	r0, r3
 f1 2f                 mov	r7, r3
<L0>:
 f4 5b                 stsp16	[sp+0x6], r7
 f1 13                 mov	r2, r3
 f0 31 04              ldsp16	r1, [sp+0x4]
<L1>:
 f1 1a                 mov	r3, r2
 f2 1d                 add	r3, r5
 02                    mov	r4, r6
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 c1 61                 ldi8	r5, 0x61
 eb                    callp	q3
 70                    stsp16	[sp+0x2], r4
 c4 02 01              ldi16	r4, 0x102
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 c1 7a                 ldi8	r5, 0x7a
 f1 23                 mov	r4, r3
 eb                    callp	q3
 50                    stsp16	[sp+0x0], r4
 c4 02 01              ldi16	r4, 0x102
 f7 26                 ld16	r6, [r4+]
 4c                    ld8u	r7, [r4]
 f1 23                 mov	r4, r3
 f2 4b                 sub	r3, r3
 f1 27                 mov	r5, r3
 eb                    callp	q3
 f1 25                 mov	r5, r1
 14                    add	r5, r4
 f6 2c                 tst16	r4
 fb 2b                 cmov.eq	r5, r3
 f1 21                 mov	r4, r1
 2a                    ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 f6 2e                 tst16	r6
 fb 23                 cmov.eq	r4, r3
 f1 29                 mov	r6, r1
 3f                    ldsp16	r7, [sp+0x2]
 1b                    add	r6, r7
 f6 2f                 tst16	r7
 fb 33                 cmov.eq	r6, r3
 f2 06                 add	r0, r6
 c6 02 01              ldi16	r6, 0x102
 f2 04                 add	r0, r4
 f2 05                 add	r0, r5
 c5 05 01              ldi16	r5, 0x105
 f0 09 e0              addi.s8	r1, -0x20
 f0 0a 20              addi.s8	r2, 0x20
 c0 80                 ldi8	r4, 0x80
 f5 14                 cmp	r2, r4
 d1 aa                 brne8	-0x56 <L1>
 f4 1b                 ldsp16	r7, [sp+0x6]
 f4 af                 inc16	r7
 cf 20                 cmpi.s8	r7, 0x20
 d1 9b                 brne8	-0x65 <L0>
 f0 e0 00              stm16	[0x100], r0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 08                 adjsp	0x8
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<strrchr>:
 08                    mov	r6, r4
 a0                    xor	r4, r4
 95                    zext8	r5
<L0>:
 4e                    ld8u	r7, [r6]
 3d                    cmp	r7, r5
 fb 26                 cmov.eq	r4, r6
 f4 ae                 inc16	r6
 8f                    tst8	r7
 d1 f7                 brne8	-0x9 <L0>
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
