
math_gamma_special.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 f0 6e 00              enter	0x0
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f0 06 21 15           ldi16	r2, 0x1521
 f0 03 00              ldi8	r3, 0x0
 f0 05 00 01           ldi16	r1, 0x100
 d4 0d                 jmp8	0xd <L2>
<L0>:
 e1 6b 0a              call16	lgammaf
<L1>:
 f0 6b 82              st32	[r1], q2
 f4 a8                 inc16	r0
 f0 0c 20              cmpi.s8	r0, 0x20
 d0 17                 breq8	0x17 <L3>
<L2>:
 f1 20                 mov	r4, r0
 c1 0f                 ldi8	r5, 0xf
 81                    and	r4, r5
 10                    add	r4, r4
 10                    add	r4, r4
 a5                    xor	r5, r5
 f7 69                 add32	q2, q1
 f0 64 88              ldp32	q2, [q2]
 f0 0c 10              cmpi.s8	r0, 0x10
 d8 e1                 bruge8	-0x1f <L0>
 e1 bf 0e              call16	tgammaf
 d4 df                 jmp8	-0x21 <L1>
<L3>:
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 f0 6f 00              leave	0x0

<memset>:
 0c                    mov	r7, r4
 d7 11                 sys	memset
 03                    mov	r4, r7
 ef                    ret

<lgammaf>:
 f0 6e 06              enter	0x6
 f2 62                 mov32	q0, q2
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 07 ff 7f           ldi16	r3, 0x7fff
 f9 40                 and	r2, r0
 f9 64                 and	r3, r1
 c0 01                 ldi8	r4, 0x1
 c5 80 7f              ldi16	r5, 0x7f80
 f0 69 48              cmp32	q1, q2
 d2 09                 brult8	0x9 <L0>
 f2 68                 mov32	q2, q0
 f2 6a                 mov32	q3, q0
 ff 00                 fadd
 f0 6f 06              leave	0x6
<L0>:
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 69 48              cmp32	q1, q2
 da 1f 01              breq16	0x11f <L8>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 48              cmp32	q1, q2
 d1 0c                 brne8	0xc <L2>
<L1>:
 c0 22                 ldi8	r4, 0x22
 f0 f0 04              stm16	[0x104], r4
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 6f 06              leave	0x6
<L2>:
 f0 69 08              cmp32	q0, q2
 d3 35                 brslt8	0x35 <L3>
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f6 2e                 tst16	r6
 da f8 00              breq16	0xf8 <L8>
 aa                    xor	r6, r6
 c7 00 40              ldi16	r7, 0x4000
 f2 66                 mov32	q1, q2
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 f2 69                 mov32	q2, q1
 f6 2e                 tst16	r6
 da e7 00              breq16	0xe7 <L8>
 aa                    xor	r6, r6
 c7 00 37              ldi16	r7, 0x3700
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 db 9e 00              brne16	0x9e <L5>
 e1 74 06              call16	logf
 ff 06                 fneg	q2
 f0 6f 06              leave	0x6
<L3>:
 aa                    xor	r6, r6
 c7 00 b7              ldi16	r7, 0xb700
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 ff 06                 fneg	q2
 ce 01                 cmpi.s8	r6, 0x1
 d1 08                 brne8	0x8 <L4>
 e1 5e 06              call16	logf
 ff 06                 fneg	q2
 f0 6f 06              leave	0x6
