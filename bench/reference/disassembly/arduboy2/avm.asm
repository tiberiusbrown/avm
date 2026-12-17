
arduboy2.elf:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 crt0.c
00000521 l     F .text	00000038 __avm_run_constructors
00000000 l    df *ABS*	00000000 main.cpp
00000000 l    df *ABS*	00000000 logic.cpp
00000101 l     O .data	00000001 (anonymous namespace)::input_result
00000102 l     O .data	00000001 (anonymous namespace)::start_x
00000103 l     O .data	00000002 (anonymous namespace)::logic_result
00000000 l    df *ABS*	00000000 sprites.cpp
00000105 l     O .data	00000001 (anonymous namespace)::scroll
000050df l     O .rodata	00000022 (anonymous namespace)::tiles
00005101 l     O .rodata	00000022 (anonymous namespace)::actors
00005123 l     O .rodata	0000000a (anonymous namespace)::effect
0000512d l     O .rodata	0000000a (anonymous namespace)::image
00005137 l     O .rodata	00000008 (anonymous namespace)::mask
0000513f l     O .rodata	00000008 (anonymous namespace)::heart
00000000 l    df *ABS*	00000000 hud.cpp
00000106 l     O .data	00000002 (anonymous namespace)::written
00000108 l     O .data	00000002 (anonymous namespace)::score
00000000 l    df *ABS*	00000000 frame.cpp
000051a3 l     O .rodata	0000000a (anonymous namespace)::player
0000010a l     O .data	00000001 (anonymous namespace)::points
0000010b l     O .data	00000002 (anonymous namespace)::player_x
00000000 l    df *ABS*	00000000 shapes.cpp
00000000 l    df *ABS*	00000000 avm.c
0000010d l     O .data	00000001 frame_duration_ms
0000010e l     O .data	00000001 just_rendered
0000010f l     O .data	00000001 frame_start
00000110 l     O .data	00000001 buttons_state_curr
00000111 l     O .data	00000001 buttons_state_prev
00000000 l    df *ABS*	00000000 runtime.c
00000000 l    df *ABS*	00000000 termination.c
00000000 l    df *ABS*	00000000 arduboy2.cpp
000051b4 l     O .rodata	000003f0 arduboy2_shapes::corner_outlines
00002a98 l     F .text	0000006e void arduboy2_shapes::walk_corner<Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_1>(unsigned char, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_1)
00003c5e l     F .text	0000011e Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_2::operator()(int, int) const
000055a4 l     O .rodata	000003f0 arduboy2_shapes::filled_corners
00003d7c l     F .text	00000130 Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0::operator()(int, int) const
0000305c l     F .text	000001d5 Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)::$_1::operator()(Point, Point, int, int) const
00005994 l     O .rodata	00000404 arduboy2_shapes::circle_outlines
00005d98 l     O .rodata	00000404 arduboy2_shapes::filled_circles
00000000 l    df *ABS*	00000000 audio_state.c
00000000 l    df *ABS*	00000000 arduboy2_eeprom.cpp
00000000 l    df *ABS*	00000000 eeprom.c
00000000 l    df *ABS*	00000000 arduboy2_text.cpp
00000000 l    df *ABS*	00000000 font_5x7.c
00000000 l    df *ABS*	00000000 arduboy2_font.cpp
00000000 l    df *ABS*	00000000 trap_report.c
00000000 l    df *ABS*	00000000 trap_lookup.c
00004d0c l     F .text	0000010c open_section
00004e18 l     F .text	000000fe read_uleb128
00000000 l    df *ABS*	00000000 string.c
00000000 l    df *ABS*	00000000 pgmspace.c
00000000 l    df *ABS*	00000000 malloc.c
00000000 l    df *ABS*	00000000 font_br5n.c
00000000 l    df *ABS*	00000000 integer.c
00000000 l    df *ABS*	00000000 
000009fe l       *ABS*	00000000 .hidden __avm_crt_termination_phase
00008aef l       .init_array	00000000 .hidden __init_array_end
00008aef l       .init_array	00000000 .hidden __init_array_start
00008aef l       .fini_array	00000000 .hidden __fini_array_start
00008aef l       .fini_array	00000000 .hidden __fini_array_end
0000011b l       *ABS*	00000000 .hidden __avm_heap_start
000044d4 g     F .text	00000015 __avm_trap_entry
00000512 g     F .text	0000000f _start
00000559 g     F .text	00000139 main
00001bf2 g     F .text	00000065 __avm_terminate
00001bf0 g     F .text	00000002 avm_halt
00001bb2 g     F .text	0000000e avm_set_frame_duration
00000692 g     F .text	00000056 button_press()
000006e8 g     F .text	00000041 button_release()
00000729 g     F .text	0000012c enemy_turn()
00000855 g     F .text	000000a7 platform_physics()
000008fc g     F .text	000000be particle_update()
000009ba g     F .text	00000350 tile_background()
00000d0a g     F .text	000000ed animated_actors()
00000df7 g     F .text	000000b1 sprite_effects()
00000ea8 g     F .text	0000006c separate_masks()
00000f14 g     F .text	0000006e raw_bitmaps()
00000f82 g     F .text	0000011e vector_hud()
000010a0 g     F .text	000000c9 score_text()
00001169 g     F .text	00000031 dialog_text()
0000119a g     F .text	00000059 title_text()
000011f3 g     F .text	0000003c display_transfer()
0000122f g     F .text	000001b0 game_frame()
000013df g     F .text	00000033 framebuffer_fill()
00001412 g     F .text	000000b8 outline_triangles()
000014ca g     F .text	000000ba filled_triangles()
00001584 g     F .text	000000db outline_circles()
0000165f g     F .text	000000dd filled_circles()
0000173c g     F .text	000000ae outline_rounded_rectangles()
000017ea g     F .text	000000b0 filled_rounded_rectangles()
0000189a g     F .text	000000a8 outline_rectangles()
00001942 g     F .text	000000aa filled_rectangles()
000019ec g     F .text	000001c6 lines()
00000100 g     O .data	00000001 arduboy
00001bc0 g     F .text	0000000c avm_poll_buttons
00001bcc g     F .text	00000012 avm_just_pressed
00001bde g     F .text	00000012 avm_just_released
00003bfa g     F .text	00000063 Arduboy2Base::collide(Rect, Rect)
00003eac g     F .text	0000000b Arduboy2::clear()
00001ca8 g     F .text	00000036 Arduboy2Base::drawPixel(int, int, unsigned char)
00001cde g     F .text	0000001f Arduboy2Base::getPixel(unsigned char, unsigned char)
00000500 g       *ABS*	00000000 __avm_framebuffer
00001c62 g     F .text	00000045 Arduboy2Base::fillScreen(unsigned char)
00003996 g     F .text	00000264 Sprites::drawExternalMask(int, int, unsigned char const AS1*, unsigned char const AS1*, unsigned char, unsigned char)
000037ac g     F .text	000001e9 Arduboy2Base::drawBitmap(int, int, unsigned char const AS1*, unsigned char, unsigned char, unsigned char)
00001db4 g     F .text	000002a5 Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)
00001cfe g     F .text	000000b6 Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
0000205a g     F .text	000005b7 Arduboy2Base::drawLine(int, int, int, int, unsigned char)
00003232 g     F .text	00000368 Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)
0000359a g     F .text	00000212 Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)
00000118 g     O .data	00000001 Arduboy2::text_size
00000119 g     O .data	00000001 Arduboy2::text_wrap
00000114 g     O .data	00000002 Arduboy2::cursor_y
00000112 g     O .data	00000002 Arduboy2::cursor_x
0000420a g     F .text	00000120 Arduboy2::print(char const AS1*)
0000436a g     F .text	0000016a Arduboy2::print(unsigned long, int)
0000432a g     F .text	0000003f Arduboy2::print(long, int)
00002612 g     F .text	00000053 Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)
00002e30 g     F .text	0000022c Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)
00002666 g     F .text	00000432 Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00002b06 g     F .text	00000329 Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
000061b0 g     O .rodata	00000479 _avm_font_5x7_storage
0000874e g     O .rodata	000003a1 _avm_font_br5n_storage
00000000  w      *UND*	00000000 __avm_run_local_dtors
0000461d g     F .text	000006ef __avm_trap_lookup
000044e9 g     F .text	00000134 __avm_trap_report
00004f16 g     F .text	00000005 memset
00001c58 g     F .text	00000009 Arduboy2Base::clear()
00004f47 g     F .text	0000003e __avm_umulhisi3
00004fe5 g     F .text	000000fa __avm_udivmodsi4
00006629 g     O .rodata	00000502 arduboy2_raw_font
00006b2b g     O .rodata	0000076e arduboy2_ascii_font_2x
00007299 g     O .rodata	00001402 arduboy2_raw_font_2x
0000011a g     O .data	00000001 Arduboy2::text_raw
00000116 g     O .data	00000001 Arduboy2::text_color
00000117 g     O .data	00000001 Arduboy2::text_background
00003eb8 g     F .text	00000292 Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
0000414a g     F .text	000000bf Arduboy2::write(unsigned char const*, unsigned int)
00000100 g       *ABS*	00000000 __avm_static_ram_start
00004f85 g     F .text	00000060 __avm_mulsi3
00004f1b g     F .text	0000002c __avm_ashlsi3

Disassembly of section .text:

<_start>:
 d6 fe                 adjsp	-0x2
 a0                    xor	r4, r4
 f4 40                 stsp16	[sp+0x0], r4
 d5 08                 call8	__avm_run_constructors
 d5 3e                 call8	main
 e1 d4 16              call16	__avm_terminate
 e1 cf 16              call16	avm_halt

<__avm_run_constructors>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 c4 ef 8a              ldi16	r4, 0x8aef
 c1 00                 ldi8	r5, 0x0
 c6 ef 8a              ldi16	r6, 0x8aef
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 20                 breq8	0x20 <L1>
 f0 04 ef 8a           ldi16	r0, 0x8aef
 f0 01 00              ldi8	r1, 0x0
 f0 06 ef 8a           ldi16	r2, 0x8aef
 f0 03 00              ldi8	r3, 0x0
<L0>:
 f0 63 80              ldp24	q2, [q0]
 ea                    callp	q2
 c0 03                 ldi8	r4, 0x3
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f2 68                 mov32	q2, q0
 f1 75                 zext8	r5
 f0 69 84              cmp32	q2, q1
 d1 ee                 brne8	-0x12 <L0>
<L1>:
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<main>:
 c0 10                 ldi8	r4, 0x10
 e1 54 16              call16	avm_set_frame_duration
 d7 01                 sys	debug_break
 d7 01                 sys	debug_break
 e1 2d 01              call16	_Z12button_pressv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 23 01              breq16	0x123 <L0>
 e1 77 01              call16	_Z14button_releasev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 17 01              breq16	0x117 <L0>
 e1 ac 01              call16	_Z10enemy_turnv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 0b 01              breq16	0x10b <L0>
 e1 cc 02              call16	_Z16platform_physicsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da ff 00              breq16	0xff <L0>
 e1 67 03              call16	_Z15particle_updatev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da f3 00              breq16	0xf3 <L0>
 e1 19 04              call16	_Z15tile_backgroundv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da e7 00              breq16	0xe7 <L0>
 e1 5d 07              call16	_Z15animated_actorsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da db 00              breq16	0xdb <L0>
 e1 3e 08              call16	_Z14sprite_effectsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da cf 00              breq16	0xcf <L0>
 e1 e3 08              call16	_Z14separate_masksv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da c3 00              breq16	0xc3 <L0>
 e1 43 09              call16	_Z11raw_bitmapsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da b7 00              breq16	0xb7 <L0>
 e1 a5 09              call16	_Z10vector_hudv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da ab 00              breq16	0xab <L0>
 e1 b7 0a              call16	_Z10score_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 9f 00              breq16	0x9f <L0>
 e1 74 0b              call16	_Z11dialog_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 93 00              breq16	0x93 <L0>
 e1 99 0b              call16	_Z10title_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 87 00              breq16	0x87 <L0>
 e1 e6 0b              call16	_Z16display_transferv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 7c                 breq8	0x7c <L0>
 e1 17 0c              call16	_Z10game_framev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 71                 breq8	0x71 <L0>
 e1 bc 0d              call16	_Z16framebuffer_fillv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 66                 breq8	0x66 <L0>
 e1 e4 0d              call16	_Z17outline_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 5b                 breq8	0x5b <L0>
 e1 91 0e              call16	_Z16filled_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 50                 breq8	0x50 <L0>
 e1 40 0f              call16	_Z15outline_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 45                 breq8	0x45 <L0>
 e1 10 10              call16	_Z14filled_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 3a                 breq8	0x3a <L0>
 e1 e2 10              call16	_Z26outline_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 2f                 breq8	0x2f <L0>
 e1 85 11              call16	_Z25filled_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 24                 breq8	0x24 <L0>
 e1 2a 12              call16	_Z18outline_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 19                 breq8	0x19 <L0>
 e1 c7 12              call16	_Z17filled_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 0e                 breq8	0xe <L0>
 e1 66 13              call16	_Z5linesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 03                 breq8	0x3 <L0>
 a0                    xor	r4, r4
 d7 01                 sys	debug_break
<L0>:
 ef                    ret

<button_press()>:
 b0                    push16	r0
 e1 2a 15              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 25 15              call16	avm_poll_buttons
 c1 40                 ldi8	r5, 0x40
 d7 29                 sys	buttons
 81                    and	r4, r5
 f4 a4                 tst8	r4
 d1 04                 brne8	0x4 <L0>
 f2 30                 sub	r0, r0
 d4 09                 jmp8	0x9 <L1>
<L0>:
 c1 20                 ldi8	r5, 0x20
 d7 29                 sys	buttons
 81                    and	r4, r5
 f4 a4                 tst8	r4
 f8 00                 cset.eq	r0
<L1>:
 c0 08                 ldi8	r4, 0x8
 e1 16 15              call16	avm_just_pressed
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 0f                 breq8	0xf <L2>
 c1 0c                 ldi8	r5, 0xc
 d7 29                 sys	buttons
 81                    and	r4, r5
 c1 02                 ldi8	r5, 0x2
 f9 a1                 or	r5, r0
 f4 a4                 tst8	r4
 fb 28                 cmov.eq	r5, r0
 d4 02                 jmp8	0x2 <L3>
<L2>:
 f1 24                 mov	r5, r0
<L3>:
 d7 29                 sys	buttons
 f1 74                 zext8	r4
 aa                    xor	r6, r6
 c3 04                 ldi8	r7, 0x4
 cc 48                 cmpi.s8	r4, 0x48
 fb 37                 cmov.eq	r6, r7
 99                    or	r6, r5
 f0 b8 01              stm8	[0x101], r6
 d7 01                 sys	debug_break
 f0 90 01              ldm8u	r4, [0x101]
 cc 07                 cmpi.s8	r4, 0x7
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 ef                    ret

<button_release()>:
 b1                    push16	r1
 b0                    push16	r0
 d7 01                 sys	debug_break
 e1 d1 14              call16	avm_poll_buttons
 c0 08                 ldi8	r4, 0x8
 e1 ea 14              call16	avm_just_released
 f1 04                 mov	r0, r4
 c0 40                 ldi8	r4, 0x40
 e1 e3 14              call16	avm_just_released
 04                    mov	r5, r4
 c2 48                 ldi8	r6, 0x48
 d7 29                 sys	buttons
 82                    and	r4, r6
 aa                    xor	r6, r6
 c3 04                 ldi8	r7, 0x4
 f4 a4                 tst8	r4
 02                    mov	r4, r6
 fb 27                 cmov.eq	r4, r7
 c3 01                 ldi8	r7, 0x1
 f1 0f                 mov	r1, r7
 87                    and	r5, r7
 c3 02                 ldi8	r7, 0x2
 f4 a5                 tst8	r5
 fb 77                 cmov.ne	r6, r7
 f9 04                 and	r0, r1
 f9 19                 or	r0, r6
 f9 11                 or	r0, r4
 f0 a0 01              stm8	[0x101], r0
 d7 01                 sys	debug_break
 f0 90 01              ldm8u	r4, [0x101]
 cc 07                 cmpi.s8	r4, 0x7
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<enemy_turn()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ae                 adjsp	-0x52
 f0 90 02              ldm8u	r4, [0x102]
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 90 02              ldm8u	r4, [0x102]
 c8 04                 addi.s8	r4, 0x4
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 90 02              ldm8u	r4, [0x102]
 c8 08                 addi.s8	r4, 0x8
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 90 02              ldm8u	r4, [0x102]
 c8 0c                 addi.s8	r4, 0xc
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 90 02              ldm8u	r4, [0x102]
 c8 10                 addi.s8	r4, 0x10
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 90 02              ldm8u	r4, [0x102]
 c8 14                 addi.s8	r4, 0x14
 f0 3c 34              stsp16	[sp+0x34], r4
 c0 1f                 ldi8	r4, 0x1f
 a5                    xor	r5, r5
 f0 3c 24              stsp16	[sp+0x24], r4
 f0 3d 26              stsp16	[sp+0x26], r5
 f0 98 02              ldm8u	r6, [0x102]
 f0 3c 3c              stsp16	[sp+0x3c], r4
 f0 3d 3e              stsp16	[sp+0x3e], r5
 ca 18                 addi.s8	r6, 0x18
 f0 3e 3a              stsp16	[sp+0x3a], r6
 c0 24                 ldi8	r4, 0x24
 f0 3c 2a              stsp16	[sp+0x2a], r4
 f0 3d 2c              stsp16	[sp+0x2c], r5
 f0 98 02              ldm8u	r6, [0x102]
 f0 3c 42              stsp16	[sp+0x42], r4
 f0 3d 44              stsp16	[sp+0x44], r5
 ca 1c                 addi.s8	r6, 0x1c
 f0 3e 40              stsp16	[sp+0x40], r6
 c2 15                 ldi8	r6, 0x15
 af                    xor	r7, r7
 f0 3e 18              stsp16	[sp+0x18], r6
 f0 3f 1a              stsp16	[sp+0x1a], r7
 f0 00 1a              ldi8	r0, 0x1a
 f2 39                 sub	r1, r1
 f0 38 1e              stsp16	[sp+0x1e], r0
 f0 39 20              stsp16	[sp+0x20], r1
 f0 3e 30              stsp16	[sp+0x30], r6
 f0 3f 32              stsp16	[sp+0x32], r7
 f0 38 36              stsp16	[sp+0x36], r0
 f0 39 38              stsp16	[sp+0x38], r1
 f0 90 02              ldm8u	r4, [0x102]
 f0 3e 48              stsp16	[sp+0x48], r6
 f0 3f 4a              stsp16	[sp+0x4a], r7
 c8 20                 addi.s8	r4, 0x20
 f0 3c 46              stsp16	[sp+0x46], r4
 f0 90 02              ldm8u	r4, [0x102]
 f0 38 4e              stsp16	[sp+0x4e], r0
 f0 39 50              stsp16	[sp+0x50], r1
 c8 24                 addi.s8	r4, 0x24
 f0 3c 4c              stsp16	[sp+0x4c], r4
 d7 01                 sys	debug_break
 c4 05 05              ldi16	r4, 0x505
 f4 50                 stsp16	[sp+0x4], r4
 a5                    xor	r5, r5
 f0 14 18              leasp	r4, 0x18
 f0 3c 14              stsp16	[sp+0x14], r4
 f0 05 02 0b           ldi16	r1, 0xb02
 f1 1d                 mov	r3, r5
<L0>:
 f0 3d 12              stsp16	[sp+0x12], r5
 f0 02 3c              ldi8	r2, 0x3c
 f0 30 14              ldsp16	r0, [sp+0x14]
<L1>:
 ed 90 20              ld16	r4, [r0+0]
 c5 ff ff              ldi16	r5, 0xffff
 c3 01                 ldi8	r7, 0x1
 cc 1e                 cmpi.s8	r4, 0x1e
 09                    mov	r6, r5
 fd 37                 cmov.slt	r6, r7
 18                    add	r6, r4
 ed 90 1e              ld16	r4, [r0-2]
 cc 32                 cmpi.s8	r4, 0x32
 fd 2f                 cmov.slt	r5, r7
 14                    add	r5, r4
 ee b0 1e              st16	[r0-2], r5
 ee d0 20              st16	[r0+0], r6
 f4 41                 stsp16	[sp+0x0], r5
 f4 71                 stsp16	[sp+0xc], r5
 f4 4a                 stsp16	[sp+0x2], r6
 f4 7a                 stsp16	[sp+0xe], r6
 f4 10                 ldsp16	r4, [sp+0x4]
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 54 00 0b           ldm16	r4, [0xb00]
 f4 58                 stsp16	[sp+0x6], r4
 f0 6a 82              ld32	q2, [r1]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 14 0c              leasp	r4, 0xc
 f0 15 06              leasp	r5, 0x6
 e1 d8 33              call16	_ZN12Arduboy2Base7collideE4RectS0_
 c1 01                 ldi8	r5, 0x1
 81                    and	r4, r5
 f2 1c                 add	r3, r4
 f0 08 06              addi.s8	r0, 0x6
 f0 0a fa              addi.s8	r2, -0x6
 f6 2a                 tst16	r2
 d1 b2                 brne8	-0x4e <L1>
 f0 35 12              ldsp16	r5, [sp+0x12]
 f4 ad                 inc16	r5
 01                    mov	r4, r5
 f1 74                 zext8	r4
 cc 06                 cmpi.s8	r4, 0x6
 d1 9d                 brne8	-0x63 <L0>
 f0 34 16              ldsp16	r4, [sp+0x16]
 f2 23                 add	r4, r3
 f0 f0 03              stm16	[0x103], r4
 d7 01                 sys	debug_break
 f0 d0 03              ldm16	r4, [0x103]
 cc 3d                 cmpi.s8	r4, 0x3d
 f8 04                 cset.eq	r4
 d6 52                 adjsp	0x52
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<platform_physics()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e8                 adjsp	-0x18
 c6 80 0a              ldi16	r6, 0xa80
 f0 02 6c              ldi8	r2, 0x6c
 c4 06 ff              ldi16	r4, 0xff06
 f0 01 18              ldi8	r1, 0x18
 f0 94 02              ldm8u	r5, [0x102]
 fa 46                 lsl16i	r5, 0x6
 d7 01                 sys	debug_break
 c7 fd ff              ldi16	r7, 0xfffd
 f4 43                 stsp16	[sp+0x0], r7
 d4 0a                 jmp8	0xa <L2>
<L0>:
 f1 20                 mov	r4, r0
<L1>:
 f2 13                 add	r2, r3
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d0 67                 breq8	0x67 <L3>
<L2>:
 f1 1a                 mov	r3, r2
 f0 0f 19              cmpi.s8	r3, 0x19
 f2 42                 sub	r2, r2
 f4 03                 ldsp16	r7, [sp+0x0]
 fd 57                 cmov.sge	r2, r7
 f2 27                 add	r5, r3
 f1 04                 mov	r0, r4
 f0 08 22              addi.s8	r0, 0x22
 18                    add	r6, r4
 cc df                 cmpi.s8	r4, -0x21
 d3 df                 brslt8	-0x21 <L0>
 c4 06 07              ldi16	r4, 0x706
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 54 06 0b           ldm16	r4, [0xb06]
 f4 58                 stsp16	[sp+0x6], r4
 c0 40                 ldi8	r4, 0x40
 f4 49                 stsp16	[sp+0x2], r5
 ec ac                 sdiv16	r5, r4
 f0 3d 12              stsp16	[sp+0x12], r5
 f4 71                 stsp16	[sp+0xc], r5
 06                    mov	r5, r6
 ec ac                 sdiv16	r5, r4
 f0 3d 14              stsp16	[sp+0x14], r5
 f4 79                 stsp16	[sp+0xe], r5
 c4 08 0b              ldi16	r4, 0xb08
 f0 6a 88              ld32	q2, [r4]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 14 0c              leasp	r4, 0xc
 f0 15 06              leasp	r5, 0x6
 f4 52                 stsp16	[sp+0x4], r6
 e1 2d 33              call16	_ZN12Arduboy2Base7collideE4RectS0_
 f4 12                 ldsp16	r6, [sp+0x4]
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 f4 09                 ldsp16	r5, [sp+0x2]
 f1 20                 mov	r4, r0
 d0 9d                 breq8	-0x63 <L1>
 c6 80 0a              ldi16	r6, 0xa80
 a0                    xor	r4, r4
 f2 13                 add	r2, r3
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d1 99                 brne8	-0x67 <L2>
<L3>:
 19                    add	r6, r5
 f0 f8 03              stm16	[0x103], r6
 d7 01                 sys	debug_break
 c4 06 19              ldi16	r4, 0x1906
 f0 d4 03              ldm16	r5, [0x103]
 34                    cmp	r5, r4
 f8 04                 cset.eq	r4
 d6 18                 adjsp	0x18
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<particle_update()>:
 b1                    push16	r1
 b0                    push16	r0
 d6 80                 adjsp	-0x80
 d6 ec                 adjsp	-0x14
 af                    xor	r7, r7
 f0 00 fd              ldi8	r0, 0xfd
 f0 11 06              leasp	r1, 0x6
 0b                    mov	r6, r7
<L0>:
 f4 4a                 stsp16	[sp+0x2], r6
 f4 43                 stsp16	[sp+0x0], r7
 c0 25                 ldi8	r4, 0x25
 f3 1c                 mulu8.w	r7, r4
 fa a8                 lsr16i	r7, 0x8
 f4 00                 ldsp16	r4, [sp+0x0]
 23                    sub	r4, r7
 c1 fe                 ldi8	r5, 0xfe
 81                    and	r4, r5
 f4 8c                 lsr16.1	r4
 13                    add	r4, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 c1 cd                 ldi8	r5, 0xcd
 f3 1d                 mulu8.w	r7, r5
 fa aa                 lsr16i	r7, 0xa
 c1 05                 ldi8	r5, 0x5
 f3 1d                 mulu8.w	r7, r5
 06                    mov	r5, r6
 fa 82                 lsr16i	r5, 0x2
 f0 98 02              ldm8u	r6, [0x102]
 19                    add	r6, r5
 fa 72                 lsr16i	r4, 0x2
 c1 07                 ldi8	r5, 0x7
 f3 11                 mulu8.w	r4, r5
 ee d2 1e              st16	[r1-2], r6
 f4 01                 ldsp16	r5, [sp+0x0]
 27                    sub	r5, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 09                    mov	r6, r5
 ca fc                 addi.s8	r6, -0x4
 ee c2 23              st8	[r1+3], r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 c9 14                 addi.s8	r5, 0x14
 f1 75                 zext8	r5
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
 d1 a8                 brne8	-0x58 <L0>
 e1 47 35              call16	_ZN8Arduboy25clearEv
 f2 30                 sub	r0, r0
 f0 11 08              leasp	r1, 0x8
 d7 01                 sys	debug_break
<L1>:
 ed 82 21              ld8u	r4, [r1+1]
 f4 ac                 inc16	r4
 ee 82 21              st8	[r1+1], r4
 f6 44                 sext8	r4
 ed b2 1e              ld16	r5, [r1-2]
 14                    add	r5, r4
 ed c2 20              ld8u	r6, [r1+0]
 f6 46                 sext8	r6
 ed 92 1c              ld16	r4, [r1-4]
 12                    add	r4, r6
 ee 92 1c              st16	[r1-4], r4
 ee b2 1e              st16	[r1-2], r5
 c2 01                 ldi8	r6, 0x1
 e1 1a 13              call16	_ZN12Arduboy2Base9drawPixelEiih
 f0 09 06              addi.s8	r1, 0x6
 f0 08 06              addi.s8	r0, 0x6
 c0 90                 ldi8	r4, 0x90
 f5 04                 cmp	r0, r4
 d1 d2                 brne8	-0x2e <L1>
 d7 01                 sys	debug_break
 c0 1b                 ldi8	r4, 0x1b
 c1 11                 ldi8	r5, 0x11
 e1 3b 13              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L2>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 e1 32 13              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 04                 cset.eq	r4
 d4 01                 jmp8	0x1 <L3>
<L2>:
 a0                    xor	r4, r4
<L3>:
 d6 7f                 adjsp	0x7f
 d6 15                 adjsp	0x15
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<tile_background()>:
 b3                    push16	r3
 b2                    push16	r2
 b0                    push16	r0
 e1 ec 34              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 90 05              ldm8u	r4, [0x105]
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 f0 06 df 50           ldi16	r2, 0x50df
 f0 03 00              ldi8	r3, 0x0
 01                    mov	r4, r5
 a5                    xor	r5, r5
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 08                 ldi8	r5, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 10                 ldi8	r5, 0x10
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 18                 ldi8	r5, 0x18
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 20                 ldi8	r5, 0x20
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 28                 ldi8	r5, 0x28
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 30                 ldi8	r5, 0x30
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 80                 addi.s8	r4, -0x80
 c1 38                 ldi8	r5, 0x38
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 aa                    xor	r6, r6
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 01                 ldi8	r6, 0x1
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 02                 ldi8	r6, 0x2
 d7 1e                 sys	draw_sprite_overwrite
 c8 08                 addi.s8	r4, 0x8
 c2 03                 ldi8	r6, 0x3
 d7 1e                 sys	draw_sprite_overwrite
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 e1 e8 0f              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0a                 brne8	0xa <L0>
 c0 05                 ldi8	r4, 0x5
 a5                    xor	r5, r5
 e1 de 0f              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 08                 cset.ne	r0
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<animated_actors()>:
 b3                    push16	r3
 b2                    push16	r2
 b0                    push16	r0
 c0 01                 ldi8	r4, 0x1
 e1 50 0f              call16	_ZN12Arduboy2Base10fillScreenEh
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 06 01 51           ldi16	r2, 0x5101
 f0 03 00              ldi8	r3, 0x0
 c3 03                 ldi8	r7, 0x3
 c1 03                 ldi8	r5, 0x3
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c1 13                 ldi8	r5, 0x13
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c1 23                 ldi8	r5, 0x23
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c1 33                 ldi8	r5, 0x33
 c4 fd ff              ldi16	r4, 0xfffd
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 0e                 ldi8	r4, 0xe
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 1f                 ldi8	r4, 0x1f
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 30                 ldi8	r4, 0x30
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 41                 ldi8	r4, 0x41
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 52                 ldi8	r4, 0x52
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 c0 63                 ldi8	r4, 0x63
 aa                    xor	r6, r6
 d7 1f                 sys	draw_sprite_plus_mask
 c0 74                 ldi8	r4, 0x74
 c2 01                 ldi8	r6, 0x1
 d7 1f                 sys	draw_sprite_plus_mask
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
 07                    mov	r5, r7
 e1 fb 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0a                 brne8	0xa <L0>
 a0                    xor	r4, r4
 c1 04                 ldi8	r5, 0x4
 e1 f1 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 08                 cset.ne	r0
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<sprite_effects()>:
 b3                    push16	r3
 b2                    push16	r2
 b0                    push16	r0
 e1 af 30              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 06 23 51           ldi16	r2, 0x5123
 f0 03 00              ldi8	r3, 0x0
 f2 30                 sub	r0, r0
 c1 03                 ldi8	r5, 0x3
 aa                    xor	r6, r6
 a0                    xor	r4, r4
 d7 20                 sys	draw_sprite_self_masked
 c0 02                 ldi8	r4, 0x2
 d7 21                 sys	draw_sprite_erase
 c0 10                 ldi8	r4, 0x10
 d7 20                 sys	draw_sprite_self_masked
 c0 12                 ldi8	r4, 0x12
 d7 21                 sys	draw_sprite_erase
 c0 20                 ldi8	r4, 0x20
 d7 20                 sys	draw_sprite_self_masked
 c0 22                 ldi8	r4, 0x22
 d7 21                 sys	draw_sprite_erase
 c0 30                 ldi8	r4, 0x30
 d7 20                 sys	draw_sprite_self_masked
 c0 32                 ldi8	r4, 0x32
 d7 21                 sys	draw_sprite_erase
 c0 40                 ldi8	r4, 0x40
 d7 20                 sys	draw_sprite_self_masked
 c0 42                 ldi8	r4, 0x42
 d7 21                 sys	draw_sprite_erase
 c0 50                 ldi8	r4, 0x50
 d7 20                 sys	draw_sprite_self_masked
 c0 52                 ldi8	r4, 0x52
 d7 21                 sys	draw_sprite_erase
 c0 60                 ldi8	r4, 0x60
 d7 20                 sys	draw_sprite_self_masked
 c0 62                 ldi8	r4, 0x62
 d7 21                 sys	draw_sprite_erase
 c0 70                 ldi8	r4, 0x70
 d7 20                 sys	draw_sprite_self_masked
 c0 72                 ldi8	r4, 0x72
 d7 21                 sys	draw_sprite_erase
 c1 18                 ldi8	r5, 0x18
 a0                    xor	r4, r4
 d7 20                 sys	draw_sprite_self_masked
 c0 02                 ldi8	r4, 0x2
 d7 21                 sys	draw_sprite_erase
 c0 10                 ldi8	r4, 0x10
 d7 20                 sys	draw_sprite_self_masked
 c0 12                 ldi8	r4, 0x12
 d7 21                 sys	draw_sprite_erase
 c0 20                 ldi8	r4, 0x20
 d7 20                 sys	draw_sprite_self_masked
 c0 22                 ldi8	r4, 0x22
 d7 21                 sys	draw_sprite_erase
 c0 30                 ldi8	r4, 0x30
 d7 20                 sys	draw_sprite_self_masked
 c0 32                 ldi8	r4, 0x32
 d7 21                 sys	draw_sprite_erase
 c0 40                 ldi8	r4, 0x40
 d7 20                 sys	draw_sprite_self_masked
 c0 42                 ldi8	r4, 0x42
 d7 21                 sys	draw_sprite_erase
 c0 50                 ldi8	r4, 0x50
 d7 20                 sys	draw_sprite_self_masked
 c0 52                 ldi8	r4, 0x52
 d7 21                 sys	draw_sprite_erase
 c0 60                 ldi8	r4, 0x60
 d7 20                 sys	draw_sprite_self_masked
 c0 62                 ldi8	r4, 0x62
 d7 21                 sys	draw_sprite_erase
 c0 70                 ldi8	r4, 0x70
 d7 20                 sys	draw_sprite_self_masked
 c0 72                 ldi8	r4, 0x72
 d7 21                 sys	draw_sprite_erase
 d7 01                 sys	debug_break
 c0 01                 ldi8	r4, 0x1
 c1 04                 ldi8	r5, 0x4
 e1 4a 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0a                 breq8	0xa <L0>
 a0                    xor	r4, r4
 c1 03                 ldi8	r5, 0x3
 e1 40 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 00                 cset.eq	r0
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<separate_masks()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 c0 01                 ldi8	r4, 0x1
 e1 af 0d              call16	_ZN12Arduboy2Base10fillScreenEh
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f0 04 2d 51           ldi16	r0, 0x512d
 f0 01 00              ldi8	r1, 0x0
 f1 13                 mov	r2, r3
 f1 2b                 mov	r6, r3
<L0>:
 f4 42                 stsp16	[sp+0x0], r6
 d6 fb                 adjsp	-0x5
 f0 3b 03              stsp16	[sp+0x3], r3
 c4 37 51              ldi16	r4, 0x5137
 c1 00                 ldi8	r5, 0x0
 f4 40                 stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 06                    mov	r5, r6
 fa 83                 lsr16i	r5, 0x3
 c0 11                 ldi8	r4, 0x11
 fe 2c                 mul16	r5, r4
 f1 22                 mov	r4, r2
 c2 70                 ldi8	r6, 0x70
 82                    and	r4, r6
 c9 05                 addi.s8	r5, 0x5
 f2 6a                 mov32	q3, q0
 e1 b1 2a              call16	_ZN7Sprites16drawExternalMaskEiiPU3AS1KhS1_hh
 f4 16                 ldsp16	r6, [sp+0x5]
 d6 05                 adjsp	0x5
 f0 0a 10              addi.s8	r2, 0x10
 f4 ae                 inc16	r6
 ce 10                 cmpi.s8	r6, 0x10
 d1 d0                 brne8	-0x30 <L0>
 d7 01                 sys	debug_break
 c0 03                 ldi8	r4, 0x3
 c1 05                 ldi8	r5, 0x5
 e1 e3 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 03                 breq8	0x3 <L1>
 a0                    xor	r4, r4
 d4 0b                 jmp8	0xb <L2>
<L1>:
 c0 03                 ldi8	r4, 0x3
 c1 06                 ldi8	r5, 0x6
 e1 d5 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 0c                 cset.ne	r4
<L2>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<raw_bitmaps()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 e1 8f 2f              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c4 08 08              ldi16	r4, 0x808
 c1 01                 ldi8	r5, 0x1
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 03 0b              ldi8	r3, 0xb
 f0 04 3f 51           ldi16	r0, 0x513f
 f0 01 00              ldi8	r1, 0x0
<L0>:
 d6 fd                 adjsp	-0x3
 f4 0c                 ldsp16	r4, [sp+0x3]
 f4 15                 ldsp16	r5, [sp+0x5]
 f4 40                 stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 f0 0e 0a              cmpi.s8	r2, 0xa
 c1 02                 ldi8	r5, 0x2
 c0 0f                 ldi8	r4, 0xf
 fc 6c                 cmov.uge	r5, r4
 f1 22                 mov	r4, r2
 c8 f6                 addi.s8	r4, -0xa
 fc 22                 cmov.ult	r4, r2
 fe 23                 mul16	r4, r3
 c8 fd                 addi.s8	r4, -0x3
 f2 6a                 mov32	q3, q0
 e1 56 28              call16	_ZN12Arduboy2Base10drawBitmapEiiPU3AS1Khhhh
 d6 03                 adjsp	0x3
 f4 aa                 inc16	r2
 f0 0e 14              cmpi.s8	r2, 0x14
 d1 d5                 brne8	-0x2b <L0>
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 c1 07                 ldi8	r5, 0x7
 f1 20                 mov	r4, r0
 e1 74 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L1>
 c0 06                 ldi8	r4, 0x6
 c1 07                 ldi8	r5, 0x7
 e1 69 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 00                 cset.eq	r0
