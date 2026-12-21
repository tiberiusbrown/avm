
arduboy2.elf:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 crt0.c
00000601 l     F .text	00000034 __avm_run_constructors
00000000 l    df *ABS*	00000000 main.cpp
00000000 l    df *ABS*	00000000 logic.cpp
00000100 l     O .data	00000001 (anonymous namespace)::input_result
00000101 l     O .data	00000001 (anonymous namespace)::start_x
00000102 l     O .data	00000002 (anonymous namespace)::logic_result
00000104 l     O .data	00000004 (anonymous namespace)::platform_float_result
00000000 l    df *ABS*	00000000 sprites.cpp
00000108 l     O .data	00000001 (anonymous namespace)::scroll
00001c16 l     O .rodata	00000022 (anonymous namespace)::tiles
00000b00 l     O .flash	00000088 (anonymous namespace)::tile_map
00001c38 l     O .rodata	00000022 (anonymous namespace)::actors
00001c5a l     O .rodata	0000000a (anonymous namespace)::effect
00001c64 l     O .rodata	0000000a (anonymous namespace)::heart
00000000 l    df *ABS*	00000000 hud.cpp
00000109 l     O .data	00000002 (anonymous namespace)::score
00001c6e l     O .rodata	000005d0 (anonymous namespace)::title_font
00000000 l    df *ABS*	00000000 frame.cpp
0000223e l     O .rodata	0000000a (anonymous namespace)::player
0000010b l     O .data	00000001 (anonymous namespace)::points
0000010c l     O .data	00000002 (anonymous namespace)::player_x
00000000 l    df *ABS*	00000000 shapes.cpp
00000000 l    df *ABS*	00000000 avm.c
0000010e l     O .data	00000001 frame_duration_ms
0000010f l     O .data	00000001 just_rendered
00000110 l     O .data	00000001 frame_start
00000111 l     O .data	00000001 buttons_state_curr
00000112 l     O .data	00000001 buttons_state_prev
00000000 l    df *ABS*	00000000 font_5x7.c
00000000 l    df *ABS*	00000000 runtime.c
00000000 l    df *ABS*	00000000 termination.c
00000000 l    df *ABS*	00000000 trap_report.c
00000000 l    df *ABS*	00000000 trap_lookup.c
000019bc l     F .text	000000f9 open_section
00001ab5 l     F .text	000000dd read_uleb128
00000000 l    df *ABS*	00000000 string.c
00000000 l    df *ABS*	00000000 pgmspace.c
00000000 l    df *ABS*	00000000 malloc.c
00000000 l    df *ABS*	00000000 font_br5n.c
00000000 l    df *ABS*	00000000 integer.c
00000000 l    df *ABS*	00000000 
000009fe l       *ABS*	00000000 .hidden __avm_crt_termination_phase
00002b15 l       .init_array	00000000 .hidden __init_array_end
00002b15 l       .init_array	00000000 .hidden __init_array_start
00002b15 l       .fini_array	00000000 .hidden __fini_array_start
00002b15 l       .fini_array	00000000 .hidden __fini_array_end
00000113 l       *ABS*	00000000 .hidden __avm_heap_start
00001247 g     F .text	00000015 __avm_trap_entry
000005f3 g     F .text	0000000e _start
00000635 g     F .text	000000c1 main
000011ee g     F .text	00000059 __avm_terminate
000011ec g     F .text	00000002 avm_halt
000006f6 g     F .text	00000051 button_press()
00000747 g     F .text	0000003f button_release()
00000786 g     F .text	000000fe enemy_turn()
00000884 g     F .text	00000087 platform_physics()
0000090b g     F .text	000000bc platform_physics_float()
000009c7 g     F .text	000000b9 particle_update()
00000a80 g     F .text	0000003e tile_background()
00000abe g     F .text	000000db animated_actors()
00000b99 g     F .text	000000a8 sprite_effects()
00000c41 g     F .text	00000080 raw_bitmaps()
00000cc1 g     F .text	00000063 score_text()
00000d24 g     F .text	00000025 dialog_text()
00000d49 g     F .text	0000003d title_text()
00000d86 g     F .text	00000030 display_transfer()
00000db6 g     F .text	000000e7 game_frame()
00000e9d g     F .text	00000032 framebuffer_fill()
00000ecf g     F .text	000001c6 outline_rectangles()
00001095 g     F .text	0000012b filled_rectangles()
00000500 g       *ABS*	00000000 __avm_framebuffer
000011c0 g     F .text	0000000c avm_poll_buttons
000011cc g     F .text	00000010 avm_just_pressed
000011dc g     F .text	00000010 avm_just_released
00002248 g     O .rodata	00000479 _avm_font_5x7_storage
00002774 g     O .rodata	000003a1 _avm_font_br5n_storage
00000000  w      *UND*	00000000 __avm_run_local_dtors
00001385 g     F .text	00000637 __avm_trap_lookup
0000125c g     F .text	00000129 __avm_trap_report
00001b92 g     F .text	00000005 memset
00000100 g       *ABS*	00000000 __avm_static_ram_start
00001bc7 g     F .text	0000004f __avm_mulsi3
00001b97 g     F .text	00000030 __avm_umulhisi3

Disassembly of section .text:

<_start>:
 d6 fe                 adjsp	-0x2
 a0                    xor	r4, r4
 50                    stsp16	[sp+0x0], r4
 d5 08                 call8	__avm_run_constructors
 d5 3a                 call8	main
 e1 f0 0b              call16	__avm_terminate
 e1 eb 0b              call16	avm_halt

<__avm_run_constructors>:
 f0 6e 00              enter	0x0
 c4 15 2b              ldi16	r4, 0x2b15
 c1 00                 ldi8	r5, 0x0
 c6 15 2b              ldi16	r6, 0x2b15
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 1f                 breq8	0x1f <L1>
 f0 04 15 2b           ldi16	r0, 0x2b15
 f0 01 00              ldi8	r1, 0x0
 f0 06 15 2b           ldi16	r2, 0x2b15
 f0 03 00              ldi8	r3, 0x0
<L0>:
 f0 63 80              ldp24	q2, [q0]
 ea                    callp	q2
 c0 03                 ldi8	r4, 0x3
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f2 68                 mov32	q2, q0
 95                    zext8	r5
 f0 69 84              cmp32	q2, q1
 d1 ef                 brne8	-0x11 <L0>
<L1>:
 f0 6f 00              leave	0x0

<main>:
 d7 01                 sys	debug_break
 d7 01                 sys	debug_break
 e1 ba 00              call16	_Z12button_pressv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da b1 00              breq16	0xb1 <L0>
 e1 00 01              call16	_Z14button_releasev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da a6 00              breq16	0xa6 <L0>
 e1 34 01              call16	_Z10enemy_turnv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 9b 00              breq16	0x9b <L0>
 e1 27 02              call16	_Z16platform_physicsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 90 00              breq16	0x90 <L0>
 e1 a3 02              call16	_Z22platform_physics_floatv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 85 00              breq16	0x85 <L0>
 e1 54 03              call16	_Z15particle_updatev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 7b                 breq8	0x7b <L0>
 e1 03 04              call16	_Z15tile_backgroundv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 71                 breq8	0x71 <L0>
 e1 37 04              call16	_Z15animated_actorsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 67                 breq8	0x67 <L0>
 e1 08 05              call16	_Z14sprite_effectsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 5d                 breq8	0x5d <L0>
 e1 a6 05              call16	_Z11raw_bitmapsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 53                 breq8	0x53 <L0>
 e1 1c 06              call16	_Z10score_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 49                 breq8	0x49 <L0>
 e1 75 06              call16	_Z11dialog_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 3f                 breq8	0x3f <L0>
 e1 90 06              call16	_Z10title_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 35                 breq8	0x35 <L0>
 e1 c3 06              call16	_Z16display_transferv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 2b                 breq8	0x2b <L0>
 e1 e9 06              call16	_Z10game_framev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 21                 breq8	0x21 <L0>
 e1 c6 07              call16	_Z16framebuffer_fillv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 17                 breq8	0x17 <L0>
 e1 ee 07              call16	_Z18outline_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 0d                 breq8	0xd <L0>
 e1 aa 09              call16	_Z17filled_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 03                 breq8	0x3 <L0>
 a0                    xor	r4, r4
 d7 01                 sys	debug_break
<L0>:
 ef                    ret

<button_press()>:
 b0                    push16	r0
 e1 c6 0a              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 c1 0a              call16	avm_poll_buttons
 c1 40                 ldi8	r5, 0x40
 d7 29                 sys	buttons
 81                    and	r4, r5
 80                    tst8	r4
 d1 04                 brne8	0x4 <L0>
 f2 30                 sub	r0, r0
 d4 08                 jmp8	0x8 <L1>
<L0>:
 c1 20                 ldi8	r5, 0x20
 d7 29                 sys	buttons
 81                    and	r4, r5
 80                    tst8	r4
 f8 00                 cset.eq	r0
<L1>:
 c0 08                 ldi8	r4, 0x8
 e1 b4 0a              call16	avm_just_pressed
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 0e                 breq8	0xe <L2>
 c1 0c                 ldi8	r5, 0xc
 d7 29                 sys	buttons
 81                    and	r4, r5
 c1 02                 ldi8	r5, 0x2
 f9 a1                 or	r5, r0
 80                    tst8	r4
 fb 28                 cmov.eq	r5, r0
 d4 02                 jmp8	0x2 <L3>
<L2>:
 f1 24                 mov	r5, r0
<L3>:
 d7 29                 sys	buttons
 90                    zext8	r4
 aa                    xor	r6, r6
 c3 04                 ldi8	r7, 0x4
 cc 48                 cmpi.s8	r4, 0x48
 fb 37                 cmov.eq	r6, r7
 99                    or	r6, r5
 f0 b8 00              stm8	[0x100], r6
 d7 01                 sys	debug_break
 f0 90 00              ldm8u	r4, [0x100]
 cc 07                 cmpi.s8	r4, 0x7
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 ef                    ret

<button_release()>:
 b1                    push16	r1
 b0                    push16	r0
 d7 01                 sys	debug_break
 e1 72 0a              call16	avm_poll_buttons
 c0 08                 ldi8	r4, 0x8
 e1 89 0a              call16	avm_just_released
 f1 04                 mov	r0, r4
 c0 40                 ldi8	r4, 0x40
 e1 82 0a              call16	avm_just_released
 04                    mov	r5, r4
 c2 48                 ldi8	r6, 0x48
 d7 29                 sys	buttons
 82                    and	r4, r6
 aa                    xor	r6, r6
 c3 04                 ldi8	r7, 0x4
 80                    tst8	r4
 02                    mov	r4, r6
 fb 27                 cmov.eq	r4, r7
 c3 01                 ldi8	r7, 0x1
 f1 0f                 mov	r1, r7
 87                    and	r5, r7
 c3 02                 ldi8	r7, 0x2
 85                    tst8	r5
 fb 77                 cmov.ne	r6, r7
 f9 04                 and	r0, r1
 f9 19                 or	r0, r6
 f9 11                 or	r0, r4
 f0 a0 00              stm8	[0x100], r0
 d7 01                 sys	debug_break
 f0 90 00              ldm8u	r4, [0x100]
 cc 07                 cmpi.s8	r4, 0x7
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<enemy_turn()>:
 f0 6e 3e              enter	0x3e
 f0 90 01              ldm8u	r4, [0x101]
 70                    stsp16	[sp+0x2], r4
 f0 90 01              ldm8u	r4, [0x101]
 c8 04                 addi.s8	r4, 0x4
 f4 60                 stsp16	[sp+0x8], r4
 f0 90 01              ldm8u	r4, [0x101]
 c8 08                 addi.s8	r4, 0x8
 f4 78                 stsp16	[sp+0xe], r4
 f0 90 01              ldm8u	r4, [0x101]
 c8 0c                 addi.s8	r4, 0xc
 f0 3c 14              stsp16	[sp+0x14], r4
 f0 90 01              ldm8u	r4, [0x101]
 c8 10                 addi.s8	r4, 0x10
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f0 90 01              ldm8u	r4, [0x101]
 c8 14                 addi.s8	r4, 0x14
 f0 3c 20              stsp16	[sp+0x20], r4
 c0 1f                 ldi8	r4, 0x1f
 a5                    xor	r5, r5
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 3d 12              stsp16	[sp+0x12], r5
 f0 98 01              ldm8u	r6, [0x101]
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 3d 2a              stsp16	[sp+0x2a], r5
 ca 18                 addi.s8	r6, 0x18
 f0 3e 26              stsp16	[sp+0x26], r6
 c0 24                 ldi8	r4, 0x24
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3d 18              stsp16	[sp+0x18], r5
 f0 98 01              ldm8u	r6, [0x101]
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
 ca 1c                 addi.s8	r6, 0x1c
 f0 3e 2c              stsp16	[sp+0x2c], r6
 c2 15                 ldi8	r6, 0x15
 af                    xor	r7, r7
 f4 52                 stsp16	[sp+0x4], r6
 f4 5b                 stsp16	[sp+0x6], r7
 f0 00 1a              ldi8	r0, 0x1a
 f2 39                 sub	r1, r1
 f0 38 0a              stsp16	[sp+0xa], r0
 f0 39 0c              stsp16	[sp+0xc], r1
 f0 3e 1c              stsp16	[sp+0x1c], r6
 f0 3f 1e              stsp16	[sp+0x1e], r7
 f0 38 22              stsp16	[sp+0x22], r0
 f0 39 24              stsp16	[sp+0x24], r1
 f0 90 01              ldm8u	r4, [0x101]
 f0 3e 34              stsp16	[sp+0x34], r6
 f0 3f 36              stsp16	[sp+0x36], r7
 c8 20                 addi.s8	r4, 0x20
 f0 3c 32              stsp16	[sp+0x32], r4
 f0 90 01              ldm8u	r4, [0x101]
 f0 38 3a              stsp16	[sp+0x3a], r0
 f0 39 3c              stsp16	[sp+0x3c], r1
 c8 24                 addi.s8	r4, 0x24
 f0 3c 38              stsp16	[sp+0x38], r4
 f0 14 04              leasp	r4, 0x4
 50                    stsp16	[sp+0x0], r4
 d7 01                 sys	debug_break
 f1 11                 mov	r2, r1
 f0 00 01              ldi8	r0, 0x1
 d4 09                 jmp8	0x9 <L1>
