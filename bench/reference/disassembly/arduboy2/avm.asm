
arduboy2.elf:	file format elf32-avm

SYMBOL TABLE:
00000000 l    df *ABS*	00000000 crt0.c
00000520 l     F .text	00000037 __avm_run_constructors
00000000 l    df *ABS*	00000000 main.cpp
00000000 l    df *ABS*	00000000 logic.cpp
00000101 l     O .data	00000001 (anonymous namespace)::input_result
00000102 l     O .data	00000001 (anonymous namespace)::start_x
00000103 l     O .data	00000002 (anonymous namespace)::logic_result
00000105 l     O .data	00000004 (anonymous namespace)::platform_float_result
00000000 l    df *ABS*	00000000 sprites.cpp
00000109 l     O .data	00000001 (anonymous namespace)::scroll
0000693a l     O .rodata	00000022 (anonymous namespace)::tiles
0000695c l     O .rodata	00000022 (anonymous namespace)::actors
0000697e l     O .rodata	0000000a (anonymous namespace)::effect
00006988 l     O .rodata	0000000a (anonymous namespace)::image
00006992 l     O .rodata	00000008 (anonymous namespace)::mask
0000699a l     O .rodata	00000008 (anonymous namespace)::heart
00000000 l    df *ABS*	00000000 hud.cpp
0000010a l     O .data	00000002 (anonymous namespace)::written
0000010c l     O .data	00000002 (anonymous namespace)::score
00000000 l    df *ABS*	00000000 frame.cpp
000069fe l     O .rodata	0000000a (anonymous namespace)::player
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
000048a2 l     F .text	00000276 void (anonymous namespace)::line<(unsigned char)1>(int, int, int, int)
00004b18 l     F .text	00000276 void (anonymous namespace)::line<(unsigned char)0>(int, int, int, int)
00004d8e l     F .text	000004c6 void (anonymous namespace)::line<(unsigned char)2>(int, int, int, int)
00007217 l     O .rodata	000003f0 arduboy2_shapes::corner_outlines
00005414 l     F .text	00000200 void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)0>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))
00005254 l     F .text	000001c0 void arduboy2_shapes::walk_corner<void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int)>(unsigned char, void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda0'(int, int), void (anonymous namespace)::drawRoundRect_impl<(unsigned char)1>(int, int, unsigned char, unsigned char, unsigned char)::'lambda1'(int, int))
00007607 l     O .rodata	000003f0 arduboy2_shapes::filled_corners
00005614 l     F .text	000001ab void (anonymous namespace)::fillTriangle_impl<(unsigned char)2>(int, int, int, int, int, int)::'lambda'(Point, Point, int, int)::operator()(Point, Point, int, int) const
00006a0f l     O .rodata	00000404 arduboy2_shapes::circle_outlines
00006e13 l     O .rodata	00000404 arduboy2_shapes::filled_circles
00000000 l    df *ABS*	00000000 audio_state.c
00000000 l    df *ABS*	00000000 arduboy2_eeprom.cpp
00000000 l    df *ABS*	00000000 eeprom.c
00000000 l    df *ABS*	00000000 arduboy2_text.cpp
00000000 l    df *ABS*	00000000 font_5x7.c
00000000 l    df *ABS*	00000000 arduboy2_font.cpp
00000000 l    df *ABS*	00000000 trap_report.c
00000000 l    df *ABS*	00000000 trap_lookup.c
000065ab l     F .text	00000107 open_section
000066b2 l     F .text	000000f4 read_uleb128
00000000 l    df *ABS*	00000000 string.c
00000000 l    df *ABS*	00000000 pgmspace.c
00000000 l    df *ABS*	00000000 malloc.c
00000000 l    df *ABS*	00000000 font_br5n.c
00000000 l    df *ABS*	00000000 integer.c
00000000 l    df *ABS*	00000000 
000009fe l       *ABS*	00000000 .hidden __avm_crt_termination_phase
0000a34a l       .init_array	00000000 .hidden __init_array_end
0000a34a l       .init_array	00000000 .hidden __init_array_start
0000a34a l       .fini_array	00000000 .hidden __fini_array_start
0000a34a l       .fini_array	00000000 .hidden __fini_array_end
0000011f l       *ABS*	00000000 .hidden __avm_heap_start
00005dab g     F .text	00000015 __avm_trap_entry
00000512 g     F .text	0000000e _start
00000557 g     F .text	00000129 main
00001c62 g     F .text	00000060 __avm_terminate
00001c60 g     F .text	00000002 avm_halt
00001c26 g     F .text	0000000e avm_set_frame_duration
00000680 g     F .text	00000051 button_press()
000006d1 g     F .text	0000003f button_release()
00000710 g     F .text	00000129 enemy_turn()
00000839 g     F .text	000000a2 platform_physics()
000008db g     F .text	000000fe platform_physics_float()
000009d9 g     F .text	000000b4 particle_update()
00000a8d g     F .text	0000034e tile_background()
00000ddb g     F .text	000000eb animated_actors()
00000ec6 g     F .text	000000af sprite_effects()
00000f75 g     F .text	00000068 separate_masks()
00000fdd g     F .text	00000069 raw_bitmaps()
00001046 g     F .text	0000011a vector_hud()
00001160 g     F .text	000000c8 score_text()
00001228 g     F .text	00000031 dialog_text()
00001259 g     F .text	00000059 title_text()
000012b2 g     F .text	0000003a display_transfer()
000012ec g     F .text	000001a8 game_frame()
00001494 g     F .text	00000032 framebuffer_fill()
000014c6 g     F .text	000000b0 outline_triangles()
00001576 g     F .text	000000b2 filled_triangles()
00001628 g     F .text	000000d5 outline_circles()
000016fd g     F .text	000000d7 filled_circles()
000017d4 g     F .text	000000a8 outline_rounded_rectangles()
0000187c g     F .text	000000aa filled_rounded_rectangles()
00001926 g     F .text	000000a2 outline_rectangles()
000019c8 g     F .text	000000a4 filled_rectangles()
00001a6c g     F .text	000001ba lines()
00000100 g     O .data	00000001 arduboy
00001c34 g     F .text	0000000c avm_poll_buttons
00001c40 g     F .text	00000010 avm_just_pressed
00001c50 g     F .text	00000010 avm_just_released
00004844 g     F .text	0000005e Arduboy2Base::collide(Rect, Rect)
000057c0 g     F .text	0000000b Arduboy2::clear()
00001d10 g     F .text	00000034 Arduboy2Base::drawPixel(int, int, unsigned char)
00001d44 g     F .text	0000001e Arduboy2Base::getPixel(unsigned char, unsigned char)
00000500 g       *ABS*	00000000 __avm_framebuffer
00001ccc g     F .text	00000044 Arduboy2Base::fillScreen(unsigned char)
000045ee g     F .text	00000255 Sprites::drawExternalMask(int, int, unsigned char const AS1*, unsigned char const AS1*, unsigned char, unsigned char)
00004414 g     F .text	000001da Arduboy2Base::drawBitmap(int, int, unsigned char const AS1*, unsigned char, unsigned char, unsigned char)
00001e10 g     F .text	00000257 Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)
00001d62 g     F .text	000000ae Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)
00002068 g     F .text	00000026 Arduboy2Base::drawLine(int, int, int, int, unsigned char)
00003be0 g     F .text	00000642 Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)
00004222 g     F .text	000001f2 Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)
0000011c g     O .data	00000001 Arduboy2::text_size
0000011d g     O .data	00000001 Arduboy2::text_wrap
00000118 g     O .data	00000002 Arduboy2::cursor_y
00000116 g     O .data	00000002 Arduboy2::cursor_x
00005afe g     F .text	00000112 Arduboy2::print(char const AS1*)
00005c4c g     F .text	0000015f Arduboy2::print(unsigned long, int)
00005c10 g     F .text	0000003c Arduboy2::print(long, int)
0000208e g     F .text	0000007a Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)
000032c2 g     F .text	0000091d Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)
00002108 g     F .text	00000b83 Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00002c8c g     F .text	00000636 Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00007a0b g     O .rodata	00000479 _avm_font_5x7_storage
00009fa9 g     O .rodata	000003a1 _avm_font_br5n_storage
00000000  w      *UND*	00000000 __avm_run_local_dtors
00005ee9 g     F .text	000006c2 __avm_trap_lookup
00005dc0 g     F .text	00000129 __avm_trap_report
000067a6 g     F .text	00000005 memset
00001cc2 g     F .text	00000009 Arduboy2Base::clear()
000067ab g     F .text	00000030 __avm_umulhisi3
0000682d g     F .text	0000010d __avm_udivmodsi4
00007e84 g     O .rodata	00000502 arduboy2_raw_font
00008386 g     O .rodata	0000076e arduboy2_ascii_font_2x
00008af4 g     O .rodata	00001402 arduboy2_raw_font_2x
0000011e g     O .data	00000001 Arduboy2::text_raw
0000011a g     O .data	00000001 Arduboy2::text_color
0000011b g     O .data	00000001 Arduboy2::text_background
000057cc g     F .text	0000027b Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)
00005a48 g     F .text	000000b5 Arduboy2::write(unsigned char const*, unsigned int)
00000100 g       *ABS*	00000000 __avm_static_ram_start
000067db g     F .text	00000052 __avm_mulsi3

Disassembly of section .text:

<_start>:
 d6 fe                 adjsp	-0x2
 a0                    xor	r4, r4
 50                    stsp16	[sp+0x0], r4
 d5 08                 call8	__avm_run_constructors
 d5 3d                 call8	main
 e1 45 17              call16	__avm_terminate
 e1 40 17              call16	avm_halt

<__avm_run_constructors>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 c4 4a a3              ldi16	r4, 0xa34a
 c1 00                 ldi8	r5, 0x0
 c6 4a a3              ldi16	r6, 0xa34a
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 1f                 breq8	0x1f <L1>
 f0 04 4a a3           ldi16	r0, 0xa34a
 f0 01 00              ldi8	r1, 0x0
 f0 06 4a a3           ldi16	r2, 0xa34a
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
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<main>:
 c0 10                 ldi8	r4, 0x10
 e1 ca 16              call16	avm_set_frame_duration
 d7 01                 sys	debug_break
 d7 01                 sys	debug_break
 e1 1d 01              call16	_Z12button_pressv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 14 01              breq16	0x114 <L0>
 e1 63 01              call16	_Z14button_releasev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 09 01              breq16	0x109 <L0>
 e1 97 01              call16	_Z10enemy_turnv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da fe 00              breq16	0xfe <L0>
 e1 b5 02              call16	_Z16platform_physicsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da f3 00              breq16	0xf3 <L0>
 e1 4c 03              call16	_Z22platform_physics_floatv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da e8 00              breq16	0xe8 <L0>
 e1 3f 04              call16	_Z15particle_updatev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da dd 00              breq16	0xdd <L0>
 e1 e8 04              call16	_Z15tile_backgroundv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da d2 00              breq16	0xd2 <L0>
 e1 2b 08              call16	_Z15animated_actorsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da c7 00              breq16	0xc7 <L0>
 e1 0b 09              call16	_Z14sprite_effectsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da bc 00              breq16	0xbc <L0>
 e1 af 09              call16	_Z14separate_masksv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da b1 00              breq16	0xb1 <L0>
 e1 0c 0a              call16	_Z11raw_bitmapsv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da a6 00              breq16	0xa6 <L0>
 e1 6a 0a              call16	_Z10vector_hudv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 9b 00              breq16	0x9b <L0>
 e1 79 0b              call16	_Z10score_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 90 00              breq16	0x90 <L0>
 e1 36 0c              call16	_Z11dialog_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 da 85 00              breq16	0x85 <L0>
 e1 5c 0c              call16	_Z10title_textv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 7b                 breq8	0x7b <L0>
 e1 ab 0c              call16	_Z16display_transferv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 71                 breq8	0x71 <L0>
 e1 db 0c              call16	_Z10game_framev
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 67                 breq8	0x67 <L0>
 e1 79 0e              call16	_Z16framebuffer_fillv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 5d                 breq8	0x5d <L0>
 e1 a1 0e              call16	_Z17outline_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 53                 breq8	0x53 <L0>
 e1 47 0f              call16	_Z16filled_trianglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 49                 breq8	0x49 <L0>
 e1 ef 0f              call16	_Z15outline_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 3f                 breq8	0x3f <L0>
 e1 ba 10              call16	_Z14filled_circlesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 35                 breq8	0x35 <L0>
 e1 87 11              call16	_Z26outline_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 2b                 breq8	0x2b <L0>
 e1 25 12              call16	_Z25filled_rounded_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 21                 breq8	0x21 <L0>
 e1 c5 12              call16	_Z18outline_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 17                 breq8	0x17 <L0>
 e1 5d 13              call16	_Z17filled_rectanglesv
 04                    mov	r5, r4
 c0 01                 ldi8	r4, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 d0 0d                 breq8	0xd <L0>
 e1 f7 13              call16	_Z5linesv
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
 e1 b0 15              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 ab 15              call16	avm_poll_buttons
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
 e1 9e 15              call16	avm_just_pressed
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
 e1 5c 15              call16	avm_poll_buttons
 c0 08                 ldi8	r4, 0x8
 e1 73 15              call16	avm_just_released
 f1 04                 mov	r0, r4
 c0 40                 ldi8	r4, 0x40
 e1 6c 15              call16	avm_just_released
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
 55                    stsp16	[sp+0x0], r5
 f4 71                 stsp16	[sp+0xc], r5
 7a                    stsp16	[sp+0x2], r6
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
 e1 3d 40              call16	_ZN12Arduboy2Base7collideE4RectS0_
 c1 01                 ldi8	r5, 0x1
 81                    and	r4, r5
 f2 1c                 add	r3, r4
 f0 08 06              addi.s8	r0, 0x6
 f0 0a fa              addi.s8	r2, -0x6
 f6 2a                 tst16	r2
 d1 b4                 brne8	-0x4c <L1>
 f0 35 12              ldsp16	r5, [sp+0x12]
 f4 ad                 inc16	r5
 01                    mov	r4, r5
 90                    zext8	r4
 cc 06                 cmpi.s8	r4, 0x6
 d1 a0                 brne8	-0x60 <L0>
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
 5f                    stsp16	[sp+0x0], r7
 d4 0a                 jmp8	0xa <L2>
<L0>:
 f1 20                 mov	r4, r0
<L1>:
 f2 13                 add	r2, r3
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d0 63                 breq8	0x63 <L3>
<L2>:
 f1 1a                 mov	r3, r2
 f0 0f 19              cmpi.s8	r3, 0x19
 f2 42                 sub	r2, r2
 2f                    ldsp16	r7, [sp+0x0]
 fd 57                 cmov.sge	r2, r7
 f2 27                 add	r5, r3
 f1 04                 mov	r0, r4
 f0 08 22              addi.s8	r0, 0x22
 18                    add	r6, r4
 cc df                 cmpi.s8	r4, -0x21
 d3 e0                 brslt8	-0x20 <L0>
 c4 06 07              ldi16	r4, 0x706
 f0 3c 16              stsp16	[sp+0x16], r4
 f0 3c 10              stsp16	[sp+0x10], r4
 f0 54 06 0b           ldm16	r4, [0xb06]
 f4 58                 stsp16	[sp+0x6], r4
 c0 40                 ldi8	r4, 0x40
 75                    stsp16	[sp+0x2], r5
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
 e1 96 3f              call16	_ZN12Arduboy2Base7collideE4RectS0_
 f4 12                 ldsp16	r6, [sp+0x4]
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 35                    ldsp16	r5, [sp+0x2]
 f1 20                 mov	r4, r0
 d0 a1                 breq8	-0x5f <L1>
 c6 80 0a              ldi16	r6, 0xa80
 a0                    xor	r4, r4
 f2 13                 add	r2, r3
 f4 b1                 dec16	r1
 f4 a1                 tst8	r1
 d1 9d                 brne8	-0x63 <L2>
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
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 d7 01                 sys	debug_break
 d4 08                 jmp8	0x8 <L2>
<L0>:
 f4 12                 ldsp16	r6, [sp+0x4]
<L1>:
 f4 b6                 dec16	r6
 8a                    tst8	r6
 da aa 00              breq16	0xaa <L3>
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
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f2 6a                 mov32	q3, q0
 ff 00                 fadd
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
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
 d1 a0                 brne8	-0x60 <L0>
 c4 06 07              ldi16	r4, 0x706
 f0 3c 22              stsp16	[sp+0x22], r4
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f0 54 06 0b           ldm16	r4, [0xb06]
 f0 3c 12              stsp16	[sp+0x12], r4
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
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
 e1 a9 3e              call16	_ZN12Arduboy2Base7collideE4RectS0_
 c1 01                 ldi8	r5, 0x1
 84                    and	r5, r4
 85                    tst8	r5
 f4 12                 ldsp16	r6, [sp+0x4]
 da 60 ff              breq16	-0xa0 <L1>
 f2 30                 sub	r0, r0
 f2 39                 sub	r1, r1
 f2 42                 sub	r2, r2
 f0 07 28 42           ldi16	r3, 0x4228
 f4 b6                 dec16	r6
 8a                    tst8	r6
 db 56 ff              brne16	-0xaa <L2>
<L3>:
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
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
 f0 98 02              ldm8u	r6, [0x102]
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
 e1 86 4d              call16	_ZN8Arduboy25clearEv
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
 e1 ad 12              call16	_ZN12Arduboy2Base9drawPixelEiih
 f0 09 06              addi.s8	r1, 0x6
 f0 08 06              addi.s8	r0, 0x6
 c0 90                 ldi8	r4, 0x90
 f5 04                 cmp	r0, r4
 d1 d2                 brne8	-0x2e <L1>
 d7 01                 sys	debug_break
 c0 1b                 ldi8	r4, 0x1b
 c1 11                 ldi8	r5, 0x11
 e1 cc 12              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 0a                 breq8	0xa <L2>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 e1 c4 12              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 2d 4d              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 90 09              ldm8u	r4, [0x109]
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 f0 06 3a 69           ldi16	r2, 0x693a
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
 e1 7b 0f              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 09                 brne8	0x9 <L0>
 c0 05                 ldi8	r4, 0x5
 a5                    xor	r5, r5
 e1 72 0f              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 e9 0e              call16	_ZN12Arduboy2Base10fillScreenEh
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 f0 06 5c 69           ldi16	r2, 0x695c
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
 e1 90 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 09                 brne8	0x9 <L0>
 a0                    xor	r4, r4
 c1 04                 ldi8	r5, 0x4
 e1 87 0e              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 f4 48              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 06 7e 69           ldi16	r2, 0x697e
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
 e1 e1 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 09                 breq8	0x9 <L0>
 a0                    xor	r4, r4
 c1 03                 ldi8	r5, 0x3
 e1 d8 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 4c 0d              call16	_ZN12Arduboy2Base10fillScreenEh
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f0 04 88 69           ldi16	r0, 0x6988
 f0 01 00              ldi8	r1, 0x0
 f1 13                 mov	r2, r3
 f1 2b                 mov	r6, r3
<L0>:
 5a                    stsp16	[sp+0x0], r6
 d6 fb                 adjsp	-0x5
 f0 3b 03              stsp16	[sp+0x3], r3
 c4 92 69              ldi16	r4, 0x6992
 c1 00                 ldi8	r5, 0x0
 50                    stsp16	[sp+0x0], r4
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
 e1 3e 36              call16	_ZN7Sprites16drawExternalMaskEiiPU3AS1KhS1_hh
 f4 16                 ldsp16	r6, [sp+0x5]
 d6 05                 adjsp	0x5
 f0 0a 10              addi.s8	r2, 0x10
 f4 ae                 inc16	r6
 ce 10                 cmpi.s8	r6, 0x10
 d1 d2                 brne8	-0x2e <L0>
 d7 01                 sys	debug_break
 c0 03                 ldi8	r4, 0x3
 c1 05                 ldi8	r5, 0x5
 e1 7e 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 03                 breq8	0x3 <L1>
 a0                    xor	r4, r4
 d4 0a                 jmp8	0xa <L2>
<L1>:
 c0 03                 ldi8	r4, 0x3
 c1 06                 ldi8	r5, 0x6
 e1 71 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 da 47              call16	_ZN8Arduboy25clearEv
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 c4 08 08              ldi16	r4, 0x808
 c1 01                 ldi8	r5, 0x1
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f0 03 0b              ldi8	r3, 0xb
 f0 04 9a 69           ldi16	r0, 0x699a
 f0 01 00              ldi8	r1, 0x0
<L0>:
 d6 fd                 adjsp	-0x3
 f4 0c                 ldsp16	r4, [sp+0x3]
 f4 15                 ldsp16	r5, [sp+0x5]
 50                    stsp16	[sp+0x0], r4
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
 e1 f8 33              call16	_ZN12Arduboy2Base10drawBitmapEiiPU3AS1Khhhh
 d6 03                 adjsp	0x3
 f4 aa                 inc16	r2
 f0 0e 14              cmpi.s8	r2, 0x14
 d1 d6                 brne8	-0x2a <L0>
 d7 01                 sys	debug_break
 f2 30                 sub	r0, r0
 c1 07                 ldi8	r5, 0x7
 f1 20                 mov	r4, r0
 e1 14 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 0a                 breq8	0xa <L1>
 c0 06                 ldi8	r4, 0x6
 c1 07                 ldi8	r5, 0x7
 e1 0a 0d              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 73 47              call16	_ZN8Arduboy25clearEv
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
 e1 a8 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 03                 ldi8	r5, 0x3
 c2 28                 ldi8	r6, 0x28
 c3 04                 ldi8	r7, 0x4
 f1 23                 mov	r4, r3
 f1 0f                 mov	r1, r7
 e1 e6 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0c                 ldi8	r5, 0xc
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 82 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 0d                 ldi8	r5, 0xd
 c2 20                 ldi8	r6, 0x20
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 c2 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 16                 ldi8	r5, 0x16
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 5e 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 17                 ldi8	r5, 0x17
 c2 18                 ldi8	r6, 0x18
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 9e 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 f1 20                 mov	r4, r0
 c1 20                 ldi8	r5, 0x20
 f1 2a                 mov	r6, r2
 c3 06                 ldi8	r7, 0x6
 e1 3a 0d              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 21                 ldi8	r5, 0x21
 c2 10                 ldi8	r6, 0x10
 f1 23                 mov	r4, r3
 f1 2d                 mov	r7, r1
 e1 7a 0c              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e1 65 0f              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c2 53                 ldi8	r6, 0x53
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 53 0f              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 c0 56                 ldi8	r4, 0x56
 c1 13                 ldi8	r5, 0x13
 c2 0c                 ldi8	r6, 0xc
 f1 2c                 mov	r7, r0
 e1 be 2a              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 c2 07                 ldi8	r6, 0x7
 f1 2c                 mov	r7, r0
 e1 f5 30              call16	_ZN12Arduboy2Base10fillCircleEiihh
 d7 01                 sys	debug_break
 c0 19                 ldi8	r4, 0x19
 c1 03                 ldi8	r5, 0x3
 e1 0e 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 f2 30                 sub	r0, r0
 80                    tst8	r4
 d0 1e                 breq8	0x1e <L0>
 c0 2c                 ldi8	r4, 0x2c
 c1 21                 ldi8	r5, 0x21
 e1 02 0c              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 14                 brne8	0x14 <L0>
 c0 56                 ldi8	r4, 0x56
 c1 07                 ldi8	r5, 0x7
 e1 f8 0b              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 0a                 breq8	0xa <L0>
 c0 70                 ldi8	r4, 0x70
 c1 14                 ldi8	r5, 0x14
 e1 ee 0b              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 5a 46              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 1c              stm8	[0x11c], r4
 f2 42                 sub	r2, r2
 f0 a8 1d              stm8	[0x11d], r2
 d7 01                 sys	debug_break
 f0 e8 18              stm16	[0x118], r2
 f0 e8 16              stm16	[0x116], r2
 c6 a2 69              ldi16	r6, 0x69a2
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 78 49              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 0a              stm16	[0x10a], r4
 f0 d0 0c              ldm16	r4, [0x10c]
 d6 fe                 adjsp	-0x2
 f0 01 0a              ldi8	r1, 0xa
 f0 39 00              stsp16	[sp+0x0], r1
 08                    mov	r6, r4
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 b1 4a              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 c1 0b                 ldi8	r5, 0xb
 f0 f4 18              stm16	[0x118], r5
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 a9 69              ldi16	r6, 0x69a9
 c3 00                 ldi8	r7, 0x0
 f0 e8 16              stm16	[0x116], r2
 f1 20                 mov	r4, r0
 e1 48 49              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d6 fe                 adjsp	-0x2
 c0 10                 ldi8	r4, 0x10
 50                    stsp16	[sp+0x0], r4
 c2 2e                 ldi8	r6, 0x2e
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 46 4a              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 e8 16              stm16	[0x116], r2
 c1 16                 ldi8	r5, 0x16
 f0 f4 18              stm16	[0x118], r5
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 af 69              ldi16	r6, 0x69af
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 19 49              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 d6 fe                 adjsp	-0x2
 f0 39 00              stsp16	[sp+0x0], r1
 c2 11                 ldi8	r6, 0x11
 af                    xor	r7, r7
 f1 20                 mov	r4, r0
 e1 17 4a              call16	_ZN8Arduboy25printEli
 d6 02                 adjsp	0x2
 f0 d4 0a              ldm16	r5, [0x10a]
 14                    add	r5, r4
 f0 f4 0a              stm16	[0x10a], r5
 c6 b3 69              ldi16	r6, 0x69b3
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 f2 48              call16	_ZN8Arduboy25printEPU3AS1Kc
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
 e1 95 45              call16	_ZN8Arduboy25clearEv
 c0 01                 ldi8	r4, 0x1
 f0 b0 1d              stm8	[0x11d], r4
 f0 b0 1c              stm8	[0x11c], r4
 d7 01                 sys	debug_break
 c6 b7 69              ldi16	r6, 0x69b7
 c3 00                 ldi8	r7, 0x0
 c4 00 01              ldi16	r4, 0x100
 e1 be 48              call16	_ZN8Arduboy25printEPU3AS1Kc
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
 e1 63 45              call16	_ZN8Arduboy25clearEv
 c0 09                 ldi8	r4, 0x9
 f0 f0 16              stm16	[0x116], r4
 c0 02                 ldi8	r4, 0x2
 f0 b0 1c              stm8	[0x11c], r4
 c0 0c                 ldi8	r4, 0xc
 f0 f0 18              stm16	[0x118], r4
 d7 01                 sys	debug_break
 c6 ec 69              ldi16	r6, 0x69ec
 c3 00                 ldi8	r7, 0x0
 f0 04 00 01           ldi16	r0, 0x100
 f1 20                 mov	r4, r0
 e1 82 48              call16	_ZN8Arduboy25printEPU3AS1Kc
 f0 f0 0a              stm16	[0x10a], r4
 c0 01                 ldi8	r4, 0x1
 f0 b0 1c              stm8	[0x11c], r4
 c0 27                 ldi8	r4, 0x27
 f0 f0 16              stm16	[0x116], r4
 c0 2a                 ldi8	r4, 0x2a
 f0 f0 18              stm16	[0x118], r4
 c6 f6 69              ldi16	r6, 0x69f6
 c3 00                 ldi8	r7, 0x0
 f1 20                 mov	r4, r0
 e1 66 48              call16	_ZN8Arduboy25printEPU3AS1Kc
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
 e1 14 0a              call16	_ZN12Arduboy2Base10fillScreenEh
 d6 ff                 adjsp	-0x1
 f2 30                 sub	r0, r0
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0c                 ldi8	r4, 0xc
 c1 12                 ldi8	r5, 0x12
 c2 2b                 ldi8	r6, 0x2b
 c3 0d                 ldi8	r7, 0xd
 e1 98 0a              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d7 01                 sys	debug_break
 c0 01                 ldi8	r4, 0x1
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 e1 69 0a              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 0a                 brne8	0xa <L0>
 c0 7f                 ldi8	r4, 0x7f
 c1 3f                 ldi8	r5, 0x3f
 e1 5f 0a              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 39 09              call16	avm_poll_buttons
 d7 01                 sys	debug_break
 e1 34 09              call16	avm_poll_buttons
 c1 40                 ldi8	r5, 0x40
 d7 29                 sys	buttons
 81                    and	r4, r5
 f1 0a                 mov	r1, r2
 f0 09 03              addi.s8	r1, 0x3
 80                    tst8	r4
 fb 0a                 cmov.eq	r1, r2
 f0 02 08              ldi8	r2, 0x8
 f1 22                 mov	r4, r2
 e1 2b 09              call16	avm_just_pressed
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
 80                    tst8	r4
 fb 75                 cmov.ne	r6, r5
 5a                    stsp16	[sp+0x0], r6
 f0 39 10              stsp16	[sp+0x10], r1
 f0 39 0a              stsp16	[sp+0xa], r1
 f0 3e 12              stsp16	[sp+0x12], r6
 f4 72                 stsp16	[sp+0xc], r6
 f0 14 0a              leasp	r4, 0xa
 f0 15 04              leasp	r5, 0x4
 e1 f6 34              call16	_ZN12Arduboy2Base7collideE4RectS0_
 f9 8c                 and	r4, r3
 f2 20                 add	r4, r0
 70                    stsp16	[sp+0x2], r4
 f0 e4 0f              stm16	[0x10f], r1
 f0 b0 0e              stm8	[0x10e], r4
 e1 64 44              call16	_ZN8Arduboy25clearEv
 d6 ff                 adjsp	-0x1
 f0 2b 00              stsp8	[sp+0x0], r3
 f2 30                 sub	r0, r0
 c1 30                 ldi8	r5, 0x30
 c2 80                 ldi8	r6, 0x80
 c3 10                 ldi8	r7, 0x10
 f1 20                 mov	r4, r0
 e1 f4 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c1 33                 ldi8	r5, 0x33
 f1 20                 mov	r4, r0
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 e2 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 0d                 ldi8	r4, 0xd
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 d0 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 1a                 ldi8	r4, 0x1a
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 be 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 27                 ldi8	r4, 0x27
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 ac 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 34                 ldi8	r4, 0x34
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 9a 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 41                 ldi8	r4, 0x41
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 88 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 4e                 ldi8	r4, 0x4e
 c1 35                 ldi8	r5, 0x35
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 76 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 5b                 ldi8	r4, 0x5b
 c1 36                 ldi8	r5, 0x36
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 64 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 68                 ldi8	r4, 0x68
 c1 33                 ldi8	r5, 0x33
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 52 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 28 00              stsp8	[sp+0x0], r0
 c0 75                 ldi8	r4, 0x75
 c1 34                 ldi8	r5, 0x34
 f1 2a                 mov	r6, r2
 f1 2f                 mov	r7, r3
 e1 40 09              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
 f0 06 fe 69           ldi16	r2, 0x69fe
 f0 03 00              ldi8	r3, 0x0
 aa                    xor	r6, r6
 f1 21                 mov	r4, r1
 25                    ldsp16	r5, [sp+0x0]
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
 c6 08 6a              ldi16	r6, 0x6a08
 c3 00                 ldi8	r7, 0x0
 f0 e0 18              stm16	[0x118], r0
 f0 e0 16              stm16	[0x116], r0
 f0 06 00 01           ldi16	r2, 0x100
 f1 22                 mov	r4, r2
 e1 a1 46              call16	_ZN8Arduboy25printEPU3AS1Kc
 30                    ldsp16	r4, [sp+0x2]
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 d6 fe                 adjsp	-0x2
 c0 0a                 ldi8	r4, 0xa
 50                    stsp16	[sp+0x0], r4
 f1 22                 mov	r4, r2
 e1 e0 47              call16	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 a0                    xor	r4, r4
 d7 1d                 sys	display
 d7 01                 sys	debug_break
 f0 d0 0f              ldm16	r4, [0x10f]
 cc 33                 cmpi.s8	r4, 0x33
 d1 11                 brne8	0x11 <L0>
 f0 90 0e              ldm8u	r4, [0x10e]
 cc 03                 cmpi.s8	r4, 0x3
 d1 0a                 brne8	0xa <L0>
 c0 33                 ldi8	r4, 0x33
 c1 28                 ldi8	r5, 0x28
 e1 bc 08              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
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
 e1 27 43              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 01              ldi8	r0, 0x1
 f1 20                 mov	r4, r0
 e1 29 08              call16	_ZN12Arduboy2Base10fillScreenEh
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
 d1 05                 brne8	0x5 <L1>
 f9 c0                 and	r6, r0
 8a                    tst8	r6
 d1 ef                 brne8	-0x11 <L0>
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
 e1 f1 42              call16	_ZN8Arduboy25clearEv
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
 55                    stsp16	[sp+0x0], r5
 f1 24                 mov	r5, r0
 f9 a8                 and	r5, r2
 f1 1a                 mov	r3, r2
 f1 2d                 mov	r7, r1
 f0 02 13              ldi8	r2, 0x13
 f9 e9                 or	r7, r2
 cb 04                 addi.s8	r7, 0x4
 9f                    zext8	r7
 1d                    add	r7, r5
 7f                    stsp16	[sp+0x2], r7
 1a                    add	r6, r6
 98                    or	r6, r4
 0d                    mov	r7, r5
 f0 02 06              ldi8	r2, 0x6
 f9 e9                 or	r7, r2
 f0 02 04              ldi8	r2, 0x4
 f9 a9                 or	r5, r2
 f9 89                 or	r4, r2
 ca 14                 addi.s8	r6, 0x14
 e1 7d 0b              call16	_ZN12Arduboy2Base12drawTriangleEiiiiiih
 f1 13                 mov	r2, r3
 d6 05                 adjsp	0x5
 f0 08 08              addi.s8	r0, 0x8
 f4 a9                 inc16	r1
 f0 0d 08              cmpi.s8	r1, 0x8
 d1 b9                 brne8	-0x47 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 28                 and	r1, r2
 f0 02 60              ldi8	r2, 0x60
 50                    stsp16	[sp+0x0], r4
 f9 50                 and	r2, r4
 f1 22                 mov	r4, r2
 c2 04                 ldi8	r6, 0x4
 92                    or	r4, r6
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 e1 0a 08              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2b                 breq8	0x2b <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 00 08              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 24                 brne8	0x24 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 f0 07              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 17                 brne8	0x17 <L4>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 f1 13                 mov	r2, r3
 d1 c1                 brne8	-0x3f <L1>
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
 e1 41 42              call16	_ZN8Arduboy25clearEv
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
 55                    stsp16	[sp+0x0], r5
 f1 25                 mov	r5, r1
 f9 a8                 and	r5, r2
 f1 1a                 mov	r3, r2
 f1 2c                 mov	r7, r0
 f0 02 13              ldi8	r2, 0x13
 f9 e9                 or	r7, r2
 cb 04                 addi.s8	r7, 0x4
 9f                    zext8	r7
 1d                    add	r7, r5
 7f                    stsp16	[sp+0x2], r7
 1a                    add	r6, r6
 98                    or	r6, r4
 0d                    mov	r7, r5
 f0 02 06              ldi8	r2, 0x6
 f9 e9                 or	r7, r2
 f0 02 04              ldi8	r2, 0x4
 f9 a9                 or	r5, r2
 f9 89                 or	r4, r2
 ca 14                 addi.s8	r6, 0x14
 e1 01 1d              call16	_ZN12Arduboy2Base12fillTriangleEiiiiiih
 f1 13                 mov	r2, r3
 d6 05                 adjsp	0x5
 f0 09 08              addi.s8	r1, 0x8
 f4 a8                 inc16	r0
 f0 0c 08              cmpi.s8	r0, 0x8
 d1 b9                 brne8	-0x47 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 28                 and	r1, r2
 f0 02 60              ldi8	r2, 0x60
 50                    stsp16	[sp+0x0], r4
 f9 50                 and	r2, r4
 f1 22                 mov	r4, r2
 c2 04                 ldi8	r6, 0x4
 92                    or	r4, r6
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 e1 5a 07              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2d                 breq8	0x2d <L2>
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 50 07              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 51                 or	r2, r4
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 40 07              call16	_ZN12Arduboy2Base8getPixelEhh
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 17                 brne8	0x17 <L4>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 f1 13                 mov	r2, r3
 d1 bf                 brne8	-0x41 <L1>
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
 e1 8f 41              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 9c 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 8e 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 80 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 75 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 6a 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 5c 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 51 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 46 25              call16	_ZN12Arduboy2Base10drawCircleEiihh
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 f1 22                 mov	r4, r2
<L0>:
 f0 01 60              ldi8	r1, 0x60
 f1 26                 mov	r5, r2
 f9 a4                 and	r5, r1
 f0 38 02              stsp16	[sp+0x2], r0
 f2 24                 add	r5, r0
 50                    stsp16	[sp+0x0], r4
 f9 30                 and	r1, r4
 f1 19                 mov	r3, r1
 c0 0f                 ldi8	r4, 0xf
 f9 71                 or	r3, r4
 95                    zext8	r5
 f1 23                 mov	r4, r3
 e1 89 06              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 80                    tst8	r4
 d0 2c                 breq8	0x2c <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 7a 06              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 25                 brne8	0x25 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 6c 06              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 1a                 brne8	0x1a <L3>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 b0                 dec16	r0
 f0 0a 08              addi.s8	r2, 0x8
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 b5                 brne8	-0x4b <L0>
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
 e1 ba 40              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 f0 00 0f              ldi8	r0, 0xf
 c2 05                 ldi8	r6, 0x5
 f0 01 01              ldi8	r1, 0x1
 f1 20                 mov	r4, r0
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 09 2b              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 03 2f              ldi8	r3, 0x2f
 c2 06                 ldi8	r6, 0x6
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 fb 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 02 4f              ldi8	r2, 0x4f
 c2 07                 ldi8	r6, 0x7
 f1 22                 mov	r4, r2
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 ed 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c0 6f                 ldi8	r4, 0x6f
 c2 08                 ldi8	r6, 0x8
 f1 24                 mov	r5, r0
 f1 2d                 mov	r7, r1
 e1 e2 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 09                 ldi8	r6, 0x9
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 d7 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f0 00 0a              ldi8	r0, 0xa
 f1 23                 mov	r4, r3
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 e1 c9 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0b                 ldi8	r6, 0xb
 f1 22                 mov	r4, r2
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 be 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 c2 0c                 ldi8	r6, 0xc
 c0 6f                 ldi8	r4, 0x6f
 f1 27                 mov	r5, r3
 f1 2d                 mov	r7, r1
 e1 b3 2a              call16	_ZN12Arduboy2Base10fillCircleEiihh
 f2 42                 sub	r2, r2
 d7 01                 sys	debug_break
 f1 22                 mov	r4, r2
