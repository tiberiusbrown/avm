
fixed_point.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f2 42                 sub	r2, r2
 f0 00 80              ldi8	r0, 0x80
 c6 38 ff              ldi16	r6, 0xff38
 f0 05 fd ff           ldi16	r1, 0xfffd
 c5 00 f0              ldi16	r5, 0xf000
 c7 04 01              ldi16	r7, 0x104
 c4 00 01              ldi16	r4, 0x100
 50                    stsp16	[sp+0x0], r4
 f0 03 07              ldi8	r3, 0x7
<L0>:
 ee be 1c              st16	[r7-4], r5
 20                    ldsp16	r4, [sp+0x0]
 14                    add	r5, r4
 f1 22                 mov	r4, r2
 ec 63                 urem16	r4, r3
 f2 52                 sub	r4, r2
 f2 21                 add	r4, r1
 7c                    st16	[r7], r4
 ee 1e 22              st16	[r7+2], r0
 ee de 1e              st16	[r7-2], r6
 cb 08                 addi.s8	r7, 0x8
 f4 a9                 inc16	r1
 f0 08 05              addi.s8	r0, 0x5
 f4 aa                 inc16	r2
 ca 11                 addi.s8	r6, 0x11
 c4 58 01              ldi16	r4, 0x158
 38                    cmp	r6, r4
 d1 db                 brne8	-0x25 <L0>
 a5                    xor	r5, r5
 d7 01                 sys	debug_break
 f1 0d                 mov	r1, r5
 d4 07                 jmp8	0x7 <L2>
<L1>:
 25                    ldsp16	r5, [sp+0x0]
 f4 ad                 inc16	r5
 cd 40                 cmpi.s8	r5, 0x40
 d0 57                 breq8	0x57 <L5>
<L2>:
 55                    stsp16	[sp+0x0], r5
 f0 03 20              ldi8	r3, 0x20
 f0 06 04 01           ldi16	r2, 0x104
 d4 17                 jmp8	0x17 <L4>
<L3>:
 fa 98                 lsr16i	r6, 0x8
 04                    mov	r5, r4
 fa 48                 lsl16i	r5, 0x8
 96                    or	r5, r6
 c6 00 80              ldi16	r6, 0x8000
 cc 80                 cmpi.s8	r4, -0x80
 fd 2e                 cmov.slt	r5, r6
 f2 0d                 add	r1, r5
 f9 22                 xor	r1, r0
 f4 b3                 dec16	r3
 f4 a3                 tst8	r3
 d0 d8                 breq8	-0x28 <L1>
<L4>:
 ed 94 1e              ld16	r4, [r2-2]
 ed 14 20              ld16	r0, [r2+0]
 f2 04                 add	r0, r4
 ed b4 1c              ld16	r5, [r2-4]
 f2 24                 add	r5, r0
 ed 94 22              ld16	r4, [r2+2]
 ee b4 1c              st16	[r2-4], r5
 e1 85 0a              call16	__avm_mulhisi3
 c2 80                 ldi8	r6, 0x80
 af                    xor	r7, r7
 f7 6e                 add32	q3, q2
 ee 14 1e              st16	[r2-2], r0
 f0 0a 08              addi.s8	r2, 0x8
 03                    mov	r4, r7
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 d9 c2                 brsge8	-0x3e <L3>
 c5 ff 7f              ldi16	r5, 0x7fff
 f2 0d                 add	r1, r5
 f9 22                 xor	r1, r0
 f4 b3                 dec16	r3
 f4 a3                 tst8	r3
 d1 cc                 brne8	-0x34 <L4>
 d4 a2                 jmp8	-0x5e <L1>
<L5>:
 f0 e5 00              stm16	[0x200], r1
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 02                 adjsp	0x2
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

<__avm_mulhisi3>:
 d6 fc                 adjsp	-0x4
 0d                    mov	r7, r5
 5f                    stsp16	[sp+0x0], r7
 08                    mov	r6, r4
 f3 1b                 mulu8.w	r6, r7
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 3c                 mulsu8.w	r7, r4
 7f                    stsp16	[sp+0x2], r7
 fa 78                 lsr16i	r4, 0x8
 0c                    mov	r7, r4
 f3 2d                 muls8.w	r7, r5
 25                    ldsp16	r5, [sp+0x0]
 f3 31                 mulsu8.w	r4, r5
 04                    mov	r5, r4
 fa c8                 asr16i	r5, 0x8
 17                    add	r5, r7
 3f                    ldsp16	r7, [sp+0x2]
 fa e8                 asr16i	r7, 0x8
 1d                    add	r7, r5
 fa 38                 lsl16i	r4, 0x8
 18                    add	r6, r4
 38                    cmp	r6, r4
 f8 14                 cset.ult	r4
 13                    add	r4, r7
 35                    ldsp16	r5, [sp+0x2]
 fa 48                 lsl16i	r5, 0x8
 19                    add	r6, r5
 39                    cmp	r6, r5
 f8 15                 cset.ult	r5
 14                    add	r5, r4
 02                    mov	r4, r6
 d6 04                 adjsp	0x4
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
