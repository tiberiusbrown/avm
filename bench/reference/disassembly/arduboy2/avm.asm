
arduboy2.elf:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 crt0.c
00000521 l     F .text	00000038 __avm_run_constructors
00000000 l    df *ABS*	00000000 main.cpp
00000000 l    df *ABS*	00000000 logic.cpp
00000101 l     O .data	00000001 (anonymous namespace)::input_result
00000102 l     O .data	00000001 (anonymous namespace)::start_x
00000103 l     O .data	00000002 (anonymous namespace)::logic_result
00000105 l     O .data	00000004 (anonymous namespace)::platform_float_result
00000000 l    df *ABS*	00000000 sprites.cpp
00000109 l     O .data	00000001 (anonymous namespace)::scroll
00006c93 l     O .rodata	00000022 (anonymous namespace)::tiles
00006cb5 l     O .rodata	00000022 (anonymous namespace)::actors
00006cd7 l     O .rodata	0000000a (anonymous namespace)::effect
00006ce1 l     O .rodata	0000000a (anonymous namespace)::image
00006ceb l     O .rodata	00000008 (anonymous namespace)::mask
00006cf3 l     O .rodata	00000008 (anonymous namespace)::heart
00000000 l    df *ABS*	00000000 hud.cpp
0000010a l     O .data	00000002 (anonymous namespace)::written
0000010c l     O .data	00000002 (anonymous namespace)::score
00000000 l    df *ABS*	00000000 frame.cpp
00006d57 l     O .rodata	0000000a (anonymous namespace)::player
0000010e l     O .data	00000001 (anonymous namespace)::points
0000010f l     O .data	00000002 (anonymous namespace)::player_x
00000000 l    df *ABS*	00000000 shapes.cpp
00000000 l    df *ABS*	00000000 avm.c
00000111 l     O .data	00000001 frame_duration_ms
00000112 l     O .data	00000001 just_rendered
00000113 l     O .data	00000001 frame_start
00000114 l     O .data	00000001 buttons_state_curr
00000115 l     O .data	00000001 buttons_state_prev
00000000 l    df *ABS*	00000000 runtime.c
00000000 l    df *ABS*	00000000 termination.c
00000000 l    df *ABS*	00000000 arduboy2.cpp
00004acd l     F .text	0000029c void (anonymous namespace)::line<(unsigned char)1>(int, int, int, int)
00004d69 l     F .text	0000029c void (anonymous namespace)::line<(unsigned char)0>(int, int, int, int)
00005005 l     F .text	000004ff void (anonymous namespace)::line<(unsigned char)2>(int, int, int, int)
00007570 l     O .rodata	000003f0 arduboy2_shapes::corner_outlines
000056c9 l     F .text	00000209 void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))
00005504 l     F .text	000001c5 void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))
00007960 l     O .rodata	000003f0 arduboy2_shapes::filled_corners
000058d2 l     F .text	000001bb void (anonymous namespace)::fillTriangle_impl<(unsigned char)2>(int, int, int, int, int, int)::'lambda'(Point, Point, int, int)::operator()(Point, Point, int, int) const
00006d68 l     O .rodata	00000404 arduboy2_shapes::circle_outlines
0000716c l     O .rodata	00000404 arduboy2_shapes::filled_circles
00000000 l    df *ABS*	00000000 audio_state.c
00000000 l    df *ABS*	00000000 arduboy2_eeprom.cpp
00000000 l    df *ABS*	00000000 eeprom.c
00000000 l    df *ABS*	00000000 arduboy2_text.cpp
00000000 l    df *ABS*	00000000 font_5x7.c
00000000 l    df *ABS*	00000000 arduboy2_font.cpp
00000000 l    df *ABS*	00000000 trap_report.c
00000000 l    df *ABS*	00000000 trap_lookup.c
000068ec l     F .text	0000010c open_section
000069f8 l     F .text	000000fc read_uleb128
00000000 l    df *ABS*	00000000 string.c
00000000 l    df *ABS*	00000000 pgmspace.c
00000000 l    df *ABS*	00000000 malloc.c
00000000 l    df *ABS*	00000000 font_br5n.c
00000000 l    df *ABS*	00000000 integer.c
00000000 l    df *ABS*	00000000 
000009fe l       *ABS*	00000000 .hidden __avm_crt_termination_phase
0000a6a3 l       .init_array	00000000 .hidden __init_array_end
0000a6a3 l       .init_array	00000000 .hidden __init_array_start
0000a6a3 l       .fini_array	00000000 .hidden __fini_array_start
0000a6a3 l       .fini_array	00000000 .hidden __fini_array_end
0000011f l       *ABS*	00000000 .hidden __avm_heap_start
000060b4 g     F .text	00000015 __avm_trap_entry
00000512 g     F .text	0000000f _start
00000559 g     F .text	00000145 main
00001d09 g     F .text	00000065 __avm_terminate
00001d07 g     F .text	00000002 avm_halt
00001cc9 g     F .text	0000000e avm_set_frame_duration
0000069e g     F .text	00000056 button_press()
000006f4 g     F .text	00000041 button_release()
00000735 g     F .text	0000012c enemy_turn()
00000861 g     F .text	000000a7 platform_physics()
00000908 g     F .text	0000010b platform_physics_float()
00000a13 g     F .text	000000be particle_update()
00000ad1 g     F .text	00000350 tile_background()
00000e21 g     F .text	000000ed animated_actors()
00000f0e g     F .text	000000b1 sprite_effects()
00000fbf g     F .text	0000006c separate_masks()
0000102b g     F .text	0000006e raw_bitmaps()
00001099 g     F .text	0000011e vector_hud()
000011b7 g     F .text	000000c9 score_text()
00001280 g     F .text	00000031 dialog_text()
000012b1 g     F .text	00000059 title_text()
0000130a g     F .text	0000003c display_transfer()
00001346 g     F .text	000001b0 game_frame()
000014f6 g     F .text	00000033 framebuffer_fill()
00001529 g     F .text	000000b8 outline_triangles()
000015e1 g     F .text	000000ba filled_triangles()
0000169b g     F .text	000000db outline_circles()
00001776 g     F .text	000000dd filled_circles()
00001853 g     F .text	000000ae outline_rounded_rectangles()
00001901 g     F .text	000000b0 filled_rounded_rectangles()
000019b1 g     F .text	000000a8 outline_rectangles()
00001a59 g     F .text	000000aa filled_rectangles()
00001b03 g     F .text	000001c6 lines()
00000100 g     O .data	00000001 arduboy
00001cd7 g     F .text	0000000c avm_poll_buttons
00001ce3 g     F .text	00000012 avm_just_pressed
00001cf5 g     F .text	00000012 avm_just_released
00004a6a g     F .text	00000063 Arduboy2Base::collide(Rect, Rect)
00005a8e g     F .text	0000000b Arduboy2::clear()
00001dbe g     F .text	00000034 Arduboy2Base::drawPixel(int, int, unsigned char)
00001df2 g     F .text	0000001f Arduboy2Base::getPixel(unsigned char, unsigned char)
00000500 g       *ABS*	00000000 __avm_framebuffer
00001d78 g     F .text	00000045 Arduboy2Base::fillScreen(unsigned char)
0000480a g     F .text	00000260 Sprites::drawExternalMask(int, int, unsigned char const AS1*, unsigned char const AS1*, unsigned char, unsigned char)
00004620 g     F .text	000001e9 Arduboy2Base::drawBitmap(int, int, unsigned char const AS1*, unsigned char, unsigned char, unsigned char)
00001ec6 g     F .text	00000262 Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)
00001e12 g     F .text	000000b4 Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
00002128 g     F .text	00000026 Arduboy2Base::drawLine(int, int, int, int, unsigned char)
00003d96 g     F .text	00000679 Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)
00004410 g     F .text	00000210 Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)
0000011c g     O .data	00000001 Arduboy2::text_size
0000011d g     O .data	00000001 Arduboy2::text_wrap
00000118 g     O .data	00000002 Arduboy2::cursor_y
00000116 g     O .data	00000002 Arduboy2::cursor_x
00005dec g     F .text	0000011f Arduboy2::print(char const AS1*)
00005f4c g     F .text	00000168 Arduboy2::print(unsigned long, int)
00005f0c g     F .text	0000003f Arduboy2::print(long, int)
0000214e g     F .text	00000083 Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)
00003438 g     F .text	0000095e Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)
000021d2 g     F .text	00000bf3 Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00002dc6 g     F .text	00000672 Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00007d64 g     O .rodata	00000479 _avm_font_5x7_storage
0000a302 g     O .rodata	000003a1 _avm_font_br5n_storage
00000000  w      *UND*	00000000 __avm_run_local_dtors
000061fd g     F .text	000006ef __avm_trap_lookup
000060c9 g     F .text	00000134 __avm_trap_report
00006af4 g     F .text	00000005 memset
00001d6e g     F .text	00000009 Arduboy2Base::clear()
00006af9 g     F .text	00000034 __avm_umulhisi3
00006b83 g     F .text	00000110 __avm_udivmodsi4
000081dd g     O .rodata	00000502 arduboy2_raw_font
000086df g     O .rodata	0000076e arduboy2_ascii_font_2x
00008e4d g     O .rodata	00001402 arduboy2_raw_font_2x
0000011e g     O .data	00000001 Arduboy2::text_raw
0000011a g     O .data	00000001 Arduboy2::text_color
0000011b g     O .data	00000001 Arduboy2::text_background
00005a9a g     F .text	00000292 Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00005d2c g     F .text	000000bf Arduboy2::write(unsigned char const*, unsigned int)
00000100 g       *ABS*	00000000 __avm_static_ram_start
00006b2d g     F .text	00000056 __avm_mulsi3

Disassembly of section .text:

<_start>:
 d6 fe                 adjsp	-0x2
 a0                    xor	r4, r4
 f4 40                 stsp16	[sp+0x0], r4
 d5 08                 call8	__avm_run_constructors
 d5 3e                 call8	main
 e1 eb 17              call16	__avm_terminate
 e1 e6 17              call16	avm_halt

<__avm_run_constructors>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 c4 a3 a6              ldi16	r4, 0xa6a3
 c1 00                 ldi8	r5, 0x0
 c6 a3 a6              ldi16	r6, 0xa6a3
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 20                 breq8	0x20 <L1>
 f0 04 a3 a6           ldi16	r0, 0xa6a3
 f0 01 00              ldi8	r1, 0x0
 f0 06 a3 a6           ldi16	r2, 0xa6a3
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
 e1 6b 17              call16	avm_set_frame_duration
 d7 01                 sys	debug_break
 d7 01                 sys	debug_break
 e1 39 01              call16	_Z12button_pressv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 2f 01              breq16	0x12f <L0>
 e1 83 01              call16	_Z14button_releasev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 23 01              breq16	0x123 <L0>
 e1 b8 01              call16	_Z10enemy_turnv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 17 01              breq16	0x117 <L0>
 e1 d8 02              call16	_Z16platform_physicsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 0b 01              breq16	0x10b <L0>
 e1 73 03              call16	_Z22platform_physics_floatv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da ff 00              breq16	0xff <L0>
 e1 72 04              call16	_Z15particle_updatev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da f3 00              breq16	0xf3 <L0>
 e1 24 05              call16	_Z15tile_backgroundv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da e7 00              breq16	0xe7 <L0>
 e1 68 08              call16	_Z15animated_actorsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da db 00              breq16	0xdb <L0>
 e1 49 09              call16	_Z14sprite_effectsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da cf 00              breq16	0xcf <L0>
 e1 ee 09              call16	_Z14separate_masksv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da c3 00              breq16	0xc3 <L0>
 e1 4e 0a              call16	_Z11raw_bitmapsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da b7 00              breq16	0xb7 <L0>
 e1 b0 0a              call16	_Z10vector_hudv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da ab 00              breq16	0xab <L0>
 e1 c2 0b              call16	_Z10score_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 9f 00              breq16	0x9f <L0>
 e1 7f 0c              call16	_Z11dialog_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 93 00              breq16	0x93 <L0>
 e1 a4 0c              call16	_Z10title_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 da 87 00              breq16	0x87 <L0>
 e1 f1 0c              call16	_Z16display_transferv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 7c                 breq8	0x7c <L0>
 e1 22 0d              call16	_Z10game_framev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 71                 breq8	0x71 <L0>
 e1 c7 0e              call16	_Z16framebuffer_fillv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 66                 breq8	0x66 <L0>
 e1 ef 0e              call16	_Z17outline_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 5b                 breq8	0x5b <L0>
 e1 9c 0f              call16	_Z16filled_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 50                 breq8	0x50 <L0>
 e1 4b 10              call16	_Z15outline_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 45                 breq8	0x45 <L0>
 e1 1b 11              call16	_Z14filled_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 3a                 breq8	0x3a <L0>
 e1 ed 11              call16	_Z26outline_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 2f                 breq8	0x2f <L0>
 e1 90 12              call16	_Z25filled_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 24                 breq8	0x24 <L0>
 e1 35 13              call16	_Z18outline_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 19                 breq8	0x19 <L0>
 e1 d2 13              call16	_Z17filled_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 d0 0e                 breq8	0xe <L0>
 e1 71 14              call16	_Z5linesv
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
 e1 35 16              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 30 16              call16	avm_poll_buttons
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
 e1 21 16              call16	avm_just_pressed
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
 e1 dc 15              call16	avm_poll_buttons
 c0 08                 ldi8	r4, 0x8
 e1 f5 15              call16	avm_just_released
 f1 04                 mov	r0, r4
 c0 40                 ldi8	r4, 0x40
 e1 ee 15              call16	avm_just_released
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
 e1 3c 42              call16	_ZN12Arduboy2Base7collideE4RectS0_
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
 e1 91 41              call16	_ZN12Arduboy2Base7collideE4RectS0_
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

<platform_physics_float()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 dc                 adjsp	-0x24
 c2 18                 ldi8	r6, 0x18
 f2 42                 sub	r2, r2
 f0 07 28 42           ldi16	r3, 0x4228
 a0                    xor	r4, r4
 c5 d8 3f              ldi16	r5, 0x3fd8
 f4 58                 stsp16	[sp+0x6], r4
 f4 61                 stsp16	[sp+0x8], r5
 f2 30                 sub	r0, r0
 f0 05 7a c0           ldi16	r1, 0xc07a
 f0 90 02              ldm8u	r4, [0x102]
 ff 0d                 u16tof
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 d7 01                 sys	debug_break
 d4 09                 jmp8	0x9 <L2>
<L0>:
 f4 12                 ldsp16	r6, [sp+0x4]
<L1>:
 f4 b6                 dec16	r6
 f4 a6                 tst8	r6
 da b2 00              breq16	0xb2 <L3>
<L2>:
 f0 3a 0a              stsp16	[sp+0xa], r2
 f0 3b 0c              stsp16	[sp+0xc], r3
 f0 38 0e              stsp16	[sp+0xe], r0
 f0 39 10              stsp16	[sp+0x10], r1
 f4 52                 stsp16	[sp+0x4], r6
 f0 30 06              ldsp16	r0, [sp+0x6]
 f0 31 08              ldsp16	r1, [sp+0x8]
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
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 6a                 mov32	q3, q0
 ff 00                 fadd
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f2 68                 mov32	q2, q0
 f2 6b                 mov32	q3, q1
 ff 01                 fsub
 f4 58                 stsp16	[sp+0x6], r4
 f4 61                 stsp16	[sp+0x8], r5
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 3a                 ldsp16	r6, [sp+0xe]
 f0 37 10              ldsp16	r7, [sp+0x10]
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
 d1 9b                 brne8	-0x65 <L0>
 c4 06 07              ldi16	r4, 0x706
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 54 06 0b           ldm16	r4, [0xb06]
 f0 3c 12              stsp16	[sp+0x12], r4
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 ff 0e                 ftos16
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 3c 18              stsp16	[sp+0x18], r4
 f2 69                 mov32	q2, q1
 ff 0e                 ftos16
 f0 3c 20              stsp16	[sp+0x20], r4
 f0 3c 1a              stsp16	[sp+0x1a], r4
 c4 08 0b              ldi16	r4, 0xb08
 f0 6a 88              ld32	q2, [r4]
 f0 3c 14              stsp16	[sp+0x14], r4
 f0 3d 16              stsp16	[sp+0x16], r5
 f0 14 18              leasp	r4, 0x18
 f0 15 12              leasp	r5, 0x12
 e1 99 40              call16	_ZN12Arduboy2Base7collideE4RectS0_
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 f4 a5                 tst8	r5
 f4 12                 ldsp16	r6, [sp+0x4]
 da 58 ff              breq16	-0xa8 <L1>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f2 42                 sub	r2, r2
 f0 07 28 42           ldi16	r3, 0x4228
 f4 b6                 dec16	r6
 f4 a6                 tst8	r6
 db 4e ff              brne16	-0xb2 <L2>
<L3>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 6b                 mov32	q3, q1
 ff 00                 fadd
 f0 04 05 01           ldi16	r0, 0x105
 f0 6b 80              st32	[r0], q2
 d7 01                 sys	debug_break
 c6 00 30              ldi16	r6, 0x3000
 c7 c8 42              ldi16	r7, 0x42c8
 f0 6a 80              ld32	q2, [r0]
 ff 14                 fcmp
 f6 2e                 tst16	r6
 f8 04                 cset.eq	r4
 d6 24                 adjsp	0x24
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
 e1 12 50              call16	_ZN8Arduboy25clearEv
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
 e1 19 13              call16	_ZN12Arduboy2Base9drawPixelEiih
 f0 09 06              addi.s8	r1, 0x6
 f0 08 06              addi.s8	r0, 0x6
 c0 90                 ldi8	r4, 0x90
 f5 04                 cmp	r0, r4
 d1 d2                 brne8	-0x2e <L1>
 d7 01                 sys	debug_break
 c0 1b                 ldi8	r4, 0x1b
 c1 11                 ldi8	r5, 0x11
 e1 38 13              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L2>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 e1 2f 13              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 b7 4f              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 90 09              ldm8u	r4, [0x109]
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 f0 06 93 6c           ldi16	r2, 0x6c93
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
 e1 e5 0f              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0a                 brne8	0xa <L0>
 c0 05                 ldi8	r4, 0x5
 a5                    xor	r5, r5
 e1 db 0f              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 4f 0f              call16	_ZN12Arduboy2Base10fillScreenEh
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 06 b5 6c           ldi16	r2, 0x6cb5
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
 e1 f8 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0a                 brne8	0xa <L0>
 a0                    xor	r4, r4
 c1 04                 ldi8	r5, 0x4
 e1 ee 0e              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 7a 4b              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 06 d7 6c           ldi16	r2, 0x6cd7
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
 e1 47 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0a                 breq8	0xa <L0>
 a0                    xor	r4, r4
 c1 03                 ldi8	r5, 0x3
 e1 3d 0e              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 ae 0d              call16	_ZN12Arduboy2Base10fillScreenEh
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f0 04 e1 6c           ldi16	r0, 0x6ce1
 f0 01 00              ldi8	r1, 0x0
 f1 13                 mov	r2, r3
 f1 2b                 mov	r6, r3
<L0>:
 f4 42                 stsp16	[sp+0x0], r6
 d6 fb                 adjsp	-0x5
 f0 3b 03              stsp16	[sp+0x3], r3
 c4 eb 6c              ldi16	r4, 0x6ceb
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
 e1 0e 38              call16	_ZN7Sprites16drawExternalMaskEiiPU3AS1KhS1_hh
 f4 16                 ldsp16	r6, [sp+0x5]
 d6 05                 adjsp	0x5
 f0 0a 10              addi.s8	r2, 0x10
 f4 ae                 inc16	r6
 ce 10                 cmpi.s8	r6, 0x10
 d1 d0                 brne8	-0x30 <L0>
 d7 01                 sys	debug_break
 c0 03                 ldi8	r4, 0x3
 c1 05                 ldi8	r5, 0x5
 e1 e0 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 03                 breq8	0x3 <L1>
 a0                    xor	r4, r4
 d4 0b                 jmp8	0xb <L2>
<L1>:
 c0 03                 ldi8	r4, 0x3
 c1 06                 ldi8	r5, 0x6
 e1 d2 0d              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 5a 4a              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c4 08 08              ldi16	r4, 0x808
 c1 01                 ldi8	r5, 0x1
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 03 0b              ldi8	r3, 0xb
 f0 04 f3 6c           ldi16	r0, 0x6cf3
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
 e1 b3 35              call16	_ZN12Arduboy2Base10drawBitmapEiiPU3AS1Khhhh
 d6 03                 adjsp	0x3
 f4 aa                 inc16	r2
 f0 0e 14              cmpi.s8	r2, 0x14
 d1 d5                 brne8	-0x2b <L0>
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 c1 07                 ldi8	r5, 0x7
 f1 20                 mov	r4, r0
 e1 71 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L1>
 c0 06                 ldi8	r4, 0x6
 c1 07                 ldi8	r5, 0x7
 e1 66 0d              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 ee 49              call16	_ZN8Arduboy25clearEv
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
 e1 0b 0e              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 03                 ldi8	r5, 0x3
 c2 28                 ldi8	r6, 0x28
 c3 04                 ldi8	r7, 0x4
 f1 23                 mov	r4, r3
 f1 0f                 mov	r1, r7
 e1 43 0d              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0c                 ldi8	r5, 0xc
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 e5 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0d                 ldi8	r5, 0xd
 c2 20                 ldi8	r6, 0x20
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 1f 0d              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 16                 ldi8	r5, 0x16
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 c1 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 17                 ldi8	r5, 0x17
 c2 18                 ldi8	r6, 0x18
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 fb 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 f1 20                 mov	r4, r0
 c1 20                 ldi8	r5, 0x20
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 9d 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 21                 ldi8	r5, 0x21
 c2 10                 ldi8	r6, 0x10
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 d7 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e1 d2 0f              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c2 53                 ldi8	r6, 0x53
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 c0 0f              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 c0 56                 ldi8	r4, 0x56
 c1 13                 ldi8	r5, 0x13
 c2 0c                 ldi8	r6, 0xc
 f1 2c                 mov	r7, r0
 e1 21 2c              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 c2 07                 ldi8	r6, 0x7
 f1 2c                 mov	r7, r0
 e1 90 32              call16	_ZN12Arduboy2Base10fillCircleEiihh
 d7 01                 sys	debug_break
 c0 19                 ldi8	r4, 0x19
 c1 03                 ldi8	r5, 0x3
 e1 69 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f2 30                 sub	r0, r0
 f4 a4                 tst8	r4
 d0 21                 breq8	0x21 <L0>
 c0 2c                 ldi8	r4, 0x2c
 c1 21                 ldi8	r5, 0x21
 e1 5c 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 16                 brne8	0x16 <L0>
 c0 56                 ldi8	r4, 0x56
 c1 07                 ldi8	r5, 0x7
 e1 51 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 0b                 breq8	0xb <L0>
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 e1 46 0c              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 d1 48              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 1c              stm8	[0x11c], r4
 f2 42                 sub	r2, r2
 f0 a8 1d              stm8	[0x11d], r2
 d7 01                 sys	debug_break
 f0 e8 18              stm16	[0x118], r2
 f0 e8 16              stm16	[0x116], r2
 c6 fb 6c              ldi16	r6, 0x6cfb
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 0f 4c              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 0a              stm16	[0x10a], r4
 f0 d0 0c              ldm16	r4, [0x10c]
 d6 fe                 adjsp	-0x2
 f0 01 0a              ldi8	r1, 0xa
 f0 39 00              stsp16	[sp+0x0], r1
 08                    mov	r6, r4
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 5a 4d              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 c1 0b                 ldi8	r5, 0xb
 f0 f4 18              stm16	[0x118], r5
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 02 6d              ldi16	r6, 0x6d02
 c3 00                 ldi8	r7, 0x0
 f0 e8 16              stm16	[0x116], r2
 f1 20                 mov	r4, r0
 e1 df 4b              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d6 fe                 adjsp	-0x2
 c0 10                 ldi8	r4, 0x10
 f4 40                 stsp16	[sp+0x0], r4
 c2 2e                 ldi8	r6, 0x2e
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 ea 4c              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 e8 16              stm16	[0x116], r2
 c1 16                 ldi8	r5, 0x16
 f0 f4 18              stm16	[0x118], r5
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 08 6d              ldi16	r6, 0x6d08
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 af 4b              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d6 fe                 adjsp	-0x2
 f0 39 00              stsp16	[sp+0x0], r1
 c2 11                 ldi8	r6, 0x11
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 bb 4c              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 0c 6d              ldi16	r6, 0x6d0c
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 88 4b              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d7 01                 sys	debug_break
 f0 d0 0a              ldm16	r4, [0x10a]
 cc 19                 cmpi.s8	r4, 0x19
 f8 05                 cset.eq	r5
 f0 d0 16              ldm16	r4, [0x116]
 cc 30                 cmpi.s8	r4, 0x30
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 ef                    ret

<dialog_text()>:
 e1 0b 48              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 1d              stm8	[0x11d], r4
 f0 b0 1c              stm8	[0x11c], r4
 d7 01                 sys	debug_break
 c6 10 6d              ldi16	r6, 0x6d10
 c3 00                 ldi8	r7, 0x0
 c4 00 01              ldi16	r4, 0x100
 e1 54 4b              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 0a              stm16	[0x10a], r4
 d7 01                 sys	debug_break
 a0                    xor	r4, r4
 f0 b0 1d              stm8	[0x11d], r4
 f0 d0 0a              ldm16	r4, [0x10a]
 cc 34                 cmpi.s8	r4, 0x34
 f8 05                 cset.eq	r5
 f0 d0 18              ldm16	r4, [0x118]
 cc 10                 cmpi.s8	r4, 0x10
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 ef                    ret

<title_text()>:
 b0                    push16	r0
 e1 d9 47              call16	_ZN8Arduboy25clearEv
 c0 09                 ldi8	r4, 0x9
 f0 f0 16              stm16	[0x116], r4
 c0 02                 ldi8	r4, 0x2
 f0 b0 1c              stm8	[0x11c], r4
 c0 0c                 ldi8	r4, 0xc
 f0 f0 18              stm16	[0x118], r4
 d7 01                 sys	debug_break
 c6 45 6d              ldi16	r6, 0x6d45
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 18 4b              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 0a              stm16	[0x10a], r4
 c0 01                 ldi8	r4, 0x1
 f0 b0 1c              stm8	[0x11c], r4
 c0 27                 ldi8	r4, 0x27
 f0 f0 16              stm16	[0x116], r4
 c0 2a                 ldi8	r4, 0x2a
 f0 f0 18              stm16	[0x118], r4
 c6 4f 6d              ldi16	r6, 0x6d4f
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 fc 4a              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d7 01                 sys	debug_break
 f0 d0 0a              ldm16	r4, [0x10a]
 cc 10                 cmpi.s8	r4, 0x10
 f8 05                 cset.eq	r5
 f0 d0 16              ldm16	r4, [0x116]
 cc 51                 cmpi.s8	r4, 0x51
 f8 04                 cset.eq	r4
 81                    and	r4, r5
 b8                    pop16	r0
 ef                    ret

<display_transfer()>:
 b0                    push16	r0
 c0 01                 ldi8	r4, 0x1
 e1 68 0a              call16	_ZN12Arduboy2Base10fillScreenEh
 d6 ff                 adjsp	-0x1
 f2 30                 sub	r0, r0
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 c2 2b                 ldi8	r6, 0x2b
 c3 0d                 ldi8	r7, 0xd
 e1 f0 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d7 01                 sys	debug_break
 c0 01                 ldi8	r4, 0x1
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 e1 bf 0a              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 0b                 brne8	0xb <L0>
 c0 7f                 ldi8	r4, 0x7f
 c1 3f                 ldi8	r5, 0x3f
 e1 b4 0a              call16	_ZN12Arduboy2Base8getPixelEhh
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
 f0 c8 0f              ldm16	r2, [0x10f]
 f0 80 0e              ldm8u	r0, [0x10e]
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
 e1 bf 36              call16	_ZN12Arduboy2Base7collideE4RectS0_
 f9 8c                 and	r4, r3
 f2 20                 add	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 f0 e4 0f              stm16	[0x10f], r1
 f0 b0 0e              stm8	[0x10e], r4
 e1 d4 46              call16	_ZN8Arduboy25clearEv
 d6 ff                 adjsp	-0x1
 f0 2b 00              stsp8	[sp+0x0], r3
 f2 30                 sub	r0, r0
 c1 30                 ldi8	r5, 0x30
 c2 80                 ldi8	r6, 0x80
 c3 10                 ldi8	r7, 0x10
 f1 20                 mov	r4, r0
 e1 46 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 33                 ldi8	r5, 0x33
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 34 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0d                 ldi8	r4, 0xd
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 22 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 1a                 ldi8	r4, 0x1a
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 10 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 27                 ldi8	r4, 0x27
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 fe 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 34                 ldi8	r4, 0x34
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 ec 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 41                 ldi8	r4, 0x41
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 da 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 4e                 ldi8	r4, 0x4e
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 c8 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 5b                 ldi8	r4, 0x5b
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 b6 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 68                 ldi8	r4, 0x68
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 a4 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 75                 ldi8	r4, 0x75
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 92 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 f0 06 57 6d           ldi16	r2, 0x6d57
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
 c6 61 6d              ldi16	r6, 0x6d61
 c3 00                 ldi8	r7, 0x0
 f0 e0 18              stm16	[0x118], r0
 f0 e0 16              stm16	[0x116], r0
 f0 06 00 01           ldi16	r2, 0x100
 f1 22                 mov	r4, r2
 e1 30 49              call16	_ZN8Arduboy25printEPU3AS1Kc
 f4 08                 ldsp16	r4, [sp+0x2]
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 d6 fe                 adjsp	-0x2
 c0 0a                 ldi8	r4, 0xa
 f4 40                 stsp16	[sp+0x0], r4
 f1 22                 mov	r4, r2
 e1 7f 4a              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 a0                    xor	r4, r4
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f0 d0 0f              ldm16	r4, [0x10f]
 cc 33                 cmpi.s8	r4, 0x33
 d1 12                 brne8	0x12 <L0>
 f0 90 0e              ldm8u	r4, [0x10e]
 cc 03                 cmpi.s8	r4, 0x3
 d1 0b                 brne8	0xb <L0>
 c0 33                 ldi8	r4, 0x33
 c1 28                 ldi8	r5, 0x28
 e1 09 09              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 93 45              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 01              ldi8	r0, 0x1
 f1 20                 mov	r4, r0
 e1 73 08              call16	_ZN12Arduboy2Base10fillScreenEh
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
 e1 5c 45              call16	_ZN8Arduboy25clearEv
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
 e1 d7 0b              call16	_ZN12Arduboy2Base12drawTriangleEiiiiiih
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
 e1 51 08              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 46 08              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 35 08              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 a4 44              call16	_ZN8Arduboy25clearEv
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
 e1 09 1e              call16	_ZN12Arduboy2Base12fillTriangleEiiiiiih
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
 e1 99 07              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 30                 breq8	0x30 <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 8e 07              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 28                 brne8	0x28 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 7d 07              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 ea 43              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 df 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 d1 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 c3 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 b8 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 ad 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 9f 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 94 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 89 26              call16	_ZN12Arduboy2Base10drawCircleEiihh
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
 e1 c2 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 f4 a4                 tst8	r4
 d0 2f                 breq8	0x2f <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 b2 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 27                 brne8	0x27 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 a3 06              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 0f 43              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 7e 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 70 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 62 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 57 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 4c 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 3e 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 33 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 28 2c              call16	_ZN12Arduboy2Base10fillCircleEiihh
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
 e1 e7 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 f4 a4                 tst8	r4
 d0 31                 breq8	0x31 <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 d7 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 29                 brne8	0x29 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 c8 05              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 32 42              call16	_ZN8Arduboy25clearEv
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
 e1 40 09              call16	_ZN12Arduboy2Base13drawRoundRectEiihhhh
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
 e1 2f 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2c                 breq8	0x2c <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 24 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 24                 brne8	0x24 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 15 05              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 84 41              call16	_ZN8Arduboy25clearEv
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
 e1 86 14              call16	_ZN12Arduboy2Base13fillRoundRectEiihhhh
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
 e1 81 04              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 76 04              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 67 04              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 d4 40              call16	_ZN8Arduboy25clearEv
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
 e1 de 04              call16	_ZN12Arduboy2Base8drawRectEiihhh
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
 e1 d9 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 2e                 breq8	0x2e <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 ce 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 bf 03              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 2c 40              call16	_ZN8Arduboy25clearEv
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
 e1 82 03              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e1 31 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 30                 breq8	0x30 <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 26 03              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d1 28                 brne8	0x28 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 17 03              call16	_ZN12Arduboy2Base8getPixelEhh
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
 e1 84 3f              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 d6 ff                 adjsp	-0x1
 f0 01 01              ldi8	r1, 0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 00 03              ldi8	r0, 0x3
 c2 1c                 ldi8	r6, 0x1c
 c1 04                 ldi8	r5, 0x4
 f1 20                 mov	r4, r0
 0d                    mov	r7, r5
 e1 07 06              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 02 02              ldi8	r2, 0x2
 c0 25                 ldi8	r4, 0x25
 f0 03 0e              ldi8	r3, 0xe
 f1 26                 mov	r5, r2
 08                    mov	r6, r4
 f1 2f                 mov	r7, r3
 e1 f0 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 43                 ldi8	r4, 0x43
 c2 5c                 ldi8	r6, 0x5c
 c3 0d                 ldi8	r7, 0xd
 f1 26                 mov	r5, r2
 e1 de 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 c2 63                 ldi8	r6, 0x63
 f1 27                 mov	r5, r3
 f1 2e                 mov	r7, r2
 e1 cc 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 14                 ldi8	r5, 0x14
 f1 20                 mov	r4, r0
 f0 00 1c              ldi8	r0, 0x1c
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 b8 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 12              ldi8	r3, 0x12
 f0 02 1e              ldi8	r2, 0x1e
 c0 25                 ldi8	r4, 0x25
 f1 27                 mov	r5, r3
 08                    mov	r6, r4
 f1 2e                 mov	r7, r2
 e1 a1 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 1d                 ldi8	r7, 0x1d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 8f 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 7d 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 24                 ldi8	r5, 0x24
 c0 03                 ldi8	r4, 0x3
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 6c 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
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
 e1 53 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 2d                 ldi8	r7, 0x2d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 41 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 2f 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 34                 ldi8	r5, 0x34
 c0 03                 ldi8	r4, 0x3
 c2 1c                 ldi8	r6, 0x1c
 0d                    mov	r7, r5
 e1 1e 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 32              ldi8	r3, 0x32
 f0 02 3e              ldi8	r2, 0x3e
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2e                 mov	r7, r2
 e1 06 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 3d                 ldi8	r7, 0x3d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 f4 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 e2 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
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
 e1 98 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 64                 breq8	0x64 <L1>
 c1 08                 ldi8	r5, 0x8
 f9 a9                 or	r5, r2
 f1 75                 zext8	r5
 c0 25                 ldi8	r4, 0x25
 e1 89 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 55                 breq8	0x55 <L1>
 f1 02                 mov	r0, r2
 c0 02                 ldi8	r4, 0x2
 f9 11                 or	r0, r4
 f1 70                 zext8	r0
 c0 43                 ldi8	r4, 0x43
 f1 24                 mov	r5, r0
 e1 76 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 42                 breq8	0x42 <L1>
 f1 26                 mov	r5, r2
 c0 0d                 ldi8	r4, 0xd
 94                    or	r5, r4
 f1 75                 zext8	r5
 c0 5c                 ldi8	r4, 0x5c
 e1 66 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 32                 breq8	0x32 <L1>
 c0 63                 ldi8	r4, 0x63
 f1 24                 mov	r5, r0
 e1 5b 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 27                 breq8	0x27 <L1>
 f1 26                 mov	r5, r2
 c0 0e                 ldi8	r4, 0xe
 94                    or	r5, r4
 f1 75                 zext8	r5
 c0 68                 ldi8	r4, 0x68
 e1 4b 01              call16	_ZN12Arduboy2Base8getPixelEhh
 f4 a4                 tst8	r4
 d0 17                 breq8	0x17 <L1>
 f1 26                 mov	r5, r2
 f1 75                 zext8	r5
 c0 40                 ldi8	r4, 0x40
 e1 3e 01              call16	_ZN12Arduboy2Base8getPixelEhh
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
 f0 b4 12              stm8	[0x112], r5
 f0 b0 11              stm8	[0x111], r4
 d7 02                 sys	millis
 f0 b0 13              stm8	[0x113], r4
 ef                    ret

<avm_poll_buttons>:
 f0 90 14              ldm8u	r4, [0x114]
 f0 b0 15              stm8	[0x115], r4
 d7 29                 sys	buttons
 f0 b0 14              stm8	[0x114], r4
 ef                    ret

<avm_just_pressed>:
 f0 94 14              ldm8u	r5, [0x114]
 84                    and	r5, r4
 f0 98 15              ldm8u	r6, [0x115]
 88                    and	r6, r4
 f4 a6                 tst8	r6
 f8 06                 cset.eq	r6
 f4 a5                 tst8	r5
 f8 0c                 cset.ne	r4
 82                    and	r4, r6
 ef                    ret

<avm_just_released>:
 f0 94 14              ldm8u	r5, [0x114]
 84                    and	r5, r4
 f0 98 15              ldm8u	r6, [0x115]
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
 e1 e2 e2              call16	-7454 <__avm_run_local_dtors>
<L0>:
 c4 a3 a6              ldi16	r4, 0xa6a3
 c1 00                 ldi8	r5, 0x0
 c6 a3 a6              ldi16	r6, 0xa6a3
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 2b                 breq8	0x2b <L2>
 f0 06 a3 a6           ldi16	r2, 0xa6a3
 f0 03 00              ldi8	r3, 0x0
 c4 fd ff              ldi16	r4, 0xfffd
 c5 ff ff              ldi16	r5, 0xffff
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f0 04 a3 a6           ldi16	r0, 0xa6a3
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
 e1 99 e2              call16	-7527 <__avm_run_local_dtors>