<L0>:
 f0 01 60              ldi8	r1, 0x60
 f1 26                 mov	r5, r2
 f9 a4                 and	r5, r1
 f0 38 02              stsp16	[sp+0x2], r0
 f2 24                 add	r5, r0
 50                    stsp16	[sp+0x0], r4
 f9 30                 and	r1, r4
 f1 19                 mov	r3, r1
 c0 0f                 ldi8	r4, 0xf
 f9 71                 or	r3, r4
 95                    zext8	r5
 f1 23                 mov	r4, r3
 e1 b4 05              call16	_ZN12Arduboy2Base8getPixelEhh
 f0 00 20              ldi8	r0, 0x20
 f9 08                 and	r0, r2
 80                    tst8	r4
 d0 2e                 breq8	0x2e <L1>
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 e1 a5 05              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 27                 brne8	0x27 <L2>
 c0 0f                 ldi8	r4, 0xf
 f9 11                 or	r0, r4
 f1 23                 mov	r4, r3
 f1 24                 mov	r5, r0
 e1 97 05              call16	_ZN12Arduboy2Base8getPixelEhh
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 1a                 brne8	0x1a <L3>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 30 02              ldsp16	r0, [sp+0x2]
 f4 b0                 dec16	r0
 f0 0a 08              addi.s8	r2, 0x8
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 b3                 brne8	-0x4d <L0>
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
 e1 e3 3f              call16	_ZN8Arduboy25clearEv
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
 9f                    zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 f6 08              call16	_ZN12Arduboy2Base13drawRoundRectEiihhhh
 c3 20                 ldi8	r7, 0x20
 d6 02                 adjsp	0x2
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 c5                 brne8	-0x3b <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 3c                 and	r1, r7
 f0 03 60              ldi8	r3, 0x60
 50                    stsp16	[sp+0x0], r4
 f9 70                 and	r3, r4
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 f1 22                 mov	r4, r2
 e1 02 05              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 29                 breq8	0x29 <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 f8 04              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 22                 brne8	0x22 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 ea 04              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 17                 brne8	0x17 <L4>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c3 20                 ldi8	r7, 0x20
 d1 be                 brne8	-0x42 <L1>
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
 e1 3b 3f              call16	_ZN8Arduboy25clearEv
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
 9f                    zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 d2 13              call16	_ZN12Arduboy2Base13fillRoundRectEiihhhh
 c3 20                 ldi8	r7, 0x20
 d6 02                 adjsp	0x2
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 c5                 brne8	-0x3b <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 20                 mov	r4, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 3c                 and	r1, r7
 f0 03 60              ldi8	r3, 0x60
 50                    stsp16	[sp+0x0], r4
 f9 70                 and	r3, r4
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 f1 22                 mov	r4, r2
 e1 5a 04              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2b                 breq8	0x2b <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 50 04              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 24                 brne8	0x24 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 42 04              call16	_ZN12Arduboy2Base8getPixelEhh
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 17                 brne8	0x17 <L4>
 20                    ldsp16	r4, [sp+0x0]
 c8 20                 addi.s8	r4, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c3 20                 ldi8	r7, 0x20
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

<outline_rectangles()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fe                 adjsp	-0x2
 e1 91 3e              call16	_ZN8Arduboy25clearEv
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
 9f                    zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 b4 04              call16	_ZN12Arduboy2Base8drawRectEiihhh
 c2 04                 ldi8	r6, 0x4
 c0 20                 ldi8	r4, 0x20
 d6 01                 adjsp	0x1
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 d0                 brne8	-0x30 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 24                 mov	r5, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 30                 and	r1, r4
 f0 03 60              ldi8	r3, 0x60
 55                    stsp16	[sp+0x0], r5
 f9 74                 and	r3, r5
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 f1 22                 mov	r4, r2
 e1 b8 03              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2b                 breq8	0x2b <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 ae 03              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 24                 brne8	0x24 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 a0 03              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 19                 brne8	0x19 <L4>
 25                    ldsp16	r5, [sp+0x0]
 c9 20                 addi.s8	r5, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
 d1 be                 brne8	-0x42 <L1>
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
 e1 ef 3d              call16	_ZN8Arduboy25clearEv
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
 9f                    zext8	r7
 1a                    add	r6, r6
 ca 14                 addi.s8	r6, 0x14
 e1 64 03              call16	_ZN12Arduboy2Base8fillRectEiihhh
 c2 04                 ldi8	r6, 0x4
 c0 20                 ldi8	r4, 0x20
 d6 01                 adjsp	0x1
 f4 aa                 inc16	r2
 f4 a8                 inc16	r0
 f0 0b 08              addi.s8	r3, 0x8
 f0 0f 40              cmpi.s8	r3, 0x40
 d1 d0                 brne8	-0x30 <L0>
 f2 30                 sub	r0, r0
 d7 01                 sys	debug_break
 f1 24                 mov	r5, r0
<L1>:
 f1 08                 mov	r1, r0
 f9 30                 and	r1, r4
 f0 03 60              ldi8	r3, 0x60
 55                    stsp16	[sp+0x0], r5
 f9 74                 and	r3, r5
 c0 0f                 ldi8	r4, 0xf
 f1 13                 mov	r2, r3
 f9 51                 or	r2, r4
 f1 25                 mov	r5, r1
 96                    or	r5, r6
 f1 22                 mov	r4, r2
 e1 16 03              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2d                 breq8	0x2d <L2>
 f1 23                 mov	r4, r3
 f1 25                 mov	r5, r1
 e1 0c 03              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 26                 brne8	0x26 <L3>
 c0 0f                 ldi8	r4, 0xf
 f9 31                 or	r1, r4
 f1 22                 mov	r4, r2
 f1 25                 mov	r5, r1
 e1 fe 02              call16	_ZN12Arduboy2Base8getPixelEhh
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 d1 19                 brne8	0x19 <L4>
 25                    ldsp16	r5, [sp+0x0]
 c9 20                 addi.s8	r5, 0x20
 f0 08 08              addi.s8	r0, 0x8
 f0 0c 40              cmpi.s8	r0, 0x40
 c0 20                 ldi8	r4, 0x20
 c2 04                 ldi8	r6, 0x4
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

<lines()>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 e1 4d 3d              call16	_ZN8Arduboy25clearEv
 d7 01                 sys	debug_break
 d6 ff                 adjsp	-0x1
 f0 01 01              ldi8	r1, 0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 00 03              ldi8	r0, 0x3
 c2 1c                 ldi8	r6, 0x1c
 c1 04                 ldi8	r5, 0x4
 f1 20                 mov	r4, r0
 0d                    mov	r7, r5
 e1 de 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 02 02              ldi8	r2, 0x2
 c0 25                 ldi8	r4, 0x25
 f0 03 0e              ldi8	r3, 0xe
 f1 26                 mov	r5, r2
 08                    mov	r6, r4
 f1 2f                 mov	r7, r3
 e1 c7 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 43                 ldi8	r4, 0x43
 c2 5c                 ldi8	r6, 0x5c
 c3 0d                 ldi8	r7, 0xd
 f1 26                 mov	r5, r2
 e1 b5 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 c2 63                 ldi8	r6, 0x63
 f1 27                 mov	r5, r3
 f1 2e                 mov	r7, r2
 e1 a3 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 14                 ldi8	r5, 0x14
 f1 20                 mov	r4, r0
 f0 00 1c              ldi8	r0, 0x1c
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 8f 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 12              ldi8	r3, 0x12
 f0 02 1e              ldi8	r2, 0x1e
 c0 25                 ldi8	r4, 0x25
 f1 27                 mov	r5, r3
 08                    mov	r6, r4
 f1 2e                 mov	r7, r2
 e1 78 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 1d                 ldi8	r7, 0x1d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 66 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 54 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 24                 ldi8	r5, 0x24
 c0 03                 ldi8	r4, 0x3
 f1 28                 mov	r6, r0
 0d                    mov	r7, r5
 e1 43 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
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
 e1 2a 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 2d                 ldi8	r7, 0x2d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 18 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 06 05              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c1 34                 ldi8	r5, 0x34
 c0 03                 ldi8	r4, 0x3
 c2 1c                 ldi8	r6, 0x1c
 0d                    mov	r7, r5
 e1 f5 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 f0 03 32              ldi8	r3, 0x32
 f0 02 3e              ldi8	r2, 0x3e
 f1 20                 mov	r4, r0
 f1 27                 mov	r5, r3
 f1 28                 mov	r6, r0
 f1 2e                 mov	r7, r2
 e1 dd 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c3 3d                 ldi8	r7, 0x3d
 c0 43                 ldi8	r4, 0x43
 f1 27                 mov	r5, r3
 c2 5c                 ldi8	r6, 0x5c
 e1 cb 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c0 68                 ldi8	r4, 0x68
 f1 26                 mov	r5, r2
 c2 63                 ldi8	r6, 0x63
 f1 2f                 mov	r7, r3
 e1 b9 04              call16	_ZN12Arduboy2Base8drawLineEiiiih
 d6 01                 adjsp	0x1
 f2 4b                 sub	r3, r3
 d7 01                 sys	debug_break
 f1 13                 mov	r2, r3
<L0>:
 f1 26                 mov	r5, r2
 c0 04                 ldi8	r4, 0x4
 94                    or	r5, r4
 95                    zext8	r5
 c0 10                 ldi8	r4, 0x10
 e1 82 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 5a                 breq8	0x5a <L1>
 c1 08                 ldi8	r5, 0x8
 f9 a9                 or	r5, r2
 95                    zext8	r5
 c0 25                 ldi8	r4, 0x25
 e1 75 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 4d                 breq8	0x4d <L1>
 f1 02                 mov	r0, r2
 c0 02                 ldi8	r4, 0x2
 f9 11                 or	r0, r4
 f1 70                 zext8	r0
 c0 43                 ldi8	r4, 0x43
 f1 24                 mov	r5, r0
 e1 63 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 3b                 breq8	0x3b <L1>
 f1 26                 mov	r5, r2
 c0 0d                 ldi8	r4, 0xd
 94                    or	r5, r4
 95                    zext8	r5
 c0 5c                 ldi8	r4, 0x5c
 e1 55 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 2d                 breq8	0x2d <L1>
 c0 63                 ldi8	r4, 0x63
 f1 24                 mov	r5, r0
 e1 4b 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 23                 breq8	0x23 <L1>
 f1 26                 mov	r5, r2
 c0 0e                 ldi8	r4, 0xe
 94                    or	r5, r4
 95                    zext8	r5
 c0 68                 ldi8	r4, 0x68
 e1 3d 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d0 15                 breq8	0x15 <L1>
 f1 26                 mov	r5, r2
 95                    zext8	r5
 c0 40                 ldi8	r4, 0x40
 e1 32 01              call16	_ZN12Arduboy2Base8getPixelEhh
 80                    tst8	r4
 d1 0a                 brne8	0xa <L1>
 f0 0a 10              addi.s8	r2, 0x10
 f0 0e 40              cmpi.s8	r2, 0x40
 d1 9a                 brne8	-0x66 <L0>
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
 8a                    tst8	r6
 f8 06                 cset.eq	r6
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 82                    and	r4, r6
 ef                    ret

<avm_just_released>:
 f0 94 14              ldm8u	r5, [0x114]
 84                    and	r5, r4
 f0 98 15              ldm8u	r6, [0x115]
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
 e1 89 e3              call16	-7287 <__avm_run_local_dtors>
<L0>:
 c4 4a a3              ldi16	r4, 0xa34a
 c1 00                 ldi8	r5, 0x0
 c6 4a a3              ldi16	r6, 0xa34a
 c3 00                 ldi8	r7, 0x0
 f0 69 c8              cmp32	q3, q2
 d0 26                 breq8	0x26 <L2>
 f0 06 4a a3           ldi16	r2, 0xa34a
 f0 03 00              ldi8	r3, 0x0
 c4 fd ff              ldi16	r4, 0xfffd
 c5 ff ff              ldi16	r5, 0xffff
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f0 04 4a a3           ldi16	r0, 0xa34a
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
 e1 45 e3              call16	-7355 <__avm_run_local_dtors>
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
 80                    tst8	r4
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
 80                    tst8	r4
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
 70                    stsp16	[sp+0x2], r4
 f1 23                 mov	r4, r3
 f2 50                 sub	r4, r0
 50                    stsp16	[sp+0x0], r4
 d4 04                 jmp8	0x4 <L4>
<L3>:
 f5 22                 cmp	r4, r2
 d9 ac                 brsge8	-0x54 <L1>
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
 35                    ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 25                    ldsp16	r5, [sp+0x0]
<L5>:
 ed c2 20              ld8u	r6, [r1+0]
 ab                    xor	r6, r7
 f0 6d c3              st8	[r1+], r6
 f4 b5                 dec16	r5
 f6 2d                 tst16	r5
 d1 f3                 brne8	-0xd <L5>
 f5 22                 cmp	r4, r2
 d3 c1                 brslt8	-0x3f <L4>
 e0 6a ff              jmp16	-150 <L1>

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
 df 3a 02              brsge16	0x23a <L13>
 c1 7f                 ldi8	r5, 0x7f
 f5 26                 cmp	r5, r2
 de 33 02              brslt16	0x233 <L13>
 f4 a3                 tst8	r3
 da 2e 02              breq16	0x22e <L13>
 f4 a0                 tst8	r0
 da 29 02              breq16	0x229 <L13>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 f2 57                 sub	r5, r3
 f5 26                 cmp	r5, r2
 df 20 02              brsge16	0x220 <L13>
 04                    mov	r5, r4
 f2 54                 sub	r5, r0
 f4 38                 ldsp16	r4, [sp+0xe]
 34                    cmp	r5, r4
 df 17 02              brsge16	0x217 <L13>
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
 e0 e4 01              jmp16	484 <L13>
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
 e0 c0 01              jmp16	448 <L13>
<L1>:
 f0 3b 00              stsp16	[sp+0x0], r3
 f0 38 04              stsp16	[sp+0x4], r0
 f0 3a 02              stsp16	[sp+0x2], r2
 f4 38                 ldsp16	r4, [sp+0xe]
 f6 2c                 tst16	r4
 d3 66                 brslt8	0x66 <L5>
 35                    ldsp16	r5, [sp+0x2]
 01                    mov	r4, r5
 2a                    ldsp16	r6, [sp+0x0]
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
 dc 44 01              brult16	0x144 <L13>
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f2 14                 add	r2, r4
 f4 b2                 dec16	r2
 f0 0e 40              cmpi.s8	r2, 0x40
 d8 63                 bruge8	0x63 <L9>
 3a                    ldsp16	r6, [sp+0x2]
 02                    mov	r4, r6
 25                    ldsp16	r5, [sp+0x0]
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
 d9 3b                 brsge8	0x3b <L9>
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
 d4 bf                 jmp8	-0x41 <L6>
<L9>:
 f4 10                 ldsp16	r4, [sp+0x4]
 cc 02                 cmpi.s8	r4, 0x2
 c1 7f                 ldi8	r5, 0x7f
 3a                    ldsp16	r6, [sp+0x2]
 da cb 00              breq16	0xcb <L13>
 c8 fe                 addi.s8	r4, -0x2
 f4 50                 stsp16	[sp+0x4], r4
 f4 38                 ldsp16	r4, [sp+0xe]
 f4 ac                 inc16	r4
 f4 68                 stsp16	[sp+0xa], r4
 36                    cmp	r5, r6
 d2 57                 brult8	0x57 <L11>
 f4 38                 ldsp16	r4, [sp+0xe]
 cc 3f                 cmpi.s8	r4, 0x3f
 d9 51                 brsge8	0x51 <L11>
 f4 11                 ldsp16	r5, [sp+0x4]
 95                    zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f4 3a                 ldsp16	r6, [sp+0xe]
 38                    cmp	r6, r4
 d3 47                 brslt8	0x47 <L11>
 f4 2a                 ldsp16	r6, [sp+0xa]
 ce 01                 cmpi.s8	r6, 0x1
 a0                    xor	r4, r4
 fd 66                 cmov.sge	r4, r6
 16                    add	r5, r6
 f0 01 40              ldi8	r1, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fd 0d                 cmov.slt	r1, r5
 f5 21                 cmp	r4, r1
 d9 34                 brsge8	0x34 <L11>
 c6 00 05              ldi16	r6, 0x500
 35                    ldsp16	r5, [sp+0x2]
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
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f0 31 02              ldsp16	r1, [sp+0x2]
 f4 11                 ldsp16	r5, [sp+0x4]
 af                    xor	r7, r7
 f0 00 7f              ldi8	r0, 0x7f
 d2 59                 brult8	0x59 <L13>
 f4 3a                 ldsp16	r6, [sp+0xe]
 ce 3f                 cmpi.s8	r6, 0x3f
 d9 53                 brsge8	0x53 <L13>
 f2 0c                 add	r1, r4
 f4 b1                 dec16	r1
 f5 01                 cmp	r0, r1
 d2 4b                 brult8	0x4b <L13>
 95                    zext8	r5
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
 00                    nop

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
 e1 21 28              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 d4 08                 jmp8	0x8 <L2>
<L0>:
 e1 92 2a              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 d4 03                 jmp8	0x3 <L2>
<L1>:
 e1 03 2d              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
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
 8f                    tst8	r7
 75                    stsp16	[sp+0x2], r5
 50                    stsp16	[sp+0x0], r4
 f1 29                 mov	r6, r1
 d0 1f                 breq8	0x1f <L0>
 cf 01                 cmpi.s8	r7, 0x1
 d1 36                 brne8	0x36 <L1>
 f1 2c                 mov	r7, r0
 e1 eb 27              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 e0 27              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 e1 d7 27              call16	_ZN12_GLOBAL__N_14lineILh1EEEviiii
 d4 34                 jmp8	0x34 <L2>
<L0>:
 f1 2c                 mov	r7, r0
 e1 46 2a              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 3b 2a              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 e1 32 2a              call16	_ZN12_GLOBAL__N_14lineILh0EEEviiii
 d4 19                 jmp8	0x19 <L2>
<L1>:
 f1 2c                 mov	r7, r0
 e1 a1 2c              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
 f1 21                 mov	r4, r1
 f1 24                 mov	r5, r0
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 e1 96 2c              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
 f1 23                 mov	r4, r3
 f1 26                 mov	r5, r2
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 e1 8d 2c              call16	_ZN12_GLOBAL__N_14lineILh2EEEviiii
<L2>:
 d6 04                 adjsp	0x4
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

<Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 d6                 adjsp	-0x2a
 5f                    stsp16	[sp+0x0], r7
 f1 06                 mov	r0, r6
 f1 0c                 mov	r1, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 f8 24                 cset.slt	r4
 75                    stsp16	[sp+0x2], r5
 cd 40                 cmpi.s8	r5, 0x40
 f8 2d                 cset.sge	r5
 94                    or	r5, r4
 f0 1c 35              ldsp8u	r4, [sp+0x35]
 f4 50                 stsp16	[sp+0x4], r4
 f0 1e 36              ldsp8u	r6, [sp+0x36]
 8a                    tst8	r6
 c3 01                 ldi8	r7, 0x1
 da 8d 02              breq16	0x28d <L6>
 ce 02                 cmpi.s8	r6, 0x2
 da e9 00              breq16	0xe9 <L0>
 ce 01                 cmpi.s8	r6, 0x1
 f1 18                 mov	r3, r0
 87                    and	r5, r7
 db 68 03              brne16	0x368 <L7>
 85                    tst8	r5
 db fd 08              brne16	0x8fd <L35>
 a5                    xor	r5, r5
 09                    mov	r6, r5
 f2 5b                 sub	r6, r3
 f5 29                 cmp	r6, r1
 df f4 08              brsge16	0x8f4 <L35>
 09                    mov	r6, r5
 2f                    ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 3f                    ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 df ec 08              brsge16	0x8ec <L35>
 30                    ldsp16	r4, [sp+0x2]
 0c                    mov	r7, r4
 2a                    ldsp16	r6, [sp+0x0]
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
 df c6 08              brsge16	0x8c6 <L35>
 f5 16                 cmp	r2, r6
 df c1 08              brsge16	0x8c1 <L35>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f5 1a                 cmp	r3, r2
 fc 13                 cmov.ult	r2, r3
 f4 8a                 lsr16.1	r2
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 22                 cmp	r4, r2
 fc 14                 cmov.ult	r2, r4
 f4 a2                 tst8	r2
 da 6f 08              breq16	0x86f <L33>
 f0 0f 02              cmpi.s8	r3, 0x2
 da 69 08              breq16	0x869 <L33>
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 da 63 08              breq16	0x863 <L33>
 f1 2b                 mov	r6, r3
 f1 1a                 mov	r3, r2
 f4 83                 lsl16.1	r3
 f2 5b                 sub	r6, r3
 9a                    zext8	r6
 f1 02                 mov	r0, r2
 f1 70                 zext8	r0
 f1 21                 mov	r4, r1
 f2 20                 add	r4, r0
 f4 50                 stsp16	[sp+0x4], r4
 c3 01                 ldi8	r7, 0x1
 35                    ldsp16	r5, [sp+0x2]
 d7 27                 sys	draw_filled_rect_white
 f4 19                 ldsp16	r5, [sp+0x6]
 f4 b5                 dec16	r5
 d7 27                 sys	draw_filled_rect_white
 2f                    ldsp16	r7, [sp+0x0]
 f2 5f                 sub	r7, r3
 f0 33 02              ldsp16	r3, [sp+0x2]
 f2 18                 add	r3, r0
 9f                    zext8	r7
 f1 27                 mov	r5, r3
 c2 01                 ldi8	r6, 0x1
 f1 21                 mov	r4, r1
 d7 27                 sys	draw_filled_rect_white
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 b4                 dec16	r4
 d7 27                 sys	draw_filled_rect_white
 f0 38 00              stsp16	[sp+0x0], r0
 f0 0c 01              cmpi.s8	r0, 0x1
 da 63 08              breq16	0x863 <L35>
 20                    ldsp16	r4, [sp+0x0]
 cc 11                 cmpi.s8	r4, 0x11
 dd 8a 0a              bruge16	0xa8a <L53>
 f1 22                 mov	r4, r2
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 15 72              ldi16	r4, 0x7215
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 f0 06 37 72           ldi16	r2, 0x7237
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 35                    ldsp16	r5, [sp+0x2]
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
 e0 20 08              jmp16	2080 <L35>
<L0>:
 87                    and	r5, r7
 85                    tst8	r5
 f1 20                 mov	r4, r0
 db 19 08              brne16	0x819 <L35>
 f2 42                 sub	r2, r2
 f1 26                 mov	r5, r2
 24                    sub	r5, r4
 f5 25                 cmp	r5, r1
 df 0f 08              brsge16	0x80f <L35>
 f1 26                 mov	r5, r2
 2a                    ldsp16	r6, [sp+0x0]
 26                    sub	r5, r6
 3a                    ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 df 06 08              brsge16	0x806 <L35>
 3f                    ldsp16	r7, [sp+0x2]
 0b                    mov	r6, r7
 25                    ldsp16	r5, [sp+0x0]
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
 df d6 07              brsge16	0x7d6 <L35>
 f4 19                 ldsp16	r5, [sp+0x6]
 f5 25                 cmp	r5, r1
 df cf 07              brsge16	0x7cf <L35>
 25                    ldsp16	r5, [sp+0x0]
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 f4 8d                 lsr16.1	r5
 f4 13                 ldsp16	r7, [sp+0x4]
 3d                    cmp	r7, r5
 fc 2f                 cmov.ult	r5, r7
 85                    tst8	r5
 da 45 07              breq16	0x745 <L31>
 cc 02                 cmpi.s8	r4, 0x2
 da 40 07              breq16	0x740 <L31>
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f1 20                 mov	r4, r0
 da 38 07              breq16	0x738 <L31>
 01                    mov	r4, r5
 10                    add	r4, r4
 f4 68                 stsp16	[sp+0xa], r4
 f0 3d 12              stsp16	[sp+0x12], r5
 01                    mov	r4, r5
 90                    zext8	r4
 f1 27                 mov	r5, r3
 f4 78                 stsp16	[sp+0xe], r4
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f0 3d 1c              stsp16	[sp+0x1c], r5
 31                    cmp	r4, r5
 df a3 07              brsge16	0x7a3 <L36>
