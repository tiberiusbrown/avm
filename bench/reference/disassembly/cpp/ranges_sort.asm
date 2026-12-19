
ranges_sort.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fd                 adjsp	-0x3
 f2 42                 sub	r2, r2
 f0 cc 00              ldm16	r3, [0x100]
 d7 01                 sys	debug_break
 f1 0a                 mov	r1, r2
<L0>:
 f0 3a 00              stsp16	[sp+0x0], r2
 c0 03                 ldi8	r4, 0x3
 f9 50                 and	r2, r4
 c5 04 01              ldi16	r5, 0x104
 c2 3f                 ldi8	r6, 0x3f
 af                    xor	r7, r7
 c0 6d                 ldi8	r4, 0x6d
 fe 1c                 mul16	r3, r4
 f0 0b 59              addi.s8	r3, 0x59
 f4 a2                 tst8	r2
 f1 07                 mov	r0, r7
 d1 17                 brne8	0x17 <L2>
<L1>:
 f7 48                 st16	[r5+], r0
 f4 af                 inc16	r7
 f6 2e                 tst16	r6
 f4 b6                 dec16	r6
 d0 22                 breq8	0x22 <L3>
 c0 6d                 ldi8	r4, 0x6d
 fe 1c                 mul16	r3, r4
 f0 0b 59              addi.s8	r3, 0x59
 f4 a2                 tst8	r2
 f1 07                 mov	r0, r7
 d0 e9                 breq8	-0x17 <L1>
<L2>:
 f0 0e 01              cmpi.s8	r2, 0x1
 f1 06                 mov	r0, r6
 d0 e2                 breq8	-0x1e <L1>
 c0 1f                 ldi8	r4, 0x1f
 f9 8c                 and	r4, r3
 f0 00 07              ldi8	r0, 0x7
 f0 0e 02              cmpi.s8	r2, 0x2
 fb 04                 cmov.eq	r0, r4
 d4 d4                 jmp8	-0x2c <L1>
<L3>:
 f0 16 02              leasp	r6, 0x2
 c4 04 01              ldi16	r4, 0x104
 c5 84 01              ldi16	r5, 0x184
 d5 48                 call8	_ZNSt3__115__sort_dispatchB11n240000in23INS_15_RangeAlgPolicyEPiNS_7greaterIvEEEEvT0_S5_RT1_
 c0 04                 ldi8	r4, 0x4
 c5 08 01              ldi16	r5, 0x108
<L4>:
 08                    mov	r6, r4
 ca fe                 addi.s8	r6, -0x2
 ed 1a 1e              ld16	r0, [r5-2]
 fe 06                 mul16	r0, r6
 08                    mov	r6, r4
 ca fd                 addi.s8	r6, -0x3
 ed fa 1c              ld16	r7, [r5-4]
 fe 3e                 mul16	r7, r6
 f2 2d                 add	r7, r1
 f2 2c                 add	r7, r0
 f1 04                 mov	r0, r4
 f4 b0                 dec16	r0
 69                    ld16	r6, [r5]
 fe 30                 mul16	r6, r0
 1b                    add	r6, r7
 ed 3a 22              ld16	r1, [r5+2]
 fe 0c                 mul16	r1, r4
 f2 0e                 add	r1, r6
 c9 08                 addi.s8	r5, 0x8
 c8 04                 addi.s8	r4, 0x4
 cc 44                 cmpi.s8	r4, 0x44
 d1 d5                 brne8	-0x2b <L4>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f4 aa                 inc16	r2
 f0 0e 18              cmpi.s8	r2, 0x18
 db 74 ff              brne16	-0x8c <L0>
 f0 e4 02              stm16	[0x102], r1
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 03                 adjsp	0x3
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<void std::__1::__sort_dispatch[abi:n240000in23]<std::__1::_RangeAlgPolicy, int*, std::__1::greater<void>>(int*, int*, std::__1::greater<void>&)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 24                    sub	r5, r4
 f4 95                 asr16.1	r5
 cd 02                 cmpi.s8	r5, 0x2
 de 9a 00              brslt16	0x9a <L8>
 c2 02                 ldi8	r6, 0x2
 f1 1d                 mov	r3, r5
 ec 9e                 sdiv16	r3, r6
 f1 2b                 mov	r6, r3
 d4 06                 jmp8	0x6 <L1>