<L0>:
 f4 a9                 inc16	r1
 f1 21                 mov	r4, r1
 90                    zext8	r4
 cc 06                 cmpi.s8	r4, 0x6
 d0 42                 breq8	0x42 <L4>
<L1>:
 c3 3c                 ldi8	r7, 0x3c
 f0 33 00              ldsp16	r3, [sp+0x0]
 d4 06                 jmp8	0x6 <L3>
<L2>:
 cb fa                 addi.s8	r7, -0x6
 f6 2f                 tst16	r7
 d0 ea                 breq8	-0x16 <L0>
<L3>:
 ed b6 20              ld16	r5, [r3+0]
 c4 ff ff              ldi16	r4, 0xffff
 cd 1e                 cmpi.s8	r5, 0x1e
 08                    mov	r6, r4
 fd 30                 cmov.slt	r6, r0
 19                    add	r6, r5
 ed b6 1e              ld16	r5, [r3-2]
 cd 32                 cmpi.s8	r5, 0x32
 fd 20                 cmov.slt	r4, r0
 11                    add	r4, r5
 ee 96 1e              st16	[r3-2], r4
 ee d6 20              st16	[r3+0], r6
 f0 0b 06              addi.s8	r3, 0x6
 c8 d2                 addi.s8	r4, -0x2e
 cc 0c                 cmpi.s8	r4, 0xc
 d8 d7                 bruge8	-0x29 <L2>
 ce 26                 cmpi.s8	r6, 0x26
 d9 d3                 brsge8	-0x2d <L2>
 ce 1a                 cmpi.s8	r6, 0x1a
 f8 2c                 cset.sge	r4
 f2 14                 add	r2, r4
 cb fa                 addi.s8	r7, -0x6
 f6 2f                 tst16	r7
 d1 cd                 brne8	-0x33 <L3>
 d4 b5                 jmp8	-0x4b <L0>
<L4>:
 30                    ldsp16	r4, [sp+0x2]
 f2 22                 add	r4, r2
 f0 f0 02              stm16	[0x102], r4
 d7 01                 sys	debug_break
 f0 d0 02              ldm16	r4, [0x102]
 cc 3d                 cmpi.s8	r4, 0x3d
 f8 04                 cset.eq	r4
 f0 6f 3e              leave	0x3e

<platform_physics()>:
 f0 6e 04              enter	0x4
 f0 06 80 0a           ldi16	r2, 0xa80
 c3 6c                 ldi8	r7, 0x6c
 f0 07 06 ff           ldi16	r3, 0xff06
 f0 01 18              ldi8	r1, 0x18
 f0 98 01              ldm8u	r6, [0x101]
 fa 56                 lsl16i	r6, 0x6
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 c5 fd ff              ldi16	r5, 0xfffd
 75                    stsp16	[sp+0x2], r5
 d4 0a                 jmp8	0xa <L2>
<L0>:
 f1 1d                 mov	r3, r5
<L1>:
 f2 2c                 add	r7, r0
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d0 4c                 breq8	0x4c <L4>
<L2>:
 f1 07                 mov	r0, r7
 f0 0c 19              cmpi.s8	r0, 0x19
 0c                    mov	r7, r4
 35                    ldsp16	r5, [sp+0x2]
 fd 7d                 cmov.sge	r7, r5
 f2 28                 add	r6, r0
 f1 27                 mov	r5, r3
 c9 22                 addi.s8	r5, 0x22
 f2 13                 add	r2, r3
 f0 0f df              cmpi.s8	r3, -0x21
 d3 e0                 brslt8	-0x20 <L0>
 c4 7f 01              ldi16	r4, 0x17f
 5a                    stsp16	[sp+0x0], r6
 12                    add	r4, r6
 c6 7e 21              ldi16	r6, 0x217e
 38                    cmp	r6, r4
 d2 1f                 brult8	0x1f <L3>
 c4 40 f5              ldi16	r4, 0xf540
 f2 22                 add	r4, r2
 c6 7f 03              ldi16	r6, 0x37f
 38                    cmp	r6, r4
 f1 1d                 mov	r3, r5
 2a                    ldsp16	r6, [sp+0x0]
 a0                    xor	r4, r4
 d2 c8                 brult8	-0x38 <L1>
 f0 06 80 0a           ldi16	r2, 0xa80
 f1 1c                 mov	r3, r4
 f2 2c                 add	r7, r0
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d1 c2                 brne8	-0x3e <L2>
 d4 0c                 jmp8	0xc <L4>
<L3>:
 f1 1d                 mov	r3, r5
 2a                    ldsp16	r6, [sp+0x0]
 a0                    xor	r4, r4
 f2 2c                 add	r7, r0
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d1 b4                 brne8	-0x4c <L2>
<L4>:
 f2 16                 add	r2, r6
 f0 e8 02              stm16	[0x102], r2
 d7 01                 sys	debug_break
 c4 06 19              ldi16	r4, 0x1906
 f0 d4 02              ldm16	r5, [0x102]
 34                    cmp	r5, r4
 f8 04                 cset.eq	r4
 f0 6f 04              leave	0x4

<platform_physics_float()>:
 f0 6e 12              enter	0x12
 c2 18                 ldi8	r6, 0x18
 f2 42                 sub	r2, r2
 f0 07 28 42           ldi16	r3, 0x4228
 a0                    xor	r4, r4
 c5 d8 3f              ldi16	r5, 0x3fd8
 f0 7e 06              stsp32	[sp+0x6], q2
 f2 30                 sub	r0, r0
 f0 05 7a c0           ldi16	r1, 0xc07a
 f0 90 01              ldm8u	r4, [0x101]
 ff 0d                 u16tof
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 d7 01                 sys	debug_break
 d4 07                 jmp8	0x7 <L2>
<L0>:
 f4 12                 ldsp16	r6, [sp+0x4]
<L1>:
 f4 b6                 dec16	r6
 8a                    tst8	r6
 d0 71                 breq8	0x71 <L3>
<L2>:
 f0 7d 0a              stsp32	[sp+0xa], q1
 f0 7c 0e              stsp32	[sp+0xe], q0
 f4 52                 stsp16	[sp+0x4], r6
 f0 78 06              ldsp32	q0, [sp+0x6]
 f2 68                 mov32	q2, q0
 aa                    xor	r6, r6
 c7 c0 3e              ldi16	r7, 0x3ec0
 ff 14                 fcmp
 a0                    xor	r4, r4
 c5 40 3d              ldi16	r5, 0x3d40
 ce 01                 cmpi.s8	r6, 0x1
 fb 25                 cmov.eq	r4, r5
 f1 1c                 mov	r3, r4
 f2 42                 sub	r2, r2
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f2 6a                 mov32	q3, q0
 ff 00                 fadd
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f2 68                 mov32	q2, q0
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 f0 7e 06              stsp32	[sp+0x6], q2
 f0 7a 0a              ldsp32	q2, [sp+0xa]
 f0 7b 0e              ldsp32	q3, [sp+0xe]
 ff 00                 fadd
 f2 66                 mov32	q1, q2
 02                    mov	r4, r6
 07                    mov	r5, r7
 aa                    xor	r6, r6
 c7 08 3f              ldi16	r7, 0x3f08
 ff 00                 fadd
 f2 62                 mov32	q0, q2
 af                    xor	r7, r7
 ff 14                 fcmp
 ce 01                 cmpi.s8	r6, 0x1
 d1 ae                 brne8	-0x52 <L0>
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 ff 0e                 ftos16
 c8 05                 addi.s8	r4, 0x5
 c1 84                 ldi8	r5, 0x84
 34                    cmp	r5, r4
 d2 a3                 brult8	-0x5d <L0>
 f2 69                 mov32	q2, q1
 ff 0e                 ftos16
 c8 d5                 addi.s8	r4, -0x2b
 cc 0e                 cmpi.s8	r4, 0xe
 f4 12                 ldsp16	r6, [sp+0x4]
 d8 99                 bruge8	-0x67 <L1>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f2 42                 sub	r2, r2
 f0 07 28 42           ldi16	r3, 0x4228
 f4 b6                 dec16	r6
 8a                    tst8	r6
 d1 8f                 brne8	-0x71 <L2>
<L3>:
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f2 6b                 mov32	q3, q1
 ff 00                 fadd
 f0 04 04 01           ldi16	r0, 0x104
 f0 6b 80              st32	[r0], q2
 d7 01                 sys	debug_break
 c6 00 30              ldi16	r6, 0x3000
 c7 c8 42              ldi16	r7, 0x42c8
 f0 6a 80              ld32	q2, [r0]
 ff 14                 fcmp
 f6 2e                 tst16	r6
 f8 04                 cset.eq	r4
 f0 6f 12              leave	0x12

<particle_update()>:
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 80                 adjsp	-0x80
 d6 ec                 adjsp	-0x14
 af                    xor	r7, r7
 f0 00 fd              ldi8	r0, 0xfd
 f0 11 06              leasp	r1, 0x6
 0b                    mov	r6, r7
<L0>:
 7a                    stsp16	[sp+0x2], r6
 5f                    stsp16	[sp+0x0], r7
 c0 25                 ldi8	r4, 0x25
 f3 1c                 mulu8.w	r7, r4
 fa a8                 lsr16i	r7, 0x8
 20                    ldsp16	r4, [sp+0x0]
 23                    sub	r4, r7
 c1 fe                 ldi8	r5, 0xfe
 81                    and	r4, r5
 f4 8c                 lsr16.1	r4
 13                    add	r4, r7
 2f                    ldsp16	r7, [sp+0x0]
 c1 cd                 ldi8	r5, 0xcd
 f3 1d                 mulu8.w	r7, r5
 fa aa                 lsr16i	r7, 0xa
 c1 05                 ldi8	r5, 0x5
 f3 1d                 mulu8.w	r7, r5
 06                    mov	r5, r6
 fa 82                 lsr16i	r5, 0x2
 f0 98 01              ldm8u	r6, [0x101]
 19                    add	r6, r5
 fa 72                 lsr16i	r4, 0x2
 c1 07                 ldi8	r5, 0x7
 f3 11                 mulu8.w	r4, r5
 ee d2 1e              st16	[r1-2], r6
 25                    ldsp16	r5, [sp+0x0]
 27                    sub	r5, r7
 2f                    ldsp16	r7, [sp+0x0]
 09                    mov	r6, r5
 ca fc                 addi.s8	r6, -0x4
 ee c2 23              st8	[r1+3], r6
 3a                    ldsp16	r6, [sp+0x2]
 c9 14                 addi.s8	r5, 0x14
 95                    zext8	r5
 ee b2 20              st16	[r1+0], r5
 07                    mov	r5, r7
 24                    sub	r5, r4
 27                    sub	r5, r7
 f2 24                 add	r5, r0
 ee a2 22              st8	[r1+2], r5
 f4 a8                 inc16	r0
 f4 af                 inc16	r7
 f0 09 06              addi.s8	r1, 0x6
 f4 ae                 inc16	r6
 ce 18                 cmpi.s8	r6, 0x18
 d1 b0                 brne8	-0x50 <L0>
 f2 30                 sub	r0, r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 f0 12 08              leasp	r2, 0x8
 d7 01                 sys	debug_break
 f0 01 01              ldi8	r1, 0x1
 c2 01                 ldi8	r6, 0x1