<L4>:
 08                    mov	r6, r4
 0d                    mov	r7, r5
 a0                    xor	r4, r4
 c5 00 4b              ldi16	r5, 0x4b00
 f0 69 48              cmp32	q1, q2
 d8 99                 bruge8	-0x67 <L1>
 f2 67                 mov32	q1, q3
 f2 69                 mov32	q2, q1
 ff 13                 ftou32
 ff 11                 u32tof
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 ff 14                 fcmp
 f6 2e                 tst16	r6
 d0 85                 breq8	-0x7b <L1>
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 ff 01                 fsub
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 aa                    xor	r6, r6
 c7 00 3f              ldi16	r7, 0x3f00
 ff 14                 fcmp
 f4 52                 stsp16	[sp+0x4], r6
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 ff 01                 fsub
 f4 12                 ldsp16	r6, [sp+0x4]
 ce 01                 cmpi.s8	r6, 0x1
 2a                    ldsp16	r6, [sp+0x0]
 fd 74                 cmov.sge	r6, r4
 fd 7d                 cmov.sge	r7, r5
 02                    mov	r4, r6
 07                    mov	r5, r7
 ff 02                 fmul
 ff 15 06 b5 c0 19 bb 03 34 d6 3c 72 54 43 be 5a ce 4f 3f 33 8d d2 bf 00 00 80 3f      fpoly	6, -0.00234608096, 0.026147848, -0.190751821, 0.811742424, -1.64493406, 1.0
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 02                    mov	r4, r6
 07                    mov	r5, r7
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 ff 02                 fmul
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 aa                    xor	r6, r6
 c7 e0 c0              ldi16	r7, 0xc0e0
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 f2 69                 mov32	q2, q1
 ce 01                 cmpi.s8	r6, 0x1
 d1 42                 brne8	0x42 <L7>
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 e1 9c 01              call16	avm_gamma_reflection_small
 e1 dc 05              call16	logf
 f0 6f 06              leave	0x6
<L5>:
 aa                    xor	r6, r6
 c7 00 41              ldi16	r7, 0x4100
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d1 08                 brne8	0x8 <L6>
 d5 33                 call8	avm_gamma_positive_small
 e1 ca 05              call16	logf
 f0 6f 06              leave	0x6
<L6>:
 c4 8e af              ldi16	r4, 0xaf8e
 c5 44 7c              ldi16	r5, 0x7c44
 f0 69 08              cmp32	q0, q2
 dd 06 ff              bruge16	-0xfa <L1>
 f2 68                 mov32	q2, q0
 e1 eb 00              call16	avm_lgamma_stirling
 09                    mov	r6, r5
 1a                    add	r6, r6
 c7 00 ff              ldi16	r7, 0xff00
 ae                    xor	r7, r6
 08                    mov	r6, r4
 9b                    or	r6, r7
 f6 2e                 tst16	r6
 d1 0d                 brne8	0xd <L8>
 c2 22                 ldi8	r6, 0x22
 f0 f8 04              stm16	[0x104], r6
 f0 6f 06              leave	0x6
<L7>:
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 e1 82 02              call16	avm_lgamma_reflection_large
<L8>:
 f0 6f 06              leave	0x6

<avm_gamma_positive_small>:
 f0 6e 00              enter	0x0
 f2 62                 mov32	q0, q2
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d1 40                 brne8	0x40 <L0>
 ff 15 07 23 77 16 bd 49 d6 26 3e ac 19 ab be f6 2f e1 3e 9d 4b fa be dd a9 d2 3e 2a c4 13 bf  fpoly	7, -0.0367347114, 0.162926808, -0.334180236, 0.439819038, -0.488858134, 0.411452204, -0.577211976
 f2 66                 mov32	q1, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6a                 mov32	q3, q0
 ff 01                 fsub
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 f2 6b                 mov32	q3, q1
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 f2 6a                 mov32	q3, q0
 ff 03                 fdiv
 f0 6f 00              leave	0x0
<L0>:
 aa                    xor	r6, r6
 c7 00 40              ldi16	r7, 0x4000
 ff 14                 fcmp
 f2 42                 sub	r2, r2
 f0 07 80 3f           ldi16	r3, 0x3f80
 ce 02                 cmpi.s8	r6, 0x2
 d8 1e                 bruge8	0x1e <L2>
<L1>:
 f2 68                 mov32	q2, q0
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 ff 00                 fadd
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 f2 68                 mov32	q2, q0
 aa                    xor	r6, r6
 c7 00 40              ldi16	r7, 0x4000
 ff 14                 fcmp
 ce 02                 cmpi.s8	r6, 0x2
 d2 e2                 brult8	-0x1e <L1>
<L2>:
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 f2 68                 mov32	q2, q0
 ff 00                 fadd
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6a                 mov32	q3, q0
 ff 01                 fsub
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 15 07 23 77 16 bd 49 d6 26 3e ac 19 ab be f6 2f e1 3e 9d 4b fa be dd a9 d2 3e 2a c4 13 bf  fpoly	7, -0.0367347114, 0.162926808, -0.334180236, 0.439819038, -0.488858134, 0.411452204, -0.577211976
 f2 62                 mov32	q0, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f0 6f 00              leave	0x0