<L0>:
 2a                    ldsp16	r6, [sp+0x0]
 ce 02                 cmpi.s8	r6, 0x2
 3a                    ldsp16	r6, [sp+0x2]
 d3 3f                 brslt8	0x3f <L5>
<L1>:
 5a                    stsp16	[sp+0x0], r6
 f4 b6                 dec16	r6
 7a                    stsp16	[sp+0x2], r6
<L2>:
 1a                    add	r6, r6
 f1 06                 mov	r0, r6
 c3 01                 ldi8	r7, 0x1
 f9 1d                 or	r0, r7
 f1 0e                 mov	r1, r6
 f0 09 02              addi.s8	r1, 0x2
 f5 0d                 cmp	r1, r5
 d9 0d                 brsge8	0xd <L3>
 f1 2c                 mov	r7, r0
 1f                    add	r7, r7
 1c                    add	r7, r4
 f5 4e                 ld16	r2, [r7]
 ed fe 22              ld16	r7, [r7+2]
 f5 2e                 cmp	r7, r2
 fd 01                 cmov.slt	r0, r1
<L3>:
 18                    add	r6, r4
 f1 2c                 mov	r7, r0
 1f                    add	r7, r7
 1c                    add	r7, r4
 f5 4e                 ld16	r2, [r7]
 f5 49                 ld16	r1, [r6]
 f5 11                 cmp	r2, r1
 d9 cc                 brsge8	-0x34 <L0>
 f5 5a                 st16	[r6], r2
 f5 5d                 st16	[r7], r1
 f5 03                 cmp	r0, r3
 f1 28                 mov	r6, r0
 d3 cc                 brslt8	-0x34 <L2>
 d4 c0                 jmp8	-0x40 <L0>
<L4>:
 3a                    ldsp16	r6, [sp+0x2]
 ce 03                 cmpi.s8	r6, 0x3
 d3 4b                 brslt8	0x4b <L8>
<L5>:
 75                    stsp16	[sp+0x2], r5
 f4 b5                 dec16	r5
 09                    mov	r6, r5
 1a                    add	r6, r6
 18                    add	r6, r4
 6e                    ld16	r7, [r6]
 f5 40                 ld16	r0, [r4]
 73                    st16	[r4], r7
 f5 58                 st16	[r6], r0
 f1 1d                 mov	r3, r5
 f4 8b                 lsr16.1	r3
 f6 2b                 tst16	r3
 d0 e7                 breq8	-0x19 <L4>
 aa                    xor	r6, r6
<L6>:
 1a                    add	r6, r6
 f1 0e                 mov	r1, r6
 c3 01                 ldi8	r7, 0x1
 f9 3d                 or	r1, r7
 f1 06                 mov	r0, r6
 f0 08 02              addi.s8	r0, 0x2
 f5 05                 cmp	r0, r5
 d9 0d                 brsge8	0xd <L7>
 f1 2d                 mov	r7, r1
 1f                    add	r7, r7
 1c                    add	r7, r4
 f5 4e                 ld16	r2, [r7]
 ed fe 22              ld16	r7, [r7+2]
 f5 2e                 cmp	r7, r2
 fd 08                 cmov.slt	r1, r0
<L7>:
 18                    add	r6, r4
 f1 2d                 mov	r7, r1
 1f                    add	r7, r7
 1c                    add	r7, r4
 f5 4e                 ld16	r2, [r7]
 f5 48                 ld16	r0, [r6]
 f5 10                 cmp	r2, r0
 d9 bc                 brsge8	-0x44 <L4>
 f5 5a                 st16	[r6], r2
 f5 5c                 st16	[r7], r0
 f5 0b                 cmp	r1, r3
 f1 29                 mov	r6, r1
 d3 cc                 brslt8	-0x34 <L6>
 d4 b0                 jmp8	-0x50 <L4>
<L8>:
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
