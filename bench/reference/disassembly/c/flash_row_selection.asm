
flash_row_selection.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e4                 adjsp	-0x1c
 a5                    xor	r5, r5
 d7 01                 sys	debug_break
 f1 0d                 mov	r1, r5
<L0>:
 f0 3d 1a              stsp16	[sp+0x1a], r5
 f0 03 0a              ldi8	r3, 0xa
 f0 06 03 01           ldi16	r2, 0x103
<L1>:
 f0 10 00              leasp	r0, 0x0
 f1 20                 mov	r4, r0
 c6 de 0e              ldi16	r6, 0xede
 c3 00                 ldi8	r7, 0x0
 c1 1a                 ldi8	r5, 0x1a
 d7 10                 sys	memcpy_p
 ed a4 1d              ld8u	r5, [r2-3]
 ed c4 1e              ld8u	r6, [r2-2]
 ed e4 1f              ld8u	r7, [r2-1]
 ed 94 20              ld16	r4, [r2+0]
 d6 fe                 adjsp	-0x2
 50                    stsp16	[sp+0x0], r4
 f1 20                 mov	r4, r0
 d5 4e                 call8	mask_visible_rows
 d6 02                 adjsp	0x2
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 14                    add	r5, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 14                    add	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 11                    add	r4, r5
 f4 29                 ldsp16	r5, [sp+0xa]
 14                    add	r5, r4
 f4 30                 ldsp16	r4, [sp+0xc]
 11                    add	r4, r5
 f4 39                 ldsp16	r5, [sp+0xe]
 14                    add	r5, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 11                    add	r4, r5
 f0 35 12              ldsp16	r5, [sp+0x12]
 14                    add	r5, r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 11                    add	r4, r5
 f0 35 16              ldsp16	r5, [sp+0x16]
 14                    add	r5, r4
 f0 34 18              ldsp16	r4, [sp+0x18]
 11                    add	r4, r5
 f2 0c                 add	r1, r4
 f4 b3                 dec16	r3
 f0 0a 05              addi.s8	r2, 0x5
 f6 2b                 tst16	r3
 d1 a9                 brne8	-0x57 <L1>
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 f4 ad                 inc16	r5
 01                    mov	r4, r5
 90                    zext8	r4
 cc 10                 cmpi.s8	r4, 0x10
 d1 94                 brne8	-0x6c <L0>
 f0 e4 32              stm16	[0x132], r1
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 1c                 adjsp	0x1c
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<mask_visible_rows>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f4 5b                 stsp16	[sp+0x6], r7
 f4 62                 stsp16	[sp+0x8], r6
 f0 00 06              ldi8	r0, 0x6
 cd 06                 cmpi.s8	r5, 0x6
 fc 05                 cmov.ult	r0, r5
 c1 1a                 ldi8	r5, 0x1a
 fe 05                 mul16	r0, r5
 f1 10                 mov	r2, r0
 f2 4b                 sub	r3, r3
 f0 04 28 0e           ldi16	r0, 0xe28
 f0 01 00              ldi8	r1, 0x0
 f7 61                 add32	q0, q1
 aa                    xor	r6, r6
 f0 35 15              ldsp16	r5, [sp+0x15]
 f4 51                 stsp16	[sp+0x4], r5
 f1 71                 zext8	r1
 f0 38 00              stsp16	[sp+0x0], r0
 f0 39 02              stsp16	[sp+0x2], r1
 06                    mov	r5, r6
 d4 08                 jmp8	0x8 <L1>
<L0>:
 f7 43                 st16	[r4+], r3
 f4 ad                 inc16	r5
 cd 0d                 cmpi.s8	r5, 0xd
 d0 26                 breq8	0x26 <L2>
<L1>:
 f4 23                 ldsp16	r7, [sp+0x8]
 37                    cmp	r5, r7
 f1 1e                 mov	r3, r6
 d2 f1                 brult8	-0xf <L0>
 f4 1b                 ldsp16	r7, [sp+0x6]
 37                    cmp	r5, r7
 d8 ec                 bruge8	-0x14 <L0>
 f1 06                 mov	r0, r6
 f1 15                 mov	r2, r5
 f2 4b                 sub	r3, r3
 f7 65                 add32	q1, q1
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 f7 67                 add32	q1, q3
 f0 62 e4              ldp16	r7, [q1]
 f4 12                 ldsp16	r6, [sp+0x4]
 8e                    and	r7, r6
 f5 43                 ld16	r3, [r4]
 f9 7c                 and	r3, r7
 f1 28                 mov	r6, r0
 d4 d2                 jmp8	-0x2e <L0>
<L2>:
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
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
 f4 59                 stsp16	[sp+0x6], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 75                    stsp16	[sp+0x2], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fe 2e                 mul16	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 04                    mov	r5, r4
 f3 16                 mulu8.w	r5, r6
 55                    stsp16	[sp+0x0], r5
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
 2f                    ldsp16	r7, [sp+0x0]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 35                    ldsp16	r5, [sp+0x2]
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