<L1>:
 f1 20                 mov	r4, r0
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<vector_hud()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 e1 23 2f              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 d6 ff                 adjsp	-0x1
 f0 00 01              ldi8	r0, 0x1
 f0 28 00              stsp8	[sp+0x0], r0
 f0 03 02              ldi8	r3, 0x2
 f0 02 2d              ldi8	r2, 0x2d
 c3 06                 ldi8	r7, 0x6
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2a                 mov	r6, r2
 e1 10 0e              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 03                 ldi8	r5, 0x3
 c2 28                 ldi8	r6, 0x28
 c3 04                 ldi8	r7, 0x4
 f1 23                 mov	r4, r3
 f1 0f                 mov	r1, r7
 e1 46 0d              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0c                 ldi8	r5, 0xc
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 ea 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0d                 ldi8	r5, 0xd
 c2 20                 ldi8	r6, 0x20
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 22 0d              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 16                 ldi8	r5, 0x16
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 c6 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 17                 ldi8	r5, 0x17
 c2 18                 ldi8	r6, 0x18
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 fe 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 f1 20                 mov	r4, r0
 c1 20                 ldi8	r5, 0x20
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 a2 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 21                 ldi8	r5, 0x21
 c2 10                 ldi8	r6, 0x10
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 da 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 f0 01 38              ldi8	r1, 0x38
 c1 05                 ldi8	r5, 0x5
 f0 02 79              ldi8	r2, 0x79
 f0 03 29              ldi8	r3, 0x29
 f1 21                 mov	r4, r1
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 1b 10              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c2 53                 ldi8	r6, 0x53
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 09 10              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 c0 56                 ldi8	r4, 0x56
 c1 13                 ldi8	r5, 0x13
 c2 0c                 ldi8	r6, 0xc
 f1 2c                 mov	r7, r0
 e1 d4 21              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 c2 07                 ldi8	r6, 0x7
 f1 2c                 mov	r7, r0
 e1 31 25              call16	_ZN12Arduboy2Base10fillCircleEiihh
 d7 01                 sys	debug_break
 c0 19                 ldi8	r4, 0x19
 c1 03                 ldi8	r5, 0x3
 e1 6c 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f2 30                 sub	r0, r0
 f4 a4                 tst8	r4
 d0 21                 breq8	0x21 <L0>
 c0 2c                 ldi8	r4, 0x2c
 c1 21                 ldi8	r5, 0x21
 e1 5f 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 16                 brne8	0x16 <L0>
 c0 56                 ldi8	r4, 0x56
 c1 07                 ldi8	r5, 0x7
 e1 54 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L0>
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 e1 49 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 08                 cset.ne	r0
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<score_text()>:
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 e1 06 2e              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 18              stm8	[0x118], r4
 f2 42                 sub	r2, r2
 f0 a8 19              stm8	[0x119], r2
 d7 01                 sys	debug_break
 f0 e8 14              stm16	[0x114], r2
 f0 e8 12              stm16	[0x112], r2
 c6 47 51              ldi16	r6, 0x5147
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 44 31              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 06              stm16	[0x106], r4
 f0 d0 08              ldm16	r4, [0x108]
 d6 fe                 adjsp	-0x2
 f0 01 0a              ldi8	r1, 0xa
 f0 39 00              stsp16	[sp+0x0], r1
 08                    mov	r6, r4
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 8f 32              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 c1 0b                 ldi8	r5, 0xb
 f0 f4 14              stm16	[0x114], r5
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 c6 4e 51              ldi16	r6, 0x514e
 c3 00                 ldi8	r7, 0x0
 f0 e8 12              stm16	[0x112], r2
 f1 20                 mov	r4, r0
 e1 14 31              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 d6 fe                 adjsp	-0x2
 c0 10                 ldi8	r4, 0x10
 f4 40                 stsp16	[sp+0x0], r4
 c2 2e                 ldi8	r6, 0x2e
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 1f 32              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 e8 12              stm16	[0x112], r2
 c1 16                 ldi8	r5, 0x16
 f0 f4 14              stm16	[0x114], r5
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 c6 54 51              ldi16	r6, 0x5154
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 e4 30              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 d6 fe                 adjsp	-0x2
 f0 39 00              stsp16	[sp+0x0], r1
 c2 11                 ldi8	r6, 0x11
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 f0 31              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 c6 58 51              ldi16	r6, 0x5158
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 bd 30              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 d7 01                 sys	debug_break
 f0 d0 06              ldm16	r4, [0x106]
 cc 19                 cmpi.s8	r4, 0x19
 f8 05                 cset.eq	r5
 f0 d0 12              ldm16	r4, [0x112]
 cc 30                 cmpi.s8	r4, 0x30
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

<dialog_text()>:
 e1 40 2d              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 19              stm8	[0x119], r4
 f0 b0 18              stm8	[0x118], r4
 d7 01                 sys	debug_break
 c6 5c 51              ldi16	r6, 0x515c
 c3 00                 ldi8	r7, 0x0
 c4 00 01              ldi16	r4, 0x100
 e1 89 30              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 06              stm16	[0x106], r4
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 f0 b0 19              stm8	[0x119], r4
 f0 d0 06              ldm16	r4, [0x106]
 cc 34                 cmpi.s8	r4, 0x34
 f8 05                 cset.eq	r5
 f0 d0 14              ldm16	r4, [0x114]
 cc 10                 cmpi.s8	r4, 0x10
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 ef                    ret

<title_text()>:
 b0                    push16	r0
 e1 0e 2d              call16	_ZN8Arduboy25clearEv
 c0 09                 ldi8	r4, 0x9
 f0 f0 12              stm16	[0x112], r4
 c0 02                 ldi8	r4, 0x2
 f0 b0 18              stm8	[0x118], r4
 c0 0c                 ldi8	r4, 0xc
 f0 f0 14              stm16	[0x114], r4
 d7 01                 sys	debug_break
 c6 91 51              ldi16	r6, 0x5191
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 4d 30              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 06              stm16	[0x106], r4
 c0 01                 ldi8	r4, 0x1
 f0 b0 18              stm8	[0x118], r4
 c0 27                 ldi8	r4, 0x27
 f0 f0 12              stm16	[0x112], r4
 c0 2a                 ldi8	r4, 0x2a
 f0 f0 14              stm16	[0x114], r4
 c6 9b 51              ldi16	r6, 0x519b
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 31 30              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 06              ldm16	r5, [0x106]
 14                    add	r5, r4
 f0 f4 06              stm16	[0x106], r5
 d7 01                 sys	debug_break
 f0 d0 06              ldm16	r4, [0x106]
 cc 10                 cmpi.s8	r4, 0x10
 f8 05                 cset.eq	r5
 f0 d0 12              ldm16	r4, [0x112]
 cc 51                 cmpi.s8	r4, 0x51
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 b8                    pop16	r0
 ef                    ret

<display_transfer()>:
 b0                    push16	r0
 c0 01                 ldi8	r4, 0x1
 e1 69 0a              call16	_ZN12Arduboy2Base10fillScreenEh
 d6 ff                 adjsp	-0x1
 f2 30                 sub	r0, r0
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 c2 2b                 ldi8	r6, 0x2b
 c3 0d                 ldi8	r7, 0xd
 e1 f3 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d7 01                 sys	debug_break
 c0 01                 ldi8	r4, 0x1
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 e1 c2 0a              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0b                 brne8	0xb <L0>
 c0 7f                 ldi8	r4, 0x7f
 c1 3f                 ldi8	r5, 0x3f
 e1 b7 0a              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 00                 cset.eq	r0
<L0>:
 f1 20                 mov	r4, r0
 b8                    pop16	r0
 ef                    ret

<game_frame()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ea                 adjsp	-0x16
 f0 c8 0b              ldm16	r2, [0x10b]
 f0 80 0a              ldm8u	r0, [0x10a]
 e1 82 09              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 7d 09              call16	avm_poll_buttons
 c1 40                 ldi8	r5, 0x40
 d7 29                 sys	buttons
 81                    and	r4, r5
 f1 0a                 mov	r1, r2
 f0 09 03              addi.s8	r1, 0x3
 f4 a4                 tst8	r4
 fb 0a                 cmov.eq	r1, r2
 f0 02 08              ldi8	r2, 0x8
 f1 22                 mov	r4, r2
 e1 73 09              call16	avm_just_pressed
 c5 08 08              ldi16	r5, 0x808
 f0 3d 14              stsp16	[sp+0x14], r5
 f4 79                 stsp16	[sp+0xe], r5
 f0 55 0c 0b           ldm16	r5, [0xb0c]
 f4 51                 stsp16	[sp+0x4], r5
 c5 0e 0b              ldi16	r5, 0xb0e
 f0 6a ca              ld32	q3, [r5]
 f4 5a                 stsp16	[sp+0x6], r6
 f4 63                 stsp16	[sp+0x8], r7
 c1 01                 ldi8	r5, 0x1
 f1 1d                 mov	r3, r5
 81                    and	r4, r5
 c2 28                 ldi8	r6, 0x28
 c1 24                 ldi8	r5, 0x24
 f4 a4                 tst8	r4
 fb 75                 cmov.ne	r6, r5
 f4 42                 stsp16	[sp+0x0], r6
 f0 39 10              stsp16	[sp+0x10], r1
 f0 39 0a              stsp16	[sp+0xa], r1
 f0 3e 12              stsp16	[sp+0x12], r6
 f4 72                 stsp16	[sp+0xc], r6
 f0 14 0a              leasp	r4, 0xa
 f0 15 04              leasp	r5, 0x4
 e1 66 29              call16	_ZN12Arduboy2Base7collideE4RectS0_
 f9 8c                 and	r4, r3
 f2 20                 add	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 f0 e4 0b              stm16	[0x10b], r1
 f0 b0 0a              stm8	[0x10a], r4
 e1 09 2c              call16	_ZN8Arduboy25clearEv
 d6 ff                 adjsp	-0x1
 f0 2b 00              stsp8	[sp+0x0], r3
 f2 30                 sub	r0, r0
 c1 30                 ldi8	r5, 0x30
 c2 80                 ldi8	r6, 0x80
 c3 10                 ldi8	r7, 0x10
 f1 20                 mov	r4, r0
 e1 49 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 33                 ldi8	r5, 0x33
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 37 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0d                 ldi8	r4, 0xd
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 25 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 1a                 ldi8	r4, 0x1a
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 13 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 27                 ldi8	r4, 0x27
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 01 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 34                 ldi8	r4, 0x34
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 ef 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 41                 ldi8	r4, 0x41
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 dd 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 4e                 ldi8	r4, 0x4e
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 cb 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 5b                 ldi8	r4, 0x5b
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 b9 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 68                 ldi8	r4, 0x68
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 a7 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 75                 ldi8	r4, 0x75
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 95 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 f0 06 a3 51           ldi16	r2, 0x51a3
 f0 03 00              ldi8	r3, 0x0
 aa                    xor	r6, r6
 f1 21                 mov	r4, r1
 f4 01                 ldsp16	r5, [sp+0x0]
 d7 20                 sys	draw_sprite_self_masked
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 d7 20                 sys	draw_sprite_self_masked
 c0 28                 ldi8	r4, 0x28
 c1 1b                 ldi8	r5, 0x1b
 d7 20                 sys	draw_sprite_self_masked
 c0 44                 ldi8	r4, 0x44
 c1 12                 ldi8	r5, 0x12
 d7 20                 sys	draw_sprite_self_masked
 c0 60                 ldi8	r4, 0x60
 c1 1b                 ldi8	r5, 0x1b
 d7 20                 sys	draw_sprite_self_masked
 c6 ad 51              ldi16	r6, 0x51ad
 c3 00                 ldi8	r7, 0x0
 f0 e0 14              stm16	[0x114], r0
 f0 e0 12              stm16	[0x112], r0
 f0 06 00 01           ldi16	r2, 0x100
 f1 22                 mov	r4, r2
 e1 65 2e              call16	_ZN8Arduboy25printEPU3AS1Kc
 f4 08                 ldsp16	r4, [sp+0x2]
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 d6 fe                 adjsp	-0x2
 c0 0a                 ldi8	r4, 0xa
 f4 40                 stsp16	[sp+0x0], r4
 f1 22                 mov	r4, r2
 e1 b4 2f              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 a0                    xor	r4, r4
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f0 d0 0b              ldm16	r4, [0x10b]
 cc 33                 cmpi.s8	r4, 0x33
 d1 12                 brne8	0x12 <L0>
 f0 90 0a              ldm8u	r4, [0x10a]
 cc 03                 cmpi.s8	r4, 0x3
 d1 0b                 brne8	0xb <L0>
 c0 33                 ldi8	r4, 0x33
 c1 28                 ldi8	r5, 0x28
 e1 0c 09              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 f8 08                 cset.ne	r0
<L0>:
 f1 20                 mov	r4, r0
 d6 16                 adjsp	0x16
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<framebuffer_fill()>:
 b1                    push16	r1
 b0                    push16	r0
 e1 c8 2a              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 01              ldi8	r0, 0x1
 f1 20                 mov	r4, r0
 e1 74 08              call16	_ZN12Arduboy2Base10fillScreenEh
 c4 ff 03              ldi16	r4, 0x3ff
 c5 00 05              ldi16	r5, 0x500
 d7 01                 sys	debug_break
 f0 01 ff              ldi8	r1, 0xff
<L0>:
 f7 0f                 ld8u	r7, [r5+]
 f6 2c                 tst16	r4
 f8 0e                 cset.ne	r6
 f4 b4                 dec16	r4
 f5 2d                 cmp	r7, r1
 d1 06                 brne8	0x6 <L1>
 f9 c0                 and	r6, r0
 f4 a6                 tst8	r6
 d1 ee                 brne8	-0x12 <L0>
<L1>:
 f5 2d                 cmp	r7, r1
 f8 04                 cset.eq	r4
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<outline_triangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 91 2a              call16	_ZN8Arduboy25clearEv
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f0 02 20              ldi8	r2, 0x20
 f1 08                 mov	r1, r0
<L0>:
 d6 fb                 adjsp	-0x5
 c0 01                 ldi8	r4, 0x1
 f1 40                 stsp8	[sp+0x4], r4
 f1 29                 mov	r6, r1
 c0 03                 ldi8	r4, 0x3
 88                    and	r6, r4
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 04                    mov	r5, r4
 c3 0d                 ldi8	r7, 0xd
 97                    or	r5, r7
 f4 41                 stsp16	[sp+0x0], r5
 f1 24                 mov	r5, r0
 f9 a8                 and	r5, r2
 f1 1a                 mov	r3, r2
 f1 2d                 mov	r7, r1
 f0 02 13              ldi8	r2, 0x13
 f9 e9                 or	r7, r2
 cb 04                 addi.s8	r7, 0x4
 f1 77                 zext8	r7
 1d                    add	r7, r5
 f4 4b                 stsp16	[sp+0x2], r7
 1a                    add	r6, r6
 98                    or	r6, r4
 0d                    mov	r7, r5
 f0 02 06              ldi8	r2, 0x6
 f9 e9                 or	r7, r2
 f0 02 04              ldi8	r2, 0x4
 f9 a9                 or	r5, r2
 f9 89                 or	r4, r2
 ca 14                 addi.s8	r6, 0x14
 e1 b2 11              call16	_ZN12Arduboy2Base12drawTriangleEiiiiiih
 f1 13                 mov	r2, r3
 d6 05                 adjsp	0x5
 f0 08 08              addi.s8	r0, 0x8
 f4 a9                 inc16	r1
 f0 0d 08              cmpi.s8	r1, 0x8
 d1 b6                 brne8	-0x4a <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 28                 and	r1, r2
 f0 02 60              ldi8	r2, 0x60
 f4 40                 stsp16	[sp+0x0], r4
 f9 50                 and	r2, r4
 f1 22                 mov	r4, r2
 c2 04                 ldi8	r6, 0x4
 92                    or	r4, r6
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 e1 54 08              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 49 08              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 38 08              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 18                 brne8	0x18 <L4>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 f1 13                 mov	r2, r3
 d1 bc                 brne8	-0x44 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<filled_triangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 d9 29              call16	_ZN8Arduboy25clearEv
 f2 39                 sub	r1, r1
 d7 01                 sys	debug_break
 f0 02 20              ldi8	r2, 0x20
 f1 01                 mov	r0, r1
<L0>:
 d6 fb                 adjsp	-0x5
 c0 01                 ldi8	r4, 0x1
 f1 40                 stsp8	[sp+0x4], r4
 f1 28                 mov	r6, r0
 c0 03                 ldi8	r4, 0x3
 88                    and	r6, r4
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 04                    mov	r5, r4
 c3 0d                 ldi8	r7, 0xd
 97                    or	r5, r7
 f4 41                 stsp16	[sp+0x0], r5
 f1 25                 mov	r5, r1
 f9 a8                 and	r5, r2
 f1 1a                 mov	r3, r2
 f1 2c                 mov	r7, r0
 f0 02 13              ldi8	r2, 0x13
 f9 e9                 or	r7, r2
 cb 04                 addi.s8	r7, 0x4
 f1 77                 zext8	r7
 1d                    add	r7, r5
 f4 4b                 stsp16	[sp+0x2], r7
 1a                    add	r6, r6
 98                    or	r6, r4
 0d                    mov	r7, r5
 f0 02 06              ldi8	r2, 0x6
 f9 e9                 or	r7, r2
 f0 02 04              ldi8	r2, 0x4
 f9 a9                 or	r5, r2
 f9 89                 or	r4, r2
 ca 14                 addi.s8	r6, 0x14
 e1 18 19              call16	_ZN12Arduboy2Base12fillTriangleEiiiiiih
 f1 13                 mov	r2, r3
 d6 05                 adjsp	0x5
 f0 09 08              addi.s8	r1, 0x8
 f4 a8                 inc16	r0
 f0 0c 08              cmpi.s8	r0, 0x8
 d1 b6                 brne8	-0x4a <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 28                 and	r1, r2
 f0 02 60              ldi8	r2, 0x60
 f4 40                 stsp16	[sp+0x0], r4
 f9 50                 and	r2, r4
 f1 22                 mov	r4, r2
 c2 04                 ldi8	r6, 0x4
 92                    or	r4, r6
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 e1 9c 07              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 30                 breq8	0x30 <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 91 07              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 28                 brne8	0x28 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 80 07              call16	_ZN12Arduboy2Base8getPixelEhh
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 18                 brne8	0x18 <L4>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 f1 13                 mov	r2, r3
 d1 ba                 brne8	-0x46 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<outline_circles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 e1 1f 29              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 92 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 84 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 76 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 6b 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 60 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 52 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 47 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 3c 1c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 f1 22                 mov	r4, r2
<L0>:
 f0 01 60              ldi8	r1, 0x60
 f1 26                 mov	r5, r2
 f9 a4                 and	r5, r1
 f0 38 02              stsp16	[sp+0x2], r0
 f2 24                 add	r5, r0
 f4 40                 stsp16	[sp+0x0], r4
 f9 30                 and	r1, r4
 f1 19                 mov	r3, r1
 c0 0f                 ldi8	r4, 0xf
 f9 71                 or	r3, r4
 f1 75                 zext8	r5
 f1 23                 mov	r4, r3
 e1 c5 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 f4 a4                 tst8	r4
 d0 2f                 breq8	0x2f <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 b5 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 27                 brne8	0x27 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 a6 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 1b                 brne8	0x1b <L3>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 b0                 dec16	r0
 f0 0a 08              addi.s8	r2, 0x8
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 af                 brne8	-0x51 <L0>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L4>
<L1>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L4>
<L2>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L4>
<L3>:
 a0                    xor	r4, r4
<L4>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<filled_circles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 e1 44 28              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 1f 1f              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 11 1f              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 03 1f              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 f8 1e              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 ed 1e              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 df 1e              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 d4 1e              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 c9 1e              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 f1 22                 mov	r4, r2
<L0>:
 f0 01 60              ldi8	r1, 0x60
 f1 26                 mov	r5, r2
 f9 a4                 and	r5, r1
 f0 38 02              stsp16	[sp+0x2], r0
 f2 24                 add	r5, r0
 f4 40                 stsp16	[sp+0x0], r4
 f9 30                 and	r1, r4
 f1 19                 mov	r3, r1
 c0 0f                 ldi8	r4, 0xf
 f9 71                 or	r3, r4
 f1 75                 zext8	r5
 f1 23                 mov	r4, r3
 e1 ea 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 f4 a4                 tst8	r4
 d0 31                 breq8	0x31 <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 da 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 29                 brne8	0x29 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 cb 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 1b                 brne8	0x1b <L3>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 b0                 dec16	r0
 f0 0a 08              addi.s8	r2, 0x8
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 ad                 brne8	-0x53 <L0>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L4>
<L1>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L4>
<L2>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L4>
<L3>:
 a0                    xor	r4, r4
<L4>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<outline_rounded_rectangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 67 27              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c3 20                 ldi8	r7, 0x20
 f1 1a                 mov	r3, r2
 f1 02                 mov	r0, r2
<L0>:
 d6 fe                 adjsp	-0x2
 c0 01                 ldi8	r4, 0x1
 f1 34                 stsp8	[sp+0x1], r4
 f1 28                 mov	r6, r0
 c0 03                 ldi8	r4, 0x3
 f1 0c                 mov	r1, r4
 88                    and	r6, r4
 02                    mov	r4, r6
 c8 03                 addi.s8	r4, 0x3
 f1 30                 stsp8	[sp+0x0], r4
 f1 27                 mov	r5, r3
 87                    and	r5, r7
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 f9 85                 or	r4, r1
 f1 2e                 mov	r7, r2
 f0 01 13              ldi8	r1, 0x13
 f9 e5                 or	r7, r1
 f1 77                 zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 eb 0e              call16	_ZN12Arduboy2Base13drawRoundRectEiihhhh
 c3 20                 ldi8	r7, 0x20
 d6 02                 adjsp	0x2
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 c4                 brne8	-0x3c <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 3c                 and	r1, r7
 f0 03 60              ldi8	r3, 0x60
 f4 40                 stsp16	[sp+0x0], r4
 f9 70                 and	r3, r4
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 f1 22                 mov	r4, r2
 e1 32 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2c                 breq8	0x2c <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 27 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 24                 brne8	0x24 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 18 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 18                 brne8	0x18 <L4>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c3 20                 ldi8	r7, 0x20
 d1 b9                 brne8	-0x47 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<filled_rounded_rectangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 b9 26              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c3 20                 ldi8	r7, 0x20
 f1 1a                 mov	r3, r2
 f1 02                 mov	r0, r2
<L0>:
 d6 fe                 adjsp	-0x2
 c0 01                 ldi8	r4, 0x1
 f1 34                 stsp8	[sp+0x1], r4
 f1 28                 mov	r6, r0
 c0 03                 ldi8	r4, 0x3
 f1 0c                 mov	r1, r4
 88                    and	r6, r4
 02                    mov	r4, r6
 c8 03                 addi.s8	r4, 0x3
 f1 30                 stsp8	[sp+0x0], r4
 f1 27                 mov	r5, r3
 87                    and	r5, r7
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 f9 85                 or	r4, r1
 f1 2e                 mov	r7, r2
 f0 01 13              ldi8	r1, 0x13
 f9 e5                 or	r7, r1
 f1 77                 zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 dd 12              call16	_ZN12Arduboy2Base13fillRoundRectEiihhhh
 c3 20                 ldi8	r7, 0x20
 d6 02                 adjsp	0x2
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 c4                 brne8	-0x3c <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 3c                 and	r1, r7
 f0 03 60              ldi8	r3, 0x60
 f4 40                 stsp16	[sp+0x0], r4
 f9 70                 and	r3, r4
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 f1 22                 mov	r4, r2
 e1 84 04              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 79 04              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 6a 04              call16	_ZN12Arduboy2Base8getPixelEhh
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 18                 brne8	0x18 <L4>
 f4 00                 ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c3 20                 ldi8	r7, 0x20
 d1 b7                 brne8	-0x49 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<outline_rectangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 09 26              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
 f1 1a                 mov	r3, r2
 f1 02                 mov	r0, r2
 f0 01 13              ldi8	r1, 0x13
<L0>:
 d6 ff                 adjsp	-0x1
 c1 01                 ldi8	r5, 0x1
 f1 31                 stsp8	[sp+0x0], r5
 f1 27                 mov	r5, r3
 84                    and	r5, r4
 96                    or	r5, r6
 f1 28                 mov	r6, r0
 c3 03                 ldi8	r7, 0x3
 8b                    and	r6, r7
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 93                    or	r4, r7
 f1 2e                 mov	r7, r2
 f9 e5                 or	r7, r1
 f1 77                 zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 e3 04              call16	_ZN12Arduboy2Base8drawRectEiihhh
 c2 04                 ldi8	r6, 0x4
 c0 20                 ldi8	r4, 0x20
 d6 01                 adjsp	0x1
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 cf                 brne8	-0x31 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 24                 mov	r5, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 30                 and	r1, r4
 f0 03 60              ldi8	r3, 0x60
 f4 41                 stsp16	[sp+0x0], r5
 f9 74                 and	r3, r5
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 f1 22                 mov	r4, r2
 e1 dc 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 d1 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 c2 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 1a                 brne8	0x1a <L4>
 f4 01                 ldsp16	r5, [sp+0x0]
 c9 20                 addi.s8	r5, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
 d1 b9                 brne8	-0x47 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<filled_rectangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 61 25              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
 f1 1a                 mov	r3, r2
 f1 02                 mov	r0, r2
 f0 01 13              ldi8	r1, 0x13
<L0>:
 d6 ff                 adjsp	-0x1
 c1 01                 ldi8	r5, 0x1
 f1 31                 stsp8	[sp+0x0], r5
 f1 27                 mov	r5, r3
 84                    and	r5, r4
 96                    or	r5, r6
 f1 28                 mov	r6, r0
 c3 03                 ldi8	r7, 0x3
 8b                    and	r6, r7
 02                    mov	r4, r6
 fa 35                 lsl16i	r4, 0x5
 93                    or	r4, r7
 f1 2e                 mov	r7, r2
 f9 e5                 or	r7, r1
 f1 77                 zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 85 03              call16	_ZN12Arduboy2Base8fillRectEiihhh
 c2 04                 ldi8	r6, 0x4
 c0 20                 ldi8	r4, 0x20
 d6 01                 adjsp	0x1
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 cf                 brne8	-0x31 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 24                 mov	r5, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 30                 and	r1, r4
 f0 03 60              ldi8	r3, 0x60
 f4 41                 stsp16	[sp+0x0], r5
 f9 74                 and	r3, r5
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 f1 22                 mov	r4, r2
 e1 34 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 30                 breq8	0x30 <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 29 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 28                 brne8	0x28 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 1a 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 1a                 brne8	0x1a <L4>
 f4 01                 ldsp16	r5, [sp+0x0]
 c9 20                 addi.s8	r5, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
 d1 b7                 brne8	-0x49 <L1>
 c0 01                 ldi8	r4, 0x1
 d4 07                 jmp8	0x7 <L5>
<L2>:
 a0                    xor	r4, r4
 d4 04                 jmp8	0x4 <L5>
<L3>:
 a0                    xor	r4, r4
 d4 01                 jmp8	0x1 <L5>
<L4>:
 a0                    xor	r4, r4
<L5>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<lines()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 e1 b9 24              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 d6 ff                 adjsp	-0x1
 f0 01 01              ldi8	r1, 0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 00 03              ldi8	r0, 0x3
 c2 1c                 ldi8	r6, 0x1c
 c1 04                 ldi8	r5, 0x4
 f1 20                 mov	r4, r0
 0d                    mov	r7, r5
 e1 50 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 02 02              ldi8	r2, 0x2
 c0 25                 ldi8	r4, 0x25
 f0 03 0e              ldi8	r3, 0xe
 f1 26                 mov	r5, r2
 08                    mov	r6, r4
 f1 2f                 mov	r7, r3
 e1 39 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 43                 ldi8	r4, 0x43
 c2 5c                 ldi8	r6, 0x5c
 c3 0d                 ldi8	r7, 0xd
 f1 26                 mov	r5, r2
 e1 27 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 c2 63                 ldi8	r6, 0x63
 f1 27                 mov	r5, r3
 f1 2e                 mov	r7, r2
 e1 15 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 14                 ldi8	r5, 0x14
 f1 20                 mov	r4, r0
 f0 00 1c              ldi8	r0, 0x1c
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 01 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 12              ldi8	r3, 0x12
 f0 02 1e              ldi8	r2, 0x1e
 c0 25                 ldi8	r4, 0x25
 f1 27                 mov	r5, r3
 08                    mov	r6, r4
 f1 2e                 mov	r7, r2
 e1 ea 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 1d                 ldi8	r7, 0x1d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 d8 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 c6 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 24                 ldi8	r5, 0x24
 c0 03                 ldi8	r4, 0x3
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 b5 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 22              ldi8	r3, 0x22
 f0 02 2e              ldi8	r2, 0x2e
 c0 25                 ldi8	r4, 0x25
 f1 27                 mov	r5, r3
 08                    mov	r6, r4
 f1 04                 mov	r0, r4
 f1 2e                 mov	r7, r2
 e1 9c 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 2d                 ldi8	r7, 0x2d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 8a 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 78 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 34                 ldi8	r5, 0x34
 c0 03                 ldi8	r4, 0x3
 c2 1c                 ldi8	r6, 0x1c
 0d                    mov	r7, r5
 e1 67 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 32              ldi8	r3, 0x32
 f0 02 3e              ldi8	r2, 0x3e
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2e                 mov	r7, r2
 e1 4f 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 3d                 ldi8	r7, 0x3d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 3d 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 2b 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f1 13                 mov	r2, r3
<L0>:
 f1 26                 mov	r5, r2
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 f1 75                 zext8	r5
 c0 10                 ldi8	r4, 0x10
 e1 9b 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 64                 breq8	0x64 <L1>
 c1 08                 ldi8	r5, 0x8
 f9 a9                 or	r5, r2
 f1 75                 zext8	r5
 c0 25                 ldi8	r4, 0x25
 e1 8c 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 55                 breq8	0x55 <L1>
 f1 02                 mov	r0, r2
 c0 02                 ldi8	r4, 0x2
 f9 11                 or	r0, r4
 f1 70                 zext8	r0
 c0 43                 ldi8	r4, 0x43
 f1 24                 mov	r5, r0
 e1 79 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 42                 breq8	0x42 <L1>
 f1 26                 mov	r5, r2
 c0 0d                 ldi8	r4, 0xd
 94                    or	r5, r4
 f1 75                 zext8	r5
 c0 5c                 ldi8	r4, 0x5c
 e1 69 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 32                 breq8	0x32 <L1>
 c0 63                 ldi8	r4, 0x63
 f1 24                 mov	r5, r0
 e1 5e 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 27                 breq8	0x27 <L1>
 f1 26                 mov	r5, r2
 c0 0e                 ldi8	r4, 0xe
 94                    or	r5, r4
 f1 75                 zext8	r5
 c0 68                 ldi8	r4, 0x68
 e1 4e 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 17                 breq8	0x17 <L1>
 f1 26                 mov	r5, r2
 f1 75                 zext8	r5
 c0 40                 ldi8	r4, 0x40
 e1 41 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0a                 brne8	0xa <L1>
 f0 0a 10              addi.s8	r2, 0x10
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 8e                 brne8	-0x72 <L0>
 f1 19                 mov	r3, r1
<L1>:
 f1 23                 mov	r4, r3
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<avm_set_frame_duration>:
 c1 01                 ldi8	r5, 0x1
 f0 b4 0e              stm8	[0x10e], r5
 f0 b0 0d              stm8	[0x10d], r4
 d7 02                 sys	millis
 f0 b0 0f              stm8	[0x10f], r4
 ef                    ret

<avm_poll_buttons>:
 f0 90 10              ldm8u	r4, [0x110]
 f0 b0 11              stm8	[0x111], r4
 d7 29                 sys	buttons
 f0 b0 10              stm8	[0x110], r4
 ef                    ret

<avm_just_pressed>:
 f0 94 10              ldm8u	r5, [0x110]
 84                    and	r5, r4
 f0 98 11              ldm8u	r6, [0x111]
 88                    and	r6, r4
 f4 a6                 tst8	r6
 f8 06                 cset.eq	r6
 f4 a5                 tst8	r5
 f8 0c                 cset.ne	r4
 82                    and	r4, r6
 ef                    ret

<avm_just_released>:
 f0 94 10              ldm8u	r5, [0x110]
 84                    and	r5, r4
 f0 98 11              ldm8u	r6, [0x111]
 88                    and	r6, r4
 f4 a6                 tst8	r6
 f8 0e                 cset.ne	r6
 f4 a5                 tst8	r5
 f8 04                 cset.eq	r4
 82                    and	r4, r6
 ef                    ret

<avm_halt>:
 d4 fe                 jmp8	avm_halt

<__avm_terminate>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 c4 00 00              ldi16	r4, 0x0
 c1 00                 ldi8	r5, 0x0
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d0 03                 breq8	0x3 <L0>
 e1 f9 e3              call16	-7175 <__avm_run_local_dtors>
<L0>:
 c4 ef 8a              ldi16	r4, 0x8aef
 c1 00                 ldi8	r5, 0x0
 c6 ef 8a              ldi16	r6, 0x8aef
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 2b                 breq8	0x2b <L2>
 f0 06 ef 8a           ldi16	r2, 0x8aef
 f0 03 00              ldi8	r3, 0x0
 c4 fd ff              ldi16	r4, 0xfffd
 c5 ff ff              ldi16	r5, 0xffff
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 04 ef 8a           ldi16	r0, 0x8aef
 f0 01 00              ldi8	r1, 0x0
<L1>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f7 66                 add32	q1, q2
 f0 63 84              ldp24	q2, [q1]
 ea                    callp	q2
 f2 69                 mov32	q2, q1
 f1 75                 zext8	r5
 f0 69 80              cmp32	q2, q0
 d1 ed                 brne8	-0x13 <L1>
<L2>:
 c4 00 00              ldi16	r4, 0x0
 c1 00                 ldi8	r5, 0x0
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 d0 03                 breq8	0x3 <L3>
 e1 b0 e3              call16	-7248 <__avm_run_local_dtors>
<L3>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Arduboy2Base::clear()>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 ef                    ret
 00                    nop