<L3>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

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
 d2 2a                 brult8	0x2a <L3>
 cd 40                 cmpi.s8	r5, 0x40
 d8 26                 bruge8	0x26 <L3>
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
 d0 09                 breq8	0x9 <L0>
 f4 a0                 tst8	r0
 d1 08                 brne8	0x8 <L1>
 f4 9e                 not16	r6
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
 f4 9f                 not16	r7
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
 d3 bd                 brslt8	-0x43 <L4>
 e0 64 ff              jmp16	-156 <L1>

<Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f0                 adjsp	-0x10
 f1 07                 mov	r0, r7
 f1 1e                 mov	r3, r6
 f1 14                 mov	r2, r4
 f0 19 1b              ldsp8u	r1, [sp+0x1b]
 f4 79                 stsp16	[sp+0xe], r5
 cd 40                 cmpi.s8	r5, 0x40
 df 45 02              brsge16	0x245 <L13>
 c1 7f                 ldi8	r5, 0x7f
 f5 26                 cmp	r5, r2
 de 3e 02              brslt16	0x23e <L13>
 f4 a3                 tst8	r3
 da 39 02              breq16	0x239 <L13>
 f4 a0                 tst8	r0
 da 34 02              breq16	0x234 <L13>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 f2 57                 sub	r5, r3
 f5 26                 cmp	r5, r2
 df 2b 02              brsge16	0x22b <L13>
 04                    mov	r5, r4
 f2 54                 sub	r5, r0
 f4 38                 ldsp16	r4, [sp+0xe]
 34                    cmp	r5, r4
 df 22 02              brsge16	0x222 <L13>
 f4 a1                 tst8	r1
 d0 2f                 breq8	0x2f <L0>
 f0 0d 01              cmpi.s8	r1, 0x1
 d1 4e                 brne8	0x4e <L1>
 f1 0a                 mov	r1, r2
 f1 21                 mov	r4, r1
 f1 13                 mov	r2, r3
 f1 2a                 mov	r6, r2
 f0 33 0e              ldsp16	r3, [sp+0xe]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 f2 24                 add	r5, r0
 f4 b5                 dec16	r5
 d7 27                 sys	draw_filled_rect_white
 f1 27                 mov	r5, r3
 c2 01                 ldi8	r6, 0x1
 f1 2c                 mov	r7, r0
 d7 27                 sys	draw_filled_rect_white
 f2 0a                 add	r1, r2
 f1 21                 mov	r4, r1
 f4 b4                 dec16	r4
 d7 27                 sys	draw_filled_rect_white
 e0 ef 01              jmp16	495 <L13>
<L0>:
 f1 22                 mov	r4, r2
 f0 31 0e              ldsp16	r1, [sp+0xe]
 f1 25                 mov	r5, r1
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f2 24                 add	r5, r0
 f4 b5                 dec16	r5
 d7 28                 sys	draw_filled_rect_black
 f1 25                 mov	r5, r1
 c2 01                 ldi8	r6, 0x1
 f1 2c                 mov	r7, r0
 d7 28                 sys	draw_filled_rect_black
 f2 13                 add	r2, r3
 f1 22                 mov	r4, r2
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
 e0 cb 01              jmp16	459 <L13>
<L1>:
 f0 3b 00              stsp16	[sp+0x0], r3
 f0 38 04              stsp16	[sp+0x4], r0
 f0 3a 02              stsp16	[sp+0x2], r2
 f4 38                 ldsp16	r4, [sp+0xe]
 f6 2c                 tst16	r4
 d3 68                 brslt8	0x68 <L5>
 f4 09                 ldsp16	r5, [sp+0x2]
 01                    mov	r4, r5
 f4 02                 ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 f0 02 80              ldi8	r2, 0x80
 f5 22                 cmp	r4, r2
 fd 14                 cmov.slt	r2, r4
 cd 01                 cmpi.s8	r5, 0x1
 f2 4b                 sub	r3, r3
 fd 5d                 cmov.sge	r3, r5
 c4 00 05              ldi16	r4, 0x500
 f2 23                 add	r4, r3
 f4 60                 stsp16	[sp+0x8], r4
 f1 22                 mov	r4, r2
 f2 53                 sub	r4, r3
 f4 58                 stsp16	[sp+0x6], r4
 f4 39                 ldsp16	r5, [sp+0xe]
 d4 07                 jmp8	0x7 <L3>
<L2>:
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 3a                 ldsp16	r6, [sp+0xe]
 32                    cmp	r4, r6
 d9 3d                 brsge8	0x3d <L5>
<L3>:
 09                    mov	r6, r5
 0e                    mov	r7, r6
 c0 07                 ldi8	r4, 0x7
 9c                    or	r7, r4
 f4 39                 ldsp16	r5, [sp+0xe]
 3d                    cmp	r7, r5
 f4 73                 stsp16	[sp+0xc], r7
 fd 2f                 cmov.slt	r5, r7
 f4 ad                 inc16	r5
 f5 1a                 cmp	r3, r2
 d9 e7                 brsge8	-0x19 <L2>
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f4 69                 stsp16	[sp+0xa], r5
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
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 31 06              ldsp16	r1, [sp+0x6]
<L4>:
 4e                    ld8u	r7, [r6]
 ac                    xor	r7, r4
 f6 17                 st8	[r6+], r7
 f4 b1                 dec16	r1
 f6 29                 tst16	r1
 d1 f6                 brne8	-0xa <L4>
 d4 bc                 jmp8	-0x44 <L2>
<L5>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 02                 cmpi.s8	r4, 0x2
 dc 4d 01              brult16	0x14d <L13>
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f2 14                 add	r2, r4
 f4 b2                 dec16	r2
 f0 0e 40              cmpi.s8	r2, 0x40
 d8 67                 bruge8	0x67 <L9>
 f4 0a                 ldsp16	r6, [sp+0x2]
 02                    mov	r4, r6
 f4 01                 ldsp16	r5, [sp+0x0]
 11                    add	r4, r5
 c1 80                 ldi8	r5, 0x80
 31                    cmp	r4, r5
 fd 2c                 cmov.slt	r5, r4
 ce 01                 cmpi.s8	r6, 0x1
 f2 4b                 sub	r3, r3
 fd 5e                 cmov.sge	r3, r6
 c4 00 05              ldi16	r4, 0x500
 f2 23                 add	r4, r3
 f4 60                 stsp16	[sp+0x8], r4
 f1 0d                 mov	r1, r5
 f2 57                 sub	r5, r3
 f4 59                 stsp16	[sp+0x6], r5
 f1 22                 mov	r4, r2
 f4 70                 stsp16	[sp+0xc], r4
 d4 06                 jmp8	0x6 <L7>
<L6>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f5 22                 cmp	r4, r2
 d9 3d                 brsge8	0x3d <L9>
<L7>:
 f4 33                 ldsp16	r7, [sp+0xc]
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 22                 mov	r4, r2
 f4 69                 stsp16	[sp+0xa], r5
 fd 25                 cmov.slt	r4, r5
 f4 ac                 inc16	r4
 f4 70                 stsp16	[sp+0xc], r4
 f5 19                 cmp	r3, r1
 d9 e4                 brsge8	-0x1c <L6>
 f4 30                 ldsp16	r4, [sp+0xc]
 23                    sub	r4, r7
 c5 ff ff              ldi16	r5, 0xffff
 09                    mov	r6, r5
 fa 08                 shl16v	r6, r4
 a9                    xor	r6, r5
 03                    mov	r4, r7
 c1 07                 ldi8	r5, 0x7
 81                    and	r4, r5
 fa 08                 shl16v	r6, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 8c                    and	r7, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 1c                    add	r7, r4
 f4 18                 ldsp16	r4, [sp+0x6]
<L8>:
 47                    ld8u	r5, [r7]
 a6                    xor	r5, r6
 f6 1d                 st8	[r7+], r5
 f4 b4                 dec16	r4
 f6 2c                 tst16	r4
 d1 f6                 brne8	-0xa <L8>
 d4 bd                 jmp8	-0x43 <L6>
<L9>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 02                 cmpi.s8	r4, 0x2
 c1 7f                 ldi8	r5, 0x7f
 f4 0a                 ldsp16	r6, [sp+0x2]
 da cf 00              breq16	0xcf <L13>
 c8 fe                 addi.s8	r4, -0x2
 f4 50                 stsp16	[sp+0x4], r4
 f4 38                 ldsp16	r4, [sp+0xe]
 f4 ac                 inc16	r4
 f4 68                 stsp16	[sp+0xa], r4
 36                    cmp	r5, r6
 d2 59                 brult8	0x59 <L11>
 f4 38                 ldsp16	r4, [sp+0xe]
 cc 3f                 cmpi.s8	r4, 0x3f
 d9 53                 brsge8	0x53 <L11>
 f4 11                 ldsp16	r5, [sp+0x4]
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f4 3a                 ldsp16	r6, [sp+0xe]
 38                    cmp	r6, r4
 d3 48                 brslt8	0x48 <L11>
 f4 2a                 ldsp16	r6, [sp+0xa]
 ce 01                 cmpi.s8	r6, 0x1
 a0                    xor	r4, r4
 fd 66                 cmov.sge	r4, r6
 16                    add	r5, r6
 f0 01 40              ldi8	r1, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fd 0d                 cmov.slt	r1, r5
 f5 21                 cmp	r4, r1
 d9 35                 brsge8	0x35 <L11>
 c6 00 05              ldi16	r6, 0x500
 f4 09                 ldsp16	r5, [sp+0x2]
 19                    add	r6, r5
 f4 72                 stsp16	[sp+0xc], r6
 f0 02 07              ldi8	r2, 0x7
<L10>:
 08                    mov	r6, r4
 f9 c9                 or	r6, r2
 f4 ae                 inc16	r6
 f5 29                 cmp	r6, r1
 f1 19                 mov	r3, r1
 fd 1e                 cmov.slt	r3, r6
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 c7 ff ff              ldi16	r7, 0xffff
 fa 0d                 shl16v	r7, r5
 f4 9f                 not16	r7
 04                    mov	r5, r4
 f9 a8                 and	r5, r2
 fa 0d                 shl16v	r7, r5
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f4 31                 ldsp16	r5, [sp+0xc]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 a7                    xor	r5, r7
 51                    st8	[r4], r5
 f1 23                 mov	r4, r3
 d3 d6                 brslt8	-0x2a <L10>
<L11>:
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f0 31 02              ldsp16	r1, [sp+0x2]
 f4 11                 ldsp16	r5, [sp+0x4]
 af                    xor	r7, r7
 f0 00 7f              ldi8	r0, 0x7f
 d2 5a                 brult8	0x5a <L13>
 f4 3a                 ldsp16	r6, [sp+0xe]
 ce 3f                 cmpi.s8	r6, 0x3f
 d9 54                 brsge8	0x54 <L13>
 f2 0c                 add	r1, r4
 f4 b1                 dec16	r1
 f5 01                 cmp	r0, r1
 d2 4c                 brult8	0x4c <L13>
 f1 75                 zext8	r5
 03                    mov	r4, r7
 21                    sub	r4, r5
 f4 3a                 ldsp16	r6, [sp+0xe]
 38                    cmp	r6, r4
 d3 43                 brslt8	0x43 <L13>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 01                 cmpi.s8	r4, 0x1
 fd 7c                 cmov.sge	r7, r4
 14                    add	r5, r4
 f0 00 40              ldi8	r0, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 d9 31                 brsge8	0x31 <L13>
 c5 00 05              ldi16	r5, 0x500
 f2 0d                 add	r1, r5
<L12>:
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 f1 1c                 mov	r3, r4
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 24                 cmp	r5, r0
 f1 10                 mov	r2, r0
 fd 15                 cmov.slt	r2, r5
 f1 2a                 mov	r6, r2
 2b                    sub	r6, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 02                 shl16v	r4, r6
 f4 9c                 not16	r4
 0b                    mov	r6, r7
 f9 cc                 and	r6, r3
 fa 02                 shl16v	r4, r6
 fa 64                 lsl16i	r7, 0x4
 c6 80 0f              ldi16	r6, 0xf80
 8e                    and	r7, r6
 f2 2d                 add	r7, r1
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 5e                    st8	[r7], r6
 f1 2e                 mov	r7, r2
 d3 d4                 brslt8	-0x2c <L12>
<L13>:
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
 b1                    push16	r1
 b0                    push16	r0
 f0 18 07              ldsp8u	r0, [sp+0x7]
 f0 01 01              ldi8	r1, 0x1
 f0 0c 03              cmpi.s8	r0, 0x3
 fc 41                 cmov.uge	r0, r1
 f4 a0                 tst8	r0
 d0 0a                 breq8	0xa <L0>
 f0 0c 01              cmpi.s8	r0, 0x1
 d1 0a                 brne8	0xa <L1>
 e1 8c 29              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 d4 08                 jmp8	0x8 <L2>
<L0>:
 e1 23 2c              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 d4 03                 jmp8	0x3 <L2>
<L1>:
 e1 ba 2e              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
<L2>:
 b8                    pop16	r0
 b9                    pop16	r1
 ef                    ret

<Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 07                 mov	r0, r7
 f1 0e                 mov	r1, r6
 f0 1f 13              ldsp8u	r7, [sp+0x13]
 c2 01                 ldi8	r6, 0x1
 cf 03                 cmpi.s8	r7, 0x3
 fc 7e                 cmov.uge	r7, r6
 f0 32 11              ldsp16	r2, [sp+0x11]
 f0 33 0f              ldsp16	r3, [sp+0xf]
 f4 a7                 tst8	r7
 f4 49                 stsp16	[sp+0x2], r5
 f4 40                 stsp16	[sp+0x0], r4
 f1 29                 mov	r6, r1
 d0 21                 breq8	0x21 <L0>
 cf 01                 cmpi.s8	r7, 0x1
 d1 3a                 brne8	0x3a <L1>
 f1 2c                 mov	r7, r0
 e1 53 29              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 48 29              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 e1 3d 29              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 d4 38                 jmp8	0x38 <L2>
<L0>:
 f1 2c                 mov	r7, r0
 e1 d2 2b              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 c7 2b              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 e1 bc 2b              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 d4 1b                 jmp8	0x1b <L2>
<L1>:
 f1 2c                 mov	r7, r0
 e1 51 2e              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 46 2e              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 e1 3b 2e              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
<L2>:
 d6 04                 adjsp	0x4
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
 d6 d6                 adjsp	-0x2a
 f4 43                 stsp16	[sp+0x0], r7
 f1 06                 mov	r0, r6
 f1 0c                 mov	r1, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 f8 24                 cset.slt	r4
 f4 49                 stsp16	[sp+0x2], r5
 cd 40                 cmpi.s8	r5, 0x40
 f8 2d                 cset.sge	r5
 94                    or	r5, r4
 f0 1c 35              ldsp8u	r4, [sp+0x35]
 f4 50                 stsp16	[sp+0x4], r4
 f0 1e 36              ldsp8u	r6, [sp+0x36]
 f4 a6                 tst8	r6
 c3 01                 ldi8	r7, 0x1
 da ad 02              breq16	0x2ad <L6>
 ce 02                 cmpi.s8	r6, 0x2
 da f8 00              breq16	0xf8 <L0>
 ce 01                 cmpi.s8	r6, 0x1
 f1 18                 mov	r3, r0
 87                    and	r5, r7
 db 97 03              brne16	0x397 <L7>
 f4 a5                 tst8	r5
 db 5a 09              brne16	0x95a <L35>
 a5                    xor	r5, r5
 09                    mov	r6, r5
 f2 5b                 sub	r6, r3
 f5 29                 cmp	r6, r1
 df 51 09              brsge16	0x951 <L35>
 09                    mov	r6, r5
 f4 03                 ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 f4 0b                 ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 df 47 09              brsge16	0x947 <L35>
 f4 08                 ldsp16	r4, [sp+0x2]
 0c                    mov	r7, r4
 f4 02                 ldsp16	r6, [sp+0x0]
 1e                    add	r7, r6
 cc 01                 cmpi.s8	r4, 0x1
 f1 15                 mov	r2, r5
 fd 54                 cmov.sge	r2, r4
 f0 0d 01              cmpi.s8	r1, 0x1
 fd 69                 cmov.sge	r5, r1
 f1 21                 mov	r4, r1
 f2 23                 add	r4, r3
 c2 40                 ldi8	r6, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 f4 5b                 stsp16	[sp+0x6], r7
 fd 37                 cmov.slt	r6, r7
 c3 80                 ldi8	r7, 0x80
 33                    cmp	r4, r7
 f4 60                 stsp16	[sp+0x8], r4
 fd 3c                 cmov.slt	r7, r4
 37                    cmp	r5, r7
 df 1f 09              brsge16	0x91f <L35>
 f5 16                 cmp	r2, r6
 df 1a 09              brsge16	0x91a <L35>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f5 1a                 cmp	r3, r2
 fc 13                 cmov.ult	r2, r3
 f4 8a                 lsr16.1	r2
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 22                 cmp	r4, r2
 fc 14                 cmov.ult	r2, r4
 f4 a2                 tst8	r2
 da c5 08              breq16	0x8c5 <L33>
 f0 0f 02              cmpi.s8	r3, 0x2
 da bf 08              breq16	0x8bf <L33>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 da b8 08              breq16	0x8b8 <L33>
 f1 2b                 mov	r6, r3
 f1 1a                 mov	r3, r2
 f4 83                 lsl16.1	r3
 f2 5b                 sub	r6, r3
 f1 76                 zext8	r6
 f1 02                 mov	r0, r2
 f1 70                 zext8	r0
 f1 21                 mov	r4, r1
 f2 20                 add	r4, r0
 f4 50                 stsp16	[sp+0x4], r4
 c3 01                 ldi8	r7, 0x1
 f4 09                 ldsp16	r5, [sp+0x2]
 d7 27                 sys	draw_filled_rect_white
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 b5                 dec16	r5
 d7 27                 sys	draw_filled_rect_white
 f4 03                 ldsp16	r7, [sp+0x0]
 f2 5f                 sub	r7, r3
 f0 33 02              ldsp16	r3, [sp+0x2]
 f2 18                 add	r3, r0
 f1 77                 zext8	r7
 f1 27                 mov	r5, r3
 c2 01                 ldi8	r6, 0x1
 f1 21                 mov	r4, r1
 d7 27                 sys	draw_filled_rect_white
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 b4                 dec16	r4
 d7 27                 sys	draw_filled_rect_white
 f0 38 00              stsp16	[sp+0x0], r0
 f0 0c 01              cmpi.s8	r0, 0x1
 da b7 08              breq16	0x8b7 <L35>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 11                 cmpi.s8	r4, 0x11
 dd e8 0a              bruge16	0xae8 <L53>
 f1 22                 mov	r4, r2
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 6e 75              ldi16	r4, 0x756e
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 f0 06 90 75           ldi16	r2, 0x7590
 f0 03 00              ldi8	r3, 0x0
 f0 30 00              ldsp16	r0, [sp+0x0]
 f7 66                 add32	q1, q2
 f4 09                 ldsp16	r5, [sp+0x2]
 f1 21                 mov	r4, r1
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 f4 23                 ldsp16	r7, [sp+0x8]
 f2 5c                 sub	r7, r0
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 20                 sys	draw_sprite_self_masked
 f4 19                 ldsp16	r5, [sp+0x6]
 f2 54                 sub	r5, r0
 f1 21                 mov	r4, r1
 c2 02                 ldi8	r6, 0x2
 d7 20                 sys	draw_sprite_self_masked
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 20                 sys	draw_sprite_self_masked
 e0 6f 08              jmp16	2159 <L35>
<L0>:
 87                    and	r5, r7
 f4 a5                 tst8	r5
 f1 20                 mov	r4, r0
 db 67 08              brne16	0x867 <L35>
 f2 42                 sub	r2, r2
 f1 26                 mov	r5, r2
 24                    sub	r5, r4
 f5 25                 cmp	r5, r1
 df 5d 08              brsge16	0x85d <L35>
 f1 26                 mov	r5, r2
 f4 02                 ldsp16	r6, [sp+0x0]
 26                    sub	r5, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 df 52 08              brsge16	0x852 <L35>
 f4 0b                 ldsp16	r7, [sp+0x2]
 0b                    mov	r6, r7
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 cf 01                 cmpi.s8	r7, 0x1
 fd 57                 cmov.sge	r2, r7
 f0 3a 06              stsp16	[sp+0x6], r2
 f0 0d 01              cmpi.s8	r1, 0x1
 af                    xor	r7, r7
 fd 79                 cmov.sge	r7, r1
 f1 11                 mov	r2, r1
 f1 1a                 mov	r3, r2
 f2 1c                 add	r3, r4
 f0 01 40              ldi8	r1, 0x40
 ce 40                 cmpi.s8	r6, 0x40
 f0 3e 14              stsp16	[sp+0x14], r6
 fd 0e                 cmov.slt	r1, r6
 c1 80                 ldi8	r5, 0x80
 f5 1d                 cmp	r3, r5
 f0 3b 20              stsp16	[sp+0x20], r3
 fd 2b                 cmov.slt	r5, r3
 f1 1a                 mov	r3, r2
 3d                    cmp	r7, r5
 df 20 08              brsge16	0x820 <L35>
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 25                 cmp	r5, r1
 df 19 08              brsge16	0x819 <L35>
 f4 01                 ldsp16	r5, [sp+0x0]
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 f4 8d                 lsr16.1	r5
 f4 13                 ldsp16	r7, [sp+0x4]
 3d                    cmp	r7, r5
 fc 2f                 cmov.ult	r5, r7
 f4 a5                 tst8	r5
 da 86 07              breq16	0x786 <L31>
 cc 02                 cmpi.s8	r4, 0x2
 da 81 07              breq16	0x781 <L31>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f1 20                 mov	r4, r0
 da 78 07              breq16	0x778 <L31>
 01                    mov	r4, r5
 10                    add	r4, r4
 f4 68                 stsp16	[sp+0xa], r4
 f0 3d 12              stsp16	[sp+0x12], r5
 01                    mov	r4, r5
 f1 74                 zext8	r4
 f1 27                 mov	r5, r3
 f4 78                 stsp16	[sp+0xe], r4
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f0 3d 1c              stsp16	[sp+0x1c], r5
 31                    cmp	r4, r5
 df e9 07              brsge16	0x7e9 <L36>
<L1>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 39                 ldsp16	r5, [sp+0xe]
 11                    add	r4, r5
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 29                 ldsp16	r5, [sp+0xa]
 21                    sub	r4, r5
 f4 40                 stsp16	[sp+0x0], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d2 57                 brult8	0x57 <L3>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 40                 cmpi.s8	r4, 0x40
 d9 50                 brsge8	0x50 <L3>
 f4 01                 ldsp16	r5, [sp+0x0]
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 08                    mov	r6, r4
 29                    sub	r6, r5
 f0 37 1a              ldsp16	r7, [sp+0x1a]
 3b                    cmp	r6, r7
 d9 43                 brsge8	0x43 <L3>
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 ce 01                 cmpi.s8	r6, 0x1
 fd 66                 cmov.sge	r4, r6
 16                    add	r5, r6
 cd 40                 cmpi.s8	r5, 0x40
 f0 02 40              ldi8	r2, 0x40
 fd 15                 cmov.slt	r2, r5
 f5 22                 cmp	r4, r2
 d9 30                 brsge8	0x30 <L3>
 f0 05 00 05           ldi16	r1, 0x500
 f2 0b                 add	r1, r3
<L2>:
 c1 07                 ldi8	r5, 0x7
 0c                    mov	r7, r4
 9d                    or	r7, r5
 f4 af                 inc16	r7
 f5 2e                 cmp	r7, r2
 f1 02                 mov	r0, r2
 fd 07                 cmov.slt	r0, r7
 f1 28                 mov	r6, r0
 28                    sub	r6, r4
 c5 ff ff              ldi16	r5, 0xffff
 fa 06                 shl16v	r5, r6
 f4 9d                 not16	r5
 c2 07                 ldi8	r6, 0x7
 88                    and	r6, r4
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 0f              ldi16	r6, 0xf80
 88                    and	r6, r4
 f2 29                 add	r6, r1
 42                    ld8u	r4, [r6]
 a1                    xor	r4, r5
 58                    st8	[r6], r4
 f1 20                 mov	r4, r0
 d3 d6                 brslt8	-0x2a <L2>
<L3>:
 f0 32 20              ldsp16	r2, [sp+0x20]
 f4 b2                 dec16	r2
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 57                 brult8	0x57 <L5>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 40                 cmpi.s8	r4, 0x40
 d9 50                 brsge8	0x50 <L5>
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 77                 zext8	r7
 a5                    xor	r5, r5
 01                    mov	r4, r5
 0b                    mov	r6, r7
 23                    sub	r4, r7
 f0 37 1a              ldsp16	r7, [sp+0x1a]
 33                    cmp	r4, r7
 f0 01 40              ldi8	r1, 0x40
 d9 3f                 brsge8	0x3f <L5>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 01                 cmpi.s8	r4, 0x1
 fd 6c                 cmov.sge	r5, r4
 18                    add	r6, r4
 ce 40                 cmpi.s8	r6, 0x40
 fd 0e                 cmov.slt	r1, r6
 f5 25                 cmp	r5, r1
 d9 2f                 brsge8	0x2f <L5>
 c4 00 05              ldi16	r4, 0x500
 f2 14                 add	r2, r4
<L4>:
 c0 07                 ldi8	r4, 0x7
 09                    mov	r6, r5
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 29                 cmp	r6, r1
 f1 01                 mov	r0, r1
 fd 06                 cmov.slt	r0, r6
 f1 20                 mov	r4, r0
 21                    sub	r4, r5
 c7 ff ff              ldi16	r7, 0xffff
 fa 0c                 shl16v	r7, r4
 f4 9f                 not16	r7
 c0 07                 ldi8	r4, 0x7
 81                    and	r4, r5
 fa 0c                 shl16v	r7, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 81                    and	r4, r5
 f2 22                 add	r4, r2
 44                    ld8u	r5, [r4]
 a7                    xor	r5, r7
 51                    st8	[r4], r5
 f1 24                 mov	r5, r0
 d3 d6                 brslt8	-0x2a <L4>
<L5>:
 f0 34 12              ldsp16	r4, [sp+0x12]
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 af                    xor	r7, r7
 da 09 07              breq16	0x709 <L35>
 c6 ff ff              ldi16	r6, 0xffff
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f9 c2                 xor	r6, r0
 f0 31 20              ldsp16	r1, [sp+0x20]
 f1 21                 mov	r4, r1
 12                    add	r4, r6
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 35 14              ldsp16	r5, [sp+0x14]
 19                    add	r6, r5
 f0 3e 16              stsp16	[sp+0x16], r6
 c2 01                 ldi8	r6, 0x1
 f2 58                 sub	r6, r0
 f2 38                 sub	r1, r0
 f2 54                 sub	r5, r0
 c4 ff 04              ldi16	r4, 0x4ff
 f2 23                 add	r4, r3
 f4 50                 stsp16	[sp+0x4], r4
 f4 b3                 dec16	r3
 c4 00 05              ldi16	r4, 0x500
 f0 39 20              stsp16	[sp+0x20], r1
 f2 0c                 add	r1, r4
 f0 39 18              stsp16	[sp+0x18], r1
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 fa 34                 lsl16i	r4, 0x4
 f4 60                 stsp16	[sp+0x8], r4
 f0 3d 14              stsp16	[sp+0x14], r5
 fa 44                 lsl16i	r5, 0x4
 f4 71                 stsp16	[sp+0xc], r5
 06                    mov	r5, r6
 f1 28                 mov	r6, r0
 f1 17                 mov	r2, r7
 e0 cd 02              jmp16	717 <L14>
<L6>:
 87                    and	r5, r7
 f4 a5                 tst8	r5
 f1 20                 mov	r4, r0
 db b7 06              brne16	0x6b7 <L35>
 a5                    xor	r5, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 f5 29                 cmp	r6, r1
 df af 06              brsge16	0x6af <L35>
 09                    mov	r6, r5
 f4 03                 ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 f4 0b                 ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 df a5 06              brsge16	0x6a5 <L35>
 f4 0b                 ldsp16	r7, [sp+0x2]
 03                    mov	r4, r7
 f4 02                 ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 cf 01                 cmpi.s8	r7, 0x1
 f1 1d                 mov	r3, r5
 fd 5f                 cmov.sge	r3, r7
 f0 0d 01              cmpi.s8	r1, 0x1
 fd 69                 cmov.sge	r5, r1
 f1 2d                 mov	r7, r1
 f2 2c                 add	r7, r0
 c2 40                 ldi8	r6, 0x40
 cc 40                 cmpi.s8	r4, 0x40
 f4 60                 stsp16	[sp+0x8], r4
 fd 34                 cmov.slt	r6, r4
 f1 20                 mov	r4, r0
 f0 02 80              ldi8	r2, 0x80
 f5 2e                 cmp	r7, r2
 f4 5b                 stsp16	[sp+0x6], r7
 fd 17                 cmov.slt	r2, r7
 f5 26                 cmp	r5, r2
 df 78 06              brsge16	0x678 <L35>
 f5 1e                 cmp	r3, r6
 df 73 06              brsge16	0x673 <L35>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f5 22                 cmp	r4, r2
 fc 14                 cmov.ult	r2, r4
 f4 8a                 lsr16.1	r2
 f4 11                 ldsp16	r5, [sp+0x4]
 f5 26                 cmp	r5, r2
 fc 15                 cmov.ult	r2, r5
 f4 a2                 tst8	r2
 da f1 05              breq16	0x5f1 <L32>
 cc 02                 cmpi.s8	r4, 0x2
 da ec 05              breq16	0x5ec <L32>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f1 20                 mov	r4, r0
 da e3 05              breq16	0x5e3 <L32>
 08                    mov	r6, r4
 f1 1a                 mov	r3, r2
 f4 83                 lsl16.1	r3
 f2 5b                 sub	r6, r3
 f1 76                 zext8	r6
 f1 02                 mov	r0, r2
 f1 70                 zext8	r0
 f1 21                 mov	r4, r1
 f2 20                 add	r4, r0
 f4 50                 stsp16	[sp+0x4], r4
 f4 09                 ldsp16	r5, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 21                 ldsp16	r5, [sp+0x8]
 f4 b5                 dec16	r5
 d7 28                 sys	draw_filled_rect_black
 f4 03                 ldsp16	r7, [sp+0x0]
 f2 5f                 sub	r7, r3
 f0 33 02              ldsp16	r3, [sp+0x2]
 f2 18                 add	r3, r0
 f1 77                 zext8	r7
 f1 27                 mov	r5, r3
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
 f0 38 00              stsp16	[sp+0x0], r0
 f0 0c 01              cmpi.s8	r0, 0x1
 da 10 06              breq16	0x610 <L35>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 11                 cmpi.s8	r4, 0x11
 dd 1d 08              bruge16	0x81d <L52>
 f1 22                 mov	r4, r2
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 6e 75              ldi16	r4, 0x756e
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 f0 06 90 75           ldi16	r2, 0x7590
 f0 03 00              ldi8	r3, 0x0
 f0 30 00              ldsp16	r0, [sp+0x0]
 f7 66                 add32	q1, q2
 f4 09                 ldsp16	r5, [sp+0x2]
 f1 21                 mov	r4, r1
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
 f4 1b                 ldsp16	r7, [sp+0x6]
 f2 5c                 sub	r7, r0
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 21                 sys	draw_sprite_erase
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 54                 sub	r5, r0
 f1 21                 mov	r4, r1
 c2 02                 ldi8	r6, 0x2
 d7 21                 sys	draw_sprite_erase
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 21                 sys	draw_sprite_erase
 e0 c8 05              jmp16	1480 <L35>
<L7>:
 f4 a5                 tst8	r5
 db c3 05              brne16	0x5c3 <L35>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 f2 57                 sub	r5, r3
 f5 25                 cmp	r5, r1
 df ba 05              brsge16	0x5ba <L35>
 04                    mov	r5, r4
 f4 02                 ldsp16	r6, [sp+0x0]
 26                    sub	r5, r6
 f4 0a                 ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 df b0 05              brsge16	0x5b0 <L35>
 f4 0b                 ldsp16	r7, [sp+0x2]
 0b                    mov	r6, r7
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 cf 01                 cmpi.s8	r7, 0x1
 04                    mov	r5, r4
 fd 6f                 cmov.sge	r5, r7
 f4 59                 stsp16	[sp+0x6], r5
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 14                 mov	r2, r4
 fd 51                 cmov.sge	r2, r1
 f0 39 10              stsp16	[sp+0x10], r1
 f2 0b                 add	r1, r3
 c0 40                 ldi8	r4, 0x40
 ce 40                 cmpi.s8	r6, 0x40
 f0 3e 14              stsp16	[sp+0x14], r6
 fd 26                 cmov.slt	r4, r6
 c1 80                 ldi8	r5, 0x80
 f5 0d                 cmp	r1, r5
 f0 39 1a              stsp16	[sp+0x1a], r1
 fd 29                 cmov.slt	r5, r1
 f5 15                 cmp	r2, r5
 df 80 05              brsge16	0x580 <L35>
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 df 7a 05              brsge16	0x57a <L35>
 f4 01                 ldsp16	r5, [sp+0x0]
 f5 1d                 cmp	r3, r5
 fc 2b                 cmov.ult	r5, r3
 f4 8d                 lsr16.1	r5
 f4 10                 ldsp16	r4, [sp+0x4]
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 f4 a5                 tst8	r5
 da 54 05              breq16	0x554 <L34>
 f0 0f 02              cmpi.s8	r3, 0x2
 da 4e 05              breq16	0x54e <L34>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 da 47 05              breq16	0x547 <L34>
 01                    mov	r4, r5
 10                    add	r4, r4
 f4 68                 stsp16	[sp+0xa], r4
 f0 3d 20              stsp16	[sp+0x20], r5
 01                    mov	r4, r5
 f1 74                 zext8	r4
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 78                 stsp16	[sp+0xe], r4
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f0 3d 1c              stsp16	[sp+0x1c], r5
 31                    cmp	r4, r5
 f2 39                 sub	r1, r1
 df 4b 06              brsge16	0x64b <L44>
<L8>:
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 38                 ldsp16	r4, [sp+0xe]
 14                    add	r5, r4
 f0 3d 12              stsp16	[sp+0x12], r5
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 29                 ldsp16	r5, [sp+0xa]
 21                    sub	r4, r5
 f4 40                 stsp16	[sp+0x0], r4
 c0 7f                 ldi8	r4, 0x7f
 f0 35 10              ldsp16	r5, [sp+0x10]
 31                    cmp	r4, r5
 d2 5d                 brult8	0x5d <L10>
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 40                 cmpi.s8	r4, 0x40
 d9 56                 brsge8	0x56 <L10>
 f4 01                 ldsp16	r5, [sp+0x0]
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 08                    mov	r6, r4
 29                    sub	r6, r5
 f0 37 12              ldsp16	r7, [sp+0x12]
 3b                    cmp	r6, r7
 d9 49                 brsge8	0x49 <L10>
 f0 36 12              ldsp16	r6, [sp+0x12]
 ce 01                 cmpi.s8	r6, 0x1
 fd 66                 cmov.sge	r4, r6
 16                    add	r5, r6
 cd 40                 cmpi.s8	r5, 0x40
 f0 02 40              ldi8	r2, 0x40
 fd 15                 cmov.slt	r2, r5
 f5 22                 cmp	r4, r2
 d9 36                 brsge8	0x36 <L10>
 c5 00 05              ldi16	r5, 0x500
 f0 36 10              ldsp16	r6, [sp+0x10]
 16                    add	r5, r6
 f4 51                 stsp16	[sp+0x4], r5
<L9>:
 0c                    mov	r7, r4
 c1 07                 ldi8	r5, 0x7
 f1 0d                 mov	r1, r5
 9d                    or	r7, r5
 f4 af                 inc16	r7
 f5 2e                 cmp	r7, r2
 f1 02                 mov	r0, r2
 fd 07                 cmov.slt	r0, r7
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 c6 ff ff              ldi16	r6, 0xffff
 fa 09                 shl16v	r6, r5
 f4 9e                 not16	r6
 04                    mov	r5, r4
 f9 a4                 and	r5, r1
 fa 09                 shl16v	r6, r5
 fa 34                 lsl16i	r4, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 a6                    xor	r5, r6
 51                    st8	[r4], r5
 f1 20                 mov	r4, r0
 d3 d3                 brslt8	-0x2d <L9>
<L10>:
 f0 31 1a              ldsp16	r1, [sp+0x1a]
 f4 b1                 dec16	r1
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 d2 59                 brult8	0x59 <L12>
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 40                 cmpi.s8	r4, 0x40
 d9 52                 brsge8	0x52 <L12>
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 77                 zext8	r7
 a5                    xor	r5, r5
 01                    mov	r4, r5
 0b                    mov	r6, r7
 23                    sub	r4, r7
 f0 37 12              ldsp16	r7, [sp+0x12]
 33                    cmp	r4, r7
 f0 00 40              ldi8	r0, 0x40
 d9 41                 brsge8	0x41 <L12>
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 01                 cmpi.s8	r4, 0x1
 fd 6c                 cmov.sge	r5, r4
 18                    add	r6, r4
 ce 40                 cmpi.s8	r6, 0x40
 fd 06                 cmov.slt	r0, r6
 f5 24                 cmp	r5, r0
 d9 31                 brsge8	0x31 <L12>
 c4 00 05              ldi16	r4, 0x500
 f2 0c                 add	r1, r4