<L1>:
 ed 84 21              ld8u	r4, [r2+1]
 f4 ac                 inc16	r4
 ee 84 21              st8	[r2+1], r4
 f6 44                 sext8	r4
 ed b4 1e              ld16	r5, [r2-2]
 14                    add	r5, r4
 ed 84 20              ld8u	r4, [r2+0]
 f6 44                 sext8	r4
 ed f4 1c              ld16	r7, [r2-4]
 1c                    add	r7, r4
 ee f4 1c              st16	[r2-4], r7
 ee b4 1e              st16	[r2-2], r5
 03                    mov	r4, r7
 0e                    mov	r7, r6
 d7 27                 sys	draw_filled_rect_white
 f0 0a 06              addi.s8	r2, 0x6
 f0 08 06              addi.s8	r0, 0x6
 c0 90                 ldi8	r4, 0x90
 f5 04                 cmp	r0, r4
 d1 d3                 brne8	-0x2d <L1>
 d7 01                 sys	debug_break
 f0 44 00 05           ldm8u	r4, [0x500]
 f9 33                 testand8	r1, r4
 f8 05                 cset.eq	r5
 f0 44 1b 06           ldm8u	r4, [0x61b]
 f4 8c                 lsr16.1	r4
 81                    and	r4, r5
 d6 7f                 adjsp	0x7f
 d6 15                 adjsp	0x15
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

<tile_background()>:
 b2                    push16	r2
 b0                    push16	r0
 f2 30                 sub	r0, r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 f0 98 08              ldm8u	r6, [0x108]
 c4 16 1c              ldi16	r4, 0x1c16
 c1 00                 ldi8	r5, 0x0
 d7 22                 sys	set_sprite
 f2 36                 sub	r0, r6
 c6 00 0b              ldi16	r6, 0xb00
 f1 20                 mov	r4, r0
 a5                    xor	r5, r5
 c7 11 08              ldi16	r7, 0x811
 f0 02 11              ldi8	r2, 0x11
 f2 30                 sub	r0, r0
 d7 3e                 sys	draw_tilemap
 d7 01                 sys	debug_break
 c0 01                 ldi8	r4, 0x1
 f0 45 00 05           ldm8u	r5, [0x500]
 84                    and	r5, r4
 85                    tst8	r5
 f8 05                 cset.eq	r5
 f0 44 05 05           ldm8u	r4, [0x505]
 81                    and	r4, r5
 b8                    pop16	r0
 ba                    pop16	r2
 ef                    ret

<animated_actors()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 27                 sys	draw_filled_rect_white
 d7 01                 sys	debug_break
 c4 38 1c              ldi16	r4, 0x1c38
 c1 00                 ldi8	r5, 0x0
 d7 22                 sys	set_sprite
 c1 03                 ldi8	r5, 0x3
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c1 13                 ldi8	r5, 0x13
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c1 23                 ldi8	r5, 0x23
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c1 33                 ldi8	r5, 0x33
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 24                 sys	draw_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 24                 sys	draw_plus_mask
 d7 01                 sys	debug_break
 c0 18                 ldi8	r4, 0x18
 f0 45 00 05           ldm8u	r5, [0x500]
 84                    and	r5, r4
 cd 10                 cmpi.s8	r5, 0x10
 f8 04                 cset.eq	r4
 ef                    ret

<sprite_effects()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 c4 5a 1c              ldi16	r4, 0x1c5a
 c1 00                 ldi8	r5, 0x0
 d7 22                 sys	set_sprite
 c1 03                 ldi8	r5, 0x3
 aa                    xor	r6, r6
 a0                    xor	r4, r4
 d7 25                 sys	draw_self_masked
 c0 02                 ldi8	r4, 0x2
 d7 26                 sys	draw_erase
 c0 10                 ldi8	r4, 0x10
 d7 25                 sys	draw_self_masked
 c0 12                 ldi8	r4, 0x12
 d7 26                 sys	draw_erase
 c0 20                 ldi8	r4, 0x20
 d7 25                 sys	draw_self_masked
 c0 22                 ldi8	r4, 0x22
 d7 26                 sys	draw_erase
 c0 30                 ldi8	r4, 0x30
 d7 25                 sys	draw_self_masked
 c0 32                 ldi8	r4, 0x32
 d7 26                 sys	draw_erase
 c0 40                 ldi8	r4, 0x40
 d7 25                 sys	draw_self_masked
 c0 42                 ldi8	r4, 0x42
 d7 26                 sys	draw_erase
 c0 50                 ldi8	r4, 0x50
 d7 25                 sys	draw_self_masked
 c0 52                 ldi8	r4, 0x52
 d7 26                 sys	draw_erase
 c0 60                 ldi8	r4, 0x60
 d7 25                 sys	draw_self_masked
 c0 62                 ldi8	r4, 0x62
 d7 26                 sys	draw_erase
 c0 70                 ldi8	r4, 0x70
 d7 25                 sys	draw_self_masked
 c0 72                 ldi8	r4, 0x72
 d7 26                 sys	draw_erase
 c1 18                 ldi8	r5, 0x18
 a0                    xor	r4, r4
 d7 25                 sys	draw_self_masked
 c0 02                 ldi8	r4, 0x2
 d7 26                 sys	draw_erase
 c0 10                 ldi8	r4, 0x10
 d7 25                 sys	draw_self_masked
 c0 12                 ldi8	r4, 0x12
 d7 26                 sys	draw_erase
 c0 20                 ldi8	r4, 0x20
 d7 25                 sys	draw_self_masked
 c0 22                 ldi8	r4, 0x22
 d7 26                 sys	draw_erase
 c0 30                 ldi8	r4, 0x30
 d7 25                 sys	draw_self_masked
 c0 32                 ldi8	r4, 0x32
 d7 26                 sys	draw_erase
 c0 40                 ldi8	r4, 0x40
 d7 25                 sys	draw_self_masked
 c0 42                 ldi8	r4, 0x42
 d7 26                 sys	draw_erase
 c0 50                 ldi8	r4, 0x50
 d7 25                 sys	draw_self_masked
 c0 52                 ldi8	r4, 0x52
 d7 26                 sys	draw_erase
 c0 60                 ldi8	r4, 0x60
 d7 25                 sys	draw_self_masked
 c0 62                 ldi8	r4, 0x62
 d7 26                 sys	draw_erase
 c0 70                 ldi8	r4, 0x70
 d7 25                 sys	draw_self_masked
 c0 72                 ldi8	r4, 0x72
 d7 26                 sys	draw_erase
 d7 01                 sys	debug_break
 f0 44 00 05           ldm8u	r4, [0x500]
 c1 08                 ldi8	r5, 0x8
 84                    and	r5, r4
 85                    tst8	r5
 f8 05                 cset.eq	r5
 f0 44 01 05           ldm8u	r4, [0x501]
 fa 74                 lsr16i	r4, 0x4
 81                    and	r4, r5
 ef                    ret

<raw_bitmaps()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 c4 64 1c              ldi16	r4, 0x1c64
 c1 00                 ldi8	r5, 0x0
 d7 22                 sys	set_sprite
 c1 02                 ldi8	r5, 0x2
 aa                    xor	r6, r6
 c4 fd ff              ldi16	r4, 0xfffd
 d7 25                 sys	draw_self_masked
 c0 08                 ldi8	r4, 0x8
 d7 25                 sys	draw_self_masked
 c0 13                 ldi8	r4, 0x13
 d7 25                 sys	draw_self_masked
 c0 1e                 ldi8	r4, 0x1e
 d7 25                 sys	draw_self_masked
 c0 29                 ldi8	r4, 0x29
 d7 25                 sys	draw_self_masked
 c0 34                 ldi8	r4, 0x34
 d7 25                 sys	draw_self_masked
 c0 3f                 ldi8	r4, 0x3f
 d7 25                 sys	draw_self_masked
 c0 4a                 ldi8	r4, 0x4a
 d7 25                 sys	draw_self_masked
 c0 55                 ldi8	r4, 0x55
 d7 25                 sys	draw_self_masked
 c0 60                 ldi8	r4, 0x60
 d7 25                 sys	draw_self_masked
 c1 0f                 ldi8	r5, 0xf
 c4 fd ff              ldi16	r4, 0xfffd
 d7 25                 sys	draw_self_masked
 c0 08                 ldi8	r4, 0x8
 d7 25                 sys	draw_self_masked
 c0 13                 ldi8	r4, 0x13
 d7 25                 sys	draw_self_masked
 c0 1e                 ldi8	r4, 0x1e
 d7 25                 sys	draw_self_masked
 c0 29                 ldi8	r4, 0x29
 d7 25                 sys	draw_self_masked
 c0 34                 ldi8	r4, 0x34
 d7 25                 sys	draw_self_masked
 c0 3f                 ldi8	r4, 0x3f
 d7 25                 sys	draw_self_masked
 c0 4a                 ldi8	r4, 0x4a
 d7 25                 sys	draw_self_masked
 c0 55                 ldi8	r4, 0x55
 d7 25                 sys	draw_self_masked
 c0 60                 ldi8	r4, 0x60
 d7 25                 sys	draw_self_masked
 d7 01                 sys	debug_break
 f0 44 00 05           ldm8u	r4, [0x500]
 fa 38                 lsl16i	r4, 0x8
 f6 2c                 tst16	r4
 f8 25                 cset.slt	r5
 f0 44 06 05           ldm8u	r4, [0x506]
 f6 44                 sext8	r4
 f6 2c                 tst16	r4
 f8 2c                 cset.sge	r4
 81                    and	r4, r5
 ef                    ret

<score_text()>:
 f0 6e 0e              enter	0xe
 f2 4b                 sub	r3, r3
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 c4 48 22              ldi16	r4, 0x2248
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 d7 01                 sys	debug_break
 f0 d0 09              ldm16	r4, [0x109]
 f4 60                 stsp16	[sp+0x8], r4
 f0 12 08              leasp	r2, 0x8
 c6 cf 0b              ldi16	r6, 0xbcf
 a0                    xor	r4, r4
 c1 07                 ldi8	r5, 0x7
 d7 35                 sys	draw_textfv
 f2 62                 mov32	q0, q2
 c0 2e                 ldi8	r4, 0x2e
 f4 58                 stsp16	[sp+0x6], r4
 f0 12 06              leasp	r2, 0x6
 c6 88 0b              ldi16	r6, 0xb88
 a0                    xor	r4, r4
 c1 12                 ldi8	r5, 0x12
 d7 35                 sys	draw_textfv
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 c0 11                 ldi8	r4, 0x11
 c1 18                 ldi8	r5, 0x18
 f4 68                 stsp16	[sp+0xa], r4
 f4 71                 stsp16	[sp+0xc], r5
 f0 12 0a              leasp	r2, 0xa
 c6 d8 0b              ldi16	r6, 0xbd8
 a0                    xor	r4, r4
 c1 1d                 ldi8	r5, 0x1d
 f4 52                 stsp16	[sp+0x4], r6
 d7 35                 sys	draw_textfv
 d7 01                 sys	debug_break
 f0 0c 3c              cmpi.s8	r0, 0x3c
 d1 09                 brne8	0x9 <L0>
 2a                    ldsp16	r6, [sp+0x0]
 ce 2a                 cmpi.s8	r6, 0x2a
 d1 04                 brne8	0x4 <L0>
 cc 30                 cmpi.s8	r4, 0x30
 f8 03                 cset.eq	r3
<L0>:
 f1 23                 mov	r4, r3
 f0 6f 0e              leave	0xe

<dialog_text()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 c4 48 22              ldi16	r4, 0x2248
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 d7 01                 sys	debug_break
 c6 90 0b              ldi16	r6, 0xb90
 a0                    xor	r4, r4
 c1 07                 ldi8	r5, 0x7
 d7 33                 sys	draw_text
 c2 48                 ldi8	r6, 0x48
 c3 17                 ldi8	r7, 0x17
 f0 69 8c              cmp32	q2, q3
 f8 04                 cset.eq	r4
 d7 01                 sys	debug_break
 ef                    ret

<title_text()>:
 b1                    push16	r1
 b0                    push16	r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 c4 6e 1c              ldi16	r4, 0x1c6e
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 d7 01                 sys	debug_break
 c6 e9 0b              ldi16	r6, 0xbe9
 c0 09                 ldi8	r4, 0x9
 c1 1a                 ldi8	r5, 0x1a
 d7 33                 sys	draw_text
 f2 62                 mov32	q0, q2
 c4 48 22              ldi16	r4, 0x2248
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 c6 e1 0b              ldi16	r6, 0xbe1
 c0 27                 ldi8	r4, 0x27
 c1 31                 ldi8	r5, 0x31
 d7 33                 sys	draw_text
 f0 0c 75              cmpi.s8	r0, 0x75
 f8 05                 cset.eq	r5
 cc 51                 cmpi.s8	r4, 0x51
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 d7 01                 sys	debug_break
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<display_transfer()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 27                 sys	draw_filled_rect_white
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 c2 2b                 ldi8	r6, 0x2b
 c3 0d                 ldi8	r7, 0xd
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 c1 01                 ldi8	r5, 0x1
 c0 01                 ldi8	r4, 0x1
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f0 44 00 05           ldm8u	r4, [0x500]
 81                    and	r4, r5
 80                    tst8	r4
 f8 05                 cset.eq	r5
 f0 44 ff 08           ldm8u	r4, [0x8ff]
 f6 44                 sext8	r4
 f6 2c                 tst16	r4
 f8 2c                 cset.sge	r4
 81                    and	r4, r5
 ef                    ret

