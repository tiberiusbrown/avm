
packed_dispatch.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 c4 a9 37              ldi16	r4, 0x37a9
 a5                    xor	r5, r5
 d7 01                 sys	debug_break
 f0 05 00 01           ldi16	r1, 0x100
 f0 06 96 0d           ldi16	r2, 0xd96
 f0 03 00              ldi8	r3, 0x0
 09                    mov	r6, r5
 d4 07                 jmp8	0x7 <L1>
<L0>:
 2a                    ldsp16	r6, [sp+0x0]
 f4 ae                 inc16	r6
 ce 10                 cmpi.s8	r6, 0x10
 d0 29                 breq8	0x29 <L4>
<L1>:
 5a                    stsp16	[sp+0x0], r6
 f2 30                 sub	r0, r0
 d4 05                 jmp8	0x5 <L3>
<L2>:
 f0 0c 1c              cmpi.s8	r0, 0x1c
 d0 ef                 breq8	-0x11 <L0>
<L3>:
 f1 24                 mov	r5, r0
 f2 25                 add	r5, r1
 65                    ld16	r5, [r5]
 09                    mov	r6, r5
 1a                    add	r6, r6
 19                    add	r6, r5
 af                    xor	r7, r7
 f7 6d                 add32	q3, q1
 f0 63 cc              ldp24	q3, [q3]
 06                    mov	r5, r6
 97                    or	r5, r7
 f0 08 02              addi.s8	r0, 0x2
 f6 2d                 tst16	r5
 d0 e4                 breq8	-0x1c <L2>
 eb                    callp	q3
 f0 0c 1c              cmpi.s8	r0, 0x1c
 d1 e3                 brne8	-0x1d <L3>
 d4 d0                 jmp8	-0x30 <L0>
<L4>:
 f0 f0 1c              stm16	[0x11c], r4
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<advance_state>:
 c5 34 12              ldi16	r5, 0x1234
 11                    add	r4, r5
 ef                    ret

<toggle_state>:
 c5 3c 5a              ldi16	r5, 0x5a3c
 a1                    xor	r4, r5
 ef                    ret

<rotate_state>:
 04                    mov	r5, r4
 fa 8f                 lsr16i	r5, 0xf
 10                    add	r4, r4
 91                    or	r4, r5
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