<L11>:
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 f1 1c                 mov	r3, r4
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 28                 cmp	r6, r0
 f1 10                 mov	r2, r0
 fd 16                 cmov.slt	r2, r6
 f1 2e                 mov	r7, r2
 2d                    sub	r7, r5
 c4 ff ff              ldi16	r4, 0xffff
 fa 03                 shl16v	r4, r7
 f4 9c                 not16	r4
 0d                    mov	r7, r5
 f9 ec                 and	r7, r3
 fa 03                 shl16v	r4, r7
 fa 44                 lsl16i	r5, 0x4
 c7 80 0f              ldi16	r7, 0xf80
 87                    and	r5, r7
 f2 25                 add	r5, r1
 4d                    ld8u	r7, [r5]
 ac                    xor	r7, r4
 57                    st8	[r5], r7
 f1 26                 mov	r5, r2
 d3 d4                 brslt8	-0x2c <L11>
<L12>:
 f0 34 20              ldsp16	r4, [sp+0x20]
 f1 74                 zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 f2 39                 sub	r1, r1
 da 5c 04              breq16	0x45c <L35>
 f0 32 0e              ldsp16	r2, [sp+0xe]
 c7 ff ff              ldi16	r7, 0xffff
 f9 ea                 xor	r7, r2
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 f1 23                 mov	r4, r3
 13                    add	r4, r7
 f0 3c 1e              stsp16	[sp+0x1e], r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 1c                    add	r7, r4
 f0 3f 16              stsp16	[sp+0x16], r7
 c3 01                 ldi8	r7, 0x1
 f2 5e                 sub	r7, r2
 f2 4a                 sub	r3, r2
 f2 52                 sub	r4, r2
 c6 ff 04              ldi16	r6, 0x4ff
 f0 35 10              ldsp16	r5, [sp+0x10]
 19                    add	r6, r5
 f4 52                 stsp16	[sp+0x4], r6
 f4 b5                 dec16	r5
 f0 3d 10              stsp16	[sp+0x10], r5
 f0 04 00 05           ldi16	r0, 0x500
 f0 3b 1a              stsp16	[sp+0x1a], r3
 f1 27                 mov	r5, r3
 f2 24                 add	r5, r0
 f0 3d 18              stsp16	[sp+0x18], r5
 f0 35 12              ldsp16	r5, [sp+0x12]
 fa 44                 lsl16i	r5, 0x4
 f4 59                 stsp16	[sp+0x6], r5
 f0 3c 14              stsp16	[sp+0x14], r4
 fa 34                 lsl16i	r4, 0x4
 f4 60                 stsp16	[sp+0x8], r4
 f1 02                 mov	r0, r2
 f1 19                 mov	r3, r1
 e0 dd 01              jmp16	477 <L23>
<L13>:
 f4 ad                 inc16	r5
 f4 b3                 dec16	r3
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 b4                 dec16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f4 30                 ldsp16	r4, [sp+0xc]
 c8 10                 addi.s8	r4, 0x10
 f4 70                 stsp16	[sp+0xc], r4
 f0 32 06              ldsp16	r2, [sp+0x6]
 f5 16                 cmp	r2, r6
 af                    xor	r7, r7
 df f2 03              brsge16	0x3f2 <L35>
<L14>:
 f0 3b 10              stsp16	[sp+0x10], r3
 f1 22                 mov	r4, r2
 f4 40                 stsp16	[sp+0x0], r4
 f1 0d                 mov	r1, r5
 f1 1e                 mov	r3, r6
 f4 b3                 dec16	r3
 f1 06                 mov	r0, r6
 f1 2b                 mov	r6, r3
 1a                    add	r6, r6
 03                    mov	r4, r7
 2e                    sub	r7, r6
 f6 29                 tst16	r1
 08                    mov	r6, r4
 fd 77                 cmov.sge	r6, r7
 fd 43                 cmov.sge	r0, r3
 f0 33 10              ldsp16	r3, [sp+0x10]
 f4 aa                 inc16	r2
 f0 3a 06              stsp16	[sp+0x6], r2
 f1 26                 mov	r5, r2
 15                    add	r5, r5
 f2 25                 add	r5, r1
 16                    add	r5, r6
 f1 28                 mov	r6, r0
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 b4                 dec16	r4
 f4 48                 stsp16	[sp+0x2], r4
 f4 20                 ldsp16	r4, [sp+0x8]
 c8 f0                 addi.s8	r4, -0x10
 f4 60                 stsp16	[sp+0x8], r4
 f4 00                 ldsp16	r4, [sp+0x0]
 32                    cmp	r4, r6
 d9 ab                 brsge8	-0x55 <L13>
 02                    mov	r4, r6
 f0 31 04              ldsp16	r1, [sp+0x4]
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f1 03                 mov	r0, r3
 f1 1c                 mov	r3, r4
 28                    sub	r6, r4
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 04                 add	r0, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 f4 69                 stsp16	[sp+0xa], r5
 d2 23                 brult8	0x23 <L15>
 ce 40                 cmpi.s8	r6, 0x40
 d8 1f                 bruge8	0x1f <L15>
 c3 07                 ldi8	r7, 0x7
 8e                    and	r7, r6
 c0 01                 ldi8	r4, 0x1
 fa 03                 shl16v	r4, r7
 0e                    mov	r7, r6
 fa 64                 lsl16i	r7, 0x4
 f0 06 80 03           ldi16	r2, 0x380
 f9 5c                 and	r2, r7
 f2 11                 add	r2, r1
 f4 39                 ldsp16	r5, [sp+0xe]
 f2 15                 add	r2, r5
 f4 29                 ldsp16	r5, [sp+0xa]
 ed e4 20              ld8u	r7, [r2+0]
 ac                    xor	r7, r4
 ee e4 20              st8	[r2+0], r7
<L15>:
 f0 32 20              ldsp16	r2, [sp+0x20]
 f4 00                 ldsp16	r4, [sp+0x0]
 f2 14                 add	r2, r4
 ce 40                 cmpi.s8	r6, 0x40
 d8 1f                 bruge8	0x1f <L16>
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 19                 brult8	0x19 <L16>
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 c3 01                 ldi8	r7, 0x1
 fa 0c                 shl16v	r7, r4
 fa 54                 lsl16i	r6, 0x4
 c4 80 03              ldi16	r4, 0x380
 82                    and	r4, r6
 f0 35 18              ldsp16	r5, [sp+0x18]
 11                    add	r4, r5
 f4 29                 ldsp16	r5, [sp+0xa]
 f4 02                 ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 ab                    xor	r6, r7
 52                    st8	[r4], r6
<L16>:
 f1 2b                 mov	r6, r3
 f0 34 16              ldsp16	r4, [sp+0x16]
 18                    add	r6, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 1c                 brult8	0x1c <L17>
 ce 40                 cmpi.s8	r6, 0x40
 d8 18                 bruge8	0x18 <L17>
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 c3 01                 ldi8	r7, 0x1
 fa 0c                 shl16v	r7, r4
 02                    mov	r4, r6
 fa 34                 lsl16i	r4, 0x4
 c5 80 03              ldi16	r5, 0x380
 84                    and	r5, r4
 f2 25                 add	r5, r1
 f4 38                 ldsp16	r4, [sp+0xe]
 14                    add	r5, r4
 41                    ld8u	r4, [r5]
 a3                    xor	r4, r7
 54                    st8	[r5], r4
 f4 29                 ldsp16	r5, [sp+0xa]
<L17>:
 ce 40                 cmpi.s8	r6, 0x40
 d8 1f                 bruge8	0x1f <L18>
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 19                 brult8	0x19 <L18>
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 fa 54                 lsl16i	r6, 0x4
 c5 80 03              ldi16	r5, 0x380
 86                    and	r5, r6
 f0 36 18              ldsp16	r6, [sp+0x18]
 16                    add	r5, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 a8                    xor	r6, r4
 56                    st8	[r5], r6
 f4 29                 ldsp16	r5, [sp+0xa]
<L18>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 23                 cmp	r4, r3
 f1 2b                 mov	r6, r3
 f0 33 10              ldsp16	r3, [sp+0x10]
 da ef fe              breq16	-0x111 <L13>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 39                 ldsp16	r5, [sp+0xe]
 11                    add	r4, r5
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 26                    sub	r5, r6
 c3 7f                 ldi8	r7, 0x7f
 f1 05                 mov	r0, r5
 3d                    cmp	r7, r5
 f0 3e 12              stsp16	[sp+0x12], r6
 d2 1d                 brult8	0x1d <L19>
 cc 40                 cmpi.s8	r4, 0x40
 d8 19                 bruge8	0x19 <L19>
 c1 07                 ldi8	r5, 0x7
 84                    and	r5, r4
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 c5 80 03              ldi16	r5, 0x380
 f4 23                 ldsp16	r7, [sp+0x8]
 87                    and	r5, r7
 f2 24                 add	r5, r0
 c7 00 05              ldi16	r7, 0x500
 17                    add	r5, r7
 4d                    ld8u	r7, [r5]
 ae                    xor	r7, r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 57                    st8	[r5], r7
<L19>:
 f1 0e                 mov	r1, r6
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 f2 0d                 add	r1, r5
 cc 40                 cmpi.s8	r4, 0x40
 c3 7f                 ldi8	r7, 0x7f
 d8 1d                 bruge8	0x1d <L20>
 f5 2d                 cmp	r7, r1
 d2 19                 brult8	0x19 <L20>
 c1 07                 ldi8	r5, 0x7
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 c4 80 03              ldi16	r4, 0x380
 f4 21                 ldsp16	r5, [sp+0x8]
 81                    and	r4, r5
 f2 21                 add	r4, r1
 c5 00 05              ldi16	r5, 0x500
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 a6                    xor	r5, r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 51                    st8	[r4], r5
<L20>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 f4 01                 ldsp16	r5, [sp+0x0]
 14                    add	r5, r4
 f5 2c                 cmp	r7, r0
 0d                    mov	r7, r5
 d2 1e                 brult8	0x1e <L21>
 cd 40                 cmpi.s8	r5, 0x40
 d8 1a                 bruge8	0x1a <L21>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 c5 80 03              ldi16	r5, 0x380
 f4 32                 ldsp16	r6, [sp+0xc]
 86                    and	r5, r6
 f2 24                 add	r5, r0
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 a8                    xor	r6, r4
 56                    st8	[r5], r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 07                    mov	r5, r7
<L21>:
 cd 40                 cmpi.s8	r5, 0x40
 f4 29                 ldsp16	r5, [sp+0xa]
 dd 65 fe              bruge16	-0x19b <L13>
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 dc 5e fe              brult16	-0x1a2 <L13>
 c0 07                 ldi8	r4, 0x7
 8c                    and	r7, r4
 c0 01                 ldi8	r4, 0x1
 fa 03                 shl16v	r4, r7
 c5 80 03              ldi16	r5, 0x380
 f4 32                 ldsp16	r6, [sp+0xc]
 86                    and	r5, r6
 f2 25                 add	r5, r1
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 a8                    xor	r6, r4
 56                    st8	[r5], r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 f4 29                 ldsp16	r5, [sp+0xa]
 e0 40 fe              jmp16	-448 <L13>
<L22>:
 f4 2b                 ldsp16	r7, [sp+0xa]
 f4 af                 inc16	r7
 f0 34 10              ldsp16	r4, [sp+0x10]
 f4 b4                 dec16	r4
 f0 3c 10              stsp16	[sp+0x10], r4
 f4 b6                 dec16	r6
 f4 52                 stsp16	[sp+0x4], r6
 f4 20                 ldsp16	r4, [sp+0x8]
 c8 10                 addi.s8	r4, 0x10
 f4 60                 stsp16	[sp+0x8], r4
 f5 18                 cmp	r3, r0
 f1 0a                 mov	r1, r2
 df 2e 02              brsge16	0x22e <L35>
<L23>:
 f1 23                 mov	r4, r3
 f4 40                 stsp16	[sp+0x0], r4
 03                    mov	r4, r7
 f1 24                 mov	r5, r0
 f4 b5                 dec16	r5
 09                    mov	r6, r5
 1a                    add	r6, r6
 f1 2d                 mov	r7, r1
 2e                    sub	r7, r6
 f6 2c                 tst16	r4
 f1 29                 mov	r6, r1
 fd 77                 cmov.sge	r6, r7
 fd 45                 cmov.sge	r0, r5
 f4 ab                 inc16	r3
 f1 27                 mov	r5, r3
 15                    add	r5, r5
 14                    add	r5, r4
 16                    add	r5, r6
 f4 69                 stsp16	[sp+0xa], r5
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 b4                 dec16	r4
 f4 48                 stsp16	[sp+0x2], r4
 f4 18                 ldsp16	r4, [sp+0x6]
 c8 f0                 addi.s8	r4, -0x10
 f4 58                 stsp16	[sp+0x6], r4
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 20                 cmp	r4, r0
 f1 11                 mov	r2, r1
 f4 12                 ldsp16	r6, [sp+0x4]
 d9 ae                 brsge8	-0x52 <L22>
 f0 3b 20              stsp16	[sp+0x20], r3
 f1 0e                 mov	r1, r6
 f0 35 12              ldsp16	r5, [sp+0x12]
 f0 38 0c              stsp16	[sp+0xc], r0
 f2 54                 sub	r5, r0
 f0 32 10              ldsp16	r2, [sp+0x10]
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 14                 add	r2, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 22                 brult8	0x22 <L24>
 cd 40                 cmpi.s8	r5, 0x40
 d8 1e                 bruge8	0x1e <L24>
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 88                    and	r6, r4
 c0 01                 ldi8	r4, 0x1
 fa 02                 shl16v	r4, r6
 09                    mov	r6, r5
 fa 54                 lsl16i	r6, 0x4
 f0 04 80 03           ldi16	r0, 0x380
 f9 18                 and	r0, r6
 f2 01                 add	r0, r1
 f4 3a                 ldsp16	r6, [sp+0xe]
 f2 06                 add	r0, r6
 ed c0 20              ld8u	r6, [r0+0]
 98                    or	r6, r4
 ee c0 20              st8	[r0+0], r6
<L24>:
 f0 30 1a              ldsp16	r0, [sp+0x1a]
 f4 00                 ldsp16	r4, [sp+0x0]
 f2 04                 add	r0, r4
 cd 40                 cmpi.s8	r5, 0x40
 d8 1e                 bruge8	0x1e <L25>
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 18                 brult8	0x18 <L25>
 01                    mov	r4, r5
 c2 07                 ldi8	r6, 0x7
 82                    and	r4, r6
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 03              ldi16	r4, 0x380
 81                    and	r4, r5
 f0 35 18              ldsp16	r5, [sp+0x18]
 11                    add	r4, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 11                    add	r4, r5
 44                    ld8u	r5, [r4]
 96                    or	r5, r6
 51                    st8	[r4], r5
<L25>:
 f4 31                 ldsp16	r5, [sp+0xc]
 f0 34 16              ldsp16	r4, [sp+0x16]
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 f1 14                 mov	r2, r4
 d2 1b                 brult8	0x1b <L26>
 cd 40                 cmpi.s8	r5, 0x40
 d8 17                 bruge8	0x17 <L26>
 01                    mov	r4, r5
 c2 07                 ldi8	r6, 0x7
 82                    and	r4, r6
 c3 01                 ldi8	r7, 0x1
 fa 0c                 shl16v	r7, r4
 01                    mov	r4, r5
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f2 29                 add	r6, r1
 f4 38                 ldsp16	r4, [sp+0xe]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 93                    or	r4, r7
 58                    st8	[r6], r4
<L26>:
 cd 40                 cmpi.s8	r5, 0x40
 d8 1c                 bruge8	0x1c <L27>
 f5 10                 cmp	r2, r0
 d2 18                 brult8	0x18 <L27>
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 88                    and	r6, r4
 c0 01                 ldi8	r4, 0x1
 fa 02                 shl16v	r4, r6
 fa 44                 lsl16i	r5, 0x4
 c6 80 03              ldi16	r6, 0x380
 89                    and	r6, r5
 f0 35 18              ldsp16	r5, [sp+0x18]
 19                    add	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 94                    or	r5, r4
 59                    st8	[r6], r5
<L27>:
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f0 33 20              ldsp16	r3, [sp+0x20]
 f5 18                 cmp	r3, r0
 f1 29                 mov	r6, r1
 f2 42                 sub	r2, r2
 da f1 fe              breq16	-0x10f <L22>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 39                 ldsp16	r5, [sp+0xe]
 11                    add	r4, r5
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 f2 54                 sub	r5, r0
 f0 01 7f              ldi8	r1, 0x7f
 f1 05                 mov	r0, r5
 f5 0d                 cmp	r1, r5
 d2 1d                 brult8	0x1d <L28>
 cc 40                 cmpi.s8	r4, 0x40
 d8 19                 bruge8	0x19 <L28>
 08                    mov	r6, r4
 c1 07                 ldi8	r5, 0x7
 89                    and	r6, r5
 c3 01                 ldi8	r7, 0x1
 fa 0e                 shl16v	r7, r6
 c6 80 03              ldi16	r6, 0x380
 f4 19                 ldsp16	r5, [sp+0x6]
 89                    and	r6, r5
 f2 28                 add	r6, r0
 c5 00 05              ldi16	r5, 0x500
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 97                    or	r5, r7
 59                    st8	[r6], r5
 f4 12                 ldsp16	r6, [sp+0x4]
<L28>:
 f0 31 0c              ldsp16	r1, [sp+0xc]
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 f2 0d                 add	r1, r5
 cc 40                 cmpi.s8	r4, 0x40
 d8 1e                 bruge8	0x1e <L29>
 c1 7f                 ldi8	r5, 0x7f
 f5 25                 cmp	r5, r1
 d2 18                 brult8	0x18 <L29>
 c1 07                 ldi8	r5, 0x7
 81                    and	r4, r5
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 c4 80 03              ldi16	r4, 0x380
 f4 1a                 ldsp16	r6, [sp+0x6]
 82                    and	r4, r6
 f2 21                 add	r4, r1
 c6 00 05              ldi16	r6, 0x500
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 99                    or	r6, r5
 52                    st8	[r4], r6
 f4 12                 ldsp16	r6, [sp+0x4]
<L29>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 f4 01                 ldsp16	r5, [sp+0x0]
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 f4 41                 stsp16	[sp+0x0], r5
 d2 20                 brult8	0x20 <L30>
 cd 40                 cmpi.s8	r5, 0x40
 d8 1c                 bruge8	0x1c <L30>
 f4 01                 ldsp16	r5, [sp+0x0]
 c0 07                 ldi8	r4, 0x7
 84                    and	r5, r4
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 c5 80 03              ldi16	r5, 0x380
 f4 22                 ldsp16	r6, [sp+0x8]
 86                    and	r5, r6
 f2 24                 add	r5, r0
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 98                    or	r6, r4
 56                    st8	[r5], r6
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 01                 ldsp16	r5, [sp+0x0]
<L30>:
 cd 40                 cmpi.s8	r5, 0x40
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f0 33 20              ldsp16	r3, [sp+0x20]
 dd 5e fe              bruge16	-0x1a2 <L22>
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 dc 57 fe              brult16	-0x1a9 <L22>
 c0 07                 ldi8	r4, 0x7
 f4 01                 ldsp16	r5, [sp+0x0]
 84                    and	r5, r4
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 c5 80 03              ldi16	r5, 0x380
 f4 22                 ldsp16	r6, [sp+0x8]
 86                    and	r5, r6
 f2 25                 add	r5, r1
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 98                    or	r6, r4
 56                    st8	[r5], r6
 f4 12                 ldsp16	r6, [sp+0x4]
 f0 33 20              ldsp16	r3, [sp+0x20]
 e0 37 fe              jmp16	-457 <L22>
<L31>:
 d6 ff                 adjsp	-0x1
 08                    mov	r6, r4
 c0 02                 ldi8	r4, 0x2
 f1 30                 stsp8	[sp+0x0], r4
 f1 23                 mov	r4, r3
 f4 0d                 ldsp16	r5, [sp+0x3]
 f4 07                 ldsp16	r7, [sp+0x1]
 e1 d2 f3              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d4 6e                 jmp8	0x6e <L35>
<L32>:
 f4 a4                 tst8	r4
 d0 6a                 breq8	0x6a <L35>
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 a4                 tst8	r4
 d0 64                 breq8	0x64 <L35>
 f1 21                 mov	r4, r1
 f1 28                 mov	r6, r0
 f0 30 02              ldsp16	r0, [sp+0x2]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 21                 ldsp16	r5, [sp+0x8]
 f4 b5                 dec16	r5
 d7 28                 sys	draw_filled_rect_black
 f1 24                 mov	r5, r0
 c2 01                 ldi8	r6, 0x1
 f4 03                 ldsp16	r7, [sp+0x0]
 d7 28                 sys	draw_filled_rect_black
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
 d4 41                 jmp8	0x41 <L35>
<L33>:
 f4 a3                 tst8	r3
 d0 3d                 breq8	0x3d <L35>
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 a4                 tst8	r4
 d0 37                 breq8	0x37 <L35>
 f1 21                 mov	r4, r1
 f1 28                 mov	r6, r0
 c3 01                 ldi8	r7, 0x1
 f0 31 02              ldsp16	r1, [sp+0x2]
 f1 25                 mov	r5, r1
 d7 27                 sys	draw_filled_rect_white
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 b5                 dec16	r5
 d7 27                 sys	draw_filled_rect_white
 f1 25                 mov	r5, r1
 c2 01                 ldi8	r6, 0x1
 f4 03                 ldsp16	r7, [sp+0x0]
 d7 27                 sys	draw_filled_rect_white
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 b4                 dec16	r4
 d7 27                 sys	draw_filled_rect_white
 d4 14                 jmp8	0x14 <L35>
<L34>:
 d6 ff                 adjsp	-0x1
 c0 03                 ldi8	r4, 0x3
 f1 30                 stsp8	[sp+0x0], r4
 f0 34 11              ldsp16	r4, [sp+0x11]
 f4 0d                 ldsp16	r5, [sp+0x3]
 f1 2b                 mov	r6, r3
 f4 07                 ldsp16	r7, [sp+0x1]
 e1 62 f3              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
<L35>:
 d6 2a                 adjsp	0x2a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L36>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 34                 sub	r0, r4
 f1 70                 zext8	r0
 a0                    xor	r4, r4
 f0 38 0c              stsp16	[sp+0xc], r0
 f2 50                 sub	r4, r0
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f4 08                 ldsp16	r4, [sp+0x2]
 f6 2c                 tst16	r4
 d3 6f                 brslt8	0x6f <L40>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 34                    cmp	r5, r4
 d9 66                 brsge8	0x66 <L40>
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 01                    mov	r4, r5
 f4 32                 ldsp16	r6, [sp+0xc]
 12                    add	r4, r6
 c2 80                 ldi8	r6, 0x80
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 cd 01                 cmpi.s8	r5, 0x1
 f2 39                 sub	r1, r1
 fd 4d                 cmov.sge	r1, r5
 c5 00 05              ldi16	r5, 0x500
 f2 25                 add	r5, r1
 f4 61                 stsp16	[sp+0x8], r5
 f1 11                 mov	r2, r1
 f1 06                 mov	r0, r6
 f2 3e                 sub	r1, r6
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 50                 stsp16	[sp+0x4], r4
 d4 07                 jmp8	0x7 <L38>
<L37>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 d9 3a                 brsge8	0x3a <L40>
<L38>:
 f4 13                 ldsp16	r7, [sp+0x4]
 c1 07                 ldi8	r5, 0x7
 0b                    mov	r6, r7
 99                    or	r6, r5
 f4 08                 ldsp16	r4, [sp+0x2]
 38                    cmp	r6, r4
 f4 5a                 stsp16	[sp+0x6], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 10                 cmp	r2, r0
 d9 e4                 brsge8	-0x1c <L37>
 f4 10                 ldsp16	r4, [sp+0x4]
 23                    sub	r4, r7
 0b                    mov	r6, r7
 c7 ff ff              ldi16	r7, 0xffff
 fa 0c                 shl16v	r7, r4
 f4 9f                 not16	r7
 86                    and	r5, r6
 fa 0d                 shl16v	r7, r5
 fa 54                 lsl16i	r6, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 86                    and	r5, r6
 f4 20                 ldsp16	r4, [sp+0x8]
 14                    add	r5, r4
 f1 21                 mov	r4, r1
<L39>:
 49                    ld8u	r6, [r5]
 ab                    xor	r6, r7
 f6 0e                 st8	[r5+], r6
 f4 ac                 inc16	r4
 f6 2c                 tst16	r4
 d1 f6                 brne8	-0xa <L39>
 d4 bf                 jmp8	-0x41 <L37>
<L40>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 0c                    mov	r7, r4
 f4 b7                 dec16	r7
 cf 40                 cmpi.s8	r7, 0x40
 dd 88 f7              bruge16	-0x878 <L1>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 34                    cmp	r5, r4
 df 7e f7              brsge16	-0x882 <L1>
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f2 05                 add	r0, r5
 c2 80                 ldi8	r6, 0x80
 f5 06                 cmp	r0, r6
 fd 30                 cmov.slt	r6, r0
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 c5 00 05              ldi16	r5, 0x500
 14                    add	r5, r4
 f4 61                 stsp16	[sp+0x8], r5
 f4 58                 stsp16	[sp+0x6], r4
 f1 0e                 mov	r1, r6
 22                    sub	r4, r6
 f4 70                 stsp16	[sp+0xc], r4
 03                    mov	r4, r7
 d4 08                 jmp8	0x8 <L42>
<L41>:
 f1 2c                 mov	r7, r0
 f4 11                 ldsp16	r5, [sp+0x4]
 37                    cmp	r5, r7
 df 53 f7              brsge16	-0x8ad <L1>
<L42>:
 08                    mov	r6, r4
 c0 07                 ldi8	r4, 0x7
 06                    mov	r5, r6
 94                    or	r5, r4
 37                    cmp	r5, r7
 f1 07                 mov	r0, r7
 03                    mov	r4, r7
 f4 51                 stsp16	[sp+0x4], r5
 fd 25                 cmov.slt	r4, r5
 f4 ac                 inc16	r4
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 25                 cmp	r5, r1
 d9 e3                 brsge8	-0x1d <L41>
 04                    mov	r5, r4
 26                    sub	r5, r6
 c7 ff ff              ldi16	r7, 0xffff
 fa 0d                 shl16v	r7, r5
 f4 9f                 not16	r7
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 fa 0d                 shl16v	r7, r5
 fa 54                 lsl16i	r6, 0x4
 f0 06 80 0f           ldi16	r2, 0xf80
 f9 58                 and	r2, r6
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 15                 add	r2, r5
 f4 32                 ldsp16	r6, [sp+0xc]
<L43>:
 ed a4 20              ld8u	r5, [r2+0]
 a7                    xor	r5, r7
 f0 6d a5              st8	[r2+], r5
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 f3                 brne8	-0xd <L43>
 d4 b8                 jmp8	-0x48 <L41>
<L44>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 34                 sub	r0, r4
 f1 70                 zext8	r0
 f0 38 0c              stsp16	[sp+0xc], r0
 f2 38                 sub	r1, r0
 f0 39 12              stsp16	[sp+0x12], r1
 f4 08                 ldsp16	r4, [sp+0x2]
 f6 2c                 tst16	r4
 d3 71                 brslt8	0x71 <L48>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 12              ldsp16	r5, [sp+0x12]
 34                    cmp	r5, r4
 d9 68                 brsge8	0x68 <L48>
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 01                    mov	r4, r5
 f4 32                 ldsp16	r6, [sp+0xc]
 12                    add	r4, r6
 c2 80                 ldi8	r6, 0x80
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 cd 01                 cmpi.s8	r5, 0x1
 f2 42                 sub	r2, r2
 fd 55                 cmov.sge	r2, r5
 c5 00 05              ldi16	r5, 0x500
 f2 26                 add	r5, r2
 f4 61                 stsp16	[sp+0x8], r5
 f1 02                 mov	r0, r2
 f1 0e                 mov	r1, r6
 f2 46                 sub	r2, r6
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 50                 stsp16	[sp+0x4], r4
 d4 07                 jmp8	0x7 <L46>
<L45>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 d9 3c                 brsge8	0x3c <L48>
<L46>:
 f4 11                 ldsp16	r5, [sp+0x4]
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 38                    cmp	r6, r4
 f4 5a                 stsp16	[sp+0x6], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 01                 cmp	r0, r1
 d9 e4                 brsge8	-0x1c <L45>
 f4 12                 ldsp16	r6, [sp+0x4]
 29                    sub	r6, r5
 c4 ff ff              ldi16	r4, 0xffff
 0c                    mov	r7, r4
 fa 0e                 shl16v	r7, r6
 ac                    xor	r7, r4
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 88                    and	r6, r4
 fa 0e                 shl16v	r7, r6
 fa 44                 lsl16i	r5, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 84                    and	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 14                    add	r5, r4
 f1 2a                 mov	r6, r2
<L47>:
 41                    ld8u	r4, [r5]
 a3                    xor	r4, r7
 f6 0c                 st8	[r5+], r4
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 f6                 brne8	-0xa <L47>
 d4 bd                 jmp8	-0x43 <L45>
<L48>:
 f0 35 12              ldsp16	r5, [sp+0x12]
 f0 34 14              ldsp16	r4, [sp+0x14]
 f1 14                 mov	r2, r4
 f4 b2                 dec16	r2
 f0 0e 40              cmpi.s8	r2, 0x40
 aa                    xor	r6, r6
 dd 1f f9              bruge16	-0x6e1 <L8>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 34                    cmp	r5, r4
 df 18 f9              brsge16	-0x6e8 <L8>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f2 04                 add	r0, r4
 c1 80                 ldi8	r5, 0x80
 f5 05                 cmp	r0, r5
 fd 28                 cmov.slt	r5, r0
 cc 01                 cmpi.s8	r4, 0x1
 f1 0e                 mov	r1, r6
 fd 4c                 cmov.sge	r1, r4
 c4 00 05              ldi16	r4, 0x500
 f2 21                 add	r4, r1
 f4 60                 stsp16	[sp+0x8], r4
 f1 21                 mov	r4, r1
 f1 05                 mov	r0, r5
 21                    sub	r4, r5
 f4 70                 stsp16	[sp+0xc], r4
 f1 22                 mov	r4, r2
 f4 50                 stsp16	[sp+0x4], r4
 d4 07                 jmp8	0x7 <L50>
<L49>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 22                 cmp	r4, r2
 df e9 f8              brsge16	-0x717 <L8>
<L50>:
 f4 12                 ldsp16	r6, [sp+0x4]
 06                    mov	r5, r6
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 22                 mov	r4, r2
 f4 59                 stsp16	[sp+0x6], r5
 fd 25                 cmov.slt	r4, r5
 f4 ac                 inc16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 08                 cmp	r1, r0
 d9 e3                 brsge8	-0x1d <L49>
 f4 13                 ldsp16	r7, [sp+0x4]
 2e                    sub	r7, r6
 c4 ff ff              ldi16	r4, 0xffff
 04                    mov	r5, r4
 fa 07                 shl16v	r5, r7
 a4                    xor	r5, r4
 0e                    mov	r7, r6
 c0 07                 ldi8	r4, 0x7
 8c                    and	r7, r4
 fa 07                 shl16v	r5, r7
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 88                    and	r6, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 18                    add	r6, r4
 f4 33                 ldsp16	r7, [sp+0xc]
<L51>:
 42                    ld8u	r4, [r6]
 a1                    xor	r4, r5
 f6 14                 st8	[r6+], r4
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f6                 brne8	-0xa <L51>
 d4 bc                 jmp8	-0x44 <L49>
<L52>:
 c4 ff ff              ldi16	r4, 0xffff
 f4 03                 ldsp16	r7, [sp+0x0]
 a3                    xor	r4, r7
 f4 22                 ldsp16	r6, [sp+0x8]
 18                    add	r6, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 14                    add	r5, r4
 f0 3e 28              stsp16	[sp+0x28], r6
 f0 3d 26              stsp16	[sp+0x26], r5
 f0 3b 24              stsp16	[sp+0x24], r3
 f4 10                 ldsp16	r4, [sp+0x4]
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 15 22              leasp	r5, 0x22
 03                    mov	r4, r7
 e1 2e 29              call16	_ZN15arduboy2_shapes11walk_cornerIZN12_GLOBAL__N_118drawRoundRect_implILh0EEEviihhhEUliiE0_ZNS2_ILh0EEEviihhhEUliiE1_EEvhT_T0_
 e0 c8 fd              jmp16	-568 <L35>
<L53>:
 c4 ff ff              ldi16	r4, 0xffff
 f0 30 00              ldsp16	r0, [sp+0x0]
 f9 82                 xor	r4, r0
 f4 1a                 ldsp16	r6, [sp+0x6]
 18                    add	r6, r4
 f4 23                 ldsp16	r7, [sp+0x8]
 1c                    add	r7, r4
 f0 3e 28              stsp16	[sp+0x28], r6
 f0 3f 26              stsp16	[sp+0x26], r7
 f0 3b 24              stsp16	[sp+0x24], r3
 f4 10                 ldsp16	r4, [sp+0x4]
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 15 22              leasp	r5, 0x22
 f1 20                 mov	r4, r0
 e1 42 27              call16	_ZN15arduboy2_shapes11walk_cornerIZN12_GLOBAL__N_118drawRoundRect_implILh1EEEviihhhEUliiE0_ZNS2_ILh1EEEviihhhEUliiE1_EEvhT_T0_
 e0 a1 fd              jmp16	-607 <L35>
 00                    nop

<Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e6                 adjsp	-0x1a
 f4 4b                 stsp16	[sp+0x2], r7
 f1 1d                 mov	r3, r5
 c1 7f                 ldi8	r5, 0x7f
 f4 50                 stsp16	[sp+0x4], r4
 34                    cmp	r5, r4
 f8 24                 cset.slt	r4
 f0 0f 40              cmpi.s8	r3, 0x40
 f8 2d                 cset.sge	r5
 94                    or	r5, r4
 f0 1c 25              ldsp8u	r4, [sp+0x25]
 f4 40                 stsp16	[sp+0x0], r4
 f1 06                 mov	r0, r6
 f0 1f 26              ldsp8u	r7, [sp+0x26]
 f4 a7                 tst8	r7
 c0 01                 ldi8	r4, 0x1
 f1 14                 mov	r2, r4
 84                    and	r5, r4
 da fb 00              breq16	0xfb <L0>
 cf 01                 cmpi.s8	r7, 0x1
 db ed 01              brne16	0x1ed <L1>
 f4 a5                 tst8	r5
 db 37 03              brne16	0x337 <L10>
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 2e 03              brsge16	0x32e <L10>
 0c                    mov	r7, r4
 f4 09                 ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 25 03              brsge16	0x325 <L10>
 f1 0b                 mov	r1, r3
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 04                    mov	r5, r4
 fd 6b                 cmov.sge	r5, r3
 f4 61                 stsp16	[sp+0x8], r5
 f4 13                 ldsp16	r7, [sp+0x4]
 cf 01                 cmpi.s8	r7, 0x1
 04                    mov	r5, r4
 fd 6f                 cmov.sge	r5, r7
 f2 2c                 add	r7, r0
 c0 40                 ldi8	r4, 0x40
 f0 0d 40              cmpi.s8	r1, 0x40
 f0 39 0c              stsp16	[sp+0xc], r1
 fd 21                 cmov.slt	r4, r1
 f1 0c                 mov	r1, r4
 f0 3b 10              stsp16	[sp+0x10], r3
 f0 03 80              ldi8	r3, 0x80
 f5 2f                 cmp	r7, r3
 f4 7b                 stsp16	[sp+0xe], r7
 fd 1f                 cmov.slt	r3, r7
 f5 27                 cmp	r5, r3
 f0 37 10              ldsp16	r7, [sp+0x10]
 df ee 02              brsge16	0x2ee <L10>
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 21                 cmp	r4, r1
 df e7 02              brsge16	0x2e7 <L10>
 f0 31 02              ldsp16	r1, [sp+0x2]
 f5 29                 cmp	r6, r1
 fc 0e                 cmov.ult	r1, r6
 f4 89                 lsr16.1	r1
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 21                 cmp	r4, r1
 fc 0c                 cmov.ult	r1, r4
 ce 02                 cmpi.s8	r6, 0x2
 da 77 02              breq16	0x277 <L5>
 f4 a1                 tst8	r1
 da 72 02              breq16	0x272 <L5>
 f1 25                 mov	r5, r1
 f1 75                 zext8	r5
 f4 59                 stsp16	[sp+0x6], r5
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f1 01                 mov	r0, r1
 f4 80                 lsl16.1	r0
 f2 58                 sub	r6, r0
 f1 76                 zext8	r6
 f4 68                 stsp16	[sp+0xa], r4
 07                    mov	r5, r7
 f0 33 02              ldsp16	r3, [sp+0x2]
 f1 2f                 mov	r7, r3
 d7 27                 sys	draw_filled_rect_white
 f4 1b                 ldsp16	r7, [sp+0x6]
 f2 48                 sub	r3, r0
 f0 3b 02              stsp16	[sp+0x2], r3
 f0 33 10              ldsp16	r3, [sp+0x10]
 f1 27                 mov	r5, r3
 17                    add	r5, r7
 f4 3a                 ldsp16	r6, [sp+0xe]
 2b                    sub	r6, r7
 f1 21                 mov	r4, r1
 c8 fd                 addi.s8	r4, -0x3
 f1 74                 zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 f4 7a                 stsp16	[sp+0xe], r6
 dd 9e 04              bruge16	0x49e <L22>
 03                    mov	r4, r7
 f4 0b                 ldsp16	r7, [sp+0x2]
 f1 77                 zext8	r7
 f1 16                 mov	r2, r6
 08                    mov	r6, r4
 f0 30 04              ldsp16	r0, [sp+0x4]
 f1 20                 mov	r4, r0
 d7 27                 sys	draw_filled_rect_white
 f1 22                 mov	r4, r2
 d7 27                 sys	draw_filled_rect_white
 f1 21                 mov	r4, r1
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 5e 79              ldi16	r4, 0x795e
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 c6 80 79              ldi16	r6, 0x7980
 c3 00                 ldi8	r7, 0x0
 f7 6e                 add32	q3, q2
 f1 27                 mov	r5, r3
 f2 67                 mov32	q1, q3
 f1 20                 mov	r4, r0
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 f4 3b                 ldsp16	r7, [sp+0xe]
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 20                 sys	draw_sprite_self_masked
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 18                 ldsp16	r4, [sp+0x6]
 24                    sub	r5, r4
 f1 20                 mov	r4, r0
 c2 02                 ldi8	r6, 0x2
 d7 20                 sys	draw_sprite_self_masked
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 20                 sys	draw_sprite_self_masked
 e0 46 02              jmp16	582 <L10>
