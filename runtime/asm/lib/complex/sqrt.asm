
complex_sqrt.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 sqrt.c
00000000 l    d  .text.csqrtf	00000000 .text.csqrtf
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.csqrtf	00000214 csqrtf
00000000         *UND*	00000000 fabsf
00000000         *UND*	00000000 sqrtf
00000000         *UND*	00000000 copysignf
00000000         *UND*	00000000 hypotf

Disassembly of section .text.csqrtf:

<csqrtf>:
 f0 6e 14              enter	0x14
 70                    stsp16	[sp+0x2], r4
 50                    stsp16	[sp+0x0], r4
 01                    mov	r4, r5
 c8 04                 addi.s8	r4, 0x4
 f0 6a c8              ld32	q3, [r4]
 f2 67                 mov32	q1, q3
 03                    mov	r4, r7
 10                    add	r4, r4
 f0 04 00 ff           ldi16	r0, 0xff00
 f9 82                 xor	r4, r0
 f0 7f 08              stsp32	[sp+0x8], q3
 98                    or	r6, r4
 f0 3e 10              stsp16	[sp+0x10], r6
 f0 6a 0a              ld32	q0, [r5]
 f2 68                 mov32	q2, q0
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	fabsf
 f0 7e 0c              stsp32	[sp+0xc], q2
 f0 7d 04              stsp32	[sp+0x4], q1
 f2 69                 mov32	q2, q1
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	fabsf
 f2 66                 mov32	q1, q2
 f0 34 10              ldsp16	r4, [sp+0x10]
 f6 2c                 tst16	r4
 d0 04                 breq8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x4b
<L0>:
 f2 30                 sub	r0, r0
 f0 05 80 7f           ldi16	r1, 0x7f80
 f0 7b 04              ldsp32	q3, [sp+0x4]
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x1e5
 f1 21                 mov	r4, r1
 10                    add	r4, r4
 c6 00 ff              ldi16	r6, 0xff00
 a2                    xor	r4, r6
 f1 24                 mov	r5, r0
 94                    or	r5, r4
 f6 2d                 tst16	r5
 02                    mov	r4, r6
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x83
<L1>:
 f1 14                 mov	r2, r4
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 ce 01                 cmpi.s8	r6, 0x1
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0xc6
<L2>:
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f7 8c                 bool	r4
 15                    add	r5, r5
 94                    or	r5, r4
 f5 15                 cmp	r2, r5
 d8 04                 bruge8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x44
<L3>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0xdd
 f2 68                 mov32	q2, q0
 f0 7b 04              ldsp32	q3, [sp+0x4]
 ff 14                 fcmp
 ce 02                 cmpi.s8	r6, 0x2
 d1 04                 brne8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x20a
<L4>:
 f0 7a 08              ldsp32	q2, [sp+0x8]
 15                    add	r5, r5
 94                    or	r5, r4
 f6 2d                 tst16	r5
 d0 04                 breq8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0xea
<L5>:
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d0 04                 breq8	0x4 <L6>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x14e
<L6>:
 ff 04                 fneg	q0
 f2 68                 mov32	q2, q0
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	sqrtf
 f0 7b 04              ldsp32	q3, [sp+0x4]
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	copysignf
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x1e5
 f0 78 08              ldsp32	q0, [sp+0x8]
 f1 20                 mov	r4, r0
 f7 8c                 bool	r4
 f1 25                 mov	r5, r1
 15                    add	r5, r5
 94                    or	r5, r4
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f5 15                 cmp	r2, r5
 fc 46                 cmov.uge	r0, r6
 fc 4f                 cmov.uge	r1, r7
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 7b 04              ldsp32	q3, [sp+0x4]
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	copysignf
 08                    mov	r6, r4
 0d                    mov	r7, r5
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x1e5
 c6 c2 bd              ldi16	r6, 0xbdc2
 c7 f0 7c              ldi16	r7, 0x7cf0
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 ff 14                 fcmp
 ce 01                 cmpi.s8	r6, 0x1
 d1 04                 brne8	0x4 <L7>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x15b
