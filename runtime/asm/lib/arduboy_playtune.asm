
arduboy_playtune.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 arduboy_playtune.cpp
00000000 l    d  .text._ZN15ArduboyPlaytuneC2EPFbvE	00000000 .text._ZN15ArduboyPlaytuneC2EPFbvE
00000000 l    d  .text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_	00000000 .text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
00000000 l    d  .text._ZN15ArduboyPlaytune9stopScoreEv	00000000 .text._ZN15ArduboyPlaytune9stopScoreEv
00000000 l    d  .text._ZN15ArduboyPlaytune13closeChannelsEv	00000000 .text._ZN15ArduboyPlaytune13closeChannelsEv
00000000 l    d  .text._ZN15ArduboyPlaytune7playingEv	00000000 .text._ZN15ArduboyPlaytune7playingEv
00000000 l    d  .text._ZN15ArduboyPlaytune4toneEjm	00000000 .text._ZN15ArduboyPlaytune4toneEjm
00000000 l    d  .data..L_MergedGlobals	00000000 .data..L_MergedGlobals
00000000 l     O .data..L_MergedGlobals	00000003 (anonymous namespace)::output_enabled
00000003 l     O .data..L_MergedGlobals	00000006 (anonymous namespace)::tone_sequence
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text._ZN15ArduboyPlaytuneC2EPFbvE	00000007 ArduboyPlaytune::ArduboyPlaytune(bool (*)())
00000000 g     F .text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_	00000058 ArduboyPlaytune::playScore(unsigned int const AS1*, unsigned int const AS1*)
00000000         *UND*	00000000 avm_tones_stop
00000000         *UND*	00000000 avm_audio_get_volume
00000000         *UND*	00000000 avm_tones_play
00000000 g     F .text._ZN15ArduboyPlaytune9stopScoreEv	00000006 ArduboyPlaytune::stopScore()
00000000 g     F .text._ZN15ArduboyPlaytune13closeChannelsEv	00000004 ArduboyPlaytune::closeChannels()
00000000         *UND*	00000000 avm_audio_disable
00000000 g     F .text._ZN15ArduboyPlaytune7playingEv	0000000b ArduboyPlaytune::playing()
00000000         *UND*	00000000 avm_tones_playing
00000000 g     F .text._ZN15ArduboyPlaytune4toneEjm	0000007c ArduboyPlaytune::tone(unsigned int, unsigned long)
00000000         *UND*	00000000 __avm_udivsi3
00000000         *UND*	00000000 avm_tones_play_ram
00000000 g     F .text._ZN15ArduboyPlaytuneC2EPFbvE	00000007 ArduboyPlaytune::ArduboyPlaytune(bool (*)())

Disassembly of section .text._ZN15ArduboyPlaytuneC2EPFbvE:

<ArduboyPlaytune::ArduboyPlaytune(bool (*)())>:
 c4 00 00              ldi16	r4, 0x0
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 46                 st16	[r4+], r6
 53                    st8	[r4], r7
 ef                    ret

Disassembly of section .text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_:

<ArduboyPlaytune::playScore(unsigned int const AS1*, unsigned int const AS1*)>:
 b3                    push16	r3
		R_AVM_ALIGN	*ABS*+0x81
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 f2 63                 mov32	q0, q3
 f2 66                 mov32	q1, q2
 c0 03                 ldi8	r4, 0x3
 e3 00 00 00           callf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_+0x35
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_+0x35
<L1>:
 e3 00 00 00           callf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 80                    tst8	r4
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_+0x53
<L2>:
 f1 73                 zext8	r3
 a0                    xor	r4, r4
 f2 6b                 mov32	q3, q1
 e3 00 00 00           callf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play
 f1 71                 zext8	r1
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 08              cmp32	q0, q2
 d1 04                 brne8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_+0x53
<L3>:
 c0 01                 ldi8	r4, 0x1
 f2 6a                 mov32	q3, q0
 e3 00 00 00           callf	_ZN15ArduboyPlaytune9playScoreEPU3AS1KjS1_
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

Disassembly of section .text._ZN15ArduboyPlaytune9stopScoreEv:

<ArduboyPlaytune::stopScore()>:
 c0 03                 ldi8	r4, 0x3
		R_AVM_ALIGN	*ABS*+0x81
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune9stopScoreEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop

Disassembly of section .text._ZN15ArduboyPlaytune13closeChannelsEv:

<ArduboyPlaytune::closeChannels()>:
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune13closeChannelsEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_disable

Disassembly of section .text._ZN15ArduboyPlaytune7playingEv:

<ArduboyPlaytune::playing()>:
 e3 00 00 00           callf	_ZN15ArduboyPlaytune7playingEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_playing
 c1 03                 ldi8	r5, 0x3
 84                    and	r5, r4
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 ef                    ret

Disassembly of section .text._ZN15ArduboyPlaytune4toneEjm:

<ArduboyPlaytune::tone(unsigned int, unsigned long)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b1                    push16	r1
 b0                    push16	r0
 f2 63                 mov32	q0, q3
 f1 14                 mov	r2, r4
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x2e
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x2e
<L1>:
 e3 00 00 00           callf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 80                    tst8	r4
 d0 04                 breq8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x78
<L2>:
 f6 2a                 tst16	r2
 d1 04                 brne8	0x4 <L3>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x46
<L3>:
 f0 0e 1f              cmpi.s8	r2, 0x1f
 d2 04                 brult8	0x4 <L4>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x4b
<L4>:
 c4 ff 7f              ldi16	r4, 0x7fff
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x57
 a0                    xor	r4, r4
 e2 00 00 00           jmpf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN15ArduboyPlaytune4toneEjm+0x57
 f1 2a                 mov	r6, r2
 af                    xor	r7, r7
 c4 40 42              ldi16	r4, 0x4240
 c1 0f                 ldi8	r5, 0xf
 e3 00 00 00           callf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_udivsi3
 c5 00 80              ldi16	r5, 0x8000
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x7
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x3
 c4 ff ff              ldi16	r4, 0xffff
 a5                    xor	r5, r5
 f0 69 08              cmp32	q0, q2
 fc 20                 cmov.ult	r4, r0
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x5
 c0 02                 ldi8	r4, 0x2
 c5 00 00              ldi16	r5, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals+0x3
 e3 00 00 00           callf	_ZN15ArduboyPlaytune4toneEjm
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play_ram
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret
