
record_field_lookup.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fa                 adjsp	-0x6
 f0 06 04 01           ldi16	r2, 0x104
 f2 4b                 sub	r3, r3
 c2 22                 ldi8	r6, 0x22
 f1 03                 mov	r0, r3
 f1 2f                 mov	r7, r3
<L0>:
 03                    mov	r4, r7
 fe 26                 mul16	r4, r6
 c5 23 01              ldi16	r5, 0x123
 11                    add	r4, r5
 f4 43                 stsp16	[sp+0x0], r7
 07                    mov	r5, r7
 15                    add	r5, r5
 c9 02                 addi.s8	r5, 0x2
 51                    st8	[r4], r5
 f0 01 08              ldi8	r1, 0x8
 f0 38 02              stsp16	[sp+0x2], r0
 f0 3a 04              stsp16	[sp+0x4], r2
 f1 27                 mov	r5, r3
 f1 2b                 mov	r6, r3
<L1>:
 c4 ab ff              ldi16	r4, 0xffab
 0e                    mov	r7, r6
 f6 3c                 mul8	r7, r4
 02                    mov	r4, r6
 c8 05                 addi.s8	r4, 0x5
 cf 56                 cmpi.s8	r7, 0x56
 fc 23                 cmov.ult	r4, r3
 ee 84 20              st8	[r2+0], r4
 c0 20                 ldi8	r4, 0x20
 81                    and	r4, r5
 f9 81                 or	r4, r0
 ee 84 1f              st8	[r2-1], r4
 f0 08 03              addi.s8	r0, 0x3
 f0 0a 04              addi.s8	r2, 0x4
 c9 20                 addi.s8	r5, 0x20
 f4 ae                 inc16	r6
 f4 b1                 dec16	r1
 f6 29                 tst16	r1
 d1 d8                 brne8	-0x28 <L1>
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 a8                 inc16	r0
 f0 32 04              ldsp16	r2, [sp+0x4]
 f0 0a 22              addi.s8	r2, 0x22
 f4 03                 ldsp16	r7, [sp+0x0]
 f4 af                 inc16	r7
 cf 04                 cmpi.s8	r7, 0x4
 c2 22                 ldi8	r6, 0x22
 d1 a8                 brne8	-0x58 <L0>
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f0 04 02 01           ldi16	r0, 0x102
 f1 0b                 mov	r1, r3
 f0 02 03              ldi8	r2, 0x3
<L2>:
 f1 23                 mov	r4, r3
 f9 88                 and	r4, r2
 f3 12                 mulu8.w	r4, r6
 f2 20                 add	r4, r0
 f1 27                 mov	r5, r3
 d5 71                 call8	record_at
 c2 22                 ldi8	r6, 0x22
 f1 74                 zext8	r4
 f2 0c                 add	r1, r4
 f4 ab                 inc16	r3
 f0 0f 20              cmpi.s8	r3, 0x20
 d1 e7                 brne8	-0x19 <L2>
 a5                    xor	r5, r5
 f1 1d                 mov	r3, r5
<L3>:
 f4 ab                 inc16	r3
 f1 23                 mov	r4, r3
 f9 88                 and	r4, r2
 f3 12                 mulu8.w	r4, r6
 f2 20                 add	r4, r0
 d5 55                 call8	record_at
 c2 22                 ldi8	r6, 0x22
 f1 74                 zext8	r4
 f2 0c                 add	r1, r4
 f0 0f 20              cmpi.s8	r3, 0x20
 f1 27                 mov	r5, r3
 d1 e7                 brne8	-0x19 <L3>
 f2 4b                 sub	r3, r3
<L4>:
 f1 23                 mov	r4, r3
 f9 88                 and	r4, r2
 c1 02                 ldi8	r5, 0x2
 a1                    xor	r4, r5
 f3 12                 mulu8.w	r4, r6
 f2 20                 add	r4, r0
 f1 27                 mov	r5, r3
 d5 37                 call8	record_at
 c2 22                 ldi8	r6, 0x22
 f1 74                 zext8	r4
 f2 0c                 add	r1, r4
 f4 ab                 inc16	r3
 f0 0f 20              cmpi.s8	r3, 0x20
 d1 e4                 brne8	-0x1c <L4>
 f2 4b                 sub	r3, r3
<L5>:
 f1 23                 mov	r4, r3
 f4 b4                 dec16	r4
 f9 88                 and	r4, r2
 f3 12                 mulu8.w	r4, r6
 f2 20                 add	r4, r0
 f1 27                 mov	r5, r3
 d5 1a                 call8	record_at
 c2 22                 ldi8	r6, 0x22
 f1 74                 zext8	r4
 f2 0c                 add	r1, r4
 f4 ab                 inc16	r3
 f0 0f 20              cmpi.s8	r3, 0x20
 d1 e5                 brne8	-0x1b <L5>
 f0 e4 00              stm16	[0x100], r1
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 06                 adjsp	0x6
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<record_at>:
 b1                    push16	r1
 b0                    push16	r0
 f1 0c                 mov	r1, r4
 ed 02 41              ld8u	r0, [r1+33]
 f4 a0                 tst8	r0
 d0 20                 breq8	0x20 <L2>
 a0                    xor	r4, r4
 c2 1f                 ldi8	r6, 0x1f
 d4 0b                 jmp8	0xb <L1>
<L0>:
 f0 09 04              addi.s8	r1, 0x4
 f4 ac                 inc16	r4
 f4 b0                 dec16	r0
 f6 28                 tst16	r0
 d0 10                 breq8	0x10 <L2>
<L1>:
 ed e2 21              ld8u	r7, [r1+1]
 8e                    and	r7, r6
 3d                    cmp	r7, r5
 d1 ee                 brne8	-0x12 <L0>
 ed e2 22              ld8u	r7, [r1+2]
 f4 a7                 tst8	r7
 d0 e7                 breq8	-0x19 <L0>
 d4 02                 jmp8	0x2 <L3>
<L2>:
 c0 08                 ldi8	r4, 0x8
<L3>:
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