<game_frame()>:
 f0 6e 02              enter	0x2
 f0 c4 0c              ldm16	r1, [0x10c]
 f0 80 0b              ldm8u	r0, [0x10b]
 c4 48 22              ldi16	r4, 0x2248
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 e1 f7 03              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 f2 03              call16	avm_poll_buttons
 c1 40                 ldi8	r5, 0x40
 d7 29                 sys	buttons
 81                    and	r4, r5
 f1 19                 mov	r3, r1
 f0 0b 03              addi.s8	r3, 0x3
 80                    tst8	r4
 fb 19                 cmov.eq	r3, r1
 f1 23                 mov	r4, r3
 c8 d2                 addi.s8	r4, -0x2e
 cc 0c                 cmpi.s8	r4, 0xc
 f8 12                 cset.ult	r2
 f2 10                 add	r2, r0
 c0 08                 ldi8	r4, 0x8
 e1 e2 03              call16	avm_just_pressed
 f1 0c                 mov	r1, r4
 f0 ec 0c              stm16	[0x10c], r3
 f0 a8 0b              stm8	[0x10b], r2
 a0                    xor	r4, r4
 c2 80                 ldi8	r6, 0x80
 a5                    xor	r5, r5
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 c1 30                 ldi8	r5, 0x30
 c3 10                 ldi8	r7, 0x10
 d7 27                 sys	draw_filled_rect_white
 f0 00 01              ldi8	r0, 0x1
 c2 08                 ldi8	r6, 0x8
 c3 01                 ldi8	r7, 0x1
 c1 33                 ldi8	r5, 0x33
 d7 28                 sys	draw_filled_rect_black
 c0 0d                 ldi8	r4, 0xd
 c1 34                 ldi8	r5, 0x34
 d7 28                 sys	draw_filled_rect_black
 c0 1a                 ldi8	r4, 0x1a
 c1 35                 ldi8	r5, 0x35
 d7 28                 sys	draw_filled_rect_black
 c0 27                 ldi8	r4, 0x27
 c1 36                 ldi8	r5, 0x36
 d7 28                 sys	draw_filled_rect_black
 c0 34                 ldi8	r4, 0x34
 c1 33                 ldi8	r5, 0x33
 d7 28                 sys	draw_filled_rect_black
 c0 41                 ldi8	r4, 0x41
 c1 34                 ldi8	r5, 0x34
 d7 28                 sys	draw_filled_rect_black
 c0 4e                 ldi8	r4, 0x4e
 c1 35                 ldi8	r5, 0x35
 d7 28                 sys	draw_filled_rect_black
 c0 5b                 ldi8	r4, 0x5b
 c1 36                 ldi8	r5, 0x36
 d7 28                 sys	draw_filled_rect_black
 c0 68                 ldi8	r4, 0x68
 c1 33                 ldi8	r5, 0x33
 d7 28                 sys	draw_filled_rect_black
 c0 75                 ldi8	r4, 0x75
 c1 34                 ldi8	r5, 0x34
 d7 28                 sys	draw_filled_rect_black
 c3 28                 ldi8	r7, 0x28
 c0 24                 ldi8	r4, 0x24
 f9 07                 testand8	r0, r1
 fb 7c                 cmov.ne	r7, r4
 c4 3e 22              ldi16	r4, 0x223e
 c1 00                 ldi8	r5, 0x0
 d7 22                 sys	set_sprite
 aa                    xor	r6, r6
 f1 23                 mov	r4, r3
 07                    mov	r5, r7
 d7 25                 sys	draw_self_masked
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 d7 25                 sys	draw_self_masked
 c0 28                 ldi8	r4, 0x28
 c1 1b                 ldi8	r5, 0x1b
 d7 25                 sys	draw_self_masked
 c0 44                 ldi8	r4, 0x44
 c1 12                 ldi8	r5, 0x12
 d7 25                 sys	draw_self_masked
 c0 60                 ldi8	r4, 0x60
 c1 1b                 ldi8	r5, 0x1b
 d7 25                 sys	draw_self_masked
 f1 72                 zext8	r2
 f0 3a 00              stsp16	[sp+0x0], r2
 f0 12 00              leasp	r2, 0x0
 c6 c6 0b              ldi16	r6, 0xbc6
 a0                    xor	r4, r4
 c1 07                 ldi8	r5, 0x7
 d7 35                 sys	draw_textfv
 a0                    xor	r4, r4
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f0 d0 0c              ldm16	r4, [0x10c]
 cc 33                 cmpi.s8	r4, 0x33
 d1 0f                 brne8	0xf <L1>
 f0 90 0b              ldm8u	r4, [0x10b]
 cc 03                 cmpi.s8	r4, 0x3
 a0                    xor	r4, r4
 d1 04                 brne8	0x4 <L0>
 f0 44 b3 07           ldm8u	r4, [0x7b3]
<L0>:
 f0 6f 02              leave	0x2
<L1>:
 a0                    xor	r4, r4
 f0 6f 02              leave	0x2

<framebuffer_fill()>:
 b1                    push16	r1
 b0                    push16	r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 d7 27                 sys	draw_filled_rect_white
 c4 ff 03              ldi16	r4, 0x3ff
 c5 00 05              ldi16	r5, 0x500
 d7 01                 sys	debug_break
 f0 00 ff              ldi8	r0, 0xff
 c3 01                 ldi8	r7, 0x1
<L0>:
 f7 09                 ld8u	r1, [r5+]
 f6 2c                 tst16	r4
 f8 0e                 cset.ne	r6
 f4 b4                 dec16	r4
 f5 08                 cmp	r1, r0
 d1 04                 brne8	0x4 <L1>
 8b                    and	r6, r7
 8a                    tst8	r6
 d1 f0                 brne8	-0x10 <L0>
<L1>:
 f5 08                 cmp	r1, r0
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<outline_rectangles()>:
 b1                    push16	r1
 b0                    push16	r0
 f2 30                 sub	r0, r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 f0 01 01              ldi8	r1, 0x1
 c0 03                 ldi8	r4, 0x3
 c2 14                 ldi8	r6, 0x14
 c3 01                 ldi8	r7, 0x1
 c1 04                 ldi8	r5, 0x4
 d7 27                 sys	draw_filled_rect_white
 c1 16                 ldi8	r5, 0x16
 d7 27                 sys	draw_filled_rect_white
 c1 05                 ldi8	r5, 0x5
 c2 01                 ldi8	r6, 0x1
 c3 11                 ldi8	r7, 0x11
 d7 27                 sys	draw_filled_rect_white
 c0 16                 ldi8	r4, 0x16
 d7 27                 sys	draw_filled_rect_white
 c0 23                 ldi8	r4, 0x23
 c2 16                 ldi8	r6, 0x16
 c3 01                 ldi8	r7, 0x1
 c1 04                 ldi8	r5, 0x4
 d7 27                 sys	draw_filled_rect_white
 c1 16                 ldi8	r5, 0x16
 d7 27                 sys	draw_filled_rect_white
 c1 05                 ldi8	r5, 0x5
 c2 01                 ldi8	r6, 0x1
 c3 11                 ldi8	r7, 0x11
 d7 27                 sys	draw_filled_rect_white
 c0 38                 ldi8	r4, 0x38
 d7 27                 sys	draw_filled_rect_white
 c0 43                 ldi8	r4, 0x43
 c2 18                 ldi8	r6, 0x18
 c3 01                 ldi8	r7, 0x1
 c1 04                 ldi8	r5, 0x4
 d7 27                 sys	draw_filled_rect_white
 c1 16                 ldi8	r5, 0x16
 d7 27                 sys	draw_filled_rect_white
 c1 05                 ldi8	r5, 0x5
 c2 01                 ldi8	r6, 0x1
 c3 11                 ldi8	r7, 0x11
 d7 27                 sys	draw_filled_rect_white
 c0 5a                 ldi8	r4, 0x5a
 d7 27                 sys	draw_filled_rect_white
 c0 63                 ldi8	r4, 0x63
 c2 1a                 ldi8	r6, 0x1a
 c3 01                 ldi8	r7, 0x1
 c1 04                 ldi8	r5, 0x4
 d7 27                 sys	draw_filled_rect_white
 c1 16                 ldi8	r5, 0x16
 d7 27                 sys	draw_filled_rect_white
 c1 05                 ldi8	r5, 0x5
 c2 01                 ldi8	r6, 0x1
 c3 11                 ldi8	r7, 0x11
 d7 27                 sys	draw_filled_rect_white
 c0 7c                 ldi8	r4, 0x7c
 d7 27                 sys	draw_filled_rect_white
 c0 03                 ldi8	r4, 0x3
 c2 14                 ldi8	r6, 0x14
 c3 01                 ldi8	r7, 0x1
 c1 24                 ldi8	r5, 0x24
 d7 27                 sys	draw_filled_rect_white
 c1 3a                 ldi8	r5, 0x3a
 d7 27                 sys	draw_filled_rect_white
 c1 25                 ldi8	r5, 0x25
 c2 01                 ldi8	r6, 0x1
 c3 15                 ldi8	r7, 0x15
 d7 27                 sys	draw_filled_rect_white
 c0 16                 ldi8	r4, 0x16
 d7 27                 sys	draw_filled_rect_white
 c0 23                 ldi8	r4, 0x23
 c2 16                 ldi8	r6, 0x16
 c3 01                 ldi8	r7, 0x1
 c1 24                 ldi8	r5, 0x24
 d7 27                 sys	draw_filled_rect_white
 c1 3a                 ldi8	r5, 0x3a
 d7 27                 sys	draw_filled_rect_white
 c1 25                 ldi8	r5, 0x25
 c2 01                 ldi8	r6, 0x1
 c3 15                 ldi8	r7, 0x15
 d7 27                 sys	draw_filled_rect_white
 c0 38                 ldi8	r4, 0x38
 d7 27                 sys	draw_filled_rect_white
 c0 43                 ldi8	r4, 0x43
 c2 18                 ldi8	r6, 0x18
 c3 01                 ldi8	r7, 0x1
 c1 24                 ldi8	r5, 0x24
 d7 27                 sys	draw_filled_rect_white
 c1 3a                 ldi8	r5, 0x3a
 d7 27                 sys	draw_filled_rect_white
 c1 25                 ldi8	r5, 0x25
 c2 01                 ldi8	r6, 0x1
 c3 15                 ldi8	r7, 0x15
 d7 27                 sys	draw_filled_rect_white
 c0 5a                 ldi8	r4, 0x5a
 d7 27                 sys	draw_filled_rect_white
 c0 63                 ldi8	r4, 0x63
 c2 1a                 ldi8	r6, 0x1a
 c3 01                 ldi8	r7, 0x1
 c1 24                 ldi8	r5, 0x24
 d7 27                 sys	draw_filled_rect_white
 c1 3a                 ldi8	r5, 0x3a
 d7 27                 sys	draw_filled_rect_white
 c1 25                 ldi8	r5, 0x25
 c2 01                 ldi8	r6, 0x1
 c3 15                 ldi8	r7, 0x15
 d7 27                 sys	draw_filled_rect_white
 c0 7c                 ldi8	r4, 0x7c
 d7 27                 sys	draw_filled_rect_white
 d7 01                 sys	debug_break
 c0 10                 ldi8	r4, 0x10
 f0 45 0f 05           ldm8u	r5, [0x50f]
 84                    and	r5, r4
 85                    tst8	r5
 d1 05                 brne8	0x5 <L1>
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret
<L1>:
 f0 46 00 05           ldm8u	r6, [0x500]
 f0 45 8f 05           ldm8u	r5, [0x58f]
 f9 3b                 testand8	r1, r6
 d1 ef                 brne8	-0x11 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 d3 e9                 brslt8	-0x17 <L0>
 f0 45 2f 05           ldm8u	r5, [0x52f]
 84                    and	r5, r4
 85                    tst8	r5
 d0 e1                 breq8	-0x1f <L0>
 f0 46 20 05           ldm8u	r6, [0x520]
 f0 45 af 05           ldm8u	r5, [0x5af]
 f9 3b                 testand8	r1, r6
 d1 d5                 brne8	-0x2b <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 d3 cf                 brslt8	-0x31 <L0>
 f0 45 4f 05           ldm8u	r5, [0x54f]
 84                    and	r5, r4
 85                    tst8	r5
 d0 c7                 breq8	-0x39 <L0>
 f0 46 40 05           ldm8u	r6, [0x540]
 f0 45 cf 05           ldm8u	r5, [0x5cf]
 f9 3b                 testand8	r1, r6
 d1 bb                 brne8	-0x45 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 d3 b5                 brslt8	-0x4b <L0>
 f0 45 6f 05           ldm8u	r5, [0x56f]
 84                    and	r5, r4
 85                    tst8	r5
 d0 ad                 breq8	-0x53 <L0>
 f0 46 60 05           ldm8u	r6, [0x560]
 f0 45 ef 05           ldm8u	r5, [0x5ef]
 f9 3b                 testand8	r1, r6
 d1 a1                 brne8	-0x5f <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 d3 9b                 brslt8	-0x65 <L0>
 f0 45 0f 07           ldm8u	r5, [0x70f]
 84                    and	r5, r4
 85                    tst8	r5
 d0 93                 breq8	-0x6d <L0>
 f0 46 00 07           ldm8u	r6, [0x700]
 f0 45 8f 07           ldm8u	r5, [0x78f]
 f9 3b                 testand8	r1, r6
 d1 87                 brne8	-0x79 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 d3 81                 brslt8	-0x7f <L0>
 f0 45 2f 07           ldm8u	r5, [0x72f]
 84                    and	r5, r4
 85                    tst8	r5
 da 78 ff              breq16	-0x88 <L0>
 f0 46 20 07           ldm8u	r6, [0x720]
 f0 45 af 07           ldm8u	r5, [0x7af]
 f9 3b                 testand8	r1, r6
 db 6b ff              brne16	-0x95 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 de 64 ff              brslt16	-0x9c <L0>
 f0 45 4f 07           ldm8u	r5, [0x74f]
 84                    and	r5, r4
 85                    tst8	r5
 da 5b ff              breq16	-0xa5 <L0>
 f0 46 40 07           ldm8u	r6, [0x740]
 f0 45 cf 07           ldm8u	r5, [0x7cf]
 f9 3b                 testand8	r1, r6
 db 4e ff              brne16	-0xb2 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 de 47 ff              brslt16	-0xb9 <L0>
 f0 45 6f 07           ldm8u	r5, [0x76f]
 84                    and	r5, r4
 85                    tst8	r5
 da 3e ff              breq16	-0xc2 <L0>
 f0 44 60 07           ldm8u	r4, [0x760]
 f9 33                 testand8	r1, r4
 f8 04                 cset.eq	r4
 f0 45 ef 07           ldm8u	r5, [0x7ef]
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 f8 28                 cset.sge	r0
 f9 10                 and	r0, r4
 e0 27 ff              jmp16	-217 <L0>