<L0>:
 f4 a5                 tst8	r5
 db 41 02              brne16	0x241 <L10>
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 38 02              brsge16	0x238 <L10>
 0c                    mov	r7, r4
 f4 09                 ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 2f 02              brsge16	0x22f <L10>
 f1 0b                 mov	r1, r3
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 04                    mov	r5, r4
 fd 6b                 cmov.sge	r5, r3
 f4 61                 stsp16	[sp+0x8], r5
 f4 13                 ldsp16	r7, [sp+0x4]
 cf 01                 cmpi.s8	r7, 0x1
 04                    mov	r5, r4
 fd 6f                 cmov.sge	r5, r7
 f2 2c                 add	r7, r0
 c0 40                 ldi8	r4, 0x40
 f0 0d 40              cmpi.s8	r1, 0x40
 f0 39 0c              stsp16	[sp+0xc], r1
 fd 21                 cmov.slt	r4, r1
 f1 0c                 mov	r1, r4
 f0 3b 10              stsp16	[sp+0x10], r3
 f0 03 80              ldi8	r3, 0x80
 f5 2f                 cmp	r7, r3
 f4 7b                 stsp16	[sp+0xe], r7
 fd 1f                 cmov.slt	r3, r7
 f5 27                 cmp	r5, r3
 f0 37 10              ldsp16	r7, [sp+0x10]
 df f8 01              brsge16	0x1f8 <L10>
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 21                 cmp	r4, r1
 df f1 01              brsge16	0x1f1 <L10>
 f0 31 02              ldsp16	r1, [sp+0x2]
 f5 29                 cmp	r6, r1
 fc 0e                 cmov.ult	r1, r6
 f4 89                 lsr16.1	r1
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 21                 cmp	r4, r1
 fc 0c                 cmov.ult	r1, r4
 ce 02                 cmpi.s8	r6, 0x2
 da 8c 01              breq16	0x18c <L6>
 f4 a1                 tst8	r1
 da 87 01              breq16	0x187 <L6>
 f1 25                 mov	r5, r1
 f1 75                 zext8	r5
 f4 59                 stsp16	[sp+0x6], r5
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f1 01                 mov	r0, r1
 f4 80                 lsl16.1	r0
 f2 58                 sub	r6, r0
 f1 76                 zext8	r6
 f4 68                 stsp16	[sp+0xa], r4
 07                    mov	r5, r7
 f0 33 02              ldsp16	r3, [sp+0x2]
 f1 2f                 mov	r7, r3
 d7 28                 sys	draw_filled_rect_black
 f4 1b                 ldsp16	r7, [sp+0x6]
 f2 48                 sub	r3, r0
 f0 3b 02              stsp16	[sp+0x2], r3
 f0 33 10              ldsp16	r3, [sp+0x10]
 f1 27                 mov	r5, r3
 17                    add	r5, r7
 f4 3a                 ldsp16	r6, [sp+0xe]
 2b                    sub	r6, r7
 f1 21                 mov	r4, r1
 c8 fd                 addi.s8	r4, -0x3
 f1 74                 zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 f4 7a                 stsp16	[sp+0xe], r6
 dd 25 04              bruge16	0x425 <L26>
 03                    mov	r4, r7
 f4 0b                 ldsp16	r7, [sp+0x2]
 f1 77                 zext8	r7
 f1 16                 mov	r2, r6
 08                    mov	r6, r4
 f0 30 04              ldsp16	r0, [sp+0x4]
 f1 20                 mov	r4, r0
 d7 28                 sys	draw_filled_rect_black
 f1 22                 mov	r4, r2
 d7 28                 sys	draw_filled_rect_black
 f1 21                 mov	r4, r1
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 5e 79              ldi16	r4, 0x795e
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 c6 80 79              ldi16	r6, 0x7980
 c3 00                 ldi8	r7, 0x0
 f7 6e                 add32	q3, q2
 f1 27                 mov	r5, r3
 f2 67                 mov32	q1, q3
 f1 20                 mov	r4, r0
 aa                    xor	r6, r6
 d7 21                 sys	draw_sprite_erase
 f4 3b                 ldsp16	r7, [sp+0xe]
 03                    mov	r4, r7
 c2 01                 ldi8	r6, 0x1
 d7 21                 sys	draw_sprite_erase
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 19                 ldsp16	r5, [sp+0x6]
 21                    sub	r4, r5
 04                    mov	r5, r4
 f1 20                 mov	r4, r0
 c2 02                 ldi8	r6, 0x2
 d7 21                 sys	draw_sprite_erase
 03                    mov	r4, r7
 c2 03                 ldi8	r6, 0x3
 d7 21                 sys	draw_sprite_erase
 e0 4f 01              jmp16	335 <L10>
<L1>:
 f4 a5                 tst8	r5
 db 4a 01              brne16	0x14a <L10>
 af                    xor	r7, r7
 f4 63                 stsp16	[sp+0x8], r7
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 40 01              brsge16	0x140 <L10>
 af                    xor	r7, r7
 f4 09                 ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 37 01              brsge16	0x137 <L10>
 f1 2f                 mov	r7, r3
 f4 09                 ldsp16	r5, [sp+0x2]
 1d                    add	r7, r5
 f0 01 40              ldi8	r1, 0x40
 cf 40                 cmpi.s8	r7, 0x40
 fd 0f                 cmov.slt	r1, r7
 f0 0f 01              cmpi.s8	r3, 0x1
 af                    xor	r7, r7
 07                    mov	r5, r7
 fd 6b                 cmov.sge	r5, r3
 f4 59                 stsp16	[sp+0x6], r5
 f4 11                 ldsp16	r5, [sp+0x4]
 cd 01                 cmpi.s8	r5, 0x1
 fd 7d                 cmov.sge	r7, r5
 f2 05                 add	r0, r5
 c1 80                 ldi8	r5, 0x80
 f5 05                 cmp	r0, r5
 f0 38 0e              stsp16	[sp+0xe], r0
 fd 28                 cmov.slt	r5, r0
 f4 69                 stsp16	[sp+0xa], r5
 3d                    cmp	r7, r5
 df 0b 01              brsge16	0x10b <L10>
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 21                 cmp	r4, r1
 df 04 01              brsge16	0x104 <L10>
 f4 09                 ldsp16	r5, [sp+0x2]
 39                    cmp	r6, r5
 01                    mov	r4, r5
 fc 26                 cmov.ult	r4, r6
 f4 8c                 lsr16.1	r4
 f4 01                 ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 fc 25                 cmov.ult	r4, r5
 ce 02                 cmpi.s8	r6, 0x2
 da ac 00              breq16	0xac <L7>
 f4 a4                 tst8	r4
 da a7 00              breq16	0xa7 <L7>
 04                    mov	r5, r4
 f1 75                 zext8	r5
 0d                    mov	r7, r5
 f1 04                 mov	r0, r4
 f4 9f                 not16	r7
 f0 3f 16              stsp16	[sp+0x16], r7
 f4 80                 lsl16.1	r0
 f0 38 18              stsp16	[sp+0x18], r0
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 41                 stsp16	[sp+0x0], r5
 11                    add	r4, r5
 f4 50                 stsp16	[sp+0x4], r4
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 de d7 00              brslt16	0xd7 <L11>
 f0 34 18              ldsp16	r4, [sp+0x18]
 28                    sub	r6, r4
 f1 76                 zext8	r6
 a5                    xor	r5, r5
 26                    sub	r5, r6
 f4 10                 ldsp16	r4, [sp+0x4]
 34                    cmp	r5, r4
 df c9 00              brsge16	0xc9 <L11>
 f4 10                 ldsp16	r4, [sp+0x4]
 18                    add	r6, r4
 c3 80                 ldi8	r7, 0x80
 3b                    cmp	r6, r7
 fd 3e                 cmov.slt	r7, r6
 cc 01                 cmpi.s8	r4, 0x1
 a5                    xor	r5, r5
 fd 6c                 cmov.sge	r5, r4
 c4 00 05              ldi16	r4, 0x500
 11                    add	r4, r5
 f0 3c 14              stsp16	[sp+0x14], r4
 f4 71                 stsp16	[sp+0xc], r5
 f1 07                 mov	r0, r7
 27                    sub	r5, r7
 f0 3d 12              stsp16	[sp+0x12], r5
 d4 07                 jmp8	0x7 <L3>
<L2>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f5 21                 cmp	r4, r1
 df a4 00              brsge16	0xa4 <L11>
<L3>:
 f4 1b                 ldsp16	r7, [sp+0x6]
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 25                 cmp	r5, r1
 f1 21                 mov	r4, r1
 f4 69                 stsp16	[sp+0xa], r5
 fd 25                 cmov.slt	r4, r5
 f4 58                 stsp16	[sp+0x6], r4
 f4 30                 ldsp16	r4, [sp+0xc]
 f5 20                 cmp	r4, r0
 d9 e1                 brsge8	-0x1f <L2>
 f4 19                 ldsp16	r5, [sp+0x6]
 27                    sub	r5, r7
 c6 ff ff              ldi16	r6, 0xffff
 02                    mov	r4, r6
 fa 01                 shl16v	r4, r5
 a2                    xor	r4, r6
 07                    mov	r5, r7
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f0 35 14              ldsp16	r5, [sp+0x14]
 1d                    add	r7, r5
 f0 35 12              ldsp16	r5, [sp+0x12]
<L4>:
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 f6 1e                 st8	[r7+], r6
 f4 ad                 inc16	r5
 f6 2d                 tst16	r5
 d1 f6                 brne8	-0xa <L4>
 d4 b8                 jmp8	-0x48 <L2>
<L5>:
 f4 10                 ldsp16	r4, [sp+0x4]
 07                    mov	r5, r7
 f1 28                 mov	r6, r0
 f4 0b                 ldsp16	r7, [sp+0x2]
 d7 27                 sys	draw_filled_rect_white
 d4 51                 jmp8	0x51 <L10>
<L6>:
 f4 10                 ldsp16	r4, [sp+0x4]
 07                    mov	r5, r7
 f1 28                 mov	r6, r0
 f4 0b                 ldsp16	r7, [sp+0x2]
 d7 28                 sys	draw_filled_rect_black
 d4 46                 jmp8	0x46 <L10>
<L7>:
 f0 04 00 05           ldi16	r0, 0x500
 f2 07                 add	r0, r7
 f4 28                 ldsp16	r4, [sp+0xa]
 23                    sub	r4, r7
 f4 68                 stsp16	[sp+0xa], r4
<L8>:
 f4 1b                 ldsp16	r7, [sp+0x6]
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 29                 cmp	r6, r1
 f1 25                 mov	r5, r1
 f4 4a                 stsp16	[sp+0x2], r6
 fd 2e                 cmov.slt	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 27                    sub	r5, r7
 c6 ff ff              ldi16	r6, 0xffff
 02                    mov	r4, r6
 fa 01                 shl16v	r4, r5
 a2                    xor	r4, r6
 07                    mov	r5, r7
 f9 a8                 and	r5, r2
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f2 2c                 add	r7, r0
 f4 29                 ldsp16	r5, [sp+0xa]
<L9>:
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 f6 1e                 st8	[r7+], r6
 f4 b5                 dec16	r5
 f6 2d                 tst16	r5
 d1 f6                 brne8	-0xa <L9>
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 21                 cmp	r4, r1
 d3 c5                 brslt8	-0x3b <L8>
<L10>:
 d6 1a                 adjsp	0x1a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L11>:
 f4 38                 ldsp16	r4, [sp+0xe]
 f0 35 16              ldsp16	r5, [sp+0x16]
 11                    add	r4, r5
 f4 78                 stsp16	[sp+0xe], r4
 f4 08                 ldsp16	r4, [sp+0x2]
 f0 35 18              ldsp16	r5, [sp+0x18]
 21                    sub	r4, r5
 f4 48                 stsp16	[sp+0x2], r4
 f4 02                 ldsp16	r6, [sp+0x0]
 f2 1e                 add	r3, r6
 f2 46                 sub	r2, r6
 f0 3b 10              stsp16	[sp+0x10], r3
 d4 13                 jmp8	0x13 <L13>
<L12>:
 f4 21                 ldsp16	r5, [sp+0x8]
 01                    mov	r4, r5
 10                    add	r4, r4
 f0 32 06              ldsp16	r2, [sp+0x6]
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 f4 02                 ldsp16	r6, [sp+0x0]
 36                    cmp	r5, r6
 f0 33 10              ldsp16	r3, [sp+0x10]
 d9 cb                 brsge8	-0x35 <L10>
<L13>:
 f6 2a                 tst16	r2
 f0 3a 06              stsp16	[sp+0x6], r2
 de e1 00              brslt16	0xe1 <L18>
 f0 30 04              ldsp16	r0, [sp+0x4]
 f4 42                 stsp16	[sp+0x0], r6
 f2 36                 sub	r0, r6
 f4 20                 ldsp16	r4, [sp+0x8]
 f2 4c                 sub	r3, r4
 f0 3b 0a              stsp16	[sp+0xa], r3
 10                    add	r4, r4
 f4 70                 stsp16	[sp+0xc], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 58                 brult8	0x58 <L15>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 40                 cmpi.s8	r4, 0x40
 d9 52                 brsge8	0x52 <L15>
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 0a                 ldsp16	r6, [sp+0x2]
 16                    add	r5, r6
 f1 75                 zext8	r5
 af                    xor	r7, r7
 0b                    mov	r6, r7
 29                    sub	r6, r5
 f4 28                 ldsp16	r4, [sp+0xa]
 38                    cmp	r6, r4
 d9 43                 brsge8	0x43 <L15>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 01                 cmpi.s8	r4, 0x1
 fd 7c                 cmov.sge	r7, r4
 14                    add	r5, r4
 cd 40                 cmpi.s8	r5, 0x40
 f0 03 40              ldi8	r3, 0x40
 fd 1d                 cmov.slt	r3, r5
 f5 2f                 cmp	r7, r3
 d9 31                 brsge8	0x31 <L15>
 c4 00 05              ldi16	r4, 0x500
 f2 04                 add	r0, r4
<L14>:
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 27                 cmp	r5, r3
 f1 0b                 mov	r1, r3
 fd 0d                 cmov.slt	r1, r5
 f1 21                 mov	r4, r1
 23                    sub	r4, r7
 c6 ff ff              ldi16	r6, 0xffff
 fa 08                 shl16v	r6, r4
 f4 9e                 not16	r6
 03                    mov	r4, r7
 f9 88                 and	r4, r2
 fa 08                 shl16v	r6, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 8c                    and	r7, r4
 f2 2c                 add	r7, r0
 43                    ld8u	r4, [r7]
 a2                    xor	r4, r6
 5c                    st8	[r7], r4
 f1 2d                 mov	r7, r1
 d3 d4                 brslt8	-0x2c <L14>
<L15>:
 f0 31 00              ldsp16	r1, [sp+0x0]
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 0c                 add	r1, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 f0 30 0a              ldsp16	r0, [sp+0xa]
 d2 57                 brult8	0x57 <L17>
 f0 0c 40              cmpi.s8	r0, 0x40
 d9 52                 brsge8	0x52 <L17>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 32                 ldsp16	r6, [sp+0xc]
 18                    add	r6, r4
 f1 76                 zext8	r6
 af                    xor	r7, r7
 03                    mov	r4, r7
 06                    mov	r5, r6
 22                    sub	r4, r6
 f5 20                 cmp	r4, r0
 d9 43                 brsge8	0x43 <L17>
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 78                 cmov.sge	r7, r0
 f2 24                 add	r5, r0
 cd 40                 cmpi.s8	r5, 0x40
 f0 00 40              ldi8	r0, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 d9 31                 brsge8	0x31 <L17>
 c4 00 05              ldi16	r4, 0x500
 f2 0c                 add	r1, r4
<L16>:
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 24                 cmp	r5, r0
 f1 18                 mov	r3, r0
 fd 1d                 cmov.slt	r3, r5
 f1 2b                 mov	r6, r3
 2b                    sub	r6, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 02                 shl16v	r4, r6
 f4 9c                 not16	r4
 0b                    mov	r6, r7
 f9 c8                 and	r6, r2
 fa 02                 shl16v	r4, r6
 fa 64                 lsl16i	r7, 0x4
 c6 80 0f              ldi16	r6, 0xf80
 8e                    and	r7, r6
 f2 2d                 add	r7, r1
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 5e                    st8	[r7], r6
 f1 2f                 mov	r7, r3
 d3 d4                 brslt8	-0x2c <L16>
<L17>:
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 b6                 dec16	r6
 02                    mov	r4, r6
 10                    add	r4, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 24                    sub	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
<L18>:
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 42                 stsp16	[sp+0x0], r6
 32                    cmp	r4, r6
 f4 ac                 inc16	r4
 f4 60                 stsp16	[sp+0x8], r4
 df f8 fe              brsge16	-0x108 <L12>
 f0 33 04              ldsp16	r3, [sp+0x4]
 f4 20                 ldsp16	r4, [sp+0x8]
 f2 4c                 sub	r3, r4
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 00                 ldsp16	r4, [sp+0x0]
 24                    sub	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 10                    add	r4, r4
 f4 70                 stsp16	[sp+0xc], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d2 58                 brult8	0x58 <L20>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 40                 cmpi.s8	r4, 0x40
 d9 52                 brsge8	0x52 <L20>
 f4 31                 ldsp16	r5, [sp+0xc]
 f4 08                 ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 f1 75                 zext8	r5
 af                    xor	r7, r7
 03                    mov	r4, r7
 21                    sub	r4, r5
 f4 2a                 ldsp16	r6, [sp+0xa]
 32                    cmp	r4, r6
 d9 43                 brsge8	0x43 <L20>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc 01                 cmpi.s8	r4, 0x1
 fd 7c                 cmov.sge	r7, r4
 14                    add	r5, r4
 cd 40                 cmpi.s8	r5, 0x40
 f0 00 40              ldi8	r0, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 d9 31                 brsge8	0x31 <L20>
 c4 00 05              ldi16	r4, 0x500
 f2 1c                 add	r3, r4
<L19>:
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 28                 cmp	r6, r0
 f1 08                 mov	r1, r0
 fd 0e                 cmov.slt	r1, r6
 f1 25                 mov	r5, r1
 27                    sub	r5, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 01                 shl16v	r4, r5
 f4 9c                 not16	r4
 07                    mov	r5, r7
 f9 a8                 and	r5, r2
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f2 2f                 add	r7, r3
 47                    ld8u	r5, [r7]
 a4                    xor	r5, r4
 5d                    st8	[r7], r5
 f1 2d                 mov	r7, r1
 d3 d4                 brslt8	-0x2c <L19>
<L20>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 1c                 add	r3, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 f0 30 0a              ldsp16	r0, [sp+0xa]
 dc 77 fe              brult16	-0x189 <L12>
 f0 0c 40              cmpi.s8	r0, 0x40
 df 71 fe              brsge16	-0x18f <L12>
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 32                 ldsp16	r6, [sp+0xc]
 18                    add	r6, r4
 f1 76                 zext8	r6
 af                    xor	r7, r7
 03                    mov	r4, r7
 06                    mov	r5, r6
 22                    sub	r4, r6
 f5 20                 cmp	r4, r0
 df 61 fe              brsge16	-0x19f <L12>
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 78                 cmov.sge	r7, r0
 f2 24                 add	r5, r0
 cd 40                 cmpi.s8	r5, 0x40
 f0 00 40              ldi8	r0, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 df 4e fe              brsge16	-0x1b2 <L12>
 c4 00 05              ldi16	r4, 0x500
 f2 1c                 add	r3, r4
<L21>:
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 28                 cmp	r6, r0
 f1 08                 mov	r1, r0
 fd 0e                 cmov.slt	r1, r6
 f1 25                 mov	r5, r1
 27                    sub	r5, r7
 c4 ff ff              ldi16	r4, 0xffff
 fa 01                 shl16v	r4, r5
 f4 9c                 not16	r4
 07                    mov	r5, r7
 f9 a8                 and	r5, r2
 fa 01                 shl16v	r4, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 8d                    and	r7, r5
 f2 2f                 add	r7, r3
 47                    ld8u	r5, [r7]
 a4                    xor	r5, r4
 5d                    st8	[r7], r5
 f1 2d                 mov	r7, r1
 d3 d4                 brslt8	-0x2c <L21>
 e0 1a fe              jmp16	-486 <L12>
<L22>:
 f2 47                 sub	r2, r7
 f4 b6                 dec16	r6
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 50                 stsp16	[sp+0x4], r4
 f4 71                 stsp16	[sp+0xc], r5
 09                    mov	r6, r5
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 39                 sub	r1, r1
 d4 15                 jmp8	0x15 <L24>
<L23>:
 f1 21                 mov	r4, r1
 10                    add	r4, r4
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 b6                 dec16	r6
 f0 08 02              addi.s8	r0, 0x2
 f5 0f                 cmp	r1, r7
 f4 28                 ldsp16	r4, [sp+0xa]
 df ce fd              brsge16	-0x232 <L10>
<L24>:
 f0 39 08              stsp16	[sp+0x8], r1
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 b5                 dec16	r5
 f4 51                 stsp16	[sp+0x4], r5
 f6 2a                 tst16	r2
 f4 42                 stsp16	[sp+0x0], r6
 d3 1b                 brslt8	0x1b <L25>
 23                    sub	r4, r7
 f1 0f                 mov	r1, r7
 f1 2c                 mov	r7, r0
 f1 77                 zext8	r7
 06                    mov	r5, r6
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 21                 add	r4, r1
 d7 27                 sys	draw_filled_rect_white
 f1 2d                 mov	r7, r1
 f4 b7                 dec16	r7
 03                    mov	r4, r7
 10                    add	r4, r4
 f2 44                 sub	r2, r4
<L25>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 f1 0b                 mov	r1, r3
 f4 a9                 inc16	r1
 f5 1f                 cmp	r3, r7
 d9 b6                 brsge8	-0x4a <L23>
 f4 31                 ldsp16	r5, [sp+0xc]
 27                    sub	r5, r7
 f4 5b                 stsp16	[sp+0x6], r7
 1f                    add	r7, r7
 f4 08                 ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 f1 77                 zext8	r7
 f4 10                 ldsp16	r4, [sp+0x4]
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f1 23                 mov	r4, r3
 f4 3a                 ldsp16	r6, [sp+0xe]
 12                    add	r4, r6
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f4 1b                 ldsp16	r7, [sp+0x6]
 d4 98                 jmp8	-0x68 <L23>
<L26>:
 f2 47                 sub	r2, r7
 f4 b6                 dec16	r6
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 50                 stsp16	[sp+0x4], r4
 f4 71                 stsp16	[sp+0xc], r5
 f1 05                 mov	r0, r5
 f0 33 02              ldsp16	r3, [sp+0x2]
 f2 39                 sub	r1, r1
 d4 16                 jmp8	0x16 <L28>
<L27>:
 f1 21                 mov	r4, r1
 10                    add	r4, r4
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 f0 30 00              ldsp16	r0, [sp+0x0]
 f4 b0                 dec16	r0
 f0 0b 02              addi.s8	r3, 0x2
 f5 0f                 cmp	r1, r7
 f4 28                 ldsp16	r4, [sp+0xa]
 df 4f fd              brsge16	-0x2b1 <L10>
<L28>:
 f0 39 08              stsp16	[sp+0x8], r1
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 b5                 dec16	r5
 f4 51                 stsp16	[sp+0x4], r5
 f6 2a                 tst16	r2
 f0 38 00              stsp16	[sp+0x0], r0
 d3 1c                 brslt8	0x1c <L29>
 23                    sub	r4, r7
 f1 0f                 mov	r1, r7
 f1 2f                 mov	r7, r3
 f1 77                 zext8	r7
 f1 24                 mov	r5, r0
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 21                 add	r4, r1
 d7 28                 sys	draw_filled_rect_black
 f1 2d                 mov	r7, r1
 f4 b7                 dec16	r7
 03                    mov	r4, r7
 10                    add	r4, r4
 f2 44                 sub	r2, r4
<L29>:
 f0 30 08              ldsp16	r0, [sp+0x8]
 f1 08                 mov	r1, r0
 f4 a9                 inc16	r1
 f5 07                 cmp	r0, r7
 d9 b3                 brsge8	-0x4d <L27>
 f4 31                 ldsp16	r5, [sp+0xc]
 27                    sub	r5, r7
 f4 5b                 stsp16	[sp+0x6], r7
 1f                    add	r7, r7
 f4 08                 ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 f1 77                 zext8	r7
 f4 10                 ldsp16	r4, [sp+0x4]
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f1 20                 mov	r4, r0
 f4 3a                 ldsp16	r6, [sp+0xe]
 12                    add	r4, r6
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 1b                 ldsp16	r7, [sp+0x6]
 d4 95                 jmp8	-0x6b <L27>

<Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 a2                 adjsp	-0x5e
 f0 33 6b              ldsp16	r3, [sp+0x6b]
 f0 30 69              ldsp16	r0, [sp+0x69]
 f0 19 6d              ldsp8u	r1, [sp+0x6d]
 f4 a1                 tst8	r1
 d0 30                 breq8	0x30 <L2>
 f0 0d 01              cmpi.s8	r1, 0x1
 d1 57                 brne8	0x57 <L5>
 3d                    cmp	r7, r5
 df 89 00              brsge16	0x89 <L8>
 f4 7a                 stsp16	[sp+0xe], r6
 f1 0d                 mov	r1, r5
 f0 3c 26              stsp16	[sp+0x26], r4
 f5 19                 cmp	r3, r1
 de 8a 00              brslt16	0x8a <L9>
<L0>:
 f1 11                 mov	r2, r1
 f0 35 26              ldsp16	r5, [sp+0x26]
 f1 0b                 mov	r1, r3
 f0 38 26              stsp16	[sp+0x26], r0
 f5 17                 cmp	r2, r7
 de 84 00              brslt16	0x84 <L10>
<L1>:
 f0 33 0e              ldsp16	r3, [sp+0xe]
 f0 3a 2e              stsp16	[sp+0x2e], r2
 f4 79                 stsp16	[sp+0xe], r5
 f1 17                 mov	r2, r7
 d4 7d                 jmp8	0x7d <L11>
<L2>:
 3d                    cmp	r7, r5
 df c6 00              brsge16	0xc6 <L12>
 f4 7a                 stsp16	[sp+0xe], r6
 f1 0d                 mov	r1, r5
 f0 3c 26              stsp16	[sp+0x26], r4
 f5 19                 cmp	r3, r1
 de c7 00              brslt16	0xc7 <L13>
<L3>:
 f1 11                 mov	r2, r1
 f0 35 26              ldsp16	r5, [sp+0x26]
 f1 0b                 mov	r1, r3
 f0 38 26              stsp16	[sp+0x26], r0
 f5 17                 cmp	r2, r7
 de c1 00              brslt16	0xc1 <L14>
<L4>:
 f0 33 0e              ldsp16	r3, [sp+0xe]
 f0 3a 2e              stsp16	[sp+0x2e], r2
 f4 79                 stsp16	[sp+0xe], r5
 f1 17                 mov	r2, r7
 e0 b9 00              jmp16	185 <L15>
<L5>:
 3d                    cmp	r7, r5
 df 02 01              brsge16	0x102 <L16>
 f4 6a                 stsp16	[sp+0xa], r6
 f1 15                 mov	r2, r5
 f4 48                 stsp16	[sp+0x2], r4
 f5 1a                 cmp	r3, r2
 de 03 01              brslt16	0x103 <L17>
<L6>:
 f1 0a                 mov	r1, r2
 f1 24                 mov	r5, r0
 f0 30 02              ldsp16	r0, [sp+0x2]
 f1 13                 mov	r2, r3
 f1 1d                 mov	r3, r5
 f4 49                 stsp16	[sp+0x2], r5
 f5 0f                 cmp	r1, r7
 de fa 00              brslt16	0xfa <L18>
<L7>:
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 3d 18              stsp16	[sp+0x18], r5
 f0 39 00              stsp16	[sp+0x0], r1
 f0 38 0a              stsp16	[sp+0xa], r0
 f1 0f                 mov	r1, r7
 f6 2a                 tst16	r2
 de 51 07              brslt16	0x751 <L44>
 e0 ef 00              jmp16	239 <L19>
<L8>:
 f4 78                 stsp16	[sp+0xe], r4
 f1 0f                 mov	r1, r7
 f0 3e 26              stsp16	[sp+0x26], r6
 0d                    mov	r7, r5
 f5 19                 cmp	r3, r1
 df 76 ff              brsge16	-0x8a <L0>
<L9>:
 f1 13                 mov	r2, r3
 f1 24                 mov	r5, r0
 f5 17                 cmp	r2, r7
 df 7c ff              brsge16	-0x84 <L1>
<L10>:
 f1 1d                 mov	r3, r5
 f0 3f 2e              stsp16	[sp+0x2e], r7
<L11>:
 f0 39 28              stsp16	[sp+0x28], r1
 f6 29                 tst16	r1
 de 2b 07              brslt16	0x72b <L44>
 f0 0e 40              cmpi.s8	r2, 0x40
 df 25 07              brsge16	0x725 <L44>
 f0 37 28              ldsp16	r7, [sp+0x28]
 f5 2e                 cmp	r7, r2
 db 61 01              brne16	0x161 <L23>
 32                    cmp	r4, r6
 06                    mov	r5, r6
 fd 2c                 cmov.slt	r5, r4
 38                    cmp	r6, r4
 fd 34                 cmov.slt	r6, r4
 f5 06                 cmp	r0, r6
 f1 2c                 mov	r7, r0
 fd 3e                 cmov.slt	r7, r6
 f5 24                 cmp	r5, r0
 fd 05                 cmov.slt	r0, r5
 c2 7f                 ldi8	r6, 0x7f
 f5 28                 cmp	r6, r0
 de 05 07              brslt16	0x705 <L44>
 f6 2f                 tst16	r7
 de 00 07              brslt16	0x700 <L44>
 a5                    xor	r5, r5
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 68                 cmov.sge	r5, r0
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 37                 cmov.ult	r6, r7
 29                    sub	r6, r5
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f0 35 28              ldsp16	r5, [sp+0x28]
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 e6 06              jmp16	1766 <L44>
<L12>:
 f4 78                 stsp16	[sp+0xe], r4
 f1 0f                 mov	r1, r7
 f0 3e 26              stsp16	[sp+0x26], r6
 0d                    mov	r7, r5
 f5 19                 cmp	r3, r1
 df 39 ff              brsge16	-0xc7 <L3>
<L13>:
 f1 13                 mov	r2, r3
 f1 24                 mov	r5, r0
 f5 17                 cmp	r2, r7
 df 3f ff              brsge16	-0xc1 <L4>
<L14>:
 f1 1d                 mov	r3, r5
 f0 3f 2e              stsp16	[sp+0x2e], r7
<L15>:
 f0 39 28              stsp16	[sp+0x28], r1
 f6 29                 tst16	r1
 de c3 06              brslt16	0x6c3 <L44>
 f0 0e 40              cmpi.s8	r2, 0x40
 df bd 06              brsge16	0x6bd <L44>
 f0 37 28              ldsp16	r7, [sp+0x28]
 f5 2e                 cmp	r7, r2
 db 55 03              brne16	0x355 <L31>
 32                    cmp	r4, r6
 06                    mov	r5, r6
 fd 2c                 cmov.slt	r5, r4
 38                    cmp	r6, r4
 fd 34                 cmov.slt	r6, r4
 f5 06                 cmp	r0, r6
 f1 2c                 mov	r7, r0
 fd 3e                 cmov.slt	r7, r6
 f5 24                 cmp	r5, r0
 fd 05                 cmov.slt	r0, r5
 c2 7f                 ldi8	r6, 0x7f
 f5 28                 cmp	r6, r0
 de 9d 06              brslt16	0x69d <L44>
 f6 2f                 tst16	r7
 de 98 06              brslt16	0x698 <L44>
 a5                    xor	r5, r5
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 68                 cmov.sge	r5, r0
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 37                 cmov.ult	r6, r7
 29                    sub	r6, r5
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 01                    mov	r4, r5
 f0 35 28              ldsp16	r5, [sp+0x28]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 7e 06              jmp16	1662 <L44>
<L16>:
 f4 68                 stsp16	[sp+0xa], r4
 f1 17                 mov	r2, r7
 f4 4a                 stsp16	[sp+0x2], r6
 0d                    mov	r7, r5
 f5 1a                 cmp	r3, r2
 df fd fe              brsge16	-0x103 <L6>
<L17>:
 f1 0b                 mov	r1, r3
 f1 18                 mov	r3, r0
 f5 0f                 cmp	r1, r7
 df 06 ff              brsge16	-0xfa <L7>
<L18>:
 f0 38 18              stsp16	[sp+0x18], r0
 f4 43                 stsp16	[sp+0x0], r7
 f6 2a                 tst16	r2
 de 5f 06              brslt16	0x65f <L44>
<L19>:
 f0 0d 40              cmpi.s8	r1, 0x40
 df 59 06              brsge16	0x659 <L44>
 f5 11                 cmp	r2, r1
 db 50 05              brne16	0x550 <L39>
 32                    cmp	r4, r6
 06                    mov	r5, r6
 fd 2c                 cmov.slt	r5, r4
 38                    cmp	r6, r4
 fd 34                 cmov.slt	r6, r4
 f5 1e                 cmp	r3, r6
 f1 2f                 mov	r7, r3
 fd 3e                 cmov.slt	r7, r6
 f5 27                 cmp	r5, r3
 fd 1d                 cmov.slt	r3, r5
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 de 3c 06              brslt16	0x63c <L44>
 f6 2f                 tst16	r7
 de 37 06              brslt16	0x637 <L44>
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 2f                 cmov.ult	r5, r7
 aa                    xor	r6, r6
 f0 0f 01              cmpi.s8	r3, 0x1
 f1 0e                 mov	r1, r6
 fd 4b                 cmov.sge	r1, r3
 f2 55                 sub	r5, r1
 f4 ad                 inc16	r5
 f1 75                 zext8	r5
 29                    sub	r6, r5
 f5 29                 cmp	r6, r1
 df 1f 06              brsge16	0x61f <L44>
 f2 25                 add	r5, r1
 c0 80                 ldi8	r4, 0x80
 34                    cmp	r5, r4
 fc 25                 cmov.ult	r4, r5
 c5 00 05              ldi16	r5, 0x500
 f2 25                 add	r5, r1
 f0 3d 18              stsp16	[sp+0x18], r5
 f1 25                 mov	r5, r1
 f4 68                 stsp16	[sp+0xa], r4
 24                    sub	r5, r4
 f4 41                 stsp16	[sp+0x0], r5
 f1 2a                 mov	r6, r2
 d4 07                 jmp8	0x7 <L21>
<L20>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 22                 cmp	r4, r2
 df fe 05              brsge16	0x5fe <L44>
<L21>:
 0e                    mov	r7, r6
 c0 07                 ldi8	r4, 0x7
 07                    mov	r5, r7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 2a                 mov	r6, r2
 f4 49                 stsp16	[sp+0x2], r5
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 f4 29                 ldsp16	r5, [sp+0xa]
 f5 0d                 cmp	r1, r5
 d8 e4                 bruge8	-0x1c <L20>
 02                    mov	r4, r6
 23                    sub	r4, r7
 c5 ff ff              ldi16	r5, 0xffff
 fa 04                 shl16v	r5, r4
 f4 9d                 not16	r5
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 f0 04 80 0f           ldi16	r0, 0xf80
 f9 1c                 and	r0, r7
 f0 37 18              ldsp16	r7, [sp+0x18]
 f2 07                 add	r0, r7
 f4 03                 ldsp16	r7, [sp+0x0]
<L22>:
 ed 60 20              ld8u	r3, [r0+0]
 f9 76                 xor	r3, r5
 f0 6d 61              st8	[r0+], r3
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f2                 brne8	-0xe <L22>
 d4 b7                 jmp8	-0x49 <L20>
<L23>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f0 31 26              ldsp16	r1, [sp+0x26]
 f5 0b                 cmp	r1, r3
 f0 3c 12              stsp16	[sp+0x12], r4
 fd 25                 cmov.slt	r4, r5
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f1 27                 mov	r5, r3
 f2 55                 sub	r5, r1
 f1 21                 mov	r4, r1
 f2 53                 sub	r4, r3
 f5 19                 cmp	r3, r1
 fd 2c                 cmov.slt	r5, r4
 c0 3f                 ldi8	r4, 0x3f
 cf 3f                 cmpi.s8	r7, 0x3f
 fc 27                 cmov.ult	r4, r7
 f0 3c 10              stsp16	[sp+0x10], r4
 a0                    xor	r4, r4
 f0 0e 01              cmpi.s8	r2, 0x1
 fd 62                 cmov.sge	r4, r2
 f0 3c 30              stsp16	[sp+0x30], r4
 f1 03                 mov	r0, r3
 f1 1f                 mov	r3, r7
 f2 4a                 sub	r3, r2
 01                    mov	r4, r5
 ec 23                 udiv16	r4, r3
 f4 40                 stsp16	[sp+0x0], r4
 fe 23                 mul16	r4, r3
 09                    mov	r6, r5
 28                    sub	r6, r4
 a0                    xor	r4, r4
 f6 2a                 tst16	r2
 f1 2d                 mov	r7, r1
 f1 0c                 mov	r1, r4
 f0 38 02              stsp16	[sp+0x2], r0
 f4 5a                 stsp16	[sp+0x6], r6
 d9 2c                 brsge8	0x2c <L24>
 f0 34 30              ldsp16	r4, [sp+0x30]
 f2 52                 sub	r4, r2
 e1 35 34              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 58              leasp	r6, 0x58
 f4 42                 stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 e1 b2 34              call16	__avm_udivmodsi4
 f0 37 28              ldsp16	r7, [sp+0x28]
 d6 02                 adjsp	0x2
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 f4 09                 ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 04                 cmov.slt	r0, r4
 a0                    xor	r4, r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 f2 05                 add	r0, r5
 f0 31 56              ldsp16	r1, [sp+0x56]
