
arduboy_tones.o:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 arduboy_tones.cpp
00000000 l    d  .text._ZN12ArduboyTonesC2EPFbvE	00000000 .text._ZN12ArduboyTonesC2EPFbvE
00000000 l    d  .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj	00000000 .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
00000000 l    d  .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j	00000000 .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
00000000 l    d  .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j	00000000 .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
00000000 l    d  .text._ZN12ArduboyTones5tonesEPU3AS1Kj	00000000 .text._ZN12ArduboyTones5tonesEPU3AS1Kj
00000000 l    d  .text._ZN12ArduboyTones10tonesInRAMEPj	00000000 .text._ZN12ArduboyTones10tonesInRAMEPj
00000000 l    d  .text._ZN12ArduboyTones6noToneEv	00000000 .text._ZN12ArduboyTones6noToneEv
00000000 l    d  .text._ZN12ArduboyTones10volumeModeEh	00000000 .text._ZN12ArduboyTones10volumeModeEh
00000000 l    d  .text._ZN12ArduboyTones7playingEv	00000000 .text._ZN12ArduboyTones7playingEv
00000000 l    d  .data..L_MergedGlobals	00000000 .data..L_MergedGlobals
00000000 l     O .data..L_MergedGlobals	00000003 (anonymous namespace)::output_enabled
00000003 l     O .data..L_MergedGlobals	0000000e (anonymous namespace)::tone_sequence
00000000 l    d  .debug_frame	00000000 .debug_frame
00000000 g     F .text._ZN12ArduboyTonesC2EPFbvE	00000007 ArduboyTones::ArduboyTones(bool (*)())
00000000 g     F .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj	00000047 ArduboyTones::tone(ArduboyToneFrequency, unsigned int)
00000000         *UND*	00000000 avm_audio_get_volume
00000000         *UND*	00000000 avm_tones_stop
00000000         *UND*	00000000 avm_tones_play_ram
00000000 g     F .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j	00000055 ArduboyTones::tone(ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int)
00000000 g     F .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j	00000068 ArduboyTones::tone(ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int)
00000000 g     F .text._ZN12ArduboyTones5tonesEPU3AS1Kj	00000044 ArduboyTones::tones(unsigned int const AS1*)
00000000         *UND*	00000000 avm_tones_play
00000000 g     F .text._ZN12ArduboyTones10tonesInRAMEPj	0000003e ArduboyTones::tonesInRAM(unsigned int*)
00000000 g     F .text._ZN12ArduboyTones6noToneEv	00000006 ArduboyTones::noTone()
00000000 g     F .text._ZN12ArduboyTones10volumeModeEh	00000004 ArduboyTones::volumeMode(unsigned char)
00000000         *UND*	00000000 avm_tones_volume_mode
00000000 g     F .text._ZN12ArduboyTones7playingEv	0000000a ArduboyTones::playing()
00000000         *UND*	00000000 avm_tones_playing
00000000 g     F .text._ZN12ArduboyTonesC2EPFbvE	00000007 ArduboyTones::ArduboyTones(bool (*)())

Disassembly of section .text._ZN12ArduboyTonesC2EPFbvE:

<ArduboyTones::ArduboyTones(bool (*)())>:
 c4 00 00              ldi16	r4, 0x0
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 46                 st16	[r4+], r6
 53                    st8	[r4], r7
 ef                    ret

Disassembly of section .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj:

<ArduboyTones::tone(ArduboyToneFrequency, unsigned int)>:
 c6 00 80              ldi16	r6, 0x8000
		R_AVM_ALIGN	*ABS*+0x81
 f0 5e 00 00           stm16	[0x0], r6
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x7
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x3
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj+0x3e
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj+0x3e
<L1>:
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyj+0x3e
<L2>:
 c0 04                 ldi8	r4, 0x4
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 c0 02                 ldi8	r4, 0x2
 c5 00 00              ldi16	r5, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals+0x3
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play_ram

Disassembly of section .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j:

<ArduboyTones::tone(ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int)>:
 b0                    push16	r0
		R_AVM_ALIGN	*ABS*+0x81
 f0 04 00 80           ldi16	r0, 0x8000
 f0 58 00 00           stm16	[0x0], r0
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0xb
 f0 5f 00 00           stm16	[0x0], r7
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x9
 f0 5e 00 00           stm16	[0x0], r6
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x7
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x3
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j+0x4a
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j+0x4a
<L1>:
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j+0x4a
<L2>:
 c0 04                 ldi8	r4, 0x4
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 b8                    pop16	r0
 ef                    ret
 c0 02                 ldi8	r4, 0x2
 c5 00 00              ldi16	r5, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals+0x3
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play_ram
 b8                    pop16	r0
 ef                    ret

Disassembly of section .text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j:

