
packed_row_window.elf:	file format elf32-avm

Disassembly of section .text:

<avm_test_main>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 af                    xor	r7, r7
 c6 00 02              ldi16	r6, 0x200
 f0 04 00 ff           ldi16	r0, 0xff00
 f0 05 00 01           ldi16	r1, 0x100
 f1 17                 mov	r2, r7
 f1 1f                 mov	r3, r7
<L0>:
 06                    mov	r5, r6
 f2 24                 add	r5, r0
 03                    mov	r4, r7
 fa 73                 lsr16i	r4, 0x3
 f9 8a                 xor	r4, r2
 54                    st8	[r5], r4
 03                    mov	r4, r7
 fa 72                 lsr16i	r4, 0x2
 f9 8e                 xor	r4, r3
 c1 a5                 ldi8	r5, 0xa5
 a1                    xor	r4, r5
 58                    st8	[r6], r4
 f4 ae                 inc16	r6
 f0 0a 25              addi.s8	r2, 0x25
 f0 0b 35              addi.s8	r3, 0x35
 f4 af                 inc16	r7
 f5 2d                 cmp	r7, r1
 d1 e0                 brne8	-0x20 <L0>
 f2 30                 sub	r0, r0
 f0 05 01 0b           ldi16	r1, 0xb01
 f0 03 20              ldi8	r3, 0x20
 d7 01                 sys	debug_break
<L1>:
 ed 42 20              ld8u	r2, [r1+0]
 f6 42                 sext8	r2
 ed a2 1f              ld8u	r5, [r1-1]
 f4 41                 stsp16	[sp+0x0], r5
 c3 0d                 ldi8	r7, 0xd
 c4 00 01              ldi16	r4, 0x100
 f1 2a                 mov	r6, r2
 d5 26                 call8	row_window
 f2 04                 add	r0, r4
 c3 0f                 ldi8	r7, 0xf
 c4 00 02              ldi16	r4, 0x200
 f4 01                 ldsp16	r5, [sp+0x0]
 f1 2a                 mov	r6, r2
 e1 c2 00              call16	row_window.width
 f2 04                 add	r0, r4
 f0 09 02              addi.s8	r1, 0x2
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 d1 d4                 brne8	-0x2c <L1>
 f0 e2 00              stm16	[0x300], r0
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<row_window>:
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 04                 mov	r0, r4
 c7 ff 1f              ldi16	r7, 0x1fff
 cd 20                 cmpi.s8	r5, 0x20
 dd 96 00              bruge16	0x96 <L4>
 02                    mov	r4, r6
 ca c0                 addi.s8	r6, -0x40
 ce b4                 cmpi.s8	r6, -0x4c
 dc 8e 00              brult16	0x8e <L4>
 08                    mov	r6, r4
 ce 34                 cmpi.s8	r6, 0x34
 d8 23                 bruge8	0x23 <L1>
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 05                 add	r0, r5
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 fa 93                 lsr16i	r6, 0x3
 f2 28                 add	r6, r0
 62                    ld16	r4, [r6]
 fa 11                 lsr16v	r4, r5
 cd 04                 cmpi.s8	r5, 0x4
 d2 0a                 brult8	0xa <L0>
 0e                    mov	r7, r6
 c2 10                 ldi8	r6, 0x10
 29                    sub	r6, r5
 ed ae 22              ld8u	r5, [r7+2]
 fa 06                 shl16v	r5, r6
 91                    or	r4, r5
<L0>:
 c7 ff 1f              ldi16	r7, 0x1fff
 8c                    and	r7, r4
 d4 66                 jmp8	0x66 <L4>
<L1>:
 c0 40                 ldi8	r4, 0x40
 22                    sub	r4, r6
 c3 0d                 ldi8	r7, 0xd
 fd 7c                 cmov.sge	r7, r4
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 05                 add	r0, r5
 a0                    xor	r4, r4
 22                    sub	r4, r6
 06                    mov	r5, r6
 fa cf                 asr16i	r5, 0xf
 84                    and	r5, r4
 2d                    sub	r7, r5
 f1 75                 zext8	r5
 19                    add	r6, r5
 02                    mov	r4, r6
 fa 73                 lsr16i	r4, 0x3
 f0 01 1f              ldi8	r1, 0x1f
 f9 30                 and	r1, r4
 f2 08                 add	r1, r0
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 f1 77                 zext8	r7
 08                    mov	r6, r4
 f4 4b                 stsp16	[sp+0x2], r7
 1b                    add	r6, r7
 ed e2 20              ld8u	r7, [r1+0]
 ce 09                 cmpi.s8	r6, 0x9
 d2 1d                 brult8	0x1d <L2>
 f4 40                 stsp16	[sp+0x0], r4
 ed 82 21              ld8u	r4, [r1+1]
 fa 38                 lsl16i	r4, 0x8
 93                    or	r4, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 fa 13                 lsr16v	r4, r7
 ce 11                 cmpi.s8	r6, 0x11
 d2 10                 brult8	0x10 <L3>
 c2 10                 ldi8	r6, 0x10
 f4 03                 ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 ed e2 22              ld8u	r7, [r1+2]
 fa 0e                 shl16v	r7, r6
 93                    or	r4, r7
 d4 03                 jmp8	0x3 <L3>
<L2>:
 fa 1c                 lsr16v	r7, r4
 03                    mov	r4, r7
<L3>:
 c6 ff ff              ldi16	r6, 0xffff
 f4 0b                 ldsp16	r7, [sp+0x2]
 fa 0b                 shl16v	r6, r7
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 82                    and	r4, r6
 fa 01                 shl16v	r4, r5
 fa 09                 shl16v	r6, r5
 ab                    xor	r6, r7
 c7 ff 1f              ldi16	r7, 0x1fff
 8e                    and	r7, r6
 9c                    or	r7, r4
