
stdlib_atoll.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 f0 6e 04              enter	0x4
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 a0                    xor	r4, r4
 d7 01                 sys	debug_break
 c5 00 0b              ldi16	r5, 0xb00
 c6 00 01              ldi16	r6, 0x100
 0c                    mov	r7, r4
 f2 64                 mov32	q1, q0
<L0>:
 5f                    stsp16	[sp+0x0], r7
 a0                    xor	r4, r4
<L1>:
 70                    stsp16	[sp+0x2], r4
 11                    add	r4, r5
 60                    ld16	r4, [r4]
 06                    mov	r5, r6
 f7 2e                 ld16	r6, [r5+]
 4d                    ld8u	r7, [r5]
 eb                    callp	q3
 f7 63                 add32	q0, q3
 c6 00 01              ldi16	r6, 0x100
 f7 66                 add32	q1, q2
 f0 69 48              cmp32	q1, q2
 f8 14                 cset.ult	r4
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 30                    ldsp16	r4, [sp+0x2]
 c5 00 0b              ldi16	r5, 0xb00
 c8 02                 addi.s8	r4, 0x2
 cc 10                 cmpi.s8	r4, 0x10
 d1 df                 brne8	-0x21 <L1>
 2f                    ldsp16	r7, [sp+0x0]
 f4 af                 inc16	r7
 cf 10                 cmpi.s8	r7, 0x10
 d1 d6                 brne8	-0x2a <L0>
 c4 03 01              ldi16	r4, 0x103
 f0 6b 48              st32	[r4], q1
 c4 07 01              ldi16	r4, 0x107
 f0 6b 08              st32	[r4], q0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 f0 6f 04              leave	0x4

<atoll>:
 f0 6e 1e              enter	0x1e
 f1 04                 mov	r0, r4
<L0>:
 f1 08                 mov	r1, r0
 f0 6c 81              ld8u	r4, [r0+]
 e1 99 01              call16	isspace
 f6 2c                 tst16	r4
 d1 f4                 brne8	-0xc <L0>
 ed c2 20              ld8u	r6, [r1+0]
 ce 2b                 cmpi.s8	r6, 0x2b
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 c3 01                 ldi8	r7, 0x1
 d0 12                 breq8	0x12 <L1>
 ce 2d                 cmpi.s8	r6, 0x2d
 d1 21                 brne8	0x21 <L2>
 aa                    xor	r6, r6
 c7 00 80              ldi16	r7, 0x8000
 f1 08                 mov	r1, r0
 a0                    xor	r4, r4
 f0 3c 12              stsp16	[sp+0x12], r4
 f2 69                 mov32	q2, q1
 d4 22                 jmp8	0x22 <L3>
<L1>:
 f0 3f 12              stsp16	[sp+0x12], r7
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff 7f              ldi16	r7, 0x7fff
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 f1 08                 mov	r1, r0
 d4 0f                 jmp8	0xf <L3>
<L2>:
 f0 3f 12              stsp16	[sp+0x12], r7
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff 7f              ldi16	r7, 0x7fff
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
<L3>:
 f0 7e 14              stsp32	[sp+0x14], q2
 d6 f8                 adjsp	-0x8
 f0 02 0a              ldi8	r2, 0xa
 f2 4b                 sub	r3, r3
 f0 3a 00              stsp16	[sp+0x0], r2
 f0 3b 02              stsp16	[sp+0x2], r3
 f2 42                 sub	r2, r2
 f0 3a 04              stsp16	[sp+0x4], r2
 f0 3b 06              stsp16	[sp+0x6], r3
 f0 7f 20              stsp32	[sp+0x20], q3
 e1 f2 0b              call16	__avm_umoddi3
 d6 08                 adjsp	0x8
 f0 7e 08              stsp32	[sp+0x8], q2
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 3a 00              stsp16	[sp+0x0], r2
 f0 7f 0c              stsp32	[sp+0xc], q3
 d4 0b                 jmp8	0xb <L6>
<L4>:
 f1 14                 mov	r2, r4
<L5>:
 f0 31 1c              ldsp16	r1, [sp+0x1c]
 20                    ldsp16	r4, [sp+0x0]
 f4 b4                 dec16	r4
 50                    stsp16	[sp+0x0], r4
 f4 a9                 inc16	r1
