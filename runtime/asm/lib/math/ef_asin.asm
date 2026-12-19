
math_ef_asin.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 ef_asin.c
00000000 l    d  .text.asinf	00000000 .text.asinf
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.asinf	000000dc asinf
00000000         *UND*	00000000 __avm_errno

Disassembly of section .text.asinf:

<asinf>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 67                 mov32	q1, q3
 ff 09                 fabs	q1
 c0 01                 ldi8	r4, 0x1
 c5 80 3f              ldi16	r5, 0x3f80
 f0 69 48              cmp32	q1, q2
 d2 04                 brult8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	asinf
		R_AVM_FAR24	.text.asinf+0xb5
<L0>:
 a0                    xor	r4, r4
 c5 00 3f              ldi16	r5, 0x3f00
 f0 69 84              cmp32	q2, q1
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 d8 04                 bruge8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	asinf
		R_AVM_FAR24	.text.asinf+0x56
<L1>:
 02                    mov	r4, r6
 07                    mov	r5, r7
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 15 04 60 4f 3b 3d 30 ef 2b 3d 0b e4 99 3d 5c aa 2a 3e      fpoly	4, 0.0457299948, 0.0419761539, 0.0751419887, 0.166665494
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 e2 00 00 00           jmpf	asinf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.asinf+0xa5
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 aa                    xor	r6, r6
 c7 00 3f              ldi16	r7, 0x3f00
 ff 02                 fmul
 ff 16                 fsqrt
 f2 66                 mov32	q1, q2
 f2 6b                 mov32	q3, q1
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 15 04 60 4f 3b 3d 30 ef 2b 3d 0b e4 99 3d 5c aa 2a 3e      fpoly	4, 0.0457299948, 0.0419761539, 0.0751419887, 0.166665494
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 f0 04 db 0f           ldi16	r0, 0xfdb
 f0 05 c9 3f           ldi16	r1, 0x3fc9
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 01                 fsub
 c6 00 80              ldi16	r6, 0x8000
 f0 31 02              ldsp16	r1, [sp+0x2]
 f9 c4                 and	r6, r1
 96                    or	r5, r6
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 69 84              cmp32	q2, q1
 d2 04                 brult8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	asinf
		R_AVM_FAR24	.text.asinf+0xcc
<L2>:
 c4 c0 7f              ldi16	r4, 0x7fc0
 93                    or	r4, r7
 04                    mov	r5, r4
 02                    mov	r4, r6
 e2 00 00 00           jmpf	asinf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.asinf+0xae
 c0 21                 ldi8	r4, 0x21
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	__avm_errno
 c4 c0 7f              ldi16	r4, 0x7fc0
 93                    or	r4, r7
 04                    mov	r5, r4
 02                    mov	r4, r6
 e2 00 00 00           jmpf	asinf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.asinf+0xae