<Arduboy2Base::fillScreen(unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b0                    push16	r0
 f4 a4                 tst8	r4
 d0 0e                 breq8	0xe <L0>
 cc 01                 cmpi.s8	r4, 0x1
 d1 14                 brne8	0x14 <L1>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 27                 sys	draw_filled_rect_white
 d4 2c                 jmp8	0x2c <L3>
<L0>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 c2 80                 ldi8	r6, 0x80
 c3 40                 ldi8	r7, 0x40
 d7 28                 sys	draw_filled_rect_black
 d4 22                 jmp8	0x22 <L3>
<L1>:
 c4 fc ff              ldi16	r4, 0xfffc
 c5 00 05              ldi16	r5, 0x500
 c6 ff ff              ldi16	r6, 0xffff
 c7 ff ff              ldi16	r7, 0xffff
 f0 04 f8 03           ldi16	r0, 0x3f8
<L2>:
 f0 6a 4a              ld32	q1, [r5]
 f9 5a                 xor	r2, r6
 f9 7e                 xor	r3, r7
 f0 6b 4a              st32	[r5], q1
 c9 04                 addi.s8	r5, 0x4
 f5 20                 cmp	r4, r0
 c8 04                 addi.s8	r4, 0x4
 d3 ee                 brslt8	-0x12 <L2>
<L3>:
 b8                    pop16	r0
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Arduboy2Base::drawPixel(int, int, unsigned char)>:
 b0                    push16	r0
 f1 06                 mov	r0, r6
 c3 7f                 ldi8	r7, 0x7f
 3c                    cmp	r7, r4
 d2 2c                 brult8	0x2c <L3>
 cd 40                 cmpi.s8	r5, 0x40
 d8 28                 bruge8	0x28 <L3>
 c3 07                 ldi8	r7, 0x7
 8d                    and	r7, r5
 c2 01                 ldi8	r6, 0x1
 fa 0b                 shl16v	r6, r7
 fa 44                 lsl16i	r5, 0x4
 c7 80 03              ldi16	r7, 0x380
 8d                    and	r7, r5
 c5 00 05              ldi16	r5, 0x500
 17                    add	r5, r7
 14                    add	r5, r4
 41                    ld8u	r4, [r5]
 f0 0c 02              cmpi.s8	r0, 0x2
 d0 0b                 breq8	0xb <L0>
 f4 a0                 tst8	r0
 d1 0a                 brne8	0xa <L1>
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 82                    and	r4, r6
 d4 04                 jmp8	0x4 <L2>
<L0>:
 a2                    xor	r4, r6
 d4 01                 jmp8	0x1 <L2>
<L1>:
 92                    or	r4, r6
<L2>:
 54                    st8	[r5], r4
<L3>:
 b8                    pop16	r0
 ef                    ret

<Arduboy2Base::getPixel(unsigned char, unsigned char)>:
 aa                    xor	r6, r6
 f4 a4                 tst8	r4
 d3 18                 brslt8	0x18 <L0>
 cd 40                 cmpi.s8	r5, 0x40
 d8 14                 bruge8	0x14 <L0>
 c2 07                 ldi8	r6, 0x7
 89                    and	r6, r5
 fa 44                 lsl16i	r5, 0x4
 c7 80 0f              ldi16	r7, 0xf80
 8d                    and	r7, r5
 1c                    add	r7, r4
 c4 00 05              ldi16	r4, 0x500
 13                    add	r4, r7
 40                    ld8u	r4, [r4]
 fa 12                 lsr16v	r4, r6
 c2 01                 ldi8	r6, 0x1
 88                    and	r6, r4
<L0>:
 02                    mov	r4, r6
 ef                    ret
 00                    nop

<Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fa                 adjsp	-0x6
 f0 18 11              ldsp8u	r0, [sp+0x11]
 f4 a0                 tst8	r0
 d0 09                 breq8	0x9 <L0>
 f0 0c 01              cmpi.s8	r0, 0x1
 d1 0d                 brne8	0xd <L2>
 d7 27                 sys	draw_filled_rect_white
 d4 02                 jmp8	0x2 <L1>
<L0>:
 d7 28                 sys	draw_filled_rect_black
<L1>:
 d6 06                 adjsp	0x6
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L2>:
 f1 0e                 mov	r1, r6
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 d3 f2                 brslt8	-0xe <L1>
 cd 40                 cmpi.s8	r5, 0x40
 d9 ee                 brsge8	-0x12 <L1>
 f2 30                 sub	r0, r0
 f1 28                 mov	r6, r0
 f2 59                 sub	r6, r1
 38                    cmp	r6, r4
 d9 e5                 brsge8	-0x1b <L1>
 f1 28                 mov	r6, r0
 2b                    sub	r6, r7
 39                    cmp	r6, r5
 d9 df                 brsge8	-0x21 <L1>
 cd 01                 cmpi.s8	r5, 0x1
 f1 28                 mov	r6, r0
 fd 75                 cmov.sge	r6, r5
 1d                    add	r7, r5
 f0 02 40              ldi8	r2, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 fd 17                 cmov.slt	r2, r7
 f4 52                 stsp16	[sp+0x4], r6
 f5 2a                 cmp	r6, r2
 d9 cb                 brsge8	-0x35 <L1>
 04                    mov	r5, r4
 f2 25                 add	r5, r1
 f0 03 80              ldi8	r3, 0x80
 f5 27                 cmp	r5, r3
 fd 1d                 cmov.slt	r3, r5
 cc 01                 cmpi.s8	r4, 0x1
 fd 44                 cmov.sge	r0, r4
 c4 00 05              ldi16	r4, 0x500
 f2 20                 add	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 f1 23                 mov	r4, r3
 f2 50                 sub	r4, r0
 f4 40                 stsp16	[sp+0x0], r4
 d4 04                 jmp8	0x4 <L4>
<L3>:
 f5 22                 cmp	r4, r2
 d9 aa                 brsge8	-0x56 <L1>
<L4>:
 f4 12                 ldsp16	r6, [sp+0x4]
 c1 07                 ldi8	r5, 0x7
 02                    mov	r4, r6
 91                    or	r4, r5
 f4 ac                 inc16	r4
 f5 22                 cmp	r4, r2
 f1 2e                 mov	r7, r2
 fd 3c                 cmov.slt	r7, r4
 f4 53                 stsp16	[sp+0x4], r7
 f5 03                 cmp	r0, r3
 d9 e8                 brsge8	-0x18 <L3>
 f4 13                 ldsp16	r7, [sp+0x4]
 2e                    sub	r7, r6
 07                    mov	r5, r7
 c7 ff ff              ldi16	r7, 0xffff
 fa 0d                 shl16v	r7, r5
 c5 ff ff              ldi16	r5, 0xffff
 ad                    xor	r7, r5
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 fa 0d                 shl16v	r7, r5
 fa 54                 lsl16i	r6, 0x4
 f0 05 80 0f           ldi16	r1, 0xf80
 f9 38                 and	r1, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 f4 01                 ldsp16	r5, [sp+0x0]
<L5>:
 ed c2 20              ld8u	r6, [r1+0]
 ab                    xor	r6, r7
 f0 6d c3              st8	[r1+], r6
 f4 b5                 dec16	r5
 f6 2d                 tst16	r5
 d1 f3                 brne8	-0xd <L5>
 f5 22                 cmp	r4, r2
 d3 bb                 brslt8	-0x45 <L4>
 e0 62 ff              jmp16	-158 <L1>

<Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ee                 adjsp	-0x12
 f4 53                 stsp16	[sp+0x4], r7
 f4 4a                 stsp16	[sp+0x2], r6
 f1 0d                 mov	r1, r5
 08                    mov	r6, r4
 f0 1f 1d              ldsp8u	r7, [sp+0x1d]
 f0 0d 40              cmpi.s8	r1, 0x40
 df 2c 02              brsge16	0x22c <L17>
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 de 26 02              brslt16	0x226 <L17>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 a4                 tst8	r4
 da 1f 02              breq16	0x21f <L17>
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 a4                 tst8	r4
 da 18 02              breq16	0x218 <L17>
 a5                    xor	r5, r5
 f4 08                 ldsp16	r4, [sp+0x2]
 24                    sub	r5, r4
 36                    cmp	r5, r6
 df 10 02              brsge16	0x210 <L17>
 a5                    xor	r5, r5
 f4 10                 ldsp16	r4, [sp+0x4]
 24                    sub	r5, r4
 f5 25                 cmp	r5, r1
 df 07 02              brsge16	0x207 <L17>
 f4 a7                 tst8	r7
 f4 72                 stsp16	[sp+0xc], r6
 f4 6b                 stsp16	[sp+0xa], r7
 d0 0f                 breq8	0xf <L0>
 cf 01                 cmpi.s8	r7, 0x1
 d1 16                 brne8	0x16 <L1>
 02                    mov	r4, r6
 f1 25                 mov	r5, r1
 f4 0a                 ldsp16	r6, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 77                 jmp8	0x77 <L5>
<L0>:
 02                    mov	r4, r6
 f1 25                 mov	r5, r1
 f4 0a                 ldsp16	r6, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 6c                 jmp8	0x6c <L5>
<L1>:
 f6 29                 tst16	r1
 d3 68                 brslt8	0x68 <L5>
 f4 32                 ldsp16	r6, [sp+0xc]
 06                    mov	r5, r6
 f4 08                 ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 f0 03 80              ldi8	r3, 0x80
 f5 27                 cmp	r5, r3
 fd 1d                 cmov.slt	r3, r5
 ce 01                 cmpi.s8	r6, 0x1
 f2 30                 sub	r0, r0
 fd 46                 cmov.sge	r0, r6
 c4 00 05              ldi16	r4, 0x500
 f2 20                 add	r4, r0
 f4 60                 stsp16	[sp+0x8], r4
 f1 23                 mov	r4, r3
 f2 50                 sub	r4, r0
 f4 78                 stsp16	[sp+0xe], r4
 f1 25                 mov	r5, r1
 d4 06                 jmp8	0x6 <L3>
<L2>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 21                 cmp	r4, r1
 d9 3e                 brsge8	0x3e <L5>
<L3>:
 09                    mov	r6, r5
 0e                    mov	r7, r6
 c0 07                 ldi8	r4, 0x7
 9c                    or	r7, r4
 f5 2d                 cmp	r7, r1
 f1 25                 mov	r5, r1
 f4 43                 stsp16	[sp+0x0], r7
 fd 2f                 cmov.slt	r5, r7
 f4 ad                 inc16	r5
 f5 03                 cmp	r0, r3
 d9 e7                 brsge8	-0x19 <L2>
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f4 59                 stsp16	[sp+0x6], r5
 c5 ff ff              ldi16	r5, 0xffff
 01                    mov	r4, r5
 fa 03                 shl16v	r4, r7
 a1                    xor	r4, r5
 0e                    mov	r7, r6
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 fa 03                 shl16v	r4, r7
 fa 54                 lsl16i	r6, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 89                    and	r6, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 19                    add	r6, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 32 0e              ldsp16	r2, [sp+0xe]
<L4>:
 4e                    ld8u	r7, [r6]
 ac                    xor	r7, r4
 f6 17                 st8	[r6+], r7
 f4 b2                 dec16	r2
 f6 2a                 tst16	r2
 d1 f6                 brne8	-0xa <L4>
 d4 bc                 jmp8	-0x44 <L2>
<L5>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 02                 cmpi.s8	r4, 0x2
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 2a                 ldsp16	r6, [sp+0xa]
 dc 6e 01              brult16	0x16e <L17>
 f1 11                 mov	r2, r1
 f4 10                 ldsp16	r4, [sp+0x4]
 f2 14                 add	r2, r4
 f4 b2                 dec16	r2
 f4 a6                 tst8	r6
 d0 10                 breq8	0x10 <L6>
 ce 01                 cmpi.s8	r6, 0x1
 d1 17                 brne8	0x17 <L7>
 01                    mov	r4, r5
 f1 26                 mov	r5, r2
 f4 0a                 ldsp16	r6, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 80 00              jmp16	128 <L11>
<L6>:
 01                    mov	r4, r5
 f1 26                 mov	r5, r2
 f4 0a                 ldsp16	r6, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 75                 jmp8	0x75 <L11>
<L7>:
 f0 0e 40              cmpi.s8	r2, 0x40
 d8 70                 bruge8	0x70 <L11>
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f1 24                 mov	r5, r0
 f4 08                 ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 c2 80                 ldi8	r6, 0x80
 36                    cmp	r5, r6
 fd 35                 cmov.slt	r6, r5
 f0 0c 01              cmpi.s8	r0, 0x1
 af                    xor	r7, r7
 fd 78                 cmov.sge	r7, r0
 c4 00 05              ldi16	r4, 0x500
 13                    add	r4, r7
 f4 78                 stsp16	[sp+0xe], r4
 f4 62                 stsp16	[sp+0x8], r6
 02                    mov	r4, r6
 23                    sub	r4, r7
 f0 3c 10              stsp16	[sp+0x10], r4
 f1 22                 mov	r4, r2
 f4 40                 stsp16	[sp+0x0], r4
 d4 06                 jmp8	0x6 <L9>
<L8>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 22                 cmp	r4, r2
 d9 44                 brsge8	0x44 <L11>
<L9>:
 f4 01                 ldsp16	r5, [sp+0x0]
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f5 2a                 cmp	r6, r2
 f1 22                 mov	r4, r2
 f4 5a                 stsp16	[sp+0x6], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 40                 stsp16	[sp+0x0], r4
 f4 20                 ldsp16	r4, [sp+0x8]
 3c                    cmp	r7, r4
 d9 e3                 brsge8	-0x1d <L8>
 f4 00                 ldsp16	r4, [sp+0x0]
 21                    sub	r4, r5
 f1 07                 mov	r0, r7
 0c                    mov	r7, r4
 c4 ff ff              ldi16	r4, 0xffff
 08                    mov	r6, r4
 fa 0b                 shl16v	r6, r7
 a8                    xor	r6, r4
 01                    mov	r4, r5
 c3 07                 ldi8	r7, 0x7
 83                    and	r4, r7
 f1 2c                 mov	r7, r0
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 84                    and	r5, r4
 f4 38                 ldsp16	r4, [sp+0xe]
 14                    add	r5, r4
 f0 33 10              ldsp16	r3, [sp+0x10]
<L10>:
 41                    ld8u	r4, [r5]
 a2                    xor	r4, r6
 f6 0c                 st8	[r5+], r4
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 d1 f6                 brne8	-0xa <L10>
 d4 b6                 jmp8	-0x4a <L8>
<L11>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 02                 cmpi.s8	r4, 0x2
 f4 31                 ldsp16	r5, [sp+0xc]
 f0 00 7f              ldi8	r0, 0x7f
 f4 2b                 ldsp16	r7, [sp+0xa]
 da c4 00              breq16	0xc4 <L17>
 f4 10                 ldsp16	r4, [sp+0x4]
 c8 fe                 addi.s8	r4, -0x2
 f4 50                 stsp16	[sp+0x4], r4
 f1 29                 mov	r6, r1
 f4 ae                 inc16	r6
 f4 a7                 tst8	r7
 f4 42                 stsp16	[sp+0x0], r6
 d0 10                 breq8	0x10 <L12>
 cf 01                 cmpi.s8	r7, 0x1
 d1 42                 brne8	0x42 <L14>
 f4 13                 ldsp16	r7, [sp+0x4]
 f1 77                 zext8	r7
 01                    mov	r4, r5
 06                    mov	r5, r6
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 0a                 jmp8	0xa <L13>
<L12>:
 f4 13                 ldsp16	r7, [sp+0x4]
 f1 77                 zext8	r7
 01                    mov	r4, r5
 06                    mov	r5, r6
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
<L13>:
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 02                 cmpi.s8	r4, 0x2
 f0 32 0c              ldsp16	r2, [sp+0xc]
 af                    xor	r7, r7
 c1 7f                 ldi8	r5, 0x7f
 f4 2a                 ldsp16	r6, [sp+0xa]
 dc 8b 00              brult16	0x8b <L17>
 f4 08                 ldsp16	r4, [sp+0x2]
 f2 14                 add	r2, r4
 f4 b2                 dec16	r2
 f4 a6                 tst8	r6
 d0 75                 breq8	0x75 <L16>
 ce 01                 cmpi.s8	r6, 0x1
 db 83 00              brne16	0x83 <L18>
 f4 13                 ldsp16	r7, [sp+0x4]
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 f4 01                 ldsp16	r5, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 6e                 jmp8	0x6e <L17>
<L14>:
 f5 05                 cmp	r0, r5
 d2 d0                 brult8	-0x30 <L13>
 f0 0d 3f              cmpi.s8	r1, 0x3f
 d9 cb                 brsge8	-0x35 <L13>
 f4 11                 ldsp16	r5, [sp+0x4]
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f5 0c                 cmp	r1, r4
 d3 c1                 brslt8	-0x3f <L13>
 f4 02                 ldsp16	r6, [sp+0x0]
 ce 01                 cmpi.s8	r6, 0x1
 a0                    xor	r4, r4
 fd 66                 cmov.sge	r4, r6
 16                    add	r5, r6
 f0 02 40              ldi8	r2, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fd 15                 cmov.slt	r2, r5
 f5 22                 cmp	r4, r2
 d9 ae                 brsge8	-0x52 <L13>
 c6 00 05              ldi16	r6, 0x500
 f4 31                 ldsp16	r5, [sp+0xc]
 19                    add	r6, r5
 f4 5a                 stsp16	[sp+0x6], r6
 f0 00 07              ldi8	r0, 0x7
<L15>:
 08                    mov	r6, r4
 f9 c1                 or	r6, r0
 f4 ae                 inc16	r6
 f5 2a                 cmp	r6, r2
 f1 1a                 mov	r3, r2
 fd 1e                 cmov.slt	r3, r6
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 c7 ff ff              ldi16	r7, 0xffff
 fa 0d                 shl16v	r7, r5
 c5 ff ff              ldi16	r5, 0xffff
 ad                    xor	r7, r5
 04                    mov	r5, r4
 f9 a0                 and	r5, r0
 fa 0d                 shl16v	r7, r5
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 a7                    xor	r5, r7
 51                    st8	[r4], r5
 f5 2a                 cmp	r6, r2
 f1 23                 mov	r4, r3
 d3 d2                 brslt8	-0x2e <L15>
 e0 72 ff              jmp16	-142 <L13>
<L16>:
 f4 13                 ldsp16	r7, [sp+0x4]
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 f4 01                 ldsp16	r5, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
<L17>:
 d6 12                 adjsp	0x12
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L18>:
 f0 0d 3f              cmpi.s8	r1, 0x3f
 d9 f4                 brsge8	-0xc <L17>
 f5 26                 cmp	r5, r2
 d2 f0                 brult8	-0x10 <L17>
 f4 11                 ldsp16	r5, [sp+0x4]
 f1 75                 zext8	r5
 0b                    mov	r6, r7
 29                    sub	r6, r5
 f5 0e                 cmp	r1, r6
 d3 e6                 brslt8	-0x1a <L17>
 f4 02                 ldsp16	r6, [sp+0x0]
 ce 01                 cmpi.s8	r6, 0x1
 fd 7e                 cmov.sge	r7, r6
 16                    add	r5, r6
 f0 00 40              ldi8	r0, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 d9 d4                 brsge8	-0x2c <L17>
 c5 00 05              ldi16	r5, 0x500
 f2 15                 add	r2, r5
<L19>:
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 f1 1c                 mov	r3, r4
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 24                 cmp	r5, r0
 f1 08                 mov	r1, r0
 fd 0d                 cmov.slt	r1, r5
 f1 29                 mov	r6, r1
 2b                    sub	r6, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 02                 shl16v	r4, r6
 c6 ff ff              ldi16	r6, 0xffff
 a2                    xor	r4, r6
 0b                    mov	r6, r7
 f9 cc                 and	r6, r3
 fa 02                 shl16v	r4, r6
 fa 64                 lsl16i	r7, 0x4
 c6 80 0f              ldi16	r6, 0xf80
 8e                    and	r7, r6
 f2 2e                 add	r7, r2
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 5e                    st8	[r7], r6
 f5 24                 cmp	r5, r0
 f1 2d                 mov	r7, r1
 d3 d0                 brslt8	-0x30 <L19>
 d4 9d                 jmp8	-0x63 <L17>
 00                    nop

<Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 da                 adjsp	-0x26
 f4 4b                 stsp16	[sp+0x2], r7
 f4 41                 stsp16	[sp+0x0], r5
 f4 52                 stsp16	[sp+0x4], r6
 06                    mov	r5, r6
 f4 58                 stsp16	[sp+0x6], r4
 84                    and	r5, r4
 f0 19 31              ldsp8u	r1, [sp+0x31]
 f6 2d                 tst16	r5
 d3 29                 brslt8	0x29 <L0>
 f0 03 7f              ldi8	r3, 0x7f
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 1c                 cmp	r3, r4
 f8 25                 cset.slt	r5
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 1c                 cmp	r3, r4
 f8 24                 cset.slt	r4
 81                    and	r4, r5
 f4 a4                 tst8	r4
 d1 15                 brne8	0x15 <L0>
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 00                 ldsp16	r4, [sp+0x0]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 d3 0c                 brslt8	0xc <L0>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 40                 cmpi.s8	r4, 0x40
 d3 0d                 brslt8	0xd <L1>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d3 07                 brslt8	0x7 <L1>
<L0>:
 d6 26                 adjsp	0x26
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L1>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 14                 mov	r2, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 f2 45                 sub	r2, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 31                    cmp	r4, r5
 fd 16                 cmov.slt	r2, r6
 c6 ff ff              ldi16	r6, 0xffff
 f0 00 01              ldi8	r0, 0x1
 34                    cmp	r5, r4
 02                    mov	r4, r6
 fd 20                 cmov.slt	r4, r0
 f4 70                 stsp16	[sp+0xc], r4
 f4 0a                 ldsp16	r6, [sp+0x2]
 02                    mov	r4, r6
 f4 01                 ldsp16	r5, [sp+0x0]
 21                    sub	r4, r5
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 39                    cmp	r6, r5
 fd 27                 cmov.slt	r4, r7
 36                    cmp	r5, r6
 c5 ff ff              ldi16	r5, 0xffff
 fd 28                 cmov.slt	r5, r0
 f4 69                 stsp16	[sp+0xa], r5
 f0 0d 03              cmpi.s8	r1, 0x3
 fc 48                 cmov.uge	r1, r0
 f1 04                 mov	r0, r4
 f5 10                 cmp	r2, r0
 aa                    xor	r6, r6
 f0 39 10              stsp16	[sp+0x10], r1
 f0 3a 0e              stsp16	[sp+0xe], r2
 f0 38 12              stsp16	[sp+0x12], r0
 dd f6 00              bruge16	0xf6 <L10>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 01                 cmpi.s8	r4, 0x1
 06                    mov	r5, r6
 fd 6c                 cmov.sge	r5, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 01                 cmpi.s8	r4, 0x1
 fd 74                 cmov.sge	r6, r4
 f0 01 3f              ldi8	r1, 0x3f
 ce 3f                 cmpi.s8	r6, 0x3f
 f1 2d                 mov	r7, r1
 fd 3e                 cmov.slt	r7, r6
 cd 3f                 cmpi.s8	r5, 0x3f
 fd 0d                 cmov.slt	r1, r5
 f6 2a                 tst16	r2
 da 06 01              breq16	0x106 <L11>
 f1 10                 mov	r2, r0
 f4 8a                 lsr16.1	r2
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 0c                 cmp	r1, r4
 f4 63                 stsp16	[sp+0x8], r7
 db 4c 01              brne16	0x14c <L13>
 f0 30 06              ldsp16	r0, [sp+0x6]
 f5 0f                 cmp	r1, r7
 da 86 01              breq16	0x186 <L14>
<L2>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 36 12              ldsp16	r6, [sp+0x12]
 29                    sub	r6, r5
 f1 21                 mov	r4, r1
 f1 1c                 mov	r3, r4
 f0 3e 12              stsp16	[sp+0x12], r6
 d4 0b                 jmp8	0xb <L5>
<L3>:
 f2 15                 add	r2, r5
<L4>:
 f4 23                 ldsp16	r7, [sp+0x8]
 f5 1f                 cmp	r3, r7
 f1 23                 mov	r4, r3
 da 70 01              breq16	0x170 <L15>
<L5>:
 f5 16                 cmp	r2, r6
 f4 2b                 ldsp16	r7, [sp+0xa]
 f2 1f                 add	r3, r7
 d2 ed                 brult8	-0x13 <L3>
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 0a                 ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 04                    mov	r5, r4
 fd 29                 cmov.slt	r5, r1
 f1 2d                 mov	r7, r1
 2c                    sub	r7, r4
 f2 51                 sub	r4, r1
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 f0 34 10              ldsp16	r4, [sp+0x10]
 f4 a4                 tst8	r4
 f0 38 06              stsp16	[sp+0x6], r0
 d0 10                 breq8	0x10 <L6>
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 24                 brne8	0x24 <L8>
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 08                 jmp8	0x8 <L7>
<L6>:
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
<L7>:
 f0 36 12              ldsp16	r6, [sp+0x12]
 f2 46                 sub	r2, r6
 f4 30                 ldsp16	r4, [sp+0xc]
 f0 30 06              ldsp16	r0, [sp+0x6]
 f2 04                 add	r0, r4
 f1 0b                 mov	r1, r3
 f4 39                 ldsp16	r5, [sp+0xe]
 d4 aa                 jmp8	-0x56 <L4>
<L8>:
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 e8                 brult8	-0x18 <L7>
 cd 40                 cmpi.s8	r5, 0x40
 d9 e4                 brsge8	-0x1c <L7>
 f1 77                 zext8	r7
 a0                    xor	r4, r4
 23                    sub	r4, r7
 31                    cmp	r4, r5
 d9 dd                 brsge8	-0x23 <L7>
 cd 01                 cmpi.s8	r5, 0x1
 aa                    xor	r6, r6
 fd 75                 cmov.sge	r6, r5
 1d                    add	r7, r5
 f0 01 40              ldi8	r1, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 fd 0f                 cmov.slt	r1, r7
 f5 29                 cmp	r6, r1
 d9 cc                 brsge8	-0x34 <L7>
 f4 19                 ldsp16	r5, [sp+0x6]
 c4 00 05              ldi16	r4, 0x500
 14                    add	r5, r4
 f4 51                 stsp16	[sp+0x4], r5
<L9>:
 c0 07                 ldi8	r4, 0x7
 0e                    mov	r7, r6
 9c                    or	r7, r4
 f4 af                 inc16	r7
 f5 2d                 cmp	r7, r1
 f1 01                 mov	r0, r1
 fd 07                 cmov.slt	r0, r7
 f1 20                 mov	r4, r0
 22                    sub	r4, r6
 c5 ff ff              ldi16	r5, 0xffff
 fa 04                 shl16v	r5, r4
 c4 ff ff              ldi16	r4, 0xffff
 a4                    xor	r5, r4
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 fa 04                 shl16v	r5, r4
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 82                    and	r4, r6
 f4 12                 ldsp16	r6, [sp+0x4]
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 a9                    xor	r6, r5
 52                    st8	[r4], r6
 f5 2d                 cmp	r7, r1
 f1 28                 mov	r6, r0
 d3 d1                 brslt8	-0x2f <L9>
 d4 93                 jmp8	-0x6d <L7>
<L10>:
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 06                    mov	r5, r6
 fd 6c                 cmov.sge	r5, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 01                 cmpi.s8	r4, 0x1
 fd 74                 cmov.sge	r6, r4
 ce 7f                 cmpi.s8	r6, 0x7f
 f1 2f                 mov	r7, r3
 fd 3e                 cmov.slt	r7, r6
 cd 7f                 cmpi.s8	r5, 0x7f
 fd 1d                 cmov.slt	r3, r5
 f6 28                 tst16	r0
 d0 3c                 breq8	0x3c <L12>
 f1 2a                 mov	r6, r2
 f4 8e                 lsr16.1	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 1c                 cmp	r3, r4
 f0 3f 16              stsp16	[sp+0x16], r7
 db ce 00              brne16	0xce <L18>
 f0 32 00              ldsp16	r2, [sp+0x0]
 e0 08 01              jmp16	264 <L19>
<L11>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 07                    mov	r5, r7
 fd 29                 cmov.slt	r5, r1
 03                    mov	r4, r7
 f1 2d                 mov	r7, r1
 2c                    sub	r7, r4
 f2 51                 sub	r4, r1
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 f0 34 10              ldsp16	r4, [sp+0x10]
 f4 a4                 tst8	r4
 da 08 03              breq16	0x308 <L40>
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 db 1b 03              brne16	0x31b <L44>
 f1 77                 zext8	r7
 f4 18                 ldsp16	r4, [sp+0x6]
 e0 99 00              jmp16	153 <L17>
<L12>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 11                 ldsp16	r5, [sp+0x4]
 31                    cmp	r4, r5
 f1 17                 mov	r2, r7
 fd 13                 cmov.slt	r2, r3
 f1 03                 mov	r0, r3
 f2 37                 sub	r0, r7
 f2 5f                 sub	r7, r3
 fd 07                 cmov.slt	r0, r7
 f4 a8                 inc16	r0
 f4 a1                 tst8	r1
 da ed 02              breq16	0x2ed <L42>
 f1 71                 zext8	r1
 f0 0d 01              cmpi.s8	r1, 0x1
 db 4b 03              brne16	0x34b <L46>
 f1 28                 mov	r6, r0
 f1 76                 zext8	r6
 f1 22                 mov	r4, r2
 f4 01                 ldsp16	r5, [sp+0x0]
 e0 da 01              jmp16	474 <L31>
<L13>:
 f4 00                 ldsp16	r4, [sp+0x0]
 08                    mov	r6, r4
 f2 59                 sub	r6, r1
 f1 25                 mov	r5, r1
 24                    sub	r5, r4
 f4 0b                 ldsp16	r7, [sp+0x2]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 f0 33 06              ldsp16	r3, [sp+0x6]
 02                    mov	r4, r6
 f4 39                 ldsp16	r5, [sp+0xe]
 e1 d6 2c              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 24              leasp	r6, 0x24
 f4 42                 stsp16	[sp+0x0], r6
 f1 2a                 mov	r6, r2
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 28                 mov	r6, r0
 e1 63 2d              call16	__avm_udivmodsi4
 f4 2b                 ldsp16	r7, [sp+0xa]
 d6 02                 adjsp	0x2
 f2 30                 sub	r0, r0
 f2 34                 sub	r0, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 f5 1d                 cmp	r3, r5
 fd 04                 cmov.slt	r0, r4
 f2 03                 add	r0, r3
 f0 03 7f              ldi8	r3, 0x7f
 f0 32 22              ldsp16	r2, [sp+0x22]
 f5 0f                 cmp	r1, r7
 db 7a fe              brne16	-0x186 <L2>
<L14>:
 f1 2d                 mov	r7, r1
 d4 03                 jmp8	0x3 <L16>
<L15>:
 f0 03 7f              ldi8	r3, 0x7f
<L16>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 07                    mov	r5, r7
 fd 29                 cmov.slt	r5, r1
 03                    mov	r4, r7
 f1 2d                 mov	r7, r1
 2c                    sub	r7, r4
 f2 51                 sub	r4, r1
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 f0 34 10              ldsp16	r4, [sp+0x10]
 f4 a4                 tst8	r4
 da 7e 01              breq16	0x17e <L32>
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 db 86 01              brne16	0x186 <L34>
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
<L17>:
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 ca fd              jmp16	-566 <L0>
<L18>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f0 3e 18              stsp16	[sp+0x18], r6
 08                    mov	r6, r4
 f2 5b                 sub	r6, r3
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 f4 13                 ldsp16	r7, [sp+0x4]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 f1 20                 mov	r4, r0
 f0 30 00              ldsp16	r0, [sp+0x0]
 06                    mov	r5, r6
 e1 5e 2c              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 20              leasp	r6, 0x20
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 ea 2c              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f2 42                 sub	r2, r2
 f2 46                 sub	r2, r6
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 04                 cmp	r0, r4
 fd 16                 cmov.slt	r2, r6
 f2 10                 add	r2, r0
 f0 37 16              ldsp16	r7, [sp+0x16]
 f0 36 1e              ldsp16	r6, [sp+0x1e]
<L19>:
 f5 1f                 cmp	r3, r7
 f1 21                 mov	r4, r1
 f1 74                 zext8	r4
 f0 3c 1a              stsp16	[sp+0x1a], r4
 d1 05                 brne8	0x5 <L20>
 f1 2f                 mov	r7, r3
 e0 f4 00              jmp16	244 <L30>
<L20>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 34 12              ldsp16	r4, [sp+0x12]
 24                    sub	r5, r4
 f1 23                 mov	r4, r3
 f1 0c                 mov	r1, r4
 f4 79                 stsp16	[sp+0xe], r5
 d4 0e                 jmp8	0xe <L22>
<L21>:
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 04                 add	r0, r4
 f1 28                 mov	r6, r0
 f5 0f                 cmp	r1, r7
 f1 21                 mov	r4, r1
 da d5 00              breq16	0xd5 <L29>
<L22>:
 39                    cmp	r6, r5
 f1 06                 mov	r0, r6
 f4 32                 ldsp16	r6, [sp+0xc]
 f2 0e                 add	r1, r6
 d2 e9                 brult8	-0x17 <L21>
 f0 38 18              stsp16	[sp+0x18], r0
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 12                 ldsp16	r6, [sp+0x4]
 36                    cmp	r5, r6
 0c                    mov	r7, r4
 fd 3b                 cmov.slt	r7, r3
 f1 2b                 mov	r6, r3
 28                    sub	r6, r4
 f2 53                 sub	r4, r3
 fd 34                 cmov.slt	r6, r4
 f4 ae                 inc16	r6
 f0 34 10              ldsp16	r4, [sp+0x10]
 f4 a4                 tst8	r4
 d0 12                 breq8	0x12 <L23>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 01                 cmpi.s8	r4, 0x1
 d1 2b                 brne8	0x2b <L25>
 f1 76                 zext8	r6
 03                    mov	r4, r7
 f1 26                 mov	r5, r2
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 09                 jmp8	0x9 <L24>
<L23>:
 f1 76                 zext8	r6
 03                    mov	r4, r7
 f1 26                 mov	r5, r2
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
<L24>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 36 18              ldsp16	r6, [sp+0x18]
 29                    sub	r6, r5
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 14                 add	r2, r4
 f1 19                 mov	r3, r1
 f0 37 16              ldsp16	r7, [sp+0x16]
 f5 0f                 cmp	r1, r7
 f1 21                 mov	r4, r1
 d1 ac                 brne8	-0x54 <L22>
 d4 7f                 jmp8	0x7f <L29>
<L25>:
 f0 0e 40              cmpi.s8	r2, 0x40
 d9 e4                 brsge8	-0x1c <L24>
 c0 7f                 ldi8	r4, 0x7f
 33                    cmp	r4, r7
 d3 df                 brslt8	-0x21 <L24>
 f6 2a                 tst16	r2
 d3 db                 brslt8	-0x25 <L24>
 f1 76                 zext8	r6
 a0                    xor	r4, r4
 22                    sub	r4, r6
 33                    cmp	r4, r7
 d9 d4                 brsge8	-0x2c <L24>
 1b                    add	r6, r7
 c1 80                 ldi8	r5, 0x80
 39                    cmp	r6, r5
 fd 2e                 cmov.slt	r5, r6
 cf 01                 cmpi.s8	r7, 0x1
 f2 30                 sub	r0, r0
 fd 47                 cmov.sge	r0, r7
 f1 28                 mov	r6, r0
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 f0 3e 14              stsp16	[sp+0x14], r6
 f1 20                 mov	r4, r0
 f4 61                 stsp16	[sp+0x8], r5
 21                    sub	r4, r5
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f1 22                 mov	r4, r2
 f4 40                 stsp16	[sp+0x0], r4
 d4 06                 jmp8	0x6 <L27>
<L26>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 22                 cmp	r4, r2
 d9 ab                 brsge8	-0x55 <L24>
<L27>:
 f4 00                 ldsp16	r4, [sp+0x0]
 08                    mov	r6, r4
 c1 07                 ldi8	r5, 0x7
 99                    or	r6, r5
 f5 2a                 cmp	r6, r2
 f1 26                 mov	r5, r2
 f4 4a                 stsp16	[sp+0x2], r6
 fd 2e                 cmov.slt	r5, r6
 f4 ad                 inc16	r5
 f4 41                 stsp16	[sp+0x0], r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 05                 cmp	r0, r5
 d9 e2                 brsge8	-0x1e <L26>
 f4 01                 ldsp16	r5, [sp+0x0]
 24                    sub	r5, r4
 c7 ff ff              ldi16	r7, 0xffff
 0b                    mov	r6, r7
 fa 09                 shl16v	r6, r5
 ab                    xor	r6, r7
 0c                    mov	r7, r4
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 fa 0b                 shl16v	r6, r7
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f0 35 14              ldsp16	r5, [sp+0x14]
 11                    add	r4, r5
 f0 33 1c              ldsp16	r3, [sp+0x1c]
<L28>:
 4c                    ld8u	r7, [r4]
 ae                    xor	r7, r6
 f6 07                 st8	[r4+], r7
 f4 ab                 inc16	r3
 f6 2b                 tst16	r3
 d1 f6                 brne8	-0xa <L28>
 d4 b9                 jmp8	-0x47 <L26>
<L29>:
 f0 31 10              ldsp16	r1, [sp+0x10]
<L30>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 11                 ldsp16	r5, [sp+0x4]
 31                    cmp	r4, r5
 07                    mov	r5, r7
 fd 2b                 cmov.slt	r5, r3
 f1 2b                 mov	r6, r3
 2b                    sub	r6, r7
 f2 5f                 sub	r7, r3
 fd 37                 cmov.slt	r6, r7
 f4 ae                 inc16	r6
 f4 a1                 tst8	r1
 d0 1a                 breq8	0x1a <L33>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 01                 cmpi.s8	r4, 0x1
 d1 78                 brne8	0x78 <L36>
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f1 26                 mov	r5, r2
<L31>:
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 5e fc              jmp16	-930 <L0>
<L32>:
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 e0 eb 00              jmp16	235 <L41>
<L33>:
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f1 26                 mov	r5, r2
 e0 f2 00              jmp16	242 <L43>
<L34>:
 f5 18                 cmp	r3, r0
 f1 10                 mov	r2, r0
 dc 48 fc              brult16	-0x3b8 <L0>
 cd 40                 cmpi.s8	r5, 0x40
 df 43 fc              brsge16	-0x3bd <L0>
 f1 77                 zext8	r7
 a0                    xor	r4, r4
 23                    sub	r4, r7
 31                    cmp	r4, r5
 df 3b fc              brsge16	-0x3c5 <L0>
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 1d                    add	r7, r5
 f0 00 40              ldi8	r0, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 fd 07                 cmov.slt	r0, r7
 08                    mov	r6, r4
 f5 20                 cmp	r4, r0
 df 28 fc              brsge16	-0x3d8 <L0>
 c4 00 05              ldi16	r4, 0x500
 f2 14                 add	r2, r4
<L35>:
 c0 07                 ldi8	r4, 0x7
 06                    mov	r5, r6
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 24                 cmp	r5, r0
 f1 08                 mov	r1, r0
 fd 0d                 cmov.slt	r1, r5
 f1 21                 mov	r4, r1
 22                    sub	r4, r6
 c7 ff ff              ldi16	r7, 0xffff
 fa 0c                 shl16v	r7, r4
 c4 ff ff              ldi16	r4, 0xffff
 ac                    xor	r7, r4
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 fa 0c                 shl16v	r7, r4
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 82                    and	r4, r6
 f2 22                 add	r4, r2
 48                    ld8u	r6, [r4]
 ab                    xor	r6, r7
 52                    st8	[r4], r6
 f5 24                 cmp	r5, r0
 f1 29                 mov	r6, r1
 d3 d2                 brslt8	-0x2e <L35>
 e0 f2 fb              jmp16	-1038 <L0>
<L36>:
 f0 0e 40              cmpi.s8	r2, 0x40
 c0 7f                 ldi8	r4, 0x7f
 df ea fb              brsge16	-0x416 <L0>
 31                    cmp	r4, r5
 de e6 fb              brslt16	-0x41a <L0>
 f6 2a                 tst16	r2
 de e1 fb              brslt16	-0x41f <L0>
 f1 76                 zext8	r6
 a0                    xor	r4, r4
 22                    sub	r4, r6
 31                    cmp	r4, r5
 df d9 fb              brsge16	-0x427 <L0>
 19                    add	r6, r5
 f0 03 80              ldi8	r3, 0x80
 f5 2b                 cmp	r6, r3
 fd 1e                 cmov.slt	r3, r6
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 c5 00 05              ldi16	r5, 0x500
 14                    add	r5, r4
 f4 51                 stsp16	[sp+0x4], r5
 f4 58                 stsp16	[sp+0x6], r4
 f1 04                 mov	r0, r4
 f2 33                 sub	r0, r3
 f1 2a                 mov	r6, r2
 d4 07                 jmp8	0x7 <L38>
<L37>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 22                 cmp	r4, r2
 df b5 fb              brsge16	-0x44b <L0>
<L38>:
 0e                    mov	r7, r6
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 2a                 mov	r6, r2
 f4 41                 stsp16	[sp+0x0], r5
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 23                 cmp	r4, r3
 d9 e4                 brsge8	-0x1c <L37>
 02                    mov	r4, r6
 23                    sub	r4, r7
 f4 48                 stsp16	[sp+0x2], r4
 c4 ff ff              ldi16	r4, 0xffff
 f4 09                 ldsp16	r5, [sp+0x2]
 fa 01                 shl16v	r4, r5
 c5 ff ff              ldi16	r5, 0xffff
 a1                    xor	r4, r5
 07                    mov	r5, r7
 f4 4a                 stsp16	[sp+0x2], r6
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 1d                    add	r7, r5
 f1 08                 mov	r1, r0
<L39>:
 47                    ld8u	r5, [r7]
 a4                    xor	r5, r4
 f6 1d                 st8	[r7+], r5
 f4 a9                 inc16	r1
 f6 29                 tst16	r1
 d1 f6                 brne8	-0xa <L39>
 d4 b4                 jmp8	-0x4c <L37>
<L40>:
 f1 77                 zext8	r7
 f4 18                 ldsp16	r4, [sp+0x6]
<L41>:
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 65 fb              jmp16	-1179 <L0>
<L42>:
 f1 28                 mov	r6, r0
 f1 76                 zext8	r6
 f1 22                 mov	r4, r2
 f4 01                 ldsp16	r5, [sp+0x0]
<L43>:
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 56 fb              jmp16	-1194 <L0>
<L44>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 1c                 cmp	r3, r4
 dc 4f fb              brult16	-0x4b1 <L0>
 03                    mov	r4, r7
 f1 74                 zext8	r4
 aa                    xor	r6, r6
 28                    sub	r6, r4
 39                    cmp	r6, r5
 df 46 fb              brsge16	-0x4ba <L0>
 11                    add	r4, r5
 f0 00 40              ldi8	r0, 0x40
 cc 40                 cmpi.s8	r4, 0x40
 fc 04                 cmov.ult	r0, r4
 f4 a7                 tst8	r7
 da 39 fb              breq16	-0x4c7 <L0>
 c6 00 05              ldi16	r6, 0x500
 f4 18                 ldsp16	r4, [sp+0x6]
 12                    add	r4, r6
 f4 58                 stsp16	[sp+0x6], r4
<L45>:
 c0 07                 ldi8	r4, 0x7
 09                    mov	r6, r5
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 28                 cmp	r6, r0
 f1 08                 mov	r1, r0
 fd 0e                 cmov.slt	r1, r6
 f1 2d                 mov	r7, r1
 2d                    sub	r7, r5
 c4 ff ff              ldi16	r4, 0xffff
 fa 03                 shl16v	r4, r7
 c7 ff ff              ldi16	r7, 0xffff
 a3                    xor	r4, r7
 c3 07                 ldi8	r7, 0x7
 8d                    and	r7, r5
 fa 03                 shl16v	r4, r7
 fa 44                 lsl16i	r5, 0x4
 c7 80 0f              ldi16	r7, 0xf80
 8d                    and	r7, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 1d                    add	r7, r5
 47                    ld8u	r5, [r7]
 a4                    xor	r5, r4
 5d                    st8	[r7], r5
 f5 28                 cmp	r6, r0
 f1 25                 mov	r5, r1
 d3 d1                 brslt8	-0x2f <L45>
 e0 ff fa              jmp16	-1281 <L0>
<L46>:
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 40                 cmpi.s8	r4, 0x40
 df f8 fa              brsge16	-0x508 <L0>
 f4 00                 ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 de f1 fa              brslt16	-0x50f <L0>
 f1 20                 mov	r4, r0
 f1 74                 zext8	r4
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f5 26                 cmp	r5, r2
 df e6 fa              brsge16	-0x51a <L0>
 f2 22                 add	r4, r2
 c1 80                 ldi8	r5, 0x80
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 c4 00 05              ldi16	r4, 0x500
 f2 22                 add	r4, r2
 f4 48                 stsp16	[sp+0x2], r4
 f2 45                 sub	r2, r5
 f0 01 07              ldi8	r1, 0x7
 f4 02                 ldsp16	r6, [sp+0x0]
 d4 08                 jmp8	0x8 <L48>
<L47>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 df c7 fa              brsge16	-0x539 <L0>
<L48>:
 0e                    mov	r7, r6
 03                    mov	r4, r7
 f9 85                 or	r4, r1
 f4 02                 ldsp16	r6, [sp+0x0]
 32                    cmp	r4, r6
 f4 58                 stsp16	[sp+0x6], r4
 fd 34                 cmov.slt	r6, r4
 f4 ae                 inc16	r6
 f4 a0                 tst8	r0
 d0 e7                 breq8	-0x19 <L47>
 06                    mov	r5, r6
 27                    sub	r5, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 01                 shl16v	r4, r5
 c5 ff ff              ldi16	r5, 0xffff
 a1                    xor	r4, r5
 07                    mov	r5, r7
 f9 a4                 and	r5, r1
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 f0 07 80 0f           ldi16	r3, 0xf80
 f9 7c                 and	r3, r7
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 1d                 add	r3, r5
 f1 2e                 mov	r7, r2
<L49>:
 ed a6 20              ld8u	r5, [r3+0]
 a4                    xor	r5, r4
 f0 6d a7              st8	[r3+], r5
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f3                 brne8	-0xd <L49>
 d4 ba                 jmp8	-0x46 <L47>
 00                    nop

<Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fa                 adjsp	-0x6
 f1 07                 mov	r0, r7
 f1 0e                 mov	r1, r6
 f4 51                 stsp16	[sp+0x4], r5
 f4 48                 stsp16	[sp+0x2], r4
 f0 36 13              ldsp16	r6, [sp+0x13]
 f4 42                 stsp16	[sp+0x0], r6
 f0 33 11              ldsp16	r3, [sp+0x11]
 f0 1a 15              ldsp8u	r2, [sp+0x15]
 d6 ff                 adjsp	-0x1
 f0 2a 00              stsp8	[sp+0x0], r2
 f1 29                 mov	r6, r1
 e1 25 fa              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 2a 00              stsp8	[sp+0x0], r2
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f0 30 01              ldsp16	r0, [sp+0x1]
 f1 2c                 mov	r7, r0
 e1 10 fa              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 2a 00              stsp8	[sp+0x0], r2
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f4 0e                 ldsp16	r6, [sp+0x3]
 f4 17                 ldsp16	r7, [sp+0x5]
 e1 fe f9              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 06                 adjsp	0x6
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 d7                 adjsp	-0x29
 f4 4b                 stsp16	[sp+0x2], r7
 f1 1d                 mov	r3, r5
 f0 1a 35              ldsp8u	r2, [sp+0x35]
 f0 1d 34              ldsp8u	r5, [sp+0x34]
 c3 7f                 ldi8	r7, 0x7f
 f4 40                 stsp16	[sp+0x0], r4
 3c                    cmp	r7, r4
 de c4 00              brslt16	0xc4 <L1>
 f0 0f 40              cmpi.s8	r3, 0x40
 df be 00              brsge16	0xbe <L1>
 a0                    xor	r4, r4
 22                    sub	r4, r6
 f4 03                 ldsp16	r7, [sp+0x0]
 33                    cmp	r4, r7
 df b6 00              brsge16	0xb6 <L1>
 a0                    xor	r4, r4
 f4 0b                 ldsp16	r7, [sp+0x2]
 23                    sub	r4, r7
 f5 23                 cmp	r4, r3
 df ad 00              brsge16	0xad <L1>
 f1 03                 mov	r0, r3
 f4 08                 ldsp16	r4, [sp+0x2]
 f2 04                 add	r0, r4
 f0 0f 01              cmpi.s8	r3, 0x1
 a0                    xor	r4, r4
 fd 63                 cmov.sge	r4, r3
 f4 50                 stsp16	[sp+0x4], r4
 f0 31 00              ldsp16	r1, [sp+0x0]
 f0 0d 01              cmpi.s8	r1, 0x1
 a0                    xor	r4, r4
 fd 61                 cmov.sge	r4, r1
 f2 0e                 add	r1, r6
 c3 40                 ldi8	r7, 0x40
 f0 0c 40              cmpi.s8	r0, 0x40
 f0 38 14              stsp16	[sp+0x14], r0
 fd 38                 cmov.slt	r7, r0
 f0 00 80              ldi8	r0, 0x80
 f5 08                 cmp	r1, r0
 f0 3a 16              stsp16	[sp+0x16], r2
 f1 10                 mov	r2, r0
 f0 39 18              stsp16	[sp+0x18], r1
 fd 11                 cmov.slt	r2, r1
 f1 0e                 mov	r1, r6
 f5 22                 cmp	r4, r2
 c2 7f                 ldi8	r6, 0x7f
 f0 32 16              ldsp16	r2, [sp+0x16]
 d9 70                 brsge8	0x70 <L1>
 f4 10                 ldsp16	r4, [sp+0x4]
 33                    cmp	r4, r7
 d9 6b                 brsge8	0x6b <L1>
 f0 30 02              ldsp16	r0, [sp+0x2]
 f5 08                 cmp	r1, r0
 fc 01                 cmov.ult	r0, r1
 f4 88                 lsr16.1	r0
 f5 24                 cmp	r5, r0
 fc 05                 cmov.ult	r0, r5
 f4 a0                 tst8	r0
 d0 48                 breq8	0x48 <L0>
 f0 0d 02              cmpi.s8	r1, 0x2
 d0 43                 breq8	0x43 <L0>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 02                 cmpi.s8	r4, 0x2
 d0 3d                 breq8	0x3d <L0>
 f1 2c                 mov	r7, r0
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 10                    add	r4, r4
 f4 78                 stsp16	[sp+0xe], r4
 f2 3c                 sub	r1, r4
 f1 23                 mov	r4, r3
 13                    add	r4, r7
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 6b                 stsp16	[sp+0xa], r7
 17                    add	r5, r7
 f4 a2                 tst8	r2
 f0 3d 12              stsp16	[sp+0x12], r5
 f4 70                 stsp16	[sp+0xc], r4
 f0 3b 1a              stsp16	[sp+0x1a], r3
 d0 37                 breq8	0x37 <L2>
 f0 0e 01              cmpi.s8	r2, 0x1
 d1 4c                 brne8	0x4c <L3>
 f1 29                 mov	r6, r1
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f1 15                 mov	r2, r5
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 f1 22                 mov	r4, r2
 f0 37 14              ldsp16	r7, [sp+0x14]
 f4 b7                 dec16	r7
 f0 33 18              ldsp16	r3, [sp+0x18]
 d4 55                 jmp8	0x55 <L5>
<L0>:
 d6 ff                 adjsp	-0x1
 f0 2a 00              stsp8	[sp+0x0], r2
 f4 04                 ldsp16	r4, [sp+0x1]
 f1 27                 mov	r5, r3
 f1 29                 mov	r6, r1
 f4 0f                 ldsp16	r7, [sp+0x3]
 e1 74 f6              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
<L1>:
 d6 29                 adjsp	0x29
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L2>:
 f1 29                 mov	r6, r1
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f1 15                 mov	r2, r5
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f1 22                 mov	r4, r2
 f0 37 14              ldsp16	r7, [sp+0x14]
 f4 b7                 dec16	r7
 f0 33 18              ldsp16	r3, [sp+0x18]
 e0 d5 00              jmp16	213 <L12>
<L3>:
 f0 38 27              stsp16	[sp+0x27], r0
 39                    cmp	r6, r5
 d9 44                 brsge8	0x44 <L7>
<L4>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 0c                    mov	r7, r4
 f4 b7                 dec16	r7
 f0 35 16              ldsp16	r5, [sp+0x16]
 f4 a5                 tst8	r5
 da b8 00              breq16	0xb8 <L11>
 cd 01                 cmpi.s8	r5, 0x1
 db 8c 01              brne16	0x18c <L17>
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 30 27              ldsp16	r0, [sp+0x27]
 f0 34 12              ldsp16	r4, [sp+0x12]
<L5>:
 f1 29                 mov	r6, r1
 f1 76                 zext8	r6
 07                    mov	r5, r7
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 f4 38                 ldsp16	r4, [sp+0xe]
 f4 09                 ldsp16	r5, [sp+0x2]
 24                    sub	r5, r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 32 16              ldsp16	r2, [sp+0x16]
<L6>:
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 0b                 ldsp16	r7, [sp+0x2]
 f1 77                 zext8	r7
 c2 01                 ldi8	r6, 0x1
 f4 00                 ldsp16	r4, [sp+0x0]
 d7 27                 sys	draw_filled_rect_white
 f1 23                 mov	r4, r3
 f4 b4                 dec16	r4
 d7 27                 sys	draw_filled_rect_white
 e0 b0 00              jmp16	176 <L14>
<L7>:
 f6 2b                 tst16	r3
 d3 b8                 brslt8	-0x48 <L4>
 f1 21                 mov	r4, r1
 f1 74                 zext8	r4
 af                    xor	r7, r7
 2c                    sub	r7, r4
 f0 35 12              ldsp16	r5, [sp+0x12]
 3d                    cmp	r7, r5
 d9 ac                 brsge8	-0x54 <L4>
 f0 35 12              ldsp16	r5, [sp+0x12]
 11                    add	r4, r5
 c3 80                 ldi8	r7, 0x80
 33                    cmp	r4, r7
 fd 3c                 cmov.slt	r7, r4
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 c5 00 05              ldi16	r5, 0x500
 14                    add	r5, r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f4 60                 stsp16	[sp+0x8], r4
 f1 17                 mov	r2, r7
 23                    sub	r4, r7
 f0 3c 25              stsp16	[sp+0x25], r4
 f1 27                 mov	r5, r3
 d4 08                 jmp8	0x8 <L9>
<L8>:
 f1 18                 mov	r3, r0
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 23                 cmp	r4, r3
 d9 83                 brsge8	-0x7d <L4>
<L9>:
 01                    mov	r4, r5
 0c                    mov	r7, r4
 c1 07                 ldi8	r5, 0x7
 9d                    or	r7, r5
 f5 2f                 cmp	r7, r3
 f1 03                 mov	r0, r3
 f1 27                 mov	r5, r3
 f4 53                 stsp16	[sp+0x4], r7
 fd 2f                 cmov.slt	r5, r7
 f4 ad                 inc16	r5
 f4 22                 ldsp16	r6, [sp+0x8]
 f5 2a                 cmp	r6, r2
 d9 e1                 brsge8	-0x1f <L8>
 09                    mov	r6, r5
 28                    sub	r6, r4
 f4 5a                 stsp16	[sp+0x6], r6
 c6 ff ff              ldi16	r6, 0xffff
 f4 1b                 ldsp16	r7, [sp+0x6]
 fa 0b                 shl16v	r6, r7
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 0c                    mov	r7, r4
 f4 59                 stsp16	[sp+0x6], r5
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 fa 0b                 shl16v	r6, r7
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f0 35 10              ldsp16	r5, [sp+0x10]
 11                    add	r4, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 33 25              ldsp16	r3, [sp+0x25]
<L10>:
 4c                    ld8u	r7, [r4]
 ae                    xor	r7, r6
 f6 07                 st8	[r4+], r7
 f4 ab                 inc16	r3
 f6 2b                 tst16	r3
 d1 f6                 brne8	-0xa <L10>
 d4 af                 jmp8	-0x51 <L8>
<L11>:
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 30 27              ldsp16	r0, [sp+0x27]
 f0 34 12              ldsp16	r4, [sp+0x12]
<L12>:
 f1 29                 mov	r6, r1
 f1 76                 zext8	r6
 07                    mov	r5, r7
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 38                 ldsp16	r4, [sp+0xe]
 f4 09                 ldsp16	r5, [sp+0x2]
 24                    sub	r5, r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 32 16              ldsp16	r2, [sp+0x16]
<L13>:
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 0b                 ldsp16	r7, [sp+0x2]
 f1 77                 zext8	r7
 c2 01                 ldi8	r6, 0x1
 f4 00                 ldsp16	r4, [sp+0x0]
 d7 28                 sys	draw_filled_rect_black
 f1 23                 mov	r4, r3
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
<L14>:
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 01                 cmpi.s8	r4, 0x1
 da de fe              breq16	-0x122 <L1>
 f0 0e 02              cmpi.s8	r2, 0x2
 d8 52                 bruge8	0x52 <L15>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 11                 cmpi.s8	r4, 0x11
 d8 4c                 bruge8	0x4c <L15>
 f1 20                 mov	r4, r0
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f0 30 14              ldsp16	r0, [sp+0x14]
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 34                 sub	r0, r4
 f0 31 18              ldsp16	r1, [sp+0x18]
 f2 3c                 sub	r1, r4
 f7 6f                 add32	q3, q3
 c4 b2 51              ldi16	r4, 0x51b2
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 c6 d4 51              ldi16	r6, 0x51d4
 c3 00                 ldi8	r7, 0x0
 f7 6e                 add32	q3, q2
 f0 0e 01              cmpi.s8	r2, 0x1
 d1 4d                 brne8	0x4d <L16>
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 f2 67                 mov32	q1, q3
 f4 03                 ldsp16	r7, [sp+0x0]
 03                    mov	r4, r7
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 d7 20                 sys	draw_sprite_self_masked
 f1 24                 mov	r5, r0
 03                    mov	r4, r7
 c2 02                 ldi8	r6, 0x2
 d7 20                 sys	draw_sprite_self_masked
 f1 21                 mov	r4, r1
 c2 03                 ldi8	r6, 0x3
 d7 20                 sys	draw_sprite_self_masked
 e0 87 fe              jmp16	-377 <L1>
<L15>:
 c6 ff ff              ldi16	r6, 0xffff
 f4 2b                 ldsp16	r7, [sp+0xa]
 ab                    xor	r6, r7
 f0 35 14              ldsp16	r5, [sp+0x14]
 16                    add	r5, r6
 f0 34 18              ldsp16	r4, [sp+0x18]
 12                    add	r4, r6
 f0 3d 23              stsp16	[sp+0x23], r5
 f0 3c 21              stsp16	[sp+0x21], r4
 f0 2a 20              stsp8	[sp+0x20], r2
 f4 30                 ldsp16	r4, [sp+0xc]
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 34 12              ldsp16	r4, [sp+0x12]
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 15 1c              leasp	r5, 0x1c
 03                    mov	r4, r7
 e1 b4 01              call16	_ZN15arduboy2_shapes11walk_cornerIZN12Arduboy2Base13drawRoundRectEiihhhhE3$_0ZNS1_13drawRoundRectEiihhhhE3$_1EEvhT_T0_
 e0 5b fe              jmp16	-421 <L1>
<L16>:
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 f2 67                 mov32	q1, q3
 f4 03                 ldsp16	r7, [sp+0x0]
 03                    mov	r4, r7
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 d7 21                 sys	draw_sprite_erase
 f1 24                 mov	r5, r0
 03                    mov	r4, r7
 c2 02                 ldi8	r6, 0x2
 d7 21                 sys	draw_sprite_erase
 f1 21                 mov	r4, r1
 c2 03                 ldi8	r6, 0x3
 d7 21                 sys	draw_sprite_erase
 e0 3a fe              jmp16	-454 <L1>
<L17>:
 cc 41                 cmpi.s8	r4, 0x41
 df 86 00              brsge16	0x86 <L21>
 f0 34 12              ldsp16	r4, [sp+0x12]
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 d3 7e                 brslt8	0x7e <L21>
 f0 34 14              ldsp16	r4, [sp+0x14]
 cc 01                 cmpi.s8	r4, 0x1
 d3 77                 brslt8	0x77 <L21>
 f1 71                 zext8	r1
 a0                    xor	r4, r4
 f2 51                 sub	r4, r1
 f0 35 12              ldsp16	r5, [sp+0x12]
 31                    cmp	r4, r5
 d9 6c                 brsge8	0x6c <L21>
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 0c                 add	r1, r4
 c1 80                 ldi8	r5, 0x80
 f4 5b                 stsp16	[sp+0x6], r7
 0d                    mov	r7, r5
 f5 0f                 cmp	r1, r7
 fd 39                 cmov.slt	r7, r1
 cc 01                 cmpi.s8	r4, 0x1
 a5                    xor	r5, r5
 fd 6c                 cmov.sge	r5, r4
 c4 00 05              ldi16	r4, 0x500
 11                    add	r4, r5
 f0 3c 10              stsp16	[sp+0x10], r4
 f1 15                 mov	r2, r5
 f1 07                 mov	r0, r7
 27                    sub	r5, r7
 f0 3d 25              stsp16	[sp+0x25], r5
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 50                 stsp16	[sp+0x4], r4
 d4 07                 jmp8	0x7 <L19>
<L18>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 21                 ldsp16	r5, [sp+0x8]
 34                    cmp	r5, r4
 d9 3d                 brsge8	0x3d <L21>
<L19>:
 04                    mov	r5, r4
 f4 13                 ldsp16	r7, [sp+0x4]
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 39                    cmp	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 fd 2e                 cmov.slt	r5, r6
 f4 ad                 inc16	r5
 f4 51                 stsp16	[sp+0x4], r5
 f5 10                 cmp	r2, r0
 d9 e5                 brsge8	-0x1b <L18>
 f4 11                 ldsp16	r5, [sp+0x4]
 27                    sub	r5, r7
 c6 ff ff              ldi16	r6, 0xffff
 02                    mov	r4, r6
 fa 09                 shl16v	r6, r5
 a8                    xor	r6, r4
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 84                    and	r5, r4
 fa 09                 shl16v	r6, r5
 fa 64                 lsl16i	r7, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 8c                    and	r7, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 1c                    add	r7, r4
 f0 33 25              ldsp16	r3, [sp+0x25]
<L20>:
 47                    ld8u	r5, [r7]
 a6                    xor	r5, r6
 f6 1d                 st8	[r7+], r5
 f4 ab                 inc16	r3
 f6 2b                 tst16	r3
 d1 f6                 brne8	-0xa <L20>
 d4 bc                 jmp8	-0x44 <L18>
<L21>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 39                 ldsp16	r5, [sp+0xe]
 21                    sub	r4, r5
 f4 48                 stsp16	[sp+0x2], r4
 f0 32 16              ldsp16	r2, [sp+0x16]
 f4 a2                 tst8	r2
 d0 0e                 breq8	0xe <L22>
 f0 0e 01              cmpi.s8	r2, 0x1
 d1 12                 brne8	0x12 <L23>
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 30 27              ldsp16	r0, [sp+0x27]
 e0 e9 fd              jmp16	-535 <L6>
<L22>:
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 30 27              ldsp16	r0, [sp+0x27]
 e0 93 fe              jmp16	-365 <L13>
<L23>:
 f4 00                 ldsp16	r4, [sp+0x0]
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 d2 5d                 brult8	0x5d <L25>
 f4 30                 ldsp16	r4, [sp+0xc]
 cc 40                 cmpi.s8	r4, 0x40
 d9 57                 brsge8	0x57 <L25>
 f4 0a                 ldsp16	r6, [sp+0x2]
 f1 76                 zext8	r6
 a0                    xor	r4, r4
 22                    sub	r4, r6
 f4 31                 ldsp16	r5, [sp+0xc]
 31                    cmp	r4, r5
 d9 4c                 brsge8	0x4c <L25>
 f4 31                 ldsp16	r5, [sp+0xc]
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 19                    add	r6, r5
 ce 40                 cmpi.s8	r6, 0x40
 f0 01 40              ldi8	r1, 0x40
 fd 0e                 cmov.slt	r1, r6
 f5 21                 cmp	r4, r1
 d9 39                 brsge8	0x39 <L25>
 c6 00 05              ldi16	r6, 0x500
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 f4 52                 stsp16	[sp+0x4], r6
 f0 00 07              ldi8	r0, 0x7
<L24>:
 0c                    mov	r7, r4
 f9 e1                 or	r7, r0
 f4 af                 inc16	r7
 f5 2d                 cmp	r7, r1
 f1 19                 mov	r3, r1
 fd 1f                 cmov.slt	r3, r7
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 c6 ff ff              ldi16	r6, 0xffff
 fa 09                 shl16v	r6, r5
 c5 ff ff              ldi16	r5, 0xffff
 a9                    xor	r6, r5
 04                    mov	r5, r4
 f9 a0                 and	r5, r0
 fa 09                 shl16v	r6, r5
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 a6                    xor	r5, r6
 51                    st8	[r4], r5
 f5 2d                 cmp	r7, r1
 f1 23                 mov	r4, r3
 d3 d2                 brslt8	-0x2e <L24>
<L25>:
 f0 33 18              ldsp16	r3, [sp+0x18]
 f4 b3                 dec16	r3
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 f0 30 27              ldsp16	r0, [sp+0x27]
 aa                    xor	r6, r6
 dc 31 fe              brult16	-0x1cf <L14>
 f4 30                 ldsp16	r4, [sp+0xc]
 cc 40                 cmpi.s8	r4, 0x40
 df 2a fe              brsge16	-0x1d6 <L14>
 f4 09                 ldsp16	r5, [sp+0x2]
 f1 75                 zext8	r5
 01                    mov	r4, r5
 29                    sub	r6, r5
 f0 30 27              ldsp16	r0, [sp+0x27]
 f4 33                 ldsp16	r7, [sp+0xc]
 3b                    cmp	r6, r7
 af                    xor	r7, r7
 df 1a fe              brsge16	-0x1e6 <L14>
 f4 32                 ldsp16	r6, [sp+0xc]
 ce 01                 cmpi.s8	r6, 0x1
 fd 7e                 cmov.sge	r7, r6
 12                    add	r4, r6
 c2 40                 ldi8	r6, 0x40
 cc 40                 cmpi.s8	r4, 0x40
 fd 34                 cmov.slt	r6, r4
 3e                    cmp	r7, r6
 df 09 fe              brsge16	-0x1f7 <L14>
 c4 00 05              ldi16	r4, 0x500
 f2 1c                 add	r3, r4
 f4 4a                 stsp16	[sp+0x2], r6
 f0 30 27              ldsp16	r0, [sp+0x27]
<L26>:
 03                    mov	r4, r7
 c1 07                 ldi8	r5, 0x7
 f1 0b                 mov	r1, r3
 f1 1d                 mov	r3, r5
 91                    or	r4, r5
 f4 ac                 inc16	r4
 32                    cmp	r4, r6
 f1 16                 mov	r2, r6
 fd 14                 cmov.slt	r2, r4
 f1 26                 mov	r5, r2
 27                    sub	r5, r7
 c6 ff ff              ldi16	r6, 0xffff
 fa 09                 shl16v	r6, r5
 c5 ff ff              ldi16	r5, 0xffff
 a9                    xor	r6, r5
 07                    mov	r5, r7
 f9 ac                 and	r5, r3
 f1 19                 mov	r3, r1
 fa 09                 shl16v	r6, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f2 2f                 add	r7, r3
 47                    ld8u	r5, [r7]
 a6                    xor	r5, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 5d                    st8	[r7], r5
 32                    cmp	r4, r6
 f1 2e                 mov	r7, r2
 f0 32 16              ldsp16	r2, [sp+0x16]
 d3 c9                 brslt8	-0x37 <L26>
 e0 c5 fd              jmp16	-571 <L14>

<void arduboy2_shapes::walk_corner<Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_1>(unsigned char, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0, Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_1)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f4 41                 stsp16	[sp+0x0], r5
 f1 0c                 mov	r1, r4
 a0                    xor	r4, r4
 f0 02 01              ldi8	r2, 0x1
 f1 1a                 mov	r3, r2
 f2 49                 sub	r3, r1
 0c                    mov	r7, r4
 d4 0a                 jmp8	0xa <L1>
<L0>:
 f2 18                 add	r3, r0
 f4 ab                 inc16	r3
 f5 11                 cmp	r2, r1
 f4 aa                 inc16	r2
 d9 48                 brsge8	0x48 <L2>
<L1>:
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 f4 b5                 dec16	r5
 f6 2c                 tst16	r4
 fd 4d                 cmov.sge	r1, r5
 15                    add	r5, r5
 f2 30                 sub	r0, r0
 f1 28                 mov	r6, r0
 29                    sub	r6, r5
 fd 46                 cmov.sge	r0, r6
 f4 af                 inc16	r7
 f1 1f                 mov	r3, r7
 f4 83                 lsl16.1	r3
 f2 1c                 add	r3, r4
 f1 22                 mov	r4, r2
 f4 b4                 dec16	r4
 f5 21                 cmp	r4, r1
 d9 d4                 brsge8	-0x2c <L0>
 f4 00                 ldsp16	r4, [sp+0x0]
 f1 26                 mov	r5, r2
 f1 29                 mov	r6, r1
 f4 4b                 stsp16	[sp+0x2], r7
 e1 7a 11              call16	_ZZN12Arduboy2Base13drawRoundRectEiihhhhENK3$_2clEii
 f4 0b                 ldsp16	r7, [sp+0x2]
 f5 11                 cmp	r2, r1
 d0 c3                 breq8	-0x3d <L0>
 f4 00                 ldsp16	r4, [sp+0x0]
 f1 25                 mov	r5, r1
 f1 2a                 mov	r6, r2
 e1 6b 11              call16	_ZZN12Arduboy2Base13drawRoundRectEiihhhhENK3$_2clEii
 f4 0b                 ldsp16	r7, [sp+0x2]
 f2 18                 add	r3, r0
 f4 ab                 inc16	r3
 f5 11                 cmp	r2, r1
 f4 aa                 inc16	r2
 d3 b8                 brslt8	-0x48 <L1>
<L2>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 d2                 adjsp	-0x2e
 f1 1d                 mov	r3, r5
 f0 1a 3a              ldsp8u	r2, [sp+0x3a]
 f0 19 39              ldsp8u	r1, [sp+0x39]
 c1 7f                 ldi8	r5, 0x7f
 f4 40                 stsp16	[sp+0x0], r4
 34                    cmp	r5, r4
 de 7e 02              brslt16	0x27e <L13>
 f0 0f 40              cmpi.s8	r3, 0x40
 df 78 02              brsge16	0x278 <L13>
 f2 30                 sub	r0, r0
 f1 20                 mov	r4, r0
 22                    sub	r4, r6
 f4 01                 ldsp16	r5, [sp+0x0]
 31                    cmp	r4, r5
 df 6d 02              brsge16	0x26d <L13>
 f1 20                 mov	r4, r0
 23                    sub	r4, r7
 f5 23                 cmp	r4, r3
 df 65 02              brsge16	0x265 <L13>
 f4 00                 ldsp16	r4, [sp+0x0]
 f0 3b 0a              stsp16	[sp+0xa], r3
 f1 1c                 mov	r3, r4
 f2 1e                 add	r3, r6
 cc 01                 cmpi.s8	r4, 0x1
 f4 5a                 stsp16	[sp+0x6], r6
 f1 29                 mov	r6, r1
 f1 08                 mov	r1, r0
 fd 4c                 cmov.sge	r1, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 01                 cmpi.s8	r4, 0x1
 f1 20                 mov	r4, r0
 f4 29                 ldsp16	r5, [sp+0xa]
 fd 65                 cmov.sge	r4, r5
 f0 3a 10              stsp16	[sp+0x10], r2
 17                    add	r5, r7
 f0 02 40              ldi8	r2, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 f4 71                 stsp16	[sp+0xc], r5
 fd 15                 cmov.slt	r2, r5
 f4 63                 stsp16	[sp+0x8], r7
 c3 80                 ldi8	r7, 0x80
 f5 1f                 cmp	r3, r7
 f0 3b 0e              stsp16	[sp+0xe], r3
 fd 3b                 cmov.slt	r7, r3
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f4 53                 stsp16	[sp+0x4], r7
 f0 39 02              stsp16	[sp+0x2], r1
 f5 0f                 cmp	r1, r7
 0e                    mov	r7, r6
 f4 1a                 ldsp16	r6, [sp+0x6]
 df 20 02              brsge16	0x220 <L13>
 f5 22                 cmp	r4, r2
 df 1b 02              brsge16	0x21b <L13>
 f0 3a 12              stsp16	[sp+0x12], r2
 f0 32 08              ldsp16	r2, [sp+0x8]
 f5 2a                 cmp	r6, r2
 fc 16                 cmov.ult	r2, r6
 f4 8a                 lsr16.1	r2
 f5 2e                 cmp	r7, r2
 fc 17                 cmov.ult	r2, r7
 ce 02                 cmpi.s8	r6, 0x2
 d0 3f                 breq8	0x3f <L0>
 f4 a2                 tst8	r2
 d0 3b                 breq8	0x3b <L0>
 f4 48                 stsp16	[sp+0x2], r4
 f1 22                 mov	r4, r2
 10                    add	r4, r4
 28                    sub	r6, r4
 f4 23                 ldsp16	r7, [sp+0x8]
 2c                    sub	r7, r4
 f0 3f 16              stsp16	[sp+0x16], r7
 f4 38                 ldsp16	r4, [sp+0xe]
 f1 0a                 mov	r1, r2
 f1 71                 zext8	r1
 f1 2f                 mov	r7, r3
 f2 2d                 add	r7, r1
 f0 3f 14              stsp16	[sp+0x14], r7
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 25                 add	r5, r1
 f2 51                 sub	r4, r1
 f0 37 10              ldsp16	r7, [sp+0x10]
 f4 a7                 tst8	r7
 f4 78                 stsp16	[sp+0xe], r4
 d0 35                 breq8	0x35 <L2>
 cf 01                 cmpi.s8	r7, 0x1
 db 06 01              brne16	0x106 <L8>
 f1 76                 zext8	r6
 f0 3d 18              stsp16	[sp+0x18], r5
 01                    mov	r4, r5
 f1 27                 mov	r5, r3
 f4 23                 ldsp16	r7, [sp+0x8]
 d7 27                 sys	draw_filled_rect_white
 d4 2e                 jmp8	0x2e <L3>
<L0>:
 f0 37 10              ldsp16	r7, [sp+0x10]
 f4 a7                 tst8	r7
 d0 10                 breq8	0x10 <L1>
 cf 01                 cmpi.s8	r7, 0x1
 db 9c 00              brne16	0x9c <L5>
 f4 00                 ldsp16	r4, [sp+0x0]
 f1 27                 mov	r5, r3
 f4 23                 ldsp16	r7, [sp+0x8]
 d7 27                 sys	draw_filled_rect_white
 e0 b1 01              jmp16	433 <L13>
<L1>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f1 27                 mov	r5, r3
 f4 23                 ldsp16	r7, [sp+0x8]
 d7 28                 sys	draw_filled_rect_black
 e0 a6 01              jmp16	422 <L13>
<L2>:
 f1 76                 zext8	r6
 f0 3d 18              stsp16	[sp+0x18], r5
 01                    mov	r4, r5
 f1 27                 mov	r5, r3
 f4 23                 ldsp16	r7, [sp+0x8]
 d7 28                 sys	draw_filled_rect_black
<L3>:
 f1 22                 mov	r4, r2
 c8 fd                 addi.s8	r4, -0x3
 f1 74                 zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 f0 37 18              ldsp16	r7, [sp+0x18]
 f0 35 10              ldsp16	r5, [sp+0x10]
 dd a5 01              bruge16	0x1a5 <L15>
<L4>:
 f4 30                 ldsp16	r4, [sp+0xc]
 f2 51                 sub	r4, r1
 f4 70                 stsp16	[sp+0xc], r4
 f1 1d                 mov	r3, r5
 f1 22                 mov	r4, r2
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 f0 04 a4 55           ldi16	r0, 0x55a4
 f0 01 00              ldi8	r1, 0x0
 f7 63                 add32	q0, q3
 f0 0f 01              cmpi.s8	r3, 0x1
 db 23 01              brne16	0x123 <L12>
 f0 37 16              ldsp16	r7, [sp+0x16]
 f1 77                 zext8	r7
 f1 2a                 mov	r6, r2
 f1 76                 zext8	r6
 f0 35 14              ldsp16	r5, [sp+0x14]
 f4 00                 ldsp16	r4, [sp+0x0]
 d7 27                 sys	draw_filled_rect_white
 f4 38                 ldsp16	r4, [sp+0xe]
 d7 27                 sys	draw_filled_rect_white
 c4 fe ff              ldi16	r4, 0xfffe
 c5 ff ff              ldi16	r5, 0xffff
 f7 62                 add32	q0, q2
 f0 62 80              ldp16	r4, [q0]
 a5                    xor	r5, r5
 f0 06 c4 55           ldi16	r2, 0x55c4
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 30 00              ldsp16	r0, [sp+0x0]
 f1 20                 mov	r4, r0
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 f4 3b                 ldsp16	r7, [sp+0xe]
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 20                 sys	draw_sprite_self_masked
 f4 31                 ldsp16	r5, [sp+0xc]
 f1 20                 mov	r4, r0
 c2 02                 ldi8	r6, 0x2
 d7 20                 sys	draw_sprite_self_masked
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 20                 sys	draw_sprite_self_masked
 e0 20 01              jmp16	288 <L13>
<L5>:
 f0 04 00 05           ldi16	r0, 0x500
 f4 0a                 ldsp16	r6, [sp+0x2]
 f2 06                 add	r0, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 26                    sub	r5, r6
 f4 51                 stsp16	[sp+0x4], r5
 f0 05 80 0f           ldi16	r1, 0xf80
 f0 32 12              ldsp16	r2, [sp+0x12]
<L6>:
 04                    mov	r5, r4
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 2a                 cmp	r6, r2
 f1 22                 mov	r4, r2
 f4 42                 stsp16	[sp+0x0], r6
 fd 26                 cmov.slt	r4, r6
 f4 48                 stsp16	[sp+0x2], r4
 21                    sub	r4, r5
 c6 ff ff              ldi16	r6, 0xffff
 0e                    mov	r7, r6
 fa 08                 shl16v	r6, r4
 ab                    xor	r6, r7
 01                    mov	r4, r5
 c3 07                 ldi8	r7, 0x7
 83                    and	r4, r7
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 f9 a4                 and	r5, r1
 f2 24                 add	r5, r0
 f4 10                 ldsp16	r4, [sp+0x4]
<L7>:
 4d                    ld8u	r7, [r5]
 ae                    xor	r7, r6
 f6 0f                 st8	[r5+], r7
 f4 b4                 dec16	r4
 f6 2c                 tst16	r4
 d1 f6                 brne8	-0xa <L7>
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 22                 cmp	r4, r2
 f4 08                 ldsp16	r4, [sp+0x2]
 d3 c7                 brslt8	-0x39 <L6>
 e0 d0 00              jmp16	208 <L13>
<L8>:
 c0 7f                 ldi8	r4, 0x7f
 0d                    mov	r7, r5
 33                    cmp	r4, r7
 f0 35 10              ldsp16	r5, [sp+0x10]
 de e2 00              brslt16	0xe2 <L15>
 f1 76                 zext8	r6
 f1 20                 mov	r4, r0
 f4 5a                 stsp16	[sp+0x6], r6
 22                    sub	r4, r6
 33                    cmp	r4, r7
 df d7 00              brsge16	0xd7 <L15>
 f4 19                 ldsp16	r5, [sp+0x6]
 17                    add	r5, r7
 c0 80                 ldi8	r4, 0x80
 34                    cmp	r5, r4
 fd 25                 cmov.slt	r4, r5
 cf 01                 cmpi.s8	r7, 0x1
 f1 24                 mov	r5, r0
 f0 3f 18              stsp16	[sp+0x18], r7
 fd 6f                 cmov.sge	r5, r7
 08                    mov	r6, r4
 c4 00 05              ldi16	r4, 0x500
 11                    add	r4, r5
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f4 59                 stsp16	[sp+0x6], r5
 26                    sub	r5, r6
 f0 3d 1a              stsp16	[sp+0x1a], r5
 f0 34 12              ldsp16	r4, [sp+0x12]
 f4 62                 stsp16	[sp+0x8], r6
 d4 09                 jmp8	0x9 <L10>
<L9>:
 f0 34 12              ldsp16	r4, [sp+0x12]
 34                    cmp	r5, r4
 f4 22                 ldsp16	r6, [sp+0x8]
 df 93 00              brsge16	0x93 <L14>
<L10>:
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 51                 stsp16	[sp+0x4], r5
 c3 07                 ldi8	r7, 0x7
 97                    or	r5, r7
 f4 ad                 inc16	r5
 34                    cmp	r5, r4
 fd 25                 cmov.slt	r4, r5
 f4 48                 stsp16	[sp+0x2], r4
 f4 18                 ldsp16	r4, [sp+0x6]
 32                    cmp	r4, r6
 d9 e4                 brsge8	-0x1c <L9>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 23                    sub	r4, r7
 c6 ff ff              ldi16	r6, 0xffff
 fa 08                 shl16v	r6, r4
 c4 ff ff              ldi16	r4, 0xffff
 a8                    xor	r6, r4
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 fa 08                 shl16v	r6, r4
 fa 64                 lsl16i	r7, 0x4
 f0 07 80 0f           ldi16	r3, 0xf80
 f9 7c                 and	r3, r7
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f2 1c                 add	r3, r4
 f0 34 1a              ldsp16	r4, [sp+0x1a]
<L11>:
 ed e6 20              ld8u	r7, [r3+0]
 ae                    xor	r7, r6
 f0 6d e7              st8	[r3+], r7
 f4 ac                 inc16	r4
 f6 2c                 tst16	r4
 d1 f3                 brne8	-0xd <L11>
 d4 b2                 jmp8	-0x4e <L9>
<L12>:
 f0 37 16              ldsp16	r7, [sp+0x16]
 f1 77                 zext8	r7
 f1 2a                 mov	r6, r2
 f1 76                 zext8	r6
 f0 35 14              ldsp16	r5, [sp+0x14]
 f4 00                 ldsp16	r4, [sp+0x0]
 d7 28                 sys	draw_filled_rect_black
 f4 38                 ldsp16	r4, [sp+0xe]
 d7 28                 sys	draw_filled_rect_black
 c4 fe ff              ldi16	r4, 0xfffe
 c5 ff ff              ldi16	r5, 0xffff
 f7 62                 add32	q0, q2
 f0 62 80              ldp16	r4, [q0]
 a5                    xor	r5, r5
 f0 06 c4 55           ldi16	r2, 0x55c4
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 30 00              ldsp16	r0, [sp+0x0]
 f1 20                 mov	r4, r0
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
 f4 3b                 ldsp16	r7, [sp+0xe]
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 21                 sys	draw_sprite_erase
 f4 31                 ldsp16	r5, [sp+0xc]
 f1 20                 mov	r4, r0
 c2 02                 ldi8	r6, 0x2
 d7 21                 sys	draw_sprite_erase
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 21                 sys	draw_sprite_erase
<L13>:
 d6 2e                 adjsp	0x2e
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L14>:
 f0 35 10              ldsp16	r5, [sp+0x10]
 cd 02                 cmpi.s8	r5, 0x2
 f0 37 18              ldsp16	r7, [sp+0x18]
 d8 0b                 bruge8	0xb <L15>
 f1 22                 mov	r4, r2
 c8 fd                 addi.s8	r4, -0x3
 f1 74                 zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 dc 5b fe              brult16	-0x1a5 <L4>
<L15>:
 f4 38                 ldsp16	r4, [sp+0xe]
 f4 b4                 dec16	r4
 f0 3c 24              stsp16	[sp+0x24], r4
 f0 3c 2c              stsp16	[sp+0x2c], r4
 f0 2d 23              stsp8	[sp+0x23], r5
 f0 2d 2b              stsp8	[sp+0x2b], r5
 f0 34 16              ldsp16	r4, [sp+0x16]
 f0 2c 22              stsp8	[sp+0x22], r4
 f0 2c 2a              stsp8	[sp+0x2a], r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 f0 3c 20              stsp16	[sp+0x20], r4
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 3f 1e              stsp16	[sp+0x1e], r7
 f0 3f 26              stsp16	[sp+0x26], r7
 f0 02 01              ldi8	r2, 0x1
 f2 41                 sub	r2, r1
 f6 2a                 tst16	r2
 d3 24                 brslt8	0x24 <L19>
 d4 11                 jmp8	0x11 <L18>
<L16>:
 f1 23                 mov	r4, r3
 10                    add	r4, r4
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 f5 19                 cmp	r3, r1
 f1 03                 mov	r0, r3
 d9 a4                 brsge8	-0x5c <L13>
<L17>:
 f6 2a                 tst16	r2
 d3 11                 brslt8	0x11 <L19>
<L18>:
 f0 14 26              leasp	r4, 0x26
 f1 25                 mov	r5, r1
 f1 28                 mov	r6, r0
 e1 78 0f              call16	_ZZN12Arduboy2Base13fillRoundRectEiihhhhENK3$_0clEii
 f4 b1                 dec16	r1
 f1 21                 mov	r4, r1
 10                    add	r4, r4
 f2 44                 sub	r2, r4
<L19>:
 f1 18                 mov	r3, r0
 f4 ab                 inc16	r3
 f5 01                 cmp	r0, r1
 d9 d6                 brsge8	-0x2a <L16>
 f4 a8                 inc16	r0
 f0 14 1e              leasp	r4, 0x1e
 f1 24                 mov	r5, r0
 f1 29                 mov	r6, r1
 e1 5d 0f              call16	_ZZN12Arduboy2Base13fillRoundRectEiihhhhENK3$_0clEii
 f1 23                 mov	r4, r3
 10                    add	r4, r4
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 f5 19                 cmp	r3, r1
 f1 03                 mov	r0, r3
 d3 ca                 brslt8	-0x36 <L17>
 e0 6b ff              jmp16	-149 <L13>
 00                    nop

<Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 dc                 adjsp	-0x24
 f0 18 33              ldsp8u	r0, [sp+0x33]
 f0 38 08              stsp16	[sp+0x8], r0
 f0 33 31              ldsp16	r3, [sp+0x31]
 f0 31 2f              ldsp16	r1, [sp+0x2f]
 3d                    cmp	r7, r5
 d9 23                 brsge8	0x23 <L2>
 f4 52                 stsp16	[sp+0x4], r6
 f1 05                 mov	r0, r5
 f4 40                 stsp16	[sp+0x0], r4
 f5 18                 cmp	r3, r0
 d3 24                 brslt8	0x24 <L3>
<L0>:
 f1 10                 mov	r2, r0
 f4 01                 ldsp16	r5, [sp+0x0]
 f1 03                 mov	r0, r3
 f0 39 00              stsp16	[sp+0x0], r1
 f5 17                 cmp	r2, r7
 d3 1f                 brslt8	0x1f <L4>
<L1>:
 f0 33 04              ldsp16	r3, [sp+0x4]
 f0 3a 02              stsp16	[sp+0x2], r2
 f4 51                 stsp16	[sp+0x4], r5
 f1 17                 mov	r2, r7
 d4 17                 jmp8	0x17 <L5>
<L2>:
 f4 50                 stsp16	[sp+0x4], r4
 f1 07                 mov	r0, r7
 f4 42                 stsp16	[sp+0x0], r6
 0d                    mov	r7, r5
 f5 18                 cmp	r3, r0
 d9 dc                 brsge8	-0x24 <L0>
<L3>:
 f1 13                 mov	r2, r3
 f1 25                 mov	r5, r1
 f5 17                 cmp	r2, r7
 d9 e1                 brsge8	-0x1f <L1>
<L4>:
 f1 1d                 mov	r3, r5
 f4 4b                 stsp16	[sp+0x2], r7
<L5>:
 f0 38 0a              stsp16	[sp+0xa], r0
 f6 28                 tst16	r0
 de ce 01              brslt16	0x1ce <L16>
 f0 0e 40              cmpi.s8	r2, 0x40
 df c8 01              brsge16	0x1c8 <L16>
 f0 30 0a              ldsp16	r0, [sp+0xa]
 f5 02                 cmp	r0, r2
 d1 46                 brne8	0x46 <L6>
 32                    cmp	r4, r6
 0e                    mov	r7, r6
 fd 3c                 cmov.slt	r7, r4
 38                    cmp	r6, r4
 fd 34                 cmov.slt	r6, r4
 f5 0e                 cmp	r1, r6
 f1 25                 mov	r5, r1
 fd 2e                 cmov.slt	r5, r6
 f5 2d                 cmp	r7, r1
 fd 0f                 cmov.slt	r1, r7
 c2 7f                 ldi8	r6, 0x7f
 f5 29                 cmp	r6, r1
 de a9 01              brslt16	0x1a9 <L16>
 f6 2d                 tst16	r5
 de a4 01              brslt16	0x1a4 <L16>
 a0                    xor	r4, r4
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 1c                 mov	r3, r4
 fd 59                 cmov.sge	r3, r1
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 f2 5b                 sub	r6, r3
 f4 ae                 inc16	r6
 f4 21                 ldsp16	r5, [sp+0x8]
 f1 76                 zext8	r6
 f4 a5                 tst8	r5
 da 12 01              breq16	0x112 <L11>
 cd 01                 cmpi.s8	r5, 0x1
 db 17 01              brne16	0x117 <L12>
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 7b 01              jmp16	379 <L16>
<L6>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f4 03                 ldsp16	r7, [sp+0x0]
 f5 2f                 cmp	r7, r3
 fd 25                 cmov.slt	r4, r5
 f1 27                 mov	r5, r3
 27                    sub	r5, r7
 0b                    mov	r6, r7
 f2 5b                 sub	r6, r3
 f5 1f                 cmp	r3, r7
 fd 2e                 cmov.slt	r5, r6
 f0 3c 1a              stsp16	[sp+0x1a], r4
 c0 3f                 ldi8	r4, 0x3f
 f0 0c 3f              cmpi.s8	r0, 0x3f
 fc 20                 cmov.ult	r4, r0
 f4 60                 stsp16	[sp+0x8], r4
 f2 32                 sub	r0, r2
 0d                    mov	r7, r5
 ec 38                 udiv16	r7, r0
 03                    mov	r4, r7
 fe 20                 mul16	r4, r0
 09                    mov	r6, r5
 28                    sub	r6, r4
 f0 3e 14              stsp16	[sp+0x14], r6
 f1 20                 mov	r4, r0
 22                    sub	r4, r6
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3b 10              stsp16	[sp+0x10], r3
 a0                    xor	r4, r4
 f0 3c 18              stsp16	[sp+0x18], r4
 f0 0e 01              cmpi.s8	r2, 0x1
 f1 0c                 mov	r1, r4
 fd 4a                 cmov.sge	r1, r2
 f0 3f 12              stsp16	[sp+0x12], r7
 f6 2a                 tst16	r2
 d9 2e                 brsge8	0x2e <L7>
 f1 21                 mov	r4, r1
 f2 52                 sub	r4, r2
 f4 73                 stsp16	[sp+0xc], r7
 e1 1b 20              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 22              leasp	r6, 0x22
 f4 42                 stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 e1 ac 20              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 02                 ldsp16	r6, [sp+0x0]
 f5 2b                 cmp	r6, r3
 fd 25                 cmov.slt	r4, r5
 f0 36 20              ldsp16	r6, [sp+0x20]
 f4 33                 ldsp16	r7, [sp+0xc]
 f0 3e 18              stsp16	[sp+0x18], r6
 f2 23                 add	r4, r3
 f0 3c 10              stsp16	[sp+0x10], r4
 a0                    xor	r4, r4
<L7>:
 f0 3b 0c              stsp16	[sp+0xc], r3
 f4 01                 ldsp16	r5, [sp+0x0]
 f5 27                 cmp	r5, r3
 f1 1d                 mov	r3, r5
 d9 04                 brsge8	0x4 <L8>
 23                    sub	r4, r7
 f0 3c 12              stsp16	[sp+0x12], r4
<L8>:
 f0 14 33              leasp	r4, 0x33
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 14 10              leasp	r4, 0x10
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 30 0a              ldsp16	r0, [sp+0xa]
 f4 09                 ldsp16	r5, [sp+0x2]
 f5 24                 cmp	r5, r0
 f4 59                 stsp16	[sp+0x6], r5
 d0 04                 breq8	0x4 <L9>
 f5 0d                 cmp	r1, r5
 d9 32                 brsge8	0x32 <L10>
<L9>:
 f4 30                 ldsp16	r4, [sp+0xc]
 08                    mov	r6, r4
 f1 2e                 mov	r7, r2
 d6 f8                 adjsp	-0x8
 f0 39 04              stsp16	[sp+0x4], r1
 f0 32 0c              ldsp16	r2, [sp+0xc]
 f0 33 0e              ldsp16	r3, [sp+0xe]
 f0 3a 00              stsp16	[sp+0x0], r2
 f0 3b 02              stsp16	[sp+0x2], r3
 f5 24                 cmp	r5, r0
 f8 0c                 cset.ne	r4
 f4 29                 ldsp16	r5, [sp+0xa]
 24                    sub	r5, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 31                    cmp	r4, r5
 fd 2c                 cmov.slt	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 14 24              leasp	r4, 0x24
 e1 b6 00              call16	_ZZN12Arduboy2Base12fillTriangleEiiiiiihENK3$_1clE5PointS1_ii
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 33 08              ldsp16	r3, [sp+0x8]
 d6 08                 adjsp	0x8
<L10>:
 f5 25                 cmp	r5, r1
 01                    mov	r4, r5
 fd 21                 cmov.slt	r4, r1
 f5 24                 cmp	r5, r0
 da 9e 00              breq16	0x9e <L16>
 f4 21                 ldsp16	r5, [sp+0x8]
 34                    cmp	r5, r4
 dc 98 00              brult16	0x98 <L16>
 f1 2b                 mov	r6, r3
 f1 2c                 mov	r7, r0
 d6 f8                 adjsp	-0x8
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 59                 stsp16	[sp+0x6], r5
 f4 50                 stsp16	[sp+0x4], r4
 f4 42                 stsp16	[sp+0x0], r6
 f4 4b                 stsp16	[sp+0x2], r7
 f0 14 24              leasp	r4, 0x24
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 3b                 ldsp16	r7, [sp+0xe]
 e1 84 00              call16	_ZZN12Arduboy2Base12fillTriangleEiiiiiihENK3$_1clE5PointS1_ii
 d6 08                 adjsp	0x8
 d4 79                 jmp8	0x79 <L16>
<L11>:
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 6f                 jmp8	0x6f <L16>
<L12>:
 22                    sub	r4, r6
 f5 23                 cmp	r4, r3
 d9 6a                 brsge8	0x6a <L16>
 f2 2b                 add	r6, r3
 f0 00 80              ldi8	r0, 0x80
 f5 28                 cmp	r6, r0
 fc 06                 cmov.ult	r0, r6
 c4 00 05              ldi16	r4, 0x500
 f2 23                 add	r4, r3
 f4 70                 stsp16	[sp+0xc], r4
 f1 23                 mov	r4, r3
 f2 50                 sub	r4, r0
 f4 78                 stsp16	[sp+0xe], r4
 f4 2a                 ldsp16	r6, [sp+0xa]
 d4 05                 jmp8	0x5 <L14>
<L13>:
 f4 29                 ldsp16	r5, [sp+0xa]
 31                    cmp	r4, r5
 d9 4b                 brsge8	0x4b <L16>
<L14>:
 0e                    mov	r7, r6
 c1 07                 ldi8	r5, 0x7
 03                    mov	r4, r7
 91                    or	r4, r5
 f4 2a                 ldsp16	r6, [sp+0xa]
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 f4 ae                 inc16	r6
 f5 18                 cmp	r3, r0
 d8 eb                 bruge8	-0x15 <L13>
 f4 4a                 stsp16	[sp+0x2], r6
 2b                    sub	r6, r7
 f4 41                 stsp16	[sp+0x0], r5
 c5 ff ff              ldi16	r5, 0xffff
 fa 06                 shl16v	r5, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 f4 63                 stsp16	[sp+0x8], r7
 c7 ff ff              ldi16	r7, 0xffff
 a7                    xor	r5, r7
 f4 50                 stsp16	[sp+0x4], r4
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 23                 ldsp16	r7, [sp+0x8]
 83                    and	r4, r7
 fa 04                 shl16v	r5, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 fa 64                 lsl16i	r7, 0x4
 f0 05 80 0f           ldi16	r1, 0xf80
 f9 3c                 and	r1, r7
 f4 33                 ldsp16	r7, [sp+0xc]
 f2 0f                 add	r1, r7
 f4 3b                 ldsp16	r7, [sp+0xe]
<L15>:
 ed 42 20              ld8u	r2, [r1+0]
 f9 56                 xor	r2, r5
 f0 6d 43              st8	[r1+], r2
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f2                 brne8	-0xe <L15>
 d4 b0                 jmp8	-0x50 <L13>
<L16>:
 d6 24                 adjsp	0x24
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)::$_1::operator()(Point, Point, int, int) const>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 d6                 adjsp	-0x2a
 f2 67                 mov32	q1, q3
 f4 58                 stsp16	[sp+0x6], r4
 f0 30 35              ldsp16	r0, [sp+0x35]
 f0 31 37              ldsp16	r1, [sp+0x37]
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f5 02                 cmp	r0, r2
 fd 25                 cmov.slt	r4, r5
 f0 3c 20              stsp16	[sp+0x20], r4
 f1 26                 mov	r5, r2
 f2 54                 sub	r5, r0
 f1 20                 mov	r4, r0
 f2 52                 sub	r4, r2
 f5 10                 cmp	r2, r0
 fd 2c                 cmov.slt	r5, r4
 f0 34 3b              ldsp16	r4, [sp+0x3b]
 f4 70                 stsp16	[sp+0xc], r4
 f1 2b                 mov	r6, r3
 f1 20                 mov	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 f1 01                 mov	r0, r1
 f2 36                 sub	r0, r6
 f4 79                 stsp16	[sp+0xe], r5
 f1 1d                 mov	r3, r5
 f0 38 10              stsp16	[sp+0x10], r0
 ec 18                 udiv16	r3, r0
 f2 30                 sub	r0, r0
 f0 31 39              ldsp16	r1, [sp+0x39]
 f5 0e                 cmp	r1, r6
 f1 24                 mov	r5, r0
 f1 22                 mov	r4, r2
 d0 25                 breq8	0x25 <L0>
 f1 25                 mov	r5, r1
 26                    sub	r5, r6
 f4 38                 ldsp16	r4, [sp+0xe]
 e1 96 1e              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 26              leasp	r6, 0x26
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 af                    xor	r7, r7
 e1 26 1f              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 0a                 ldsp16	r6, [sp+0x2]
 f5 2a                 cmp	r6, r2
 fd 25                 cmov.slt	r4, r5
 f2 22                 add	r4, r2
 f0 35 24              ldsp16	r5, [sp+0x24]