<L1>:
 30                    ldsp16	r4, [sp+0x2]
 f4 39                 ldsp16	r5, [sp+0xe]
 11                    add	r4, r5
 f0 3c 1a              stsp16	[sp+0x1a], r4
 20                    ldsp16	r4, [sp+0x0]
 f4 29                 ldsp16	r5, [sp+0xa]
 21                    sub	r4, r5
 50                    stsp16	[sp+0x0], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d2 55                 brult8	0x55 <L3>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 40                 cmpi.s8	r4, 0x40
 d9 4e                 brsge8	0x4e <L3>
 25                    ldsp16	r5, [sp+0x0]
 95                    zext8	r5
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
 d2 55                 brult8	0x55 <L5>
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 cc 40                 cmpi.s8	r4, 0x40
 d9 4e                 brsge8	0x4e <L5>
 2f                    ldsp16	r7, [sp+0x0]
 9f                    zext8	r7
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
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 af                    xor	r7, r7
 da cb 06              breq16	0x6cb <L35>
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
 e0 ad 02              jmp16	685 <L14>
<L6>:
 87                    and	r5, r7
 85                    tst8	r5
 f1 20                 mov	r4, r0
 db 7a 06              brne16	0x67a <L35>
 a5                    xor	r5, r5
 09                    mov	r6, r5
 28                    sub	r6, r4
 f5 29                 cmp	r6, r1
 df 72 06              brsge16	0x672 <L35>
 09                    mov	r6, r5
 2f                    ldsp16	r7, [sp+0x0]
 2b                    sub	r6, r7
 3f                    ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 df 6a 06              brsge16	0x66a <L35>
 3f                    ldsp16	r7, [sp+0x2]
 03                    mov	r4, r7
 2a                    ldsp16	r6, [sp+0x0]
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
 df 3f 06              brsge16	0x63f <L35>
 f5 1e                 cmp	r3, r6
 df 3a 06              brsge16	0x63a <L35>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f5 22                 cmp	r4, r2
 fc 14                 cmov.ult	r2, r4
 f4 8a                 lsr16.1	r2
 f4 11                 ldsp16	r5, [sp+0x4]
 f5 26                 cmp	r5, r2
 fc 15                 cmov.ult	r2, r5
 f4 a2                 tst8	r2
 da bf 05              breq16	0x5bf <L32>
 cc 02                 cmpi.s8	r4, 0x2
 da ba 05              breq16	0x5ba <L32>
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 f1 20                 mov	r4, r0
 da b2 05              breq16	0x5b2 <L32>
 08                    mov	r6, r4
 f1 1a                 mov	r3, r2
 f4 83                 lsl16.1	r3
 f2 5b                 sub	r6, r3
 9a                    zext8	r6
 f1 02                 mov	r0, r2
 f1 70                 zext8	r0
 f1 21                 mov	r4, r1
 f2 20                 add	r4, r0
 f4 50                 stsp16	[sp+0x4], r4
 35                    ldsp16	r5, [sp+0x2]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 21                 ldsp16	r5, [sp+0x8]
 f4 b5                 dec16	r5
 d7 28                 sys	draw_filled_rect_black
 2f                    ldsp16	r7, [sp+0x0]
 f2 5f                 sub	r7, r3
 f0 33 02              ldsp16	r3, [sp+0x2]
 f2 18                 add	r3, r0
 9f                    zext8	r7
 f1 27                 mov	r5, r3
 f1 21                 mov	r4, r1
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
 f0 38 00              stsp16	[sp+0x0], r0
 f0 0c 01              cmpi.s8	r0, 0x1
 da dc 05              breq16	0x5dc <L35>
 20                    ldsp16	r4, [sp+0x0]
 cc 11                 cmpi.s8	r4, 0x11
 dd e0 07              bruge16	0x7e0 <L52>
 f1 22                 mov	r4, r2
 c2 ff                 ldi8	r6, 0xff
 af                    xor	r7, r7
 88                    and	r6, r4
 f7 6f                 add32	q3, q3
 c4 15 72              ldi16	r4, 0x7215
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 f0 06 37 72           ldi16	r2, 0x7237
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 35                    ldsp16	r5, [sp+0x2]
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
 e0 99 05              jmp16	1433 <L35>
<L7>:
 85                    tst8	r5
 db 95 05              brne16	0x595 <L35>
 a0                    xor	r4, r4
 04                    mov	r5, r4
 f2 57                 sub	r5, r3
 f5 25                 cmp	r5, r1
 df 8c 05              brsge16	0x58c <L35>
 04                    mov	r5, r4
 2a                    ldsp16	r6, [sp+0x0]
 26                    sub	r5, r6
 3a                    ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 df 84 05              brsge16	0x584 <L35>
 3f                    ldsp16	r7, [sp+0x2]
 0b                    mov	r6, r7
 25                    ldsp16	r5, [sp+0x0]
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
 df 56 05              brsge16	0x556 <L35>
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 df 50 05              brsge16	0x550 <L35>
 25                    ldsp16	r5, [sp+0x0]
 f5 1d                 cmp	r3, r5
 fc 2b                 cmov.ult	r5, r3
 f4 8d                 lsr16.1	r5
 f4 10                 ldsp16	r4, [sp+0x4]
 31                    cmp	r4, r5
 fc 2c                 cmov.ult	r5, r4
 85                    tst8	r5
 da 2c 05              breq16	0x52c <L34>
 f0 0f 02              cmpi.s8	r3, 0x2
 da 26 05              breq16	0x526 <L34>
 20                    ldsp16	r4, [sp+0x0]
 cc 02                 cmpi.s8	r4, 0x2
 da 20 05              breq16	0x520 <L34>
 01                    mov	r4, r5
 10                    add	r4, r4
 f4 68                 stsp16	[sp+0xa], r4
 f0 3d 20              stsp16	[sp+0x20], r5
 01                    mov	r4, r5
 90                    zext8	r4
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 78                 stsp16	[sp+0xe], r4
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f0 3d 1c              stsp16	[sp+0x1c], r5
 31                    cmp	r4, r5
 f2 39                 sub	r1, r1
 df 1f 06              brsge16	0x61f <L44>
<L8>:
 35                    ldsp16	r5, [sp+0x2]
 f4 38                 ldsp16	r4, [sp+0xe]
 14                    add	r5, r4
 f0 3d 12              stsp16	[sp+0x12], r5
 20                    ldsp16	r4, [sp+0x0]
 f4 29                 ldsp16	r5, [sp+0xa]
 21                    sub	r4, r5
 50                    stsp16	[sp+0x0], r4
 c0 7f                 ldi8	r4, 0x7f
 f0 35 10              ldsp16	r5, [sp+0x10]
 31                    cmp	r4, r5
 d2 5b                 brult8	0x5b <L10>
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 40                 cmpi.s8	r4, 0x40
 d9 54                 brsge8	0x54 <L10>
 25                    ldsp16	r5, [sp+0x0]
 95                    zext8	r5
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
 d2 57                 brult8	0x57 <L12>
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 40                 cmpi.s8	r4, 0x40
 d9 50                 brsge8	0x50 <L12>
 2f                    ldsp16	r7, [sp+0x0]
 9f                    zext8	r7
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
 90                    zext8	r4
 cc 01                 cmpi.s8	r4, 0x1
 f2 39                 sub	r1, r1
 da 3e 04              breq16	0x43e <L35>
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
 e0 d4 01              jmp16	468 <L23>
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
 df d4 03              brsge16	0x3d4 <L35>
<L14>:
 f0 3b 10              stsp16	[sp+0x10], r3
 f1 22                 mov	r4, r2
 50                    stsp16	[sp+0x0], r4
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
 30                    ldsp16	r4, [sp+0x2]
 f4 b4                 dec16	r4
 70                    stsp16	[sp+0x2], r4
 f4 20                 ldsp16	r4, [sp+0x8]
 c8 f0                 addi.s8	r4, -0x10
 f4 60                 stsp16	[sp+0x8], r4
 20                    ldsp16	r4, [sp+0x0]
 32                    cmp	r4, r6
 d9 af                 brsge8	-0x51 <L13>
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
 20                    ldsp16	r4, [sp+0x0]
 f2 14                 add	r2, r4
 ce 40                 cmpi.s8	r6, 0x40
 d8 1e                 bruge8	0x1e <L16>
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 18                 brult8	0x18 <L16>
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
 2a                    ldsp16	r6, [sp+0x0]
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
 d8 1e                 bruge8	0x1e <L18>
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 d2 18                 brult8	0x18 <L18>
 c1 07                 ldi8	r5, 0x7
 86                    and	r5, r6
 c0 01                 ldi8	r4, 0x1
 fa 01                 shl16v	r4, r5
 fa 54                 lsl16i	r6, 0x4
 c5 80 03              ldi16	r5, 0x380
 86                    and	r5, r6
 f0 36 18              ldsp16	r6, [sp+0x18]
 16                    add	r5, r6
 2a                    ldsp16	r6, [sp+0x0]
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
 da f6 fe              breq16	-0x10a <L13>
 30                    ldsp16	r4, [sp+0x2]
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
 25                    ldsp16	r5, [sp+0x0]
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
 dd 6e fe              bruge16	-0x192 <L13>
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 dc 67 fe              brult16	-0x199 <L13>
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
 e0 49 fe              jmp16	-439 <L13>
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
 df 19 02              brsge16	0x219 <L35>
<L23>:
 f1 23                 mov	r4, r3
 50                    stsp16	[sp+0x0], r4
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
 30                    ldsp16	r4, [sp+0x2]
 f4 b4                 dec16	r4
 70                    stsp16	[sp+0x2], r4
 f4 18                 ldsp16	r4, [sp+0x6]
 c8 f0                 addi.s8	r4, -0x10
 f4 58                 stsp16	[sp+0x6], r4
 20                    ldsp16	r4, [sp+0x0]
 f5 20                 cmp	r4, r0
 f1 11                 mov	r2, r1
 f4 12                 ldsp16	r6, [sp+0x4]
 d9 b2                 brsge8	-0x4e <L22>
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
 20                    ldsp16	r4, [sp+0x0]
 f2 04                 add	r0, r4
 cd 40                 cmpi.s8	r5, 0x40
 d8 1d                 bruge8	0x1d <L25>
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 17                 brult8	0x17 <L25>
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
 25                    ldsp16	r5, [sp+0x0]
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
 d8 1b                 bruge8	0x1b <L27>
 f5 10                 cmp	r2, r0
 d2 17                 brult8	0x17 <L27>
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
 25                    ldsp16	r5, [sp+0x0]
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
 da f8 fe              breq16	-0x108 <L22>
 30                    ldsp16	r4, [sp+0x2]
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
 25                    ldsp16	r5, [sp+0x0]
 14                    add	r5, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 55                    stsp16	[sp+0x0], r5
 d2 1d                 brult8	0x1d <L30>
 cd 40                 cmpi.s8	r5, 0x40
 d8 19                 bruge8	0x19 <L30>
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
 25                    ldsp16	r5, [sp+0x0]
<L30>:
 cd 40                 cmpi.s8	r5, 0x40
 f0 30 0c              ldsp16	r0, [sp+0xc]
 f0 33 20              ldsp16	r3, [sp+0x20]
 dd 6b fe              bruge16	-0x195 <L22>
 c0 7f                 ldi8	r4, 0x7f
 f5 21                 cmp	r4, r1
 dc 64 fe              brult16	-0x19c <L22>
 c0 07                 ldi8	r4, 0x7
 25                    ldsp16	r5, [sp+0x0]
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
 e0 45 fe              jmp16	-443 <L22>
<L31>:
 d6 ff                 adjsp	-0x1
 08                    mov	r6, r4
 c0 02                 ldi8	r4, 0x2
 f1 30                 stsp8	[sp+0x0], r4
 f1 23                 mov	r4, r3
 f4 0d                 ldsp16	r5, [sp+0x3]
 f4 07                 ldsp16	r7, [sp+0x1]
 e1 40 f4              call16	_ZN12Arduboy2Base8drawRectEiihhh
 d6 01                 adjsp	0x1
 d4 67                 jmp8	0x67 <L35>
<L32>:
 80                    tst8	r4
 d0 64                 breq8	0x64 <L35>
 20                    ldsp16	r4, [sp+0x0]
 80                    tst8	r4
 d0 60                 breq8	0x60 <L35>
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
 2f                    ldsp16	r7, [sp+0x0]
 d7 28                 sys	draw_filled_rect_black
 f4 18                 ldsp16	r4, [sp+0x6]
 f4 b4                 dec16	r4
 d7 28                 sys	draw_filled_rect_black
 d4 3e                 jmp8	0x3e <L35>
<L33>:
 f4 a3                 tst8	r3
 d0 3a                 breq8	0x3a <L35>
 20                    ldsp16	r4, [sp+0x0]
 80                    tst8	r4
 d0 36                 breq8	0x36 <L35>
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
 2f                    ldsp16	r7, [sp+0x0]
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
 e1 d7 f3              call16	_ZN12Arduboy2Base8drawRectEiihhh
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
 30                    ldsp16	r4, [sp+0x2]
 f6 2c                 tst16	r4
 d3 6a                 brslt8	0x6a <L40>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 34                    cmp	r5, r4
 d9 61                 brsge8	0x61 <L40>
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
 30                    ldsp16	r4, [sp+0x2]
 f4 50                 stsp16	[sp+0x4], r4
 d4 06                 jmp8	0x6 <L38>
<L37>:
 30                    ldsp16	r4, [sp+0x2]
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 d9 37                 brsge8	0x37 <L40>
<L38>:
 f4 13                 ldsp16	r7, [sp+0x4]
 c1 07                 ldi8	r5, 0x7
 0b                    mov	r6, r7
 99                    or	r6, r5
 30                    ldsp16	r4, [sp+0x2]
 38                    cmp	r6, r4
 f4 5a                 stsp16	[sp+0x6], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 10                 cmp	r2, r0
 d9 e6                 brsge8	-0x1a <L37>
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
 d4 c3                 jmp8	-0x3d <L37>
<L40>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 0c                    mov	r7, r4
 f4 b7                 dec16	r7
 cf 40                 cmpi.s8	r7, 0x40
 dd d4 f7              bruge16	-0x82c <L1>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 34                    cmp	r5, r4
 df ca f7              brsge16	-0x836 <L1>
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
 df 9f f7              brsge16	-0x861 <L1>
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
 30                    ldsp16	r4, [sp+0x2]
 f6 2c                 tst16	r4
 d3 6e                 brslt8	0x6e <L48>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 12              ldsp16	r5, [sp+0x12]
 34                    cmp	r5, r4
 d9 65                 brsge8	0x65 <L48>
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
 30                    ldsp16	r4, [sp+0x2]
 f4 50                 stsp16	[sp+0x4], r4
 d4 06                 jmp8	0x6 <L46>
<L45>:
 30                    ldsp16	r4, [sp+0x2]
 f4 19                 ldsp16	r5, [sp+0x6]
 34                    cmp	r5, r4
 d9 3b                 brsge8	0x3b <L48>
<L46>:
 f4 11                 ldsp16	r5, [sp+0x4]
 09                    mov	r6, r5
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 30                    ldsp16	r4, [sp+0x2]
 38                    cmp	r6, r4
 f4 5a                 stsp16	[sp+0x6], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 01                 cmp	r0, r1
 d9 e6                 brsge8	-0x1a <L45>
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
 d4 bf                 jmp8	-0x41 <L45>
<L48>:
 f0 35 12              ldsp16	r5, [sp+0x12]
 f0 34 14              ldsp16	r4, [sp+0x14]
 f1 14                 mov	r2, r4
 f4 b2                 dec16	r2
 f0 0e 40              cmpi.s8	r2, 0x40
 aa                    xor	r6, r6
 dd 4f f9              bruge16	-0x6b1 <L8>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 34                    cmp	r5, r4
 df 48 f9              brsge16	-0x6b8 <L8>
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
 df 19 f9              brsge16	-0x6e7 <L8>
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
 2f                    ldsp16	r7, [sp+0x0]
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
 e1 af 27              call16	_ZN15arduboy2_shapes11walk_cornerIZN12_GLOBAL__N_118drawRoundRect_implILh0EEEviihhhEUliiE0_ZNS2_ILh0EEEviihhhEUliiE1_EEvhT_T0_
 e0 d3 fd              jmp16	-557 <L35>
<L53>:
 f1 20                 mov	r4, r0
 f4 9c                 not16	r4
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
 e1 cc 25              call16	_ZN15arduboy2_shapes11walk_cornerIZN12_GLOBAL__N_118drawRoundRect_implILh1EEEviihhhEUliiE0_ZNS2_ILh1EEEviihhhEUliiE1_EEvhT_T0_
 e0 b0 fd              jmp16	-592 <L35>
 00                    nop

<Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 e6                 adjsp	-0x1a
 7f                    stsp16	[sp+0x2], r7
 f1 1d                 mov	r3, r5
 c1 7f                 ldi8	r5, 0x7f
 f4 50                 stsp16	[sp+0x4], r4
 34                    cmp	r5, r4
 f8 24                 cset.slt	r4
 f0 0f 40              cmpi.s8	r3, 0x40
 f8 2d                 cset.sge	r5
 94                    or	r5, r4
 f0 1c 25              ldsp8u	r4, [sp+0x25]
 50                    stsp16	[sp+0x0], r4
 f1 06                 mov	r0, r6
 f0 1f 26              ldsp8u	r7, [sp+0x26]
 8f                    tst8	r7
 c0 01                 ldi8	r4, 0x1
 f1 14                 mov	r2, r4
 84                    and	r5, r4
 da f2 00              breq16	0xf2 <L0>
 cf 01                 cmpi.s8	r7, 0x1
 db db 01              brne16	0x1db <L1>
 85                    tst8	r5
 db 19 03              brne16	0x319 <L10>
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 10 03              brsge16	0x310 <L10>
 0c                    mov	r7, r4
 35                    ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 08 03              brsge16	0x308 <L10>
 f1 0b                 mov	r1, r3
 35                    ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 04                    mov	r5, r4
 fd 6b                 cmov.sge	r5, r3
 f4 69                 stsp16	[sp+0xa], r5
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
 df d2 02              brsge16	0x2d2 <L10>
 f4 28                 ldsp16	r4, [sp+0xa]
 f5 21                 cmp	r4, r1
 df cb 02              brsge16	0x2cb <L10>
 f0 31 02              ldsp16	r1, [sp+0x2]
 f5 29                 cmp	r6, r1
 fc 0e                 cmov.ult	r1, r6
 f4 89                 lsr16.1	r1
 20                    ldsp16	r4, [sp+0x0]
 f5 21                 cmp	r4, r1
 fc 0c                 cmov.ult	r1, r4
 ce 02                 cmpi.s8	r6, 0x2
 da 60 02              breq16	0x260 <L5>
 f4 a1                 tst8	r1
 da 5b 02              breq16	0x25b <L5>
 f1 25                 mov	r5, r1
 95                    zext8	r5
 f4 59                 stsp16	[sp+0x6], r5
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f1 01                 mov	r0, r1
 f4 80                 lsl16.1	r0
 f2 58                 sub	r6, r0
 9a                    zext8	r6
 f4 60                 stsp16	[sp+0x8], r4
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
 90                    zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 f4 7a                 stsp16	[sp+0xe], r6
 dd 74 04              bruge16	0x474 <L22>
 03                    mov	r4, r7
 3f                    ldsp16	r7, [sp+0x2]
 9f                    zext8	r7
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
 c4 05 76              ldi16	r4, 0x7605
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 c6 27 76              ldi16	r6, 0x7627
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
 e0 30 02              jmp16	560 <L10>
<L0>:
 85                    tst8	r5
 db 2c 02              brne16	0x22c <L10>
 a0                    xor	r4, r4
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 23 02              brsge16	0x223 <L10>
 0c                    mov	r7, r4
 35                    ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 1b 02              brsge16	0x21b <L10>
 f1 0b                 mov	r1, r3
 35                    ldsp16	r5, [sp+0x2]
 f2 0d                 add	r1, r5
 f0 0f 01              cmpi.s8	r3, 0x1
 04                    mov	r5, r4
 fd 6b                 cmov.sge	r5, r3
 f4 69                 stsp16	[sp+0xa], r5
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
 df e5 01              brsge16	0x1e5 <L10>
 f4 28                 ldsp16	r4, [sp+0xa]
 f5 21                 cmp	r4, r1
 df de 01              brsge16	0x1de <L10>
 f0 31 02              ldsp16	r1, [sp+0x2]
 f5 29                 cmp	r6, r1
 fc 0e                 cmov.ult	r1, r6
 f4 89                 lsr16.1	r1
 20                    ldsp16	r4, [sp+0x0]
 f5 21                 cmp	r4, r1
 fc 0c                 cmov.ult	r1, r4
 ce 02                 cmpi.s8	r6, 0x2
 da 7d 01              breq16	0x17d <L6>
 f4 a1                 tst8	r1
 da 78 01              breq16	0x178 <L6>
 f1 25                 mov	r5, r1
 95                    zext8	r5
 f4 59                 stsp16	[sp+0x6], r5
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f1 01                 mov	r0, r1
 f4 80                 lsl16.1	r0
 f2 58                 sub	r6, r0
 9a                    zext8	r6
 f4 60                 stsp16	[sp+0x8], r4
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
 90                    zext8	r4
 cc 0e                 cmpi.s8	r4, 0xe
 f4 7a                 stsp16	[sp+0xe], r6
 dd ff 03              bruge16	0x3ff <L26>
 03                    mov	r4, r7
 3f                    ldsp16	r7, [sp+0x2]
 9f                    zext8	r7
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
 c4 05 76              ldi16	r4, 0x7605
 c1 00                 ldi8	r5, 0x0
 f7 6b                 add32	q2, q3
 f0 62 88              ldp16	r4, [q2]
 a5                    xor	r5, r5
 c6 27 76              ldi16	r6, 0x7627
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
 e0 42 01              jmp16	322 <L10>
<L1>:
 85                    tst8	r5
 db 3e 01              brne16	0x13e <L10>
 af                    xor	r7, r7
 f4 6b                 stsp16	[sp+0xa], r7
 2e                    sub	r7, r6
 f4 11                 ldsp16	r5, [sp+0x4]
 3d                    cmp	r7, r5
 df 34 01              brsge16	0x134 <L10>
 af                    xor	r7, r7
 35                    ldsp16	r5, [sp+0x2]
 2d                    sub	r7, r5
 f5 2f                 cmp	r7, r3
 df 2c 01              brsge16	0x12c <L10>
 f1 2f                 mov	r7, r3
 35                    ldsp16	r5, [sp+0x2]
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
 f4 61                 stsp16	[sp+0x8], r5
 3d                    cmp	r7, r5
 df 01 01              brsge16	0x101 <L10>
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 21                 cmp	r4, r1
 df fa 00              brsge16	0xfa <L10>
 35                    ldsp16	r5, [sp+0x2]
 39                    cmp	r6, r5
 01                    mov	r4, r5
 fc 26                 cmov.ult	r4, r6
 f4 8c                 lsr16.1	r4
 25                    ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 fc 25                 cmov.ult	r4, r5
 ce 02                 cmpi.s8	r6, 0x2
 da a6 00              breq16	0xa6 <L7>
 80                    tst8	r4
 da a2 00              breq16	0xa2 <L7>
 04                    mov	r5, r4
 95                    zext8	r5
 0d                    mov	r7, r5
 f1 04                 mov	r0, r4
 f4 9f                 not16	r7
 f0 3f 16              stsp16	[sp+0x16], r7
 f4 80                 lsl16.1	r0
 f0 38 18              stsp16	[sp+0x18], r0
 f4 10                 ldsp16	r4, [sp+0x4]
 55                    stsp16	[sp+0x0], r5
 11                    add	r4, r5
 f4 50                 stsp16	[sp+0x4], r4
 c1 7f                 ldi8	r5, 0x7f
 34                    cmp	r5, r4
 de d2 00              brslt16	0xd2 <L11>
 f0 34 18              ldsp16	r4, [sp+0x18]
 28                    sub	r6, r4
 9a                    zext8	r6
 a5                    xor	r5, r5
 26                    sub	r5, r6
 f4 10                 ldsp16	r4, [sp+0x4]
 34                    cmp	r5, r4
 df c5 00              brsge16	0xc5 <L11>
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
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 21                 cmp	r4, r1
 df a0 00              brsge16	0xa0 <L11>
<L3>:
 f4 1b                 ldsp16	r7, [sp+0x6]
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f4 ad                 inc16	r5
 f5 25                 cmp	r5, r1
 f1 21                 mov	r4, r1
 f4 61                 stsp16	[sp+0x8], r5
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
 3f                    ldsp16	r7, [sp+0x2]
 d7 27                 sys	draw_filled_rect_white
 d4 4e                 jmp8	0x4e <L10>
<L6>:
 f4 10                 ldsp16	r4, [sp+0x4]
 07                    mov	r5, r7
 f1 28                 mov	r6, r0
 3f                    ldsp16	r7, [sp+0x2]
 d7 28                 sys	draw_filled_rect_black
 d4 44                 jmp8	0x44 <L10>
<L7>:
 f0 04 00 05           ldi16	r0, 0x500
 f2 07                 add	r0, r7
 f4 20                 ldsp16	r4, [sp+0x8]
 23                    sub	r4, r7
 f4 60                 stsp16	[sp+0x8], r4
<L8>:
 f4 1b                 ldsp16	r7, [sp+0x6]
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 f1 14                 mov	r2, r4
 98                    or	r6, r4
 f4 ae                 inc16	r6
 f5 29                 cmp	r6, r1
 f1 25                 mov	r5, r1
 7a                    stsp16	[sp+0x2], r6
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
 f4 21                 ldsp16	r5, [sp+0x8]
<L9>:
 4b                    ld8u	r6, [r7]
 a8                    xor	r6, r4
 f6 1e                 st8	[r7+], r6
 f4 b5                 dec16	r5
 f6 2d                 tst16	r5
 d1 f6                 brne8	-0xa <L9>
 30                    ldsp16	r4, [sp+0x2]
 f5 21                 cmp	r4, r1
 d3 c7                 brslt8	-0x39 <L8>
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
 30                    ldsp16	r4, [sp+0x2]
 f0 35 18              ldsp16	r5, [sp+0x18]
 21                    sub	r4, r5
 70                    stsp16	[sp+0x2], r4
 2a                    ldsp16	r6, [sp+0x0]
 f2 1e                 add	r3, r6
 f2 46                 sub	r2, r6
 f0 3b 10              stsp16	[sp+0x10], r3
 d4 12                 jmp8	0x12 <L13>
<L12>:
 f4 29                 ldsp16	r5, [sp+0xa]
 01                    mov	r4, r5
 10                    add	r4, r4
 f0 32 06              ldsp16	r2, [sp+0x6]
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 2a                    ldsp16	r6, [sp+0x0]
 36                    cmp	r5, r6
 f0 33 10              ldsp16	r3, [sp+0x10]
 d9 cf                 brsge8	-0x31 <L10>
<L13>:
 f6 2a                 tst16	r2
 f0 3a 06              stsp16	[sp+0x6], r2
 de db 00              brslt16	0xdb <L18>
 f0 30 04              ldsp16	r0, [sp+0x4]
 5a                    stsp16	[sp+0x0], r6
 f2 36                 sub	r0, r6
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 4c                 sub	r3, r4
 f0 3b 08              stsp16	[sp+0x8], r3
 10                    add	r4, r4
 f4 70                 stsp16	[sp+0xc], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 20                 cmp	r4, r0
 d2 56                 brult8	0x56 <L15>
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 40                 cmpi.s8	r4, 0x40
 d9 50                 brsge8	0x50 <L15>
 f4 31                 ldsp16	r5, [sp+0xc]
 3a                    ldsp16	r6, [sp+0x2]
 16                    add	r5, r6
 95                    zext8	r5
 af                    xor	r7, r7
 0b                    mov	r6, r7
 29                    sub	r6, r5
 f4 20                 ldsp16	r4, [sp+0x8]
 38                    cmp	r6, r4
 d9 43                 brsge8	0x43 <L15>
 f4 20                 ldsp16	r4, [sp+0x8]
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
 f0 30 08              ldsp16	r0, [sp+0x8]
 d2 55                 brult8	0x55 <L17>
 f0 0c 40              cmpi.s8	r0, 0x40
 d9 50                 brsge8	0x50 <L17>
 30                    ldsp16	r4, [sp+0x2]
 f4 32                 ldsp16	r6, [sp+0xc]
 18                    add	r6, r4
 9a                    zext8	r6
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
 2a                    ldsp16	r6, [sp+0x0]
 f4 b6                 dec16	r6
 02                    mov	r4, r6
 10                    add	r4, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 24                    sub	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
<L18>:
 f4 28                 ldsp16	r4, [sp+0xa]
 5a                    stsp16	[sp+0x0], r6
 32                    cmp	r4, r6
 f4 ac                 inc16	r4
 f4 68                 stsp16	[sp+0xa], r4
 df 00 ff              brsge16	-0x100 <L12>
 f0 33 04              ldsp16	r3, [sp+0x4]
 f2 4c                 sub	r3, r4
 f0 35 10              ldsp16	r5, [sp+0x10]
 20                    ldsp16	r4, [sp+0x0]
 24                    sub	r5, r4
 f4 61                 stsp16	[sp+0x8], r5
 10                    add	r4, r4
 f4 70                 stsp16	[sp+0xc], r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 d2 56                 brult8	0x56 <L20>
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 40                 cmpi.s8	r4, 0x40
 d9 50                 brsge8	0x50 <L20>
 f4 31                 ldsp16	r5, [sp+0xc]
 30                    ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 95                    zext8	r5
 af                    xor	r7, r7
 03                    mov	r4, r7
 21                    sub	r4, r5
 f4 22                 ldsp16	r6, [sp+0x8]
 32                    cmp	r4, r6
 d9 43                 brsge8	0x43 <L20>
 f4 20                 ldsp16	r4, [sp+0x8]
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
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f4 38                 ldsp16	r4, [sp+0xe]
 f2 1c                 add	r3, r4
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 f0 30 08              ldsp16	r0, [sp+0x8]
 dc 84 fe              brult16	-0x17c <L12>
 f0 0c 40              cmpi.s8	r0, 0x40
 df 7e fe              brsge16	-0x182 <L12>
 30                    ldsp16	r4, [sp+0x2]
 f4 32                 ldsp16	r6, [sp+0xc]
 18                    add	r6, r4
 9a                    zext8	r6
 af                    xor	r7, r7
 03                    mov	r4, r7
 06                    mov	r5, r6
 22                    sub	r4, r6
 f5 20                 cmp	r4, r0
 df 70 fe              brsge16	-0x190 <L12>
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 78                 cmov.sge	r7, r0
 f2 24                 add	r5, r0
 cd 40                 cmpi.s8	r5, 0x40
 f0 00 40              ldi8	r0, 0x40
 fd 05                 cmov.slt	r0, r5
 f5 2c                 cmp	r7, r0
 df 5d fe              brsge16	-0x1a3 <L12>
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
 e0 29 fe              jmp16	-471 <L12>