<L6>:
 ed a2 20              ld8u	r5, [r1+0]
 01                    mov	r4, r5
 c8 d0                 addi.s8	r4, -0x30
 90                    zext8	r4
 cc 0a                 cmpi.s8	r4, 0xa
 d8 04                 bruge8	0x4 <L7>
 c9 d0                 addi.s8	r5, -0x30
 d4 19                 jmp8	0x19 <L8>
<L7>:
 01                    mov	r4, r5
 c8 9f                 addi.s8	r4, -0x61
 90                    zext8	r4
 cc 1a                 cmpi.s8	r4, 0x1a
 dc b9 00              brult16	0xb9 <L11>
 01                    mov	r4, r5
 c8 bf                 addi.s8	r4, -0x41
 90                    zext8	r4
 cc 1a                 cmpi.s8	r4, 0x1a
 dd b0 00              bruge16	0xb0 <L11>
 c9 c9                 addi.s8	r5, -0x37
 cd 0a                 cmpi.s8	r5, 0xa
 dd a9 00              bruge16	0xa9 <L11>
<L8>:
 75                    stsp16	[sp+0x2], r5
 f0 39 1c              stsp16	[sp+0x1c], r1
 f0 3a 10              stsp16	[sp+0x10], r2
 c4 cc cc              ldi16	r4, 0xcccc
 c5 cc cc              ldi16	r5, 0xcccc
 f0 69 8c              cmp32	q2, q3
 f8 14                 cset.ult	r4
 f0 04 cc cc           ldi16	r0, 0xcccc
 f0 05 cc 0c           ldi16	r1, 0xccc
 f0 79 0c              ldsp32	q1, [sp+0xc]
 f0 69 04              cmp32	q0, q1
 f8 15                 cset.ult	r5
 fb 2c                 cmov.eq	r5, r4
 c0 01                 ldi8	r4, 0x1
 85                    tst8	r5
 d1 a4                 brne8	-0x5c <L4>
 f0 7f 04              stsp32	[sp+0x4], q3
 02                    mov	r4, r6
 07                    mov	r5, r7
 c6 cc cc              ldi16	r6, 0xcccc
 c7 cc cc              ldi16	r7, 0xcccc
 a2                    xor	r4, r6
 a7                    xor	r5, r7
 f9 42                 xor	r2, r0
 f9 66                 xor	r3, r1
 f9 51                 or	r2, r4
 f9 75                 or	r3, r5
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 48              cmp32	q1, q2
 f0 30 02              ldsp16	r0, [sp+0x2]
 d1 1e                 brne8	0x1e <L9>
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f5 28                 cmp	r6, r0
 d8 17                 bruge8	0x17 <L9>
 f0 02 01              ldi8	r2, 0x1
 c6 cc cc              ldi16	r6, 0xcccc
 c7 cc cc              ldi16	r7, 0xcccc
 f0 04 cc cc           ldi16	r0, 0xcccc
 f0 05 cc 0c           ldi16	r1, 0xccc
 f0 7c 0c              stsp32	[sp+0xc], q0
 e0 69 ff              jmp16	-151 <L5>
<L9>:
 f0 36 10              ldsp16	r6, [sp+0x10]
 f6 2e                 tst16	r6
 d0 09                 breq8	0x9 <L10>
 f0 02 01              ldi8	r2, 0x1
 f0 7b 04              ldsp32	q3, [sp+0x4]
 e0 59 ff              jmp16	-167 <L5>
<L10>:
 d6 f8                 adjsp	-0x8
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 c0 0a                 ldi8	r4, 0xa
 a5                    xor	r5, r5
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 f0 7b 14              ldsp32	q3, [sp+0x14]
 e1 9e 0a              call16	__avm_muldi3
 d6 08                 adjsp	0x8
 f2 66                 mov32	q1, q2
 f0 7f 0c              stsp32	[sp+0xc], q3
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6d                 add32	q3, q1
 f0 69 c4              cmp32	q3, q1
 f8 14                 cset.ult	r4
 a5                    xor	r5, r5
 f0 78 0c              ldsp32	q0, [sp+0xc]
 f7 68                 add32	q2, q0
 f0 7e 0c              stsp32	[sp+0xc], q2
 f2 42                 sub	r2, r2
 e0 26 ff              jmp16	-218 <L5>