<L0>:
 f0 3d 22              stsp16	[sp+0x22], r5
 f2 33                 sub	r0, r3
 f4 0a                 ldsp16	r6, [sp+0x2]
 f5 2a                 cmp	r6, r2
 f1 27                 mov	r5, r3
 fd 28                 cmov.slt	r5, r0
 f0 3d 14              stsp16	[sp+0x14], r5
 f4 31                 ldsp16	r5, [sp+0xc]
 f5 25                 cmp	r5, r1
 d9 07                 brsge8	0x7 <L2>
<L1>:
 d6 2a                 adjsp	0x2a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L2>:
 f0 32 10              ldsp16	r2, [sp+0x10]
 fe 1a                 mul16	r3, r2
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f2 33                 sub	r0, r3
 f0 38 0e              stsp16	[sp+0xe], r0
 f2 40                 sub	r2, r0
 a5                    xor	r5, r5
 f0 3a 10              stsp16	[sp+0x10], r2
 f2 56                 sub	r5, r2
 f0 3d 16              stsp16	[sp+0x16], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 65                    ld16	r5, [r5]
 f5 46                 ld16	r2, [r5]
 d4 38                 jmp8	0x38 <L5>
<L3>:
 ed fa 24              ld16	r7, [r5+4]
 f2 07                 add	r0, r7
 f1 16                 mov	r2, r6