<L22>:
 f2 47                 sub	r2, r7
 f4 b6                 dec16	r6
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 50                 stsp16	[sp+0x4], r4
 f4 71                 stsp16	[sp+0xc], r5
 09                    mov	r6, r5
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 39                 sub	r1, r1
 d4 14                 jmp8	0x14 <L24>
<L23>:
 f1 21                 mov	r4, r1
 10                    add	r4, r4
 f2 14                 add	r2, r4
 f4 aa                 inc16	r2
 2a                    ldsp16	r6, [sp+0x0]
 f4 b6                 dec16	r6
 f0 08 02              addi.s8	r0, 0x2
 f5 0f                 cmp	r1, r7
 f4 20                 ldsp16	r4, [sp+0x8]
 df e1 fd              brsge16	-0x21f <L10>
<L24>:
 f0 39 0a              stsp16	[sp+0xa], r1
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 b5                 dec16	r5
 f4 51                 stsp16	[sp+0x4], r5
 f6 2a                 tst16	r2
 5a                    stsp16	[sp+0x0], r6
 d3 1a                 brslt8	0x1a <L25>
 23                    sub	r4, r7
 f1 0f                 mov	r1, r7
 f1 2c                 mov	r7, r0
 9f                    zext8	r7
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
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f1 0b                 mov	r1, r3
 f4 a9                 inc16	r1
 f5 1f                 cmp	r3, r7
 d9 b9                 brsge8	-0x47 <L23>
 f4 31                 ldsp16	r5, [sp+0xc]
 27                    sub	r5, r7
 f4 5b                 stsp16	[sp+0x6], r7
 1f                    add	r7, r7
 30                    ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 9f                    zext8	r7
 f4 10                 ldsp16	r4, [sp+0x4]
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f1 23                 mov	r4, r3
 f4 3a                 ldsp16	r6, [sp+0xe]
 12                    add	r4, r6
 c2 01                 ldi8	r6, 0x1
 d7 27                 sys	draw_filled_rect_white
 f4 1b                 ldsp16	r7, [sp+0x6]
 d4 9d                 jmp8	-0x63 <L23>
<L26>:
 f2 47                 sub	r2, r7
 f4 b6                 dec16	r6
 f0 3e 10              stsp16	[sp+0x10], r6
 f4 20                 ldsp16	r4, [sp+0x8]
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
 f4 20                 ldsp16	r4, [sp+0x8]
 df 66 fd              brsge16	-0x29a <L10>
<L28>:
 f0 39 0a              stsp16	[sp+0xa], r1
 f4 11                 ldsp16	r5, [sp+0x4]
 f4 b5                 dec16	r5
 f4 51                 stsp16	[sp+0x4], r5
 f6 2a                 tst16	r2
 f0 38 00              stsp16	[sp+0x0], r0
 d3 1b                 brslt8	0x1b <L29>
 23                    sub	r4, r7
 f1 0f                 mov	r1, r7
 f1 2f                 mov	r7, r3
 9f                    zext8	r7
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
 f0 30 0a              ldsp16	r0, [sp+0xa]
 f1 08                 mov	r1, r0
 f4 a9                 inc16	r1
 f5 07                 cmp	r0, r7
 d9 b4                 brsge8	-0x4c <L27>
 f4 31                 ldsp16	r5, [sp+0xc]
 27                    sub	r5, r7
 f4 5b                 stsp16	[sp+0x6], r7
 1f                    add	r7, r7
 30                    ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 9f                    zext8	r7
 f4 10                 ldsp16	r4, [sp+0x4]
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f1 20                 mov	r4, r0
 f4 3a                 ldsp16	r6, [sp+0xe]
 12                    add	r4, r6
 c2 01                 ldi8	r6, 0x1
 d7 28                 sys	draw_filled_rect_black
 f4 1b                 ldsp16	r7, [sp+0x6]
 d4 98                 jmp8	-0x68 <L27>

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
 f4 72                 stsp16	[sp+0xc], r6
 f1 0d                 mov	r1, r5
 f0 3c 28              stsp16	[sp+0x28], r4
 f5 19                 cmp	r3, r1
 de 8a 00              brslt16	0x8a <L9>
<L0>:
 f1 11                 mov	r2, r1
 f0 35 28              ldsp16	r5, [sp+0x28]
 f1 0b                 mov	r1, r3
 f0 38 28              stsp16	[sp+0x28], r0
 f5 17                 cmp	r2, r7
 de 84 00              brslt16	0x84 <L10>
<L1>:
 f0 33 0c              ldsp16	r3, [sp+0xc]
 f0 3a 2c              stsp16	[sp+0x2c], r2
 f4 71                 stsp16	[sp+0xc], r5
 f1 17                 mov	r2, r7
 d4 7d                 jmp8	0x7d <L11>
<L2>:
 3d                    cmp	r7, r5
 df c5 00              brsge16	0xc5 <L12>
 f4 72                 stsp16	[sp+0xc], r6
 f1 0d                 mov	r1, r5
 f0 3c 28              stsp16	[sp+0x28], r4
 f5 19                 cmp	r3, r1
 de c6 00              brslt16	0xc6 <L13>
<L3>:
 f1 11                 mov	r2, r1
 f0 35 28              ldsp16	r5, [sp+0x28]
 f1 0b                 mov	r1, r3
 f0 38 28              stsp16	[sp+0x28], r0
 f5 17                 cmp	r2, r7
 de c0 00              brslt16	0xc0 <L14>
<L4>:
 f0 33 0c              ldsp16	r3, [sp+0xc]
 f0 3a 2c              stsp16	[sp+0x2c], r2
 f4 71                 stsp16	[sp+0xc], r5
 f1 17                 mov	r2, r7
 e0 b8 00              jmp16	184 <L15>
<L5>:
 3d                    cmp	r7, r5
 df 00 01              brsge16	0x100 <L16>
 f0 3e 14              stsp16	[sp+0x14], r6
 f1 15                 mov	r2, r5
 70                    stsp16	[sp+0x2], r4
 f5 1a                 cmp	r3, r2
 de 01 01              brslt16	0x101 <L17>
<L6>:
 f1 0a                 mov	r1, r2
 f1 24                 mov	r5, r0
 f0 30 02              ldsp16	r0, [sp+0x2]
 f1 13                 mov	r2, r3
 f1 1d                 mov	r3, r5
 75                    stsp16	[sp+0x2], r5
 f5 0f                 cmp	r1, r7
 de f9 00              brslt16	0xf9 <L18>
<L7>:
 f0 35 14              ldsp16	r5, [sp+0x14]
 f0 3d 18              stsp16	[sp+0x18], r5
 f0 39 00              stsp16	[sp+0x0], r1
 f0 38 14              stsp16	[sp+0x14], r0
 f1 0f                 mov	r1, r7
 f6 2a                 tst16	r2
 de 18 07              brslt16	0x718 <L44>
 e0 ec 00              jmp16	236 <L19>
<L8>:
 f4 70                 stsp16	[sp+0xc], r4
 f1 0f                 mov	r1, r7
 f0 3e 28              stsp16	[sp+0x28], r6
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
 f0 3f 2c              stsp16	[sp+0x2c], r7
<L11>:
 f0 39 2a              stsp16	[sp+0x2a], r1
 f6 29                 tst16	r1
 de f2 06              brslt16	0x6f2 <L44>
 f0 0e 40              cmpi.s8	r2, 0x40
 df ec 06              brsge16	0x6ec <L44>
 f0 37 2a              ldsp16	r7, [sp+0x2a]
 f5 2e                 cmp	r7, r2
 db 5b 01              brne16	0x15b <L23>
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
 de cc 06              brslt16	0x6cc <L44>
 f6 2f                 tst16	r7
 de c7 06              brslt16	0x6c7 <L44>
 a5                    xor	r5, r5
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 68                 cmov.sge	r5, r0
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 37                 cmov.ult	r6, r7
 29                    sub	r6, r5
 f4 ae                 inc16	r6
 9a                    zext8	r6
 01                    mov	r4, r5
 f0 35 2a              ldsp16	r5, [sp+0x2a]
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 ae 06              jmp16	1710 <L44>
<L12>:
 f4 70                 stsp16	[sp+0xc], r4
 f1 0f                 mov	r1, r7
 f0 3e 28              stsp16	[sp+0x28], r6
 0d                    mov	r7, r5
 f5 19                 cmp	r3, r1
 df 3a ff              brsge16	-0xc6 <L3>
<L13>:
 f1 13                 mov	r2, r3
 f1 24                 mov	r5, r0
 f5 17                 cmp	r2, r7
 df 40 ff              brsge16	-0xc0 <L4>
<L14>:
 f1 1d                 mov	r3, r5
 f0 3f 2c              stsp16	[sp+0x2c], r7
<L15>:
 f0 39 2a              stsp16	[sp+0x2a], r1
 f6 29                 tst16	r1
 de 8b 06              brslt16	0x68b <L44>
 f0 0e 40              cmpi.s8	r2, 0x40
 df 85 06              brsge16	0x685 <L44>
 f0 37 2a              ldsp16	r7, [sp+0x2a]
 f5 2e                 cmp	r7, r2
 db 3b 03              brne16	0x33b <L31>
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
 de 65 06              brslt16	0x665 <L44>
 f6 2f                 tst16	r7
 de 60 06              brslt16	0x660 <L44>
 a5                    xor	r5, r5
 f0 0c 01              cmpi.s8	r0, 0x1
 fd 68                 cmov.sge	r5, r0
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 37                 cmov.ult	r6, r7
 29                    sub	r6, r5
 f4 ae                 inc16	r6
 9a                    zext8	r6
 01                    mov	r4, r5
 f0 35 2a              ldsp16	r5, [sp+0x2a]
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 47 06              jmp16	1607 <L44>
<L16>:
 f0 3c 14              stsp16	[sp+0x14], r4
 f1 17                 mov	r2, r7
 7a                    stsp16	[sp+0x2], r6
 0d                    mov	r7, r5
 f5 1a                 cmp	r3, r2
 df ff fe              brsge16	-0x101 <L6>
<L17>:
 f1 0b                 mov	r1, r3
 f1 18                 mov	r3, r0
 f5 0f                 cmp	r1, r7
 df 07 ff              brsge16	-0xf9 <L7>
<L18>:
 f0 38 18              stsp16	[sp+0x18], r0
 5f                    stsp16	[sp+0x0], r7
 f6 2a                 tst16	r2
 de 29 06              brslt16	0x629 <L44>
<L19>:
 f0 0d 40              cmpi.s8	r1, 0x40
 df 23 06              brsge16	0x623 <L44>
 f5 11                 cmp	r2, r1
 db 23 05              brne16	0x523 <L39>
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
 de 06 06              brslt16	0x606 <L44>
 f6 2f                 tst16	r7
 de 01 06              brslt16	0x601 <L44>
 cf 7f                 cmpi.s8	r7, 0x7f
 fc 2f                 cmov.ult	r5, r7
 aa                    xor	r6, r6
 f0 0f 01              cmpi.s8	r3, 0x1
 f1 0e                 mov	r1, r6
 fd 4b                 cmov.sge	r1, r3
 f2 55                 sub	r5, r1
 f4 ad                 inc16	r5
 95                    zext8	r5
 29                    sub	r6, r5
 f5 29                 cmp	r6, r1
 df ea 05              brsge16	0x5ea <L44>
 f2 25                 add	r5, r1
 c0 80                 ldi8	r4, 0x80
 34                    cmp	r5, r4
 fc 25                 cmov.ult	r4, r5
 c5 00 05              ldi16	r5, 0x500
 f2 25                 add	r5, r1
 f0 3d 18              stsp16	[sp+0x18], r5
 f1 25                 mov	r5, r1
 f0 3c 14              stsp16	[sp+0x14], r4
 24                    sub	r5, r4
 55                    stsp16	[sp+0x0], r5
 f1 2a                 mov	r6, r2
 d4 06                 jmp8	0x6 <L21>
<L20>:
 30                    ldsp16	r4, [sp+0x2]
 f5 22                 cmp	r4, r2
 df ca 05              brsge16	0x5ca <L44>
<L21>:
 0e                    mov	r7, r6
 c0 07                 ldi8	r4, 0x7
 07                    mov	r5, r7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 2a                 mov	r6, r2
 75                    stsp16	[sp+0x2], r5
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 f0 35 14              ldsp16	r5, [sp+0x14]
 f5 0d                 cmp	r1, r5
 d8 e5                 bruge8	-0x1b <L20>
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
 2f                    ldsp16	r7, [sp+0x0]
<L22>:
 ed 60 20              ld8u	r3, [r0+0]
 f9 76                 xor	r3, r5
 f0 6d 61              st8	[r0+], r3
 f4 af                 inc16	r7
 f6 2f                 tst16	r7
 d1 f2                 brne8	-0xe <L22>
 d4 b9                 jmp8	-0x47 <L20>
<L23>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f0 31 28              ldsp16	r1, [sp+0x28]
 f5 0b                 cmp	r1, r3
 f0 3c 10              stsp16	[sp+0x10], r4
 fd 25                 cmov.slt	r4, r5
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f1 27                 mov	r5, r3
 f2 55                 sub	r5, r1
 f1 21                 mov	r4, r1
 f2 53                 sub	r4, r3
 f5 19                 cmp	r3, r1
 fd 2c                 cmov.slt	r5, r4
 c0 3f                 ldi8	r4, 0x3f
 cf 3f                 cmpi.s8	r7, 0x3f
 fc 27                 cmov.ult	r4, r7
 f4 78                 stsp16	[sp+0xe], r4
 a0                    xor	r4, r4
 f0 0e 01              cmpi.s8	r2, 0x1
 fd 62                 cmov.sge	r4, r2
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f1 03                 mov	r0, r3
 f1 1f                 mov	r3, r7
 f2 4a                 sub	r3, r2
 01                    mov	r4, r5
 ec 23                 udiv16	r4, r3
 50                    stsp16	[sp+0x0], r4
 fe 23                 mul16	r4, r3
 09                    mov	r6, r5
 28                    sub	r6, r4
 a0                    xor	r4, r4
 f6 2a                 tst16	r2
 f1 2d                 mov	r7, r1
 f1 0c                 mov	r1, r4
 f0 38 02              stsp16	[sp+0x2], r0
 f4 5a                 stsp16	[sp+0x6], r6
 d9 2a                 brsge8	0x2a <L24>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 f2 52                 sub	r4, r2
 e1 65 32              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 58              leasp	r6, 0x58
 5a                    stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 e1 db 32              call16	__avm_udivmodsi4
 f0 37 2a              ldsp16	r7, [sp+0x2a]
 d6 02                 adjsp	0x2
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 35                    ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 04                 cmov.slt	r0, r4
 a0                    xor	r4, r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 f2 05                 add	r0, r5
 f0 31 56              ldsp16	r1, [sp+0x56]
<L24>:
 f2 4e                 sub	r3, r6
 2a                    ldsp16	r6, [sp+0x0]
 22                    sub	r4, r6
 35                    ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 5a                    stsp16	[sp+0x0], r6
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 33                    cmp	r4, r7
 f0 3b 08              stsp16	[sp+0x8], r3
 d0 07                 breq8	0x7 <L25>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 33                    cmp	r4, r7
 df 8d 00              brsge16	0x8d <L27>
<L25>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f5 2b                 cmp	r6, r3
 c1 01                 ldi8	r5, 0x1
 c4 ff ff              ldi16	r4, 0xffff
 fd 2c                 cmov.slt	r5, r4
 f0 3d 24              stsp16	[sp+0x24], r5
 f1 27                 mov	r5, r3
 26                    sub	r5, r6
 02                    mov	r4, r6
 f2 53                 sub	r4, r3
 f5 1e                 cmp	r3, r6
 fd 2c                 cmov.slt	r5, r4
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 33                    cmp	r4, r7
 f8 0c                 cset.ne	r4
 0b                    mov	r6, r7
 28                    sub	r6, r4
 f4 38                 ldsp16	r4, [sp+0xe]
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 f0 3e 20              stsp16	[sp+0x20], r6
 a0                    xor	r4, r4
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f0 3d 12              stsp16	[sp+0x12], r5
 0d                    mov	r7, r5
 04                    mov	r5, r4
 f0 3e 1e              stsp16	[sp+0x1e], r6
 ec 3e                 udiv16	r7, r6
 f6 2a                 tst16	r2
 09                    mov	r6, r5
 f0 3b 18              stsp16	[sp+0x18], r3
 d9 33                 brsge8	0x33 <L26>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 f2 52                 sub	r4, r2
 f1 13                 mov	r2, r3
 f0 35 12              ldsp16	r5, [sp+0x12]
 f1 1f                 mov	r3, r7
 e1 d7 31              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 50              leasp	r6, 0x50
 5a                    stsp16	[sp+0x0], r6
 f0 36 20              ldsp16	r6, [sp+0x20]
 af                    xor	r7, r7
 e1 4c 32              call16	__avm_udivmodsi4
 f1 2f                 mov	r7, r3
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 32                 ldsp16	r6, [sp+0xc]
 f5 2a                 cmp	r6, r2
 fd 25                 cmov.slt	r4, r5
 a5                    xor	r5, r5
 f1 1a                 mov	r3, r2
 f2 23                 add	r4, r3
 f0 3c 18              stsp16	[sp+0x18], r4
 f0 36 4e              ldsp16	r6, [sp+0x4e]
<L26>:
 27                    sub	r5, r7
 f1 17                 mov	r2, r7
 f4 33                 ldsp16	r7, [sp+0xc]
 f5 2f                 cmp	r7, r3
 0d                    mov	r7, r5
 f1 26                 mov	r5, r2
 fd 2f                 cmov.slt	r5, r7
 f0 3d 22              stsp16	[sp+0x22], r5
 f0 35 2e              ldsp16	r5, [sp+0x2e]
 f0 34 20              ldsp16	r4, [sp+0x20]
 31                    cmp	r4, r5
 df 72 04              brsge16	0x472 <L45>
<L27>:
 f0 35 2c              ldsp16	r5, [sp+0x2c]
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 36                    cmp	r5, r6
 f1 1d                 mov	r3, r5
 fd 1e                 cmov.slt	r3, r6
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 31                    cmp	r4, r5
 da 59 04              breq16	0x459 <L44>
 f4 38                 ldsp16	r4, [sp+0xe]
 f5 23                 cmp	r4, r3
 dc 52 04              brult16	0x452 <L44>
 f0 38 02              stsp16	[sp+0x2], r0
 f0 32 0c              ldsp16	r2, [sp+0xc]
 f0 37 28              ldsp16	r7, [sp+0x28]
 f5 2e                 cmp	r7, r2
 f0 34 10              ldsp16	r4, [sp+0x10]
 c5 ff ff              ldi16	r5, 0xffff
 fd 25                 cmov.slt	r4, r5
 f0 3c 10              stsp16	[sp+0x10], r4
 f1 26                 mov	r5, r2
 27                    sub	r5, r7
 03                    mov	r4, r7
 f2 52                 sub	r4, r2
 f5 17                 cmp	r2, r7
 fd 2c                 cmov.slt	r5, r4
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 23                    sub	r4, r7
 0d                    mov	r7, r5
 ec 3c                 udiv16	r7, r4
 f0 3f 30              stsp16	[sp+0x30], r7
 0b                    mov	r6, r7
 fe 34                 mul16	r6, r4
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f0 3c 2a              stsp16	[sp+0x2a], r4
 f0 3f 12              stsp16	[sp+0x12], r7
 23                    sub	r4, r7
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 f4 68                 stsp16	[sp+0xa], r4
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 3c                    cmp	r7, r4
 aa                    xor	r6, r6
 f1 02                 mov	r0, r2
 d9 2b                 brsge8	0x2b <L28>
 f1 23                 mov	r4, r3
 23                    sub	r4, r7
 e1 34 31              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 48              leasp	r6, 0x48
 5a                    stsp16	[sp+0x0], r6
 f0 36 2c              ldsp16	r6, [sp+0x2c]
 af                    xor	r7, r7
 e1 a9 31              call16	__avm_udivmodsi4
 f4 3b                 ldsp16	r7, [sp+0xe]
 d6 02                 adjsp	0x2
 f1 29                 mov	r6, r1
 f2 62                 mov32	q0, q2
 f1 0e                 mov	r1, r6
 a5                    xor	r5, r5
 f2 54                 sub	r5, r0
 f0 36 28              ldsp16	r6, [sp+0x28]
 3b                    cmp	r6, r7
 fd 05                 cmov.slt	r0, r5
 f2 07                 add	r0, r7
 f0 36 46              ldsp16	r6, [sp+0x46]
<L28>:
 a5                    xor	r5, r5
 0d                    mov	r7, r5
 f0 34 30              ldsp16	r4, [sp+0x30]
 24                    sub	r5, r4
 f0 3d 14              stsp16	[sp+0x14], r5
 f0 32 28              ldsp16	r2, [sp+0x28]
 f4 31                 ldsp16	r5, [sp+0xc]
 f5 15                 cmp	r2, r5
 04                    mov	r5, r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 fd 2c                 cmov.slt	r5, r4
 f0 3d 30              stsp16	[sp+0x30], r5
 f1 17                 mov	r2, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 45                 sub	r2, r5
 f0 3a 28              stsp16	[sp+0x28], r2
 f4 29                 ldsp16	r5, [sp+0xa]
 2d                    sub	r7, r5
 f4 73                 stsp16	[sp+0xc], r7
 30                    ldsp16	r4, [sp+0x2]
 d4 44                 jmp8	0x44 <L30>
<L29>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 28              ldsp16	r1, [sp+0x28]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 aa                    xor	r6, r6
 f0 3b 14              stsp16	[sp+0x14], r3
 f0 33 1c              ldsp16	r3, [sp+0x1c]
 fc 1e                 cmov.ult	r3, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 f5 15                 cmp	r2, r5
 f0 37 10              ldsp16	r7, [sp+0x10]
 fc 3e                 cmov.ult	r7, r6
 f4 32                 ldsp16	r6, [sp+0xc]
 f0 35 12              ldsp16	r5, [sp+0x12]
 fc 35                 cmov.ult	r6, r5
 f1 26                 mov	r5, r2
 f0 32 30              ldsp16	r2, [sp+0x30]
 f2 02                 add	r0, r2
 19                    add	r6, r5
 f2 07                 add	r0, r7
 f0 35 18              ldsp16	r5, [sp+0x18]
 f2 0d                 add	r1, r5
 2f                    ldsp16	r7, [sp+0x0]
 30                    ldsp16	r4, [sp+0x2]
 13                    add	r4, r7
 f2 23                 add	r4, r3
 f0 33 14              ldsp16	r3, [sp+0x14]
 f4 39                 ldsp16	r5, [sp+0xe]
 f5 27                 cmp	r5, r3
 f4 ab                 inc16	r3
 da 72 03              breq16	0x372 <L44>
<L30>:
 f1 16                 mov	r2, r6
 f5 04                 cmp	r0, r4
 f1 24                 mov	r5, r0
 fd 2c                 cmov.slt	r5, r4
 f5 20                 cmp	r4, r0
 f1 2c                 mov	r7, r0
 70                    stsp16	[sp+0x2], r4
 fd 3c                 cmov.slt	r7, r4
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 f0 39 18              stsp16	[sp+0x18], r1
 d3 a5                 brslt8	-0x5b <L29>
 f6 2d                 tst16	r5
 d3 a1                 brslt8	-0x5f <L29>
 a0                    xor	r4, r4
 cf 01                 cmpi.s8	r7, 0x1
 fd 67                 cmov.sge	r4, r7
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 28                    sub	r6, r4
 f4 ae                 inc16	r6
 9a                    zext8	r6
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 8c                 jmp8	-0x74 <L29>
<L31>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 f0 31 28              ldsp16	r1, [sp+0x28]
 f5 0b                 cmp	r1, r3
 f0 3c 10              stsp16	[sp+0x10], r4
 fd 25                 cmov.slt	r4, r5
 f0 3c 1c              stsp16	[sp+0x1c], r4
 f1 27                 mov	r5, r3
 f2 55                 sub	r5, r1
 f1 21                 mov	r4, r1
 f2 53                 sub	r4, r3
 f5 19                 cmp	r3, r1
 fd 2c                 cmov.slt	r5, r4
 c0 3f                 ldi8	r4, 0x3f
 cf 3f                 cmpi.s8	r7, 0x3f
 fc 27                 cmov.ult	r4, r7
 f4 78                 stsp16	[sp+0xe], r4
 a0                    xor	r4, r4
 f0 0e 01              cmpi.s8	r2, 0x1
 fd 62                 cmov.sge	r4, r2
 f0 3c 2e              stsp16	[sp+0x2e], r4
 f1 03                 mov	r0, r3
 f1 1f                 mov	r3, r7
 f2 4a                 sub	r3, r2
 01                    mov	r4, r5
 ec 23                 udiv16	r4, r3
 50                    stsp16	[sp+0x0], r4
 fe 23                 mul16	r4, r3
 09                    mov	r6, r5
 28                    sub	r6, r4
 a0                    xor	r4, r4
 f6 2a                 tst16	r2
 f1 2d                 mov	r7, r1
 f1 0c                 mov	r1, r4
 f0 38 02              stsp16	[sp+0x2], r0
 f4 5a                 stsp16	[sp+0x6], r6
 d9 2a                 brsge8	0x2a <L32>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 f2 52                 sub	r4, r2
 e1 1e 30              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 5c              leasp	r6, 0x5c
 5a                    stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 e1 94 30              call16	__avm_udivmodsi4
 f0 37 2a              ldsp16	r7, [sp+0x2a]
 d6 02                 adjsp	0x2
 f2 62                 mov32	q0, q2
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 35                    ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 04                 cmov.slt	r0, r4
 a0                    xor	r4, r4
 f4 1a                 ldsp16	r6, [sp+0x6]
 f2 05                 add	r0, r5
 f0 31 5a              ldsp16	r1, [sp+0x5a]
<L32>:
 f2 4e                 sub	r3, r6
 2a                    ldsp16	r6, [sp+0x0]
 22                    sub	r4, r6
 35                    ldsp16	r5, [sp+0x2]
 3d                    cmp	r7, r5
 fd 34                 cmov.slt	r6, r4
 5a                    stsp16	[sp+0x0], r6
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 33                    cmp	r4, r7
 f0 3b 08              stsp16	[sp+0x8], r3
 d0 07                 breq8	0x7 <L33>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 33                    cmp	r4, r7
 df 8d 00              brsge16	0x8d <L35>
<L33>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f5 2b                 cmp	r6, r3
 c1 01                 ldi8	r5, 0x1
 c4 ff ff              ldi16	r4, 0xffff
 fd 2c                 cmov.slt	r5, r4
 f0 3d 24              stsp16	[sp+0x24], r5
 f1 27                 mov	r5, r3
 26                    sub	r5, r6
 02                    mov	r4, r6
 f2 53                 sub	r4, r3
 f5 1e                 cmp	r3, r6
 fd 2c                 cmov.slt	r5, r4
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 33                    cmp	r4, r7
 f8 0c                 cset.ne	r4
 0b                    mov	r6, r7
 28                    sub	r6, r4
 f4 38                 ldsp16	r4, [sp+0xe]
 32                    cmp	r4, r6
 fd 34                 cmov.slt	r6, r4
 f0 3e 20              stsp16	[sp+0x20], r6
 a0                    xor	r4, r4
 0b                    mov	r6, r7
 f2 5a                 sub	r6, r2
 f0 3d 12              stsp16	[sp+0x12], r5
 0d                    mov	r7, r5
 04                    mov	r5, r4
 f0 3e 1e              stsp16	[sp+0x1e], r6
 ec 3e                 udiv16	r7, r6
 f6 2a                 tst16	r2
 09                    mov	r6, r5
 f0 3b 18              stsp16	[sp+0x18], r3
 d9 33                 brsge8	0x33 <L34>
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 f2 52                 sub	r4, r2
 f1 13                 mov	r2, r3
 f0 35 12              ldsp16	r5, [sp+0x12]
 f1 1f                 mov	r3, r7
 e1 90 2f              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 54              leasp	r6, 0x54
 5a                    stsp16	[sp+0x0], r6
 f0 36 20              ldsp16	r6, [sp+0x20]
 af                    xor	r7, r7
 e1 05 30              call16	__avm_udivmodsi4
 f1 2f                 mov	r7, r3
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f4 32                 ldsp16	r6, [sp+0xc]
 f5 2a                 cmp	r6, r2
 fd 25                 cmov.slt	r4, r5
 a5                    xor	r5, r5
 f1 1a                 mov	r3, r2
 f2 23                 add	r4, r3
 f0 3c 18              stsp16	[sp+0x18], r4
 f0 36 52              ldsp16	r6, [sp+0x52]
<L34>:
 27                    sub	r5, r7
 f1 17                 mov	r2, r7
 f4 33                 ldsp16	r7, [sp+0xc]
 f5 2f                 cmp	r7, r3
 0d                    mov	r7, r5
 f1 26                 mov	r5, r2
 fd 2f                 cmov.slt	r5, r7
 f0 3d 22              stsp16	[sp+0x22], r5
 f0 35 2e              ldsp16	r5, [sp+0x2e]
 f0 34 20              ldsp16	r4, [sp+0x20]
 31                    cmp	r4, r5
 df d9 02              brsge16	0x2d9 <L48>
