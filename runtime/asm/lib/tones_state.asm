
tones_state.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 tones_state.c
00000000 l    d  .text.avm_tones_play	00000000 .text.avm_tones_play
00000000 l    d  .text.avm_tones_play_ram	00000000 .text.avm_tones_play_ram
00000000 l    d  .text.avm_tones_playing	00000000 .text.avm_tones_playing
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text.avm_tones_play	0000000d avm_tones_play
00000000         *UND*	00000000 __avm_tones_play_flash
00000000 g     F .text.avm_tones_play_ram	0000000a avm_tones_play_ram
00000000         *UND*	00000000 __avm_tones_play
00000000 g     F .text.avm_tones_playing	00000029 avm_tones_playing

Disassembly of section .text.avm_tones_play:

<avm_tones_play>:
 b0                    push16	r0
 f1 04                 mov	r0, r4
 9f                    zext8	r7
 02                    mov	r4, r6
 07                    mov	r5, r7
 f1 28                 mov	r6, r0
 b8                    pop16	r0
 e2 00 00 00           jmpf	avm_tones_play
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_tones_play_flash

Disassembly of section .text.avm_tones_play_ram:

<avm_tones_play_ram>:
 08                    mov	r6, r4
 c0 80                 ldi8	r4, 0x80
 a1                    xor	r4, r5
 a4                    xor	r5, r4
 a1                    xor	r4, r5
 e2 00 00 00           jmpf	avm_tones_play_ram
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_tones_play

Disassembly of section .text.avm_tones_playing:

<avm_tones_playing>:
 c4 27 0a              ldi16	r4, 0xa27
 40                    ld8u	r4, [r4]
 80                    tst8	r4
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	avm_tones_playing
		R_AVM_FAR24	.text.avm_tones_playing+0x27
<L0>:
 c4 39 0a              ldi16	r4, 0xa39
 40                    ld8u	r4, [r4]
 80                    tst8	r4
 f8 0c                 cset.ne	r4
 c1 02                 ldi8	r5, 0x2
 94                    or	r5, r4
 c6 44 0a              ldi16	r6, 0xa44
 4a                    ld8u	r6, [r6]
 8a                    tst8	r6
 fb 2c                 cmov.eq	r5, r4
 c0 04                 ldi8	r4, 0x4
 91                    or	r4, r5
 c6 62 0a              ldi16	r6, 0xa62
 4a                    ld8u	r6, [r6]
 8a                    tst8	r6
 fb 25                 cmov.eq	r4, r5
 ef                    ret
 a0                    xor	r4, r4
 ef                    ret