<avm_lgamma_stirling>:
 f0 6e 0e              enter	0xe
 f2 66                 mov32	q1, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6b                 mov32	q3, q1
 ff 03                 fdiv
 f4 68                 stsp16	[sp+0xa], r4
 f4 71                 stsp16	[sp+0xc], r5
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 02                 fmul
 ff 15 03 01 0d 50 3a 61 0b 36 bb ab aa aa 3d  fpoly	3, 7.93650805E-4, -0.00277777785, 0.0833333358
 f4 58                 stsp16	[sp+0x6], r4
 f4 61                 stsp16	[sp+0x8], r5
 aa                    xor	r6, r6
 c7 00 bf              ldi16	r7, 0xbf00
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 70                    stsp16	[sp+0x2], r4
 f4 51                 stsp16	[sp+0x4], r5
 c7 80 7b              ldi16	r7, 0x7b80
 f2 69                 mov32	q2, q1
 ff 14                 fcmp
 5a                    stsp16	[sp+0x0], r6
 e1 8d 04              call16	logf
 f2 62                 mov32	q0, q2
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 d2 0d                 brult8	0xd <L0>
 30                    ldsp16	r4, [sp+0x2]
 f4 11                 ldsp16	r5, [sp+0x4]
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 d4 15                 jmp8	0x15 <L1>
<L0>:
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 f2 68                 mov32	q2, q0
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 30                    ldsp16	r4, [sp+0x2]
 f4 11                 ldsp16	r5, [sp+0x4]
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 00 bf              ldi16	r7, 0xbf00
 ff 00                 fadd
<L1>:
 f2 66                 mov32	q1, q2
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 1a                 ldsp16	r6, [sp+0x6]
 f4 23                 ldsp16	r7, [sp+0x8]
 ff 02                 fmul
 f2 62                 mov32	q0, q2
 c6 8e 3f              ldi16	r6, 0x3f8e
 c7 6b 3f              ldi16	r7, 0x3f6b
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 00                 fadd
 f0 6f 0e              leave	0xe

<avm_gamma_reflection_small>:
 f0 6e 04              enter	0x4
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 f2 62                 mov32	q0, q2
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d1 42                 brne8	0x42 <L0>
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 66                 mov32	q1, q2
 f2 6a                 mov32	q3, q0
 ff 01                 fsub
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 15 07 23 77 16 bd 49 d6 26 3e ac 19 ab be f6 2f e1 3e 9d 4b fa be dd a9 d2 3e 2a c4 13 bf  fpoly	7, -0.0367347114, 0.162926808, -0.334180236, 0.439819038, -0.488858134, 0.411452204, -0.577211976
 f2 62                 mov32	q0, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 f2 6b                 mov32	q3, q1
 ff 00                 fadd
 e0 c4 00              jmp16	196 <L4>
<L0>:
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 f2 66                 mov32	q1, q2
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 d1 3f                 brne8	0x3f <L1>
 ff 15 07 23 77 16 bd 49 d6 26 3e ac 19 ab be f6 2f e1 3e 9d 4b fa be dd a9 d2 3e 2a c4 13 bf  fpoly	7, -0.0367347114, 0.162926808, -0.334180236, 0.439819038, -0.488858134, 0.411452204, -0.577211976
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 f2 6b                 mov32	q3, q1
 ff 03                 fdiv
 d4 77                 jmp8	0x77 <L4>
<L1>:
 aa                    xor	r6, r6
 c7 00 40              ldi16	r7, 0x4000
 ff 14                 fcmp
 f2 30                 sub	r0, r0
 f0 05 80 3f           ldi16	r1, 0x3f80
 ce 02                 cmpi.s8	r6, 0x2
 d8 1e                 bruge8	0x1e <L3>
<L2>:
 f2 69                 mov32	q2, q1
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 ff 00                 fadd
 f2 66                 mov32	q1, q2
 f2 68                 mov32	q2, q0
 f2 6b                 mov32	q3, q1
 ff 02                 fmul
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 aa                    xor	r6, r6
 c7 00 40              ldi16	r7, 0x4000
 ff 14                 fcmp
 ce 02                 cmpi.s8	r6, 0x2
 d2 e2                 brult8	-0x1e <L2>