<L4>:
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 31 22              ldsp16	r1, [sp+0x22]
 f5 0e                 cmp	r1, r6
 f0 33 20              ldsp16	r3, [sp+0x20]
 aa                    xor	r6, r6
 fc 1e                 cmov.ult	r3, r6
 f0 37 16              ldsp16	r7, [sp+0x16]
 f4 3a                 ldsp16	r6, [sp+0xe]
 fc 3e                 cmov.ult	r7, r6
 ee 1a 28              st16	[r5+8], r0
 f2 0f                 add	r1, r7
 f0 39 22              stsp16	[sp+0x22], r1
 f0 35 14              ldsp16	r5, [sp+0x14]
 f0 34 18              ldsp16	r4, [sp+0x18]
 11                    add	r4, r5
 f2 23                 add	r4, r3
 f4 31                 ldsp16	r5, [sp+0xc]
 f0 31 28              ldsp16	r1, [sp+0x28]
 f5 0d                 cmp	r1, r5
 f4 a9                 inc16	r1
 d0 a2                 breq8	-0x5e <L1>
<L5>:
 f5 22                 cmp	r4, r2
 04                    mov	r5, r4
 fd 2a                 cmov.slt	r5, r2
 f5 14                 cmp	r2, r4
 f0 3c 18              stsp16	[sp+0x18], r4
 0c                    mov	r7, r4
 fd 3a                 cmov.slt	r7, r2
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 d3 3d                 brslt8	0x3d <L8>
 f6 2d                 tst16	r5
 d3 39                 brslt8	0x39 <L8>
 cf 01                 cmpi.s8	r7, 0x1
 f2 42                 sub	r2, r2
 fd 57                 cmov.sge	r2, r7
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 f2 5a                 sub	r6, r2
 f4 ae                 inc16	r6
 f4 19                 ldsp16	r5, [sp+0x6]
 ed ba 22              ld16	r5, [r5+2]
 45                    ld8u	r5, [r5]
 f4 a5                 tst8	r5
 d0 10                 breq8	0x10 <L6>
 cd 01                 cmpi.s8	r5, 0x1
 d1 18                 brne8	0x18 <L7>
 f1 76                 zext8	r6
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 11                 jmp8	0x11 <L8>
<L6>:
 f1 76                 zext8	r6
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 05                 jmp8	0x5 <L8>
<L7>:
 f0 0d 40              cmpi.s8	r1, 0x40
 d3 23                 brslt8	0x23 <L9>
<L8>:
 f4 19                 ldsp16	r5, [sp+0x6]
 65                    ld16	r5, [r5]
 ed fa 22              ld16	r7, [r5+2]
 69                    ld16	r6, [r5]
 1b                    add	r6, r7
 76                    st16	[r5], r6
 ed 7a 26              ld16	r3, [r5+6]
 ed 1a 28              ld16	r0, [r5+8]
 f5 03                 cmp	r0, r3
 f0 39 28              stsp16	[sp+0x28], r1
 dc 62 ff              brult16	-0x9e <L3>
 ed 5a 2a              ld16	r2, [r5+10]
 f2 16                 add	r2, r6
 f5 56                 st16	[r5], r2
 f2 33                 sub	r0, r3
 e0 5d ff              jmp16	-163 <L4>
<L9>:
 f6 29                 tst16	r1
 d3 d9                 brslt8	-0x27 <L8>
 f1 76                 zext8	r6
 a5                    xor	r5, r5
 26                    sub	r5, r6
 f5 26                 cmp	r5, r2
 d9 d1                 brsge8	-0x2f <L8>
 f2 2a                 add	r6, r2
 c3 80                 ldi8	r7, 0x80
 3b                    cmp	r6, r7
 fc 3e                 cmov.ult	r7, r6
 f1 2a                 mov	r6, r2
 c5 00 05              ldi16	r5, 0x500
 19                    add	r6, r5
 f0 3e 1e              stsp16	[sp+0x1e], r6
 f1 26                 mov	r5, r2
 f4 63                 stsp16	[sp+0x8], r7
 27                    sub	r5, r7
 f0 3d 1c              stsp16	[sp+0x1c], r5
 f1 29                 mov	r6, r1
 d4 06                 jmp8	0x6 <L11>
<L10>:
 f4 01                 ldsp16	r5, [sp+0x0]
 f5 25                 cmp	r5, r1
 d9 af                 brsge8	-0x51 <L8>
<L11>:
 c1 07                 ldi8	r5, 0x7
 f4 4a                 stsp16	[sp+0x2], r6
 0e                    mov	r7, r6
 9d                    or	r7, r5
 f5 2d                 cmp	r7, r1
 f1 29                 mov	r6, r1
 f4 43                 stsp16	[sp+0x0], r7
 fd 37                 cmov.slt	r6, r7
 f4 ae                 inc16	r6
 f4 23                 ldsp16	r7, [sp+0x8]
 f5 17                 cmp	r2, r7
 d8 e4                 bruge8	-0x1c <L10>
 0e                    mov	r7, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 07                    mov	r5, r7
 c7 ff ff              ldi16	r7, 0xffff
 03                    mov	r4, r7
 fa 0d                 shl16v	r7, r5
 ac                    xor	r7, r4
 c1 07                 ldi8	r5, 0x7
 f4 6a                 stsp16	[sp+0xa], r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 86                    and	r5, r6
 f4 2a                 ldsp16	r6, [sp+0xa]
 fa 0d                 shl16v	r7, r5
 f4 09                 ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f0 07 80 0f           ldi16	r3, 0xf80
 f9 74                 and	r3, r5
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 f2 1d                 add	r3, r5
 f0 35 1c              ldsp16	r5, [sp+0x1c]
<L12>:
 ed 06 20              ld8u	r0, [r3+0]
 f9 1e                 xor	r0, r7
 f0 6d 07              st8	[r3+], r0
 f4 ad                 inc16	r5
 f6 2d                 tst16	r5
 d1 f2                 brne8	-0xe <L12>
 d4 ab                 jmp8	-0x55 <L10>
 00                    nop

<Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e8                 adjsp	-0x18
 f1 06                 mov	r0, r6
 f0 3c 14              stsp16	[sp+0x14], r4
 f2 39                 sub	r1, r1
 f1 21                 mov	r4, r1
 22                    sub	r4, r6
 34                    cmp	r5, r4
 de 4d 03              brslt16	0x34d <L39>
 f1 17                 mov	r2, r7
 f0 36 14              ldsp16	r6, [sp+0x14]
 38                    cmp	r6, r4
 de 44 03              brslt16	0x344 <L39>
 c0 80                 ldi8	r4, 0x80
 f2 20                 add	r4, r0
 f0 36 14              ldsp16	r6, [sp+0x14]
 38                    cmp	r6, r4
 f1 2a                 mov	r6, r2
 df 37 03              brsge16	0x337 <L39>
 f1 20                 mov	r4, r0
 c8 40                 addi.s8	r4, 0x40
 34                    cmp	r5, r4
 df 2f 03              brsge16	0x32f <L39>
 f4 a0                 tst8	r0
 c0 7f                 ldi8	r4, 0x7f
 d0 42                 breq8	0x42 <L0>
 f0 0c 11              cmpi.s8	r0, 0x11
 f0 34 14              ldsp16	r4, [sp+0x14]
 f0 3a 0c              stsp16	[sp+0xc], r2
 d8 6b                 bruge8	0x6b <L1>
 ce 02                 cmpi.s8	r6, 0x2
 d8 67                 bruge8	0x67 <L1>
 f2 54                 sub	r5, r0
 f2 50                 sub	r4, r0
 f0 3c 14              stsp16	[sp+0x14], r4
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6f                 add32	q3, q3
 f0 04 92 59           ldi16	r0, 0x5992
 f0 01 00              ldi8	r1, 0x0
 f7 63                 add32	q0, q3
 f0 62 80              ldp16	r4, [q0]
 08                    mov	r6, r4
 af                    xor	r7, r7
 f0 06 b4 59           ldi16	r2, 0x59b4
 f0 03 00              ldi8	r3, 0x0
 f7 67                 add32	q1, q3
 f4 30                 ldsp16	r4, [sp+0xc]
 cc 01                 cmpi.s8	r4, 0x1
 db e3 02              brne16	0x2e3 <L35>
 f0 34 14              ldsp16	r4, [sp+0x14]
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 e0 e7 02              jmp16	743 <L39>
<L0>:
 f0 36 14              ldsp16	r6, [sp+0x14]
 32                    cmp	r4, r6
 dc e0 02              brult16	0x2e0 <L39>
 cd 40                 cmpi.s8	r5, 0x40
 dd db 02              bruge16	0x2db <L39>
 c0 07                 ldi8	r4, 0x7
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 03              ldi16	r4, 0x380
 84                    and	r5, r4
 c4 00 05              ldi16	r4, 0x500
 11                    add	r4, r5
 f0 35 14              ldsp16	r5, [sp+0x14]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 cf 02                 cmpi.s8	r7, 0x2
 da bb 02              breq16	0x2bb <L36>
 f4 a7                 tst8	r7
 db b9 02              brne16	0x2b9 <L37>
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 86                    and	r5, r6
 e0 b2 02              jmp16	690 <L38>
<L1>:
 c7 00 05              ldi16	r7, 0x500
 08                    mov	r6, r4
 1b                    add	r6, r7
 f0 3e 10              stsp16	[sp+0x10], r6
 c0 01                 ldi8	r4, 0x1
 f2 50                 sub	r4, r0
 f1 2c                 mov	r7, r0
 f0 07 ff ff           ldi16	r3, 0xffff
 f0 00 03              ldi8	r0, 0x3
 09                    mov	r6, r5
 fa 54                 lsl16i	r6, 0x4
 f4 6a                 stsp16	[sp+0xa], r6
 f4 7a                 stsp16	[sp+0xe], r6
 f4 51                 stsp16	[sp+0x4], r5
 d4 3b                 jmp8	0x3b <L5>
<L2>:
 a6                    xor	r5, r6
<L3>:
 51                    st8	[r4], r5
 f0 30 16              ldsp16	r0, [sp+0x16]
<L4>:
 f1 2b                 mov	r6, r3
 f4 b6                 dec16	r6
 06                    mov	r5, r6
 15                    add	r5, r5
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2d                    sub	r7, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 f0 31 12              ldsp16	r1, [sp+0x12]
 f6 29                 tst16	r1
 fd 67                 cmov.sge	r4, r7
 fd 5e                 cmov.sge	r3, r6
 f2 21                 add	r4, r1
 f2 20                 add	r4, r0
 f0 08 02              addi.s8	r0, 0x2
 f4 2a                 ldsp16	r6, [sp+0xa]
 ca 10                 addi.s8	r6, 0x10
 f4 6a                 stsp16	[sp+0xa], r6
 f0 31 02              ldsp16	r1, [sp+0x2]
 f4 b1                 dec16	r1
 f4 3a                 ldsp16	r6, [sp+0xe]
 ca f0                 addi.s8	r6, -0x10
 f4 7a                 stsp16	[sp+0xe], r6
 f1 2f                 mov	r7, r3
 f0 33 06              ldsp16	r3, [sp+0x6]
 f5 1f                 cmp	r3, r7
 df 58 02              brsge16	0x258 <L39>
<L5>:
 f0 38 16              stsp16	[sp+0x16], r0
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 2b                 mov	r6, r3
 f4 63                 stsp16	[sp+0x8], r7
 1d                    add	r7, r5
 f0 30 14              ldsp16	r0, [sp+0x14]
 f1 20                 mov	r4, r0
 f4 42                 stsp16	[sp+0x0], r6
 12                    add	r4, r6
 f4 ab                 inc16	r3
 c8 81                 addi.s8	r4, -0x7f
 f4 4b                 stsp16	[sp+0x2], r7
 cf 40                 cmpi.s8	r7, 0x40
 d8 41                 bruge8	0x41 <L9>
 cc 80                 cmpi.s8	r4, -0x80
 d2 3d                 brult8	0x3d <L9>
 f0 36 10              ldsp16	r6, [sp+0x10]
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 f4 0b                 ldsp16	r7, [sp+0x2]
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 8d                    and	r7, r5
 1e                    add	r7, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 c1 07                 ldi8	r5, 0x7
 89                    and	r6, r5
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 09                    mov	r6, r5
 ed 4e 21              ld8u	r2, [r7+1]
 f4 31                 ldsp16	r5, [sp+0xc]
 cd 02                 cmpi.s8	r5, 0x2
 d0 0d                 breq8	0xd <L6>
 f4 a5                 tst8	r5
 d1 0d                 brne8	0xd <L7>
 06                    mov	r5, r6
 c6 ff ff              ldi16	r6, 0xffff
 a6                    xor	r5, r6
 f9 54                 and	r2, r5
 d4 06                 jmp8	0x6 <L8>
<L6>:
 f9 5a                 xor	r2, r6
 d4 02                 jmp8	0x2 <L8>
<L7>:
 f9 59                 or	r2, r6
<L8>:
 f4 11                 ldsp16	r5, [sp+0x4]
 ee 4e 21              st8	[r7+1], r2
 f0 30 14              ldsp16	r0, [sp+0x14]
<L9>:
 0d                    mov	r7, r5
 f4 22                 ldsp16	r6, [sp+0x8]
 26                    sub	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 cd 40                 cmpi.s8	r5, 0x40
 d8 3c                 bruge8	0x3c <L13>
 cc 80                 cmpi.s8	r4, -0x80
 d2 38                 brult8	0x38 <L13>
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 00                 ldsp16	r4, [sp+0x0]
 14                    add	r5, r4
 f4 1b                 ldsp16	r7, [sp+0x6]
 03                    mov	r4, r7
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 82                    and	r4, r6
 11                    add	r4, r5
 0b                    mov	r6, r7
 c1 07                 ldi8	r5, 0x7
 89                    and	r6, r5
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 ed 48 21              ld8u	r2, [r4+1]
 f4 32                 ldsp16	r6, [sp+0xc]
 ce 02                 cmpi.s8	r6, 0x2
 d0 0c                 breq8	0xc <L10>
 f4 a6                 tst8	r6
 d1 0c                 brne8	0xc <L11>
 c6 ff ff              ldi16	r6, 0xffff
 a6                    xor	r5, r6
 f9 54                 and	r2, r5
 d4 06                 jmp8	0x6 <L12>
<L10>:
 f9 56                 xor	r2, r5
 d4 02                 jmp8	0x2 <L12>
<L11>:
 f9 55                 or	r2, r5
<L12>:
 f4 13                 ldsp16	r7, [sp+0x4]
 ee 48 21              st8	[r4+1], r2
<L13>:
 f4 00                 ldsp16	r4, [sp+0x0]
 cc ff                 cmpi.s8	r4, -0x1
 07                    mov	r5, r7
 da 85 00              breq16	0x85 <L21>
 f1 2c                 mov	r7, r0
 f2 2d                 add	r7, r1
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d8 3d                 bruge8	0x3d <L17>
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 d2 38                 brult8	0x38 <L17>
 f4 08                 ldsp16	r4, [sp+0x2]
 08                    mov	r6, r4
 c1 07                 ldi8	r5, 0x7
 89                    and	r6, r5
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 82                    and	r4, r6
 f0 36 10              ldsp16	r6, [sp+0x10]
 12                    add	r4, r6
 f2 21                 add	r4, r1
 f4 48                 stsp16	[sp+0x2], r4
 f5 32                 ld8u	r2, [r4]
 f4 32                 ldsp16	r6, [sp+0xc]
 ce 02                 cmpi.s8	r6, 0x2
 d0 0c                 breq8	0xc <L14>
 f4 a6                 tst8	r6
 d1 0c                 brne8	0xc <L15>
 c6 ff ff              ldi16	r6, 0xffff
 a6                    xor	r5, r6
 f9 54                 and	r2, r5
 d4 06                 jmp8	0x6 <L16>
<L14>:
 f9 56                 xor	r2, r5
 d4 02                 jmp8	0x2 <L16>
<L15>:
 f9 55                 or	r2, r5
<L16>:
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 08                 ldsp16	r4, [sp+0x2]
 f3 02                 st8	[r4], r2
<L17>:
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 d8 38                 bruge8	0x38 <L21>
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 d2 33                 brult8	0x33 <L21>
 f4 19                 ldsp16	r5, [sp+0x6]
 01                    mov	r4, r5
 c2 07                 ldi8	r6, 0x7
 82                    and	r4, r6
 c3 01                 ldi8	r7, 0x1
 fa 0c                 shl16v	r7, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 03              ldi16	r4, 0x380
 84                    and	r5, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 14                    add	r5, r4
 f2 25                 add	r5, r1
 f4 59                 stsp16	[sp+0x6], r5
 41                    ld8u	r4, [r5]
 f4 32                 ldsp16	r6, [sp+0xc]
 ce 02                 cmpi.s8	r6, 0x2
 d0 0b                 breq8	0xb <L18>
 f4 a6                 tst8	r6
 d1 0a                 brne8	0xa <L19>
 c6 ff ff              ldi16	r6, 0xffff
 ae                    xor	r7, r6
 83                    and	r4, r7
 d4 04                 jmp8	0x4 <L20>
<L18>:
 a3                    xor	r4, r7
 d4 01                 jmp8	0x1 <L20>
<L19>:
 93                    or	r4, r7
<L20>:
 f4 19                 ldsp16	r5, [sp+0x6]
 54                    st8	[r5], r4
 f4 11                 ldsp16	r5, [sp+0x4]
<L21>:
 f0 39 02              stsp16	[sp+0x2], r1
 f0 3b 06              stsp16	[sp+0x6], r3
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 1c                 cmp	r3, r4
 f1 1c                 mov	r3, r4
 f0 30 16              ldsp16	r0, [sp+0x16]
 da 87 fe              breq16	-0x179 <L4>
 f1 13                 mov	r2, r3
 f0 30 14              ldsp16	r0, [sp+0x14]
 f2 10                 add	r2, r0
 01                    mov	r4, r5
 f4 02                 ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 f4 ac                 inc16	r4
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 d2 39                 brult8	0x39 <L25>
 cc 40                 cmpi.s8	r4, 0x40
 d8 35                 bruge8	0x35 <L25>
 04                    mov	r5, r4
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 f4 2b                 ldsp16	r7, [sp+0xa]
 c5 80 03              ldi16	r5, 0x380
 8d                    and	r7, r5
 c5 00 05              ldi16	r5, 0x500
 1d                    add	r7, r5
 f2 2e                 add	r7, r2
 f5 3c                 ld8u	r0, [r7]
 f4 31                 ldsp16	r5, [sp+0xc]
 cd 02                 cmpi.s8	r5, 0x2
 d0 0c                 breq8	0xc <L22>
 f4 a5                 tst8	r5
 d1 0c                 brne8	0xc <L23>
 c5 ff ff              ldi16	r5, 0xffff
 a9                    xor	r6, r5
 f9 18                 and	r0, r6
 d4 06                 jmp8	0x6 <L24>
<L22>:
 f9 1a                 xor	r0, r6
 d4 02                 jmp8	0x2 <L24>
<L23>:
 f9 19                 or	r0, r6
<L24>:
 f3 0c                 st8	[r7], r0
 f4 11                 ldsp16	r5, [sp+0x4]
 f0 30 14              ldsp16	r0, [sp+0x14]
<L25>:
 f1 08                 mov	r1, r0
 f2 3b                 sub	r1, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 29                 cmp	r6, r1
 d2 30                 brult8	0x30 <L29>
 cc 40                 cmpi.s8	r4, 0x40
 d8 2c                 bruge8	0x2c <L29>
 c1 07                 ldi8	r5, 0x7
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 c5 80 03              ldi16	r5, 0x380
 81                    and	r4, r5
 c5 00 05              ldi16	r5, 0x500
 11                    add	r4, r5
 f2 21                 add	r4, r1
 44                    ld8u	r5, [r4]
 f4 33                 ldsp16	r7, [sp+0xc]
 cf 02                 cmpi.s8	r7, 0x2
 d0 0b                 breq8	0xb <L26>
 f4 a7                 tst8	r7
 d1 0a                 brne8	0xa <L27>
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 86                    and	r5, r6
 d4 04                 jmp8	0x4 <L28>
<L26>:
 a6                    xor	r5, r6
 d4 01                 jmp8	0x1 <L28>
<L27>:
 96                    or	r5, r6
<L28>:
 51                    st8	[r4], r5
 f4 11                 ldsp16	r5, [sp+0x4]
<L29>:
 f4 00                 ldsp16	r4, [sp+0x0]
 cc ff                 cmpi.s8	r4, -0x1
 f0 30 16              ldsp16	r0, [sp+0x16]
 da f7 fd              breq16	-0x209 <L4>
 01                    mov	r4, r5
 f4 09                 ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 c1 7f                 ldi8	r5, 0x7f
 f5 26                 cmp	r5, r2
 d2 36                 brult8	0x36 <L33>
 cc 40                 cmpi.s8	r4, 0x40
 d8 32                 bruge8	0x32 <L33>
 04                    mov	r5, r4
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 f4 39                 ldsp16	r5, [sp+0xe]
 c7 80 03              ldi16	r7, 0x380
 87                    and	r5, r7
 c7 00 05              ldi16	r7, 0x500
 17                    add	r5, r7
 f2 26                 add	r5, r2
 f5 36                 ld8u	r2, [r5]
 f4 33                 ldsp16	r7, [sp+0xc]
 cf 02                 cmpi.s8	r7, 0x2
 d0 0c                 breq8	0xc <L30>
 f4 a7                 tst8	r7
 d1 0c                 brne8	0xc <L31>
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 f9 58                 and	r2, r6
 d4 06                 jmp8	0x6 <L32>