<filled_rectangles()>:
 b0                    push16	r0
 f2 30                 sub	r0, r0
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d7 01                 sys	debug_break
 c1 04                 ldi8	r5, 0x4
 c3 13                 ldi8	r7, 0x13
 c0 03                 ldi8	r4, 0x3
 c2 14                 ldi8	r6, 0x14
 d7 27                 sys	draw_filled_rect_white
 c0 23                 ldi8	r4, 0x23
 c2 16                 ldi8	r6, 0x16
 d7 27                 sys	draw_filled_rect_white
 c0 43                 ldi8	r4, 0x43
 c2 18                 ldi8	r6, 0x18
 d7 27                 sys	draw_filled_rect_white
 c0 63                 ldi8	r4, 0x63
 c2 1a                 ldi8	r6, 0x1a
 d7 27                 sys	draw_filled_rect_white
 c1 24                 ldi8	r5, 0x24
 c3 17                 ldi8	r7, 0x17
 c0 03                 ldi8	r4, 0x3
 c2 14                 ldi8	r6, 0x14
 d7 27                 sys	draw_filled_rect_white
 c0 23                 ldi8	r4, 0x23
 c2 16                 ldi8	r6, 0x16
 d7 27                 sys	draw_filled_rect_white
 c0 43                 ldi8	r4, 0x43
 c2 18                 ldi8	r6, 0x18
 d7 27                 sys	draw_filled_rect_white
 c0 63                 ldi8	r4, 0x63
 c2 1a                 ldi8	r6, 0x1a
 d7 27                 sys	draw_filled_rect_white
 d7 01                 sys	debug_break
 c0 10                 ldi8	r4, 0x10
 f0 45 0f 05           ldm8u	r5, [0x50f]
 84                    and	r5, r4
 85                    tst8	r5
 d1 04                 brne8	0x4 <L1>
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 ef                    ret
<L1>:
 c1 01                 ldi8	r5, 0x1
 f0 47 00 05           ldm8u	r7, [0x500]
 8d                    and	r7, r5
 f0 46 8f 05           ldm8u	r6, [0x58f]
 8f                    tst8	r7
 d1 ee                 brne8	-0x12 <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 d9 e8                 brsge8	-0x18 <L0>
 f0 46 2f 05           ldm8u	r6, [0x52f]
 88                    and	r6, r4
 8a                    tst8	r6
 d0 e0                 breq8	-0x20 <L0>
 f0 47 20 05           ldm8u	r7, [0x520]
 8d                    and	r7, r5
 f0 46 af 05           ldm8u	r6, [0x5af]
 8f                    tst8	r7
 d1 d4                 brne8	-0x2c <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 d9 ce                 brsge8	-0x32 <L0>
 f0 46 4f 05           ldm8u	r6, [0x54f]
 88                    and	r6, r4
 8a                    tst8	r6
 d0 c6                 breq8	-0x3a <L0>
 f0 47 40 05           ldm8u	r7, [0x540]
 8d                    and	r7, r5
 f0 46 cf 05           ldm8u	r6, [0x5cf]
 8f                    tst8	r7
 d1 ba                 brne8	-0x46 <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 d9 b4                 brsge8	-0x4c <L0>
 f0 46 6f 05           ldm8u	r6, [0x56f]
 88                    and	r6, r4
 8a                    tst8	r6
 d0 ac                 breq8	-0x54 <L0>
 f0 47 60 05           ldm8u	r7, [0x560]
 8d                    and	r7, r5
 f0 46 ef 05           ldm8u	r6, [0x5ef]
 8f                    tst8	r7
 d1 a0                 brne8	-0x60 <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 d9 9a                 brsge8	-0x66 <L0>
 f0 46 0f 07           ldm8u	r6, [0x70f]
 88                    and	r6, r4
 8a                    tst8	r6
 d0 92                 breq8	-0x6e <L0>
 f0 47 00 07           ldm8u	r7, [0x700]
 8d                    and	r7, r5
 f0 46 8f 07           ldm8u	r6, [0x78f]
 8f                    tst8	r7
 d1 86                 brne8	-0x7a <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 d9 80                 brsge8	-0x80 <L0>
 f0 46 2f 07           ldm8u	r6, [0x72f]
 88                    and	r6, r4
 8a                    tst8	r6
 da 77 ff              breq16	-0x89 <L0>
 f0 47 20 07           ldm8u	r7, [0x720]
 8d                    and	r7, r5
 f0 46 af 07           ldm8u	r6, [0x7af]
 8f                    tst8	r7
 db 6a ff              brne16	-0x96 <L0>
 f6 46                 sext8	r6
 f6 2e                 tst16	r6
 df 63 ff              brsge16	-0x9d <L0>
 f0 46 4f 07           ldm8u	r6, [0x74f]
 88                    and	r6, r4
 8a                    tst8	r6
 da 5a ff              breq16	-0xa6 <L0>
 f0 46 40 07           ldm8u	r6, [0x740]
 89                    and	r6, r5
 f0 45 cf 07           ldm8u	r5, [0x7cf]
 8a                    tst8	r6
 db 4d ff              brne16	-0xb3 <L0>
 f6 45                 sext8	r5
 f6 2d                 tst16	r5
 df 46 ff              brsge16	-0xba <L0>
 f0 45 6f 07           ldm8u	r5, [0x76f]
 84                    and	r5, r4
 85                    tst8	r5
 da 3d ff              breq16	-0xc3 <L0>
 c4 ff ff              ldi16	r4, 0xffff
 f0 45 60 07           ldm8u	r5, [0x760]
 a4                    xor	r5, r4
 f0 44 ef 07           ldm8u	r4, [0x7ef]
 f6 44                 sext8	r4
 f6 2c                 tst16	r4
 f8 20                 cset.slt	r0
 f9 14                 and	r0, r5
 e0 26 ff              jmp16	-218 <L0>

<avm_poll_buttons>:
 f0 90 11              ldm8u	r4, [0x111]
 f0 b0 12              stm8	[0x112], r4
 d7 29                 sys	buttons
 f0 b0 11              stm8	[0x111], r4
 ef                    ret

<avm_just_pressed>:
 f0 94 11              ldm8u	r5, [0x111]
 84                    and	r5, r4
 f0 98 12              ldm8u	r6, [0x112]
 88                    and	r6, r4
 8a                    tst8	r6
 f8 06                 cset.eq	r6
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 82                    and	r4, r6
 ef                    ret

<avm_just_released>:
 f0 94 11              ldm8u	r5, [0x111]
 84                    and	r5, r4
 f0 98 12              ldm8u	r6, [0x112]
 88                    and	r6, r4
 8a                    tst8	r6
 f8 0e                 cset.ne	r6
 85                    tst8	r5
 f8 04                 cset.eq	r4
 82                    and	r4, r6
 ef                    ret

<avm_halt>:
 d4 fe                 jmp8	avm_halt

<__avm_terminate>:
 f0 6e 04              enter	0x4
 c4 00 00              ldi16	r4, 0x0
 c1 00                 ldi8	r5, 0x0
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d0 03                 breq8	0x3 <L0>
 e1 00 ee              call16	-4608 <__avm_run_local_dtors>
<L0>:
 c4 15 2b              ldi16	r4, 0x2b15
 c1 00                 ldi8	r5, 0x0
 c6 15 2b              ldi16	r6, 0x2b15
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 26                 breq8	0x26 <L2>
 f0 06 15 2b           ldi16	r2, 0x2b15
 f0 03 00              ldi8	r3, 0x0
 c4 fd ff              ldi16	r4, 0xfffd
 c5 ff ff              ldi16	r5, 0xffff
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f0 04 15 2b           ldi16	r0, 0x2b15
 f0 01 00              ldi8	r1, 0x0
<L1>:
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f7 66                 add32	q1, q2
 f0 63 84              ldp24	q2, [q1]
 ea                    callp	q2
 f2 69                 mov32	q2, q1
 95                    zext8	r5
 f0 69 80              cmp32	q2, q0
 d1 f0                 brne8	-0x10 <L1>
<L2>:
 c4 00 00              ldi16	r4, 0x0
 c1 00                 ldi8	r5, 0x0
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d0 03                 breq8	0x3 <L3>
 e1 bc ed              call16	-4676 <__avm_run_local_dtors>
<L3>:
 f0 6f 04              leave	0x4

<__avm_trap_entry>:
 c4 00 01              ldi16	r4, 0x100
 c5 00 09              ldi16	r5, 0x900
 c6 00 01              ldi16	r6, 0x100
 d7 0f                 sys	memcpy
 c7 00 0a              ldi16	r7, 0xa00
 f1 8f                 setsp	r7
 c4 00 02              ldi16	r4, 0x200
 d4 00                 jmp8	__avm_trap_report

<__avm_trap_report>:
 d6 f9                 adjsp	-0x7
 f1 04                 mov	r0, r4
 f7 22                 ld16	r2, [r4+]
 f5 33                 ld8u	r3, [r4]
 c6 20 02              ldi16	r6, 0x220
 f2 69                 mov32	q2, q1
 e1 19 01              call16	__avm_trap_lookup
 c4 00 05              ldi16	r4, 0x500
 a5                    xor	r5, r5
 c6 00 04              ldi16	r6, 0x400
 e1 1c 09              call16	memset
 c4 74 27              ldi16	r4, 0x2774
 c1 00                 ldi8	r5, 0x0
 d7 31                 sys	set_text_font
 a0                    xor	r4, r4
 d7 32                 sys	set_text_mode
 ed 80 23              ld8u	r4, [r0+3]
 cc 01                 cmpi.s8	r4, 0x1
 d0 16                 breq8	0x16 <L1>
 cc 03                 cmpi.s8	r4, 0x3
 d0 0b                 breq8	0xb <L0>
 cc 02                 cmpi.s8	r4, 0x2
 d1 15                 brne8	0x15 <L2>
 c6 45 27              ldi16	r6, 0x2745
 c3 00                 ldi8	r7, 0x0
 d4 13                 jmp8	0x13 <L3>
<L0>:
 c6 55 27              ldi16	r6, 0x2755
 c3 00                 ldi8	r7, 0x0
 d4 0c                 jmp8	0xc <L3>