<L35>:
 f0 35 2c              ldsp16	r5, [sp+0x2c]
 f0 36 2e              ldsp16	r6, [sp+0x2e]
 36                    cmp	r5, r6
 f1 1d                 mov	r3, r5
 fd 1e                 cmov.slt	r3, r6
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 31                    cmp	r4, r5
 da 12 02              breq16	0x212 <L44>
 f4 38                 ldsp16	r4, [sp+0xe]
 f5 23                 cmp	r4, r3
 dc 0b 02              brult16	0x20b <L44>
 f0 38 02              stsp16	[sp+0x2], r0
 f0 32 0c              ldsp16	r2, [sp+0xc]
 f0 37 28              ldsp16	r7, [sp+0x28]
 f5 2e                 cmp	r7, r2
 f0 34 10              ldsp16	r4, [sp+0x10]
 c5 ff ff              ldi16	r5, 0xffff
 fd 25                 cmov.slt	r4, r5
 f0 3c 10              stsp16	[sp+0x10], r4
 f1 26                 mov	r5, r2
 27                    sub	r5, r7
 03                    mov	r4, r7
 f2 52                 sub	r4, r2
 f5 17                 cmp	r2, r7
 fd 2c                 cmov.slt	r5, r4
 f0 34 2a              ldsp16	r4, [sp+0x2a]
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 23                    sub	r4, r7
 0d                    mov	r7, r5
 ec 3c                 udiv16	r7, r4
 f0 3f 30              stsp16	[sp+0x30], r7
 0b                    mov	r6, r7
 fe 34                 mul16	r6, r4
 0d                    mov	r7, r5
 2e                    sub	r7, r6
 f0 3c 2a              stsp16	[sp+0x2a], r4
 f0 3f 12              stsp16	[sp+0x12], r7
 23                    sub	r4, r7
 f0 37 2c              ldsp16	r7, [sp+0x2c]
 f4 68                 stsp16	[sp+0xa], r4
 f0 34 2e              ldsp16	r4, [sp+0x2e]
 3c                    cmp	r7, r4
 aa                    xor	r6, r6
 f1 02                 mov	r0, r2
 d9 2b                 brsge8	0x2b <L36>
 f1 23                 mov	r4, r3
 23                    sub	r4, r7
 e1 ed 2e              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 4c              leasp	r6, 0x4c
 5a                    stsp16	[sp+0x0], r6
 f0 36 2c              ldsp16	r6, [sp+0x2c]
 af                    xor	r7, r7
 e1 62 2f              call16	__avm_udivmodsi4
 f4 3b                 ldsp16	r7, [sp+0xe]
 d6 02                 adjsp	0x2
 f1 29                 mov	r6, r1
 f2 62                 mov32	q0, q2
 f1 0e                 mov	r1, r6
 a5                    xor	r5, r5
 f2 54                 sub	r5, r0
 f0 36 28              ldsp16	r6, [sp+0x28]
 3b                    cmp	r6, r7
 fd 05                 cmov.slt	r0, r5
 f2 07                 add	r0, r7
 f0 36 4a              ldsp16	r6, [sp+0x4a]
<L36>:
 a5                    xor	r5, r5
 0d                    mov	r7, r5
 f0 34 30              ldsp16	r4, [sp+0x30]
 24                    sub	r5, r4
 f0 3d 14              stsp16	[sp+0x14], r5
 f0 32 28              ldsp16	r2, [sp+0x28]
 f4 31                 ldsp16	r5, [sp+0xc]
 f5 15                 cmp	r2, r5
 04                    mov	r5, r4
 f0 34 14              ldsp16	r4, [sp+0x14]
 fd 2c                 cmov.slt	r5, r4
 f0 3d 30              stsp16	[sp+0x30], r5
 f1 17                 mov	r2, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 f2 45                 sub	r2, r5
 f0 3a 28              stsp16	[sp+0x28], r2
 f4 29                 ldsp16	r5, [sp+0xa]
 2d                    sub	r7, r5
 f4 73                 stsp16	[sp+0xc], r7
 30                    ldsp16	r4, [sp+0x2]
 d4 44                 jmp8	0x44 <L38>
<L37>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 28              ldsp16	r1, [sp+0x28]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 aa                    xor	r6, r6
 f0 3b 14              stsp16	[sp+0x14], r3
 f0 33 1c              ldsp16	r3, [sp+0x1c]
 fc 1e                 cmov.ult	r3, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 f5 15                 cmp	r2, r5
 f0 37 10              ldsp16	r7, [sp+0x10]
 fc 3e                 cmov.ult	r7, r6
 f4 32                 ldsp16	r6, [sp+0xc]
 f0 35 12              ldsp16	r5, [sp+0x12]
 fc 35                 cmov.ult	r6, r5
 f1 26                 mov	r5, r2
 f0 32 30              ldsp16	r2, [sp+0x30]
 f2 02                 add	r0, r2
 19                    add	r6, r5
 f2 07                 add	r0, r7
 f0 35 18              ldsp16	r5, [sp+0x18]
 f2 0d                 add	r1, r5
 2f                    ldsp16	r7, [sp+0x0]
 30                    ldsp16	r4, [sp+0x2]
 13                    add	r4, r7
 f2 23                 add	r4, r3
 f0 33 14              ldsp16	r3, [sp+0x14]
 f4 39                 ldsp16	r5, [sp+0xe]
 f5 27                 cmp	r5, r3
 f4 ab                 inc16	r3
 da 2b 01              breq16	0x12b <L44>
<L38>:
 f1 16                 mov	r2, r6
 f5 04                 cmp	r0, r4
 f1 24                 mov	r5, r0
 fd 2c                 cmov.slt	r5, r4
 f5 20                 cmp	r4, r0
 f1 2c                 mov	r7, r0
 70                    stsp16	[sp+0x2], r4
 fd 3c                 cmov.slt	r7, r4
 c2 7f                 ldi8	r6, 0x7f
 3b                    cmp	r6, r7
 f0 39 18              stsp16	[sp+0x18], r1
 d3 a5                 brslt8	-0x5b <L37>
 f6 2d                 tst16	r5
 d3 a1                 brslt8	-0x5f <L37>
 a0                    xor	r4, r4
 cf 01                 cmpi.s8	r7, 0x1
 fd 67                 cmov.sge	r4, r7
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 35                 cmov.ult	r6, r5
 28                    sub	r6, r4
 f4 ae                 inc16	r6
 9a                    zext8	r6
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 8c                 jmp8	-0x74 <L37>
<L39>:
 c0 01                 ldi8	r4, 0x1
 c5 ff ff              ldi16	r5, 0xffff
 3a                    ldsp16	r6, [sp+0x2]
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
 d9 33                 brsge8	0x33 <L40>
 02                    mov	r4, r6
 f2 51                 sub	r4, r1
 f1 27                 mov	r5, r3
 f0 3e 1c              stsp16	[sp+0x1c], r6
 e1 d2 2d              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 44              leasp	r6, 0x44
 5a                    stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 e1 48 2e              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 a5                    xor	r5, r5
 24                    sub	r5, r4
 f0 36 18              ldsp16	r6, [sp+0x18]
 3f                    ldsp16	r7, [sp+0x2]
 3e                    cmp	r7, r6
 fd 25                 cmov.slt	r4, r5
 f0 36 42              ldsp16	r6, [sp+0x42]
 06                    mov	r5, r6
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 f0 37 18              ldsp16	r7, [sp+0x18]
 f0 3d 3a              stsp16	[sp+0x3a], r5
 13                    add	r4, r7
 f0 3c 32              stsp16	[sp+0x32], r4
<L40>:
 30                    ldsp16	r4, [sp+0x2]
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
 f0 38 16              stsp16	[sp+0x16], r0
 d0 04                 breq8	0x4 <L42>
 f5 28                 cmp	r6, r0
 d9 2e                 brsge8	0x2e <L43>
<L42>:
 f1 1e                 mov	r3, r6
 0b                    mov	r6, r7
 f1 2d                 mov	r7, r1
 d6 f8                 adjsp	-0x8
 f0 3b 04              stsp16	[sp+0x4], r3
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f5 02                 cmp	r0, r2
 f8 0c                 cset.ne	r4
 f1 24                 mov	r5, r0
 24                    sub	r5, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 31                    cmp	r4, r5
 fd 2c                 cmov.slt	r5, r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 14 46              leasp	r4, 0x46
 e1 cb 1b              call16	_ZZN12_GLOBAL__N_117fillTriangle_implILh2EEEviiiiiiENKUl5PointS1_iiE_clES1_S1_ii
 f1 2b                 mov	r6, r3
 f0 33 0a              ldsp16	r3, [sp+0xa]
 d6 08                 adjsp	0x8
<L43>:
 f5 06                 cmp	r0, r6
 f1 20                 mov	r4, r0
 fd 26                 cmov.slt	r4, r6
 f5 02                 cmp	r0, r2
 d0 22                 breq8	0x22 <L44>
 f4 21                 ldsp16	r5, [sp+0x8]
 34                    cmp	r5, r4
 d2 1d                 brult8	0x1d <L44>
 f1 2b                 mov	r6, r3
 f1 2e                 mov	r7, r2
 d6 f8                 adjsp	-0x8
 f0 35 10              ldsp16	r5, [sp+0x10]
 f4 59                 stsp16	[sp+0x6], r5
 f4 50                 stsp16	[sp+0x4], r4
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 f0 14 46              leasp	r4, 0x46
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 f0 37 1e              ldsp16	r7, [sp+0x1e]
 e1 9a 1b              call16	_ZZN12_GLOBAL__N_117fillTriangle_implILh2EEEviiiiiiENKUl5PointS1_iiE_clES1_S1_ii
 d6 08                 adjsp	0x8
<L44>:
 d6 5e                 adjsp	0x5e
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
<L45>:
 f0 37 1e              ldsp16	r7, [sp+0x1e]
 fe 17                 mul16	r2, r7
 f0 35 12              ldsp16	r5, [sp+0x12]
 f2 56                 sub	r5, r2
 f0 3d 12              stsp16	[sp+0x12], r5
 2d                    sub	r7, r5
 a5                    xor	r5, r5
 f0 32 08              ldsp16	r2, [sp+0x8]
 f2 56                 sub	r5, r2
 f0 3d 40              stsp16	[sp+0x40], r5
 a5                    xor	r5, r5
 f0 3f 1e              stsp16	[sp+0x1e], r7
 27                    sub	r5, r7
 f0 3d 26              stsp16	[sp+0x26], r5
 f0 33 2e              ldsp16	r3, [sp+0x2e]
 f0 32 18              ldsp16	r2, [sp+0x18]
 d4 4f                 jmp8	0x4f <L47>
<L46>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 40              ldsp16	r1, [sp+0x40]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 f0 3b 30              stsp16	[sp+0x30], r3
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 aa                    xor	r6, r6
 fc 26                 cmov.ult	r4, r6
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 f0 37 14              ldsp16	r7, [sp+0x14]
 3d                    cmp	r7, r5
 f0 35 24              ldsp16	r5, [sp+0x24]
 fc 2e                 cmov.ult	r5, r6
 f0 36 26              ldsp16	r6, [sp+0x26]
 f0 33 12              ldsp16	r3, [sp+0x12]
 fc 33                 cmov.ult	r6, r3
 f0 37 22              ldsp16	r7, [sp+0x22]
 f0 32 18              ldsp16	r2, [sp+0x18]
 f2 17                 add	r2, r7
 f0 37 14              ldsp16	r7, [sp+0x14]
 1b                    add	r6, r7
 f2 15                 add	r2, r5
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 0d                 add	r1, r5
 25                    ldsp16	r5, [sp+0x0]
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 05                 add	r0, r5
 f2 04                 add	r0, r4
 f0 33 30              ldsp16	r3, [sp+0x30]
 f0 34 20              ldsp16	r4, [sp+0x20]
 f5 23                 cmp	r4, r3
 f4 ab                 inc16	r3
 da 18 fb              breq16	-0x4e8 <L27>
<L47>:
 f0 3e 14              stsp16	[sp+0x14], r6
 f5 10                 cmp	r2, r0
 f1 2a                 mov	r6, r2
 fd 30                 cmov.slt	r6, r0
 f5 02                 cmp	r0, r2
 f0 3a 18              stsp16	[sp+0x18], r2
 f1 26                 mov	r5, r2
 f1 20                 mov	r4, r0
 70                    stsp16	[sp+0x2], r4
 fd 28                 cmov.slt	r5, r0
 c3 7f                 ldi8	r7, 0x7f
 3d                    cmp	r7, r5
 f0 39 0a              stsp16	[sp+0xa], r1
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
 9a                    zext8	r6
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 e0 79 ff              jmp16	-135 <L46>
<L48>:
 f0 37 1e              ldsp16	r7, [sp+0x1e]
 fe 17                 mul16	r2, r7
 f0 35 12              ldsp16	r5, [sp+0x12]
 f2 56                 sub	r5, r2
 f0 3d 12              stsp16	[sp+0x12], r5
 2d                    sub	r7, r5
 a5                    xor	r5, r5
 f0 32 08              ldsp16	r2, [sp+0x8]
 f2 56                 sub	r5, r2
 f0 3d 40              stsp16	[sp+0x40], r5
 a5                    xor	r5, r5
 f0 3f 1e              stsp16	[sp+0x1e], r7
 27                    sub	r5, r7
 f0 3d 26              stsp16	[sp+0x26], r5
 f0 33 2e              ldsp16	r3, [sp+0x2e]
 f0 32 18              ldsp16	r2, [sp+0x18]
 d4 4f                 jmp8	0x4f <L50>
<L49>:
 f4 21                 ldsp16	r5, [sp+0x8]
 f5 0d                 cmp	r1, r5
 f0 31 40              ldsp16	r1, [sp+0x40]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 0d                 cmov.ult	r1, r5
 f0 3b 30              stsp16	[sp+0x30], r3
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 aa                    xor	r6, r6
 fc 26                 cmov.ult	r4, r6
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 f0 37 14              ldsp16	r7, [sp+0x14]
 3d                    cmp	r7, r5
 f0 35 24              ldsp16	r5, [sp+0x24]
 fc 2e                 cmov.ult	r5, r6
 f0 36 26              ldsp16	r6, [sp+0x26]
 f0 33 12              ldsp16	r3, [sp+0x12]
 fc 33                 cmov.ult	r6, r3
 f0 37 22              ldsp16	r7, [sp+0x22]
 f0 32 18              ldsp16	r2, [sp+0x18]
 f2 17                 add	r2, r7
 f0 37 14              ldsp16	r7, [sp+0x14]
 1b                    add	r6, r7
 f2 15                 add	r2, r5
 f4 29                 ldsp16	r5, [sp+0xa]
 f2 0d                 add	r1, r5
 25                    ldsp16	r5, [sp+0x0]
 f0 30 02              ldsp16	r0, [sp+0x2]
 f2 05                 add	r0, r5
 f2 04                 add	r0, r4
 f0 33 30              ldsp16	r3, [sp+0x30]
 f0 34 20              ldsp16	r4, [sp+0x20]
 f5 23                 cmp	r4, r3
 f4 ab                 inc16	r3
 da b1 fc              breq16	-0x34f <L35>
<L50>:
 f0 3e 14              stsp16	[sp+0x14], r6
 f5 10                 cmp	r2, r0
 f1 2a                 mov	r6, r2
 fd 30                 cmov.slt	r6, r0
 f5 02                 cmp	r0, r2
 f0 3a 18              stsp16	[sp+0x18], r2
 f1 26                 mov	r5, r2
 f1 20                 mov	r4, r0
 70                    stsp16	[sp+0x2], r4
 fd 28                 cmov.slt	r5, r0
 c3 7f                 ldi8	r7, 0x7f
 3d                    cmp	r7, r5
 f0 39 0a              stsp16	[sp+0xa], r1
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
 9a                    zext8	r6
 f1 27                 mov	r5, r3
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 e0 79 ff              jmp16	-135 <L49>
 00                    nop

<Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 ea                 adjsp	-0x16
 f1 0e                 mov	r1, r6
 75                    stsp16	[sp+0x2], r5
 f1 1c                 mov	r3, r4
 a0                    xor	r4, r4
 50                    stsp16	[sp+0x0], r4
 22                    sub	r4, r6
 f5 1c                 cmp	r3, r4
 de 29 02              brslt16	0x229 <L11>
 c1 80                 ldi8	r5, 0x80
 f2 25                 add	r5, r1
 f5 1d                 cmp	r3, r5
 df 20 02              brsge16	0x220 <L11>
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 de 1b 02              brslt16	0x21b <L11>
 f1 21                 mov	r4, r1
 c8 40                 addi.s8	r4, 0x40
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 df 12 02              brsge16	0x212 <L11>
 cf 02                 cmpi.s8	r7, 0x2
 d8 39                 bruge8	0x39 <L0>
 f1 21                 mov	r4, r1
 f4 b4                 dec16	r4
 90                    zext8	r4
 cc 10                 cmpi.s8	r4, 0x10
 d8 30                 bruge8	0x30 <L0>
 3a                    ldsp16	r6, [sp+0x2]
 f2 59                 sub	r6, r1
 f2 49                 sub	r3, r1
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f7 6a                 add32	q2, q2
 f0 04 0d 6a           ldi16	r0, 0x6a0d
 f0 01 00              ldi8	r1, 0x0
 f7 62                 add32	q0, q2
 f0 62 80              ldp16	r4, [q0]
 a5                    xor	r5, r5
 f1 03                 mov	r0, r3
 f0 06 2f 6a           ldi16	r2, 0x6a2f
 f0 03 00              ldi8	r3, 0x0
 f7 66                 add32	q1, q2
 f1 20                 mov	r4, r0
 06                    mov	r5, r6
 aa                    xor	r6, r6
 cf 01                 cmpi.s8	r7, 0x1
 db d8 01              brne16	0x1d8 <L10>
 d7 20                 sys	draw_sprite_self_masked
 e0 d5 01              jmp16	469 <L11>
<L0>:
 c0 01                 ldi8	r4, 0x1
 cf 03                 cmpi.s8	r7, 0x3
 fc 7c                 cmov.uge	r7, r4
 8f                    tst8	r7
 f0 3b 12              stsp16	[sp+0x12], r3
 da cf 01              breq16	0x1cf <L12>
 cf 01                 cmpi.s8	r7, 0x1
 db 95 03              brne16	0x395 <L22>
 f4 a1                 tst8	r1
 da 4c 05              breq16	0x54c <L32>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f0 3d 10              stsp16	[sp+0x10], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 a5                    xor	r5, r5
 55                    stsp16	[sp+0x0], r5
 c6 ff ff              ldi16	r6, 0xffff
 f0 00 03              ldi8	r0, 0x3
 35                    ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 51                 stsp16	[sp+0x4], r5
 f4 79                 stsp16	[sp+0xe], r5
 d4 31                 jmp8	0x31 <L2>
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
 f4 11                 ldsp16	r5, [sp+0x4]
 c9 10                 addi.s8	r5, 0x10
 f4 51                 stsp16	[sp+0x4], r5
 25                    ldsp16	r5, [sp+0x0]
 f4 b5                 dec16	r5
 55                    stsp16	[sp+0x0], r5
 f4 39                 ldsp16	r5, [sp+0xe]
 c9 f0                 addi.s8	r5, -0x10
 f4 79                 stsp16	[sp+0xe], r5
 f4 1a                 ldsp16	r6, [sp+0x6]
 f5 29                 cmp	r6, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 df 6f 01              brsge16	0x16f <L11>
<L2>:
 f0 38 0c              stsp16	[sp+0xc], r0
 f4 68                 stsp16	[sp+0xa], r4
 f1 16                 mov	r2, r6
 f1 25                 mov	r5, r1
 30                    ldsp16	r4, [sp+0x2]
 14                    add	r5, r4
 f1 2f                 mov	r7, r3
 1e                    add	r7, r6
 f4 ae                 inc16	r6
 cb 81                 addi.s8	r7, -0x7f
 cf 80                 cmpi.s8	r7, -0x80
 f4 61                 stsp16	[sp+0x8], r5
 d2 27                 brult8	0x27 <L3>
 cd 40                 cmpi.s8	r5, 0x40
 d8 23                 bruge8	0x23 <L3>
 f0 34 10              ldsp16	r4, [sp+0x10]
 f2 22                 add	r4, r2
 fa 44                 lsl16i	r5, 0x4
 f0 07 80 03           ldi16	r3, 0x380
 f9 74                 and	r3, r5
 f2 1c                 add	r3, r4
 c0 07                 ldi8	r4, 0x7
 f4 21                 ldsp16	r5, [sp+0x8]
 81                    and	r4, r5
 c1 01                 ldi8	r5, 0x1
 fa 04                 shl16v	r5, r4
 ed 86 21              ld8u	r4, [r3+1]
 91                    or	r4, r5
 ee 86 21              st8	[r3+1], r4
 30                    ldsp16	r4, [sp+0x2]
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
 d0 4f                 breq8	0x4f <L6>
 25                    ldsp16	r5, [sp+0x0]
 f2 1d                 add	r3, r5
 f4 21                 ldsp16	r5, [sp+0x8]
 f0 00 7f              ldi8	r0, 0x7f
 f5 03                 cmp	r0, r3
 d2 23                 brult8	0x23 <L5>
 cd 40                 cmpi.s8	r5, 0x40
 d8 1f                 bruge8	0x1f <L5>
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
 25                    ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f0 37 14              ldsp16	r7, [sp+0x14]
 97                    or	r5, r7
 59                    st8	[r6], r5
 f4 1a                 ldsp16	r6, [sp+0x6]
<L5>:
 f5 03                 cmp	r0, r3
 d2 1c                 brult8	0x1c <L6>
 cc 40                 cmpi.s8	r4, 0x40
 d8 18                 bruge8	0x18 <L6>
 c2 07                 ldi8	r6, 0x7
 88                    and	r6, r4
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f0 34 10              ldsp16	r4, [sp+0x10]
 18                    add	r6, r4
 20                    ldsp16	r4, [sp+0x0]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
 f4 1a                 ldsp16	r6, [sp+0x6]
<L6>:
 f5 29                 cmp	r6, r1
 f0 30 0c              ldsp16	r0, [sp+0xc]
 da 0b ff              breq16	-0xf5 <L1>
 f1 01                 mov	r0, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 04                 add	r0, r4
 3f                    ldsp16	r7, [sp+0x2]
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
 f4 12                 ldsp16	r6, [sp+0x4]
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
 f4 13                 ldsp16	r7, [sp+0x4]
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
 da af fe              breq16	-0x151 <L1>
 3f                    ldsp16	r7, [sp+0x2]
 25                    ldsp16	r5, [sp+0x0]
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
 f4 61                 stsp16	[sp+0x8], r5
 c6 80 03              ldi16	r6, 0x380
 f4 39                 ldsp16	r5, [sp+0xe]
 89                    and	r6, r5
 18                    add	r6, r4
 c5 00 05              ldi16	r5, 0x500
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f4 20                 ldsp16	r4, [sp+0x8]
 94                    or	r5, r4
 59                    st8	[r6], r5
<L9>:
 cf 40                 cmpi.s8	r7, 0x40
 f0 30 0c              ldsp16	r0, [sp+0xc]
 dd 82 fe              bruge16	-0x17e <L1>
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 dc 7b fe              brult16	-0x185 <L1>
 c1 07                 ldi8	r5, 0x7
 8d                    and	r7, r5
 c1 01                 ldi8	r5, 0x1
 fa 07                 shl16v	r5, r7
 c6 80 03              ldi16	r6, 0x380
 f4 3b                 ldsp16	r7, [sp+0xe]
 8b                    and	r6, r7
 f2 2b                 add	r6, r3
 c4 00 05              ldi16	r4, 0x500
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 91                    or	r4, r5
 58                    st8	[r6], r4
 e0 62 fe              jmp16	-414 <L1>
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
 da a9 03              breq16	0x3a9 <L33>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 a5                    xor	r5, r5
 55                    stsp16	[sp+0x0], r5
 f0 04 ff ff           ldi16	r0, 0xffff
 f0 02 03              ldi8	r2, 0x3
 35                    ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 71                 stsp16	[sp+0xc], r5
 f4 51                 stsp16	[sp+0x4], r5
 d4 31                 jmp8	0x31 <L14>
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
 25                    ldsp16	r5, [sp+0x0]
 f4 b5                 dec16	r5
 55                    stsp16	[sp+0x0], r5
 f4 11                 ldsp16	r5, [sp+0x4]
 c9 f0                 addi.s8	r5, -0x10
 f4 51                 stsp16	[sp+0x4], r5
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f5 01                 cmp	r0, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 d9 a5                 brsge8	-0x5b <L11>
<L14>:
 f4 60                 stsp16	[sp+0x8], r4
 f1 28                 mov	r6, r0
 f1 2d                 mov	r7, r1
 30                    ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
 f1 27                 mov	r5, r3
 f4 5a                 stsp16	[sp+0x6], r6
 16                    add	r5, r6
 f4 a8                 inc16	r0
 c9 81                 addi.s8	r5, -0x7f
 cd 80                 cmpi.s8	r5, -0x80
 d2 27                 brult8	0x27 <L15>
 cf 40                 cmpi.s8	r7, 0x40
 d8 23                 bruge8	0x23 <L15>
 f4 28                 ldsp16	r4, [sp+0xa]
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
 30                    ldsp16	r4, [sp+0x2]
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
 f4 1a                 ldsp16	r6, [sp+0x6]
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
 f4 19                 ldsp16	r5, [sp+0x6]
 cd ff                 cmpi.s8	r5, -0x1
 f0 38 0e              stsp16	[sp+0xe], r0
 d0 4e                 breq8	0x4e <L18>
 f1 27                 mov	r5, r3
 2a                    ldsp16	r6, [sp+0x0]
 16                    add	r5, r6
 c2 7f                 ldi8	r6, 0x7f
 39                    cmp	r6, r5
 d2 26                 brult8	0x26 <L17>
 cf 40                 cmpi.s8	r7, 0x40
 d8 22                 bruge8	0x22 <L17>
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
 2a                    ldsp16	r6, [sp+0x0]
 1e                    add	r7, r6
 4b                    ld8u	r6, [r7]
 f9 cc                 and	r6, r3
 5e                    st8	[r7], r6
 c2 7f                 ldi8	r6, 0x7f
<L17>:
 39                    cmp	r6, r5
 d2 1c                 brult8	0x1c <L18>
 cc 40                 cmpi.s8	r4, 0x40
 d8 18                 bruge8	0x18 <L18>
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
 20                    ldsp16	r4, [sp+0x0]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 81                    and	r4, r5
 58                    st8	[r6], r4
<L18>:
 f5 01                 cmp	r0, r1
 da 09 ff              breq16	-0xf7 <L13>
 f1 19                 mov	r3, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 1c                 add	r3, r4
 35                    ldsp16	r5, [sp+0x2]
 f4 18                 ldsp16	r4, [sp+0x6]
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
 f4 19                 ldsp16	r5, [sp+0x6]
 cd ff                 cmpi.s8	r5, -0x1
 da ac fe              breq16	-0x154 <L13>
 35                    ldsp16	r5, [sp+0x2]
 2a                    ldsp16	r6, [sp+0x0]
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
 dd 79 fe              bruge16	-0x187 <L13>
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 dc 73 fe              brult16	-0x18d <L13>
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
 e0 58 fe              jmp16	-424 <L13>
<L22>:
 f4 a1                 tst8	r1
 da 08 02              breq16	0x208 <L34>
 c4 00 05              ldi16	r4, 0x500
 f1 27                 mov	r5, r3
 14                    add	r5, r4
 f4 69                 stsp16	[sp+0xa], r5
 c0 01                 ldi8	r4, 0x1
 f2 51                 sub	r4, r1
 f0 06 ff ff           ldi16	r2, 0xffff
 f0 00 03              ldi8	r0, 0x3
 35                    ldsp16	r5, [sp+0x2]
 fa 44                 lsl16i	r5, 0x4
 f4 71                 stsp16	[sp+0xc], r5
 f4 51                 stsp16	[sp+0x4], r5
 d4 32                 jmp8	0x32 <L24>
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
 25                    ldsp16	r5, [sp+0x0]
 f4 b5                 dec16	r5
 55                    stsp16	[sp+0x0], r5
 f4 11                 ldsp16	r5, [sp+0x4]
 c9 f0                 addi.s8	r5, -0x10
 f4 51                 stsp16	[sp+0x4], r5
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f5 11                 cmp	r2, r1
 f0 33 12              ldsp16	r3, [sp+0x12]
 df db fd              brsge16	-0x225 <L11>
<L24>:
 f0 38 06              stsp16	[sp+0x6], r0
 f4 60                 stsp16	[sp+0x8], r4
 f1 2f                 mov	r7, r3
 f1 1a                 mov	r3, r2
 f1 29                 mov	r6, r1
 30                    ldsp16	r4, [sp+0x2]
 18                    add	r6, r4
 f2 2f                 add	r7, r3
 f4 aa                 inc16	r2
 cb 81                 addi.s8	r7, -0x7f
 cf 80                 cmpi.s8	r7, -0x80
 d2 26                 brult8	0x26 <L25>
 ce 40                 cmpi.s8	r6, 0x40
 d8 22                 bruge8	0x22 <L25>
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
 30                    ldsp16	r4, [sp+0x2]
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
 d0 49                 breq8	0x49 <L28>
 f0 30 12              ldsp16	r0, [sp+0x12]
 25                    ldsp16	r5, [sp+0x0]
 f2 05                 add	r0, r5
 c1 7f                 ldi8	r5, 0x7f
 f5 24                 cmp	r5, r0
 d2 20                 brult8	0x20 <L27>
 ce 40                 cmpi.s8	r6, 0x40
 d8 1c                 bruge8	0x1c <L27>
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
 25                    ldsp16	r5, [sp+0x0]
 19                    add	r6, r5
 46                    ld8u	r5, [r6]
 f4 3b                 ldsp16	r7, [sp+0xe]
 a7                    xor	r5, r7
 59                    st8	[r6], r5
 c1 7f                 ldi8	r5, 0x7f
<L27>:
 f5 24                 cmp	r5, r0
 d2 19                 brult8	0x19 <L28>
 cc 40                 cmpi.s8	r4, 0x40
 d8 15                 bruge8	0x15 <L28>
 c2 07                 ldi8	r6, 0x7
 88                    and	r6, r4
 c1 01                 ldi8	r5, 0x1
 fa 06                 shl16v	r5, r6
 fa 34                 lsl16i	r4, 0x4
 c6 80 03              ldi16	r6, 0x380
 88                    and	r6, r4
 f4 28                 ldsp16	r4, [sp+0xa]
 18                    add	r6, r4
 20                    ldsp16	r4, [sp+0x0]
 18                    add	r6, r4
 42                    ld8u	r4, [r6]
 a1                    xor	r4, r5
 58                    st8	[r6], r4
<L28>:
 f0 3a 0e              stsp16	[sp+0xe], r2
 f5 11                 cmp	r2, r1
 f0 30 06              ldsp16	r0, [sp+0x6]
 da 10 ff              breq16	-0xf0 <L23>
 f1 01                 mov	r0, r1
 f0 34 12              ldsp16	r4, [sp+0x12]
 f2 04                 add	r0, r4
 3f                    ldsp16	r7, [sp+0x2]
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
 da b4 fe              breq16	-0x14c <L23>
 35                    ldsp16	r5, [sp+0x2]
 2a                    ldsp16	r6, [sp+0x0]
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
 dd 85 fe              bruge16	-0x17b <L23>
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 dc 7e fe              brult16	-0x182 <L23>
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
 e0 65 fe              jmp16	-411 <L23>
<L32>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc 6b fc              brult16	-0x395 <L11>
 30                    ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd 65 fc              bruge16	-0x39b <L11>
 c0 07                 ldi8	r4, 0x7
 35                    ldsp16	r5, [sp+0x2]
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
 e0 4b fc              jmp16	-949 <L11>
<L33>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc 44 fc              brult16	-0x3bc <L11>
 30                    ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd 3e fc              bruge16	-0x3c2 <L11>
 c0 07                 ldi8	r4, 0x7
 3a                    ldsp16	r6, [sp+0x2]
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
 e0 21 fc              jmp16	-991 <L11>