<L30>:
 f9 5a                 xor	r2, r6
 d4 02                 jmp8	0x2 <L32>
<L31>:
 f9 59                 or	r2, r6
<L32>:
 f3 06                 st8	[r5], r2
 c1 7f                 ldi8	r5, 0x7f
<L33>:
 f5 25                 cmp	r5, r1
 f0 30 16              ldsp16	r0, [sp+0x16]
 dc af fd              brult16	-0x251 <L4>
 cc 40                 cmpi.s8	r4, 0x40
 dd aa fd              bruge16	-0x256 <L4>
 c1 07                 ldi8	r5, 0x7
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 f4 38                 ldsp16	r4, [sp+0xe]
 c5 80 03              ldi16	r5, 0x380
 81                    and	r4, r5
 c5 00 05              ldi16	r5, 0x500
 11                    add	r4, r5
 f2 21                 add	r4, r1
 44                    ld8u	r5, [r4]
 f4 33                 ldsp16	r7, [sp+0xc]
 cf 02                 cmpi.s8	r7, 0x2
 da 8a fd              breq16	-0x276 <L2>
 f4 a7                 tst8	r7
 d1 08                 brne8	0x8 <L34>
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 86                    and	r5, r6
 e0 7f fd              jmp16	-641 <L3>
<L34>:
 96                    or	r5, r6
 e0 7b fd              jmp16	-645 <L3>
<L35>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
 d4 05                 jmp8	0x5 <L39>
<L36>:
 a6                    xor	r5, r6
 d4 01                 jmp8	0x1 <L38>
<L37>:
 96                    or	r5, r6
<L38>:
 51                    st8	[r4], r5
<L39>:
 d6 18                 adjsp	0x18
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e6                 adjsp	-0x1a
 f0 3f 12              stsp16	[sp+0x12], r7
 f4 70                 stsp16	[sp+0xc], r4
 f2 30                 sub	r0, r0
 f1 2c                 mov	r7, r0
 2e                    sub	r7, r6
 f0 3d 16              stsp16	[sp+0x16], r5
 37                    cmp	r5, r7
 de f4 01              brslt16	0x1f4 <L17>
 f4 30                 ldsp16	r4, [sp+0xc]
 33                    cmp	r4, r7
 de ee 01              brslt16	0x1ee <L17>
 c3 80                 ldi8	r7, 0x80
 06                    mov	r5, r6
 17                    add	r5, r7
 f4 30                 ldsp16	r4, [sp+0xc]
 31                    cmp	r4, r5
 df e4 01              brsge16	0x1e4 <L17>
 06                    mov	r5, r6
 c9 40                 addi.s8	r5, 0x40
 f0 37 16              ldsp16	r7, [sp+0x16]
 3d                    cmp	r7, r5
 df da 01              brsge16	0x1da <L17>
 f0 35 12              ldsp16	r5, [sp+0x12]
 cd 02                 cmpi.s8	r5, 0x2
 d8 3d                 bruge8	0x3d <L0>
 06                    mov	r5, r6
 f4 b5                 dec16	r5
 f1 75                 zext8	r5
 cd 10                 cmpi.s8	r5, 0x10
 d8 34                 bruge8	0x34 <L0>
 f0 35 16              ldsp16	r5, [sp+0x16]
 26                    sub	r5, r6
 f4 30                 ldsp16	r4, [sp+0xc]
 22                    sub	r4, r6
 f4 70                 stsp16	[sp+0xc], r4
 f1 06                 mov	r0, r6
 f2 39                 sub	r1, r1
 f7 60                 add32	q0, q0
 c6 96 5d              ldi16	r6, 0x5d96
 c3 00                 ldi8	r7, 0x0
 f7 6c                 add32	q3, q0
 f0 62 8c              ldp16	r4, [q3]
 08                    mov	r6, r4
 af                    xor	r7, r7
 f0 06 b8 5d           ldi16	r2, 0x5db8
 f0 03 00              ldi8	r3, 0x0
 f7 67                 add32	q1, q3
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 01                 cmpi.s8	r4, 0x1
 db 99 01              brne16	0x199 <L16>
 f4 30                 ldsp16	r4, [sp+0xc]
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 e0 96 01              jmp16	406 <L17>
<L0>:
 06                    mov	r5, r6
 f3 15                 mulu8.w	r5, r5
 f1 1d                 mov	r3, r5
 f1 16                 mov	r2, r6
 f0 3e 10              stsp16	[sp+0x10], r6
<L1>:
 f5 1d                 cmp	r3, r5
 f0 38 14              stsp16	[sp+0x14], r0
 d8 0e                 bruge8	0xe <L3>
 f1 2a                 mov	r6, r2
 1a                    add	r6, r6
<L2>:
 26                    sub	r5, r6
 ca fe                 addi.s8	r6, -0x2
 f4 b2                 dec16	r2
 f4 ad                 inc16	r5
 f5 1d                 cmp	r3, r5
 d2 f5                 brult8	-0xb <L2>
<L3>:
 f4 69                 stsp16	[sp+0xa], r5
 f1 2a                 mov	r6, r2
 f4 30                 ldsp16	r4, [sp+0xc]
 18                    add	r6, r4
 c3 7f                 ldi8	r7, 0x7f
 ce 7f                 cmpi.s8	r6, 0x7f
 fd 3e                 cmov.slt	r7, r6
 08                    mov	r6, r4
 f2 5a                 sub	r6, r2
 a5                    xor	r5, r5
 ce 01                 cmpi.s8	r6, 0x1
 f4 52                 stsp16	[sp+0x4], r6
 fd 6e                 cmov.sge	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 3d                    cmp	r7, r5
 de 3b 01              brslt16	0x13b <L15>
 f0 30 14              ldsp16	r0, [sp+0x14]
 f0 34 16              ldsp16	r4, [sp+0x16]
 f2 04                 add	r0, r4
 f4 18                 ldsp16	r4, [sp+0x6]
 2c                    sub	r7, r4
 f4 af                 inc16	r7
 f0 34 12              ldsp16	r4, [sp+0x12]
 f4 a4                 tst8	r4
 f4 7b                 stsp16	[sp+0xe], r7
 d0 11                 breq8	0x11 <L4>
 cc 01                 cmpi.s8	r4, 0x1
 d1 1a                 brne8	0x1a <L5>
 0b                    mov	r6, r7
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 78                 jmp8	0x78 <L9>
<L4>:
 0b                    mov	r6, r7
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 6b                 jmp8	0x6b <L9>
<L5>:
 f0 0c 40              cmpi.s8	r0, 0x40
 d8 66                 bruge8	0x66 <L9>
 f4 38                 ldsp16	r4, [sp+0xe]
 f1 74                 zext8	r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 12                    add	r4, r6
 c1 80                 ldi8	r5, 0x80
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 0e                    mov	r7, r6
 c4 00 05              ldi16	r4, 0x500
 1c                    add	r7, r4
 f4 63                 stsp16	[sp+0x8], r7
 29                    sub	r6, r5
 f0 3e 18              stsp16	[sp+0x18], r6
 f1 20                 mov	r4, r0
 f4 40                 stsp16	[sp+0x0], r4
 d4 06                 jmp8	0x6 <L7>
<L6>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 20                 cmp	r4, r0
 d9 43                 brsge8	0x43 <L9>
<L7>:
 f4 03                 ldsp16	r7, [sp+0x0]
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f5 28                 cmp	r6, r0
 f1 20                 mov	r4, r0
 f4 4a                 stsp16	[sp+0x2], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 40                 stsp16	[sp+0x0], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 31                    cmp	r4, r5
 d9 e3                 brsge8	-0x1d <L6>
 f4 02                 ldsp16	r6, [sp+0x0]
 2b                    sub	r6, r7
 f1 0d                 mov	r1, r5
 c5 ff ff              ldi16	r5, 0xffff
 01                    mov	r4, r5
 fa 02                 shl16v	r4, r6
 a1                    xor	r4, r5
 0b                    mov	r6, r7
 c1 07                 ldi8	r5, 0x7
 89                    and	r6, r5
 fa 02                 shl16v	r4, r6
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f1 25                 mov	r5, r1
 f4 22                 ldsp16	r6, [sp+0x8]
 1e                    add	r7, r6
 f0 31 18              ldsp16	r1, [sp+0x18]
<L8>:
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 f6 1e                 st8	[r7+], r6
 f4 a9                 inc16	r1
 f6 29                 tst16	r1
 d1 f6                 brne8	-0xa <L8>
 d4 b7                 jmp8	-0x49 <L6>
<L9>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 f6 2c                 tst16	r4
 f4 3a                 ldsp16	r6, [sp+0xe]
 da 92 00              breq16	0x92 <L15>
 f0 30 16              ldsp16	r0, [sp+0x16]
 f0 35 14              ldsp16	r5, [sp+0x14]
 f2 35                 sub	r0, r5
 f0 35 12              ldsp16	r5, [sp+0x12]
 f4 a5                 tst8	r5
 d0 10                 breq8	0x10 <L10>
 cd 01                 cmpi.s8	r5, 0x1
 d1 18                 brne8	0x18 <L11>
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 73                 jmp8	0x73 <L15>
<L10>:
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 67                 jmp8	0x67 <L15>
<L11>:
 f0 0c 40              cmpi.s8	r0, 0x40
 d8 62                 bruge8	0x62 <L15>
 f1 76                 zext8	r6
 f4 1b                 ldsp16	r7, [sp+0x6]
 1b                    add	r6, r7
 c1 80                 ldi8	r5, 0x80
 39                    cmp	r6, r5
 01                    mov	r4, r5
 fd 26                 cmov.slt	r4, r6
 0b                    mov	r6, r7
 c5 00 05              ldi16	r5, 0x500
 19                    add	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 f1 0c                 mov	r1, r4
 2c                    sub	r7, r4
 f4 5b                 stsp16	[sp+0x6], r7
 f1 20                 mov	r4, r0
 f4 40                 stsp16	[sp+0x0], r4
 d4 06                 jmp8	0x6 <L13>
<L12>:
 f4 09                 ldsp16	r5, [sp+0x2]
 f5 24                 cmp	r5, r0
 d9 3f                 brsge8	0x3f <L15>
<L13>:
 f4 01                 ldsp16	r5, [sp+0x0]
 0d                    mov	r7, r5
 c2 07                 ldi8	r6, 0x7
 9e                    or	r7, r6
 f5 2c                 cmp	r7, r0
 f1 20                 mov	r4, r0
 f4 4b                 stsp16	[sp+0x2], r7
 fd 27                 cmov.slt	r4, r7
 f4 ac                 inc16	r4
 f4 40                 stsp16	[sp+0x0], r4
 f4 12                 ldsp16	r6, [sp+0x4]
 f5 29                 cmp	r6, r1
 d9 e2                 brsge8	-0x1e <L12>
 f4 03                 ldsp16	r7, [sp+0x0]
 2d                    sub	r7, r5
 c6 ff ff              ldi16	r6, 0xffff
 02                    mov	r4, r6
 fa 03                 shl16v	r4, r7
 a2                    xor	r4, r6
 0d                    mov	r7, r5
 c2 07                 ldi8	r6, 0x7
 8e                    and	r7, r6
 fa 03                 shl16v	r4, r7
 fa 44                 lsl16i	r5, 0x4
 c6 80 0f              ldi16	r6, 0xf80
 86                    and	r5, r6
 f4 22                 ldsp16	r6, [sp+0x8]
 16                    add	r5, r6
 f4 1b                 ldsp16	r7, [sp+0x6]
<L14>:
 49                    ld8u	r6, [r5]
 a8                    xor	r6, r4
 f6 0e                 st8	[r5+], r6
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f6                 brne8	-0xa <L14>
 d4 bb                 jmp8	-0x45 <L12>
<L15>:
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 30 14              ldsp16	r0, [sp+0x14]
 f5 06                 cmp	r0, r6
 d0 15                 breq8	0x15 <L17>
 f1 24                 mov	r5, r0
 15                    add	r5, r5
 c7 ff ff              ldi16	r7, 0xffff
 a7                    xor	r5, r7
 f2 1d                 add	r3, r5
 f4 a8                 inc16	r0
 f4 29                 ldsp16	r5, [sp+0xa]
 e0 79 fe              jmp16	-391 <L1>