<L3>:
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 f2 66                 mov32	q1, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 15 07 23 77 16 bd 49 d6 26 3e ac 19 ab be f6 2f e1 3e 9d 4b fa be dd a9 d2 3e 2a c4 13 bf  fpoly	7, -0.0367347114, 0.162926808, -0.334180236, 0.439819038, -0.488858134, 0.411452204, -0.577211976
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 02                 fmul
<L4>:
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 ff 03                 fdiv
 f2 6a                 mov32	q3, q0
 ff 03                 fdiv
 f0 6f 04              leave	0x4

<avm_lgamma_reflection_large>:
 f0 6e 10              enter	0x10
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 aa                    xor	r6, r6
 c7 80 3f              ldi16	r7, 0x3f80
 ff 00                 fadd
 f2 62                 mov32	q0, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f2 6a                 mov32	q3, q0
 ff 03                 fdiv
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 e1 f9 02              call16	logf
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f2 69                 mov32	q2, q1
 ff 15 03 01 0d 50 3a 61 0b 36 bb ab aa aa 3d  fpoly	3, 7.93650805E-4, -0.00277777785, 0.0833333358
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f2 68                 mov32	q2, q0
 e1 dd 02              call16	logf
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 aa                    xor	r6, r6
 c7 00 bf              ldi16	r7, 0xbf00
 f2 68                 mov32	q2, q0
 ff 00                 fadd
 f2 66                 mov32	q1, q2
 c7 80 7b              ldi16	r7, 0x7b80
 f2 68                 mov32	q2, q0
 ff 14                 fcmp
 ce 02                 cmpi.s8	r6, 0x2
 d2 0e                 brult8	0xe <L0>
 f2 69                 mov32	q2, q1
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 ff 02                 fmul
 f2 6a                 mov32	q3, q0
 ff 01                 fsub
 d4 16                 jmp8	0x16 <L1>
<L0>:
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 aa                    xor	r6, r6
 c7 00 bf              ldi16	r7, 0xbf00
 ff 00                 fadd
<L1>:
 f2 62                 mov32	q0, q2
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 22                 ldsp16	r6, [sp+0x8]
 f4 2b                 ldsp16	r7, [sp+0xa]
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 c6 8e 3f              ldi16	r6, 0x3f8e
 c7 6b 3f              ldi16	r7, 0x3f6b
 f2 68                 mov32	q2, q0
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 ff 06                 fneg	q2
 ff 01                 fsub
 f0 6f 10              leave	0x10

<tgammaf>:
 f0 6e 0c              enter	0xc
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff 7f              ldi16	r7, 0x7fff
 88                    and	r6, r4
 8d                    and	r7, r5
 f0 00 01              ldi8	r0, 0x1
 f0 05 80 7f           ldi16	r1, 0x7f80
 f0 69 c0              cmp32	q3, q0
 d2 07                 brult8	0x7 <L0>
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 00                 fadd
 f0 6f 0c              leave	0xc
<L0>:
 f2 30                 sub	r0, r0
 f0 05 80 7f           ldi16	r1, 0x7f80
 f0 69 80              cmp32	q2, q0
 da 55 01              breq16	0x155 <L11>
 f2 30                 sub	r0, r0
 f0 05 80 ff           ldi16	r1, 0xff80
 f0 69 80              cmp32	q2, q0
 d1 0c                 brne8	0xc <L2>
<L1>:
 c0 21                 ldi8	r4, 0x21
 f0 f0 04              stm16	[0x104], r4
 a0                    xor	r4, r4
 c5 c0 7f              ldi16	r5, 0x7fc0
 f0 6f 0c              leave	0xc
<L2>:
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d0 2e                 breq8	0x2e <L4>
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 07 ff 36           ldi16	r3, 0x36ff
 f0 69 4c              cmp32	q1, q3
 d2 2e                 brult8	0x2e <L5>
 f2 30                 sub	r0, r0
 f0 05 80 3f           ldi16	r1, 0x3f80
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 03                 fdiv
 09                    mov	r6, r5
 1a                    add	r6, r6
 c7 00 ff              ldi16	r7, 0xff00
 ae                    xor	r7, r6
 08                    mov	r6, r4
 9b                    or	r6, r7
 f6 2e                 tst16	r6
 db 0f 01              brne16	0x10f <L11>
<L3>:
 c2 22                 ldi8	r6, 0x22
 f0 f8 04              stm16	[0x104], r6
 f0 6f 0c              leave	0xc
<L4>:
 c2 22                 ldi8	r6, 0x22
 f0 f8 04              stm16	[0x104], r6
 c6 80 7f              ldi16	r6, 0x7f80
 99                    or	r6, r5
 06                    mov	r5, r6
 f0 6f 0c              leave	0xc
<L5>:
 f0 69 80              cmp32	q2, q0
 d3 13                 brslt8	0x13 <L6>
 aa                    xor	r6, r6
 c7 00 41              ldi16	r7, 0x4100
 f2 62                 mov32	q0, q2
 ff 14                 fcmp
 ce ff                 cmpi.s8	r6, -0x1
 db ae 00              brne16	0xae <L7>
 e1 43 fc              call16	avm_gamma_positive_small
 f0 6f 0c              leave	0xc
<L6>:
 f2 30                 sub	r0, r0
 f0 05 00 4b           ldi16	r1, 0x4b00
 f0 69 c0              cmp32	q3, q0
 d8 8d                 bruge8	-0x73 <L1>
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f2 66                 mov32	q1, q2
 ff 05                 fneg	q1
 f2 69                 mov32	q2, q1
 ff 13                 ftou32
 f4 60                 stsp16	[sp+0x8], r4
 ff 11                 u32tof
 f2 62                 mov32	q0, q2
 f2 69                 mov32	q2, q1
 f2 6a                 mov32	q3, q0
 ff 14                 fcmp
 f6 2e                 tst16	r6
 da 72 ff              breq16	-0x8e <L1>
 f0 38 04              stsp16	[sp+0x4], r0
 f0 39 06              stsp16	[sp+0x6], r1
 aa                    xor	r6, r6
 c7 2c c2              ldi16	r7, 0xc22c
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 ff 14                 fcmp
 c4 ff ff              ldi16	r4, 0xffff
 f0 30 08              ldsp16	r0, [sp+0x8]
 f9 82                 xor	r4, r0
 fa 3f                 lsl16i	r4, 0xf
 04                    mov	r5, r4
 a0                    xor	r4, r4
 ce 01                 cmpi.s8	r6, 0x1
 d3 8f                 brslt8	-0x71 <L3>
 f4 69                 stsp16	[sp+0xa], r5
 f2 61                 mov32	q0, q1
 f2 68                 mov32	q2, q0
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 ff 01                 fsub
 f2 66                 mov32	q1, q2
 aa                    xor	r6, r6
 c7 00 3f              ldi16	r7, 0x3f00
 ff 14                 fcmp
 f4 52                 stsp16	[sp+0x4], r6
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 f4 12                 ldsp16	r6, [sp+0x4]
 ce 01                 cmpi.s8	r6, 0x1
 fd 54                 cmov.sge	r2, r4
 fd 5d                 cmov.sge	r3, r5
 f2 69                 mov32	q2, q1
 f2 6b                 mov32	q3, q1
 ff 02                 fmul
 ff 15 06 b5 c0 19 bb 03 34 d6 3c 72 54 43 be 5a ce 4f 3f 33 8d d2 bf 00 00 80 3f      fpoly	6, -0.00234608096, 0.026147848, -0.190751821, 0.811742424, -1.64493406, 1.0
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 69                 mov32	q2, q1
 ff 02                 fmul
 f2 66                 mov32	q1, q2
 aa                    xor	r6, r6
 c7 e0 c0              ldi16	r7, 0xc0e0
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 ff 14                 fcmp
 f2 68                 mov32	q2, q0
 ce 01                 cmpi.s8	r6, 0x1
 d1 2d                 brne8	0x2d <L9>
 f2 6b                 mov32	q3, q1
 e1 f1 fc              call16	avm_gamma_reflection_small
 d4 37                 jmp8	0x37 <L10>
<L7>:
 c6 10 29              ldi16	r6, 0x2910
 c7 0c 42              ldi16	r7, 0x420c
 f0 69 0c              cmp32	q0, q3
 d8 0f                 bruge8	0xf <L8>
 e1 59 fc              call16	avm_lgamma_stirling
 d5 2d                 call8	__avm_expf_noerrno
 c6 80 7f              ldi16	r6, 0x7f80
 a9                    xor	r6, r5
 0c                    mov	r7, r4
 9e                    or	r7, r6
 f6 2f                 tst16	r7
 d1 20                 brne8	0x20 <L11>