<L11>:
 20                    ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 d0 16                 breq8	0x16 <L12>
 f6 2a                 tst16	r2
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 78 0c              ldsp32	q0, [sp+0xc]
 d0 11                 breq8	0x11 <L13>
 c0 22                 ldi8	r4, 0x22
 f0 f0 0b              stm16	[0x10b], r4
 f0 7a 14              ldsp32	q2, [sp+0x14]
 f0 78 18              ldsp32	q0, [sp+0x18]
 d4 04                 jmp8	0x4 <L13>
<L12>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f2 62                 mov32	q0, q2
<L13>:
 f0 7c 0c              stsp32	[sp+0xc], q0
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f2 67                 mov32	q1, q3
 f7 76                 sub32	q1, q2
 f0 30 12              ldsp16	r0, [sp+0x12]
 f4 a0                 tst8	r0
 fb 54                 cmov.ne	r2, r4
 fb 5d                 cmov.ne	r3, r5
 f0 69 8c              cmp32	q2, q3
 f8 0c                 cset.ne	r4
 a5                    xor	r5, r5
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f7 68                 add32	q2, q0
 f7 7e                 sub32	q3, q2
 f0 34 12              ldsp16	r4, [sp+0x12]
 80                    tst8	r4
 fb 70                 cmov.ne	r6, r0
 fb 79                 cmov.ne	r7, r1
 f2 69                 mov32	q2, q1
 f0 6f 1e              leave	0x1e

<isspace>:
 cc 20                 cmpi.s8	r4, 0x20
 f8 05                 cset.eq	r5
 c8 f7                 addi.s8	r4, -0x9
 cc 05                 cmpi.s8	r4, 0x5
 f8 14                 cset.ult	r4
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

<__avm_muldi3>:
 f0 6e 24              enter	0x24
 f0 30 2f              ldsp16	r0, [sp+0x2f]
 f0 31 31              ldsp16	r1, [sp+0x31]
 f0 32 33              ldsp16	r2, [sp+0x33]
 f0 33 35              ldsp16	r3, [sp+0x35]
 f0 3e 14              stsp16	[sp+0x14], r6
 f0 3f 16              stsp16	[sp+0x16], r7
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 3d 12              stsp16	[sp+0x12], r5
 f0 3a 20              stsp16	[sp+0x20], r2
 f0 3b 22              stsp16	[sp+0x22], r3
 f0 38 1c              stsp16	[sp+0x1c], r0
 f0 39 1e              stsp16	[sp+0x1e], r1
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 00 04              ldi8	r0, 0x4
 f0 11 08              leasp	r1, 0x8
<L0>:
 f4 58                 stsp16	[sp+0x6], r4
 10                    add	r4, r4
 f0 15 10              leasp	r5, 0x10
 14                    add	r5, r4
 f0 16 1c              leasp	r6, 0x1c
 61                    ld16	r4, [r5]
 70                    stsp16	[sp+0x2], r4
 f0 39 18              stsp16	[sp+0x18], r1
 f0 38 1a              stsp16	[sp+0x1a], r0
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
<L1>:
 f7 34                 ld16	r4, [r6+]
 5a                    stsp16	[sp+0x0], r6
 35                    ldsp16	r5, [sp+0x2]
 e1 2d ff              call16	__avm_umulhisi3
 ed d2 20              ld16	r6, [r1+0]
 af                    xor	r7, r7
 f7 6d                 add32	q3, q1
 f7 6e                 add32	q3, q2
 f0 6d d3              st16	[r1+], r6
 f1 17                 mov	r2, r7
 f2 4b                 sub	r3, r3
 2a                    ldsp16	r6, [sp+0x0]
 f4 b0                 dec16	r0
 f6 28                 tst16	r0
 d1 e3                 brne8	-0x1d <L1>
 f0 31 18              ldsp16	r1, [sp+0x18]
 f0 09 02              addi.s8	r1, 0x2
 f0 30 1a              ldsp16	r0, [sp+0x1a]
 f4 b0                 dec16	r0
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 ac                 inc16	r4
 cc 04                 cmpi.s8	r4, 0x4
 d1 ba                 brne8	-0x46 <L0>
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 3b                 ldsp16	r7, [sp+0xe]
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 6f 24              leave	0x24

