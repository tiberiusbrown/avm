
itoa.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 itoa.c
00000000 l    d  .text.itoa	00000000 .text.itoa
00000000 l    d  .text.ltoa	00000000 .text.ltoa
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.itoa	0000008d itoa
00000000 g     F .text.ltoa	000000b1 ltoa
00000000         *UND*	00000000 __avm_udivsi3

Disassembly of section .text.itoa:

<itoa>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 0e                    mov	r7, r6
 09                    mov	r6, r5
 07                    mov	r5, r7
 c9 fe                 addi.s8	r5, -0x2
 cd 23                 cmpi.s8	r5, 0x23
 f2 30                 sub	r0, r0
 f1 0e                 mov	r1, r6
 d2 04                 brult8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x82
<L0>:
 f6 2c                 tst16	r4
 7a                    stsp16	[sp+0x2], r6
 d3 04                 brslt8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x33
<L1>:
 cf 0a                 cmpi.s8	r7, 0xa
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x33
<L2>:
 f2 34                 sub	r0, r4
 c1 2d                 ldi8	r5, 0x2d
 f0 6d a3              st8	[r1+], r5
 e2 00 00 00           jmpf	itoa
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.itoa+0x37
 f1 04                 mov	r0, r4
 f1 0e                 mov	r1, r6
 f0 39 00              stsp16	[sp+0x0], r1
 f1 10                 mov	r2, r0
 c2 30                 ldi8	r6, 0x30
 f1 25                 mov	r5, r1
 ec 17                 udiv16	r2, r7
 f1 1a                 mov	r3, r2
 fe 1f                 mul16	r3, r7
 f1 20                 mov	r4, r0
 f2 53                 sub	r4, r3
 cc 0a                 cmpi.s8	r4, 0xa
 f1 1f                 mov	r3, r7
 c3 57                 ldi8	r7, 0x57
 fc 3e                 cmov.ult	r7, r6
 1c                    add	r7, r4
 f0 6d e3              st8	[r1+], r7
 f1 2f                 mov	r7, r3
 f5 07                 cmp	r0, r7
 f1 02                 mov	r0, r2
 d2 04                 brult8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x3e
<L3>:
 2a                    ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 d2 04                 brult8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x7f
<L4>:
 f2 30                 sub	r0, r0
 42                    ld8u	r4, [r6]
 4d                    ld8u	r7, [r5]
 f6 17                 st8	[r6+], r7
 54                    st8	[r5], r4
 f4 b5                 dec16	r5
 39                    cmp	r6, r5
 d8 04                 bruge8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	itoa
		R_AVM_FAR24	.text.itoa+0x6c
<L5>:
 3a                    ldsp16	r6, [sp+0x2]
 e2 00 00 00           jmpf	itoa
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.itoa+0x82
 3a                    ldsp16	r6, [sp+0x2]
 f2 30                 sub	r0, r0
 ee 02 20              st8	[r1+0], r0
 02                    mov	r4, r6
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text.ltoa:

<ltoa>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f0                 adjsp	-0x10
 f1 0e                 mov	r1, r6
 0b                    mov	r6, r7
 ca fe                 addi.s8	r6, -0x2
 ce 23                 cmpi.s8	r6, 0x23
 f1 01                 mov	r0, r1
 d2 04                 brult8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0xa4
<L0>:
 f1 07                 mov	r0, r7
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff ff              ldi16	r7, 0xffff
 f0 69 c8              cmp32	q3, q2
 f0 39 08              stsp16	[sp+0x8], r1
 d9 04                 brsge8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0x41
<L1>:
 f0 0c 0a              cmpi.s8	r0, 0xa
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0x41
<L2>:
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f7 76                 sub32	q1, q2
 c0 2d                 ldi8	r4, 0x2d
 f0 6d 83              st8	[r1+], r4
 e2 00 00 00           jmpf	ltoa
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.ltoa+0x43
 f2 66                 mov32	q1, q2
 f0 38 0a              stsp16	[sp+0xa], r0
 f1 20                 mov	r4, r0
 a5                    xor	r5, r5
 70                    stsp16	[sp+0x2], r4
 f4 51                 stsp16	[sp+0x4], r5
 f0 39 06              stsp16	[sp+0x6], r1
 f1 2d                 mov	r7, r1
 5f                    stsp16	[sp+0x0], r7
 f4 73                 stsp16	[sp+0xc], r7
 f2 69                 mov32	q2, q1
 3a                    ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 e3 00 00 00           callf	ltoa
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_udivsi3
 f4 2a                 ldsp16	r6, [sp+0xa]
 fe 34                 mul16	r6, r4
 f1 2e                 mov	r7, r2
 2e                    sub	r7, r6
 c2 30                 ldi8	r6, 0x30
 f4 7a                 stsp16	[sp+0xe], r6
 cf 0a                 cmpi.s8	r7, 0xa
 c2 57                 ldi8	r6, 0x57
 f0 30 0e              ldsp16	r0, [sp+0xe]
 fc 30                 cmov.ult	r6, r0
 1b                    add	r6, r7
 2f                    ldsp16	r7, [sp+0x0]
 f6 1e                 st8	[r7+], r6
 f0 30 02              ldsp16	r0, [sp+0x2]
 f0 31 04              ldsp16	r1, [sp+0x4]
 f0 69 40              cmp32	q1, q0
 f2 66                 mov32	q1, q2
 d2 04                 brult8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0x51
<L3>:
 f1 07                 mov	r0, r7
 f4 1a                 ldsp16	r6, [sp+0x6]
 f4 33                 ldsp16	r7, [sp+0xc]
 3b                    cmp	r6, r7
 d2 04                 brult8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0xa1
<L4>:
 42                    ld8u	r4, [r6]
 47                    ld8u	r5, [r7]
 f6 15                 st8	[r6+], r5
 5c                    st8	[r7], r4
 f4 b7                 dec16	r7
 3b                    cmp	r6, r7
 d8 04                 bruge8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	ltoa
		R_AVM_FAR24	.text.ltoa+0x93
<L5>:
 f0 31 08              ldsp16	r1, [sp+0x8]
 a0                    xor	r4, r4
 ee 80 20              st8	[r0+0], r4
 f1 21                 mov	r4, r1
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