<L1>:
 c6 36 27              ldi16	r6, 0x2736
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L3>
<L2>:
 c6 67 27              ldi16	r6, 0x2767
 c3 00                 ldi8	r7, 0x0
<L3>:
 a0                    xor	r4, r4
 c1 05                 ldi8	r5, 0x5
 d7 34                 sys	draw_text_p
 f0 3a 00              stsp16	[sp+0x0], r2
 f0 3b 02              stsp16	[sp+0x2], r3
 ed 90 24              ld16	r4, [r0+4]
 f4 50                 stsp16	[sp+0x4], r4
 f0 11 00              leasp	r1, 0x0
 c6 c1 26              ldi16	r6, 0x26c1
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 0b                 ldi8	r5, 0xb
 f1 11                 mov	r2, r1
 d7 36                 sys	draw_textfv_p
 c6 20 02              ldi16	r6, 0x220
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f0 69 84              cmp32	q2, q1
 d0 15                 breq8	0x15 <L4>
 50                    stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 c6 d2 26              ldi16	r6, 0x26d2
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 f1 11                 mov	r2, r1
 d7 36                 sys	draw_textfv_p
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 d4 0a                 jmp8	0xa <L5>
<L4>:
 c6 db 26              ldi16	r6, 0x26db
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 d7 34                 sys	draw_text_p
<L5>:
 c6 23 02              ldi16	r6, 0x223
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 f0 69 84              cmp32	q2, q1
 d0 1c                 breq8	0x1c <L6>
 50                    stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 c4 26 02              ldi16	r4, 0x226
 f0 6a 88              ld32	q2, [r4]
 f4 4c                 stsp16	[sp+0x3], r4
 f4 55                 stsp16	[sp+0x5], r5
 f0 12 00              leasp	r2, 0x0
 c6 e0 26              ldi16	r6, 0x26e0
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 36                 sys	draw_textfv_p
 d4 0a                 jmp8	0xa <L7>
<L6>:
 c6 ea 26              ldi16	r6, 0x26ea
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 34                 sys	draw_text_p
<L7>:
 ed 90 28              ld16	r4, [r0+8]
 50                    stsp16	[sp+0x0], r4
 ed 90 2a              ld16	r4, [r0+10]
 70                    stsp16	[sp+0x2], r4
 f0 12 00              leasp	r2, 0x0
 c6 ee 26              ldi16	r6, 0x26ee
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 1d                 ldi8	r5, 0x1d
 d7 36                 sys	draw_textfv_p
 ed 90 2c              ld16	r4, [r0+12]
 50                    stsp16	[sp+0x0], r4
 ed 90 2e              ld16	r4, [r0+14]
 70                    stsp16	[sp+0x2], r4
 c6 fe 26              ldi16	r6, 0x26fe
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 23                 ldi8	r5, 0x23
 d7 36                 sys	draw_textfv_p
 ed 90 30              ld16	r4, [r0+16]
 50                    stsp16	[sp+0x0], r4
 ed 90 32              ld16	r4, [r0+18]
 70                    stsp16	[sp+0x2], r4
 c6 0e 27              ldi16	r6, 0x270e
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 29                 ldi8	r5, 0x29
 d7 36                 sys	draw_textfv_p
 ed 90 34              ld16	r4, [r0+20]
 50                    stsp16	[sp+0x0], r4
 ed 90 36              ld16	r4, [r0+22]
 70                    stsp16	[sp+0x2], r4
 c6 1e 27              ldi16	r6, 0x271e
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 2f                 ldi8	r5, 0x2f
 d7 36                 sys	draw_textfv_p
 ed 80 26              ld8u	r4, [r0+6]
 50                    stsp16	[sp+0x0], r4
 c6 2e 27              ldi16	r6, 0x272e
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 35                 ldi8	r5, 0x35
 d7 36                 sys	draw_textfv_p
 a0                    xor	r4, r4
 d7 1d                 sys	display
<L8>:
 d4 fe                 jmp8	-0x2 <L8>

<__avm_trap_lookup>:
 f0 6e 5e              enter	0x5e
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 0e                    mov	r7, r6
 cb 06                 addi.s8	r7, 0x6
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f0 6b 4e              st32	[r7], q1
 0e                    mov	r7, r6
 f7 5a                 st16	[r7+], r2
 f3 0f                 st8	[r7], r3
 0e                    mov	r7, r6
 cb 03                 addi.s8	r7, 0x3
 f7 5a                 st16	[r7+], r2
 f3 0f                 st8	[r7], r3
 f0 00 0f              ldi8	r0, 0xf
 f2 39                 sub	r1, r1
 f0 63 80              ldp24	q2, [q0]
 f0 3a 22              stsp16	[sp+0x22], r2
 f0 3b 24              stsp16	[sp+0x24], r3
 f0 02 2e              ldi8	r2, 0x2e
 f0 07 00 ff           ldi16	r3, 0xff00
 f7 66                 add32	q1, q2
 f0 00 2f              ldi8	r0, 0x2f
 f0 05 00 ff           ldi16	r1, 0xff00
 f0 69 40              cmp32	q1, q0
 d2 72                 brult8	0x72 <L0>
 f0 60 e8              ldp8u	r7, [q2]
 cf 41                 cmpi.s8	r7, 0x41
 d1 6b                 brne8	0x6b <L0>
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 56                 cmpi.s8	r7, 0x56
 d1 5b                 brne8	0x5b <L0>
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 cf 44                 cmpi.s8	r7, 0x44
 d1 4d                 brne8	0x4d <L0>
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 31                 cmpi.s8	r7, 0x31
 d1 3d                 brne8	0x3d <L0>
 f0 02 04              ldi8	r2, 0x4
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 63 00              ldp24	q0, [q0]
 f0 7c 1e              stsp32	[sp+0x1e], q0
 f0 00 07              ldi8	r0, 0x7
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 cf 05                 cmpi.s8	r7, 0x5
 d1 20                 brne8	0x20 <L0>
 f0 00 08              ldi8	r0, 0x8
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 8f                    tst8	r7
 d1 13                 brne8	0x13 <L0>
 f0 00 09              ldi8	r0, 0x9
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 63 00              ldp24	q0, [q0]
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f0 69 04              cmp32	q0, q1
 d0 03                 breq8	0x3 <L1>
<L0>:
 f0 6f 5e              leave	0x5e
<L1>:
 f0 02 2f              ldi8	r2, 0x2f
 f2 4b                 sub	r3, r3
 f0 78 1e              ldsp32	q0, [sp+0x1e]
 f0 69 04              cmp32	q0, q1
 d2 f0                 brult8	-0x10 <L0>
 f2 30                 sub	r0, r0
 f0 05 00 01           ldi16	r1, 0x100
 f7 72                 sub32	q0, q2
 f0 79 1e              ldsp32	q1, [sp+0x1e]
 f0 69 04              cmp32	q0, q1
 f0 02 2f              ldi8	r2, 0x2f
 f2 4b                 sub	r3, r3
 d2 db                 brult8	-0x25 <L0>
 f0 00 0c              ldi8	r0, 0xc
 f2 39                 sub	r1, r1
 f0 7e 0c              stsp32	[sp+0xc], q2
 f7 62                 add32	q0, q2
 f0 7c 14              stsp32	[sp+0x14], q0
 a0                    xor	r4, r4
 f0 3e 1c              stsp16	[sp+0x1c], r6
<L2>:
 f0 00 07              ldi8	r0, 0x7
 0c                    mov	r7, r4
 fe 38                 mul16	r7, r0
 f1 07                 mov	r0, r7
 f2 39                 sub	r1, r1
 0c                    mov	r7, r4
 f0 7a 14              ldsp32	q2, [sp+0x14]
 f7 62                 add32	q0, q2
 f0 7c 04              stsp32	[sp+0x4], q0
 f2 69                 mov32	q2, q1
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 61                 add32	q0, q1
 f2 66                 mov32	q1, q2
 f0 63 80              ldp24	q2, [q0]
 f0 7e 10              stsp32	[sp+0x10], q2
 f0 78 04              ldsp32	q0, [sp+0x4]
 c0 04                 ldi8	r4, 0x4
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f0 63 80              ldp24	q2, [q0]
 f0 7e 08              stsp32	[sp+0x8], q2
 f0 7a 04              ldsp32	q2, [sp+0x4]
 f0 60 88              ldp8u	r4, [q2]
 f4 53                 stsp16	[sp+0x4], r7
 f4 af                 inc16	r7
 f0 3c 18              stsp16	[sp+0x18], r4
 3c                    cmp	r7, r4
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 d1 85                 brne8	-0x7b <L0>
 f0 78 10              ldsp32	q0, [sp+0x10]
 f0 69 04              cmp32	q0, q1
 db 7c ff              brne16	-0x84 <L0>
 d6 fa                 adjsp	-0x6
 f0 17 28              leasp	r7, 0x28
 f4 53                 stsp16	[sp+0x4], r7
 f0 78 0e              ldsp32	q0, [sp+0xe]
 f0 38 00              stsp16	[sp+0x0], r0
 f0 39 02              stsp16	[sp+0x2], r1
 f2 61                 mov32	q0, q1
 f7 62                 add32	q0, q2
 f0 17 3e              leasp	r7, 0x3e
 03                    mov	r4, r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 6a                 mov32	q3, q0
 e1 e4 04              call16	open_section
 d6 06                 adjsp	0x6
 0c                    mov	r7, r4
 9f                    zext8	r7
 8f                    tst8	r7
 da 55 ff              breq16	-0xab <L0>
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f7 66                 add32	q1, q2
 f0 34 18              ldsp16	r4, [sp+0x18]
 cc 05                 cmpi.s8	r4, 0x5
 db 7e ff              brne16	-0x82 <L2>
 f0 7a 1e              ldsp32	q2, [sp+0x1e]
 f0 69 48              cmp32	q1, q2
 db 3f ff              brne16	-0xc1 <L0>
 f0 34 22              ldsp16	r4, [sp+0x22]
 f0 35 24              ldsp16	r5, [sp+0x24]
 08                    mov	r6, r4
 fa 96                 lsr16i	r6, 0x6
 01                    mov	r4, r5
 04                    mov	r5, r4
 fa 4a                 lsl16i	r5, 0xa
 96                    or	r5, r6
 fa 76                 lsr16i	r4, 0x6
 a1                    xor	r4, r5
 a4                    xor	r5, r4
 a1                    xor	r4, r5
 c2 01                 ldi8	r6, 0x1
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f0 36 58              ldsp16	r6, [sp+0x58]
 f0 3e 1e              stsp16	[sp+0x1e], r6
 f1 16                 mov	r2, r6
 f2 4b                 sub	r3, r3
 f0 69 84              cmp32	q2, q1
 db 17 ff              brne16	-0xe9 <L0>
 f0 30 40              ldsp16	r0, [sp+0x40]
 f0 31 42              ldsp16	r1, [sp+0x42]
 f0 63 80              ldp24	q2, [q0]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 db 06 ff              brne16	-0xfa <L0>
 c0 03                 ldi8	r4, 0x3
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 63 88              ldp24	q2, [q2]
 f0 69 8c              cmp32	q2, q3
 db f8 fe              brne16	-0x108 <L0>
 f0 7d 18              stsp32	[sp+0x18], q1
 c0 0b                 ldi8	r4, 0xb
 a5                    xor	r5, r5
 f0 7c 08              stsp32	[sp+0x8], q0
 f7 68                 add32	q2, q0
 f0 60 88              ldp8u	r4, [q2]
 80                    tst8	r4
 db e6 fe              brne16	-0x11a <L0>
 f0 34 54              ldsp16	r4, [sp+0x54]
 f6 2c                 tst16	r4
 da e3 00              breq16	0xe3 <L5>
 f0 36 38              ldsp16	r6, [sp+0x38]
 f0 37 3a              ldsp16	r7, [sp+0x3a]
 f0 7f 10              stsp32	[sp+0x10], q3
 a5                    xor	r5, r5
 aa                    xor	r6, r6
 af                    xor	r7, r7
