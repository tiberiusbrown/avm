
battle_masks.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 f2 30                 sub	r0, r0
 f0 03 11              ldi8	r3, 0x11
 d7 01                 sys	debug_break
<L0>:
 c0 1f                 ldi8	r4, 0x1f
 fe 04                 mul16	r0, r4
 f1 14                 mov	r2, r4
 f0 44 00 0b           ldm8u	r4, [0xb00]
 f0 45 01 0b           ldm8u	r5, [0xb01]
 d5 7d                 call8	score_position
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 fe 0a                 mul16	r1, r2
 f0 44 02 0b           ldm8u	r4, [0xb02]
 f0 45 03 0b           ldm8u	r5, [0xb03]
 d5 6d                 call8	score_position
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 fe 02                 mul16	r0, r2
 f0 44 04 0b           ldm8u	r4, [0xb04]
 f0 45 05 0b           ldm8u	r5, [0xb05]
 d5 5d                 call8	score_position
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 fe 0a                 mul16	r1, r2
 f0 44 06 0b           ldm8u	r4, [0xb06]
 f0 45 07 0b           ldm8u	r5, [0xb07]
 d5 4d                 call8	score_position
 f1 04                 mov	r0, r4
 f2 01                 add	r0, r1
 fe 02                 mul16	r0, r2
 f0 44 08 0b           ldm8u	r4, [0xb08]
 f0 45 09 0b           ldm8u	r5, [0xb09]
 d5 3d                 call8	score_position
 f1 0c                 mov	r1, r4
 f2 08                 add	r1, r0
 fe 0a                 mul16	r1, r2
 f1 02                 mov	r0, r2
 f0 44 0a 0b           ldm8u	r4, [0xb0a]
 f0 45 0b 0b           ldm8u	r5, [0xb0b]
 d5 2b                 call8	score_position
 f1 14                 mov	r2, r4
 f2 11                 add	r2, r1
 fe 10                 mul16	r2, r0
 f0 44 0c 0b           ldm8u	r4, [0xb0c]
 f0 45 0d 0b           ldm8u	r5, [0xb0d]
 d5 1b                 call8	score_position
 f1 04                 mov	r0, r4
 f2 02                 add	r0, r2
 f4 b3                 dec16	r3
 f4 a3                 tst8	r3
 d1 84                 brne8	-0x7c <L0>
 f0 e0 00              stm16	[0x100], r0
 c4 b4 30              ldi16	r4, 0x30b4
 f5 04                 cmp	r0, r4
 f8 0c                 cset.ne	r4
 d7 01                 sys	debug_break
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<score_position>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f2                 adjsp	-0xe
 f4 a4                 tst8	r4
 da fd 00              breq16	0xfd <L10>
 f0 05 00 08           ldi16	r1, 0x800
 f2 4b                 sub	r3, r3
 f0 3b 08              stsp16	[sp+0x8], r3
 f1 03                 mov	r0, r3
 f4 41                 stsp16	[sp+0x0], r5
 08                    mov	r6, r4
 c3 01                 ldi8	r7, 0x1
 8b                    and	r6, r7
 f4 a6                 tst8	r6
 d0 18                 breq8	0x18 <L2>
 d4 27                 jmp8	0x27 <L3>
<L0>:
 c5 fd ff              ldi16	r5, 0xfffd
 f4 32                 ldsp16	r6, [sp+0xc]
 fe 35                 mul16	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 18                 ldsp16	r4, [sp+0x6]
 f0 30 0a              ldsp16	r0, [sp+0xa]
 f0 31 04              ldsp16	r1, [sp+0x4]
 f0 33 02              ldsp16	r3, [sp+0x2]
<L1>:
 f2 0e                 add	r1, r6
<L2>:
 f4 ab                 inc16	r3
 f4 8c                 lsr16.1	r4
 f4 a4                 tst8	r4
 da bf 00              breq16	0xbf <L9>
 08                    mov	r6, r4
 c3 01                 ldi8	r7, 0x1
 8b                    and	r6, r7
 f4 a6                 tst8	r6
 d0 ef                 breq8	-0x11 <L2>