<L4>:
 03                    mov	r4, r7
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<row_window.width>:
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 04                 mov	r0, r4
 c7 ff 7f              ldi16	r7, 0x7fff
 cd 20                 cmpi.s8	r5, 0x20
 dd 96 00              bruge16	0x96 <L4>
 02                    mov	r4, r6
 ca c0                 addi.s8	r6, -0x40
 ce b2                 cmpi.s8	r6, -0x4e
 dc 8e 00              brult16	0x8e <L4>
 08                    mov	r6, r4
 ce 32                 cmpi.s8	r6, 0x32
 d8 23                 bruge8	0x23 <L1>
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 05                 add	r0, r5
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 fa 93                 lsr16i	r6, 0x3
 f2 28                 add	r6, r0
 62                    ld16	r4, [r6]
 fa 11                 lsr16v	r4, r5
 cd 02                 cmpi.s8	r5, 0x2
 d2 0a                 brult8	0xa <L0>
 0e                    mov	r7, r6
 c2 10                 ldi8	r6, 0x10
 29                    sub	r6, r5
 ed ae 22              ld8u	r5, [r7+2]
 fa 06                 shl16v	r5, r6
 91                    or	r4, r5
<L0>:
 c7 ff 7f              ldi16	r7, 0x7fff
 8c                    and	r7, r4
 d4 66                 jmp8	0x66 <L4>
<L1>:
 c0 40                 ldi8	r4, 0x40
 22                    sub	r4, r6
 c3 0f                 ldi8	r7, 0xf
 fd 7c                 cmov.sge	r7, r4
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 05                 add	r0, r5
 a0                    xor	r4, r4
 22                    sub	r4, r6
 06                    mov	r5, r6
 fa cf                 asr16i	r5, 0xf
 84                    and	r5, r4
 2d                    sub	r7, r5
 f1 75                 zext8	r5
 19                    add	r6, r5
 02                    mov	r4, r6
 fa 73                 lsr16i	r4, 0x3
 f0 01 1f              ldi8	r1, 0x1f
 f9 30                 and	r1, r4
 f2 08                 add	r1, r0
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 f1 77                 zext8	r7
 08                    mov	r6, r4
 f4 4b                 stsp16	[sp+0x2], r7
 1b                    add	r6, r7
 ed e2 20              ld8u	r7, [r1+0]
 ce 09                 cmpi.s8	r6, 0x9
 d2 1d                 brult8	0x1d <L2>
 f4 40                 stsp16	[sp+0x0], r4
 ed 82 21              ld8u	r4, [r1+1]
 fa 38                 lsl16i	r4, 0x8
 93                    or	r4, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 fa 13                 lsr16v	r4, r7
 ce 11                 cmpi.s8	r6, 0x11
 d2 10                 brult8	0x10 <L3>
 c2 10                 ldi8	r6, 0x10
 f4 03                 ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 ed e2 22              ld8u	r7, [r1+2]
 fa 0e                 shl16v	r7, r6
 93                    or	r4, r7
 d4 03                 jmp8	0x3 <L3>
<L2>:
 fa 1c                 lsr16v	r7, r4
 03                    mov	r4, r7
<L3>:
 c6 ff ff              ldi16	r6, 0xffff
 f4 0b                 ldsp16	r7, [sp+0x2]
 fa 0b                 shl16v	r6, r7
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 82                    and	r4, r6
 fa 01                 shl16v	r4, r5
 fa 09                 shl16v	r6, r5
 ab                    xor	r6, r7
 c7 ff 7f              ldi16	r7, 0x7fff
 8e                    and	r7, r6
 9c                    or	r7, r4
<L4>:
 03                    mov	r4, r7
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<memset>:
 0c                    mov	r7, r4
 d7 11                 sys	memset
 03                    mov	r4, r7
 ef                    ret

<__avm_umulhisi3>:
 d6 fc                 adjsp	-0x4
 0d                    mov	r7, r5
 f4 43                 stsp16	[sp+0x0], r7
 08                    mov	r6, r4
 f3 1b                 mulu8.w	r6, r7
 f4 4a                 stsp16	[sp+0x2], r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 1c                 mulu8.w	r7, r4
 fa 78                 lsr16i	r4, 0x8
 08                    mov	r6, r4
 f3 19                 mulu8.w	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f3 11                 mulu8.w	r4, r5
 04                    mov	r5, r4
 fa 88                 lsr16i	r5, 0x8
 16                    add	r5, r6
 0b                    mov	r6, r7
 fa 98                 lsr16i	r6, 0x8
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 09                 ldsp16	r5, [sp+0x2]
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
 f4 59                 stsp16	[sp+0x6], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 f4 49                 stsp16	[sp+0x2], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fe 2e                 mul16	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 04                    mov	r5, r4
 f3 16                 mulu8.w	r5, r6
 f4 41                 stsp16	[sp+0x0], r5
 06                    mov	r5, r6
 fa 88                 lsr16i	r5, 0x8
 0d                    mov	r7, r5
 f3 3c                 mulsu8.w	r7, r4
 f4 53                 stsp16	[sp+0x4], r7
 fa 78                 lsr16i	r4, 0x8
 0c                    mov	r7, r4
 f3 2d                 muls8.w	r7, r5
 f3 32                 mulsu8.w	r4, r6
 04                    mov	r5, r4
 fa c8                 asr16i	r5, 0x8
 17                    add	r5, r7
 f4 12                 ldsp16	r6, [sp+0x4]
 fa d8                 asr16i	r6, 0x8
 19                    add	r6, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 03                 ldsp16	r7, [sp+0x0]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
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