<L34>:
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 dc 1a fc              brult16	-0x3e6 <L11>
 30                    ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 dd 14 fc              bruge16	-0x3ec <L11>
 c0 07                 ldi8	r4, 0x7
 35                    ldsp16	r5, [sp+0x2]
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
 e0 fa fb              jmp16	-1030 <L11>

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
 de d4 01              brslt16	0x1d4 <L17>
 33                    cmp	r4, r7
 de d0 01              brslt16	0x1d0 <L17>
 c3 80                 ldi8	r7, 0x80
 06                    mov	r5, r6
 17                    add	r5, r7
 31                    cmp	r4, r5
 df c8 01              brsge16	0x1c8 <L17>
 06                    mov	r5, r6
 c9 40                 addi.s8	r5, 0x40
 f0 37 16              ldsp16	r7, [sp+0x16]
 3d                    cmp	r7, r5
 df be 01              brsge16	0x1be <L17>
 f0 35 12              ldsp16	r5, [sp+0x12]
 cd 02                 cmpi.s8	r5, 0x2
 d8 3a                 bruge8	0x3a <L0>
 06                    mov	r5, r6
 f4 b5                 dec16	r5
 95                    zext8	r5
 cd 10                 cmpi.s8	r5, 0x10
 d8 32                 bruge8	0x32 <L0>
 f0 35 16              ldsp16	r5, [sp+0x16]
 26                    sub	r5, r6
 22                    sub	r4, r6
 f4 70                 stsp16	[sp+0xc], r4
 f1 06                 mov	r0, r6
 f2 39                 sub	r1, r1
 f7 60                 add32	q0, q0
 c6 11 6e              ldi16	r6, 0x6e11
 c3 00                 ldi8	r7, 0x0
 f7 6c                 add32	q3, q0
 f0 62 8c              ldp16	r4, [q3]
 08                    mov	r6, r4
 af                    xor	r7, r7
 f0 06 33 6e           ldi16	r2, 0x6e33
 f0 03 00              ldi8	r3, 0x0
 f7 67                 add32	q1, q3
 f0 34 12              ldsp16	r4, [sp+0x12]
 cc 01                 cmpi.s8	r4, 0x1
 db 80 01              brne16	0x180 <L16>
 f4 30                 ldsp16	r4, [sp+0xc]
 aa                    xor	r6, r6
 d7 20                 sys	draw_sprite_self_masked
 e0 7d 01              jmp16	381 <L17>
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
 de 24 01              brslt16	0x124 <L15>
 f0 34 16              ldsp16	r4, [sp+0x16]
 f2 04                 add	r0, r4
 f4 18                 ldsp16	r4, [sp+0x6]
 2c                    sub	r7, r4
 f4 af                 inc16	r7
 f0 34 12              ldsp16	r4, [sp+0x12]
 80                    tst8	r4
 f4 7b                 stsp16	[sp+0xe], r7
 d0 10                 breq8	0x10 <L4>
 cc 01                 cmpi.s8	r4, 0x1
 d1 18                 brne8	0x18 <L5>
 0b                    mov	r6, r7
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 70                 jmp8	0x70 <L9>
<L4>:
 0b                    mov	r6, r7
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 64                 jmp8	0x64 <L9>
<L5>:
 f0 0c 40              cmpi.s8	r0, 0x40
 d8 5f                 bruge8	0x5f <L9>
 f4 38                 ldsp16	r4, [sp+0xe]
 90                    zext8	r4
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
 50                    stsp16	[sp+0x0], r4
 d4 05                 jmp8	0x5 <L7>
<L6>:
 30                    ldsp16	r4, [sp+0x2]
 f5 20                 cmp	r4, r0
 d9 3f                 brsge8	0x3f <L9>
<L7>:
 2f                    ldsp16	r7, [sp+0x0]
 0b                    mov	r6, r7
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 f5 28                 cmp	r6, r0
 f1 20                 mov	r4, r0
 7a                    stsp16	[sp+0x2], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 50                    stsp16	[sp+0x0], r4
 f4 10                 ldsp16	r4, [sp+0x4]
 31                    cmp	r4, r5
 d9 e7                 brsge8	-0x19 <L6>
 2a                    ldsp16	r6, [sp+0x0]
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
 d4 bc                 jmp8	-0x44 <L6>
<L9>:
 f0 34 14              ldsp16	r4, [sp+0x14]
 f6 2c                 tst16	r4
 f4 3a                 ldsp16	r6, [sp+0xe]
 da 88 00              breq16	0x88 <L15>
 f0 30 16              ldsp16	r0, [sp+0x16]
 f0 35 14              ldsp16	r5, [sp+0x14]
 f2 35                 sub	r0, r5
 f0 35 12              ldsp16	r5, [sp+0x12]
 85                    tst8	r5
 d0 0f                 breq8	0xf <L10>
 cd 01                 cmpi.s8	r5, 0x1
 d1 16                 brne8	0x16 <L11>
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 27                 sys	draw_filled_rect_white
 d4 6b                 jmp8	0x6b <L15>
<L10>:
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 24                 mov	r5, r0
 c3 01                 ldi8	r7, 0x1
 d7 28                 sys	draw_filled_rect_black
 d4 60                 jmp8	0x60 <L15>
<L11>:
 f0 0c 40              cmpi.s8	r0, 0x40
 d8 5b                 bruge8	0x5b <L15>
 9a                    zext8	r6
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
 50                    stsp16	[sp+0x0], r4
 d4 05                 jmp8	0x5 <L13>
<L12>:
 35                    ldsp16	r5, [sp+0x2]
 f5 24                 cmp	r5, r0
 d9 3b                 brsge8	0x3b <L15>
<L13>:
 25                    ldsp16	r5, [sp+0x0]
 0d                    mov	r7, r5
 c2 07                 ldi8	r6, 0x7
 9e                    or	r7, r6
 f5 2c                 cmp	r7, r0
 f1 20                 mov	r4, r0
 7f                    stsp16	[sp+0x2], r7
 fd 27                 cmov.slt	r4, r7
 f4 ac                 inc16	r4
 50                    stsp16	[sp+0x0], r4
 f4 12                 ldsp16	r6, [sp+0x4]
 f5 29                 cmp	r6, r1
 d9 e6                 brsge8	-0x1a <L12>
 2f                    ldsp16	r7, [sp+0x0]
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
 d4 c0                 jmp8	-0x40 <L12>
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
 e0 92 fe              jmp16	-366 <L1>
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
 de b5 01              brslt16	0x1b5 <L17>
 f0 0d 40              cmpi.s8	r1, 0x40
 df af 01              brsge16	0x1af <L17>
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 2b                    sub	r6, r7
 38                    cmp	r6, r4
 df a6 01              brsge16	0x1a6 <L17>
 f1 2a                 mov	r6, r2
 f2 58                 sub	r6, r0
 f5 29                 cmp	r6, r1
 df 9d 01              brsge16	0x19d <L17>
 f1 29                 mov	r6, r1
 f2 28                 add	r6, r0
 c1 40                 ldi8	r5, 0x40
 ce 40                 cmpi.s8	r6, 0x40
 fd 2e                 cmov.slt	r5, r6
 f0 3d 1a              stsp16	[sp+0x1a], r5
 f0 0d 01              cmpi.s8	r1, 0x1
 f1 2a                 mov	r6, r2
 fd 71                 cmov.sge	r6, r1
 5a                    stsp16	[sp+0x0], r6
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
 25                    ldsp16	r5, [sp+0x0]
 df 6d 01              brsge16	0x16d <L17>
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 36                    cmp	r5, r6
 df 66 01              brsge16	0x166 <L17>
 f0 3f 20              stsp16	[sp+0x20], r7
 f2 55                 sub	r5, r1
 c3 f8                 ldi8	r7, 0xf8
 8d                    and	r7, r5
 f0 3f 14              stsp16	[sp+0x14], r7
 07                    mov	r5, r7
 f2 25                 add	r5, r1
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 36                    cmp	r5, r6
 df 51 01              brsge16	0x151 <L17>
 c2 07                 ldi8	r6, 0x7
 f9 c4                 and	r6, r1
 7a                    stsp16	[sp+0x2], r6
 c6 00 05              ldi16	r6, 0x500
 f0 37 18              ldsp16	r7, [sp+0x18]
 1b                    add	r6, r7
 f0 3e 1e              stsp16	[sp+0x1e], r6
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 2b                    sub	r6, r7
 f4 72                 stsp16	[sp+0xc], r6
 f0 36 14              ldsp16	r6, [sp+0x14]
 2c                    sub	r7, r4
 9f                    zext8	r7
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
 df 13 01              brsge16	0x113 <L17>
<L1>:
 30                    ldsp16	r4, [sp+0x2]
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
 55                    stsp16	[sp+0x0], r5
 d3 0d                 brslt8	0xd <L4>
 02                    mov	r4, r6
 c5 80 0f              ldi16	r5, 0xf80
 81                    and	r4, r5
 f0 35 1e              ldsp16	r5, [sp+0x1e]
 11                    add	r4, r5
 50                    stsp16	[sp+0x0], r4
 c4 80 0f              ldi16	r4, 0xf80
<L4>:
 35                    ldsp16	r5, [sp+0x2]
 85                    tst8	r5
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
 d0 8a                 breq8	-0x76 <L0>
 f0 34 20              ldsp16	r4, [sp+0x20]
 fe 34                 mul16	r6, r4
 f0 34 22              ldsp16	r4, [sp+0x22]
 18                    add	r6, r4
 f0 3e 12              stsp16	[sp+0x12], r6
 a5                    xor	r5, r5
 f0 38 16              stsp16	[sp+0x16], r0
 d4 0b                 jmp8	0xb <L7>
<L6>:
 f4 29                 ldsp16	r5, [sp+0xa]
 c9 08                 addi.s8	r5, 0x8
 95                    zext8	r5
 f4 33                 ldsp16	r7, [sp+0xc]
 37                    cmp	r5, r7
 dd 6d ff              bruge16	-0x93 <L0>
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
 d0 cb                 breq8	-0x35 <L6>
 f1 18                 mov	r3, r0
 f4 28                 ldsp16	r4, [sp+0xa]
 f2 1c                 add	r3, r4
 2a                    ldsp16	r6, [sp+0x0]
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
 d0 b0                 breq8	-0x50 <L6>
<L11>:
 f0 6c e3              ld8u	r7, [r1+]
 f4 10                 ldsp16	r4, [sp+0x4]
 8c                    and	r7, r4
 30                    ldsp16	r4, [sp+0x2]
 fa 0c                 shl16v	r7, r4
 20                    ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 d0 27                 breq8	0x27 <L15>
 cd 02                 cmpi.s8	r5, 0x2
 d0 14                 breq8	0x14 <L12>
 85                    tst8	r5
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
 d0 bd                 breq8	-0x43 <L10>
 fa a8                 lsr16i	r7, 0x8
 cd 02                 cmpi.s8	r5, 0x2
 c4 ff ff              ldi16	r4, 0xffff
 d0 ad                 breq8	-0x53 <L8>
 85                    tst8	r5
 d1 07                 brne8	0x7 <L16>
 ac                    xor	r7, r4
 ed 86 20              ld8u	r4, [r3+0]
 83                    and	r4, r7
 d4 a7                 jmp8	-0x59 <L9>
<L16>:
 ed 86 20              ld8u	r4, [r3+0]
 93                    or	r4, r7
 d4 a1                 jmp8	-0x5f <L9>
<L17>:
 d6 30                 adjsp	0x30
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret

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
 e1 94 21              call16	__avm_umulhisi3
 f4 50                 stsp16	[sp+0x4], r4
 f4 59                 stsp16	[sp+0x6], r5
 f0 1d 4f              ldsp8u	r5, [sp+0x4f]
 f4 38                 ldsp16	r4, [sp+0xe]
 e1 88 21              call16	__avm_umulhisi3
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 f1 21                 mov	r4, r1
 f0 36 4b              ldsp16	r6, [sp+0x4b]
 f0 1f 4d              ldsp8u	r7, [sp+0x4d]
 f0 3e 14              stsp16	[sp+0x14], r6
 f0 3f 16              stsp16	[sp+0x16], r7
 c2 7f                 ldi8	r6, 0x7f
 38                    cmp	r6, r4
 de 00 02              brslt16	0x200 <L11>
 f0 0c 40              cmpi.s8	r0, 0x40
 df fa 01              brsge16	0x1fa <L11>
 f0 37 22              ldsp16	r7, [sp+0x22]
 9f                    zext8	r7
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 f0 3f 22              stsp16	[sp+0x22], r7
 2b                    sub	r6, r7
 38                    cmp	r6, r4
 df ea 01              brsge16	0x1ea <L11>
 f1 2a                 mov	r6, r2
 f0 37 20              ldsp16	r7, [sp+0x20]
 2b                    sub	r6, r7
 f5 28                 cmp	r6, r0
 df df 01              brsge16	0x1df <L11>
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
 df af 01              brsge16	0x1af <L11>
 f5 0f                 cmp	r1, r7
 df aa 01              brsge16	0x1aa <L11>
 70                    stsp16	[sp+0x2], r4
 f2 38                 sub	r1, r0
 c2 f8                 ldi8	r6, 0xf8
 f9 c4                 and	r6, r1
 02                    mov	r4, r6
 f2 20                 add	r4, r0
 33                    cmp	r4, r7
 df 9c 01              brsge16	0x19c <L11>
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
 55                    stsp16	[sp+0x0], r5
 c5 00 05              ldi16	r5, 0x500
 f0 31 2a              ldsp16	r1, [sp+0x2a]
 f2 25                 add	r5, r1
 f0 3d 24              stsp16	[sp+0x24], r5
 f0 33 26              ldsp16	r3, [sp+0x26]
 f2 49                 sub	r3, r1
 35                    ldsp16	r5, [sp+0x2]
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
 df 25 01              brsge16	0x125 <L11>
<L1>:
 25                    ldsp16	r5, [sp+0x0]
 21                    sub	r4, r5
 f0 35 20              ldsp16	r5, [sp+0x20]
 26                    sub	r5, r6
 cd 08                 cmpi.s8	r5, 0x8
 f2 39                 sub	r1, r1
 f0 3e 1e              stsp16	[sp+0x1e], r6
 d2 05                 brult8	0x5 <L2>
 c1 ff                 ldi8	r5, 0xff
 75                    stsp16	[sp+0x2], r5
 d4 08                 jmp8	0x8 <L3>
<L2>:
 c7 ff ff              ldi16	r7, 0xffff
 0b                    mov	r6, r7
 fa 09                 shl16v	r6, r5
 ab                    xor	r6, r7
 7a                    stsp16	[sp+0x2], r6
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
 2a                    ldsp16	r6, [sp+0x0]
 8a                    tst8	r6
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
 d0 93                 breq8	-0x6d <L0>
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
 dd 72 ff              bruge16	-0x8e <L0>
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
 3a                    ldsp16	r6, [sp+0x2]
 82                    and	r4, r6
 f0 6c a7              ld8u	r5, [r3+]
 86                    and	r5, r6
 2a                    ldsp16	r6, [sp+0x0]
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
 d0 c6                 breq8	-0x3a <L8>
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
 d1 b8                 brne8	-0x48 <L9>
 e0 46 ff              jmp16	-186 <L6>
<L11>:
 d6 40                 adjsp	0x40
 b8                    pop16	r0
 b9                    pop16	r1
 ba                    pop16	r2
 bb                    pop16	r3
 ef                    ret
 00                    nop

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
 d0 3e                 breq8	0x3e <L0>
 8f                    tst8	r7
 d0 3b                 breq8	0x3b <L0>
 f4 a1                 tst8	r1
 d0 37                 breq8	0x37 <L0>
 8a                    tst8	r6
 d0 34                 breq8	0x34 <L0>
 5f                    stsp16	[sp+0x0], r7
 7a                    stsp16	[sp+0x2], r6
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
 d8 18                 bruge8	0x18 <L0>
 ed 9a 22              ld16	r4, [r5+2]
 ed b6 22              ld16	r5, [r3+2]
 34                    cmp	r5, r4
 f0 30 02              ldsp16	r0, [sp+0x2]
 2a                    ldsp16	r6, [sp+0x0]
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
 75                    stsp16	[sp+0x2], r5
 f4 52                 stsp16	[sp+0x4], r6
 06                    mov	r5, r6
 50                    stsp16	[sp+0x0], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 5c 02              brslt16	0x25c <L22>
 f0 02 7f              ldi8	r2, 0x7f
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 14                 cmp	r2, r4
 f8 24                 cset.slt	r4
 25                    ldsp16	r5, [sp+0x0]
 f5 15                 cmp	r2, r5
 f8 25                 cset.slt	r5
 84                    and	r5, r4
 85                    tst8	r5
 db 49 02              brne16	0x249 <L22>
 f4 19                 ldsp16	r5, [sp+0x6]
 30                    ldsp16	r4, [sp+0x2]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 40 02              brslt16	0x240 <L22>
 30                    ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d3 07                 brslt8	0x7 <L0>
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 df 34 02              brsge16	0x234 <L22>
<L0>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 04                 mov	r0, r4
 35                    ldsp16	r5, [sp+0x2]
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
 2f                    ldsp16	r7, [sp+0x0]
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
 d8 37                 bruge8	0x37 <L1>
 f1 10                 mov	r2, r0
 f2 30                 sub	r0, r0
 30                    ldsp16	r4, [sp+0x2]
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
 d0 40                 breq8	0x40 <L2>
 f1 0a                 mov	r1, r2
 f4 89                 lsr16.1	r1
 30                    ldsp16	r4, [sp+0x2]
 f5 1c                 cmp	r3, r4
 d1 67                 brne8	0x67 <L4>
 f0 32 00              ldsp16	r2, [sp+0x0]
 e0 94 00              jmp16	148 <L5>
<L1>:
 f2 39                 sub	r1, r1
 25                    ldsp16	r5, [sp+0x0]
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
 d0 29                 breq8	0x29 <L3>
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f1 2b                 mov	r6, r3
 f4 8e                 lsr16.1	r6
 20                    ldsp16	r4, [sp+0x0]
 f5 14                 cmp	r2, r4
 d1 74                 brne8	0x74 <L6>
 3f                    ldsp16	r7, [sp+0x2]
 e0 a5 00              jmp16	165 <L7>
<L2>:
 f4 18                 ldsp16	r4, [sp+0x6]
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 fd 2b                 cmov.slt	r5, r3
 f1 2f                 mov	r7, r3
 2c                    sub	r7, r4
 f2 53                 sub	r4, r3
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 9f                    zext8	r7
 20                    ldsp16	r4, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 e0 81 01              jmp16	385 <L21>
<L3>:
 f4 10                 ldsp16	r4, [sp+0x4]
 25                    ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 f4 21                 ldsp16	r5, [sp+0x8]
 01                    mov	r4, r5
 fd 22                 cmov.slt	r4, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f2 56                 sub	r5, r2
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 9a                    zext8	r6
 35                    ldsp16	r5, [sp+0x2]
 e0 68 01              jmp16	360 <L20>
<L4>:
 30                    ldsp16	r4, [sp+0x2]
 08                    mov	r6, r4
 f2 5b                 sub	r6, r3
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 f4 1b                 ldsp16	r7, [sp+0x6]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 02                    mov	r4, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 e1 f4 1d              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 18              leasp	r6, 0x18
 5a                    stsp16	[sp+0x0], r6
 f1 29                 mov	r6, r1
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 66 1e              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f1 10                 mov	r2, r0
 f2 44                 sub	r2, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 2a                    ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 fd 14                 cmov.slt	r2, r4
 f2 16                 add	r2, r6
 f0 31 16              ldsp16	r1, [sp+0x16]
<L5>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 1c                 cmp	r3, r4
 d1 47                 brne8	0x47 <L8>
 f1 23                 mov	r4, r3
 e0 f7 00              jmp16	247 <L17>
<L6>:
 2f                    ldsp16	r7, [sp+0x0]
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
 e1 b1 1d              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 14              leasp	r6, 0x14
 5a                    stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 23 1e              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f1 2d                 mov	r7, r1
 2e                    sub	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 fd 3e                 cmov.slt	r7, r6
 1d                    add	r7, r5
 f0 36 12              ldsp16	r6, [sp+0x12]
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 14                 cmp	r2, r4
 d1 5c                 brne8	0x5c <L12>
 f1 1a                 mov	r3, r2
 e0 d1 00              jmp16	209 <L19>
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
 da 90 00              breq16	0x90 <L16>
 f5 0d                 cmp	r1, r5
 d2 ed                 brult8	-0x13 <L9>
<L11>:
 20                    ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 f2 2c                 add	r7, r0
 f0 3a 04              stsp16	[sp+0x4], r2
 f1 13                 mov	r2, r3
 f2 44                 sub	r2, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 3a                    ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 fd 3a                 cmov.slt	r7, r2
 f0 32 04              ldsp16	r2, [sp+0x4]
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 f4 af                 inc16	r7
 9f                    zext8	r7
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
 50                    stsp16	[sp+0x0], r4
 d4 bf                 jmp8	-0x41 <L10>
<L12>:
 7f                    stsp16	[sp+0x2], r7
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
 d0 59                 breq8	0x59 <L18>
 3b                    cmp	r6, r7
 d2 f1                 brult8	-0xf <L13>
<L15>:
 f1 06                 mov	r0, r6
 f1 2b                 mov	r6, r3
 f2 29                 add	r6, r1
 f1 2e                 mov	r7, r2
 f2 5f                 sub	r7, r3
 f4 11                 ldsp16	r5, [sp+0x4]
 20                    ldsp16	r4, [sp+0x0]
 31                    cmp	r4, r5
 fd 37                 cmov.slt	r6, r7
 f1 22                 mov	r4, r2
 fd 23                 cmov.slt	r4, r3
 f4 ae                 inc16	r6
 9a                    zext8	r6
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
 d4 b9                 jmp8	-0x47 <L14>
<L16>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 20                    ldsp16	r4, [sp+0x0]
<L17>:
 f4 19                 ldsp16	r5, [sp+0x6]
 3a                    ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 0c                    mov	r7, r4
 f2 5f                 sub	r7, r3
 f2 4c                 sub	r3, r4
 fd 3b                 cmov.slt	r7, r3
 f4 af                 inc16	r7
 9f                    zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d4 1b                 jmp8	0x1b <L21>
<L18>:
 f0 32 08              ldsp16	r2, [sp+0x8]
 3f                    ldsp16	r7, [sp+0x2]
<L19>:
 f4 11                 ldsp16	r5, [sp+0x4]
 2a                    ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 f1 26                 mov	r5, r2
 fd 2b                 cmov.slt	r5, r3
 f1 2b                 mov	r6, r3
 f2 5a                 sub	r6, r2
 f2 43                 sub	r2, r3
 fd 32                 cmov.slt	r6, r2
 f4 ae                 inc16	r6
 9a                    zext8	r6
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
 75                    stsp16	[sp+0x2], r5
 f4 52                 stsp16	[sp+0x4], r6
 06                    mov	r5, r6
 50                    stsp16	[sp+0x0], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 5c 02              brslt16	0x25c <L22>
 f0 02 7f              ldi8	r2, 0x7f
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 14                 cmp	r2, r4
 f8 24                 cset.slt	r4
 25                    ldsp16	r5, [sp+0x0]
 f5 15                 cmp	r2, r5
 f8 25                 cset.slt	r5
 84                    and	r5, r4
 85                    tst8	r5
 db 49 02              brne16	0x249 <L22>
 f4 19                 ldsp16	r5, [sp+0x6]
 30                    ldsp16	r4, [sp+0x2]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 de 40 02              brslt16	0x240 <L22>
 30                    ldsp16	r4, [sp+0x2]
 cc 40                 cmpi.s8	r4, 0x40
 d3 07                 brslt8	0x7 <L0>
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 df 34 02              brsge16	0x234 <L22>
<L0>:
 f4 18                 ldsp16	r4, [sp+0x6]
 f1 04                 mov	r0, r4
 35                    ldsp16	r5, [sp+0x2]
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
 2f                    ldsp16	r7, [sp+0x0]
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
 d8 37                 bruge8	0x37 <L1>
 f1 10                 mov	r2, r0
 f2 30                 sub	r0, r0
 30                    ldsp16	r4, [sp+0x2]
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
 d0 40                 breq8	0x40 <L2>
 f1 0a                 mov	r1, r2
 f4 89                 lsr16.1	r1
 30                    ldsp16	r4, [sp+0x2]
 f5 1c                 cmp	r3, r4
 d1 67                 brne8	0x67 <L4>
 f0 32 00              ldsp16	r2, [sp+0x0]
 e0 94 00              jmp16	148 <L5>
<L1>:
 f2 39                 sub	r1, r1
 25                    ldsp16	r5, [sp+0x0]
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
 d0 29                 breq8	0x29 <L3>
 f0 33 0a              ldsp16	r3, [sp+0xa]
 f1 2b                 mov	r6, r3
 f4 8e                 lsr16.1	r6
 20                    ldsp16	r4, [sp+0x0]
 f5 14                 cmp	r2, r4
 d1 74                 brne8	0x74 <L6>
 3f                    ldsp16	r7, [sp+0x2]
 e0 a5 00              jmp16	165 <L7>
<L2>:
 f4 18                 ldsp16	r4, [sp+0x6]
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 fd 2b                 cmov.slt	r5, r3
 f1 2f                 mov	r7, r3
 2c                    sub	r7, r4
 f2 53                 sub	r4, r3
 fd 3c                 cmov.slt	r7, r4
 f4 af                 inc16	r7
 9f                    zext8	r7
 20                    ldsp16	r4, [sp+0x0]
 c2 01                 ldi8	r6, 0x1
 e0 81 01              jmp16	385 <L21>
<L3>:
 f4 10                 ldsp16	r4, [sp+0x4]
 25                    ldsp16	r5, [sp+0x0]
 34                    cmp	r5, r4
 f4 21                 ldsp16	r5, [sp+0x8]
 01                    mov	r4, r5
 fd 22                 cmov.slt	r4, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f2 56                 sub	r5, r2
 fd 35                 cmov.slt	r6, r5
 f4 ae                 inc16	r6
 9a                    zext8	r6
 35                    ldsp16	r5, [sp+0x2]
 e0 68 01              jmp16	360 <L20>
<L4>:
 30                    ldsp16	r4, [sp+0x2]
 08                    mov	r6, r4
 f2 5b                 sub	r6, r3
 f1 27                 mov	r5, r3
 24                    sub	r5, r4
 f4 1b                 ldsp16	r7, [sp+0x6]
 33                    cmp	r4, r7
 fd 35                 cmov.slt	r6, r5
 02                    mov	r4, r6
 f4 29                 ldsp16	r5, [sp+0xa]
 e1 7e 1b              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 18              leasp	r6, 0x18
 5a                    stsp16	[sp+0x0], r6
 f1 29                 mov	r6, r1
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 f0 1b              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f1 10                 mov	r2, r0
 f2 44                 sub	r2, r4
 f4 11                 ldsp16	r5, [sp+0x4]
 2a                    ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 fd 14                 cmov.slt	r2, r4
 f2 16                 add	r2, r6
 f0 31 16              ldsp16	r1, [sp+0x16]
<L5>:
 f4 32                 ldsp16	r6, [sp+0xc]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 1c                 cmp	r3, r4
 d1 47                 brne8	0x47 <L8>
 f1 23                 mov	r4, r3
 e0 f7 00              jmp16	247 <L17>
<L6>:
 2f                    ldsp16	r7, [sp+0x0]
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
 e1 3b 1b              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 14              leasp	r6, 0x14
 5a                    stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 ad 1b              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f1 2d                 mov	r7, r1
 2e                    sub	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 35                    ldsp16	r5, [sp+0x2]
 34                    cmp	r5, r4
 fd 3e                 cmov.slt	r7, r6
 1d                    add	r7, r5
 f0 36 12              ldsp16	r6, [sp+0x12]
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 20                 ldsp16	r4, [sp+0x8]
 f5 14                 cmp	r2, r4
 d1 5c                 brne8	0x5c <L12>
 f1 1a                 mov	r3, r2
 e0 d1 00              jmp16	209 <L19>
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
 da 90 00              breq16	0x90 <L16>
 f5 0d                 cmp	r1, r5
 d2 ed                 brult8	-0x13 <L9>
<L11>:
 20                    ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 f2 2c                 add	r7, r0
 f0 3a 04              stsp16	[sp+0x4], r2
 f1 13                 mov	r2, r3
 f2 44                 sub	r2, r4
 f4 19                 ldsp16	r5, [sp+0x6]
 3a                    ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 fd 3a                 cmov.slt	r7, r2
 f0 32 04              ldsp16	r2, [sp+0x4]
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 f4 af                 inc16	r7
 9f                    zext8	r7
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
 50                    stsp16	[sp+0x0], r4
 d4 bf                 jmp8	-0x41 <L10>
<L12>:
 7f                    stsp16	[sp+0x2], r7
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
 d0 59                 breq8	0x59 <L18>
 3b                    cmp	r6, r7
 d2 f1                 brult8	-0xf <L13>
<L15>:
 f1 06                 mov	r0, r6
 f1 2b                 mov	r6, r3
 f2 29                 add	r6, r1
 f1 2e                 mov	r7, r2
 f2 5f                 sub	r7, r3
 f4 11                 ldsp16	r5, [sp+0x4]
 20                    ldsp16	r4, [sp+0x0]
 31                    cmp	r4, r5
 fd 37                 cmov.slt	r6, r7
 f1 22                 mov	r4, r2
 fd 23                 cmov.slt	r4, r3
 f4 ae                 inc16	r6
 9a                    zext8	r6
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
 d4 b9                 jmp8	-0x47 <L14>
<L16>:
 f0 33 08              ldsp16	r3, [sp+0x8]
 20                    ldsp16	r4, [sp+0x0]
<L17>:
 f4 19                 ldsp16	r5, [sp+0x6]
 3a                    ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 27                 mov	r5, r3
 fd 2c                 cmov.slt	r5, r4
 0c                    mov	r7, r4
 f2 5f                 sub	r7, r3
 f2 4c                 sub	r3, r4
 fd 3b                 cmov.slt	r7, r3
 f4 af                 inc16	r7
 9f                    zext8	r7
 f1 22                 mov	r4, r2
 c2 01                 ldi8	r6, 0x1
 d4 1b                 jmp8	0x1b <L21>
<L18>:
 f0 32 08              ldsp16	r2, [sp+0x8]
 3f                    ldsp16	r7, [sp+0x2]