<L3>:
 f2 63                 mov32	q0, q3
 f0 7c 04              stsp32	[sp+0x4], q0
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f7 7c                 sub32	q3, q0
 f7 83                 lsr32.1	q3
 f7 6c                 add32	q3, q0
 f2 67                 mov32	q1, q3
 f7 65                 add32	q1, q1
 f7 65                 add32	q1, q1
 f7 65                 add32	q1, q1
 f7 67                 add32	q1, q3
 f0 78 10              ldsp32	q0, [sp+0x10]
 f7 64                 add32	q1, q0
 f0 63 44              ldp24	q1, [q1]
 f0 78 00              ldsp32	q0, [sp+0x0]
 f0 69 04              cmp32	q0, q1
 fc 26                 cmov.ult	r4, r6
 fc 2f                 cmov.ult	r5, r7
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 f0 78 04              ldsp32	q0, [sp+0x4]
 fc 30                 cmov.ult	r6, r0
 fc 39                 cmov.ult	r7, r1
 f0 69 c8              cmp32	q3, q2
 d2 c4                 brult8	-0x3c <L3>
 f0 79 10              ldsp32	q1, [sp+0x10]
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 69 c0              cmp32	q3, q0
 da 8c 00              breq16	0x8c <L5>
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 6b                 add32	q2, q3
 f2 6b                 mov32	q3, q1
 f7 6e                 add32	q3, q2
 c4 fa ff              ldi16	r4, 0xfffa
 c5 ff ff              ldi16	r5, 0xffff
 f2 67                 mov32	q1, q3
 f7 6b                 add32	q2, q3
 f0 63 c8              ldp24	q3, [q2]
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f0 69 8c              cmp32	q2, q3
 d8 6c                 bruge8	0x6c <L5>
 c4 f7 ff              ldi16	r4, 0xfff7
 c5 ff ff              ldi16	r5, 0xffff
 f7 66                 add32	q1, q2
 c0 06                 ldi8	r4, 0x6
 a5                    xor	r5, r5
 f7 69                 add32	q2, q1
 f0 63 88              ldp24	q2, [q2]
 f0 36 4c              ldsp16	r6, [sp+0x4c]
 f0 37 4e              ldsp16	r7, [sp+0x4e]
 f7 6e                 add32	q3, q2
 f0 3e 22              stsp16	[sp+0x22], r6
 f0 3f 24              stsp16	[sp+0x24], r7
 f0 32 50              ldsp16	r2, [sp+0x50]
 f0 33 52              ldsp16	r3, [sp+0x52]
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f2 6b                 mov32	q3, q1
 e1 b5 04              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 d0 2d                 breq8	0x2d <L4>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 f0 37 30              ldsp16	r7, [sp+0x30]
 f0 69 c0              cmp32	q3, q0
 d0 1e                 breq8	0x1e <L4>
 f0 34 22              ldsp16	r4, [sp+0x22]
 f0 35 24              ldsp16	r5, [sp+0x24]
 f7 76                 sub32	q1, q2
 f0 69 c4              cmp32	q3, q1
 d8 11                 bruge8	0x11 <L4>
 f7 6e                 add32	q3, q2
 f0 60 cc              ldp8u	r6, [q3]
 8a                    tst8	r6
 d1 09                 brne8	0x9 <L4>
 c6 ff ff              ldi16	r6, 0xffff
 c3 ff                 ldi8	r7, 0xff
 82                    and	r4, r6
 87                    and	r5, r7
 f2 62                 mov32	q0, q2
<L4>:
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f7 40                 st16	[r4+], r0
 f3 01                 st8	[r4], r1
<L5>:
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f6 2c                 tst16	r4
 da f3 fd              breq16	-0x20d <L0>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 79 18              ldsp32	q1, [sp+0x18]
<L6>:
 f2 68                 mov32	q2, q0
 f0 7e 04              stsp32	[sp+0x4], q2
 f2 61                 mov32	q0, q1
 f7 72                 sub32	q0, q2
 f7 80                 lsr32.1	q0
 f7 62                 add32	q0, q2
 f2 68                 mov32	q2, q0
 c2 0c                 ldi8	r6, 0xc
 af                    xor	r7, r7
 e1 69 05              call16	__avm_mulsi3
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f7 6b                 add32	q2, q3
 f0 63 c8              ldp24	q3, [q2]
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f0 69 8c              cmp32	q2, q3
 fc 10                 cmov.ult	r2, r0
 fc 19                 cmov.ult	r3, r1
 c0 01                 ldi8	r4, 0x1
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f0 7a 04              ldsp32	q2, [sp+0x4]
 fc 04                 cmov.ult	r0, r4
 fc 0d                 cmov.ult	r1, r5
 f0 69 04              cmp32	q0, q1
 d2 c9                 brult8	-0x37 <L6>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 08              cmp32	q0, q2
 da ad fd              breq16	-0x253 <L0>
 c2 0c                 ldi8	r6, 0xc
 af                    xor	r7, r7
 f2 68                 mov32	q2, q0
 e1 37 05              call16	__avm_mulsi3
 f0 79 08              ldsp32	q1, [sp+0x8]
 f7 66                 add32	q1, q2
 c4 f4 ff              ldi16	r4, 0xfff4
 c5 ff ff              ldi16	r5, 0xffff
 f7 69                 add32	q2, q1
 f0 63 88              ldp24	q2, [q2]
 f0 7e 1e              stsp32	[sp+0x1e], q2
 c4 f7 ff              ldi16	r4, 0xfff7
 c5 ff ff              ldi16	r5, 0xffff
 f7 69                 add32	q2, q1
 f0 63 88              ldp24	q2, [q2]
 c6 fa ff              ldi16	r6, 0xfffa
 c7 ff ff              ldi16	r7, 0xffff
 f7 6d                 add32	q3, q1
 f0 62 cc              ldp16	r6, [q3]
 f0 3e 10              stsp16	[sp+0x10], r6
 f0 04 fc ff           ldi16	r0, 0xfffc
 f0 05 ff ff           ldi16	r1, 0xffff
 f2 6b                 mov32	q3, q1
 f7 6c                 add32	q3, q0
 f0 63 cc              ldp24	q3, [q3]
 f0 7f 04              stsp32	[sp+0x4], q3
 f0 36 44              ldsp16	r6, [sp+0x44]
 f0 37 46              ldsp16	r7, [sp+0x46]
 f7 6e                 add32	q3, q2
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 f7 66                 add32	q1, q2
 f0 60 a4              ldp8u	r5, [q1]
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 f0 30 48              ldsp16	r0, [sp+0x48]
 f0 31 4a              ldsp16	r1, [sp+0x4a]
 f0 7c 18              stsp32	[sp+0x18], q0
 f0 69 c0              cmp32	q3, q0
 dd 0c 02              bruge16	0x20c <L17>
 f0 34 56              ldsp16	r4, [sp+0x56]
 f0 3c 32              stsp16	[sp+0x32], r4
 f2 39                 sub	r1, r1
 f0 3c 34              stsp16	[sp+0x34], r4
 f0 39 36              stsp16	[sp+0x36], r1
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 f0 3c 2c              stsp16	[sp+0x2c], r4
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 7e 0c              stsp32	[sp+0xc], q2
<L7>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f2 66                 mov32	q1, q2
 f0 3a 2e              stsp16	[sp+0x2e], r2
 f0 3b 30              stsp16	[sp+0x30], r3
 f0 7a 04              ldsp32	q2, [sp+0x4]
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 3d 2a              stsp16	[sp+0x2a], r5
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f7 68                 add32	q2, q0
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 3d 24              stsp16	[sp+0x24], r5
 f0 3a 5a              stsp16	[sp+0x5a], r2
 f0 3b 5c              stsp16	[sp+0x5c], r3
 f0 61 8c              ldp8s	r4, [q3]
 f4 60                 stsp16	[sp+0x8], r4
 80                    tst8	r4
 de c0 00              brslt16	0xc0 <L11>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f0 69 c8              cmp32	q3, q2
 da ed fc              breq16	-0x313 <L0>
 f4 22                 ldsp16	r6, [sp+0x8]
 9a                    zext8	r6
 c0 0f                 ldi8	r4, 0xf
 82                    and	r4, r6
 f4 ac                 inc16	r4
 a5                    xor	r5, r5
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
 fa 94                 lsr16i	r6, 0x4
 f1 06                 mov	r0, r6
 f2 39                 sub	r1, r1
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f7 63                 add32	q0, q3
 c4 fc ff              ldi16	r4, 0xfffc
 c5 ff ff              ldi16	r5, 0xffff
 f7 62                 add32	q0, q2
<L8>:
 f0 7c 08              stsp32	[sp+0x8], q0
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 3e 14              stsp16	[sp+0x14], r6
<L9>:
 aa                    xor	r6, r6
 c7 00 ff              ldi16	r7, 0xff00
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f7 6e                 add32	q3, q2
 f0 02 01              ldi8	r2, 0x1
 f0 07 00 ff           ldi16	r3, 0xff00
 f0 69 c4              cmp32	q3, q1
 c0 01                 ldi8	r4, 0x1
 f0 3c 26              stsp16	[sp+0x26], r4
 dc a7 fc              brult16	-0x359 <L0>
<L10>:
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 03 ff              ldi8	r3, 0xff
 f0 7a 1e              ldsp32	q2, [sp+0x1e]
 f7 76                 sub32	q1, q2
 f0 30 2e              ldsp16	r0, [sp+0x2e]
 f0 31 30              ldsp16	r1, [sp+0x30]
 f2 6a                 mov32	q3, q0
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 f7 6e                 add32	q3, q2
 f0 69 c4              cmp32	q3, q1
 dd 85 fc              bruge16	-0x37b <L0>
 f0 7a 1e              ldsp32	q2, [sp+0x1e]
 f7 68                 add32	q2, q0
 f0 36 22              ldsp16	r6, [sp+0x22]
 f0 37 24              ldsp16	r7, [sp+0x24]
 f0 79 00              ldsp32	q1, [sp+0x0]
 f0 7e 1e              stsp32	[sp+0x1e], q2
 f0 69 48              cmp32	q1, q2
 dc 56 01              brult16	0x156 <L19>
 f0 7a 18              ldsp32	q2, [sp+0x18]
 f0 69 c8              cmp32	q3, q2
 dd 3b 01              bruge16	0x13b <L18>
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f0 7a 0c              ldsp32	q2, [sp+0xc]
 f7 68                 add32	q2, q0
 f0 02 40              ldi8	r2, 0x40
 f2 4b                 sub	r3, r3
 f0 7e 0c              stsp32	[sp+0xc], q2
 f0 69 84              cmp32	q2, q1
 f0 34 26              ldsp16	r4, [sp+0x26]
 f0 3c 2c              stsp16	[sp+0x2c], r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f0 7e 04              stsp32	[sp+0x4], q2
 db 12 ff              brne16	-0xee <L7>
 e0 38 fc              jmp16	-968 <L0>
<L11>:
 cc 80                 cmpi.s8	r4, -0x80
 d1 60                 brne8	0x60 <L12>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 7b 1a              ldsp32	q3, [sp+0x1a]
 e1 a5 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 1e fc              breq16	-0x3e2 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 7b 1a              ldsp32	q3, [sp+0x1a]
 e1 8f 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 08 fc              breq16	-0x3f8 <L0>
 f0 30 5a              ldsp16	r0, [sp+0x5a]
 f0 31 5c              ldsp16	r1, [sp+0x5c]
 f0 7a 34              ldsp32	q2, [sp+0x34]
 f0 38 14              stsp16	[sp+0x14], r0
 f0 69 08              cmp32	q0, q2
 dd f6 fb              bruge16	-0x40a <L0>
 d6 fe                 adjsp	-0x2
 f0 14 2a              leasp	r4, 0x2a
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 7b 1a              ldsp32	q3, [sp+0x1a]
 e1 67 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da e0 fb              breq16	-0x420 <L0>
 f0 34 28              ldsp16	r4, [sp+0x28]
 f0 35 2a              ldsp16	r5, [sp+0x2a]
 f0 7e 08              stsp32	[sp+0x8], q2
 e0 12 ff              jmp16	-238 <L9>
<L12>:
 c2 ff                 ldi8	r6, 0xff
 a5                    xor	r5, r5
 82                    and	r4, r6
 f4 22                 ldsp16	r6, [sp+0x8]
 ce 93                 cmpi.s8	r6, -0x6d
 d2 21                 brult8	0x21 <L14>
 c6 6e ff              ldi16	r6, 0xff6e
 c7 ff ff              ldi16	r7, 0xffff
 f7 6b                 add32	q2, q3
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
<L13>:
 a0                    xor	r4, r4
 f0 3c 26              stsp16	[sp+0x26], r4
 f0 7a 04              ldsp32	q2, [sp+0x4]
 f0 7e 08              stsp32	[sp+0x8], q2
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 3e 14              stsp16	[sp+0x14], r6
 e0 02 ff              jmp16	-254 <L10>
<L14>:
 c6 82 ff              ldi16	r6, 0xff82
 f4 23                 ldsp16	r7, [sp+0x8]
 3b                    cmp	r6, r7
 d2 1e                 brult8	0x1e <L15>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 7b 1a              ldsp32	q3, [sp+0x1a]
 e1 12 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 8b fb              breq16	-0x475 <L0>
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 82                 cmpi.s8	r4, -0x7e
 d0 c9                 breq8	-0x37 <L13>
 d4 0e                 jmp8	0xe <L16>
