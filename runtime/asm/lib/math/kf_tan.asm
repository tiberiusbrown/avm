
math_kf_tan.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 kf_tan.c
00000000 l    d  .text.__kernel_tanf	00000000 .text.__kernel_tanf
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.__kernel_tanf	00000039 __kernel_tanf

Disassembly of section .text.__kernel_tanf:

<__kernel_tanf>:
 f0 6e 02              enter	0x2
 5a                    stsp16	[sp+0x0], r6
 f2 62                 mov32	q0, q2
 f2 6a                 mov32	q3, q0
 ff 02                 fmul
 08                    mov	r6, r4
 0d                    mov	r7, r5
 ff 15 03 28 48 a9 3d 17 d6 00 3e a9 cf aa 3e  fpoly	3, 0.0826571583, 0.125816688, 0.333615571
 f2 66                 mov32	q1, q2
 f2 68                 mov32	q2, q0
 ff 02                 fmul
 f2 6b                 mov32	q3, q1
 ff 1d                 fma
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 c5 80 bf              ldi16	r5, 0xbf80
 f2 6a                 mov32	q3, q0
 ff 03                 fdiv
 2a                    ldsp16	r6, [sp+0x0]
 f6 2e                 tst16	r6
 fb 20                 cmov.eq	r4, r0
 fb 29                 cmov.eq	r5, r1
 f0 6f 02              leave	0x2
