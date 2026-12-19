
dynamic_stack.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 f0 04 34 12           ldi16	r0, 0x1234
 f2 39                 sub	r1, r1
 d7 01                 sys	debug_break
 f0 88 00              ldm8u	r2, [0x100]
 f0 03 07              ldi8	r3, 0x7
<L0>:
 f1 25                 mov	r5, r1
 f9 ac                 and	r5, r3
 f1 22                 mov	r4, r2
 21                    sub	r4, r5
 90                    zext8	r4
 f1 24                 mov	r5, r0
 d5 14                 call8	local_buffer
 f9 12                 xor	r0, r4
 f4 a9                 inc16	r1
 f0 0d 30              cmpi.s8	r1, 0x30
 d1 eb                 brne8	-0x15 <L0>
 f0 e0 01              stm16	[0x101], r0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<local_buffer>:
 b3                    push16	r3
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f1 83                 getsp	r3
 f1 0d                 mov	r1, r5
 f1 80                 getsp	r0
 f2 34                 sub	r0, r4
 f1 88                 setsp	r0
 80                    tst8	r4
 d0 1f                 breq8	0x1f <L2>
 0c                    mov	r7, r4
 f1 28                 mov	r6, r0
<L0>:
 f6 15                 st8	[r6+], r5
 c9 0d                 addi.s8	r5, 0xd
 f4 b7                 dec16	r7
 f6 2f                 tst16	r7
 d1 f6                 brne8	-0xa <L0>
 0c                    mov	r7, r4
<L1>:
 f1 24                 mov	r5, r0
 14                    add	r5, r4
 ed aa 1f              ld8u	r5, [r5-1]
 f4 81                 lsl16.1	r1
 f9 36                 xor	r1, r5
 f4 b4                 dec16	r4
 f4 b7                 dec16	r7
 8f                    tst8	r7
 d1 ef                 brne8	-0x11 <L1>
<L2>:
 f1 21                 mov	r4, r1
 f1 8b                 setsp	r3
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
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