<ArduboyTones::tone(ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int, ArduboyToneFrequency, unsigned int)>:
 b2                    push16	r2
		R_AVM_ALIGN	*ABS*+0x81
 b1                    push16	r1
 b0                    push16	r0
 f0 30 09              ldsp16	r0, [sp+0x9]
 f0 31 0b              ldsp16	r1, [sp+0xb]
 f0 06 00 00           ldi16	r2, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals+0xb
 f0 6b 04              st32	[r2], q0
 f0 04 00 80           ldi16	r0, 0x8000
 f0 58 00 00           stm16	[0x0], r0
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0xf
 f0 5f 00 00           stm16	[0x0], r7
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x9
 f0 5e 00 00           stm16	[0x0], r6
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x7
 f0 5d 00 00           stm16	[0x0], r5
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x5
 f0 5c 00 00           stm16	[0x0], r4
		R_AVM_RELAX_DATA16	.data..L_MergedGlobals+0x3
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j+0x5b
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j+0x5b
<L1>:
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j+0x5b
<L2>:
 c0 04                 ldi8	r4, 0x4
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 e2 00 00 00           jmpf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j+0x64
 c0 02                 ldi8	r4, 0x2
 c5 00 00              ldi16	r5, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals+0x3
 e3 00 00 00           callf	_ZN12ArduboyTones4toneE20ArduboyToneFrequencyjS0_jS0_j
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play_ram
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

Disassembly of section .text._ZN12ArduboyTones5tonesEPU3AS1Kj:

<ArduboyTones::tones(unsigned int const AS1*)>:
 b1                    push16	r1
		R_AVM_ALIGN	*ABS*+0x81
 b0                    push16	r0
 f2 62                 mov32	q0, q2
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_FAR24	.text._ZN12ArduboyTones5tonesEPU3AS1Kj+0x37
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_FAR24	.text._ZN12ArduboyTones5tonesEPU3AS1Kj+0x37
<L1>:
 e3 00 00 00           callf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_FAR24	.text._ZN12ArduboyTones5tonesEPU3AS1Kj+0x37
<L2>:
 c0 04                 ldi8	r4, 0x4
 e3 00 00 00           callf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 e2 00 00 00           jmpf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	.text._ZN12ArduboyTones5tonesEPU3AS1Kj+0x41
 f1 71                 zext8	r1
 c0 02                 ldi8	r4, 0x2
 f2 6a                 mov32	q3, q0
 e3 00 00 00           callf	_ZN12ArduboyTones5tonesEPU3AS1Kj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

Disassembly of section .text._ZN12ArduboyTones10tonesInRAMEPj:

<ArduboyTones::tonesInRAM(unsigned int*)>:
 b0                    push16	r0
		R_AVM_ALIGN	*ABS*+0x81
 f1 04                 mov	r0, r4
 c6 00 00              ldi16	r6, 0x0
		R_AVM_DATA16	.data..L_MergedGlobals
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d1 04                 brne8	0x4 <L0>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_FAR24	.text._ZN12ArduboyTones10tonesInRAMEPj+0x34
<L0>:
 ea                    callp	q2
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 04                 breq8	0x4 <L1>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_FAR24	.text._ZN12ArduboyTones10tonesInRAMEPj+0x34
<L1>:
 e3 00 00 00           callf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_audio_get_volume
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L2>
		R_AVM_RELAX	*ABS*
 e2 00 00 00           jmpf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_FAR24	.text._ZN12ArduboyTones10tonesInRAMEPj+0x34
<L2>:
 c0 04                 ldi8	r4, 0x4
 e3 00 00 00           callf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop
 b8                    pop16	r0
 ef                    ret
 c0 02                 ldi8	r4, 0x2
 f1 24                 mov	r5, r0
 e3 00 00 00           callf	_ZN12ArduboyTones10tonesInRAMEPj
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_play_ram
 b8                    pop16	r0
 ef                    ret

Disassembly of section .text._ZN12ArduboyTones6noToneEv:

<ArduboyTones::noTone()>:
 c0 04                 ldi8	r4, 0x4
		R_AVM_ALIGN	*ABS*+0x81
 e2 00 00 00           jmpf	_ZN12ArduboyTones6noToneEv
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_stop

Disassembly of section .text._ZN12ArduboyTones10volumeModeEh:

<ArduboyTones::volumeMode(unsigned char)>:
 e2 00 00 00           jmpf	_ZN12ArduboyTones10volumeModeEh
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_volume_mode

Disassembly of section .text._ZN12ArduboyTones7playingEv:

<ArduboyTones::playing()>:
 e3 00 00 00           callf	_ZN12ArduboyTones7playingEv
		R_AVM_ALIGN	*ABS*+0x81
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	avm_tones_playing
 c1 04                 ldi8	r5, 0x4
 81                    and	r4, r5
 fa 72                 lsr16i	r4, 0x2
 ef                    ret