<L8>:
 c0 22                 ldi8	r4, 0x22
 f0 f0 04              stm16	[0x104], r4
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 6f 0c              leave	0xc
<L9>:
 f2 6b                 mov32	q3, q1
 e1 ec fd              call16	avm_lgamma_reflection_large
 d5 10                 call8	__avm_expf_noerrno
 c2 7f                 ldi8	r6, 0x7f
 39                    cmp	r6, r5
 d2 05                 brult8	0x5 <L10>
 c2 22                 ldi8	r6, 0x22
 f0 f8 04              stm16	[0x104], r6
<L10>:
 f4 2b                 ldsp16	r7, [sp+0xa]
 97                    or	r5, r7
<L11>:
 f0 6f 0c              leave	0xc

<__avm_expf_noerrno>:
 f0 6e 02              enter	0x2
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 05 ff 7f           ldi16	r1, 0x7fff
 f9 10                 and	r0, r4
 f9 34                 and	r1, r5
 c6 80 7f              ldi16	r6, 0x7f80
 f5 0e                 cmp	r1, r6
 d2 1f                 brult8	0x1f <L0>
 aa                    xor	r6, r6
 c7 80 7f              ldi16	r7, 0x7f80
 f0 69 0c              cmp32	q0, q3
 d1 47                 brne8	0x47 <L2>
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 05 ff ff           ldi16	r1, 0xffff
 f0 69 08              cmp32	q0, q2
 fd 34                 cmov.slt	r6, r4
 fd 3d                 cmov.slt	r7, r5
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 6f 02              leave	0x2
<L0>:
 cd 00                 cmpi.s8	r5, 0x0
 d3 12                 brslt8	0x12 <L1>
 c6 17 72              ldi16	r6, 0x7217
 c7 b1 42              ldi16	r7, 0x42b1
 f0 69 c0              cmp32	q3, q0
 d8 07                 bruge8	0x7 <L1>
 a0                    xor	r4, r4
 c5 80 7f              ldi16	r5, 0x7f80
 f0 6f 02              leave	0x2
<L1>:
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff ff              ldi16	r7, 0xffff
 f0 69 c8              cmp32	q3, q2
 d3 17                 brslt8	0x17 <L3>
 c6 b5 f1              ldi16	r6, 0xf1b5
 c7 cf 42              ldi16	r7, 0x42cf
 f0 69 c0              cmp32	q3, q0
 d8 0c                 bruge8	0xc <L3>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 6f 02              leave	0x2
<L2>:
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 00                 fadd
 f0 6f 02              leave	0x2
<L3>:
 c6 3b aa              ldi16	r6, 0xaa3b
 c7 b8 3f              ldi16	r7, 0x3fb8
 f2 66                 mov32	q1, q2
 ff 02                 fmul
 c6 18 72              ldi16	r6, 0x7218
 c7 b1 3e              ldi16	r7, 0x3eb1
 f0 69 c0              cmp32	q3, q0
 d8 51                 bruge8	0x51 <L4>
 f1 2b                 mov	r6, r3
 fa 9f                 lsr16i	r6, 0xf
 c7 00 3f              ldi16	r7, 0x3f00
 f0 04 00 bf           ldi16	r0, 0xbf00
 8a                    tst8	r6
 fb 78                 cmov.ne	r7, r0
 aa                    xor	r6, r6
 f2 62                 mov32	q0, q2
 ff 00                 fadd
 ff 0e                 ftos16
 50                    stsp16	[sp+0x0], r4
 ff 0c                 s16tof
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f2 68                 mov32	q2, q0
 ff 01                 fsub
 2f                    ldsp16	r7, [sp+0x0]
 ff 15 05 66 01 1d 3c 23 fe 64 3d bc 01 76 3e 96 70 31 3f 00 00 80 3f  fpoly	5, 0.00958285294, 0.0559064262, 0.240240991, 0.693124175, 1.0
 cf 83                 cmpi.s8	r7, -0x7d
 d9 2f                 brsge8	0x2f <L5>
 fa 67                 lsl16i	r7, 0x7
 c6 00 32              ldi16	r6, 0x3200
 1b                    add	r6, r7
 f1 0e                 mov	r1, r6
 f2 30                 sub	r0, r0
 f7 62                 add32	q0, q2
 aa                    xor	r6, r6
 c7 80 0d              ldi16	r7, 0xd80
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 f0 6f 02              leave	0x2
<L4>:
 ff 15 05 66 01 1d 3c 23 fe 64 3d bc 01 76 3e 96 70 31 3f 00 00 80 3f  fpoly	5, 0.00958285294, 0.0559064262, 0.240240991, 0.693124175, 1.0
 af                    xor	r7, r7
