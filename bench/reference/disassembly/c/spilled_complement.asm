
spilled_complement.elf:	file format elf32-avm

Disassembly of section .text:

<patch_changes>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 f0 18 0b              ldsp8u	r0, [sp+0xb]
 f4 a0                 tst8	r0
 d0 16                 breq8	0x16 <L1>
<L0>:
 f7 32                 ld16	r2, [r6+]
 f4 9a                 not16	r2
 f7 2b                 ld16	r3, [r5+]
 f9 4c                 and	r2, r3
 f7 39                 ld16	r1, [r7+]
 f9 29                 or	r1, r2
 f9 2e                 xor	r1, r3
 f7 41                 st16	[r4+], r1
 f4 b0                 dec16	r0
 f6 28                 tst16	r0
 d1 ea                 brne8	-0x16 <L0>
<L1>:
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f2 39                 sub	r1, r1
 c5 55 92              ldi16	r5, 0x9255
 f0 04 42 03           ldi16	r0, 0x342
 f0 07 00 01           ldi16	r3, 0x100
 c6 c0 01              ldi16	r6, 0x1c0
 c4 3c a5              ldi16	r4, 0xa53c
 f4 48                 stsp16	[sp+0x2], r4
 c4 dd 02              ldi16	r4, 0x2dd
 f4 40                 stsp16	[sp+0x0], r4
 f1 21                 mov	r4, r1
 f0 32 02              ldsp16	r2, [sp+0x2]
<L0>:
 f0 6d b1              st16	[r0+], r5
 f1 2d                 mov	r7, r1
 f9 ea                 xor	r7, r2
 f0 6d f7              st16	[r3+], r7
 f4 03                 ldsp16	r7, [sp+0x0]
 17                    add	r5, r7
 c7 89 31              ldi16	r7, 0x3189
 ac                    xor	r7, r4
 f7 57                 st16	[r6+], r7
 c3 89                 ldi8	r7, 0x89
 f2 0f                 add	r1, r7
 c8 67                 addi.s8	r4, 0x67
 c7 60 33              ldi16	r7, 0x3360
 f5 0f                 cmp	r1, r7
 d1 e0                 brne8	-0x20 <L0>
 d7 01                 sys	debug_break
 d6 ff                 adjsp	-0x1
 f0 00 60              ldi8	r0, 0x60
 f0 28 00              stsp8	[sp+0x0], r0
 c4 80 02              ldi16	r4, 0x280
 c5 42 03              ldi16	r5, 0x342
 c6 00 01              ldi16	r6, 0x100
 c7 c0 01              ldi16	r7, 0x1c0
 e1 7c ff              call16	patch_changes
 d6 01                 adjsp	0x1
 a5                    xor	r5, r5
 c4 84 02              ldi16	r4, 0x284
<L1>:
 ed d8 1c              ld16	r6, [r4-4]
 19                    add	r6, r5
 ed b8 1e              ld16	r5, [r4-2]
 16                    add	r5, r6
 68                    ld16	r6, [r4]
 19                    add	r6, r5
 ed b8 22              ld16	r5, [r4+2]
 16                    add	r5, r6
 c8 08                 addi.s8	r4, 0x8
 f0 08 fc              addi.s8	r0, -0x4
 f6 28                 tst16	r0
 d1 e9                 brne8	-0x17 <L1>
 f0 f6 40              stm16	[0x340], r5
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 04                 adjsp	0x4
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