<L7>:
 c6 c2 bd              ldi16	r6, 0xbdc2
 c7 f0 7c              ldi16	r7, 0x7cf0
 f2 69                 mov32	q2, q1
 ff 14                 fcmp
 ce 01                 cmpi.s8	r6, 0x1
 d1 04                 brne8	0x4 <L8>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x15b
<L8>:
 c6 60 42              ldi16	r6, 0x4260
 c7 a2 0d              ldi16	r7, 0xda2
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d0 04                 breq8	0x4 <L9>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x1fd
<L9>:
 f2 69                 mov32	q2, q1
 f2 64                 mov32	q1, q0
 c6 60 42              ldi16	r6, 0x4260
 c7 a2 0d              ldi16	r7, 0xda2
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d0 04                 breq8	0x4 <L10>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	csqrtf
		R_AVM_FAR24	.text.csqrtf+0x1f2
<L10>:
 aa                    xor	r6, r6
 c7 80 4b              ldi16	r7, 0x4b80
 f0 7a 04              ldsp32	q2, [sp+0x4]
 ff 02                 fmul
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 c7 80 39              ldi16	r7, 0x3980
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x171
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	sqrtf
 f2 62                 mov32	q0, q2
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x44
 aa                    xor	r6, r6
 c7 80 3e              ldi16	r7, 0x3e80
 f0 7a 04              ldsp32	q2, [sp+0x4]
 ff 02                 fmul
 f2 64                 mov32	q1, q0
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 c7 00 40              ldi16	r7, 0x4000
 f0 7f 10              stsp32	[sp+0x10], q3
 f2 69                 mov32	q2, q1
 f0 7c 04              stsp32	[sp+0x4], q0
 f2 6a                 mov32	q3, q0
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	hypotf
 aa                    xor	r6, r6
 c7 00 3f              ldi16	r7, 0x3f00
 f2 63                 mov32	q0, q3
 ff 02                 fmul
 f0 7e 08              stsp32	[sp+0x8], q2
 f2 69                 mov32	q2, q1
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	fabsf
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f0 7a 08              ldsp32	q2, [sp+0x8]
 ff 00                 fadd
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	sqrtf
 f2 62                 mov32	q0, q2
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f2 69                 mov32	q2, q1
 ff 14                 fcmp
 f1 16                 mov	r2, r6
 f0 7a 04              ldsp32	q2, [sp+0x4]
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	fabsf
 f2 6a                 mov32	q3, q0
 ff 03                 fdiv
 aa                    xor	r6, r6
 c7 00 3f              ldi16	r7, 0x3f00
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f0 0e 02              cmpi.s8	r2, 0x2
 f2 64                 mov32	q1, q0
 fc 56                 cmov.uge	r2, r6
 fc 5f                 cmov.uge	r3, r7
 fc 70                 cmov.uge	r6, r0
 fc 79                 cmov.uge	r7, r1
 f0 78 10              ldsp32	q0, [sp+0x10]
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 f0 7b 04              ldsp32	q3, [sp+0x4]
 e3 00 00 00           callf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	copysignf
 f0 7e 04              stsp32	[sp+0x4], q2
 f2 68                 mov32	q2, q0
 f2 6b                 mov32	q3, q1
 ff 02                 fmul
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f2 62                 mov32	q0, q2
 30                    ldsp16	r4, [sp+0x2]
 f0 6b 08              st32	[r4], q0
 c8 04                 addi.s8	r4, 0x4
 f0 6b c8              st32	[r4], q3
 20                    ldsp16	r4, [sp+0x0]
 f0 6f 14              leave	0x14
 f0 78 04              ldsp32	q0, [sp+0x4]
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x171
 f2 64                 mov32	q1, q0
 f0 78 04              ldsp32	q0, [sp+0x4]
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x171
 aa                    xor	r6, r6
 c7 c0 7f              ldi16	r7, 0x7fc0
 f2 63                 mov32	q0, q3
 e2 00 00 00           jmpf	csqrtf
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.csqrtf+0x1e5