<L16>:
 f4 30                 ldsp16	r4, [sp+0xc]
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
<L17>:
 d6 1a                 adjsp	0x1a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::drawBitmap(int, int, unsigned char const AS1*, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 d0                 adjsp	-0x30
 f4 7a                 stsp16	[sp+0xe], r6
 f0 3f 10              stsp16	[sp+0x10], r7
 f1 0d                 mov	r1, r5
 f0 1d 3d              ldsp8u	r5, [sp+0x3d]
 f4 61                 stsp16	[sp+0x8], r5
 f0 18 3c              ldsp8u	r0, [sp+0x3c]
 f0 1f 3b              ldsp8u	r7, [sp+0x3b]
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 de c4 01              brslt16	0x1c4 <L17>
 f0 0d 40              cmpi.s8	r1, 0x40
 df be 01              brsge16	0x1be <L17>
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 2b                    sub	r6, r7
 38                    cmp	r6, r4
 df b5 01              brsge16	0x1b5 <L17>
 f1 2a                 mov	r6, r2
 f2 58                 sub	r6, r0
 f5 29                 cmp	r6, r1
 df ac 01              brsge16	0x1ac <L17>
 f1 29                 mov	r6, r1
 f2 28                 add	r6, r0
 c1 40                 ldi8	r5, 0x40
 ce 40                 cmpi.s8	r6, 0x40
 fd 2e                 cmov.slt	r5, r6
 f0 3d 1a              stsp16	[sp+0x1a], r5
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 2a                 mov	r6, r2
 fd 71                 cmov.sge	r6, r1
 f4 42                 stsp16	[sp+0x0], r6
 cc 01                 cmpi.s8	r4, 0x1
 f1 2a                 mov	r6, r2
 fd 74                 cmov.sge	r6, r4
 f0 3e 18              stsp16	[sp+0x18], r6
 08                    mov	r6, r4
 1b                    add	r6, r7
 c1 80                 ldi8	r5, 0x80
 39                    cmp	r6, r5
 fd 2e                 cmov.slt	r5, r6
 f0 3d 1c              stsp16	[sp+0x1c], r5
 f0 36 18              ldsp16	r6, [sp+0x18]
 39                    cmp	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 df 7a 01              brsge16	0x17a <L17>
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 36                    cmp	r5, r6
 df 73 01              brsge16	0x173 <L17>
 f0 3f 20              stsp16	[sp+0x20], r7
 f2 55                 sub	r5, r1
 c3 f8                 ldi8	r7, 0xf8
 8d                    and	r7, r5
 f0 3f 14              stsp16	[sp+0x14], r7
 07                    mov	r5, r7
 f2 25                 add	r5, r1
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 36                    cmp	r5, r6
 df 5e 01              brsge16	0x15e <L17>
 c2 07                 ldi8	r6, 0x7
 f9 c4                 and	r6, r1
 f4 4a                 stsp16	[sp+0x2], r6
 c6 00 05              ldi16	r6, 0x500
 f0 37 18              ldsp16	r7, [sp+0x18]
 1b                    add	r6, r7
 f0 3e 1e              stsp16	[sp+0x1e], r6
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 2b                    sub	r6, r7
 f4 72                 stsp16	[sp+0xc], r6
 f0 36 14              ldsp16	r6, [sp+0x14]
 2c                    sub	r7, r4
 f1 77                 zext8	r7
 f0 3f 22              stsp16	[sp+0x22], r7
 f4 33                 ldsp16	r7, [sp+0xc]
 f0 39 26              stsp16	[sp+0x26], r1
 f0 38 24              stsp16	[sp+0x24], r0
 d4 17                 jmp8	0x17 <L1>
<L0>:
 f0 36 14              ldsp16	r6, [sp+0x14]
 ca 08                 addi.s8	r6, 0x8
 06                    mov	r5, r6
 f0 31 26              ldsp16	r1, [sp+0x26]
 f2 25                 add	r5, r1
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 34                    cmp	r5, r4
 f0 30 24              ldsp16	r0, [sp+0x24]
 f2 42                 sub	r2, r2
 df 1e 01              brsge16	0x11e <L17>
<L1>:
 f4 08                 ldsp16	r4, [sp+0x2]
 24                    sub	r5, r4
 f0 3d 16              stsp16	[sp+0x16], r5
 f1 20                 mov	r4, r0
 22                    sub	r4, r6
 cc 08                 cmpi.s8	r4, 0x8
 f0 3e 14              stsp16	[sp+0x14], r6
 d2 06                 brult8	0x6 <L2>
 c0 ff                 ldi8	r4, 0xff
 f4 50                 stsp16	[sp+0x4], r4
 d4 09                 jmp8	0x9 <L3>
<L2>:
 c6 ff ff              ldi16	r6, 0xffff
 06                    mov	r5, r6
 fa 08                 shl16v	r6, r4
 a9                    xor	r6, r5
 f4 52                 stsp16	[sp+0x4], r6
<L3>:
 f0 36 16              ldsp16	r6, [sp+0x16]
 f6 2e                 tst16	r6
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 f1 26                 mov	r5, r2
 f4 41                 stsp16	[sp+0x0], r5
 d3 0e                 brslt8	0xe <L4>
 02                    mov	r4, r6
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 11                    add	r4, r5
 f4 40                 stsp16	[sp+0x0], r4
 c4 80 0f              ldi16	r4, 0xf80
<L4>:
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 a5                 tst8	r5
 f1 02                 mov	r0, r2
 d0 11                 breq8	0x11 <L5>
 f0 35 16              ldsp16	r5, [sp+0x16]
 cd 38                 cmpi.s8	r5, 0x38
 d9 0a                 brsge8	0xa <L5>
 c1 80                 ldi8	r5, 0x80
 19                    add	r6, r5
 88                    and	r6, r4
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 19                    add	r6, r5
 f1 06                 mov	r0, r6
<L5>:
 f0 36 14              ldsp16	r6, [sp+0x14]
 fa 93                 lsr16i	r6, 0x3
 f0 34 18              ldsp16	r4, [sp+0x18]
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 34                    cmp	r5, r4
 d0 85                 breq8	-0x7b <L0>
 f0 34 20              ldsp16	r4, [sp+0x20]
 fe 34                 mul16	r6, r4
 f0 34 22              ldsp16	r4, [sp+0x22]
 18                    add	r6, r4
 f0 3e 12              stsp16	[sp+0x12], r6
 a5                    xor	r5, r5
 f0 38 16              stsp16	[sp+0x16], r0
 d4 0c                 jmp8	0xc <L7>
<L6>:
 f4 29                 ldsp16	r5, [sp+0xa]
 c9 08                 addi.s8	r5, 0x8
 f1 75                 zext8	r5
 f4 33                 ldsp16	r7, [sp+0xc]
 37                    cmp	r5, r7
 dd 67 ff              bruge16	-0x99 <L0>
<L7>:
 03                    mov	r4, r7
 21                    sub	r4, r5
 f4 69                 stsp16	[sp+0xa], r5
 f0 02 08              ldi8	r2, 0x8
 cc 08                 cmpi.s8	r4, 0x8
 fc 14                 cmov.ult	r2, r4
 f0 34 12              ldsp16	r4, [sp+0x12]
 11                    add	r4, r5
 08                    mov	r6, r4
 af                    xor	r7, r7
 f4 38                 ldsp16	r4, [sp+0xe]
 f0 35 10              ldsp16	r5, [sp+0x10]
 f7 6e                 add32	q3, q2
 f0 11 28              leasp	r1, 0x28
 f1 21                 mov	r4, r1
 f1 26                 mov	r5, r2
 d7 10                 sys	memcpy_p
 f4 29                 ldsp16	r5, [sp+0xa]
 f4 30                 ldsp16	r4, [sp+0xc]
 31                    cmp	r4, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 d0 ca                 breq8	-0x36 <L6>
 f1 18                 mov	r3, r0
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 1c                 add	r3, r4
 f4 02                 ldsp16	r6, [sp+0x0]
 18                    add	r6, r4
 d4 11                 jmp8	0x11 <L11>
<L8>:
 ed 86 20              ld8u	r4, [r3+0]
 a3                    xor	r4, r7
<L9>:
 ee 86 20              st8	[r3+0], r4
<L10>:
 f4 ae                 inc16	r6
 f4 ab                 inc16	r3
 f4 b2                 dec16	r2
 f6 2a                 tst16	r2
 d0 ae                 breq8	-0x52 <L6>
<L11>:
 f0 6c e3              ld8u	r7, [r1+]
 f4 10                 ldsp16	r4, [sp+0x4]
 8c                    and	r7, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 fa 0c                 shl16v	r7, r4
 f4 00                 ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 d0 28                 breq8	0x28 <L15>
 cd 02                 cmpi.s8	r5, 0x2
 d0 15                 breq8	0x15 <L12>
 f4 a5                 tst8	r5
 d1 17                 brne8	0x17 <L13>
 c4 ff ff              ldi16	r4, 0xffff
 07                    mov	r5, r7
 a4                    xor	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 38                 ld8u	r0, [r6]
 f4 18                 ldsp16	r4, [sp+0x6]
 f9 10                 and	r0, r4
 d4 0a                 jmp8	0xa <L14>
<L12>:
 f5 38                 ld8u	r0, [r6]
 f9 1e                 xor	r0, r7
 d4 04                 jmp8	0x4 <L14>
<L13>:
 f5 38                 ld8u	r0, [r6]
 f9 1d                 or	r0, r7
<L14>:
 f3 08                 st8	[r6], r0
 f0 30 16              ldsp16	r0, [sp+0x16]
<L15>:
 f6 28                 tst16	r0
 d0 ba                 breq8	-0x46 <L10>
 fa a8                 lsr16i	r7, 0x8
 cd 02                 cmpi.s8	r5, 0x2
 c4 ff ff              ldi16	r4, 0xffff
 d0 aa                 breq8	-0x56 <L8>
 f4 a5                 tst8	r5
 d1 07                 brne8	0x7 <L16>
 ac                    xor	r7, r4
 ed 86 20              ld8u	r4, [r3+0]
 83                    and	r4, r7
 d4 a3                 jmp8	-0x5d <L9>
<L16>:
 ed 86 20              ld8u	r4, [r3+0]
 93                    or	r4, r7
 d4 9d                 jmp8	-0x63 <L9>
<L17>:
 d6 30                 adjsp	0x30
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Sprites::drawExternalMask(int, int, unsigned char const AS1*, unsigned char const AS1*, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 c0                 adjsp	-0x40
 f1 05                 mov	r0, r5
 f1 0c                 mov	r1, r4
 f0 34 4b              ldsp16	r4, [sp+0x4b]
 f0 1d 4d              ldsp8u	r5, [sp+0x4d]
 f0 3c 14              stsp16	[sp+0x14], r4
 f0 3d 16              stsp16	[sp+0x16], r5
 f4 62                 stsp16	[sp+0x8], r6
 f4 6b                 stsp16	[sp+0xa], r7
 f0 62 cc              ldp16	r6, [q3]
 06                    mov	r5, r6
 fa 88                 lsr16i	r5, 0x8
 f0 3d 20              stsp16	[sp+0x20], r5
 01                    mov	r4, r5
 c8 07                 addi.s8	r4, 0x7
 fa 73                 lsr16i	r4, 0x3
 f0 3e 22              stsp16	[sp+0x22], r6
 f3 12                 mulu8.w	r4, r6
 f4 78                 stsp16	[sp+0xe], r4
 f0 1d 4e              ldsp8u	r5, [sp+0x4e]
 e1 7c 15              call16	__avm_umulhisi3
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 1d 4f              ldsp8u	r5, [sp+0x4f]
 f4 38                 ldsp16	r4, [sp+0xe]
 e1 70 15              call16	__avm_umulhisi3
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f1 21                 mov	r4, r1
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 de 0f 02              brslt16	0x20f <L11>
 f0 0c 40              cmpi.s8	r0, 0x40
 df 09 02              brsge16	0x209 <L11>
 f0 37 22              ldsp16	r7, [sp+0x22]
 f1 77                 zext8	r7
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 f0 3f 22              stsp16	[sp+0x22], r7
 2b                    sub	r6, r7
 38                    cmp	r6, r4
 df f8 01              brsge16	0x1f8 <L11>
 f1 2a                 mov	r6, r2
 f0 37 20              ldsp16	r7, [sp+0x20]
 2b                    sub	r6, r7
 f5 28                 cmp	r6, r0
 df ed 01              brsge16	0x1ed <L11>
 f1 28                 mov	r6, r0
 f0 37 20              ldsp16	r7, [sp+0x20]
 1b                    add	r6, r7
 f1 24                 mov	r5, r0
 f0 03 40              ldi8	r3, 0x40
 ce 40                 cmpi.s8	r6, 0x40
 fd 1e                 cmov.slt	r3, r6
 cd 01                 cmpi.s8	r5, 0x1
 f1 0a                 mov	r1, r2
 fd 4d                 cmov.sge	r1, r5
 cc 01                 cmpi.s8	r4, 0x1
 fd 54                 cmov.sge	r2, r4
 0c                    mov	r7, r4
 f0 36 22              ldsp16	r6, [sp+0x22]
 1e                    add	r7, r6
 c2 80                 ldi8	r6, 0x80
 3e                    cmp	r7, r6
 fd 37                 cmov.slt	r6, r7
 f1 2f                 mov	r7, r3
 f0 3a 2a              stsp16	[sp+0x2a], r2
 f0 3e 26              stsp16	[sp+0x26], r6
 f5 16                 cmp	r2, r6
 df bd 01              brsge16	0x1bd <L11>
 f5 0f                 cmp	r1, r7
 df b8 01              brsge16	0x1b8 <L11>
 f4 48                 stsp16	[sp+0x2], r4
 f2 38                 sub	r1, r0
 c2 f8                 ldi8	r6, 0xf8
 f9 c4                 and	r6, r1
 02                    mov	r4, r6
 f2 20                 add	r4, r0
 33                    cmp	r4, r7
 df a9 01              brsge16	0x1a9 <L11>
 f0 32 04              ldsp16	r2, [sp+0x4]
 f0 33 06              ldsp16	r3, [sp+0x6]
 f0 30 08              ldsp16	r0, [sp+0x8]
 f0 31 0a              ldsp16	r1, [sp+0xa]
 f7 61                 add32	q0, q1
 f0 38 08              stsp16	[sp+0x8], r0
 f0 39 0a              stsp16	[sp+0xa], r1
 f0 32 14              ldsp16	r2, [sp+0x14]
 f0 33 16              ldsp16	r3, [sp+0x16]
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f7 64                 add32	q1, q0
 f0 3a 14              stsp16	[sp+0x14], r2
 f0 3b 16              stsp16	[sp+0x16], r3
 f0 02 02              ldi8	r2, 0x2
 f2 4b                 sub	r3, r3
 f0 30 08              ldsp16	r0, [sp+0x8]
 f0 31 0a              ldsp16	r1, [sp+0xa]
 f7 64                 add32	q1, q0
 f0 3a 18              stsp16	[sp+0x18], r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 f1 15                 mov	r2, r5
 c1 07                 ldi8	r5, 0x7
 f9 a8                 and	r5, r2
 f4 41                 stsp16	[sp+0x0], r5
 c5 00 05              ldi16	r5, 0x500
 f0 31 2a              ldsp16	r1, [sp+0x2a]
 f2 25                 add	r5, r1
 f0 3d 24              stsp16	[sp+0x24], r5
 f0 33 26              ldsp16	r3, [sp+0x26]
 f2 49                 sub	r3, r1
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 3d                 sub	r1, r5
 f1 71                 zext8	r1
 f0 39 2c              stsp16	[sp+0x2c], r1
 f0 3a 2e              stsp16	[sp+0x2e], r2
 f0 3f 28              stsp16	[sp+0x28], r7
 f0 3b 0c              stsp16	[sp+0xc], r3
 d4 12                 jmp8	0x12 <L1>
<L0>:
 f0 36 1e              ldsp16	r6, [sp+0x1e]
 ca 08                 addi.s8	r6, 0x8
 02                    mov	r4, r6
 f0 32 2e              ldsp16	r2, [sp+0x2e]
 f2 22                 add	r4, r2
 f0 37 28              ldsp16	r7, [sp+0x28]
 33                    cmp	r4, r7
 df 30 01              brsge16	0x130 <L11>
<L1>:
 f4 01                 ldsp16	r5, [sp+0x0]
 21                    sub	r4, r5
 f0 35 20              ldsp16	r5, [sp+0x20]
 26                    sub	r5, r6
 cd 08                 cmpi.s8	r5, 0x8
 f2 39                 sub	r1, r1
 f0 3e 1e              stsp16	[sp+0x1e], r6
 d2 06                 brult8	0x6 <L2>
 c1 ff                 ldi8	r5, 0xff
 f4 49                 stsp16	[sp+0x2], r5
 d4 09                 jmp8	0x9 <L3>
<L2>:
 c7 ff ff              ldi16	r7, 0xffff
 0b                    mov	r6, r7
 fa 09                 shl16v	r6, r5
 ab                    xor	r6, r7
 f4 4a                 stsp16	[sp+0x2], r6
<L3>:
 f6 2c                 tst16	r4
 0c                    mov	r7, r4
 fa 64                 lsl16i	r7, 0x4
 f0 06 80 0f           ldi16	r2, 0xf80
 f1 29                 mov	r6, r1
 f4 52                 stsp16	[sp+0x4], r6
 d3 09                 brslt8	0x9 <L4>
 07                    mov	r5, r7
 f9 a8                 and	r5, r2
 f0 36 24              ldsp16	r6, [sp+0x24]
 16                    add	r5, r6
 f4 51                 stsp16	[sp+0x4], r5
<L4>:
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 a6                 tst8	r6
 f0 39 08              stsp16	[sp+0x8], r1
 d0 12                 breq8	0x12 <L5>
 cc 38                 cmpi.s8	r4, 0x38
 f0 39 08              stsp16	[sp+0x8], r1
 d9 0b                 brsge8	0xb <L5>
 c2 80                 ldi8	r6, 0x80
 1e                    add	r7, r6
 f9 e8                 and	r7, r2
 f0 34 24              ldsp16	r4, [sp+0x24]
 1c                    add	r7, r4
 f4 63                 stsp16	[sp+0x8], r7
<L5>:
 f0 36 1e              ldsp16	r6, [sp+0x1e]
 fa 93                 lsr16i	r6, 0x3
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 f0 35 26              ldsp16	r5, [sp+0x26]
 34                    cmp	r5, r4
 d0 8e                 breq8	-0x72 <L0>
 f0 34 22              ldsp16	r4, [sp+0x22]
 fe 34                 mul16	r6, r4
 f0 34 2c              ldsp16	r4, [sp+0x2c]
 18                    add	r6, r4
 f0 3e 12              stsp16	[sp+0x12], r6
 f2 30                 sub	r0, r0
 d4 11                 jmp8	0x11 <L7>
<L6>:
 f0 30 1c              ldsp16	r0, [sp+0x1c]
 f0 08 08              addi.s8	r0, 0x8
 f1 70                 zext8	r0
 f4 30                 ldsp16	r4, [sp+0xc]
 f1 1c                 mov	r3, r4
 f5 04                 cmp	r0, r4
 dd 6d ff              bruge16	-0x93 <L0>
<L7>:
 f1 23                 mov	r4, r3
 f2 50                 sub	r4, r0
 f0 01 08              ldi8	r1, 0x8
 cc 08                 cmpi.s8	r4, 0x8
 fc 0c                 cmov.ult	r1, r4
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 20                 add	r4, r0
 f1 14                 mov	r2, r4
 f2 4b                 sub	r3, r3
 f0 36 18              ldsp16	r6, [sp+0x18]
 f0 37 1a              ldsp16	r7, [sp+0x1a]
 f7 6d                 add32	q3, q1
 f0 14 38              leasp	r4, 0x38
 f4 78                 stsp16	[sp+0xe], r4
 f1 25                 mov	r5, r1
 d7 10                 sys	memcpy_p
 f0 36 14              ldsp16	r6, [sp+0x14]
 f0 37 16              ldsp16	r7, [sp+0x16]
 f7 67                 add32	q1, q3
 f0 15 30              leasp	r5, 0x30
 01                    mov	r4, r5
 f2 6b                 mov32	q3, q1
 f1 1d                 mov	r3, r5
 f1 25                 mov	r5, r1
 d7 10                 sys	memcpy_p
 f4 3b                 ldsp16	r7, [sp+0xe]
 f0 38 1c              stsp16	[sp+0x1c], r0
 f4 30                 ldsp16	r4, [sp+0xc]
 f5 20                 cmp	r4, r0
 d0 ab                 breq8	-0x55 <L6>
 f0 32 08              ldsp16	r2, [sp+0x8]
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 f2 15                 add	r2, r5
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 04                 mov	r0, r4
 f2 05                 add	r0, r5
 d4 0a                 jmp8	0xa <L9>
<L8>:
 f4 a8                 inc16	r0
 f4 aa                 inc16	r2
 f4 b1                 dec16	r1
 f6 29                 tst16	r1
 d0 91                 breq8	-0x6f <L6>
<L9>:
 f7 1c                 ld8u	r4, [r7+]
 f4 0a                 ldsp16	r6, [sp+0x2]
 82                    and	r4, r6
 f0 6c a7              ld8u	r5, [r3+]
 86                    and	r5, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 fa 06                 shl16v	r5, r6
 fa 02                 shl16v	r4, r6
 f4 12                 ldsp16	r6, [sp+0x4]
 f6 2e                 tst16	r6
 d0 19                 breq8	0x19 <L10>
 09                    mov	r6, r5
 f0 3b 0e              stsp16	[sp+0xe], r3
 f1 1f                 mov	r3, r7
 c7 ff ff              ldi16	r7, 0xffff
 ab                    xor	r6, r7
 f1 2f                 mov	r7, r3
 ed 60 20              ld8u	r3, [r0+0]
 f9 78                 and	r3, r6
 f9 71                 or	r3, r4
 ee 60 20              st8	[r0+0], r3
 f0 33 0e              ldsp16	r3, [sp+0xe]
<L10>:
 f4 22                 ldsp16	r6, [sp+0x8]
 f6 2e                 tst16	r6
 d0 c2                 breq8	-0x3e <L8>
 c6 ff ff              ldi16	r6, 0xffff
 a6                    xor	r5, r6
 fa 88                 lsr16i	r5, 0x8
 ed c4 20              ld8u	r6, [r2+0]
 89                    and	r6, r5
 fa 78                 lsr16i	r4, 0x8
 92                    or	r4, r6
 ee 84 20              st8	[r2+0], r4
 f4 a8                 inc16	r0
 f4 aa                 inc16	r2
 f4 b1                 dec16	r1
 f6 29                 tst16	r1
 d1 b2                 brne8	-0x4e <L9>
 e0 40 ff              jmp16	-192 <L6>
<L11>:
 d6 40                 adjsp	0x40
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::collide(Rect, Rect)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 1c                 mov	r3, r4
 a0                    xor	r4, r4
 ed ca 25              ld8u	r6, [r5+5]
 ed 2a 24              ld8u	r1, [r5+4]
 ed e6 25              ld8u	r7, [r3+5]
 ed 46 24              ld8u	r2, [r3+4]
 f4 a2                 tst8	r2
 d0 43                 breq8	0x43 <L0>
 f4 a7                 tst8	r7
 d0 3f                 breq8	0x3f <L0>
 f4 a1                 tst8	r1
 d0 3b                 breq8	0x3b <L0>
 f4 a6                 tst8	r6
 d0 37                 breq8	0x37 <L0>
 f4 43                 stsp16	[sp+0x0], r7
 f4 4a                 stsp16	[sp+0x2], r6
 69                    ld16	r6, [r5]
 ed 16 20              ld16	r0, [r3+0]
 f5 06                 cmp	r0, r6
 fd 0a                 cmov.slt	r1, r2
 f1 14                 mov	r2, r4
 02                    mov	r4, r6
 f2 50                 sub	r4, r0
 f1 2c                 mov	r7, r0
 2e                    sub	r7, r6
 f5 28                 cmp	r6, r0
 fd 27                 cmov.slt	r4, r7
 f5 21                 cmp	r4, r1
 f1 22                 mov	r4, r2
 d8 19                 bruge8	0x19 <L0>
 ed 9a 22              ld16	r4, [r5+2]
 ed b6 22              ld16	r5, [r3+2]
 34                    cmp	r5, r4
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 02                 ldsp16	r6, [sp+0x0]
 fd 06                 cmov.slt	r0, r6
 08                    mov	r6, r4
 29                    sub	r6, r5
 0d                    mov	r7, r5
 2c                    sub	r7, r4
 31                    cmp	r4, r5
 fd 37                 cmov.slt	r6, r7
 f5 28                 cmp	r6, r0
 f8 14                 cset.ult	r4
<L0>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_2::operator()(int, int) const>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 f1 05                 mov	r0, r5
 f1 1c                 mov	r3, r4
 ed f6 22              ld16	r7, [r3+2]
 f4 42                 stsp16	[sp+0x0], r6
 2e                    sub	r7, r6
 ed 56 20              ld16	r2, [r3+0]
 f2 40                 sub	r2, r0
 ed 26 24              ld8u	r1, [r3+4]
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 3b                 brult8	0x3b <L3>
 cf 40                 cmpi.s8	r7, 0x40
 d8 37                 bruge8	0x37 <L3>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 c7 00 05              ldi16	r7, 0x500
 1d                    add	r7, r5
 f2 2e                 add	r7, r2
 f5 3e                 ld8u	r2, [r7]
 f0 0d 02              cmpi.s8	r1, 0x2
 d0 0c                 breq8	0xc <L0>
 f4 a1                 tst8	r1
 d1 0c                 brne8	0xc <L1>
 c5 ff ff              ldi16	r5, 0xffff
 a9                    xor	r6, r5
 f9 58                 and	r2, r6
 d4 06                 jmp8	0x6 <L2>
<L0>:
 f9 5a                 xor	r2, r6
 d4 02                 jmp8	0x2 <L2>
<L1>:
 f9 59                 or	r2, r6
<L2>:
 f3 0e                 st8	[r7], r2
 ed f6 22              ld16	r7, [r3+2]
 f4 01                 ldsp16	r5, [sp+0x0]
 2d                    sub	r7, r5
 ed 26 24              ld8u	r1, [r3+4]
<L3>:
 ed d6 25              ld16	r6, [r3+5]
 f2 28                 add	r6, r0
 32                    cmp	r4, r6
 d2 33                 brult8	0x33 <L7>
 cf 40                 cmpi.s8	r7, 0x40
 d8 2f                 bruge8	0x2f <L7>
 f1 14                 mov	r2, r4
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 c7 00 05              ldi16	r7, 0x500
 1d                    add	r7, r5
 1e                    add	r7, r6
 4b                    ld8u	r6, [r7]
 f0 0d 02              cmpi.s8	r1, 0x2
 d0 0b                 breq8	0xb <L4>
 f4 a1                 tst8	r1
 d1 0a                 brne8	0xa <L5>
 c5 ff ff              ldi16	r5, 0xffff
 a1                    xor	r4, r5
 88                    and	r6, r4
 d4 04                 jmp8	0x4 <L6>
<L4>:
 a8                    xor	r6, r4
 d4 01                 jmp8	0x1 <L6>
<L5>:
 98                    or	r6, r4
<L6>:
 5e                    st8	[r7], r6
 ed 26 24              ld8u	r1, [r3+4]
 f1 22                 mov	r4, r2
<L7>:
 ed f6 27              ld16	r7, [r3+7]
 f4 01                 ldsp16	r5, [sp+0x0]
 1d                    add	r7, r5
 ed b6 20              ld16	r5, [r3+0]
 f2 54                 sub	r5, r0
 31                    cmp	r4, r5
 d2 39                 brult8	0x39 <L11>
 cf 40                 cmpi.s8	r7, 0x40
 d8 35                 bruge8	0x35 <L11>
 f1 14                 mov	r2, r4
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 c7 00 05              ldi16	r7, 0x500
 1c                    add	r7, r4
 1d                    add	r7, r5
 47                    ld8u	r5, [r7]
 f0 0d 02              cmpi.s8	r1, 0x2
 d0 0b                 breq8	0xb <L8>
 f4 a1                 tst8	r1
 d1 0a                 brne8	0xa <L9>
 c4 ff ff              ldi16	r4, 0xffff
 a8                    xor	r6, r4
 86                    and	r5, r6
 d4 04                 jmp8	0x4 <L10>
<L8>:
 a6                    xor	r5, r6
 d4 01                 jmp8	0x1 <L10>
<L9>:
 96                    or	r5, r6
<L10>:
 f1 22                 mov	r4, r2
 5d                    st8	[r7], r5
 ed f6 27              ld16	r7, [r3+7]
 f4 01                 ldsp16	r5, [sp+0x0]
 1d                    add	r7, r5
 ed 26 24              ld8u	r1, [r3+4]
<L11>:
 ed d6 25              ld16	r6, [r3+5]
 f2 28                 add	r6, r0
 32                    cmp	r4, r6
 d2 34                 brult8	0x34 <L15>
 cf 40                 cmpi.s8	r7, 0x40
 d8 30                 bruge8	0x30 <L15>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 f4 41                 stsp16	[sp+0x0], r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 c4 00 05              ldi16	r4, 0x500
 11                    add	r4, r5
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 f0 0d 02              cmpi.s8	r1, 0x2
 d0 0d                 breq8	0xd <L12>
 f4 a1                 tst8	r1
 d1 0e                 brne8	0xe <L13>
 c5 ff ff              ldi16	r5, 0xffff
 f4 03                 ldsp16	r7, [sp+0x0]
 ad                    xor	r7, r5
 8b                    and	r6, r7
 d4 08                 jmp8	0x8 <L14>
<L12>:
 f4 01                 ldsp16	r5, [sp+0x0]
 a9                    xor	r6, r5
 d4 03                 jmp8	0x3 <L14>
<L13>:
 f4 01                 ldsp16	r5, [sp+0x0]
 99                    or	r6, r5
<L14>:
 52                    st8	[r4], r6
<L15>:
 d6 02                 adjsp	0x2
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)::$_0::operator()(int, int) const>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f8                 adjsp	-0x8
 f5 41                 ld16	r1, [r4]
 f4 59                 stsp16	[sp+0x6], r5
 f2 3d                 sub	r1, r5
 ed b8 22              ld16	r5, [r4+2]
 26                    sub	r5, r6
 f4 52                 stsp16	[sp+0x4], r6
 1a                    add	r6, r6
 ed 48 24              ld8u	r2, [r4+4]
 f4 4a                 stsp16	[sp+0x2], r6
 f2 16                 add	r2, r6
 f4 40                 stsp16	[sp+0x0], r4
 ed c8 25              ld8u	r6, [r4+5]
 f4 a6                 tst8	r6
 d0 10                 breq8	0x10 <L0>
 ce 01                 cmpi.s8	r6, 0x1
 d1 50                 brne8	0x50 <L4>
 f1 72                 zext8	r2
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 f1 2e                 mov	r7, r2
 d7 27                 sys	draw_filled_rect_white
 d4 0a                 jmp8	0xa <L1>
<L0>:
 f1 72                 zext8	r2
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 f1 2e                 mov	r7, r2
 d7 28                 sys	draw_filled_rect_black
<L1>:
 f0 31 00              ldsp16	r1, [sp+0x0]
 ed e2 24              ld8u	r7, [r1+4]
 f4 08                 ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 ed b2 22              ld16	r5, [r1+2]
 f4 10                 ldsp16	r4, [sp+0x4]
 24                    sub	r5, r4
 ed 12 26              ld16	r0, [r1+6]
 f4 1a                 ldsp16	r6, [sp+0x6]
 f2 06                 add	r0, r6
 ed 82 25              ld8u	r4, [r1+5]
 f4 a4                 tst8	r4
 d0 0e                 breq8	0xe <L2>
 cc 01                 cmpi.s8	r4, 0x1
 d1 77                 brne8	0x77 <L6>
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 08                 jmp8	0x8 <L3>
<L2>:
 f1 77                 zext8	r7
 f1 20                 mov	r4, r0
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
<L3>:
 d6 08                 adjsp	0x8
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L4>:
 c2 7f                 ldi8	r6, 0x7f
 f5 29                 cmp	r6, r1
 d2 c0                 brult8	-0x40 <L1>
 cd 40                 cmpi.s8	r5, 0x40
 d9 bc                 brsge8	-0x44 <L1>
 f1 72                 zext8	r2
 af                    xor	r7, r7
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 39                    cmp	r6, r5
 d9 b3                 brsge8	-0x4d <L1>
 cd 01                 cmpi.s8	r5, 0x1
 fd 7d                 cmov.sge	r7, r5
 f2 15                 add	r2, r5
 f0 03 40              ldi8	r3, 0x40
 f0 0e 40              cmpi.s8	r2, 0x40
 fd 1a                 cmov.slt	r3, r2
 f5 2f                 cmp	r7, r3
 d9 a1                 brsge8	-0x5f <L1>
 c5 00 05              ldi16	r5, 0x500
 f2 0d                 add	r1, r5
 f0 00 07              ldi8	r0, 0x7
<L5>:
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 2b                 cmp	r6, r3
 f1 13                 mov	r2, r3
 fd 16                 cmov.slt	r2, r6
 f1 22                 mov	r4, r2
 23                    sub	r4, r7
 c5 ff ff              ldi16	r5, 0xffff
 fa 04                 shl16v	r5, r4
 c4 ff ff              ldi16	r4, 0xffff
 a4                    xor	r5, r4
 03                    mov	r4, r7
 f9 80                 and	r4, r0
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 8c                    and	r7, r4
 f2 2d                 add	r7, r1
 43                    ld8u	r4, [r7]
 a1                    xor	r4, r5
 5c                    st8	[r7], r4
 f5 2b                 cmp	r6, r3
 f1 2e                 mov	r7, r2
 d3 d2                 brslt8	-0x2e <L5>
 e0 68 ff              jmp16	-152 <L1>
<L6>:
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 95                 brult8	-0x6b <L3>
 cd 40                 cmpi.s8	r5, 0x40
 d9 91                 brsge8	-0x6f <L3>
 f1 77                 zext8	r7
 a0                    xor	r4, r4
 08                    mov	r6, r4
 2b                    sub	r6, r7
 39                    cmp	r6, r5
 d9 89                 brsge8	-0x77 <L3>
 cd 01                 cmpi.s8	r5, 0x1
 fd 65                 cmov.sge	r4, r5
 1d                    add	r7, r5
 f0 01 40              ldi8	r1, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 fd 0f                 cmov.slt	r1, r7
 f5 21                 cmp	r4, r1
 df 78 ff              brsge16	-0x88 <L3>
 c5 00 05              ldi16	r5, 0x500
 f2 05                 add	r0, r5
<L7>:
 0c                    mov	r7, r4
 c1 07                 ldi8	r5, 0x7
 f1 1d                 mov	r3, r5
 9d                    or	r7, r5
 f4 af                 inc16	r7
 f5 2d                 cmp	r7, r1
 f1 11                 mov	r2, r1
 fd 17                 cmov.slt	r2, r7
 f1 26                 mov	r5, r2
 24                    sub	r5, r4
 c6 ff ff              ldi16	r6, 0xffff
 fa 09                 shl16v	r6, r5
 c5 ff ff              ldi16	r5, 0xffff
 a9                    xor	r6, r5
 04                    mov	r5, r4
 f9 ac                 and	r5, r3
 fa 09                 shl16v	r6, r5
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f2 20                 add	r4, r0
 44                    ld8u	r5, [r4]
 a6                    xor	r5, r6
 51                    st8	[r4], r5
 f5 2d                 cmp	r7, r1
 f1 22                 mov	r4, r2
 d3 d0                 brslt8	-0x30 <L7>
 e0 40 ff              jmp16	-192 <L3>

<Arduboy2::clear()>:
 e1 a9 dd              call16	_ZN12Arduboy2Base5clearEv
 a0                    xor	r4, r4
 f0 f0 14              stm16	[0x114], r4
 f0 f0 12              stm16	[0x112], r4
 ef                    ret
 00                    nop

<Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e4                 adjsp	-0x1c
 f4 5b                 stsp16	[sp+0x6], r7
 f1 1c                 mov	r3, r4
 f0 1f 28              ldsp8u	r7, [sp+0x28]
 f0 19 27              ldsp8u	r1, [sp+0x27]
 f4 69                 stsp16	[sp+0xa], r5
 cd 40                 cmpi.s8	r5, 0x40
 df 74 02              brsge16	0x274 <L17>
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 de 6d 02              brslt16	0x26d <L17>
 f4 a7                 tst8	r7
 da 68 02              breq16	0x268 <L17>
 02                    mov	r4, r6
 c8 81                 addi.s8	r4, -0x7f
 f1 74                 zext8	r4
 06                    mov	r5, r6
 ca e0                 addi.s8	r6, -0x20
 f0 00 a1              ldi8	r0, 0xa1
 f4 43                 stsp16	[sp+0x0], r7
 c3 1f                 ldi8	r7, 0x1f
 f5 20                 cmp	r4, r0
 fc 37                 cmov.ult	r6, r7
 f0 80 1a              ldm8u	r0, [0x11a]
 f4 a0                 tst8	r0
 fb 75                 cmov.ne	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 c4 4c 64              ldi16	r4, 0x644c
 c1 00                 ldi8	r5, 0x0
 c6 29 66              ldi16	r6, 0x6629
 c3 00                 ldi8	r7, 0x0
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 21                 mov	r4, r1
 f4 1a                 ldsp16	r6, [sp+0x6]
 92                    or	r4, r6
 cf 01                 cmpi.s8	r7, 0x1
 d1 43                 brne8	0x43 <L1>
 cc 02                 cmpi.s8	r4, 0x2
 d8 3f                 bruge8	0x3f <L1>
 f0 0f fb              cmpi.s8	r3, -0x5
 de 24 02              brslt16	0x224 <L17>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f9                 cmpi.s8	r4, -0x7
 de 1d 02              brslt16	0x21d <L17>
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d0 12                 breq8	0x12 <L0>
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 06                 ldi8	r6, 0x6
 c3 08                 ldi8	r7, 0x8
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e1 c2 dd              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L0>:
 f4 22                 ldsp16	r6, [sp+0x8]
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 db d6 00              brne16	0xd6 <L4>
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 33 10              ldsp16	r3, [sp+0x10]
 d7 20                 sys	draw_sprite_self_masked
 e0 eb 01              jmp16	491 <L17>
<L1>:
 cf 02                 cmpi.s8	r7, 0x2
 d1 57                 brne8	0x57 <L3>
 cc 02                 cmpi.s8	r4, 0x2
 d8 53                 bruge8	0x53 <L3>
 f0 0f f5              cmpi.s8	r3, -0xb
 de dd 01              brslt16	0x1dd <L17>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f1                 cmpi.s8	r4, -0xf
 de d6 01              brslt16	0x1d6 <L17>
 c4 2b 6b              ldi16	r4, 0x6b2b
 c1 00                 ldi8	r5, 0x0
 c6 99 72              ldi16	r6, 0x7299
 c3 00                 ldi8	r7, 0x0
 f4 a0                 tst8	r0
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d0 12                 breq8	0x12 <L2>
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 0c                 ldi8	r6, 0xc
 c3 10                 ldi8	r7, 0x10
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e1 67 dd              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L2>:
 f4 22                 ldsp16	r6, [sp+0x8]
 f1 76                 zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 db 93 01              brne16	0x193 <L15>
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 d7 20                 sys	draw_sprite_self_masked
 e0 90 01              jmp16	400 <L17>
<L3>:
 c5 fa ff              ldi16	r5, 0xfffa
 f3 37                 mulsu8.w	r5, r7
 f5 27                 cmp	r5, r3
 df 86 01              brsge16	0x186 <L17>
 07                    mov	r5, r7
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f4 2b                 ldsp16	r7, [sp+0xa]
 3b                    cmp	r6, r7
 f4 03                 ldsp16	r7, [sp+0x0]
 df 75 01              brsge16	0x175 <L17>
 f4 1a                 ldsp16	r6, [sp+0x6]
 f5 0e                 cmp	r1, r6
 f8 0e                 cset.ne	r6
 f4 52                 stsp16	[sp+0x4], r6
 f0 39 0c              stsp16	[sp+0xc], r1
 d0 51                 breq8	0x51 <L5>
 cc 02                 cmpi.s8	r4, 0x2
 d8 4d                 bruge8	0x4d <L5>
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 06                 ldi8	r6, 0x6
 03                    mov	r4, r7
 f3 12                 mulu8.w	r4, r6
 f0 30 0b              ldsp16	r0, [sp+0xb]
 f2 24                 add	r5, r0
 cd 40                 cmpi.s8	r5, 0x40
 c3 40                 ldi8	r7, 0x40
 fd 3d                 cmov.slt	r7, r5
 f2 23                 add	r4, r3
 c2 80                 ldi8	r6, 0x80
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 a5                    xor	r5, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 01                    mov	r4, r5
 fd 63                 cmov.sge	r4, r3
 28                    sub	r6, r4
 f1 76                 zext8	r6
 f0 0c 01              cmpi.s8	r0, 0x1
 f4 55                 stsp16	[sp+0x5], r5
 fd 68                 cmov.sge	r5, r0
 2d                    sub	r7, r5
 f1 77                 zext8	r7
 e1 ec dc              call16	_ZN12Arduboy2Base8fillRectEiihhh
 f4 07                 ldsp16	r7, [sp+0x1]
 d6 01                 adjsp	0x1
 c2 05                 ldi8	r6, 0x5
 f4 20                 ldsp16	r4, [sp+0x8]
 f3 12                 mulu8.w	r4, r6
 a5                    xor	r5, r5
 d4 1d                 jmp8	0x1d <L6>
<L4>:
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 33 10              ldsp16	r3, [sp+0x10]
 e0 15 01              jmp16	277 <L16>
<L5>:
 c2 05                 ldi8	r6, 0x5
 c0 06                 ldi8	r4, 0x6
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 0d                 cmp	r1, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f3 16                 mulu8.w	r5, r6
 fb 74                 cmov.ne	r6, r4
 01                    mov	r4, r5
 a5                    xor	r5, r5
<L6>:
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f7 62                 add32	q0, q2
 c0 02                 ldi8	r4, 0x2
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3d 18              stsp16	[sp+0x18], r5
 f1 22                 mov	r4, r2
 23                    sub	r4, r7
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 76                 zext8	r6
 f1 26                 mov	r5, r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 f0 3e 14              stsp16	[sp+0x14], r6
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 de d9 00              brslt16	0xd9 <L17>
 d4 20                 jmp8	0x20 <L8>
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 ad                 inc16	r5
 f1 15                 mov	r2, r5
 f1 72                 zext8	r2
 f0 36 14              ldsp16	r6, [sp+0x14]
 f5 16                 cmp	r2, r6
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 f4 03                 ldsp16	r7, [sp+0x0]
 dd c2 00              bruge16	0xc2 <L17>
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 de b7 00              brslt16	0xb7 <L17>
<L8>:
 f4 79                 stsp16	[sp+0xe], r5
 f0 3a 08              stsp16	[sp+0x8], r2
 f0 34 12              ldsp16	r4, [sp+0x12]
 f5 22                 cmp	r4, r2
 d9 d4                 brsge8	-0x2c <L7>
 f4 39                 ldsp16	r5, [sp+0xe]
 01                    mov	r4, r5
 f1 74                 zext8	r4
 cc 05                 cmpi.s8	r4, 0x5
 d8 12                 bruge8	0x12 <L9>
 01                    mov	r4, r5
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f0 34 16              ldsp16	r4, [sp+0x16]
 f0 35 18              ldsp16	r5, [sp+0x18]
 f7 6e                 add32	q3, q2
 f0 60 8c              ldp8u	r4, [q3]
 d4 01                 jmp8	0x1 <L10>
<L9>:
 a0                    xor	r4, r4
<L10>:
 f0 00 08              ldi8	r0, 0x8
 f4 2a                 ldsp16	r6, [sp+0xa]
<L11>:
 c5 ff ff              ldi16	r5, 0xffff
 f4 13                 ldsp16	r7, [sp+0x4]
 a7                    xor	r5, r7
 f4 a4                 tst8	r4
 f8 07                 cset.eq	r7
 8d                    and	r7, r5
 f4 a7                 tst8	r7
 d1 a4                 brne8	-0x5c <L7>
 f1 16                 mov	r2, r6
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 15                 add	r2, r5
 c1 fe                 ldi8	r5, 0xfe
 f1 0c                 mov	r1, r4
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 f0 03 01              ldi8	r3, 0x1
 d0 17                 breq8	0x17 <L13>
<L12>:
 f1 2d                 mov	r7, r1
 ac                    xor	r7, r4
 f9 ec                 and	r7, r3
 f4 a7                 tst8	r7
 d1 0e                 brne8	0xe <L13>
 f4 03                 ldsp16	r7, [sp+0x0]
 f2 17                 add	r2, r7
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 d1 e9                 brne8	-0x17 <L12>
<L13>:
 f4 11                 ldsp16	r5, [sp+0x4]
 94                    or	r5, r4
 f9 ac                 and	r5, r3
 f4 a5                 tst8	r5
 d0 27                 breq8	0x27 <L14>
 f0 0e 40              cmpi.s8	r2, 0x40
 c3 40                 ldi8	r7, 0x40
 fd 3a                 cmov.slt	r7, r2
 a5                    xor	r5, r5
 ce 01                 cmpi.s8	r6, 0x1
 fd 6e                 cmov.sge	r5, r6
 37                    cmp	r5, r7
 d9 18                 brsge8	0x18 <L14>
 f9 8c                 and	r4, r3
 f4 a4                 tst8	r4
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 1a                 ldsp16	r6, [sp+0x6]
 fb 66                 cmov.ne	r4, r6
 d6 ff                 adjsp	-0x1
 f1 30                 stsp8	[sp+0x0], r4
 2d                    sub	r7, r5
 f4 24                 ldsp16	r4, [sp+0x9]
 f4 06                 ldsp16	r6, [sp+0x1]
 e1 da db              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L14>:
 f4 a0                 tst8	r0
 da 41 ff              breq16	-0xbf <L7>
 f0 0e 40              cmpi.s8	r2, 0x40
 f1 2a                 mov	r6, r2
 f1 21                 mov	r4, r1
 d3 85                 brslt8	-0x7b <L11>
 e0 35 ff              jmp16	-203 <L7>
<L15>:
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
<L16>:
 d7 21                 sys	draw_sprite_erase
<L17>:
 d6 1c                 adjsp	0x1c
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2::write(unsigned char const*, unsigned int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 0d                 mov	r1, r5
 f4 42                 stsp16	[sp+0x0], r6
 f6 2e                 tst16	r6
 da a7 00              breq16	0xa7 <L8>
 f0 90 1a              ldm8u	r4, [0x11a]
 f2 30                 sub	r0, r0
 f0 33 00              ldsp16	r3, [sp+0x0]
 d4 18                 jmp8	0x18 <L2>
<L0>:
 f0 90 18              ldm8u	r4, [0x118]
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 d4 14              ldm16	r5, [0x114]
 14                    add	r5, r4
 f0 f4 14              stm16	[0x114], r5
 a0                    xor	r4, r4
 f0 f0 12              stm16	[0x112], r4
<L1>:
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 da 85 00              breq16	0x85 <L8>
<L2>:
 04                    mov	r5, r4
 f0 6c c3              ld8u	r6, [r1+]
 ce 0d                 cmpi.s8	r6, 0xd
 c3 01                 ldi8	r7, 0x1
 d1 07                 brne8	0x7 <L3>
 83                    and	r4, r7
 f4 a4                 tst8	r4
 f1 20                 mov	r4, r0
 d0 e8                 breq8	-0x18 <L1>
<L3>:
 ce 0a                 cmpi.s8	r6, 0xa
 d1 05                 brne8	0x5 <L4>
 87                    and	r5, r7
 f4 a5                 tst8	r5
 d0 ce                 breq8	-0x32 <L0>
<L4>:
 f0 c8 12              ldm16	r2, [0x112]
 f0 94 19              ldm8u	r5, [0x119]
 f4 a5                 tst8	r5
 d0 26                 breq8	0x26 <L5>
 f0 90 18              ldm8u	r4, [0x118]
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 f0 00 80              ldi8	r0, 0x80
 f2 05                 add	r0, r5
 f0 dc 14              ldm16	r7, [0x114]
 f5 02                 cmp	r0, r2
 d9 1a                 brsge8	0x1a <L6>
 f4 09                 ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 17                    add	r5, r7
 f2 42                 sub	r2, r2
 f0 e8 12              stm16	[0x112], r2
 f0 f4 14              stm16	[0x114], r5
 d4 0b                 jmp8	0xb <L7>
<L5>:
 f0 94 18              ldm8u	r5, [0x118]
 f4 49                 stsp16	[sp+0x2], r5
 f0 d4 14              ldm16	r5, [0x114]
 d4 01                 jmp8	0x1 <L7>
<L6>:
 07                    mov	r5, r7
<L7>:
 f0 9c 16              ldm8u	r7, [0x116]
 f0 80 17              ldm8u	r0, [0x117]
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f1 22                 mov	r4, r2
 e1 d4 fc              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 18              ldm8u	r5, [0x118]
 f3 14                 mulu8.w	r5, r4
 f0 d0 12              ldm16	r4, [0x112]
 11                    add	r4, r5
 f0 f0 12              stm16	[0x112], r4
 f0 90 1a              ldm8u	r4, [0x11a]
 f2 30                 sub	r0, r0
 f4 b3                 dec16	r3
 f6 2b                 tst16	r3
 db 7b ff              brne16	-0x85 <L2>
<L8>:
 f4 00                 ldsp16	r4, [sp+0x0]
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

<Arduboy2::print(char const AS1*)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ea                 adjsp	-0x16
 f2 67                 mov32	q1, q3
 d7 15                 sys	strlen_p
 f1 0c                 mov	r1, r4
 f0 0d 10              cmpi.s8	r1, 0x10
 f0 39 04              stsp16	[sp+0x4], r1
 d2 1f                 brult8	0x1f <L1>
<L0>:
 f0 10 06              leasp	r0, 0x6
 f1 20                 mov	r4, r0
 f2 6b                 mov32	q3, q1
 c1 10                 ldi8	r5, 0x10
 d7 10                 sys	memcpy_p
 f1 24                 mov	r5, r0
 c2 10                 ldi8	r6, 0x10
 e1 1a ff              call16	_ZN8Arduboy25writeEPKhj
 c0 10                 ldi8	r4, 0x10
 a5                    xor	r5, r5
 f7 66                 add32	q1, q2
 f0 09 f0              addi.s8	r1, -0x10
 f0 0d 10              cmpi.s8	r1, 0x10
 d8 e1                 bruge8	-0x1f <L0>
<L1>:
 f1 25                 mov	r5, r1
 f4 ad                 inc16	r5
 f0 10 06              leasp	r0, 0x6
 f1 20                 mov	r4, r0
 f2 6b                 mov32	q3, q1
 d7 10                 sys	memcpy_p
 f1 24                 mov	r5, r0
 f1 29                 mov	r6, r1
 e1 f9 fe              call16	_ZN8Arduboy25writeEPKhj
 f2 01                 add	r0, r1
 ed 80 20              ld8u	r4, [r0+0]
 f4 a4                 tst8	r4
 da c3 00              breq16	0xc3 <L11>
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f7 66                 add32	q1, q2
 f0 60 c4              ldp8u	r6, [q1]
 f4 a6                 tst8	r6
 da b6 00              breq16	0xb6 <L11>
 f0 90 1a              ldm8u	r4, [0x11a]
 f0 31 04              ldsp16	r1, [sp+0x4]
 d4 0e                 jmp8	0xe <L5>
<L2>:
 a0                    xor	r4, r4
<L3>:
 f0 31 04              ldsp16	r1, [sp+0x4]
<L4>:
 f4 a9                 inc16	r1
 f0 60 c4              ldp8u	r6, [q1]
 f4 a6                 tst8	r6
 da a3 00              breq16	0xa3 <L12>
<L5>:
 f0 39 04              stsp16	[sp+0x4], r1
 f2 61                 mov32	q0, q1
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 ce 0d                 cmpi.s8	r6, 0xd
 c1 01                 ldi8	r5, 0x1
 d1 06                 brne8	0x6 <L6>
 0c                    mov	r7, r4
 8d                    and	r7, r5
 f4 a7                 tst8	r7
 d0 da                 breq8	-0x26 <L2>
<L6>:
 ce 0a                 cmpi.s8	r6, 0xa
 d1 18                 brne8	0x18 <L7>
 81                    and	r4, r5
 f4 a4                 tst8	r4
 d1 13                 brne8	0x13 <L7>
 f0 90 18              ldm8u	r4, [0x118]
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 d4 14              ldm16	r5, [0x114]
 14                    add	r5, r4
 f0 f4 14              stm16	[0x114], r5
 a0                    xor	r4, r4
 f0 f0 12              stm16	[0x112], r4
 d4 bf                 jmp8	-0x41 <L3>
<L7>:
 f0 d0 12              ldm16	r4, [0x112]
 f0 94 19              ldm8u	r5, [0x119]
 f4 a5                 tst8	r5
 f0 31 04              ldsp16	r1, [sp+0x4]
 f4 40                 stsp16	[sp+0x0], r4
 d0 27                 breq8	0x27 <L8>
 f0 90 18              ldm8u	r4, [0x118]
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 c0 14              ldm16	r0, [0x114]
 f4 00                 ldsp16	r4, [sp+0x0]
 3c                    cmp	r7, r4
 d9 1c                 brsge8	0x1c <L9>
 f4 09                 ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 24                 add	r5, r0
 a0                    xor	r4, r4
 f4 40                 stsp16	[sp+0x0], r4
 f0 f0 12              stm16	[0x112], r4
 f0 f4 14              stm16	[0x114], r5
 d4 0c                 jmp8	0xc <L10>
<L8>:
 f0 94 18              ldm8u	r5, [0x118]
 f4 49                 stsp16	[sp+0x2], r5
 f0 d4 14              ldm16	r5, [0x114]
 d4 02                 jmp8	0x2 <L10>
<L9>:
 f1 24                 mov	r5, r0
<L10>:
 f0 9c 16              ldm8u	r7, [0x116]
 f0 80 17              ldm8u	r0, [0x117]
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f4 08                 ldsp16	r4, [sp+0x2]
 e1 b0 fb              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 18              ldm8u	r5, [0x118]
 f3 14                 mulu8.w	r5, r4
 f0 d0 12              ldm16	r4, [0x112]
 11                    add	r4, r5
 f0 f0 12              stm16	[0x112], r4
 f0 90 1a              ldm8u	r4, [0x11a]
 e0 56 ff              jmp16	-170 <L4>
<L11>:
 f0 31 04              ldsp16	r1, [sp+0x4]
<L12>:
 f1 21                 mov	r4, r1
 d6 16                 adjsp	0x16
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2::print(long, int)>:
 b2                    push16	r2
 b0                    push16	r0
 d6 f0                 adjsp	-0x10
 f0 34 17              ldsp16	r4, [sp+0x17]
 cc 0a                 cmpi.s8	r4, 0xa
 d1 24                 brne8	0x24 <L0>
 f4 42                 stsp16	[sp+0x0], r6
 f4 4b                 stsp16	[sp+0x2], r7
 f0 12 00              leasp	r2, 0x0
 c6 9c 61              ldi16	r6, 0x619c
 c3 00                 ldi8	r7, 0x0
 f0 14 04              leasp	r4, 0x4
 c1 0c                 ldi8	r5, 0xc
 d7 30                 sys	vsnprintf_p
 08                    mov	r6, r4
 f6 2e                 tst16	r6
 d3 16                 brslt8	0x16 <L1>
 f0 15 04              leasp	r5, 0x4
 f1 06                 mov	r0, r6
 e1 f5 fd              call16	_ZN8Arduboy25writeEPKhj
 f1 20                 mov	r4, r0
 d4 0b                 jmp8	0xb <L2>
<L0>:
 d6 fe                 adjsp	-0x2
 f4 40                 stsp16	[sp+0x0], r4
 d5 0b                 call8	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 d4 01                 jmp8	0x1 <L2>
<L1>:
 a0                    xor	r4, r4
<L2>:
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 ba                    pop16	r2
 ef                    ret
 00                    nop

<Arduboy2::print(unsigned long, int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 c9                 adjsp	-0x37
 f2 63                 mov32	q0, q3
 f0 34 42              ldsp16	r4, [sp+0x42]
 f6 2c                 tst16	r4
 d0 1e                 breq8	0x1e <L0>
 04                    mov	r5, r4
 c9 db                 addi.s8	r5, -0x25
 c2 0a                 ldi8	r6, 0xa
 cd dd                 cmpi.s8	r5, -0x23
 fc 26                 cmov.ult	r4, r6
 cc 0a                 cmpi.s8	r4, 0xa
 d9 43                 brsge8	0x43 <L2>
 cc 02                 cmpi.s8	r4, 0x2
 da b5 00              breq16	0xb5 <L5>
 cc 08                 cmpi.s8	r4, 0x8
 d1 49                 brne8	0x49 <L3>
 c6 a4 61              ldi16	r6, 0x61a4
 c3 00                 ldi8	r7, 0x0
 e0 b5 00              jmp16	181 <L7>
<L0>:
 c0 01                 ldi8	r4, 0x1
 f0 94 1a              ldm8u	r5, [0x11a]
 f1 70                 zext8	r0
 f1 10                 mov	r2, r0
 f0 0c 0d              cmpi.s8	r0, 0xd
 d1 05                 brne8	0x5 <L1>
 f4 a5                 tst8	r5
 da c4 00              breq16	0xc4 <L10>
<L1>:
 f0 0e 0a              cmpi.s8	r2, 0xa
 db c5 00              brne16	0xc5 <L11>
 f4 a5                 tst8	r5
 db c0 00              brne16	0xc0 <L11>
 a5                    xor	r5, r5
 f0 f4 12              stm16	[0x112], r5
 f0 94 18              ldm8u	r5, [0x118]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f0 d8 14              ldm16	r6, [0x114]
 19                    add	r6, r5
 f0 f8 14              stm16	[0x114], r6
 e0 a5 00              jmp16	165 <L10>
<L2>:
 cc 0a                 cmpi.s8	r4, 0xa
 d0 7a                 breq8	0x7a <L6>
 cc 10                 cmpi.s8	r4, 0x10
 d1 07                 brne8	0x7 <L3>
 c6 ac 61              ldi16	r6, 0x61ac
 c3 00                 ldi8	r7, 0x0
 d4 74                 jmp8	0x74 <L7>
<L3>:
 f0 03 21              ldi8	r3, 0x21
 a5                    xor	r5, r5
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
<L4>:
 f0 3b 0c              stsp16	[sp+0xc], r3
 d6 fe                 adjsp	-0x2
 f0 14 0a              leasp	r4, 0xa
 f4 40                 stsp16	[sp+0x0], r4
 f0 38 10              stsp16	[sp+0x10], r0
 f0 39 12              stsp16	[sp+0x12], r1
 f2 68                 mov32	q2, q0
 f4 0a                 ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 e1 ec 0b              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f4 22                 ldsp16	r6, [sp+0x8]
 f4 2b                 ldsp16	r7, [sp+0xa]
 02                    mov	r4, r6
 c1 30                 ldi8	r5, 0x30
 91                    or	r4, r5
 f1 16                 mov	r2, r6
 f0 0a 37              addi.s8	r2, 0x37
 f0 00 0a              ldi8	r0, 0xa
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 fc 14                 cmov.ult	r2, r4
 f4 b3                 dec16	r3
 f0 16 16              leasp	r6, 0x16
 f2 2b                 add	r6, r3
 f3 0a                 st8	[r6], r2
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f0 69 08              cmp32	q0, q2
 f0 30 04              ldsp16	r0, [sp+0x4]
 f0 31 06              ldsp16	r1, [sp+0x6]
 d8 ac                 bruge8	-0x54 <L4>
 f0 00 22              ldi8	r0, 0x22
 f4 30                 ldsp16	r4, [sp+0xc]
 f2 34                 sub	r0, r4
 06                    mov	r5, r6
 f1 28                 mov	r6, r0
 d4 26                 jmp8	0x26 <L8>
<L5>:
 c6 a0 61              ldi16	r6, 0x61a0
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L7>
<L6>:
 c6 a8 61              ldi16	r6, 0x61a8
 c3 00                 ldi8	r7, 0x0
<L7>:
 f0 38 12              stsp16	[sp+0x12], r0
 f0 39 14              stsp16	[sp+0x14], r1
 f0 12 12              leasp	r2, 0x12
 f0 14 16              leasp	r4, 0x16
 c1 21                 ldi8	r5, 0x21
 d7 30                 sys	vsnprintf_p
 08                    mov	r6, r4
 f6 2e                 tst16	r6
 d3 0c                 brslt8	0xc <L9>
 f0 15 16              leasp	r5, 0x16
 f1 06                 mov	r0, r6
<L8>:
 e1 e1 fc              call16	_ZN8Arduboy25writeEPKhj
 f1 20                 mov	r4, r0
 d4 01                 jmp8	0x1 <L10>
<L9>:
 a0                    xor	r4, r4
<L10>:
 d6 37                 adjsp	0x37
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L11>:
 f1 04                 mov	r0, r4
 f0 cc 12              ldm16	r3, [0x112]
 f0 94 19              ldm8u	r5, [0x119]
 f4 a5                 tst8	r5
 d0 22                 breq8	0x22 <L12>
 f0 90 18              ldm8u	r4, [0x118]
 c5 fb ff              ldi16	r5, 0xfffb
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 c4 14              ldm16	r1, [0x114]
 f5 2f                 cmp	r7, r3
 d9 18                 brsge8	0x18 <L13>
 04                    mov	r5, r4
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 25                 add	r5, r1
 f2 4b                 sub	r3, r3
 f0 ec 12              stm16	[0x112], r3
 f0 f4 14              stm16	[0x114], r5
 d4 0a                 jmp8	0xa <L14>
<L12>:
 f0 90 18              ldm8u	r4, [0x118]
 f0 d4 14              ldm16	r5, [0x114]
 d4 02                 jmp8	0x2 <L14>
<L13>:
 f1 25                 mov	r5, r1
<L14>:
 f0 9c 16              ldm8u	r7, [0x116]
 f0 98 17              ldm8u	r6, [0x117]
 d6 fe                 adjsp	-0x2
 f1 34                 stsp8	[sp+0x1], r4
 f1 32                 stsp8	[sp+0x0], r6
 f1 23                 mov	r4, r3
 f1 2a                 mov	r6, r2
 e1 f8 f9              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 18              ldm8u	r5, [0x118]
 f3 14                 mulu8.w	r5, r4
 f0 d0 12              ldm16	r4, [0x112]
 11                    add	r4, r5
 f0 f0 12              stm16	[0x112], r4
 f1 20                 mov	r4, r0
 d4 9a                 jmp8	-0x66 <L10>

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
 e1 24 01              call16	__avm_trap_lookup
 c4 00 05              ldi16	r4, 0x500
 a5                    xor	r5, r5
 c6 00 04              ldi16	r6, 0x400
 e1 13 0a              call16	memset
 c4 4e 87              ldi16	r4, 0x874e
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
 c6 1f 87              ldi16	r6, 0x871f
 c3 00                 ldi8	r7, 0x0
 d4 13                 jmp8	0x13 <L3>
<L0>:
 c6 2f 87              ldi16	r6, 0x872f
 c3 00                 ldi8	r7, 0x0
 d4 0c                 jmp8	0xc <L3>
<L1>:
 c6 10 87              ldi16	r6, 0x8710
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L3>
<L2>:
 c6 41 87              ldi16	r6, 0x8741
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
 c6 9b 86              ldi16	r6, 0x869b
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
 d0 16                 breq8	0x16 <L4>
 f4 40                 stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 c6 ac 86              ldi16	r6, 0x86ac
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 f1 11                 mov	r2, r1
 d7 36                 sys	draw_textfv_p
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 d4 0a                 jmp8	0xa <L5>
<L4>:
 c6 b5 86              ldi16	r6, 0x86b5
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 d7 34                 sys	draw_text_p
<L5>:
 c6 23 02              ldi16	r6, 0x223
 f7 34                 ld16	r4, [r6+]
 46                    ld8u	r5, [r6]
 f0 69 84              cmp32	q2, q1
 d0 1d                 breq8	0x1d <L6>
 f4 40                 stsp16	[sp+0x0], r4
 f1 39                 stsp8	[sp+0x2], r5
 c4 26 02              ldi16	r4, 0x226
 f0 6a 88              ld32	q2, [r4]
 f4 4c                 stsp16	[sp+0x3], r4
 f4 55                 stsp16	[sp+0x5], r5
 f0 12 00              leasp	r2, 0x0
 c6 ba 86              ldi16	r6, 0x86ba
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 36                 sys	draw_textfv_p
 d4 0a                 jmp8	0xa <L7>
<L6>:
 c6 c4 86              ldi16	r6, 0x86c4
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 34                 sys	draw_text_p
<L7>:
 ed 90 28              ld16	r4, [r0+8]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 2a              ld16	r4, [r0+10]
 f4 48                 stsp16	[sp+0x2], r4
 f0 12 00              leasp	r2, 0x0
 c6 c8 86              ldi16	r6, 0x86c8
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 1d                 ldi8	r5, 0x1d
 d7 36                 sys	draw_textfv_p
 ed 90 2c              ld16	r4, [r0+12]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 2e              ld16	r4, [r0+14]
 f4 48                 stsp16	[sp+0x2], r4
 c6 d8 86              ldi16	r6, 0x86d8
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 23                 ldi8	r5, 0x23
 d7 36                 sys	draw_textfv_p
 ed 90 30              ld16	r4, [r0+16]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 32              ld16	r4, [r0+18]
 f4 48                 stsp16	[sp+0x2], r4
 c6 e8 86              ldi16	r6, 0x86e8
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 29                 ldi8	r5, 0x29
 d7 36                 sys	draw_textfv_p
 ed 90 34              ld16	r4, [r0+20]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 36              ld16	r4, [r0+22]
 f4 48                 stsp16	[sp+0x2], r4
 c6 f8 86              ldi16	r6, 0x86f8
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 2f                 ldi8	r5, 0x2f
 d7 36                 sys	draw_textfv_p
 ed 80 26              ld8u	r4, [r0+6]
 f4 40                 stsp16	[sp+0x0], r4
 c6 08 87              ldi16	r6, 0x8708
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 35                 ldi8	r5, 0x35
 d7 36                 sys	draw_textfv_p
 a0                    xor	r4, r4
 d7 1d                 sys	display
<L8>:
 d4 fe                 jmp8	-0x2 <L8>

<__avm_trap_lookup>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 a2                 adjsp	-0x5e
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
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
 d2 76                 brult8	0x76 <L0>
 f0 60 e8              ldp8u	r7, [q2]
 cf 41                 cmpi.s8	r7, 0x41
 d1 6f                 brne8	0x6f <L0>
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 56                 cmpi.s8	r7, 0x56
 d1 5f                 brne8	0x5f <L0>
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 cf 44                 cmpi.s8	r7, 0x44
 d1 51                 brne8	0x51 <L0>
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 31                 cmpi.s8	r7, 0x31
 d1 41                 brne8	0x41 <L0>
 f0 02 04              ldi8	r2, 0x4
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 63 00              ldp24	q0, [q0]
 f0 38 1e              stsp16	[sp+0x1e], r0
 f0 39 20              stsp16	[sp+0x20], r1
 f0 00 07              ldi8	r0, 0x7
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 cf 05                 cmpi.s8	r7, 0x5
 d1 21                 brne8	0x21 <L0>
 f0 00 08              ldi8	r0, 0x8
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 f4 a7                 tst8	r7
 d1 13                 brne8	0x13 <L0>
 f0 00 09              ldi8	r0, 0x9
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 63 00              ldp24	q0, [q0]
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 f0 69 04              cmp32	q0, q1
 d0 07                 breq8	0x7 <L1>
<L0>:
 d6 5e                 adjsp	0x5e
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L1>:
 f0 02 2f              ldi8	r2, 0x2f
 f2 4b                 sub	r3, r3
 f0 30 1e              ldsp16	r0, [sp+0x1e]
 f0 31 20              ldsp16	r1, [sp+0x20]
 f0 69 04              cmp32	q0, q1
 d2 e9                 brult8	-0x17 <L0>
 f2 30                 sub	r0, r0
 f0 05 00 01           ldi16	r1, 0x100
 f7 72                 sub32	q0, q2
 f0 32 1e              ldsp16	r2, [sp+0x1e]
 f0 33 20              ldsp16	r3, [sp+0x20]
 f0 69 04              cmp32	q0, q1
 f0 02 2f              ldi8	r2, 0x2f
 f2 4b                 sub	r3, r3
 d2 d1                 brult8	-0x2f <L0>
 f0 00 0c              ldi8	r0, 0xc
 f2 39                 sub	r1, r1
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
 f7 62                 add32	q0, q2
 f0 38 14              stsp16	[sp+0x14], r0
 f0 39 16              stsp16	[sp+0x16], r1
 a0                    xor	r4, r4
 f0 3e 1c              stsp16	[sp+0x1c], r6
<L2>:
 f0 00 07              ldi8	r0, 0x7
 0c                    mov	r7, r4
 fe 38                 mul16	r7, r0
 f1 07                 mov	r0, r7
 f2 39                 sub	r1, r1
 0c                    mov	r7, r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 f0 35 16              ldsp16	r5, [sp+0x16]
 f7 62                 add32	q0, q2
 f0 38 04              stsp16	[sp+0x4], r0
 f0 39 06              stsp16	[sp+0x6], r1
 f2 69                 mov32	q2, q1
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 61                 add32	q0, q1
 f2 66                 mov32	q1, q2
 f0 63 80              ldp24	q2, [q0]
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 3d 12              stsp16	[sp+0x12], r5
 f0 30 04              ldsp16	r0, [sp+0x4]
 f0 31 06              ldsp16	r1, [sp+0x6]
 c0 04                 ldi8	r4, 0x4
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f0 63 80              ldp24	q2, [q0]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 60 88              ldp8u	r4, [q2]
 f4 53                 stsp16	[sp+0x4], r7
 f4 af                 inc16	r7
 f0 3c 18              stsp16	[sp+0x18], r4
 3c                    cmp	r7, r4
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 39                 ldsp16	r5, [sp+0xe]
 db 67 ff              brne16	-0x99 <L0>
 f0 30 10              ldsp16	r0, [sp+0x10]
 f0 31 12              ldsp16	r1, [sp+0x12]
 f0 69 04              cmp32	q0, q1
 db 5b ff              brne16	-0xa5 <L0>
 d6 fa                 adjsp	-0x6
 f0 17 28              leasp	r7, 0x28
 f4 53                 stsp16	[sp+0x4], r7
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f0 38 00              stsp16	[sp+0x0], r0
 f0 39 02              stsp16	[sp+0x2], r1
 f2 61                 mov32	q0, q1
 f7 62                 add32	q0, q2
 f0 17 3e              leasp	r7, 0x3e
 03                    mov	r4, r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 6a                 mov32	q3, q0
 e1 6f 05              call16	open_section
 d6 06                 adjsp	0x6
 0c                    mov	r7, r4
 f1 77                 zext8	r7
 f4 a7                 tst8	r7
 da 2f ff              breq16	-0xd1 <L0>
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f7 66                 add32	q1, q2
 f0 34 18              ldsp16	r4, [sp+0x18]
 cc 05                 cmpi.s8	r4, 0x5
 db 65 ff              brne16	-0x9b <L2>
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f0 35 20              ldsp16	r5, [sp+0x20]
 f0 69 48              cmp32	q1, q2
 db 15 ff              brne16	-0xeb <L0>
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
 db ed fe              brne16	-0x113 <L0>
 f0 30 40              ldsp16	r0, [sp+0x40]
 f0 31 42              ldsp16	r1, [sp+0x42]
 f0 63 80              ldp24	q2, [q0]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 db dc fe              brne16	-0x124 <L0>
 c0 03                 ldi8	r4, 0x3
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 63 88              ldp24	q2, [q2]
 f0 69 8c              cmp32	q2, q3
 db ce fe              brne16	-0x132 <L0>
 f0 3a 18              stsp16	[sp+0x18], r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 c0 0b                 ldi8	r4, 0xb
 a5                    xor	r5, r5
 f0 38 08              stsp16	[sp+0x8], r0
 f0 39 0a              stsp16	[sp+0xa], r1
 f7 68                 add32	q2, q0
 f0 60 88              ldp8u	r4, [q2]
 f4 a4                 tst8	r4
 db b5 fe              brne16	-0x14b <L0>
 f0 34 54              ldsp16	r4, [sp+0x54]
 f6 2c                 tst16	r4
 da fb 00              breq16	0xfb <L5>
 f0 36 38              ldsp16	r6, [sp+0x38]
 f0 37 3a              ldsp16	r7, [sp+0x3a]
 f0 3e 10              stsp16	[sp+0x10], r6
 f0 3f 12              stsp16	[sp+0x12], r7
 a5                    xor	r5, r5
 aa                    xor	r6, r6
 af                    xor	r7, r7
<L3>:
 f2 63                 mov32	q0, q3
 f0 38 04              stsp16	[sp+0x4], r0
 f0 39 06              stsp16	[sp+0x6], r1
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
 f0 30 10              ldsp16	r0, [sp+0x10]
 f0 31 12              ldsp16	r1, [sp+0x12]
 f7 64                 add32	q1, q0
 f0 63 44              ldp24	q1, [q1]
 f0 30 00              ldsp16	r0, [sp+0x0]
 f0 31 02              ldsp16	r1, [sp+0x2]
 f0 69 04              cmp32	q0, q1
 fc 26                 cmov.ult	r4, r6
 fc 2f                 cmov.ult	r5, r7
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 f0 30 04              ldsp16	r0, [sp+0x4]
 f0 31 06              ldsp16	r1, [sp+0x6]
 fc 30                 cmov.ult	r6, r0
 fc 39                 cmov.ult	r7, r1
 f0 69 c8              cmp32	q3, q2
 d2 b8                 brult8	-0x48 <L3>
 f0 32 10              ldsp16	r2, [sp+0x10]
 f0 33 12              ldsp16	r3, [sp+0x12]
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 02                    mov	r4, r6
 07                    mov	r5, r7
 f0 69 c0              cmp32	q3, q0
 da 92 00              breq16	0x92 <L5>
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
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f0 69 8c              cmp32	q2, q3
 d8 70                 bruge8	0x70 <L5>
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
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f2 6b                 mov32	q3, q1
 e1 31 05              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L4>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 f0 37 30              ldsp16	r7, [sp+0x30]
 f0 69 c0              cmp32	q3, q0
 d0 1f                 breq8	0x1f <L4>
 f0 34 22              ldsp16	r4, [sp+0x22]
 f0 35 24              ldsp16	r5, [sp+0x24]
 f7 76                 sub32	q1, q2
 f0 69 c4              cmp32	q3, q1
 d8 12                 bruge8	0x12 <L4>
 f7 6e                 add32	q3, q2
 f0 60 cc              ldp8u	r6, [q3]
 f4 a6                 tst8	r6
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
 da aa fd              breq16	-0x256 <L0>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 32 18              ldsp16	r2, [sp+0x18]
 f0 33 1a              ldsp16	r3, [sp+0x1a]
<L6>:
 f2 68                 mov32	q2, q0
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f2 61                 mov32	q0, q1
 f7 72                 sub32	q0, q2
 f7 80                 lsr32.1	q0
 f7 62                 add32	q0, q2
 f2 68                 mov32	q2, q0
 c2 0c                 ldi8	r6, 0xc
 af                    xor	r7, r7
 e1 39 06              call16	__avm_mulsi3
 f4 22                 ldsp16	r6, [sp+0x8]
 f4 2b                 ldsp16	r7, [sp+0xa]
 f7 6b                 add32	q2, q3
 f0 63 c8              ldp24	q3, [q2]
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f0 69 8c              cmp32	q2, q3
 fc 10                 cmov.ult	r2, r0
 fc 19                 cmov.ult	r3, r1
 c0 01                 ldi8	r4, 0x1
 a5                    xor	r5, r5
 f7 62                 add32	q0, q2
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 04                 cmov.ult	r0, r4
 fc 0d                 cmov.ult	r1, r5
 f0 69 04              cmp32	q0, q1
 d2 c4                 brult8	-0x3c <L6>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 08              cmp32	q0, q2
 da 5c fd              breq16	-0x2a4 <L0>
 c2 0c                 ldi8	r6, 0xc
 af                    xor	r7, r7
 f2 68                 mov32	q2, q0
 e1 03 06              call16	__avm_mulsi3
 f0 32 08              ldsp16	r2, [sp+0x8]
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f7 66                 add32	q1, q2
 c4 f4 ff              ldi16	r4, 0xfff4
 c5 ff ff              ldi16	r5, 0xffff
 f7 69                 add32	q2, q1
 f0 63 88              ldp24	q2, [q2]
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 3d 20              stsp16	[sp+0x20], r5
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
 f4 52                 stsp16	[sp+0x4], r6
 f4 5b                 stsp16	[sp+0x6], r7
 f0 36 44              ldsp16	r6, [sp+0x44]
 f0 37 46              ldsp16	r7, [sp+0x46]
 f7 6e                 add32	q3, q2
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 f7 66                 add32	q1, q2
 f0 60 a4              ldp8u	r5, [q1]
 f4 a5                 tst8	r5
 f8 0c                 cset.ne	r4
 f0 30 48              ldsp16	r0, [sp+0x48]
 f0 31 4a              ldsp16	r1, [sp+0x4a]
 f0 38 18              stsp16	[sp+0x18], r0
 f0 39 1a              stsp16	[sp+0x1a], r1
 f0 69 c0              cmp32	q3, q0
 dd 54 02              bruge16	0x254 <L17>
 f0 34 56              ldsp16	r4, [sp+0x56]
 f0 3c 32              stsp16	[sp+0x32], r4
 f2 39                 sub	r1, r1
 f0 3c 34              stsp16	[sp+0x34], r4
 f0 39 36              stsp16	[sp+0x36], r1
 f4 a5                 tst8	r5
 f8 0c                 cset.ne	r4
 f0 3c 2c              stsp16	[sp+0x2c], r4
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
<L7>:
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f2 66                 mov32	q1, q2
 f0 3a 2e              stsp16	[sp+0x2e], r2
 f0 3b 30              stsp16	[sp+0x30], r3
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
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
 f4 a4                 tst8	r4
 de da 00              brslt16	0xda <L11>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 c8              cmp32	q3, q2
 da 8c fc              breq16	-0x374 <L0>
 f4 22                 ldsp16	r6, [sp+0x8]
 f1 76                 zext8	r6
 c0 0f                 ldi8	r4, 0xf
 82                    and	r4, r6
 f4 ac                 inc16	r4
 a5                    xor	r5, r5
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
 fa 94                 lsr16i	r6, 0x4
 f1 06                 mov	r0, r6
 f2 39                 sub	r1, r1
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f7 63                 add32	q0, q3
 c4 fc ff              ldi16	r4, 0xfffc
 c5 ff ff              ldi16	r5, 0xffff
 f7 62                 add32	q0, q2
<L8>:
 f0 38 08              stsp16	[sp+0x8], r0
 f0 39 0a              stsp16	[sp+0xa], r1
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 3e 14              stsp16	[sp+0x14], r6
<L9>:
 aa                    xor	r6, r6
 c7 00 ff              ldi16	r7, 0xff00
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f7 6e                 add32	q3, q2
 f0 02 01              ldi8	r2, 0x1
 f0 07 00 ff           ldi16	r3, 0xff00
 f0 69 c4              cmp32	q3, q1
 c0 01                 ldi8	r4, 0x1
 f0 3c 26              stsp16	[sp+0x26], r4
 dc 40 fc              brult16	-0x3c0 <L0>
<L10>:
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 03 ff              ldi8	r3, 0xff
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f0 35 20              ldsp16	r5, [sp+0x20]
 f7 76                 sub32	q1, q2
 f0 30 2e              ldsp16	r0, [sp+0x2e]
 f0 31 30              ldsp16	r1, [sp+0x30]
 f2 6a                 mov32	q3, q0
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 f7 6e                 add32	q3, q2
 f0 69 c4              cmp32	q3, q1
 dd 1b fc              bruge16	-0x3e5 <L0>
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f0 35 20              ldsp16	r5, [sp+0x20]
 f7 68                 add32	q2, q0
 f0 36 22              ldsp16	r6, [sp+0x22]
 f0 37 24              ldsp16	r7, [sp+0x24]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 3d 20              stsp16	[sp+0x20], r5
 f0 69 48              cmp32	q1, q2
 dc 8a 01              brult16	0x18a <L19>
 f0 34 18              ldsp16	r4, [sp+0x18]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 f0 69 c8              cmp32	q3, q2
 dd 6a 01              bruge16	0x16a <L18>
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 39                 ldsp16	r5, [sp+0xe]
 f7 68                 add32	q2, q0
 f0 02 40              ldi8	r2, 0x40
 f2 4b                 sub	r3, r3
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
 f0 69 84              cmp32	q2, q1
 f0 34 26              ldsp16	r4, [sp+0x26]
 f0 3c 2c              stsp16	[sp+0x2c], r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 f0 3c 10              stsp16	[sp+0x10], r4
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 db f6 fe              brne16	-0x10a <L7>
 e0 be fb              jmp16	-1090 <L0>
<L11>:
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 80                 cmpi.s8	r4, -0x80
 d1 76                 brne8	0x76 <L12>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 e7 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 da 9c fb              breq16	-0x464 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 cb 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 da 80 fb              breq16	-0x480 <L0>
 f0 30 5a              ldsp16	r0, [sp+0x5a]
 f0 31 5c              ldsp16	r1, [sp+0x5c]
 f0 34 34              ldsp16	r4, [sp+0x34]
 f0 35 36              ldsp16	r5, [sp+0x36]
 f0 38 14              stsp16	[sp+0x14], r0
 f0 69 08              cmp32	q0, q2
 dd 6b fb              bruge16	-0x495 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 2a              leasp	r4, 0x2a
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 9a 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 da 4f fb              breq16	-0x4b1 <L0>
 f0 34 28              ldsp16	r4, [sp+0x28]
 f0 35 2a              ldsp16	r5, [sp+0x2a]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 e0 e6 fe              jmp16	-282 <L9>
<L12>:
 c2 ff                 ldi8	r6, 0xff
 f4 20                 ldsp16	r4, [sp+0x8]
 a5                    xor	r5, r5
 82                    and	r4, r6
 f4 22                 ldsp16	r6, [sp+0x8]
 ce 93                 cmpi.s8	r6, -0x6d
 d2 23                 brult8	0x23 <L14>
 c6 6e ff              ldi16	r6, 0xff6e
 c7 ff ff              ldi16	r7, 0xffff
 f7 6b                 add32	q2, q3
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f0 3d 30              stsp16	[sp+0x30], r5
<L13>:
 a0                    xor	r4, r4
 f0 3c 26              stsp16	[sp+0x26], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 3e 14              stsp16	[sp+0x14], r6
 e0 d3 fe              jmp16	-301 <L10>
<L14>:
 c6 82 ff              ldi16	r6, 0xff82
 f4 23                 ldsp16	r7, [sp+0x8]
 3b                    cmp	r6, r7
 d2 24                 brult8	0x24 <L15>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 3a 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 da ef fa              breq16	-0x511 <L0>
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 82                 cmpi.s8	r4, -0x7e
 d0 c1                 breq8	-0x3f <L13>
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
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 c8              cmp32	q3, q2
 da cd fa              breq16	-0x533 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 fc 01              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 da b1 fa              breq16	-0x54f <L0>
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
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f7 63                 add32	q0, q3
 e0 2a fe              jmp16	-470 <L8>
<L17>:
 f0 35 56              ldsp16	r5, [sp+0x56]
 f0 3d 32              stsp16	[sp+0x32], r5
 f4 a4                 tst8	r4
 da 87 fa              breq16	-0x579 <L0>
 d4 20                 jmp8	0x20 <L20>
<L18>:
 f0 34 26              ldsp16	r4, [sp+0x26]
 f0 3c 2c              stsp16	[sp+0x2c], r4
 f0 36 14              ldsp16	r6, [sp+0x14]
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
<L19>:
 f0 34 2c              ldsp16	r4, [sp+0x2c]
 f4 a4                 tst8	r4
 f8 0c                 cset.ne	r4
 f4 a4                 tst8	r4
 da 65 fa              breq16	-0x59b <L0>
<L20>:
 f0 34 10              ldsp16	r4, [sp+0x10]
 f0 35 32              ldsp16	r5, [sp+0x32]
 31                    cmp	r4, r5
 dd 5b fa              bruge16	-0x5a5 <L0>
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
 f4 40                 stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f2 6a                 mov32	q3, q0
 e1 65 01              call16	read_uleb128
 d6 02                 adjsp	0x2
 f1 74                 zext8	r4
 f4 a4                 tst8	r4
 d0 23                 breq8	0x23 <L21>
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 f0 37 30              ldsp16	r7, [sp+0x30]
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 c8              cmp32	q3, q2
 d0 16                 breq8	0x16 <L21>
 f0 34 22              ldsp16	r4, [sp+0x22]
 f0 35 24              ldsp16	r5, [sp+0x24]
 f7 72                 sub32	q0, q2
 f0 69 c0              cmp32	q3, q0
 d8 09                 bruge8	0x9 <L21>
 f7 6e                 add32	q3, q2
 f0 60 cc              ldp8u	r6, [q3]
 f4 a6                 tst8	r6
 d0 0d                 breq8	0xd <L22>
<L21>:
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 c8 03                 addi.s8	r4, 0x3
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f7 46                 st16	[r4+], r6
 53                    st8	[r4], r7
 e0 eb f9              jmp16	-1557 <L0>
<L22>:
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 ca 03                 addi.s8	r6, 0x3
 f7 54                 st16	[r6+], r4
 59                    st8	[r6], r5
 f1 75                 zext8	r5
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 da d9 f9              breq16	-0x627 <L0>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 c8 06                 addi.s8	r4, 0x6
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 6b c8              st32	[r4], q3
 e0 ca f9              jmp16	-1590 <L0>

<open_section>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f4 60                 stsp16	[sp+0x8], r4
 f0 34 19              ldsp16	r4, [sp+0x19]
 f0 32 15              ldsp16	r2, [sp+0x15]
 f0 33 17              ldsp16	r3, [sp+0x17]
 cd 04                 cmpi.s8	r5, 0x4
 d0 11                 breq8	0x11 <L0>
 cd 03                 cmpi.s8	r5, 0x3
 d1 1e                 brne8	0x1e <L2>
 f0 00 03              ldi8	r0, 0x3
 f2 39                 sub	r1, r1
 f0 69 40              cmp32	q1, q0
 d8 48                 bruge8	0x48 <L3>
 a0                    xor	r4, r4
 d4 6f                 jmp8	0x6f <L5>
<L0>:
 f7 67                 add32	q1, q3
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 c9 18                 addi.s8	r5, 0x18
 f0 6b 4a              st32	[r5], q1
 c8 14                 addi.s8	r4, 0x14
<L1>:
 f0 6b c8              st32	[r4], q3
 d4 5c                 jmp8	0x5c <L4>
<L2>:
 a0                    xor	r4, r4
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f0 69 40              cmp32	q1, q0
 d2 53                 brult8	0x53 <L5>
 f0 62 8c              ldp16	r4, [q3]
 f4 58                 stsp16	[sp+0x6], r4
 f1 04                 mov	r0, r4
 f2 39                 sub	r1, r1
 f4 a5                 tst8	r5
 d0 4d                 breq8	0x4d <L6>
 cd 01                 cmpi.s8	r5, 0x1
 d1 72                 brne8	0x72 <L7>
 f2 68                 mov32	q2, q0
 f7 6a                 add32	q2, q2
 f7 68                 add32	q2, q0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 68                 add32	q2, q0
 f0 30 06              ldsp16	r0, [sp+0x6]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d1 2c                 brne8	0x2c <L5>
 d4 7f                 jmp8	0x7f <L8>
<L3>:
 f4 58                 stsp16	[sp+0x6], r4
 f0 63 8c              ldp24	q2, [q3]
 f0 3a 02              stsp16	[sp+0x2], r2
 f0 3b 04              stsp16	[sp+0x4], r3
 f0 32 06              ldsp16	r2, [sp+0x6]
 f0 6b 84              st32	[r2], q2
 f7 63                 add32	q0, q3
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 c9 0c                 addi.s8	r5, 0xc
 f0 6b 0a              st32	[r5], q0
 f0 30 02              ldsp16	r0, [sp+0x2]
 f0 31 04              ldsp16	r1, [sp+0x4]
 f7 63                 add32	q0, q3
 c8 10                 addi.s8	r4, 0x10
 f0 6b 08              st32	[r4], q0
<L4>:
 c0 01                 ldi8	r4, 0x1
<L5>:
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L6>:
 f2 68                 mov32	q2, q0
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 6a                 add32	q2, q2
 f7 68                 add32	q2, q0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 68                 add32	q2, q0
 f0 30 06              ldsp16	r0, [sp+0x6]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d1 df                 brne8	-0x21 <L5>
 f4 20                 ldsp16	r4, [sp+0x8]
 ee 18 3c              st16	[r4+28], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 e0 6d ff              jmp16	-147 <L1>
<L7>:
 f4 41                 stsp16	[sp+0x0], r5
 c1 0c                 ldi8	r5, 0xc
 f4 4a                 stsp16	[sp+0x2], r6
 f4 53                 stsp16	[sp+0x4], r7
 e1 6b 01              call16	__avm_umulhisi3
 f4 0a                 ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 f0 00 02              ldi8	r0, 0x2
 f9 11                 or	r0, r4
 f1 20                 mov	r4, r0
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 f0 30 06              ldsp16	r0, [sp+0x6]
 d1 b1                 brne8	-0x4f <L5>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 01                 cmpi.s8	r4, 0x1
 d1 11                 brne8	0x11 <L9>
<L8>:
 f4 20                 ldsp16	r4, [sp+0x8]
 ee 18 3e              st16	[r4+30], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 04                 addi.s8	r4, 0x4
 e0 37 ff              jmp16	-201 <L1>
<L9>:
 f4 20                 ldsp16	r4, [sp+0x8]
 ee 18 40              st16	[r4+32], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 08                 addi.s8	r4, 0x8
 e0 26 ff              jmp16	-218 <L1>

<read_uleb128>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f0                 adjsp	-0x10
 04                    mov	r5, r4
 a0                    xor	r4, r4
 f0 32 1b              ldsp16	r2, [sp+0x1b]
 f0 6a 0a              ld32	q0, [r5]
 f0 69 0c              cmp32	q0, q3
 d8 6c                 bruge8	0x6c <L3>
 f4 52                 stsp16	[sp+0x4], r6
 f4 5b                 stsp16	[sp+0x6], r7
 f0 3a 08              stsp16	[sp+0x8], r2
 f4 69                 stsp16	[sp+0xa], r5
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 f0 61 c0              ldp8s	r6, [q0]
 c0 7f                 ldi8	r4, 0x7f
 06                    mov	r5, r6
 84                    and	r5, r4
 01                    mov	r4, r5
 a5                    xor	r5, r5
 f4 70                 stsp16	[sp+0xc], r4
 f4 79                 stsp16	[sp+0xe], r5
 f4 a6                 tst8	r6
 d3 12                 brslt8	0x12 <L1>
 f4 29                 ldsp16	r5, [sp+0xa]
<L0>:
 f0 6b 4a              st32	[r5], q1
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 22                 ldsp16	r6, [sp+0x8]
 f0 6b 8c              st32	[r6], q2
 c0 01                 ldi8	r4, 0x1
 d4 39                 jmp8	0x39 <L3>
<L1>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 69 48              cmp32	q1, q2
 d8 2f                 bruge8	0x2f <L2>
 c0 02                 ldi8	r4, 0x2
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 61 a4              ldp8s	r5, [q1]
 09                    mov	r6, r5
 fa 57                 lsl16i	r6, 0x7
 c4 80 3f              ldi16	r4, 0x3f80
 82                    and	r4, r6
 f4 32                 ldsp16	r6, [sp+0xc]
 98                    or	r6, r4
 af                    xor	r7, r7
 f4 72                 stsp16	[sp+0xc], r6
 f4 7b                 stsp16	[sp+0xe], r7
 0d                    mov	r7, r5
 f4 a7                 tst8	r7
 d3 17                 brslt8	0x17 <L4>
 a0                    xor	r4, r4
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f6 2f                 tst16	r7
 d1 ba                 brne8	-0x46 <L0>
 d4 01                 jmp8	0x1 <L3>
<L2>:
 a0                    xor	r4, r4
<L3>:
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L4>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 d8 e9                 bruge8	-0x17 <L3>
 f0 60 e4              ldp8u	r7, [q1]
 07                    mov	r5, r7
 fa 4e                 lsl16i	r5, 0xe
 f0 32 0c              ldsp16	r2, [sp+0xc]
 f9 a9                 or	r5, r2
 c2 7f                 ldi8	r6, 0x7f
 8b                    and	r6, r7
 fa 92                 lsr16i	r6, 0x2
 f0 3d 0c              stsp16	[sp+0xc], r5
 f0 3e 0e              stsp16	[sp+0xe], r6
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 f4 a7                 tst8	r7
 d3 0b                 brslt8	0xb <L5>
 f6 47                 sext8	r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f6 2f                 tst16	r7
 db 76 ff              brne16	-0x8a <L0>
 d4 bd                 jmp8	-0x43 <L3>
<L5>:
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 4c              cmp32	q1, q3
 f4 29                 ldsp16	r5, [sp+0xa]
 d8 b2                 bruge8	-0x4e <L3>
 f0 61 e4              ldp8s	r7, [q1]
 f4 a7                 tst8	r7
 d3 ab                 brslt8	-0x55 <L3>
 f4 43                 stsp16	[sp+0x0], r7
 f1 17                 mov	r2, r7
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 f9 c8                 and	r6, r2
 f4 52                 stsp16	[sp+0x4], r6
 f4 5b                 stsp16	[sp+0x6], r7
 c2 04                 ldi8	r6, 0x4
 f7 63                 add32	q0, q3
 f4 12                 ldsp16	r6, [sp+0x4]
 fa 55                 lsl16i	r6, 0x5
 f4 52                 stsp16	[sp+0x4], r6
 f0 33 0e              ldsp16	r3, [sp+0xe]
 f9 79                 or	r3, r6
 f0 3b 0e              stsp16	[sp+0xe], r3
 f4 03                 ldsp16	r7, [sp+0x0]
 f2 64                 mov32	q1, q0
 f6 2f                 tst16	r7
 db 3a ff              brne16	-0xc6 <L0>
 d4 81                 jmp8	-0x7f <L3>

<memset>:
 0c                    mov	r7, r4
 d7 11                 sys	memset
 03                    mov	r4, r7
 ef                    ret

<__avm_ashlsi3>:
 f6 2f                 tst16	r7
 d1 23                 brne8	0x23 <L1>
 ce 10                 cmpi.s8	r6, 0x10
 d8 12                 bruge8	0x12 <L0>
 f6 2e                 tst16	r6
 d0 1f                 breq8	0x1f <L2>
 0c                    mov	r7, r4
 fa 06                 shl16v	r5, r6
 fa 02                 shl16v	r4, r6
 f6 4e                 neg16	r6
 ca 10                 addi.s8	r6, 0x10
 fa 1e                 lsr16v	r7, r6
 97                    or	r5, r7
 d4 11                 jmp8	0x11 <L2>
<L0>:
 ce 20                 cmpi.s8	r6, 0x20
 d8 09                 bruge8	0x9 <L1>
 ca f0                 addi.s8	r6, -0x10
 fa 02                 shl16v	r4, r6
 04                    mov	r5, r4
 c0 00                 ldi8	r4, 0x0
 d4 04                 jmp8	0x4 <L2>
<L1>:
 c0 00                 ldi8	r4, 0x0
 c1 00                 ldi8	r5, 0x0
<L2>:
 ef                    ret

<__avm_umulhisi3>:
 d6 fa                 adjsp	-0x6
 09                    mov	r6, r5
 fa 98                 lsr16i	r6, 0x8
 f4 52                 stsp16	[sp+0x4], r6
 f1 75                 zext8	r5
 0c                    mov	r7, r4
 f1 77                 zext8	r7
 0b                    mov	r6, r7
 f3 19                 mulu8.w	r6, r5
 f4 4a                 stsp16	[sp+0x2], r6
 f4 12                 ldsp16	r6, [sp+0x4]
 f3 1b                 mulu8.w	r6, r7
 f4 42                 stsp16	[sp+0x0], r6
 fa 78                 lsr16i	r4, 0x8
 f4 13                 ldsp16	r7, [sp+0x4]
 08                    mov	r6, r4
 f3 1b                 mulu8.w	r6, r7
 f3 11                 mulu8.w	r4, r5
 04                    mov	r5, r4
 fa 88                 lsr16i	r5, 0x8
 16                    add	r5, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 0e                    mov	r7, r6
 fa a8                 lsr16i	r7, 0x8
 1d                    add	r7, r5
 fa 38                 lsl16i	r4, 0x8
 f4 09                 ldsp16	r5, [sp+0x2]
 14                    add	r5, r4
 34                    cmp	r5, r4
 f8 14                 cset.ult	r4
 13                    add	r4, r7
 fa 58                 lsl16i	r6, 0x8
 19                    add	r6, r5
 39                    cmp	r6, r5
 f8 15                 cset.ult	r5
 14                    add	r5, r4
 02                    mov	r4, r6
 d6 06                 adjsp	0x6
 ef                    ret

<__avm_mulsi3>:
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f1 05                 mov	r0, r5
 04                    mov	r5, r4
 fa 8f                 lsr16i	r5, 0xf
 f2 24                 add	r5, r0
 f4 61                 stsp16	[sp+0x8], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 f4 49                 stsp16	[sp+0x2], r5
 f4 21                 ldsp16	r5, [sp+0x8]
 fe 2e                 mul16	r5, r6
 f4 61                 stsp16	[sp+0x8], r5
 06                    mov	r5, r6
 fa 88                 lsr16i	r5, 0x8
 f4 51                 stsp16	[sp+0x4], r5
 f1 76                 zext8	r6
 04                    mov	r5, r4
 f1 75                 zext8	r5
 0d                    mov	r7, r5
 f3 1e                 mulu8.w	r7, r6
 f4 43                 stsp16	[sp+0x0], r7
 f4 13                 ldsp16	r7, [sp+0x4]
 f3 3d                 mulsu8.w	r7, r5
 f4 5b                 stsp16	[sp+0x6], r7
 fa 78                 lsr16i	r4, 0x8
 0c                    mov	r7, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 f3 2d                 muls8.w	r7, r5
 f3 32                 mulsu8.w	r4, r6
 04                    mov	r5, r4
 fa c8                 asr16i	r5, 0x8
 17                    add	r5, r7
 f4 1a                 ldsp16	r6, [sp+0x6]
 fa d8                 asr16i	r6, 0x8
 19                    add	r6, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 19                    add	r6, r5
 fa 38                 lsl16i	r4, 0x8
 f4 03                 ldsp16	r7, [sp+0x0]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 11                    add	r4, r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fa 48                 lsl16i	r5, 0x8
 1d                    add	r7, r5
 3d                    cmp	r7, r5
 f8 15                 cset.ult	r5
 14                    add	r5, r4
 03                    mov	r4, r7
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<__avm_udivmodsi4>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f8                 adjsp	-0x8
 f0 32 13              ldsp16	r2, [sp+0x13]
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d0 0d                 breq8	0xd <L0>
 f0 69 8c              cmp32	q2, q3
 d8 14                 bruge8	0x14 <L1>
 f0 6b 84              st32	[r2], q2
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 e0 d4 00              jmp16	212 <L7>
<L0>:
 f0 6b 84              st32	[r2], q2
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 e0 c8 00              jmp16	200 <L7>
<L1>:
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d1 08                 brne8	0x8 <L2>
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 6b c4              st32	[r2], q3
 e0 b6 00              jmp16	182 <L7>
<L2>:
 f0 3a 04              stsp16	[sp+0x4], r2
 f2 63                 mov32	q0, q3
 f9 11                 or	r0, r4
 f9 35                 or	r1, r5
 f0 06 ff ff           ldi16	r2, 0xffff
 f2 4b                 sub	r3, r3
 f0 69 40              cmp32	q1, q0
 d2 13                 brult8	0x13 <L3>
 04                    mov	r5, r4
 ec 2e                 udiv16	r5, r6
 0d                    mov	r7, r5
 fe 3e                 mul16	r7, r6
 23                    sub	r4, r7
 08                    mov	r6, r4
 af                    xor	r7, r7
 f4 10                 ldsp16	r4, [sp+0x4]
 f0 6b c8              st32	[r4], q3
 01                    mov	r4, r5
 a5                    xor	r5, r5
 e0 8f 00              jmp16	143 <L7>
<L3>:
 f2 62                 mov32	q0, q2
 f1 21                 mov	r4, r1
 ff 0d                 u16tof
 fa 87                 lsr16i	r5, 0x7
 f0 02 8e              ldi8	r2, 0x8e
 f1 1a                 mov	r3, r2
 f2 4d                 sub	r3, r5
 f1 20                 mov	r4, r0
 ff 0d                 u16tof
 fa 87                 lsr16i	r5, 0x7
 c0 9e                 ldi8	r4, 0x9e
 21                    sub	r4, r5
 f0 38 00              stsp16	[sp+0x0], r0
 f0 39 02              stsp16	[sp+0x2], r1
 f6 29                 tst16	r1
 fb 1c                 cmov.eq	r3, r4
 03                    mov	r4, r7
 ff 0d                 u16tof
 fa 87                 lsr16i	r5, 0x7
 f2 45                 sub	r2, r5
 02                    mov	r4, r6
 ff 0d                 u16tof
 fa 87                 lsr16i	r5, 0x7
 c0 9e                 ldi8	r4, 0x9e
 21                    sub	r4, r5
 f6 2f                 tst16	r7
 fb 14                 cmov.eq	r2, r4
 f0 3a 06              stsp16	[sp+0x6], r2
 f1 22                 mov	r4, r2
 f2 53                 sub	r4, r3
 cc ff                 cmpi.s8	r4, -0x1
 d0 42                 breq8	0x42 <L5>
 f1 04                 mov	r0, r4
 f2 39                 sub	r1, r1
 02                    mov	r4, r6
 07                    mov	r5, r7
 f2 6a                 mov32	q3, q0
 e1 87 fe              call16	__avm_ashlsi3
 f2 62                 mov32	q0, q2
 c4 ff ff              ldi16	r4, 0xffff
 f4 1a                 ldsp16	r6, [sp+0x6]
 a8                    xor	r6, r4
 f2 2b                 add	r6, r3
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
<L4>:
 f4 5a                 stsp16	[sp+0x6], r6
 f7 6a                 add32	q2, q2
 f0 69 40              cmp32	q1, q0
 f2 6b                 mov32	q3, q1
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 fc 50                 cmov.uge	r2, r0
 fc 59                 cmov.uge	r3, r1
 f7 7d                 sub32	q3, q1
 f2 67                 mov32	q1, q3
 f8 1e                 cset.uge	r6
 98                    or	r6, r4
 02                    mov	r4, r6
 f4 1a                 ldsp16	r6, [sp+0x6]
 f7 80                 lsr32.1	q0
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 dd                 brne8	-0x23 <L4>
 d4 08                 jmp8	0x8 <L6>
<L5>:
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 a0                    xor	r4, r4
 a5                    xor	r5, r5
<L6>:
 f4 12                 ldsp16	r6, [sp+0x4]
 f0 6b 4c              st32	[r6], q1
<L7>:
 d6 08                 adjsp	0x8
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