<L15>:
 c6 7e ff              ldi16	r6, 0xff7e
 c7 ff ff              ldi16	r7, 0xffff
 f7 6b                 add32	q2, q3
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
<L16>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f0 69 c8              cmp32	q3, q2
 da 6a fb              breq16	-0x496 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 7b 1a              ldsp32	q3, [sp+0x1a]
 e1 db 01              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 54 fb              breq16	-0x4ac <L0>
 f0 30 5a              ldsp16	r0, [sp+0x5a]
 f0 31 5c              ldsp16	r1, [sp+0x5c]
 f1 28                 mov	r6, r0
 c0 01                 ldi8	r4, 0x1
 88                    and	r6, r4
 f6 4e                 neg16	r6
 0e                    mov	r7, r6
 fa ef                 asr16i	r7, 0xf
 f7 80                 lsr32.1	q0
 f9 1a                 xor	r0, r6
 f9 3e                 xor	r1, r7
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f7 63                 add32	q0, q3
 e0 6b fe              jmp16	-405 <L8>
<L17>:
 f0 35 56              ldsp16	r5, [sp+0x56]
 f0 3d 32              stsp16	[sp+0x32], r5
 80                    tst8	r4
 da 2c fb              breq16	-0x4d4 <L0>
 d4 1c                 jmp8	0x1c <L20>
<L18>:
 f0 34 26              ldsp16	r4, [sp+0x26]
 f0 3c 2c              stsp16	[sp+0x2c], r4
 f0 36 14              ldsp16	r6, [sp+0x14]
 f0 3e 10              stsp16	[sp+0x10], r6
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f0 7e 04              stsp32	[sp+0x4], q2
<L19>:
 f0 34 2c              ldsp16	r4, [sp+0x2c]
 80                    tst8	r4
 f8 0c                 cset.ne	r4
 80                    tst8	r4
 da 0e fb              breq16	-0x4f2 <L0>
<L20>:
 f0 34 10              ldsp16	r4, [sp+0x10]
 f0 35 32              ldsp16	r5, [sp+0x32]
 31                    cmp	r4, r5
 dd 04 fb              bruge16	-0x4fc <L0>
 f0 34 10              ldsp16	r4, [sp+0x10]
 a5                    xor	r5, r5
 08                    mov	r6, r4
 0d                    mov	r7, r5
 f7 6f                 add32	q3, q3
 f7 6e                 add32	q3, q2
 f0 34 3c              ldsp16	r4, [sp+0x3c]
 f0 35 3e              ldsp16	r5, [sp+0x3e]
 f7 6b                 add32	q2, q3
 f0 63 88              ldp24	q2, [q2]
 f0 36 4c              ldsp16	r6, [sp+0x4c]
 f0 37 4e              ldsp16	r7, [sp+0x4e]
 f7 6e                 add32	q3, q2
 f0 3e 22              stsp16	[sp+0x22], r6
 f0 3f 24              stsp16	[sp+0x24], r7
 f0 30 50              ldsp16	r0, [sp+0x50]
 f0 31 52              ldsp16	r1, [sp+0x52]
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f2 6a                 mov32	q3, q0
 e1 4d 01              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 d0 22                 breq8	0x22 <L21>
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 f0 37 30              ldsp16	r7, [sp+0x30]
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 c8              cmp32	q3, q2
 d0 15                 breq8	0x15 <L21>
 f0 34 22              ldsp16	r4, [sp+0x22]
 f0 35 24              ldsp16	r5, [sp+0x24]
 f7 72                 sub32	q0, q2
 f0 69 c0              cmp32	q3, q0
 d8 08                 bruge8	0x8 <L21>
 f7 6e                 add32	q3, q2
 f0 60 cc              ldp8u	r6, [q3]
 8a                    tst8	r6
 d0 0d                 breq8	0xd <L22>
<L21>:
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 c8 03                 addi.s8	r4, 0x3
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f7 46                 st16	[r4+], r6
 53                    st8	[r4], r7
 f0 6f 5e              leave	0x5e
<L22>:
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 ca 03                 addi.s8	r6, 0x3
 f7 54                 st16	[r6+], r4
 59                    st8	[r6], r5
 95                    zext8	r5
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 da 87 fa              breq16	-0x579 <L0>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 c8 06                 addi.s8	r4, 0x6
 f0 7b 04              ldsp32	q3, [sp+0x4]
 f0 6b c8              st32	[r4], q3
 f0 6f 5e              leave	0x5e

<open_section>:
 f0 6e 0a              enter	0xa
 70                    stsp16	[sp+0x2], r4
 f0 34 19              ldsp16	r4, [sp+0x19]
 f0 32 15              ldsp16	r2, [sp+0x15]
 f0 33 17              ldsp16	r3, [sp+0x17]
 cd 04                 cmpi.s8	r5, 0x4
 d0 12                 breq8	0x12 <L0>
 cd 03                 cmpi.s8	r5, 0x3
 d1 21                 brne8	0x21 <L2>
 f0 00 03              ldi8	r0, 0x3
 f2 39                 sub	r1, r1
 f0 69 40              cmp32	q1, q0
 d8 4a                 bruge8	0x4a <L4>
 a0                    xor	r4, r4
 f0 6f 0a              leave	0xa
<L0>:
 f7 67                 add32	q1, q3
 30                    ldsp16	r4, [sp+0x2]
 04                    mov	r5, r4
 c9 18                 addi.s8	r5, 0x18
 f0 6b 4a              st32	[r5], q1
 c8 14                 addi.s8	r4, 0x14
<L1>:
 f0 6b c8              st32	[r4], q3
 c0 01                 ldi8	r4, 0x1
 f0 6f 0a              leave	0xa
<L2>:
 a0                    xor	r4, r4
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f0 69 40              cmp32	q1, q0
 d2 25                 brult8	0x25 <L3>
 f0 62 8c              ldp16	r4, [q3]
 50                    stsp16	[sp+0x0], r4
 f1 04                 mov	r0, r4
 f2 39                 sub	r1, r1
 85                    tst8	r5
 d0 42                 breq8	0x42 <L5>
 cd 01                 cmpi.s8	r5, 0x1
 d1 66                 brne8	0x66 <L6>
 f2 68                 mov32	q2, q0
 f7 6a                 add32	q2, q2
 f7 68                 add32	q2, q0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 68                 add32	q2, q0
 f0 30 00              ldsp16	r0, [sp+0x0]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d0 73                 breq8	0x73 <L7>
<L3>:
 f0 6f 0a              leave	0xa
<L4>:
 50                    stsp16	[sp+0x0], r4
 f0 63 8c              ldp24	q2, [q3]
 f0 7d 06              stsp32	[sp+0x6], q1
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 6b 84              st32	[r2], q2
 f7 63                 add32	q0, q3
 30                    ldsp16	r4, [sp+0x2]
 04                    mov	r5, r4
 c9 0c                 addi.s8	r5, 0xc
 f0 6b 0a              st32	[r5], q0
 f0 78 06              ldsp32	q0, [sp+0x6]
 f7 63                 add32	q0, q3
 c8 10                 addi.s8	r4, 0x10
 f0 6b 08              st32	[r4], q0
 c0 01                 ldi8	r4, 0x1
 f0 6f 0a              leave	0xa
<L5>:
 f2 68                 mov32	q2, q0
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 68                 add32	q2, q0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 68                 add32	q2, q0
 f0 30 00              ldsp16	r0, [sp+0x0]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d1 be                 brne8	-0x42 <L3>
 30                    ldsp16	r4, [sp+0x2]
 ee 18 3c              st16	[r4+28], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 e0 78 ff              jmp16	-136 <L1>
<L6>:
 f4 51                 stsp16	[sp+0x4], r5
 c1 0c                 ldi8	r5, 0xc
 f0 7f 06              stsp32	[sp+0x6], q3
 e1 1b 01              call16	__avm_umulhisi3
 f0 7b 06              ldsp32	q3, [sp+0x6]
 f0 00 02              ldi8	r0, 0x2
 f9 11                 or	r0, r4
 f1 20                 mov	r4, r0
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 f0 30 00              ldsp16	r0, [sp+0x0]
 d1 93                 brne8	-0x6d <L3>
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 01                 cmpi.s8	r4, 0x1
 d1 10                 brne8	0x10 <L8>
<L7>:
 30                    ldsp16	r4, [sp+0x2]
 ee 18 3e              st16	[r4+30], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 04                 addi.s8	r4, 0x4
 e0 45 ff              jmp16	-187 <L1>
<L8>:
 30                    ldsp16	r4, [sp+0x2]
 ee 18 40              st16	[r4+32], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 08                 addi.s8	r4, 0x8
 e0 35 ff              jmp16	-203 <L1>

<read_uleb128>:
 f0 6e 10              enter	0x10
 04                    mov	r5, r4
 a0                    xor	r4, r4
 f0 32 1b              ldsp16	r2, [sp+0x1b]
 f0 6a 0a              ld32	q0, [r5]
 f0 69 0c              cmp32	q0, q3
 d8 2b                 bruge8	0x2b <L1>
 f0 7f 08              stsp32	[sp+0x8], q3
 f0 3a 0c              stsp16	[sp+0xc], r2
 f4 79                 stsp16	[sp+0xe], r5
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 f0 61 c0              ldp8s	r6, [q0]
 c0 7f                 ldi8	r4, 0x7f
 06                    mov	r5, r6
 84                    and	r5, r4
 01                    mov	r4, r5
 a5                    xor	r5, r5
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 8a                    tst8	r6
 d3 11                 brslt8	0x11 <L2>
 f4 39                 ldsp16	r5, [sp+0xe]
<L0>:
 f0 6b 4a              st32	[r5], q1
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f4 32                 ldsp16	r6, [sp+0xc]
 f0 6b 8c              st32	[r6], q2
 c0 01                 ldi8	r4, 0x1
<L1>:
 f0 6f 10              leave	0x10
<L2>:
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f0 69 48              cmp32	q1, q2
 d8 27                 bruge8	0x27 <L3>
 c0 02                 ldi8	r4, 0x2
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 7e 04              stsp32	[sp+0x4], q2
 f0 61 a4              ldp8s	r5, [q1]
 09                    mov	r6, r5
 fa 57                 lsl16i	r6, 0x7
 c4 80 3f              ldi16	r4, 0x3f80
 82                    and	r4, r6
 2a                    ldsp16	r6, [sp+0x0]
 98                    or	r6, r4
 af                    xor	r7, r7
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 0d                    mov	r7, r5
 8f                    tst8	r7
 d3 10                 brslt8	0x10 <L4>
 a0                    xor	r4, r4
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 79 04              ldsp32	q1, [sp+0x4]
 f6 2f                 tst16	r7
 d1 c4                 brne8	-0x3c <L0>
 d4 ce                 jmp8	-0x32 <L1>
<L3>:
 a0                    xor	r4, r4
 f0 6f 10              leave	0x10
<L4>:
 f0 7a 08              ldsp32	q2, [sp+0x8]
 f0 79 04              ldsp32	q1, [sp+0x4]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d8 be                 bruge8	-0x42 <L1>
 f0 60 e4              ldp8u	r7, [q1]
 07                    mov	r5, r7
 fa 4e                 lsl16i	r5, 0xe
 f0 79 00              ldsp32	q1, [sp+0x0]
 f9 a9                 or	r5, r2
 c2 7f                 ldi8	r6, 0x7f
 8b                    and	r6, r7
 fa 92                 lsr16i	r6, 0x2
 55                    stsp16	[sp+0x0], r5
 7a                    stsp16	[sp+0x2], r6
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 8f                    tst8	r7
 d3 0a                 brslt8	0xa <L5>
 f6 47                 sext8	r7
 f4 39                 ldsp16	r5, [sp+0xe]
 f6 2f                 tst16	r7
 d1 8e                 brne8	-0x72 <L0>
 d4 98                 jmp8	-0x68 <L1>
<L5>:
 f0 7b 08              ldsp32	q3, [sp+0x8]
 f0 69 4c              cmp32	q1, q3
 f4 39                 ldsp16	r5, [sp+0xe]
 d8 8e                 bruge8	-0x72 <L1>
 f0 61 e4              ldp8s	r7, [q1]
 8f                    tst8	r7
 d3 88                 brslt8	-0x78 <L1>
 f4 53                 stsp16	[sp+0x4], r7
 f1 17                 mov	r2, r7
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 f9 c8                 and	r6, r2
 f0 7f 08              stsp32	[sp+0x8], q3
 c2 04                 ldi8	r6, 0x4
 f7 63                 add32	q0, q3
 f4 22                 ldsp16	r6, [sp+0x8]
 fa 55                 lsl16i	r6, 0x5
 f4 62                 stsp16	[sp+0x8], r6
 f0 79 00              ldsp32	q1, [sp+0x0]
 f9 79                 or	r3, r6
 f0 3b 02              stsp16	[sp+0x2], r3
 f4 13                 ldsp16	r7, [sp+0x4]
 f2 64                 mov32	q1, q0
 f6 2f                 tst16	r7
 db 55 ff              brne16	-0xab <L0>
 e0 5e ff              jmp16	-162 <L1>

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
