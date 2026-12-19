
private_spill_join.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b1                    push16	r1
 b0                    push16	r0
 c0 01                 ldi8	r4, 0x1
 f0 f0 08              stm16	[0x108], r4
 c5 1e 02              ldi16	r5, 0x21e
 f0 f4 0a              stm16	[0x10a], r5
 c5 3b 04              ldi16	r5, 0x43b
 f0 f4 0c              stm16	[0x10c], r5
 c5 58 06              ldi16	r5, 0x658
 f0 f4 0e              stm16	[0x10e], r5
 c5 75 08              ldi16	r5, 0x875
 f0 f4 10              stm16	[0x110], r5
 c5 92 0a              ldi16	r5, 0xa92
 f0 f4 12              stm16	[0x112], r5
 c5 af 0c              ldi16	r5, 0xcaf
 f0 f4 14              stm16	[0x114], r5
 c5 cc 0e              ldi16	r5, 0xecc
 f0 f4 16              stm16	[0x116], r5
 c5 e9 10              ldi16	r5, 0x10e9
 f0 f4 18              stm16	[0x118], r5
 c5 06 13              ldi16	r5, 0x1306
 f0 f4 1a              stm16	[0x11a], r5
 c5 23 15              ldi16	r5, 0x1523
 f0 f4 1c              stm16	[0x11c], r5
 c5 40 17              ldi16	r5, 0x1740
 f0 f4 1e              stm16	[0x11e], r5
 c1 94                 ldi8	r5, 0x94
 f0 f4 00              stm16	[0x100], r5
 c1 1b                 ldi8	r5, 0x1b
 f0 f4 02              stm16	[0x102], r5
 c5 4c 01              ldi16	r5, 0x14c
 f0 f4 04              stm16	[0x104], r5
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f0 01 80              ldi8	r1, 0x80
<L0>:
 f2 20                 add	r4, r0
 d5 14                 call8	update
 f4 a8                 inc16	r0
 f5 01                 cmp	r0, r1
 d1 f6                 brne8	-0xa <L0>
 f0 f0 06              stm16	[0x106], r4
 c5 76 09              ldi16	r5, 0x976
 31                    cmp	r4, r5
 f8 0c                 cset.ne	r4
 d7 01                 sys	debug_break
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<update>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f2                 adjsp	-0xe
 04                    mov	r5, r4
 f0 01 10              ldi8	r1, 0x10
 f9 34                 and	r1, r5
 f0 c0 08              ldm16	r0, [0x108]
 f0 d8 0a              ldm16	r6, [0x10a]
 f0 d0 0c              ldm16	r4, [0x10c]
 f4 50                 stsp16	[sp+0x4], r4
 f0 d0 0e              ldm16	r4, [0x10e]
 f4 68                 stsp16	[sp+0xa], r4
 f0 d0 10              ldm16	r4, [0x110]
 f4 58                 stsp16	[sp+0x6], r4
 f0 cc 12              ldm16	r3, [0x112]
 f0 d0 14              ldm16	r4, [0x114]
 f4 70                 stsp16	[sp+0xc], r4
 f0 c8 1e              ldm16	r2, [0x11e]
 f0 d0 18              ldm16	r4, [0x118]
 50                    stsp16	[sp+0x0], r4
 f0 d0 1a              ldm16	r4, [0x11a]
 f4 60                 stsp16	[sp+0x8], r4
 f0 d0 1c              ldm16	r4, [0x11c]
 f0 dc 16              ldm16	r7, [0x116]
 7f                    stsp16	[sp+0x2], r7
 f4 a1                 tst8	r1
 d1 11                 brne8	0x11 <L0>
 f0 dc 02              ldm16	r7, [0x102]
 f1 0d                 mov	r1, r5
 f0 d4 04              ldm16	r5, [0x104]
 fe 2e                 mul16	r5, r6
 f0 f4 06              stm16	[0x106], r5
 f1 25                 mov	r5, r1
 d4 06                 jmp8	0x6 <L1>
<L0>:
 f0 f4 06              stm16	[0x106], r5
 f0 dc 00              ldm16	r7, [0x100]
<L1>:
 f0 31 04              ldsp16	r1, [sp+0x4]
 f9 06                 xor	r0, r1
 f9 16                 xor	r0, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fe 05                 mul16	r0, r5
 f2 18                 add	r3, r0
 f0 ec 2a              stm16	[0x12a], r3
 f9 82                 xor	r4, r0
 f2 14                 add	r2, r4
 f0 e8 36              stm16	[0x136], r2
 1b                    add	r6, r7
 f0 f8 22              stm16	[0x122], r6
 2a                    ldsp16	r6, [sp+0x0]
 f4 31                 ldsp16	r5, [sp+0xc]
 a9                    xor	r6, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 11                    add	r4, r5
 13                    add	r4, r7
 35                    ldsp16	r5, [sp+0x2]
 14                    add	r5, r4
 f0 f4 2e              stm16	[0x12e], r5
 f4 29                 ldsp16	r5, [sp+0xa]
 fe 25                 mul16	r4, r5
 a2                    xor	r4, r6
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