<L24>:
 f2 4e                 sub	r3, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 22                    sub	r4, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 f4 42                 stsp16	[sp+0x0], r6
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 f0 34 28              ldsp16	r4, [sp+0x28]
 33                    cmp	r4, r7
 f0 3b 08              stsp16	[sp+0x8], r3
 d0 07                 breq8	0x7 <L25>
 f0 34 30              ldsp16	r4, [sp+0x30]
 33                    cmp	r4, r7
 df 8f 00              brsge16	0x8f <L27>
<L25>:
 f4 3a                 ldsp16	r6, [sp+0xe]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f5 2b                 cmp	r6, r3
 c1 01                 ldi8	r5, 0x1
 c4 ff ff              ldi16	r4, 0xffff
 fd 2c                 cmov.slt	r5, r4
 f0 3d 22              stsp16	[sp+0x22], r5
 f1 27                 mov	r5, r3
 26                    sub	r5, r6
 02                    mov	r4, r6
 f2 53                 sub	r4, r3
 f5 1e                 cmp	r3, r6
 fd 2c                 cmov.slt	r5, r4
 f0 34 28              ldsp16	r4, [sp+0x28]
 33                    cmp	r4, r7
 f8 0c                 cset.ne	r4
 0b                    mov	r6, r7
 28                    sub	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 f0 3e 1e              stsp16	[sp+0x1e], r6
 a0                    xor	r4, r4
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f0 3d 14              stsp16	[sp+0x14], r5
 0d                    mov	r7, r5
 04                    mov	r5, r4
 f0 3e 1c              stsp16	[sp+0x1c], r6
 ec 3e                 udiv16	r7, r6
 f6 2a                 tst16	r2
 09                    mov	r6, r5
 f0 3b 2a              stsp16	[sp+0x2a], r3
 d9 34                 brsge8	0x34 <L26>
 f0 34 30              ldsp16	r4, [sp+0x30]
 f2 52                 sub	r4, r2
 f1 13                 mov	r2, r3
 f0 35 14              ldsp16	r5, [sp+0x14]
 f1 1f                 mov	r3, r7
 e1 a1 33              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 50              leasp	r6, 0x50
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 1e              ldsp16	r6, [sp+0x1e]
 af                    xor	r7, r7
 e1 1d 34              call16	__avm_udivmodsi4
 f1 2f                 mov	r7, r3
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 3a                 ldsp16	r6, [sp+0xe]
 f5 2a                 cmp	r6, r2
 fd 25                 cmov.slt	r4, r5
 a5                    xor	r5, r5
 f1 1a                 mov	r3, r2
 f2 23                 add	r4, r3
 f0 3c 2a              stsp16	[sp+0x2a], r4
 f0 36 4e              ldsp16	r6, [sp+0x4e]
<L26>:
 27                    sub	r5, r7
 f1 17                 mov	r2, r7
 f4 3b                 ldsp16	r7, [sp+0xe]
 f5 2f                 cmp	r7, r3
 0d                    mov	r7, r5
 f1 26                 mov	r5, r2
 fd 2f                 cmov.slt	r5, r7
 f0 3d 20              stsp16	[sp+0x20], r5
 f0 35 30              ldsp16	r5, [sp+0x30]
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 31                    cmp	r4, r5
 df 9c 04              brsge16	0x49c <L45>
<L27>:
 f0 35 2e              ldsp16	r5, [sp+0x2e]
 f0 36 30              ldsp16	r6, [sp+0x30]
 36                    cmp	r5, r6
 f1 1d                 mov	r3, r5
 fd 1e                 cmov.slt	r3, r6
 f0 34 28              ldsp16	r4, [sp+0x28]
 31                    cmp	r4, r5
 da 83 04              breq16	0x483 <L44>
 f0 34 10              ldsp16	r4, [sp+0x10]
 f5 23                 cmp	r4, r3
 dc 7b 04              brult16	0x47b <L44>
 f0 38 02              stsp16	[sp+0x2], r0
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 37 26              ldsp16	r7, [sp+0x26]
 f5 2e                 cmp	r7, r2
 f0 34 12              ldsp16	r4, [sp+0x12]
 c5 ff ff              ldi16	r5, 0xffff
 fd 25                 cmov.slt	r4, r5
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 26                 mov	r5, r2
 27                    sub	r5, r7
 03                    mov	r4, r7
 f2 52                 sub	r4, r2
 f5 17                 cmp	r2, r7
 fd 2c                 cmov.slt	r5, r4
 f0 34 28              ldsp16	r4, [sp+0x28]
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 23                    sub	r4, r7
 0d                    mov	r7, r5
 ec 3c                 udiv16	r7, r4
 f0 3f 2a              stsp16	[sp+0x2a], r7
 0b                    mov	r6, r7
 fe 34                 mul16	r6, r4
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 3f 14              stsp16	[sp+0x14], r7
 23                    sub	r4, r7
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 34 30              ldsp16	r4, [sp+0x30]
 3c                    cmp	r7, r4
 aa                    xor	r6, r6
 f1 02                 mov	r0, r2
 d9 2d                 brsge8	0x2d <L28>
 f1 23                 mov	r4, r3
 23                    sub	r4, r7
 e1 fb 32              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 48              leasp	r6, 0x48
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 2a              ldsp16	r6, [sp+0x2a]
 af                    xor	r7, r7
 e1 77 33              call16	__avm_udivmodsi4
 f0 37 10              ldsp16	r7, [sp+0x10]
 d6 02                 adjsp	0x2
 f1 29                 mov	r6, r1
 f2 62                 mov32	q0, q2
 f1 0e                 mov	r1, r6
 a5                    xor	r5, r5
 f2 54                 sub	r5, r0
 f0 36 26              ldsp16	r6, [sp+0x26]
 3b                    cmp	r6, r7
 fd 05                 cmov.slt	r0, r5
 f2 07                 add	r0, r7
 f0 36 46              ldsp16	r6, [sp+0x46]
<L28>:
 a5                    xor	r5, r5
 0d                    mov	r7, r5
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 24                    sub	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 32 26              ldsp16	r2, [sp+0x26]
 f4 39                 ldsp16	r5, [sp+0xe]
 f5 15                 cmp	r2, r5
 04                    mov	r5, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 fd 2c                 cmov.slt	r5, r4
 f0 3d 2a              stsp16	[sp+0x2a], r5
 f1 17                 mov	r2, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 45                 sub	r2, r5
 f0 3a 26              stsp16	[sp+0x26], r2
 f0 35 16              ldsp16	r5, [sp+0x16]
 2d                    sub	r7, r5
 f4 7b                 stsp16	[sp+0xe], r7
 f4 08                 ldsp16	r4, [sp+0x2]
 d4 47                 jmp8	0x47 <L30>
<L29>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 26              ldsp16	r1, [sp+0x26]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 aa                    xor	r6, r6
 f0 3b 18              stsp16	[sp+0x18], r3
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 fc 1e                 cmov.ult	r3, r6
 f0 35 16              ldsp16	r5, [sp+0x16]
 f5 15                 cmp	r2, r5
 f0 37 12              ldsp16	r7, [sp+0x12]
 fc 3e                 cmov.ult	r7, r6
 f4 3a                 ldsp16	r6, [sp+0xe]
 f0 35 14              ldsp16	r5, [sp+0x14]
 fc 35                 cmov.ult	r6, r5
 f1 26                 mov	r5, r2
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 f2 02                 add	r0, r2
 19                    add	r6, r5
 f2 07                 add	r0, r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 0d                 add	r1, r5
 f4 03                 ldsp16	r7, [sp+0x0]
 f4 08                 ldsp16	r4, [sp+0x2]
 13                    add	r4, r7
 f2 23                 add	r4, r3
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 35 10              ldsp16	r5, [sp+0x10]
 f5 27                 cmp	r5, r3
 f4 ab                 inc16	r3
 da 95 03              breq16	0x395 <L44>
<L30>:
 f1 16                 mov	r2, r6
 f5 04                 cmp	r0, r4
 f1 24                 mov	r5, r0
 fd 2c                 cmov.slt	r5, r4
 f5 20                 cmp	r4, r0
 f1 2c                 mov	r7, r0
 f4 48                 stsp16	[sp+0x2], r4
 fd 3c                 cmov.slt	r7, r4
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 f0 39 0a              stsp16	[sp+0xa], r1
 d3 a1                 brslt8	-0x5f <L29>
 f6 2d                 tst16	r5
 d3 9d                 brslt8	-0x63 <L29>
 a0                    xor	r4, r4
 cf 01                 cmpi.s8	r7, 0x1
 fd 67                 cmov.sge	r4, r7
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 28                    sub	r6, r4
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f0 31 0a              ldsp16	r1, [sp+0xa]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 84                 jmp8	-0x7c <L29>
<L31>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f0 31 26              ldsp16	r1, [sp+0x26]
 f5 0b                 cmp	r1, r3
 f0 3c 12              stsp16	[sp+0x12], r4
 fd 25                 cmov.slt	r4, r5
 f0 3c 1a              stsp16	[sp+0x1a], r4
 f1 27                 mov	r5, r3
 f2 55                 sub	r5, r1
 f1 21                 mov	r4, r1
 f2 53                 sub	r4, r3
 f5 19                 cmp	r3, r1
 fd 2c                 cmov.slt	r5, r4
 c0 3f                 ldi8	r4, 0x3f
 cf 3f                 cmpi.s8	r7, 0x3f
 fc 27                 cmov.ult	r4, r7
 f0 3c 10              stsp16	[sp+0x10], r4
 a0                    xor	r4, r4
 f0 0e 01              cmpi.s8	r2, 0x1
 fd 62                 cmov.sge	r4, r2
 f0 3c 30              stsp16	[sp+0x30], r4
 f1 03                 mov	r0, r3
 f1 1f                 mov	r3, r7
 f2 4a                 sub	r3, r2
 01                    mov	r4, r5
 ec 23                 udiv16	r4, r3
 f4 40                 stsp16	[sp+0x0], r4
 fe 23                 mul16	r4, r3
 09                    mov	r6, r5
 28                    sub	r6, r4
 a0                    xor	r4, r4
 f6 2a                 tst16	r2
 f1 2d                 mov	r7, r1
 f1 0c                 mov	r1, r4
 f0 38 02              stsp16	[sp+0x2], r0
 f4 5a                 stsp16	[sp+0x6], r6
 d9 2c                 brsge8	0x2c <L32>
 f0 34 30              ldsp16	r4, [sp+0x30]
 f2 52                 sub	r4, r2
 e1 d9 31              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 5c              leasp	r6, 0x5c
 f4 42                 stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 e1 56 32              call16	__avm_udivmodsi4
 f0 37 28              ldsp16	r7, [sp+0x28]
 d6 02                 adjsp	0x2
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 f4 09                 ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 04                 cmov.slt	r0, r4
 a0                    xor	r4, r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 f2 05                 add	r0, r5
 f0 31 5a              ldsp16	r1, [sp+0x5a]
<L32>:
 f2 4e                 sub	r3, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 22                    sub	r4, r6
 f4 09                 ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 f4 42                 stsp16	[sp+0x0], r6
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 f0 34 28              ldsp16	r4, [sp+0x28]
 33                    cmp	r4, r7
 f0 3b 08              stsp16	[sp+0x8], r3
 d0 07                 breq8	0x7 <L33>
 f0 34 30              ldsp16	r4, [sp+0x30]
 33                    cmp	r4, r7
 df 8f 00              brsge16	0x8f <L35>
<L33>:
 f4 3a                 ldsp16	r6, [sp+0xe]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f5 2b                 cmp	r6, r3
 c1 01                 ldi8	r5, 0x1
 c4 ff ff              ldi16	r4, 0xffff
 fd 2c                 cmov.slt	r5, r4
 f0 3d 22              stsp16	[sp+0x22], r5
 f1 27                 mov	r5, r3
 26                    sub	r5, r6
 02                    mov	r4, r6
 f2 53                 sub	r4, r3
 f5 1e                 cmp	r3, r6
 fd 2c                 cmov.slt	r5, r4
 f0 34 28              ldsp16	r4, [sp+0x28]
 33                    cmp	r4, r7
 f8 0c                 cset.ne	r4
 0b                    mov	r6, r7
 28                    sub	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 f0 3e 1e              stsp16	[sp+0x1e], r6
 a0                    xor	r4, r4
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f0 3d 14              stsp16	[sp+0x14], r5
 0d                    mov	r7, r5
 04                    mov	r5, r4
 f0 3e 1c              stsp16	[sp+0x1c], r6
 ec 3e                 udiv16	r7, r6
 f6 2a                 tst16	r2
 09                    mov	r6, r5
 f0 3b 2a              stsp16	[sp+0x2a], r3
 d9 34                 brsge8	0x34 <L34>
 f0 34 30              ldsp16	r4, [sp+0x30]
 f2 52                 sub	r4, r2
 f1 13                 mov	r2, r3
 f0 35 14              ldsp16	r5, [sp+0x14]
 f1 1f                 mov	r3, r7
 e1 45 31              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 54              leasp	r6, 0x54
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 1e              ldsp16	r6, [sp+0x1e]
 af                    xor	r7, r7
 e1 c1 31              call16	__avm_udivmodsi4
 f1 2f                 mov	r7, r3
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 3a                 ldsp16	r6, [sp+0xe]
 f5 2a                 cmp	r6, r2
 fd 25                 cmov.slt	r4, r5
 a5                    xor	r5, r5
 f1 1a                 mov	r3, r2
 f2 23                 add	r4, r3
 f0 3c 2a              stsp16	[sp+0x2a], r4
 f0 36 52              ldsp16	r6, [sp+0x52]
<L34>:
 27                    sub	r5, r7
 f1 17                 mov	r2, r7
 f4 3b                 ldsp16	r7, [sp+0xe]
 f5 2f                 cmp	r7, r3
 0d                    mov	r7, r5
 f1 26                 mov	r5, r2
 fd 2f                 cmov.slt	r5, r7
 f0 3d 20              stsp16	[sp+0x20], r5
 f0 35 30              ldsp16	r5, [sp+0x30]
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 31                    cmp	r4, r5
 df f2 02              brsge16	0x2f2 <L48>
<L35>:
 f0 35 2e              ldsp16	r5, [sp+0x2e]
 f0 36 30              ldsp16	r6, [sp+0x30]
 36                    cmp	r5, r6
 f1 1d                 mov	r3, r5
 fd 1e                 cmov.slt	r3, r6
 f0 34 28              ldsp16	r4, [sp+0x28]
 31                    cmp	r4, r5
 da 27 02              breq16	0x227 <L44>
 f0 34 10              ldsp16	r4, [sp+0x10]
 f5 23                 cmp	r4, r3
 dc 1f 02              brult16	0x21f <L44>
 f0 38 02              stsp16	[sp+0x2], r0
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 37 26              ldsp16	r7, [sp+0x26]
 f5 2e                 cmp	r7, r2
 f0 34 12              ldsp16	r4, [sp+0x12]
 c5 ff ff              ldi16	r5, 0xffff
 fd 25                 cmov.slt	r4, r5
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 26                 mov	r5, r2
 27                    sub	r5, r7
 03                    mov	r4, r7
 f2 52                 sub	r4, r2
 f5 17                 cmp	r2, r7
 fd 2c                 cmov.slt	r5, r4
 f0 34 28              ldsp16	r4, [sp+0x28]
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 23                    sub	r4, r7
 0d                    mov	r7, r5
 ec 3c                 udiv16	r7, r4
 f0 3f 2a              stsp16	[sp+0x2a], r7
 0b                    mov	r6, r7
 fe 34                 mul16	r6, r4
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f0 3c 28              stsp16	[sp+0x28], r4
 f0 3f 14              stsp16	[sp+0x14], r7
 23                    sub	r4, r7
 f0 37 2e              ldsp16	r7, [sp+0x2e]
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 34 30              ldsp16	r4, [sp+0x30]
 3c                    cmp	r7, r4
 aa                    xor	r6, r6
 f1 02                 mov	r0, r2
 d9 2d                 brsge8	0x2d <L36>
 f1 23                 mov	r4, r3
 23                    sub	r4, r7
 e1 9f 30              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 4c              leasp	r6, 0x4c
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 2a              ldsp16	r6, [sp+0x2a]
 af                    xor	r7, r7
 e1 1b 31              call16	__avm_udivmodsi4
 f0 37 10              ldsp16	r7, [sp+0x10]
 d6 02                 adjsp	0x2
 f1 29                 mov	r6, r1
 f2 62                 mov32	q0, q2
 f1 0e                 mov	r1, r6
 a5                    xor	r5, r5
 f2 54                 sub	r5, r0
 f0 36 26              ldsp16	r6, [sp+0x26]
 3b                    cmp	r6, r7
 fd 05                 cmov.slt	r0, r5
 f2 07                 add	r0, r7
 f0 36 4a              ldsp16	r6, [sp+0x4a]
<L36>:
 a5                    xor	r5, r5
 0d                    mov	r7, r5
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 24                    sub	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 f0 32 26              ldsp16	r2, [sp+0x26]
 f4 39                 ldsp16	r5, [sp+0xe]
 f5 15                 cmp	r2, r5
 04                    mov	r5, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 fd 2c                 cmov.slt	r5, r4
 f0 3d 2a              stsp16	[sp+0x2a], r5
 f1 17                 mov	r2, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 45                 sub	r2, r5
 f0 3a 26              stsp16	[sp+0x26], r2
 f0 35 16              ldsp16	r5, [sp+0x16]
 2d                    sub	r7, r5
 f4 7b                 stsp16	[sp+0xe], r7
 f4 08                 ldsp16	r4, [sp+0x2]
 d4 47                 jmp8	0x47 <L38>
<L37>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 26              ldsp16	r1, [sp+0x26]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 aa                    xor	r6, r6
 f0 3b 18              stsp16	[sp+0x18], r3
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 fc 1e                 cmov.ult	r3, r6
 f0 35 16              ldsp16	r5, [sp+0x16]
 f5 15                 cmp	r2, r5
 f0 37 12              ldsp16	r7, [sp+0x12]
 fc 3e                 cmov.ult	r7, r6
 f4 3a                 ldsp16	r6, [sp+0xe]
 f0 35 14              ldsp16	r5, [sp+0x14]
 fc 35                 cmov.ult	r6, r5
 f1 26                 mov	r5, r2
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 f2 02                 add	r0, r2
 19                    add	r6, r5
 f2 07                 add	r0, r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 0d                 add	r1, r5
 f4 03                 ldsp16	r7, [sp+0x0]
 f4 08                 ldsp16	r4, [sp+0x2]
 13                    add	r4, r7
 f2 23                 add	r4, r3
 f0 33 18              ldsp16	r3, [sp+0x18]
 f0 35 10              ldsp16	r5, [sp+0x10]
 f5 27                 cmp	r5, r3
 f4 ab                 inc16	r3
 da 39 01              breq16	0x139 <L44>
<L38>:
 f1 16                 mov	r2, r6
 f5 04                 cmp	r0, r4
 f1 24                 mov	r5, r0
 fd 2c                 cmov.slt	r5, r4
 f5 20                 cmp	r4, r0
 f1 2c                 mov	r7, r0
 f4 48                 stsp16	[sp+0x2], r4
 fd 3c                 cmov.slt	r7, r4
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 f0 39 0a              stsp16	[sp+0xa], r1
 d3 a1                 brslt8	-0x5f <L37>
 f6 2d                 tst16	r5
 d3 9d                 brslt8	-0x63 <L37>
 a0                    xor	r4, r4
 cf 01                 cmpi.s8	r7, 0x1
 fd 67                 cmov.sge	r4, r7
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 28                    sub	r6, r4
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f0 31 0a              ldsp16	r1, [sp+0xa]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 84                 jmp8	-0x7c <L37>
<L39>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f4 0a                 ldsp16	r6, [sp+0x2]
 f0 37 18              ldsp16	r7, [sp+0x18]
 3b                    cmp	r6, r7
 fd 25                 cmov.slt	r4, r5
 f1 1f                 mov	r3, r7
 f2 4e                 sub	r3, r6
 06                    mov	r5, r6
 27                    sub	r5, r7
 3e                    cmp	r7, r6
 fd 1d                 cmov.slt	r3, r5
 f0 3c 3c              stsp16	[sp+0x3c], r4
 c0 3f                 ldi8	r4, 0x3f
 f0 0e 3f              cmpi.s8	r2, 0x3f
 fc 22                 cmov.ult	r4, r2
 f4 60                 stsp16	[sp+0x8], r4
 f1 02                 mov	r0, r2
 f2 31                 sub	r0, r1
 f1 27                 mov	r5, r3
 ec 28                 udiv16	r5, r0
 01                    mov	r4, r5
 fe 20                 mul16	r4, r0
 f1 2b                 mov	r6, r3
 28                    sub	r6, r4
 f0 3e 36              stsp16	[sp+0x36], r6
 f1 20                 mov	r4, r0
 22                    sub	r4, r6
 f0 3c 38              stsp16	[sp+0x38], r4
 f0 3f 32              stsp16	[sp+0x32], r7
 aa                    xor	r6, r6
 f0 3e 3a              stsp16	[sp+0x3a], r6
 f0 0d 01              cmpi.s8	r1, 0x1
 fd 71                 cmov.sge	r6, r1
 f4 59                 stsp16	[sp+0x6], r5
 f0 3d 34              stsp16	[sp+0x34], r5
 f6 29                 tst16	r1
 d9 35                 brsge8	0x35 <L40>
 02                    mov	r4, r6
 f2 51                 sub	r4, r1
 f1 27                 mov	r5, r3
 f0 3e 1a              stsp16	[sp+0x1a], r6
 e1 79 2f              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 44              leasp	r6, 0x44
 f4 42                 stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 e1 f6 2f              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f0 36 18              ldsp16	r6, [sp+0x18]
 f4 0b                 ldsp16	r7, [sp+0x2]
 3e                    cmp	r7, r6
 fd 25                 cmov.slt	r4, r5
 f0 36 42              ldsp16	r6, [sp+0x42]
 06                    mov	r5, r6
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 18              ldsp16	r7, [sp+0x18]
 f0 3d 3a              stsp16	[sp+0x3a], r5
 13                    add	r4, r7
 f0 3c 32              stsp16	[sp+0x32], r4
<L40>:
 f4 08                 ldsp16	r4, [sp+0x2]
 33                    cmp	r4, r7
 f1 1c                 mov	r3, r4
 d9 07                 brsge8	0x7 <L41>
 f4 18                 ldsp16	r4, [sp+0x6]
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f0 3d 34              stsp16	[sp+0x34], r5
<L41>:
 f0 14 32              leasp	r4, 0x32
 f0 3c 3e              stsp16	[sp+0x3e], r4
 f0 30 00              ldsp16	r0, [sp+0x0]
 f5 02                 cmp	r0, r2
 f1 24                 mov	r5, r0
 f4 71                 stsp16	[sp+0xc], r5
 d0 04                 breq8	0x4 <L42>
 f5 28                 cmp	r6, r0
 d9 30                 brsge8	0x30 <L43>
<L42>:
 f1 1e                 mov	r3, r6
 0b                    mov	r6, r7
 f1 2d                 mov	r7, r1
 d6 f8                 adjsp	-0x8
 f0 3b 04              stsp16	[sp+0x4], r3
 f0 34 12              ldsp16	r4, [sp+0x12]
 f0 35 14              ldsp16	r5, [sp+0x14]
 f4 40                 stsp16	[sp+0x0], r4
 f4 49                 stsp16	[sp+0x2], r5
 f5 02                 cmp	r0, r2
 f8 0c                 cset.ne	r4
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 31                    cmp	r4, r5
 fd 2c                 cmov.slt	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 14 46              leasp	r4, 0x46
 e1 dc 1c              call16	_ZZN12_GLOBAL__N_117fillTriangle_implILh2EEEviiiiiiENKUl5PointS1_iiE_clES1_S1_ii
 f1 2b                 mov	r6, r3
 f0 33 0a              ldsp16	r3, [sp+0xa]
 d6 08                 adjsp	0x8
<L43>:
 f5 06                 cmp	r0, r6
 f1 20                 mov	r4, r0
 fd 26                 cmov.slt	r4, r6
 f5 02                 cmp	r0, r2
 d0 24                 breq8	0x24 <L44>
 f4 21                 ldsp16	r5, [sp+0x8]
 34                    cmp	r5, r4
 d2 1f                 brult8	0x1f <L44>
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 d6 f8                 adjsp	-0x8
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 59                 stsp16	[sp+0x6], r5
 f4 50                 stsp16	[sp+0x4], r4
 f4 42                 stsp16	[sp+0x0], r6
 f4 4b                 stsp16	[sp+0x2], r7
 f0 14 46              leasp	r4, 0x46
 f0 36 12              ldsp16	r6, [sp+0x12]
 f0 37 14              ldsp16	r7, [sp+0x14]
 e1 a9 1c              call16	_ZZN12_GLOBAL__N_117fillTriangle_implILh2EEEviiiiiiENKUl5PointS1_iiE_clES1_S1_ii
 d6 08                 adjsp	0x8
<L44>:
 d6 5e                 adjsp	0x5e
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L45>:
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 fe 17                 mul16	r2, r7
 f0 35 14              ldsp16	r5, [sp+0x14]
 f2 56                 sub	r5, r2
 f0 3d 14              stsp16	[sp+0x14], r5
 2d                    sub	r7, r5
 a5                    xor	r5, r5
 f0 32 08              ldsp16	r2, [sp+0x8]
 f2 56                 sub	r5, r2
 f0 3d 40              stsp16	[sp+0x40], r5
 a5                    xor	r5, r5
 f0 3f 1c              stsp16	[sp+0x1c], r7
 27                    sub	r5, r7
 f0 3d 24              stsp16	[sp+0x24], r5
 f0 33 30              ldsp16	r3, [sp+0x30]
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 d4 4f                 jmp8	0x4f <L47>
<L46>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 40              ldsp16	r1, [sp+0x40]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 f0 3b 16              stsp16	[sp+0x16], r3
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 aa                    xor	r6, r6
 fc 26                 cmov.ult	r4, r6
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 f4 2b                 ldsp16	r7, [sp+0xa]
 3d                    cmp	r7, r5
 f0 35 22              ldsp16	r5, [sp+0x22]
 fc 2e                 cmov.ult	r5, r6
 f0 36 24              ldsp16	r6, [sp+0x24]
 f0 33 14              ldsp16	r3, [sp+0x14]
 fc 33                 cmov.ult	r6, r3
 f0 37 20              ldsp16	r7, [sp+0x20]
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 f2 17                 add	r2, r7
 f4 2b                 ldsp16	r7, [sp+0xa]
 1b                    add	r6, r7
 f2 15                 add	r2, r5
 f0 35 18              ldsp16	r5, [sp+0x18]
 f2 0d                 add	r1, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 05                 add	r0, r5
 f2 04                 add	r0, r4
 f0 33 16              ldsp16	r3, [sp+0x16]
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f5 23                 cmp	r4, r3
 f4 ab                 inc16	r3
 da ee fa              breq16	-0x512 <L27>
<L47>:
 f4 6a                 stsp16	[sp+0xa], r6
 f5 10                 cmp	r2, r0
 f1 2a                 mov	r6, r2
 fd 30                 cmov.slt	r6, r0
 f5 02                 cmp	r0, r2
 f0 3a 2a              stsp16	[sp+0x2a], r2
 f1 26                 mov	r5, r2
 f1 20                 mov	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 fd 28                 cmov.slt	r5, r0
 c3 7f                 ldi8	r7, 0x7f
 3d                    cmp	r7, r5
 f0 39 18              stsp16	[sp+0x18], r1
 d3 94                 brslt8	-0x6c <L46>
 f6 2e                 tst16	r6
 d3 90                 brslt8	-0x70 <L46>
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 ce 7f                 cmpi.s8	r6, 0x7f
 fc 3e                 cmov.ult	r7, r6
 2c                    sub	r7, r4
 f4 af                 inc16	r7
 0b                    mov	r6, r7
 f1 76                 zext8	r6
 f0 31 18              ldsp16	r1, [sp+0x18]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 75 ff              jmp16	-139 <L46>
<L48>:
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 fe 17                 mul16	r2, r7
 f0 35 14              ldsp16	r5, [sp+0x14]
 f2 56                 sub	r5, r2
 f0 3d 14              stsp16	[sp+0x14], r5
 2d                    sub	r7, r5
 a5                    xor	r5, r5
 f0 32 08              ldsp16	r2, [sp+0x8]
 f2 56                 sub	r5, r2
 f0 3d 40              stsp16	[sp+0x40], r5
 a5                    xor	r5, r5
 f0 3f 1c              stsp16	[sp+0x1c], r7
 27                    sub	r5, r7
 f0 3d 24              stsp16	[sp+0x24], r5
 f0 33 30              ldsp16	r3, [sp+0x30]
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 d4 4f                 jmp8	0x4f <L50>
<L49>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 40              ldsp16	r1, [sp+0x40]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 f0 3b 16              stsp16	[sp+0x16], r3
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 aa                    xor	r6, r6
 fc 26                 cmov.ult	r4, r6
 f0 35 1c              ldsp16	r5, [sp+0x1c]
 f4 2b                 ldsp16	r7, [sp+0xa]
 3d                    cmp	r7, r5
 f0 35 22              ldsp16	r5, [sp+0x22]
 fc 2e                 cmov.ult	r5, r6
 f0 36 24              ldsp16	r6, [sp+0x24]
 f0 33 14              ldsp16	r3, [sp+0x14]
 fc 33                 cmov.ult	r6, r3
 f0 37 20              ldsp16	r7, [sp+0x20]
 f0 32 2a              ldsp16	r2, [sp+0x2a]
 f2 17                 add	r2, r7
 f4 2b                 ldsp16	r7, [sp+0xa]
 1b                    add	r6, r7
 f2 15                 add	r2, r5
 f0 35 18              ldsp16	r5, [sp+0x18]
 f2 0d                 add	r1, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 05                 add	r0, r5
 f2 04                 add	r0, r4
 f0 33 16              ldsp16	r3, [sp+0x16]
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f5 23                 cmp	r4, r3
 f4 ab                 inc16	r3
 da 98 fc              breq16	-0x368 <L35>
<L50>:
 f4 6a                 stsp16	[sp+0xa], r6
 f5 10                 cmp	r2, r0
 f1 2a                 mov	r6, r2
 fd 30                 cmov.slt	r6, r0
 f5 02                 cmp	r0, r2
 f0 3a 2a              stsp16	[sp+0x2a], r2
 f1 26                 mov	r5, r2
 f1 20                 mov	r4, r0
 f4 48                 stsp16	[sp+0x2], r4
 fd 28                 cmov.slt	r5, r0
 c3 7f                 ldi8	r7, 0x7f
 3d                    cmp	r7, r5
 f0 39 18              stsp16	[sp+0x18], r1
 d3 94                 brslt8	-0x6c <L49>
 f6 2e                 tst16	r6
 d3 90                 brslt8	-0x70 <L49>
 cd 01                 cmpi.s8	r5, 0x1
 a0                    xor	r4, r4
 fd 65                 cmov.sge	r4, r5
 ce 7f                 cmpi.s8	r6, 0x7f
 fc 3e                 cmov.ult	r7, r6
 2c                    sub	r7, r4
 f4 af                 inc16	r7
 0b                    mov	r6, r7
 f1 76                 zext8	r6
 f0 31 18              ldsp16	r1, [sp+0x18]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 75 ff              jmp16	-139 <L49>

<Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ea                 adjsp	-0x16
 f1 0e                 mov	r1, r6
 f4 49                 stsp16	[sp+0x2], r5
 f1 1c                 mov	r3, r4
 a0                    xor	r4, r4
 f4 40                 stsp16	[sp+0x0], r4
 22                    sub	r4, r6
 f5 1c                 cmp	r3, r4
 de 3c 02              brslt16	0x23c <L11>
 c1 80                 ldi8	r5, 0x80
 f2 25                 add	r5, r1
 f5 1d                 cmp	r3, r5
 df 33 02              brsge16	0x233 <L11>
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 de 2d 02              brslt16	0x22d <L11>
 f1 21                 mov	r4, r1
 c8 40                 addi.s8	r4, 0x40
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 df 23 02              brsge16	0x223 <L11>
 cf 02                 cmpi.s8	r7, 0x2
 d8 3b                 bruge8	0x3b <L0>
 f1 21                 mov	r4, r1
 f4 b4                 dec16	r4
 f1 74                 zext8	r4
 cc 10                 cmpi.s8	r4, 0x10
 d8 31                 bruge8	0x31 <L0>
 f4 0a                 ldsp16	r6, [sp+0x2]
 f2 59                 sub	r6, r1
 f2 49                 sub	r3, r1
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f7 6a                 add32	q2, q2
 f0 04 66 6d           ldi16	r0, 0x6d66
 f0 01 00              ldi8	r1, 0x0
 f7 62                 add32	q0, q2
 f0 62 80              ldp16	r4, [q0]
 a5                    xor	r5, r5
 f1 03                 mov	r0, r3
 f0 06 88 6d           ldi16	r2, 0x6d88
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 f1 20                 mov	r4, r0
 06                    mov	r5, r6
 aa                    xor	r6, r6
 cf 01                 cmpi.s8	r7, 0x1
 db e7 01              brne16	0x1e7 <L10>
 d7 20                 sys	draw_sprite_self_masked
 e0 e4 01              jmp16	484 <L11>
<L0>:
 c0 01                 ldi8	r4, 0x1
 cf 03                 cmpi.s8	r7, 0x3
 fc 7c                 cmov.uge	r7, r4
 f4 a7                 tst8	r7
 f0 3b 12              stsp16	[sp+0x12], r3
 da dd 01              breq16	0x1dd <L12>
 cf 01                 cmpi.s8	r7, 0x1
 db b4 03              brne16	0x3b4 <L22>
 f4 a1                 tst8	r1
 da 76 05              breq16	0x576 <L32>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f0 3d 10              stsp16	[sp+0x10], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 a5                    xor	r5, r5
 f4 41                 stsp16	[sp+0x0], r5
 c6 ff ff              ldi16	r6, 0xffff
 f0 00 03              ldi8	r0, 0x3
 f4 09                 ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 79                 stsp16	[sp+0xe], r5
 f4 61                 stsp16	[sp+0x8], r5
 d4 33                 jmp8	0x33 <L2>
<L1>:
 f1 25                 mov	r5, r1
 f4 b5                 dec16	r5
 09                    mov	r6, r5
 1a                    add	r6, r6
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 2a                 ldsp16	r6, [sp+0xa]
 f6 2e                 tst16	r6
 fd 67                 cmov.sge	r4, r7
 fd 4d                 cmov.sge	r1, r5
 12                    add	r4, r6
 f2 20                 add	r4, r0
 f0 08 02              addi.s8	r0, 0x2
 f4 39                 ldsp16	r5, [sp+0xe]
 c9 10                 addi.s8	r5, 0x10
 f4 79                 stsp16	[sp+0xe], r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 b5                 dec16	r5
 f4 41                 stsp16	[sp+0x0], r5
 f4 21                 ldsp16	r5, [sp+0x8]
 c9 f0                 addi.s8	r5, -0x10
 f4 61                 stsp16	[sp+0x8], r5
 f4 1a                 ldsp16	r6, [sp+0x6]
 f5 29                 cmp	r6, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 df 79 01              brsge16	0x179 <L11>
<L2>:
 f0 38 0c              stsp16	[sp+0xc], r0
 f4 68                 stsp16	[sp+0xa], r4
 f1 16                 mov	r2, r6
 f1 25                 mov	r5, r1
 f4 08                 ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 f1 2f                 mov	r7, r3
 1e                    add	r7, r6
 f4 ae                 inc16	r6
 cb 81                 addi.s8	r7, -0x7f
 cf 80                 cmpi.s8	r7, -0x80
 f4 51                 stsp16	[sp+0x4], r5
 d2 2a                 brult8	0x2a <L3>
 cd 40                 cmpi.s8	r5, 0x40
 d8 26                 bruge8	0x26 <L3>
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 22                 add	r4, r2
 f4 11                 ldsp16	r5, [sp+0x4]
 fa 44                 lsl16i	r5, 0x4
 f0 07 80 03           ldi16	r3, 0x380
 f9 74                 and	r3, r5
 f2 1c                 add	r3, r4
 c0 07                 ldi8	r4, 0x7
 f4 11                 ldsp16	r5, [sp+0x4]
 81                    and	r4, r5
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 ed 86 21              ld8u	r4, [r3+1]
 91                    or	r4, r5
 ee 86 21              st8	[r3+1], r4
 f4 08                 ldsp16	r4, [sp+0x2]
 f0 33 12              ldsp16	r3, [sp+0x12]