<L19>:
 f4 11                 ldsp16	r5, [sp+0x4]
 2a                    ldsp16	r6, [sp+0x0]
 39                    cmp	r6, r5
 f1 26                 mov	r5, r2
 fd 2b                 cmov.slt	r5, r3
 f1 2b                 mov	r6, r3
 f2 5a                 sub	r6, r2
 f2 43                 sub	r2, r3
 fd 32                 cmov.slt	r6, r2
 f4 ae                 inc16	r6
 9a                    zext8	r6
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
 7f                    stsp16	[sp+0x2], r7
 55                    stsp16	[sp+0x0], r5
 f4 5a                 stsp16	[sp+0x6], r6
 06                    mov	r5, r6
 f4 50                 stsp16	[sp+0x4], r4
 84                    and	r5, r4
 f6 2d                 tst16	r5
 d3 24                 brslt8	0x24 <L0>
 f0 00 7f              ldi8	r0, 0x7f
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 04                 cmp	r0, r4
 f8 25                 cset.slt	r5
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 04                 cmp	r0, r4
 f8 24                 cset.slt	r4
 81                    and	r4, r5
 80                    tst8	r4
 d1 11                 brne8	0x11 <L0>
 35                    ldsp16	r5, [sp+0x2]
 20                    ldsp16	r4, [sp+0x0]
 84                    and	r5, r4
 f6 2d                 tst16	r5
 d3 0a                 brslt8	0xa <L0>
 20                    ldsp16	r4, [sp+0x0]
 cc 40                 cmpi.s8	r4, 0x40
 d3 0c                 brslt8	0xc <L1>
 30                    ldsp16	r4, [sp+0x2]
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
 30                    ldsp16	r4, [sp+0x2]
 f1 14                 mov	r2, r4
 25                    ldsp16	r5, [sp+0x0]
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
 dd da 00              bruge16	0xda <L8>
 20                    ldsp16	r4, [sp+0x0]
 cc 01                 cmpi.s8	r4, 0x1
 0e                    mov	r7, r6
 fd 7c                 cmov.sge	r7, r4
 30                    ldsp16	r4, [sp+0x2]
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
 da f6 00              breq16	0xf6 <L9>
 f1 1a                 mov	r3, r2
 f4 8b                 lsr16.1	r3
 20                    ldsp16	r4, [sp+0x0]
 38                    cmp	r6, r4
 f0 39 08              stsp16	[sp+0x8], r1
 f0 3e 12              stsp16	[sp+0x12], r6
 db db 01              brne16	0x1db <L15>
 f4 13                 ldsp16	r7, [sp+0x4]
 f5 29                 cmp	r6, r1
 da 11 02              breq16	0x211 <L16>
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
 da fd 01              breq16	0x1fd <L17>
<L5>:
 f5 1a                 cmp	r3, r2
 f4 31                 ldsp16	r5, [sp+0xc]
 f2 0d                 add	r1, r5
 d2 ed                 brult8	-0x13 <L3>
 f0 3b 06              stsp16	[sp+0x6], r3
 25                    ldsp16	r5, [sp+0x0]
 3a                    ldsp16	r6, [sp+0x2]
 36                    cmp	r5, r6
 f1 14                 mov	r2, r4
 f0 36 12              ldsp16	r6, [sp+0x12]
 fd 16                 cmov.slt	r2, r6
 f4 53                 stsp16	[sp+0x4], r7
 f5 07                 cmp	r0, r7
 d2 5b                 brult8	0x5b <L7>
 f0 0e 40              cmpi.s8	r2, 0x40
 d9 56                 brsge8	0x56 <L7>
 06                    mov	r5, r6
 24                    sub	r5, r4
 22                    sub	r4, r6
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 fd 2c                 cmov.slt	r5, r4
 f4 ad                 inc16	r5
 95                    zext8	r5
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
 e0 68 ff              jmp16	-152 <L4>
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
 da 8a 00              breq16	0x8a <L11>
 f0 3b 1c              stsp16	[sp+0x1c], r3
 f1 05                 mov	r0, r5
 f4 88                 lsr16.1	r0
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 0c                 cmp	r1, r4
 f1 1d                 mov	r3, r5
 f0 3a 16              stsp16	[sp+0x16], r2
 db b1 01              brne16	0x1b1 <L20>
 f0 32 00              ldsp16	r2, [sp+0x0]
 f1 2c                 mov	r7, r0
 e0 dc 01              jmp16	476 <L21>
<L9>:
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 f1 11                 mov	r2, r1
 02                    mov	r4, r6
 f1 29                 mov	r6, r1
 04                    mov	r5, r4
 fd 34                 cmov.slt	r6, r4
 f4 10                 ldsp16	r4, [sp+0x4]
 f5 04                 cmp	r0, r4
 dc a4 fe              brult16	-0x15c <L0>
 01                    mov	r4, r5
 f1 02                 mov	r0, r2
 f2 50                 sub	r4, r0
 f2 35                 sub	r0, r5
 25                    ldsp16	r5, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 37                    cmp	r5, r7
 fd 20                 cmov.slt	r4, r0
 f4 ac                 inc16	r4
 90                    zext8	r4
 a5                    xor	r5, r5
 24                    sub	r5, r4
 36                    cmp	r5, r6
 df 8f fe              brsge16	-0x171 <L0>
 04                    mov	r5, r4
 16                    add	r5, r6
 f0 00 40              ldi8	r0, 0x40
 cd 40                 cmpi.s8	r5, 0x40
 fc 05                 cmov.ult	r0, r5
 80                    tst8	r4
 da 82 fe              breq16	-0x17e <L0>
 c5 00 05              ldi16	r5, 0x500
 f4 10                 ldsp16	r4, [sp+0x4]
 11                    add	r4, r5
 f4 50                 stsp16	[sp+0x4], r4
<L10>:
 06                    mov	r5, r6
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f4 ad                 inc16	r5
 55                    stsp16	[sp+0x0], r5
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
 20                    ldsp16	r4, [sp+0x0]
 f5 20                 cmp	r4, r0
 f1 29                 mov	r6, r1
 d3 d0                 brslt8	-0x30 <L10>
 e0 47 fe              jmp16	-441 <L0>
<L11>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 f1 23                 mov	r4, r3
 fd 21                 cmov.slt	r4, r1
 08                    mov	r6, r4
 20                    ldsp16	r4, [sp+0x0]
 cc 40                 cmpi.s8	r4, 0x40
 df 37 fe              brsge16	-0x1c9 <L0>
 f1 01                 mov	r0, r1
 f2 33                 sub	r0, r3
 f2 49                 sub	r3, r1
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 fd 03                 cmov.slt	r0, r3
 20                    ldsp16	r4, [sp+0x0]
 f6 2c                 tst16	r4
 de 24 fe              brslt16	-0x1dc <L0>
 f4 a8                 inc16	r0
 f1 70                 zext8	r0
 a0                    xor	r4, r4
 f2 50                 sub	r4, r0
 32                    cmp	r4, r6
 df 19 fe              brsge16	-0x1e7 <L0>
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
 25                    ldsp16	r5, [sp+0x0]
 d4 06                 jmp8	0x6 <L13>
<L12>:
 2a                    ldsp16	r6, [sp+0x0]
 30                    ldsp16	r4, [sp+0x2]
 32                    cmp	r4, r6
 df fc fd              brsge16	-0x204 <L0>
<L13>:
 09                    mov	r6, r5
 0e                    mov	r7, r6
 f9 e9                 or	r7, r2
 25                    ldsp16	r5, [sp+0x0]
 3d                    cmp	r7, r5
 7f                    stsp16	[sp+0x2], r7
 fd 2f                 cmov.slt	r5, r7
 f4 ad                 inc16	r5
 f4 a0                 tst8	r0
 d0 eb                 breq8	-0x15 <L12>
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
 d4 c0                 jmp8	-0x40 <L12>
<L15>:
 20                    ldsp16	r4, [sp+0x0]
 0c                    mov	r7, r4
 2e                    sub	r7, r6
 f4 7b                 stsp16	[sp+0xe], r7
 0e                    mov	r7, r6
 2c                    sub	r7, r4
 3a                    ldsp16	r6, [sp+0x2]
 32                    cmp	r4, r6
 f4 38                 ldsp16	r4, [sp+0xe]
 fd 27                 cmov.slt	r4, r7
 f0 31 04              ldsp16	r1, [sp+0x4]
 e1 96 17              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 20              leasp	r6, 0x20
 5a                    stsp16	[sp+0x0], r6
 f1 2b                 mov	r6, r3
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2a                 mov	r6, r2
 e1 08 18              call16	__avm_udivmodsi4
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
 db ef fd              brne16	-0x211 <L2>
<L16>:
 f1 0e                 mov	r1, r6
 d4 06                 jmp8	0x6 <L18>
<L17>:
 f0 31 08              ldsp16	r1, [sp+0x8]
 f0 36 12              ldsp16	r6, [sp+0x12]
<L18>:
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 31                    cmp	r4, r5
 f1 11                 mov	r2, r1
 f1 21                 mov	r4, r1
 06                    mov	r5, r6
 fd 26                 cmov.slt	r4, r6
 f5 07                 cmp	r0, r7
 f1 0f                 mov	r1, r7
 dc 6a fd              brult16	-0x296 <L0>
 cc 40                 cmpi.s8	r4, 0x40
 df 65 fd              brsge16	-0x29b <L0>
 f2 56                 sub	r5, r2
 f2 46                 sub	r2, r6
 2a                    ldsp16	r6, [sp+0x0]
 3f                    ldsp16	r7, [sp+0x2]
 3b                    cmp	r6, r7
 af                    xor	r7, r7
 fd 2a                 cmov.slt	r5, r2
 f4 ad                 inc16	r5
 95                    zext8	r5
 0b                    mov	r6, r7
 29                    sub	r6, r5
 38                    cmp	r6, r4
 c2 40                 ldi8	r6, 0x40
 df 50 fd              brsge16	-0x2b0 <L0>
 cc 01                 cmpi.s8	r4, 0x1
 fd 7c                 cmov.sge	r7, r4
 14                    add	r5, r4
 cd 40                 cmpi.s8	r5, 0x40
 fd 35                 cmov.slt	r6, r5
 3e                    cmp	r7, r6
 df 43 fd              brsge16	-0x2bd <L0>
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
 e0 0d fd              jmp16	-755 <L0>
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
 e1 e2 16              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 1a              leasp	r6, 0x1a
 5a                    stsp16	[sp+0x0], r6
 f1 28                 mov	r6, r0
 af                    xor	r7, r7
 f7 6b                 add32	q2, q3
 f1 2b                 mov	r6, r3
 e1 54 17              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 08                    mov	r6, r4
 f2 42                 sub	r2, r2
 f2 46                 sub	r2, r6
 30                    ldsp16	r4, [sp+0x2]
 25                    ldsp16	r5, [sp+0x0]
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
 e0 d2 00              jmp16	210 <L30>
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
 da b6 00              breq16	0xb6 <L29>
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
 df 82 00              brsge16	0x82 <L28>
 c1 7f                 ldi8	r5, 0x7f
 f5 27                 cmp	r5, r3
 d3 7c                 brslt8	0x7c <L28>
 f1 25                 mov	r5, r1
 24                    sub	r5, r4
 f2 51                 sub	r4, r1
 f4 13                 ldsp16	r7, [sp+0x4]
 f4 1a                 ldsp16	r6, [sp+0x6]
 3e                    cmp	r7, r6
 fd 2c                 cmov.slt	r5, r4
 f6 2a                 tst16	r2
 d3 6c                 brslt8	0x6c <L28>
 f4 ad                 inc16	r5
 95                    zext8	r5
 a0                    xor	r4, r4
 21                    sub	r4, r5
 f5 23                 cmp	r4, r3
 d9 63                 brsge8	0x63 <L28>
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
 d4 05                 jmp8	0x5 <L26>
<L25>:
 20                    ldsp16	r4, [sp+0x0]
 f5 22                 cmp	r4, r2
 d9 3b                 brsge8	0x3b <L28>
<L26>:
 0b                    mov	r6, r7
 06                    mov	r5, r6
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 2e                 mov	r7, r2
 55                    stsp16	[sp+0x0], r5
 fd 3d                 cmov.slt	r7, r5
 f4 af                 inc16	r7
 f5 08                 cmp	r1, r0
 d9 e9                 brsge8	-0x17 <L25>
 03                    mov	r4, r7
 22                    sub	r4, r6
 c5 ff ff              ldi16	r5, 0xffff
 fa 04                 shl16v	r5, r4
 f4 9d                 not16	r5
 02                    mov	r4, r6
 7f                    stsp16	[sp+0x2], r7
 c3 07                 ldi8	r7, 0x7
 83                    and	r4, r7
 3f                    ldsp16	r7, [sp+0x2]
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
 d4 c0                 jmp8	-0x40 <L25>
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
 db 4a ff              brne16	-0xb6 <L24>
<L29>:
 c2 7f                 ldi8	r6, 0x7f
<L30>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 31                    cmp	r4, r5
 f1 20                 mov	r4, r0
 fd 21                 cmov.slt	r4, r1
 f0 0e 40              cmpi.s8	r2, 0x40
 df eb fb              brsge16	-0x415 <L0>
 38                    cmp	r6, r4
 de e7 fb              brslt16	-0x419 <L0>
 f1 25                 mov	r5, r1
 f2 54                 sub	r5, r0
 f2 31                 sub	r0, r1
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 3b                    cmp	r6, r7
 fd 28                 cmov.slt	r5, r0
 f6 2a                 tst16	r2
 de d5 fb              brslt16	-0x42b <L0>
 f4 ad                 inc16	r5
 95                    zext8	r5
 aa                    xor	r6, r6
 29                    sub	r6, r5
 38                    cmp	r6, r4
 df cc fb              brsge16	-0x434 <L0>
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
 50                    stsp16	[sp+0x0], r4
 d4 06                 jmp8	0x6 <L32>
<L31>:
 30                    ldsp16	r4, [sp+0x2]
 f5 22                 cmp	r4, r2
 df a8 fb              brsge16	-0x458 <L0>
<L32>:
 2f                    ldsp16	r7, [sp+0x0]
 07                    mov	r5, r7
 c0 07                 ldi8	r4, 0x7
 94                    or	r5, r4
 f5 26                 cmp	r5, r2
 f1 22                 mov	r4, r2
 75                    stsp16	[sp+0x2], r5
 fd 25                 cmov.slt	r4, r5
 f4 ac                 inc16	r4
 50                    stsp16	[sp+0x0], r4
 f5 18                 cmp	r3, r0
 d9 e7                 brsge8	-0x19 <L31>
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
 d4 c2                 jmp8	-0x3e <L31>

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
 70                    stsp16	[sp+0x2], r4
 d4 12                 jmp8	0x12 <L1>
<L0>:
 20                    ldsp16	r4, [sp+0x0]
 f2 0c                 add	r1, r4
 f4 a9                 inc16	r1
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 b4                 dec16	r4
 f4 50                 stsp16	[sp+0x4], r4
 f5 03                 cmp	r0, r3
 f4 a8                 inc16	r0
 df 8d 01              brsge16	0x18d <L10>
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
 50                    stsp16	[sp+0x0], r4
 f0 31 02              ldsp16	r1, [sp+0x2]
 f4 a9                 inc16	r1
 f0 39 02              stsp16	[sp+0x2], r1
 f4 81                 lsl16.1	r1
 f2 0e                 add	r1, r6
 f1 24                 mov	r5, r0
 f4 b5                 dec16	r5
 f5 27                 cmp	r5, r3
 d9 c9                 brsge8	-0x37 <L0>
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
 da 07 ff              breq16	-0xf9 <L0>
 ed f4 22              ld16	r7, [r2+2]
 f4 10                 ldsp16	r4, [sp+0x4]
 1c                    add	r7, r4
 ed d4 20              ld16	r6, [r2+0]
 f2 5b                 sub	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 d2 1e                 brult8	0x1e <L7>
 cf 40                 cmpi.s8	r7, 0x40
 d8 1a                 bruge8	0x1a <L7>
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
 30                    ldsp16	r4, [sp+0x2]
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
 d2 1e                 brult8	0x1e <L9>
 cf 40                 cmpi.s8	r7, 0x40
 d8 1a                 bruge8	0x1a <L9>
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
 30                    ldsp16	r4, [sp+0x2]
 1c                    add	r7, r4
<L9>:
 ed d4 24              ld16	r6, [r2+4]
 cf 40                 cmpi.s8	r7, 0x40
 dd 81 fe              bruge16	-0x17f <L0>
 f2 2b                 add	r6, r3
 c0 7f                 ldi8	r4, 0x7f
 32                    cmp	r4, r6
 dc 79 fe              brult16	-0x187 <L0>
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
 e0 61 fe              jmp16	-415 <L0>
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
 75                    stsp16	[sp+0x2], r5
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
 df cf 01              brsge16	0x1cf <L10>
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
 50                    stsp16	[sp+0x0], r4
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
 20                    ldsp16	r4, [sp+0x0]
 da e5 fe              breq16	-0x11b <L0>
 30                    ldsp16	r4, [sp+0x2]
 ed f8 22              ld16	r7, [r4+2]
 f4 21                 ldsp16	r5, [sp+0x8]
 1d                    add	r7, r5
 68                    ld16	r6, [r4]
 f2 5b                 sub	r6, r3
 c1 7f                 ldi8	r5, 0x7f
 36                    cmp	r5, r6
 d2 25                 brult8	0x25 <L6>
 cf 40                 cmpi.s8	r7, 0x40
 d8 21                 bruge8	0x21 <L6>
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
 30                    ldsp16	r4, [sp+0x2]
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
 d8 24                 bruge8	0x24 <L8>
 f2 13                 add	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 d2 1c                 brult8	0x1c <L8>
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
 30                    ldsp16	r4, [sp+0x2]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
<L8>:
 ed f8 26              ld16	r7, [r4+6]
 f2 2c                 add	r7, r0
 f5 42                 ld16	r2, [r4]
 f2 43                 sub	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 d2 24                 brult8	0x24 <L9>
 cf 40                 cmpi.s8	r7, 0x40
 d8 20                 bruge8	0x20 <L9>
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
 30                    ldsp16	r4, [sp+0x2]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
 ed f8 26              ld16	r7, [r4+6]
 1d                    add	r7, r5
<L9>:
 ed 58 24              ld16	r2, [r4+4]
 cf 40                 cmpi.s8	r7, 0x40
 20                    ldsp16	r4, [sp+0x0]
 dd 48 fe              bruge16	-0x1b8 <L0>
 f2 13                 add	r2, r3
 c2 7f                 ldi8	r6, 0x7f
 f5 2a                 cmp	r6, r2
 dc 3f fe              brult16	-0x1c1 <L0>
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
 20                    ldsp16	r4, [sp+0x0]
 56                    st8	[r5], r6
 f4 11                 ldsp16	r5, [sp+0x4]
 e0 20 fe              jmp16	-480 <L0>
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
 7a                    stsp16	[sp+0x2], r6
 f1 17                 mov	r2, r7
 f2 44                 sub	r2, r4
 f0 37 1a              ldsp16	r7, [sp+0x1a]
 f0 3a 10              stsp16	[sp+0x10], r2
 ec 3a                 udiv16	r7, r2
 f0 31 33              ldsp16	r1, [sp+0x33]
 08                    mov	r6, r4
 f5 0c                 cmp	r1, r4
 f1 10                 mov	r2, r0
 d0 2b                 breq8	0x2b <L0>
 f1 25                 mov	r5, r1
 26                    sub	r5, r6
 f0 34 1a              ldsp16	r4, [sp+0x1a]
 f4 5b                 stsp16	[sp+0x6], r7
 e1 43 11              call16	__avm_umulhisi3
 d6 fe                 adjsp	-0x2
 f0 16 22              leasp	r6, 0x22
 5a                    stsp16	[sp+0x0], r6
 f0 36 12              ldsp16	r6, [sp+0x12]
 af                    xor	r7, r7
 e1 b8 11              call16	__avm_udivmodsi4
 d6 02                 adjsp	0x2
 f2 66                 mov32	q1, q2
 a0                    xor	r4, r4
 f2 52                 sub	r4, r2
 3a                    ldsp16	r6, [sp+0x2]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f5 28                 cmp	r6, r0
 fd 14                 cmov.slt	r2, r4
 f2 10                 add	r2, r0
 f0 35 20              ldsp16	r5, [sp+0x20]
<L0>:
 f0 3d 1e              stsp16	[sp+0x1e], r5
 aa                    xor	r6, r6
 2b                    sub	r6, r7
 30                    ldsp16	r4, [sp+0x2]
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
 70                    stsp16	[sp+0x2], r4
 f5 40                 ld16	r0, [r4]
 d4 3a                 jmp8	0x3a <L5>
<L3>:
 30                    ldsp16	r4, [sp+0x2]
 ed 98 24              ld16	r4, [r4+4]
 14                    add	r5, r4
 5f                    stsp16	[sp+0x0], r7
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
 30                    ldsp16	r4, [sp+0x2]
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
 d0 a1                 breq8	-0x5f <L1>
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
 de 8d 00              brslt16	0x8d <L10>
 f6 2d                 tst16	r5
 de 88 00              brslt16	0x88 <L10>
 ce 01                 cmpi.s8	r6, 0x1
 af                    xor	r7, r7
 fd 7e                 cmov.sge	r7, r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 40                 cmpi.s8	r4, 0x40
 d9 7d                 brsge8	0x7d <L10>
 cd 7f                 cmpi.s8	r5, 0x7f
 fc 1d                 cmov.ult	r3, r5
 f6 2c                 tst16	r4
 d3 75                 brslt8	0x75 <L10>
 f2 4f                 sub	r3, r7
 f4 ab                 inc16	r3
 f1 73                 zext8	r3
 aa                    xor	r6, r6
 f2 5b                 sub	r6, r3
 3b                    cmp	r6, r7
 d9 69                 brsge8	0x69 <L10>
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
 d4 08                 jmp8	0x8 <L7>
<L6>:
 f4 19                 ldsp16	r5, [sp+0x6]
 3a                    ldsp16	r6, [sp+0x2]
 39                    cmp	r6, r5
 f1 2d                 mov	r7, r1
 d9 40                 brsge8	0x40 <L9>
<L7>:
 08                    mov	r6, r4
 5a                    stsp16	[sp+0x0], r6
 c0 07                 ldi8	r4, 0x7
 98                    or	r6, r4
 39                    cmp	r6, r5
 01                    mov	r4, r5
 7a                    stsp16	[sp+0x2], r6
 fd 26                 cmov.slt	r4, r6
 f4 ac                 inc16	r4
 f1 0f                 mov	r1, r7
 f4 21                 ldsp16	r5, [sp+0x8]
 3d                    cmp	r7, r5
 d8 e5                 bruge8	-0x1b <L6>
 08                    mov	r6, r4
 25                    ldsp16	r5, [sp+0x0]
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
 d4 b8                 jmp8	-0x48 <L6>
<L9>:
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 60                    ld16	r4, [r4]
 70                    stsp16	[sp+0x2], r4
 f5 40                 ld16	r0, [r4]
<L10>:
 30                    ldsp16	r4, [sp+0x2]
 ed f8 22              ld16	r7, [r4+2]
 f2 2c                 add	r7, r0
 73                    st16	[r4], r7
 ed d8 26              ld16	r6, [r4+6]
 ed b8 28              ld16	r5, [r4+8]
 36                    cmp	r5, r6
 dc 11 ff              brult16	-0xef <L3>
 f0 30 02              ldsp16	r0, [sp+0x2]
 ed 90 2a              ld16	r4, [r0+10]
 13                    add	r4, r7
 50                    stsp16	[sp+0x0], r4
 ee 90 20              st16	[r0+0], r4
 26                    sub	r5, r6
 e0 08 ff              jmp16	-248 <L4>
 00                    nop

<Arduboy2::clear()>:
 e1 ff c4              call16	_ZN12Arduboy2Base5clearEv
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
 df 5d 02              brsge16	0x25d <L17>
 c0 7f                 ldi8	r4, 0x7f
 f5 23                 cmp	r4, r3
 de 56 02              brslt16	0x256 <L17>
 8f                    tst8	r7
 da 52 02              breq16	0x252 <L17>
 02                    mov	r4, r6
 c8 81                 addi.s8	r4, -0x7f
 90                    zext8	r4
 06                    mov	r5, r6
 ca e0                 addi.s8	r6, -0x20
 f0 00 a1              ldi8	r0, 0xa1
 5f                    stsp16	[sp+0x0], r7
 c3 1f                 ldi8	r7, 0x1f
 f5 20                 cmp	r4, r0
 fc 37                 cmov.ult	r6, r7
 f0 80 1e              ldm8u	r0, [0x11e]
 f4 a0                 tst8	r0
 fb 75                 cmov.ne	r6, r5
 f4 62                 stsp16	[sp+0x8], r6
 c4 a7 7c              ldi16	r4, 0x7ca7
 c1 00                 ldi8	r5, 0x0
 c6 84 7e              ldi16	r6, 0x7e84
 c3 00                 ldi8	r7, 0x0
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 f4 78                 stsp16	[sp+0xe], r4
 f0 3d 10              stsp16	[sp+0x10], r5
 2f                    ldsp16	r7, [sp+0x0]
 f1 21                 mov	r4, r1
 f4 1a                 ldsp16	r6, [sp+0x6]
 92                    or	r4, r6
 cf 01                 cmpi.s8	r7, 0x1
 d1 42                 brne8	0x42 <L1>
 cc 02                 cmpi.s8	r4, 0x2
 d8 3e                 bruge8	0x3e <L1>
 f0 0f fb              cmpi.s8	r3, -0x5
 de 11 02              brslt16	0x211 <L17>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f9                 cmpi.s8	r4, -0x7
 de 0a 02              brslt16	0x20a <L17>
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d0 12                 breq8	0x12 <L0>
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 06                 ldi8	r6, 0x6
 c3 08                 ldi8	r7, 0x8
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e1 16 c5              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L0>:
 f4 22                 ldsp16	r6, [sp+0x8]
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 db d0 00              brne16	0xd0 <L4>
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 0e              ldsp16	r2, [sp+0xe]
 f0 33 10              ldsp16	r3, [sp+0x10]
 d7 20                 sys	draw_sprite_self_masked
 e0 d9 01              jmp16	473 <L17>
<L1>:
 cf 02                 cmpi.s8	r7, 0x2
 d1 54                 brne8	0x54 <L3>
 cc 02                 cmpi.s8	r4, 0x2
 d8 50                 bruge8	0x50 <L3>
 f0 0f f5              cmpi.s8	r3, -0xb
 de cb 01              brslt16	0x1cb <L17>
 f4 28                 ldsp16	r4, [sp+0xa]
 cc f1                 cmpi.s8	r4, -0xf
 de c4 01              brslt16	0x1c4 <L17>
 c4 86 83              ldi16	r4, 0x8386
 c1 00                 ldi8	r5, 0x0
 c6 f4 8a              ldi16	r6, 0x8af4
 c3 00                 ldi8	r7, 0x0
 f4 a0                 tst8	r0
 fb 66                 cmov.ne	r4, r6
 fb 6f                 cmov.ne	r5, r7
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
 f4 18                 ldsp16	r4, [sp+0x6]
 f5 0c                 cmp	r1, r4
 d0 12                 breq8	0x12 <L2>
 d6 ff                 adjsp	-0x1
 f0 29 00              stsp8	[sp+0x0], r1
 c2 0c                 ldi8	r6, 0xc
 c3 10                 ldi8	r7, 0x10
 f1 23                 mov	r4, r3
 f4 2d                 ldsp16	r5, [sp+0xb]
 e1 be c4              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L2>:
 f4 22                 ldsp16	r6, [sp+0x8]
 9a                    zext8	r6
 f4 18                 ldsp16	r4, [sp+0x6]
 cc 01                 cmpi.s8	r4, 0x1
 db 84 01              brne16	0x184 <L15>
 f1 23                 mov	r4, r3
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 d7 20                 sys	draw_sprite_self_masked
 e0 81 01              jmp16	385 <L17>
<L3>:
 c5 fa ff              ldi16	r5, 0xfffa
 f3 37                 mulsu8.w	r5, r7
 f5 27                 cmp	r5, r3
 df 77 01              brsge16	0x177 <L17>
 07                    mov	r5, r7
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 42                 sub	r2, r2
 f1 2a                 mov	r6, r2
 29                    sub	r6, r5
 f4 2b                 ldsp16	r7, [sp+0xa]
 3b                    cmp	r6, r7
 2f                    ldsp16	r7, [sp+0x0]
 df 67 01              brsge16	0x167 <L17>
 f4 1a                 ldsp16	r6, [sp+0x6]
 f5 0e                 cmp	r1, r6
 f8 0e                 cset.ne	r6
 f4 52                 stsp16	[sp+0x4], r6
 f0 39 0c              stsp16	[sp+0xc], r1
 d0 4f                 breq8	0x4f <L5>
 cc 02                 cmpi.s8	r4, 0x2
 d8 4b                 bruge8	0x4b <L5>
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
 9a                    zext8	r6
 f0 0c 01              cmpi.s8	r0, 0x1
 f4 55                 stsp16	[sp+0x5], r5
 fd 68                 cmov.sge	r5, r0
 2d                    sub	r7, r5
 9f                    zext8	r7
 e1 47 c4              call16	_ZN12Arduboy2Base8fillRectEiihhh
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
 e0 09 01              jmp16	265 <L16>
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
 9a                    zext8	r6
 f1 26                 mov	r5, r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 f0 3e 14              stsp16	[sp+0x14], r6
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 de ce 00              brslt16	0xce <L17>
 d4 1f                 jmp8	0x1f <L8>
<L7>:
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 ad                 inc16	r5
 f1 15                 mov	r2, r5
 f1 72                 zext8	r2
 f0 36 14              ldsp16	r6, [sp+0x14]
 f5 16                 cmp	r2, r6
 f0 33 1a              ldsp16	r3, [sp+0x1a]
 2f                    ldsp16	r7, [sp+0x0]
 dd b8 00              bruge16	0xb8 <L17>
 fe 17                 mul16	r2, r7
 f2 13                 add	r2, r3
 c0 7f                 ldi8	r4, 0x7f
 f5 22                 cmp	r4, r2
 de ad 00              brslt16	0xad <L17>
<L8>:
 f4 79                 stsp16	[sp+0xe], r5
 f0 3a 08              stsp16	[sp+0x8], r2
 f0 34 12              ldsp16	r4, [sp+0x12]
 f5 22                 cmp	r4, r2
 d9 d5                 brsge8	-0x2b <L7>
 01                    mov	r4, r5
 90                    zext8	r4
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
 80                    tst8	r4
 f8 07                 cset.eq	r7
 8d                    and	r7, r5
 8f                    tst8	r7
 d1 aa                 brne8	-0x56 <L7>
 f1 16                 mov	r2, r6
 25                    ldsp16	r5, [sp+0x0]
 f2 15                 add	r2, r5
 c1 fe                 ldi8	r5, 0xfe
 f1 0c                 mov	r1, r4
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 f0 03 01              ldi8	r3, 0x1
 d0 15                 breq8	0x15 <L13>
<L12>:
 f1 2d                 mov	r7, r1
 ac                    xor	r7, r4
 f9 ec                 and	r7, r3
 8f                    tst8	r7
 d1 0d                 brne8	0xd <L13>
 2f                    ldsp16	r7, [sp+0x0]
 f2 17                 add	r2, r7
 f9 34                 and	r1, r5
 f4 89                 lsr16.1	r1
 f4 b0                 dec16	r0
 f4 a0                 tst8	r0
 d1 eb                 brne8	-0x15 <L12>
