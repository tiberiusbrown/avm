
tones.o:	file format elf32-avm

SYMBOL TABLE:
00000000 g     F .text	00000005 __avm_tones_play
00000005 g     F .text	00000005 avm_tones_stop
0000000a g     F .text	00000005 avm_tones_volume_mode
0000000f g     F .text	00000005 __avm_tones_play_flash

Disassembly of section .text:

<__avm_tones_play>:
 c3 11                 ldi8	r7, 0x11
		R_AVM_ALIGN	*ABS*+0x182
 d7 38                 sys	audio
 ef                    ret

<avm_tones_stop>:
 c3 12                 ldi8	r7, 0x12
 d7 38                 sys	audio
 ef                    ret

<avm_tones_volume_mode>:
 c3 13                 ldi8	r7, 0x13
 d7 38                 sys	audio
 ef                    ret

<__avm_tones_play_flash>:
 c3 14                 ldi8	r7, 0x14
 d7 38                 sys	audio
 ef                    ret