<L5>:
 fa 67                 lsl16i	r7, 0x7
 aa                    xor	r6, r6
 f7 6e                 add32	q3, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 6f 02              leave	0x2

<logf>:
 f0 6e 04              enter	0x4
 aa                    xor	r6, r6
 c7 80 80              ldi16	r7, 0x8080
 f2 62                 mov32	q0, q2
 f7 63                 add32	q0, q3
 f0 69 c0              cmp32	q3, q0
 dd 80 00              bruge16	0x80 <L2>
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 01 7f              ldi8	r1, 0x7f
 f0 69 08              cmp32	q0, q2
 d2 0b                 brult8	0xb <L0>
 aa                    xor	r6, r6
 c7 00 4c              ldi16	r7, 0x4c00
 ff 02                 fmul
 c6 68 ff              ldi16	r6, 0xff68
 d4 03                 jmp8	0x3 <L1>
<L0>:
 c6 81 ff              ldi16	r6, 0xff81
<L1>:
 f9 10                 and	r0, r4
 f9 34                 and	r1, r5
 f0 06 20 fb           ldi16	r2, 0xfb20
 f0 03 4a              ldi8	r3, 0x4a
 f7 64                 add32	q1, q0
 c3 80                 ldi8	r7, 0x80
 f9 ec                 and	r7, r3
 f9 3d                 or	r1, r7
 01                    mov	r4, r5
 fa 77                 lsr16i	r4, 0x7
 12                    add	r4, r6
 f1 2b                 mov	r6, r3
 fa 97                 lsr16i	r6, 0x7
 18                    add	r6, r4
 5a                    stsp16	[sp+0x0], r6
 a0                    xor	r4, r4
 c5 80 3f              ldi16	r5, 0x3f80
 f9 82                 xor	r4, r0
 f9 a6                 xor	r5, r1
 aa                    xor	r6, r6
 c7 80 bf              ldi16	r7, 0xbf80
 ff 00                 fadd
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 15 07 a7 65 34 3e a3 bd 8a be 49 17 97 3e 10 e7 b7 be 96 17 f6 3e 8e ab 38 bf 46 aa b8 3f  fpoly	7, 0.176169023, -0.270978063, 0.295099527, -0.359184742, 0.480648696, -0.721367717, 1.44269633
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 20                    ldsp16	r4, [sp+0x0]
 ff 0c                 s16tof
 f2 62                 mov32	q0, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f2 6a                 mov32	q3, q0
 ff 00                 fadd
 c6 18 72              ldi16	r6, 0x7218
 c7 31 3f              ldi16	r7, 0x3f31
 ff 02                 fmul
 f0 6f 04              leave	0x4
<L2>:
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff 7f              ldi16	r7, 0x7fff
 88                    and	r6, r4
 8d                    and	r7, r5
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d0 14                 breq8	0x14 <L3>
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 05 ff ff           ldi16	r1, 0xffff
 f0 69 08              cmp32	q0, q2
 d9 13                 brsge8	0x13 <L4>
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 00                 fadd
 f0 6f 04              leave	0x4
<L3>:
 c0 22                 ldi8	r4, 0x22
 f0 f0 04              stm16	[0x104], r4
 a0                    xor	r4, r4
 c5 80 ff              ldi16	r5, 0xff80
 f0 6f 04              leave	0x4
<L4>:
 f2 30                 sub	r0, r0
 f0 05 80 7f           ldi16	r1, 0x7f80
 f0 69 0c              cmp32	q0, q3
 d8 08                 bruge8	0x8 <L5>
 c6 c0 7f              ldi16	r6, 0x7fc0
 99                    or	r6, r5
 06                    mov	r5, r6
 f0 6f 04              leave	0x4
<L5>:
 c2 21                 ldi8	r6, 0x21
 f0 f8 04              stm16	[0x104], r6
 c6 c0 7f              ldi16	r6, 0x7fc0
 99                    or	r6, r5
 06                    mov	r5, r6
 f0 6f 04              leave	0x4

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
