
state_machine.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 c0 80                 ldi8	r4, 0x80
 c1 0b                 ldi8	r5, 0xb
 c6 02 01              ldi16	r6, 0x102
<L0>:
 f6 15                 st8	[r6+], r5
 c9 25                 addi.s8	r5, 0x25
 f4 b4                 dec16	r4
 f6 2c                 tst16	r4
 d1 f6                 brne8	-0xa <L0>
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 f1 26                 mov	r5, r2
 f1 22                 mov	r4, r2
 f0 01 03              ldi8	r1, 0x3
 d4 08                 jmp8	0x8 <L2>
<L1>:
 f4 aa                 inc16	r2
 f0 0e 40              cmpi.s8	r2, 0x40
 da 83 00              breq16	0x83 <L8>
<L2>:
 f0 07 02 01           ldi16	r3, 0x102
 c2 80                 ldi8	r6, 0x80
 d4 12                 jmp8	0x12 <L4>
<L3>:
 07                    mov	r5, r7
 fa 85                 lsr16i	r5, 0x5
 c0 03                 ldi8	r4, 0x3
 81                    and	r4, r5
 c1 05                 ldi8	r5, 0x5
 f3 1d                 mulu8.w	r7, r5
 25                    ldsp16	r5, [sp+0x0]
 17                    add	r5, r7
 f4 b6                 dec16	r6
 f6 2e                 tst16	r6
 d0 de                 breq8	-0x22 <L1>
<L4>:
 f0 6c e7              ld8u	r7, [r3+]
 90                    zext8	r4
 cc 02                 cmpi.s8	r4, 0x2
 d9 1c                 brsge8	0x1c <L5>
 80                    tst8	r4
 d0 35                 breq8	0x35 <L6>
 55                    stsp16	[sp+0x0], r5
 cc 01                 cmpi.s8	r4, 0x1
 d1 de                 brne8	-0x22 <L3>
 f0 00 a0              ldi8	r0, 0xa0
 a0                    xor	r4, r4
 f5 07                 cmp	r0, r7
 fc 21                 cmov.ult	r4, r1
 1f                    add	r7, r7
 1f                    add	r7, r7
 1f                    add	r7, r7
 a7                    xor	r5, r7
 f4 b6                 dec16	r6
 f6 2e                 tst16	r6
 d1 de                 brne8	-0x22 <L4>
 d4 ba                 jmp8	-0x46 <L1>
<L5>:
 55                    stsp16	[sp+0x0], r5
 d0 2b                 breq8	0x2b <L7>
 cc 03                 cmpi.s8	r4, 0x3
 d1 c3                 brne8	-0x3d <L3>
 c0 04                 ldi8	r4, 0x4
 a5                    xor	r5, r5
 8f                    tst8	r7
 fb 25                 cmov.eq	r4, r5
 2f                    ldsp16	r7, [sp+0x0]
 07                    mov	r5, r7
 fa 8f                 lsr16i	r5, 0xf
 1f                    add	r7, r7
 9d                    or	r7, r5
 07                    mov	r5, r7
 f4 b6                 dec16	r6
 f6 2e                 tst16	r6
 d1 c2                 brne8	-0x3e <L4>
 d4 9e                 jmp8	-0x62 <L1>
<L6>:
 17                    add	r5, r7
 f0 00 01              ldi8	r0, 0x1
 f9 1c                 and	r0, r7
 c0 02                 ldi8	r4, 0x2
 f2 50                 sub	r4, r0
 f4 b6                 dec16	r6
 f6 2e                 tst16	r6
 d1 b0                 brne8	-0x50 <L4>
 d4 8c                 jmp8	-0x74 <L1>
<L7>:
 c1 30                 ldi8	r5, 0x30
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 f0 00 04              ldi8	r0, 0x4
 cd 30                 cmpi.s8	r5, 0x30
 fb 20                 cmov.eq	r4, r0
 25                    ldsp16	r5, [sp+0x0]
 27                    sub	r5, r7
 f4 b6                 dec16	r6
 f6 2e                 tst16	r6
 d1 9a                 brne8	-0x66 <L4>
 e0 75 ff              jmp16	-139 <L1>
<L8>:
 90                    zext8	r4
 a4                    xor	r5, r4
 f0 f4 00              stm16	[0x100], r5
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