<__avm_umoddi3>:
 f0 6e 1e              enter	0x1e
 f0 7e 16              stsp32	[sp+0x16], q2
 f0 30 2d              ldsp16	r0, [sp+0x2d]
 f0 31 2f              ldsp16	r1, [sp+0x2f]
 f0 34 29              ldsp16	r4, [sp+0x29]
 f0 35 2b              ldsp16	r5, [sp+0x2b]
 f0 7e 08              stsp32	[sp+0x8], q2
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f0 69 84              cmp32	q2, q1
 f0 7a 16              ldsp32	q2, [sp+0x16]
 d1 08                 brne8	0x8 <L0>
 f0 69 04              cmp32	q0, q1
 d1 03                 brne8	0x3 <L0>
 f0 6f 1e              leave	0x1e
<L0>:
 f0 02 40              ldi8	r2, 0x40
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 7e 04              stsp32	[sp+0x4], q2
 f0 7e 1a              stsp32	[sp+0x1a], q2
 f0 7c 12              stsp32	[sp+0x12], q0
 d4 11                 jmp8	0x11 <L3>
<L1>:
 f0 7f 04              stsp32	[sp+0x4], q3
<L2>:
 f4 31                 ldsp16	r5, [sp+0xc]
 f0 37 10              ldsp16	r7, [sp+0x10]
 08                    mov	r6, r4
 f4 b5                 dec16	r5
 f6 2d                 tst16	r5
 f1 15                 mov	r2, r5
 d0 7c                 breq8	0x7c <L6>
<L3>:
 f0 3a 0c              stsp16	[sp+0xc], r2
 f0 79 1a              ldsp32	q1, [sp+0x1a]
 f1 23                 mov	r4, r3
 fa 7f                 lsr16i	r4, 0xf
 f0 78 04              ldsp32	q0, [sp+0x4]
 f7 60                 add32	q0, q0
 f9 81                 or	r4, r0
 50                    stsp16	[sp+0x0], r4
 03                    mov	r4, r7
 fa 7f                 lsr16i	r4, 0xf
 f7 65                 add32	q1, q1
 f9 89                 or	r4, r2
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f0 3b 1c              stsp16	[sp+0x1c], r3
 f1 25                 mov	r5, r1
 75                    stsp16	[sp+0x2], r5
 f0 78 16              ldsp32	q0, [sp+0x16]
 f1 21                 mov	r4, r1
 fa 7f                 lsr16i	r4, 0xf
 f7 6f                 add32	q3, q3
 f0 3f 10              stsp16	[sp+0x10], r7
 92                    or	r4, r6
 f7 60                 add32	q0, q0
 f0 7b 04              ldsp32	q3, [sp+0x4]
 cf 00                 cmpi.s8	r7, 0x0
 f0 7c 16              stsp32	[sp+0x16], q0
 d3 1c                 brslt8	0x1c <L4>
 f0 79 12              ldsp32	q1, [sp+0x12]
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 f0 69 c4              cmp32	q3, q1
 d2 aa                 brult8	-0x56 <L1>
 d1 10                 brne8	0x10 <L4>
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f0 79 1a              ldsp32	q1, [sp+0x1a]
 f0 69 4c              cmp32	q1, q3
 d8 05                 bruge8	0x5 <L4>
 f0 78 12              ldsp32	q0, [sp+0x12]
 d4 1f                 jmp8	0x1f <L5>
<L4>:
 f0 78 00              ldsp32	q0, [sp+0x0]
 f0 7b 12              ldsp32	q3, [sp+0x12]
 f7 73                 sub32	q0, q3
 f0 79 1a              ldsp32	q1, [sp+0x1a]
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f0 69 4c              cmp32	q1, q3
 f8 15                 cset.ult	r5
 09                    mov	r6, r5
 af                    xor	r7, r7
 f7 73                 sub32	q0, q3
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f7 77                 sub32	q1, q3
 f0 7d 1a              stsp32	[sp+0x1a], q1
<L5>:
 f0 7c 04              stsp32	[sp+0x4], q0
 e0 76 ff              jmp16	-138 <L2>
<L6>:
 f0 7a 1a              ldsp32	q2, [sp+0x1a]
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f0 6f 1e              leave	0x1e