<L3>:
 f2 51                 sub	r4, r1
 cf 80                 cmpi.s8	r7, -0x80
 f4 5a                 stsp16	[sp+0x6], r6
 d2 21                 brult8	0x21 <L4>
 cc 40                 cmpi.s8	r4, 0x40
 d8 1d                 bruge8	0x1d <L4>
 f0 35 10              ldsp16	r5, [sp+0x10]
 f2 26                 add	r5, r2
 0c                    mov	r7, r4
 fa 64                 lsl16i	r7, 0x4
 c6 80 03              ldi16	r6, 0x380
 8b                    and	r6, r7
 19                    add	r6, r5
 c1 07                 ldi8	r5, 0x7
 84                    and	r5, r4
 c3 01                 ldi8	r7, 0x1
 fa 0d                 shl16v	r7, r5
 ed ac 21              ld8u	r5, [r6+1]
 97                    or	r5, r7
 ee ac 21              st8	[r6+1], r5
 f4 1a                 ldsp16	r6, [sp+0x6]
<L4>:
 f0 0e ff              cmpi.s8	r2, -0x1
 d0 52                 breq8	0x52 <L6>
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 1d                 add	r3, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 f0 00 7f              ldi8	r0, 0x7f
 f5 03                 cmp	r0, r3
 d2 24                 brult8	0x24 <L5>
 cd 40                 cmpi.s8	r5, 0x40
 d8 20                 bruge8	0x20 <L5>
 c2 07                 ldi8	r6, 0x7
 89                    and	r6, r5
 0d                    mov	r7, r5
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 f0 3d 14              stsp16	[sp+0x14], r5
 fa 64                 lsl16i	r7, 0x4
 c6 80 03              ldi16	r6, 0x380
 8b                    and	r6, r7
 f0 35 10              ldsp16	r5, [sp+0x10]
 19                    add	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f0 37 14              ldsp16	r7, [sp+0x14]
 97                    or	r5, r7
 59                    st8	[r6], r5
 f4 1a                 ldsp16	r6, [sp+0x6]
<L5>:
 f5 03                 cmp	r0, r3
 d2 1d                 brult8	0x1d <L6>
 cc 40                 cmpi.s8	r4, 0x40
 d8 19                 bruge8	0x19 <L6>
 c2 07                 ldi8	r6, 0x7
 88                    and	r6, r4
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 18                    add	r6, r4
 f4 00                 ldsp16	r4, [sp+0x0]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
 f4 1a                 ldsp16	r6, [sp+0x6]
<L6>:
 f5 29                 cmp	r6, r1
 f0 30 0c              ldsp16	r0, [sp+0xc]
 da 02 ff              breq16	-0xfe <L1>
 f1 01                 mov	r0, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 04                 add	r0, r4
 f4 0b                 ldsp16	r7, [sp+0x2]
 f2 2e                 add	r7, r2
 f4 af                 inc16	r7
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L7>
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 16                 brult8	0x16 <L7>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 c5 80 03              ldi16	r5, 0x380
 f4 3a                 ldsp16	r6, [sp+0xe]
 86                    and	r5, r6
 f2 24                 add	r5, r0
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 98                    or	r6, r4
 56                    st8	[r5], r6
<L7>:
 f1 20                 mov	r4, r0
 f0 33 12              ldsp16	r3, [sp+0x12]
 f2 49                 sub	r3, r1
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L8>
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 d2 16                 brult8	0x16 <L8>
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 c1 01                 ldi8	r5, 0x1
 fa 07                 shl16v	r5, r7
 c6 80 03              ldi16	r6, 0x380
 f4 3b                 ldsp16	r7, [sp+0xe]
 8b                    and	r6, r7
 f2 2b                 add	r6, r3
 c7 00 05              ldi16	r7, 0x500
 1b                    add	r6, r7
 4e                    ld8u	r7, [r6]
 9d                    or	r7, r5
 5b                    st8	[r6], r7
<L8>:
 f0 0e ff              cmpi.s8	r2, -0x1
 f0 30 0c              ldsp16	r0, [sp+0xc]
 da a5 fe              breq16	-0x15b <L1>
 f4 0b                 ldsp16	r7, [sp+0x2]
 f4 01                 ldsp16	r5, [sp+0x0]
 1d                    add	r7, r5
 cf 40                 cmpi.s8	r7, 0x40
 d8 1e                 bruge8	0x1e <L9>
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 d2 19                 brult8	0x19 <L9>
 c2 07                 ldi8	r6, 0x7
 8b                    and	r6, r7
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 f4 51                 stsp16	[sp+0x4], r5
 c6 80 03              ldi16	r6, 0x380
 f4 21                 ldsp16	r5, [sp+0x8]
 89                    and	r6, r5
 18                    add	r6, r4
 c5 00 05              ldi16	r5, 0x500
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f4 10                 ldsp16	r4, [sp+0x4]
 94                    or	r5, r4
 59                    st8	[r6], r5
<L9>:
 cf 40                 cmpi.s8	r7, 0x40
 f0 30 0c              ldsp16	r0, [sp+0xc]
 dd 76 fe              bruge16	-0x18a <L1>
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 dc 6f fe              brult16	-0x191 <L1>
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 c1 01                 ldi8	r5, 0x1
 fa 07                 shl16v	r5, r7
 c6 80 03              ldi16	r6, 0x380
 f4 23                 ldsp16	r7, [sp+0x8]
 8b                    and	r6, r7
 f2 2b                 add	r6, r3
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
 e0 56 fe              jmp16	-426 <L1>
<L10>:
 d7 21                 sys	draw_sprite_erase
<L11>:
 d6 16                 adjsp	0x16
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L12>:
 f4 a1                 tst8	r1
 da c7 03              breq16	0x3c7 <L33>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 a5                    xor	r5, r5
 f4 59                 stsp16	[sp+0x6], r5
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 02 03              ldi8	r2, 0x3
 f4 09                 ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 71                 stsp16	[sp+0xc], r5
 f4 51                 stsp16	[sp+0x4], r5
 d4 33                 jmp8	0x33 <L14>
<L13>:
 f1 25                 mov	r5, r1
 f4 b5                 dec16	r5
 09                    mov	r6, r5
 1a                    add	r6, r6
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 22                 ldsp16	r6, [sp+0x8]
 f6 2e                 tst16	r6
 fd 67                 cmov.sge	r4, r7
 fd 4d                 cmov.sge	r1, r5
 12                    add	r4, r6
 f2 22                 add	r4, r2
 f0 0a 02              addi.s8	r2, 0x2
 f4 31                 ldsp16	r5, [sp+0xc]
 c9 10                 addi.s8	r5, 0x10
 f4 71                 stsp16	[sp+0xc], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 b5                 dec16	r5
 f4 59                 stsp16	[sp+0x6], r5
 f4 11                 ldsp16	r5, [sp+0x4]
 c9 f0                 addi.s8	r5, -0x10
 f4 51                 stsp16	[sp+0x4], r5
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f5 01                 cmp	r0, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 d9 a1                 brsge8	-0x5f <L11>
<L14>:
 f4 60                 stsp16	[sp+0x8], r4
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 f4 08                 ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 f1 27                 mov	r5, r3
 f4 42                 stsp16	[sp+0x0], r6
 16                    add	r5, r6
 f4 a8                 inc16	r0
 c9 81                 addi.s8	r5, -0x7f
 cd 80                 cmpi.s8	r5, -0x80
 d2 2a                 brult8	0x2a <L15>
 cf 40                 cmpi.s8	r7, 0x40
 d8 26                 bruge8	0x26 <L15>
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 02                 ldsp16	r6, [sp+0x0]
 12                    add	r4, r6
 0b                    mov	r6, r7
 fa 54                 lsl16i	r6, 0x4
 f0 07 80 03           ldi16	r3, 0x380
 f9 78                 and	r3, r6
 f2 1c                 add	r3, r4
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 02                    mov	r4, r6
 f4 9c                 not16	r4
 ed c6 21              ld8u	r6, [r3+1]
 88                    and	r6, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 ee c6 21              st8	[r3+1], r6
 f0 33 12              ldsp16	r3, [sp+0x12]
<L15>:
 f2 51                 sub	r4, r1
 cd 80                 cmpi.s8	r5, -0x80
 d2 28                 brult8	0x28 <L16>
 cc 40                 cmpi.s8	r4, 0x40
 d8 24                 bruge8	0x24 <L16>
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 3f 10              stsp16	[sp+0x10], r7
 f4 02                 ldsp16	r6, [sp+0x0]
 16                    add	r5, r6
 08                    mov	r6, r4
 fa 54                 lsl16i	r6, 0x4
 c7 80 03              ldi16	r7, 0x380
 8e                    and	r7, r6
 1d                    add	r7, r5
 c1 07                 ldi8	r5, 0x7
 84                    and	r5, r4
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 06                    mov	r5, r6
 f4 9d                 not16	r5
 ed ce 21              ld8u	r6, [r7+1]
 89                    and	r6, r5
 ee ce 21              st8	[r7+1], r6
 f0 37 10              ldsp16	r7, [sp+0x10]
<L16>:
 f4 01                 ldsp16	r5, [sp+0x0]
 cd ff                 cmpi.s8	r5, -0x1
 f0 38 0e              stsp16	[sp+0xe], r0
 d0 54                 breq8	0x54 <L18>
 f1 27                 mov	r5, r3
 f4 1a                 ldsp16	r6, [sp+0x6]
 16                    add	r5, r6
 c2 7f                 ldi8	r6, 0x7f
 39                    cmp	r6, r5
 d2 2a                 brult8	0x2a <L17>
 cf 40                 cmpi.s8	r7, 0x40
 d8 26                 bruge8	0x26 <L17>
 f0 3f 10              stsp16	[sp+0x10], r7
 c2 07                 ldi8	r6, 0x7
 8b                    and	r6, r7
 c3 01                 ldi8	r7, 0x1
 fa 0e                 shl16v	r7, r6
 f1 1f                 mov	r3, r7
 f4 9b                 not16	r3
 f0 36 10              ldsp16	r6, [sp+0x10]
 fa 54                 lsl16i	r6, 0x4
 c7 80 03              ldi16	r7, 0x380
 8e                    and	r7, r6
 f4 2a                 ldsp16	r6, [sp+0xa]
 1e                    add	r7, r6
 f4 1a                 ldsp16	r6, [sp+0x6]
 1e                    add	r7, r6
 4b                    ld8u	r6, [r7]
 f9 cc                 and	r6, r3
 5e                    st8	[r7], r6
 c2 7f                 ldi8	r6, 0x7f
 f0 30 0e              ldsp16	r0, [sp+0xe]
<L17>:
 39                    cmp	r6, r5
 d2 1d                 brult8	0x1d <L18>
 cc 40                 cmpi.s8	r4, 0x40
 d8 19                 bruge8	0x19 <L18>
 c1 07                 ldi8	r5, 0x7
 84                    and	r5, r4
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 06                    mov	r5, r6
 f4 9d                 not16	r5
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 18                    add	r6, r4
 f4 18                 ldsp16	r4, [sp+0x6]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 81                    and	r4, r5
 58                    st8	[r6], r4
<L18>:
 f5 01                 cmp	r0, r1
 da fd fe              breq16	-0x103 <L13>
 f1 19                 mov	r3, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 1c                 add	r3, r4
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 00                 ldsp16	r4, [sp+0x0]
 14                    add	r5, r4
 f4 ad                 inc16	r5
 cd 40                 cmpi.s8	r5, 0x40
 d8 1f                 bruge8	0x1f <L19>
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d2 19                 brult8	0x19 <L19>
 c0 07                 ldi8	r4, 0x7
 81                    and	r4, r5
 c3 01                 ldi8	r7, 0x1
 fa 0c                 shl16v	r7, r4
 03                    mov	r4, r7
 f4 9c                 not16	r4
 c7 80 03              ldi16	r7, 0x380
 f4 32                 ldsp16	r6, [sp+0xc]
 8e                    and	r7, r6
 f2 2f                 add	r7, r3
 c6 00 05              ldi16	r6, 0x500
 1e                    add	r7, r6
 4b                    ld8u	r6, [r7]
 88                    and	r6, r4
 5e                    st8	[r7], r6
<L19>:
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 51                 sub	r4, r1
 cd 40                 cmpi.s8	r5, 0x40
 d8 1d                 bruge8	0x1d <L20>
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 d2 18                 brult8	0x18 <L20>
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 06                    mov	r5, r6
 f4 9d                 not16	r5
 c6 80 03              ldi16	r6, 0x380
 f4 33                 ldsp16	r7, [sp+0xc]
 8b                    and	r6, r7
 18                    add	r6, r4
 c7 00 05              ldi16	r7, 0x500
 1b                    add	r6, r7
 4e                    ld8u	r7, [r6]
 8d                    and	r7, r5
 5b                    st8	[r6], r7
<L20>:
 f4 01                 ldsp16	r5, [sp+0x0]
 cd ff                 cmpi.s8	r5, -0x1
 da 9f fe              breq16	-0x161 <L13>
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 1a                 ldsp16	r6, [sp+0x6]
 16                    add	r5, r6
 cd 40                 cmpi.s8	r5, 0x40
 d8 27                 bruge8	0x27 <L21>
 c2 7f                 ldi8	r6, 0x7f
 f5 2b                 cmp	r6, r3
 d2 21                 brult8	0x21 <L21>
 c2 07                 ldi8	r6, 0x7
 89                    and	r6, r5
 c3 01                 ldi8	r7, 0x1
 fa 0e                 shl16v	r7, r6
 f0 3a 14              stsp16	[sp+0x14], r2
 f1 17                 mov	r2, r7
 f4 9a                 not16	r2
 c7 80 03              ldi16	r7, 0x380
 f4 12                 ldsp16	r6, [sp+0x4]
 8e                    and	r7, r6
 f2 2f                 add	r7, r3
 c6 00 05              ldi16	r6, 0x500
 1e                    add	r7, r6
 4b                    ld8u	r6, [r7]
 f9 c8                 and	r6, r2
 f0 32 14              ldsp16	r2, [sp+0x14]
 5e                    st8	[r7], r6
<L21>:
 cd 40                 cmpi.s8	r5, 0x40
 dd 6a fe              bruge16	-0x196 <L13>
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 dc 64 fe              brult16	-0x19c <L13>
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 06                    mov	r5, r6
 f4 9d                 not16	r5
 c6 80 03              ldi16	r6, 0x380
 f4 13                 ldsp16	r7, [sp+0x4]
 8b                    and	r6, r7
 18                    add	r6, r4
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 81                    and	r4, r5
 58                    st8	[r6], r4
 e0 49 fe              jmp16	-439 <L13>
<L22>:
 f4 a1                 tst8	r1
 da 17 02              breq16	0x217 <L34>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 00 03              ldi8	r0, 0x3
 f4 09                 ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 71                 stsp16	[sp+0xc], r5
 f4 51                 stsp16	[sp+0x4], r5
 d4 34                 jmp8	0x34 <L24>
<L23>:
 f1 25                 mov	r5, r1
 f4 b5                 dec16	r5
 09                    mov	r6, r5
 1a                    add	r6, r6
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 22                 ldsp16	r6, [sp+0x8]
 f6 2e                 tst16	r6
 fd 67                 cmov.sge	r4, r7
 fd 4d                 cmov.sge	r1, r5
 12                    add	r4, r6
 f2 20                 add	r4, r0
 f0 08 02              addi.s8	r0, 0x2
 f4 31                 ldsp16	r5, [sp+0xc]
 c9 10                 addi.s8	r5, 0x10
 f4 71                 stsp16	[sp+0xc], r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 b5                 dec16	r5
 f4 41                 stsp16	[sp+0x0], r5
 f4 11                 ldsp16	r5, [sp+0x4]
 c9 f0                 addi.s8	r5, -0x10
 f4 51                 stsp16	[sp+0x4], r5
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f5 11                 cmp	r2, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 df c7 fd              brsge16	-0x239 <L11>
<L24>:
 f0 38 06              stsp16	[sp+0x6], r0
 f4 60                 stsp16	[sp+0x8], r4
 f1 2f                 mov	r7, r3
 f1 1a                 mov	r3, r2
 f1 29                 mov	r6, r1
 f4 08                 ldsp16	r4, [sp+0x2]
 18                    add	r6, r4
 f2 2f                 add	r7, r3
 f4 aa                 inc16	r2
 cb 81                 addi.s8	r7, -0x7f
 cf 80                 cmpi.s8	r7, -0x80
 d2 27                 brult8	0x27 <L25>
 ce 40                 cmpi.s8	r6, 0x40
 d8 23                 bruge8	0x23 <L25>
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 23                 add	r4, r3
 06                    mov	r5, r6
 fa 44                 lsl16i	r5, 0x4
 f1 02                 mov	r0, r2
 f0 06 80 03           ldi16	r2, 0x380
 f9 54                 and	r2, r5
 f2 14                 add	r2, r4
 c0 07                 ldi8	r4, 0x7
 82                    and	r4, r6
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 ed 84 21              ld8u	r4, [r2+1]
 a1                    xor	r4, r5
 ee 84 21              st8	[r2+1], r4
 f1 10                 mov	r2, r0
 f4 08                 ldsp16	r4, [sp+0x2]
<L25>:
 f2 51                 sub	r4, r1
 cf 80                 cmpi.s8	r7, -0x80
 d2 22                 brult8	0x22 <L26>
 cc 40                 cmpi.s8	r4, 0x40
 d8 1e                 bruge8	0x1e <L26>
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 27                 add	r5, r3
 0c                    mov	r7, r4
 fa 64                 lsl16i	r7, 0x4
 f4 7a                 stsp16	[sp+0xe], r6
 c6 80 03              ldi16	r6, 0x380
 8b                    and	r6, r7
 19                    add	r6, r5
 c1 07                 ldi8	r5, 0x7
 84                    and	r5, r4
 c3 01                 ldi8	r7, 0x1
 fa 0d                 shl16v	r7, r5
 ed ac 21              ld8u	r5, [r6+1]
 a7                    xor	r5, r7
 ee ac 21              st8	[r6+1], r5
 f4 3a                 ldsp16	r6, [sp+0xe]
<L26>:
 f0 0f ff              cmpi.s8	r3, -0x1
 d0 4c                 breq8	0x4c <L28>
 f0 30 12              ldsp16	r0, [sp+0x12]
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 05                 add	r0, r5
 c1 7f                 ldi8	r5, 0x7f
 f5 24                 cmp	r5, r0
 d2 21                 brult8	0x21 <L27>
 ce 40                 cmpi.s8	r6, 0x40
 d8 1d                 bruge8	0x1d <L27>
 0e                    mov	r7, r6
 c2 07                 ldi8	r6, 0x7
 8b                    and	r6, r7
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 f4 79                 stsp16	[sp+0xe], r5
 fa 64                 lsl16i	r7, 0x4
 c6 80 03              ldi16	r6, 0x380
 8b                    and	r6, r7
 f4 29                 ldsp16	r5, [sp+0xa]
 19                    add	r6, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f4 3b                 ldsp16	r7, [sp+0xe]
 a7                    xor	r5, r7
 59                    st8	[r6], r5
 c1 7f                 ldi8	r5, 0x7f
<L27>:
 f5 24                 cmp	r5, r0
 d2 1a                 brult8	0x1a <L28>
 cc 40                 cmpi.s8	r4, 0x40
 d8 16                 bruge8	0x16 <L28>
 c2 07                 ldi8	r6, 0x7
 88                    and	r6, r4
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 18                    add	r6, r4
 f4 00                 ldsp16	r4, [sp+0x0]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 a1                    xor	r4, r5
 58                    st8	[r6], r4
<L28>:
 f0 3a 0e              stsp16	[sp+0xe], r2
 f5 11                 cmp	r2, r1
 f0 30 06              ldsp16	r0, [sp+0x6]
 da 09 ff              breq16	-0xf7 <L23>
 f1 01                 mov	r0, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 04                 add	r0, r4
 f4 0b                 ldsp16	r7, [sp+0x2]
 f2 2f                 add	r7, r3
 f4 af                 inc16	r7
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L29>
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 16                 brult8	0x16 <L29>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 c5 80 03              ldi16	r5, 0x380
 f4 32                 ldsp16	r6, [sp+0xc]
 86                    and	r5, r6
 f2 24                 add	r5, r0
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 a8                    xor	r6, r4
 56                    st8	[r5], r6
<L29>:
 f1 20                 mov	r4, r0
 f0 32 12              ldsp16	r2, [sp+0x12]
 f2 41                 sub	r2, r1
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L30>
 c1 7f                 ldi8	r5, 0x7f
 f5 26                 cmp	r5, r2
 d2 16                 brult8	0x16 <L30>
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 c1 01                 ldi8	r5, 0x1
 fa 07                 shl16v	r5, r7
 c6 80 03              ldi16	r6, 0x380
 f4 33                 ldsp16	r7, [sp+0xc]
 8b                    and	r6, r7
 f2 2a                 add	r6, r2
 c7 00 05              ldi16	r7, 0x500
 1b                    add	r6, r7
 4e                    ld8u	r7, [r6]
 ad                    xor	r7, r5
 5b                    st8	[r6], r7
<L30>:
 f0 0f ff              cmpi.s8	r3, -0x1
 f0 30 06              ldsp16	r0, [sp+0x6]
 da ac fe              breq16	-0x154 <L23>
 f4 09                 ldsp16	r5, [sp+0x2]
 f4 02                 ldsp16	r6, [sp+0x0]
 16                    add	r5, r6
 cd 40                 cmpi.s8	r5, 0x40
 d8 20                 bruge8	0x20 <L31>
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 d2 1b                 brult8	0x1b <L31>
 c2 07                 ldi8	r6, 0x7
 89                    and	r6, r5
 c3 01                 ldi8	r7, 0x1
 fa 0e                 shl16v	r7, r6
 f0 3f 10              stsp16	[sp+0x10], r7
 c6 80 03              ldi16	r6, 0x380
 f4 13                 ldsp16	r7, [sp+0x4]
 8b                    and	r6, r7
 18                    add	r6, r4
 c7 00 05              ldi16	r7, 0x500
 1b                    add	r6, r7
 4e                    ld8u	r7, [r6]
 f0 34 10              ldsp16	r4, [sp+0x10]
 ac                    xor	r7, r4
 5b                    st8	[r6], r7
<L31>:
 cd 40                 cmpi.s8	r5, 0x40
 f0 30 06              ldsp16	r0, [sp+0x6]
 dd 7b fe              bruge16	-0x185 <L23>
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 dc 74 fe              brult16	-0x18c <L23>
 c2 07                 ldi8	r6, 0x7
 86                    and	r5, r6
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 c5 80 03              ldi16	r5, 0x380
 f4 13                 ldsp16	r7, [sp+0x4]
 87                    and	r5, r7
 f2 26                 add	r5, r2
 c4 00 05              ldi16	r4, 0x500
 14                    add	r5, r4
 41                    ld8u	r4, [r5]
 a2                    xor	r4, r6
 54                    st8	[r5], r4
 e0 5b fe              jmp16	-421 <L23>
<L32>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc 4f fc              brult16	-0x3b1 <L11>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd 48 fc              bruge16	-0x3b8 <L11>
 c0 07                 ldi8	r4, 0x7
 f4 09                 ldsp16	r5, [sp+0x2]
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 03              ldi16	r4, 0x380
 81                    and	r4, r5
 f2 23                 add	r4, r3
 c5 00 05              ldi16	r5, 0x500
 14                    add	r5, r4
 41                    ld8u	r4, [r5]
 92                    or	r4, r6
 54                    st8	[r5], r4
 e0 2d fc              jmp16	-979 <L11>
<L33>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc 26 fc              brult16	-0x3da <L11>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd 1f fc              bruge16	-0x3e1 <L11>
 c0 07                 ldi8	r4, 0x7
 f4 0a                 ldsp16	r6, [sp+0x2]
 82                    and	r4, r6
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 54                 lsl16i	r6, 0x4
 c5 80 03              ldi16	r5, 0x380
 86                    and	r5, r6
 f2 27                 add	r5, r3
 c6 00 05              ldi16	r6, 0x500
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 84                    and	r5, r4
 59                    st8	[r6], r5
 e0 01 fc              jmp16	-1023 <L11>
<L34>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc fa fb              brult16	-0x406 <L11>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd f3 fb              bruge16	-0x40d <L11>
 c0 07                 ldi8	r4, 0x7
 f4 09                 ldsp16	r5, [sp+0x2]
 81                    and	r4, r5
 c2 01                 ldi8	r6, 0x1
 fa 08                 shl16v	r6, r4
 fa 44                 lsl16i	r5, 0x4
 c4 80 03              ldi16	r4, 0x380
 81                    and	r4, r5
 f2 23                 add	r4, r3
 c5 00 05              ldi16	r5, 0x500
 14                    add	r5, r4
 41                    ld8u	r4, [r5]
 a2                    xor	r4, r6
 54                    st8	[r5], r4
 e0 d8 fb              jmp16	-1064 <L11>
 00                    nop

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
 de f2 01              brslt16	0x1f2 <L17>
 f4 30                 ldsp16	r4, [sp+0xc]
 33                    cmp	r4, r7
 de ec 01              brslt16	0x1ec <L17>
 c3 80                 ldi8	r7, 0x80
 06                    mov	r5, r6
 17                    add	r5, r7
 f4 30                 ldsp16	r4, [sp+0xc]
 31                    cmp	r4, r5
 df e2 01              brsge16	0x1e2 <L17>
 06                    mov	r5, r6
 c9 40                 addi.s8	r5, 0x40
 f0 37 16              ldsp16	r7, [sp+0x16]
 3d                    cmp	r7, r5
 df d8 01              brsge16	0x1d8 <L17>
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
 c6 6a 71              ldi16	r6, 0x716a
 c3 00                 ldi8	r7, 0x0
 f7 6c                 add32	q3, q0
 f0 62 8c              ldp16	r4, [q3]
 08                    mov	r6, r4
 af                    xor	r7, r7
 f0 06 8c 71           ldi16	r2, 0x718c
 f0 03 00              ldi8	r3, 0x0
 f7 67                 add32	q1, q3
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 01                 cmpi.s8	r4, 0x1
 db 97 01              brne16	0x197 <L16>
 f4 30                 ldsp16	r4, [sp+0xc]
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 e0 94 01              jmp16	404 <L17>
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
 d0 13                 breq8	0x13 <L17>
 f1 24                 mov	r5, r0
 15                    add	r5, r5
 f4 9d                 not16	r5
 f2 1d                 add	r3, r5
 f4 a8                 inc16	r0
 f4 29                 ldsp16	r5, [sp+0xa]
 e0 7b fe              jmp16	-389 <L1>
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
 e1 c6 22              call16	__avm_umulhisi3
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 1d 4f              ldsp8u	r5, [sp+0x4f]
 f4 38                 ldsp16	r4, [sp+0xe]
 e1 ba 22              call16	__avm_umulhisi3
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f1 21                 mov	r4, r1
 f0 36 4b              ldsp16	r6, [sp+0x4b]
 f0 1f 4d              ldsp8u	r7, [sp+0x4d]
 f0 3e 14              stsp16	[sp+0x14], r6
 f0 3f 16              stsp16	[sp+0x16], r7
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 de 0b 02              brslt16	0x20b <L11>
 f0 0c 40              cmpi.s8	r0, 0x40
 df 05 02              brsge16	0x205 <L11>
 f0 37 22              ldsp16	r7, [sp+0x22]
 f1 77                 zext8	r7
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 f0 3f 22              stsp16	[sp+0x22], r7
 2b                    sub	r6, r7
 38                    cmp	r6, r4
 df f4 01              brsge16	0x1f4 <L11>
 f1 2a                 mov	r6, r2
 f0 37 20              ldsp16	r7, [sp+0x20]
 2b                    sub	r6, r7
 f5 28                 cmp	r6, r0
 df e9 01              brsge16	0x1e9 <L11>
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
 df b9 01              brsge16	0x1b9 <L11>
 f5 0f                 cmp	r1, r7
 df b4 01              brsge16	0x1b4 <L11>
 f4 48                 stsp16	[sp+0x2], r4
 f2 38                 sub	r1, r0
 c2 f8                 ldi8	r6, 0xf8
 f9 c4                 and	r6, r1
 02                    mov	r4, r6
 f2 20                 add	r4, r0
 33                    cmp	r4, r7
 df a5 01              brsge16	0x1a5 <L11>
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
 df 2c 01              brsge16	0x12c <L11>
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
 d0 17                 breq8	0x17 <L10>
 09                    mov	r6, r5
 f0 3b 0e              stsp16	[sp+0xe], r3
 f1 1f                 mov	r3, r7
 f4 9e                 not16	r6
 f1 2f                 mov	r7, r3
 ed 60 20              ld8u	r3, [r0+0]
 f9 78                 and	r3, r6
 f9 71                 or	r3, r4
 ee 60 20              st8	[r0+0], r3
 f0 33 0e              ldsp16	r3, [sp+0xe]
<L10>:
 f4 22                 ldsp16	r6, [sp+0x8]
 f6 2e                 tst16	r6
 d0 c4                 breq8	-0x3c <L8>
 f4 9d                 not16	r5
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
 d1 b6                 brne8	-0x4a <L9>
 e0 44 ff              jmp16	-188 <L6>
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

