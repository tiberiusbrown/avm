
bubble1.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 c4 00 01              ldi16	r4, 0x100
 c6 9d 0d              ldi16	r6, 0xd9d
 c3 00                 ldi8	r7, 0x0
 c1 40                 ldi8	r5, 0x40
 d7 10                 sys	memcpy_p
 f0 03 40              ldi8	r3, 0x40
 d7 01                 sys	debug_break
 f0 05 01 01           ldi16	r1, 0x101
 f0 02 01              ldi8	r2, 0x1
 f4 b3                 dec16	r3
 f1 2f                 mov	r7, r3
 f1 22                 mov	r4, r2
 f1 29                 mov	r6, r1
 f2 4b                 sub	r3, r3
 d4 1f                 jmp8	0x1f <L2>
<L0>:
 f1 23                 mov	r4, r3
 90                    zext8	r4
 cc 02                 cmpi.s8	r4, 0x2
 d2 37                 brult8	0x37 <L3>
 f1 73                 zext8	r3
 f4 b3                 dec16	r3
 f1 2f                 mov	r7, r3
 f1 22                 mov	r4, r2
 f1 29                 mov	r6, r1
 f2 4b                 sub	r3, r3
 d4 0a                 jmp8	0xa <L2>
<L1>:
 f4 ac                 inc16	r4
 f4 ae                 inc16	r6
 f4 b7                 dec16	r7
 f6 2f                 tst16	r7
 d0 e1                 breq8	-0x1f <L0>
<L2>:
 46                    ld8u	r5, [r6]
 f6 45                 sext8	r5
 ed 0c 1f              ld8u	r0, [r6-1]
 f6 40                 sext8	r0
 f5 24                 cmp	r5, r0
 d9 ea                 brsge8	-0x16 <L1>
 f3 08                 st8	[r6], r0
 ee ac 1f              st8	[r6-1], r5
 f1 1c                 mov	r3, r4
 f4 ac                 inc16	r4
 f4 ae                 inc16	r6
 f4 b7                 dec16	r7
 f6 2f                 tst16	r7
 d1 e3                 brne8	-0x1d <L2>
 d4 c2                 jmp8	-0x3e <L0>
<L3>:
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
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