<L13>:
 f4 11                 ldsp16	r5, [sp+0x4]
 94                    or	r5, r4
 f9 ac                 and	r5, r3
 85                    tst8	r5
 d0 26                 breq8	0x26 <L14>
 f0 0e 40              cmpi.s8	r2, 0x40
 c3 40                 ldi8	r7, 0x40
 fd 3a                 cmov.slt	r7, r2
 a5                    xor	r5, r5
 ce 01                 cmpi.s8	r6, 0x1
 fd 6e                 cmov.sge	r5, r6
 37                    cmp	r5, r7
 d9 17                 brsge8	0x17 <L14>
 f9 8c                 and	r4, r3
 80                    tst8	r4
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 1a                 ldsp16	r6, [sp+0x6]
 fb 66                 cmov.ne	r4, r6
 d6 ff                 adjsp	-0x1
 f1 30                 stsp8	[sp+0x0], r4
 2d                    sub	r7, r5
 f4 24                 ldsp16	r4, [sp+0x9]
 f4 06                 ldsp16	r6, [sp+0x1]
 e1 41 c3              call16	_ZN12Arduboy2Base8fillRectEiihhh
 d6 01                 adjsp	0x1
<L14>:
 f4 a0                 tst8	r0
 da 4c ff              breq16	-0xb4 <L7>
 f0 0e 40              cmpi.s8	r2, 0x40
 f1 2a                 mov	r6, r2
 f1 21                 mov	r4, r1
 d3 8c                 brslt8	-0x74 <L11>
 e0 40 ff              jmp16	-192 <L7>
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
 00                    nop

<Arduboy2::write(unsigned char const*, unsigned int)>:
 b3                    push16	r3
 b2                    push16	r2
 b1                    push16	r1
 b0                    push16	r0
 d6 fc                 adjsp	-0x4
 f1 0d                 mov	r1, r5
 5a                    stsp16	[sp+0x0], r6
 f6 2e                 tst16	r6
 da 9f 00              breq16	0x9f <L8>
 f0 90 1e              ldm8u	r4, [0x11e]
 f2 30                 sub	r0, r0
 f0 33 00              ldsp16	r3, [sp+0x0]
 d4 17                 jmp8	0x17 <L2>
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
 d0 7e                 breq8	0x7e <L8>
<L2>:
 04                    mov	r5, r4
 f0 6c c3              ld8u	r6, [r1+]
 ce 0d                 cmpi.s8	r6, 0xd
 c3 01                 ldi8	r7, 0x1
 d1 06                 brne8	0x6 <L3>
 83                    and	r4, r7
 80                    tst8	r4
 f1 20                 mov	r4, r0
 d0 ea                 breq8	-0x16 <L1>
<L3>:
 ce 0a                 cmpi.s8	r6, 0xa
 d1 04                 brne8	0x4 <L4>
 87                    and	r5, r7
 85                    tst8	r5
 d0 d1                 breq8	-0x2f <L0>
<L4>:
 f0 c8 16              ldm16	r2, [0x116]
 f0 94 1d              ldm8u	r5, [0x11d]
 85                    tst8	r5
 d0 24                 breq8	0x24 <L5>
 f0 90 1c              ldm8u	r4, [0x11c]
 c5 fb ff              ldi16	r5, 0xfffb
 70                    stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 f0 00 80              ldi8	r0, 0x80
 f2 05                 add	r0, r5
 f0 dc 18              ldm16	r7, [0x118]
 f5 02                 cmp	r0, r2
 d9 18                 brsge8	0x18 <L6>
 35                    ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 17                    add	r5, r7
 f2 42                 sub	r2, r2
 f0 e8 16              stm16	[0x116], r2
 f0 f4 18              stm16	[0x118], r5
 d4 0a                 jmp8	0xa <L7>
<L5>:
 f0 94 1c              ldm8u	r5, [0x11c]
 75                    stsp16	[sp+0x2], r5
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
 e1 f2 fc              call16	_ZN8Arduboy28drawCharEiihhhh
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
 d1 82                 brne8	-0x7e <L2>
<L8>:
 20                    ldsp16	r4, [sp+0x0]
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
 e1 25 ff              call16	_ZN8Arduboy25writeEPKhj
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
 e1 04 ff              call16	_ZN8Arduboy25writeEPKhj
 f2 01                 add	r0, r1
 ed 80 20              ld8u	r4, [r0+0]
 80                    tst8	r4
 da b7 00              breq16	0xb7 <L11>
 f1 21                 mov	r4, r1
 a5                    xor	r5, r5
 f7 66                 add32	q1, q2
 f0 60 c4              ldp8u	r6, [q1]
 8a                    tst8	r6
 da ab 00              breq16	0xab <L11>
 f0 90 1e              ldm8u	r4, [0x11e]
 f0 31 04              ldsp16	r1, [sp+0x4]
 d4 0d                 jmp8	0xd <L5>
<L2>:
 a0                    xor	r4, r4
<L3>:
 f0 31 04              ldsp16	r1, [sp+0x4]
<L4>:
 f4 a9                 inc16	r1
 f0 60 c4              ldp8u	r6, [q1]
 8a                    tst8	r6
 da 99 00              breq16	0x99 <L12>
<L5>:
 f0 39 04              stsp16	[sp+0x4], r1
 f2 61                 mov32	q0, q1
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f7 64                 add32	q1, q0
 ce 0d                 cmpi.s8	r6, 0xd
 c1 01                 ldi8	r5, 0x1
 d1 05                 brne8	0x5 <L6>
 0c                    mov	r7, r4
 8d                    and	r7, r5
 8f                    tst8	r7
 d0 dc                 breq8	-0x24 <L2>
<L6>:
 ce 0a                 cmpi.s8	r6, 0xa
 d1 17                 brne8	0x17 <L7>
 81                    and	r4, r5
 80                    tst8	r4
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
 d4 c2                 jmp8	-0x3e <L3>
<L7>:
 f0 d0 16              ldm16	r4, [0x116]
 f0 94 1d              ldm8u	r5, [0x11d]
 85                    tst8	r5
 f0 31 04              ldsp16	r1, [sp+0x4]
 50                    stsp16	[sp+0x0], r4
 d0 23                 breq8	0x23 <L8>
 f0 90 1c              ldm8u	r4, [0x11c]
 c5 fb ff              ldi16	r5, 0xfffb
 70                    stsp16	[sp+0x2], r4
 f3 34                 mulsu8.w	r5, r4
 c3 80                 ldi8	r7, 0x80
 1d                    add	r7, r5
 f0 c0 18              ldm16	r0, [0x118]
 20                    ldsp16	r4, [sp+0x0]
 3c                    cmp	r7, r4
 d9 19                 brsge8	0x19 <L9>
 35                    ldsp16	r5, [sp+0x2]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f2 24                 add	r5, r0
 a0                    xor	r4, r4
 50                    stsp16	[sp+0x0], r4
 f0 f0 16              stm16	[0x116], r4
 f0 f4 18              stm16	[0x118], r5
 d4 0b                 jmp8	0xb <L10>
<L8>:
 f0 94 1c              ldm8u	r5, [0x11c]
 75                    stsp16	[sp+0x2], r5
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
 30                    ldsp16	r4, [sp+0x2]
 e1 de fb              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 1c              ldm8u	r5, [0x11c]
 f3 14                 mulu8.w	r5, r4
 f0 d0 16              ldm16	r4, [0x116]
 11                    add	r4, r5
 f0 f0 16              stm16	[0x116], r4
 f0 90 1e              ldm8u	r4, [0x11e]
 e0 61 ff              jmp16	-159 <L4>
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
 d1 22                 brne8	0x22 <L0>
 5a                    stsp16	[sp+0x0], r6
 7f                    stsp16	[sp+0x2], r7
 f0 12 00              leasp	r2, 0x0
 c6 f7 79              ldi16	r6, 0x79f7
 c3 00                 ldi8	r7, 0x0
 f0 14 04              leasp	r4, 0x4
 c1 0c                 ldi8	r5, 0xc
 d7 30                 sys	vsnprintf_p
 08                    mov	r6, r4
 f6 2e                 tst16	r6
 d3 15                 brslt8	0x15 <L1>
 f0 15 04              leasp	r5, 0x4
 f1 06                 mov	r0, r6
 e1 0f fe              call16	_ZN8Arduboy25writeEPKhj
 f1 20                 mov	r4, r0
 d4 0a                 jmp8	0xa <L2>
<L0>:
 d6 fe                 adjsp	-0x2
 50                    stsp16	[sp+0x0], r4
 d5 0a                 call8	_ZN8Arduboy25printEmi
 d6 02                 adjsp	0x2
 d4 01                 jmp8	0x1 <L2>
<L1>:
 a0                    xor	r4, r4
<L2>:
 d6 10                 adjsp	0x10
 b8                    pop16	r0
 ba                    pop16	r2
 ef                    ret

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
 d9 41                 brsge8	0x41 <L2>
 cc 02                 cmpi.s8	r4, 0x2
 da ab 00              breq16	0xab <L5>
 cc 08                 cmpi.s8	r4, 0x8
 d1 45                 brne8	0x45 <L3>
 c6 ff 79              ldi16	r6, 0x79ff
 c3 00                 ldi8	r7, 0x0
 e0 ab 00              jmp16	171 <L7>
<L0>:
 c0 01                 ldi8	r4, 0x1
 f0 94 1e              ldm8u	r5, [0x11e]
 f1 70                 zext8	r0
 f1 10                 mov	r2, r0
 f0 0c 0d              cmpi.s8	r0, 0xd
 d1 04                 brne8	0x4 <L1>
 85                    tst8	r5
 da bb 00              breq16	0xbb <L10>
<L1>:
 f0 0e 0a              cmpi.s8	r2, 0xa
 db bc 00              brne16	0xbc <L11>
 85                    tst8	r5
 db b8 00              brne16	0xb8 <L11>
 a5                    xor	r5, r5
 f0 f4 16              stm16	[0x116], r5
 f0 94 1c              ldm8u	r5, [0x11c]
 15                    add	r5, r5
 15                    add	r5, r5
 15                    add	r5, r5
 f0 d8 18              ldm16	r6, [0x118]
 19                    add	r6, r5
 f0 f8 18              stm16	[0x118], r6
 e0 9d 00              jmp16	157 <L10>
<L2>:
 d0 74                 breq8	0x74 <L6>
 cc 10                 cmpi.s8	r4, 0x10
 d1 07                 brne8	0x7 <L3>
 c6 07 7a              ldi16	r6, 0x7a07
 c3 00                 ldi8	r7, 0x0
 d4 6e                 jmp8	0x6e <L7>
<L3>:
 f0 03 21              ldi8	r3, 0x21
 a5                    xor	r5, r5
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
<L4>:
 f0 3b 0c              stsp16	[sp+0xc], r3
 d6 fe                 adjsp	-0x2
 f0 14 0a              leasp	r4, 0xa
 50                    stsp16	[sp+0x0], r4
 f0 38 10              stsp16	[sp+0x10], r0
 f0 39 12              stsp16	[sp+0x12], r1
 f2 68                 mov32	q2, q0
 3a                    ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 e1 5a 0b              call16	__avm_udivmodsi4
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
 20                    ldsp16	r4, [sp+0x0]
 35                    ldsp16	r5, [sp+0x2]
 f0 30 0e              ldsp16	r0, [sp+0xe]
 f0 31 10              ldsp16	r1, [sp+0x10]
 f0 69 08              cmp32	q0, q2
 f0 30 04              ldsp16	r0, [sp+0x4]
 f0 31 06              ldsp16	r1, [sp+0x6]
 d8 b0                 bruge8	-0x50 <L4>
 f0 00 22              ldi8	r0, 0x22
 f4 30                 ldsp16	r4, [sp+0xc]
 f2 34                 sub	r0, r4
 06                    mov	r5, r6
 f1 28                 mov	r6, r0
 d4 26                 jmp8	0x26 <L8>
<L5>:
 c6 fb 79              ldi16	r6, 0x79fb
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L7>
<L6>:
 c6 03 7a              ldi16	r6, 0x7a03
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
 e1 07 fd              call16	_ZN8Arduboy25writeEPKhj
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
 85                    tst8	r5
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
 e1 35 fa              call16	_ZN8Arduboy28drawCharEiihhhh
 d6 02                 adjsp	0x2
 c0 06                 ldi8	r4, 0x6
 f0 94 1c              ldm8u	r5, [0x11c]
 f3 14                 mulu8.w	r5, r4
 f0 d0 16              ldm16	r4, [0x116]
 11                    add	r4, r5
 f0 f0 16              stm16	[0x116], r4
 f1 20                 mov	r4, r0
 d4 9b                 jmp8	-0x65 <L10>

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
 e1 cc 09              call16	memset
 c4 a9 9f              ldi16	r4, 0x9fa9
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
 c6 7a 9f              ldi16	r6, 0x9f7a
 c3 00                 ldi8	r7, 0x0
 d4 13                 jmp8	0x13 <L3>
<L0>:
 c6 8a 9f              ldi16	r6, 0x9f8a
 c3 00                 ldi8	r7, 0x0
 d4 0c                 jmp8	0xc <L3>
<L1>:
 c6 6b 9f              ldi16	r6, 0x9f6b
 c3 00                 ldi8	r7, 0x0
 d4 05                 jmp8	0x5 <L3>
<L2>:
 c6 9c 9f              ldi16	r6, 0x9f9c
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
 c6 f6 9e              ldi16	r6, 0x9ef6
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
 c6 07 9f              ldi16	r6, 0x9f07
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 11                 ldi8	r5, 0x11
 f1 11                 mov	r2, r1
 d7 36                 sys	draw_textfv_p
 f2 42                 sub	r2, r2
 f2 4b                 sub	r3, r3
 d4 0a                 jmp8	0xa <L5>
<L4>:
 c6 10 9f              ldi16	r6, 0x9f10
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
 c6 15 9f              ldi16	r6, 0x9f15
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 17                 ldi8	r5, 0x17
 d7 36                 sys	draw_textfv_p
 d4 0a                 jmp8	0xa <L7>
<L6>:
 c6 1f 9f              ldi16	r6, 0x9f1f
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
 c6 23 9f              ldi16	r6, 0x9f23
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 1d                 ldi8	r5, 0x1d
 d7 36                 sys	draw_textfv_p
 ed 90 2c              ld16	r4, [r0+12]
 50                    stsp16	[sp+0x0], r4
 ed 90 2e              ld16	r4, [r0+14]
 70                    stsp16	[sp+0x2], r4
 c6 33 9f              ldi16	r6, 0x9f33
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 23                 ldi8	r5, 0x23
 d7 36                 sys	draw_textfv_p
 ed 90 30              ld16	r4, [r0+16]
 50                    stsp16	[sp+0x0], r4
 ed 90 32              ld16	r4, [r0+18]
 70                    stsp16	[sp+0x2], r4
 c6 43 9f              ldi16	r6, 0x9f43
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 29                 ldi8	r5, 0x29
 d7 36                 sys	draw_textfv_p
 ed 90 34              ld16	r4, [r0+20]
 50                    stsp16	[sp+0x0], r4
 ed 90 36              ld16	r4, [r0+22]
 70                    stsp16	[sp+0x2], r4
 c6 53 9f              ldi16	r6, 0x9f53
 c3 00                 ldi8	r7, 0x0
 a0                    xor	r4, r4
 c1 2f                 ldi8	r5, 0x2f
 d7 36                 sys	draw_textfv_p
 ed 80 26              ld8u	r4, [r0+6]
 50                    stsp16	[sp+0x0], r4
 c6 63 9f              ldi16	r6, 0x9f63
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
 d2 75                 brult8	0x75 <L0>
 f0 60 e8              ldp8u	r7, [q2]
 cf 41                 cmpi.s8	r7, 0x41
 d1 6e                 brne8	0x6e <L0>
 f0 02 01              ldi8	r2, 0x1
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 56                 cmpi.s8	r7, 0x56
 d1 5e                 brne8	0x5e <L0>
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 62                 add32	q0, q2
 f0 60 e0              ldp8u	r7, [q0]
 cf 44                 cmpi.s8	r7, 0x44
 d1 50                 brne8	0x50 <L0>
 f0 02 03              ldi8	r2, 0x3
 f2 4b                 sub	r3, r3
 f2 62                 mov32	q0, q2
 f7 61                 add32	q0, q1
 f0 60 e0              ldp8u	r7, [q0]
 cf 31                 cmpi.s8	r7, 0x31
 d1 40                 brne8	0x40 <L0>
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
 e1 45 05              call16	open_section
 d6 06                 adjsp	0x6
 0c                    mov	r7, r4
 9f                    zext8	r7
 8f                    tst8	r7
 da 31 ff              breq16	-0xcf <L0>
 f4 20                 ldsp16	r4, [sp+0x8]
 f4 29                 ldsp16	r5, [sp+0xa]
 f7 66                 add32	q1, q2
 f0 34 18              ldsp16	r4, [sp+0x18]
 cc 05                 cmpi.s8	r4, 0x5
 db 67 ff              brne16	-0x99 <L2>
 f0 34 1e              ldsp16	r4, [sp+0x1e]
 f0 35 20              ldsp16	r5, [sp+0x20]
 f0 69 48              cmp32	q1, q2
 db 17 ff              brne16	-0xe9 <L0>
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
 db ef fe              brne16	-0x111 <L0>
 f0 30 40              ldsp16	r0, [sp+0x40]
 f0 31 42              ldsp16	r1, [sp+0x42]
 f0 63 80              ldp24	q2, [q0]
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 db de fe              brne16	-0x122 <L0>
 c0 03                 ldi8	r4, 0x3
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 f0 63 88              ldp24	q2, [q2]
 f0 69 8c              cmp32	q2, q3
 db d0 fe              brne16	-0x130 <L0>
 f0 3a 18              stsp16	[sp+0x18], r2
 f0 3b 1a              stsp16	[sp+0x1a], r3
 c0 0b                 ldi8	r4, 0xb
 a5                    xor	r5, r5
 f0 38 08              stsp16	[sp+0x8], r0
 f0 39 0a              stsp16	[sp+0xa], r1
 f7 68                 add32	q2, q0
 f0 60 88              ldp8u	r4, [q2]
 80                    tst8	r4
 db b8 fe              brne16	-0x148 <L0>
 f0 34 54              ldsp16	r4, [sp+0x54]
 f6 2c                 tst16	r4
 da f5 00              breq16	0xf5 <L5>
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
 e1 08 05              call16	read_uleb128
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
 da b3 fd              breq16	-0x24d <L0>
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
 e1 cf 05              call16	__avm_mulsi3
 f4 22                 ldsp16	r6, [sp+0x8]
 f4 2b                 ldsp16	r7, [sp+0xa]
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
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 fc 04                 cmov.ult	r0, r4
 fc 0d                 cmov.ult	r1, r5
 f0 69 04              cmp32	q0, q1
 d2 c6                 brult8	-0x3a <L6>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f0 69 08              cmp32	q0, q2
 da 67 fd              breq16	-0x299 <L0>
 c2 0c                 ldi8	r6, 0xc
 af                    xor	r7, r7
 f2 68                 mov32	q2, q0
 e1 9b 05              call16	__avm_mulsi3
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
 85                    tst8	r5
 f8 0c                 cset.ne	r4
 f0 30 48              ldsp16	r0, [sp+0x48]
 f0 31 4a              ldsp16	r1, [sp+0x4a]
 f0 38 18              stsp16	[sp+0x18], r0
 f0 39 1a              stsp16	[sp+0x1a], r1
 f0 69 c0              cmp32	q3, q0
 dd 3e 02              bruge16	0x23e <L17>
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
 80                    tst8	r4
 de d9 00              brslt16	0xd9 <L11>
 a0                    xor	r4, r4
 a5                    xor	r5, r5
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 c8              cmp32	q3, q2
 da 9a fc              breq16	-0x366 <L0>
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
 dc 4f fc              brult16	-0x3b1 <L0>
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
 dd 2a fc              bruge16	-0x3d6 <L0>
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
 dc 76 01              brult16	0x176 <L19>
 f0 34 18              ldsp16	r4, [sp+0x18]
 f0 35 1a              ldsp16	r5, [sp+0x1a]
 f0 69 c8              cmp32	q3, q2
 dd 56 01              bruge16	0x156 <L18>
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
 db f8 fe              brne16	-0x108 <L7>
 e0 cd fb              jmp16	-1075 <L0>
<L11>:
 cc 80                 cmpi.s8	r4, -0x80
 d1 6d                 brne8	0x6d <L12>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 ca 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da b0 fb              breq16	-0x450 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 b1 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 97 fb              breq16	-0x469 <L0>
 f0 30 5a              ldsp16	r0, [sp+0x5a]
 f0 31 5c              ldsp16	r1, [sp+0x5c]
 f0 34 34              ldsp16	r4, [sp+0x34]
 f0 35 36              ldsp16	r5, [sp+0x36]
 f0 38 14              stsp16	[sp+0x14], r0
 f0 69 08              cmp32	q0, q2
 dd 82 fb              bruge16	-0x47e <L0>
 d6 fe                 adjsp	-0x2
 f0 14 2a              leasp	r4, 0x2a
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 83 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 69 fb              breq16	-0x497 <L0>
 f0 34 28              ldsp16	r4, [sp+0x28]
 f0 35 2a              ldsp16	r5, [sp+0x2a]
 f4 60                 stsp16	[sp+0x8], r4
 f4 69                 stsp16	[sp+0xa], r5
 e0 f1 fe              jmp16	-271 <L9>
<L12>:
 c2 ff                 ldi8	r6, 0xff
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
 e0 e0 fe              jmp16	-288 <L10>
<L14>:
 c6 82 ff              ldi16	r6, 0xff82
 f4 23                 ldsp16	r7, [sp+0x8]
 3b                    cmp	r6, r7
 d2 21                 brult8	0x21 <L15>
 d6 fe                 adjsp	-0x2
 f0 14 30              leasp	r4, 0x30
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 28 02              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da 0e fb              breq16	-0x4f2 <L0>
 f4 20                 ldsp16	r4, [sp+0x8]
 cc 82                 cmpi.s8	r4, -0x7e
 d0 c4                 breq8	-0x3c <L13>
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
 da ec fa              breq16	-0x514 <L0>
 d6 fe                 adjsp	-0x2
 f0 14 5c              leasp	r4, 0x5c
 50                    stsp16	[sp+0x0], r4
 f0 14 24              leasp	r4, 0x24
 f0 36 1a              ldsp16	r6, [sp+0x1a]
 f0 37 1c              ldsp16	r7, [sp+0x1c]
 e1 ed 01              call16	read_uleb128
 d6 02                 adjsp	0x2
 90                    zext8	r4
 80                    tst8	r4
 da d3 fa              breq16	-0x52d <L0>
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
 e0 3d fe              jmp16	-451 <L8>
<L17>:
 f0 35 56              ldsp16	r5, [sp+0x56]
 f0 3d 32              stsp16	[sp+0x32], r5
 80                    tst8	r4
 da aa fa              breq16	-0x556 <L0>
 d4 1e                 jmp8	0x1e <L20>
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
 80                    tst8	r4
 f8 0c                 cset.ne	r4
 80                    tst8	r4
 da 8a fa              breq16	-0x576 <L0>
<L20>:
 f0 34 10              ldsp16	r4, [sp+0x10]
 f0 35 32              ldsp16	r5, [sp+0x32]
 31                    cmp	r4, r5
 dd 80 fa              bruge16	-0x580 <L0>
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
 e1 5c 01              call16	read_uleb128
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
 e0 14 fa              jmp16	-1516 <L0>
<L22>:
 f0 36 1c              ldsp16	r6, [sp+0x1c]
 ca 03                 addi.s8	r6, 0x3
 f7 54                 st16	[r6+], r4
 59                    st8	[r6], r5
 95                    zext8	r5
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 69 8c              cmp32	q2, q3
 da 03 fa              breq16	-0x5fd <L0>
 f0 34 1c              ldsp16	r4, [sp+0x1c]
 c8 06                 addi.s8	r4, 0x6
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 6b c8              st32	[r4], q3
 e0 f4 f9              jmp16	-1548 <L0>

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
 d8 47                 bruge8	0x47 <L3>
 a0                    xor	r4, r4
 d4 6e                 jmp8	0x6e <L5>
<L0>:
 f7 67                 add32	q1, q3
 f4 20                 ldsp16	r4, [sp+0x8]
 04                    mov	r5, r4
 c9 18                 addi.s8	r5, 0x18
 f0 6b 4a              st32	[r5], q1
 c8 14                 addi.s8	r4, 0x14
<L1>:
 f0 6b c8              st32	[r4], q3
 d4 5b                 jmp8	0x5b <L4>
<L2>:
 a0                    xor	r4, r4
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f0 69 40              cmp32	q1, q0
 d2 52                 brult8	0x52 <L5>
 f0 62 8c              ldp16	r4, [q3]
 f4 58                 stsp16	[sp+0x6], r4
 f1 04                 mov	r0, r4
 f2 39                 sub	r1, r1
 85                    tst8	r5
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
 d4 7b                 jmp8	0x7b <L8>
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
 e0 6e ff              jmp16	-146 <L1>
<L7>:
 55                    stsp16	[sp+0x0], r5
 c1 0c                 ldi8	r5, 0xc
 7a                    stsp16	[sp+0x2], r6
 f4 53                 stsp16	[sp+0x4], r7
 e1 33 01              call16	__avm_umulhisi3
 3a                    ldsp16	r6, [sp+0x2]
 f4 13                 ldsp16	r7, [sp+0x4]
 f0 00 02              ldi8	r0, 0x2
 f9 11                 or	r0, r4
 f1 20                 mov	r4, r0
 f0 69 48              cmp32	q1, q2
 a0                    xor	r4, r4
 f0 30 06              ldsp16	r0, [sp+0x6]
 d1 b4                 brne8	-0x4c <L5>
 20                    ldsp16	r4, [sp+0x0]
 cc 01                 cmpi.s8	r4, 0x1
 d1 11                 brne8	0x11 <L9>
<L8>:
 f4 20                 ldsp16	r4, [sp+0x8]
 ee 18 3e              st16	[r4+30], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 04                 addi.s8	r4, 0x4
 e0 3c ff              jmp16	-196 <L1>
<L9>:
 f4 20                 ldsp16	r4, [sp+0x8]
 ee 18 40              st16	[r4+32], r0
 f0 00 02              ldi8	r0, 0x2
 f2 39                 sub	r1, r1
 f7 6c                 add32	q3, q0
 c8 08                 addi.s8	r4, 0x8
 e0 2b ff              jmp16	-213 <L1>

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
 d8 68                 bruge8	0x68 <L3>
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
 8a                    tst8	r6
 d3 12                 brslt8	0x12 <L1>
 f4 29                 ldsp16	r5, [sp+0xa]
<L0>:
 f0 6b 4a              st32	[r5], q1
 f4 30                 ldsp16	r4, [sp+0xc]
 f4 39                 ldsp16	r5, [sp+0xe]
 f4 22                 ldsp16	r6, [sp+0x8]
 f0 6b 8c              st32	[r6], q2
 c0 01                 ldi8	r4, 0x1
 d4 36                 jmp8	0x36 <L3>
<L1>:
 f4 10                 ldsp16	r4, [sp+0x4]
 f4 19                 ldsp16	r5, [sp+0x6]
 f0 69 48              cmp32	q1, q2
 d8 2c                 bruge8	0x2c <L2>
 c0 02                 ldi8	r4, 0x2
 a5                    xor	r5, r5
 f7 68                 add32	q2, q0
 50                    stsp16	[sp+0x0], r4
 75                    stsp16	[sp+0x2], r5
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
 8f                    tst8	r7
 d3 17                 brslt8	0x17 <L4>
 a0                    xor	r4, r4
 f4 29                 ldsp16	r5, [sp+0xa]
 f0 32 00              ldsp16	r2, [sp+0x0]
 f0 33 02              ldsp16	r3, [sp+0x2]
 f6 2f                 tst16	r7
 d1 bd                 brne8	-0x43 <L0>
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
 8f                    tst8	r7
 d3 0b                 brslt8	0xb <L5>
 f6 47                 sext8	r7
 f4 29                 ldsp16	r5, [sp+0xa]
 f6 2f                 tst16	r7
 db 7c ff              brne16	-0x84 <L0>
 d4 c0                 jmp8	-0x40 <L3>
<L5>:
 f4 12                 ldsp16	r6, [sp+0x4]
 f4 1b                 ldsp16	r7, [sp+0x6]
 f0 69 4c              cmp32	q1, q3
 f4 29                 ldsp16	r5, [sp+0xa]
 d8 b5                 bruge8	-0x4b <L3>
 f0 61 e4              ldp8s	r7, [q1]
 8f                    tst8	r7
 d3 af                 brslt8	-0x51 <L3>
 5f                    stsp16	[sp+0x0], r7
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
 2f                    ldsp16	r7, [sp+0x0]
 f2 64                 mov32	q1, q0
 f6 2f                 tst16	r7
 db 43 ff              brne16	-0xbd <L0>
 d4 87                 jmp8	-0x79 <L3>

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
 f4 59                 stsp16	[sp+0x6], r5
 06                    mov	r5, r6
 fa 8f                 lsr16i	r5, 0xf
 17                    add	r5, r7
 fe 2c                 mul16	r5, r4
 75                    stsp16	[sp+0x2], r5
 f4 19                 ldsp16	r5, [sp+0x6]
 fe 2e                 mul16	r5, r6
 f4 59                 stsp16	[sp+0x6], r5
 04                    mov	r5, r4
 f3 16                 mulu8.w	r5, r6
 55                    stsp16	[sp+0x0], r5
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
 2f                    ldsp16	r7, [sp+0x0]
 1c                    add	r7, r4
 3c                    cmp	r7, r4
 f8 14                 cset.ult	r4
 12                    add	r4, r6
 35                    ldsp16	r5, [sp+0x2]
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
 e0 e7 00              jmp16	231 <L7>
<L0>:
 f0 6b 84              st32	[r2], q2
 c4 ff ff              ldi16	r4, 0xffff
 c5 ff ff              ldi16	r5, 0xffff
 e0 db 00              jmp16	219 <L7>
<L1>:
 f0 00 01              ldi8	r0, 0x1
 f2 39                 sub	r1, r1
 f0 69 c0              cmp32	q3, q0
 d1 08                 brne8	0x8 <L2>
 aa                    xor	r6, r6
 af                    xor	r7, r7
 f0 6b c4              st32	[r2], q3
 e0 c9 00              jmp16	201 <L7>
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
 e0 a2 00              jmp16	162 <L7>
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
 d0 54                 breq8	0x54 <L5>
 c1 0f                 ldi8	r5, 0xf
 f1 20                 mov	r4, r0
 81                    and	r4, r5
 50                    stsp16	[sp+0x0], r4
 a4                    xor	r5, r4
 02                    mov	r4, r6
 f4 8c                 lsr16.1	r4
 fa 11                 lsr16v	r4, r5
 25                    ldsp16	r5, [sp+0x0]
 fa 0d                 shl16v	r7, r5
 9c                    or	r7, r4
 c0 10                 ldi8	r4, 0x10
 f9 80                 and	r4, r0
 fa 09                 shl16v	r6, r5
 a5                    xor	r5, r5
 80                    tst8	r4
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
