
arduboy2.elf:     file format elf32-avr


Disassembly of section .text:

00000000 <__vectors>:
       0:	0c 94 48 03 	jmp	0x690	; 0x690 <__ctors_end>
       4:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
       8:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
       c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      10:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      14:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      18:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      1c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      20:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      24:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      28:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      2c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      30:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      34:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      38:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      3c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      40:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      44:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      48:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      4c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      50:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      54:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      58:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      5c:	0c 94 c1 20 	jmp	0x4182	; 0x4182 <__vector_23>
      60:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      64:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      68:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      6c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      70:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      74:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      78:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      7c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      80:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      84:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      88:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      8c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      90:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      94:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      98:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      9c:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      a0:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      a4:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>
      a8:	0c 94 70 03 	jmp	0x6e0	; 0x6e0 <__bad_interrupt>

000000ac <__trampolines_end>:
      ac:	06 0f       	add	r16, r22
      ae:	1f 3e       	cpi	r17, 0xEF	; 239
      b0:	3e 1f       	adc	r19, r30
      b2:	0f 06       	cpc	r0, r31

000000b4 <(anonymous namespace)::mask>:
      b4:	3c 7e ff ff ff ff 7e 3c                             <~....~<

000000bc <(anonymous namespace)::image>:
      bc:	08 08 00 18 6a 7e 5e 7e 18 00                       ....j~^~..

000000c6 <(anonymous namespace)::effect>:
      c6:	08 08 00 42 24 18 18 24 42 00                       ...B$..$B.

000000d0 <(anonymous namespace)::actors>:
      d0:	08 08 00 3c 18 7e 6a ff 7e ff 5e ff 7e ff 18 7e     ...<.~j.~.^.~..~
      e0:	00 3c 08 1c 18 3e 5a ff 7e ff 6e ff 7e ff 18 3e     .<...>Z.~.n.~..>
      f0:	08 1c                                               ..

000000f2 <(anonymous namespace)::tiles>:
      f2:	08 08 11 00 44 00 11 00 44 00 ff c1 81 91 81 89     ....D...D.......
     102:	81 ff 80 c0 90 a0 d0 a0 c0 80 84 4a 21 10 10 21     ...........J!..!
     112:	4a 84                                               J.

00000114 <title_text()::__c>:
     114:	50 52 45 53 53 20 41 00                             PRESS A.

0000011c <title_text()::__c>:
     11c:	4d 4f 4f 4e 20 43 41 56 45 00                       MOON CAVE.

00000126 <dialog_text()::__c>:
     126:	54 48 45 20 42 52 49 44 47 45 20 49 53 20 4f 55     THE BRIDGE IS OU
     136:	54 2e 0a 46 4f 4c 4c 4f 57 20 54 48 45 20 52 49     T..FOLLOW THE RI
     146:	56 45 52 20 54 4f 20 54 48 45 20 4f 4c 44 20 4d     VER TO THE OLD M
     156:	49 4c 4c 2e 00                                      ILL..

0000015b <score_text()::__c>:
     15b:	2f 32 34 00                                         /24.

0000015f <score_text()::__c>:
     15f:	48 50 20 00                                         HP .

00000163 <score_text()::__c>:
     163:	52 4f 4f 4d 20 00                                   ROOM .

00000169 <score_text()::__c>:
     169:	53 43 4f 52 45 20 00                                SCORE .

00000170 <game_frame()::__c>:
     170:	53 54 41 52 53 20 00                                STARS .

00000177 <(anonymous namespace)::player>:
     177:	08 08 30 7a 75 3f 3f 75 7a 30                       ..0zu??uz0

00000181 <Arduboy2Core::lcdBootProgram>:
     181:	d5 f0 8d 14 a1 c8 81 cf d9 f1 af 20 00              ........... .

0000018e <Arduboy2::font5x7>:
     18e:	00 00 00 00 00 3e 5b 4f 5b 3e 3e 6b 4f 6b 3e 1c     .....>[O[>>kOk>.
     19e:	3e 7c 3e 1c 18 3c 7e 3c 18 1c 57 7d 57 1c 1c 5e     >|>..<~<..W}W..^
     1ae:	7f 5e 1c 00 18 3c 18 00 ff e7 c3 e7 ff 00 18 24     .^...<.........$
     1be:	18 00 ff e7 db e7 ff 30 48 3a 06 0e 26 29 79 29     .......0H:..&)y)
     1ce:	26 40 7f 05 05 07 40 7f 05 25 3f 5a 3c e7 3c 5a     &@....@..%?Z<.<Z
     1de:	7f 3e 1c 1c 08 08 1c 1c 3e 7f 14 22 7f 22 14 5f     .>......>.."."._
     1ee:	5f 00 5f 5f 06 09 7f 01 7f 00 66 89 95 6a 60 60     _.__......f..j``
     1fe:	60 60 60 94 a2 ff a2 94 08 04 7e 04 08 10 20 7e     ```.......~... ~
     20e:	20 10 08 08 2a 1c 08 08 1c 2a 08 08 1e 10 10 10      ...*....*......
     21e:	10 0c 1e 0c 1e 0c 30 38 3e 38 30 06 0e 3e 0e 06     ......08>80..>..
     22e:	00 00 00 00 00 00 00 5f 00 00 00 07 00 07 00 14     ......._........
     23e:	7f 14 7f 14 24 2a 7f 2a 12 23 13 08 64 62 36 49     ....$*.*.#..db6I
     24e:	56 20 50 00 08 07 03 00 00 1c 22 41 00 00 41 22     V P......."A..A"
     25e:	1c 00 2a 1c 7f 1c 2a 08 08 3e 08 08 00 80 70 30     ..*...*..>....p0
     26e:	00 08 08 08 08 08 00 00 60 60 00 20 10 08 04 02     ........``. ....
     27e:	3e 51 49 45 3e 00 42 7f 40 00 72 49 49 49 46 21     >QIE>.B.@.rIIIF!
     28e:	41 49 4d 33 18 14 12 7f 10 27 45 45 45 39 3c 4a     AIM3.....'EEE9<J
     29e:	49 49 31 41 21 11 09 07 36 49 49 49 36 46 49 49     II1A!...6III6FII
     2ae:	29 1e 00 00 14 00 00 00 40 34 00 00 00 08 14 22     ).......@4....."
     2be:	41 14 14 14 14 14 00 41 22 14 08 02 01 59 09 06     A......A"....Y..
     2ce:	3e 41 5d 59 4e 7c 12 11 12 7c 7f 49 49 49 36 3e     >A]YN|...|.III6>
     2de:	41 41 41 22 7f 41 41 41 3e 7f 49 49 49 41 7f 09     AAA".AAA>.IIIA..
     2ee:	09 09 01 3e 41 41 51 73 7f 08 08 08 7f 00 41 7f     ...>AAQs......A.
     2fe:	41 00 20 40 41 3f 01 7f 08 14 22 41 7f 40 40 40     A. @A?...."A.@@@
     30e:	40 7f 02 1c 02 7f 7f 04 08 10 7f 3e 41 41 41 3e     @..........>AAA>
     31e:	7f 09 09 09 06 3e 41 51 21 5e 7f 09 19 29 46 26     .....>AQ!^...)F&
     32e:	49 49 49 32 03 01 7f 01 03 3f 40 40 40 3f 1f 20     III2.....?@@@?. 
     33e:	40 20 1f 3f 40 38 40 3f 63 14 08 14 63 03 04 78     @ .?@8@?c...c..x
     34e:	04 03 61 59 49 4d 43 00 7f 41 41 41 02 04 08 10     ..aYIMC..AAA....
     35e:	20 00 41 41 41 7f 04 02 01 02 04 40 40 40 40 40      .AAA......@@@@@
     36e:	00 03 07 08 00 20 54 54 78 40 7f 28 44 44 38 38     ..... TTx@.(DD88
     37e:	44 44 44 28 38 44 44 28 7f 38 54 54 54 18 00 08     DDD(8DD(.8TTT...
     38e:	7e 09 02 18 a4 a4 9c 78 7f 08 04 04 78 00 44 7d     ~......x....x.D}
     39e:	40 00 20 40 40 3d 00 7f 10 28 44 00 00 41 7f 40     @. @@=...(D..A.@
     3ae:	00 7c 04 78 04 78 7c 08 04 04 78 38 44 44 44 38     .|.x.x|...x8DDD8
     3be:	fc 18 24 24 18 18 24 24 18 fc 7c 08 04 04 08 48     ..$$..$$..|....H
     3ce:	54 54 54 24 04 04 3f 44 24 3c 40 40 20 7c 1c 20     TTT$..?D$<@@ |. 
     3de:	40 20 1c 3c 40 30 40 3c 44 28 10 28 44 4c 90 90     @ .<@0@<D(.(DL..
     3ee:	90 7c 44 64 54 4c 44 00 08 36 41 00 00 00 77 00     .|DdTLD..6A...w.
     3fe:	00 00 41 36 08 00 02 01 02 04 02 3c 26 23 26 3c     ..A6.......<&#&<
     40e:	1e a1 a1 61 12 3a 40 40 20 7a 38 54 54 55 59 21     ...a.:@@ z8TTUY!
     41e:	55 55 79 41 21 54 54 78 41 21 55 54 78 40 20 54     UUyA!TTxA!UTx@ T
     42e:	55 79 40 0c 1e 52 72 12 39 55 55 55 59 39 54 54     Uy@..Rr.9UUUY9TT
     43e:	54 59 39 55 54 54 58 00 00 45 7c 41 00 02 45 7d     TY9UTTX..E|A..E}
     44e:	42 00 01 45 7c 40 f0 29 24 29 f0 f0 28 25 28 f0     B..E|@.)$)..(%(.
     45e:	7c 54 55 45 00 20 54 54 7c 54 7c 0a 09 7f 49 32     |TUE. TT|T|...I2
     46e:	49 49 49 32 32 48 48 48 32 32 4a 48 48 30 3a 41     III22HHH22JHH0:A
     47e:	41 21 7a 3a 42 40 20 78 00 9d a0 a0 7d 39 44 44     A!z:B@ x....}9DD
     48e:	44 39 3d 40 40 40 3d 3c 24 ff 24 24 48 7e 49 43     D9=@@@=<$.$$H~IC
     49e:	66 2b 2f fc 2f 2b ff 09 29 f6 20 c0 88 7e 09 03     f+/./+..). ..~..
     4ae:	20 54 54 79 41 00 00 44 7d 41 30 48 48 4a 32 38      TTyA..D}A0HHJ28
     4be:	40 40 22 7a 00 7a 0a 0a 72 7d 0d 19 31 7d 26 29     @@"z.z..r}..1}&)
     4ce:	29 2f 28 26 29 29 29 26 30 48 4d 40 20 38 08 08     )/(&)))&0HM@ 8..
     4de:	08 08 08 08 08 08 38 2f 10 c8 ac ba 2f 10 28 34     ......8/..../.(4
     4ee:	fa 00 00 7b 00 00 08 14 2a 14 22 22 14 2a 14 08     ...{....*."".*..
     4fe:	95 00 22 00 95 aa 00 55 00 aa aa 55 aa 55 aa 00     .."....U...U.U..
     50e:	00 00 ff 00 10 10 10 ff 00 14 14 14 ff 00 10 10     ................
     51e:	ff 00 ff 10 10 f0 10 f0 14 14 14 fc 00 14 14 f7     ................
     52e:	00 ff 00 00 ff 00 ff 14 14 f4 04 fc 14 14 17 10     ................
     53e:	1f 10 10 1f 10 1f 14 14 14 1f 00 10 10 10 f0 00     ................
     54e:	00 00 00 1f 10 10 10 10 1f 10 10 10 10 f0 10 00     ................
     55e:	00 00 ff 10 10 10 10 10 10 10 10 10 ff 10 00 00     ................
     56e:	00 ff 14 00 00 ff 00 ff 00 00 1f 10 17 00 00 fc     ................
     57e:	04 f4 14 14 17 10 17 14 14 f4 04 f4 00 00 ff 00     ................
     58e:	f7 14 14 14 14 14 14 14 f7 00 f7 14 14 14 17 14     ................
     59e:	10 10 1f 10 1f 14 14 14 f4 14 10 10 f0 10 f0 00     ................
     5ae:	00 1f 10 1f 00 00 00 1f 14 00 00 00 fc 14 00 00     ................
     5be:	f0 10 f0 10 10 ff 10 ff 14 14 14 ff 14 10 10 10     ................
     5ce:	1f 00 00 00 00 f0 10 ff ff ff ff ff f0 f0 f0 f0     ................
     5de:	f0 ff ff ff 00 00 00 00 00 ff ff 0f 0f 0f 0f 0f     ................
     5ee:	38 44 44 38 44 7c 2a 2a 3e 14 7e 02 02 06 06 02     8DD8D|**>.~.....
     5fe:	7e 02 7e 02 63 55 49 41 63 38 44 44 3c 04 40 7e     ~.~.cUIAc8DD<.@~
     60e:	20 1e 20 06 02 7e 02 02 99 a5 e7 a5 99 1c 2a 49      . ..~........*I
     61e:	2a 1c 4c 72 01 72 4c 30 4a 4d 4d 30 30 48 78 48     *.Lr.rL0JMM00HxH
     62e:	30 bc 62 5a 46 3d 3e 49 49 49 00 7e 01 01 01 7e     0.bZF=>III.~...~
     63e:	2a 2a 2a 2a 2a 44 44 5f 44 44 40 51 4a 44 40 40     *****DD_DD@QJD@@
     64e:	44 4a 51 40 00 00 ff 01 03 e0 80 ff 00 00 08 08     DJQ@............
     65e:	6b 6b 08 36 12 36 24 36 06 0f 09 0f 06 00 00 18     kk.6.6$6........
     66e:	18 00 00 00 10 10 00 30 40 ff 01 01 00 1f 01 01     .......0@.......
     67e:	1e 00 19 1d 17 12 00 3c 3c 3c 3c 00 00 00 00 00     .......<<<<.....

0000068e <__ctors_start>:
     68e:	f1 03       	fmuls	r23, r17

00000690 <__ctors_end>:
     690:	11 24       	eor	r1, r1
     692:	1f be       	out	0x3f, r1	; 63
     694:	cf ef       	ldi	r28, 0xFF	; 255
     696:	da e0       	ldi	r29, 0x0A	; 10
     698:	de bf       	out	0x3e, r29	; 62
     69a:	cd bf       	out	0x3d, r28	; 61

0000069c <__do_copy_data>:
     69c:	11 e0       	ldi	r17, 0x01	; 1
     69e:	a0 e0       	ldi	r26, 0x00	; 0
     6a0:	b1 e0       	ldi	r27, 0x01	; 1
     6a2:	e0 e6       	ldi	r30, 0x60	; 96
     6a4:	f4 e4       	ldi	r31, 0x44	; 68
     6a6:	02 c0       	rjmp	.+4      	; 0x6ac <__do_copy_data+0x10>
     6a8:	05 90       	lpm	r0, Z+
     6aa:	0d 92       	st	X+, r0
     6ac:	a8 32       	cpi	r26, 0x28	; 40
     6ae:	b1 07       	cpc	r27, r17
     6b0:	d9 f7       	brne	.-10     	; 0x6a8 <__do_copy_data+0xc>

000006b2 <__do_clear_bss>:
     6b2:	25 e0       	ldi	r18, 0x05	; 5
     6b4:	a8 e2       	ldi	r26, 0x28	; 40
     6b6:	b1 e0       	ldi	r27, 0x01	; 1
     6b8:	01 c0       	rjmp	.+2      	; 0x6bc <.do_clear_bss_start>

000006ba <.do_clear_bss_loop>:
     6ba:	1d 92       	st	X+, r1

000006bc <.do_clear_bss_start>:
     6bc:	a3 34       	cpi	r26, 0x43	; 67
     6be:	b2 07       	cpc	r27, r18
     6c0:	e1 f7       	brne	.-8      	; 0x6ba <.do_clear_bss_loop>

000006c2 <__do_global_ctors>:
     6c2:	13 e0       	ldi	r17, 0x03	; 3
     6c4:	c8 e4       	ldi	r28, 0x48	; 72
     6c6:	d3 e0       	ldi	r29, 0x03	; 3
     6c8:	04 c0       	rjmp	.+8      	; 0x6d2 <__do_global_ctors+0x10>
     6ca:	21 97       	sbiw	r28, 0x01	; 1
     6cc:	fe 01       	movw	r30, r28
     6ce:	0e 94 28 22 	call	0x4450	; 0x4450 <__tablejump2__>
     6d2:	c7 34       	cpi	r28, 0x47	; 71
     6d4:	d1 07       	cpc	r29, r17
     6d6:	c9 f7       	brne	.-14     	; 0x6ca <__do_global_ctors+0x8>
     6d8:	0e 94 72 03 	call	0x6e4	; 0x6e4 <main>
     6dc:	0c 94 2e 22 	jmp	0x445c	; 0x445c <_exit>

000006e0 <__bad_interrupt>:
     6e0:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

000006e4 <main>:
     6e4:	0e 94 87 21 	call	0x430e	; 0x430e <init>
     6e8:	0e 94 1a 1a 	call	0x3434	; 0x3434 <Arduboy2Core::boot()>
     6ec:	98 95       	break
     6ee:	98 95       	break
     6f0:	0e 94 fa 03 	call	0x7f4	; 0x7f4 <button_press()>
     6f4:	81 11       	cpse	r24, r1
     6f6:	03 c0       	rjmp	.+6      	; 0x6fe <main+0x1a>
     6f8:	81 e0       	ldi	r24, 0x01	; 1
     6fa:	90 e0       	ldi	r25, 0x00	; 0
     6fc:	08 95       	ret
     6fe:	0e 94 2f 04 	call	0x85e	; 0x85e <button_release()>
     702:	88 23       	and	r24, r24
     704:	c9 f3       	breq	.-14     	; 0x6f8 <main+0x14>
     706:	0e 94 4c 04 	call	0x898	; 0x898 <enemy_turn()>
     70a:	88 23       	and	r24, r24
     70c:	a9 f3       	breq	.-22     	; 0x6f8 <main+0x14>
     70e:	0e 94 28 05 	call	0xa50	; 0xa50 <platform_physics()>
     712:	88 23       	and	r24, r24
     714:	89 f3       	breq	.-30     	; 0x6f8 <main+0x14>
     716:	0e 94 dc 05 	call	0xbb8	; 0xbb8 <particle_update()>
     71a:	88 23       	and	r24, r24
     71c:	69 f3       	breq	.-38     	; 0x6f8 <main+0x14>
     71e:	0e 94 6b 06 	call	0xcd6	; 0xcd6 <tile_background()>
     722:	88 23       	and	r24, r24
     724:	49 f3       	breq	.-46     	; 0x6f8 <main+0x14>
     726:	0e 94 b8 06 	call	0xd70	; 0xd70 <animated_actors()>
     72a:	88 23       	and	r24, r24
     72c:	29 f3       	breq	.-54     	; 0x6f8 <main+0x14>
     72e:	0e 94 ef 06 	call	0xdde	; 0xdde <sprite_effects()>
     732:	88 23       	and	r24, r24
     734:	09 f3       	breq	.-62     	; 0x6f8 <main+0x14>
     736:	0e 94 39 07 	call	0xe72	; 0xe72 <separate_masks()>
     73a:	88 23       	and	r24, r24
     73c:	e9 f2       	breq	.-70     	; 0x6f8 <main+0x14>
     73e:	0e 94 78 07 	call	0xef0	; 0xef0 <raw_bitmaps()>
     742:	88 23       	and	r24, r24
     744:	c9 f2       	breq	.-78     	; 0x6f8 <main+0x14>
     746:	0e 94 c7 07 	call	0xf8e	; 0xf8e <vector_hud()>
     74a:	88 23       	and	r24, r24
     74c:	a9 f2       	breq	.-86     	; 0x6f8 <main+0x14>
     74e:	0e 94 2d 08 	call	0x105a	; 0x105a <score_text()>
     752:	88 23       	and	r24, r24
     754:	89 f2       	breq	.-94     	; 0x6f8 <main+0x14>
     756:	0e 94 ca 08 	call	0x1194	; 0x1194 <dialog_text()>
     75a:	88 23       	and	r24, r24
     75c:	69 f2       	breq	.-102    	; 0x6f8 <main+0x14>
     75e:	0e 94 f0 08 	call	0x11e0	; 0x11e0 <title_text()>
     762:	88 23       	and	r24, r24
     764:	49 f2       	breq	.-110    	; 0x6f8 <main+0x14>
     766:	0e 94 30 09 	call	0x1260	; 0x1260 <display_transfer()>
     76a:	88 23       	and	r24, r24
     76c:	29 f2       	breq	.-118    	; 0x6f8 <main+0x14>
     76e:	0e 94 56 09 	call	0x12ac	; 0x12ac <game_frame()>
     772:	88 23       	and	r24, r24
     774:	09 f2       	breq	.-126    	; 0x6f8 <main+0x14>
     776:	0e 94 26 0a 	call	0x144c	; 0x144c <framebuffer_fill()>
     77a:	88 23       	and	r24, r24
     77c:	09 f4       	brne	.+2      	; 0x780 <main+0x9c>
     77e:	bc cf       	rjmp	.-136    	; 0x6f8 <main+0x14>
     780:	0e 94 47 0a 	call	0x148e	; 0x148e <outline_triangles()>
     784:	88 23       	and	r24, r24
     786:	09 f4       	brne	.+2      	; 0x78a <main+0xa6>
     788:	b7 cf       	rjmp	.-146    	; 0x6f8 <main+0x14>
     78a:	0e 94 c6 0a 	call	0x158c	; 0x158c <filled_triangles()>
     78e:	88 23       	and	r24, r24
     790:	09 f4       	brne	.+2      	; 0x794 <main+0xb0>
     792:	b2 cf       	rjmp	.-156    	; 0x6f8 <main+0x14>
     794:	0e 94 45 0b 	call	0x168a	; 0x168a <outline_circles()>
     798:	88 23       	and	r24, r24
     79a:	09 f4       	brne	.+2      	; 0x79e <main+0xba>
     79c:	ad cf       	rjmp	.-166    	; 0x6f8 <main+0x14>
     79e:	0e 94 b0 0b 	call	0x1760	; 0x1760 <filled_circles()>
     7a2:	88 23       	and	r24, r24
     7a4:	09 f4       	brne	.+2      	; 0x7a8 <main+0xc4>
     7a6:	a8 cf       	rjmp	.-176    	; 0x6f8 <main+0x14>
     7a8:	0e 94 1b 0c 	call	0x1836	; 0x1836 <outline_rounded_rectangles()>
     7ac:	88 23       	and	r24, r24
     7ae:	09 f4       	brne	.+2      	; 0x7b2 <main+0xce>
     7b0:	a3 cf       	rjmp	.-186    	; 0x6f8 <main+0x14>
     7b2:	0e 94 8a 0c 	call	0x1914	; 0x1914 <filled_rounded_rectangles()>
     7b6:	88 23       	and	r24, r24
     7b8:	09 f4       	brne	.+2      	; 0x7bc <main+0xd8>
     7ba:	9e cf       	rjmp	.-196    	; 0x6f8 <main+0x14>
     7bc:	0e 94 f9 0c 	call	0x19f2	; 0x19f2 <outline_rectangles()>
     7c0:	88 23       	and	r24, r24
     7c2:	09 f4       	brne	.+2      	; 0x7c6 <main+0xe2>
     7c4:	99 cf       	rjmp	.-206    	; 0x6f8 <main+0x14>
     7c6:	0e 94 62 0d 	call	0x1ac4	; 0x1ac4 <filled_rectangles()>
     7ca:	88 23       	and	r24, r24
     7cc:	09 f4       	brne	.+2      	; 0x7d0 <main+0xec>
     7ce:	94 cf       	rjmp	.-216    	; 0x6f8 <main+0x14>
     7d0:	0e 94 cb 0d 	call	0x1b96	; 0x1b96 <lines()>
     7d4:	88 23       	and	r24, r24
     7d6:	09 f4       	brne	.+2      	; 0x7da <main+0xf6>
     7d8:	8f cf       	rjmp	.-226    	; 0x6f8 <main+0x14>
     7da:	98 95       	break
     7dc:	90 e0       	ldi	r25, 0x00	; 0
     7de:	80 e0       	ldi	r24, 0x00	; 0
     7e0:	08 95       	ret

000007e2 <_GLOBAL__sub_I_arduboy>:
     7e2:	e8 e2       	ldi	r30, 0x28	; 40
     7e4:	f1 e0       	ldi	r31, 0x01	; 1
     7e6:	13 82       	std	Z+3, r1	; 0x03
     7e8:	12 82       	std	Z+2, r1	; 0x02
     7ea:	8f e1       	ldi	r24, 0x1F	; 31
     7ec:	91 e0       	ldi	r25, 0x01	; 1
     7ee:	91 83       	std	Z+1, r25	; 0x01
     7f0:	80 83       	st	Z, r24
     7f2:	08 95       	ret

000007f4 <button_press()>:
     7f4:	cf 93       	push	r28
     7f6:	0e 94 fd 17 	call	0x2ffa	; 0x2ffa <Arduboy2Base::pollButtons()>
     7fa:	98 95       	break
     7fc:	0e 94 fd 17 	call	0x2ffa	; 0x2ffa <Arduboy2Base::pollButtons()>
     800:	80 e4       	ldi	r24, 0x40	; 64
     802:	0e 94 de 17 	call	0x2fbc	; 0x2fbc <Arduboy2Base::pressed(unsigned char)>
     806:	c0 e0       	ldi	r28, 0x00	; 0
     808:	81 11       	cpse	r24, r1
     80a:	14 c0       	rjmp	.+40     	; 0x834 <button_press()+0x40>
     80c:	88 e0       	ldi	r24, 0x08	; 8
     80e:	0e 94 06 18 	call	0x300c	; 0x300c <Arduboy2Base::justPressed(unsigned char)>
     812:	81 11       	cpse	r24, r1
     814:	18 c0       	rjmp	.+48     	; 0x846 <button_press()+0x52>
     816:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
     81a:	88 34       	cpi	r24, 0x48	; 72
     81c:	f1 f0       	breq	.+60     	; 0x85a <button_press()+0x66>
     81e:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     822:	98 95       	break
     824:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     828:	81 e0       	ldi	r24, 0x01	; 1
     82a:	97 30       	cpi	r25, 0x07	; 7
     82c:	09 f0       	breq	.+2      	; 0x830 <button_press()+0x3c>
     82e:	80 e0       	ldi	r24, 0x00	; 0
     830:	cf 91       	pop	r28
     832:	08 95       	ret
     834:	80 e2       	ldi	r24, 0x20	; 32
     836:	0e 94 f3 17 	call	0x2fe6	; 0x2fe6 <Arduboy2Base::notPressed(unsigned char)>
     83a:	c8 2f       	mov	r28, r24
     83c:	88 e0       	ldi	r24, 0x08	; 8
     83e:	0e 94 06 18 	call	0x300c	; 0x300c <Arduboy2Base::justPressed(unsigned char)>
     842:	88 23       	and	r24, r24
     844:	41 f3       	breq	.-48     	; 0x816 <button_press()+0x22>
     846:	8c e0       	ldi	r24, 0x0C	; 12
     848:	0e 94 e9 17 	call	0x2fd2	; 0x2fd2 <Arduboy2Base::anyPressed(unsigned char)>
     84c:	88 23       	and	r24, r24
     84e:	19 f3       	breq	.-58     	; 0x816 <button_press()+0x22>
     850:	c2 60       	ori	r28, 0x02	; 2
     852:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
     856:	88 34       	cpi	r24, 0x48	; 72
     858:	11 f7       	brne	.-60     	; 0x81e <button_press()+0x2a>
     85a:	c4 60       	ori	r28, 0x04	; 4
     85c:	e0 cf       	rjmp	.-64     	; 0x81e <button_press()+0x2a>

0000085e <button_release()>:
     85e:	cf 93       	push	r28
     860:	98 95       	break
     862:	0e 94 fd 17 	call	0x2ffa	; 0x2ffa <Arduboy2Base::pollButtons()>
     866:	88 e0       	ldi	r24, 0x08	; 8
     868:	0e 94 12 18 	call	0x3024	; 0x3024 <Arduboy2Base::justReleased(unsigned char)>
     86c:	c8 2f       	mov	r28, r24
     86e:	80 e4       	ldi	r24, 0x40	; 64
     870:	0e 94 12 18 	call	0x3024	; 0x3024 <Arduboy2Base::justReleased(unsigned char)>
     874:	81 11       	cpse	r24, r1
     876:	c2 60       	ori	r28, 0x02	; 2
     878:	88 e4       	ldi	r24, 0x48	; 72
     87a:	0e 94 f3 17 	call	0x2fe6	; 0x2fe6 <Arduboy2Base::notPressed(unsigned char)>
     87e:	81 11       	cpse	r24, r1
     880:	c4 60       	ori	r28, 0x04	; 4
     882:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     886:	98 95       	break
     888:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     88c:	81 e0       	ldi	r24, 0x01	; 1
     88e:	97 30       	cpi	r25, 0x07	; 7
     890:	09 f0       	breq	.+2      	; 0x894 <button_release()+0x36>
     892:	80 e0       	ldi	r24, 0x00	; 0
     894:	cf 91       	pop	r28
     896:	08 95       	ret

00000898 <enemy_turn()>:
     898:	2f 92       	push	r2
     89a:	3f 92       	push	r3
     89c:	4f 92       	push	r4
     89e:	5f 92       	push	r5
     8a0:	6f 92       	push	r6
     8a2:	7f 92       	push	r7
     8a4:	8f 92       	push	r8
     8a6:	9f 92       	push	r9
     8a8:	af 92       	push	r10
     8aa:	bf 92       	push	r11
     8ac:	cf 92       	push	r12
     8ae:	df 92       	push	r13
     8b0:	ef 92       	push	r14
     8b2:	ff 92       	push	r15
     8b4:	0f 93       	push	r16
     8b6:	1f 93       	push	r17
     8b8:	cf 93       	push	r28
     8ba:	df 93       	push	r29
     8bc:	cd b7       	in	r28, 0x3d	; 61
     8be:	de b7       	in	r29, 0x3e	; 62
     8c0:	c8 54       	subi	r28, 0x48	; 72
     8c2:	d1 09       	sbc	r29, r1
     8c4:	0f b6       	in	r0, 0x3f	; 63
     8c6:	f8 94       	cli
     8c8:	de bf       	out	0x3e, r29	; 62
     8ca:	0f be       	out	0x3f, r0	; 63
     8cc:	cd bf       	out	0x3d, r28	; 61
     8ce:	fe 01       	movw	r30, r28
     8d0:	31 96       	adiw	r30, 0x01	; 1
     8d2:	50 e0       	ldi	r21, 0x00	; 0
     8d4:	40 e0       	ldi	r20, 0x00	; 0
     8d6:	20 e0       	ldi	r18, 0x00	; 0
     8d8:	35 e0       	ldi	r19, 0x05	; 5
     8da:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     8de:	84 0f       	add	r24, r20
     8e0:	95 2f       	mov	r25, r21
     8e2:	91 1d       	adc	r25, r1
     8e4:	91 83       	std	Z+1, r25	; 0x01
     8e6:	80 83       	st	Z, r24
     8e8:	82 2f       	mov	r24, r18
     8ea:	83 70       	andi	r24, 0x03	; 3
     8ec:	83 9f       	mul	r24, r19
     8ee:	c0 01       	movw	r24, r0
     8f0:	11 24       	eor	r1, r1
     8f2:	45 96       	adiw	r24, 0x15	; 21
     8f4:	93 83       	std	Z+3, r25	; 0x03
     8f6:	82 83       	std	Z+2, r24	; 0x02
     8f8:	14 82       	std	Z+4, r1	; 0x04
     8fa:	15 82       	std	Z+5, r1	; 0x05
     8fc:	2f 5f       	subi	r18, 0xFF	; 255
     8fe:	4c 5f       	subi	r20, 0xFC	; 252
     900:	5f 4f       	sbci	r21, 0xFF	; 255
     902:	36 96       	adiw	r30, 0x06	; 6
     904:	2a 30       	cpi	r18, 0x0A	; 10
     906:	49 f7       	brne	.-46     	; 0x8da <enemy_turn()+0x42>
     908:	86 e0       	ldi	r24, 0x06	; 6
     90a:	e9 e0       	ldi	r30, 0x09	; 9
     90c:	f1 e0       	ldi	r31, 0x01	; 1
     90e:	de 01       	movw	r26, r28
     910:	ad 5b       	subi	r26, 0xBD	; 189
     912:	bf 4f       	sbci	r27, 0xFF	; 255
     914:	01 90       	ld	r0, Z+
     916:	0d 92       	st	X+, r0
     918:	8a 95       	dec	r24
     91a:	e1 f7       	brne	.-8      	; 0x914 <enemy_turn()+0x7c>
     91c:	98 95       	break
     91e:	86 e0       	ldi	r24, 0x06	; 6
     920:	28 2e       	mov	r2, r24
     922:	91 2c       	mov	r9, r1
     924:	81 2c       	mov	r8, r1
     926:	81 e0       	ldi	r24, 0x01	; 1
     928:	90 e0       	ldi	r25, 0x00	; 0
     92a:	8c 0f       	add	r24, r28
     92c:	9d 1f       	adc	r25, r29
     92e:	cc 96       	adiw	r24, 0x3c	; 60
     930:	3c 01       	movw	r6, r24
     932:	95 e0       	ldi	r25, 0x05	; 5
     934:	59 2e       	mov	r5, r25
     936:	22 e3       	ldi	r18, 0x32	; 50
     938:	a2 2e       	mov	r10, r18
     93a:	31 2c       	mov	r3, r1
     93c:	3e e1       	ldi	r19, 0x1E	; 30
     93e:	b3 2e       	mov	r11, r19
     940:	41 2c       	mov	r4, r1
     942:	fe 01       	movw	r30, r28
     944:	31 96       	adiw	r30, 0x01	; 1
     946:	6f 01       	movw	r12, r30
     948:	f6 01       	movw	r30, r12
     94a:	20 81       	ld	r18, Z
     94c:	31 81       	ldd	r19, Z+1	; 0x01
     94e:	8f ef       	ldi	r24, 0xFF	; 255
     950:	9f ef       	ldi	r25, 0xFF	; 255
     952:	22 33       	cpi	r18, 0x32	; 50
     954:	31 05       	cpc	r19, r1
     956:	14 f4       	brge	.+4      	; 0x95c <enemy_turn()+0xc4>
     958:	81 e0       	ldi	r24, 0x01	; 1
     95a:	90 e0       	ldi	r25, 0x00	; 0
     95c:	28 0f       	add	r18, r24
     95e:	39 1f       	adc	r19, r25
     960:	f6 01       	movw	r30, r12
     962:	31 83       	std	Z+1, r19	; 0x01
     964:	20 83       	st	Z, r18
     966:	82 81       	ldd	r24, Z+2	; 0x02
     968:	93 81       	ldd	r25, Z+3	; 0x03
     96a:	4f ef       	ldi	r20, 0xFF	; 255
     96c:	5f ef       	ldi	r21, 0xFF	; 255
     96e:	8e 31       	cpi	r24, 0x1E	; 30
     970:	91 05       	cpc	r25, r1
     972:	14 f4       	brge	.+4      	; 0x978 <enemy_turn()+0xe0>
     974:	41 e0       	ldi	r20, 0x01	; 1
     976:	50 e0       	ldi	r21, 0x00	; 0
     978:	84 0f       	add	r24, r20
     97a:	95 1f       	adc	r25, r21
     97c:	f6 01       	movw	r30, r12
     97e:	93 83       	std	Z+3, r25	; 0x03
     980:	82 83       	std	Z+2, r24	; 0x02
     982:	42 2f       	mov	r20, r18
     984:	3e af       	std	Y+62, r19	; 0x3e
     986:	2d af       	std	Y+61, r18	; 0x3d
     988:	68 2f       	mov	r22, r24
     98a:	21 96       	adiw	r28, 0x01	; 1
     98c:	9f af       	std	Y+63, r25	; 0x3f
     98e:	8e af       	std	Y+62, r24	; 0x3e
     990:	21 97       	sbiw	r28, 0x01	; 1
     992:	22 96       	adiw	r28, 0x02	; 2
     994:	5f ae       	std	Y+63, r5	; 0x3f
     996:	22 97       	sbiw	r28, 0x02	; 2
     998:	23 96       	adiw	r28, 0x03	; 3
     99a:	5f ae       	std	Y+63, r5	; 0x3f
     99c:	23 97       	sbiw	r28, 0x03	; 3
     99e:	ea 2c       	mov	r14, r10
     9a0:	24 96       	adiw	r28, 0x04	; 4
     9a2:	af ae       	std	Y+63, r10	; 0x3f
     9a4:	24 97       	sbiw	r28, 0x04	; 4
     9a6:	25 96       	adiw	r28, 0x05	; 5
     9a8:	3f ae       	std	Y+63, r3	; 0x3f
     9aa:	25 97       	sbiw	r28, 0x05	; 5
     9ac:	0b 2d       	mov	r16, r11
     9ae:	26 96       	adiw	r28, 0x06	; 6
     9b0:	bf ae       	std	Y+63, r11	; 0x3f
     9b2:	26 97       	sbiw	r28, 0x06	; 6
     9b4:	27 96       	adiw	r28, 0x07	; 7
     9b6:	4f ae       	std	Y+63, r4	; 0x3f
     9b8:	27 97       	sbiw	r28, 0x07	; 7
     9ba:	f3 2c       	mov	r15, r3
     9bc:	14 2d       	mov	r17, r4
     9be:	28 96       	adiw	r28, 0x08	; 8
     9c0:	2f ad       	ldd	r18, Y+63	; 0x3f
     9c2:	28 97       	sbiw	r28, 0x08	; 8
     9c4:	29 96       	adiw	r28, 0x09	; 9
     9c6:	3f ad       	ldd	r19, Y+63	; 0x3f
     9c8:	29 97       	sbiw	r28, 0x09	; 9
     9ca:	5e ad       	ldd	r21, Y+62	; 0x3e
     9cc:	21 96       	adiw	r28, 0x01	; 1
     9ce:	7f ad       	ldd	r23, Y+63	; 0x3f
     9d0:	21 97       	sbiw	r28, 0x01	; 1
     9d2:	85 e0       	ldi	r24, 0x05	; 5
     9d4:	95 e0       	ldi	r25, 0x05	; 5
     9d6:	0e 94 1e 18 	call	0x303c	; 0x303c <Arduboy2Base::collide(Rect, Rect)>
     9da:	88 23       	and	r24, r24
     9dc:	19 f0       	breq	.+6      	; 0x9e4 <enemy_turn()+0x14c>
     9de:	ff ef       	ldi	r31, 0xFF	; 255
     9e0:	8f 1a       	sub	r8, r31
     9e2:	9f 0a       	sbc	r9, r31
     9e4:	86 e0       	ldi	r24, 0x06	; 6
     9e6:	c8 0e       	add	r12, r24
     9e8:	d1 1c       	adc	r13, r1
     9ea:	c6 14       	cp	r12, r6
     9ec:	d7 04       	cpc	r13, r7
     9ee:	09 f0       	breq	.+2      	; 0x9f2 <enemy_turn()+0x15a>
     9f0:	ab cf       	rjmp	.-170    	; 0x948 <enemy_turn()+0xb0>
     9f2:	2a 94       	dec	r2
     9f4:	21 10       	cpse	r2, r1
     9f6:	a5 cf       	rjmp	.-182    	; 0x942 <enemy_turn()+0xaa>
     9f8:	89 81       	ldd	r24, Y+1	; 0x01
     9fa:	9a 81       	ldd	r25, Y+2	; 0x02
     9fc:	88 0e       	add	r8, r24
     9fe:	99 1e       	adc	r9, r25
     a00:	90 92 2d 01 	sts	0x012D, r9	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     a04:	80 92 2c 01 	sts	0x012C, r8	; 0x80012c <(anonymous namespace)::logic_result>
     a08:	98 95       	break
     a0a:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     a0e:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     a12:	81 e0       	ldi	r24, 0x01	; 1
     a14:	2d 33       	cpi	r18, 0x3D	; 61
     a16:	31 05       	cpc	r19, r1
     a18:	09 f0       	breq	.+2      	; 0xa1c <__DATA_REGION_LENGTH__+0x1c>
     a1a:	80 e0       	ldi	r24, 0x00	; 0
     a1c:	c8 5b       	subi	r28, 0xB8	; 184
     a1e:	df 4f       	sbci	r29, 0xFF	; 255
     a20:	0f b6       	in	r0, 0x3f	; 63
     a22:	f8 94       	cli
     a24:	de bf       	out	0x3e, r29	; 62
     a26:	0f be       	out	0x3f, r0	; 63
     a28:	cd bf       	out	0x3d, r28	; 61
     a2a:	df 91       	pop	r29
     a2c:	cf 91       	pop	r28
     a2e:	1f 91       	pop	r17
     a30:	0f 91       	pop	r16
     a32:	ff 90       	pop	r15
     a34:	ef 90       	pop	r14
     a36:	df 90       	pop	r13
     a38:	cf 90       	pop	r12
     a3a:	bf 90       	pop	r11
     a3c:	af 90       	pop	r10
     a3e:	9f 90       	pop	r9
     a40:	8f 90       	pop	r8
     a42:	7f 90       	pop	r7
     a44:	6f 90       	pop	r6
     a46:	5f 90       	pop	r5
     a48:	4f 90       	pop	r4
     a4a:	3f 90       	pop	r3
     a4c:	2f 90       	pop	r2
     a4e:	08 95       	ret

00000a50 <platform_physics()>:
     a50:	2f 92       	push	r2
     a52:	3f 92       	push	r3
     a54:	4f 92       	push	r4
     a56:	5f 92       	push	r5
     a58:	6f 92       	push	r6
     a5a:	7f 92       	push	r7
     a5c:	8f 92       	push	r8
     a5e:	9f 92       	push	r9
     a60:	af 92       	push	r10
     a62:	bf 92       	push	r11
     a64:	cf 92       	push	r12
     a66:	df 92       	push	r13
     a68:	ef 92       	push	r14
     a6a:	ff 92       	push	r15
     a6c:	0f 93       	push	r16
     a6e:	1f 93       	push	r17
     a70:	cf 93       	push	r28
     a72:	df 93       	push	r29
     a74:	cd b7       	in	r28, 0x3d	; 61
     a76:	de b7       	in	r29, 0x3e	; 62
     a78:	2c 97       	sbiw	r28, 0x0c	; 12
     a7a:	0f b6       	in	r0, 0x3f	; 63
     a7c:	f8 94       	cli
     a7e:	de bf       	out	0x3e, r29	; 62
     a80:	0f be       	out	0x3f, r0	; 63
     a82:	cd bf       	out	0x3d, r28	; 61
     a84:	80 90 00 01 	lds	r8, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     a88:	80 e4       	ldi	r24, 0x40	; 64
     a8a:	88 9e       	mul	r8, r24
     a8c:	40 01       	movw	r8, r0
     a8e:	11 24       	eor	r1, r1
     a90:	86 e0       	ldi	r24, 0x06	; 6
     a92:	ef e0       	ldi	r30, 0x0F	; 15
     a94:	f1 e0       	ldi	r31, 0x01	; 1
     a96:	de 01       	movw	r26, r28
     a98:	17 96       	adiw	r26, 0x07	; 7
     a9a:	01 90       	ld	r0, Z+
     a9c:	0d 92       	st	X+, r0
     a9e:	8a 95       	dec	r24
     aa0:	e1 f7       	brne	.-8      	; 0xa9a <platform_physics()+0x4a>
     aa2:	98 95       	break
     aa4:	48 e1       	ldi	r20, 0x18	; 24
     aa6:	54 2e       	mov	r5, r20
     aa8:	56 e0       	ldi	r21, 0x06	; 6
     aaa:	c5 2e       	mov	r12, r21
     aac:	dd 24       	eor	r13, r13
     aae:	da 94       	dec	r13
     ab0:	6c e6       	ldi	r22, 0x6C	; 108
     ab2:	66 2e       	mov	r6, r22
     ab4:	71 2c       	mov	r7, r1
     ab6:	70 e8       	ldi	r23, 0x80	; 128
     ab8:	a7 2e       	mov	r10, r23
     aba:	7a e0       	ldi	r23, 0x0A	; 10
     abc:	b7 2e       	mov	r11, r23
     abe:	e6 e0       	ldi	r30, 0x06	; 6
     ac0:	2e 2e       	mov	r2, r30
     ac2:	f1 e3       	ldi	r31, 0x31	; 49
     ac4:	4f 2e       	mov	r4, r31
     ac6:	31 2c       	mov	r3, r1
     ac8:	04 c0       	rjmp	.+8      	; 0xad2 <platform_physics()+0x82>
     aca:	5a 94       	dec	r5
     acc:	55 20       	and	r5, r5
     ace:	09 f4       	brne	.+2      	; 0xad2 <platform_physics()+0x82>
     ad0:	4a c0       	rjmp	.+148    	; 0xb66 <__stack+0x67>
     ad2:	86 0c       	add	r8, r6
     ad4:	97 1c       	adc	r9, r7
     ad6:	ac 0c       	add	r10, r12
     ad8:	bd 1c       	adc	r11, r13
     ada:	92 e2       	ldi	r25, 0x22	; 34
     adc:	c9 0e       	add	r12, r25
     ade:	d1 1c       	adc	r13, r1
     ae0:	89 e1       	ldi	r24, 0x19	; 25
     ae2:	68 16       	cp	r6, r24
     ae4:	71 04       	cpc	r7, r1
     ae6:	1c f0       	brlt	.+6      	; 0xaee <platform_physics()+0x9e>
     ae8:	93 e0       	ldi	r25, 0x03	; 3
     aea:	69 1a       	sub	r6, r25
     aec:	71 08       	sbc	r7, r1
     aee:	1c 14       	cp	r1, r12
     af0:	1d 04       	cpc	r1, r13
     af2:	5c f7       	brge	.-42     	; 0xaca <platform_physics()+0x7a>
     af4:	c4 01       	movw	r24, r8
     af6:	97 fc       	sbrc	r9, 7
     af8:	cf 96       	adiw	r24, 0x3f	; 63
     afa:	08 2e       	mov	r0, r24
     afc:	89 2f       	mov	r24, r25
     afe:	00 0c       	add	r0, r0
     b00:	88 1f       	adc	r24, r24
     b02:	99 0b       	sbc	r25, r25
     b04:	00 0c       	add	r0, r0
     b06:	88 1f       	adc	r24, r24
     b08:	99 1f       	adc	r25, r25
     b0a:	9a 83       	std	Y+2, r25	; 0x02
     b0c:	89 83       	std	Y+1, r24	; 0x01
     b0e:	c5 01       	movw	r24, r10
     b10:	b7 fc       	sbrc	r11, 7
     b12:	cf 96       	adiw	r24, 0x3f	; 63
     b14:	08 2e       	mov	r0, r24
     b16:	89 2f       	mov	r24, r25
     b18:	00 0c       	add	r0, r0
     b1a:	88 1f       	adc	r24, r24
     b1c:	99 0b       	sbc	r25, r25
     b1e:	00 0c       	add	r0, r0
     b20:	88 1f       	adc	r24, r24
     b22:	99 1f       	adc	r25, r25
     b24:	68 2f       	mov	r22, r24
     b26:	9c 83       	std	Y+4, r25	; 0x04
     b28:	8b 83       	std	Y+3, r24	; 0x03
     b2a:	2d 82       	std	Y+5, r2	; 0x05
     b2c:	87 e0       	ldi	r24, 0x07	; 7
     b2e:	8e 83       	std	Y+6, r24	; 0x06
     b30:	04 2d       	mov	r16, r4
     b32:	49 86       	std	Y+9, r4	; 0x09
     b34:	3a 86       	std	Y+10, r3	; 0x0a
     b36:	ef 80       	ldd	r14, Y+7	; 0x07
     b38:	f8 84       	ldd	r15, Y+8	; 0x08
     b3a:	13 2d       	mov	r17, r3
     b3c:	2b 85       	ldd	r18, Y+11	; 0x0b
     b3e:	3c 85       	ldd	r19, Y+12	; 0x0c
     b40:	49 81       	ldd	r20, Y+1	; 0x01
     b42:	5a 81       	ldd	r21, Y+2	; 0x02
     b44:	7c 81       	ldd	r23, Y+4	; 0x04
     b46:	86 e0       	ldi	r24, 0x06	; 6
     b48:	97 e0       	ldi	r25, 0x07	; 7
     b4a:	0e 94 1e 18 	call	0x303c	; 0x303c <Arduboy2Base::collide(Rect, Rect)>
     b4e:	88 23       	and	r24, r24
     b50:	09 f4       	brne	.+2      	; 0xb54 <__stack+0x55>
     b52:	bb cf       	rjmp	.-138    	; 0xaca <platform_physics()+0x7a>
     b54:	d1 2c       	mov	r13, r1
     b56:	c1 2c       	mov	r12, r1
     b58:	80 e8       	ldi	r24, 0x80	; 128
     b5a:	a8 2e       	mov	r10, r24
     b5c:	8a e0       	ldi	r24, 0x0A	; 10
     b5e:	b8 2e       	mov	r11, r24
     b60:	5a 94       	dec	r5
     b62:	51 10       	cpse	r5, r1
     b64:	b6 cf       	rjmp	.-148    	; 0xad2 <platform_physics()+0x82>
     b66:	a8 0c       	add	r10, r8
     b68:	b9 1c       	adc	r11, r9
     b6a:	b0 92 2d 01 	sts	0x012D, r11	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b6e:	a0 92 2c 01 	sts	0x012C, r10	; 0x80012c <(anonymous namespace)::logic_result>
     b72:	98 95       	break
     b74:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     b78:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b7c:	81 e0       	ldi	r24, 0x01	; 1
     b7e:	26 30       	cpi	r18, 0x06	; 6
     b80:	39 41       	sbci	r19, 0x19	; 25
     b82:	09 f0       	breq	.+2      	; 0xb86 <__stack+0x87>
     b84:	80 e0       	ldi	r24, 0x00	; 0
     b86:	2c 96       	adiw	r28, 0x0c	; 12
     b88:	0f b6       	in	r0, 0x3f	; 63
     b8a:	f8 94       	cli
     b8c:	de bf       	out	0x3e, r29	; 62
     b8e:	0f be       	out	0x3f, r0	; 63
     b90:	cd bf       	out	0x3d, r28	; 61
     b92:	df 91       	pop	r29
     b94:	cf 91       	pop	r28
     b96:	1f 91       	pop	r17
     b98:	0f 91       	pop	r16
     b9a:	ff 90       	pop	r15
     b9c:	ef 90       	pop	r14
     b9e:	df 90       	pop	r13
     ba0:	cf 90       	pop	r12
     ba2:	bf 90       	pop	r11
     ba4:	af 90       	pop	r10
     ba6:	9f 90       	pop	r9
     ba8:	8f 90       	pop	r8
     baa:	7f 90       	pop	r7
     bac:	6f 90       	pop	r6
     bae:	5f 90       	pop	r5
     bb0:	4f 90       	pop	r4
     bb2:	3f 90       	pop	r3
     bb4:	2f 90       	pop	r2
     bb6:	08 95       	ret

00000bb8 <particle_update()>:
     bb8:	ef 92       	push	r14
     bba:	ff 92       	push	r15
     bbc:	0f 93       	push	r16
     bbe:	1f 93       	push	r17
     bc0:	cf 93       	push	r28
     bc2:	df 93       	push	r29
     bc4:	cd b7       	in	r28, 0x3d	; 61
     bc6:	de b7       	in	r29, 0x3e	; 62
     bc8:	c0 59       	subi	r28, 0x90	; 144
     bca:	d1 09       	sbc	r29, r1
     bcc:	0f b6       	in	r0, 0x3f	; 63
     bce:	f8 94       	cli
     bd0:	de bf       	out	0x3e, r29	; 62
     bd2:	0f be       	out	0x3f, r0	; 63
     bd4:	cd bf       	out	0x3d, r28	; 61
     bd6:	8e 01       	movw	r16, r28
     bd8:	0f 5f       	subi	r16, 0xFF	; 255
     bda:	1f 4f       	sbci	r17, 0xFF	; 255
     bdc:	f8 01       	movw	r30, r16
     bde:	90 e0       	ldi	r25, 0x00	; 0
     be0:	5d ec       	ldi	r21, 0xCD	; 205
     be2:	45 e2       	ldi	r20, 0x25	; 37
     be4:	30 91 00 01 	lds	r19, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     be8:	95 9f       	mul	r25, r21
     bea:	81 2d       	mov	r24, r1
     bec:	11 24       	eor	r1, r1
     bee:	86 95       	lsr	r24
     bf0:	86 95       	lsr	r24
     bf2:	28 2f       	mov	r18, r24
     bf4:	22 0f       	add	r18, r18
     bf6:	22 0f       	add	r18, r18
     bf8:	82 0f       	add	r24, r18
     bfa:	29 2f       	mov	r18, r25
     bfc:	28 1b       	sub	r18, r24
     bfe:	82 2f       	mov	r24, r18
     c00:	29 2f       	mov	r18, r25
     c02:	26 95       	lsr	r18
     c04:	26 95       	lsr	r18
     c06:	23 0f       	add	r18, r19
     c08:	33 27       	eor	r19, r19
     c0a:	33 1f       	adc	r19, r19
     c0c:	31 83       	std	Z+1, r19	; 0x01
     c0e:	20 83       	st	Z, r18
     c10:	28 2f       	mov	r18, r24
     c12:	30 e0       	ldi	r19, 0x00	; 0
     c14:	2c 5e       	subi	r18, 0xEC	; 236
     c16:	3f 4f       	sbci	r19, 0xFF	; 255
     c18:	33 83       	std	Z+3, r19	; 0x03
     c1a:	22 83       	std	Z+2, r18	; 0x02
     c1c:	94 9f       	mul	r25, r20
     c1e:	21 2d       	mov	r18, r1
     c20:	11 24       	eor	r1, r1
     c22:	39 2f       	mov	r19, r25
     c24:	32 1b       	sub	r19, r18
     c26:	36 95       	lsr	r19
     c28:	23 0f       	add	r18, r19
     c2a:	26 95       	lsr	r18
     c2c:	26 95       	lsr	r18
     c2e:	32 2f       	mov	r19, r18
     c30:	33 0f       	add	r19, r19
     c32:	33 0f       	add	r19, r19
     c34:	33 0f       	add	r19, r19
     c36:	32 1b       	sub	r19, r18
     c38:	23 2f       	mov	r18, r19
     c3a:	39 2f       	mov	r19, r25
     c3c:	32 1b       	sub	r19, r18
     c3e:	23 2f       	mov	r18, r19
     c40:	23 50       	subi	r18, 0x03	; 3
     c42:	24 83       	std	Z+4, r18	; 0x04
     c44:	84 50       	subi	r24, 0x04	; 4
     c46:	85 83       	std	Z+5, r24	; 0x05
     c48:	9f 5f       	subi	r25, 0xFF	; 255
     c4a:	36 96       	adiw	r30, 0x06	; 6
     c4c:	98 31       	cpi	r25, 0x18	; 24
     c4e:	51 f6       	brne	.-108    	; 0xbe4 <particle_update()+0x2c>
     c50:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
     c54:	98 95       	break
     c56:	78 01       	movw	r14, r16
     c58:	80 e9       	ldi	r24, 0x90	; 144
     c5a:	e8 0e       	add	r14, r24
     c5c:	f1 1c       	adc	r15, r1
     c5e:	f8 01       	movw	r30, r16
     c60:	24 81       	ldd	r18, Z+4	; 0x04
     c62:	80 81       	ld	r24, Z
     c64:	91 81       	ldd	r25, Z+1	; 0x01
     c66:	82 0f       	add	r24, r18
     c68:	91 1d       	adc	r25, r1
     c6a:	27 fd       	sbrc	r18, 7
     c6c:	9a 95       	dec	r25
     c6e:	91 83       	std	Z+1, r25	; 0x01
     c70:	80 83       	st	Z, r24
     c72:	25 81       	ldd	r18, Z+5	; 0x05
     c74:	2f 5f       	subi	r18, 0xFF	; 255
     c76:	25 83       	std	Z+5, r18	; 0x05
     c78:	62 81       	ldd	r22, Z+2	; 0x02
     c7a:	73 81       	ldd	r23, Z+3	; 0x03
     c7c:	62 0f       	add	r22, r18
     c7e:	71 1d       	adc	r23, r1
     c80:	27 fd       	sbrc	r18, 7
     c82:	7a 95       	dec	r23
     c84:	73 83       	std	Z+3, r23	; 0x03
     c86:	62 83       	std	Z+2, r22	; 0x02
     c88:	41 e0       	ldi	r20, 0x01	; 1
     c8a:	0e 94 bf 0e 	call	0x1d7e	; 0x1d7e <Arduboy2Base::drawPixel(int, int, unsigned char)>
     c8e:	0a 5f       	subi	r16, 0xFA	; 250
     c90:	1f 4f       	sbci	r17, 0xFF	; 255
     c92:	e0 16       	cp	r14, r16
     c94:	f1 06       	cpc	r15, r17
     c96:	19 f7       	brne	.-58     	; 0xc5e <particle_update()+0xa6>
     c98:	98 95       	break
     c9a:	61 e1       	ldi	r22, 0x11	; 17
     c9c:	8b e1       	ldi	r24, 0x1B	; 27
     c9e:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ca2:	81 11       	cpse	r24, r1
     ca4:	10 c0       	rjmp	.+32     	; 0xcc6 <particle_update()+0x10e>
     ca6:	90 e0       	ldi	r25, 0x00	; 0
     ca8:	89 2f       	mov	r24, r25
     caa:	c0 57       	subi	r28, 0x70	; 112
     cac:	df 4f       	sbci	r29, 0xFF	; 255
     cae:	0f b6       	in	r0, 0x3f	; 63
     cb0:	f8 94       	cli
     cb2:	de bf       	out	0x3e, r29	; 62
     cb4:	0f be       	out	0x3f, r0	; 63
     cb6:	cd bf       	out	0x3d, r28	; 61
     cb8:	df 91       	pop	r29
     cba:	cf 91       	pop	r28
     cbc:	1f 91       	pop	r17
     cbe:	0f 91       	pop	r16
     cc0:	ff 90       	pop	r15
     cc2:	ef 90       	pop	r14
     cc4:	08 95       	ret
     cc6:	60 e0       	ldi	r22, 0x00	; 0
     cc8:	80 e0       	ldi	r24, 0x00	; 0
     cca:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     cce:	91 e0       	ldi	r25, 0x01	; 1
     cd0:	88 23       	and	r24, r24
     cd2:	51 f3       	breq	.-44     	; 0xca8 <particle_update()+0xf0>
     cd4:	e8 cf       	rjmp	.-48     	; 0xca6 <particle_update()+0xee>

00000cd6 <tile_background()>:
     cd6:	af 92       	push	r10
     cd8:	bf 92       	push	r11
     cda:	cf 92       	push	r12
     cdc:	df 92       	push	r13
     cde:	ef 92       	push	r14
     ce0:	ff 92       	push	r15
     ce2:	0f 93       	push	r16
     ce4:	1f 93       	push	r17
     ce6:	cf 93       	push	r28
     ce8:	df 93       	push	r29
     cea:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
     cee:	98 95       	break
     cf0:	20 91 01 01 	lds	r18, 0x0101	; 0x800101 <(anonymous namespace)::scroll>
     cf4:	30 e0       	ldi	r19, 0x00	; 0
     cf6:	f1 2c       	mov	r15, r1
     cf8:	e1 2c       	mov	r14, r1
     cfa:	00 e0       	ldi	r16, 0x00	; 0
     cfc:	aa 24       	eor	r10, r10
     cfe:	bb 24       	eor	r11, r11
     d00:	a2 1a       	sub	r10, r18
     d02:	b3 0a       	sbc	r11, r19
     d04:	88 e8       	ldi	r24, 0x88	; 136
     d06:	90 e0       	ldi	r25, 0x00	; 0
     d08:	6c 01       	movw	r12, r24
     d0a:	c2 1a       	sub	r12, r18
     d0c:	d3 0a       	sbc	r13, r19
     d0e:	e5 01       	movw	r28, r10
     d10:	10 2f       	mov	r17, r16
     d12:	21 2f       	mov	r18, r17
     d14:	23 70       	andi	r18, 0x03	; 3
     d16:	42 ef       	ldi	r20, 0xF2	; 242
     d18:	50 e0       	ldi	r21, 0x00	; 0
     d1a:	b7 01       	movw	r22, r14
     d1c:	ce 01       	movw	r24, r28
     d1e:	0e 94 3e 1d 	call	0x3a7c	; 0x3a7c <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>
     d22:	1f 5f       	subi	r17, 0xFF	; 255
     d24:	28 96       	adiw	r28, 0x08	; 8
     d26:	cc 15       	cp	r28, r12
     d28:	dd 05       	cpc	r29, r13
     d2a:	99 f7       	brne	.-26     	; 0xd12 <tile_background()+0x3c>
     d2c:	0f 5f       	subi	r16, 0xFF	; 255
     d2e:	88 e0       	ldi	r24, 0x08	; 8
     d30:	e8 0e       	add	r14, r24
     d32:	f1 1c       	adc	r15, r1
     d34:	08 30       	cpi	r16, 0x08	; 8
     d36:	59 f7       	brne	.-42     	; 0xd0e <tile_background()+0x38>
     d38:	98 95       	break
     d3a:	60 e0       	ldi	r22, 0x00	; 0
     d3c:	80 e0       	ldi	r24, 0x00	; 0
     d3e:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d42:	88 23       	and	r24, r24
     d44:	69 f0       	breq	.+26     	; 0xd60 <tile_background()+0x8a>
     d46:	90 e0       	ldi	r25, 0x00	; 0
     d48:	89 2f       	mov	r24, r25
     d4a:	df 91       	pop	r29
     d4c:	cf 91       	pop	r28
     d4e:	1f 91       	pop	r17
     d50:	0f 91       	pop	r16
     d52:	ff 90       	pop	r15
     d54:	ef 90       	pop	r14
     d56:	df 90       	pop	r13
     d58:	cf 90       	pop	r12
     d5a:	bf 90       	pop	r11
     d5c:	af 90       	pop	r10
     d5e:	08 95       	ret
     d60:	60 e0       	ldi	r22, 0x00	; 0
     d62:	85 e0       	ldi	r24, 0x05	; 5
     d64:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d68:	91 e0       	ldi	r25, 0x01	; 1
     d6a:	81 11       	cpse	r24, r1
     d6c:	ed cf       	rjmp	.-38     	; 0xd48 <tile_background()+0x72>
     d6e:	eb cf       	rjmp	.-42     	; 0xd46 <tile_background()+0x70>

00000d70 <animated_actors()>:
     d70:	cf 93       	push	r28
     d72:	df 93       	push	r29
     d74:	81 e0       	ldi	r24, 0x01	; 1
     d76:	0e 94 d3 13 	call	0x27a6	; 0x27a6 <Arduboy2Base::fillScreen(unsigned char)>
     d7a:	98 95       	break
     d7c:	c0 e0       	ldi	r28, 0x00	; 0
     d7e:	d1 e1       	ldi	r29, 0x11	; 17
     d80:	2c 2f       	mov	r18, r28
     d82:	21 70       	andi	r18, 0x01	; 1
     d84:	6c 2f       	mov	r22, r28
     d86:	66 95       	lsr	r22
     d88:	66 95       	lsr	r22
     d8a:	66 95       	lsr	r22
     d8c:	80 e1       	ldi	r24, 0x10	; 16
     d8e:	68 9f       	mul	r22, r24
     d90:	b0 01       	movw	r22, r0
     d92:	11 24       	eor	r1, r1
     d94:	6d 5f       	subi	r22, 0xFD	; 253
     d96:	7f 4f       	sbci	r23, 0xFF	; 255
     d98:	8c 2f       	mov	r24, r28
     d9a:	87 70       	andi	r24, 0x07	; 7
     d9c:	8d 9f       	mul	r24, r29
     d9e:	c0 01       	movw	r24, r0
     da0:	11 24       	eor	r1, r1
     da2:	40 ed       	ldi	r20, 0xD0	; 208
     da4:	50 e0       	ldi	r21, 0x00	; 0
     da6:	03 97       	sbiw	r24, 0x03	; 3
     da8:	0e 94 5e 1d 	call	0x3abc	; 0x3abc <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>
     dac:	cf 5f       	subi	r28, 0xFF	; 255
     dae:	c0 32       	cpi	r28, 0x20	; 32
     db0:	39 f7       	brne	.-50     	; 0xd80 <animated_actors()+0x10>
     db2:	98 95       	break
     db4:	63 e0       	ldi	r22, 0x03	; 3
     db6:	80 e0       	ldi	r24, 0x00	; 0
     db8:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     dbc:	88 23       	and	r24, r24
     dbe:	29 f0       	breq	.+10     	; 0xdca <animated_actors()+0x5a>
     dc0:	90 e0       	ldi	r25, 0x00	; 0
     dc2:	89 2f       	mov	r24, r25
     dc4:	df 91       	pop	r29
     dc6:	cf 91       	pop	r28
     dc8:	08 95       	ret
     dca:	64 e0       	ldi	r22, 0x04	; 4
     dcc:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     dd0:	91 e0       	ldi	r25, 0x01	; 1
     dd2:	88 23       	and	r24, r24
     dd4:	a9 f3       	breq	.-22     	; 0xdc0 <animated_actors()+0x50>
     dd6:	89 2f       	mov	r24, r25
     dd8:	df 91       	pop	r29
     dda:	cf 91       	pop	r28
     ddc:	08 95       	ret

00000dde <sprite_effects()>:
     dde:	ef 92       	push	r14
     de0:	ff 92       	push	r15
     de2:	0f 93       	push	r16
     de4:	1f 93       	push	r17
     de6:	cf 93       	push	r28
     de8:	df 93       	push	r29
     dea:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
     dee:	98 95       	break
     df0:	10 e0       	ldi	r17, 0x00	; 0
     df2:	05 e1       	ldi	r16, 0x15	; 21
     df4:	81 2f       	mov	r24, r17
     df6:	87 70       	andi	r24, 0x07	; 7
     df8:	90 e1       	ldi	r25, 0x10	; 16
     dfa:	89 9f       	mul	r24, r25
     dfc:	70 01       	movw	r14, r0
     dfe:	11 24       	eor	r1, r1
     e00:	c1 2f       	mov	r28, r17
     e02:	c6 95       	lsr	r28
     e04:	c6 95       	lsr	r28
     e06:	c6 95       	lsr	r28
     e08:	c0 9f       	mul	r28, r16
     e0a:	e0 01       	movw	r28, r0
     e0c:	11 24       	eor	r1, r1
     e0e:	23 96       	adiw	r28, 0x03	; 3
     e10:	20 e0       	ldi	r18, 0x00	; 0
     e12:	46 ec       	ldi	r20, 0xC6	; 198
     e14:	50 e0       	ldi	r21, 0x00	; 0
     e16:	be 01       	movw	r22, r28
     e18:	c7 01       	movw	r24, r14
     e1a:	0e 94 8a 1f 	call	0x3f14	; 0x3f14 <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
     e1e:	20 e0       	ldi	r18, 0x00	; 0
     e20:	46 ec       	ldi	r20, 0xC6	; 198
     e22:	50 e0       	ldi	r21, 0x00	; 0
     e24:	be 01       	movw	r22, r28
     e26:	c7 01       	movw	r24, r14
     e28:	02 96       	adiw	r24, 0x02	; 2
     e2a:	0e 94 7a 1f 	call	0x3ef4	; 0x3ef4 <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>
     e2e:	1f 5f       	subi	r17, 0xFF	; 255
     e30:	10 31       	cpi	r17, 0x10	; 16
     e32:	01 f7       	brne	.-64     	; 0xdf4 <sprite_effects()+0x16>
     e34:	98 95       	break
     e36:	64 e0       	ldi	r22, 0x04	; 4
     e38:	81 e0       	ldi	r24, 0x01	; 1
     e3a:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e3e:	81 11       	cpse	r24, r1
     e40:	09 c0       	rjmp	.+18     	; 0xe54 <sprite_effects()+0x76>
     e42:	90 e0       	ldi	r25, 0x00	; 0
     e44:	89 2f       	mov	r24, r25
     e46:	df 91       	pop	r29
     e48:	cf 91       	pop	r28
     e4a:	1f 91       	pop	r17
     e4c:	0f 91       	pop	r16
     e4e:	ff 90       	pop	r15
     e50:	ef 90       	pop	r14
     e52:	08 95       	ret
     e54:	63 e0       	ldi	r22, 0x03	; 3
     e56:	80 e0       	ldi	r24, 0x00	; 0
     e58:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e5c:	91 e0       	ldi	r25, 0x01	; 1
     e5e:	81 11       	cpse	r24, r1
     e60:	f0 cf       	rjmp	.-32     	; 0xe42 <sprite_effects()+0x64>
     e62:	89 2f       	mov	r24, r25
     e64:	df 91       	pop	r29
     e66:	cf 91       	pop	r28
     e68:	1f 91       	pop	r17
     e6a:	0f 91       	pop	r16
     e6c:	ff 90       	pop	r15
     e6e:	ef 90       	pop	r14
     e70:	08 95       	ret

00000e72 <separate_masks()>:
     e72:	ef 92       	push	r14
     e74:	0f 93       	push	r16
     e76:	cf 93       	push	r28
     e78:	df 93       	push	r29
     e7a:	81 e0       	ldi	r24, 0x01	; 1
     e7c:	0e 94 d3 13 	call	0x27a6	; 0x27a6 <Arduboy2Base::fillScreen(unsigned char)>
     e80:	98 95       	break
     e82:	c0 e0       	ldi	r28, 0x00	; 0
     e84:	d1 e1       	ldi	r29, 0x11	; 17
     e86:	6c 2f       	mov	r22, r28
     e88:	66 95       	lsr	r22
     e8a:	66 95       	lsr	r22
     e8c:	66 95       	lsr	r22
     e8e:	6d 9f       	mul	r22, r29
     e90:	b0 01       	movw	r22, r0
     e92:	11 24       	eor	r1, r1
     e94:	6b 5f       	subi	r22, 0xFB	; 251
     e96:	7f 4f       	sbci	r23, 0xFF	; 255
     e98:	8c 2f       	mov	r24, r28
     e9a:	87 70       	andi	r24, 0x07	; 7
     e9c:	e1 2c       	mov	r14, r1
     e9e:	00 e0       	ldi	r16, 0x00	; 0
     ea0:	24 eb       	ldi	r18, 0xB4	; 180
     ea2:	30 e0       	ldi	r19, 0x00	; 0
     ea4:	4c eb       	ldi	r20, 0xBC	; 188
     ea6:	50 e0       	ldi	r21, 0x00	; 0
     ea8:	e0 e1       	ldi	r30, 0x10	; 16
     eaa:	8e 9f       	mul	r24, r30
     eac:	c0 01       	movw	r24, r0
     eae:	11 24       	eor	r1, r1
     eb0:	0e 94 2e 1d 	call	0x3a5c	; 0x3a5c <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>
     eb4:	cf 5f       	subi	r28, 0xFF	; 255
     eb6:	c0 31       	cpi	r28, 0x10	; 16
     eb8:	31 f7       	brne	.-52     	; 0xe86 <separate_masks()+0x14>
     eba:	98 95       	break
     ebc:	65 e0       	ldi	r22, 0x05	; 5
     ebe:	83 e0       	ldi	r24, 0x03	; 3
     ec0:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ec4:	88 23       	and	r24, r24
     ec6:	39 f0       	breq	.+14     	; 0xed6 <separate_masks()+0x64>
     ec8:	90 e0       	ldi	r25, 0x00	; 0
     eca:	89 2f       	mov	r24, r25
     ecc:	df 91       	pop	r29
     ece:	cf 91       	pop	r28
     ed0:	0f 91       	pop	r16
     ed2:	ef 90       	pop	r14
     ed4:	08 95       	ret
     ed6:	66 e0       	ldi	r22, 0x06	; 6
     ed8:	83 e0       	ldi	r24, 0x03	; 3
     eda:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ede:	91 e0       	ldi	r25, 0x01	; 1
     ee0:	88 23       	and	r24, r24
     ee2:	91 f3       	breq	.-28     	; 0xec8 <separate_masks()+0x56>
     ee4:	89 2f       	mov	r24, r25
     ee6:	df 91       	pop	r29
     ee8:	cf 91       	pop	r28
     eea:	0f 91       	pop	r16
     eec:	ef 90       	pop	r14
     eee:	08 95       	ret

00000ef0 <raw_bitmaps()>:
     ef0:	ef 92       	push	r14
     ef2:	ff 92       	push	r15
     ef4:	0f 93       	push	r16
     ef6:	1f 93       	push	r17
     ef8:	cf 93       	push	r28
     efa:	df 93       	push	r29
     efc:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
     f00:	98 95       	break
     f02:	c0 e0       	ldi	r28, 0x00	; 0
     f04:	8d ec       	ldi	r24, 0xCD	; 205
     f06:	f8 2e       	mov	r15, r24
     f08:	1d e0       	ldi	r17, 0x0D	; 13
     f0a:	db e0       	ldi	r29, 0x0B	; 11
     f0c:	cf 9d       	mul	r28, r15
     f0e:	81 2d       	mov	r24, r1
     f10:	11 24       	eor	r1, r1
     f12:	98 2f       	mov	r25, r24
     f14:	96 95       	lsr	r25
     f16:	96 95       	lsr	r25
     f18:	96 95       	lsr	r25
     f1a:	91 9f       	mul	r25, r17
     f1c:	b0 01       	movw	r22, r0
     f1e:	11 24       	eor	r1, r1
     f20:	6e 5f       	subi	r22, 0xFE	; 254
     f22:	7f 4f       	sbci	r23, 0xFF	; 255
     f24:	89 2f       	mov	r24, r25
     f26:	88 0f       	add	r24, r24
     f28:	88 0f       	add	r24, r24
     f2a:	89 0f       	add	r24, r25
     f2c:	88 0f       	add	r24, r24
     f2e:	9c 2f       	mov	r25, r28
     f30:	98 1b       	sub	r25, r24
     f32:	9d 9f       	mul	r25, r29
     f34:	c0 01       	movw	r24, r0
     f36:	11 24       	eor	r1, r1
     f38:	ee 24       	eor	r14, r14
     f3a:	e3 94       	inc	r14
     f3c:	08 e0       	ldi	r16, 0x08	; 8
     f3e:	28 e0       	ldi	r18, 0x08	; 8
     f40:	4c ea       	ldi	r20, 0xAC	; 172
     f42:	50 e0       	ldi	r21, 0x00	; 0
     f44:	03 97       	sbiw	r24, 0x03	; 3
     f46:	0e 94 b0 16 	call	0x2d60	; 0x2d60 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>
     f4a:	cf 5f       	subi	r28, 0xFF	; 255
     f4c:	c4 31       	cpi	r28, 0x14	; 20
     f4e:	f1 f6       	brne	.-68     	; 0xf0c <raw_bitmaps()+0x1c>
     f50:	98 95       	break
     f52:	67 e0       	ldi	r22, 0x07	; 7
     f54:	80 e0       	ldi	r24, 0x00	; 0
     f56:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f5a:	81 11       	cpse	r24, r1
     f5c:	09 c0       	rjmp	.+18     	; 0xf70 <raw_bitmaps()+0x80>
     f5e:	90 e0       	ldi	r25, 0x00	; 0
     f60:	89 2f       	mov	r24, r25
     f62:	df 91       	pop	r29
     f64:	cf 91       	pop	r28
     f66:	1f 91       	pop	r17
     f68:	0f 91       	pop	r16
     f6a:	ff 90       	pop	r15
     f6c:	ef 90       	pop	r14
     f6e:	08 95       	ret
     f70:	67 e0       	ldi	r22, 0x07	; 7
     f72:	86 e0       	ldi	r24, 0x06	; 6
     f74:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f78:	91 e0       	ldi	r25, 0x01	; 1
     f7a:	81 11       	cpse	r24, r1
     f7c:	f0 cf       	rjmp	.-32     	; 0xf5e <raw_bitmaps()+0x6e>
     f7e:	89 2f       	mov	r24, r25
     f80:	df 91       	pop	r29
     f82:	cf 91       	pop	r28
     f84:	1f 91       	pop	r17
     f86:	0f 91       	pop	r16
     f88:	ff 90       	pop	r15
     f8a:	ef 90       	pop	r14
     f8c:	08 95       	ret

00000f8e <vector_hud()>:
     f8e:	0f 93       	push	r16
     f90:	1f 93       	push	r17
     f92:	cf 93       	push	r28
     f94:	df 93       	push	r29
     f96:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
     f9a:	98 95       	break
     f9c:	18 e2       	ldi	r17, 0x28	; 40
     f9e:	c2 e0       	ldi	r28, 0x02	; 2
     fa0:	d0 e0       	ldi	r29, 0x00	; 0
     fa2:	01 e0       	ldi	r16, 0x01	; 1
     fa4:	26 e0       	ldi	r18, 0x06	; 6
     fa6:	4d e2       	ldi	r20, 0x2D	; 45
     fa8:	be 01       	movw	r22, r28
     faa:	81 e0       	ldi	r24, 0x01	; 1
     fac:	90 e0       	ldi	r25, 0x00	; 0
     fae:	0e 94 74 13 	call	0x26e8	; 0x26e8 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
     fb2:	be 01       	movw	r22, r28
     fb4:	6f 5f       	subi	r22, 0xFF	; 255
     fb6:	7f 4f       	sbci	r23, 0xFF	; 255
     fb8:	24 e0       	ldi	r18, 0x04	; 4
     fba:	41 2f       	mov	r20, r17
     fbc:	82 e0       	ldi	r24, 0x02	; 2
     fbe:	90 e0       	ldi	r25, 0x00	; 0
     fc0:	0e 94 af 13 	call	0x275e	; 0x275e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
     fc4:	2a 96       	adiw	r28, 0x0a	; 10
     fc6:	18 50       	subi	r17, 0x08	; 8
     fc8:	ca 32       	cpi	r28, 0x2A	; 42
     fca:	d1 05       	cpc	r29, r1
     fcc:	51 f7       	brne	.-44     	; 0xfa2 <vector_hud()+0x14>
     fce:	29 e2       	ldi	r18, 0x29	; 41
     fd0:	30 e0       	ldi	r19, 0x00	; 0
     fd2:	49 e7       	ldi	r20, 0x79	; 121
     fd4:	50 e0       	ldi	r21, 0x00	; 0
     fd6:	65 e0       	ldi	r22, 0x05	; 5
     fd8:	70 e0       	ldi	r23, 0x00	; 0
     fda:	88 e3       	ldi	r24, 0x38	; 56
     fdc:	90 e0       	ldi	r25, 0x00	; 0
     fde:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     fe2:	28 e3       	ldi	r18, 0x38	; 56
     fe4:	30 e0       	ldi	r19, 0x00	; 0
     fe6:	43 e5       	ldi	r20, 0x53	; 83
     fe8:	50 e0       	ldi	r21, 0x00	; 0
     fea:	69 e2       	ldi	r22, 0x29	; 41
     fec:	70 e0       	ldi	r23, 0x00	; 0
     fee:	89 e7       	ldi	r24, 0x79	; 121
     ff0:	90 e0       	ldi	r25, 0x00	; 0
     ff2:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     ff6:	21 e0       	ldi	r18, 0x01	; 1
     ff8:	4c e0       	ldi	r20, 0x0C	; 12
     ffa:	63 e1       	ldi	r22, 0x13	; 19
     ffc:	70 e0       	ldi	r23, 0x00	; 0
     ffe:	86 e5       	ldi	r24, 0x56	; 86
    1000:	90 e0       	ldi	r25, 0x00	; 0
    1002:	0e 94 e9 0e 	call	0x1dd2	; 0x1dd2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
    1006:	21 e0       	ldi	r18, 0x01	; 1
    1008:	47 e0       	ldi	r20, 0x07	; 7
    100a:	64 e1       	ldi	r22, 0x14	; 20
    100c:	70 e0       	ldi	r23, 0x00	; 0
    100e:	80 e7       	ldi	r24, 0x70	; 112
    1010:	90 e0       	ldi	r25, 0x00	; 0
    1012:	0e 94 51 13 	call	0x26a2	; 0x26a2 <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    1016:	98 95       	break
    1018:	63 e0       	ldi	r22, 0x03	; 3
    101a:	89 e1       	ldi	r24, 0x19	; 25
    101c:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1020:	81 11       	cpse	r24, r1
    1022:	07 c0       	rjmp	.+14     	; 0x1032 <vector_hud()+0xa4>
    1024:	90 e0       	ldi	r25, 0x00	; 0
    1026:	89 2f       	mov	r24, r25
    1028:	df 91       	pop	r29
    102a:	cf 91       	pop	r28
    102c:	1f 91       	pop	r17
    102e:	0f 91       	pop	r16
    1030:	08 95       	ret
    1032:	61 e2       	ldi	r22, 0x21	; 33
    1034:	8c e2       	ldi	r24, 0x2C	; 44
    1036:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    103a:	81 11       	cpse	r24, r1
    103c:	f3 cf       	rjmp	.-26     	; 0x1024 <vector_hud()+0x96>
    103e:	67 e0       	ldi	r22, 0x07	; 7
    1040:	86 e5       	ldi	r24, 0x56	; 86
    1042:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1046:	88 23       	and	r24, r24
    1048:	69 f3       	breq	.-38     	; 0x1024 <vector_hud()+0x96>
    104a:	64 e1       	ldi	r22, 0x14	; 20
    104c:	80 e7       	ldi	r24, 0x70	; 112
    104e:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1052:	91 e0       	ldi	r25, 0x01	; 1
    1054:	81 11       	cpse	r24, r1
    1056:	e7 cf       	rjmp	.-50     	; 0x1026 <vector_hud()+0x98>
    1058:	e5 cf       	rjmp	.-54     	; 0x1024 <vector_hud()+0x96>

0000105a <score_text()>:
    105a:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    105e:	81 e0       	ldi	r24, 0x01	; 1
    1060:	0e 94 af 19 	call	0x335e	; 0x335e <Arduboy2::setTextSize(unsigned char)>
    1064:	80 e0       	ldi	r24, 0x00	; 0
    1066:	0e 94 b5 19 	call	0x336a	; 0x336a <Arduboy2::setTextWrap(bool)>
    106a:	98 95       	break
    106c:	70 e0       	ldi	r23, 0x00	; 0
    106e:	60 e0       	ldi	r22, 0x00	; 0
    1070:	90 e0       	ldi	r25, 0x00	; 0
    1072:	80 e0       	ldi	r24, 0x00	; 0
    1074:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    1078:	69 e6       	ldi	r22, 0x69	; 105
    107a:	71 e0       	ldi	r23, 0x01	; 1
    107c:	88 e2       	ldi	r24, 0x28	; 40
    107e:	91 e0       	ldi	r25, 0x01	; 1
    1080:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    1084:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1088:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    108c:	60 91 02 01 	lds	r22, 0x0102	; 0x800102 <(anonymous namespace)::score>
    1090:	70 91 03 01 	lds	r23, 0x0103	; 0x800103 <(anonymous namespace)::score+0x1>
    1094:	4a e0       	ldi	r20, 0x0A	; 10
    1096:	50 e0       	ldi	r21, 0x00	; 0
    1098:	88 e2       	ldi	r24, 0x28	; 40
    109a:	91 e0       	ldi	r25, 0x01	; 1
    109c:	0e 94 bb 20 	call	0x4176	; 0x4176 <Print::print(unsigned int, int)>
    10a0:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10a4:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10a8:	82 0f       	add	r24, r18
    10aa:	93 1f       	adc	r25, r19
    10ac:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10b0:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10b4:	6b e0       	ldi	r22, 0x0B	; 11
    10b6:	70 e0       	ldi	r23, 0x00	; 0
    10b8:	90 e0       	ldi	r25, 0x00	; 0
    10ba:	80 e0       	ldi	r24, 0x00	; 0
    10bc:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    10c0:	63 e6       	ldi	r22, 0x63	; 99
    10c2:	71 e0       	ldi	r23, 0x01	; 1
    10c4:	88 e2       	ldi	r24, 0x28	; 40
    10c6:	91 e0       	ldi	r25, 0x01	; 1
    10c8:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    10cc:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10d0:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10d4:	82 0f       	add	r24, r18
    10d6:	93 1f       	adc	r25, r19
    10d8:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10dc:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10e0:	40 e1       	ldi	r20, 0x10	; 16
    10e2:	50 e0       	ldi	r21, 0x00	; 0
    10e4:	6e e2       	ldi	r22, 0x2E	; 46
    10e6:	70 e0       	ldi	r23, 0x00	; 0
    10e8:	88 e2       	ldi	r24, 0x28	; 40
    10ea:	91 e0       	ldi	r25, 0x01	; 1
    10ec:	0e 94 a0 20 	call	0x4140	; 0x4140 <Print::print(int, int)>
    10f0:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10f4:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10f8:	82 0f       	add	r24, r18
    10fa:	93 1f       	adc	r25, r19
    10fc:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1100:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1104:	66 e1       	ldi	r22, 0x16	; 22
    1106:	70 e0       	ldi	r23, 0x00	; 0
    1108:	90 e0       	ldi	r25, 0x00	; 0
    110a:	80 e0       	ldi	r24, 0x00	; 0
    110c:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    1110:	6f e5       	ldi	r22, 0x5F	; 95
    1112:	71 e0       	ldi	r23, 0x01	; 1
    1114:	88 e2       	ldi	r24, 0x28	; 40
    1116:	91 e0       	ldi	r25, 0x01	; 1
    1118:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    111c:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1120:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1124:	82 0f       	add	r24, r18
    1126:	93 1f       	adc	r25, r19
    1128:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    112c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1130:	4a e0       	ldi	r20, 0x0A	; 10
    1132:	50 e0       	ldi	r21, 0x00	; 0
    1134:	61 e1       	ldi	r22, 0x11	; 17
    1136:	70 e0       	ldi	r23, 0x00	; 0
    1138:	88 e2       	ldi	r24, 0x28	; 40
    113a:	91 e0       	ldi	r25, 0x01	; 1
    113c:	0e 94 a0 20 	call	0x4140	; 0x4140 <Print::print(int, int)>
    1140:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1144:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1148:	82 0f       	add	r24, r18
    114a:	93 1f       	adc	r25, r19
    114c:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1150:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1154:	6b e5       	ldi	r22, 0x5B	; 91
    1156:	71 e0       	ldi	r23, 0x01	; 1
    1158:	88 e2       	ldi	r24, 0x28	; 40
    115a:	91 e0       	ldi	r25, 0x01	; 1
    115c:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    1160:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1164:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1168:	82 0f       	add	r24, r18
    116a:	93 1f       	adc	r25, r19
    116c:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1170:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1174:	98 95       	break
    1176:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    117a:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    117e:	49 97       	sbiw	r24, 0x19	; 25
    1180:	19 f0       	breq	.+6      	; 0x1188 <score_text()+0x12e>
    1182:	20 e0       	ldi	r18, 0x00	; 0
    1184:	82 2f       	mov	r24, r18
    1186:	08 95       	ret
    1188:	0e 94 a5 19 	call	0x334a	; 0x334a <Arduboy2::getCursorX()>
    118c:	21 e0       	ldi	r18, 0x01	; 1
    118e:	c0 97       	sbiw	r24, 0x30	; 48
    1190:	c1 f7       	brne	.-16     	; 0x1182 <score_text()+0x128>
    1192:	f8 cf       	rjmp	.-16     	; 0x1184 <score_text()+0x12a>

00001194 <dialog_text()>:
    1194:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1198:	81 e0       	ldi	r24, 0x01	; 1
    119a:	0e 94 af 19 	call	0x335e	; 0x335e <Arduboy2::setTextSize(unsigned char)>
    119e:	81 e0       	ldi	r24, 0x01	; 1
    11a0:	0e 94 b5 19 	call	0x336a	; 0x336a <Arduboy2::setTextWrap(bool)>
    11a4:	98 95       	break
    11a6:	66 e2       	ldi	r22, 0x26	; 38
    11a8:	71 e0       	ldi	r23, 0x01	; 1
    11aa:	88 e2       	ldi	r24, 0x28	; 40
    11ac:	91 e0       	ldi	r25, 0x01	; 1
    11ae:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    11b2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11b6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11ba:	98 95       	break
    11bc:	80 e0       	ldi	r24, 0x00	; 0
    11be:	0e 94 b5 19 	call	0x336a	; 0x336a <Arduboy2::setTextWrap(bool)>
    11c2:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11c6:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11ca:	c4 97       	sbiw	r24, 0x34	; 52
    11cc:	19 f0       	breq	.+6      	; 0x11d4 <dialog_text()+0x40>
    11ce:	20 e0       	ldi	r18, 0x00	; 0
    11d0:	82 2f       	mov	r24, r18
    11d2:	08 95       	ret
    11d4:	0e 94 aa 19 	call	0x3354	; 0x3354 <Arduboy2::getCursorY()>
    11d8:	21 e0       	ldi	r18, 0x01	; 1
    11da:	40 97       	sbiw	r24, 0x10	; 16
    11dc:	c1 f7       	brne	.-16     	; 0x11ce <dialog_text()+0x3a>
    11de:	f8 cf       	rjmp	.-16     	; 0x11d0 <dialog_text()+0x3c>

000011e0 <title_text()>:
    11e0:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    11e4:	82 e0       	ldi	r24, 0x02	; 2
    11e6:	0e 94 af 19 	call	0x335e	; 0x335e <Arduboy2::setTextSize(unsigned char)>
    11ea:	6c e0       	ldi	r22, 0x0C	; 12
    11ec:	70 e0       	ldi	r23, 0x00	; 0
    11ee:	89 e0       	ldi	r24, 0x09	; 9
    11f0:	90 e0       	ldi	r25, 0x00	; 0
    11f2:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    11f6:	98 95       	break
    11f8:	6c e1       	ldi	r22, 0x1C	; 28
    11fa:	71 e0       	ldi	r23, 0x01	; 1
    11fc:	88 e2       	ldi	r24, 0x28	; 40
    11fe:	91 e0       	ldi	r25, 0x01	; 1
    1200:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    1204:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1208:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    120c:	81 e0       	ldi	r24, 0x01	; 1
    120e:	0e 94 af 19 	call	0x335e	; 0x335e <Arduboy2::setTextSize(unsigned char)>
    1212:	6a e2       	ldi	r22, 0x2A	; 42
    1214:	70 e0       	ldi	r23, 0x00	; 0
    1216:	87 e2       	ldi	r24, 0x27	; 39
    1218:	90 e0       	ldi	r25, 0x00	; 0
    121a:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    121e:	64 e1       	ldi	r22, 0x14	; 20
    1220:	71 e0       	ldi	r23, 0x01	; 1
    1222:	88 e2       	ldi	r24, 0x28	; 40
    1224:	91 e0       	ldi	r25, 0x01	; 1
    1226:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    122a:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    122e:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1232:	82 0f       	add	r24, r18
    1234:	93 1f       	adc	r25, r19
    1236:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    123a:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    123e:	98 95       	break
    1240:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1244:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1248:	40 97       	sbiw	r24, 0x10	; 16
    124a:	19 f0       	breq	.+6      	; 0x1252 <title_text()+0x72>
    124c:	20 e0       	ldi	r18, 0x00	; 0
    124e:	82 2f       	mov	r24, r18
    1250:	08 95       	ret
    1252:	0e 94 a5 19 	call	0x334a	; 0x334a <Arduboy2::getCursorX()>
    1256:	21 e0       	ldi	r18, 0x01	; 1
    1258:	81 35       	cpi	r24, 0x51	; 81
    125a:	91 05       	cpc	r25, r1
    125c:	b9 f7       	brne	.-18     	; 0x124c <title_text()+0x6c>
    125e:	f7 cf       	rjmp	.-18     	; 0x124e <title_text()+0x6e>

00001260 <display_transfer()>:
    1260:	0f 93       	push	r16
    1262:	81 e0       	ldi	r24, 0x01	; 1
    1264:	0e 94 d3 13 	call	0x27a6	; 0x27a6 <Arduboy2Base::fillScreen(unsigned char)>
    1268:	00 e0       	ldi	r16, 0x00	; 0
    126a:	2d e0       	ldi	r18, 0x0D	; 13
    126c:	4b e2       	ldi	r20, 0x2B	; 43
    126e:	62 e1       	ldi	r22, 0x12	; 18
    1270:	70 e0       	ldi	r23, 0x00	; 0
    1272:	8c e0       	ldi	r24, 0x0C	; 12
    1274:	90 e0       	ldi	r25, 0x00	; 0
    1276:	0e 94 af 13 	call	0x275e	; 0x275e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    127a:	98 95       	break
    127c:	81 e0       	ldi	r24, 0x01	; 1
    127e:	0e 94 d6 17 	call	0x2fac	; 0x2fac <Arduboy2Base::display(bool)>
    1282:	98 95       	break
    1284:	60 e0       	ldi	r22, 0x00	; 0
    1286:	80 e0       	ldi	r24, 0x00	; 0
    1288:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    128c:	88 23       	and	r24, r24
    128e:	21 f0       	breq	.+8      	; 0x1298 <display_transfer()+0x38>
    1290:	90 e0       	ldi	r25, 0x00	; 0
    1292:	89 2f       	mov	r24, r25
    1294:	0f 91       	pop	r16
    1296:	08 95       	ret
    1298:	6f e3       	ldi	r22, 0x3F	; 63
    129a:	8f e7       	ldi	r24, 0x7F	; 127
    129c:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    12a0:	91 e0       	ldi	r25, 0x01	; 1
    12a2:	81 11       	cpse	r24, r1
    12a4:	f5 cf       	rjmp	.-22     	; 0x1290 <display_transfer()+0x30>
    12a6:	89 2f       	mov	r24, r25
    12a8:	0f 91       	pop	r16
    12aa:	08 95       	ret

000012ac <game_frame()>:
    12ac:	9f 92       	push	r9
    12ae:	af 92       	push	r10
    12b0:	bf 92       	push	r11
    12b2:	cf 92       	push	r12
    12b4:	df 92       	push	r13
    12b6:	ef 92       	push	r14
    12b8:	ff 92       	push	r15
    12ba:	0f 93       	push	r16
    12bc:	1f 93       	push	r17
    12be:	cf 93       	push	r28
    12c0:	df 93       	push	r29
    12c2:	cd b7       	in	r28, 0x3d	; 61
    12c4:	de b7       	in	r29, 0x3e	; 62
    12c6:	2c 97       	sbiw	r28, 0x0c	; 12
    12c8:	0f b6       	in	r0, 0x3f	; 63
    12ca:	f8 94       	cli
    12cc:	de bf       	out	0x3e, r29	; 62
    12ce:	0f be       	out	0x3f, r0	; 63
    12d0:	cd bf       	out	0x3d, r28	; 61
    12d2:	c0 90 05 01 	lds	r12, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    12d6:	d0 90 06 01 	lds	r13, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    12da:	b0 90 04 01 	lds	r11, 0x0104	; 0x800104 <(anonymous namespace)::points>
    12de:	0e 94 fd 17 	call	0x2ffa	; 0x2ffa <Arduboy2Base::pollButtons()>
    12e2:	86 e0       	ldi	r24, 0x06	; 6
    12e4:	e5 e1       	ldi	r30, 0x15	; 21
    12e6:	f1 e0       	ldi	r31, 0x01	; 1
    12e8:	de 01       	movw	r26, r28
    12ea:	17 96       	adiw	r26, 0x07	; 7
    12ec:	01 90       	ld	r0, Z+
    12ee:	0d 92       	st	X+, r0
    12f0:	8a 95       	dec	r24
    12f2:	e1 f7       	brne	.-8      	; 0x12ec <game_frame()+0x40>
    12f4:	98 95       	break
    12f6:	0e 94 fd 17 	call	0x2ffa	; 0x2ffa <Arduboy2Base::pollButtons()>
    12fa:	80 e4       	ldi	r24, 0x40	; 64
    12fc:	0e 94 de 17 	call	0x2fbc	; 0x2fbc <Arduboy2Base::pressed(unsigned char)>
    1300:	88 23       	and	r24, r24
    1302:	19 f0       	breq	.+6      	; 0x130a <game_frame()+0x5e>
    1304:	83 e0       	ldi	r24, 0x03	; 3
    1306:	c8 0e       	add	r12, r24
    1308:	d1 1c       	adc	r13, r1
    130a:	88 e0       	ldi	r24, 0x08	; 8
    130c:	0e 94 06 18 	call	0x300c	; 0x300c <Arduboy2Base::justPressed(unsigned char)>
    1310:	24 e2       	ldi	r18, 0x24	; 36
    1312:	a2 2e       	mov	r10, r18
    1314:	91 2c       	mov	r9, r1
    1316:	81 11       	cpse	r24, r1
    1318:	03 c0       	rjmp	.+6      	; 0x1320 <game_frame()+0x74>
    131a:	98 e2       	ldi	r25, 0x28	; 40
    131c:	a9 2e       	mov	r10, r25
    131e:	91 2c       	mov	r9, r1
    1320:	4c 2d       	mov	r20, r12
    1322:	da 82       	std	Y+2, r13	; 0x02
    1324:	c9 82       	std	Y+1, r12	; 0x01
    1326:	6a 2d       	mov	r22, r10
    1328:	ab 82       	std	Y+3, r10	; 0x03
    132a:	9c 82       	std	Y+4, r9	; 0x04
    132c:	88 e0       	ldi	r24, 0x08	; 8
    132e:	8d 83       	std	Y+5, r24	; 0x05
    1330:	8e 83       	std	Y+6, r24	; 0x06
    1332:	ef 80       	ldd	r14, Y+7	; 0x07
    1334:	f8 84       	ldd	r15, Y+8	; 0x08
    1336:	09 85       	ldd	r16, Y+9	; 0x09
    1338:	1a 85       	ldd	r17, Y+10	; 0x0a
    133a:	2b 85       	ldd	r18, Y+11	; 0x0b
    133c:	3c 85       	ldd	r19, Y+12	; 0x0c
    133e:	5a 81       	ldd	r21, Y+2	; 0x02
    1340:	79 2d       	mov	r23, r9
    1342:	98 e0       	ldi	r25, 0x08	; 8
    1344:	0e 94 1e 18 	call	0x303c	; 0x303c <Arduboy2Base::collide(Rect, Rect)>
    1348:	81 11       	cpse	r24, r1
    134a:	b3 94       	inc	r11
    134c:	d0 92 06 01 	sts	0x0106, r13	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1350:	c0 92 05 01 	sts	0x0105, r12	; 0x800105 <(anonymous namespace)::player_x>
    1354:	b0 92 04 01 	sts	0x0104, r11	; 0x800104 <(anonymous namespace)::points>
    1358:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    135c:	01 e0       	ldi	r16, 0x01	; 1
    135e:	20 e1       	ldi	r18, 0x10	; 16
    1360:	40 e8       	ldi	r20, 0x80	; 128
    1362:	60 e3       	ldi	r22, 0x30	; 48
    1364:	70 e0       	ldi	r23, 0x00	; 0
    1366:	90 e0       	ldi	r25, 0x00	; 0
    1368:	80 e0       	ldi	r24, 0x00	; 0
    136a:	0e 94 af 13 	call	0x275e	; 0x275e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    136e:	10 e0       	ldi	r17, 0x00	; 0
    1370:	00 e0       	ldi	r16, 0x00	; 0
    1372:	f1 2c       	mov	r15, r1
    1374:	6f 2d       	mov	r22, r15
    1376:	63 70       	andi	r22, 0x03	; 3
    1378:	70 e0       	ldi	r23, 0x00	; 0
    137a:	6d 5c       	subi	r22, 0xCD	; 205
    137c:	7f 4f       	sbci	r23, 0xFF	; 255
    137e:	20 e0       	ldi	r18, 0x00	; 0
    1380:	48 e0       	ldi	r20, 0x08	; 8
    1382:	c8 01       	movw	r24, r16
    1384:	0e 94 a9 13 	call	0x2752	; 0x2752 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>
    1388:	f3 94       	inc	r15
    138a:	03 5f       	subi	r16, 0xF3	; 243
    138c:	1f 4f       	sbci	r17, 0xFF	; 255
    138e:	8a e0       	ldi	r24, 0x0A	; 10
    1390:	f8 12       	cpse	r15, r24
    1392:	f0 cf       	rjmp	.-32     	; 0x1374 <game_frame()+0xc8>
    1394:	20 e0       	ldi	r18, 0x00	; 0
    1396:	47 e7       	ldi	r20, 0x77	; 119
    1398:	51 e0       	ldi	r21, 0x01	; 1
    139a:	6a 2d       	mov	r22, r10
    139c:	79 2d       	mov	r23, r9
    139e:	c6 01       	movw	r24, r12
    13a0:	0e 94 4e 1d 	call	0x3a9c	; 0x3a9c <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    13a4:	8c e0       	ldi	r24, 0x0C	; 12
    13a6:	c8 2e       	mov	r12, r24
    13a8:	d1 2c       	mov	r13, r1
    13aa:	10 e0       	ldi	r17, 0x00	; 0
    13ac:	09 e0       	ldi	r16, 0x09	; 9
    13ae:	61 2f       	mov	r22, r17
    13b0:	61 70       	andi	r22, 0x01	; 1
    13b2:	60 9f       	mul	r22, r16
    13b4:	b0 01       	movw	r22, r0
    13b6:	11 24       	eor	r1, r1
    13b8:	6e 5e       	subi	r22, 0xEE	; 238
    13ba:	7f 4f       	sbci	r23, 0xFF	; 255
    13bc:	20 e0       	ldi	r18, 0x00	; 0
    13be:	47 e7       	ldi	r20, 0x77	; 119
    13c0:	51 e0       	ldi	r21, 0x01	; 1
    13c2:	c6 01       	movw	r24, r12
    13c4:	0e 94 4e 1d 	call	0x3a9c	; 0x3a9c <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    13c8:	1f 5f       	subi	r17, 0xFF	; 255
    13ca:	8c e1       	ldi	r24, 0x1C	; 28
    13cc:	c8 0e       	add	r12, r24
    13ce:	d1 1c       	adc	r13, r1
    13d0:	14 30       	cpi	r17, 0x04	; 4
    13d2:	69 f7       	brne	.-38     	; 0x13ae <game_frame()+0x102>
    13d4:	70 e0       	ldi	r23, 0x00	; 0
    13d6:	60 e0       	ldi	r22, 0x00	; 0
    13d8:	90 e0       	ldi	r25, 0x00	; 0
    13da:	80 e0       	ldi	r24, 0x00	; 0
    13dc:	0e 94 9c 19 	call	0x3338	; 0x3338 <Arduboy2::setCursor(int, int)>
    13e0:	60 e7       	ldi	r22, 0x70	; 112
    13e2:	71 e0       	ldi	r23, 0x01	; 1
    13e4:	88 e2       	ldi	r24, 0x28	; 40
    13e6:	91 e0       	ldi	r25, 0x01	; 1
    13e8:	0e 94 c9 1f 	call	0x3f92	; 0x3f92 <Print::print(__FlashStringHelper const*)>
    13ec:	4a e0       	ldi	r20, 0x0A	; 10
    13ee:	50 e0       	ldi	r21, 0x00	; 0
    13f0:	6b 2d       	mov	r22, r11
    13f2:	88 e2       	ldi	r24, 0x28	; 40
    13f4:	91 e0       	ldi	r25, 0x01	; 1
    13f6:	0e 94 b4 20 	call	0x4168	; 0x4168 <Print::print(unsigned char, int)>
    13fa:	0e 94 d1 17 	call	0x2fa2	; 0x2fa2 <Arduboy2Base::display()>
    13fe:	98 95       	break
    1400:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    1404:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1408:	c3 97       	sbiw	r24, 0x33	; 51
    140a:	a1 f0       	breq	.+40     	; 0x1434 <game_frame()+0x188>
    140c:	90 e0       	ldi	r25, 0x00	; 0
    140e:	89 2f       	mov	r24, r25
    1410:	2c 96       	adiw	r28, 0x0c	; 12
    1412:	0f b6       	in	r0, 0x3f	; 63
    1414:	f8 94       	cli
    1416:	de bf       	out	0x3e, r29	; 62
    1418:	0f be       	out	0x3f, r0	; 63
    141a:	cd bf       	out	0x3d, r28	; 61
    141c:	df 91       	pop	r29
    141e:	cf 91       	pop	r28
    1420:	1f 91       	pop	r17
    1422:	0f 91       	pop	r16
    1424:	ff 90       	pop	r15
    1426:	ef 90       	pop	r14
    1428:	df 90       	pop	r13
    142a:	cf 90       	pop	r12
    142c:	bf 90       	pop	r11
    142e:	af 90       	pop	r10
    1430:	9f 90       	pop	r9
    1432:	08 95       	ret
    1434:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <(anonymous namespace)::points>
    1438:	83 30       	cpi	r24, 0x03	; 3
    143a:	41 f7       	brne	.-48     	; 0x140c <game_frame()+0x160>
    143c:	68 e2       	ldi	r22, 0x28	; 40
    143e:	83 e3       	ldi	r24, 0x33	; 51
    1440:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1444:	91 e0       	ldi	r25, 0x01	; 1
    1446:	81 11       	cpse	r24, r1
    1448:	e2 cf       	rjmp	.-60     	; 0x140e <game_frame()+0x162>
    144a:	e0 cf       	rjmp	.-64     	; 0x140c <game_frame()+0x160>

0000144c <framebuffer_fill()>:
    144c:	cf 93       	push	r28
    144e:	df 93       	push	r29
    1450:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1454:	98 95       	break
    1456:	81 e0       	ldi	r24, 0x01	; 1
    1458:	0e 94 d3 13 	call	0x27a6	; 0x27a6 <Arduboy2Base::fillScreen(unsigned char)>
    145c:	98 95       	break
    145e:	d0 e0       	ldi	r29, 0x00	; 0
    1460:	c0 e0       	ldi	r28, 0x00	; 0
    1462:	05 c0       	rjmp	.+10     	; 0x146e <framebuffer_fill()+0x22>
    1464:	21 96       	adiw	r28, 0x01	; 1
    1466:	c1 15       	cp	r28, r1
    1468:	f4 e0       	ldi	r31, 0x04	; 4
    146a:	df 07       	cpc	r29, r31
    146c:	61 f0       	breq	.+24     	; 0x1486 <framebuffer_fill()+0x3a>
    146e:	0e 94 db 17 	call	0x2fb6	; 0x2fb6 <Arduboy2Base::getBuffer()>
    1472:	8c 0f       	add	r24, r28
    1474:	9d 1f       	adc	r25, r29
    1476:	fc 01       	movw	r30, r24
    1478:	80 81       	ld	r24, Z
    147a:	8f 3f       	cpi	r24, 0xFF	; 255
    147c:	99 f3       	breq	.-26     	; 0x1464 <framebuffer_fill()+0x18>
    147e:	80 e0       	ldi	r24, 0x00	; 0
    1480:	df 91       	pop	r29
    1482:	cf 91       	pop	r28
    1484:	08 95       	ret
    1486:	81 e0       	ldi	r24, 0x01	; 1
    1488:	df 91       	pop	r29
    148a:	cf 91       	pop	r28
    148c:	08 95       	ret

0000148e <outline_triangles()>:
    148e:	cf 92       	push	r12
    1490:	ef 92       	push	r14
    1492:	ff 92       	push	r15
    1494:	0f 93       	push	r16
    1496:	1f 93       	push	r17
    1498:	cf 93       	push	r28
    149a:	df 93       	push	r29
    149c:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    14a0:	98 95       	break
    14a2:	d0 e0       	ldi	r29, 0x00	; 0
    14a4:	c0 e0       	ldi	r28, 0x00	; 0
    14a6:	4c 2f       	mov	r20, r28
    14a8:	43 70       	andi	r20, 0x03	; 3
    14aa:	20 e2       	ldi	r18, 0x20	; 32
    14ac:	42 9f       	mul	r20, r18
    14ae:	c0 01       	movw	r24, r0
    14b0:	11 24       	eor	r1, r1
    14b2:	9e 01       	movw	r18, r28
    14b4:	35 95       	asr	r19
    14b6:	27 95       	ror	r18
    14b8:	35 95       	asr	r19
    14ba:	27 95       	ror	r18
    14bc:	b9 01       	movw	r22, r18
    14be:	66 0f       	add	r22, r22
    14c0:	77 1f       	adc	r23, r23
    14c2:	62 95       	swap	r22
    14c4:	72 95       	swap	r23
    14c6:	70 7f       	andi	r23, 0xF0	; 240
    14c8:	76 27       	eor	r23, r22
    14ca:	60 7f       	andi	r22, 0xF0	; 240
    14cc:	76 27       	eor	r23, r22
    14ce:	22 0f       	add	r18, r18
    14d0:	22 0f       	add	r18, r18
    14d2:	f3 e1       	ldi	r31, 0x13	; 19
    14d4:	ef 2e       	mov	r14, r31
    14d6:	e2 0e       	add	r14, r18
    14d8:	e6 0e       	add	r14, r22
    14da:	f7 2e       	mov	r15, r23
    14dc:	f1 1c       	adc	r15, r1
    14de:	24 e0       	ldi	r18, 0x04	; 4
    14e0:	e2 0e       	add	r14, r18
    14e2:	f1 1c       	adc	r15, r1
    14e4:	8c 01       	movw	r16, r24
    14e6:	03 5f       	subi	r16, 0xF3	; 243
    14e8:	1f 4f       	sbci	r17, 0xFF	; 255
    14ea:	9b 01       	movw	r18, r22
    14ec:	2a 5f       	subi	r18, 0xFA	; 250
    14ee:	3f 4f       	sbci	r19, 0xFF	; 255
    14f0:	46 5f       	subi	r20, 0xF6	; 246
    14f2:	44 0f       	add	r20, r20
    14f4:	48 0f       	add	r20, r24
    14f6:	59 2f       	mov	r21, r25
    14f8:	51 1d       	adc	r21, r1
    14fa:	6c 5f       	subi	r22, 0xFC	; 252
    14fc:	7f 4f       	sbci	r23, 0xFF	; 255
    14fe:	cc 24       	eor	r12, r12
    1500:	c3 94       	inc	r12
    1502:	04 96       	adiw	r24, 0x04	; 4
    1504:	0e 94 b5 14 	call	0x296a	; 0x296a <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>
    1508:	21 96       	adiw	r28, 0x01	; 1
    150a:	c8 30       	cpi	r28, 0x08	; 8
    150c:	d1 05       	cpc	r29, r1
    150e:	59 f6       	brne	.-106    	; 0x14a6 <outline_triangles()+0x18>
    1510:	98 95       	break
    1512:	10 e0       	ldi	r17, 0x00	; 0
    1514:	00 e0       	ldi	r16, 0x00	; 0
    1516:	d0 2f       	mov	r29, r16
    1518:	d3 70       	andi	r29, 0x03	; 3
    151a:	d2 95       	swap	r29
    151c:	dd 0f       	add	r29, r29
    151e:	d0 7e       	andi	r29, 0xE0	; 224
    1520:	b8 01       	movw	r22, r16
    1522:	75 95       	asr	r23
    1524:	67 95       	ror	r22
    1526:	75 95       	asr	r23
    1528:	67 95       	ror	r22
    152a:	c6 2f       	mov	r28, r22
    152c:	c2 95       	swap	r28
    152e:	cc 0f       	add	r28, r28
    1530:	c0 7e       	andi	r28, 0xE0	; 224
    1532:	64 e0       	ldi	r22, 0x04	; 4
    1534:	6c 0f       	add	r22, r28
    1536:	84 e0       	ldi	r24, 0x04	; 4
    1538:	8d 0f       	add	r24, r29
    153a:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    153e:	88 23       	and	r24, r24
    1540:	e1 f0       	breq	.+56     	; 0x157a <outline_triangles()+0xec>
    1542:	6c 2f       	mov	r22, r28
    1544:	8d 2f       	mov	r24, r29
    1546:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    154a:	81 11       	cpse	r24, r1
    154c:	16 c0       	rjmp	.+44     	; 0x157a <outline_triangles()+0xec>
    154e:	6f e0       	ldi	r22, 0x0F	; 15
    1550:	6c 0f       	add	r22, r28
    1552:	8f e0       	ldi	r24, 0x0F	; 15
    1554:	8d 0f       	add	r24, r29
    1556:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    155a:	81 11       	cpse	r24, r1
    155c:	0e c0       	rjmp	.+28     	; 0x157a <outline_triangles()+0xec>
    155e:	0f 5f       	subi	r16, 0xFF	; 255
    1560:	1f 4f       	sbci	r17, 0xFF	; 255
    1562:	08 30       	cpi	r16, 0x08	; 8
    1564:	11 05       	cpc	r17, r1
    1566:	b9 f6       	brne	.-82     	; 0x1516 <outline_triangles()+0x88>
    1568:	81 e0       	ldi	r24, 0x01	; 1
    156a:	df 91       	pop	r29
    156c:	cf 91       	pop	r28
    156e:	1f 91       	pop	r17
    1570:	0f 91       	pop	r16
    1572:	ff 90       	pop	r15
    1574:	ef 90       	pop	r14
    1576:	cf 90       	pop	r12
    1578:	08 95       	ret
    157a:	80 e0       	ldi	r24, 0x00	; 0
    157c:	df 91       	pop	r29
    157e:	cf 91       	pop	r28
    1580:	1f 91       	pop	r17
    1582:	0f 91       	pop	r16
    1584:	ff 90       	pop	r15
    1586:	ef 90       	pop	r14
    1588:	cf 90       	pop	r12
    158a:	08 95       	ret

0000158c <filled_triangles()>:
    158c:	cf 92       	push	r12
    158e:	ef 92       	push	r14
    1590:	ff 92       	push	r15
    1592:	0f 93       	push	r16
    1594:	1f 93       	push	r17
    1596:	cf 93       	push	r28
    1598:	df 93       	push	r29
    159a:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    159e:	98 95       	break
    15a0:	d0 e0       	ldi	r29, 0x00	; 0
    15a2:	c0 e0       	ldi	r28, 0x00	; 0
    15a4:	4c 2f       	mov	r20, r28
    15a6:	43 70       	andi	r20, 0x03	; 3
    15a8:	20 e2       	ldi	r18, 0x20	; 32
    15aa:	42 9f       	mul	r20, r18
    15ac:	c0 01       	movw	r24, r0
    15ae:	11 24       	eor	r1, r1
    15b0:	9e 01       	movw	r18, r28
    15b2:	35 95       	asr	r19
    15b4:	27 95       	ror	r18
    15b6:	35 95       	asr	r19
    15b8:	27 95       	ror	r18
    15ba:	b9 01       	movw	r22, r18
    15bc:	66 0f       	add	r22, r22
    15be:	77 1f       	adc	r23, r23
    15c0:	62 95       	swap	r22
    15c2:	72 95       	swap	r23
    15c4:	70 7f       	andi	r23, 0xF0	; 240
    15c6:	76 27       	eor	r23, r22
    15c8:	60 7f       	andi	r22, 0xF0	; 240
    15ca:	76 27       	eor	r23, r22
    15cc:	22 0f       	add	r18, r18
    15ce:	22 0f       	add	r18, r18
    15d0:	f3 e1       	ldi	r31, 0x13	; 19
    15d2:	ef 2e       	mov	r14, r31
    15d4:	e2 0e       	add	r14, r18
    15d6:	e6 0e       	add	r14, r22
    15d8:	f7 2e       	mov	r15, r23
    15da:	f1 1c       	adc	r15, r1
    15dc:	24 e0       	ldi	r18, 0x04	; 4
    15de:	e2 0e       	add	r14, r18
    15e0:	f1 1c       	adc	r15, r1
    15e2:	8c 01       	movw	r16, r24
    15e4:	03 5f       	subi	r16, 0xF3	; 243
    15e6:	1f 4f       	sbci	r17, 0xFF	; 255
    15e8:	9b 01       	movw	r18, r22
    15ea:	2a 5f       	subi	r18, 0xFA	; 250
    15ec:	3f 4f       	sbci	r19, 0xFF	; 255
    15ee:	46 5f       	subi	r20, 0xF6	; 246
    15f0:	44 0f       	add	r20, r20
    15f2:	48 0f       	add	r20, r24
    15f4:	59 2f       	mov	r21, r25
    15f6:	51 1d       	adc	r21, r1
    15f8:	6c 5f       	subi	r22, 0xFC	; 252
    15fa:	7f 4f       	sbci	r23, 0xFF	; 255
    15fc:	cc 24       	eor	r12, r12
    15fe:	c3 94       	inc	r12
    1600:	04 96       	adiw	r24, 0x04	; 4
    1602:	0e 94 e8 14 	call	0x29d0	; 0x29d0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>
    1606:	21 96       	adiw	r28, 0x01	; 1
    1608:	c8 30       	cpi	r28, 0x08	; 8
    160a:	d1 05       	cpc	r29, r1
    160c:	59 f6       	brne	.-106    	; 0x15a4 <filled_triangles()+0x18>
    160e:	98 95       	break
    1610:	10 e0       	ldi	r17, 0x00	; 0
    1612:	00 e0       	ldi	r16, 0x00	; 0
    1614:	d0 2f       	mov	r29, r16
    1616:	d3 70       	andi	r29, 0x03	; 3
    1618:	d2 95       	swap	r29
    161a:	dd 0f       	add	r29, r29
    161c:	d0 7e       	andi	r29, 0xE0	; 224
    161e:	b8 01       	movw	r22, r16
    1620:	75 95       	asr	r23
    1622:	67 95       	ror	r22
    1624:	75 95       	asr	r23
    1626:	67 95       	ror	r22
    1628:	c6 2f       	mov	r28, r22
    162a:	c2 95       	swap	r28
    162c:	cc 0f       	add	r28, r28
    162e:	c0 7e       	andi	r28, 0xE0	; 224
    1630:	64 e0       	ldi	r22, 0x04	; 4
    1632:	6c 0f       	add	r22, r28
    1634:	84 e0       	ldi	r24, 0x04	; 4
    1636:	8d 0f       	add	r24, r29
    1638:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    163c:	88 23       	and	r24, r24
    163e:	e1 f0       	breq	.+56     	; 0x1678 <filled_triangles()+0xec>
    1640:	6c 2f       	mov	r22, r28
    1642:	8d 2f       	mov	r24, r29
    1644:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1648:	81 11       	cpse	r24, r1
    164a:	16 c0       	rjmp	.+44     	; 0x1678 <filled_triangles()+0xec>
    164c:	6f e0       	ldi	r22, 0x0F	; 15
    164e:	6c 0f       	add	r22, r28
    1650:	8f e0       	ldi	r24, 0x0F	; 15
    1652:	8d 0f       	add	r24, r29
    1654:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1658:	81 30       	cpi	r24, 0x01	; 1
    165a:	71 f4       	brne	.+28     	; 0x1678 <filled_triangles()+0xec>
    165c:	0f 5f       	subi	r16, 0xFF	; 255
    165e:	1f 4f       	sbci	r17, 0xFF	; 255
    1660:	08 30       	cpi	r16, 0x08	; 8
    1662:	11 05       	cpc	r17, r1
    1664:	b9 f6       	brne	.-82     	; 0x1614 <filled_triangles()+0x88>
    1666:	81 e0       	ldi	r24, 0x01	; 1
    1668:	df 91       	pop	r29
    166a:	cf 91       	pop	r28
    166c:	1f 91       	pop	r17
    166e:	0f 91       	pop	r16
    1670:	ff 90       	pop	r15
    1672:	ef 90       	pop	r14
    1674:	cf 90       	pop	r12
    1676:	08 95       	ret
    1678:	80 e0       	ldi	r24, 0x00	; 0
    167a:	df 91       	pop	r29
    167c:	cf 91       	pop	r28
    167e:	1f 91       	pop	r17
    1680:	0f 91       	pop	r16
    1682:	ff 90       	pop	r15
    1684:	ef 90       	pop	r14
    1686:	cf 90       	pop	r12
    1688:	08 95       	ret

0000168a <outline_circles()>:
    168a:	ef 92       	push	r14
    168c:	ff 92       	push	r15
    168e:	0f 93       	push	r16
    1690:	1f 93       	push	r17
    1692:	cf 93       	push	r28
    1694:	df 93       	push	r29
    1696:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    169a:	98 95       	break
    169c:	15 e0       	ldi	r17, 0x05	; 5
    169e:	d0 e0       	ldi	r29, 0x00	; 0
    16a0:	c0 e0       	ldi	r28, 0x00	; 0
    16a2:	be 01       	movw	r22, r28
    16a4:	75 95       	asr	r23
    16a6:	67 95       	ror	r22
    16a8:	75 95       	asr	r23
    16aa:	67 95       	ror	r22
    16ac:	66 0f       	add	r22, r22
    16ae:	77 1f       	adc	r23, r23
    16b0:	62 95       	swap	r22
    16b2:	72 95       	swap	r23
    16b4:	70 7f       	andi	r23, 0xF0	; 240
    16b6:	76 27       	eor	r23, r22
    16b8:	60 7f       	andi	r22, 0xF0	; 240
    16ba:	76 27       	eor	r23, r22
    16bc:	61 5f       	subi	r22, 0xF1	; 241
    16be:	7f 4f       	sbci	r23, 0xFF	; 255
    16c0:	8c 2f       	mov	r24, r28
    16c2:	83 70       	andi	r24, 0x03	; 3
    16c4:	20 e2       	ldi	r18, 0x20	; 32
    16c6:	82 9f       	mul	r24, r18
    16c8:	c0 01       	movw	r24, r0
    16ca:	11 24       	eor	r1, r1
    16cc:	21 e0       	ldi	r18, 0x01	; 1
    16ce:	41 2f       	mov	r20, r17
    16d0:	0f 96       	adiw	r24, 0x0f	; 15
    16d2:	0e 94 e9 0e 	call	0x1dd2	; 0x1dd2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
    16d6:	21 96       	adiw	r28, 0x01	; 1
    16d8:	1f 5f       	subi	r17, 0xFF	; 255
    16da:	c8 30       	cpi	r28, 0x08	; 8
    16dc:	d1 05       	cpc	r29, r1
    16de:	09 f7       	brne	.-62     	; 0x16a2 <outline_circles()+0x18>
    16e0:	98 95       	break
    16e2:	2a e0       	ldi	r18, 0x0A	; 10
    16e4:	f2 2e       	mov	r15, r18
    16e6:	10 e0       	ldi	r17, 0x00	; 0
    16e8:	00 e0       	ldi	r16, 0x00	; 0
    16ea:	d0 2f       	mov	r29, r16
    16ec:	d3 70       	andi	r29, 0x03	; 3
    16ee:	d2 95       	swap	r29
    16f0:	dd 0f       	add	r29, r29
    16f2:	d0 7e       	andi	r29, 0xE0	; 224
    16f4:	b8 01       	movw	r22, r16
    16f6:	75 95       	asr	r23
    16f8:	67 95       	ror	r22
    16fa:	75 95       	asr	r23
    16fc:	67 95       	ror	r22
    16fe:	c6 2f       	mov	r28, r22
    1700:	c2 95       	swap	r28
    1702:	cc 0f       	add	r28, r28
    1704:	c0 7e       	andi	r28, 0xE0	; 224
    1706:	9f e0       	ldi	r25, 0x0F	; 15
    1708:	e9 2e       	mov	r14, r25
    170a:	ed 0e       	add	r14, r29
    170c:	6c 2f       	mov	r22, r28
    170e:	6f 0d       	add	r22, r15
    1710:	8e 2d       	mov	r24, r14
    1712:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1716:	88 23       	and	r24, r24
    1718:	d9 f0       	breq	.+54     	; 0x1750 <outline_circles()+0xc6>
    171a:	6c 2f       	mov	r22, r28
    171c:	8d 2f       	mov	r24, r29
    171e:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1722:	81 11       	cpse	r24, r1
    1724:	15 c0       	rjmp	.+42     	; 0x1750 <outline_circles()+0xc6>
    1726:	6f e0       	ldi	r22, 0x0F	; 15
    1728:	6c 0f       	add	r22, r28
    172a:	8e 2d       	mov	r24, r14
    172c:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1730:	81 11       	cpse	r24, r1
    1732:	0e c0       	rjmp	.+28     	; 0x1750 <outline_circles()+0xc6>
    1734:	0f 5f       	subi	r16, 0xFF	; 255
    1736:	1f 4f       	sbci	r17, 0xFF	; 255
    1738:	fa 94       	dec	r15
    173a:	08 30       	cpi	r16, 0x08	; 8
    173c:	11 05       	cpc	r17, r1
    173e:	a9 f6       	brne	.-86     	; 0x16ea <outline_circles()+0x60>
    1740:	81 e0       	ldi	r24, 0x01	; 1
    1742:	df 91       	pop	r29
    1744:	cf 91       	pop	r28
    1746:	1f 91       	pop	r17
    1748:	0f 91       	pop	r16
    174a:	ff 90       	pop	r15
    174c:	ef 90       	pop	r14
    174e:	08 95       	ret
    1750:	80 e0       	ldi	r24, 0x00	; 0
    1752:	df 91       	pop	r29
    1754:	cf 91       	pop	r28
    1756:	1f 91       	pop	r17
    1758:	0f 91       	pop	r16
    175a:	ff 90       	pop	r15
    175c:	ef 90       	pop	r14
    175e:	08 95       	ret

00001760 <filled_circles()>:
    1760:	ef 92       	push	r14
    1762:	ff 92       	push	r15
    1764:	0f 93       	push	r16
    1766:	1f 93       	push	r17
    1768:	cf 93       	push	r28
    176a:	df 93       	push	r29
    176c:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1770:	98 95       	break
    1772:	15 e0       	ldi	r17, 0x05	; 5
    1774:	d0 e0       	ldi	r29, 0x00	; 0
    1776:	c0 e0       	ldi	r28, 0x00	; 0
    1778:	be 01       	movw	r22, r28
    177a:	75 95       	asr	r23
    177c:	67 95       	ror	r22
    177e:	75 95       	asr	r23
    1780:	67 95       	ror	r22
    1782:	66 0f       	add	r22, r22
    1784:	77 1f       	adc	r23, r23
    1786:	62 95       	swap	r22
    1788:	72 95       	swap	r23
    178a:	70 7f       	andi	r23, 0xF0	; 240
    178c:	76 27       	eor	r23, r22
    178e:	60 7f       	andi	r22, 0xF0	; 240
    1790:	76 27       	eor	r23, r22
    1792:	61 5f       	subi	r22, 0xF1	; 241
    1794:	7f 4f       	sbci	r23, 0xFF	; 255
    1796:	8c 2f       	mov	r24, r28
    1798:	83 70       	andi	r24, 0x03	; 3
    179a:	20 e2       	ldi	r18, 0x20	; 32
    179c:	82 9f       	mul	r24, r18
    179e:	c0 01       	movw	r24, r0
    17a0:	11 24       	eor	r1, r1
    17a2:	21 e0       	ldi	r18, 0x01	; 1
    17a4:	41 2f       	mov	r20, r17
    17a6:	0f 96       	adiw	r24, 0x0f	; 15
    17a8:	0e 94 51 13 	call	0x26a2	; 0x26a2 <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    17ac:	21 96       	adiw	r28, 0x01	; 1
    17ae:	1f 5f       	subi	r17, 0xFF	; 255
    17b0:	c8 30       	cpi	r28, 0x08	; 8
    17b2:	d1 05       	cpc	r29, r1
    17b4:	09 f7       	brne	.-62     	; 0x1778 <filled_circles()+0x18>
    17b6:	98 95       	break
    17b8:	2a e0       	ldi	r18, 0x0A	; 10
    17ba:	f2 2e       	mov	r15, r18
    17bc:	10 e0       	ldi	r17, 0x00	; 0
    17be:	00 e0       	ldi	r16, 0x00	; 0
    17c0:	d0 2f       	mov	r29, r16
    17c2:	d3 70       	andi	r29, 0x03	; 3
    17c4:	d2 95       	swap	r29
    17c6:	dd 0f       	add	r29, r29
    17c8:	d0 7e       	andi	r29, 0xE0	; 224
    17ca:	b8 01       	movw	r22, r16
    17cc:	75 95       	asr	r23
    17ce:	67 95       	ror	r22
    17d0:	75 95       	asr	r23
    17d2:	67 95       	ror	r22
    17d4:	c6 2f       	mov	r28, r22
    17d6:	c2 95       	swap	r28
    17d8:	cc 0f       	add	r28, r28
    17da:	c0 7e       	andi	r28, 0xE0	; 224
    17dc:	9f e0       	ldi	r25, 0x0F	; 15
    17de:	e9 2e       	mov	r14, r25
    17e0:	ed 0e       	add	r14, r29
    17e2:	6c 2f       	mov	r22, r28
    17e4:	6f 0d       	add	r22, r15
    17e6:	8e 2d       	mov	r24, r14
    17e8:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    17ec:	88 23       	and	r24, r24
    17ee:	d9 f0       	breq	.+54     	; 0x1826 <filled_circles()+0xc6>
    17f0:	6c 2f       	mov	r22, r28
    17f2:	8d 2f       	mov	r24, r29
    17f4:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    17f8:	81 11       	cpse	r24, r1
    17fa:	15 c0       	rjmp	.+42     	; 0x1826 <filled_circles()+0xc6>
    17fc:	6f e0       	ldi	r22, 0x0F	; 15
    17fe:	6c 0f       	add	r22, r28
    1800:	8e 2d       	mov	r24, r14
    1802:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1806:	81 30       	cpi	r24, 0x01	; 1
    1808:	71 f4       	brne	.+28     	; 0x1826 <filled_circles()+0xc6>
    180a:	0f 5f       	subi	r16, 0xFF	; 255
    180c:	1f 4f       	sbci	r17, 0xFF	; 255
    180e:	fa 94       	dec	r15
    1810:	08 30       	cpi	r16, 0x08	; 8
    1812:	11 05       	cpc	r17, r1
    1814:	a9 f6       	brne	.-86     	; 0x17c0 <filled_circles()+0x60>
    1816:	81 e0       	ldi	r24, 0x01	; 1
    1818:	df 91       	pop	r29
    181a:	cf 91       	pop	r28
    181c:	1f 91       	pop	r17
    181e:	0f 91       	pop	r16
    1820:	ff 90       	pop	r15
    1822:	ef 90       	pop	r14
    1824:	08 95       	ret
    1826:	80 e0       	ldi	r24, 0x00	; 0
    1828:	df 91       	pop	r29
    182a:	cf 91       	pop	r28
    182c:	1f 91       	pop	r17
    182e:	0f 91       	pop	r16
    1830:	ff 90       	pop	r15
    1832:	ef 90       	pop	r14
    1834:	08 95       	ret

00001836 <outline_rounded_rectangles()>:
    1836:	ef 92       	push	r14
    1838:	ff 92       	push	r15
    183a:	0f 93       	push	r16
    183c:	1f 93       	push	r17
    183e:	cf 93       	push	r28
    1840:	df 93       	push	r29
    1842:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1846:	98 95       	break
    1848:	d0 e0       	ldi	r29, 0x00	; 0
    184a:	c0 e0       	ldi	r28, 0x00	; 0
    184c:	8c 2f       	mov	r24, r28
    184e:	83 70       	andi	r24, 0x03	; 3
    1850:	be 01       	movw	r22, r28
    1852:	75 95       	asr	r23
    1854:	67 95       	ror	r22
    1856:	75 95       	asr	r23
    1858:	67 95       	ror	r22
    185a:	03 e0       	ldi	r16, 0x03	; 3
    185c:	08 0f       	add	r16, r24
    185e:	26 2f       	mov	r18, r22
    1860:	22 0f       	add	r18, r18
    1862:	22 0f       	add	r18, r18
    1864:	2d 5e       	subi	r18, 0xED	; 237
    1866:	4a e0       	ldi	r20, 0x0A	; 10
    1868:	48 0f       	add	r20, r24
    186a:	44 0f       	add	r20, r20
    186c:	66 0f       	add	r22, r22
    186e:	77 1f       	adc	r23, r23
    1870:	62 95       	swap	r22
    1872:	72 95       	swap	r23
    1874:	70 7f       	andi	r23, 0xF0	; 240
    1876:	76 27       	eor	r23, r22
    1878:	60 7f       	andi	r22, 0xF0	; 240
    187a:	76 27       	eor	r23, r22
    187c:	6c 5f       	subi	r22, 0xFC	; 252
    187e:	7f 4f       	sbci	r23, 0xFF	; 255
    1880:	30 e2       	ldi	r19, 0x20	; 32
    1882:	83 9f       	mul	r24, r19
    1884:	c0 01       	movw	r24, r0
    1886:	11 24       	eor	r1, r1
    1888:	ee 24       	eor	r14, r14
    188a:	e3 94       	inc	r14
    188c:	03 96       	adiw	r24, 0x03	; 3
    188e:	0e 94 df 13 	call	0x27be	; 0x27be <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1892:	21 96       	adiw	r28, 0x01	; 1
    1894:	c8 30       	cpi	r28, 0x08	; 8
    1896:	d1 05       	cpc	r29, r1
    1898:	c9 f6       	brne	.-78     	; 0x184c <outline_rounded_rectangles()+0x16>
    189a:	98 95       	break
    189c:	10 e0       	ldi	r17, 0x00	; 0
    189e:	00 e0       	ldi	r16, 0x00	; 0
    18a0:	d0 2f       	mov	r29, r16
    18a2:	d3 70       	andi	r29, 0x03	; 3
    18a4:	d2 95       	swap	r29
    18a6:	dd 0f       	add	r29, r29
    18a8:	d0 7e       	andi	r29, 0xE0	; 224
    18aa:	b8 01       	movw	r22, r16
    18ac:	75 95       	asr	r23
    18ae:	67 95       	ror	r22
    18b0:	75 95       	asr	r23
    18b2:	67 95       	ror	r22
    18b4:	c6 2f       	mov	r28, r22
    18b6:	c2 95       	swap	r28
    18b8:	cc 0f       	add	r28, r28
    18ba:	c0 7e       	andi	r28, 0xE0	; 224
    18bc:	9f e0       	ldi	r25, 0x0F	; 15
    18be:	f9 2e       	mov	r15, r25
    18c0:	fd 0e       	add	r15, r29
    18c2:	64 e0       	ldi	r22, 0x04	; 4
    18c4:	6c 0f       	add	r22, r28
    18c6:	8f 2d       	mov	r24, r15
    18c8:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18cc:	88 23       	and	r24, r24
    18ce:	d1 f0       	breq	.+52     	; 0x1904 <outline_rounded_rectangles()+0xce>
    18d0:	6c 2f       	mov	r22, r28
    18d2:	8d 2f       	mov	r24, r29
    18d4:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18d8:	81 11       	cpse	r24, r1
    18da:	14 c0       	rjmp	.+40     	; 0x1904 <outline_rounded_rectangles()+0xce>
    18dc:	6f e0       	ldi	r22, 0x0F	; 15
    18de:	6c 0f       	add	r22, r28
    18e0:	8f 2d       	mov	r24, r15
    18e2:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18e6:	81 11       	cpse	r24, r1
    18e8:	0d c0       	rjmp	.+26     	; 0x1904 <outline_rounded_rectangles()+0xce>
    18ea:	0f 5f       	subi	r16, 0xFF	; 255
    18ec:	1f 4f       	sbci	r17, 0xFF	; 255
    18ee:	08 30       	cpi	r16, 0x08	; 8
    18f0:	11 05       	cpc	r17, r1
    18f2:	b1 f6       	brne	.-84     	; 0x18a0 <outline_rounded_rectangles()+0x6a>
    18f4:	81 e0       	ldi	r24, 0x01	; 1
    18f6:	df 91       	pop	r29
    18f8:	cf 91       	pop	r28
    18fa:	1f 91       	pop	r17
    18fc:	0f 91       	pop	r16
    18fe:	ff 90       	pop	r15
    1900:	ef 90       	pop	r14
    1902:	08 95       	ret
    1904:	80 e0       	ldi	r24, 0x00	; 0
    1906:	df 91       	pop	r29
    1908:	cf 91       	pop	r28
    190a:	1f 91       	pop	r17
    190c:	0f 91       	pop	r16
    190e:	ff 90       	pop	r15
    1910:	ef 90       	pop	r14
    1912:	08 95       	ret

00001914 <filled_rounded_rectangles()>:
    1914:	ef 92       	push	r14
    1916:	ff 92       	push	r15
    1918:	0f 93       	push	r16
    191a:	1f 93       	push	r17
    191c:	cf 93       	push	r28
    191e:	df 93       	push	r29
    1920:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1924:	98 95       	break
    1926:	d0 e0       	ldi	r29, 0x00	; 0
    1928:	c0 e0       	ldi	r28, 0x00	; 0
    192a:	8c 2f       	mov	r24, r28
    192c:	83 70       	andi	r24, 0x03	; 3
    192e:	be 01       	movw	r22, r28
    1930:	75 95       	asr	r23
    1932:	67 95       	ror	r22
    1934:	75 95       	asr	r23
    1936:	67 95       	ror	r22
    1938:	03 e0       	ldi	r16, 0x03	; 3
    193a:	08 0f       	add	r16, r24
    193c:	26 2f       	mov	r18, r22
    193e:	22 0f       	add	r18, r18
    1940:	22 0f       	add	r18, r18
    1942:	2d 5e       	subi	r18, 0xED	; 237
    1944:	4a e0       	ldi	r20, 0x0A	; 10
    1946:	48 0f       	add	r20, r24
    1948:	44 0f       	add	r20, r20
    194a:	66 0f       	add	r22, r22
    194c:	77 1f       	adc	r23, r23
    194e:	62 95       	swap	r22
    1950:	72 95       	swap	r23
    1952:	70 7f       	andi	r23, 0xF0	; 240
    1954:	76 27       	eor	r23, r22
    1956:	60 7f       	andi	r22, 0xF0	; 240
    1958:	76 27       	eor	r23, r22
    195a:	6c 5f       	subi	r22, 0xFC	; 252
    195c:	7f 4f       	sbci	r23, 0xFF	; 255
    195e:	30 e2       	ldi	r19, 0x20	; 32
    1960:	83 9f       	mul	r24, r19
    1962:	c0 01       	movw	r24, r0
    1964:	11 24       	eor	r1, r1
    1966:	ee 24       	eor	r14, r14
    1968:	e3 94       	inc	r14
    196a:	03 96       	adiw	r24, 0x03	; 3
    196c:	0e 94 58 14 	call	0x28b0	; 0x28b0 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1970:	21 96       	adiw	r28, 0x01	; 1
    1972:	c8 30       	cpi	r28, 0x08	; 8
    1974:	d1 05       	cpc	r29, r1
    1976:	c9 f6       	brne	.-78     	; 0x192a <filled_rounded_rectangles()+0x16>
    1978:	98 95       	break
    197a:	10 e0       	ldi	r17, 0x00	; 0
    197c:	00 e0       	ldi	r16, 0x00	; 0
    197e:	d0 2f       	mov	r29, r16
    1980:	d3 70       	andi	r29, 0x03	; 3
    1982:	d2 95       	swap	r29
    1984:	dd 0f       	add	r29, r29
    1986:	d0 7e       	andi	r29, 0xE0	; 224
    1988:	b8 01       	movw	r22, r16
    198a:	75 95       	asr	r23
    198c:	67 95       	ror	r22
    198e:	75 95       	asr	r23
    1990:	67 95       	ror	r22
    1992:	c6 2f       	mov	r28, r22
    1994:	c2 95       	swap	r28
    1996:	cc 0f       	add	r28, r28
    1998:	c0 7e       	andi	r28, 0xE0	; 224
    199a:	9f e0       	ldi	r25, 0x0F	; 15
    199c:	f9 2e       	mov	r15, r25
    199e:	fd 0e       	add	r15, r29
    19a0:	64 e0       	ldi	r22, 0x04	; 4
    19a2:	6c 0f       	add	r22, r28
    19a4:	8f 2d       	mov	r24, r15
    19a6:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19aa:	88 23       	and	r24, r24
    19ac:	d1 f0       	breq	.+52     	; 0x19e2 <filled_rounded_rectangles()+0xce>
    19ae:	6c 2f       	mov	r22, r28
    19b0:	8d 2f       	mov	r24, r29
    19b2:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19b6:	81 11       	cpse	r24, r1
    19b8:	14 c0       	rjmp	.+40     	; 0x19e2 <filled_rounded_rectangles()+0xce>
    19ba:	6f e0       	ldi	r22, 0x0F	; 15
    19bc:	6c 0f       	add	r22, r28
    19be:	8f 2d       	mov	r24, r15
    19c0:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19c4:	81 30       	cpi	r24, 0x01	; 1
    19c6:	69 f4       	brne	.+26     	; 0x19e2 <filled_rounded_rectangles()+0xce>
    19c8:	0f 5f       	subi	r16, 0xFF	; 255
    19ca:	1f 4f       	sbci	r17, 0xFF	; 255
    19cc:	08 30       	cpi	r16, 0x08	; 8
    19ce:	11 05       	cpc	r17, r1
    19d0:	b1 f6       	brne	.-84     	; 0x197e <filled_rounded_rectangles()+0x6a>
    19d2:	81 e0       	ldi	r24, 0x01	; 1
    19d4:	df 91       	pop	r29
    19d6:	cf 91       	pop	r28
    19d8:	1f 91       	pop	r17
    19da:	0f 91       	pop	r16
    19dc:	ff 90       	pop	r15
    19de:	ef 90       	pop	r14
    19e0:	08 95       	ret
    19e2:	80 e0       	ldi	r24, 0x00	; 0
    19e4:	df 91       	pop	r29
    19e6:	cf 91       	pop	r28
    19e8:	1f 91       	pop	r17
    19ea:	0f 91       	pop	r16
    19ec:	ff 90       	pop	r15
    19ee:	ef 90       	pop	r14
    19f0:	08 95       	ret

000019f2 <outline_rectangles()>:
    19f2:	ff 92       	push	r15
    19f4:	0f 93       	push	r16
    19f6:	1f 93       	push	r17
    19f8:	cf 93       	push	r28
    19fa:	df 93       	push	r29
    19fc:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1a00:	98 95       	break
    1a02:	d0 e0       	ldi	r29, 0x00	; 0
    1a04:	c0 e0       	ldi	r28, 0x00	; 0
    1a06:	8c 2f       	mov	r24, r28
    1a08:	83 70       	andi	r24, 0x03	; 3
    1a0a:	be 01       	movw	r22, r28
    1a0c:	75 95       	asr	r23
    1a0e:	67 95       	ror	r22
    1a10:	75 95       	asr	r23
    1a12:	67 95       	ror	r22
    1a14:	26 2f       	mov	r18, r22
    1a16:	22 0f       	add	r18, r18
    1a18:	22 0f       	add	r18, r18
    1a1a:	2d 5e       	subi	r18, 0xED	; 237
    1a1c:	4a e0       	ldi	r20, 0x0A	; 10
    1a1e:	48 0f       	add	r20, r24
    1a20:	44 0f       	add	r20, r20
    1a22:	66 0f       	add	r22, r22
    1a24:	77 1f       	adc	r23, r23
    1a26:	62 95       	swap	r22
    1a28:	72 95       	swap	r23
    1a2a:	70 7f       	andi	r23, 0xF0	; 240
    1a2c:	76 27       	eor	r23, r22
    1a2e:	60 7f       	andi	r22, 0xF0	; 240
    1a30:	76 27       	eor	r23, r22
    1a32:	6c 5f       	subi	r22, 0xFC	; 252
    1a34:	7f 4f       	sbci	r23, 0xFF	; 255
    1a36:	30 e2       	ldi	r19, 0x20	; 32
    1a38:	83 9f       	mul	r24, r19
    1a3a:	c0 01       	movw	r24, r0
    1a3c:	11 24       	eor	r1, r1
    1a3e:	01 e0       	ldi	r16, 0x01	; 1
    1a40:	03 96       	adiw	r24, 0x03	; 3
    1a42:	0e 94 74 13 	call	0x26e8	; 0x26e8 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
    1a46:	21 96       	adiw	r28, 0x01	; 1
    1a48:	c8 30       	cpi	r28, 0x08	; 8
    1a4a:	d1 05       	cpc	r29, r1
    1a4c:	e1 f6       	brne	.-72     	; 0x1a06 <outline_rectangles()+0x14>
    1a4e:	98 95       	break
    1a50:	10 e0       	ldi	r17, 0x00	; 0
    1a52:	00 e0       	ldi	r16, 0x00	; 0
    1a54:	d0 2f       	mov	r29, r16
    1a56:	d3 70       	andi	r29, 0x03	; 3
    1a58:	d2 95       	swap	r29
    1a5a:	dd 0f       	add	r29, r29
    1a5c:	d0 7e       	andi	r29, 0xE0	; 224
    1a5e:	b8 01       	movw	r22, r16
    1a60:	75 95       	asr	r23
    1a62:	67 95       	ror	r22
    1a64:	75 95       	asr	r23
    1a66:	67 95       	ror	r22
    1a68:	c6 2f       	mov	r28, r22
    1a6a:	c2 95       	swap	r28
    1a6c:	cc 0f       	add	r28, r28
    1a6e:	c0 7e       	andi	r28, 0xE0	; 224
    1a70:	9f e0       	ldi	r25, 0x0F	; 15
    1a72:	f9 2e       	mov	r15, r25
    1a74:	fd 0e       	add	r15, r29
    1a76:	64 e0       	ldi	r22, 0x04	; 4
    1a78:	6c 0f       	add	r22, r28
    1a7a:	8f 2d       	mov	r24, r15
    1a7c:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a80:	88 23       	and	r24, r24
    1a82:	c9 f0       	breq	.+50     	; 0x1ab6 <outline_rectangles()+0xc4>
    1a84:	6c 2f       	mov	r22, r28
    1a86:	8d 2f       	mov	r24, r29
    1a88:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a8c:	81 11       	cpse	r24, r1
    1a8e:	13 c0       	rjmp	.+38     	; 0x1ab6 <outline_rectangles()+0xc4>
    1a90:	6f e0       	ldi	r22, 0x0F	; 15
    1a92:	6c 0f       	add	r22, r28
    1a94:	8f 2d       	mov	r24, r15
    1a96:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a9a:	81 11       	cpse	r24, r1
    1a9c:	0c c0       	rjmp	.+24     	; 0x1ab6 <outline_rectangles()+0xc4>
    1a9e:	0f 5f       	subi	r16, 0xFF	; 255
    1aa0:	1f 4f       	sbci	r17, 0xFF	; 255
    1aa2:	08 30       	cpi	r16, 0x08	; 8
    1aa4:	11 05       	cpc	r17, r1
    1aa6:	b1 f6       	brne	.-84     	; 0x1a54 <outline_rectangles()+0x62>
    1aa8:	81 e0       	ldi	r24, 0x01	; 1
    1aaa:	df 91       	pop	r29
    1aac:	cf 91       	pop	r28
    1aae:	1f 91       	pop	r17
    1ab0:	0f 91       	pop	r16
    1ab2:	ff 90       	pop	r15
    1ab4:	08 95       	ret
    1ab6:	80 e0       	ldi	r24, 0x00	; 0
    1ab8:	df 91       	pop	r29
    1aba:	cf 91       	pop	r28
    1abc:	1f 91       	pop	r17
    1abe:	0f 91       	pop	r16
    1ac0:	ff 90       	pop	r15
    1ac2:	08 95       	ret

00001ac4 <filled_rectangles()>:
    1ac4:	ff 92       	push	r15
    1ac6:	0f 93       	push	r16
    1ac8:	1f 93       	push	r17
    1aca:	cf 93       	push	r28
    1acc:	df 93       	push	r29
    1ace:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1ad2:	98 95       	break
    1ad4:	d0 e0       	ldi	r29, 0x00	; 0
    1ad6:	c0 e0       	ldi	r28, 0x00	; 0
    1ad8:	8c 2f       	mov	r24, r28
    1ada:	83 70       	andi	r24, 0x03	; 3
    1adc:	be 01       	movw	r22, r28
    1ade:	75 95       	asr	r23
    1ae0:	67 95       	ror	r22
    1ae2:	75 95       	asr	r23
    1ae4:	67 95       	ror	r22
    1ae6:	26 2f       	mov	r18, r22
    1ae8:	22 0f       	add	r18, r18
    1aea:	22 0f       	add	r18, r18
    1aec:	2d 5e       	subi	r18, 0xED	; 237
    1aee:	4a e0       	ldi	r20, 0x0A	; 10
    1af0:	48 0f       	add	r20, r24
    1af2:	44 0f       	add	r20, r20
    1af4:	66 0f       	add	r22, r22
    1af6:	77 1f       	adc	r23, r23
    1af8:	62 95       	swap	r22
    1afa:	72 95       	swap	r23
    1afc:	70 7f       	andi	r23, 0xF0	; 240
    1afe:	76 27       	eor	r23, r22
    1b00:	60 7f       	andi	r22, 0xF0	; 240
    1b02:	76 27       	eor	r23, r22
    1b04:	6c 5f       	subi	r22, 0xFC	; 252
    1b06:	7f 4f       	sbci	r23, 0xFF	; 255
    1b08:	30 e2       	ldi	r19, 0x20	; 32
    1b0a:	83 9f       	mul	r24, r19
    1b0c:	c0 01       	movw	r24, r0
    1b0e:	11 24       	eor	r1, r1
    1b10:	01 e0       	ldi	r16, 0x01	; 1
    1b12:	03 96       	adiw	r24, 0x03	; 3
    1b14:	0e 94 af 13 	call	0x275e	; 0x275e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1b18:	21 96       	adiw	r28, 0x01	; 1
    1b1a:	c8 30       	cpi	r28, 0x08	; 8
    1b1c:	d1 05       	cpc	r29, r1
    1b1e:	e1 f6       	brne	.-72     	; 0x1ad8 <filled_rectangles()+0x14>
    1b20:	98 95       	break
    1b22:	10 e0       	ldi	r17, 0x00	; 0
    1b24:	00 e0       	ldi	r16, 0x00	; 0
    1b26:	d0 2f       	mov	r29, r16
    1b28:	d3 70       	andi	r29, 0x03	; 3
    1b2a:	d2 95       	swap	r29
    1b2c:	dd 0f       	add	r29, r29
    1b2e:	d0 7e       	andi	r29, 0xE0	; 224
    1b30:	b8 01       	movw	r22, r16
    1b32:	75 95       	asr	r23
    1b34:	67 95       	ror	r22
    1b36:	75 95       	asr	r23
    1b38:	67 95       	ror	r22
    1b3a:	c6 2f       	mov	r28, r22
    1b3c:	c2 95       	swap	r28
    1b3e:	cc 0f       	add	r28, r28
    1b40:	c0 7e       	andi	r28, 0xE0	; 224
    1b42:	9f e0       	ldi	r25, 0x0F	; 15
    1b44:	f9 2e       	mov	r15, r25
    1b46:	fd 0e       	add	r15, r29
    1b48:	64 e0       	ldi	r22, 0x04	; 4
    1b4a:	6c 0f       	add	r22, r28
    1b4c:	8f 2d       	mov	r24, r15
    1b4e:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b52:	88 23       	and	r24, r24
    1b54:	c9 f0       	breq	.+50     	; 0x1b88 <filled_rectangles()+0xc4>
    1b56:	6c 2f       	mov	r22, r28
    1b58:	8d 2f       	mov	r24, r29
    1b5a:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b5e:	81 11       	cpse	r24, r1
    1b60:	13 c0       	rjmp	.+38     	; 0x1b88 <filled_rectangles()+0xc4>
    1b62:	6f e0       	ldi	r22, 0x0F	; 15
    1b64:	6c 0f       	add	r22, r28
    1b66:	8f 2d       	mov	r24, r15
    1b68:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b6c:	81 30       	cpi	r24, 0x01	; 1
    1b6e:	61 f4       	brne	.+24     	; 0x1b88 <filled_rectangles()+0xc4>
    1b70:	0f 5f       	subi	r16, 0xFF	; 255
    1b72:	1f 4f       	sbci	r17, 0xFF	; 255
    1b74:	08 30       	cpi	r16, 0x08	; 8
    1b76:	11 05       	cpc	r17, r1
    1b78:	b1 f6       	brne	.-84     	; 0x1b26 <filled_rectangles()+0x62>
    1b7a:	81 e0       	ldi	r24, 0x01	; 1
    1b7c:	df 91       	pop	r29
    1b7e:	cf 91       	pop	r28
    1b80:	1f 91       	pop	r17
    1b82:	0f 91       	pop	r16
    1b84:	ff 90       	pop	r15
    1b86:	08 95       	ret
    1b88:	80 e0       	ldi	r24, 0x00	; 0
    1b8a:	df 91       	pop	r29
    1b8c:	cf 91       	pop	r28
    1b8e:	1f 91       	pop	r17
    1b90:	0f 91       	pop	r16
    1b92:	ff 90       	pop	r15
    1b94:	08 95       	ret

00001b96 <lines()>:
    1b96:	cf 92       	push	r12
    1b98:	df 92       	push	r13
    1b9a:	ef 92       	push	r14
    1b9c:	ff 92       	push	r15
    1b9e:	0f 93       	push	r16
    1ba0:	1f 93       	push	r17
    1ba2:	cf 93       	push	r28
    1ba4:	df 93       	push	r29
    1ba6:	0e 94 b8 19 	call	0x3370	; 0x3370 <Arduboy2::clear()>
    1baa:	98 95       	break
    1bac:	c4 e0       	ldi	r28, 0x04	; 4
    1bae:	d0 e0       	ldi	r29, 0x00	; 0
    1bb0:	01 e0       	ldi	r16, 0x01	; 1
    1bb2:	9e 01       	movw	r18, r28
    1bb4:	4c e1       	ldi	r20, 0x1C	; 28
    1bb6:	50 e0       	ldi	r21, 0x00	; 0
    1bb8:	be 01       	movw	r22, r28
    1bba:	83 e0       	ldi	r24, 0x03	; 3
    1bbc:	90 e0       	ldi	r25, 0x00	; 0
    1bbe:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1bc2:	6e 01       	movw	r12, r28
    1bc4:	8a e0       	ldi	r24, 0x0A	; 10
    1bc6:	c8 0e       	add	r12, r24
    1bc8:	d1 1c       	adc	r13, r1
    1bca:	7e 01       	movw	r14, r28
    1bcc:	82 e0       	ldi	r24, 0x02	; 2
    1bce:	e8 1a       	sub	r14, r24
    1bd0:	f1 08       	sbc	r15, r1
    1bd2:	96 01       	movw	r18, r12
    1bd4:	45 e2       	ldi	r20, 0x25	; 37
    1bd6:	50 e0       	ldi	r21, 0x00	; 0
    1bd8:	b7 01       	movw	r22, r14
    1bda:	85 e2       	ldi	r24, 0x25	; 37
    1bdc:	90 e0       	ldi	r25, 0x00	; 0
    1bde:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1be2:	9e 01       	movw	r18, r28
    1be4:	27 5f       	subi	r18, 0xF7	; 247
    1be6:	3f 4f       	sbci	r19, 0xFF	; 255
    1be8:	4c e5       	ldi	r20, 0x5C	; 92
    1bea:	50 e0       	ldi	r21, 0x00	; 0
    1bec:	b7 01       	movw	r22, r14
    1bee:	83 e4       	ldi	r24, 0x43	; 67
    1bf0:	90 e0       	ldi	r25, 0x00	; 0
    1bf2:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1bf6:	97 01       	movw	r18, r14
    1bf8:	43 e6       	ldi	r20, 0x63	; 99
    1bfa:	50 e0       	ldi	r21, 0x00	; 0
    1bfc:	b6 01       	movw	r22, r12
    1bfe:	88 e6       	ldi	r24, 0x68	; 104
    1c00:	90 e0       	ldi	r25, 0x00	; 0
    1c02:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1c06:	60 96       	adiw	r28, 0x10	; 16
    1c08:	c4 34       	cpi	r28, 0x44	; 68
    1c0a:	d1 05       	cpc	r29, r1
    1c0c:	89 f6       	brne	.-94     	; 0x1bb0 <lines()+0x1a>
    1c0e:	98 95       	break
    1c10:	c4 e0       	ldi	r28, 0x04	; 4
    1c12:	1c ef       	ldi	r17, 0xFC	; 252
    1c14:	1c 0f       	add	r17, r28
    1c16:	6c 2f       	mov	r22, r28
    1c18:	80 e1       	ldi	r24, 0x10	; 16
    1c1a:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c1e:	88 23       	and	r24, r24
    1c20:	b1 f1       	breq	.+108    	; 0x1c8e <lines()+0xf8>
    1c22:	64 e0       	ldi	r22, 0x04	; 4
    1c24:	6c 0f       	add	r22, r28
    1c26:	85 e2       	ldi	r24, 0x25	; 37
    1c28:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c2c:	88 23       	and	r24, r24
    1c2e:	79 f1       	breq	.+94     	; 0x1c8e <lines()+0xf8>
    1c30:	de ef       	ldi	r29, 0xFE	; 254
    1c32:	dc 0f       	add	r29, r28
    1c34:	6d 2f       	mov	r22, r29
    1c36:	83 e4       	ldi	r24, 0x43	; 67
    1c38:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c3c:	88 23       	and	r24, r24
    1c3e:	39 f1       	breq	.+78     	; 0x1c8e <lines()+0xf8>
    1c40:	69 e0       	ldi	r22, 0x09	; 9
    1c42:	6c 0f       	add	r22, r28
    1c44:	8c e5       	ldi	r24, 0x5C	; 92
    1c46:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c4a:	88 23       	and	r24, r24
    1c4c:	01 f1       	breq	.+64     	; 0x1c8e <lines()+0xf8>
    1c4e:	6d 2f       	mov	r22, r29
    1c50:	83 e6       	ldi	r24, 0x63	; 99
    1c52:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c56:	88 23       	and	r24, r24
    1c58:	d1 f0       	breq	.+52     	; 0x1c8e <lines()+0xf8>
    1c5a:	6a e0       	ldi	r22, 0x0A	; 10
    1c5c:	6c 0f       	add	r22, r28
    1c5e:	88 e6       	ldi	r24, 0x68	; 104
    1c60:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c64:	88 23       	and	r24, r24
    1c66:	99 f0       	breq	.+38     	; 0x1c8e <lines()+0xf8>
    1c68:	61 2f       	mov	r22, r17
    1c6a:	80 e4       	ldi	r24, 0x40	; 64
    1c6c:	0e 94 c8 0e 	call	0x1d90	; 0x1d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1c70:	81 11       	cpse	r24, r1
    1c72:	0d c0       	rjmp	.+26     	; 0x1c8e <lines()+0xf8>
    1c74:	c0 5f       	subi	r28, 0xF0	; 240
    1c76:	c4 34       	cpi	r28, 0x44	; 68
    1c78:	61 f6       	brne	.-104    	; 0x1c12 <lines()+0x7c>
    1c7a:	81 e0       	ldi	r24, 0x01	; 1
    1c7c:	df 91       	pop	r29
    1c7e:	cf 91       	pop	r28
    1c80:	1f 91       	pop	r17
    1c82:	0f 91       	pop	r16
    1c84:	ff 90       	pop	r15
    1c86:	ef 90       	pop	r14
    1c88:	df 90       	pop	r13
    1c8a:	cf 90       	pop	r12
    1c8c:	08 95       	ret
    1c8e:	80 e0       	ldi	r24, 0x00	; 0
    1c90:	f5 cf       	rjmp	.-22     	; 0x1c7c <lines()+0xe6>

00001c92 <Print::availableForWrite()>:
    1c92:	90 e0       	ldi	r25, 0x00	; 0
    1c94:	80 e0       	ldi	r24, 0x00	; 0
    1c96:	08 95       	ret

00001c98 <Print::flush()>:
    1c98:	08 95       	ret

00001c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>:
    1c9a:	90 e1       	ldi	r25, 0x10	; 16
    1c9c:	21 e0       	ldi	r18, 0x01	; 1
    1c9e:	61 fd       	sbrc	r22, 1
    1ca0:	24 e0       	ldi	r18, 0x04	; 4
    1ca2:	60 fd       	sbrc	r22, 0
    1ca4:	22 0f       	add	r18, r18
    1ca6:	62 fd       	sbrc	r22, 2
    1ca8:	22 95       	swap	r18
    1caa:	68 7f       	andi	r22, 0xF8	; 248
    1cac:	96 9f       	mul	r25, r22
    1cae:	d0 01       	movw	r26, r0
    1cb0:	11 24       	eor	r1, r1
    1cb2:	a8 0f       	add	r26, r24
    1cb4:	a6 5c       	subi	r26, 0xC6	; 198
    1cb6:	be 4f       	sbci	r27, 0xFE	; 254
    1cb8:	8c 91       	ld	r24, X
    1cba:	40 ff       	sbrs	r20, 0
    1cbc:	03 c0       	rjmp	.+6      	; 0x1cc4 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]+0x2a>
    1cbe:	82 2b       	or	r24, r18
    1cc0:	8c 93       	st	X, r24
    1cc2:	08 95       	ret
    1cc4:	20 95       	com	r18
    1cc6:	82 23       	and	r24, r18
    1cc8:	8c 93       	st	X, r24
    1cca:	08 95       	ret

00001ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>:
    1ccc:	48 0f       	add	r20, r24
    1cce:	59 2f       	mov	r21, r25
    1cd0:	51 1d       	adc	r21, r1
    1cd2:	14 16       	cp	r1, r20
    1cd4:	15 06       	cpc	r1, r21
    1cd6:	0c f0       	brlt	.+2      	; 0x1cda <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xe>
    1cd8:	4e c0       	rjmp	.+156    	; 0x1d76 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1cda:	80 38       	cpi	r24, 0x80	; 128
    1cdc:	91 05       	cpc	r25, r1
    1cde:	0c f0       	brlt	.+2      	; 0x1ce2 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x16>
    1ce0:	4a c0       	rjmp	.+148    	; 0x1d76 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1ce2:	97 ff       	sbrs	r25, 7
    1ce4:	02 c0       	rjmp	.+4      	; 0x1cea <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x1e>
    1ce6:	90 e0       	ldi	r25, 0x00	; 0
    1ce8:	80 e0       	ldi	r24, 0x00	; 0
    1cea:	41 38       	cpi	r20, 0x81	; 129
    1cec:	51 05       	cpc	r21, r1
    1cee:	0c f0       	brlt	.+2      	; 0x1cf2 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>
    1cf0:	43 c0       	rjmp	.+134    	; 0x1d78 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xac>
    1cf2:	48 1b       	sub	r20, r24
    1cf4:	fb 01       	movw	r30, r22
    1cf6:	77 fd       	sbrc	r23, 7
    1cf8:	37 96       	adiw	r30, 0x07	; 7
    1cfa:	f5 95       	asr	r31
    1cfc:	e7 95       	ror	r30
    1cfe:	f5 95       	asr	r31
    1d00:	e7 95       	ror	r30
    1d02:	f5 95       	asr	r31
    1d04:	e7 95       	ror	r30
    1d06:	f6 95       	lsr	r31
    1d08:	fe 2f       	mov	r31, r30
    1d0a:	ee 27       	eor	r30, r30
    1d0c:	f7 95       	ror	r31
    1d0e:	e7 95       	ror	r30
    1d10:	e8 0f       	add	r30, r24
    1d12:	f9 1f       	adc	r31, r25
    1d14:	e6 5c       	subi	r30, 0xC6	; 198
    1d16:	fe 4f       	sbci	r31, 0xFE	; 254
    1d18:	67 70       	andi	r22, 0x07	; 7
    1d1a:	77 27       	eor	r23, r23
    1d1c:	81 e0       	ldi	r24, 0x01	; 1
    1d1e:	90 e0       	ldi	r25, 0x00	; 0
    1d20:	01 c0       	rjmp	.+2      	; 0x1d24 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x58>
    1d22:	88 0f       	add	r24, r24
    1d24:	6a 95       	dec	r22
    1d26:	ea f7       	brpl	.-6      	; 0x1d22 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x56>
    1d28:	38 2f       	mov	r19, r24
    1d2a:	22 23       	and	r18, r18
    1d2c:	91 f0       	breq	.+36     	; 0x1d52 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x86>
    1d2e:	21 30       	cpi	r18, 0x01	; 1
    1d30:	11 f5       	brne	.+68     	; 0x1d76 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1d32:	8f ef       	ldi	r24, 0xFF	; 255
    1d34:	84 0f       	add	r24, r20
    1d36:	44 23       	and	r20, r20
    1d38:	f1 f0       	breq	.+60     	; 0x1d76 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1d3a:	af 01       	movw	r20, r30
    1d3c:	4f 5f       	subi	r20, 0xFF	; 255
    1d3e:	5f 4f       	sbci	r21, 0xFF	; 255
    1d40:	48 0f       	add	r20, r24
    1d42:	51 1d       	adc	r21, r1
    1d44:	80 81       	ld	r24, Z
    1d46:	83 2b       	or	r24, r19
    1d48:	81 93       	st	Z+, r24
    1d4a:	e4 17       	cp	r30, r20
    1d4c:	f5 07       	cpc	r31, r21
    1d4e:	d1 f7       	brne	.-12     	; 0x1d44 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x78>
    1d50:	08 95       	ret
    1d52:	98 2f       	mov	r25, r24
    1d54:	90 95       	com	r25
    1d56:	2f ef       	ldi	r18, 0xFF	; 255
    1d58:	24 0f       	add	r18, r20
    1d5a:	44 23       	and	r20, r20
    1d5c:	61 f0       	breq	.+24     	; 0x1d76 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1d5e:	af 01       	movw	r20, r30
    1d60:	4f 5f       	subi	r20, 0xFF	; 255
    1d62:	5f 4f       	sbci	r21, 0xFF	; 255
    1d64:	24 0f       	add	r18, r20
    1d66:	35 2f       	mov	r19, r21
    1d68:	31 1d       	adc	r19, r1
    1d6a:	80 81       	ld	r24, Z
    1d6c:	89 23       	and	r24, r25
    1d6e:	81 93       	st	Z+, r24
    1d70:	2e 17       	cp	r18, r30
    1d72:	3f 07       	cpc	r19, r31
    1d74:	d1 f7       	brne	.-12     	; 0x1d6a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x9e>
    1d76:	08 95       	ret
    1d78:	40 e8       	ldi	r20, 0x80	; 128
    1d7a:	50 e0       	ldi	r21, 0x00	; 0
    1d7c:	ba cf       	rjmp	.-140    	; 0x1cf2 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>

00001d7e <Arduboy2Base::drawPixel(int, int, unsigned char)>:
    1d7e:	80 38       	cpi	r24, 0x80	; 128
    1d80:	91 05       	cpc	r25, r1
    1d82:	28 f4       	brcc	.+10     	; 0x1d8e <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1d84:	60 34       	cpi	r22, 0x40	; 64
    1d86:	71 05       	cpc	r23, r1
    1d88:	10 f4       	brcc	.+4      	; 0x1d8e <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1d8a:	0c 94 4d 0e 	jmp	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1d8e:	08 95       	ret

00001d90 <Arduboy2Base::getPixel(unsigned char, unsigned char)>:
    1d90:	46 2f       	mov	r20, r22
    1d92:	47 70       	andi	r20, 0x07	; 7
    1d94:	66 95       	lsr	r22
    1d96:	66 95       	lsr	r22
    1d98:	66 95       	lsr	r22
    1d9a:	90 e8       	ldi	r25, 0x80	; 128
    1d9c:	69 9f       	mul	r22, r25
    1d9e:	b0 01       	movw	r22, r0
    1da0:	11 24       	eor	r1, r1
    1da2:	66 5c       	subi	r22, 0xC6	; 198
    1da4:	7e 4f       	sbci	r23, 0xFE	; 254
    1da6:	86 0f       	add	r24, r22
    1da8:	97 2f       	mov	r25, r23
    1daa:	91 1d       	adc	r25, r1
    1dac:	fc 01       	movw	r30, r24
    1dae:	80 81       	ld	r24, Z
    1db0:	90 e0       	ldi	r25, 0x00	; 0
    1db2:	21 e0       	ldi	r18, 0x01	; 1
    1db4:	30 e0       	ldi	r19, 0x00	; 0
    1db6:	04 2e       	mov	r0, r20
    1db8:	02 c0       	rjmp	.+4      	; 0x1dbe <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2e>
    1dba:	22 0f       	add	r18, r18
    1dbc:	33 1f       	adc	r19, r19
    1dbe:	0a 94       	dec	r0
    1dc0:	e2 f7       	brpl	.-8      	; 0x1dba <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2a>
    1dc2:	82 23       	and	r24, r18
    1dc4:	93 23       	and	r25, r19
    1dc6:	02 c0       	rjmp	.+4      	; 0x1dcc <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x3c>
    1dc8:	95 95       	asr	r25
    1dca:	87 95       	ror	r24
    1dcc:	4a 95       	dec	r20
    1dce:	e2 f7       	brpl	.-8      	; 0x1dc8 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x38>
    1dd0:	08 95       	ret

00001dd2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
    1dd2:	2f 92       	push	r2
    1dd4:	3f 92       	push	r3
    1dd6:	4f 92       	push	r4
    1dd8:	5f 92       	push	r5
    1dda:	6f 92       	push	r6
    1ddc:	7f 92       	push	r7
    1dde:	8f 92       	push	r8
    1de0:	9f 92       	push	r9
    1de2:	af 92       	push	r10
    1de4:	bf 92       	push	r11
    1de6:	cf 92       	push	r12
    1de8:	df 92       	push	r13
    1dea:	ef 92       	push	r14
    1dec:	ff 92       	push	r15
    1dee:	0f 93       	push	r16
    1df0:	1f 93       	push	r17
    1df2:	cf 93       	push	r28
    1df4:	df 93       	push	r29
    1df6:	cd b7       	in	r28, 0x3d	; 61
    1df8:	de b7       	in	r29, 0x3e	; 62
    1dfa:	2b 97       	sbiw	r28, 0x0b	; 11
    1dfc:	0f b6       	in	r0, 0x3f	; 63
    1dfe:	f8 94       	cli
    1e00:	de bf       	out	0x3e, r29	; 62
    1e02:	0f be       	out	0x3f, r0	; 63
    1e04:	cd bf       	out	0x3d, r28	; 61
    1e06:	6c 01       	movw	r12, r24
    1e08:	7b 01       	movw	r14, r22
    1e0a:	29 87       	std	Y+9, r18	; 0x09
    1e0c:	24 2f       	mov	r18, r20
    1e0e:	30 e0       	ldi	r19, 0x00	; 0
    1e10:	3b 87       	std	Y+11, r19	; 0x0b
    1e12:	2a 87       	std	Y+10, r18	; 0x0a
    1e14:	01 e0       	ldi	r16, 0x01	; 1
    1e16:	10 e0       	ldi	r17, 0x00	; 0
    1e18:	02 1b       	sub	r16, r18
    1e1a:	13 0b       	sbc	r17, r19
    1e1c:	c9 01       	movw	r24, r18
    1e1e:	91 95       	neg	r25
    1e20:	81 95       	neg	r24
    1e22:	91 09       	sbc	r25, r1
    1e24:	9c 01       	movw	r18, r24
    1e26:	22 0f       	add	r18, r18
    1e28:	33 1f       	adc	r19, r19
    1e2a:	38 87       	std	Y+8, r19	; 0x08
    1e2c:	2f 83       	std	Y+7, r18	; 0x07
    1e2e:	30 e8       	ldi	r19, 0x80	; 128
    1e30:	c3 16       	cp	r12, r19
    1e32:	d1 04       	cpc	r13, r1
    1e34:	88 f4       	brcc	.+34     	; 0x1e58 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    1e36:	6a 85       	ldd	r22, Y+10	; 0x0a
    1e38:	7b 85       	ldd	r23, Y+11	; 0x0b
    1e3a:	6e 0d       	add	r22, r14
    1e3c:	7f 1d       	adc	r23, r15
    1e3e:	60 34       	cpi	r22, 0x40	; 64
    1e40:	71 05       	cpc	r23, r1
    1e42:	08 f4       	brcc	.+2      	; 0x1e46 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>
    1e44:	7b c1       	rjmp	.+758    	; 0x213c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x36a>
    1e46:	b7 01       	movw	r22, r14
    1e48:	8a 85       	ldd	r24, Y+10	; 0x0a
    1e4a:	9b 85       	ldd	r25, Y+11	; 0x0b
    1e4c:	68 1b       	sub	r22, r24
    1e4e:	79 0b       	sbc	r23, r25
    1e50:	60 34       	cpi	r22, 0x40	; 64
    1e52:	71 05       	cpc	r23, r1
    1e54:	08 f4       	brcc	.+2      	; 0x1e58 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    1e56:	64 c1       	rjmp	.+712    	; 0x2120 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x34e>
    1e58:	8a 85       	ldd	r24, Y+10	; 0x0a
    1e5a:	9b 85       	ldd	r25, Y+11	; 0x0b
    1e5c:	8c 0d       	add	r24, r12
    1e5e:	9d 1d       	adc	r25, r13
    1e60:	9e 83       	std	Y+6, r25	; 0x06
    1e62:	8d 83       	std	Y+5, r24	; 0x05
    1e64:	80 38       	cpi	r24, 0x80	; 128
    1e66:	91 05       	cpc	r25, r1
    1e68:	08 f0       	brcs	.+2      	; 0x1e6c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x9a>
    1e6a:	43 c1       	rjmp	.+646    	; 0x20f2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x320>
    1e6c:	f7 fc       	sbrc	r15, 7
    1e6e:	0a c0       	rjmp	.+20     	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1e70:	56 01       	movw	r10, r12
    1e72:	2a 85       	ldd	r18, Y+10	; 0x0a
    1e74:	3b 85       	ldd	r19, Y+11	; 0x0b
    1e76:	a2 1a       	sub	r10, r18
    1e78:	b3 0a       	sbc	r11, r19
    1e7a:	30 e4       	ldi	r19, 0x40	; 64
    1e7c:	e3 16       	cp	r14, r19
    1e7e:	f1 04       	cpc	r15, r1
    1e80:	0c f4       	brge	.+2      	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1e82:	53 c1       	rjmp	.+678    	; 0x212a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x358>
    1e84:	2a 85       	ldd	r18, Y+10	; 0x0a
    1e86:	3b 85       	ldd	r19, Y+11	; 0x0b
    1e88:	23 2b       	or	r18, r19
    1e8a:	09 f4       	brne	.+2      	; 0x1e8e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xbc>
    1e8c:	c2 c0       	rjmp	.+388    	; 0x2012 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1e8e:	c6 01       	movw	r24, r12
    1e90:	01 97       	sbiw	r24, 0x01	; 1
    1e92:	9c 83       	std	Y+4, r25	; 0x04
    1e94:	8b 83       	std	Y+3, r24	; 0x03
    1e96:	96 01       	movw	r18, r12
    1e98:	2f 5f       	subi	r18, 0xFF	; 255
    1e9a:	3f 4f       	sbci	r19, 0xFF	; 255
    1e9c:	3a 83       	std	Y+2, r19	; 0x02
    1e9e:	29 83       	std	Y+1, r18	; 0x01
    1ea0:	17 01       	movw	r2, r14
    1ea2:	3f ef       	ldi	r19, 0xFF	; 255
    1ea4:	23 1a       	sub	r2, r19
    1ea6:	33 0a       	sbc	r3, r19
    1ea8:	71 2c       	mov	r7, r1
    1eaa:	61 2c       	mov	r6, r1
    1eac:	44 24       	eor	r4, r4
    1eae:	43 94       	inc	r4
    1eb0:	51 2c       	mov	r5, r1
    1eb2:	43 c0       	rjmp	.+134    	; 0x1f3a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    1eb4:	47 01       	movw	r8, r14
    1eb6:	2a 85       	ldd	r18, Y+10	; 0x0a
    1eb8:	3b 85       	ldd	r19, Y+11	; 0x0b
    1eba:	82 1a       	sub	r8, r18
    1ebc:	93 0a       	sbc	r9, r19
    1ebe:	b7 fc       	sbrc	r11, 7
    1ec0:	05 c0       	rjmp	.+10     	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1ec2:	30 e4       	ldi	r19, 0x40	; 64
    1ec4:	a3 16       	cp	r10, r19
    1ec6:	b1 04       	cpc	r11, r1
    1ec8:	0c f4       	brge	.+2      	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1eca:	bc c0       	rjmp	.+376    	; 0x2044 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x272>
    1ecc:	97 fc       	sbrc	r9, 7
    1ece:	05 c0       	rjmp	.+10     	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1ed0:	90 e4       	ldi	r25, 0x40	; 64
    1ed2:	89 16       	cp	r8, r25
    1ed4:	91 04       	cpc	r9, r1
    1ed6:	0c f4       	brge	.+2      	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1ed8:	df c0       	rjmp	.+446    	; 0x2098 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2c6>
    1eda:	46 01       	movw	r8, r12
    1edc:	8a 85       	ldd	r24, Y+10	; 0x0a
    1ede:	9b 85       	ldd	r25, Y+11	; 0x0b
    1ee0:	88 1a       	sub	r8, r24
    1ee2:	99 0a       	sbc	r9, r25
    1ee4:	2d 81       	ldd	r18, Y+5	; 0x05
    1ee6:	3e 81       	ldd	r19, Y+6	; 0x06
    1ee8:	20 38       	cpi	r18, 0x80	; 128
    1eea:	31 05       	cpc	r19, r1
    1eec:	08 f0       	brcs	.+2      	; 0x1ef0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x11e>
    1eee:	71 c0       	rjmp	.+226    	; 0x1fd2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x200>
    1ef0:	57 01       	movw	r10, r14
    1ef2:	a6 18       	sub	r10, r6
    1ef4:	b7 08       	sbc	r11, r7
    1ef6:	37 fc       	sbrc	r3, 7
    1ef8:	05 c0       	rjmp	.+10     	; 0x1f04 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1efa:	30 e4       	ldi	r19, 0x40	; 64
    1efc:	23 16       	cp	r2, r19
    1efe:	31 04       	cpc	r3, r1
    1f00:	0c f4       	brge	.+2      	; 0x1f04 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1f02:	de c0       	rjmp	.+444    	; 0x20c0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ee>
    1f04:	b7 fc       	sbrc	r11, 7
    1f06:	05 c0       	rjmp	.+10     	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f08:	90 e4       	ldi	r25, 0x40	; 64
    1f0a:	a9 16       	cp	r10, r25
    1f0c:	b1 04       	cpc	r11, r1
    1f0e:	0c f4       	brge	.+2      	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f10:	b2 c0       	rjmp	.+356    	; 0x2076 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a4>
    1f12:	8b 81       	ldd	r24, Y+3	; 0x03
    1f14:	9c 81       	ldd	r25, Y+4	; 0x04
    1f16:	01 97       	sbiw	r24, 0x01	; 1
    1f18:	9c 83       	std	Y+4, r25	; 0x04
    1f1a:	8b 83       	std	Y+3, r24	; 0x03
    1f1c:	29 81       	ldd	r18, Y+1	; 0x01
    1f1e:	3a 81       	ldd	r19, Y+2	; 0x02
    1f20:	2f 5f       	subi	r18, 0xFF	; 255
    1f22:	3f 4f       	sbci	r19, 0xFF	; 255
    1f24:	3a 83       	std	Y+2, r19	; 0x02
    1f26:	29 83       	std	Y+1, r18	; 0x01
    1f28:	3f ef       	ldi	r19, 0xFF	; 255
    1f2a:	23 1a       	sub	r2, r19
    1f2c:	33 0a       	sbc	r3, r19
    1f2e:	8a 85       	ldd	r24, Y+10	; 0x0a
    1f30:	9b 85       	ldd	r25, Y+11	; 0x0b
    1f32:	68 16       	cp	r6, r24
    1f34:	79 06       	cpc	r7, r25
    1f36:	0c f0       	brlt	.+2      	; 0x1f3a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    1f38:	6c c0       	rjmp	.+216    	; 0x2012 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1f3a:	17 fd       	sbrc	r17, 7
    1f3c:	11 c0       	rjmp	.+34     	; 0x1f60 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x18e>
    1f3e:	2a 85       	ldd	r18, Y+10	; 0x0a
    1f40:	3b 85       	ldd	r19, Y+11	; 0x0b
    1f42:	21 50       	subi	r18, 0x01	; 1
    1f44:	31 09       	sbc	r19, r1
    1f46:	3b 87       	std	Y+11, r19	; 0x0b
    1f48:	2a 87       	std	Y+10, r18	; 0x0a
    1f4a:	8f 81       	ldd	r24, Y+7	; 0x07
    1f4c:	98 85       	ldd	r25, Y+8	; 0x08
    1f4e:	02 96       	adiw	r24, 0x02	; 2
    1f50:	98 87       	std	Y+8, r25	; 0x08
    1f52:	8f 83       	std	Y+7, r24	; 0x07
    1f54:	08 0f       	add	r16, r24
    1f56:	19 1f       	adc	r17, r25
    1f58:	2c 0d       	add	r18, r12
    1f5a:	3d 1d       	adc	r19, r13
    1f5c:	3e 83       	std	Y+6, r19	; 0x06
    1f5e:	2d 83       	std	Y+5, r18	; 0x05
    1f60:	9f ef       	ldi	r25, 0xFF	; 255
    1f62:	69 1a       	sub	r6, r25
    1f64:	79 0a       	sbc	r7, r25
    1f66:	22 e0       	ldi	r18, 0x02	; 2
    1f68:	42 0e       	add	r4, r18
    1f6a:	51 1c       	adc	r5, r1
    1f6c:	04 0d       	add	r16, r4
    1f6e:	15 1d       	adc	r17, r5
    1f70:	aa 84       	ldd	r10, Y+10	; 0x0a
    1f72:	bb 84       	ldd	r11, Y+11	; 0x0b
    1f74:	ae 0c       	add	r10, r14
    1f76:	bf 1c       	adc	r11, r15
    1f78:	89 81       	ldd	r24, Y+1	; 0x01
    1f7a:	9a 81       	ldd	r25, Y+2	; 0x02
    1f7c:	80 38       	cpi	r24, 0x80	; 128
    1f7e:	91 05       	cpc	r25, r1
    1f80:	08 f4       	brcc	.+2      	; 0x1f84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1b2>
    1f82:	98 cf       	rjmp	.-208    	; 0x1eb4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xe2>
    1f84:	2b 81       	ldd	r18, Y+3	; 0x03
    1f86:	3c 81       	ldd	r19, Y+4	; 0x04
    1f88:	20 38       	cpi	r18, 0x80	; 128
    1f8a:	31 05       	cpc	r19, r1
    1f8c:	08 f0       	brcs	.+2      	; 0x1f90 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1be>
    1f8e:	a5 cf       	rjmp	.-182    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1f90:	47 01       	movw	r8, r14
    1f92:	8a 85       	ldd	r24, Y+10	; 0x0a
    1f94:	9b 85       	ldd	r25, Y+11	; 0x0b
    1f96:	88 1a       	sub	r8, r24
    1f98:	99 0a       	sbc	r9, r25
    1f9a:	b7 fc       	sbrc	r11, 7
    1f9c:	a2 c0       	rjmp	.+324    	; 0x20e2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x310>
    1f9e:	80 e4       	ldi	r24, 0x40	; 64
    1fa0:	a8 16       	cp	r10, r24
    1fa2:	b1 04       	cpc	r11, r1
    1fa4:	0c f4       	brge	.+2      	; 0x1fa8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1d6>
    1fa6:	59 c0       	rjmp	.+178    	; 0x205a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    1fa8:	c6 01       	movw	r24, r12
    1faa:	86 19       	sub	r24, r6
    1fac:	97 09       	sbc	r25, r7
    1fae:	80 38       	cpi	r24, 0x80	; 128
    1fb0:	91 05       	cpc	r25, r1
    1fb2:	08 f0       	brcs	.+2      	; 0x1fb6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1fb4:	92 cf       	rjmp	.-220    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fb6:	97 fc       	sbrc	r9, 7
    1fb8:	90 cf       	rjmp	.-224    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fba:	20 e4       	ldi	r18, 0x40	; 64
    1fbc:	82 16       	cp	r8, r18
    1fbe:	91 04       	cpc	r9, r1
    1fc0:	0c f0       	brlt	.+2      	; 0x1fc4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1f2>
    1fc2:	8b cf       	rjmp	.-234    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fc4:	49 85       	ldd	r20, Y+9	; 0x09
    1fc6:	b4 01       	movw	r22, r8
    1fc8:	8b 81       	ldd	r24, Y+3	; 0x03
    1fca:	9c 81       	ldd	r25, Y+4	; 0x04
    1fcc:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1fd0:	84 cf       	rjmp	.-248    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fd2:	90 e8       	ldi	r25, 0x80	; 128
    1fd4:	89 16       	cp	r8, r25
    1fd6:	91 04       	cpc	r9, r1
    1fd8:	08 f0       	brcs	.+2      	; 0x1fdc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x20a>
    1fda:	9b cf       	rjmp	.-202    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1fdc:	57 01       	movw	r10, r14
    1fde:	a6 18       	sub	r10, r6
    1fe0:	b7 08       	sbc	r11, r7
    1fe2:	37 fc       	sbrc	r3, 7
    1fe4:	09 c0       	rjmp	.+18     	; 0x1ff8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1fe6:	20 e4       	ldi	r18, 0x40	; 64
    1fe8:	22 16       	cp	r2, r18
    1fea:	31 04       	cpc	r3, r1
    1fec:	2c f4       	brge	.+10     	; 0x1ff8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1fee:	49 85       	ldd	r20, Y+9	; 0x09
    1ff0:	b1 01       	movw	r22, r2
    1ff2:	c4 01       	movw	r24, r8
    1ff4:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1ff8:	b7 fc       	sbrc	r11, 7
    1ffa:	8b cf       	rjmp	.-234    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1ffc:	30 e4       	ldi	r19, 0x40	; 64
    1ffe:	a3 16       	cp	r10, r19
    2000:	b1 04       	cpc	r11, r1
    2002:	0c f0       	brlt	.+2      	; 0x2006 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x234>
    2004:	86 cf       	rjmp	.-244    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2006:	49 85       	ldd	r20, Y+9	; 0x09
    2008:	b5 01       	movw	r22, r10
    200a:	c4 01       	movw	r24, r8
    200c:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2010:	80 cf       	rjmp	.-256    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2012:	2b 96       	adiw	r28, 0x0b	; 11
    2014:	0f b6       	in	r0, 0x3f	; 63
    2016:	f8 94       	cli
    2018:	de bf       	out	0x3e, r29	; 62
    201a:	0f be       	out	0x3f, r0	; 63
    201c:	cd bf       	out	0x3d, r28	; 61
    201e:	df 91       	pop	r29
    2020:	cf 91       	pop	r28
    2022:	1f 91       	pop	r17
    2024:	0f 91       	pop	r16
    2026:	ff 90       	pop	r15
    2028:	ef 90       	pop	r14
    202a:	df 90       	pop	r13
    202c:	cf 90       	pop	r12
    202e:	bf 90       	pop	r11
    2030:	af 90       	pop	r10
    2032:	9f 90       	pop	r9
    2034:	8f 90       	pop	r8
    2036:	7f 90       	pop	r7
    2038:	6f 90       	pop	r6
    203a:	5f 90       	pop	r5
    203c:	4f 90       	pop	r4
    203e:	3f 90       	pop	r3
    2040:	2f 90       	pop	r2
    2042:	08 95       	ret
    2044:	49 85       	ldd	r20, Y+9	; 0x09
    2046:	b5 01       	movw	r22, r10
    2048:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    204c:	c6 01       	movw	r24, r12
    204e:	86 19       	sub	r24, r6
    2050:	97 09       	sbc	r25, r7
    2052:	80 38       	cpi	r24, 0x80	; 128
    2054:	91 05       	cpc	r25, r1
    2056:	08 f0       	brcs	.+2      	; 0x205a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    2058:	39 cf       	rjmp	.-398    	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    205a:	49 85       	ldd	r20, Y+9	; 0x09
    205c:	b5 01       	movw	r22, r10
    205e:	8b 81       	ldd	r24, Y+3	; 0x03
    2060:	9c 81       	ldd	r25, Y+4	; 0x04
    2062:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2066:	c3 01       	movw	r24, r6
    2068:	8c 0d       	add	r24, r12
    206a:	9d 1d       	adc	r25, r13
    206c:	80 38       	cpi	r24, 0x80	; 128
    206e:	91 05       	cpc	r25, r1
    2070:	08 f0       	brcs	.+2      	; 0x2074 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a2>
    2072:	a1 cf       	rjmp	.-190    	; 0x1fb6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    2074:	2b cf       	rjmp	.-426    	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    2076:	49 85       	ldd	r20, Y+9	; 0x09
    2078:	b5 01       	movw	r22, r10
    207a:	8d 81       	ldd	r24, Y+5	; 0x05
    207c:	9e 81       	ldd	r25, Y+6	; 0x06
    207e:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2082:	20 e8       	ldi	r18, 0x80	; 128
    2084:	82 16       	cp	r8, r18
    2086:	91 04       	cpc	r9, r1
    2088:	08 f0       	brcs	.+2      	; 0x208c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ba>
    208a:	43 cf       	rjmp	.-378    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    208c:	49 85       	ldd	r20, Y+9	; 0x09
    208e:	b5 01       	movw	r22, r10
    2090:	c4 01       	movw	r24, r8
    2092:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2096:	3d cf       	rjmp	.-390    	; 0x1f12 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2098:	49 85       	ldd	r20, Y+9	; 0x09
    209a:	b4 01       	movw	r22, r8
    209c:	89 81       	ldd	r24, Y+1	; 0x01
    209e:	9a 81       	ldd	r25, Y+2	; 0x02
    20a0:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    20a4:	c6 01       	movw	r24, r12
    20a6:	86 19       	sub	r24, r6
    20a8:	97 09       	sbc	r25, r7
    20aa:	80 38       	cpi	r24, 0x80	; 128
    20ac:	91 05       	cpc	r25, r1
    20ae:	08 f0       	brcs	.+2      	; 0x20b2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2e0>
    20b0:	14 cf       	rjmp	.-472    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    20b2:	49 85       	ldd	r20, Y+9	; 0x09
    20b4:	b4 01       	movw	r22, r8
    20b6:	8b 81       	ldd	r24, Y+3	; 0x03
    20b8:	9c 81       	ldd	r25, Y+4	; 0x04
    20ba:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    20be:	0d cf       	rjmp	.-486    	; 0x1eda <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    20c0:	49 85       	ldd	r20, Y+9	; 0x09
    20c2:	b1 01       	movw	r22, r2
    20c4:	8d 81       	ldd	r24, Y+5	; 0x05
    20c6:	9e 81       	ldd	r25, Y+6	; 0x06
    20c8:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    20cc:	80 e8       	ldi	r24, 0x80	; 128
    20ce:	88 16       	cp	r8, r24
    20d0:	91 04       	cpc	r9, r1
    20d2:	08 f0       	brcs	.+2      	; 0x20d6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x304>
    20d4:	17 cf       	rjmp	.-466    	; 0x1f04 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    20d6:	49 85       	ldd	r20, Y+9	; 0x09
    20d8:	b1 01       	movw	r22, r2
    20da:	c4 01       	movw	r24, r8
    20dc:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    20e0:	11 cf       	rjmp	.-478    	; 0x1f04 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    20e2:	c3 01       	movw	r24, r6
    20e4:	8c 0d       	add	r24, r12
    20e6:	9d 1d       	adc	r25, r13
    20e8:	80 38       	cpi	r24, 0x80	; 128
    20ea:	91 05       	cpc	r25, r1
    20ec:	08 f4       	brcc	.+2      	; 0x20f0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x31e>
    20ee:	ee ce       	rjmp	.-548    	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    20f0:	62 cf       	rjmp	.-316    	; 0x1fb6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    20f2:	56 01       	movw	r10, r12
    20f4:	2a 85       	ldd	r18, Y+10	; 0x0a
    20f6:	3b 85       	ldd	r19, Y+11	; 0x0b
    20f8:	a2 1a       	sub	r10, r18
    20fa:	b3 0a       	sbc	r11, r19
    20fc:	30 e8       	ldi	r19, 0x80	; 128
    20fe:	a3 16       	cp	r10, r19
    2100:	b1 04       	cpc	r11, r1
    2102:	08 f0       	brcs	.+2      	; 0x2106 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x334>
    2104:	bf ce       	rjmp	.-642    	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2106:	f7 fc       	sbrc	r15, 7
    2108:	bd ce       	rjmp	.-646    	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    210a:	80 e4       	ldi	r24, 0x40	; 64
    210c:	e8 16       	cp	r14, r24
    210e:	f1 04       	cpc	r15, r1
    2110:	0c f0       	brlt	.+2      	; 0x2114 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    2112:	b8 ce       	rjmp	.-656    	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2114:	49 85       	ldd	r20, Y+9	; 0x09
    2116:	b7 01       	movw	r22, r14
    2118:	c5 01       	movw	r24, r10
    211a:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    211e:	b2 ce       	rjmp	.-668    	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2120:	49 85       	ldd	r20, Y+9	; 0x09
    2122:	c6 01       	movw	r24, r12
    2124:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2128:	97 ce       	rjmp	.-722    	; 0x1e58 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    212a:	49 85       	ldd	r20, Y+9	; 0x09
    212c:	b7 01       	movw	r22, r14
    212e:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2132:	80 e8       	ldi	r24, 0x80	; 128
    2134:	a8 16       	cp	r10, r24
    2136:	b1 04       	cpc	r11, r1
    2138:	68 f3       	brcs	.-38     	; 0x2114 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    213a:	a4 ce       	rjmp	.-696    	; 0x1e84 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    213c:	49 85       	ldd	r20, Y+9	; 0x09
    213e:	c6 01       	movw	r24, r12
    2140:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2144:	80 ce       	rjmp	.-768    	; 0x1e46 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>

00002146 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>:
    2146:	2f 92       	push	r2
    2148:	3f 92       	push	r3
    214a:	4f 92       	push	r4
    214c:	5f 92       	push	r5
    214e:	6f 92       	push	r6
    2150:	7f 92       	push	r7
    2152:	8f 92       	push	r8
    2154:	9f 92       	push	r9
    2156:	af 92       	push	r10
    2158:	bf 92       	push	r11
    215a:	cf 92       	push	r12
    215c:	df 92       	push	r13
    215e:	ef 92       	push	r14
    2160:	ff 92       	push	r15
    2162:	0f 93       	push	r16
    2164:	1f 93       	push	r17
    2166:	cf 93       	push	r28
    2168:	df 93       	push	r29
    216a:	00 d0       	rcall	.+0      	; 0x216c <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x26>
    216c:	1f 92       	push	r1
    216e:	cd b7       	in	r28, 0x3d	; 61
    2170:	de b7       	in	r29, 0x3e	; 62
    2172:	e4 2f       	mov	r30, r20
    2174:	f0 e0       	ldi	r31, 0x00	; 0
    2176:	fb 83       	std	Y+3, r31	; 0x03
    2178:	ea 83       	std	Y+2, r30	; 0x02
    217a:	41 e0       	ldi	r20, 0x01	; 1
    217c:	50 e0       	ldi	r21, 0x00	; 0
    217e:	7a 01       	movw	r14, r20
    2180:	ee 1a       	sub	r14, r30
    2182:	ff 0a       	sbc	r15, r31
    2184:	4f 01       	movw	r8, r30
    2186:	91 94       	neg	r9
    2188:	81 94       	neg	r8
    218a:	91 08       	sbc	r9, r1
    218c:	88 0c       	add	r8, r8
    218e:	99 1c       	adc	r9, r9
    2190:	ef 2b       	or	r30, r31
    2192:	09 f4       	brne	.+2      	; 0x2196 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x50>
    2194:	a6 c0       	rjmp	.+332    	; 0x22e2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    2196:	09 83       	std	Y+1, r16	; 0x01
    2198:	3b 01       	movw	r6, r22
    219a:	6c 01       	movw	r12, r24
    219c:	f2 2f       	mov	r31, r18
    219e:	f4 70       	andi	r31, 0x04	; 4
    21a0:	2f 2e       	mov	r2, r31
    21a2:	32 2f       	mov	r19, r18
    21a4:	32 70       	andi	r19, 0x02	; 2
    21a6:	33 2e       	mov	r3, r19
    21a8:	42 2f       	mov	r20, r18
    21aa:	48 70       	andi	r20, 0x08	; 8
    21ac:	44 2e       	mov	r4, r20
    21ae:	21 70       	andi	r18, 0x01	; 1
    21b0:	52 2e       	mov	r5, r18
    21b2:	10 e0       	ldi	r17, 0x00	; 0
    21b4:	00 e0       	ldi	r16, 0x00	; 0
    21b6:	aa 24       	eor	r10, r10
    21b8:	a3 94       	inc	r10
    21ba:	b1 2c       	mov	r11, r1
    21bc:	f7 fc       	sbrc	r15, 7
    21be:	0a c0       	rjmp	.+20     	; 0x21d4 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x8e>
    21c0:	ea 81       	ldd	r30, Y+2	; 0x02
    21c2:	fb 81       	ldd	r31, Y+3	; 0x03
    21c4:	31 97       	sbiw	r30, 0x01	; 1
    21c6:	fb 83       	std	Y+3, r31	; 0x03
    21c8:	ea 83       	std	Y+2, r30	; 0x02
    21ca:	f2 e0       	ldi	r31, 0x02	; 2
    21cc:	8f 0e       	add	r8, r31
    21ce:	91 1c       	adc	r9, r1
    21d0:	e8 0c       	add	r14, r8
    21d2:	f9 1c       	adc	r15, r9
    21d4:	0f 5f       	subi	r16, 0xFF	; 255
    21d6:	1f 4f       	sbci	r17, 0xFF	; 255
    21d8:	22 e0       	ldi	r18, 0x02	; 2
    21da:	a2 0e       	add	r10, r18
    21dc:	b1 1c       	adc	r11, r1
    21de:	ea 0c       	add	r14, r10
    21e0:	fb 1c       	adc	r15, r11
    21e2:	22 20       	and	r2, r2
    21e4:	e1 f0       	breq	.+56     	; 0x221e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    21e6:	c6 01       	movw	r24, r12
    21e8:	80 0f       	add	r24, r16
    21ea:	91 1f       	adc	r25, r17
    21ec:	80 38       	cpi	r24, 0x80	; 128
    21ee:	91 05       	cpc	r25, r1
    21f0:	40 f4       	brcc	.+16     	; 0x2202 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    21f2:	6a 81       	ldd	r22, Y+2	; 0x02
    21f4:	7b 81       	ldd	r23, Y+3	; 0x03
    21f6:	66 0d       	add	r22, r6
    21f8:	77 1d       	adc	r23, r7
    21fa:	60 34       	cpi	r22, 0x40	; 64
    21fc:	71 05       	cpc	r23, r1
    21fe:	08 f4       	brcc	.+2      	; 0x2202 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    2200:	86 c0       	rjmp	.+268    	; 0x230e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1c8>
    2202:	8a 81       	ldd	r24, Y+2	; 0x02
    2204:	9b 81       	ldd	r25, Y+3	; 0x03
    2206:	8c 0d       	add	r24, r12
    2208:	9d 1d       	adc	r25, r13
    220a:	80 38       	cpi	r24, 0x80	; 128
    220c:	91 05       	cpc	r25, r1
    220e:	38 f4       	brcc	.+14     	; 0x221e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    2210:	b3 01       	movw	r22, r6
    2212:	60 0f       	add	r22, r16
    2214:	71 1f       	adc	r23, r17
    2216:	60 34       	cpi	r22, 0x40	; 64
    2218:	71 05       	cpc	r23, r1
    221a:	08 f4       	brcc	.+2      	; 0x221e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    221c:	94 c0       	rjmp	.+296    	; 0x2346 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x200>
    221e:	33 20       	and	r3, r3
    2220:	e9 f0       	breq	.+58     	; 0x225c <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2222:	c6 01       	movw	r24, r12
    2224:	80 0f       	add	r24, r16
    2226:	91 1f       	adc	r25, r17
    2228:	80 38       	cpi	r24, 0x80	; 128
    222a:	91 05       	cpc	r25, r1
    222c:	48 f4       	brcc	.+18     	; 0x2240 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    222e:	b3 01       	movw	r22, r6
    2230:	4a 81       	ldd	r20, Y+2	; 0x02
    2232:	5b 81       	ldd	r21, Y+3	; 0x03
    2234:	64 1b       	sub	r22, r20
    2236:	75 0b       	sbc	r23, r21
    2238:	60 34       	cpi	r22, 0x40	; 64
    223a:	71 05       	cpc	r23, r1
    223c:	08 f4       	brcc	.+2      	; 0x2240 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    223e:	7f c0       	rjmp	.+254    	; 0x233e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f8>
    2240:	8a 81       	ldd	r24, Y+2	; 0x02
    2242:	9b 81       	ldd	r25, Y+3	; 0x03
    2244:	8c 0d       	add	r24, r12
    2246:	9d 1d       	adc	r25, r13
    2248:	80 38       	cpi	r24, 0x80	; 128
    224a:	91 05       	cpc	r25, r1
    224c:	38 f4       	brcc	.+14     	; 0x225c <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    224e:	b3 01       	movw	r22, r6
    2250:	60 1b       	sub	r22, r16
    2252:	71 0b       	sbc	r23, r17
    2254:	60 34       	cpi	r22, 0x40	; 64
    2256:	71 05       	cpc	r23, r1
    2258:	08 f4       	brcc	.+2      	; 0x225c <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    225a:	6d c0       	rjmp	.+218    	; 0x2336 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f0>
    225c:	44 20       	and	r4, r4
    225e:	e9 f0       	breq	.+58     	; 0x229a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2260:	c6 01       	movw	r24, r12
    2262:	ea 81       	ldd	r30, Y+2	; 0x02
    2264:	fb 81       	ldd	r31, Y+3	; 0x03
    2266:	8e 1b       	sub	r24, r30
    2268:	9f 0b       	sbc	r25, r31
    226a:	80 38       	cpi	r24, 0x80	; 128
    226c:	91 05       	cpc	r25, r1
    226e:	38 f4       	brcc	.+14     	; 0x227e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    2270:	b8 01       	movw	r22, r16
    2272:	66 0d       	add	r22, r6
    2274:	77 1d       	adc	r23, r7
    2276:	60 34       	cpi	r22, 0x40	; 64
    2278:	71 05       	cpc	r23, r1
    227a:	08 f4       	brcc	.+2      	; 0x227e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    227c:	58 c0       	rjmp	.+176    	; 0x232e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e8>
    227e:	c6 01       	movw	r24, r12
    2280:	80 1b       	sub	r24, r16
    2282:	91 0b       	sbc	r25, r17
    2284:	80 38       	cpi	r24, 0x80	; 128
    2286:	91 05       	cpc	r25, r1
    2288:	40 f4       	brcc	.+16     	; 0x229a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    228a:	6a 81       	ldd	r22, Y+2	; 0x02
    228c:	7b 81       	ldd	r23, Y+3	; 0x03
    228e:	66 0d       	add	r22, r6
    2290:	77 1d       	adc	r23, r7
    2292:	60 34       	cpi	r22, 0x40	; 64
    2294:	71 05       	cpc	r23, r1
    2296:	08 f4       	brcc	.+2      	; 0x229a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2298:	46 c0       	rjmp	.+140    	; 0x2326 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e0>
    229a:	55 20       	and	r5, r5
    229c:	e1 f0       	breq	.+56     	; 0x22d6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    229e:	c6 01       	movw	r24, r12
    22a0:	2a 81       	ldd	r18, Y+2	; 0x02
    22a2:	3b 81       	ldd	r19, Y+3	; 0x03
    22a4:	82 1b       	sub	r24, r18
    22a6:	93 0b       	sbc	r25, r19
    22a8:	80 38       	cpi	r24, 0x80	; 128
    22aa:	91 05       	cpc	r25, r1
    22ac:	30 f4       	brcc	.+12     	; 0x22ba <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    22ae:	b3 01       	movw	r22, r6
    22b0:	60 1b       	sub	r22, r16
    22b2:	71 0b       	sbc	r23, r17
    22b4:	60 34       	cpi	r22, 0x40	; 64
    22b6:	71 05       	cpc	r23, r1
    22b8:	90 f1       	brcs	.+100    	; 0x231e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d8>
    22ba:	c6 01       	movw	r24, r12
    22bc:	80 1b       	sub	r24, r16
    22be:	91 0b       	sbc	r25, r17
    22c0:	80 38       	cpi	r24, 0x80	; 128
    22c2:	91 05       	cpc	r25, r1
    22c4:	40 f4       	brcc	.+16     	; 0x22d6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    22c6:	b3 01       	movw	r22, r6
    22c8:	4a 81       	ldd	r20, Y+2	; 0x02
    22ca:	5b 81       	ldd	r21, Y+3	; 0x03
    22cc:	64 1b       	sub	r22, r20
    22ce:	75 0b       	sbc	r23, r21
    22d0:	60 34       	cpi	r22, 0x40	; 64
    22d2:	71 05       	cpc	r23, r1
    22d4:	00 f1       	brcs	.+64     	; 0x2316 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d0>
    22d6:	8a 81       	ldd	r24, Y+2	; 0x02
    22d8:	9b 81       	ldd	r25, Y+3	; 0x03
    22da:	08 17       	cp	r16, r24
    22dc:	19 07       	cpc	r17, r25
    22de:	0c f4       	brge	.+2      	; 0x22e2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    22e0:	6d cf       	rjmp	.-294    	; 0x21bc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x76>
    22e2:	0f 90       	pop	r0
    22e4:	0f 90       	pop	r0
    22e6:	0f 90       	pop	r0
    22e8:	df 91       	pop	r29
    22ea:	cf 91       	pop	r28
    22ec:	1f 91       	pop	r17
    22ee:	0f 91       	pop	r16
    22f0:	ff 90       	pop	r15
    22f2:	ef 90       	pop	r14
    22f4:	df 90       	pop	r13
    22f6:	cf 90       	pop	r12
    22f8:	bf 90       	pop	r11
    22fa:	af 90       	pop	r10
    22fc:	9f 90       	pop	r9
    22fe:	8f 90       	pop	r8
    2300:	7f 90       	pop	r7
    2302:	6f 90       	pop	r6
    2304:	5f 90       	pop	r5
    2306:	4f 90       	pop	r4
    2308:	3f 90       	pop	r3
    230a:	2f 90       	pop	r2
    230c:	08 95       	ret
    230e:	49 81       	ldd	r20, Y+1	; 0x01
    2310:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2314:	76 cf       	rjmp	.-276    	; 0x2202 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    2316:	49 81       	ldd	r20, Y+1	; 0x01
    2318:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    231c:	dc cf       	rjmp	.-72     	; 0x22d6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    231e:	49 81       	ldd	r20, Y+1	; 0x01
    2320:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2324:	ca cf       	rjmp	.-108    	; 0x22ba <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    2326:	49 81       	ldd	r20, Y+1	; 0x01
    2328:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    232c:	b6 cf       	rjmp	.-148    	; 0x229a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    232e:	49 81       	ldd	r20, Y+1	; 0x01
    2330:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2334:	a4 cf       	rjmp	.-184    	; 0x227e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    2336:	49 81       	ldd	r20, Y+1	; 0x01
    2338:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    233c:	8f cf       	rjmp	.-226    	; 0x225c <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    233e:	49 81       	ldd	r20, Y+1	; 0x01
    2340:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2344:	7d cf       	rjmp	.-262    	; 0x2240 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2346:	49 81       	ldd	r20, Y+1	; 0x01
    2348:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    234c:	68 cf       	rjmp	.-304    	; 0x221e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>

0000234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
    234e:	2f 92       	push	r2
    2350:	3f 92       	push	r3
    2352:	4f 92       	push	r4
    2354:	5f 92       	push	r5
    2356:	6f 92       	push	r6
    2358:	7f 92       	push	r7
    235a:	8f 92       	push	r8
    235c:	9f 92       	push	r9
    235e:	af 92       	push	r10
    2360:	bf 92       	push	r11
    2362:	cf 92       	push	r12
    2364:	df 92       	push	r13
    2366:	ef 92       	push	r14
    2368:	ff 92       	push	r15
    236a:	0f 93       	push	r16
    236c:	1f 93       	push	r17
    236e:	cf 93       	push	r28
    2370:	df 93       	push	r29
    2372:	00 d0       	rcall	.+0      	; 0x2374 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x26>
    2374:	1f 92       	push	r1
    2376:	cd b7       	in	r28, 0x3d	; 61
    2378:	de b7       	in	r29, 0x3e	; 62
    237a:	9b 83       	std	Y+3, r25	; 0x03
    237c:	8a 83       	std	Y+2, r24	; 0x02
    237e:	7b 01       	movw	r14, r22
    2380:	6a 01       	movw	r12, r20
    2382:	09 83       	std	Y+1, r16	; 0x01
    2384:	39 01       	movw	r6, r18
    2386:	66 1a       	sub	r6, r22
    2388:	77 0a       	sbc	r7, r23
    238a:	77 fe       	sbrs	r7, 7
    238c:	03 c0       	rjmp	.+6      	; 0x2394 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x46>
    238e:	71 94       	neg	r7
    2390:	61 94       	neg	r6
    2392:	71 08       	sbc	r7, r1
    2394:	56 01       	movw	r10, r12
    2396:	8a 81       	ldd	r24, Y+2	; 0x02
    2398:	9b 81       	ldd	r25, Y+3	; 0x03
    239a:	a8 1a       	sub	r10, r24
    239c:	b9 0a       	sbc	r11, r25
    239e:	b7 fe       	sbrs	r11, 7
    23a0:	03 c0       	rjmp	.+6      	; 0x23a8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x5a>
    23a2:	b1 94       	neg	r11
    23a4:	a1 94       	neg	r10
    23a6:	b1 08       	sbc	r11, r1
    23a8:	a6 14       	cp	r10, r6
    23aa:	b7 04       	cpc	r11, r7
    23ac:	5c f4       	brge	.+22     	; 0x23c4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x76>
    23ae:	9c 2d       	mov	r25, r12
    23b0:	8d 2d       	mov	r24, r13
    23b2:	69 01       	movw	r12, r18
    23b4:	29 2f       	mov	r18, r25
    23b6:	38 2f       	mov	r19, r24
    23b8:	9a 81       	ldd	r25, Y+2	; 0x02
    23ba:	8b 81       	ldd	r24, Y+3	; 0x03
    23bc:	fb 82       	std	Y+3, r15	; 0x03
    23be:	ea 82       	std	Y+2, r14	; 0x02
    23c0:	e9 2e       	mov	r14, r25
    23c2:	f8 2e       	mov	r15, r24
    23c4:	8a 81       	ldd	r24, Y+2	; 0x02
    23c6:	9b 81       	ldd	r25, Y+3	; 0x03
    23c8:	c8 16       	cp	r12, r24
    23ca:	d9 06       	cpc	r13, r25
    23cc:	0c f0       	brlt	.+2      	; 0x23d0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x82>
    23ce:	5e c0       	rjmp	.+188    	; 0x248c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x13e>
    23d0:	1c 01       	movw	r2, r24
    23d2:	2c 18       	sub	r2, r12
    23d4:	3d 08       	sbc	r3, r13
    23d6:	27 01       	movw	r4, r14
    23d8:	42 1a       	sub	r4, r18
    23da:	53 0a       	sbc	r5, r19
    23dc:	57 fc       	sbrc	r5, 7
    23de:	7e c0       	rjmp	.+252    	; 0x24dc <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18e>
    23e0:	81 01       	movw	r16, r2
    23e2:	15 95       	asr	r17
    23e4:	07 95       	ror	r16
    23e6:	81 e0       	ldi	r24, 0x01	; 1
    23e8:	2e 15       	cp	r18, r14
    23ea:	3f 05       	cpc	r19, r15
    23ec:	0c f0       	brlt	.+2      	; 0x23f0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    23ee:	62 c0       	rjmp	.+196    	; 0x24b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>
    23f0:	79 01       	movw	r14, r18
    23f2:	2a 81       	ldd	r18, Y+2	; 0x02
    23f4:	9b 81       	ldd	r25, Y+3	; 0x03
    23f6:	db 82       	std	Y+3, r13	; 0x03
    23f8:	ca 82       	std	Y+2, r12	; 0x02
    23fa:	c2 2e       	mov	r12, r18
    23fc:	d9 2e       	mov	r13, r25
    23fe:	88 2e       	mov	r8, r24
    2400:	88 0f       	add	r24, r24
    2402:	99 08       	sbc	r9, r9
    2404:	1a c0       	rjmp	.+52     	; 0x243a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xec>
    2406:	90 e8       	ldi	r25, 0x80	; 128
    2408:	e9 16       	cp	r14, r25
    240a:	f1 04       	cpc	r15, r1
    240c:	30 f4       	brcc	.+12     	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    240e:	8a 81       	ldd	r24, Y+2	; 0x02
    2410:	9b 81       	ldd	r25, Y+3	; 0x03
    2412:	80 34       	cpi	r24, 0x40	; 64
    2414:	91 05       	cpc	r25, r1
    2416:	08 f4       	brcc	.+2      	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2418:	4f c0       	rjmp	.+158    	; 0x24b8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x16a>
    241a:	04 19       	sub	r16, r4
    241c:	15 09       	sbc	r17, r5
    241e:	17 ff       	sbrs	r17, 7
    2420:	04 c0       	rjmp	.+8      	; 0x242a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xdc>
    2422:	e8 0c       	add	r14, r8
    2424:	f9 1c       	adc	r15, r9
    2426:	02 0d       	add	r16, r2
    2428:	13 1d       	adc	r17, r3
    242a:	8a 81       	ldd	r24, Y+2	; 0x02
    242c:	9b 81       	ldd	r25, Y+3	; 0x03
    242e:	01 96       	adiw	r24, 0x01	; 1
    2430:	9b 83       	std	Y+3, r25	; 0x03
    2432:	8a 83       	std	Y+2, r24	; 0x02
    2434:	c8 16       	cp	r12, r24
    2436:	d9 06       	cpc	r13, r25
    2438:	9c f0       	brlt	.+38     	; 0x2460 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x112>
    243a:	a6 14       	cp	r10, r6
    243c:	b7 04       	cpc	r11, r7
    243e:	1c f3       	brlt	.-58     	; 0x2406 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb8>
    2440:	8a 81       	ldd	r24, Y+2	; 0x02
    2442:	9b 81       	ldd	r25, Y+3	; 0x03
    2444:	80 38       	cpi	r24, 0x80	; 128
    2446:	91 05       	cpc	r25, r1
    2448:	40 f7       	brcc	.-48     	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    244a:	90 e4       	ldi	r25, 0x40	; 64
    244c:	e9 16       	cp	r14, r25
    244e:	f1 04       	cpc	r15, r1
    2450:	20 f7       	brcc	.-56     	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2452:	49 81       	ldd	r20, Y+1	; 0x01
    2454:	b7 01       	movw	r22, r14
    2456:	8a 81       	ldd	r24, Y+2	; 0x02
    2458:	9b 81       	ldd	r25, Y+3	; 0x03
    245a:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    245e:	dd cf       	rjmp	.-70     	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2460:	0f 90       	pop	r0
    2462:	0f 90       	pop	r0
    2464:	0f 90       	pop	r0
    2466:	df 91       	pop	r29
    2468:	cf 91       	pop	r28
    246a:	1f 91       	pop	r17
    246c:	0f 91       	pop	r16
    246e:	ff 90       	pop	r15
    2470:	ef 90       	pop	r14
    2472:	df 90       	pop	r13
    2474:	cf 90       	pop	r12
    2476:	bf 90       	pop	r11
    2478:	af 90       	pop	r10
    247a:	9f 90       	pop	r9
    247c:	8f 90       	pop	r8
    247e:	7f 90       	pop	r7
    2480:	6f 90       	pop	r6
    2482:	5f 90       	pop	r5
    2484:	4f 90       	pop	r4
    2486:	3f 90       	pop	r3
    2488:	2f 90       	pop	r2
    248a:	08 95       	ret
    248c:	16 01       	movw	r2, r12
    248e:	8a 81       	ldd	r24, Y+2	; 0x02
    2490:	9b 81       	ldd	r25, Y+3	; 0x03
    2492:	28 1a       	sub	r2, r24
    2494:	39 0a       	sbc	r3, r25
    2496:	29 01       	movw	r4, r18
    2498:	4e 18       	sub	r4, r14
    249a:	5f 08       	sbc	r5, r15
    249c:	57 fc       	sbrc	r5, 7
    249e:	12 c0       	rjmp	.+36     	; 0x24c4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x176>
    24a0:	81 01       	movw	r16, r2
    24a2:	15 95       	asr	r17
    24a4:	07 95       	ror	r16
    24a6:	8f ef       	ldi	r24, 0xFF	; 255
    24a8:	e2 16       	cp	r14, r18
    24aa:	f3 06       	cpc	r15, r19
    24ac:	0c f0       	brlt	.+2      	; 0x24b0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    24ae:	a7 cf       	rjmp	.-178    	; 0x23fe <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    24b0:	81 e0       	ldi	r24, 0x01	; 1
    24b2:	a5 cf       	rjmp	.-182    	; 0x23fe <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    24b4:	8f ef       	ldi	r24, 0xFF	; 255
    24b6:	9c cf       	rjmp	.-200    	; 0x23f0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    24b8:	49 81       	ldd	r20, Y+1	; 0x01
    24ba:	bc 01       	movw	r22, r24
    24bc:	c7 01       	movw	r24, r14
    24be:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    24c2:	ab cf       	rjmp	.-170    	; 0x241a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    24c4:	51 94       	neg	r5
    24c6:	41 94       	neg	r4
    24c8:	51 08       	sbc	r5, r1
    24ca:	81 01       	movw	r16, r2
    24cc:	15 95       	asr	r17
    24ce:	07 95       	ror	r16
    24d0:	8f ef       	ldi	r24, 0xFF	; 255
    24d2:	e2 16       	cp	r14, r18
    24d4:	f3 06       	cpc	r15, r19
    24d6:	0c f0       	brlt	.+2      	; 0x24da <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18c>
    24d8:	92 cf       	rjmp	.-220    	; 0x23fe <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    24da:	ea cf       	rjmp	.-44     	; 0x24b0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    24dc:	51 94       	neg	r5
    24de:	41 94       	neg	r4
    24e0:	51 08       	sbc	r5, r1
    24e2:	81 01       	movw	r16, r2
    24e4:	15 95       	asr	r17
    24e6:	07 95       	ror	r16
    24e8:	81 e0       	ldi	r24, 0x01	; 1
    24ea:	2e 15       	cp	r18, r14
    24ec:	3f 05       	cpc	r19, r15
    24ee:	0c f4       	brge	.+2      	; 0x24f2 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x1a4>
    24f0:	7f cf       	rjmp	.-258    	; 0x23f0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    24f2:	e0 cf       	rjmp	.-64     	; 0x24b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>

000024f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>:
    24f4:	df 92       	push	r13
    24f6:	ef 92       	push	r14
    24f8:	ff 92       	push	r15
    24fa:	0f 93       	push	r16
    24fc:	1f 93       	push	r17
    24fe:	cf 93       	push	r28
    2500:	df 93       	push	r29
    2502:	7c 01       	movw	r14, r24
    2504:	d2 2e       	mov	r13, r18
    2506:	eb 01       	movw	r28, r22
    2508:	77 ff       	sbrs	r23, 7
    250a:	02 c0       	rjmp	.+4      	; 0x2510 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x1c>
    250c:	d0 e0       	ldi	r29, 0x00	; 0
    250e:	c0 e0       	ldi	r28, 0x00	; 0
    2510:	8b 01       	movw	r16, r22
    2512:	04 0f       	add	r16, r20
    2514:	11 1d       	adc	r17, r1
    2516:	01 34       	cpi	r16, 0x41	; 65
    2518:	11 05       	cpc	r17, r1
    251a:	14 f0       	brlt	.+4      	; 0x2520 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x2c>
    251c:	00 e4       	ldi	r16, 0x40	; 64
    251e:	10 e0       	ldi	r17, 0x00	; 0
    2520:	c0 17       	cp	r28, r16
    2522:	d1 07       	cpc	r29, r17
    2524:	6c f4       	brge	.+26     	; 0x2540 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x4c>
    2526:	80 e8       	ldi	r24, 0x80	; 128
    2528:	e8 16       	cp	r14, r24
    252a:	f1 04       	cpc	r15, r1
    252c:	28 f4       	brcc	.+10     	; 0x2538 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x44>
    252e:	4d 2d       	mov	r20, r13
    2530:	be 01       	movw	r22, r28
    2532:	c7 01       	movw	r24, r14
    2534:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2538:	21 96       	adiw	r28, 0x01	; 1
    253a:	c0 17       	cp	r28, r16
    253c:	d1 07       	cpc	r29, r17
    253e:	99 f7       	brne	.-26     	; 0x2526 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x32>
    2540:	df 91       	pop	r29
    2542:	cf 91       	pop	r28
    2544:	1f 91       	pop	r17
    2546:	0f 91       	pop	r16
    2548:	ff 90       	pop	r15
    254a:	ef 90       	pop	r14
    254c:	df 90       	pop	r13
    254e:	08 95       	ret

00002550 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>:
    2550:	2f 92       	push	r2
    2552:	3f 92       	push	r3
    2554:	4f 92       	push	r4
    2556:	5f 92       	push	r5
    2558:	6f 92       	push	r6
    255a:	7f 92       	push	r7
    255c:	8f 92       	push	r8
    255e:	9f 92       	push	r9
    2560:	af 92       	push	r10
    2562:	bf 92       	push	r11
    2564:	cf 92       	push	r12
    2566:	df 92       	push	r13
    2568:	ef 92       	push	r14
    256a:	ff 92       	push	r15
    256c:	0f 93       	push	r16
    256e:	1f 93       	push	r17
    2570:	cf 93       	push	r28
    2572:	df 93       	push	r29
    2574:	00 d0       	rcall	.+0      	; 0x2576 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x26>
    2576:	1f 92       	push	r1
    2578:	cd b7       	in	r28, 0x3d	; 61
    257a:	de b7       	in	r29, 0x3e	; 62
    257c:	e4 2f       	mov	r30, r20
    257e:	f0 e0       	ldi	r31, 0x00	; 0
    2580:	fb 83       	std	Y+3, r31	; 0x03
    2582:	ea 83       	std	Y+2, r30	; 0x02
    2584:	41 e0       	ldi	r20, 0x01	; 1
    2586:	50 e0       	ldi	r21, 0x00	; 0
    2588:	6a 01       	movw	r12, r20
    258a:	ce 1a       	sub	r12, r30
    258c:	df 0a       	sbc	r13, r31
    258e:	4f 01       	movw	r8, r30
    2590:	91 94       	neg	r9
    2592:	81 94       	neg	r8
    2594:	91 08       	sbc	r9, r1
    2596:	88 0c       	add	r8, r8
    2598:	99 1c       	adc	r9, r9
    259a:	ef 2b       	or	r30, r31
    259c:	09 f4       	brne	.+2      	; 0x25a0 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x50>
    259e:	6b c0       	rjmp	.+214    	; 0x2676 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    25a0:	30 2e       	mov	r3, r16
    25a2:	3b 01       	movw	r6, r22
    25a4:	2c 01       	movw	r4, r24
    25a6:	f2 2f       	mov	r31, r18
    25a8:	f1 70       	andi	r31, 0x01	; 1
    25aa:	2f 2e       	mov	r2, r31
    25ac:	22 70       	andi	r18, 0x02	; 2
    25ae:	f2 2e       	mov	r15, r18
    25b0:	b1 2c       	mov	r11, r1
    25b2:	a1 2c       	mov	r10, r1
    25b4:	01 e0       	ldi	r16, 0x01	; 1
    25b6:	10 e0       	ldi	r17, 0x00	; 0
    25b8:	43 0d       	add	r20, r3
    25ba:	49 83       	std	Y+1, r20	; 0x01
    25bc:	08 c0       	rjmp	.+16     	; 0x25ce <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    25be:	f1 10       	cpse	r15, r1
    25c0:	38 c0       	rjmp	.+112    	; 0x2632 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0xe2>
    25c2:	8a 81       	ldd	r24, Y+2	; 0x02
    25c4:	9b 81       	ldd	r25, Y+3	; 0x03
    25c6:	a8 16       	cp	r10, r24
    25c8:	b9 06       	cpc	r11, r25
    25ca:	0c f0       	brlt	.+2      	; 0x25ce <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    25cc:	54 c0       	rjmp	.+168    	; 0x2676 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    25ce:	d7 fc       	sbrc	r13, 7
    25d0:	0a c0       	rjmp	.+20     	; 0x25e6 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x96>
    25d2:	ea 81       	ldd	r30, Y+2	; 0x02
    25d4:	fb 81       	ldd	r31, Y+3	; 0x03
    25d6:	31 97       	sbiw	r30, 0x01	; 1
    25d8:	fb 83       	std	Y+3, r31	; 0x03
    25da:	ea 83       	std	Y+2, r30	; 0x02
    25dc:	f2 e0       	ldi	r31, 0x02	; 2
    25de:	8f 0e       	add	r8, r31
    25e0:	91 1c       	adc	r9, r1
    25e2:	c8 0c       	add	r12, r8
    25e4:	d9 1c       	adc	r13, r9
    25e6:	4f ef       	ldi	r20, 0xFF	; 255
    25e8:	a4 1a       	sub	r10, r20
    25ea:	b4 0a       	sbc	r11, r20
    25ec:	0e 5f       	subi	r16, 0xFE	; 254
    25ee:	1f 4f       	sbci	r17, 0xFF	; 255
    25f0:	c0 0e       	add	r12, r16
    25f2:	d1 1e       	adc	r13, r17
    25f4:	22 20       	and	r2, r2
    25f6:	19 f3       	breq	.-58     	; 0x25be <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x6e>
    25f8:	4a 81       	ldd	r20, Y+2	; 0x02
    25fa:	44 0f       	add	r20, r20
    25fc:	59 81       	ldd	r21, Y+1	; 0x01
    25fe:	45 0f       	add	r20, r21
    2600:	2e 2d       	mov	r18, r14
    2602:	b3 01       	movw	r22, r6
    2604:	8a 81       	ldd	r24, Y+2	; 0x02
    2606:	9b 81       	ldd	r25, Y+3	; 0x03
    2608:	68 1b       	sub	r22, r24
    260a:	79 0b       	sbc	r23, r25
    260c:	c2 01       	movw	r24, r4
    260e:	8a 0d       	add	r24, r10
    2610:	9b 1d       	adc	r25, r11
    2612:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2616:	2e 2d       	mov	r18, r14
    2618:	43 2d       	mov	r20, r3
    261a:	40 0f       	add	r20, r16
    261c:	b3 01       	movw	r22, r6
    261e:	6a 19       	sub	r22, r10
    2620:	7b 09       	sbc	r23, r11
    2622:	8a 81       	ldd	r24, Y+2	; 0x02
    2624:	9b 81       	ldd	r25, Y+3	; 0x03
    2626:	84 0d       	add	r24, r4
    2628:	95 1d       	adc	r25, r5
    262a:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    262e:	ff 20       	and	r15, r15
    2630:	41 f2       	breq	.-112    	; 0x25c2 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x72>
    2632:	4a 81       	ldd	r20, Y+2	; 0x02
    2634:	44 0f       	add	r20, r20
    2636:	99 81       	ldd	r25, Y+1	; 0x01
    2638:	49 0f       	add	r20, r25
    263a:	2e 2d       	mov	r18, r14
    263c:	b3 01       	movw	r22, r6
    263e:	ea 81       	ldd	r30, Y+2	; 0x02
    2640:	fb 81       	ldd	r31, Y+3	; 0x03
    2642:	6e 1b       	sub	r22, r30
    2644:	7f 0b       	sbc	r23, r31
    2646:	c2 01       	movw	r24, r4
    2648:	8a 19       	sub	r24, r10
    264a:	9b 09       	sbc	r25, r11
    264c:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2650:	2e 2d       	mov	r18, r14
    2652:	43 2d       	mov	r20, r3
    2654:	40 0f       	add	r20, r16
    2656:	b3 01       	movw	r22, r6
    2658:	6a 19       	sub	r22, r10
    265a:	7b 09       	sbc	r23, r11
    265c:	c2 01       	movw	r24, r4
    265e:	ea 81       	ldd	r30, Y+2	; 0x02
    2660:	fb 81       	ldd	r31, Y+3	; 0x03
    2662:	8e 1b       	sub	r24, r30
    2664:	9f 0b       	sbc	r25, r31
    2666:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    266a:	8a 81       	ldd	r24, Y+2	; 0x02
    266c:	9b 81       	ldd	r25, Y+3	; 0x03
    266e:	a8 16       	cp	r10, r24
    2670:	b9 06       	cpc	r11, r25
    2672:	0c f4       	brge	.+2      	; 0x2676 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    2674:	ac cf       	rjmp	.-168    	; 0x25ce <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    2676:	0f 90       	pop	r0
    2678:	0f 90       	pop	r0
    267a:	0f 90       	pop	r0
    267c:	df 91       	pop	r29
    267e:	cf 91       	pop	r28
    2680:	1f 91       	pop	r17
    2682:	0f 91       	pop	r16
    2684:	ff 90       	pop	r15
    2686:	ef 90       	pop	r14
    2688:	df 90       	pop	r13
    268a:	cf 90       	pop	r12
    268c:	bf 90       	pop	r11
    268e:	af 90       	pop	r10
    2690:	9f 90       	pop	r9
    2692:	8f 90       	pop	r8
    2694:	7f 90       	pop	r7
    2696:	6f 90       	pop	r6
    2698:	5f 90       	pop	r5
    269a:	4f 90       	pop	r4
    269c:	3f 90       	pop	r3
    269e:	2f 90       	pop	r2
    26a0:	08 95       	ret

000026a2 <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
    26a2:	af 92       	push	r10
    26a4:	bf 92       	push	r11
    26a6:	cf 92       	push	r12
    26a8:	df 92       	push	r13
    26aa:	ef 92       	push	r14
    26ac:	0f 93       	push	r16
    26ae:	1f 93       	push	r17
    26b0:	cf 93       	push	r28
    26b2:	6c 01       	movw	r12, r24
    26b4:	5b 01       	movw	r10, r22
    26b6:	c4 2f       	mov	r28, r20
    26b8:	e2 2e       	mov	r14, r18
    26ba:	44 0f       	add	r20, r20
    26bc:	4f 5f       	subi	r20, 0xFF	; 255
    26be:	6c 1b       	sub	r22, r28
    26c0:	71 09       	sbc	r23, r1
    26c2:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    26c6:	10 e0       	ldi	r17, 0x00	; 0
    26c8:	00 e0       	ldi	r16, 0x00	; 0
    26ca:	23 e0       	ldi	r18, 0x03	; 3
    26cc:	4c 2f       	mov	r20, r28
    26ce:	b5 01       	movw	r22, r10
    26d0:	c6 01       	movw	r24, r12
    26d2:	0e 94 a8 12 	call	0x2550	; 0x2550 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    26d6:	cf 91       	pop	r28
    26d8:	1f 91       	pop	r17
    26da:	0f 91       	pop	r16
    26dc:	ef 90       	pop	r14
    26de:	df 90       	pop	r13
    26e0:	cf 90       	pop	r12
    26e2:	bf 90       	pop	r11
    26e4:	af 90       	pop	r10
    26e6:	08 95       	ret

000026e8 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
    26e8:	cf 92       	push	r12
    26ea:	df 92       	push	r13
    26ec:	ff 92       	push	r15
    26ee:	0f 93       	push	r16
    26f0:	1f 93       	push	r17
    26f2:	cf 93       	push	r28
    26f4:	df 93       	push	r29
    26f6:	6c 01       	movw	r12, r24
    26f8:	eb 01       	movw	r28, r22
    26fa:	14 2f       	mov	r17, r20
    26fc:	f2 2e       	mov	r15, r18
    26fe:	60 34       	cpi	r22, 0x40	; 64
    2700:	71 05       	cpc	r23, r1
    2702:	18 f1       	brcs	.+70     	; 0x274a <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x62>
    2704:	be 01       	movw	r22, r28
    2706:	6f 0d       	add	r22, r15
    2708:	71 1d       	adc	r23, r1
    270a:	61 50       	subi	r22, 0x01	; 1
    270c:	71 09       	sbc	r23, r1
    270e:	60 34       	cpi	r22, 0x40	; 64
    2710:	71 05       	cpc	r23, r1
    2712:	28 f4       	brcc	.+10     	; 0x271e <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    2714:	20 2f       	mov	r18, r16
    2716:	41 2f       	mov	r20, r17
    2718:	c6 01       	movw	r24, r12
    271a:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    271e:	20 2f       	mov	r18, r16
    2720:	4f 2d       	mov	r20, r15
    2722:	be 01       	movw	r22, r28
    2724:	c6 01       	movw	r24, r12
    2726:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    272a:	c6 01       	movw	r24, r12
    272c:	81 0f       	add	r24, r17
    272e:	91 1d       	adc	r25, r1
    2730:	20 2f       	mov	r18, r16
    2732:	4f 2d       	mov	r20, r15
    2734:	be 01       	movw	r22, r28
    2736:	01 97       	sbiw	r24, 0x01	; 1
    2738:	df 91       	pop	r29
    273a:	cf 91       	pop	r28
    273c:	1f 91       	pop	r17
    273e:	0f 91       	pop	r16
    2740:	ff 90       	pop	r15
    2742:	df 90       	pop	r13
    2744:	cf 90       	pop	r12
    2746:	0c 94 7a 12 	jmp	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    274a:	20 2f       	mov	r18, r16
    274c:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2750:	d9 cf       	rjmp	.-78     	; 0x2704 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x1c>

00002752 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>:
    2752:	60 34       	cpi	r22, 0x40	; 64
    2754:	71 05       	cpc	r23, r1
    2756:	10 f4       	brcc	.+4      	; 0x275c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)+0xa>
    2758:	0c 94 66 0e 	jmp	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    275c:	08 95       	ret

0000275e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
    275e:	cf 92       	push	r12
    2760:	df 92       	push	r13
    2762:	ef 92       	push	r14
    2764:	ff 92       	push	r15
    2766:	0f 93       	push	r16
    2768:	1f 93       	push	r17
    276a:	cf 93       	push	r28
    276c:	df 93       	push	r29
    276e:	ec 01       	movw	r28, r24
    2770:	6b 01       	movw	r12, r22
    2772:	12 2f       	mov	r17, r18
    2774:	7c 01       	movw	r14, r24
    2776:	e4 0e       	add	r14, r20
    2778:	f1 1c       	adc	r15, r1
    277a:	8e 15       	cp	r24, r14
    277c:	9f 05       	cpc	r25, r15
    277e:	54 f4       	brge	.+20     	; 0x2794 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    2780:	20 2f       	mov	r18, r16
    2782:	41 2f       	mov	r20, r17
    2784:	b6 01       	movw	r22, r12
    2786:	ce 01       	movw	r24, r28
    2788:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    278c:	21 96       	adiw	r28, 0x01	; 1
    278e:	ce 15       	cp	r28, r14
    2790:	df 05       	cpc	r29, r15
    2792:	b1 f7       	brne	.-20     	; 0x2780 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x22>
    2794:	df 91       	pop	r29
    2796:	cf 91       	pop	r28
    2798:	1f 91       	pop	r17
    279a:	0f 91       	pop	r16
    279c:	ff 90       	pop	r15
    279e:	ef 90       	pop	r14
    27a0:	df 90       	pop	r13
    27a2:	cf 90       	pop	r12
    27a4:	08 95       	ret

000027a6 <Arduboy2Base::fillScreen(unsigned char)>:
    27a6:	ea e3       	ldi	r30, 0x3A	; 58
    27a8:	f1 e0       	ldi	r31, 0x01	; 1
    27aa:	81 11       	cpse	r24, r1
    27ac:	8f ef       	ldi	r24, 0xFF	; 255
    27ae:	00 24       	eor	r0, r0
    27b0:	81 93       	st	Z+, r24
    27b2:	81 93       	st	Z+, r24
    27b4:	81 93       	st	Z+, r24
    27b6:	81 93       	st	Z+, r24
    27b8:	03 94       	inc	r0
    27ba:	d1 f7       	brne	.-12     	; 0x27b0 <Arduboy2Base::fillScreen(unsigned char)+0xa>
    27bc:	08 95       	ret

000027be <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    27be:	4f 92       	push	r4
    27c0:	5f 92       	push	r5
    27c2:	6f 92       	push	r6
    27c4:	7f 92       	push	r7
    27c6:	8f 92       	push	r8
    27c8:	9f 92       	push	r9
    27ca:	af 92       	push	r10
    27cc:	bf 92       	push	r11
    27ce:	cf 92       	push	r12
    27d0:	df 92       	push	r13
    27d2:	ef 92       	push	r14
    27d4:	ff 92       	push	r15
    27d6:	0f 93       	push	r16
    27d8:	1f 93       	push	r17
    27da:	cf 93       	push	r28
    27dc:	df 93       	push	r29
    27de:	ec 01       	movw	r28, r24
    27e0:	6b 01       	movw	r12, r22
    27e2:	54 2e       	mov	r5, r20
    27e4:	f2 2e       	mov	r15, r18
    27e6:	10 2f       	mov	r17, r16
    27e8:	00 0f       	add	r16, r16
    27ea:	44 2e       	mov	r4, r20
    27ec:	40 1a       	sub	r4, r16
    27ee:	a1 2e       	mov	r10, r17
    27f0:	b1 2c       	mov	r11, r1
    27f2:	45 01       	movw	r8, r10
    27f4:	88 0e       	add	r8, r24
    27f6:	99 1e       	adc	r9, r25
    27f8:	60 34       	cpi	r22, 0x40	; 64
    27fa:	71 05       	cpc	r23, r1
    27fc:	08 f4       	brcc	.+2      	; 0x2800 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>
    27fe:	52 c0       	rjmp	.+164    	; 0x28a4 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xe6>
    2800:	36 01       	movw	r6, r12
    2802:	6f 0c       	add	r6, r15
    2804:	71 1c       	adc	r7, r1
    2806:	b3 01       	movw	r22, r6
    2808:	61 50       	subi	r22, 0x01	; 1
    280a:	71 09       	sbc	r23, r1
    280c:	60 34       	cpi	r22, 0x40	; 64
    280e:	71 05       	cpc	r23, r1
    2810:	28 f4       	brcc	.+10     	; 0x281c <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    2812:	2e 2d       	mov	r18, r14
    2814:	44 2d       	mov	r20, r4
    2816:	c4 01       	movw	r24, r8
    2818:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    281c:	f0 1a       	sub	r15, r16
    281e:	ca 0c       	add	r12, r10
    2820:	db 1c       	adc	r13, r11
    2822:	2e 2d       	mov	r18, r14
    2824:	4f 2d       	mov	r20, r15
    2826:	b6 01       	movw	r22, r12
    2828:	ce 01       	movw	r24, r28
    282a:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    282e:	c5 0d       	add	r28, r5
    2830:	d1 1d       	adc	r29, r1
    2832:	2e 2d       	mov	r18, r14
    2834:	4f 2d       	mov	r20, r15
    2836:	b6 01       	movw	r22, r12
    2838:	ce 01       	movw	r24, r28
    283a:	01 97       	sbiw	r24, 0x01	; 1
    283c:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2840:	0e 2d       	mov	r16, r14
    2842:	21 e0       	ldi	r18, 0x01	; 1
    2844:	41 2f       	mov	r20, r17
    2846:	b6 01       	movw	r22, r12
    2848:	c4 01       	movw	r24, r8
    284a:	0e 94 a3 10 	call	0x2146	; 0x2146 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    284e:	ca 19       	sub	r28, r10
    2850:	db 09       	sbc	r29, r11
    2852:	21 97       	sbiw	r28, 0x01	; 1
    2854:	22 e0       	ldi	r18, 0x02	; 2
    2856:	41 2f       	mov	r20, r17
    2858:	b6 01       	movw	r22, r12
    285a:	ce 01       	movw	r24, r28
    285c:	0e 94 a3 10 	call	0x2146	; 0x2146 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2860:	6a 18       	sub	r6, r10
    2862:	7b 08       	sbc	r7, r11
    2864:	81 e0       	ldi	r24, 0x01	; 1
    2866:	68 1a       	sub	r6, r24
    2868:	71 08       	sbc	r7, r1
    286a:	24 e0       	ldi	r18, 0x04	; 4
    286c:	41 2f       	mov	r20, r17
    286e:	b3 01       	movw	r22, r6
    2870:	ce 01       	movw	r24, r28
    2872:	0e 94 a3 10 	call	0x2146	; 0x2146 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2876:	28 e0       	ldi	r18, 0x08	; 8
    2878:	41 2f       	mov	r20, r17
    287a:	b3 01       	movw	r22, r6
    287c:	c4 01       	movw	r24, r8
    287e:	0e 94 a3 10 	call	0x2146	; 0x2146 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2882:	df 91       	pop	r29
    2884:	cf 91       	pop	r28
    2886:	1f 91       	pop	r17
    2888:	0f 91       	pop	r16
    288a:	ff 90       	pop	r15
    288c:	ef 90       	pop	r14
    288e:	df 90       	pop	r13
    2890:	cf 90       	pop	r12
    2892:	bf 90       	pop	r11
    2894:	af 90       	pop	r10
    2896:	9f 90       	pop	r9
    2898:	8f 90       	pop	r8
    289a:	7f 90       	pop	r7
    289c:	6f 90       	pop	r6
    289e:	5f 90       	pop	r5
    28a0:	4f 90       	pop	r4
    28a2:	08 95       	ret
    28a4:	2e 2d       	mov	r18, r14
    28a6:	44 2d       	mov	r20, r4
    28a8:	c4 01       	movw	r24, r8
    28aa:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    28ae:	a8 cf       	rjmp	.-176    	; 0x2800 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>

000028b0 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    28b0:	4f 92       	push	r4
    28b2:	5f 92       	push	r5
    28b4:	6f 92       	push	r6
    28b6:	7f 92       	push	r7
    28b8:	8f 92       	push	r8
    28ba:	9f 92       	push	r9
    28bc:	af 92       	push	r10
    28be:	bf 92       	push	r11
    28c0:	cf 92       	push	r12
    28c2:	df 92       	push	r13
    28c4:	ef 92       	push	r14
    28c6:	ff 92       	push	r15
    28c8:	0f 93       	push	r16
    28ca:	1f 93       	push	r17
    28cc:	cf 93       	push	r28
    28ce:	df 93       	push	r29
    28d0:	3c 01       	movw	r6, r24
    28d2:	6b 01       	movw	r12, r22
    28d4:	54 2e       	mov	r5, r20
    28d6:	42 2e       	mov	r4, r18
    28d8:	80 2e       	mov	r8, r16
    28da:	9e 2c       	mov	r9, r14
    28dc:	10 e0       	ldi	r17, 0x00	; 0
    28de:	58 01       	movw	r10, r16
    28e0:	a8 0e       	add	r10, r24
    28e2:	b9 1e       	adc	r11, r25
    28e4:	80 2f       	mov	r24, r16
    28e6:	88 0f       	add	r24, r24
    28e8:	e4 2e       	mov	r14, r20
    28ea:	e8 1a       	sub	r14, r24
    28ec:	ea 0c       	add	r14, r10
    28ee:	fb 2c       	mov	r15, r11
    28f0:	f1 1c       	adc	r15, r1
    28f2:	ae 14       	cp	r10, r14
    28f4:	bf 04       	cpc	r11, r15
    28f6:	5c f4       	brge	.+22     	; 0x290e <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    28f8:	e5 01       	movw	r28, r10
    28fa:	29 2d       	mov	r18, r9
    28fc:	44 2d       	mov	r20, r4
    28fe:	b6 01       	movw	r22, r12
    2900:	ce 01       	movw	r24, r28
    2902:	0e 94 7a 12 	call	0x24f4	; 0x24f4 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2906:	21 96       	adiw	r28, 0x01	; 1
    2908:	ce 15       	cp	r28, r14
    290a:	df 05       	cpc	r29, r15
    290c:	b1 f7       	brne	.-20     	; 0x28fa <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x4a>
    290e:	c4 2d       	mov	r28, r4
    2910:	d0 e0       	ldi	r29, 0x00	; 0
    2912:	c8 01       	movw	r24, r16
    2914:	88 0f       	add	r24, r24
    2916:	99 1f       	adc	r25, r25
    2918:	c8 1b       	sub	r28, r24
    291a:	d9 0b       	sbc	r29, r25
    291c:	21 97       	sbiw	r28, 0x01	; 1
    291e:	c0 0e       	add	r12, r16
    2920:	d1 1e       	adc	r13, r17
    2922:	65 0c       	add	r6, r5
    2924:	71 1c       	adc	r7, r1
    2926:	c3 01       	movw	r24, r6
    2928:	80 1b       	sub	r24, r16
    292a:	91 0b       	sbc	r25, r17
    292c:	e9 2c       	mov	r14, r9
    292e:	8e 01       	movw	r16, r28
    2930:	21 e0       	ldi	r18, 0x01	; 1
    2932:	48 2d       	mov	r20, r8
    2934:	b6 01       	movw	r22, r12
    2936:	01 97       	sbiw	r24, 0x01	; 1
    2938:	0e 94 a8 12 	call	0x2550	; 0x2550 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    293c:	22 e0       	ldi	r18, 0x02	; 2
    293e:	48 2d       	mov	r20, r8
    2940:	b6 01       	movw	r22, r12
    2942:	c5 01       	movw	r24, r10
    2944:	0e 94 a8 12 	call	0x2550	; 0x2550 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    2948:	df 91       	pop	r29
    294a:	cf 91       	pop	r28
    294c:	1f 91       	pop	r17
    294e:	0f 91       	pop	r16
    2950:	ff 90       	pop	r15
    2952:	ef 90       	pop	r14
    2954:	df 90       	pop	r13
    2956:	cf 90       	pop	r12
    2958:	bf 90       	pop	r11
    295a:	af 90       	pop	r10
    295c:	9f 90       	pop	r9
    295e:	8f 90       	pop	r8
    2960:	7f 90       	pop	r7
    2962:	6f 90       	pop	r6
    2964:	5f 90       	pop	r5
    2966:	4f 90       	pop	r4
    2968:	08 95       	ret

0000296a <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>:
    296a:	4f 92       	push	r4
    296c:	5f 92       	push	r5
    296e:	6f 92       	push	r6
    2970:	7f 92       	push	r7
    2972:	8f 92       	push	r8
    2974:	9f 92       	push	r9
    2976:	af 92       	push	r10
    2978:	bf 92       	push	r11
    297a:	cf 92       	push	r12
    297c:	ef 92       	push	r14
    297e:	ff 92       	push	r15
    2980:	0f 93       	push	r16
    2982:	1f 93       	push	r17
    2984:	cf 93       	push	r28
    2986:	df 93       	push	r29
    2988:	ec 01       	movw	r28, r24
    298a:	5b 01       	movw	r10, r22
    298c:	4a 01       	movw	r8, r20
    298e:	39 01       	movw	r6, r18
    2990:	28 01       	movw	r4, r16
    2992:	0c 2d       	mov	r16, r12
    2994:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    2998:	97 01       	movw	r18, r14
    299a:	a2 01       	movw	r20, r4
    299c:	b3 01       	movw	r22, r6
    299e:	c4 01       	movw	r24, r8
    29a0:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    29a4:	95 01       	movw	r18, r10
    29a6:	ae 01       	movw	r20, r28
    29a8:	b7 01       	movw	r22, r14
    29aa:	c2 01       	movw	r24, r4
    29ac:	0e 94 a7 11 	call	0x234e	; 0x234e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    29b0:	df 91       	pop	r29
    29b2:	cf 91       	pop	r28
    29b4:	1f 91       	pop	r17
    29b6:	0f 91       	pop	r16
    29b8:	ff 90       	pop	r15
    29ba:	ef 90       	pop	r14
    29bc:	cf 90       	pop	r12
    29be:	bf 90       	pop	r11
    29c0:	af 90       	pop	r10
    29c2:	9f 90       	pop	r9
    29c4:	8f 90       	pop	r8
    29c6:	7f 90       	pop	r7
    29c8:	6f 90       	pop	r6
    29ca:	5f 90       	pop	r5
    29cc:	4f 90       	pop	r4
    29ce:	08 95       	ret

000029d0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>:
    29d0:	2f 92       	push	r2
    29d2:	3f 92       	push	r3
    29d4:	4f 92       	push	r4
    29d6:	5f 92       	push	r5
    29d8:	6f 92       	push	r6
    29da:	7f 92       	push	r7
    29dc:	8f 92       	push	r8
    29de:	9f 92       	push	r9
    29e0:	af 92       	push	r10
    29e2:	bf 92       	push	r11
    29e4:	cf 92       	push	r12
    29e6:	df 92       	push	r13
    29e8:	ef 92       	push	r14
    29ea:	ff 92       	push	r15
    29ec:	0f 93       	push	r16
    29ee:	1f 93       	push	r17
    29f0:	cf 93       	push	r28
    29f2:	df 93       	push	r29
    29f4:	cd b7       	in	r28, 0x3d	; 61
    29f6:	de b7       	in	r29, 0x3e	; 62
    29f8:	61 97       	sbiw	r28, 0x11	; 17
    29fa:	0f b6       	in	r0, 0x3f	; 63
    29fc:	f8 94       	cli
    29fe:	de bf       	out	0x3e, r29	; 62
    2a00:	0f be       	out	0x3f, r0	; 63
    2a02:	cd bf       	out	0x3d, r28	; 61
    2a04:	5c 01       	movw	r10, r24
    2a06:	7a 83       	std	Y+2, r23	; 0x02
    2a08:	69 83       	std	Y+1, r22	; 0x01
    2a0a:	4a 01       	movw	r8, r20
    2a0c:	cb 86       	std	Y+11, r12	; 0x0b
    2a0e:	26 17       	cp	r18, r22
    2a10:	37 07       	cpc	r19, r23
    2a12:	84 f5       	brge	.+96     	; 0x2a74 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xa4>
    2a14:	e6 16       	cp	r14, r22
    2a16:	f7 06       	cpc	r15, r23
    2a18:	0c f0       	brlt	.+2      	; 0x2a1c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x4c>
    2a1a:	b8 c0       	rjmp	.+368    	; 0x2b8c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1bc>
    2a1c:	e2 16       	cp	r14, r18
    2a1e:	f3 06       	cpc	r15, r19
    2a20:	0c f0       	brlt	.+2      	; 0x2a24 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x54>
    2a22:	71 c1       	rjmp	.+738    	; 0x2d06 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x336>
    2a24:	ca 01       	movw	r24, r20
    2a26:	80 1b       	sub	r24, r16
    2a28:	91 0b       	sbc	r25, r17
    2a2a:	9e 83       	std	Y+6, r25	; 0x06
    2a2c:	8d 83       	std	Y+5, r24	; 0x05
    2a2e:	a9 01       	movw	r20, r18
    2a30:	4e 19       	sub	r20, r14
    2a32:	5f 09       	sbc	r21, r15
    2a34:	58 87       	std	Y+8, r21	; 0x08
    2a36:	4f 83       	std	Y+7, r20	; 0x07
    2a38:	15 01       	movw	r2, r10
    2a3a:	20 1a       	sub	r2, r16
    2a3c:	31 0a       	sbc	r3, r17
    2a3e:	49 80       	ldd	r4, Y+1	; 0x01
    2a40:	5a 80       	ldd	r5, Y+2	; 0x02
    2a42:	4e 18       	sub	r4, r14
    2a44:	5f 08       	sbc	r5, r15
    2a46:	c5 01       	movw	r24, r10
    2a48:	88 19       	sub	r24, r8
    2a4a:	99 09       	sbc	r25, r9
    2a4c:	9c 83       	std	Y+4, r25	; 0x04
    2a4e:	8b 83       	std	Y+3, r24	; 0x03
    2a50:	c9 80       	ldd	r12, Y+1	; 0x01
    2a52:	da 80       	ldd	r13, Y+2	; 0x02
    2a54:	c2 1a       	sub	r12, r18
    2a56:	d3 0a       	sbc	r13, r19
    2a58:	3d 87       	std	Y+13, r19	; 0x0d
    2a5a:	2c 87       	std	Y+12, r18	; 0x0c
    2a5c:	9e 2d       	mov	r25, r14
    2a5e:	8f 2d       	mov	r24, r15
    2a60:	e9 80       	ldd	r14, Y+1	; 0x01
    2a62:	fa 80       	ldd	r15, Y+2	; 0x02
    2a64:	99 83       	std	Y+1, r25	; 0x01
    2a66:	8a 83       	std	Y+2, r24	; 0x02
    2a68:	58 01       	movw	r10, r16
    2a6a:	2c 85       	ldd	r18, Y+12	; 0x0c
    2a6c:	3d 85       	ldd	r19, Y+13	; 0x0d
    2a6e:	21 50       	subi	r18, 0x01	; 1
    2a70:	31 09       	sbc	r19, r1
    2a72:	37 c0       	rjmp	.+110    	; 0x2ae2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x112>
    2a74:	e2 16       	cp	r14, r18
    2a76:	f3 06       	cpc	r15, r19
    2a78:	0c f0       	brlt	.+2      	; 0x2a7c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xac>
    2a7a:	93 c0       	rjmp	.+294    	; 0x2ba2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1d2>
    2a7c:	49 81       	ldd	r20, Y+1	; 0x01
    2a7e:	5a 81       	ldd	r21, Y+2	; 0x02
    2a80:	e4 16       	cp	r14, r20
    2a82:	f5 06       	cpc	r15, r21
    2a84:	0c f0       	brlt	.+2      	; 0x2a88 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xb8>
    2a86:	75 c0       	rjmp	.+234    	; 0x2b72 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1a2>
    2a88:	99 81       	ldd	r25, Y+1	; 0x01
    2a8a:	8a 81       	ldd	r24, Y+2	; 0x02
    2a8c:	fa 82       	std	Y+2, r15	; 0x02
    2a8e:	e9 82       	std	Y+1, r14	; 0x01
    2a90:	79 01       	movw	r14, r18
    2a92:	29 2f       	mov	r18, r25
    2a94:	38 2f       	mov	r19, r24
    2a96:	9a 2d       	mov	r25, r10
    2a98:	8b 2d       	mov	r24, r11
    2a9a:	58 01       	movw	r10, r16
    2a9c:	84 01       	movw	r16, r8
    2a9e:	89 2e       	mov	r8, r25
    2aa0:	98 2e       	mov	r9, r24
    2aa2:	a4 01       	movw	r20, r8
    2aa4:	4a 19       	sub	r20, r10
    2aa6:	5b 09       	sbc	r21, r11
    2aa8:	5e 83       	std	Y+6, r21	; 0x06
    2aaa:	4d 83       	std	Y+5, r20	; 0x05
    2aac:	c9 01       	movw	r24, r18
    2aae:	49 81       	ldd	r20, Y+1	; 0x01
    2ab0:	5a 81       	ldd	r21, Y+2	; 0x02
    2ab2:	84 1b       	sub	r24, r20
    2ab4:	95 0b       	sbc	r25, r21
    2ab6:	98 87       	std	Y+8, r25	; 0x08
    2ab8:	8f 83       	std	Y+7, r24	; 0x07
    2aba:	18 01       	movw	r2, r16
    2abc:	2a 18       	sub	r2, r10
    2abe:	3b 08       	sbc	r3, r11
    2ac0:	27 01       	movw	r4, r14
    2ac2:	44 1a       	sub	r4, r20
    2ac4:	55 0a       	sbc	r5, r21
    2ac6:	c8 01       	movw	r24, r16
    2ac8:	88 19       	sub	r24, r8
    2aca:	99 09       	sbc	r25, r9
    2acc:	9c 83       	std	Y+4, r25	; 0x04
    2ace:	8b 83       	std	Y+3, r24	; 0x03
    2ad0:	67 01       	movw	r12, r14
    2ad2:	c2 1a       	sub	r12, r18
    2ad4:	d3 0a       	sbc	r13, r19
    2ad6:	e2 16       	cp	r14, r18
    2ad8:	f3 06       	cpc	r15, r19
    2ada:	09 f0       	breq	.+2      	; 0x2ade <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x10e>
    2adc:	37 c1       	rjmp	.+622    	; 0x2d4c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x37c>
    2ade:	fd 86       	std	Y+13, r15	; 0x0d
    2ae0:	ec 86       	std	Y+12, r14	; 0x0c
    2ae2:	49 81       	ldd	r20, Y+1	; 0x01
    2ae4:	5a 81       	ldd	r21, Y+2	; 0x02
    2ae6:	24 17       	cp	r18, r20
    2ae8:	35 07       	cpc	r19, r21
    2aea:	0c f4       	brge	.+2      	; 0x2aee <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x11e>
    2aec:	32 c1       	rjmp	.+612    	; 0x2d52 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x382>
    2aee:	c9 01       	movw	r24, r18
    2af0:	01 96       	adiw	r24, 0x01	; 1
    2af2:	9a 87       	std	Y+10, r25	; 0x0a
    2af4:	89 87       	std	Y+9, r24	; 0x09
    2af6:	59 8b       	std	Y+17, r21	; 0x11
    2af8:	48 8b       	std	Y+16, r20	; 0x10
    2afa:	71 2c       	mov	r7, r1
    2afc:	61 2c       	mov	r6, r1
    2afe:	10 e0       	ldi	r17, 0x00	; 0
    2b00:	00 e0       	ldi	r16, 0x00	; 0
    2b02:	ff 86       	std	Y+15, r15	; 0x0f
    2b04:	ee 86       	std	Y+14, r14	; 0x0e
    2b06:	fb 84       	ldd	r15, Y+11	; 0x0b
    2b08:	0b c0       	rjmp	.+22     	; 0x2b20 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2b0a:	88 89       	ldd	r24, Y+16	; 0x10
    2b0c:	99 89       	ldd	r25, Y+17	; 0x11
    2b0e:	01 96       	adiw	r24, 0x01	; 1
    2b10:	99 8b       	std	Y+17, r25	; 0x11
    2b12:	88 8b       	std	Y+16, r24	; 0x10
    2b14:	29 85       	ldd	r18, Y+9	; 0x09
    2b16:	3a 85       	ldd	r19, Y+10	; 0x0a
    2b18:	82 17       	cp	r24, r18
    2b1a:	93 07       	cpc	r25, r19
    2b1c:	09 f4       	brne	.+2      	; 0x2b20 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2b1e:	72 c0       	rjmp	.+228    	; 0x2c04 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x234>
    2b20:	c8 01       	movw	r24, r16
    2b22:	6f 81       	ldd	r22, Y+7	; 0x07
    2b24:	78 85       	ldd	r23, Y+8	; 0x08
    2b26:	0e 94 f2 21 	call	0x43e4	; 0x43e4 <__divmodhi4>
    2b2a:	9b 01       	movw	r18, r22
    2b2c:	2a 0d       	add	r18, r10
    2b2e:	3b 1d       	adc	r19, r11
    2b30:	c3 01       	movw	r24, r6
    2b32:	b2 01       	movw	r22, r4
    2b34:	0e 94 f2 21 	call	0x43e4	; 0x43e4 <__divmodhi4>
    2b38:	cb 01       	movw	r24, r22
    2b3a:	8a 0d       	add	r24, r10
    2b3c:	9b 1d       	adc	r25, r11
    2b3e:	4d 81       	ldd	r20, Y+5	; 0x05
    2b40:	5e 81       	ldd	r21, Y+6	; 0x06
    2b42:	04 0f       	add	r16, r20
    2b44:	15 1f       	adc	r17, r21
    2b46:	62 0c       	add	r6, r2
    2b48:	73 1c       	adc	r7, r3
    2b4a:	82 17       	cp	r24, r18
    2b4c:	93 07       	cpc	r25, r19
    2b4e:	1c f0       	brlt	.+6      	; 0x2b56 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x186>
    2b50:	58 2f       	mov	r21, r24
    2b52:	c9 01       	movw	r24, r18
    2b54:	25 2f       	mov	r18, r21
    2b56:	48 89       	ldd	r20, Y+16	; 0x10
    2b58:	59 89       	ldd	r21, Y+17	; 0x11
    2b5a:	40 34       	cpi	r20, 0x40	; 64
    2b5c:	51 05       	cpc	r21, r1
    2b5e:	a8 f6       	brcc	.-86     	; 0x2b0a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2b60:	41 e0       	ldi	r20, 0x01	; 1
    2b62:	42 0f       	add	r20, r18
    2b64:	48 1b       	sub	r20, r24
    2b66:	2f 2d       	mov	r18, r15
    2b68:	68 89       	ldd	r22, Y+16	; 0x10
    2b6a:	79 89       	ldd	r23, Y+17	; 0x11
    2b6c:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2b70:	cc cf       	rjmp	.-104    	; 0x2b0a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2b72:	92 2f       	mov	r25, r18
    2b74:	83 2f       	mov	r24, r19
    2b76:	9a 01       	movw	r18, r20
    2b78:	fa 82       	std	Y+2, r15	; 0x02
    2b7a:	e9 82       	std	Y+1, r14	; 0x01
    2b7c:	e9 2e       	mov	r14, r25
    2b7e:	f8 2e       	mov	r15, r24
    2b80:	98 2d       	mov	r25, r8
    2b82:	89 2d       	mov	r24, r9
    2b84:	45 01       	movw	r8, r10
    2b86:	58 01       	movw	r10, r16
    2b88:	09 2f       	mov	r16, r25
    2b8a:	18 2f       	mov	r17, r24
    2b8c:	99 81       	ldd	r25, Y+1	; 0x01
    2b8e:	8a 81       	ldd	r24, Y+2	; 0x02
    2b90:	3a 83       	std	Y+2, r19	; 0x02
    2b92:	29 83       	std	Y+1, r18	; 0x01
    2b94:	29 2f       	mov	r18, r25
    2b96:	38 2f       	mov	r19, r24
    2b98:	9a 2d       	mov	r25, r10
    2b9a:	8b 2d       	mov	r24, r11
    2b9c:	54 01       	movw	r10, r8
    2b9e:	89 2e       	mov	r8, r25
    2ba0:	98 2e       	mov	r9, r24
    2ba2:	49 81       	ldd	r20, Y+1	; 0x01
    2ba4:	5a 81       	ldd	r21, Y+2	; 0x02
    2ba6:	4e 15       	cp	r20, r14
    2ba8:	5f 05       	cpc	r21, r15
    2baa:	09 f0       	breq	.+2      	; 0x2bae <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1de>
    2bac:	7a cf       	rjmp	.-268    	; 0x2aa2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xd2>
    2bae:	8a 14       	cp	r8, r10
    2bb0:	9b 04       	cpc	r9, r11
    2bb2:	2c f4       	brge	.+10     	; 0x2bbe <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1ee>
    2bb4:	9a 2d       	mov	r25, r10
    2bb6:	8b 2d       	mov	r24, r11
    2bb8:	54 01       	movw	r10, r8
    2bba:	89 2e       	mov	r8, r25
    2bbc:	98 2e       	mov	r9, r24
    2bbe:	0a 15       	cp	r16, r10
    2bc0:	1b 05       	cpc	r17, r11
    2bc2:	0c f0       	brlt	.+2      	; 0x2bc6 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1f6>
    2bc4:	75 c0       	rjmp	.+234    	; 0x2cb0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e0>
    2bc6:	89 81       	ldd	r24, Y+1	; 0x01
    2bc8:	9a 81       	ldd	r25, Y+2	; 0x02
    2bca:	80 34       	cpi	r24, 0x40	; 64
    2bcc:	91 05       	cpc	r25, r1
    2bce:	08 f4       	brcc	.+2      	; 0x2bd2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2bd0:	7a c0       	rjmp	.+244    	; 0x2cc6 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2bd2:	61 96       	adiw	r28, 0x11	; 17
    2bd4:	0f b6       	in	r0, 0x3f	; 63
    2bd6:	f8 94       	cli
    2bd8:	de bf       	out	0x3e, r29	; 62
    2bda:	0f be       	out	0x3f, r0	; 63
    2bdc:	cd bf       	out	0x3d, r28	; 61
    2bde:	df 91       	pop	r29
    2be0:	cf 91       	pop	r28
    2be2:	1f 91       	pop	r17
    2be4:	0f 91       	pop	r16
    2be6:	ff 90       	pop	r15
    2be8:	ef 90       	pop	r14
    2bea:	df 90       	pop	r13
    2bec:	cf 90       	pop	r12
    2bee:	bf 90       	pop	r11
    2bf0:	af 90       	pop	r10
    2bf2:	9f 90       	pop	r9
    2bf4:	8f 90       	pop	r8
    2bf6:	7f 90       	pop	r7
    2bf8:	6f 90       	pop	r6
    2bfa:	5f 90       	pop	r5
    2bfc:	4f 90       	pop	r4
    2bfe:	3f 90       	pop	r3
    2c00:	2f 90       	pop	r2
    2c02:	08 95       	ret
    2c04:	ee 84       	ldd	r14, Y+14	; 0x0e
    2c06:	ff 84       	ldd	r15, Y+15	; 0x0f
    2c08:	49 81       	ldd	r20, Y+1	; 0x01
    2c0a:	5a 81       	ldd	r21, Y+2	; 0x02
    2c0c:	84 1b       	sub	r24, r20
    2c0e:	95 0b       	sbc	r25, r21
    2c10:	82 9d       	mul	r24, r2
    2c12:	30 01       	movw	r6, r0
    2c14:	83 9d       	mul	r24, r3
    2c16:	70 0c       	add	r7, r0
    2c18:	92 9d       	mul	r25, r2
    2c1a:	70 0c       	add	r7, r0
    2c1c:	11 24       	eor	r1, r1
    2c1e:	88 89       	ldd	r24, Y+16	; 0x10
    2c20:	99 89       	ldd	r25, Y+17	; 0x11
    2c22:	2c 85       	ldd	r18, Y+12	; 0x0c
    2c24:	3d 85       	ldd	r19, Y+13	; 0x0d
    2c26:	82 1b       	sub	r24, r18
    2c28:	93 0b       	sbc	r25, r19
    2c2a:	4b 81       	ldd	r20, Y+3	; 0x03
    2c2c:	5c 81       	ldd	r21, Y+4	; 0x04
    2c2e:	84 9f       	mul	r24, r20
    2c30:	80 01       	movw	r16, r0
    2c32:	85 9f       	mul	r24, r21
    2c34:	10 0d       	add	r17, r0
    2c36:	94 9f       	mul	r25, r20
    2c38:	10 0d       	add	r17, r0
    2c3a:	11 24       	eor	r1, r1
    2c3c:	88 89       	ldd	r24, Y+16	; 0x10
    2c3e:	99 89       	ldd	r25, Y+17	; 0x11
    2c40:	e8 16       	cp	r14, r24
    2c42:	f9 06       	cpc	r15, r25
    2c44:	34 f2       	brlt	.-116    	; 0x2bd2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2c46:	9f ef       	ldi	r25, 0xFF	; 255
    2c48:	e9 1a       	sub	r14, r25
    2c4a:	f9 0a       	sbc	r15, r25
    2c4c:	09 c0       	rjmp	.+18     	; 0x2c60 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2c4e:	88 89       	ldd	r24, Y+16	; 0x10
    2c50:	99 89       	ldd	r25, Y+17	; 0x11
    2c52:	01 96       	adiw	r24, 0x01	; 1
    2c54:	99 8b       	std	Y+17, r25	; 0x11
    2c56:	88 8b       	std	Y+16, r24	; 0x10
    2c58:	8e 15       	cp	r24, r14
    2c5a:	9f 05       	cpc	r25, r15
    2c5c:	09 f4       	brne	.+2      	; 0x2c60 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2c5e:	b9 cf       	rjmp	.-142    	; 0x2bd2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2c60:	c8 01       	movw	r24, r16
    2c62:	b6 01       	movw	r22, r12
    2c64:	0e 94 f2 21 	call	0x43e4	; 0x43e4 <__divmodhi4>
    2c68:	9b 01       	movw	r18, r22
    2c6a:	28 0d       	add	r18, r8
    2c6c:	39 1d       	adc	r19, r9
    2c6e:	c3 01       	movw	r24, r6
    2c70:	b2 01       	movw	r22, r4
    2c72:	0e 94 f2 21 	call	0x43e4	; 0x43e4 <__divmodhi4>
    2c76:	cb 01       	movw	r24, r22
    2c78:	8a 0d       	add	r24, r10
    2c7a:	9b 1d       	adc	r25, r11
    2c7c:	4b 81       	ldd	r20, Y+3	; 0x03
    2c7e:	5c 81       	ldd	r21, Y+4	; 0x04
    2c80:	04 0f       	add	r16, r20
    2c82:	15 1f       	adc	r17, r21
    2c84:	62 0c       	add	r6, r2
    2c86:	73 1c       	adc	r7, r3
    2c88:	82 17       	cp	r24, r18
    2c8a:	93 07       	cpc	r25, r19
    2c8c:	1c f0       	brlt	.+6      	; 0x2c94 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2c4>
    2c8e:	58 2f       	mov	r21, r24
    2c90:	c9 01       	movw	r24, r18
    2c92:	25 2f       	mov	r18, r21
    2c94:	48 89       	ldd	r20, Y+16	; 0x10
    2c96:	59 89       	ldd	r21, Y+17	; 0x11
    2c98:	40 34       	cpi	r20, 0x40	; 64
    2c9a:	51 05       	cpc	r21, r1
    2c9c:	c0 f6       	brcc	.-80     	; 0x2c4e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2c9e:	41 e0       	ldi	r20, 0x01	; 1
    2ca0:	42 0f       	add	r20, r18
    2ca2:	48 1b       	sub	r20, r24
    2ca4:	2b 85       	ldd	r18, Y+11	; 0x0b
    2ca6:	68 89       	ldd	r22, Y+16	; 0x10
    2ca8:	79 89       	ldd	r23, Y+17	; 0x11
    2caa:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2cae:	cf cf       	rjmp	.-98     	; 0x2c4e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2cb0:	80 16       	cp	r8, r16
    2cb2:	91 06       	cpc	r9, r17
    2cb4:	0c f4       	brge	.+2      	; 0x2cb8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e8>
    2cb6:	48 01       	movw	r8, r16
    2cb8:	85 01       	movw	r16, r10
    2cba:	89 81       	ldd	r24, Y+1	; 0x01
    2cbc:	9a 81       	ldd	r25, Y+2	; 0x02
    2cbe:	80 34       	cpi	r24, 0x40	; 64
    2cc0:	91 05       	cpc	r25, r1
    2cc2:	08 f0       	brcs	.+2      	; 0x2cc6 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2cc4:	86 cf       	rjmp	.-244    	; 0x2bd2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2cc6:	41 e0       	ldi	r20, 0x01	; 1
    2cc8:	48 0d       	add	r20, r8
    2cca:	40 1b       	sub	r20, r16
    2ccc:	2b 85       	ldd	r18, Y+11	; 0x0b
    2cce:	bc 01       	movw	r22, r24
    2cd0:	c8 01       	movw	r24, r16
    2cd2:	61 96       	adiw	r28, 0x11	; 17
    2cd4:	0f b6       	in	r0, 0x3f	; 63
    2cd6:	f8 94       	cli
    2cd8:	de bf       	out	0x3e, r29	; 62
    2cda:	0f be       	out	0x3f, r0	; 63
    2cdc:	cd bf       	out	0x3d, r28	; 61
    2cde:	df 91       	pop	r29
    2ce0:	cf 91       	pop	r28
    2ce2:	1f 91       	pop	r17
    2ce4:	0f 91       	pop	r16
    2ce6:	ff 90       	pop	r15
    2ce8:	ef 90       	pop	r14
    2cea:	df 90       	pop	r13
    2cec:	cf 90       	pop	r12
    2cee:	bf 90       	pop	r11
    2cf0:	af 90       	pop	r10
    2cf2:	9f 90       	pop	r9
    2cf4:	8f 90       	pop	r8
    2cf6:	7f 90       	pop	r7
    2cf8:	6f 90       	pop	r6
    2cfa:	5f 90       	pop	r5
    2cfc:	4f 90       	pop	r4
    2cfe:	3f 90       	pop	r3
    2d00:	2f 90       	pop	r2
    2d02:	0c 94 66 0e 	jmp	0x1ccc	; 0x1ccc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2d06:	a8 01       	movw	r20, r16
    2d08:	48 19       	sub	r20, r8
    2d0a:	59 09       	sbc	r21, r9
    2d0c:	5e 83       	std	Y+6, r21	; 0x06
    2d0e:	4d 83       	std	Y+5, r20	; 0x05
    2d10:	c7 01       	movw	r24, r14
    2d12:	82 1b       	sub	r24, r18
    2d14:	93 0b       	sbc	r25, r19
    2d16:	98 87       	std	Y+8, r25	; 0x08
    2d18:	8f 83       	std	Y+7, r24	; 0x07
    2d1a:	15 01       	movw	r2, r10
    2d1c:	28 18       	sub	r2, r8
    2d1e:	39 08       	sbc	r3, r9
    2d20:	49 80       	ldd	r4, Y+1	; 0x01
    2d22:	5a 80       	ldd	r5, Y+2	; 0x02
    2d24:	42 1a       	sub	r4, r18
    2d26:	53 0a       	sbc	r5, r19
    2d28:	a5 01       	movw	r20, r10
    2d2a:	40 1b       	sub	r20, r16
    2d2c:	51 0b       	sbc	r21, r17
    2d2e:	5c 83       	std	Y+4, r21	; 0x04
    2d30:	4b 83       	std	Y+3, r20	; 0x03
    2d32:	c9 80       	ldd	r12, Y+1	; 0x01
    2d34:	da 80       	ldd	r13, Y+2	; 0x02
    2d36:	ce 18       	sub	r12, r14
    2d38:	df 08       	sbc	r13, r15
    2d3a:	fd 86       	std	Y+13, r15	; 0x0d
    2d3c:	ec 86       	std	Y+12, r14	; 0x0c
    2d3e:	e9 80       	ldd	r14, Y+1	; 0x01
    2d40:	fa 80       	ldd	r15, Y+2	; 0x02
    2d42:	3a 83       	std	Y+2, r19	; 0x02
    2d44:	29 83       	std	Y+1, r18	; 0x01
    2d46:	54 01       	movw	r10, r8
    2d48:	48 01       	movw	r8, r16
    2d4a:	8f ce       	rjmp	.-738    	; 0x2a6a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2d4c:	3d 87       	std	Y+13, r19	; 0x0d
    2d4e:	2c 87       	std	Y+12, r18	; 0x0c
    2d50:	8c ce       	rjmp	.-744    	; 0x2a6a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2d52:	89 81       	ldd	r24, Y+1	; 0x01
    2d54:	9a 81       	ldd	r25, Y+2	; 0x02
    2d56:	99 8b       	std	Y+17, r25	; 0x11
    2d58:	88 8b       	std	Y+16, r24	; 0x10
    2d5a:	71 2c       	mov	r7, r1
    2d5c:	61 2c       	mov	r6, r1
    2d5e:	5f cf       	rjmp	.-322    	; 0x2c1e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x24e>

00002d60 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2d60:	2f 92       	push	r2
    2d62:	3f 92       	push	r3
    2d64:	4f 92       	push	r4
    2d66:	5f 92       	push	r5
    2d68:	6f 92       	push	r6
    2d6a:	7f 92       	push	r7
    2d6c:	8f 92       	push	r8
    2d6e:	9f 92       	push	r9
    2d70:	af 92       	push	r10
    2d72:	bf 92       	push	r11
    2d74:	cf 92       	push	r12
    2d76:	df 92       	push	r13
    2d78:	ef 92       	push	r14
    2d7a:	ff 92       	push	r15
    2d7c:	0f 93       	push	r16
    2d7e:	1f 93       	push	r17
    2d80:	cf 93       	push	r28
    2d82:	df 93       	push	r29
    2d84:	9e 2c       	mov	r9, r14
    2d86:	30 e0       	ldi	r19, 0x00	; 0
    2d88:	f9 01       	movw	r30, r18
    2d8a:	e8 0f       	add	r30, r24
    2d8c:	f9 1f       	adc	r31, r25
    2d8e:	1e 16       	cp	r1, r30
    2d90:	1f 06       	cpc	r1, r31
    2d92:	0c f0       	brlt	.+2      	; 0x2d96 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x36>
    2d94:	c0 c0       	rjmp	.+384    	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2d96:	80 38       	cpi	r24, 0x80	; 128
    2d98:	91 05       	cpc	r25, r1
    2d9a:	0c f0       	brlt	.+2      	; 0x2d9e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e>
    2d9c:	bc c0       	rjmp	.+376    	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2d9e:	fb 01       	movw	r30, r22
    2da0:	e0 0f       	add	r30, r16
    2da2:	f1 1d       	adc	r31, r1
    2da4:	1e 16       	cp	r1, r30
    2da6:	1f 06       	cpc	r1, r31
    2da8:	0c f0       	brlt	.+2      	; 0x2dac <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4c>
    2daa:	b5 c0       	rjmp	.+362    	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2dac:	60 34       	cpi	r22, 0x40	; 64
    2dae:	71 05       	cpc	r23, r1
    2db0:	0c f0       	brlt	.+2      	; 0x2db4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x54>
    2db2:	b1 c0       	rjmp	.+354    	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2db4:	7b 01       	movw	r14, r22
    2db6:	77 ff       	sbrs	r23, 7
    2db8:	04 c0       	rjmp	.+8      	; 0x2dc2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x62>
    2dba:	ee 24       	eor	r14, r14
    2dbc:	ff 24       	eor	r15, r15
    2dbe:	e6 1a       	sub	r14, r22
    2dc0:	f7 0a       	sbc	r15, r23
    2dc2:	e7 e0       	ldi	r30, 0x07	; 7
    2dc4:	ee 22       	and	r14, r30
    2dc6:	ff 24       	eor	r15, r15
    2dc8:	db 01       	movw	r26, r22
    2dca:	77 fd       	sbrc	r23, 7
    2dcc:	17 96       	adiw	r26, 0x07	; 7
    2dce:	b5 95       	asr	r27
    2dd0:	a7 95       	ror	r26
    2dd2:	b5 95       	asr	r27
    2dd4:	a7 95       	ror	r26
    2dd6:	b5 95       	asr	r27
    2dd8:	a7 95       	ror	r26
    2dda:	77 ff       	sbrs	r23, 7
    2ddc:	07 c0       	rjmp	.+14     	; 0x2dec <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x8c>
    2dde:	11 97       	sbiw	r26, 0x01	; 1
    2de0:	68 e0       	ldi	r22, 0x08	; 8
    2de2:	70 e0       	ldi	r23, 0x00	; 0
    2de4:	fb 01       	movw	r30, r22
    2de6:	ee 19       	sub	r30, r14
    2de8:	ff 09       	sbc	r31, r15
    2dea:	7f 01       	movw	r14, r30
    2dec:	60 2e       	mov	r6, r16
    2dee:	66 94       	lsr	r6
    2df0:	66 94       	lsr	r6
    2df2:	66 94       	lsr	r6
    2df4:	71 2c       	mov	r7, r1
    2df6:	07 70       	andi	r16, 0x07	; 7
    2df8:	09 f4       	brne	.+2      	; 0x2dfc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9c>
    2dfa:	ce c0       	rjmp	.+412    	; 0x2f98 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    2dfc:	ff ef       	ldi	r31, 0xFF	; 255
    2dfe:	6f 1a       	sub	r6, r31
    2e00:	7f 0a       	sbc	r7, r31
    2e02:	8d 01       	movw	r16, r26
    2e04:	0f 5f       	subi	r16, 0xFF	; 255
    2e06:	1f 4f       	sbci	r17, 0xFF	; 255
    2e08:	16 95       	lsr	r17
    2e0a:	10 2f       	mov	r17, r16
    2e0c:	00 27       	eor	r16, r16
    2e0e:	17 95       	ror	r17
    2e10:	07 95       	ror	r16
    2e12:	08 0f       	add	r16, r24
    2e14:	19 1f       	adc	r17, r25
    2e16:	06 5c       	subi	r16, 0xC6	; 198
    2e18:	1e 4f       	sbci	r17, 0xFE	; 254
    2e1a:	ba 01       	movw	r22, r20
    2e1c:	ad 01       	movw	r20, r26
    2e1e:	41 50       	subi	r20, 0x01	; 1
    2e20:	51 09       	sbc	r21, r1
    2e22:	64 0e       	add	r6, r20
    2e24:	75 1e       	adc	r7, r21
    2e26:	40 e8       	ldi	r20, 0x80	; 128
    2e28:	50 e0       	ldi	r21, 0x00	; 0
    2e2a:	5a 01       	movw	r10, r20
    2e2c:	a8 1a       	sub	r10, r24
    2e2e:	b9 0a       	sbc	r11, r25
    2e30:	48 e0       	ldi	r20, 0x08	; 8
    2e32:	50 e0       	ldi	r21, 0x00	; 0
    2e34:	2a 01       	movw	r4, r20
    2e36:	4e 18       	sub	r4, r14
    2e38:	5f 08       	sbc	r5, r15
    2e3a:	af 3f       	cpi	r26, 0xFF	; 255
    2e3c:	4f ef       	ldi	r20, 0xFF	; 255
    2e3e:	b4 07       	cpc	r27, r20
    2e40:	0c f4       	brge	.+2      	; 0x2e44 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe4>
    2e42:	5d c0       	rjmp	.+186    	; 0x2efe <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2e44:	21 15       	cp	r18, r1
    2e46:	31 05       	cpc	r19, r1
    2e48:	09 f4       	brne	.+2      	; 0x2e4c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xec>
    2e4a:	59 c0       	rjmp	.+178    	; 0x2efe <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2e4c:	e8 01       	movw	r28, r16
    2e4e:	c0 58       	subi	r28, 0x80	; 128
    2e50:	d1 09       	sbc	r29, r1
    2e52:	50 e0       	ldi	r21, 0x00	; 0
    2e54:	40 e0       	ldi	r20, 0x00	; 0
    2e56:	26 c0       	rjmp	.+76     	; 0x2ea4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x144>
    2e58:	88 80       	ld	r8, Y
    2e5a:	1a 01       	movw	r2, r20
    2e5c:	26 0e       	add	r2, r22
    2e5e:	37 1e       	adc	r3, r23
    2e60:	f1 e0       	ldi	r31, 0x01	; 1
    2e62:	9f 16       	cp	r9, r31
    2e64:	09 f4       	brne	.+2      	; 0x2e68 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x108>
    2e66:	6a c0       	rjmp	.+212    	; 0x2f3c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1dc>
    2e68:	f1 01       	movw	r30, r2
    2e6a:	91 10       	cpse	r9, r1
    2e6c:	71 c0       	rjmp	.+226    	; 0x2f50 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f0>
    2e6e:	c4 90       	lpm	r12, Z
    2e70:	d1 2c       	mov	r13, r1
    2e72:	0e 2c       	mov	r0, r14
    2e74:	02 c0       	rjmp	.+4      	; 0x2e7a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x11a>
    2e76:	cc 0c       	add	r12, r12
    2e78:	dd 1c       	adc	r13, r13
    2e7a:	0a 94       	dec	r0
    2e7c:	e2 f7       	brpl	.-8      	; 0x2e76 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x116>
    2e7e:	c0 94       	com	r12
    2e80:	d0 94       	com	r13
    2e82:	c8 20       	and	r12, r8
    2e84:	c8 82       	st	Y, r12
    2e86:	e1 14       	cp	r14, r1
    2e88:	f1 04       	cpc	r15, r1
    2e8a:	19 f0       	breq	.+6      	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2e8c:	a7 30       	cpi	r26, 0x07	; 7
    2e8e:	b1 05       	cpc	r27, r1
    2e90:	b9 f4       	brne	.+46     	; 0x2ec0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x160>
    2e92:	4f 5f       	subi	r20, 0xFF	; 255
    2e94:	5f 4f       	sbci	r21, 0xFF	; 255
    2e96:	24 17       	cp	r18, r20
    2e98:	35 07       	cpc	r19, r21
    2e9a:	89 f1       	breq	.+98     	; 0x2efe <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2e9c:	21 96       	adiw	r28, 0x01	; 1
    2e9e:	4a 15       	cp	r20, r10
    2ea0:	5b 05       	cpc	r21, r11
    2ea2:	69 f1       	breq	.+90     	; 0x2efe <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2ea4:	fa 01       	movw	r30, r20
    2ea6:	e8 0f       	add	r30, r24
    2ea8:	f9 1f       	adc	r31, r25
    2eaa:	f7 fd       	sbrc	r31, 7
    2eac:	f2 cf       	rjmp	.-28     	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2eae:	af 3f       	cpi	r26, 0xFF	; 255
    2eb0:	ba 07       	cpc	r27, r26
    2eb2:	91 f6       	brne	.-92     	; 0x2e58 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xf8>
    2eb4:	e1 14       	cp	r14, r1
    2eb6:	f1 04       	cpc	r15, r1
    2eb8:	61 f3       	breq	.-40     	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2eba:	1a 01       	movw	r2, r20
    2ebc:	26 0e       	add	r2, r22
    2ebe:	37 1e       	adc	r3, r23
    2ec0:	68 01       	movw	r12, r16
    2ec2:	c4 0e       	add	r12, r20
    2ec4:	d5 1e       	adc	r13, r21
    2ec6:	f6 01       	movw	r30, r12
    2ec8:	80 80       	ld	r8, Z
    2eca:	f1 e0       	ldi	r31, 0x01	; 1
    2ecc:	9f 16       	cp	r9, r31
    2ece:	09 f4       	brne	.+2      	; 0x2ed2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x172>
    2ed0:	48 c0       	rjmp	.+144    	; 0x2f62 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x202>
    2ed2:	f1 01       	movw	r30, r2
    2ed4:	91 10       	cpse	r9, r1
    2ed6:	53 c0       	rjmp	.+166    	; 0x2f7e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    2ed8:	24 90       	lpm	r2, Z
    2eda:	e2 2d       	mov	r30, r2
    2edc:	f0 e0       	ldi	r31, 0x00	; 0
    2ede:	04 2c       	mov	r0, r4
    2ee0:	02 c0       	rjmp	.+4      	; 0x2ee6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x186>
    2ee2:	f5 95       	asr	r31
    2ee4:	e7 95       	ror	r30
    2ee6:	0a 94       	dec	r0
    2ee8:	e2 f7       	brpl	.-8      	; 0x2ee2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x182>
    2eea:	e0 95       	com	r30
    2eec:	f0 95       	com	r31
    2eee:	8e 22       	and	r8, r30
    2ef0:	f6 01       	movw	r30, r12
    2ef2:	80 82       	st	Z, r8
    2ef4:	4f 5f       	subi	r20, 0xFF	; 255
    2ef6:	5f 4f       	sbci	r21, 0xFF	; 255
    2ef8:	24 17       	cp	r18, r20
    2efa:	35 07       	cpc	r19, r21
    2efc:	79 f6       	brne	.-98     	; 0x2e9c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13c>
    2efe:	a6 15       	cp	r26, r6
    2f00:	b7 05       	cpc	r27, r7
    2f02:	49 f0       	breq	.+18     	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2f04:	11 96       	adiw	r26, 0x01	; 1
    2f06:	00 58       	subi	r16, 0x80	; 128
    2f08:	1f 4f       	sbci	r17, 0xFF	; 255
    2f0a:	62 0f       	add	r22, r18
    2f0c:	73 1f       	adc	r23, r19
    2f0e:	a8 30       	cpi	r26, 0x08	; 8
    2f10:	b1 05       	cpc	r27, r1
    2f12:	09 f0       	breq	.+2      	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2f14:	92 cf       	rjmp	.-220    	; 0x2e3a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xda>
    2f16:	df 91       	pop	r29
    2f18:	cf 91       	pop	r28
    2f1a:	1f 91       	pop	r17
    2f1c:	0f 91       	pop	r16
    2f1e:	ff 90       	pop	r15
    2f20:	ef 90       	pop	r14
    2f22:	df 90       	pop	r13
    2f24:	cf 90       	pop	r12
    2f26:	bf 90       	pop	r11
    2f28:	af 90       	pop	r10
    2f2a:	9f 90       	pop	r9
    2f2c:	8f 90       	pop	r8
    2f2e:	7f 90       	pop	r7
    2f30:	6f 90       	pop	r6
    2f32:	5f 90       	pop	r5
    2f34:	4f 90       	pop	r4
    2f36:	3f 90       	pop	r3
    2f38:	2f 90       	pop	r2
    2f3a:	08 95       	ret
    2f3c:	f1 01       	movw	r30, r2
    2f3e:	c4 90       	lpm	r12, Z
    2f40:	0e 2c       	mov	r0, r14
    2f42:	01 c0       	rjmp	.+2      	; 0x2f46 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e6>
    2f44:	cc 0c       	add	r12, r12
    2f46:	0a 94       	dec	r0
    2f48:	ea f7       	brpl	.-6      	; 0x2f44 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e4>
    2f4a:	c8 28       	or	r12, r8
    2f4c:	c8 82       	st	Y, r12
    2f4e:	9b cf       	rjmp	.-202    	; 0x2e86 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2f50:	c4 90       	lpm	r12, Z
    2f52:	0e 2c       	mov	r0, r14
    2f54:	01 c0       	rjmp	.+2      	; 0x2f58 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f8>
    2f56:	cc 0c       	add	r12, r12
    2f58:	0a 94       	dec	r0
    2f5a:	ea f7       	brpl	.-6      	; 0x2f56 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    2f5c:	c8 24       	eor	r12, r8
    2f5e:	c8 82       	st	Y, r12
    2f60:	92 cf       	rjmp	.-220    	; 0x2e86 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2f62:	f1 01       	movw	r30, r2
    2f64:	24 90       	lpm	r2, Z
    2f66:	e2 2d       	mov	r30, r2
    2f68:	f0 e0       	ldi	r31, 0x00	; 0
    2f6a:	04 2c       	mov	r0, r4
    2f6c:	02 c0       	rjmp	.+4      	; 0x2f72 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x212>
    2f6e:	f5 95       	asr	r31
    2f70:	e7 95       	ror	r30
    2f72:	0a 94       	dec	r0
    2f74:	e2 f7       	brpl	.-8      	; 0x2f6e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20e>
    2f76:	8e 2a       	or	r8, r30
    2f78:	f6 01       	movw	r30, r12
    2f7a:	80 82       	st	Z, r8
    2f7c:	8a cf       	rjmp	.-236    	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2f7e:	24 90       	lpm	r2, Z
    2f80:	e2 2d       	mov	r30, r2
    2f82:	f0 e0       	ldi	r31, 0x00	; 0
    2f84:	04 2c       	mov	r0, r4
    2f86:	02 c0       	rjmp	.+4      	; 0x2f8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22c>
    2f88:	f5 95       	asr	r31
    2f8a:	e7 95       	ror	r30
    2f8c:	0a 94       	dec	r0
    2f8e:	e2 f7       	brpl	.-8      	; 0x2f88 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x228>
    2f90:	8e 26       	eor	r8, r30
    2f92:	f6 01       	movw	r30, r12
    2f94:	80 82       	st	Z, r8
    2f96:	7d cf       	rjmp	.-262    	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2f98:	61 14       	cp	r6, r1
    2f9a:	71 04       	cpc	r7, r1
    2f9c:	09 f0       	breq	.+2      	; 0x2fa0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x240>
    2f9e:	31 cf       	rjmp	.-414    	; 0x2e02 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa2>
    2fa0:	ba cf       	rjmp	.-140    	; 0x2f16 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>

00002fa2 <Arduboy2Base::display()>:
    2fa2:	60 e0       	ldi	r22, 0x00	; 0
    2fa4:	8a e3       	ldi	r24, 0x3A	; 58
    2fa6:	91 e0       	ldi	r25, 0x01	; 1
    2fa8:	0c 94 e5 19 	jmp	0x33ca	; 0x33ca <Arduboy2Core::paintScreen(unsigned char*, bool)>

00002fac <Arduboy2Base::display(bool)>:
    2fac:	68 2f       	mov	r22, r24
    2fae:	8a e3       	ldi	r24, 0x3A	; 58
    2fb0:	91 e0       	ldi	r25, 0x01	; 1
    2fb2:	0c 94 e5 19 	jmp	0x33ca	; 0x33ca <Arduboy2Core::paintScreen(unsigned char*, bool)>

00002fb6 <Arduboy2Base::getBuffer()>:
    2fb6:	8a e3       	ldi	r24, 0x3A	; 58
    2fb8:	91 e0       	ldi	r25, 0x01	; 1
    2fba:	08 95       	ret

00002fbc <Arduboy2Base::pressed(unsigned char)>:
    2fbc:	cf 93       	push	r28
    2fbe:	c8 2f       	mov	r28, r24
    2fc0:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
    2fc4:	98 2f       	mov	r25, r24
    2fc6:	9c 23       	and	r25, r28
    2fc8:	81 e0       	ldi	r24, 0x01	; 1
    2fca:	9c 13       	cpse	r25, r28
    2fcc:	80 e0       	ldi	r24, 0x00	; 0
    2fce:	cf 91       	pop	r28
    2fd0:	08 95       	ret

00002fd2 <Arduboy2Base::anyPressed(unsigned char)>:
    2fd2:	cf 93       	push	r28
    2fd4:	c8 2f       	mov	r28, r24
    2fd6:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
    2fda:	c8 23       	and	r28, r24
    2fdc:	81 e0       	ldi	r24, 0x01	; 1
    2fde:	09 f4       	brne	.+2      	; 0x2fe2 <Arduboy2Base::anyPressed(unsigned char)+0x10>
    2fe0:	80 e0       	ldi	r24, 0x00	; 0
    2fe2:	cf 91       	pop	r28
    2fe4:	08 95       	ret

00002fe6 <Arduboy2Base::notPressed(unsigned char)>:
    2fe6:	cf 93       	push	r28
    2fe8:	c8 2f       	mov	r28, r24
    2fea:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
    2fee:	c8 23       	and	r28, r24
    2ff0:	81 e0       	ldi	r24, 0x01	; 1
    2ff2:	09 f0       	breq	.+2      	; 0x2ff6 <Arduboy2Base::notPressed(unsigned char)+0x10>
    2ff4:	80 e0       	ldi	r24, 0x00	; 0
    2ff6:	cf 91       	pop	r28
    2ff8:	08 95       	ret

00002ffa <Arduboy2Base::pollButtons()>:
    2ffa:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2ffe:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <Arduboy2Base::previousButtonState>
    3002:	0e 94 f3 19 	call	0x33e6	; 0x33e6 <Arduboy2Core::buttonsState()>
    3006:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <Arduboy2Base::currentButtonState>
    300a:	08 95       	ret

0000300c <Arduboy2Base::justPressed(unsigned char)>:
    300c:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    3010:	98 23       	and	r25, r24
    3012:	31 f4       	brne	.+12     	; 0x3020 <Arduboy2Base::justPressed(unsigned char)+0x14>
    3014:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    3018:	98 23       	and	r25, r24
    301a:	81 e0       	ldi	r24, 0x01	; 1
    301c:	09 f0       	breq	.+2      	; 0x3020 <Arduboy2Base::justPressed(unsigned char)+0x14>
    301e:	08 95       	ret
    3020:	80 e0       	ldi	r24, 0x00	; 0
    3022:	08 95       	ret

00003024 <Arduboy2Base::justReleased(unsigned char)>:
    3024:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    3028:	98 23       	and	r25, r24
    302a:	31 f0       	breq	.+12     	; 0x3038 <Arduboy2Base::justReleased(unsigned char)+0x14>
    302c:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    3030:	98 23       	and	r25, r24
    3032:	81 e0       	ldi	r24, 0x01	; 1
    3034:	09 f4       	brne	.+2      	; 0x3038 <Arduboy2Base::justReleased(unsigned char)+0x14>
    3036:	08 95       	ret
    3038:	80 e0       	ldi	r24, 0x00	; 0
    303a:	08 95       	ret

0000303c <Arduboy2Base::collide(Rect, Rect)>:
    303c:	ef 92       	push	r14
    303e:	ff 92       	push	r15
    3040:	0f 93       	push	r16
    3042:	1f 93       	push	r17
    3044:	cf 93       	push	r28
    3046:	df 93       	push	r29
    3048:	cd b7       	in	r28, 0x3d	; 61
    304a:	de b7       	in	r29, 0x3e	; 62
    304c:	2c 97       	sbiw	r28, 0x0c	; 12
    304e:	0f b6       	in	r0, 0x3f	; 63
    3050:	f8 94       	cli
    3052:	de bf       	out	0x3e, r29	; 62
    3054:	0f be       	out	0x3f, r0	; 63
    3056:	cd bf       	out	0x3d, r28	; 61
    3058:	49 83       	std	Y+1, r20	; 0x01
    305a:	5a 83       	std	Y+2, r21	; 0x02
    305c:	6b 83       	std	Y+3, r22	; 0x03
    305e:	7c 83       	std	Y+4, r23	; 0x04
    3060:	9e 83       	std	Y+6, r25	; 0x06
    3062:	ef 82       	std	Y+7, r14	; 0x07
    3064:	f8 86       	std	Y+8, r15	; 0x08
    3066:	09 87       	std	Y+9, r16	; 0x09
    3068:	1a 87       	std	Y+10, r17	; 0x0a
    306a:	2b 87       	std	Y+11, r18	; 0x0b
    306c:	3c 87       	std	Y+12, r19	; 0x0c
    306e:	29 81       	ldd	r18, Y+1	; 0x01
    3070:	3a 81       	ldd	r19, Y+2	; 0x02
    3072:	4f 81       	ldd	r20, Y+7	; 0x07
    3074:	58 85       	ldd	r21, Y+8	; 0x08
    3076:	82 0f       	add	r24, r18
    3078:	93 2f       	mov	r25, r19
    307a:	91 1d       	adc	r25, r1
    307c:	48 17       	cp	r20, r24
    307e:	59 07       	cpc	r21, r25
    3080:	34 f4       	brge	.+12     	; 0x308e <Arduboy2Base::collide(Rect, Rect)+0x52>
    3082:	8b 85       	ldd	r24, Y+11	; 0x0b
    3084:	48 0f       	add	r20, r24
    3086:	51 1d       	adc	r21, r1
    3088:	24 17       	cp	r18, r20
    308a:	35 07       	cpc	r19, r21
    308c:	74 f0       	brlt	.+28     	; 0x30aa <Arduboy2Base::collide(Rect, Rect)+0x6e>
    308e:	80 e0       	ldi	r24, 0x00	; 0
    3090:	2c 96       	adiw	r28, 0x0c	; 12
    3092:	0f b6       	in	r0, 0x3f	; 63
    3094:	f8 94       	cli
    3096:	de bf       	out	0x3e, r29	; 62
    3098:	0f be       	out	0x3f, r0	; 63
    309a:	cd bf       	out	0x3d, r28	; 61
    309c:	df 91       	pop	r29
    309e:	cf 91       	pop	r28
    30a0:	1f 91       	pop	r17
    30a2:	0f 91       	pop	r16
    30a4:	ff 90       	pop	r15
    30a6:	ef 90       	pop	r14
    30a8:	08 95       	ret
    30aa:	2b 81       	ldd	r18, Y+3	; 0x03
    30ac:	3c 81       	ldd	r19, Y+4	; 0x04
    30ae:	49 85       	ldd	r20, Y+9	; 0x09
    30b0:	5a 85       	ldd	r21, Y+10	; 0x0a
    30b2:	8e 81       	ldd	r24, Y+6	; 0x06
    30b4:	82 0f       	add	r24, r18
    30b6:	93 2f       	mov	r25, r19
    30b8:	91 1d       	adc	r25, r1
    30ba:	48 17       	cp	r20, r24
    30bc:	59 07       	cpc	r21, r25
    30be:	3c f7       	brge	.-50     	; 0x308e <Arduboy2Base::collide(Rect, Rect)+0x52>
    30c0:	8c 85       	ldd	r24, Y+12	; 0x0c
    30c2:	48 0f       	add	r20, r24
    30c4:	51 1d       	adc	r21, r1
    30c6:	81 e0       	ldi	r24, 0x01	; 1
    30c8:	24 17       	cp	r18, r20
    30ca:	35 07       	cpc	r19, r21
    30cc:	0c f3       	brlt	.-62     	; 0x3090 <Arduboy2Base::collide(Rect, Rect)+0x54>
    30ce:	df cf       	rjmp	.-66     	; 0x308e <Arduboy2Base::collide(Rect, Rect)+0x52>

000030d0 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    30d0:	2f 92       	push	r2
    30d2:	3f 92       	push	r3
    30d4:	4f 92       	push	r4
    30d6:	5f 92       	push	r5
    30d8:	6f 92       	push	r6
    30da:	7f 92       	push	r7
    30dc:	8f 92       	push	r8
    30de:	9f 92       	push	r9
    30e0:	af 92       	push	r10
    30e2:	bf 92       	push	r11
    30e4:	cf 92       	push	r12
    30e6:	df 92       	push	r13
    30e8:	ef 92       	push	r14
    30ea:	ff 92       	push	r15
    30ec:	0f 93       	push	r16
    30ee:	1f 93       	push	r17
    30f0:	cf 93       	push	r28
    30f2:	df 93       	push	r29
    30f4:	cd b7       	in	r28, 0x3d	; 61
    30f6:	de b7       	in	r29, 0x3e	; 62
    30f8:	2d 97       	sbiw	r28, 0x0d	; 13
    30fa:	0f b6       	in	r0, 0x3f	; 63
    30fc:	f8 94       	cli
    30fe:	de bf       	out	0x3e, r29	; 62
    3100:	0f be       	out	0x3f, r0	; 63
    3102:	cd bf       	out	0x3d, r28	; 61
    3104:	79 87       	std	Y+9, r23	; 0x09
    3106:	68 87       	std	Y+8, r22	; 0x08
    3108:	2c 87       	std	Y+12, r18	; 0x0c
    310a:	09 83       	std	Y+1, r16	; 0x01
    310c:	25 e0       	ldi	r18, 0x05	; 5
    310e:	42 9f       	mul	r20, r18
    3110:	a0 01       	movw	r20, r0
    3112:	11 24       	eor	r1, r1
    3114:	fa 01       	movw	r30, r20
    3116:	e2 57       	subi	r30, 0x72	; 114
    3118:	fe 4f       	sbci	r31, 0xFE	; 254
    311a:	fd 83       	std	Y+5, r31	; 0x05
    311c:	ec 83       	std	Y+4, r30	; 0x04
    311e:	6e 2c       	mov	r6, r14
    3120:	71 2c       	mov	r7, r1
    3122:	1c 01       	movw	r2, r24
    3124:	8f ef       	ldi	r24, 0xFF	; 255
    3126:	8e 0d       	add	r24, r14
    3128:	28 2f       	mov	r18, r24
    312a:	30 e0       	ldi	r19, 0x00	; 0
    312c:	3f 83       	std	Y+7, r19	; 0x07
    312e:	2e 83       	std	Y+6, r18	; 0x06
    3130:	41 01       	movw	r8, r2
    3132:	3f ef       	ldi	r19, 0xFF	; 255
    3134:	83 1a       	sub	r8, r19
    3136:	93 0a       	sbc	r9, r19
    3138:	8e 81       	ldd	r24, Y+6	; 0x06
    313a:	9f 81       	ldd	r25, Y+7	; 0x07
    313c:	88 0e       	add	r8, r24
    313e:	99 1e       	adc	r9, r25
    3140:	1b 82       	std	Y+3, r1	; 0x03
    3142:	fb 01       	movw	r30, r22
    3144:	31 96       	adiw	r30, 0x01	; 1
    3146:	fb 87       	std	Y+11, r31	; 0x0b
    3148:	ea 87       	std	Y+10, r30	; 0x0a
    314a:	ea 82       	std	Y+2, r14	; 0x02
    314c:	ec 84       	ldd	r14, Y+12	; 0x0c
    314e:	fb 81       	ldd	r31, Y+3	; 0x03
    3150:	f1 2c       	mov	r15, r1
    3152:	f5 30       	cpi	r31, 0x05	; 5
    3154:	41 f0       	breq	.+16     	; 0x3166 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x96>
    3156:	8c 81       	ldd	r24, Y+4	; 0x04
    3158:	9d 81       	ldd	r25, Y+5	; 0x05
    315a:	01 96       	adiw	r24, 0x01	; 1
    315c:	ec 81       	ldd	r30, Y+4	; 0x04
    315e:	fd 81       	ldd	r31, Y+5	; 0x05
    3160:	f4 90       	lpm	r15, Z
    3162:	9d 83       	std	Y+5, r25	; 0x05
    3164:	8c 83       	std	Y+4, r24	; 0x04
    3166:	c8 84       	ldd	r12, Y+8	; 0x08
    3168:	d9 84       	ldd	r13, Y+9	; 0x09
    316a:	aa 84       	ldd	r10, Y+10	; 0x0a
    316c:	bb 84       	ldd	r11, Y+11	; 0x0b
    316e:	2e 81       	ldd	r18, Y+6	; 0x06
    3170:	3f 81       	ldd	r19, Y+7	; 0x07
    3172:	a2 0e       	add	r10, r18
    3174:	b3 1e       	adc	r11, r19
    3176:	88 e0       	ldi	r24, 0x08	; 8
    3178:	58 2e       	mov	r5, r24
    317a:	8f 2d       	mov	r24, r15
    317c:	81 70       	andi	r24, 0x01	; 1
    317e:	f0 fc       	sbrc	r15, 0
    3180:	03 c0       	rjmp	.+6      	; 0x3188 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xb8>
    3182:	39 81       	ldd	r19, Y+1	; 0x01
    3184:	3e 15       	cp	r19, r14
    3186:	f9 f0       	breq	.+62     	; 0x31c6 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    3188:	9a 81       	ldd	r25, Y+2	; 0x02
    318a:	99 23       	and	r25, r25
    318c:	e1 f0       	breq	.+56     	; 0x31c6 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    318e:	49 80       	ldd	r4, Y+1	; 0x01
    3190:	81 11       	cpse	r24, r1
    3192:	4e 2c       	mov	r4, r14
    3194:	81 01       	movw	r16, r2
    3196:	dd 86       	std	Y+13, r13	; 0x0d
    3198:	cc 86       	std	Y+12, r12	; 0x0c
    319a:	00 38       	cpi	r16, 0x80	; 128
    319c:	11 05       	cpc	r17, r1
    319e:	28 f4       	brcc	.+10     	; 0x31aa <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>
    31a0:	ec 85       	ldd	r30, Y+12	; 0x0c
    31a2:	fd 85       	ldd	r31, Y+13	; 0x0d
    31a4:	e0 34       	cpi	r30, 0x40	; 64
    31a6:	f1 05       	cpc	r31, r1
    31a8:	c8 f1       	brcs	.+114    	; 0x321c <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x14c>
    31aa:	2c 85       	ldd	r18, Y+12	; 0x0c
    31ac:	3d 85       	ldd	r19, Y+13	; 0x0d
    31ae:	2f 5f       	subi	r18, 0xFF	; 255
    31b0:	3f 4f       	sbci	r19, 0xFF	; 255
    31b2:	3d 87       	std	Y+13, r19	; 0x0d
    31b4:	2c 87       	std	Y+12, r18	; 0x0c
    31b6:	2a 15       	cp	r18, r10
    31b8:	3b 05       	cpc	r19, r11
    31ba:	79 f7       	brne	.-34     	; 0x319a <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xca>
    31bc:	0f 5f       	subi	r16, 0xFF	; 255
    31be:	1f 4f       	sbci	r17, 0xFF	; 255
    31c0:	80 16       	cp	r8, r16
    31c2:	91 06       	cpc	r9, r17
    31c4:	41 f7       	brne	.-48     	; 0x3196 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xc6>
    31c6:	f6 94       	lsr	r15
    31c8:	5a 94       	dec	r5
    31ca:	a6 0c       	add	r10, r6
    31cc:	b7 1c       	adc	r11, r7
    31ce:	c6 0c       	add	r12, r6
    31d0:	d7 1c       	adc	r13, r7
    31d2:	51 10       	cpse	r5, r1
    31d4:	d2 cf       	rjmp	.-92     	; 0x317a <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xaa>
    31d6:	3b 81       	ldd	r19, Y+3	; 0x03
    31d8:	3f 5f       	subi	r19, 0xFF	; 255
    31da:	3b 83       	std	Y+3, r19	; 0x03
    31dc:	86 0c       	add	r8, r6
    31de:	97 1c       	adc	r9, r7
    31e0:	26 0c       	add	r2, r6
    31e2:	37 1c       	adc	r3, r7
    31e4:	36 30       	cpi	r19, 0x06	; 6
    31e6:	09 f0       	breq	.+2      	; 0x31ea <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x11a>
    31e8:	b2 cf       	rjmp	.-156    	; 0x314e <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x7e>
    31ea:	2d 96       	adiw	r28, 0x0d	; 13
    31ec:	0f b6       	in	r0, 0x3f	; 63
    31ee:	f8 94       	cli
    31f0:	de bf       	out	0x3e, r29	; 62
    31f2:	0f be       	out	0x3f, r0	; 63
    31f4:	cd bf       	out	0x3d, r28	; 61
    31f6:	df 91       	pop	r29
    31f8:	cf 91       	pop	r28
    31fa:	1f 91       	pop	r17
    31fc:	0f 91       	pop	r16
    31fe:	ff 90       	pop	r15
    3200:	ef 90       	pop	r14
    3202:	df 90       	pop	r13
    3204:	cf 90       	pop	r12
    3206:	bf 90       	pop	r11
    3208:	af 90       	pop	r10
    320a:	9f 90       	pop	r9
    320c:	8f 90       	pop	r8
    320e:	7f 90       	pop	r7
    3210:	6f 90       	pop	r6
    3212:	5f 90       	pop	r5
    3214:	4f 90       	pop	r4
    3216:	3f 90       	pop	r3
    3218:	2f 90       	pop	r2
    321a:	08 95       	ret
    321c:	44 2d       	mov	r20, r4
    321e:	bf 01       	movw	r22, r30
    3220:	c8 01       	movw	r24, r16
    3222:	0e 94 4d 0e 	call	0x1c9a	; 0x1c9a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    3226:	c1 cf       	rjmp	.-126    	; 0x31aa <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>

00003228 <Arduboy2::write(unsigned char)>:
    3228:	ef 92       	push	r14
    322a:	0f 93       	push	r16
    322c:	1f 93       	push	r17
    322e:	6d 30       	cpi	r22, 0x0D	; 13
    3230:	09 f4       	brne	.+2      	; 0x3234 <Arduboy2::write(unsigned char)+0xc>
    3232:	64 c0       	rjmp	.+200    	; 0x32fc <Arduboy2::write(unsigned char)+0xd4>
    3234:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    3238:	6a 30       	cpi	r22, 0x0A	; 10
    323a:	09 f4       	brne	.+2      	; 0x323e <Arduboy2::write(unsigned char)+0x16>
    323c:	44 c0       	rjmp	.+136    	; 0x32c6 <Arduboy2::write(unsigned char)+0x9e>
    323e:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    3242:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3246:	c9 01       	movw	r24, r18
    3248:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    324c:	44 23       	and	r20, r20
    324e:	d9 f0       	breq	.+54     	; 0x3286 <Arduboy2::write(unsigned char)+0x5e>
    3250:	8e 2d       	mov	r24, r14
    3252:	90 e0       	ldi	r25, 0x00	; 0
    3254:	1e 2d       	mov	r17, r14
    3256:	7b ef       	ldi	r23, 0xFB	; 251
    3258:	71 03       	mulsu	r23, r17
    325a:	a0 01       	movw	r20, r0
    325c:	11 24       	eor	r1, r1
    325e:	40 58       	subi	r20, 0x80	; 128
    3260:	5f 4f       	sbci	r21, 0xFF	; 255
    3262:	42 17       	cp	r20, r18
    3264:	53 07       	cpc	r21, r19
    3266:	ac f1       	brlt	.+106    	; 0x32d2 <Arduboy2::write(unsigned char)+0xaa>
    3268:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    326c:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3270:	6a 30       	cpi	r22, 0x0A	; 10
    3272:	49 f4       	brne	.+18     	; 0x3286 <Arduboy2::write(unsigned char)+0x5e>
    3274:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    3278:	88 23       	and	r24, r24
    327a:	f9 f0       	breq	.+62     	; 0x32ba <Arduboy2::write(unsigned char)+0x92>
    327c:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    3280:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3284:	c9 01       	movw	r24, r18
    3286:	46 2f       	mov	r20, r22
    3288:	60 91 34 01 	lds	r22, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    328c:	70 91 35 01 	lds	r23, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    3290:	00 91 33 01 	lds	r16, 0x0133	; 0x800133 <Arduboy2::textBackground>
    3294:	20 91 08 01 	lds	r18, 0x0108	; 0x800108 <Arduboy2::textColor>
    3298:	0e 94 68 18 	call	0x30d0	; 0x30d0 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    329c:	20 91 07 01 	lds	r18, 0x0107	; 0x800107 <Arduboy2::textSize>
    32a0:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    32a4:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    32a8:	16 e0       	ldi	r17, 0x06	; 6
    32aa:	21 9f       	mul	r18, r17
    32ac:	80 0d       	add	r24, r0
    32ae:	91 1d       	adc	r25, r1
    32b0:	11 24       	eor	r1, r1
    32b2:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    32b6:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    32ba:	81 e0       	ldi	r24, 0x01	; 1
    32bc:	90 e0       	ldi	r25, 0x00	; 0
    32be:	1f 91       	pop	r17
    32c0:	0f 91       	pop	r16
    32c2:	ef 90       	pop	r14
    32c4:	08 95       	ret
    32c6:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    32ca:	81 11       	cpse	r24, r1
    32cc:	1e c0       	rjmp	.+60     	; 0x330a <Arduboy2::write(unsigned char)+0xe2>
    32ce:	8e 2d       	mov	r24, r14
    32d0:	90 e0       	ldi	r25, 0x00	; 0
    32d2:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    32d6:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    32da:	88 0f       	add	r24, r24
    32dc:	99 1f       	adc	r25, r25
    32de:	88 0f       	add	r24, r24
    32e0:	99 1f       	adc	r25, r25
    32e2:	88 0f       	add	r24, r24
    32e4:	99 1f       	adc	r25, r25
    32e6:	20 91 34 01 	lds	r18, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    32ea:	30 91 35 01 	lds	r19, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    32ee:	82 0f       	add	r24, r18
    32f0:	93 1f       	adc	r25, r19
    32f2:	90 93 35 01 	sts	0x0135, r25	; 0x800135 <Arduboy2::cursor_y+0x1>
    32f6:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <Arduboy2::cursor_y>
    32fa:	b6 cf       	rjmp	.-148    	; 0x3268 <Arduboy2::write(unsigned char)+0x40>
    32fc:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    3300:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    3304:	81 11       	cpse	r24, r1
    3306:	9b cf       	rjmp	.-202    	; 0x323e <Arduboy2::write(unsigned char)+0x16>
    3308:	d8 cf       	rjmp	.-80     	; 0x32ba <Arduboy2::write(unsigned char)+0x92>
    330a:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    330e:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3312:	c9 01       	movw	r24, r18
    3314:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    3318:	44 23       	and	r20, r20
    331a:	09 f4       	brne	.+2      	; 0x331e <Arduboy2::write(unsigned char)+0xf6>
    331c:	b4 cf       	rjmp	.-152    	; 0x3286 <Arduboy2::write(unsigned char)+0x5e>
    331e:	8e 2d       	mov	r24, r14
    3320:	90 e0       	ldi	r25, 0x00	; 0
    3322:	7e 2d       	mov	r23, r14
    3324:	1b ef       	ldi	r17, 0xFB	; 251
    3326:	17 03       	mulsu	r17, r23
    3328:	a0 01       	movw	r20, r0
    332a:	11 24       	eor	r1, r1
    332c:	40 58       	subi	r20, 0x80	; 128
    332e:	5f 4f       	sbci	r21, 0xFF	; 255
    3330:	42 17       	cp	r20, r18
    3332:	53 07       	cpc	r21, r19
    3334:	74 f2       	brlt	.-100    	; 0x32d2 <Arduboy2::write(unsigned char)+0xaa>
    3336:	a6 cf       	rjmp	.-180    	; 0x3284 <Arduboy2::write(unsigned char)+0x5c>

00003338 <Arduboy2::setCursor(int, int)>:
    3338:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    333c:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    3340:	70 93 35 01 	sts	0x0135, r23	; 0x800135 <Arduboy2::cursor_y+0x1>
    3344:	60 93 34 01 	sts	0x0134, r22	; 0x800134 <Arduboy2::cursor_y>
    3348:	08 95       	ret

0000334a <Arduboy2::getCursorX()>:
    334a:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    334e:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3352:	08 95       	ret

00003354 <Arduboy2::getCursorY()>:
    3354:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    3358:	90 91 35 01 	lds	r25, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    335c:	08 95       	ret

0000335e <Arduboy2::setTextSize(unsigned char)>:
    335e:	81 11       	cpse	r24, r1
    3360:	01 c0       	rjmp	.+2      	; 0x3364 <Arduboy2::setTextSize(unsigned char)+0x6>
    3362:	81 e0       	ldi	r24, 0x01	; 1
    3364:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <Arduboy2::textSize>
    3368:	08 95       	ret

0000336a <Arduboy2::setTextWrap(bool)>:
    336a:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <Arduboy2::textWrap>
    336e:	08 95       	ret

00003370 <Arduboy2::clear()>:
    3370:	80 e0       	ldi	r24, 0x00	; 0
    3372:	ea e3       	ldi	r30, 0x3A	; 58
    3374:	f1 e0       	ldi	r31, 0x01	; 1
    3376:	81 11       	cpse	r24, r1
    3378:	8f ef       	ldi	r24, 0xFF	; 255
    337a:	00 24       	eor	r0, r0
    337c:	81 93       	st	Z+, r24
    337e:	81 93       	st	Z+, r24
    3380:	81 93       	st	Z+, r24
    3382:	81 93       	st	Z+, r24
    3384:	03 94       	inc	r0
    3386:	d1 f7       	brne	.-12     	; 0x337c <Arduboy2::clear()+0xc>
    3388:	10 92 35 01 	sts	0x0135, r1	; 0x800135 <Arduboy2::cursor_y+0x1>
    338c:	10 92 34 01 	sts	0x0134, r1	; 0x800134 <Arduboy2::cursor_y>
    3390:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    3394:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    3398:	08 95       	ret

0000339a <Arduboy2Core::bootPins()>:
    339a:	85 b1       	in	r24, 0x05	; 5
    339c:	80 6f       	ori	r24, 0xF0	; 240
    339e:	85 b9       	out	0x05, r24	; 5
    33a0:	84 b1       	in	r24, 0x04	; 4
    33a2:	87 7e       	andi	r24, 0xE7	; 231
    33a4:	84 b9       	out	0x04, r24	; 4
    33a6:	84 b1       	in	r24, 0x04	; 4
    33a8:	87 6e       	ori	r24, 0xE7	; 231
    33aa:	84 b9       	out	0x04, r24	; 4
    33ac:	5e 9a       	sbi	0x0b, 6	; 11
    33ae:	5f 98       	cbi	0x0b, 7	; 11
    33b0:	8a b1       	in	r24, 0x0a	; 10
    33b2:	80 6d       	ori	r24, 0xD0	; 208
    33b4:	8a b9       	out	0x0a, r24	; 10
    33b6:	76 9a       	sbi	0x0e, 6	; 14
    33b8:	6e 98       	cbi	0x0d, 6	; 13
    33ba:	81 b3       	in	r24, 0x11	; 17
    33bc:	80 6f       	ori	r24, 0xF0	; 240
    33be:	81 bb       	out	0x11, r24	; 17
    33c0:	89 98       	cbi	0x11, 1	; 17
    33c2:	80 b3       	in	r24, 0x10	; 16
    33c4:	8d 70       	andi	r24, 0x0D	; 13
    33c6:	80 bb       	out	0x10, r24	; 16
    33c8:	08 95       	ret

000033ca <Arduboy2Core::paintScreen(unsigned char*, bool)>:
    33ca:	dc 01       	movw	r26, r24
    33cc:	e0 e0       	ldi	r30, 0x00	; 0
    33ce:	f8 e0       	ldi	r31, 0x08	; 8
    33d0:	0c 90       	ld	r0, X
    33d2:	0e bc       	out	0x2e, r0	; 46
    33d4:	61 11       	cpse	r22, r1
    33d6:	01 2c       	mov	r0, r1
    33d8:	31 97       	sbiw	r30, 0x01	; 1
    33da:	e0 fd       	sbrc	r30, 0
    33dc:	fd cf       	rjmp	.-6      	; 0x33d8 <Arduboy2Core::paintScreen(unsigned char*, bool)+0xe>
    33de:	0d 92       	st	X+, r0
    33e0:	b9 f7       	brne	.-18     	; 0x33d0 <Arduboy2Core::paintScreen(unsigned char*, bool)+0x6>
    33e2:	0d b4       	in	r0, 0x2d	; 45
    33e4:	08 95       	ret

000033e6 <Arduboy2Core::buttonsState()>:
    33e6:	8f b1       	in	r24, 0x0f	; 15
    33e8:	80 95       	com	r24
    33ea:	80 7f       	andi	r24, 0xF0	; 240
    33ec:	66 9b       	sbis	0x0c, 6	; 12
    33ee:	88 60       	ori	r24, 0x08	; 8
    33f0:	1c 9b       	sbis	0x03, 4	; 3
    33f2:	84 60       	ori	r24, 0x04	; 4
    33f4:	08 95       	ret

000033f6 <Arduboy2Core::delayShort(unsigned int)>:
    33f6:	bc 01       	movw	r22, r24
    33f8:	90 e0       	ldi	r25, 0x00	; 0
    33fa:	80 e0       	ldi	r24, 0x00	; 0
    33fc:	0c 94 0b 21 	jmp	0x4216	; 0x4216 <delay>

00003400 <Arduboy2Core::bootOLED()>:
    3400:	85 e0       	ldi	r24, 0x05	; 5
    3402:	90 e0       	ldi	r25, 0x00	; 0
    3404:	0e 94 fb 19 	call	0x33f6	; 0x33f6 <Arduboy2Core::delayShort(unsigned int)>
    3408:	5f 9a       	sbi	0x0b, 7	; 11
    340a:	85 e0       	ldi	r24, 0x05	; 5
    340c:	90 e0       	ldi	r25, 0x00	; 0
    340e:	0e 94 fb 19 	call	0x33f6	; 0x33f6 <Arduboy2Core::delayShort(unsigned int)>
    3412:	5e 98       	cbi	0x0b, 6	; 11
    3414:	5c 98       	cbi	0x0b, 4	; 11
    3416:	e1 e8       	ldi	r30, 0x81	; 129
    3418:	f1 e0       	ldi	r31, 0x01	; 1
    341a:	84 91       	lpm	r24, Z
    341c:	8e bd       	out	0x2e, r24	; 46
    341e:	00 00       	nop
    3420:	0d b4       	in	r0, 0x2d	; 45
    3422:	07 fe       	sbrs	r0, 7
    3424:	fd cf       	rjmp	.-6      	; 0x3420 <Arduboy2Core::bootOLED()+0x20>
    3426:	31 96       	adiw	r30, 0x01	; 1
    3428:	81 e0       	ldi	r24, 0x01	; 1
    342a:	ee 38       	cpi	r30, 0x8E	; 142
    342c:	f8 07       	cpc	r31, r24
    342e:	a9 f7       	brne	.-22     	; 0x341a <Arduboy2Core::bootOLED()+0x1a>
    3430:	5c 9a       	sbi	0x0b, 4	; 11
    3432:	08 95       	ret

00003434 <Arduboy2Core::boot()>:
    3434:	81 ec       	ldi	r24, 0xC1	; 193
    3436:	80 93 7c 00 	sts	0x007C, r24	; 0x80007c <__TEXT_REGION_LENGTH__+0x7f807c>
    343a:	0e 94 cd 19 	call	0x339a	; 0x339a <Arduboy2Core::bootPins()>
    343e:	80 e5       	ldi	r24, 0x50	; 80
    3440:	8c bd       	out	0x2c, r24	; 44
    3442:	81 e0       	ldi	r24, 0x01	; 1
    3444:	8d bd       	out	0x2d, r24	; 45
    3446:	0e 94 00 1a 	call	0x3400	; 0x3400 <Arduboy2Core::bootOLED()>
    344a:	81 e8       	ldi	r24, 0x81	; 129
    344c:	80 93 64 00 	sts	0x0064, r24	; 0x800064 <__TEXT_REGION_LENGTH__+0x7f8064>
    3450:	e5 e6       	ldi	r30, 0x65	; 101
    3452:	f0 e0       	ldi	r31, 0x00	; 0
    3454:	80 81       	ld	r24, Z
    3456:	81 60       	ori	r24, 0x01	; 1
    3458:	80 83       	st	Z, r24
    345a:	08 95       	ret

0000345c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    345c:	2f 92       	push	r2
    345e:	3f 92       	push	r3
    3460:	4f 92       	push	r4
    3462:	5f 92       	push	r5
    3464:	6f 92       	push	r6
    3466:	7f 92       	push	r7
    3468:	8f 92       	push	r8
    346a:	9f 92       	push	r9
    346c:	af 92       	push	r10
    346e:	bf 92       	push	r11
    3470:	cf 92       	push	r12
    3472:	df 92       	push	r13
    3474:	ef 92       	push	r14
    3476:	ff 92       	push	r15
    3478:	0f 93       	push	r16
    347a:	1f 93       	push	r17
    347c:	cf 93       	push	r28
    347e:	df 93       	push	r29
    3480:	00 d0       	rcall	.+0      	; 0x3482 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26>
    3482:	00 d0       	rcall	.+0      	; 0x3484 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28>
    3484:	00 d0       	rcall	.+0      	; 0x3486 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a>
    3486:	cd b7       	in	r28, 0x3d	; 61
    3488:	de b7       	in	r29, 0x3e	; 62
    348a:	80 2e       	mov	r8, r16
    348c:	91 2c       	mov	r9, r1
    348e:	f4 01       	movw	r30, r8
    3490:	e8 0f       	add	r30, r24
    3492:	f9 1f       	adc	r31, r25
    3494:	1e 16       	cp	r1, r30
    3496:	1f 06       	cpc	r1, r31
    3498:	0c f0       	brlt	.+2      	; 0x349c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x40>
    349a:	c7 c0       	rjmp	.+398    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    349c:	80 38       	cpi	r24, 0x80	; 128
    349e:	91 05       	cpc	r25, r1
    34a0:	0c f0       	brlt	.+2      	; 0x34a4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x48>
    34a2:	c3 c0       	rjmp	.+390    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    34a4:	db 01       	movw	r26, r22
    34a6:	ae 0d       	add	r26, r14
    34a8:	b1 1d       	adc	r27, r1
    34aa:	1a 16       	cp	r1, r26
    34ac:	1b 06       	cpc	r1, r27
    34ae:	0c f0       	brlt	.+2      	; 0x34b2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x56>
    34b0:	bc c0       	rjmp	.+376    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    34b2:	60 34       	cpi	r22, 0x40	; 64
    34b4:	71 05       	cpc	r23, r1
    34b6:	0c f0       	brlt	.+2      	; 0x34ba <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x5e>
    34b8:	b8 c0       	rjmp	.+368    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    34ba:	41 15       	cp	r20, r1
    34bc:	51 05       	cpc	r21, r1
    34be:	09 f4       	brne	.+2      	; 0x34c2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x66>
    34c0:	b4 c0       	rjmp	.+360    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    34c2:	16 2f       	mov	r17, r22
    34c4:	17 70       	andi	r17, 0x07	; 7
    34c6:	61 2e       	mov	r6, r17
    34c8:	db 01       	movw	r26, r22
    34ca:	77 fd       	sbrc	r23, 7
    34cc:	17 96       	adiw	r26, 0x07	; 7
    34ce:	b5 95       	asr	r27
    34d0:	a7 95       	ror	r26
    34d2:	b5 95       	asr	r27
    34d4:	a7 95       	ror	r26
    34d6:	b5 95       	asr	r27
    34d8:	a7 95       	ror	r26
    34da:	7a 2e       	mov	r7, r26
    34dc:	77 fd       	sbrc	r23, 7
    34de:	29 c1       	rjmp	.+594    	; 0x3732 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d6>
    34e0:	60 e0       	ldi	r22, 0x00	; 0
    34e2:	b0 e0       	ldi	r27, 0x00	; 0
    34e4:	a0 e0       	ldi	r26, 0x00	; 0
    34e6:	97 ff       	sbrs	r25, 7
    34e8:	05 c0       	rjmp	.+10     	; 0x34f4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x98>
    34ea:	aa 27       	eor	r26, r26
    34ec:	bb 27       	eor	r27, r27
    34ee:	a8 1b       	sub	r26, r24
    34f0:	b9 0b       	sbc	r27, r25
    34f2:	6a 2f       	mov	r22, r26
    34f4:	50 2e       	mov	r5, r16
    34f6:	56 1a       	sub	r5, r22
    34f8:	e0 38       	cpi	r30, 0x80	; 128
    34fa:	f1 05       	cpc	r31, r1
    34fc:	0c f0       	brlt	.+2      	; 0x3500 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    34fe:	b4 c0       	rjmp	.+360    	; 0x3668 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20c>
    3500:	e7 2d       	mov	r30, r7
    3502:	07 2c       	mov	r0, r7
    3504:	00 0c       	add	r0, r0
    3506:	ff 0b       	sbc	r31, r31
    3508:	f7 2c       	mov	r15, r7
    350a:	6f ef       	ldi	r22, 0xFF	; 255
    350c:	76 16       	cp	r7, r22
    350e:	0c f4       	brge	.+2      	; 0x3512 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb6>
    3510:	01 c1       	rjmp	.+514    	; 0x3714 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2b8>
    3512:	ba 83       	std	Y+2, r27	; 0x02
    3514:	a9 83       	std	Y+1, r26	; 0x01
    3516:	bf 01       	movw	r22, r30
    3518:	10 e0       	ldi	r17, 0x00	; 0
    351a:	44 24       	eor	r4, r4
    351c:	43 94       	inc	r4
    351e:	0e 2d       	mov	r16, r14
    3520:	07 70       	andi	r16, 0x07	; 7
    3522:	09 f4       	brne	.+2      	; 0x3526 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3524:	9f c0       	rjmp	.+318    	; 0x3664 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x208>
    3526:	e6 94       	lsr	r14
    3528:	e6 94       	lsr	r14
    352a:	e6 94       	lsr	r14
    352c:	e4 0c       	add	r14, r4
    352e:	ee 0d       	add	r30, r14
    3530:	f1 1d       	adc	r31, r1
    3532:	39 97       	sbiw	r30, 0x09	; 9
    3534:	0c f0       	brlt	.+2      	; 0x3538 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    3536:	92 c0       	rjmp	.+292    	; 0x365c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x200>
    3538:	4e 2c       	mov	r4, r14
    353a:	41 1a       	sub	r4, r17
    353c:	76 95       	lsr	r23
    353e:	76 2f       	mov	r23, r22
    3540:	66 27       	eor	r22, r22
    3542:	77 95       	ror	r23
    3544:	67 95       	ror	r22
    3546:	86 0f       	add	r24, r22
    3548:	97 1f       	adc	r25, r23
    354a:	8a 0f       	add	r24, r26
    354c:	9b 1f       	adc	r25, r27
    354e:	09 81       	ldd	r16, Y+1	; 0x01
    3550:	1a 81       	ldd	r17, Y+2	; 0x02
    3552:	40 0f       	add	r20, r16
    3554:	51 1f       	adc	r21, r17
    3556:	a6 2d       	mov	r26, r6
    3558:	06 2c       	mov	r0, r6
    355a:	00 0c       	add	r0, r0
    355c:	bb 0b       	sbc	r27, r27
    355e:	13 e0       	ldi	r17, 0x03	; 3
    3560:	c1 16       	cp	r12, r17
    3562:	09 f4       	brne	.+2      	; 0x3566 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10a>
    3564:	b0 c1       	rjmp	.+864    	; 0x38c6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x46a>
    3566:	1c 15       	cp	r17, r12
    3568:	08 f4       	brcc	.+2      	; 0x356c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x110>
    356a:	83 c0       	rjmp	.+262    	; 0x3672 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    356c:	61 e0       	ldi	r22, 0x01	; 1
    356e:	c6 16       	cp	r12, r22
    3570:	09 f4       	brne	.+2      	; 0x3574 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x118>
    3572:	2d c1       	rjmp	.+602    	; 0x37ce <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x372>
    3574:	72 e0       	ldi	r23, 0x02	; 2
    3576:	c7 12       	cpse	r12, r23
    3578:	58 c0       	rjmp	.+176    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    357a:	0f ef       	ldi	r16, 0xFF	; 255
    357c:	10 e0       	ldi	r17, 0x00	; 0
    357e:	06 2c       	mov	r0, r6
    3580:	02 c0       	rjmp	.+4      	; 0x3586 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x12a>
    3582:	00 0f       	add	r16, r16
    3584:	11 1f       	adc	r17, r17
    3586:	0a 94       	dec	r0
    3588:	e2 f7       	brpl	.-8      	; 0x3582 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    358a:	00 95       	com	r16
    358c:	10 95       	com	r17
    358e:	44 20       	and	r4, r4
    3590:	09 f4       	brne	.+2      	; 0x3594 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x138>
    3592:	4b c0       	rjmp	.+150    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3594:	b1 2e       	mov	r11, r17
    3596:	25 2d       	mov	r18, r5
    3598:	30 e0       	ldi	r19, 0x00	; 0
    359a:	82 1a       	sub	r8, r18
    359c:	93 0a       	sbc	r9, r19
    359e:	60 e8       	ldi	r22, 0x80	; 128
    35a0:	70 e0       	ldi	r23, 0x00	; 0
    35a2:	6b 01       	movw	r12, r22
    35a4:	c2 1a       	sub	r12, r18
    35a6:	d3 0a       	sbc	r13, r19
    35a8:	47 0c       	add	r4, r7
    35aa:	ee 24       	eor	r14, r14
    35ac:	ea 94       	dec	r14
    35ae:	e5 0c       	add	r14, r5
    35b0:	f1 2c       	mov	r15, r1
    35b2:	2f ef       	ldi	r18, 0xFF	; 255
    35b4:	e2 1a       	sub	r14, r18
    35b6:	f2 0a       	sbc	r15, r18
    35b8:	55 20       	and	r5, r5
    35ba:	81 f1       	breq	.+96     	; 0x361c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c0>
    35bc:	bc 01       	movw	r22, r24
    35be:	66 5c       	subi	r22, 0xC6	; 198
    35c0:	7e 4f       	sbci	r23, 0xFE	; 254
    35c2:	1b 01       	movw	r2, r22
    35c4:	ba 01       	movw	r22, r20
    35c6:	6e 0d       	add	r22, r14
    35c8:	7f 1d       	adc	r23, r15
    35ca:	fa 01       	movw	r30, r20
    35cc:	24 91       	lpm	r18, Z
    35ce:	30 e0       	ldi	r19, 0x00	; 0
    35d0:	0a 2e       	mov	r0, r26
    35d2:	02 c0       	rjmp	.+4      	; 0x35d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x17c>
    35d4:	22 0f       	add	r18, r18
    35d6:	33 1f       	adc	r19, r19
    35d8:	0a 94       	dec	r0
    35da:	e2 f7       	brpl	.-8      	; 0x35d4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x178>
    35dc:	77 fc       	sbrc	r7, 7
    35de:	08 c0       	rjmp	.+16     	; 0x35f0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x194>
    35e0:	f1 01       	movw	r30, r2
    35e2:	a0 80       	ld	r10, Z
    35e4:	ea 2d       	mov	r30, r10
    35e6:	e0 23       	and	r30, r16
    35e8:	ae 2e       	mov	r10, r30
    35ea:	a2 2a       	or	r10, r18
    35ec:	f1 01       	movw	r30, r2
    35ee:	a0 82       	st	Z, r10
    35f0:	66 20       	and	r6, r6
    35f2:	51 f0       	breq	.+20     	; 0x3608 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    35f4:	f6 e0       	ldi	r31, 0x06	; 6
    35f6:	f7 15       	cp	r31, r7
    35f8:	3c f0       	brlt	.+14     	; 0x3608 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    35fa:	f1 01       	movw	r30, r2
    35fc:	e0 58       	subi	r30, 0x80	; 128
    35fe:	ff 4f       	sbci	r31, 0xFF	; 255
    3600:	20 81       	ld	r18, Z
    3602:	2b 21       	and	r18, r11
    3604:	23 2b       	or	r18, r19
    3606:	20 83       	st	Z, r18
    3608:	4f 5f       	subi	r20, 0xFF	; 255
    360a:	5f 4f       	sbci	r21, 0xFF	; 255
    360c:	2f ef       	ldi	r18, 0xFF	; 255
    360e:	22 1a       	sub	r2, r18
    3610:	32 0a       	sbc	r3, r18
    3612:	64 17       	cp	r22, r20
    3614:	75 07       	cpc	r23, r21
    3616:	c9 f6       	brne	.-78     	; 0x35ca <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x16e>
    3618:	8e 0d       	add	r24, r14
    361a:	9f 1d       	adc	r25, r15
    361c:	73 94       	inc	r7
    361e:	48 0d       	add	r20, r8
    3620:	59 1d       	adc	r21, r9
    3622:	8c 0d       	add	r24, r12
    3624:	9d 1d       	adc	r25, r13
    3626:	74 10       	cpse	r7, r4
    3628:	c7 cf       	rjmp	.-114    	; 0x35b8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x15c>
    362a:	26 96       	adiw	r28, 0x06	; 6
    362c:	0f b6       	in	r0, 0x3f	; 63
    362e:	f8 94       	cli
    3630:	de bf       	out	0x3e, r29	; 62
    3632:	0f be       	out	0x3f, r0	; 63
    3634:	cd bf       	out	0x3d, r28	; 61
    3636:	df 91       	pop	r29
    3638:	cf 91       	pop	r28
    363a:	1f 91       	pop	r17
    363c:	0f 91       	pop	r16
    363e:	ff 90       	pop	r15
    3640:	ef 90       	pop	r14
    3642:	df 90       	pop	r13
    3644:	cf 90       	pop	r12
    3646:	bf 90       	pop	r11
    3648:	af 90       	pop	r10
    364a:	9f 90       	pop	r9
    364c:	8f 90       	pop	r8
    364e:	7f 90       	pop	r7
    3650:	6f 90       	pop	r6
    3652:	5f 90       	pop	r5
    3654:	4f 90       	pop	r4
    3656:	3f 90       	pop	r3
    3658:	2f 90       	pop	r2
    365a:	08 95       	ret
    365c:	f8 e0       	ldi	r31, 0x08	; 8
    365e:	ef 2e       	mov	r14, r31
    3660:	ef 18       	sub	r14, r15
    3662:	6a cf       	rjmp	.-300    	; 0x3538 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    3664:	41 2c       	mov	r4, r1
    3666:	5f cf       	rjmp	.-322    	; 0x3526 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3668:	10 e8       	ldi	r17, 0x80	; 128
    366a:	51 2e       	mov	r5, r17
    366c:	58 1a       	sub	r5, r24
    366e:	56 1a       	sub	r5, r22
    3670:	47 cf       	rjmp	.-370    	; 0x3500 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    3672:	ea ef       	ldi	r30, 0xFA	; 250
    3674:	ce 16       	cp	r12, r30
    3676:	09 f4       	brne	.+2      	; 0x367a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    3678:	63 c0       	rjmp	.+198    	; 0x3740 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e4>
    367a:	fb ef       	ldi	r31, 0xFB	; 251
    367c:	cf 12       	cpse	r12, r31
    367e:	d5 cf       	rjmp	.-86     	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3680:	44 20       	and	r4, r4
    3682:	99 f2       	breq	.-90     	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3684:	25 2d       	mov	r18, r5
    3686:	30 e0       	ldi	r19, 0x00	; 0
    3688:	82 1a       	sub	r8, r18
    368a:	93 0a       	sbc	r9, r19
    368c:	60 e8       	ldi	r22, 0x80	; 128
    368e:	70 e0       	ldi	r23, 0x00	; 0
    3690:	7b 01       	movw	r14, r22
    3692:	e2 1a       	sub	r14, r18
    3694:	f3 0a       	sbc	r15, r19
    3696:	47 0c       	add	r4, r7
    3698:	0f ef       	ldi	r16, 0xFF	; 255
    369a:	05 0d       	add	r16, r5
    369c:	10 e0       	ldi	r17, 0x00	; 0
    369e:	0f 5f       	subi	r16, 0xFF	; 255
    36a0:	1f 4f       	sbci	r17, 0xFF	; 255
    36a2:	55 20       	and	r5, r5
    36a4:	79 f1       	breq	.+94     	; 0x3704 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a8>
    36a6:	bc 01       	movw	r22, r24
    36a8:	66 5c       	subi	r22, 0xC6	; 198
    36aa:	7e 4f       	sbci	r23, 0xFE	; 254
    36ac:	6b 01       	movw	r12, r22
    36ae:	ba 01       	movw	r22, r20
    36b0:	60 0f       	add	r22, r16
    36b2:	71 1f       	adc	r23, r17
    36b4:	fa 01       	movw	r30, r20
    36b6:	24 91       	lpm	r18, Z
    36b8:	30 e0       	ldi	r19, 0x00	; 0
    36ba:	0a 2e       	mov	r0, r26
    36bc:	02 c0       	rjmp	.+4      	; 0x36c2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x266>
    36be:	22 0f       	add	r18, r18
    36c0:	33 1f       	adc	r19, r19
    36c2:	0a 94       	dec	r0
    36c4:	e2 f7       	brpl	.-8      	; 0x36be <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x262>
    36c6:	77 fc       	sbrc	r7, 7
    36c8:	07 c0       	rjmp	.+14     	; 0x36d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x27c>
    36ca:	f6 01       	movw	r30, r12
    36cc:	b0 80       	ld	r11, Z
    36ce:	f2 2f       	mov	r31, r18
    36d0:	f0 95       	com	r31
    36d2:	bf 22       	and	r11, r31
    36d4:	f6 01       	movw	r30, r12
    36d6:	b0 82       	st	Z, r11
    36d8:	66 20       	and	r6, r6
    36da:	51 f0       	breq	.+20     	; 0x36f0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    36dc:	f6 e0       	ldi	r31, 0x06	; 6
    36de:	f7 15       	cp	r31, r7
    36e0:	3c f0       	brlt	.+14     	; 0x36f0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    36e2:	f6 01       	movw	r30, r12
    36e4:	e0 58       	subi	r30, 0x80	; 128
    36e6:	ff 4f       	sbci	r31, 0xFF	; 255
    36e8:	30 95       	com	r19
    36ea:	20 81       	ld	r18, Z
    36ec:	23 23       	and	r18, r19
    36ee:	20 83       	st	Z, r18
    36f0:	4f 5f       	subi	r20, 0xFF	; 255
    36f2:	5f 4f       	sbci	r21, 0xFF	; 255
    36f4:	2f ef       	ldi	r18, 0xFF	; 255
    36f6:	c2 1a       	sub	r12, r18
    36f8:	d2 0a       	sbc	r13, r18
    36fa:	46 17       	cp	r20, r22
    36fc:	57 07       	cpc	r21, r23
    36fe:	d1 f6       	brne	.-76     	; 0x36b4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x258>
    3700:	80 0f       	add	r24, r16
    3702:	91 1f       	adc	r25, r17
    3704:	48 0d       	add	r20, r8
    3706:	59 1d       	adc	r21, r9
    3708:	8e 0d       	add	r24, r14
    370a:	9f 1d       	adc	r25, r15
    370c:	73 94       	inc	r7
    370e:	47 10       	cpse	r4, r7
    3710:	c8 cf       	rjmp	.-112    	; 0x36a2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x246>
    3712:	8b cf       	rjmp	.-234    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3714:	1e 2f       	mov	r17, r30
    3716:	10 95       	com	r17
    3718:	71 0e       	add	r7, r17
    371a:	67 2d       	mov	r22, r7
    371c:	07 2c       	mov	r0, r7
    371e:	00 0c       	add	r0, r0
    3720:	77 0b       	sbc	r23, r23
    3722:	5d 01       	movw	r10, r26
    3724:	01 9f       	mul	r16, r17
    3726:	a0 0c       	add	r10, r0
    3728:	b1 1c       	adc	r11, r1
    372a:	11 24       	eor	r1, r1
    372c:	ba 82       	std	Y+2, r11	; 0x02
    372e:	a9 82       	std	Y+1, r10	; 0x01
    3730:	f4 ce       	rjmp	.-536    	; 0x351a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xbe>
    3732:	66 20       	and	r6, r6
    3734:	09 f4       	brne	.+2      	; 0x3738 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2dc>
    3736:	d4 ce       	rjmp	.-600    	; 0x34e0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    3738:	77 24       	eor	r7, r7
    373a:	7a 94       	dec	r7
    373c:	7a 0e       	add	r7, r26
    373e:	d0 ce       	rjmp	.-608    	; 0x34e0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    3740:	44 20       	and	r4, r4
    3742:	09 f4       	brne	.+2      	; 0x3746 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2ea>
    3744:	72 cf       	rjmp	.-284    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3746:	25 2d       	mov	r18, r5
    3748:	30 e0       	ldi	r19, 0x00	; 0
    374a:	82 1a       	sub	r8, r18
    374c:	93 0a       	sbc	r9, r19
    374e:	60 e8       	ldi	r22, 0x80	; 128
    3750:	70 e0       	ldi	r23, 0x00	; 0
    3752:	7b 01       	movw	r14, r22
    3754:	e2 1a       	sub	r14, r18
    3756:	f3 0a       	sbc	r15, r19
    3758:	47 0c       	add	r4, r7
    375a:	0f ef       	ldi	r16, 0xFF	; 255
    375c:	05 0d       	add	r16, r5
    375e:	10 e0       	ldi	r17, 0x00	; 0
    3760:	0f 5f       	subi	r16, 0xFF	; 255
    3762:	1f 4f       	sbci	r17, 0xFF	; 255
    3764:	55 20       	and	r5, r5
    3766:	59 f1       	breq	.+86     	; 0x37be <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x362>
    3768:	bc 01       	movw	r22, r24
    376a:	66 5c       	subi	r22, 0xC6	; 198
    376c:	7e 4f       	sbci	r23, 0xFE	; 254
    376e:	6b 01       	movw	r12, r22
    3770:	ba 01       	movw	r22, r20
    3772:	60 0f       	add	r22, r16
    3774:	71 1f       	adc	r23, r17
    3776:	fa 01       	movw	r30, r20
    3778:	24 91       	lpm	r18, Z
    377a:	30 e0       	ldi	r19, 0x00	; 0
    377c:	0a 2e       	mov	r0, r26
    377e:	02 c0       	rjmp	.+4      	; 0x3784 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x328>
    3780:	22 0f       	add	r18, r18
    3782:	33 1f       	adc	r19, r19
    3784:	0a 94       	dec	r0
    3786:	e2 f7       	brpl	.-8      	; 0x3780 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x324>
    3788:	77 fc       	sbrc	r7, 7
    378a:	04 c0       	rjmp	.+8      	; 0x3794 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x338>
    378c:	f6 01       	movw	r30, r12
    378e:	b0 80       	ld	r11, Z
    3790:	b2 2a       	or	r11, r18
    3792:	b0 82       	st	Z, r11
    3794:	66 20       	and	r6, r6
    3796:	49 f0       	breq	.+18     	; 0x37aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    3798:	f6 e0       	ldi	r31, 0x06	; 6
    379a:	f7 15       	cp	r31, r7
    379c:	34 f0       	brlt	.+12     	; 0x37aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    379e:	f6 01       	movw	r30, r12
    37a0:	e0 58       	subi	r30, 0x80	; 128
    37a2:	ff 4f       	sbci	r31, 0xFF	; 255
    37a4:	20 81       	ld	r18, Z
    37a6:	23 2b       	or	r18, r19
    37a8:	20 83       	st	Z, r18
    37aa:	4f 5f       	subi	r20, 0xFF	; 255
    37ac:	5f 4f       	sbci	r21, 0xFF	; 255
    37ae:	2f ef       	ldi	r18, 0xFF	; 255
    37b0:	c2 1a       	sub	r12, r18
    37b2:	d2 0a       	sbc	r13, r18
    37b4:	64 17       	cp	r22, r20
    37b6:	75 07       	cpc	r23, r21
    37b8:	f1 f6       	brne	.-68     	; 0x3776 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x31a>
    37ba:	80 0f       	add	r24, r16
    37bc:	91 1f       	adc	r25, r17
    37be:	48 0d       	add	r20, r8
    37c0:	59 1d       	adc	r21, r9
    37c2:	8e 0d       	add	r24, r14
    37c4:	9f 1d       	adc	r25, r15
    37c6:	73 94       	inc	r7
    37c8:	47 10       	cpse	r4, r7
    37ca:	cc cf       	rjmp	.-104    	; 0x3764 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x308>
    37cc:	2e cf       	rjmp	.-420    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    37ce:	69 81       	ldd	r22, Y+1	; 0x01
    37d0:	7a 81       	ldd	r23, Y+2	; 0x02
    37d2:	62 0f       	add	r22, r18
    37d4:	73 1f       	adc	r23, r19
    37d6:	7c 83       	std	Y+4, r23	; 0x04
    37d8:	6b 83       	std	Y+3, r22	; 0x03
    37da:	44 20       	and	r4, r4
    37dc:	09 f4       	brne	.+2      	; 0x37e0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x384>
    37de:	25 cf       	rjmp	.-438    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    37e0:	65 2d       	mov	r22, r5
    37e2:	70 e0       	ldi	r23, 0x00	; 0
    37e4:	86 1a       	sub	r8, r22
    37e6:	97 0a       	sbc	r9, r23
    37e8:	e0 e8       	ldi	r30, 0x80	; 128
    37ea:	f0 e0       	ldi	r31, 0x00	; 0
    37ec:	1f 01       	movw	r2, r30
    37ee:	26 1a       	sub	r2, r22
    37f0:	37 0a       	sbc	r3, r23
    37f2:	47 0c       	add	r4, r7
    37f4:	cc 24       	eor	r12, r12
    37f6:	ca 94       	dec	r12
    37f8:	c5 0c       	add	r12, r5
    37fa:	d1 2c       	mov	r13, r1
    37fc:	7f ef       	ldi	r23, 0xFF	; 255
    37fe:	c7 1a       	sub	r12, r23
    3800:	d7 0a       	sbc	r13, r23
    3802:	55 20       	and	r5, r5
    3804:	09 f4       	brne	.+2      	; 0x3808 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ac>
    3806:	51 c0       	rjmp	.+162    	; 0x38aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x44e>
    3808:	8c 01       	movw	r16, r24
    380a:	06 5c       	subi	r16, 0xC6	; 198
    380c:	1e 4f       	sbci	r17, 0xFE	; 254
    380e:	1e 83       	std	Y+6, r17	; 0x06
    3810:	0d 83       	std	Y+5, r16	; 0x05
    3812:	7a 01       	movw	r14, r20
    3814:	ec 0c       	add	r14, r12
    3816:	fd 1c       	adc	r15, r13
    3818:	0b 81       	ldd	r16, Y+3	; 0x03
    381a:	1c 81       	ldd	r17, Y+4	; 0x04
    381c:	f8 01       	movw	r30, r16
    381e:	64 91       	lpm	r22, Z
    3820:	70 e0       	ldi	r23, 0x00	; 0
    3822:	0a 2e       	mov	r0, r26
    3824:	02 c0       	rjmp	.+4      	; 0x382a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ce>
    3826:	66 0f       	add	r22, r22
    3828:	77 1f       	adc	r23, r23
    382a:	0a 94       	dec	r0
    382c:	e2 f7       	brpl	.-8      	; 0x3826 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ca>
    382e:	60 95       	com	r22
    3830:	70 95       	com	r23
    3832:	fa 01       	movw	r30, r20
    3834:	24 91       	lpm	r18, Z
    3836:	e2 2f       	mov	r30, r18
    3838:	f0 e0       	ldi	r31, 0x00	; 0
    383a:	5f 01       	movw	r10, r30
    383c:	0a 2e       	mov	r0, r26
    383e:	02 c0       	rjmp	.+4      	; 0x3844 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e8>
    3840:	aa 0c       	add	r10, r10
    3842:	bb 1c       	adc	r11, r11
    3844:	0a 94       	dec	r0
    3846:	e2 f7       	brpl	.-8      	; 0x3840 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e4>
    3848:	ba 82       	std	Y+2, r11	; 0x02
    384a:	a9 82       	std	Y+1, r10	; 0x01
    384c:	77 fc       	sbrc	r7, 7
    384e:	06 c0       	rjmp	.+12     	; 0x385c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x400>
    3850:	ed 81       	ldd	r30, Y+5	; 0x05
    3852:	fe 81       	ldd	r31, Y+6	; 0x06
    3854:	b0 80       	ld	r11, Z
    3856:	b6 22       	and	r11, r22
    3858:	ba 28       	or	r11, r10
    385a:	b0 82       	st	Z, r11
    385c:	66 20       	and	r6, r6
    385e:	79 f0       	breq	.+30     	; 0x387e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    3860:	f6 e0       	ldi	r31, 0x06	; 6
    3862:	f7 15       	cp	r31, r7
    3864:	64 f0       	brlt	.+24     	; 0x387e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    3866:	ad 80       	ldd	r10, Y+5	; 0x05
    3868:	be 80       	ldd	r11, Y+6	; 0x06
    386a:	20 e8       	ldi	r18, 0x80	; 128
    386c:	a2 0e       	add	r10, r18
    386e:	b1 1c       	adc	r11, r1
    3870:	f5 01       	movw	r30, r10
    3872:	60 81       	ld	r22, Z
    3874:	67 23       	and	r22, r23
    3876:	fa 81       	ldd	r31, Y+2	; 0x02
    3878:	6f 2b       	or	r22, r31
    387a:	f5 01       	movw	r30, r10
    387c:	60 83       	st	Z, r22
    387e:	0f 5f       	subi	r16, 0xFF	; 255
    3880:	1f 4f       	sbci	r17, 0xFF	; 255
    3882:	4f 5f       	subi	r20, 0xFF	; 255
    3884:	5f 4f       	sbci	r21, 0xFF	; 255
    3886:	2d 81       	ldd	r18, Y+5	; 0x05
    3888:	3e 81       	ldd	r19, Y+6	; 0x06
    388a:	2f 5f       	subi	r18, 0xFF	; 255
    388c:	3f 4f       	sbci	r19, 0xFF	; 255
    388e:	3e 83       	std	Y+6, r19	; 0x06
    3890:	2d 83       	std	Y+5, r18	; 0x05
    3892:	4e 15       	cp	r20, r14
    3894:	5f 05       	cpc	r21, r15
    3896:	09 f0       	breq	.+2      	; 0x389a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x43e>
    3898:	c1 cf       	rjmp	.-126    	; 0x381c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3c0>
    389a:	8c 0d       	add	r24, r12
    389c:	9d 1d       	adc	r25, r13
    389e:	6b 81       	ldd	r22, Y+3	; 0x03
    38a0:	7c 81       	ldd	r23, Y+4	; 0x04
    38a2:	6c 0d       	add	r22, r12
    38a4:	7d 1d       	adc	r23, r13
    38a6:	7c 83       	std	Y+4, r23	; 0x04
    38a8:	6b 83       	std	Y+3, r22	; 0x03
    38aa:	73 94       	inc	r7
    38ac:	48 0d       	add	r20, r8
    38ae:	59 1d       	adc	r21, r9
    38b0:	ab 80       	ldd	r10, Y+3	; 0x03
    38b2:	bc 80       	ldd	r11, Y+4	; 0x04
    38b4:	a8 0c       	add	r10, r8
    38b6:	b9 1c       	adc	r11, r9
    38b8:	bc 82       	std	Y+4, r11	; 0x04
    38ba:	ab 82       	std	Y+3, r10	; 0x03
    38bc:	82 0d       	add	r24, r2
    38be:	93 1d       	adc	r25, r3
    38c0:	74 10       	cpse	r7, r4
    38c2:	9f cf       	rjmp	.-194    	; 0x3802 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3a6>
    38c4:	b2 ce       	rjmp	.-668    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    38c6:	65 2d       	mov	r22, r5
    38c8:	70 e0       	ldi	r23, 0x00	; 0
    38ca:	a9 80       	ldd	r10, Y+1	; 0x01
    38cc:	ba 80       	ldd	r11, Y+2	; 0x02
    38ce:	a4 0e       	add	r10, r20
    38d0:	b5 1e       	adc	r11, r21
    38d2:	dc 01       	movw	r26, r24
    38d4:	a6 5c       	subi	r26, 0xC6	; 198
    38d6:	be 4f       	sbci	r27, 0xFE	; 254
    38d8:	20 e8       	ldi	r18, 0x80	; 128
    38da:	30 e0       	ldi	r19, 0x00	; 0
    38dc:	69 01       	movw	r12, r18
    38de:	c6 1a       	sub	r12, r22
    38e0:	d7 0a       	sbc	r13, r23
    38e2:	86 1a       	sub	r8, r22
    38e4:	97 0a       	sbc	r9, r23
    38e6:	88 0c       	add	r8, r8
    38e8:	99 1c       	adc	r9, r9
    38ea:	81 e0       	ldi	r24, 0x01	; 1
    38ec:	90 e0       	ldi	r25, 0x00	; 0
    38ee:	7c 01       	movw	r14, r24
    38f0:	06 2c       	mov	r0, r6
    38f2:	01 c0       	rjmp	.+2      	; 0x38f6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x49a>
    38f4:	ee 0c       	add	r14, r14
    38f6:	0a 94       	dec	r0
    38f8:	ea f7       	brpl	.-6      	; 0x38f4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x498>
    38fa:	45 2d       	mov	r20, r5
    38fc:	54 2d       	mov	r21, r4
    38fe:	67 2d       	mov	r22, r7
    3900:	f5 01       	movw	r30, r10
    3902:	86 01       	movw	r16, r12
    3904:	94 01       	movw	r18, r8
    3906:	cf 93       	push	r28
    3908:	df 93       	push	r29
    390a:	ed 01       	movw	r28, r26
    390c:	ef 96       	adiw	r28, 0x3f	; 63
    390e:	ef 96       	adiw	r28, 0x3f	; 63
    3910:	22 96       	adiw	r28, 0x02	; 2

00003912 <loop_x>:
    3912:	a5 90       	lpm	r10, Z+
    3914:	c5 90       	lpm	r12, Z+
    3916:	66 20       	and	r6, r6
    3918:	59 f0       	breq	.+22     	; 0x3930 <end_second_page>
    391a:	ae 9c       	mul	r10, r14
    391c:	50 01       	movw	r10, r0
    391e:	ce 9c       	mul	r12, r14
    3920:	60 01       	movw	r12, r0
    3922:	67 30       	cpi	r22, 0x07	; 7
    3924:	2c f4       	brge	.+10     	; 0x3930 <end_second_page>
    3926:	88 80       	ld	r8, Y
    3928:	d0 94       	com	r13
    392a:	8d 20       	and	r8, r13
    392c:	8b 28       	or	r8, r11
    392e:	89 92       	st	Y+, r8

00003930 <end_second_page>:
    3930:	66 23       	and	r22, r22
    3932:	3a f0       	brmi	.+14     	; 0x3942 <skip_first_page>
    3934:	8c 90       	ld	r8, X
    3936:	c0 94       	com	r12
    3938:	8c 20       	and	r8, r12
    393a:	8a 28       	or	r8, r10
    393c:	8d 92       	st	X+, r8
    393e:	0c 94 a2 1c 	jmp	0x3944	; 0x3944 <end_first_page>

00003942 <skip_first_page>:
    3942:	11 96       	adiw	r26, 0x01	; 1

00003944 <end_first_page>:
    3944:	4a 95       	dec	r20
    3946:	29 f7       	brne	.-54     	; 0x3912 <loop_x>

00003948 <next_loop_y>:
    3948:	5a 95       	dec	r21
    394a:	51 f0       	breq	.+20     	; 0x3960 <finished>
    394c:	45 2d       	mov	r20, r5
    394e:	63 95       	inc	r22
    3950:	11 24       	eor	r1, r1
    3952:	e2 0f       	add	r30, r18
    3954:	f1 1d       	adc	r31, r1
    3956:	a0 0f       	add	r26, r16
    3958:	b1 1d       	adc	r27, r1
    395a:	c0 0f       	add	r28, r16
    395c:	d1 1d       	adc	r29, r1
    395e:	d9 cf       	rjmp	.-78     	; 0x3912 <loop_x>

00003960 <finished>:
    3960:	df 91       	pop	r29
    3962:	cf 91       	pop	r28
    3964:	11 24       	eor	r1, r1
    3966:	61 ce       	rjmp	.-830    	; 0x362a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>

00003968 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    3968:	8f 92       	push	r8
    396a:	9f 92       	push	r9
    396c:	af 92       	push	r10
    396e:	bf 92       	push	r11
    3970:	cf 92       	push	r12
    3972:	ef 92       	push	r14
    3974:	0f 93       	push	r16
    3976:	1f 93       	push	r17
    3978:	cf 93       	push	r28
    397a:	df 93       	push	r29
    397c:	e8 01       	movw	r28, r16
    397e:	41 15       	cp	r20, r1
    3980:	51 05       	cpc	r21, r1
    3982:	09 f4       	brne	.+2      	; 0x3986 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    3984:	3d c0       	rjmp	.+122    	; 0x3a00 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3986:	fa 01       	movw	r30, r20
    3988:	04 91       	lpm	r16, Z
    398a:	31 96       	adiw	r30, 0x01	; 1
    398c:	e4 91       	lpm	r30, Z
    398e:	4e 5f       	subi	r20, 0xFE	; 254
    3990:	5f 4f       	sbci	r21, 0xFF	; 255
    3992:	22 23       	and	r18, r18
    3994:	09 f4       	brne	.+2      	; 0x3998 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    3996:	3f c0       	rjmp	.+126    	; 0x3a16 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    3998:	a1 e0       	ldi	r26, 0x01	; 1
    399a:	b0 e0       	ldi	r27, 0x00	; 0
    399c:	3e 2f       	mov	r19, r30
    399e:	37 70       	andi	r19, 0x07	; 7
    39a0:	09 f4       	brne	.+2      	; 0x39a4 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    39a2:	41 c0       	rjmp	.+130    	; 0x3a26 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    39a4:	ae 2e       	mov	r10, r30
    39a6:	a6 94       	lsr	r10
    39a8:	a6 94       	lsr	r10
    39aa:	a6 94       	lsr	r10
    39ac:	aa 0e       	add	r10, r26
    39ae:	bb 2e       	mov	r11, r27
    39b0:	b1 1c       	adc	r11, r1
    39b2:	0a 9d       	mul	r16, r10
    39b4:	40 01       	movw	r8, r0
    39b6:	0b 9d       	mul	r16, r11
    39b8:	90 0c       	add	r9, r0
    39ba:	11 24       	eor	r1, r1
    39bc:	a2 2f       	mov	r26, r18
    39be:	b0 e0       	ldi	r27, 0x00	; 0
    39c0:	f3 e0       	ldi	r31, 0x03	; 3
    39c2:	cf 16       	cp	r12, r31
    39c4:	99 f1       	breq	.+102    	; 0x3a2c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    39c6:	8a 9e       	mul	r8, r26
    39c8:	90 01       	movw	r18, r0
    39ca:	8b 9e       	mul	r8, r27
    39cc:	30 0d       	add	r19, r0
    39ce:	9a 9e       	mul	r9, r26
    39d0:	30 0d       	add	r19, r0
    39d2:	11 24       	eor	r1, r1
    39d4:	42 0f       	add	r20, r18
    39d6:	53 1f       	adc	r21, r19
    39d8:	20 97       	sbiw	r28, 0x00	; 0
    39da:	c1 f1       	breq	.+112    	; 0x3a4c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    39dc:	e8 9c       	mul	r14, r8
    39de:	90 01       	movw	r18, r0
    39e0:	e9 9c       	mul	r14, r9
    39e2:	30 0d       	add	r19, r0
    39e4:	11 24       	eor	r1, r1
    39e6:	c2 0f       	add	r28, r18
    39e8:	d3 1f       	adc	r29, r19
    39ea:	ff ef       	ldi	r31, 0xFF	; 255
    39ec:	cf 12       	cpse	r12, r31
    39ee:	04 c0       	rjmp	.+8      	; 0x39f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    39f0:	cc 24       	eor	r12, r12
    39f2:	c3 94       	inc	r12
    39f4:	20 97       	sbiw	r28, 0x00	; 0
    39f6:	69 f1       	breq	.+90     	; 0x3a52 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    39f8:	ee 2e       	mov	r14, r30
    39fa:	9e 01       	movw	r18, r28
    39fc:	0e 94 2e 1a 	call	0x345c	; 0x345c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3a00:	df 91       	pop	r29
    3a02:	cf 91       	pop	r28
    3a04:	1f 91       	pop	r17
    3a06:	0f 91       	pop	r16
    3a08:	ef 90       	pop	r14
    3a0a:	cf 90       	pop	r12
    3a0c:	bf 90       	pop	r11
    3a0e:	af 90       	pop	r10
    3a10:	9f 90       	pop	r9
    3a12:	8f 90       	pop	r8
    3a14:	08 95       	ret
    3a16:	ee 20       	and	r14, r14
    3a18:	41 f3       	breq	.-48     	; 0x39ea <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    3a1a:	a1 e0       	ldi	r26, 0x01	; 1
    3a1c:	b0 e0       	ldi	r27, 0x00	; 0
    3a1e:	3e 2f       	mov	r19, r30
    3a20:	37 70       	andi	r19, 0x07	; 7
    3a22:	09 f0       	breq	.+2      	; 0x3a26 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3a24:	bf cf       	rjmp	.-130    	; 0x39a4 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3a26:	b0 e0       	ldi	r27, 0x00	; 0
    3a28:	a0 e0       	ldi	r26, 0x00	; 0
    3a2a:	bc cf       	rjmp	.-136    	; 0x39a4 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3a2c:	aa 0f       	add	r26, r26
    3a2e:	bb 1f       	adc	r27, r27
    3a30:	a8 9d       	mul	r26, r8
    3a32:	90 01       	movw	r18, r0
    3a34:	a9 9d       	mul	r26, r9
    3a36:	30 0d       	add	r19, r0
    3a38:	b8 9d       	mul	r27, r8
    3a3a:	30 0d       	add	r19, r0
    3a3c:	11 24       	eor	r1, r1
    3a3e:	42 0f       	add	r20, r18
    3a40:	53 1f       	adc	r21, r19
    3a42:	ee 2e       	mov	r14, r30
    3a44:	9e 01       	movw	r18, r28
    3a46:	0e 94 2e 1a 	call	0x345c	; 0x345c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3a4a:	da cf       	rjmp	.-76     	; 0x3a00 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3a4c:	2f ef       	ldi	r18, 0xFF	; 255
    3a4e:	c2 12       	cpse	r12, r18
    3a50:	d3 cf       	rjmp	.-90     	; 0x39f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3a52:	d0 e0       	ldi	r29, 0x00	; 0
    3a54:	c0 e0       	ldi	r28, 0x00	; 0
    3a56:	22 e0       	ldi	r18, 0x02	; 2
    3a58:	c2 2e       	mov	r12, r18
    3a5a:	ce cf       	rjmp	.-100    	; 0x39f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00003a5c <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>:
    3a5c:	cf 92       	push	r12
    3a5e:	ef 92       	push	r14
    3a60:	0f 93       	push	r16
    3a62:	1f 93       	push	r17
    3a64:	f9 01       	movw	r30, r18
    3a66:	20 2f       	mov	r18, r16
    3a68:	cc 24       	eor	r12, r12
    3a6a:	c3 94       	inc	r12
    3a6c:	8f 01       	movw	r16, r30
    3a6e:	0e 94 b4 1c 	call	0x3968	; 0x3968 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3a72:	1f 91       	pop	r17
    3a74:	0f 91       	pop	r16
    3a76:	ef 90       	pop	r14
    3a78:	cf 90       	pop	r12
    3a7a:	08 95       	ret

00003a7c <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>:
    3a7c:	cf 92       	push	r12
    3a7e:	ef 92       	push	r14
    3a80:	0f 93       	push	r16
    3a82:	1f 93       	push	r17
    3a84:	32 e0       	ldi	r19, 0x02	; 2
    3a86:	c3 2e       	mov	r12, r19
    3a88:	e1 2c       	mov	r14, r1
    3a8a:	10 e0       	ldi	r17, 0x00	; 0
    3a8c:	00 e0       	ldi	r16, 0x00	; 0
    3a8e:	0e 94 b4 1c 	call	0x3968	; 0x3968 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3a92:	1f 91       	pop	r17
    3a94:	0f 91       	pop	r16
    3a96:	ef 90       	pop	r14
    3a98:	cf 90       	pop	r12
    3a9a:	08 95       	ret

00003a9c <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    3a9c:	cf 92       	push	r12
    3a9e:	ef 92       	push	r14
    3aa0:	0f 93       	push	r16
    3aa2:	1f 93       	push	r17
    3aa4:	3a ef       	ldi	r19, 0xFA	; 250
    3aa6:	c3 2e       	mov	r12, r19
    3aa8:	e1 2c       	mov	r14, r1
    3aaa:	10 e0       	ldi	r17, 0x00	; 0
    3aac:	00 e0       	ldi	r16, 0x00	; 0
    3aae:	0e 94 b4 1c 	call	0x3968	; 0x3968 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3ab2:	1f 91       	pop	r17
    3ab4:	0f 91       	pop	r16
    3ab6:	ef 90       	pop	r14
    3ab8:	cf 90       	pop	r12
    3aba:	08 95       	ret

00003abc <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>:
    3abc:	cf 92       	push	r12
    3abe:	ef 92       	push	r14
    3ac0:	0f 93       	push	r16
    3ac2:	1f 93       	push	r17
    3ac4:	33 e0       	ldi	r19, 0x03	; 3
    3ac6:	c3 2e       	mov	r12, r19
    3ac8:	e1 2c       	mov	r14, r1
    3aca:	10 e0       	ldi	r17, 0x00	; 0
    3acc:	00 e0       	ldi	r16, 0x00	; 0
    3ace:	0e 94 b4 1c 	call	0x3968	; 0x3968 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3ad2:	1f 91       	pop	r17
    3ad4:	0f 91       	pop	r16
    3ad6:	ef 90       	pop	r14
    3ad8:	cf 90       	pop	r12
    3ada:	08 95       	ret

00003adc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    3adc:	2f 92       	push	r2
    3ade:	3f 92       	push	r3
    3ae0:	4f 92       	push	r4
    3ae2:	5f 92       	push	r5
    3ae4:	6f 92       	push	r6
    3ae6:	7f 92       	push	r7
    3ae8:	8f 92       	push	r8
    3aea:	9f 92       	push	r9
    3aec:	af 92       	push	r10
    3aee:	bf 92       	push	r11
    3af0:	cf 92       	push	r12
    3af2:	df 92       	push	r13
    3af4:	ef 92       	push	r14
    3af6:	ff 92       	push	r15
    3af8:	0f 93       	push	r16
    3afa:	1f 93       	push	r17
    3afc:	cf 93       	push	r28
    3afe:	df 93       	push	r29
    3b00:	cd b7       	in	r28, 0x3d	; 61
    3b02:	de b7       	in	r29, 0x3e	; 62
    3b04:	61 97       	sbiw	r28, 0x11	; 17
    3b06:	0f b6       	in	r0, 0x3f	; 63
    3b08:	f8 94       	cli
    3b0a:	de bf       	out	0x3e, r29	; 62
    3b0c:	0f be       	out	0x3f, r0	; 63
    3b0e:	cd bf       	out	0x3d, r28	; 61
    3b10:	fc 01       	movw	r30, r24
    3b12:	e0 0f       	add	r30, r16
    3b14:	f1 1d       	adc	r31, r1
    3b16:	1e 16       	cp	r1, r30
    3b18:	1f 06       	cpc	r1, r31
    3b1a:	0c f0       	brlt	.+2      	; 0x3b1e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x42>
    3b1c:	24 c1       	rjmp	.+584    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b1e:	80 38       	cpi	r24, 0x80	; 128
    3b20:	91 05       	cpc	r25, r1
    3b22:	0c f0       	brlt	.+2      	; 0x3b26 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4a>
    3b24:	20 c1       	rjmp	.+576    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b26:	db 01       	movw	r26, r22
    3b28:	ae 0d       	add	r26, r14
    3b2a:	b1 1d       	adc	r27, r1
    3b2c:	1a 16       	cp	r1, r26
    3b2e:	1b 06       	cpc	r1, r27
    3b30:	0c f0       	brlt	.+2      	; 0x3b34 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x58>
    3b32:	19 c1       	rjmp	.+562    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b34:	60 34       	cpi	r22, 0x40	; 64
    3b36:	71 05       	cpc	r23, r1
    3b38:	0c f0       	brlt	.+2      	; 0x3b3c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x60>
    3b3a:	15 c1       	rjmp	.+554    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b3c:	41 15       	cp	r20, r1
    3b3e:	51 05       	cpc	r21, r1
    3b40:	09 f4       	brne	.+2      	; 0x3b44 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x68>
    3b42:	11 c1       	rjmp	.+546    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b44:	a6 2f       	mov	r26, r22
    3b46:	a7 70       	andi	r26, 0x07	; 7
    3b48:	5a 2e       	mov	r5, r26
    3b4a:	db 01       	movw	r26, r22
    3b4c:	77 fd       	sbrc	r23, 7
    3b4e:	17 96       	adiw	r26, 0x07	; 7
    3b50:	b5 95       	asr	r27
    3b52:	a7 95       	ror	r26
    3b54:	b5 95       	asr	r27
    3b56:	a7 95       	ror	r26
    3b58:	b5 95       	asr	r27
    3b5a:	a7 95       	ror	r26
    3b5c:	da 2e       	mov	r13, r26
    3b5e:	77 fd       	sbrc	r23, 7
    3b60:	3d c1       	rjmp	.+634    	; 0x3ddc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x300>
    3b62:	60 e0       	ldi	r22, 0x00	; 0
    3b64:	b0 e0       	ldi	r27, 0x00	; 0
    3b66:	a0 e0       	ldi	r26, 0x00	; 0
    3b68:	97 ff       	sbrs	r25, 7
    3b6a:	05 c0       	rjmp	.+10     	; 0x3b76 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9a>
    3b6c:	aa 27       	eor	r26, r26
    3b6e:	bb 27       	eor	r27, r27
    3b70:	a8 1b       	sub	r26, r24
    3b72:	b9 0b       	sbc	r27, r25
    3b74:	6a 2f       	mov	r22, r26
    3b76:	40 2e       	mov	r4, r16
    3b78:	46 1a       	sub	r4, r22
    3b7a:	e0 38       	cpi	r30, 0x80	; 128
    3b7c:	f1 05       	cpc	r31, r1
    3b7e:	0c f0       	brlt	.+2      	; 0x3b82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3b80:	15 c1       	rjmp	.+554    	; 0x3dac <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d0>
    3b82:	ad 2c       	mov	r10, r13
    3b84:	0d 2c       	mov	r0, r13
    3b86:	00 0c       	add	r0, r0
    3b88:	bb 08       	sbc	r11, r11
    3b8a:	fd 2c       	mov	r15, r13
    3b8c:	ef ef       	ldi	r30, 0xFF	; 255
    3b8e:	de 16       	cp	r13, r30
    3b90:	0c f4       	brge	.+2      	; 0x3b94 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb8>
    3b92:	15 c1       	rjmp	.+554    	; 0x3dbe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e2>
    3b94:	fd 01       	movw	r30, r26
    3b96:	ba 82       	std	Y+2, r11	; 0x02
    3b98:	a9 82       	std	Y+1, r10	; 0x01
    3b9a:	10 e0       	ldi	r17, 0x00	; 0
    3b9c:	61 e0       	ldi	r22, 0x01	; 1
    3b9e:	7e 2d       	mov	r23, r14
    3ba0:	77 70       	andi	r23, 0x07	; 7
    3ba2:	09 f4       	brne	.+2      	; 0x3ba6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3ba4:	01 c1       	rjmp	.+514    	; 0x3da8 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2cc>
    3ba6:	e6 94       	lsr	r14
    3ba8:	e6 94       	lsr	r14
    3baa:	e6 94       	lsr	r14
    3bac:	e6 0e       	add	r14, r22
    3bae:	ae 0c       	add	r10, r14
    3bb0:	b1 1c       	adc	r11, r1
    3bb2:	69 e0       	ldi	r22, 0x09	; 9
    3bb4:	a6 16       	cp	r10, r22
    3bb6:	b1 04       	cpc	r11, r1
    3bb8:	0c f0       	brlt	.+2      	; 0x3bbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3bba:	fd c0       	rjmp	.+506    	; 0x3db6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2da>
    3bbc:	6e 2d       	mov	r22, r14
    3bbe:	61 1b       	sub	r22, r17
    3bc0:	e9 80       	ldd	r14, Y+1	; 0x01
    3bc2:	fa 80       	ldd	r15, Y+2	; 0x02
    3bc4:	f6 94       	lsr	r15
    3bc6:	fe 2c       	mov	r15, r14
    3bc8:	ee 24       	eor	r14, r14
    3bca:	f7 94       	ror	r15
    3bcc:	e7 94       	ror	r14
    3bce:	e8 0e       	add	r14, r24
    3bd0:	f9 1e       	adc	r15, r25
    3bd2:	ea 0e       	add	r14, r26
    3bd4:	fb 1e       	adc	r15, r27
    3bd6:	65 2c       	mov	r6, r5
    3bd8:	05 2c       	mov	r0, r5
    3bda:	00 0c       	add	r0, r0
    3bdc:	77 08       	sbc	r7, r7
    3bde:	73 e0       	ldi	r23, 0x03	; 3
    3be0:	5f 01       	movw	r10, r30
    3be2:	c7 16       	cp	r12, r23
    3be4:	09 f4       	brne	.+2      	; 0x3be8 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10c>
    3be6:	01 c1       	rjmp	.+514    	; 0x3dea <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x30e>
    3be8:	81 e0       	ldi	r24, 0x01	; 1
    3bea:	90 e0       	ldi	r25, 0x00	; 0
    3bec:	9d 87       	std	Y+13, r25	; 0x0d
    3bee:	8c 87       	std	Y+12, r24	; 0x0c
    3bf0:	04 19       	sub	r16, r4
    3bf2:	08 9f       	mul	r16, r24
    3bf4:	00 2d       	mov	r16, r0
    3bf6:	11 24       	eor	r1, r1
    3bf8:	a4 0e       	add	r10, r20
    3bfa:	b5 1e       	adc	r11, r21
    3bfc:	21 15       	cp	r18, r1
    3bfe:	31 05       	cpc	r19, r1
    3c00:	09 f4       	brne	.+2      	; 0x3c04 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>
    3c02:	fc c0       	rjmp	.+504    	; 0x3dfc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x320>
    3c04:	2e 0f       	add	r18, r30
    3c06:	3f 1f       	adc	r19, r31
    3c08:	66 23       	and	r22, r22
    3c0a:	09 f4       	brne	.+2      	; 0x3c0e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    3c0c:	ac c0       	rjmp	.+344    	; 0x3d66 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3c0e:	8f ef       	ldi	r24, 0xFF	; 255
    3c10:	90 e0       	ldi	r25, 0x00	; 0
    3c12:	05 2c       	mov	r0, r5
    3c14:	02 c0       	rjmp	.+4      	; 0x3c1a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13e>
    3c16:	88 0f       	add	r24, r24
    3c18:	99 1f       	adc	r25, r25
    3c1a:	0a 94       	dec	r0
    3c1c:	e2 f7       	brpl	.-8      	; 0x3c16 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13a>
    3c1e:	1c 01       	movw	r2, r24
    3c20:	20 94       	com	r2
    3c22:	30 94       	com	r3
    3c24:	3c 82       	std	Y+4, r3	; 0x04
    3c26:	2b 82       	std	Y+3, r2	; 0x03
    3c28:	10 e0       	ldi	r17, 0x00	; 0
    3c2a:	80 e8       	ldi	r24, 0x80	; 128
    3c2c:	90 e0       	ldi	r25, 0x00	; 0
    3c2e:	ac 01       	movw	r20, r24
    3c30:	44 19       	sub	r20, r4
    3c32:	51 09       	sbc	r21, r1
    3c34:	58 87       	std	Y+8, r21	; 0x08
    3c36:	4f 83       	std	Y+7, r20	; 0x07
    3c38:	6d 0d       	add	r22, r13
    3c3a:	22 24       	eor	r2, r2
    3c3c:	2a 94       	dec	r2
    3c3e:	24 0c       	add	r2, r4
    3c40:	31 2c       	mov	r3, r1
    3c42:	c1 01       	movw	r24, r2
    3c44:	01 96       	adiw	r24, 0x01	; 1
    3c46:	9b 87       	std	Y+11, r25	; 0x0b
    3c48:	8a 87       	std	Y+10, r24	; 0x0a
    3c4a:	ec 85       	ldd	r30, Y+12	; 0x0c
    3c4c:	fd 85       	ldd	r31, Y+13	; 0x0d
    3c4e:	8e 9f       	mul	r24, r30
    3c50:	a0 01       	movw	r20, r0
    3c52:	8f 9f       	mul	r24, r31
    3c54:	50 0d       	add	r21, r0
    3c56:	9e 9f       	mul	r25, r30
    3c58:	50 0d       	add	r21, r0
    3c5a:	11 24       	eor	r1, r1
    3c5c:	5e 83       	std	Y+6, r21	; 0x06
    3c5e:	4d 83       	std	Y+5, r20	; 0x05
    3c60:	a1 01       	movw	r20, r2
    3c62:	45 5c       	subi	r20, 0xC5	; 197
    3c64:	5e 4f       	sbci	r21, 0xFE	; 254
    3c66:	49 86       	std	Y+9, r4	; 0x09
    3c68:	3a 83       	std	Y+2, r19	; 0x02
    3c6a:	29 83       	std	Y+1, r18	; 0x01
    3c6c:	46 2e       	mov	r4, r22
    3c6e:	ff 87       	std	Y+15, r31	; 0x0f
    3c70:	ee 87       	std	Y+14, r30	; 0x0e
    3c72:	3c 2d       	mov	r19, r12
    3c74:	5d 87       	std	Y+13, r21	; 0x0d
    3c76:	4c 87       	std	Y+12, r20	; 0x0c
    3c78:	35 2c       	mov	r3, r5
    3c7a:	5d 2c       	mov	r5, r13
    3c7c:	68 01       	movw	r12, r16
    3c7e:	59 85       	ldd	r21, Y+9	; 0x09
    3c80:	55 23       	and	r21, r21
    3c82:	09 f4       	brne	.+2      	; 0x3c86 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1aa>
    3c84:	61 c0       	rjmp	.+194    	; 0x3d48 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26c>
    3c86:	d7 01       	movw	r26, r14
    3c88:	a6 5c       	subi	r26, 0xC6	; 198
    3c8a:	be 4f       	sbci	r27, 0xFE	; 254
    3c8c:	0c 85       	ldd	r16, Y+12	; 0x0c
    3c8e:	1d 85       	ldd	r17, Y+13	; 0x0d
    3c90:	0e 0d       	add	r16, r14
    3c92:	1f 1d       	adc	r17, r15
    3c94:	69 81       	ldd	r22, Y+1	; 0x01
    3c96:	7a 81       	ldd	r23, Y+2	; 0x02
    3c98:	a5 01       	movw	r20, r10
    3c9a:	84 2c       	mov	r8, r4
    3c9c:	43 2c       	mov	r4, r3
    3c9e:	33 c0       	rjmp	.+102    	; 0x3d06 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22a>
    3ca0:	3b 3f       	cpi	r19, 0xFB	; 251
    3ca2:	09 f4       	brne	.+2      	; 0x3ca6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ca>
    3ca4:	79 c0       	rjmp	.+242    	; 0x3d98 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2bc>
    3ca6:	fb 01       	movw	r30, r22
    3ca8:	24 91       	lpm	r18, Z
    3caa:	e2 2f       	mov	r30, r18
    3cac:	f0 e0       	ldi	r31, 0x00	; 0
    3cae:	06 2c       	mov	r0, r6
    3cb0:	02 c0       	rjmp	.+4      	; 0x3cb6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1da>
    3cb2:	ee 0f       	add	r30, r30
    3cb4:	ff 1f       	adc	r31, r31
    3cb6:	0a 94       	dec	r0
    3cb8:	e2 f7       	brpl	.-8      	; 0x3cb2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1d6>
    3cba:	1f 01       	movw	r2, r30
    3cbc:	20 94       	com	r2
    3cbe:	30 94       	com	r3
    3cc0:	39 8a       	std	Y+17, r3	; 0x11
    3cc2:	28 8a       	std	Y+16, r2	; 0x10
    3cc4:	57 fc       	sbrc	r5, 7
    3cc6:	05 c0       	rjmp	.+10     	; 0x3cd2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    3cc8:	9c 90       	ld	r9, X
    3cca:	38 88       	ldd	r3, Y+16	; 0x10
    3ccc:	93 20       	and	r9, r3
    3cce:	98 2a       	or	r9, r24
    3cd0:	9c 92       	st	X, r9
    3cd2:	44 20       	and	r4, r4
    3cd4:	71 f0       	breq	.+28     	; 0x3cf2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3cd6:	26 e0       	ldi	r18, 0x06	; 6
    3cd8:	25 15       	cp	r18, r5
    3cda:	5c f0       	brlt	.+22     	; 0x3cf2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3cdc:	1d 01       	movw	r2, r26
    3cde:	e0 e8       	ldi	r30, 0x80	; 128
    3ce0:	2e 0e       	add	r2, r30
    3ce2:	31 1c       	adc	r3, r1
    3ce4:	f1 01       	movw	r30, r2
    3ce6:	80 81       	ld	r24, Z
    3ce8:	f9 89       	ldd	r31, Y+17	; 0x11
    3cea:	8f 23       	and	r24, r31
    3cec:	89 2b       	or	r24, r25
    3cee:	f1 01       	movw	r30, r2
    3cf0:	80 83       	st	Z, r24
    3cf2:	2e 84       	ldd	r2, Y+14	; 0x0e
    3cf4:	3f 84       	ldd	r3, Y+15	; 0x0f
    3cf6:	62 0d       	add	r22, r2
    3cf8:	73 1d       	adc	r23, r3
    3cfa:	42 0d       	add	r20, r2
    3cfc:	53 1d       	adc	r21, r3
    3cfe:	11 96       	adiw	r26, 0x01	; 1
    3d00:	0a 17       	cp	r16, r26
    3d02:	1b 07       	cpc	r17, r27
    3d04:	89 f0       	breq	.+34     	; 0x3d28 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x24c>
    3d06:	fa 01       	movw	r30, r20
    3d08:	84 91       	lpm	r24, Z
    3d0a:	90 e0       	ldi	r25, 0x00	; 0
    3d0c:	06 2c       	mov	r0, r6
    3d0e:	02 c0       	rjmp	.+4      	; 0x3d14 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    3d10:	88 0f       	add	r24, r24
    3d12:	99 1f       	adc	r25, r25
    3d14:	0a 94       	dec	r0
    3d16:	e2 f7       	brpl	.-8      	; 0x3d10 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x234>
    3d18:	32 30       	cpi	r19, 0x02	; 2
    3d1a:	09 f0       	breq	.+2      	; 0x3d1e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x242>
    3d1c:	c1 cf       	rjmp	.-126    	; 0x3ca0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c4>
    3d1e:	2b 80       	ldd	r2, Y+3	; 0x03
    3d20:	3c 80       	ldd	r3, Y+4	; 0x04
    3d22:	39 8a       	std	Y+17, r3	; 0x11
    3d24:	28 8a       	std	Y+16, r2	; 0x10
    3d26:	ce cf       	rjmp	.-100    	; 0x3cc4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3d28:	34 2c       	mov	r3, r4
    3d2a:	48 2c       	mov	r4, r8
    3d2c:	4a 85       	ldd	r20, Y+10	; 0x0a
    3d2e:	5b 85       	ldd	r21, Y+11	; 0x0b
    3d30:	e4 0e       	add	r14, r20
    3d32:	f5 1e       	adc	r15, r21
    3d34:	69 81       	ldd	r22, Y+1	; 0x01
    3d36:	7a 81       	ldd	r23, Y+2	; 0x02
    3d38:	8d 81       	ldd	r24, Y+5	; 0x05
    3d3a:	9e 81       	ldd	r25, Y+6	; 0x06
    3d3c:	68 0f       	add	r22, r24
    3d3e:	79 1f       	adc	r23, r25
    3d40:	7a 83       	std	Y+2, r23	; 0x02
    3d42:	69 83       	std	Y+1, r22	; 0x01
    3d44:	a8 0e       	add	r10, r24
    3d46:	b9 1e       	adc	r11, r25
    3d48:	53 94       	inc	r5
    3d4a:	ac 0c       	add	r10, r12
    3d4c:	bd 1c       	adc	r11, r13
    3d4e:	49 81       	ldd	r20, Y+1	; 0x01
    3d50:	5a 81       	ldd	r21, Y+2	; 0x02
    3d52:	4c 0d       	add	r20, r12
    3d54:	5d 1d       	adc	r21, r13
    3d56:	5a 83       	std	Y+2, r21	; 0x02
    3d58:	49 83       	std	Y+1, r20	; 0x01
    3d5a:	6f 81       	ldd	r22, Y+7	; 0x07
    3d5c:	78 85       	ldd	r23, Y+8	; 0x08
    3d5e:	e6 0e       	add	r14, r22
    3d60:	f7 1e       	adc	r15, r23
    3d62:	54 10       	cpse	r5, r4
    3d64:	8c cf       	rjmp	.-232    	; 0x3c7e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1a2>
    3d66:	61 96       	adiw	r28, 0x11	; 17
    3d68:	0f b6       	in	r0, 0x3f	; 63
    3d6a:	f8 94       	cli
    3d6c:	de bf       	out	0x3e, r29	; 62
    3d6e:	0f be       	out	0x3f, r0	; 63
    3d70:	cd bf       	out	0x3d, r28	; 61
    3d72:	df 91       	pop	r29
    3d74:	cf 91       	pop	r28
    3d76:	1f 91       	pop	r17
    3d78:	0f 91       	pop	r16
    3d7a:	ff 90       	pop	r15
    3d7c:	ef 90       	pop	r14
    3d7e:	df 90       	pop	r13
    3d80:	cf 90       	pop	r12
    3d82:	bf 90       	pop	r11
    3d84:	af 90       	pop	r10
    3d86:	9f 90       	pop	r9
    3d88:	8f 90       	pop	r8
    3d8a:	7f 90       	pop	r7
    3d8c:	6f 90       	pop	r6
    3d8e:	5f 90       	pop	r5
    3d90:	4f 90       	pop	r4
    3d92:	3f 90       	pop	r3
    3d94:	2f 90       	pop	r2
    3d96:	08 95       	ret
    3d98:	1c 01       	movw	r2, r24
    3d9a:	20 94       	com	r2
    3d9c:	30 94       	com	r3
    3d9e:	39 8a       	std	Y+17, r3	; 0x11
    3da0:	28 8a       	std	Y+16, r2	; 0x10
    3da2:	90 e0       	ldi	r25, 0x00	; 0
    3da4:	80 e0       	ldi	r24, 0x00	; 0
    3da6:	8e cf       	rjmp	.-228    	; 0x3cc4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3da8:	60 e0       	ldi	r22, 0x00	; 0
    3daa:	fd ce       	rjmp	.-518    	; 0x3ba6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3dac:	70 e8       	ldi	r23, 0x80	; 128
    3dae:	47 2e       	mov	r4, r23
    3db0:	48 1a       	sub	r4, r24
    3db2:	46 1a       	sub	r4, r22
    3db4:	e6 ce       	rjmp	.-564    	; 0x3b82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3db6:	68 e0       	ldi	r22, 0x08	; 8
    3db8:	e6 2e       	mov	r14, r22
    3dba:	ef 18       	sub	r14, r15
    3dbc:	ff ce       	rjmp	.-514    	; 0x3bbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3dbe:	1a 2d       	mov	r17, r10
    3dc0:	10 95       	com	r17
    3dc2:	d1 0e       	add	r13, r17
    3dc4:	2d 2c       	mov	r2, r13
    3dc6:	0d 2c       	mov	r0, r13
    3dc8:	00 0c       	add	r0, r0
    3dca:	33 08       	sbc	r3, r3
    3dcc:	3a 82       	std	Y+2, r3	; 0x02
    3dce:	29 82       	std	Y+1, r2	; 0x01
    3dd0:	fd 01       	movw	r30, r26
    3dd2:	01 9f       	mul	r16, r17
    3dd4:	e0 0d       	add	r30, r0
    3dd6:	f1 1d       	adc	r31, r1
    3dd8:	11 24       	eor	r1, r1
    3dda:	e0 ce       	rjmp	.-576    	; 0x3b9c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xc0>
    3ddc:	55 20       	and	r5, r5
    3dde:	09 f4       	brne	.+2      	; 0x3de2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x306>
    3de0:	c0 ce       	rjmp	.-640    	; 0x3b62 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    3de2:	dd 24       	eor	r13, r13
    3de4:	da 94       	dec	r13
    3de6:	da 0e       	add	r13, r26
    3de8:	bc ce       	rjmp	.-648    	; 0x3b62 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    3dea:	aa 0c       	add	r10, r10
    3dec:	bb 1c       	adc	r11, r11
    3dee:	f5 01       	movw	r30, r10
    3df0:	31 96       	adiw	r30, 0x01	; 1
    3df2:	82 e0       	ldi	r24, 0x02	; 2
    3df4:	90 e0       	ldi	r25, 0x00	; 0
    3df6:	9d 87       	std	Y+13, r25	; 0x0d
    3df8:	8c 87       	std	Y+12, r24	; 0x0c
    3dfa:	fa ce       	rjmp	.-524    	; 0x3bf0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x114>
    3dfc:	9a 01       	movw	r18, r20
    3dfe:	02 cf       	rjmp	.-508    	; 0x3c04 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>

00003e00 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    3e00:	8f 92       	push	r8
    3e02:	9f 92       	push	r9
    3e04:	af 92       	push	r10
    3e06:	bf 92       	push	r11
    3e08:	cf 92       	push	r12
    3e0a:	ef 92       	push	r14
    3e0c:	0f 93       	push	r16
    3e0e:	1f 93       	push	r17
    3e10:	cf 93       	push	r28
    3e12:	df 93       	push	r29
    3e14:	e8 01       	movw	r28, r16
    3e16:	41 15       	cp	r20, r1
    3e18:	51 05       	cpc	r21, r1
    3e1a:	09 f4       	brne	.+2      	; 0x3e1e <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    3e1c:	3d c0       	rjmp	.+122    	; 0x3e98 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3e1e:	fa 01       	movw	r30, r20
    3e20:	04 91       	lpm	r16, Z
    3e22:	31 96       	adiw	r30, 0x01	; 1
    3e24:	e4 91       	lpm	r30, Z
    3e26:	4e 5f       	subi	r20, 0xFE	; 254
    3e28:	5f 4f       	sbci	r21, 0xFF	; 255
    3e2a:	22 23       	and	r18, r18
    3e2c:	09 f4       	brne	.+2      	; 0x3e30 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    3e2e:	3f c0       	rjmp	.+126    	; 0x3eae <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    3e30:	a1 e0       	ldi	r26, 0x01	; 1
    3e32:	b0 e0       	ldi	r27, 0x00	; 0
    3e34:	3e 2f       	mov	r19, r30
    3e36:	37 70       	andi	r19, 0x07	; 7
    3e38:	09 f4       	brne	.+2      	; 0x3e3c <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3e3a:	41 c0       	rjmp	.+130    	; 0x3ebe <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3e3c:	ae 2e       	mov	r10, r30
    3e3e:	a6 94       	lsr	r10
    3e40:	a6 94       	lsr	r10
    3e42:	a6 94       	lsr	r10
    3e44:	aa 0e       	add	r10, r26
    3e46:	bb 2e       	mov	r11, r27
    3e48:	b1 1c       	adc	r11, r1
    3e4a:	0a 9d       	mul	r16, r10
    3e4c:	40 01       	movw	r8, r0
    3e4e:	0b 9d       	mul	r16, r11
    3e50:	90 0c       	add	r9, r0
    3e52:	11 24       	eor	r1, r1
    3e54:	a2 2f       	mov	r26, r18
    3e56:	b0 e0       	ldi	r27, 0x00	; 0
    3e58:	f3 e0       	ldi	r31, 0x03	; 3
    3e5a:	cf 16       	cp	r12, r31
    3e5c:	99 f1       	breq	.+102    	; 0x3ec4 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    3e5e:	8a 9e       	mul	r8, r26
    3e60:	90 01       	movw	r18, r0
    3e62:	8b 9e       	mul	r8, r27
    3e64:	30 0d       	add	r19, r0
    3e66:	9a 9e       	mul	r9, r26
    3e68:	30 0d       	add	r19, r0
    3e6a:	11 24       	eor	r1, r1
    3e6c:	42 0f       	add	r20, r18
    3e6e:	53 1f       	adc	r21, r19
    3e70:	20 97       	sbiw	r28, 0x00	; 0
    3e72:	c1 f1       	breq	.+112    	; 0x3ee4 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    3e74:	e8 9c       	mul	r14, r8
    3e76:	90 01       	movw	r18, r0
    3e78:	e9 9c       	mul	r14, r9
    3e7a:	30 0d       	add	r19, r0
    3e7c:	11 24       	eor	r1, r1
    3e7e:	c2 0f       	add	r28, r18
    3e80:	d3 1f       	adc	r29, r19
    3e82:	ff ef       	ldi	r31, 0xFF	; 255
    3e84:	cf 12       	cpse	r12, r31
    3e86:	04 c0       	rjmp	.+8      	; 0x3e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3e88:	cc 24       	eor	r12, r12
    3e8a:	c3 94       	inc	r12
    3e8c:	20 97       	sbiw	r28, 0x00	; 0
    3e8e:	69 f1       	breq	.+90     	; 0x3eea <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    3e90:	ee 2e       	mov	r14, r30
    3e92:	9e 01       	movw	r18, r28
    3e94:	0e 94 6e 1d 	call	0x3adc	; 0x3adc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3e98:	df 91       	pop	r29
    3e9a:	cf 91       	pop	r28
    3e9c:	1f 91       	pop	r17
    3e9e:	0f 91       	pop	r16
    3ea0:	ef 90       	pop	r14
    3ea2:	cf 90       	pop	r12
    3ea4:	bf 90       	pop	r11
    3ea6:	af 90       	pop	r10
    3ea8:	9f 90       	pop	r9
    3eaa:	8f 90       	pop	r8
    3eac:	08 95       	ret
    3eae:	ee 20       	and	r14, r14
    3eb0:	41 f3       	breq	.-48     	; 0x3e82 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    3eb2:	a1 e0       	ldi	r26, 0x01	; 1
    3eb4:	b0 e0       	ldi	r27, 0x00	; 0
    3eb6:	3e 2f       	mov	r19, r30
    3eb8:	37 70       	andi	r19, 0x07	; 7
    3eba:	09 f0       	breq	.+2      	; 0x3ebe <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3ebc:	bf cf       	rjmp	.-130    	; 0x3e3c <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3ebe:	b0 e0       	ldi	r27, 0x00	; 0
    3ec0:	a0 e0       	ldi	r26, 0x00	; 0
    3ec2:	bc cf       	rjmp	.-136    	; 0x3e3c <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3ec4:	aa 0f       	add	r26, r26
    3ec6:	bb 1f       	adc	r27, r27
    3ec8:	a8 9d       	mul	r26, r8
    3eca:	90 01       	movw	r18, r0
    3ecc:	a9 9d       	mul	r26, r9
    3ece:	30 0d       	add	r19, r0
    3ed0:	b8 9d       	mul	r27, r8
    3ed2:	30 0d       	add	r19, r0
    3ed4:	11 24       	eor	r1, r1
    3ed6:	42 0f       	add	r20, r18
    3ed8:	53 1f       	adc	r21, r19
    3eda:	ee 2e       	mov	r14, r30
    3edc:	9e 01       	movw	r18, r28
    3ede:	0e 94 6e 1d 	call	0x3adc	; 0x3adc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3ee2:	da cf       	rjmp	.-76     	; 0x3e98 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3ee4:	2f ef       	ldi	r18, 0xFF	; 255
    3ee6:	c2 12       	cpse	r12, r18
    3ee8:	d3 cf       	rjmp	.-90     	; 0x3e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3eea:	d0 e0       	ldi	r29, 0x00	; 0
    3eec:	c0 e0       	ldi	r28, 0x00	; 0
    3eee:	22 e0       	ldi	r18, 0x02	; 2
    3ef0:	c2 2e       	mov	r12, r18
    3ef2:	ce cf       	rjmp	.-100    	; 0x3e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00003ef4 <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>:
    3ef4:	cf 92       	push	r12
    3ef6:	ef 92       	push	r14
    3ef8:	0f 93       	push	r16
    3efa:	1f 93       	push	r17
    3efc:	3b ef       	ldi	r19, 0xFB	; 251
    3efe:	c3 2e       	mov	r12, r19
    3f00:	e1 2c       	mov	r14, r1
    3f02:	10 e0       	ldi	r17, 0x00	; 0
    3f04:	00 e0       	ldi	r16, 0x00	; 0
    3f06:	0e 94 00 1f 	call	0x3e00	; 0x3e00 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3f0a:	1f 91       	pop	r17
    3f0c:	0f 91       	pop	r16
    3f0e:	ef 90       	pop	r14
    3f10:	cf 90       	pop	r12
    3f12:	08 95       	ret

00003f14 <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    3f14:	cf 92       	push	r12
    3f16:	ef 92       	push	r14
    3f18:	0f 93       	push	r16
    3f1a:	1f 93       	push	r17
    3f1c:	3a ef       	ldi	r19, 0xFA	; 250
    3f1e:	c3 2e       	mov	r12, r19
    3f20:	e1 2c       	mov	r14, r1
    3f22:	10 e0       	ldi	r17, 0x00	; 0
    3f24:	00 e0       	ldi	r16, 0x00	; 0
    3f26:	0e 94 00 1f 	call	0x3e00	; 0x3e00 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3f2a:	1f 91       	pop	r17
    3f2c:	0f 91       	pop	r16
    3f2e:	ef 90       	pop	r14
    3f30:	cf 90       	pop	r12
    3f32:	08 95       	ret

00003f34 <Print::write(unsigned char const*, unsigned int)>:
    3f34:	cf 92       	push	r12
    3f36:	df 92       	push	r13
    3f38:	ef 92       	push	r14
    3f3a:	ff 92       	push	r15
    3f3c:	0f 93       	push	r16
    3f3e:	1f 93       	push	r17
    3f40:	cf 93       	push	r28
    3f42:	df 93       	push	r29
    3f44:	41 15       	cp	r20, r1
    3f46:	51 05       	cpc	r21, r1
    3f48:	09 f1       	breq	.+66     	; 0x3f8c <Print::write(unsigned char const*, unsigned int)+0x58>
    3f4a:	6a 01       	movw	r12, r20
    3f4c:	8c 01       	movw	r16, r24
    3f4e:	7b 01       	movw	r14, r22
    3f50:	d0 e0       	ldi	r29, 0x00	; 0
    3f52:	c0 e0       	ldi	r28, 0x00	; 0
    3f54:	04 c0       	rjmp	.+8      	; 0x3f5e <Print::write(unsigned char const*, unsigned int)+0x2a>
    3f56:	21 96       	adiw	r28, 0x01	; 1
    3f58:	cc 16       	cp	r12, r28
    3f5a:	dd 06       	cpc	r13, r29
    3f5c:	69 f0       	breq	.+26     	; 0x3f78 <Print::write(unsigned char const*, unsigned int)+0x44>
    3f5e:	d7 01       	movw	r26, r14
    3f60:	6d 91       	ld	r22, X+
    3f62:	7d 01       	movw	r14, r26
    3f64:	d8 01       	movw	r26, r16
    3f66:	ed 91       	ld	r30, X+
    3f68:	fc 91       	ld	r31, X
    3f6a:	01 90       	ld	r0, Z+
    3f6c:	f0 81       	ld	r31, Z
    3f6e:	e0 2d       	mov	r30, r0
    3f70:	c8 01       	movw	r24, r16
    3f72:	09 95       	icall
    3f74:	89 2b       	or	r24, r25
    3f76:	79 f7       	brne	.-34     	; 0x3f56 <Print::write(unsigned char const*, unsigned int)+0x22>
    3f78:	ce 01       	movw	r24, r28
    3f7a:	df 91       	pop	r29
    3f7c:	cf 91       	pop	r28
    3f7e:	1f 91       	pop	r17
    3f80:	0f 91       	pop	r16
    3f82:	ff 90       	pop	r15
    3f84:	ef 90       	pop	r14
    3f86:	df 90       	pop	r13
    3f88:	cf 90       	pop	r12
    3f8a:	08 95       	ret
    3f8c:	d0 e0       	ldi	r29, 0x00	; 0
    3f8e:	c0 e0       	ldi	r28, 0x00	; 0
    3f90:	f3 cf       	rjmp	.-26     	; 0x3f78 <Print::write(unsigned char const*, unsigned int)+0x44>

00003f92 <Print::print(__FlashStringHelper const*)>:
    3f92:	ef 92       	push	r14
    3f94:	ff 92       	push	r15
    3f96:	0f 93       	push	r16
    3f98:	1f 93       	push	r17
    3f9a:	cf 93       	push	r28
    3f9c:	df 93       	push	r29
    3f9e:	fb 01       	movw	r30, r22
    3fa0:	64 91       	lpm	r22, Z
    3fa2:	66 23       	and	r22, r22
    3fa4:	f1 f0       	breq	.+60     	; 0x3fe2 <Print::print(__FlashStringHelper const*)+0x50>
    3fa6:	7f 01       	movw	r14, r30
    3fa8:	8c 01       	movw	r16, r24
    3faa:	d0 e0       	ldi	r29, 0x00	; 0
    3fac:	c0 e0       	ldi	r28, 0x00	; 0
    3fae:	07 c0       	rjmp	.+14     	; 0x3fbe <Print::print(__FlashStringHelper const*)+0x2c>
    3fb0:	21 96       	adiw	r28, 0x01	; 1
    3fb2:	fe 01       	movw	r30, r28
    3fb4:	ee 0d       	add	r30, r14
    3fb6:	ff 1d       	adc	r31, r15
    3fb8:	64 91       	lpm	r22, Z
    3fba:	66 23       	and	r22, r22
    3fbc:	51 f0       	breq	.+20     	; 0x3fd2 <Print::print(__FlashStringHelper const*)+0x40>
    3fbe:	d8 01       	movw	r26, r16
    3fc0:	ed 91       	ld	r30, X+
    3fc2:	fc 91       	ld	r31, X
    3fc4:	01 90       	ld	r0, Z+
    3fc6:	f0 81       	ld	r31, Z
    3fc8:	e0 2d       	mov	r30, r0
    3fca:	c8 01       	movw	r24, r16
    3fcc:	09 95       	icall
    3fce:	89 2b       	or	r24, r25
    3fd0:	79 f7       	brne	.-34     	; 0x3fb0 <Print::print(__FlashStringHelper const*)+0x1e>
    3fd2:	ce 01       	movw	r24, r28
    3fd4:	df 91       	pop	r29
    3fd6:	cf 91       	pop	r28
    3fd8:	1f 91       	pop	r17
    3fda:	0f 91       	pop	r16
    3fdc:	ff 90       	pop	r15
    3fde:	ef 90       	pop	r14
    3fe0:	08 95       	ret
    3fe2:	d0 e0       	ldi	r29, 0x00	; 0
    3fe4:	c0 e0       	ldi	r28, 0x00	; 0
    3fe6:	f5 cf       	rjmp	.-22     	; 0x3fd2 <Print::print(__FlashStringHelper const*)+0x40>

00003fe8 <Print::printNumber(unsigned long, unsigned char)>:
    3fe8:	8f 92       	push	r8
    3fea:	9f 92       	push	r9
    3fec:	af 92       	push	r10
    3fee:	bf 92       	push	r11
    3ff0:	ef 92       	push	r14
    3ff2:	ff 92       	push	r15
    3ff4:	0f 93       	push	r16
    3ff6:	1f 93       	push	r17
    3ff8:	cf 93       	push	r28
    3ffa:	df 93       	push	r29
    3ffc:	cd b7       	in	r28, 0x3d	; 61
    3ffe:	de b7       	in	r29, 0x3e	; 62
    4000:	a1 97       	sbiw	r28, 0x21	; 33
    4002:	0f b6       	in	r0, 0x3f	; 63
    4004:	f8 94       	cli
    4006:	de bf       	out	0x3e, r29	; 62
    4008:	0f be       	out	0x3f, r0	; 63
    400a:	cd bf       	out	0x3d, r28	; 61
    400c:	7c 01       	movw	r14, r24
    400e:	fa 01       	movw	r30, r20
    4010:	cb 01       	movw	r24, r22
    4012:	19 a2       	std	Y+33, r1	; 0x21
    4014:	22 30       	cpi	r18, 0x02	; 2
    4016:	08 f4       	brcc	.+2      	; 0x401a <Print::printNumber(unsigned long, unsigned char)+0x32>
    4018:	2a e0       	ldi	r18, 0x0A	; 10
    401a:	82 2e       	mov	r8, r18
    401c:	91 2c       	mov	r9, r1
    401e:	b1 2c       	mov	r11, r1
    4020:	a1 2c       	mov	r10, r1
    4022:	8e 01       	movw	r16, r28
    4024:	0f 5d       	subi	r16, 0xDF	; 223
    4026:	1f 4f       	sbci	r17, 0xFF	; 255
    4028:	08 c0       	rjmp	.+16     	; 0x403a <Print::printNumber(unsigned long, unsigned char)+0x52>
    402a:	60 5d       	subi	r22, 0xD0	; 208
    402c:	d8 01       	movw	r26, r16
    402e:	6e 93       	st	-X, r22
    4030:	8d 01       	movw	r16, r26
    4032:	23 2b       	or	r18, r19
    4034:	24 2b       	or	r18, r20
    4036:	25 2b       	or	r18, r21
    4038:	89 f0       	breq	.+34     	; 0x405c <Print::printNumber(unsigned long, unsigned char)+0x74>
    403a:	bf 01       	movw	r22, r30
    403c:	a5 01       	movw	r20, r10
    403e:	94 01       	movw	r18, r8
    4040:	0e 94 06 22 	call	0x440c	; 0x440c <__udivmodsi4>
    4044:	f9 01       	movw	r30, r18
    4046:	ca 01       	movw	r24, r20
    4048:	6a 30       	cpi	r22, 0x0A	; 10
    404a:	7c f3       	brlt	.-34     	; 0x402a <Print::printNumber(unsigned long, unsigned char)+0x42>
    404c:	69 5c       	subi	r22, 0xC9	; 201
    404e:	d8 01       	movw	r26, r16
    4050:	6e 93       	st	-X, r22
    4052:	8d 01       	movw	r16, r26
    4054:	23 2b       	or	r18, r19
    4056:	24 2b       	or	r18, r20
    4058:	25 2b       	or	r18, r21
    405a:	79 f7       	brne	.-34     	; 0x403a <Print::printNumber(unsigned long, unsigned char)+0x52>
    405c:	90 e0       	ldi	r25, 0x00	; 0
    405e:	80 e0       	ldi	r24, 0x00	; 0
    4060:	10 97       	sbiw	r26, 0x00	; 0
    4062:	89 f0       	breq	.+34     	; 0x4086 <Print::printNumber(unsigned long, unsigned char)+0x9e>
    4064:	fd 01       	movw	r30, r26
    4066:	01 90       	ld	r0, Z+
    4068:	00 20       	and	r0, r0
    406a:	e9 f7       	brne	.-6      	; 0x4066 <Print::printNumber(unsigned long, unsigned char)+0x7e>
    406c:	31 97       	sbiw	r30, 0x01	; 1
    406e:	af 01       	movw	r20, r30
    4070:	4a 1b       	sub	r20, r26
    4072:	5b 0b       	sbc	r21, r27
    4074:	d7 01       	movw	r26, r14
    4076:	ed 91       	ld	r30, X+
    4078:	fc 91       	ld	r31, X
    407a:	02 80       	ldd	r0, Z+2	; 0x02
    407c:	f3 81       	ldd	r31, Z+3	; 0x03
    407e:	e0 2d       	mov	r30, r0
    4080:	b8 01       	movw	r22, r16
    4082:	c7 01       	movw	r24, r14
    4084:	09 95       	icall
    4086:	a1 96       	adiw	r28, 0x21	; 33
    4088:	0f b6       	in	r0, 0x3f	; 63
    408a:	f8 94       	cli
    408c:	de bf       	out	0x3e, r29	; 62
    408e:	0f be       	out	0x3f, r0	; 63
    4090:	cd bf       	out	0x3d, r28	; 61
    4092:	df 91       	pop	r29
    4094:	cf 91       	pop	r28
    4096:	1f 91       	pop	r17
    4098:	0f 91       	pop	r16
    409a:	ff 90       	pop	r15
    409c:	ef 90       	pop	r14
    409e:	bf 90       	pop	r11
    40a0:	af 90       	pop	r10
    40a2:	9f 90       	pop	r9
    40a4:	8f 90       	pop	r8
    40a6:	08 95       	ret

000040a8 <Print::print(long, int)>:
    40a8:	cf 92       	push	r12
    40aa:	df 92       	push	r13
    40ac:	ef 92       	push	r14
    40ae:	ff 92       	push	r15
    40b0:	0f 93       	push	r16
    40b2:	1f 93       	push	r17
    40b4:	cf 93       	push	r28
    40b6:	df 93       	push	r29
    40b8:	21 15       	cp	r18, r1
    40ba:	31 05       	cpc	r19, r1
    40bc:	81 f0       	breq	.+32     	; 0x40de <Print::print(long, int)+0x36>
    40be:	2a 30       	cpi	r18, 0x0A	; 10
    40c0:	31 05       	cpc	r19, r1
    40c2:	19 f4       	brne	.+6      	; 0x40ca <Print::print(long, int)+0x22>
    40c4:	2a e0       	ldi	r18, 0x0A	; 10
    40c6:	77 fd       	sbrc	r23, 7
    40c8:	1a c0       	rjmp	.+52     	; 0x40fe <Print::print(long, int)+0x56>
    40ca:	df 91       	pop	r29
    40cc:	cf 91       	pop	r28
    40ce:	1f 91       	pop	r17
    40d0:	0f 91       	pop	r16
    40d2:	ff 90       	pop	r15
    40d4:	ef 90       	pop	r14
    40d6:	df 90       	pop	r13
    40d8:	cf 90       	pop	r12
    40da:	0c 94 f4 1f 	jmp	0x3fe8	; 0x3fe8 <Print::printNumber(unsigned long, unsigned char)>
    40de:	dc 01       	movw	r26, r24
    40e0:	ed 91       	ld	r30, X+
    40e2:	fc 91       	ld	r31, X
    40e4:	01 90       	ld	r0, Z+
    40e6:	f0 81       	ld	r31, Z
    40e8:	e0 2d       	mov	r30, r0
    40ea:	64 2f       	mov	r22, r20
    40ec:	df 91       	pop	r29
    40ee:	cf 91       	pop	r28
    40f0:	1f 91       	pop	r17
    40f2:	0f 91       	pop	r16
    40f4:	ff 90       	pop	r15
    40f6:	ef 90       	pop	r14
    40f8:	df 90       	pop	r13
    40fa:	cf 90       	pop	r12
    40fc:	09 94       	ijmp
    40fe:	6a 01       	movw	r12, r20
    4100:	7b 01       	movw	r14, r22
    4102:	ec 01       	movw	r28, r24
    4104:	e8 81       	ld	r30, Y
    4106:	f9 81       	ldd	r31, Y+1	; 0x01
    4108:	01 90       	ld	r0, Z+
    410a:	f0 81       	ld	r31, Z
    410c:	e0 2d       	mov	r30, r0
    410e:	6d e2       	ldi	r22, 0x2D	; 45
    4110:	09 95       	icall
    4112:	8c 01       	movw	r16, r24
    4114:	44 27       	eor	r20, r20
    4116:	55 27       	eor	r21, r21
    4118:	ba 01       	movw	r22, r20
    411a:	4c 19       	sub	r20, r12
    411c:	5d 09       	sbc	r21, r13
    411e:	6e 09       	sbc	r22, r14
    4120:	7f 09       	sbc	r23, r15
    4122:	2a e0       	ldi	r18, 0x0A	; 10
    4124:	ce 01       	movw	r24, r28
    4126:	0e 94 f4 1f 	call	0x3fe8	; 0x3fe8 <Print::printNumber(unsigned long, unsigned char)>
    412a:	80 0f       	add	r24, r16
    412c:	91 1f       	adc	r25, r17
    412e:	df 91       	pop	r29
    4130:	cf 91       	pop	r28
    4132:	1f 91       	pop	r17
    4134:	0f 91       	pop	r16
    4136:	ff 90       	pop	r15
    4138:	ef 90       	pop	r14
    413a:	df 90       	pop	r13
    413c:	cf 90       	pop	r12
    413e:	08 95       	ret

00004140 <Print::print(int, int)>:
    4140:	9a 01       	movw	r18, r20
    4142:	ab 01       	movw	r20, r22
    4144:	77 0f       	add	r23, r23
    4146:	66 0b       	sbc	r22, r22
    4148:	77 0b       	sbc	r23, r23
    414a:	0c 94 54 20 	jmp	0x40a8	; 0x40a8 <Print::print(long, int)>

0000414e <Print::print(unsigned long, int)>:
    414e:	21 15       	cp	r18, r1
    4150:	31 05       	cpc	r19, r1
    4152:	41 f4       	brne	.+16     	; 0x4164 <Print::print(unsigned long, int)+0x16>
    4154:	dc 01       	movw	r26, r24
    4156:	ed 91       	ld	r30, X+
    4158:	fc 91       	ld	r31, X
    415a:	01 90       	ld	r0, Z+
    415c:	f0 81       	ld	r31, Z
    415e:	e0 2d       	mov	r30, r0
    4160:	64 2f       	mov	r22, r20
    4162:	09 94       	ijmp
    4164:	0c 94 f4 1f 	jmp	0x3fe8	; 0x3fe8 <Print::printNumber(unsigned long, unsigned char)>

00004168 <Print::print(unsigned char, int)>:
    4168:	9a 01       	movw	r18, r20
    416a:	46 2f       	mov	r20, r22
    416c:	50 e0       	ldi	r21, 0x00	; 0
    416e:	70 e0       	ldi	r23, 0x00	; 0
    4170:	60 e0       	ldi	r22, 0x00	; 0
    4172:	0c 94 a7 20 	jmp	0x414e	; 0x414e <Print::print(unsigned long, int)>

00004176 <Print::print(unsigned int, int)>:
    4176:	9a 01       	movw	r18, r20
    4178:	ab 01       	movw	r20, r22
    417a:	70 e0       	ldi	r23, 0x00	; 0
    417c:	60 e0       	ldi	r22, 0x00	; 0
    417e:	0c 94 a7 20 	jmp	0x414e	; 0x414e <Print::print(unsigned long, int)>

00004182 <__vector_23>:
    4182:	1f 92       	push	r1
    4184:	0f 92       	push	r0
    4186:	0f b6       	in	r0, 0x3f	; 63
    4188:	0f 92       	push	r0
    418a:	11 24       	eor	r1, r1
    418c:	2f 93       	push	r18
    418e:	3f 93       	push	r19
    4190:	8f 93       	push	r24
    4192:	9f 93       	push	r25
    4194:	af 93       	push	r26
    4196:	bf 93       	push	r27
    4198:	80 91 3b 05 	lds	r24, 0x053B	; 0x80053b <timer0_millis>
    419c:	90 91 3c 05 	lds	r25, 0x053C	; 0x80053c <timer0_millis+0x1>
    41a0:	a0 91 3d 05 	lds	r26, 0x053D	; 0x80053d <timer0_millis+0x2>
    41a4:	b0 91 3e 05 	lds	r27, 0x053E	; 0x80053e <timer0_millis+0x3>
    41a8:	30 91 3a 05 	lds	r19, 0x053A	; 0x80053a <timer0_fract>
    41ac:	23 e0       	ldi	r18, 0x03	; 3
    41ae:	23 0f       	add	r18, r19
    41b0:	2d 37       	cpi	r18, 0x7D	; 125
    41b2:	68 f1       	brcs	.+90     	; 0x420e <__vector_23+0x8c>
    41b4:	26 e8       	ldi	r18, 0x86	; 134
    41b6:	23 0f       	add	r18, r19
    41b8:	02 96       	adiw	r24, 0x02	; 2
    41ba:	a1 1d       	adc	r26, r1
    41bc:	b1 1d       	adc	r27, r1
    41be:	20 93 3a 05 	sts	0x053A, r18	; 0x80053a <timer0_fract>
    41c2:	80 93 3b 05 	sts	0x053B, r24	; 0x80053b <timer0_millis>
    41c6:	90 93 3c 05 	sts	0x053C, r25	; 0x80053c <timer0_millis+0x1>
    41ca:	a0 93 3d 05 	sts	0x053D, r26	; 0x80053d <timer0_millis+0x2>
    41ce:	b0 93 3e 05 	sts	0x053E, r27	; 0x80053e <timer0_millis+0x3>
    41d2:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    41d6:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    41da:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    41de:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    41e2:	01 96       	adiw	r24, 0x01	; 1
    41e4:	a1 1d       	adc	r26, r1
    41e6:	b1 1d       	adc	r27, r1
    41e8:	80 93 3f 05 	sts	0x053F, r24	; 0x80053f <timer0_overflow_count>
    41ec:	90 93 40 05 	sts	0x0540, r25	; 0x800540 <timer0_overflow_count+0x1>
    41f0:	a0 93 41 05 	sts	0x0541, r26	; 0x800541 <timer0_overflow_count+0x2>
    41f4:	b0 93 42 05 	sts	0x0542, r27	; 0x800542 <timer0_overflow_count+0x3>
    41f8:	bf 91       	pop	r27
    41fa:	af 91       	pop	r26
    41fc:	9f 91       	pop	r25
    41fe:	8f 91       	pop	r24
    4200:	3f 91       	pop	r19
    4202:	2f 91       	pop	r18
    4204:	0f 90       	pop	r0
    4206:	0f be       	out	0x3f, r0	; 63
    4208:	0f 90       	pop	r0
    420a:	1f 90       	pop	r1
    420c:	18 95       	reti
    420e:	01 96       	adiw	r24, 0x01	; 1
    4210:	a1 1d       	adc	r26, r1
    4212:	b1 1d       	adc	r27, r1
    4214:	d4 cf       	rjmp	.-88     	; 0x41be <__vector_23+0x3c>

00004216 <delay>:
    4216:	8f 92       	push	r8
    4218:	9f 92       	push	r9
    421a:	af 92       	push	r10
    421c:	bf 92       	push	r11
    421e:	cf 92       	push	r12
    4220:	df 92       	push	r13
    4222:	ef 92       	push	r14
    4224:	ff 92       	push	r15
    4226:	4b 01       	movw	r8, r22
    4228:	5c 01       	movw	r10, r24
    422a:	9f b7       	in	r25, 0x3f	; 63
    422c:	f8 94       	cli
    422e:	c0 90 3f 05 	lds	r12, 0x053F	; 0x80053f <timer0_overflow_count>
    4232:	d0 90 40 05 	lds	r13, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    4236:	e0 90 41 05 	lds	r14, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    423a:	f0 90 42 05 	lds	r15, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    423e:	86 b5       	in	r24, 0x26	; 38
    4240:	a8 9b       	sbis	0x15, 0	; 21
    4242:	07 c0       	rjmp	.+14     	; 0x4252 <delay+0x3c>
    4244:	8f 3f       	cpi	r24, 0xFF	; 255
    4246:	29 f0       	breq	.+10     	; 0x4252 <delay+0x3c>
    4248:	2f ef       	ldi	r18, 0xFF	; 255
    424a:	c2 1a       	sub	r12, r18
    424c:	d2 0a       	sbc	r13, r18
    424e:	e2 0a       	sbc	r14, r18
    4250:	f2 0a       	sbc	r15, r18
    4252:	9f bf       	out	0x3f, r25	; 63
    4254:	fe 2c       	mov	r15, r14
    4256:	ed 2c       	mov	r14, r13
    4258:	dc 2c       	mov	r13, r12
    425a:	cc 24       	eor	r12, r12
    425c:	c8 0e       	add	r12, r24
    425e:	d1 1c       	adc	r13, r1
    4260:	e1 1c       	adc	r14, r1
    4262:	f1 1c       	adc	r15, r1
    4264:	cc 0c       	add	r12, r12
    4266:	dd 1c       	adc	r13, r13
    4268:	ee 1c       	adc	r14, r14
    426a:	ff 1c       	adc	r15, r15
    426c:	cc 0c       	add	r12, r12
    426e:	dd 1c       	adc	r13, r13
    4270:	ee 1c       	adc	r14, r14
    4272:	ff 1c       	adc	r15, r15
    4274:	81 14       	cp	r8, r1
    4276:	91 04       	cpc	r9, r1
    4278:	a1 04       	cpc	r10, r1
    427a:	b1 04       	cpc	r11, r1
    427c:	09 f4       	brne	.+2      	; 0x4280 <delay+0x6a>
    427e:	3e c0       	rjmp	.+124    	; 0x42fc <delay+0xe6>
    4280:	0e 94 dd 21 	call	0x43ba	; 0x43ba <yield>
    4284:	3f b7       	in	r19, 0x3f	; 63
    4286:	f8 94       	cli
    4288:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    428c:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    4290:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    4294:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    4298:	26 b5       	in	r18, 0x26	; 38
    429a:	a8 9b       	sbis	0x15, 0	; 21
    429c:	05 c0       	rjmp	.+10     	; 0x42a8 <delay+0x92>
    429e:	2f 3f       	cpi	r18, 0xFF	; 255
    42a0:	19 f0       	breq	.+6      	; 0x42a8 <delay+0x92>
    42a2:	01 96       	adiw	r24, 0x01	; 1
    42a4:	a1 1d       	adc	r26, r1
    42a6:	b1 1d       	adc	r27, r1
    42a8:	3f bf       	out	0x3f, r19	; 63
    42aa:	ba 2f       	mov	r27, r26
    42ac:	a9 2f       	mov	r26, r25
    42ae:	98 2f       	mov	r25, r24
    42b0:	88 27       	eor	r24, r24
    42b2:	82 0f       	add	r24, r18
    42b4:	91 1d       	adc	r25, r1
    42b6:	a1 1d       	adc	r26, r1
    42b8:	b1 1d       	adc	r27, r1
    42ba:	88 0f       	add	r24, r24
    42bc:	99 1f       	adc	r25, r25
    42be:	aa 1f       	adc	r26, r26
    42c0:	bb 1f       	adc	r27, r27
    42c2:	88 0f       	add	r24, r24
    42c4:	99 1f       	adc	r25, r25
    42c6:	aa 1f       	adc	r26, r26
    42c8:	bb 1f       	adc	r27, r27
    42ca:	8c 19       	sub	r24, r12
    42cc:	9d 09       	sbc	r25, r13
    42ce:	ae 09       	sbc	r26, r14
    42d0:	bf 09       	sbc	r27, r15
    42d2:	88 3e       	cpi	r24, 0xE8	; 232
    42d4:	93 40       	sbci	r25, 0x03	; 3
    42d6:	a1 05       	cpc	r26, r1
    42d8:	b1 05       	cpc	r27, r1
    42da:	90 f2       	brcs	.-92     	; 0x4280 <delay+0x6a>
    42dc:	81 e0       	ldi	r24, 0x01	; 1
    42de:	88 1a       	sub	r8, r24
    42e0:	91 08       	sbc	r9, r1
    42e2:	a1 08       	sbc	r10, r1
    42e4:	b1 08       	sbc	r11, r1
    42e6:	28 ee       	ldi	r18, 0xE8	; 232
    42e8:	c2 0e       	add	r12, r18
    42ea:	23 e0       	ldi	r18, 0x03	; 3
    42ec:	d2 1e       	adc	r13, r18
    42ee:	e1 1c       	adc	r14, r1
    42f0:	f1 1c       	adc	r15, r1
    42f2:	81 14       	cp	r8, r1
    42f4:	91 04       	cpc	r9, r1
    42f6:	a1 04       	cpc	r10, r1
    42f8:	b1 04       	cpc	r11, r1
    42fa:	21 f6       	brne	.-120    	; 0x4284 <delay+0x6e>
    42fc:	ff 90       	pop	r15
    42fe:	ef 90       	pop	r14
    4300:	df 90       	pop	r13
    4302:	cf 90       	pop	r12
    4304:	bf 90       	pop	r11
    4306:	af 90       	pop	r10
    4308:	9f 90       	pop	r9
    430a:	8f 90       	pop	r8
    430c:	08 95       	ret

0000430e <init>:
    430e:	78 94       	sei
    4310:	84 b5       	in	r24, 0x24	; 36
    4312:	82 60       	ori	r24, 0x02	; 2
    4314:	84 bd       	out	0x24, r24	; 36
    4316:	84 b5       	in	r24, 0x24	; 36
    4318:	81 60       	ori	r24, 0x01	; 1
    431a:	84 bd       	out	0x24, r24	; 36
    431c:	85 b5       	in	r24, 0x25	; 37
    431e:	82 60       	ori	r24, 0x02	; 2
    4320:	85 bd       	out	0x25, r24	; 37
    4322:	85 b5       	in	r24, 0x25	; 37
    4324:	81 60       	ori	r24, 0x01	; 1
    4326:	85 bd       	out	0x25, r24	; 37
    4328:	ee e6       	ldi	r30, 0x6E	; 110
    432a:	f0 e0       	ldi	r31, 0x00	; 0
    432c:	80 81       	ld	r24, Z
    432e:	81 60       	ori	r24, 0x01	; 1
    4330:	80 83       	st	Z, r24
    4332:	e1 e8       	ldi	r30, 0x81	; 129
    4334:	f0 e0       	ldi	r31, 0x00	; 0
    4336:	10 82       	st	Z, r1
    4338:	80 81       	ld	r24, Z
    433a:	82 60       	ori	r24, 0x02	; 2
    433c:	80 83       	st	Z, r24
    433e:	80 81       	ld	r24, Z
    4340:	81 60       	ori	r24, 0x01	; 1
    4342:	80 83       	st	Z, r24
    4344:	e0 e8       	ldi	r30, 0x80	; 128
    4346:	f0 e0       	ldi	r31, 0x00	; 0
    4348:	80 81       	ld	r24, Z
    434a:	81 60       	ori	r24, 0x01	; 1
    434c:	80 83       	st	Z, r24
    434e:	e1 e9       	ldi	r30, 0x91	; 145
    4350:	f0 e0       	ldi	r31, 0x00	; 0
    4352:	80 81       	ld	r24, Z
    4354:	82 60       	ori	r24, 0x02	; 2
    4356:	80 83       	st	Z, r24
    4358:	80 81       	ld	r24, Z
    435a:	81 60       	ori	r24, 0x01	; 1
    435c:	80 83       	st	Z, r24
    435e:	e0 e9       	ldi	r30, 0x90	; 144
    4360:	f0 e0       	ldi	r31, 0x00	; 0
    4362:	80 81       	ld	r24, Z
    4364:	81 60       	ori	r24, 0x01	; 1
    4366:	80 83       	st	Z, r24
    4368:	e1 ec       	ldi	r30, 0xC1	; 193
    436a:	f0 e0       	ldi	r31, 0x00	; 0
    436c:	80 81       	ld	r24, Z
    436e:	84 60       	ori	r24, 0x04	; 4
    4370:	80 83       	st	Z, r24
    4372:	80 81       	ld	r24, Z
    4374:	82 60       	ori	r24, 0x02	; 2
    4376:	80 83       	st	Z, r24
    4378:	80 81       	ld	r24, Z
    437a:	81 60       	ori	r24, 0x01	; 1
    437c:	80 83       	st	Z, r24
    437e:	e3 ec       	ldi	r30, 0xC3	; 195
    4380:	f0 e0       	ldi	r31, 0x00	; 0
    4382:	80 81       	ld	r24, Z
    4384:	81 60       	ori	r24, 0x01	; 1
    4386:	80 83       	st	Z, r24
    4388:	e0 ec       	ldi	r30, 0xC0	; 192
    438a:	f0 e0       	ldi	r31, 0x00	; 0
    438c:	80 81       	ld	r24, Z
    438e:	82 60       	ori	r24, 0x02	; 2
    4390:	80 83       	st	Z, r24
    4392:	e2 ec       	ldi	r30, 0xC2	; 194
    4394:	f0 e0       	ldi	r31, 0x00	; 0
    4396:	80 81       	ld	r24, Z
    4398:	81 60       	ori	r24, 0x01	; 1
    439a:	80 83       	st	Z, r24
    439c:	ea e7       	ldi	r30, 0x7A	; 122
    439e:	f0 e0       	ldi	r31, 0x00	; 0
    43a0:	80 81       	ld	r24, Z
    43a2:	84 60       	ori	r24, 0x04	; 4
    43a4:	80 83       	st	Z, r24
    43a6:	80 81       	ld	r24, Z
    43a8:	82 60       	ori	r24, 0x02	; 2
    43aa:	80 83       	st	Z, r24
    43ac:	80 81       	ld	r24, Z
    43ae:	81 60       	ori	r24, 0x01	; 1
    43b0:	80 83       	st	Z, r24
    43b2:	80 81       	ld	r24, Z
    43b4:	80 68       	ori	r24, 0x80	; 128
    43b6:	80 83       	st	Z, r24
    43b8:	08 95       	ret

000043ba <yield>:
    43ba:	08 95       	ret

000043bc <__udivmodhi4>:
    43bc:	aa 1b       	sub	r26, r26
    43be:	bb 1b       	sub	r27, r27
    43c0:	51 e1       	ldi	r21, 0x11	; 17
    43c2:	07 c0       	rjmp	.+14     	; 0x43d2 <__udivmodhi4_ep>

000043c4 <__udivmodhi4_loop>:
    43c4:	aa 1f       	adc	r26, r26
    43c6:	bb 1f       	adc	r27, r27
    43c8:	a6 17       	cp	r26, r22
    43ca:	b7 07       	cpc	r27, r23
    43cc:	10 f0       	brcs	.+4      	; 0x43d2 <__udivmodhi4_ep>
    43ce:	a6 1b       	sub	r26, r22
    43d0:	b7 0b       	sbc	r27, r23

000043d2 <__udivmodhi4_ep>:
    43d2:	88 1f       	adc	r24, r24
    43d4:	99 1f       	adc	r25, r25
    43d6:	5a 95       	dec	r21
    43d8:	a9 f7       	brne	.-22     	; 0x43c4 <__udivmodhi4_loop>
    43da:	80 95       	com	r24
    43dc:	90 95       	com	r25
    43de:	bc 01       	movw	r22, r24
    43e0:	cd 01       	movw	r24, r26
    43e2:	08 95       	ret

000043e4 <__divmodhi4>:
    43e4:	97 fb       	bst	r25, 7
    43e6:	07 2e       	mov	r0, r23
    43e8:	16 f4       	brtc	.+4      	; 0x43ee <__divmodhi4+0xa>
    43ea:	00 94       	com	r0
    43ec:	07 d0       	rcall	.+14     	; 0x43fc <__divmodhi4_neg1>
    43ee:	77 fd       	sbrc	r23, 7
    43f0:	09 d0       	rcall	.+18     	; 0x4404 <__divmodhi4_neg2>
    43f2:	0e 94 de 21 	call	0x43bc	; 0x43bc <__udivmodhi4>
    43f6:	07 fc       	sbrc	r0, 7
    43f8:	05 d0       	rcall	.+10     	; 0x4404 <__divmodhi4_neg2>
    43fa:	3e f4       	brtc	.+14     	; 0x440a <__divmodhi4_exit>

000043fc <__divmodhi4_neg1>:
    43fc:	90 95       	com	r25
    43fe:	81 95       	neg	r24
    4400:	9f 4f       	sbci	r25, 0xFF	; 255
    4402:	08 95       	ret

00004404 <__divmodhi4_neg2>:
    4404:	70 95       	com	r23
    4406:	61 95       	neg	r22
    4408:	7f 4f       	sbci	r23, 0xFF	; 255

0000440a <__divmodhi4_exit>:
    440a:	08 95       	ret

0000440c <__udivmodsi4>:
    440c:	a1 e2       	ldi	r26, 0x21	; 33
    440e:	1a 2e       	mov	r1, r26
    4410:	aa 1b       	sub	r26, r26
    4412:	bb 1b       	sub	r27, r27
    4414:	fd 01       	movw	r30, r26
    4416:	0d c0       	rjmp	.+26     	; 0x4432 <__udivmodsi4_ep>

00004418 <__udivmodsi4_loop>:
    4418:	aa 1f       	adc	r26, r26
    441a:	bb 1f       	adc	r27, r27
    441c:	ee 1f       	adc	r30, r30
    441e:	ff 1f       	adc	r31, r31
    4420:	a2 17       	cp	r26, r18
    4422:	b3 07       	cpc	r27, r19
    4424:	e4 07       	cpc	r30, r20
    4426:	f5 07       	cpc	r31, r21
    4428:	20 f0       	brcs	.+8      	; 0x4432 <__udivmodsi4_ep>
    442a:	a2 1b       	sub	r26, r18
    442c:	b3 0b       	sbc	r27, r19
    442e:	e4 0b       	sbc	r30, r20
    4430:	f5 0b       	sbc	r31, r21

00004432 <__udivmodsi4_ep>:
    4432:	66 1f       	adc	r22, r22
    4434:	77 1f       	adc	r23, r23
    4436:	88 1f       	adc	r24, r24
    4438:	99 1f       	adc	r25, r25
    443a:	1a 94       	dec	r1
    443c:	69 f7       	brne	.-38     	; 0x4418 <__udivmodsi4_loop>
    443e:	60 95       	com	r22
    4440:	70 95       	com	r23
    4442:	80 95       	com	r24
    4444:	90 95       	com	r25
    4446:	9b 01       	movw	r18, r22
    4448:	ac 01       	movw	r20, r24
    444a:	bd 01       	movw	r22, r26
    444c:	cf 01       	movw	r24, r30
    444e:	08 95       	ret

00004450 <__tablejump2__>:
    4450:	ee 0f       	add	r30, r30
    4452:	ff 1f       	adc	r31, r31
    4454:	05 90       	lpm	r0, Z+
    4456:	f4 91       	lpm	r31, Z
    4458:	e0 2d       	mov	r30, r0
    445a:	09 94       	ijmp

0000445c <_exit>:
    445c:	f8 94       	cli

0000445e <__stop_program>:
    445e:	ff cf       	rjmp	.-2      	; 0x445e <__stop_program>
