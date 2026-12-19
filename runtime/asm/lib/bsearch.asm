
bsearch.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 bsearch.c
00000000 l    d  .text.bsearch	00000000 .text.bsearch
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.bsearch	0000007c bsearch

Disassembly of section .text.bsearch:

<bsearch>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f4 61                 stsp16	[sp+0x8], r5
 f4 58                 stsp16	[sp+0x6], r4
 f2 39                 sub	r1, r1
 f0 34 15              ldsp16	r4, [sp+0x15]
 f0 1d 17              ldsp8u	r5, [sp+0x17]
 70                    stsp16	[sp+0x2], r4
 f4 51                 stsp16	[sp+0x4], r5
 f6 2e                 tst16	r6
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x73
<L0>:
 f6 2f                 tst16	r7
 d1 04                 brne8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x73
<L1>:
 f2 42                 sub	r2, r2
 e2 00 00 00           jmpf	bsearch
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text.bsearch+0x37
 f1 2b                 mov	r6, r3
 f1 2c                 mov	r7, r0
 f5 16                 cmp	r2, r6
 d2 04                 brult8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x71
<L2>:
 5a                    stsp16	[sp+0x0], r6
 f1 1e                 mov	r3, r6
 f2 4a                 sub	r3, r2
 f4 8b                 lsr16.1	r3
 f2 1a                 add	r3, r2
 f1 0b                 mov	r1, r3
 f1 07                 mov	r0, r7
 fe 0f                 mul16	r1, r7
 f4 20                 ldsp16	r4, [sp+0x8]
 f2 0c                 add	r1, r4
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 25                 mov	r5, r1
 3a                    ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 eb                    callp	q3
 f6 2c                 tst16	r4
 d9 04                 brsge8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x2b
<L3>:
 f6 2c                 tst16	r4
 f1 2c                 mov	r7, r0
 2a                    ldsp16	r6, [sp+0x0]
 d1 04                 brne8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x73
<L4>:
 f4 ab                 inc16	r3
 f1 13                 mov	r2, r3
 f5 16                 cmp	r2, r6
 d8 04                 bruge8	0x4 <L5>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	bsearch
		R_AVM_FAR24	.text.bsearch+0x37
<L5>:
 f2 39                 sub	r1, r1
 f1 21                 mov	r4, r1
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