<L3>:
 c2 09                 ldi8	r6, 0x9
 f1 13                 mov	r2, r3
 fe 16                 mul16	r2, r6
 f4 a5                 tst8	r5
 da a6 00              breq16	0xa6 <L8>
 f0 3b 02              stsp16	[sp+0x2], r3
 f0 39 04              stsp16	[sp+0x4], r1
 f0 38 0a              stsp16	[sp+0xa], r0
 f4 58                 stsp16	[sp+0x6], r4
 c4 0e 0b              ldi16	r4, 0xb0e
 f2 14                 add	r2, r4
 c0 10                 ldi8	r4, 0x10
 f4 70                 stsp16	[sp+0xc], r4
 f0 07 59 0b           ldi16	r3, 0xb59
 f1 0d                 mov	r1, r5
 09                    mov	r6, r5
 c0 01                 ldi8	r4, 0x1
 88                    and	r6, r4
 f4 a6                 tst8	r6
 d1 12                 brne8	0x12 <L6>
<L4>:
 f0 0b 09              addi.s8	r3, 0x9
 f4 89                 lsr16.1	r1
 f4 a1                 tst8	r1
 d0 a3                 breq8	-0x5d <L0>
<L5>:
 f1 29                 mov	r6, r1
 c0 01                 ldi8	r4, 0x1
 88                    and	r6, r4
 f4 a6                 tst8	r6
 d0 ee                 breq8	-0x12 <L4>
<L6>:
 ed e6 1d              ld8u	r7, [r3-3]
 ed c4 20              ld8u	r6, [r2+0]
 2b                    sub	r6, r7
 0e                    mov	r7, r6
 fa ef                 asr16i	r7, 0xf
 ab                    xor	r6, r7
 2b                    sub	r6, r7
 ed 06 1e              ld8u	r0, [r3-2]
 ed e4 21              ld8u	r7, [r2+1]
 f2 5c                 sub	r7, r0
 07                    mov	r5, r7
 fa cf                 asr16i	r5, 0xf
 ad                    xor	r7, r5
 2d                    sub	r7, r5
 1e                    add	r7, r6
 f4 30                 ldsp16	r4, [sp+0xc]
 3c                    cmp	r7, r4
 fc 27                 cmov.ult	r4, r7
 f4 70                 stsp16	[sp+0xc], r4
 ed a4 22              ld8u	r5, [r2+2]
 37                    cmp	r5, r7
 d2 1e                 brult8	0x1e <L7>
 ed 16 24              ld16	r0, [r3+4]
 ed d4 25              ld16	r6, [r2+5]
 f5 06                 cmp	r0, r6
 d8 14                 bruge8	0x14 <L7>
 f2 58                 sub	r6, r0
 ed b6 20              ld16	r5, [r3+0]
 c0 b4                 ldi8	r4, 0xb4
 f2 30                 sub	r0, r0
 39                    cmp	r6, r5
 fc 20                 cmov.ult	r4, r0
 12                    add	r4, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 34                    cmp	r5, r4
 fc 2c                 cmov.ult	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
<L7>:
 ed 86 1f              ld8u	r4, [r3-1]
 33                    cmp	r4, r7
 d2 a3                 brult8	-0x5d <L4>
 ed f4 27              ld16	r7, [r2+7]
 ed d6 22              ld16	r6, [r3+2]
 3e                    cmp	r7, r6
 d8 9a                 bruge8	-0x66 <L4>
 2b                    sub	r6, r7
 ed 94 23              ld16	r4, [r2+3]
 c1 b4                 ldi8	r5, 0xb4
 af                    xor	r7, r7
 38                    cmp	r6, r4
 fc 2f                 cmov.ult	r5, r7
 16                    add	r5, r6
 f4 20                 ldsp16	r4, [sp+0x8]
 31                    cmp	r4, r5
 fc 25                 cmov.ult	r4, r5
 f4 60                 stsp16	[sp+0x8], r4
 f0 0b 09              addi.s8	r3, 0x9
 f4 89                 lsr16.1	r1
 f4 a1                 tst8	r1
 d1 88                 brne8	-0x78 <L5>
 e0 28 ff              jmp16	-216 <L0>
<L8>:
 c6 d0 ff              ldi16	r6, 0xffd0
 e0 36 ff              jmp16	-202 <L1>
<L9>:
 f2 01                 add	r0, r1
 f4 20                 ldsp16	r4, [sp+0x8]
 f2 34                 sub	r0, r4
 d4 04                 jmp8	0x4 <L11>
<L10>:
 f0 04 00 08           ldi16	r0, 0x800
<L11>:
 f1 20                 mov	r4, r0
 d6 0e                 adjsp	0xe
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