<void (anonymous namespace)::line<(unsigned char)1>(int, int, int, int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e6                 adjsp	-0x1a
 f4 5b                 stsp16	[sp+0x6], r7
 f4 49                 stsp16	[sp+0x2], r5
 f4 52                 stsp16	[sp+0x4], r6
 06                    mov	r5, r6
 f4 40                 stsp16	[sp+0x0], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 80 02              brslt16	0x280 <L22>
 f0 02 7f              ldi8	r2, 0x7f
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 14                 cmp	r2, r4
 f8 24                 cset.slt	r4
 f4 01                 ldsp16	r5, [sp+0x0]
 f5 15                 cmp	r2, r5
 f8 25                 cset.slt	r5
 84                    and	r5, r4
 f4 a5                 tst8	r5
 db 6b 02              brne16	0x26b <L22>
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 08                 ldsp16	r4, [sp+0x2]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 61 02              brslt16	0x261 <L22>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d3 07                 brslt8	0x7 <L0>
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 df 54 02              brsge16	0x254 <L22>
<L0>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 04                 mov	r0, r4
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 35                 sub	r0, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 31                    cmp	r4, r5
 fd 06                 cmov.slt	r0, r6
 c6 ff ff              ldi16	r6, 0xffff
 f0 01 01              ldi8	r1, 0x1
 34                    cmp	r5, r4
 02                    mov	r4, r6
 fd 21                 cmov.slt	r4, r1
 f4 70                 stsp16	[sp+0xc], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 03                 ldsp16	r7, [sp+0x0]
 3c                    cmp	r7, r4
 fd 31                 cmov.slt	r6, r1
 f4 7a                 stsp16	[sp+0xe], r6
 08                    mov	r6, r4
 2b                    sub	r6, r7
 07                    mov	r5, r7
 24                    sub	r5, r4
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 f5 28                 cmp	r6, r0
 f0 38 10              stsp16	[sp+0x10], r0
 f4 6a                 stsp16	[sp+0xa], r6
 d8 39                 bruge8	0x39 <L1>
 f1 10                 mov	r2, r0
 f2 30                 sub	r0, r0
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 01                 cmpi.s8	r4, 0x1
 f1 24                 mov	r5, r0
 fd 6c                 cmov.sge	r5, r4
 f0 31 06              ldsp16	r1, [sp+0x6]
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 20                 mov	r4, r0
 fd 61                 cmov.sge	r4, r1
 f0 03 3f              ldi8	r3, 0x3f
 cc 3f                 cmpi.s8	r4, 0x3f
 f1 2f                 mov	r7, r3
 fd 3c                 cmov.slt	r7, r4
 f4 63                 stsp16	[sp+0x8], r7
 cd 3f                 cmpi.s8	r5, 0x3f
 fd 1d                 cmov.slt	r3, r5
 f6 2e                 tst16	r6
 d0 44                 breq8	0x44 <L2>
 f1 0a                 mov	r1, r2
 f4 89                 lsr16.1	r1
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 1c                 cmp	r3, r4
 d1 70                 brne8	0x70 <L4>
 f0 32 00              ldsp16	r2, [sp+0x0]
 e0 a0 00              jmp16	160 <L5>
<L1>:
 f2 39                 sub	r1, r1
 f4 01                 ldsp16	r5, [sp+0x0]
 cd 01                 cmpi.s8	r5, 0x1
 f1 21                 mov	r4, r1
 fd 65                 cmov.sge	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 cd 01                 cmpi.s8	r5, 0x1
 f1 29                 mov	r6, r1
 fd 75                 cmov.sge	r6, r5
 ce 7f                 cmpi.s8	r6, 0x7f
 f1 26                 mov	r5, r2
 fd 2e                 cmov.slt	r5, r6
 f4 61                 stsp16	[sp+0x8], r5
 cc 7f                 cmpi.s8	r4, 0x7f
 fd 14                 cmov.slt	r2, r4
 f6 28                 tst16	r0
 d0 2e                 breq8	0x2e <L3>
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f1 2b                 mov	r6, r3
 f4 8e                 lsr16.1	r6
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 14                 cmp	r2, r4
 d1 7e                 brne8	0x7e <L6>
 f4 0b                 ldsp16	r7, [sp+0x2]
 e0 b1 00              jmp16	177 <L7>
<L2>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 fd 2b                 cmov.slt	r5, r3
 f1 2f                 mov	r7, r3
 2c                    sub	r7, r4
 f2 53                 sub	r4, r3
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f4 00                 ldsp16	r4, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 e0 97 01              jmp16	407 <L21>
<L3>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 01                 ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 f4 21                 ldsp16	r5, [sp+0x8]
 01                    mov	r4, r5
 fd 22                 cmov.slt	r4, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f2 56                 sub	r5, r2
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f4 09                 ldsp16	r5, [sp+0x2]
 e0 7b 01              jmp16	379 <L20>
<L4>:
 f4 08                 ldsp16	r4, [sp+0x2]
 08                    mov	r6, r4
 f2 5b                 sub	r6, r3
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 f4 1b                 ldsp16	r7, [sp+0x6]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 02                    mov	r4, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 e1 03 1f              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 18              leasp	r6, 0x18
 f4 42                 stsp16	[sp+0x0], r6
 f1 29                 mov	r6, r1
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 7c 1f              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f1 10                 mov	r2, r0
 f2 44                 sub	r2, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 02                 ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 fd 14                 cmov.slt	r2, r4
 f2 16                 add	r2, r6
 f0 31 16              ldsp16	r1, [sp+0x16]
<L5>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 1c                 cmp	r3, r4
 d1 4a                 brne8	0x4a <L8>
 f1 23                 mov	r4, r3
 e0 02 01              jmp16	258 <L17>
<L6>:
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 06                 mov	r0, r6
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f1 22                 mov	r4, r2
 23                    sub	r4, r7
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 06                    mov	r5, r6
 e1 bd 1e              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 14              leasp	r6, 0x14
 f4 42                 stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 36 1f              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f1 2d                 mov	r7, r1
 2e                    sub	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 fd 3e                 cmov.slt	r7, r6
 1d                    add	r7, r5
 f0 36 12              ldsp16	r6, [sp+0x12]
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 14                 cmp	r2, r4
 d1 60                 brne8	0x60 <L12>
 f1 1a                 mov	r3, r2
 e0 dc 00              jmp16	220 <L19>
<L8>:
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 28                 ldsp16	r4, [sp+0xa]
 24                    sub	r5, r4
 f2 33                 sub	r0, r3
 f0 3b 00              stsp16	[sp+0x0], r3
 f0 3d 10              stsp16	[sp+0x10], r5
 f5 0d                 cmp	r1, r5
 d8 13                 bruge8	0x13 <L11>
<L9>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 0c                 add	r1, r4
<L10>:
 f2 36                 sub	r0, r6
 f2 1e                 add	r3, r6
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 23                 cmp	r4, r3
 da 97 00              breq16	0x97 <L16>
 f5 0d                 cmp	r1, r5
 d2 ed                 brult8	-0x13 <L9>
<L11>:
 f4 00                 ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 f2 2c                 add	r7, r0
 f0 3a 04              stsp16	[sp+0x4], r2
 f1 13                 mov	r2, r3
 f2 44                 sub	r2, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 0a                 ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 fd 3a                 cmov.slt	r7, r2
 f0 32 04              ldsp16	r2, [sp+0x4]
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 32                 ldsp16	r6, [sp+0xc]
 f2 3d                 sub	r1, r5
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 14                 add	r2, r4
 02                    mov	r4, r6
 f2 23                 add	r4, r3
 f4 40                 stsp16	[sp+0x0], r4
 d4 bb                 jmp8	-0x45 <L10>
<L12>:
 f4 4b                 stsp16	[sp+0x2], r7
 f0 30 10              ldsp16	r0, [sp+0x10]
 f4 2b                 ldsp16	r7, [sp+0xa]
 f2 5c                 sub	r7, r0
 f2 3a                 sub	r1, r2
 f1 1a                 mov	r3, r2
 f4 6b                 stsp16	[sp+0xa], r7
 3b                    cmp	r6, r7
 d8 0f                 bruge8	0xf <L15>
<L13>:
 f2 28                 add	r6, r0
<L14>:
 f2 3d                 sub	r1, r5
 f2 15                 add	r2, r5
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 22                 cmp	r4, r2
 d0 5e                 breq8	0x5e <L18>
 3b                    cmp	r6, r7
 d2 f1                 brult8	-0xf <L13>
<L15>:
 f1 06                 mov	r0, r6
 f1 2b                 mov	r6, r3
 f2 29                 add	r6, r1
 f1 2e                 mov	r7, r2
 f2 5f                 sub	r7, r3
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 00                 ldsp16	r4, [sp+0x0]
 31                    cmp	r4, r5
 fd 37                 cmov.slt	r6, r7
 f1 22                 mov	r4, r2
 fd 23                 cmov.slt	r4, r3
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f0 33 02              ldsp16	r3, [sp+0x2]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 f4 2b                 ldsp16	r7, [sp+0xa]
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 37                 sub	r0, r7
 f4 32                 ldsp16	r6, [sp+0xc]
 f2 1e                 add	r3, r6
 f1 28                 mov	r6, r0
 f1 04                 mov	r0, r4
 f0 3b 02              stsp16	[sp+0x2], r3
 f1 1d                 mov	r3, r5
 f2 1a                 add	r3, r2
 d4 b7                 jmp8	-0x49 <L14>
<L16>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 f4 00                 ldsp16	r4, [sp+0x0]
<L17>:
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 0a                 ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 0c                    mov	r7, r4
 f2 5f                 sub	r7, r3
 f2 4c                 sub	r3, r4
 fd 3b                 cmov.slt	r7, r3
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d4 1e                 jmp8	0x1e <L21>
<L18>:
 f0 32 08              ldsp16	r2, [sp+0x8]
 f4 0b                 ldsp16	r7, [sp+0x2]
<L19>:
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 02                 ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 f1 26                 mov	r5, r2
 fd 2b                 cmov.slt	r5, r3
 f1 2b                 mov	r6, r3
 f2 5a                 sub	r6, r2
 f2 43                 sub	r2, r3
 fd 32                 cmov.slt	r6, r2
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 01                    mov	r4, r5
 07                    mov	r5, r7
<L20>:
 c3 01                 ldi8	r7, 0x1
<L21>:
 d7 27                 sys	draw_filled_rect_white
<L22>:
 d6 1a                 adjsp	0x1a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<void (anonymous namespace)::line<(unsigned char)0>(int, int, int, int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e6                 adjsp	-0x1a
 f4 5b                 stsp16	[sp+0x6], r7
 f4 49                 stsp16	[sp+0x2], r5
 f4 52                 stsp16	[sp+0x4], r6
 06                    mov	r5, r6
 f4 40                 stsp16	[sp+0x0], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 80 02              brslt16	0x280 <L22>
 f0 02 7f              ldi8	r2, 0x7f
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 14                 cmp	r2, r4
 f8 24                 cset.slt	r4
 f4 01                 ldsp16	r5, [sp+0x0]
 f5 15                 cmp	r2, r5
 f8 25                 cset.slt	r5
 84                    and	r5, r4
 f4 a5                 tst8	r5
 db 6b 02              brne16	0x26b <L22>
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 08                 ldsp16	r4, [sp+0x2]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 61 02              brslt16	0x261 <L22>
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d3 07                 brslt8	0x7 <L0>
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 df 54 02              brsge16	0x254 <L22>
<L0>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 04                 mov	r0, r4
 f4 09                 ldsp16	r5, [sp+0x2]
 f2 35                 sub	r0, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 31                    cmp	r4, r5
 fd 06                 cmov.slt	r0, r6
 c6 ff ff              ldi16	r6, 0xffff
 f0 01 01              ldi8	r1, 0x1
 34                    cmp	r5, r4
 02                    mov	r4, r6
 fd 21                 cmov.slt	r4, r1
 f4 70                 stsp16	[sp+0xc], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 03                 ldsp16	r7, [sp+0x0]
 3c                    cmp	r7, r4
 fd 31                 cmov.slt	r6, r1
 f4 7a                 stsp16	[sp+0xe], r6
 08                    mov	r6, r4
 2b                    sub	r6, r7
 07                    mov	r5, r7
 24                    sub	r5, r4
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 f5 28                 cmp	r6, r0
 f0 38 10              stsp16	[sp+0x10], r0
 f4 6a                 stsp16	[sp+0xa], r6
 d8 39                 bruge8	0x39 <L1>
 f1 10                 mov	r2, r0
 f2 30                 sub	r0, r0
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 01                 cmpi.s8	r4, 0x1
 f1 24                 mov	r5, r0
 fd 6c                 cmov.sge	r5, r4
 f0 31 06              ldsp16	r1, [sp+0x6]
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 20                 mov	r4, r0
 fd 61                 cmov.sge	r4, r1
 f0 03 3f              ldi8	r3, 0x3f
 cc 3f                 cmpi.s8	r4, 0x3f
 f1 2f                 mov	r7, r3
 fd 3c                 cmov.slt	r7, r4
 f4 63                 stsp16	[sp+0x8], r7
 cd 3f                 cmpi.s8	r5, 0x3f
 fd 1d                 cmov.slt	r3, r5
 f6 2e                 tst16	r6
 d0 44                 breq8	0x44 <L2>
 f1 0a                 mov	r1, r2
 f4 89                 lsr16.1	r1
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 1c                 cmp	r3, r4
 d1 70                 brne8	0x70 <L4>
 f0 32 00              ldsp16	r2, [sp+0x0]
 e0 a0 00              jmp16	160 <L5>
<L1>:
 f2 39                 sub	r1, r1
 f4 01                 ldsp16	r5, [sp+0x0]
 cd 01                 cmpi.s8	r5, 0x1
 f1 21                 mov	r4, r1
 fd 65                 cmov.sge	r4, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 cd 01                 cmpi.s8	r5, 0x1
 f1 29                 mov	r6, r1
 fd 75                 cmov.sge	r6, r5
 ce 7f                 cmpi.s8	r6, 0x7f
 f1 26                 mov	r5, r2
 fd 2e                 cmov.slt	r5, r6
 f4 61                 stsp16	[sp+0x8], r5
 cc 7f                 cmpi.s8	r4, 0x7f
 fd 14                 cmov.slt	r2, r4
 f6 28                 tst16	r0
 d0 2e                 breq8	0x2e <L3>
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f1 2b                 mov	r6, r3
 f4 8e                 lsr16.1	r6
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 14                 cmp	r2, r4
 d1 7e                 brne8	0x7e <L6>
 f4 0b                 ldsp16	r7, [sp+0x2]
 e0 b1 00              jmp16	177 <L7>
<L2>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 fd 2b                 cmov.slt	r5, r3
 f1 2f                 mov	r7, r3
 2c                    sub	r7, r4
 f2 53                 sub	r4, r3
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f4 00                 ldsp16	r4, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 e0 97 01              jmp16	407 <L21>
<L3>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 01                 ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 f4 21                 ldsp16	r5, [sp+0x8]
 01                    mov	r4, r5
 fd 22                 cmov.slt	r4, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f2 56                 sub	r5, r2
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f4 09                 ldsp16	r5, [sp+0x2]
 e0 7b 01              jmp16	379 <L20>
<L4>:
 f4 08                 ldsp16	r4, [sp+0x2]
 08                    mov	r6, r4
 f2 5b                 sub	r6, r3
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 f4 1b                 ldsp16	r7, [sp+0x6]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 02                    mov	r4, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 e1 67 1c              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 18              leasp	r6, 0x18
 f4 42                 stsp16	[sp+0x0], r6
 f1 29                 mov	r6, r1
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 e0 1c              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f1 10                 mov	r2, r0
 f2 44                 sub	r2, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 02                 ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 fd 14                 cmov.slt	r2, r4
 f2 16                 add	r2, r6
 f0 31 16              ldsp16	r1, [sp+0x16]
<L5>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 1c                 cmp	r3, r4
 d1 4a                 brne8	0x4a <L8>
 f1 23                 mov	r4, r3
 e0 02 01              jmp16	258 <L17>
<L6>:
 f4 03                 ldsp16	r7, [sp+0x0]
 f1 06                 mov	r0, r6
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f1 22                 mov	r4, r2
 23                    sub	r4, r7
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 06                    mov	r5, r6
 e1 21 1c              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 14              leasp	r6, 0x14
 f4 42                 stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 9a 1c              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f1 2d                 mov	r7, r1
 2e                    sub	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 09                 ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 fd 3e                 cmov.slt	r7, r6
 1d                    add	r7, r5
 f0 36 12              ldsp16	r6, [sp+0x12]
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 14                 cmp	r2, r4
 d1 60                 brne8	0x60 <L12>
 f1 1a                 mov	r3, r2
 e0 dc 00              jmp16	220 <L19>
<L8>:
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 28                 ldsp16	r4, [sp+0xa]
 24                    sub	r5, r4
 f2 33                 sub	r0, r3
 f0 3b 00              stsp16	[sp+0x0], r3
 f0 3d 10              stsp16	[sp+0x10], r5
 f5 0d                 cmp	r1, r5
 d8 13                 bruge8	0x13 <L11>
<L9>:
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 0c                 add	r1, r4
<L10>:
 f2 36                 sub	r0, r6
 f2 1e                 add	r3, r6
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 23                 cmp	r4, r3
 da 97 00              breq16	0x97 <L16>
 f5 0d                 cmp	r1, r5
 d2 ed                 brult8	-0x13 <L9>
<L11>:
 f4 00                 ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 f2 2c                 add	r7, r0
 f0 3a 04              stsp16	[sp+0x4], r2
 f1 13                 mov	r2, r3
 f2 44                 sub	r2, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 0a                 ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 fd 3a                 cmov.slt	r7, r2
 f0 32 04              ldsp16	r2, [sp+0x4]
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 32                 ldsp16	r6, [sp+0xc]
 f2 3d                 sub	r1, r5
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 14                 add	r2, r4
 02                    mov	r4, r6
 f2 23                 add	r4, r3
 f4 40                 stsp16	[sp+0x0], r4
 d4 bb                 jmp8	-0x45 <L10>
<L12>:
 f4 4b                 stsp16	[sp+0x2], r7
 f0 30 10              ldsp16	r0, [sp+0x10]
 f4 2b                 ldsp16	r7, [sp+0xa]
 f2 5c                 sub	r7, r0
 f2 3a                 sub	r1, r2
 f1 1a                 mov	r3, r2
 f4 6b                 stsp16	[sp+0xa], r7
 3b                    cmp	r6, r7
 d8 0f                 bruge8	0xf <L15>
<L13>:
 f2 28                 add	r6, r0
<L14>:
 f2 3d                 sub	r1, r5
 f2 15                 add	r2, r5
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 22                 cmp	r4, r2
 d0 5e                 breq8	0x5e <L18>
 3b                    cmp	r6, r7
 d2 f1                 brult8	-0xf <L13>
<L15>:
 f1 06                 mov	r0, r6
 f1 2b                 mov	r6, r3
 f2 29                 add	r6, r1
 f1 2e                 mov	r7, r2
 f2 5f                 sub	r7, r3
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 00                 ldsp16	r4, [sp+0x0]
 31                    cmp	r4, r5
 fd 37                 cmov.slt	r6, r7
 f1 22                 mov	r4, r2
 fd 23                 cmov.slt	r4, r3
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 f0 33 02              ldsp16	r3, [sp+0x2]
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 2b                 ldsp16	r7, [sp+0xa]
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 37                 sub	r0, r7
 f4 32                 ldsp16	r6, [sp+0xc]
 f2 1e                 add	r3, r6
 f1 28                 mov	r6, r0
 f1 04                 mov	r0, r4
 f0 3b 02              stsp16	[sp+0x2], r3
 f1 1d                 mov	r3, r5
 f2 1a                 add	r3, r2
 d4 b7                 jmp8	-0x49 <L14>
<L16>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 f4 00                 ldsp16	r4, [sp+0x0]
<L17>:
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 0a                 ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 0c                    mov	r7, r4
 f2 5f                 sub	r7, r3
 f2 4c                 sub	r3, r4
 fd 3b                 cmov.slt	r7, r3
 f4 af                 inc16	r7
 f1 77                 zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d4 1e                 jmp8	0x1e <L21>
<L18>:
 f0 32 08              ldsp16	r2, [sp+0x8]
 f4 0b                 ldsp16	r7, [sp+0x2]
<L19>:
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 02                 ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 f1 26                 mov	r5, r2
 fd 2b                 cmov.slt	r5, r3
 f1 2b                 mov	r6, r3
 f2 5a                 sub	r6, r2
 f2 43                 sub	r2, r3
 fd 32                 cmov.slt	r6, r2
 f4 ae                 inc16	r6
 f1 76                 zext8	r6
 01                    mov	r4, r5
 07                    mov	r5, r7
<L20>:
 c3 01                 ldi8	r7, 0x1
<L21>:
 d7 28                 sys	draw_filled_rect_black
<L22>:
 d6 1a                 adjsp	0x1a
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<void (anonymous namespace)::line<(unsigned char)2>(int, int, int, int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 de                 adjsp	-0x22
 f4 4b                 stsp16	[sp+0x2], r7
 f4 41                 stsp16	[sp+0x0], r5
 f4 5a                 stsp16	[sp+0x6], r6
 06                    mov	r5, r6
 f4 50                 stsp16	[sp+0x4], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 d3 29                 brslt8	0x29 <L0>
 f0 00 7f              ldi8	r0, 0x7f
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 04                 cmp	r0, r4
 f8 25                 cset.slt	r5
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 04                 cmp	r0, r4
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
 d6 22                 adjsp	0x22
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L1>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f1 14                 mov	r2, r4
 f4 01                 ldsp16	r5, [sp+0x0]
 f2 45                 sub	r2, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 31                    cmp	r4, r5
 fd 16                 cmov.slt	r2, r6
 c7 ff ff              ldi16	r7, 0xffff
 f0 01 01              ldi8	r1, 0x1
 34                    cmp	r5, r4
 03                    mov	r4, r7
 fd 21                 cmov.slt	r4, r1
 f4 70                 stsp16	[sp+0xc], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 1a                 ldsp16	r6, [sp+0x6]
 32                    cmp	r4, r6
 fd 39                 cmov.slt	r7, r1
 f4 6b                 stsp16	[sp+0xa], r7
 06                    mov	r5, r6
 24                    sub	r5, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 38                    cmp	r6, r4
 fd 2f                 cmov.slt	r5, r7
 f5 26                 cmp	r5, r2
 f0 3d 14              stsp16	[sp+0x14], r5
 aa                    xor	r6, r6
 dd e2 00              bruge16	0xe2 <L8>
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 01                 cmpi.s8	r4, 0x1
 0e                    mov	r7, r6
 fd 7c                 cmov.sge	r7, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 cc 01                 cmpi.s8	r4, 0x1
 fd 74                 cmov.sge	r6, r4
 c0 3f                 ldi8	r4, 0x3f
 ce 3f                 cmpi.s8	r6, 0x3f
 f1 0c                 mov	r1, r4
 fd 0e                 cmov.slt	r1, r6
 08                    mov	r6, r4
 cf 3f                 cmpi.s8	r7, 0x3f
 fd 37                 cmov.slt	r6, r7
 f6 2d                 tst16	r5
 da fc 00              breq16	0xfc <L9>
 f1 1a                 mov	r3, r2
 f4 8b                 lsr16.1	r3
 f4 00                 ldsp16	r4, [sp+0x0]
 38                    cmp	r6, r4
 f0 39 08              stsp16	[sp+0x8], r1
 f0 3e 12              stsp16	[sp+0x12], r6
 db ef 01              brne16	0x1ef <L15>
 f4 13                 ldsp16	r7, [sp+0x4]
 f5 29                 cmp	r6, r1
 da 28 02              breq16	0x228 <L16>
<L2>:
 02                    mov	r4, r6
 f0 36 14              ldsp16	r6, [sp+0x14]
 f2 46                 sub	r2, r6
 f1 0c                 mov	r1, r4
 f0 3a 16              stsp16	[sp+0x16], r2
 d4 0b                 jmp8	0xb <L5>
<L3>:
 f2 1e                 add	r3, r6
<L4>:
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 0c                 cmp	r1, r4
 f1 21                 mov	r4, r1
 da 14 02              breq16	0x214 <L17>
<L5>:
 f5 1a                 cmp	r3, r2
 f4 31                 ldsp16	r5, [sp+0xc]
 f2 0d                 add	r1, r5
 d2 ed                 brult8	-0x13 <L3>
 f0 3b 06              stsp16	[sp+0x6], r3
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 0a                 ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 f1 14                 mov	r2, r4
 f0 36 12              ldsp16	r6, [sp+0x12]
 fd 16                 cmov.slt	r2, r6
 f4 53                 stsp16	[sp+0x4], r7
 f5 07                 cmp	r0, r7
 d2 5e                 brult8	0x5e <L7>
 f0 0e 40              cmpi.s8	r2, 0x40
 d9 59                 brsge8	0x59 <L7>
 06                    mov	r5, r6
 24                    sub	r5, r4
 22                    sub	r4, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 fd 2c                 cmov.slt	r5, r4
 f4 ad                 inc16	r5
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f5 22                 cmp	r4, r2
 d9 45                 brsge8	0x45 <L7>
 f0 0e 01              cmpi.s8	r2, 0x1
 aa                    xor	r6, r6
 fd 72                 cmov.sge	r6, r2
 f2 26                 add	r5, r2
 cd 40                 cmpi.s8	r5, 0x40
 f0 00 40              ldi8	r0, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 28                 cmp	r6, r0
 d9 32                 brsge8	0x32 <L7>
 f0 33 04              ldsp16	r3, [sp+0x4]
 c4 00 05              ldi16	r4, 0x500
 f2 1c                 add	r3, r4
<L6>:
 c0 07                 ldi8	r4, 0x7
 06                    mov	r5, r6
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 24                 cmp	r5, r0
 f1 10                 mov	r2, r0
 fd 15                 cmov.slt	r2, r5
 f1 2e                 mov	r7, r2
 2e                    sub	r7, r6
 c4 ff ff              ldi16	r4, 0xffff
 fa 03                 shl16v	r4, r7
 f4 9c                 not16	r4
 c3 07                 ldi8	r7, 0x7
 8e                    and	r7, r6
 fa 03                 shl16v	r4, r7
 fa 54                 lsl16i	r6, 0x4
 c7 80 0f              ldi16	r7, 0xf80
 8e                    and	r7, r6
 f2 2f                 add	r7, r3
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 5e                    st8	[r7], r6
 f1 2a                 mov	r6, r2
 d3 d6                 brslt8	-0x2a <L6>
<L7>:
 f0 32 16              ldsp16	r2, [sp+0x16]
 f0 33 06              ldsp16	r3, [sp+0x6]
 f2 4a                 sub	r3, r2
 f4 28                 ldsp16	r4, [sp+0xa]
 f4 13                 ldsp16	r7, [sp+0x4]
 1c                    add	r7, r4
 f0 39 12              stsp16	[sp+0x12], r1
 f0 00 7f              ldi8	r0, 0x7f
 f0 36 14              ldsp16	r6, [sp+0x14]
 e0 63 ff              jmp16	-157 <L4>
<L8>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 01                 cmpi.s8	r4, 0x1
 0e                    mov	r7, r6
 fd 7c                 cmov.sge	r7, r4
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 fd 74                 cmov.sge	r6, r4
 ce 7f                 cmpi.s8	r6, 0x7f
 f1 18                 mov	r3, r0
 fd 1e                 cmov.slt	r3, r6
 cf 7f                 cmpi.s8	r7, 0x7f
 f1 08                 mov	r1, r0
 fd 0f                 cmov.slt	r1, r7
 f6 2a                 tst16	r2
 da 92 00              breq16	0x92 <L11>
 f0 3b 1c              stsp16	[sp+0x1c], r3
 f1 05                 mov	r0, r5
 f4 88                 lsr16.1	r0
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 0c                 cmp	r1, r4
 f1 1d                 mov	r3, r5
 f0 3a 16              stsp16	[sp+0x16], r2
 db c8 01              brne16	0x1c8 <L20>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f1 2c                 mov	r7, r0
 e0 f6 01              jmp16	502 <L21>
<L9>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 f1 11                 mov	r2, r1
 02                    mov	r4, r6
 f1 29                 mov	r6, r1
 04                    mov	r5, r4
 fd 34                 cmov.slt	r6, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 04                 cmp	r0, r4
 dc 98 fe              brult16	-0x168 <L0>
 01                    mov	r4, r5
 f1 02                 mov	r0, r2
 f2 50                 sub	r4, r0
 f2 35                 sub	r0, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 37                    cmp	r5, r7
 fd 20                 cmov.slt	r4, r0
 f4 ac                 inc16	r4
 f1 74                 zext8	r4
 a5                    xor	r5, r5
 24                    sub	r5, r4
 36                    cmp	r5, r6
 df 80 fe              brsge16	-0x180 <L0>
 04                    mov	r5, r4
 16                    add	r5, r6
 f0 00 40              ldi8	r0, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fc 05                 cmov.ult	r0, r5
 f4 a4                 tst8	r4
 da 72 fe              breq16	-0x18e <L0>
 c5 00 05              ldi16	r5, 0x500
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f4 50                 stsp16	[sp+0x4], r4
<L10>:
 06                    mov	r5, r6
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f4 41                 stsp16	[sp+0x0], r5
 f5 24                 cmp	r5, r0
 f1 08                 mov	r1, r0
 fd 0d                 cmov.slt	r1, r5
 f1 21                 mov	r4, r1
 22                    sub	r4, r6
 c5 ff ff              ldi16	r5, 0xffff
 0d                    mov	r7, r5
 fa 04                 shl16v	r5, r4
 a7                    xor	r5, r7
 02                    mov	r4, r6
 c3 07                 ldi8	r7, 0x7
 83                    and	r4, r7
 fa 04                 shl16v	r5, r4
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 82                    and	r4, r6
 f4 12                 ldsp16	r6, [sp+0x4]
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 a9                    xor	r6, r5
 52                    st8	[r4], r6
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 20                 cmp	r4, r0
 f1 29                 mov	r6, r1
 d3 ce                 brslt8	-0x32 <L10>
 e0 35 fe              jmp16	-459 <L0>
<L11>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 f1 23                 mov	r4, r3
 fd 21                 cmov.slt	r4, r1
 08                    mov	r6, r4
 f4 00                 ldsp16	r4, [sp+0x0]
 cc 40                 cmpi.s8	r4, 0x40
 df 24 fe              brsge16	-0x1dc <L0>
 f1 01                 mov	r0, r1
 f2 33                 sub	r0, r3
 f2 49                 sub	r3, r1
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 fd 03                 cmov.slt	r0, r3
 f4 00                 ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 de 10 fe              brslt16	-0x1f0 <L0>
 f4 a8                 inc16	r0
 f1 70                 zext8	r0
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 32                    cmp	r4, r6
 df 05 fe              brsge16	-0x1fb <L0>
 f1 20                 mov	r4, r0
 12                    add	r4, r6
 c1 80                 ldi8	r5, 0x80
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 c4 00 05              ldi16	r4, 0x500
 12                    add	r4, r6
 f4 50                 stsp16	[sp+0x4], r4
 29                    sub	r6, r5
 f1 0e                 mov	r1, r6
 f0 02 07              ldi8	r2, 0x7
 f4 01                 ldsp16	r5, [sp+0x0]
 d4 08                 jmp8	0x8 <L13>
<L12>:
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 08                 ldsp16	r4, [sp+0x2]
 32                    cmp	r4, r6
 df e5 fd              brsge16	-0x21b <L0>
<L13>:
 09                    mov	r6, r5
 0e                    mov	r7, r6
 f9 e9                 or	r7, r2
 f4 01                 ldsp16	r5, [sp+0x0]
 3d                    cmp	r7, r5
 f4 4b                 stsp16	[sp+0x2], r7
 fd 2f                 cmov.slt	r5, r7
 f4 ad                 inc16	r5
 f4 a0                 tst8	r0
 d0 e7                 breq8	-0x19 <L12>
 01                    mov	r4, r5
 22                    sub	r4, r6
 c7 ff ff              ldi16	r7, 0xffff
 fa 0c                 shl16v	r7, r4
 f4 9f                 not16	r7
 02                    mov	r4, r6
 f9 88                 and	r4, r2
 fa 0c                 shl16v	r7, r4
 fa 54                 lsl16i	r6, 0x4
 f0 07 80 0f           ldi16	r3, 0xf80
 f9 78                 and	r3, r6
 f4 10                 ldsp16	r4, [sp+0x4]
 f2 1c                 add	r3, r4
 f1 29                 mov	r6, r1
<L14>:
 ed 86 20              ld8u	r4, [r3+0]
 a3                    xor	r4, r7
 f0 6d 87              st8	[r3+], r4
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 f3                 brne8	-0xd <L14>
 d4 bc                 jmp8	-0x44 <L12>
<L15>:
 f4 00                 ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 7b                 stsp16	[sp+0xe], r7
 0e                    mov	r7, r6
 2c                    sub	r7, r4
 f4 0a                 ldsp16	r6, [sp+0x2]
 32                    cmp	r4, r6
 f4 38                 ldsp16	r4, [sp+0xe]
 fd 27                 cmov.slt	r4, r7
 f0 31 04              ldsp16	r1, [sp+0x4]
 e1 4b 18              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 20              leasp	r6, 0x20
 f4 42                 stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 c4 18              call16	__avm_udivmodsi4
 f0 36 14              ldsp16	r6, [sp+0x14]
 d6 02                 adjsp	0x2
 af                    xor	r7, r7
 2c                    sub	r7, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 0d                 cmp	r1, r5
 fd 3c                 cmov.slt	r7, r4
 f2 2d                 add	r7, r1
 f0 31 08              ldsp16	r1, [sp+0x8]
 f0 33 1e              ldsp16	r3, [sp+0x1e]
 f5 29                 cmp	r6, r1
 db d8 fd              brne16	-0x228 <L2>
<L16>:
 f1 0e                 mov	r1, r6
 d4 06                 jmp8	0x6 <L18>
<L17>:
 f0 31 08              ldsp16	r1, [sp+0x8]
 f0 36 12              ldsp16	r6, [sp+0x12]
<L18>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f4 09                 ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 f1 11                 mov	r2, r1
 f1 21                 mov	r4, r1
 06                    mov	r5, r6
 fd 26                 cmov.slt	r4, r6
 f5 07                 cmp	r0, r7
 f1 0f                 mov	r1, r7
 dc 4c fd              brult16	-0x2b4 <L0>
 cc 40                 cmpi.s8	r4, 0x40
 df 47 fd              brsge16	-0x2b9 <L0>
 f2 56                 sub	r5, r2
 f2 46                 sub	r2, r6
 f4 02                 ldsp16	r6, [sp+0x0]
 f4 0b                 ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 af                    xor	r7, r7
 fd 2a                 cmov.slt	r5, r2
 f4 ad                 inc16	r5
 f1 75                 zext8	r5
 0b                    mov	r6, r7
 29                    sub	r6, r5
 38                    cmp	r6, r4
 c2 40                 ldi8	r6, 0x40
 df 2f fd              brsge16	-0x2d1 <L0>
 cc 01                 cmpi.s8	r4, 0x1
 fd 7c                 cmov.sge	r7, r4
 14                    add	r5, r4
 cd 40                 cmpi.s8	r5, 0x40
 fd 35                 cmov.slt	r6, r5
 3e                    cmp	r7, r6
 df 22 fd              brsge16	-0x2de <L0>
 c4 00 05              ldi16	r4, 0x500
 f2 0c                 add	r1, r4
<L19>:
 c1 07                 ldi8	r5, 0x7
 03                    mov	r4, r7
 91                    or	r4, r5
 f4 ac                 inc16	r4
 32                    cmp	r4, r6
 f1 06                 mov	r0, r6
 fd 04                 cmov.slt	r0, r4
 f1 24                 mov	r5, r0
 27                    sub	r5, r7
 f1 16                 mov	r2, r6
 c6 ff ff              ldi16	r6, 0xffff
 fa 09                 shl16v	r6, r5
 f4 9e                 not16	r6
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 fa 09                 shl16v	r6, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 0f              ldi16	r5, 0xf80
 87                    and	r5, r7
 f2 25                 add	r5, r1
 4d                    ld8u	r7, [r5]
 ae                    xor	r7, r6
 f1 2a                 mov	r6, r2
 57                    st8	[r5], r7
 32                    cmp	r4, r6
 f1 2c                 mov	r7, r0
 d3 d2                 brslt8	-0x2e <L19>
 e0 ec fc              jmp16	-788 <L0>
<L20>:
 f4 10                 ldsp16	r4, [sp+0x4]
 04                    mov	r5, r4
 f2 55                 sub	r5, r1
 f1 2d                 mov	r7, r1
 2c                    sub	r7, r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 32                    cmp	r4, r6
 fd 2f                 cmov.slt	r5, r7
 f1 22                 mov	r4, r2
 e1 91 17              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 1a              leasp	r6, 0x1a
 f4 42                 stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 0a 18              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f2 42                 sub	r2, r2
 f2 46                 sub	r2, r6
 f4 08                 ldsp16	r4, [sp+0x2]
 f4 01                 ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 fd 16                 cmov.slt	r2, r6
 f2 15                 add	r2, r5
 f0 37 18              ldsp16	r7, [sp+0x18]
<L21>:
 f0 30 1c              ldsp16	r0, [sp+0x1c]
 f5 08                 cmp	r1, r0
 d1 07                 brne8	0x7 <L22>
 f1 01                 mov	r0, r1
 c2 7f                 ldi8	r6, 0x7f
 e0 d8 00              jmp16	216 <L30>
<L22>:
 f0 34 16              ldsp16	r4, [sp+0x16]
 f0 33 14              ldsp16	r3, [sp+0x14]
 f2 4c                 sub	r3, r4
 f1 21                 mov	r4, r1
 08                    mov	r6, r4
 f0 3b 14              stsp16	[sp+0x14], r3
 d4 0a                 jmp8	0xa <L24>
<L23>:
 f0 34 16              ldsp16	r4, [sp+0x16]
 1c                    add	r7, r4
 f5 28                 cmp	r6, r0
 02                    mov	r4, r6
 da bc 00              breq16	0xbc <L29>
<L24>:
 f5 2f                 cmp	r7, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 19                    add	r6, r5
 d2 ef                 brult8	-0x11 <L23>
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 7b                 stsp16	[sp+0xe], r7
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 1a                 ldsp16	r6, [sp+0x6]
 36                    cmp	r5, r6
 f1 1c                 mov	r3, r4
 fd 19                 cmov.slt	r3, r1
 f0 0e 40              cmpi.s8	r2, 0x40
 df 88 00              brsge16	0x88 <L28>
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 de 81 00              brslt16	0x81 <L28>
 f1 25                 mov	r5, r1
 24                    sub	r5, r4
 f2 51                 sub	r4, r1
 f4 13                 ldsp16	r7, [sp+0x4]
 f4 1a                 ldsp16	r6, [sp+0x6]
 3e                    cmp	r7, r6
 fd 2c                 cmov.slt	r5, r4
 f6 2a                 tst16	r2
 d3 71                 brslt8	0x71 <L28>
 f4 ad                 inc16	r5
 f1 75                 zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f5 23                 cmp	r4, r3
 d9 67                 brsge8	0x67 <L28>
 f2 27                 add	r5, r3
 f0 00 80              ldi8	r0, 0x80
 f5 24                 cmp	r5, r0
 fd 05                 cmov.slt	r0, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 f2 39                 sub	r1, r1
 fd 4b                 cmov.sge	r1, r3
 f1 25                 mov	r5, r1
 c4 00 05              ldi16	r4, 0x500
 14                    add	r5, r4
 f4 61                 stsp16	[sp+0x8], r5
 f1 21                 mov	r4, r1
 f2 50                 sub	r4, r0
 f0 3c 12              stsp16	[sp+0x12], r4
 f1 2e                 mov	r7, r2
 d4 06                 jmp8	0x6 <L26>
<L25>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f5 22                 cmp	r4, r2
 d9 3e                 brsge8	0x3e <L28>
<L26>:
 0b                    mov	r6, r7
 06                    mov	r5, r6
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 2e                 mov	r7, r2
 f4 41                 stsp16	[sp+0x0], r5
 fd 3d                 cmov.slt	r7, r5
 f4 af                 inc16	r7
 f5 08                 cmp	r1, r0
 d9 e7                 brsge8	-0x19 <L25>
 03                    mov	r4, r7
 22                    sub	r4, r6
 c5 ff ff              ldi16	r5, 0xffff
 fa 04                 shl16v	r5, r4
 f4 9d                 not16	r5
 02                    mov	r4, r6
 f4 4b                 stsp16	[sp+0x2], r7
 c3 07                 ldi8	r7, 0x7
 83                    and	r4, r7
 f4 0b                 ldsp16	r7, [sp+0x2]
 fa 04                 shl16v	r5, r4
 fa 54                 lsl16i	r6, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 88                    and	r6, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 18                    add	r6, r4
 f0 33 12              ldsp16	r3, [sp+0x12]
<L27>:
 42                    ld8u	r4, [r6]
 a1                    xor	r4, r5
 f6 14                 st8	[r6+], r4
 f4 ab                 inc16	r3
 f6 2b                 tst16	r3
 d1 f6                 brne8	-0xa <L27>
 d4 bc                 jmp8	-0x44 <L25>
<L28>:
 f0 33 14              ldsp16	r3, [sp+0x14]
 f4 3b                 ldsp16	r7, [sp+0xe]
 f2 5f                 sub	r7, r3
 f4 30                 ldsp16	r4, [sp+0xc]
 f2 14                 add	r2, r4
 f0 36 10              ldsp16	r6, [sp+0x10]
 f1 0e                 mov	r1, r6
 f0 30 1c              ldsp16	r0, [sp+0x1c]
 f5 28                 cmp	r6, r0
 02                    mov	r4, r6
 db 44 ff              brne16	-0xbc <L24>
<L29>:
 c2 7f                 ldi8	r6, 0x7f
<L30>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 f1 20                 mov	r4, r0
 fd 21                 cmov.slt	r4, r1
 f0 0e 40              cmpi.s8	r2, 0x40
 df c1 fb              brsge16	-0x43f <L0>
 38                    cmp	r6, r4
 de bd fb              brslt16	-0x443 <L0>
 f1 25                 mov	r5, r1
 f2 54                 sub	r5, r0
 f2 31                 sub	r0, r1
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 3b                    cmp	r6, r7
 fd 28                 cmov.slt	r5, r0
 f6 2a                 tst16	r2
 de ab fb              brslt16	-0x455 <L0>
 f4 ad                 inc16	r5
 f1 75                 zext8	r5
 aa                    xor	r6, r6
 29                    sub	r6, r5
 38                    cmp	r6, r4
 df a1 fb              brsge16	-0x45f <L0>
 14                    add	r5, r4
 c2 80                 ldi8	r6, 0x80
 36                    cmp	r5, r6
 fd 35                 cmov.slt	r6, r5
 cc 01                 cmpi.s8	r4, 0x1
 f2 39                 sub	r1, r1
 fd 4c                 cmov.sge	r1, r4
 c4 00 05              ldi16	r4, 0x500
 f2 21                 add	r4, r1
 f4 50                 stsp16	[sp+0x4], r4
 f1 19                 mov	r3, r1
 f1 06                 mov	r0, r6
 f2 3e                 sub	r1, r6
 f1 22                 mov	r4, r2
 f4 40                 stsp16	[sp+0x0], r4
 d4 07                 jmp8	0x7 <L32>
<L31>:
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 22                 cmp	r4, r2
 df 7b fb              brsge16	-0x485 <L0>
<L32>:
 f4 03                 ldsp16	r7, [sp+0x0]
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 22                 mov	r4, r2
 f4 49                 stsp16	[sp+0x2], r5
 fd 25                 cmov.slt	r4, r5
 f4 ac                 inc16	r4
 f4 40                 stsp16	[sp+0x0], r4
 f5 18                 cmp	r3, r0
 d9 e3                 brsge8	-0x1d <L31>
 f4 00                 ldsp16	r4, [sp+0x0]
 23                    sub	r4, r7
 c6 ff ff              ldi16	r6, 0xffff
 06                    mov	r5, r6
 fa 04                 shl16v	r5, r4
 a6                    xor	r5, r6
 03                    mov	r4, r7
 c2 07                 ldi8	r6, 0x7
 82                    and	r4, r6
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 0f              ldi16	r4, 0xf80
 8c                    and	r7, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 1c                    add	r7, r4
 f1 21                 mov	r4, r1
<L33>:
 4b                    ld8u	r6, [r7]
 a9                    xor	r6, r5
 f6 1e                 st8	[r7+], r6
 f4 ac                 inc16	r4
 f6 2c                 tst16	r4
 d1 f6                 brne8	-0xa <L33>
 d4 bc                 jmp8	-0x44 <L31>

<void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fa                 adjsp	-0x6
 f1 15                 mov	r2, r5
 f1 1c                 mov	r3, r4
 a0                    xor	r4, r4
 c5 ff ff              ldi16	r5, 0xffff
 f4 51                 stsp16	[sp+0x4], r5
 f0 00 01              ldi8	r0, 0x1
 f1 08                 mov	r1, r0
 f2 3b                 sub	r1, r3
 f4 48                 stsp16	[sp+0x2], r4
 d4 13                 jmp8	0x13 <L1>
<L0>:
 f4 00                 ldsp16	r4, [sp+0x0]
 f2 0c                 add	r1, r4
 f4 a9                 inc16	r1
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 b4                 dec16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 03                 cmp	r0, r3
 f4 a8                 inc16	r0
 df 90 01              brsge16	0x190 <L10>
<L1>:
 f1 29                 mov	r6, r1
 f1 27                 mov	r5, r3
 f4 b5                 dec16	r5
 f6 2e                 tst16	r6
 fd 5d                 cmov.sge	r3, r5
 15                    add	r5, r5
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2d                    sub	r7, r5
 fd 67                 cmov.sge	r4, r7
 f4 40                 stsp16	[sp+0x0], r4
 f0 31 02              ldsp16	r1, [sp+0x2]
 f4 a9                 inc16	r1
 f0 39 02              stsp16	[sp+0x2], r1
 f4 81                 lsl16.1	r1
 f2 0e                 add	r1, r6
 f1 24                 mov	r5, r0
 f4 b5                 dec16	r5
 f5 27                 cmp	r5, r3
 d9 c7                 brsge8	-0x39 <L0>
 ed f4 22              ld16	r7, [r2+2]
 f2 5f                 sub	r7, r3
 f1 22                 mov	r4, r2
 f5 42                 ld16	r2, [r4]
 f4 11                 ldsp16	r5, [sp+0x4]
 f2 26                 add	r5, r2
 c2 7f                 ldi8	r6, 0x7f
 39                    cmp	r6, r5
 d2 2c                 brult8	0x2c <L2>
 cf 40                 cmpi.s8	r7, 0x40
 d8 28                 bruge8	0x28 <L2>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 15                 add	r2, r5
 f4 11                 ldsp16	r5, [sp+0x4]
 f2 15                 add	r2, r5
 c5 00 05              ldi16	r5, 0x500
 f2 15                 add	r2, r5
 ed a4 20              ld8u	r5, [r2+0]
 96                    or	r5, r6
 ee a4 20              st8	[r2+0], r5
 f1 14                 mov	r2, r4
 ed f4 22              ld16	r7, [r2+2]
 f2 5f                 sub	r7, r3
 d4 02                 jmp8	0x2 <L3>
<L2>:
 f1 14                 mov	r2, r4
<L3>:
 ed d4 24              ld16	r6, [r2+4]
 f1 24                 mov	r5, r0
 16                    add	r5, r6
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L4>
 c0 7f                 ldi8	r4, 0x7f
 31                    cmp	r4, r5
 d2 17                 brult8	0x17 <L4>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 18                    add	r6, r4
 f2 28                 add	r6, r0
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
<L4>:
 ed f4 26              ld16	r7, [r2+6]
 f2 2f                 add	r7, r3
 ed d4 20              ld16	r6, [r2+0]
 f4 10                 ldsp16	r4, [sp+0x4]
 12                    add	r4, r6
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 d2 21                 brult8	0x21 <L5>
 cf 40                 cmpi.s8	r7, 0x40
 d8 1d                 bruge8	0x1d <L5>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 18                    add	r6, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 18                    add	r6, r4
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
 ed f4 26              ld16	r7, [r2+6]
 f2 2f                 add	r7, r3
<L5>:
 ed d4 24              ld16	r6, [r2+4]
 f1 24                 mov	r5, r0
 16                    add	r5, r6
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L6>
 c0 7f                 ldi8	r4, 0x7f
 31                    cmp	r4, r5
 d2 17                 brult8	0x17 <L6>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 18                    add	r6, r4
 f2 28                 add	r6, r0
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
<L6>:
 f5 03                 cmp	r0, r3
 da 05 ff              breq16	-0xfb <L0>
 ed f4 22              ld16	r7, [r2+2]
 f4 10                 ldsp16	r4, [sp+0x4]
 1c                    add	r7, r4
 ed d4 20              ld16	r6, [r2+0]
 f2 5b                 sub	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 d2 1f                 brult8	0x1f <L7>
 cf 40                 cmpi.s8	r7, 0x40
 d8 1b                 bruge8	0x1b <L7>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 12                    add	r4, r6
 c6 00 05              ldi16	r6, 0x500
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 99                    or	r6, r5
 52                    st8	[r4], r6
 ed f4 22              ld16	r7, [r2+2]
 f4 08                 ldsp16	r4, [sp+0x2]
 2c                    sub	r7, r4
<L7>:
 ed d4 24              ld16	r6, [r2+4]
 cf 40                 cmpi.s8	r7, 0x40
 d8 1c                 bruge8	0x1c <L8>
 f2 2b                 add	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 d2 15                 brult8	0x15 <L8>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 12                    add	r4, r6
 c6 00 05              ldi16	r6, 0x500
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 99                    or	r6, r5
 52                    st8	[r4], r6
<L8>:
 ed f4 26              ld16	r7, [r2+6]
 f2 2c                 add	r7, r0
 ed d4 20              ld16	r6, [r2+0]
 f2 5b                 sub	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 d2 1f                 brult8	0x1f <L9>
 cf 40                 cmpi.s8	r7, 0x40
 d8 1b                 bruge8	0x1b <L9>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 12                    add	r4, r6
 c6 00 05              ldi16	r6, 0x500
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 99                    or	r6, r5
 52                    st8	[r4], r6
 ed f4 26              ld16	r7, [r2+6]
 f4 08                 ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
<L9>:
 ed d4 24              ld16	r6, [r2+4]
 cf 40                 cmpi.s8	r7, 0x40
 dd 7d fe              bruge16	-0x183 <L0>
 f2 2b                 add	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 dc 75 fe              brult16	-0x18b <L0>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 12                    add	r4, r6
 c6 00 05              ldi16	r6, 0x500
 12                    add	r4, r6
 48                    ld8u	r6, [r4]
 99                    or	r6, r5
 52                    st8	[r4], r6
 e0 5d fe              jmp16	-419 <L0>
<L10>:
 d6 06                 adjsp	0x6
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f4 49                 stsp16	[sp+0x2], r5
 f1 1c                 mov	r3, r4
 a0                    xor	r4, r4
 c5 ff ff              ldi16	r5, 0xffff
 f4 61                 stsp16	[sp+0x8], r5
 f0 00 01              ldi8	r0, 0x1
 f1 08                 mov	r1, r0
 f2 3b                 sub	r1, r3
 04                    mov	r5, r4
 d4 11                 jmp8	0x11 <L1>
<L0>:
 f2 0c                 add	r1, r4
 f4 a9                 inc16	r1
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 b4                 dec16	r4
 f4 60                 stsp16	[sp+0x8], r4
 f5 03                 cmp	r0, r3
 f4 a8                 inc16	r0
 df d7 01              brsge16	0x1d7 <L10>
<L1>:
 f1 11                 mov	r2, r1
 f1 2f                 mov	r7, r3
 f4 b7                 dec16	r7
 f6 2a                 tst16	r2
 fd 5f                 cmov.sge	r3, r7
 1f                    add	r7, r7
 a0                    xor	r4, r4
 08                    mov	r6, r4
 2b                    sub	r6, r7
 fd 66                 cmov.sge	r4, r6
 f4 ad                 inc16	r5
 f1 0d                 mov	r1, r5
 f4 81                 lsl16.1	r1
 f2 0a                 add	r1, r2
 f1 28                 mov	r6, r0
 f4 b6                 dec16	r6
 f5 2b                 cmp	r6, r3
 d9 cf                 brsge8	-0x31 <L0>
 f4 40                 stsp16	[sp+0x0], r4
 f1 23                 mov	r4, r3
 f0 33 02              ldsp16	r3, [sp+0x2]
 ed f6 22              ld16	r7, [r3+2]
 f4 58                 stsp16	[sp+0x6], r4
 2c                    sub	r7, r4
 ed 56 20              ld16	r2, [r3+0]
 f4 22                 ldsp16	r6, [sp+0x8]
 f2 2a                 add	r6, r2
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 f4 51                 stsp16	[sp+0x4], r5
 d2 2c                 brult8	0x2c <L2>
 cf 40                 cmpi.s8	r7, 0x40
 d8 28                 bruge8	0x28 <L2>
 c2 07                 ldi8	r6, 0x7
 8b                    and	r6, r7
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 09                    mov	r6, r5
 f4 9e                 not16	r6
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 15                 add	r2, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 15                 add	r2, r5
 c5 00 05              ldi16	r5, 0x500
 f2 15                 add	r2, r5
 ed a4 20              ld8u	r5, [r2+0]
 86                    and	r5, r6
 ee a4 20              st8	[r2+0], r5
 ed f6 22              ld16	r7, [r3+2]
 f4 18                 ldsp16	r4, [sp+0x6]
 2c                    sub	r7, r4
<L2>:
 ed 56 24              ld16	r2, [r3+4]
 f1 28                 mov	r6, r0
 f2 2a                 add	r6, r2
 cf 40                 cmpi.s8	r7, 0x40
 d8 25                 bruge8	0x25 <L3>
 c1 7f                 ldi8	r5, 0x7f
 36                    cmp	r5, r6
 d2 20                 brult8	0x20 <L3>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c2 01                 ldi8	r6, 0x1
 fa 09                 shl16v	r6, r5
 06                    mov	r5, r6
 f4 9d                 not16	r5
 fa 64                 lsl16i	r7, 0x4
 c6 80 03              ldi16	r6, 0x380
 8b                    and	r6, r7
 f2 16                 add	r2, r6
 f2 10                 add	r2, r0
 c6 00 05              ldi16	r6, 0x500
 f2 16                 add	r2, r6
 ed c4 20              ld8u	r6, [r2+0]
 89                    and	r6, r5
 ee c4 20              st8	[r2+0], r6
<L3>:
 ed f6 26              ld16	r7, [r3+6]
 f4 18                 ldsp16	r4, [sp+0x6]
 1c                    add	r7, r4
 ed d6 20              ld16	r6, [r3+0]
 f4 21                 ldsp16	r5, [sp+0x8]
 16                    add	r5, r6
 c0 7f                 ldi8	r4, 0x7f
 31                    cmp	r4, r5
 d2 28                 brult8	0x28 <L4>
 cf 40                 cmpi.s8	r7, 0x40
 d8 24                 bruge8	0x24 <L4>
 c1 07                 ldi8	r5, 0x7
 87                    and	r5, r7
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 04                    mov	r5, r4
 f4 9d                 not16	r5
 fa 64                 lsl16i	r7, 0x4
 c4 80 03              ldi16	r4, 0x380
 83                    and	r4, r7
 18                    add	r6, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 18                    add	r6, r4
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 81                    and	r4, r5
 58                    st8	[r6], r4
 f0 33 02              ldsp16	r3, [sp+0x2]
 ed f6 26              ld16	r7, [r3+6]
 f4 18                 ldsp16	r4, [sp+0x6]
 1c                    add	r7, r4
<L4>:
 ed 56 24              ld16	r2, [r3+4]
 f1 28                 mov	r6, r0
 f2 2a                 add	r6, r2
 cf 40                 cmpi.s8	r7, 0x40
 d8 25                 bruge8	0x25 <L5>
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 d2 20                 brult8	0x20 <L5>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 15                 add	r2, r5
 f2 10                 add	r2, r0
 c5 00 05              ldi16	r5, 0x500
 f2 15                 add	r2, r5
 ed a4 20              ld8u	r5, [r2+0]
 84                    and	r5, r4
 ee a4 20              st8	[r2+0], r5
<L5>:
 f0 33 06              ldsp16	r3, [sp+0x6]
 f5 03                 cmp	r0, r3
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 00                 ldsp16	r4, [sp+0x0]
 da e3 fe              breq16	-0x11d <L0>
 f4 08                 ldsp16	r4, [sp+0x2]
 ed f8 22              ld16	r7, [r4+2]
 f4 21                 ldsp16	r5, [sp+0x8]
 1d                    add	r7, r5
 68                    ld16	r6, [r4]
 f2 5b                 sub	r6, r3
 c1 7f                 ldi8	r5, 0x7f
 36                    cmp	r5, r6
 d2 26                 brult8	0x26 <L6>
 cf 40                 cmpi.s8	r7, 0x40
 d8 22                 bruge8	0x22 <L6>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 16                    add	r5, r6
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 88                    and	r6, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 56                    st8	[r5], r6
 ed f8 22              ld16	r7, [r4+2]
 f4 11                 ldsp16	r5, [sp+0x4]
 2d                    sub	r7, r5
 d4 02                 jmp8	0x2 <L7>
<L6>:
 f4 11                 ldsp16	r5, [sp+0x4]
<L7>:
 ed 58 24              ld16	r2, [r4+4]
 cf 40                 cmpi.s8	r7, 0x40
 d8 25                 bruge8	0x25 <L8>
 f2 13                 add	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 d2 1d                 brult8	0x1d <L8>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 26                 add	r5, r2
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 88                    and	r6, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
<L8>:
 ed f8 26              ld16	r7, [r4+6]
 f2 2c                 add	r7, r0
 f5 42                 ld16	r2, [r4]
 f2 43                 sub	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 d2 25                 brult8	0x25 <L9>
 cf 40                 cmpi.s8	r7, 0x40
 d8 21                 bruge8	0x21 <L9>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 26                 add	r5, r2
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 88                    and	r6, r4
 f4 08                 ldsp16	r4, [sp+0x2]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
 ed f8 26              ld16	r7, [r4+6]
 1d                    add	r7, r5
<L9>:
 ed 58 24              ld16	r2, [r4+4]
 cf 40                 cmpi.s8	r7, 0x40
 f4 00                 ldsp16	r4, [sp+0x0]
 dd 41 fe              bruge16	-0x1bf <L0>
 f2 13                 add	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 dc 38 fe              brult16	-0x1c8 <L0>
 c0 07                 ldi8	r4, 0x7
 83                    and	r4, r7
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 01                    mov	r4, r5
 f4 9c                 not16	r4
 fa 64                 lsl16i	r7, 0x4
 c5 80 03              ldi16	r5, 0x380
 87                    and	r5, r7
 f2 26                 add	r5, r2
 c6 00 05              ldi16	r6, 0x500
 16                    add	r5, r6
 49                    ld8u	r6, [r5]
 88                    and	r6, r4
 f4 00                 ldsp16	r4, [sp+0x0]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
 e0 18 fe              jmp16	-488 <L0>
<L10>:
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<void (anonymous namespace)::fillTriangle_impl<(unsigned char)2>(int, int, int, int, int, int)::'lambda'(Point, Point, int, int)::operator()(Point, Point, int, int) const>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 dc                 adjsp	-0x24
 f2 63                 mov32	q0, q3
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 36 2f              ldsp16	r6, [sp+0x2f]
 f0 37 31              ldsp16	r7, [sp+0x31]
 c1 01                 ldi8	r5, 0x1
 c4 ff ff              ldi16	r4, 0xffff
 f5 28                 cmp	r6, r0
 fd 2c                 cmov.slt	r5, r4
 f0 3d 16              stsp16	[sp+0x16], r5
 f1 24                 mov	r5, r0
 26                    sub	r5, r6
 02                    mov	r4, r6
 f2 50                 sub	r4, r0
 f5 06                 cmp	r0, r6
 fd 2c                 cmov.slt	r5, r4
 f0 3d 1a              stsp16	[sp+0x1a], r5
 f0 34 35              ldsp16	r4, [sp+0x35]
 f4 78                 stsp16	[sp+0xe], r4
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f4 4a                 stsp16	[sp+0x2], r6
 f1 17                 mov	r2, r7
 f2 44                 sub	r2, r4
 f0 37 1a              ldsp16	r7, [sp+0x1a]
 f0 3a 10              stsp16	[sp+0x10], r2
 ec 3a                 udiv16	r7, r2
 f0 31 33              ldsp16	r1, [sp+0x33]
 08                    mov	r6, r4
 f5 0c                 cmp	r1, r4
 f1 10                 mov	r2, r0
 d0 2d                 breq8	0x2d <L0>
 f1 25                 mov	r5, r1
 26                    sub	r5, r6
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 f4 5b                 stsp16	[sp+0x6], r7
 e1 d2 11              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 22              leasp	r6, 0x22
 f4 42                 stsp16	[sp+0x0], r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 af                    xor	r7, r7
 e1 4e 12              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f2 66                 mov32	q1, q2
 a0                    xor	r4, r4
 f2 52                 sub	r4, r2
 f4 0a                 ldsp16	r6, [sp+0x2]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f5 28                 cmp	r6, r0
 fd 14                 cmov.slt	r2, r4
 f2 10                 add	r2, r0
 f0 35 20              ldsp16	r5, [sp+0x20]
<L0>:
 f0 3d 1e              stsp16	[sp+0x1e], r5
 aa                    xor	r6, r6
 2b                    sub	r6, r7
 f4 08                 ldsp16	r4, [sp+0x2]
 f5 20                 cmp	r4, r0
 03                    mov	r4, r7
 fd 26                 cmov.slt	r4, r6
 f0 3c 14              stsp16	[sp+0x14], r4
 f4 38                 ldsp16	r4, [sp+0xe]
 f5 21                 cmp	r4, r1
 d9 07                 brsge8	0x7 <L2>
<L1>:
 d6 24                 adjsp	0x24
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L2>:
 f0 36 10              ldsp16	r6, [sp+0x10]
 fe 3e                 mul16	r7, r6
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 23                    sub	r4, r7
 f0 3c 1a              stsp16	[sp+0x1a], r4
 28                    sub	r6, r4
 a5                    xor	r5, r5
 f0 3e 10              stsp16	[sp+0x10], r6
 26                    sub	r5, r6
 f0 3d 18              stsp16	[sp+0x18], r5
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 60                    ld16	r4, [r4]
 f4 48                 stsp16	[sp+0x2], r4
 f5 40                 ld16	r0, [r4]
 d4 3d                 jmp8	0x3d <L5>
<L3>:
 f4 08                 ldsp16	r4, [sp+0x2]
 ed 98 24              ld16	r4, [r4+4]
 14                    add	r5, r4
 f4 43                 stsp16	[sp+0x0], r7
<L4>:
 f0 36 10              ldsp16	r6, [sp+0x10]
 f0 30 1e              ldsp16	r0, [sp+0x1e]
 f5 06                 cmp	r0, r6
 f0 36 16              ldsp16	r6, [sp+0x16]
 af                    xor	r7, r7
 fc 37                 cmov.ult	r6, r7
 f0 37 18              ldsp16	r7, [sp+0x18]
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 fc 3b                 cmov.ult	r7, r3
 f4 08                 ldsp16	r4, [sp+0x2]
 ee b8 28              st16	[r4+8], r5
 f2 07                 add	r0, r7
 f0 38 1e              stsp16	[sp+0x1e], r0
 f0 35 14              ldsp16	r5, [sp+0x14]
 f2 15                 add	r2, r5
 f2 16                 add	r2, r6
 f4 39                 ldsp16	r5, [sp+0xe]
 f0 31 06              ldsp16	r1, [sp+0x6]
 f5 0d                 cmp	r1, r5
 f4 a9                 inc16	r1
 f0 30 00              ldsp16	r0, [sp+0x0]
 d0 9d                 breq8	-0x63 <L1>
<L5>:
 f0 39 06              stsp16	[sp+0x6], r1
 f5 10                 cmp	r2, r0
 f1 26                 mov	r5, r2
 fd 28                 cmov.slt	r5, r0
 f5 02                 cmp	r0, r2
 f1 2a                 mov	r6, r2
 fd 30                 cmov.slt	r6, r0
 f0 03 7f              ldi8	r3, 0x7f
 f5 1e                 cmp	r3, r6
 de 93 00              brslt16	0x93 <L10>
 f6 2d                 tst16	r5
 de 8e 00              brslt16	0x8e <L10>
 ce 01                 cmpi.s8	r6, 0x1
 af                    xor	r7, r7
 fd 7e                 cmov.sge	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 df 82 00              brsge16	0x82 <L10>
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 1d                 cmov.ult	r3, r5
 f6 2c                 tst16	r4
 d3 7a                 brslt8	0x7a <L10>
 f2 4f                 sub	r3, r7
 f4 ab                 inc16	r3
 f1 73                 zext8	r3
 aa                    xor	r6, r6
 f2 5b                 sub	r6, r3
 3b                    cmp	r6, r7
 d9 6e                 brsge8	0x6e <L10>
 f2 1f                 add	r3, r7
 c1 80                 ldi8	r5, 0x80
 f5 1d                 cmp	r3, r5
 fc 2b                 cmov.ult	r5, r3
 0b                    mov	r6, r7
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 f4 72                 stsp16	[sp+0xc], r6
 03                    mov	r4, r7
 f4 61                 stsp16	[sp+0x8], r5
 21                    sub	r4, r5
 f4 68                 stsp16	[sp+0xa], r4
 f4 19                 ldsp16	r5, [sp+0x6]
 01                    mov	r4, r5
 d4 09                 jmp8	0x9 <L7>
<L6>:
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 0a                 ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 2d                 mov	r7, r1
 d9 43                 brsge8	0x43 <L9>
<L7>:
 08                    mov	r6, r4
 f4 42                 stsp16	[sp+0x0], r6
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 39                    cmp	r6, r5
 01                    mov	r4, r5
 f4 4a                 stsp16	[sp+0x2], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f1 0f                 mov	r1, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 3d                    cmp	r7, r5
 d8 e2                 bruge8	-0x1e <L6>
 08                    mov	r6, r4
 f4 01                 ldsp16	r5, [sp+0x0]
 29                    sub	r6, r5
 c7 ff ff              ldi16	r7, 0xffff
 fa 0e                 shl16v	r7, r6
 f4 9f                 not16	r7
 c2 07                 ldi8	r6, 0x7
 89                    and	r6, r5
 fa 0e                 shl16v	r7, r6
 fa 44                 lsl16i	r5, 0x4
 f0 04 80 0f           ldi16	r0, 0xf80
 f9 14                 and	r0, r5
 f4 31                 ldsp16	r5, [sp+0xc]
 f2 05                 add	r0, r5
 f4 2a                 ldsp16	r6, [sp+0xa]
<L8>:
 ed 60 20              ld8u	r3, [r0+0]
 f9 7e                 xor	r3, r7
 f0 6d 61              st8	[r0+], r3
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 f2                 brne8	-0xe <L8>
 d4 b4                 jmp8	-0x4c <L6>
<L9>:
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 60                    ld16	r4, [r4]
 f4 48                 stsp16	[sp+0x2], r4
 f5 40                 ld16	r0, [r4]
<L10>:
 f4 08                 ldsp16	r4, [sp+0x2]
 ed f8 22              ld16	r7, [r4+2]
 f2 2c                 add	r7, r0
 73                    st16	[r4], r7
 ed d8 26              ld16	r6, [r4+6]
 ed b8 28              ld16	r5, [r4+8]
 36                    cmp	r5, r6
 dc 07 ff              brult16	-0xf9 <L3>
 f0 30 02              ldsp16	r0, [sp+0x2]
 ed 90 2a              ld16	r4, [r0+10]
 13                    add	r4, r7
 f4 40                 stsp16	[sp+0x0], r4
 ee 90 20              st16	[r0+0], r4
 26                    sub	r5, r6
 e0 ff fe              jmp16	-257 <L4>
 00                    nop

<Arduboy2::clear()>:
 e1 dd c2              call16	_ZN12Arduboy2Base5clearEv
 a0                    xor	r4, r4
 f0 f0 18              stm16	[0x118], r4
 f0 f0 16              stm16	[0x116], r4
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
 f0 80 1e              ldm8u	r0, [0x11e]
 f4 a0                 tst8	r0
 fb 75                 cmov.ne	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 c4 00 80              ldi16	r4, 0x8000
 c1 00                 ldi8	r5, 0x0
 c6 dd 81              ldi16	r6, 0x81dd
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
 e1 f4 c2              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 c4 df 86              ldi16	r4, 0x86df
 c1 00                 ldi8	r5, 0x0
 c6 4d 8e              ldi16	r6, 0x8e4d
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
 e1 99 c2              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e1 1e c2              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e1 0c c1              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 f0 90 1e              ldm8u	r4, [0x11e]
 f2 30                 sub	r0, r0
 f0 33 00              ldsp16	r3, [sp+0x0]
 d4 18                 jmp8	0x18 <L2>
<L0>:
 f0 90 1c              ldm8u	r4, [0x11c]
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 d4 18              ldm16	r5, [0x118]
 14                    add	r5, r4
 f0 f4 18              stm16	[0x118], r5
 a0                    xor	r4, r4
 f0 f0 16              stm16	[0x116], r4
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
 f0 c8 16              ldm16	r2, [0x116]
 f0 94 1d              ldm8u	r5, [0x11d]
 f4 a5                 tst8	r5
 d0 26                 breq8	0x26 <L5>
 f0 90 1c              ldm8u	r4, [0x11c]
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 f0 00 80              ldi8	r0, 0x80
 f2 05                 add	r0, r5
 f0 dc 18              ldm16	r7, [0x118]
 f5 02                 cmp	r0, r2
 d9 1a                 brsge8	0x1a <L6>
 f4 09                 ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 17                    add	r5, r7
 f2 42                 sub	r2, r2
 f0 e8 16              stm16	[0x116], r2
 f0 f4 18              stm16	[0x118], r5
 d4 0b                 jmp8	0xb <L7>
<L5>:
 f0 94 1c              ldm8u	r5, [0x11c]
 f4 49                 stsp16	[sp+0x2], r5
 f0 d4 18              ldm16	r5, [0x118]
 d4 01                 jmp8	0x1 <L7>
<L6>:
 07                    mov	r5, r7
<L7>:
 f0 9c 1a              ldm8u	r7, [0x11a]
 f0 80 1b              ldm8u	r0, [0x11b]
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f1 22                 mov	r4, r2
 e1 d4 fc              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 1c              ldm8u	r5, [0x11c]
 f3 14                 mulu8.w	r5, r4
 f0 d0 16              ldm16	r4, [0x116]
 11                    add	r4, r5
 f0 f0 16              stm16	[0x116], r4
 f0 90 1e              ldm8u	r4, [0x11e]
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
 f4 50                 stsp16	[sp+0x4], r4
 d2 1f                 brult8	0x1f <L1>
<L0>:
 f0 10 06              leasp	r0, 0x6
 f1 20                 mov	r4, r0
 f2 6b                 mov32	q3, q1
 c1 10                 ldi8	r5, 0x10
 d7 10                 sys	memcpy_p
 f1 24                 mov	r5, r0
 c2 10                 ldi8	r6, 0x10
 e1 1b ff              call16	_ZN8Arduboy25writeEPKhj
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
 e1 fa fe              call16	_ZN8Arduboy25writeEPKhj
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
 f0 90 1e              ldm8u	r4, [0x11e]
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
 f0 90 1c              ldm8u	r4, [0x11c]
 10                    add	r4, r4
 10                    add	r4, r4
 10                    add	r4, r4
 f0 d4 18              ldm16	r5, [0x118]
 14                    add	r5, r4
 f0 f4 18              stm16	[0x118], r5
 a0                    xor	r4, r4
 f0 f0 16              stm16	[0x116], r4
 d4 bf                 jmp8	-0x41 <L3>
<L7>:
 f0 d0 16              ldm16	r4, [0x116]
 f0 94 1d              ldm8u	r5, [0x11d]
 f4 a5                 tst8	r5
 f0 31 04              ldsp16	r1, [sp+0x4]
 f4 40                 stsp16	[sp+0x0], r4
 d0 27                 breq8	0x27 <L8>
 f0 90 1c              ldm8u	r4, [0x11c]
 c5 fb ff              ldi16	r5, 0xfffb
 f4 48                 stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 c0 18              ldm16	r0, [0x118]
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
 f0 f0 16              stm16	[0x116], r4
 f0 f4 18              stm16	[0x118], r5
 d4 0c                 jmp8	0xc <L10>
<L8>:
 f0 94 1c              ldm8u	r5, [0x11c]
 f4 49                 stsp16	[sp+0x2], r5
 f0 d4 18              ldm16	r5, [0x118]
 d4 02                 jmp8	0x2 <L10>
<L9>:
 f1 24                 mov	r5, r0
<L10>:
 f0 9c 1a              ldm8u	r7, [0x11a]
 f0 80 1b              ldm8u	r0, [0x11b]
 d6 fe                 adjsp	-0x2
 f4 10                 ldsp16	r4, [sp+0x4]
 f1 34                 stsp8	[sp+0x1], r4
 f0 28 00              stsp8	[sp+0x0], r0
 f4 08                 ldsp16	r4, [sp+0x2]
 e1 b1 fb              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 1c              ldm8u	r5, [0x11c]
 f3 14                 mulu8.w	r5, r4
 f0 d0 16              ldm16	r4, [0x116]
 11                    add	r4, r5
 f0 f0 16              stm16	[0x116], r4
 f0 90 1e              ldm8u	r4, [0x11e]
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
 00                    nop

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
 c6 50 7d              ldi16	r6, 0x7d50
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
 da b3 00              breq16	0xb3 <L5>
 cc 08                 cmpi.s8	r4, 0x8
 d1 47                 brne8	0x47 <L3>
 c6 58 7d              ldi16	r6, 0x7d58
 c3 00                 ldi8	r7, 0x0
 e0 b3 00              jmp16	179 <L7>
<L0>:
 c0 01                 ldi8	r4, 0x1
 f0 94 1e              ldm8u	r5, [0x11e]
 f1 70                 zext8	r0
 f1 10                 mov	r2, r0
 f0 0c 0d              cmpi.s8	r0, 0xd
 d1 05                 brne8	0x5 <L1>
 f4 a5                 tst8	r5
 da c2 00              breq16	0xc2 <L10>
<L1>:
 f0 0e 0a              cmpi.s8	r2, 0xa
 db c3 00              brne16	0xc3 <L11>
 f4 a5                 tst8	r5
 db be 00              brne16	0xbe <L11>
 a5                    xor	r5, r5
 f0 f4 16              stm16	[0x116], r5
 f0 94 1c              ldm8u	r5, [0x11c]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f0 d8 18              ldm16	r6, [0x118]
 19                    add	r6, r5
 f0 f8 18              stm16	[0x118], r6
 e0 a3 00              jmp16	163 <L10>
<L2>:
 d0 7a                 breq8	0x7a <L6>
 cc 10                 cmpi.s8	r4, 0x10
 d1 07                 brne8	0x7 <L3>
 c6 60 7d              ldi16	r6, 0x7d60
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
 e1 aa 0b              call16	__avm_udivmodsi4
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
 c6 54 7d              ldi16	r6, 0x7d54
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L7>
<L6>:
 c6 5c 7d              ldi16	r6, 0x7d5c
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
 e1 e3 fc              call16	_ZN8Arduboy25writeEPKhj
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
 f0 cc 16              ldm16	r3, [0x116]
 f0 94 1d              ldm8u	r5, [0x11d]
 f4 a5                 tst8	r5
 d0 22                 breq8	0x22 <L12>
 f0 90 1c              ldm8u	r4, [0x11c]
 c5 fb ff              ldi16	r5, 0xfffb
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 c4 18              ldm16	r1, [0x118]
 f5 2f                 cmp	r7, r3
 d9 18                 brsge8	0x18 <L13>
 04                    mov	r5, r4
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 25                 add	r5, r1
 f2 4b                 sub	r3, r3
 f0 ec 16              stm16	[0x116], r3
 f0 f4 18              stm16	[0x118], r5
 d4 0a                 jmp8	0xa <L14>
<L12>:
 f0 90 1c              ldm8u	r4, [0x11c]
 f0 d4 18              ldm16	r5, [0x118]
 d4 02                 jmp8	0x2 <L14>
<L13>:
 f1 25                 mov	r5, r1
<L14>:
 f0 9c 1a              ldm8u	r7, [0x11a]
 f0 98 1b              ldm8u	r6, [0x11b]
 d6 fe                 adjsp	-0x2
 f1 34                 stsp8	[sp+0x1], r4
 f1 32                 stsp8	[sp+0x0], r6
 f1 23                 mov	r4, r3
 f1 2a                 mov	r6, r2
 e1 fa f9              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 1c              ldm8u	r5, [0x11c]
 f3 14                 mulu8.w	r5, r4
 f0 d0 16              ldm16	r4, [0x116]
 11                    add	r4, r5
 f0 f0 16              stm16	[0x116], r4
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
 e1 11 0a              call16	memset
 c4 02 a3              ldi16	r4, 0xa302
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
 c6 d3 a2              ldi16	r6, 0xa2d3
 c3 00                 ldi8	r7, 0x0
 d4 13                 jmp8	0x13 <L3>
<L0>:
 c6 e3 a2              ldi16	r6, 0xa2e3
 c3 00                 ldi8	r7, 0x0
 d4 0c                 jmp8	0xc <L3>
<L1>:
 c6 c4 a2              ldi16	r6, 0xa2c4
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L3>
<L2>:
 c6 f5 a2              ldi16	r6, 0xa2f5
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
 c6 4f a2              ldi16	r6, 0xa24f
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
 c6 60 a2              ldi16	r6, 0xa260
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 f1 11                 mov	r2, r1
 d7 36                 sys	draw_textfv_p
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 d4 0a                 jmp8	0xa <L5>
<L4>:
 c6 69 a2              ldi16	r6, 0xa269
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
 c6 6e a2              ldi16	r6, 0xa26e
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 36                 sys	draw_textfv_p
 d4 0a                 jmp8	0xa <L7>
<L6>:
 c6 78 a2              ldi16	r6, 0xa278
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
 c6 7c a2              ldi16	r6, 0xa27c
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 1d                 ldi8	r5, 0x1d
 d7 36                 sys	draw_textfv_p
 ed 90 2c              ld16	r4, [r0+12]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 2e              ld16	r4, [r0+14]
 f4 48                 stsp16	[sp+0x2], r4
 c6 8c a2              ldi16	r6, 0xa28c
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 23                 ldi8	r5, 0x23
 d7 36                 sys	draw_textfv_p
 ed 90 30              ld16	r4, [r0+16]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 32              ld16	r4, [r0+18]
 f4 48                 stsp16	[sp+0x2], r4
 c6 9c a2              ldi16	r6, 0xa29c
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 29                 ldi8	r5, 0x29
 d7 36                 sys	draw_textfv_p
 ed 90 34              ld16	r4, [r0+20]
 f4 40                 stsp16	[sp+0x0], r4
 ed 90 36              ld16	r4, [r0+22]
 f4 48                 stsp16	[sp+0x2], r4
 c6 ac a2              ldi16	r6, 0xa2ac
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 2f                 ldi8	r5, 0x2f
 d7 36                 sys	draw_textfv_p
 ed 80 26              ld8u	r4, [r0+6]
 f4 40                 stsp16	[sp+0x0], r4
 c6 bc a2              ldi16	r6, 0xa2bc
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
 e1 01 06              call16	__avm_mulsi3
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
 e1 cb 05              call16	__avm_mulsi3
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
 e1 3d 01              call16	__avm_umulhisi3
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
 f4 71                 stsp16	[sp+0xc], r5
 f4 7a                 stsp16	[sp+0xe], r6
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 f4 a7                 tst8	r7
 d3 0b                 brslt8	0xb <L5>
 f6 47                 sext8	r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f6 2f                 tst16	r7
 db 78 ff              brne16	-0x88 <L0>
 d4 bf                 jmp8	-0x41 <L3>
<L5>:
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 4c              cmp32	q1, q3
 f4 29                 ldsp16	r5, [sp+0xa]
 d8 b4                 bruge8	-0x4c <L3>
 f0 61 e4              ldp8s	r7, [q1]
 f4 a7                 tst8	r7
 d3 ad                 brslt8	-0x53 <L3>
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
 db 3c ff              brne16	-0xc4 <L0>
 d4 83                 jmp8	-0x7d <L3>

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

<__avm_udivmodsi4>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 f6                 adjsp	-0xa
 f0 32 15              ldsp16	r2, [sp+0x15]
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d0 0d                 breq8	0xd <L0>
 f0 69 8c              cmp32	q2, q3
 d8 14                 bruge8	0x14 <L1>
 f0 6b 84              st32	[r2], q2
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 e0 ea 00              jmp16	234 <L7>
<L0>:
 f0 6b 84              st32	[r2], q2
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 e0 de 00              jmp16	222 <L7>
<L1>:
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d1 08                 brne8	0x8 <L2>
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 6b c4              st32	[r2], q3
 e0 cc 00              jmp16	204 <L7>
<L2>:
 f0 3a 06              stsp16	[sp+0x6], r2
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
 f4 18                 ldsp16	r4, [sp+0x6]
 f0 6b c8              st32	[r4], q3
 01                    mov	r4, r5
 a5                    xor	r5, r5
 e0 a5 00              jmp16	165 <L7>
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
 f0 38 02              stsp16	[sp+0x2], r0
 f0 39 04              stsp16	[sp+0x4], r1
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
 f0 3a 08              stsp16	[sp+0x8], r2
 f1 02                 mov	r0, r2
 f2 33                 sub	r0, r3
 f0 0c ff              cmpi.s8	r0, -0x1
 d0 57                 breq8	0x57 <L5>
 c1 0f                 ldi8	r5, 0xf
 f1 20                 mov	r4, r0
 81                    and	r4, r5
 f4 40                 stsp16	[sp+0x0], r4
 a4                    xor	r5, r4
 02                    mov	r4, r6
 f4 8c                 lsr16.1	r4
 fa 11                 lsr16v	r4, r5
 f4 01                 ldsp16	r5, [sp+0x0]
 fa 0d                 shl16v	r7, r5
 9c                    or	r7, r4
 c0 10                 ldi8	r4, 0x10
 f9 80                 and	r4, r0
 fa 09                 shl16v	r6, r5
 a5                    xor	r5, r5
 f4 a4                 tst8	r4
 fb 7e                 cmov.ne	r7, r6
 fb 75                 cmov.ne	r6, r5
 f1 06                 mov	r0, r6
 f1 0f                 mov	r1, r7
 c4 ff ff              ldi16	r4, 0xffff
 f4 22                 ldsp16	r6, [sp+0x8]
 a8                    xor	r6, r4
 f2 2b                 add	r6, r3
 a0                    xor	r4, r4
 f0 32 02              ldsp16	r2, [sp+0x2]
 f0 33 04              ldsp16	r3, [sp+0x4]
<L4>:
 f4 62                 stsp16	[sp+0x8], r6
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
 f4 22                 ldsp16	r6, [sp+0x8]
 f7 80                 lsr32.1	q0
 f4 ae                 inc16	r6
 f6 2e                 tst16	r6
 d1 dd                 brne8	-0x23 <L4>
 d4 08                 jmp8	0x8 <L6>
<L5>:
 f0 32 02              ldsp16	r2, [sp+0x2]
 f0 33 04              ldsp16	r3, [sp+0x4]
 a0                    xor	r4, r4
 a5                    xor	r5, r5
<L6>:
 f4 1a                 ldsp16	r6, [sp+0x6]
 f0 6b 4c              st32	[r6], q1
<L7>:
 d6 0a                 adjsp	0xa
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
