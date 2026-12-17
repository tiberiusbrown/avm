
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
      5c:	0c 94 d5 21 	jmp	0x43aa	; 0x43aa <__vector_23>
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
     68e:	f6 03       	fmuls	r23, r22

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
     6a2:	e6 e4       	ldi	r30, 0x46	; 70
     6a4:	f9 e4       	ldi	r31, 0x49	; 73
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
     6bc:	a7 34       	cpi	r26, 0x47	; 71
     6be:	b2 07       	cpc	r27, r18
     6c0:	e1 f7       	brne	.-8      	; 0x6ba <.do_clear_bss_loop>

000006c2 <__do_global_ctors>:
     6c2:	13 e0       	ldi	r17, 0x03	; 3
     6c4:	c8 e4       	ldi	r28, 0x48	; 72
     6c6:	d3 e0       	ldi	r29, 0x03	; 3
     6c8:	04 c0       	rjmp	.+8      	; 0x6d2 <__do_global_ctors+0x10>
     6ca:	21 97       	sbiw	r28, 0x01	; 1
     6cc:	fe 01       	movw	r30, r28
     6ce:	0e 94 3c 23 	call	0x4678	; 0x4678 <__tablejump2__>
     6d2:	c7 34       	cpi	r28, 0x47	; 71
     6d4:	d1 07       	cpc	r29, r17
     6d6:	c9 f7       	brne	.-14     	; 0x6ca <__do_global_ctors+0x8>
     6d8:	0e 94 72 03 	call	0x6e4	; 0x6e4 <main>
     6dc:	0c 94 a1 24 	jmp	0x4942	; 0x4942 <_exit>

000006e0 <__bad_interrupt>:
     6e0:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

000006e4 <main>:
     6e4:	0e 94 9b 22 	call	0x4536	; 0x4536 <init>
     6e8:	0e 94 2e 1b 	call	0x365c	; 0x365c <Arduboy2Core::boot()>
     6ec:	98 95       	break
     6ee:	98 95       	break
     6f0:	0e 94 ff 03 	call	0x7fe	; 0x7fe <button_press()>
     6f4:	81 11       	cpse	r24, r1
     6f6:	03 c0       	rjmp	.+6      	; 0x6fe <main+0x1a>
     6f8:	81 e0       	ldi	r24, 0x01	; 1
     6fa:	90 e0       	ldi	r25, 0x00	; 0
     6fc:	08 95       	ret
     6fe:	0e 94 34 04 	call	0x868	; 0x868 <button_release()>
     702:	88 23       	and	r24, r24
     704:	c9 f3       	breq	.-14     	; 0x6f8 <main+0x14>
     706:	0e 94 51 04 	call	0x8a2	; 0x8a2 <enemy_turn()>
     70a:	88 23       	and	r24, r24
     70c:	a9 f3       	breq	.-22     	; 0x6f8 <main+0x14>
     70e:	0e 94 2d 05 	call	0xa5a	; 0xa5a <platform_physics()>
     712:	88 23       	and	r24, r24
     714:	89 f3       	breq	.-30     	; 0x6f8 <main+0x14>
     716:	0e 94 e1 05 	call	0xbc2	; 0xbc2 <platform_physics_float()>
     71a:	88 23       	and	r24, r24
     71c:	69 f3       	breq	.-38     	; 0x6f8 <main+0x14>
     71e:	0e 94 f0 06 	call	0xde0	; 0xde0 <particle_update()>
     722:	88 23       	and	r24, r24
     724:	49 f3       	breq	.-46     	; 0x6f8 <main+0x14>
     726:	0e 94 7f 07 	call	0xefe	; 0xefe <tile_background()>
     72a:	88 23       	and	r24, r24
     72c:	29 f3       	breq	.-54     	; 0x6f8 <main+0x14>
     72e:	0e 94 cc 07 	call	0xf98	; 0xf98 <animated_actors()>
     732:	88 23       	and	r24, r24
     734:	09 f3       	breq	.-62     	; 0x6f8 <main+0x14>
     736:	0e 94 03 08 	call	0x1006	; 0x1006 <sprite_effects()>
     73a:	88 23       	and	r24, r24
     73c:	e9 f2       	breq	.-70     	; 0x6f8 <main+0x14>
     73e:	0e 94 4d 08 	call	0x109a	; 0x109a <separate_masks()>
     742:	88 23       	and	r24, r24
     744:	c9 f2       	breq	.-78     	; 0x6f8 <main+0x14>
     746:	0e 94 8c 08 	call	0x1118	; 0x1118 <raw_bitmaps()>
     74a:	88 23       	and	r24, r24
     74c:	a9 f2       	breq	.-86     	; 0x6f8 <main+0x14>
     74e:	0e 94 db 08 	call	0x11b6	; 0x11b6 <vector_hud()>
     752:	88 23       	and	r24, r24
     754:	89 f2       	breq	.-94     	; 0x6f8 <main+0x14>
     756:	0e 94 41 09 	call	0x1282	; 0x1282 <score_text()>
     75a:	88 23       	and	r24, r24
     75c:	69 f2       	breq	.-102    	; 0x6f8 <main+0x14>
     75e:	0e 94 de 09 	call	0x13bc	; 0x13bc <dialog_text()>
     762:	88 23       	and	r24, r24
     764:	49 f2       	breq	.-110    	; 0x6f8 <main+0x14>
     766:	0e 94 04 0a 	call	0x1408	; 0x1408 <title_text()>
     76a:	88 23       	and	r24, r24
     76c:	29 f2       	breq	.-118    	; 0x6f8 <main+0x14>
     76e:	0e 94 44 0a 	call	0x1488	; 0x1488 <display_transfer()>
     772:	88 23       	and	r24, r24
     774:	09 f2       	breq	.-126    	; 0x6f8 <main+0x14>
     776:	0e 94 6a 0a 	call	0x14d4	; 0x14d4 <game_frame()>
     77a:	88 23       	and	r24, r24
     77c:	09 f4       	brne	.+2      	; 0x780 <main+0x9c>
     77e:	bc cf       	rjmp	.-136    	; 0x6f8 <main+0x14>
     780:	0e 94 3a 0b 	call	0x1674	; 0x1674 <framebuffer_fill()>
     784:	88 23       	and	r24, r24
     786:	09 f4       	brne	.+2      	; 0x78a <main+0xa6>
     788:	b7 cf       	rjmp	.-146    	; 0x6f8 <main+0x14>
     78a:	0e 94 5b 0b 	call	0x16b6	; 0x16b6 <outline_triangles()>
     78e:	88 23       	and	r24, r24
     790:	09 f4       	brne	.+2      	; 0x794 <main+0xb0>
     792:	b2 cf       	rjmp	.-156    	; 0x6f8 <main+0x14>
     794:	0e 94 da 0b 	call	0x17b4	; 0x17b4 <filled_triangles()>
     798:	88 23       	and	r24, r24
     79a:	09 f4       	brne	.+2      	; 0x79e <main+0xba>
     79c:	ad cf       	rjmp	.-166    	; 0x6f8 <main+0x14>
     79e:	0e 94 59 0c 	call	0x18b2	; 0x18b2 <outline_circles()>
     7a2:	88 23       	and	r24, r24
     7a4:	09 f4       	brne	.+2      	; 0x7a8 <main+0xc4>
     7a6:	a8 cf       	rjmp	.-176    	; 0x6f8 <main+0x14>
     7a8:	0e 94 c4 0c 	call	0x1988	; 0x1988 <filled_circles()>
     7ac:	88 23       	and	r24, r24
     7ae:	09 f4       	brne	.+2      	; 0x7b2 <main+0xce>
     7b0:	a3 cf       	rjmp	.-186    	; 0x6f8 <main+0x14>
     7b2:	0e 94 2f 0d 	call	0x1a5e	; 0x1a5e <outline_rounded_rectangles()>
     7b6:	88 23       	and	r24, r24
     7b8:	09 f4       	brne	.+2      	; 0x7bc <main+0xd8>
     7ba:	9e cf       	rjmp	.-196    	; 0x6f8 <main+0x14>
     7bc:	0e 94 9e 0d 	call	0x1b3c	; 0x1b3c <filled_rounded_rectangles()>
     7c0:	88 23       	and	r24, r24
     7c2:	09 f4       	brne	.+2      	; 0x7c6 <main+0xe2>
     7c4:	99 cf       	rjmp	.-206    	; 0x6f8 <main+0x14>
     7c6:	0e 94 0d 0e 	call	0x1c1a	; 0x1c1a <outline_rectangles()>
     7ca:	88 23       	and	r24, r24
     7cc:	09 f4       	brne	.+2      	; 0x7d0 <main+0xec>
     7ce:	94 cf       	rjmp	.-216    	; 0x6f8 <main+0x14>
     7d0:	0e 94 76 0e 	call	0x1cec	; 0x1cec <filled_rectangles()>
     7d4:	88 23       	and	r24, r24
     7d6:	09 f4       	brne	.+2      	; 0x7da <main+0xf6>
     7d8:	8f cf       	rjmp	.-226    	; 0x6f8 <main+0x14>
     7da:	0e 94 df 0e 	call	0x1dbe	; 0x1dbe <lines()>
     7de:	88 23       	and	r24, r24
     7e0:	09 f4       	brne	.+2      	; 0x7e4 <main+0x100>
     7e2:	8a cf       	rjmp	.-236    	; 0x6f8 <main+0x14>
     7e4:	98 95       	break
     7e6:	90 e0       	ldi	r25, 0x00	; 0
     7e8:	80 e0       	ldi	r24, 0x00	; 0
     7ea:	08 95       	ret

000007ec <_GLOBAL__sub_I_arduboy>:
     7ec:	e8 e2       	ldi	r30, 0x28	; 40
     7ee:	f1 e0       	ldi	r31, 0x01	; 1
     7f0:	13 82       	std	Z+3, r1	; 0x03
     7f2:	12 82       	std	Z+2, r1	; 0x02
     7f4:	8f e1       	ldi	r24, 0x1F	; 31
     7f6:	91 e0       	ldi	r25, 0x01	; 1
     7f8:	91 83       	std	Z+1, r25	; 0x01
     7fa:	80 83       	st	Z, r24
     7fc:	08 95       	ret

000007fe <button_press()>:
     7fe:	cf 93       	push	r28
     800:	0e 94 11 19 	call	0x3222	; 0x3222 <Arduboy2Base::pollButtons()>
     804:	98 95       	break
     806:	0e 94 11 19 	call	0x3222	; 0x3222 <Arduboy2Base::pollButtons()>
     80a:	80 e4       	ldi	r24, 0x40	; 64
     80c:	0e 94 f2 18 	call	0x31e4	; 0x31e4 <Arduboy2Base::pressed(unsigned char)>
     810:	c0 e0       	ldi	r28, 0x00	; 0
     812:	81 11       	cpse	r24, r1
     814:	14 c0       	rjmp	.+40     	; 0x83e <button_press()+0x40>
     816:	88 e0       	ldi	r24, 0x08	; 8
     818:	0e 94 1a 19 	call	0x3234	; 0x3234 <Arduboy2Base::justPressed(unsigned char)>
     81c:	81 11       	cpse	r24, r1
     81e:	18 c0       	rjmp	.+48     	; 0x850 <button_press()+0x52>
     820:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
     824:	88 34       	cpi	r24, 0x48	; 72
     826:	f1 f0       	breq	.+60     	; 0x864 <button_press()+0x66>
     828:	c0 93 32 01 	sts	0x0132, r28	; 0x800132 <(anonymous namespace)::input_result>
     82c:	98 95       	break
     82e:	90 91 32 01 	lds	r25, 0x0132	; 0x800132 <(anonymous namespace)::input_result>
     832:	81 e0       	ldi	r24, 0x01	; 1
     834:	97 30       	cpi	r25, 0x07	; 7
     836:	09 f0       	breq	.+2      	; 0x83a <button_press()+0x3c>
     838:	80 e0       	ldi	r24, 0x00	; 0
     83a:	cf 91       	pop	r28
     83c:	08 95       	ret
     83e:	80 e2       	ldi	r24, 0x20	; 32
     840:	0e 94 07 19 	call	0x320e	; 0x320e <Arduboy2Base::notPressed(unsigned char)>
     844:	c8 2f       	mov	r28, r24
     846:	88 e0       	ldi	r24, 0x08	; 8
     848:	0e 94 1a 19 	call	0x3234	; 0x3234 <Arduboy2Base::justPressed(unsigned char)>
     84c:	88 23       	and	r24, r24
     84e:	41 f3       	breq	.-48     	; 0x820 <button_press()+0x22>
     850:	8c e0       	ldi	r24, 0x0C	; 12
     852:	0e 94 fd 18 	call	0x31fa	; 0x31fa <Arduboy2Base::anyPressed(unsigned char)>
     856:	88 23       	and	r24, r24
     858:	19 f3       	breq	.-58     	; 0x820 <button_press()+0x22>
     85a:	c2 60       	ori	r28, 0x02	; 2
     85c:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
     860:	88 34       	cpi	r24, 0x48	; 72
     862:	11 f7       	brne	.-60     	; 0x828 <button_press()+0x2a>
     864:	c4 60       	ori	r28, 0x04	; 4
     866:	e0 cf       	rjmp	.-64     	; 0x828 <button_press()+0x2a>

00000868 <button_release()>:
     868:	cf 93       	push	r28
     86a:	98 95       	break
     86c:	0e 94 11 19 	call	0x3222	; 0x3222 <Arduboy2Base::pollButtons()>
     870:	88 e0       	ldi	r24, 0x08	; 8
     872:	0e 94 26 19 	call	0x324c	; 0x324c <Arduboy2Base::justReleased(unsigned char)>
     876:	c8 2f       	mov	r28, r24
     878:	80 e4       	ldi	r24, 0x40	; 64
     87a:	0e 94 26 19 	call	0x324c	; 0x324c <Arduboy2Base::justReleased(unsigned char)>
     87e:	81 11       	cpse	r24, r1
     880:	c2 60       	ori	r28, 0x02	; 2
     882:	88 e4       	ldi	r24, 0x48	; 72
     884:	0e 94 07 19 	call	0x320e	; 0x320e <Arduboy2Base::notPressed(unsigned char)>
     888:	81 11       	cpse	r24, r1
     88a:	c4 60       	ori	r28, 0x04	; 4
     88c:	c0 93 32 01 	sts	0x0132, r28	; 0x800132 <(anonymous namespace)::input_result>
     890:	98 95       	break
     892:	90 91 32 01 	lds	r25, 0x0132	; 0x800132 <(anonymous namespace)::input_result>
     896:	81 e0       	ldi	r24, 0x01	; 1
     898:	97 30       	cpi	r25, 0x07	; 7
     89a:	09 f0       	breq	.+2      	; 0x89e <button_release()+0x36>
     89c:	80 e0       	ldi	r24, 0x00	; 0
     89e:	cf 91       	pop	r28
     8a0:	08 95       	ret

000008a2 <enemy_turn()>:
     8a2:	2f 92       	push	r2
     8a4:	3f 92       	push	r3
     8a6:	4f 92       	push	r4
     8a8:	5f 92       	push	r5
     8aa:	6f 92       	push	r6
     8ac:	7f 92       	push	r7
     8ae:	8f 92       	push	r8
     8b0:	9f 92       	push	r9
     8b2:	af 92       	push	r10
     8b4:	bf 92       	push	r11
     8b6:	cf 92       	push	r12
     8b8:	df 92       	push	r13
     8ba:	ef 92       	push	r14
     8bc:	ff 92       	push	r15
     8be:	0f 93       	push	r16
     8c0:	1f 93       	push	r17
     8c2:	cf 93       	push	r28
     8c4:	df 93       	push	r29
     8c6:	cd b7       	in	r28, 0x3d	; 61
     8c8:	de b7       	in	r29, 0x3e	; 62
     8ca:	c8 54       	subi	r28, 0x48	; 72
     8cc:	d1 09       	sbc	r29, r1
     8ce:	0f b6       	in	r0, 0x3f	; 63
     8d0:	f8 94       	cli
     8d2:	de bf       	out	0x3e, r29	; 62
     8d4:	0f be       	out	0x3f, r0	; 63
     8d6:	cd bf       	out	0x3d, r28	; 61
     8d8:	fe 01       	movw	r30, r28
     8da:	31 96       	adiw	r30, 0x01	; 1
     8dc:	50 e0       	ldi	r21, 0x00	; 0
     8de:	40 e0       	ldi	r20, 0x00	; 0
     8e0:	20 e0       	ldi	r18, 0x00	; 0
     8e2:	35 e0       	ldi	r19, 0x05	; 5
     8e4:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     8e8:	84 0f       	add	r24, r20
     8ea:	95 2f       	mov	r25, r21
     8ec:	91 1d       	adc	r25, r1
     8ee:	91 83       	std	Z+1, r25	; 0x01
     8f0:	80 83       	st	Z, r24
     8f2:	82 2f       	mov	r24, r18
     8f4:	83 70       	andi	r24, 0x03	; 3
     8f6:	83 9f       	mul	r24, r19
     8f8:	c0 01       	movw	r24, r0
     8fa:	11 24       	eor	r1, r1
     8fc:	45 96       	adiw	r24, 0x15	; 21
     8fe:	93 83       	std	Z+3, r25	; 0x03
     900:	82 83       	std	Z+2, r24	; 0x02
     902:	14 82       	std	Z+4, r1	; 0x04
     904:	15 82       	std	Z+5, r1	; 0x05
     906:	2f 5f       	subi	r18, 0xFF	; 255
     908:	4c 5f       	subi	r20, 0xFC	; 252
     90a:	5f 4f       	sbci	r21, 0xFF	; 255
     90c:	36 96       	adiw	r30, 0x06	; 6
     90e:	2a 30       	cpi	r18, 0x0A	; 10
     910:	49 f7       	brne	.-46     	; 0x8e4 <enemy_turn()+0x42>
     912:	86 e0       	ldi	r24, 0x06	; 6
     914:	e9 e0       	ldi	r30, 0x09	; 9
     916:	f1 e0       	ldi	r31, 0x01	; 1
     918:	de 01       	movw	r26, r28
     91a:	ad 5b       	subi	r26, 0xBD	; 189
     91c:	bf 4f       	sbci	r27, 0xFF	; 255
     91e:	01 90       	ld	r0, Z+
     920:	0d 92       	st	X+, r0
     922:	8a 95       	dec	r24
     924:	e1 f7       	brne	.-8      	; 0x91e <enemy_turn()+0x7c>
     926:	98 95       	break
     928:	86 e0       	ldi	r24, 0x06	; 6
     92a:	28 2e       	mov	r2, r24
     92c:	91 2c       	mov	r9, r1
     92e:	81 2c       	mov	r8, r1
     930:	81 e0       	ldi	r24, 0x01	; 1
     932:	90 e0       	ldi	r25, 0x00	; 0
     934:	8c 0f       	add	r24, r28
     936:	9d 1f       	adc	r25, r29
     938:	cc 96       	adiw	r24, 0x3c	; 60
     93a:	3c 01       	movw	r6, r24
     93c:	95 e0       	ldi	r25, 0x05	; 5
     93e:	59 2e       	mov	r5, r25
     940:	22 e3       	ldi	r18, 0x32	; 50
     942:	a2 2e       	mov	r10, r18
     944:	31 2c       	mov	r3, r1
     946:	3e e1       	ldi	r19, 0x1E	; 30
     948:	b3 2e       	mov	r11, r19
     94a:	41 2c       	mov	r4, r1
     94c:	fe 01       	movw	r30, r28
     94e:	31 96       	adiw	r30, 0x01	; 1
     950:	6f 01       	movw	r12, r30
     952:	f6 01       	movw	r30, r12
     954:	20 81       	ld	r18, Z
     956:	31 81       	ldd	r19, Z+1	; 0x01
     958:	8f ef       	ldi	r24, 0xFF	; 255
     95a:	9f ef       	ldi	r25, 0xFF	; 255
     95c:	22 33       	cpi	r18, 0x32	; 50
     95e:	31 05       	cpc	r19, r1
     960:	14 f4       	brge	.+4      	; 0x966 <enemy_turn()+0xc4>
     962:	81 e0       	ldi	r24, 0x01	; 1
     964:	90 e0       	ldi	r25, 0x00	; 0
     966:	28 0f       	add	r18, r24
     968:	39 1f       	adc	r19, r25
     96a:	f6 01       	movw	r30, r12
     96c:	31 83       	std	Z+1, r19	; 0x01
     96e:	20 83       	st	Z, r18
     970:	82 81       	ldd	r24, Z+2	; 0x02
     972:	93 81       	ldd	r25, Z+3	; 0x03
     974:	4f ef       	ldi	r20, 0xFF	; 255
     976:	5f ef       	ldi	r21, 0xFF	; 255
     978:	8e 31       	cpi	r24, 0x1E	; 30
     97a:	91 05       	cpc	r25, r1
     97c:	14 f4       	brge	.+4      	; 0x982 <enemy_turn()+0xe0>
     97e:	41 e0       	ldi	r20, 0x01	; 1
     980:	50 e0       	ldi	r21, 0x00	; 0
     982:	84 0f       	add	r24, r20
     984:	95 1f       	adc	r25, r21
     986:	f6 01       	movw	r30, r12
     988:	93 83       	std	Z+3, r25	; 0x03
     98a:	82 83       	std	Z+2, r24	; 0x02
     98c:	42 2f       	mov	r20, r18
     98e:	3e af       	std	Y+62, r19	; 0x3e
     990:	2d af       	std	Y+61, r18	; 0x3d
     992:	68 2f       	mov	r22, r24
     994:	21 96       	adiw	r28, 0x01	; 1
     996:	9f af       	std	Y+63, r25	; 0x3f
     998:	8e af       	std	Y+62, r24	; 0x3e
     99a:	21 97       	sbiw	r28, 0x01	; 1
     99c:	22 96       	adiw	r28, 0x02	; 2
     99e:	5f ae       	std	Y+63, r5	; 0x3f
     9a0:	22 97       	sbiw	r28, 0x02	; 2
     9a2:	23 96       	adiw	r28, 0x03	; 3
     9a4:	5f ae       	std	Y+63, r5	; 0x3f
     9a6:	23 97       	sbiw	r28, 0x03	; 3
     9a8:	ea 2c       	mov	r14, r10
     9aa:	24 96       	adiw	r28, 0x04	; 4
     9ac:	af ae       	std	Y+63, r10	; 0x3f
     9ae:	24 97       	sbiw	r28, 0x04	; 4
     9b0:	25 96       	adiw	r28, 0x05	; 5
     9b2:	3f ae       	std	Y+63, r3	; 0x3f
     9b4:	25 97       	sbiw	r28, 0x05	; 5
     9b6:	0b 2d       	mov	r16, r11
     9b8:	26 96       	adiw	r28, 0x06	; 6
     9ba:	bf ae       	std	Y+63, r11	; 0x3f
     9bc:	26 97       	sbiw	r28, 0x06	; 6
     9be:	27 96       	adiw	r28, 0x07	; 7
     9c0:	4f ae       	std	Y+63, r4	; 0x3f
     9c2:	27 97       	sbiw	r28, 0x07	; 7
     9c4:	f3 2c       	mov	r15, r3
     9c6:	14 2d       	mov	r17, r4
     9c8:	28 96       	adiw	r28, 0x08	; 8
     9ca:	2f ad       	ldd	r18, Y+63	; 0x3f
     9cc:	28 97       	sbiw	r28, 0x08	; 8
     9ce:	29 96       	adiw	r28, 0x09	; 9
     9d0:	3f ad       	ldd	r19, Y+63	; 0x3f
     9d2:	29 97       	sbiw	r28, 0x09	; 9
     9d4:	5e ad       	ldd	r21, Y+62	; 0x3e
     9d6:	21 96       	adiw	r28, 0x01	; 1
     9d8:	7f ad       	ldd	r23, Y+63	; 0x3f
     9da:	21 97       	sbiw	r28, 0x01	; 1
     9dc:	85 e0       	ldi	r24, 0x05	; 5
     9de:	95 e0       	ldi	r25, 0x05	; 5
     9e0:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2Base::collide(Rect, Rect)>
     9e4:	88 23       	and	r24, r24
     9e6:	19 f0       	breq	.+6      	; 0x9ee <enemy_turn()+0x14c>
     9e8:	ff ef       	ldi	r31, 0xFF	; 255
     9ea:	8f 1a       	sub	r8, r31
     9ec:	9f 0a       	sbc	r9, r31
     9ee:	86 e0       	ldi	r24, 0x06	; 6
     9f0:	c8 0e       	add	r12, r24
     9f2:	d1 1c       	adc	r13, r1
     9f4:	c6 14       	cp	r12, r6
     9f6:	d7 04       	cpc	r13, r7
     9f8:	09 f0       	breq	.+2      	; 0x9fc <enemy_turn()+0x15a>
     9fa:	ab cf       	rjmp	.-170    	; 0x952 <enemy_turn()+0xb0>
     9fc:	2a 94       	dec	r2
     9fe:	21 10       	cpse	r2, r1
     a00:	a5 cf       	rjmp	.-182    	; 0x94c <enemy_turn()+0xaa>
     a02:	89 81       	ldd	r24, Y+1	; 0x01
     a04:	9a 81       	ldd	r25, Y+2	; 0x02
     a06:	88 0e       	add	r8, r24
     a08:	99 1e       	adc	r9, r25
     a0a:	90 92 31 01 	sts	0x0131, r9	; 0x800131 <(anonymous namespace)::logic_result+0x1>
     a0e:	80 92 30 01 	sts	0x0130, r8	; 0x800130 <(anonymous namespace)::logic_result>
     a12:	98 95       	break
     a14:	20 91 30 01 	lds	r18, 0x0130	; 0x800130 <(anonymous namespace)::logic_result>
     a18:	30 91 31 01 	lds	r19, 0x0131	; 0x800131 <(anonymous namespace)::logic_result+0x1>
     a1c:	81 e0       	ldi	r24, 0x01	; 1
     a1e:	2d 33       	cpi	r18, 0x3D	; 61
     a20:	31 05       	cpc	r19, r1
     a22:	09 f0       	breq	.+2      	; 0xa26 <__DATA_REGION_LENGTH__+0x26>
     a24:	80 e0       	ldi	r24, 0x00	; 0
     a26:	c8 5b       	subi	r28, 0xB8	; 184
     a28:	df 4f       	sbci	r29, 0xFF	; 255
     a2a:	0f b6       	in	r0, 0x3f	; 63
     a2c:	f8 94       	cli
     a2e:	de bf       	out	0x3e, r29	; 62
     a30:	0f be       	out	0x3f, r0	; 63
     a32:	cd bf       	out	0x3d, r28	; 61
     a34:	df 91       	pop	r29
     a36:	cf 91       	pop	r28
     a38:	1f 91       	pop	r17
     a3a:	0f 91       	pop	r16
     a3c:	ff 90       	pop	r15
     a3e:	ef 90       	pop	r14
     a40:	df 90       	pop	r13
     a42:	cf 90       	pop	r12
     a44:	bf 90       	pop	r11
     a46:	af 90       	pop	r10
     a48:	9f 90       	pop	r9
     a4a:	8f 90       	pop	r8
     a4c:	7f 90       	pop	r7
     a4e:	6f 90       	pop	r6
     a50:	5f 90       	pop	r5
     a52:	4f 90       	pop	r4
     a54:	3f 90       	pop	r3
     a56:	2f 90       	pop	r2
     a58:	08 95       	ret

00000a5a <platform_physics()>:
     a5a:	2f 92       	push	r2
     a5c:	3f 92       	push	r3
     a5e:	4f 92       	push	r4
     a60:	5f 92       	push	r5
     a62:	6f 92       	push	r6
     a64:	7f 92       	push	r7
     a66:	8f 92       	push	r8
     a68:	9f 92       	push	r9
     a6a:	af 92       	push	r10
     a6c:	bf 92       	push	r11
     a6e:	cf 92       	push	r12
     a70:	df 92       	push	r13
     a72:	ef 92       	push	r14
     a74:	ff 92       	push	r15
     a76:	0f 93       	push	r16
     a78:	1f 93       	push	r17
     a7a:	cf 93       	push	r28
     a7c:	df 93       	push	r29
     a7e:	cd b7       	in	r28, 0x3d	; 61
     a80:	de b7       	in	r29, 0x3e	; 62
     a82:	2c 97       	sbiw	r28, 0x0c	; 12
     a84:	0f b6       	in	r0, 0x3f	; 63
     a86:	f8 94       	cli
     a88:	de bf       	out	0x3e, r29	; 62
     a8a:	0f be       	out	0x3f, r0	; 63
     a8c:	cd bf       	out	0x3d, r28	; 61
     a8e:	80 90 00 01 	lds	r8, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     a92:	80 e4       	ldi	r24, 0x40	; 64
     a94:	88 9e       	mul	r8, r24
     a96:	40 01       	movw	r8, r0
     a98:	11 24       	eor	r1, r1
     a9a:	86 e0       	ldi	r24, 0x06	; 6
     a9c:	ef e0       	ldi	r30, 0x0F	; 15
     a9e:	f1 e0       	ldi	r31, 0x01	; 1
     aa0:	de 01       	movw	r26, r28
     aa2:	17 96       	adiw	r26, 0x07	; 7
     aa4:	01 90       	ld	r0, Z+
     aa6:	0d 92       	st	X+, r0
     aa8:	8a 95       	dec	r24
     aaa:	e1 f7       	brne	.-8      	; 0xaa4 <platform_physics()+0x4a>
     aac:	98 95       	break
     aae:	48 e1       	ldi	r20, 0x18	; 24
     ab0:	54 2e       	mov	r5, r20
     ab2:	56 e0       	ldi	r21, 0x06	; 6
     ab4:	c5 2e       	mov	r12, r21
     ab6:	dd 24       	eor	r13, r13
     ab8:	da 94       	dec	r13
     aba:	6c e6       	ldi	r22, 0x6C	; 108
     abc:	66 2e       	mov	r6, r22
     abe:	71 2c       	mov	r7, r1
     ac0:	70 e8       	ldi	r23, 0x80	; 128
     ac2:	a7 2e       	mov	r10, r23
     ac4:	7a e0       	ldi	r23, 0x0A	; 10
     ac6:	b7 2e       	mov	r11, r23
     ac8:	e6 e0       	ldi	r30, 0x06	; 6
     aca:	2e 2e       	mov	r2, r30
     acc:	f1 e3       	ldi	r31, 0x31	; 49
     ace:	4f 2e       	mov	r4, r31
     ad0:	31 2c       	mov	r3, r1
     ad2:	04 c0       	rjmp	.+8      	; 0xadc <platform_physics()+0x82>
     ad4:	5a 94       	dec	r5
     ad6:	55 20       	and	r5, r5
     ad8:	09 f4       	brne	.+2      	; 0xadc <platform_physics()+0x82>
     ada:	4a c0       	rjmp	.+148    	; 0xb70 <__stack+0x71>
     adc:	86 0c       	add	r8, r6
     ade:	97 1c       	adc	r9, r7
     ae0:	ac 0c       	add	r10, r12
     ae2:	bd 1c       	adc	r11, r13
     ae4:	92 e2       	ldi	r25, 0x22	; 34
     ae6:	c9 0e       	add	r12, r25
     ae8:	d1 1c       	adc	r13, r1
     aea:	89 e1       	ldi	r24, 0x19	; 25
     aec:	68 16       	cp	r6, r24
     aee:	71 04       	cpc	r7, r1
     af0:	1c f0       	brlt	.+6      	; 0xaf8 <platform_physics()+0x9e>
     af2:	93 e0       	ldi	r25, 0x03	; 3
     af4:	69 1a       	sub	r6, r25
     af6:	71 08       	sbc	r7, r1
     af8:	1c 14       	cp	r1, r12
     afa:	1d 04       	cpc	r1, r13
     afc:	5c f7       	brge	.-42     	; 0xad4 <platform_physics()+0x7a>
     afe:	c4 01       	movw	r24, r8
     b00:	97 fc       	sbrc	r9, 7
     b02:	cf 96       	adiw	r24, 0x3f	; 63
     b04:	08 2e       	mov	r0, r24
     b06:	89 2f       	mov	r24, r25
     b08:	00 0c       	add	r0, r0
     b0a:	88 1f       	adc	r24, r24
     b0c:	99 0b       	sbc	r25, r25
     b0e:	00 0c       	add	r0, r0
     b10:	88 1f       	adc	r24, r24
     b12:	99 1f       	adc	r25, r25
     b14:	9a 83       	std	Y+2, r25	; 0x02
     b16:	89 83       	std	Y+1, r24	; 0x01
     b18:	c5 01       	movw	r24, r10
     b1a:	b7 fc       	sbrc	r11, 7
     b1c:	cf 96       	adiw	r24, 0x3f	; 63
     b1e:	08 2e       	mov	r0, r24
     b20:	89 2f       	mov	r24, r25
     b22:	00 0c       	add	r0, r0
     b24:	88 1f       	adc	r24, r24
     b26:	99 0b       	sbc	r25, r25
     b28:	00 0c       	add	r0, r0
     b2a:	88 1f       	adc	r24, r24
     b2c:	99 1f       	adc	r25, r25
     b2e:	68 2f       	mov	r22, r24
     b30:	9c 83       	std	Y+4, r25	; 0x04
     b32:	8b 83       	std	Y+3, r24	; 0x03
     b34:	2d 82       	std	Y+5, r2	; 0x05
     b36:	87 e0       	ldi	r24, 0x07	; 7
     b38:	8e 83       	std	Y+6, r24	; 0x06
     b3a:	04 2d       	mov	r16, r4
     b3c:	49 86       	std	Y+9, r4	; 0x09
     b3e:	3a 86       	std	Y+10, r3	; 0x0a
     b40:	ef 80       	ldd	r14, Y+7	; 0x07
     b42:	f8 84       	ldd	r15, Y+8	; 0x08
     b44:	13 2d       	mov	r17, r3
     b46:	2b 85       	ldd	r18, Y+11	; 0x0b
     b48:	3c 85       	ldd	r19, Y+12	; 0x0c
     b4a:	49 81       	ldd	r20, Y+1	; 0x01
     b4c:	5a 81       	ldd	r21, Y+2	; 0x02
     b4e:	7c 81       	ldd	r23, Y+4	; 0x04
     b50:	86 e0       	ldi	r24, 0x06	; 6
     b52:	97 e0       	ldi	r25, 0x07	; 7
     b54:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2Base::collide(Rect, Rect)>
     b58:	88 23       	and	r24, r24
     b5a:	09 f4       	brne	.+2      	; 0xb5e <__stack+0x5f>
     b5c:	bb cf       	rjmp	.-138    	; 0xad4 <platform_physics()+0x7a>
     b5e:	d1 2c       	mov	r13, r1
     b60:	c1 2c       	mov	r12, r1
     b62:	80 e8       	ldi	r24, 0x80	; 128
     b64:	a8 2e       	mov	r10, r24
     b66:	8a e0       	ldi	r24, 0x0A	; 10
     b68:	b8 2e       	mov	r11, r24
     b6a:	5a 94       	dec	r5
     b6c:	51 10       	cpse	r5, r1
     b6e:	b6 cf       	rjmp	.-148    	; 0xadc <platform_physics()+0x82>
     b70:	a8 0c       	add	r10, r8
     b72:	b9 1c       	adc	r11, r9
     b74:	b0 92 31 01 	sts	0x0131, r11	; 0x800131 <(anonymous namespace)::logic_result+0x1>
     b78:	a0 92 30 01 	sts	0x0130, r10	; 0x800130 <(anonymous namespace)::logic_result>
     b7c:	98 95       	break
     b7e:	20 91 30 01 	lds	r18, 0x0130	; 0x800130 <(anonymous namespace)::logic_result>
     b82:	30 91 31 01 	lds	r19, 0x0131	; 0x800131 <(anonymous namespace)::logic_result+0x1>
     b86:	81 e0       	ldi	r24, 0x01	; 1
     b88:	26 30       	cpi	r18, 0x06	; 6
     b8a:	39 41       	sbci	r19, 0x19	; 25
     b8c:	09 f0       	breq	.+2      	; 0xb90 <__stack+0x91>
     b8e:	80 e0       	ldi	r24, 0x00	; 0
     b90:	2c 96       	adiw	r28, 0x0c	; 12
     b92:	0f b6       	in	r0, 0x3f	; 63
     b94:	f8 94       	cli
     b96:	de bf       	out	0x3e, r29	; 62
     b98:	0f be       	out	0x3f, r0	; 63
     b9a:	cd bf       	out	0x3d, r28	; 61
     b9c:	df 91       	pop	r29
     b9e:	cf 91       	pop	r28
     ba0:	1f 91       	pop	r17
     ba2:	0f 91       	pop	r16
     ba4:	ff 90       	pop	r15
     ba6:	ef 90       	pop	r14
     ba8:	df 90       	pop	r13
     baa:	cf 90       	pop	r12
     bac:	bf 90       	pop	r11
     bae:	af 90       	pop	r10
     bb0:	9f 90       	pop	r9
     bb2:	8f 90       	pop	r8
     bb4:	7f 90       	pop	r7
     bb6:	6f 90       	pop	r6
     bb8:	5f 90       	pop	r5
     bba:	4f 90       	pop	r4
     bbc:	3f 90       	pop	r3
     bbe:	2f 90       	pop	r2
     bc0:	08 95       	ret

00000bc2 <platform_physics_float()>:
     bc2:	2f 92       	push	r2
     bc4:	3f 92       	push	r3
     bc6:	4f 92       	push	r4
     bc8:	5f 92       	push	r5
     bca:	6f 92       	push	r6
     bcc:	7f 92       	push	r7
     bce:	8f 92       	push	r8
     bd0:	9f 92       	push	r9
     bd2:	af 92       	push	r10
     bd4:	bf 92       	push	r11
     bd6:	cf 92       	push	r12
     bd8:	df 92       	push	r13
     bda:	ef 92       	push	r14
     bdc:	ff 92       	push	r15
     bde:	0f 93       	push	r16
     be0:	1f 93       	push	r17
     be2:	cf 93       	push	r28
     be4:	df 93       	push	r29
     be6:	cd b7       	in	r28, 0x3d	; 61
     be8:	de b7       	in	r29, 0x3e	; 62
     bea:	64 97       	sbiw	r28, 0x14	; 20
     bec:	0f b6       	in	r0, 0x3f	; 63
     bee:	f8 94       	cli
     bf0:	de bf       	out	0x3e, r29	; 62
     bf2:	0f be       	out	0x3f, r0	; 63
     bf4:	cd bf       	out	0x3d, r28	; 61
     bf6:	60 91 00 01 	lds	r22, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     bfa:	70 e0       	ldi	r23, 0x00	; 0
     bfc:	90 e0       	ldi	r25, 0x00	; 0
     bfe:	80 e0       	ldi	r24, 0x00	; 0
     c00:	0e 94 ea 23 	call	0x47d4	; 0x47d4 <__floatunsisf>
     c04:	26 e0       	ldi	r18, 0x06	; 6
     c06:	ef e0       	ldi	r30, 0x0F	; 15
     c08:	f1 e0       	ldi	r31, 0x01	; 1
     c0a:	de 01       	movw	r26, r28
     c0c:	17 96       	adiw	r26, 0x07	; 7
     c0e:	01 90       	ld	r0, Z+
     c10:	0d 92       	st	X+, r0
     c12:	2a 95       	dec	r18
     c14:	e1 f7       	brne	.-8      	; 0xc0e <platform_physics_float()+0x4c>
     c16:	98 95       	break
     c18:	20 e0       	ldi	r18, 0x00	; 0
     c1a:	30 e0       	ldi	r19, 0x00	; 0
     c1c:	48 ed       	ldi	r20, 0xD8	; 216
     c1e:	5f e3       	ldi	r21, 0x3F	; 63
     c20:	0e 94 43 23 	call	0x4686	; 0x4686 <__addsf3>
     c24:	69 8b       	std	Y+17, r22	; 0x11
     c26:	7a 8b       	std	Y+18, r23	; 0x12
     c28:	8b 8b       	std	Y+19, r24	; 0x13
     c2a:	9c 8b       	std	Y+20, r25	; 0x14
     c2c:	88 e1       	ldi	r24, 0x18	; 24
     c2e:	c8 2e       	mov	r12, r24
     c30:	41 2c       	mov	r4, r1
     c32:	51 2c       	mov	r5, r1
     c34:	98 ed       	ldi	r25, 0xD8	; 216
     c36:	69 2e       	mov	r6, r25
     c38:	9f e3       	ldi	r25, 0x3F	; 63
     c3a:	79 2e       	mov	r7, r25
     c3c:	81 2c       	mov	r8, r1
     c3e:	91 2c       	mov	r9, r1
     c40:	28 e5       	ldi	r18, 0x58	; 88
     c42:	a2 2e       	mov	r10, r18
     c44:	20 ec       	ldi	r18, 0xC0	; 192
     c46:	b2 2e       	mov	r11, r18
     c48:	80 e0       	ldi	r24, 0x00	; 0
     c4a:	90 e6       	ldi	r25, 0x60	; 96
     c4c:	a8 e1       	ldi	r26, 0x18	; 24
     c4e:	b2 e4       	ldi	r27, 0x42	; 66
     c50:	8d 87       	std	Y+13, r24	; 0x0d
     c52:	9e 87       	std	Y+14, r25	; 0x0e
     c54:	af 87       	std	Y+15, r26	; 0x0f
     c56:	b8 8b       	std	Y+16, r27	; 0x10
     c58:	20 e0       	ldi	r18, 0x00	; 0
     c5a:	30 e0       	ldi	r19, 0x00	; 0
     c5c:	40 e4       	ldi	r20, 0x40	; 64
     c5e:	5d e3       	ldi	r21, 0x3D	; 61
     c60:	61 e3       	ldi	r22, 0x31	; 49
     c62:	36 2e       	mov	r3, r22
     c64:	21 2c       	mov	r2, r1
     c66:	c3 01       	movw	r24, r6
     c68:	b2 01       	movw	r22, r4
     c6a:	0e 94 42 23 	call	0x4684	; 0x4684 <__subsf3>
     c6e:	2b 01       	movw	r4, r22
     c70:	3c 01       	movw	r6, r24
     c72:	20 e0       	ldi	r18, 0x00	; 0
     c74:	30 e0       	ldi	r19, 0x00	; 0
     c76:	a9 01       	movw	r20, r18
     c78:	c5 01       	movw	r24, r10
     c7a:	b4 01       	movw	r22, r8
     c7c:	0e 94 9c 24 	call	0x4938	; 0x4938 <__gesf2>
     c80:	18 16       	cp	r1, r24
     c82:	cc f1       	brlt	.+114    	; 0xcf6 <platform_physics_float()+0x134>
     c84:	ca 94       	dec	r12
     c86:	cc 20       	and	r12, r12
     c88:	09 f4       	brne	.+2      	; 0xc8c <platform_physics_float()+0xca>
     c8a:	6c c0       	rjmp	.+216    	; 0xd64 <platform_physics_float()+0x1a2>
     c8c:	a3 01       	movw	r20, r6
     c8e:	92 01       	movw	r18, r4
     c90:	69 89       	ldd	r22, Y+17	; 0x11
     c92:	7a 89       	ldd	r23, Y+18	; 0x12
     c94:	8b 89       	ldd	r24, Y+19	; 0x13
     c96:	9c 89       	ldd	r25, Y+20	; 0x14
     c98:	0e 94 43 23 	call	0x4686	; 0x4686 <__addsf3>
     c9c:	69 8b       	std	Y+17, r22	; 0x11
     c9e:	7a 8b       	std	Y+18, r23	; 0x12
     ca0:	8b 8b       	std	Y+19, r24	; 0x13
     ca2:	9c 8b       	std	Y+20, r25	; 0x14
     ca4:	a5 01       	movw	r20, r10
     ca6:	94 01       	movw	r18, r8
     ca8:	6d 85       	ldd	r22, Y+13	; 0x0d
     caa:	7e 85       	ldd	r23, Y+14	; 0x0e
     cac:	8f 85       	ldd	r24, Y+15	; 0x0f
     cae:	98 89       	ldd	r25, Y+16	; 0x10
     cb0:	0e 94 43 23 	call	0x4686	; 0x4686 <__addsf3>
     cb4:	6d 87       	std	Y+13, r22	; 0x0d
     cb6:	7e 87       	std	Y+14, r23	; 0x0e
     cb8:	8f 87       	std	Y+15, r24	; 0x0f
     cba:	98 8b       	std	Y+16, r25	; 0x10
     cbc:	20 e0       	ldi	r18, 0x00	; 0
     cbe:	30 e0       	ldi	r19, 0x00	; 0
     cc0:	48 e0       	ldi	r20, 0x08	; 8
     cc2:	5f e3       	ldi	r21, 0x3F	; 63
     cc4:	c5 01       	movw	r24, r10
     cc6:	b4 01       	movw	r22, r8
     cc8:	0e 94 43 23 	call	0x4686	; 0x4686 <__addsf3>
     ccc:	4b 01       	movw	r8, r22
     cce:	5c 01       	movw	r10, r24
     cd0:	20 e0       	ldi	r18, 0x00	; 0
     cd2:	30 e0       	ldi	r19, 0x00	; 0
     cd4:	40 ec       	ldi	r20, 0xC0	; 192
     cd6:	5e e3       	ldi	r21, 0x3E	; 62
     cd8:	c3 01       	movw	r24, r6
     cda:	b2 01       	movw	r22, r4
     cdc:	0e 94 9c 24 	call	0x4938	; 0x4938 <__gesf2>
     ce0:	20 e0       	ldi	r18, 0x00	; 0
     ce2:	30 e0       	ldi	r19, 0x00	; 0
     ce4:	40 e4       	ldi	r20, 0x40	; 64
     ce6:	5d e3       	ldi	r21, 0x3D	; 61
     ce8:	18 16       	cp	r1, r24
     cea:	0c f4       	brge	.+2      	; 0xcee <platform_physics_float()+0x12c>
     cec:	bc cf       	rjmp	.-136    	; 0xc66 <platform_physics_float()+0xa4>
     cee:	20 e0       	ldi	r18, 0x00	; 0
     cf0:	30 e0       	ldi	r19, 0x00	; 0
     cf2:	a9 01       	movw	r20, r18
     cf4:	b8 cf       	rjmp	.-144    	; 0xc66 <platform_physics_float()+0xa4>
     cf6:	69 89       	ldd	r22, Y+17	; 0x11
     cf8:	7a 89       	ldd	r23, Y+18	; 0x12
     cfa:	8b 89       	ldd	r24, Y+19	; 0x13
     cfc:	9c 89       	ldd	r25, Y+20	; 0x14
     cfe:	0e 94 b4 23 	call	0x4768	; 0x4768 <__fixsfsi>
     d02:	d6 2e       	mov	r13, r22
     d04:	7a 83       	std	Y+2, r23	; 0x02
     d06:	69 83       	std	Y+1, r22	; 0x01
     d08:	6d 85       	ldd	r22, Y+13	; 0x0d
     d0a:	7e 85       	ldd	r23, Y+14	; 0x0e
     d0c:	8f 85       	ldd	r24, Y+15	; 0x0f
     d0e:	98 89       	ldd	r25, Y+16	; 0x10
     d10:	0e 94 b4 23 	call	0x4768	; 0x4768 <__fixsfsi>
     d14:	86 2f       	mov	r24, r22
     d16:	97 2f       	mov	r25, r23
     d18:	9c 83       	std	Y+4, r25	; 0x04
     d1a:	8b 83       	std	Y+3, r24	; 0x03
     d1c:	96 e0       	ldi	r25, 0x06	; 6
     d1e:	9d 83       	std	Y+5, r25	; 0x05
     d20:	a7 e0       	ldi	r26, 0x07	; 7
     d22:	ae 83       	std	Y+6, r26	; 0x06
     d24:	03 2d       	mov	r16, r3
     d26:	39 86       	std	Y+9, r3	; 0x09
     d28:	2a 86       	std	Y+10, r2	; 0x0a
     d2a:	ef 80       	ldd	r14, Y+7	; 0x07
     d2c:	f8 84       	ldd	r15, Y+8	; 0x08
     d2e:	12 2d       	mov	r17, r2
     d30:	2b 85       	ldd	r18, Y+11	; 0x0b
     d32:	3c 85       	ldd	r19, Y+12	; 0x0c
     d34:	4d 2d       	mov	r20, r13
     d36:	5a 81       	ldd	r21, Y+2	; 0x02
     d38:	7c 81       	ldd	r23, Y+4	; 0x04
     d3a:	86 e0       	ldi	r24, 0x06	; 6
     d3c:	97 e0       	ldi	r25, 0x07	; 7
     d3e:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2Base::collide(Rect, Rect)>
     d42:	88 23       	and	r24, r24
     d44:	09 f4       	brne	.+2      	; 0xd48 <platform_physics_float()+0x186>
     d46:	9e cf       	rjmp	.-196    	; 0xc84 <platform_physics_float()+0xc2>
     d48:	81 2c       	mov	r8, r1
     d4a:	91 2c       	mov	r9, r1
     d4c:	54 01       	movw	r10, r8
     d4e:	80 e0       	ldi	r24, 0x00	; 0
     d50:	90 e0       	ldi	r25, 0x00	; 0
     d52:	a8 e2       	ldi	r26, 0x28	; 40
     d54:	b2 e4       	ldi	r27, 0x42	; 66
     d56:	8d 87       	std	Y+13, r24	; 0x0d
     d58:	9e 87       	std	Y+14, r25	; 0x0e
     d5a:	af 87       	std	Y+15, r26	; 0x0f
     d5c:	b8 8b       	std	Y+16, r27	; 0x10
     d5e:	ca 94       	dec	r12
     d60:	c1 10       	cpse	r12, r1
     d62:	94 cf       	rjmp	.-216    	; 0xc8c <platform_physics_float()+0xca>
     d64:	29 89       	ldd	r18, Y+17	; 0x11
     d66:	3a 89       	ldd	r19, Y+18	; 0x12
     d68:	4b 89       	ldd	r20, Y+19	; 0x13
     d6a:	5c 89       	ldd	r21, Y+20	; 0x14
     d6c:	6d 85       	ldd	r22, Y+13	; 0x0d
     d6e:	7e 85       	ldd	r23, Y+14	; 0x0e
     d70:	8f 85       	ldd	r24, Y+15	; 0x0f
     d72:	98 89       	ldd	r25, Y+16	; 0x10
     d74:	0e 94 43 23 	call	0x4686	; 0x4686 <__addsf3>
     d78:	60 93 2c 01 	sts	0x012C, r22	; 0x80012c <(anonymous namespace)::platform_float_result>
     d7c:	70 93 2d 01 	sts	0x012D, r23	; 0x80012d <(anonymous namespace)::platform_float_result+0x1>
     d80:	80 93 2e 01 	sts	0x012E, r24	; 0x80012e <(anonymous namespace)::platform_float_result+0x2>
     d84:	90 93 2f 01 	sts	0x012F, r25	; 0x80012f <(anonymous namespace)::platform_float_result+0x3>
     d88:	98 95       	break
     d8a:	60 91 2c 01 	lds	r22, 0x012C	; 0x80012c <(anonymous namespace)::platform_float_result>
     d8e:	70 91 2d 01 	lds	r23, 0x012D	; 0x80012d <(anonymous namespace)::platform_float_result+0x1>
     d92:	80 91 2e 01 	lds	r24, 0x012E	; 0x80012e <(anonymous namespace)::platform_float_result+0x2>
     d96:	90 91 2f 01 	lds	r25, 0x012F	; 0x80012f <(anonymous namespace)::platform_float_result+0x3>
     d9a:	01 e0       	ldi	r16, 0x01	; 1
     d9c:	20 e0       	ldi	r18, 0x00	; 0
     d9e:	30 e3       	ldi	r19, 0x30	; 48
     da0:	48 ec       	ldi	r20, 0xC8	; 200
     da2:	52 e4       	ldi	r21, 0x42	; 66
     da4:	0e 94 af 23 	call	0x475e	; 0x475e <__cmpsf2>
     da8:	81 11       	cpse	r24, r1
     daa:	00 e0       	ldi	r16, 0x00	; 0
     dac:	80 2f       	mov	r24, r16
     dae:	64 96       	adiw	r28, 0x14	; 20
     db0:	0f b6       	in	r0, 0x3f	; 63
     db2:	f8 94       	cli
     db4:	de bf       	out	0x3e, r29	; 62
     db6:	0f be       	out	0x3f, r0	; 63
     db8:	cd bf       	out	0x3d, r28	; 61
     dba:	df 91       	pop	r29
     dbc:	cf 91       	pop	r28
     dbe:	1f 91       	pop	r17
     dc0:	0f 91       	pop	r16
     dc2:	ff 90       	pop	r15
     dc4:	ef 90       	pop	r14
     dc6:	df 90       	pop	r13
     dc8:	cf 90       	pop	r12
     dca:	bf 90       	pop	r11
     dcc:	af 90       	pop	r10
     dce:	9f 90       	pop	r9
     dd0:	8f 90       	pop	r8
     dd2:	7f 90       	pop	r7
     dd4:	6f 90       	pop	r6
     dd6:	5f 90       	pop	r5
     dd8:	4f 90       	pop	r4
     dda:	3f 90       	pop	r3
     ddc:	2f 90       	pop	r2
     dde:	08 95       	ret

00000de0 <particle_update()>:
     de0:	ef 92       	push	r14
     de2:	ff 92       	push	r15
     de4:	0f 93       	push	r16
     de6:	1f 93       	push	r17
     de8:	cf 93       	push	r28
     dea:	df 93       	push	r29
     dec:	cd b7       	in	r28, 0x3d	; 61
     dee:	de b7       	in	r29, 0x3e	; 62
     df0:	c0 59       	subi	r28, 0x90	; 144
     df2:	d1 09       	sbc	r29, r1
     df4:	0f b6       	in	r0, 0x3f	; 63
     df6:	f8 94       	cli
     df8:	de bf       	out	0x3e, r29	; 62
     dfa:	0f be       	out	0x3f, r0	; 63
     dfc:	cd bf       	out	0x3d, r28	; 61
     dfe:	8e 01       	movw	r16, r28
     e00:	0f 5f       	subi	r16, 0xFF	; 255
     e02:	1f 4f       	sbci	r17, 0xFF	; 255
     e04:	f8 01       	movw	r30, r16
     e06:	90 e0       	ldi	r25, 0x00	; 0
     e08:	5d ec       	ldi	r21, 0xCD	; 205
     e0a:	45 e2       	ldi	r20, 0x25	; 37
     e0c:	30 91 00 01 	lds	r19, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     e10:	95 9f       	mul	r25, r21
     e12:	81 2d       	mov	r24, r1
     e14:	11 24       	eor	r1, r1
     e16:	86 95       	lsr	r24
     e18:	86 95       	lsr	r24
     e1a:	28 2f       	mov	r18, r24
     e1c:	22 0f       	add	r18, r18
     e1e:	22 0f       	add	r18, r18
     e20:	82 0f       	add	r24, r18
     e22:	29 2f       	mov	r18, r25
     e24:	28 1b       	sub	r18, r24
     e26:	82 2f       	mov	r24, r18
     e28:	29 2f       	mov	r18, r25
     e2a:	26 95       	lsr	r18
     e2c:	26 95       	lsr	r18
     e2e:	23 0f       	add	r18, r19
     e30:	33 27       	eor	r19, r19
     e32:	33 1f       	adc	r19, r19
     e34:	31 83       	std	Z+1, r19	; 0x01
     e36:	20 83       	st	Z, r18
     e38:	28 2f       	mov	r18, r24
     e3a:	30 e0       	ldi	r19, 0x00	; 0
     e3c:	2c 5e       	subi	r18, 0xEC	; 236
     e3e:	3f 4f       	sbci	r19, 0xFF	; 255
     e40:	33 83       	std	Z+3, r19	; 0x03
     e42:	22 83       	std	Z+2, r18	; 0x02
     e44:	94 9f       	mul	r25, r20
     e46:	21 2d       	mov	r18, r1
     e48:	11 24       	eor	r1, r1
     e4a:	39 2f       	mov	r19, r25
     e4c:	32 1b       	sub	r19, r18
     e4e:	36 95       	lsr	r19
     e50:	23 0f       	add	r18, r19
     e52:	26 95       	lsr	r18
     e54:	26 95       	lsr	r18
     e56:	32 2f       	mov	r19, r18
     e58:	33 0f       	add	r19, r19
     e5a:	33 0f       	add	r19, r19
     e5c:	33 0f       	add	r19, r19
     e5e:	32 1b       	sub	r19, r18
     e60:	23 2f       	mov	r18, r19
     e62:	39 2f       	mov	r19, r25
     e64:	32 1b       	sub	r19, r18
     e66:	23 2f       	mov	r18, r19
     e68:	23 50       	subi	r18, 0x03	; 3
     e6a:	24 83       	std	Z+4, r18	; 0x04
     e6c:	84 50       	subi	r24, 0x04	; 4
     e6e:	85 83       	std	Z+5, r24	; 0x05
     e70:	9f 5f       	subi	r25, 0xFF	; 255
     e72:	36 96       	adiw	r30, 0x06	; 6
     e74:	98 31       	cpi	r25, 0x18	; 24
     e76:	51 f6       	brne	.-108    	; 0xe0c <particle_update()+0x2c>
     e78:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
     e7c:	98 95       	break
     e7e:	78 01       	movw	r14, r16
     e80:	80 e9       	ldi	r24, 0x90	; 144
     e82:	e8 0e       	add	r14, r24
     e84:	f1 1c       	adc	r15, r1
     e86:	f8 01       	movw	r30, r16
     e88:	24 81       	ldd	r18, Z+4	; 0x04
     e8a:	80 81       	ld	r24, Z
     e8c:	91 81       	ldd	r25, Z+1	; 0x01
     e8e:	82 0f       	add	r24, r18
     e90:	91 1d       	adc	r25, r1
     e92:	27 fd       	sbrc	r18, 7
     e94:	9a 95       	dec	r25
     e96:	91 83       	std	Z+1, r25	; 0x01
     e98:	80 83       	st	Z, r24
     e9a:	25 81       	ldd	r18, Z+5	; 0x05
     e9c:	2f 5f       	subi	r18, 0xFF	; 255
     e9e:	25 83       	std	Z+5, r18	; 0x05
     ea0:	62 81       	ldd	r22, Z+2	; 0x02
     ea2:	73 81       	ldd	r23, Z+3	; 0x03
     ea4:	62 0f       	add	r22, r18
     ea6:	71 1d       	adc	r23, r1
     ea8:	27 fd       	sbrc	r18, 7
     eaa:	7a 95       	dec	r23
     eac:	73 83       	std	Z+3, r23	; 0x03
     eae:	62 83       	std	Z+2, r22	; 0x02
     eb0:	41 e0       	ldi	r20, 0x01	; 1
     eb2:	0e 94 d3 0f 	call	0x1fa6	; 0x1fa6 <Arduboy2Base::drawPixel(int, int, unsigned char)>
     eb6:	0a 5f       	subi	r16, 0xFA	; 250
     eb8:	1f 4f       	sbci	r17, 0xFF	; 255
     eba:	e0 16       	cp	r14, r16
     ebc:	f1 06       	cpc	r15, r17
     ebe:	19 f7       	brne	.-58     	; 0xe86 <particle_update()+0xa6>
     ec0:	98 95       	break
     ec2:	61 e1       	ldi	r22, 0x11	; 17
     ec4:	8b e1       	ldi	r24, 0x1B	; 27
     ec6:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     eca:	81 11       	cpse	r24, r1
     ecc:	10 c0       	rjmp	.+32     	; 0xeee <particle_update()+0x10e>
     ece:	90 e0       	ldi	r25, 0x00	; 0
     ed0:	89 2f       	mov	r24, r25
     ed2:	c0 57       	subi	r28, 0x70	; 112
     ed4:	df 4f       	sbci	r29, 0xFF	; 255
     ed6:	0f b6       	in	r0, 0x3f	; 63
     ed8:	f8 94       	cli
     eda:	de bf       	out	0x3e, r29	; 62
     edc:	0f be       	out	0x3f, r0	; 63
     ede:	cd bf       	out	0x3d, r28	; 61
     ee0:	df 91       	pop	r29
     ee2:	cf 91       	pop	r28
     ee4:	1f 91       	pop	r17
     ee6:	0f 91       	pop	r16
     ee8:	ff 90       	pop	r15
     eea:	ef 90       	pop	r14
     eec:	08 95       	ret
     eee:	60 e0       	ldi	r22, 0x00	; 0
     ef0:	80 e0       	ldi	r24, 0x00	; 0
     ef2:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ef6:	91 e0       	ldi	r25, 0x01	; 1
     ef8:	88 23       	and	r24, r24
     efa:	51 f3       	breq	.-44     	; 0xed0 <particle_update()+0xf0>
     efc:	e8 cf       	rjmp	.-48     	; 0xece <particle_update()+0xee>

00000efe <tile_background()>:
     efe:	af 92       	push	r10
     f00:	bf 92       	push	r11
     f02:	cf 92       	push	r12
     f04:	df 92       	push	r13
     f06:	ef 92       	push	r14
     f08:	ff 92       	push	r15
     f0a:	0f 93       	push	r16
     f0c:	1f 93       	push	r17
     f0e:	cf 93       	push	r28
     f10:	df 93       	push	r29
     f12:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
     f16:	98 95       	break
     f18:	20 91 01 01 	lds	r18, 0x0101	; 0x800101 <(anonymous namespace)::scroll>
     f1c:	30 e0       	ldi	r19, 0x00	; 0
     f1e:	f1 2c       	mov	r15, r1
     f20:	e1 2c       	mov	r14, r1
     f22:	00 e0       	ldi	r16, 0x00	; 0
     f24:	aa 24       	eor	r10, r10
     f26:	bb 24       	eor	r11, r11
     f28:	a2 1a       	sub	r10, r18
     f2a:	b3 0a       	sbc	r11, r19
     f2c:	88 e8       	ldi	r24, 0x88	; 136
     f2e:	90 e0       	ldi	r25, 0x00	; 0
     f30:	6c 01       	movw	r12, r24
     f32:	c2 1a       	sub	r12, r18
     f34:	d3 0a       	sbc	r13, r19
     f36:	e5 01       	movw	r28, r10
     f38:	10 2f       	mov	r17, r16
     f3a:	21 2f       	mov	r18, r17
     f3c:	23 70       	andi	r18, 0x03	; 3
     f3e:	42 ef       	ldi	r20, 0xF2	; 242
     f40:	50 e0       	ldi	r21, 0x00	; 0
     f42:	b7 01       	movw	r22, r14
     f44:	ce 01       	movw	r24, r28
     f46:	0e 94 52 1e 	call	0x3ca4	; 0x3ca4 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>
     f4a:	1f 5f       	subi	r17, 0xFF	; 255
     f4c:	28 96       	adiw	r28, 0x08	; 8
     f4e:	cc 15       	cp	r28, r12
     f50:	dd 05       	cpc	r29, r13
     f52:	99 f7       	brne	.-26     	; 0xf3a <tile_background()+0x3c>
     f54:	0f 5f       	subi	r16, 0xFF	; 255
     f56:	88 e0       	ldi	r24, 0x08	; 8
     f58:	e8 0e       	add	r14, r24
     f5a:	f1 1c       	adc	r15, r1
     f5c:	08 30       	cpi	r16, 0x08	; 8
     f5e:	59 f7       	brne	.-42     	; 0xf36 <tile_background()+0x38>
     f60:	98 95       	break
     f62:	60 e0       	ldi	r22, 0x00	; 0
     f64:	80 e0       	ldi	r24, 0x00	; 0
     f66:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f6a:	88 23       	and	r24, r24
     f6c:	69 f0       	breq	.+26     	; 0xf88 <tile_background()+0x8a>
     f6e:	90 e0       	ldi	r25, 0x00	; 0
     f70:	89 2f       	mov	r24, r25
     f72:	df 91       	pop	r29
     f74:	cf 91       	pop	r28
     f76:	1f 91       	pop	r17
     f78:	0f 91       	pop	r16
     f7a:	ff 90       	pop	r15
     f7c:	ef 90       	pop	r14
     f7e:	df 90       	pop	r13
     f80:	cf 90       	pop	r12
     f82:	bf 90       	pop	r11
     f84:	af 90       	pop	r10
     f86:	08 95       	ret
     f88:	60 e0       	ldi	r22, 0x00	; 0
     f8a:	85 e0       	ldi	r24, 0x05	; 5
     f8c:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f90:	91 e0       	ldi	r25, 0x01	; 1
     f92:	81 11       	cpse	r24, r1
     f94:	ed cf       	rjmp	.-38     	; 0xf70 <tile_background()+0x72>
     f96:	eb cf       	rjmp	.-42     	; 0xf6e <tile_background()+0x70>

00000f98 <animated_actors()>:
     f98:	cf 93       	push	r28
     f9a:	df 93       	push	r29
     f9c:	81 e0       	ldi	r24, 0x01	; 1
     f9e:	0e 94 e7 14 	call	0x29ce	; 0x29ce <Arduboy2Base::fillScreen(unsigned char)>
     fa2:	98 95       	break
     fa4:	c0 e0       	ldi	r28, 0x00	; 0
     fa6:	d1 e1       	ldi	r29, 0x11	; 17
     fa8:	2c 2f       	mov	r18, r28
     faa:	21 70       	andi	r18, 0x01	; 1
     fac:	6c 2f       	mov	r22, r28
     fae:	66 95       	lsr	r22
     fb0:	66 95       	lsr	r22
     fb2:	66 95       	lsr	r22
     fb4:	80 e1       	ldi	r24, 0x10	; 16
     fb6:	68 9f       	mul	r22, r24
     fb8:	b0 01       	movw	r22, r0
     fba:	11 24       	eor	r1, r1
     fbc:	6d 5f       	subi	r22, 0xFD	; 253
     fbe:	7f 4f       	sbci	r23, 0xFF	; 255
     fc0:	8c 2f       	mov	r24, r28
     fc2:	87 70       	andi	r24, 0x07	; 7
     fc4:	8d 9f       	mul	r24, r29
     fc6:	c0 01       	movw	r24, r0
     fc8:	11 24       	eor	r1, r1
     fca:	40 ed       	ldi	r20, 0xD0	; 208
     fcc:	50 e0       	ldi	r21, 0x00	; 0
     fce:	03 97       	sbiw	r24, 0x03	; 3
     fd0:	0e 94 72 1e 	call	0x3ce4	; 0x3ce4 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>
     fd4:	cf 5f       	subi	r28, 0xFF	; 255
     fd6:	c0 32       	cpi	r28, 0x20	; 32
     fd8:	39 f7       	brne	.-50     	; 0xfa8 <animated_actors()+0x10>
     fda:	98 95       	break
     fdc:	63 e0       	ldi	r22, 0x03	; 3
     fde:	80 e0       	ldi	r24, 0x00	; 0
     fe0:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fe4:	88 23       	and	r24, r24
     fe6:	29 f0       	breq	.+10     	; 0xff2 <animated_actors()+0x5a>
     fe8:	90 e0       	ldi	r25, 0x00	; 0
     fea:	89 2f       	mov	r24, r25
     fec:	df 91       	pop	r29
     fee:	cf 91       	pop	r28
     ff0:	08 95       	ret
     ff2:	64 e0       	ldi	r22, 0x04	; 4
     ff4:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ff8:	91 e0       	ldi	r25, 0x01	; 1
     ffa:	88 23       	and	r24, r24
     ffc:	a9 f3       	breq	.-22     	; 0xfe8 <animated_actors()+0x50>
     ffe:	89 2f       	mov	r24, r25
    1000:	df 91       	pop	r29
    1002:	cf 91       	pop	r28
    1004:	08 95       	ret

00001006 <sprite_effects()>:
    1006:	ef 92       	push	r14
    1008:	ff 92       	push	r15
    100a:	0f 93       	push	r16
    100c:	1f 93       	push	r17
    100e:	cf 93       	push	r28
    1010:	df 93       	push	r29
    1012:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1016:	98 95       	break
    1018:	10 e0       	ldi	r17, 0x00	; 0
    101a:	05 e1       	ldi	r16, 0x15	; 21
    101c:	81 2f       	mov	r24, r17
    101e:	87 70       	andi	r24, 0x07	; 7
    1020:	90 e1       	ldi	r25, 0x10	; 16
    1022:	89 9f       	mul	r24, r25
    1024:	70 01       	movw	r14, r0
    1026:	11 24       	eor	r1, r1
    1028:	c1 2f       	mov	r28, r17
    102a:	c6 95       	lsr	r28
    102c:	c6 95       	lsr	r28
    102e:	c6 95       	lsr	r28
    1030:	c0 9f       	mul	r28, r16
    1032:	e0 01       	movw	r28, r0
    1034:	11 24       	eor	r1, r1
    1036:	23 96       	adiw	r28, 0x03	; 3
    1038:	20 e0       	ldi	r18, 0x00	; 0
    103a:	46 ec       	ldi	r20, 0xC6	; 198
    103c:	50 e0       	ldi	r21, 0x00	; 0
    103e:	be 01       	movw	r22, r28
    1040:	c7 01       	movw	r24, r14
    1042:	0e 94 9e 20 	call	0x413c	; 0x413c <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    1046:	20 e0       	ldi	r18, 0x00	; 0
    1048:	46 ec       	ldi	r20, 0xC6	; 198
    104a:	50 e0       	ldi	r21, 0x00	; 0
    104c:	be 01       	movw	r22, r28
    104e:	c7 01       	movw	r24, r14
    1050:	02 96       	adiw	r24, 0x02	; 2
    1052:	0e 94 8e 20 	call	0x411c	; 0x411c <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>
    1056:	1f 5f       	subi	r17, 0xFF	; 255
    1058:	10 31       	cpi	r17, 0x10	; 16
    105a:	01 f7       	brne	.-64     	; 0x101c <sprite_effects()+0x16>
    105c:	98 95       	break
    105e:	64 e0       	ldi	r22, 0x04	; 4
    1060:	81 e0       	ldi	r24, 0x01	; 1
    1062:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1066:	81 11       	cpse	r24, r1
    1068:	09 c0       	rjmp	.+18     	; 0x107c <sprite_effects()+0x76>
    106a:	90 e0       	ldi	r25, 0x00	; 0
    106c:	89 2f       	mov	r24, r25
    106e:	df 91       	pop	r29
    1070:	cf 91       	pop	r28
    1072:	1f 91       	pop	r17
    1074:	0f 91       	pop	r16
    1076:	ff 90       	pop	r15
    1078:	ef 90       	pop	r14
    107a:	08 95       	ret
    107c:	63 e0       	ldi	r22, 0x03	; 3
    107e:	80 e0       	ldi	r24, 0x00	; 0
    1080:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1084:	91 e0       	ldi	r25, 0x01	; 1
    1086:	81 11       	cpse	r24, r1
    1088:	f0 cf       	rjmp	.-32     	; 0x106a <sprite_effects()+0x64>
    108a:	89 2f       	mov	r24, r25
    108c:	df 91       	pop	r29
    108e:	cf 91       	pop	r28
    1090:	1f 91       	pop	r17
    1092:	0f 91       	pop	r16
    1094:	ff 90       	pop	r15
    1096:	ef 90       	pop	r14
    1098:	08 95       	ret

0000109a <separate_masks()>:
    109a:	ef 92       	push	r14
    109c:	0f 93       	push	r16
    109e:	cf 93       	push	r28
    10a0:	df 93       	push	r29
    10a2:	81 e0       	ldi	r24, 0x01	; 1
    10a4:	0e 94 e7 14 	call	0x29ce	; 0x29ce <Arduboy2Base::fillScreen(unsigned char)>
    10a8:	98 95       	break
    10aa:	c0 e0       	ldi	r28, 0x00	; 0
    10ac:	d1 e1       	ldi	r29, 0x11	; 17
    10ae:	6c 2f       	mov	r22, r28
    10b0:	66 95       	lsr	r22
    10b2:	66 95       	lsr	r22
    10b4:	66 95       	lsr	r22
    10b6:	6d 9f       	mul	r22, r29
    10b8:	b0 01       	movw	r22, r0
    10ba:	11 24       	eor	r1, r1
    10bc:	6b 5f       	subi	r22, 0xFB	; 251
    10be:	7f 4f       	sbci	r23, 0xFF	; 255
    10c0:	8c 2f       	mov	r24, r28
    10c2:	87 70       	andi	r24, 0x07	; 7
    10c4:	e1 2c       	mov	r14, r1
    10c6:	00 e0       	ldi	r16, 0x00	; 0
    10c8:	24 eb       	ldi	r18, 0xB4	; 180
    10ca:	30 e0       	ldi	r19, 0x00	; 0
    10cc:	4c eb       	ldi	r20, 0xBC	; 188
    10ce:	50 e0       	ldi	r21, 0x00	; 0
    10d0:	e0 e1       	ldi	r30, 0x10	; 16
    10d2:	8e 9f       	mul	r24, r30
    10d4:	c0 01       	movw	r24, r0
    10d6:	11 24       	eor	r1, r1
    10d8:	0e 94 42 1e 	call	0x3c84	; 0x3c84 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>
    10dc:	cf 5f       	subi	r28, 0xFF	; 255
    10de:	c0 31       	cpi	r28, 0x10	; 16
    10e0:	31 f7       	brne	.-52     	; 0x10ae <separate_masks()+0x14>
    10e2:	98 95       	break
    10e4:	65 e0       	ldi	r22, 0x05	; 5
    10e6:	83 e0       	ldi	r24, 0x03	; 3
    10e8:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    10ec:	88 23       	and	r24, r24
    10ee:	39 f0       	breq	.+14     	; 0x10fe <separate_masks()+0x64>
    10f0:	90 e0       	ldi	r25, 0x00	; 0
    10f2:	89 2f       	mov	r24, r25
    10f4:	df 91       	pop	r29
    10f6:	cf 91       	pop	r28
    10f8:	0f 91       	pop	r16
    10fa:	ef 90       	pop	r14
    10fc:	08 95       	ret
    10fe:	66 e0       	ldi	r22, 0x06	; 6
    1100:	83 e0       	ldi	r24, 0x03	; 3
    1102:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1106:	91 e0       	ldi	r25, 0x01	; 1
    1108:	88 23       	and	r24, r24
    110a:	91 f3       	breq	.-28     	; 0x10f0 <separate_masks()+0x56>
    110c:	89 2f       	mov	r24, r25
    110e:	df 91       	pop	r29
    1110:	cf 91       	pop	r28
    1112:	0f 91       	pop	r16
    1114:	ef 90       	pop	r14
    1116:	08 95       	ret

00001118 <raw_bitmaps()>:
    1118:	ef 92       	push	r14
    111a:	ff 92       	push	r15
    111c:	0f 93       	push	r16
    111e:	1f 93       	push	r17
    1120:	cf 93       	push	r28
    1122:	df 93       	push	r29
    1124:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1128:	98 95       	break
    112a:	c0 e0       	ldi	r28, 0x00	; 0
    112c:	8d ec       	ldi	r24, 0xCD	; 205
    112e:	f8 2e       	mov	r15, r24
    1130:	1d e0       	ldi	r17, 0x0D	; 13
    1132:	db e0       	ldi	r29, 0x0B	; 11
    1134:	cf 9d       	mul	r28, r15
    1136:	81 2d       	mov	r24, r1
    1138:	11 24       	eor	r1, r1
    113a:	98 2f       	mov	r25, r24
    113c:	96 95       	lsr	r25
    113e:	96 95       	lsr	r25
    1140:	96 95       	lsr	r25
    1142:	91 9f       	mul	r25, r17
    1144:	b0 01       	movw	r22, r0
    1146:	11 24       	eor	r1, r1
    1148:	6e 5f       	subi	r22, 0xFE	; 254
    114a:	7f 4f       	sbci	r23, 0xFF	; 255
    114c:	89 2f       	mov	r24, r25
    114e:	88 0f       	add	r24, r24
    1150:	88 0f       	add	r24, r24
    1152:	89 0f       	add	r24, r25
    1154:	88 0f       	add	r24, r24
    1156:	9c 2f       	mov	r25, r28
    1158:	98 1b       	sub	r25, r24
    115a:	9d 9f       	mul	r25, r29
    115c:	c0 01       	movw	r24, r0
    115e:	11 24       	eor	r1, r1
    1160:	ee 24       	eor	r14, r14
    1162:	e3 94       	inc	r14
    1164:	08 e0       	ldi	r16, 0x08	; 8
    1166:	28 e0       	ldi	r18, 0x08	; 8
    1168:	4c ea       	ldi	r20, 0xAC	; 172
    116a:	50 e0       	ldi	r21, 0x00	; 0
    116c:	03 97       	sbiw	r24, 0x03	; 3
    116e:	0e 94 c4 17 	call	0x2f88	; 0x2f88 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    1172:	cf 5f       	subi	r28, 0xFF	; 255
    1174:	c4 31       	cpi	r28, 0x14	; 20
    1176:	f1 f6       	brne	.-68     	; 0x1134 <raw_bitmaps()+0x1c>
    1178:	98 95       	break
    117a:	67 e0       	ldi	r22, 0x07	; 7
    117c:	80 e0       	ldi	r24, 0x00	; 0
    117e:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1182:	81 11       	cpse	r24, r1
    1184:	09 c0       	rjmp	.+18     	; 0x1198 <raw_bitmaps()+0x80>
    1186:	90 e0       	ldi	r25, 0x00	; 0
    1188:	89 2f       	mov	r24, r25
    118a:	df 91       	pop	r29
    118c:	cf 91       	pop	r28
    118e:	1f 91       	pop	r17
    1190:	0f 91       	pop	r16
    1192:	ff 90       	pop	r15
    1194:	ef 90       	pop	r14
    1196:	08 95       	ret
    1198:	67 e0       	ldi	r22, 0x07	; 7
    119a:	86 e0       	ldi	r24, 0x06	; 6
    119c:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    11a0:	91 e0       	ldi	r25, 0x01	; 1
    11a2:	81 11       	cpse	r24, r1
    11a4:	f0 cf       	rjmp	.-32     	; 0x1186 <raw_bitmaps()+0x6e>
    11a6:	89 2f       	mov	r24, r25
    11a8:	df 91       	pop	r29
    11aa:	cf 91       	pop	r28
    11ac:	1f 91       	pop	r17
    11ae:	0f 91       	pop	r16
    11b0:	ff 90       	pop	r15
    11b2:	ef 90       	pop	r14
    11b4:	08 95       	ret

000011b6 <vector_hud()>:
    11b6:	0f 93       	push	r16
    11b8:	1f 93       	push	r17
    11ba:	cf 93       	push	r28
    11bc:	df 93       	push	r29
    11be:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    11c2:	98 95       	break
    11c4:	18 e2       	ldi	r17, 0x28	; 40
    11c6:	c2 e0       	ldi	r28, 0x02	; 2
    11c8:	d0 e0       	ldi	r29, 0x00	; 0
    11ca:	01 e0       	ldi	r16, 0x01	; 1
    11cc:	26 e0       	ldi	r18, 0x06	; 6
    11ce:	4d e2       	ldi	r20, 0x2D	; 45
    11d0:	be 01       	movw	r22, r28
    11d2:	81 e0       	ldi	r24, 0x01	; 1
    11d4:	90 e0       	ldi	r25, 0x00	; 0
    11d6:	0e 94 88 14 	call	0x2910	; 0x2910 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
    11da:	be 01       	movw	r22, r28
    11dc:	6f 5f       	subi	r22, 0xFF	; 255
    11de:	7f 4f       	sbci	r23, 0xFF	; 255
    11e0:	24 e0       	ldi	r18, 0x04	; 4
    11e2:	41 2f       	mov	r20, r17
    11e4:	82 e0       	ldi	r24, 0x02	; 2
    11e6:	90 e0       	ldi	r25, 0x00	; 0
    11e8:	0e 94 c3 14 	call	0x2986	; 0x2986 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    11ec:	2a 96       	adiw	r28, 0x0a	; 10
    11ee:	18 50       	subi	r17, 0x08	; 8
    11f0:	ca 32       	cpi	r28, 0x2A	; 42
    11f2:	d1 05       	cpc	r29, r1
    11f4:	51 f7       	brne	.-44     	; 0x11ca <vector_hud()+0x14>
    11f6:	29 e2       	ldi	r18, 0x29	; 41
    11f8:	30 e0       	ldi	r19, 0x00	; 0
    11fa:	49 e7       	ldi	r20, 0x79	; 121
    11fc:	50 e0       	ldi	r21, 0x00	; 0
    11fe:	65 e0       	ldi	r22, 0x05	; 5
    1200:	70 e0       	ldi	r23, 0x00	; 0
    1202:	88 e3       	ldi	r24, 0x38	; 56
    1204:	90 e0       	ldi	r25, 0x00	; 0
    1206:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    120a:	28 e3       	ldi	r18, 0x38	; 56
    120c:	30 e0       	ldi	r19, 0x00	; 0
    120e:	43 e5       	ldi	r20, 0x53	; 83
    1210:	50 e0       	ldi	r21, 0x00	; 0
    1212:	69 e2       	ldi	r22, 0x29	; 41
    1214:	70 e0       	ldi	r23, 0x00	; 0
    1216:	89 e7       	ldi	r24, 0x79	; 121
    1218:	90 e0       	ldi	r25, 0x00	; 0
    121a:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    121e:	21 e0       	ldi	r18, 0x01	; 1
    1220:	4c e0       	ldi	r20, 0x0C	; 12
    1222:	63 e1       	ldi	r22, 0x13	; 19
    1224:	70 e0       	ldi	r23, 0x00	; 0
    1226:	86 e5       	ldi	r24, 0x56	; 86
    1228:	90 e0       	ldi	r25, 0x00	; 0
    122a:	0e 94 fd 0f 	call	0x1ffa	; 0x1ffa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
    122e:	21 e0       	ldi	r18, 0x01	; 1
    1230:	47 e0       	ldi	r20, 0x07	; 7
    1232:	64 e1       	ldi	r22, 0x14	; 20
    1234:	70 e0       	ldi	r23, 0x00	; 0
    1236:	80 e7       	ldi	r24, 0x70	; 112
    1238:	90 e0       	ldi	r25, 0x00	; 0
    123a:	0e 94 65 14 	call	0x28ca	; 0x28ca <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    123e:	98 95       	break
    1240:	63 e0       	ldi	r22, 0x03	; 3
    1242:	89 e1       	ldi	r24, 0x19	; 25
    1244:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1248:	81 11       	cpse	r24, r1
    124a:	07 c0       	rjmp	.+14     	; 0x125a <vector_hud()+0xa4>
    124c:	90 e0       	ldi	r25, 0x00	; 0
    124e:	89 2f       	mov	r24, r25
    1250:	df 91       	pop	r29
    1252:	cf 91       	pop	r28
    1254:	1f 91       	pop	r17
    1256:	0f 91       	pop	r16
    1258:	08 95       	ret
    125a:	61 e2       	ldi	r22, 0x21	; 33
    125c:	8c e2       	ldi	r24, 0x2C	; 44
    125e:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1262:	81 11       	cpse	r24, r1
    1264:	f3 cf       	rjmp	.-26     	; 0x124c <vector_hud()+0x96>
    1266:	67 e0       	ldi	r22, 0x07	; 7
    1268:	86 e5       	ldi	r24, 0x56	; 86
    126a:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    126e:	88 23       	and	r24, r24
    1270:	69 f3       	breq	.-38     	; 0x124c <vector_hud()+0x96>
    1272:	64 e1       	ldi	r22, 0x14	; 20
    1274:	80 e7       	ldi	r24, 0x70	; 112
    1276:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    127a:	91 e0       	ldi	r25, 0x01	; 1
    127c:	81 11       	cpse	r24, r1
    127e:	e7 cf       	rjmp	.-50     	; 0x124e <vector_hud()+0x98>
    1280:	e5 cf       	rjmp	.-54     	; 0x124c <vector_hud()+0x96>

00001282 <score_text()>:
    1282:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1286:	81 e0       	ldi	r24, 0x01	; 1
    1288:	0e 94 c3 1a 	call	0x3586	; 0x3586 <Arduboy2::setTextSize(unsigned char)>
    128c:	80 e0       	ldi	r24, 0x00	; 0
    128e:	0e 94 c9 1a 	call	0x3592	; 0x3592 <Arduboy2::setTextWrap(bool)>
    1292:	98 95       	break
    1294:	70 e0       	ldi	r23, 0x00	; 0
    1296:	60 e0       	ldi	r22, 0x00	; 0
    1298:	90 e0       	ldi	r25, 0x00	; 0
    129a:	80 e0       	ldi	r24, 0x00	; 0
    129c:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    12a0:	69 e6       	ldi	r22, 0x69	; 105
    12a2:	71 e0       	ldi	r23, 0x01	; 1
    12a4:	88 e2       	ldi	r24, 0x28	; 40
    12a6:	91 e0       	ldi	r25, 0x01	; 1
    12a8:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    12ac:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    12b0:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    12b4:	60 91 02 01 	lds	r22, 0x0102	; 0x800102 <(anonymous namespace)::score>
    12b8:	70 91 03 01 	lds	r23, 0x0103	; 0x800103 <(anonymous namespace)::score+0x1>
    12bc:	4a e0       	ldi	r20, 0x0A	; 10
    12be:	50 e0       	ldi	r21, 0x00	; 0
    12c0:	88 e2       	ldi	r24, 0x28	; 40
    12c2:	91 e0       	ldi	r25, 0x01	; 1
    12c4:	0e 94 cf 21 	call	0x439e	; 0x439e <Print::print(unsigned int, int)>
    12c8:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    12cc:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    12d0:	82 0f       	add	r24, r18
    12d2:	93 1f       	adc	r25, r19
    12d4:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    12d8:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    12dc:	6b e0       	ldi	r22, 0x0B	; 11
    12de:	70 e0       	ldi	r23, 0x00	; 0
    12e0:	90 e0       	ldi	r25, 0x00	; 0
    12e2:	80 e0       	ldi	r24, 0x00	; 0
    12e4:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    12e8:	63 e6       	ldi	r22, 0x63	; 99
    12ea:	71 e0       	ldi	r23, 0x01	; 1
    12ec:	88 e2       	ldi	r24, 0x28	; 40
    12ee:	91 e0       	ldi	r25, 0x01	; 1
    12f0:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    12f4:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    12f8:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    12fc:	82 0f       	add	r24, r18
    12fe:	93 1f       	adc	r25, r19
    1300:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1304:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    1308:	40 e1       	ldi	r20, 0x10	; 16
    130a:	50 e0       	ldi	r21, 0x00	; 0
    130c:	6e e2       	ldi	r22, 0x2E	; 46
    130e:	70 e0       	ldi	r23, 0x00	; 0
    1310:	88 e2       	ldi	r24, 0x28	; 40
    1312:	91 e0       	ldi	r25, 0x01	; 1
    1314:	0e 94 b4 21 	call	0x4368	; 0x4368 <Print::print(int, int)>
    1318:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    131c:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    1320:	82 0f       	add	r24, r18
    1322:	93 1f       	adc	r25, r19
    1324:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1328:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    132c:	66 e1       	ldi	r22, 0x16	; 22
    132e:	70 e0       	ldi	r23, 0x00	; 0
    1330:	90 e0       	ldi	r25, 0x00	; 0
    1332:	80 e0       	ldi	r24, 0x00	; 0
    1334:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    1338:	6f e5       	ldi	r22, 0x5F	; 95
    133a:	71 e0       	ldi	r23, 0x01	; 1
    133c:	88 e2       	ldi	r24, 0x28	; 40
    133e:	91 e0       	ldi	r25, 0x01	; 1
    1340:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    1344:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    1348:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    134c:	82 0f       	add	r24, r18
    134e:	93 1f       	adc	r25, r19
    1350:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1354:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    1358:	4a e0       	ldi	r20, 0x0A	; 10
    135a:	50 e0       	ldi	r21, 0x00	; 0
    135c:	61 e1       	ldi	r22, 0x11	; 17
    135e:	70 e0       	ldi	r23, 0x00	; 0
    1360:	88 e2       	ldi	r24, 0x28	; 40
    1362:	91 e0       	ldi	r25, 0x01	; 1
    1364:	0e 94 b4 21 	call	0x4368	; 0x4368 <Print::print(int, int)>
    1368:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    136c:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    1370:	82 0f       	add	r24, r18
    1372:	93 1f       	adc	r25, r19
    1374:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1378:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    137c:	6b e5       	ldi	r22, 0x5B	; 91
    137e:	71 e0       	ldi	r23, 0x01	; 1
    1380:	88 e2       	ldi	r24, 0x28	; 40
    1382:	91 e0       	ldi	r25, 0x01	; 1
    1384:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    1388:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    138c:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    1390:	82 0f       	add	r24, r18
    1392:	93 1f       	adc	r25, r19
    1394:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1398:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    139c:	98 95       	break
    139e:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <(anonymous namespace)::written>
    13a2:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    13a6:	49 97       	sbiw	r24, 0x19	; 25
    13a8:	19 f0       	breq	.+6      	; 0x13b0 <score_text()+0x12e>
    13aa:	20 e0       	ldi	r18, 0x00	; 0
    13ac:	82 2f       	mov	r24, r18
    13ae:	08 95       	ret
    13b0:	0e 94 b9 1a 	call	0x3572	; 0x3572 <Arduboy2::getCursorX()>
    13b4:	21 e0       	ldi	r18, 0x01	; 1
    13b6:	c0 97       	sbiw	r24, 0x30	; 48
    13b8:	c1 f7       	brne	.-16     	; 0x13aa <score_text()+0x128>
    13ba:	f8 cf       	rjmp	.-16     	; 0x13ac <score_text()+0x12a>

000013bc <dialog_text()>:
    13bc:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    13c0:	81 e0       	ldi	r24, 0x01	; 1
    13c2:	0e 94 c3 1a 	call	0x3586	; 0x3586 <Arduboy2::setTextSize(unsigned char)>
    13c6:	81 e0       	ldi	r24, 0x01	; 1
    13c8:	0e 94 c9 1a 	call	0x3592	; 0x3592 <Arduboy2::setTextWrap(bool)>
    13cc:	98 95       	break
    13ce:	66 e2       	ldi	r22, 0x26	; 38
    13d0:	71 e0       	ldi	r23, 0x01	; 1
    13d2:	88 e2       	ldi	r24, 0x28	; 40
    13d4:	91 e0       	ldi	r25, 0x01	; 1
    13d6:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    13da:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    13de:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    13e2:	98 95       	break
    13e4:	80 e0       	ldi	r24, 0x00	; 0
    13e6:	0e 94 c9 1a 	call	0x3592	; 0x3592 <Arduboy2::setTextWrap(bool)>
    13ea:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <(anonymous namespace)::written>
    13ee:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    13f2:	c4 97       	sbiw	r24, 0x34	; 52
    13f4:	19 f0       	breq	.+6      	; 0x13fc <dialog_text()+0x40>
    13f6:	20 e0       	ldi	r18, 0x00	; 0
    13f8:	82 2f       	mov	r24, r18
    13fa:	08 95       	ret
    13fc:	0e 94 be 1a 	call	0x357c	; 0x357c <Arduboy2::getCursorY()>
    1400:	21 e0       	ldi	r18, 0x01	; 1
    1402:	40 97       	sbiw	r24, 0x10	; 16
    1404:	c1 f7       	brne	.-16     	; 0x13f6 <dialog_text()+0x3a>
    1406:	f8 cf       	rjmp	.-16     	; 0x13f8 <dialog_text()+0x3c>

00001408 <title_text()>:
    1408:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    140c:	82 e0       	ldi	r24, 0x02	; 2
    140e:	0e 94 c3 1a 	call	0x3586	; 0x3586 <Arduboy2::setTextSize(unsigned char)>
    1412:	6c e0       	ldi	r22, 0x0C	; 12
    1414:	70 e0       	ldi	r23, 0x00	; 0
    1416:	89 e0       	ldi	r24, 0x09	; 9
    1418:	90 e0       	ldi	r25, 0x00	; 0
    141a:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    141e:	98 95       	break
    1420:	6c e1       	ldi	r22, 0x1C	; 28
    1422:	71 e0       	ldi	r23, 0x01	; 1
    1424:	88 e2       	ldi	r24, 0x28	; 40
    1426:	91 e0       	ldi	r25, 0x01	; 1
    1428:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    142c:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1430:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    1434:	81 e0       	ldi	r24, 0x01	; 1
    1436:	0e 94 c3 1a 	call	0x3586	; 0x3586 <Arduboy2::setTextSize(unsigned char)>
    143a:	6a e2       	ldi	r22, 0x2A	; 42
    143c:	70 e0       	ldi	r23, 0x00	; 0
    143e:	87 e2       	ldi	r24, 0x27	; 39
    1440:	90 e0       	ldi	r25, 0x00	; 0
    1442:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    1446:	64 e1       	ldi	r22, 0x14	; 20
    1448:	71 e0       	ldi	r23, 0x01	; 1
    144a:	88 e2       	ldi	r24, 0x28	; 40
    144c:	91 e0       	ldi	r25, 0x01	; 1
    144e:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    1452:	20 91 33 01 	lds	r18, 0x0133	; 0x800133 <(anonymous namespace)::written>
    1456:	30 91 34 01 	lds	r19, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    145a:	82 0f       	add	r24, r18
    145c:	93 1f       	adc	r25, r19
    145e:	90 93 34 01 	sts	0x0134, r25	; 0x800134 <(anonymous namespace)::written+0x1>
    1462:	80 93 33 01 	sts	0x0133, r24	; 0x800133 <(anonymous namespace)::written>
    1466:	98 95       	break
    1468:	80 91 33 01 	lds	r24, 0x0133	; 0x800133 <(anonymous namespace)::written>
    146c:	90 91 34 01 	lds	r25, 0x0134	; 0x800134 <(anonymous namespace)::written+0x1>
    1470:	40 97       	sbiw	r24, 0x10	; 16
    1472:	19 f0       	breq	.+6      	; 0x147a <title_text()+0x72>
    1474:	20 e0       	ldi	r18, 0x00	; 0
    1476:	82 2f       	mov	r24, r18
    1478:	08 95       	ret
    147a:	0e 94 b9 1a 	call	0x3572	; 0x3572 <Arduboy2::getCursorX()>
    147e:	21 e0       	ldi	r18, 0x01	; 1
    1480:	81 35       	cpi	r24, 0x51	; 81
    1482:	91 05       	cpc	r25, r1
    1484:	b9 f7       	brne	.-18     	; 0x1474 <title_text()+0x6c>
    1486:	f7 cf       	rjmp	.-18     	; 0x1476 <title_text()+0x6e>

00001488 <display_transfer()>:
    1488:	0f 93       	push	r16
    148a:	81 e0       	ldi	r24, 0x01	; 1
    148c:	0e 94 e7 14 	call	0x29ce	; 0x29ce <Arduboy2Base::fillScreen(unsigned char)>
    1490:	00 e0       	ldi	r16, 0x00	; 0
    1492:	2d e0       	ldi	r18, 0x0D	; 13
    1494:	4b e2       	ldi	r20, 0x2B	; 43
    1496:	62 e1       	ldi	r22, 0x12	; 18
    1498:	70 e0       	ldi	r23, 0x00	; 0
    149a:	8c e0       	ldi	r24, 0x0C	; 12
    149c:	90 e0       	ldi	r25, 0x00	; 0
    149e:	0e 94 c3 14 	call	0x2986	; 0x2986 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    14a2:	98 95       	break
    14a4:	81 e0       	ldi	r24, 0x01	; 1
    14a6:	0e 94 ea 18 	call	0x31d4	; 0x31d4 <Arduboy2Base::display(bool)>
    14aa:	98 95       	break
    14ac:	60 e0       	ldi	r22, 0x00	; 0
    14ae:	80 e0       	ldi	r24, 0x00	; 0
    14b0:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    14b4:	88 23       	and	r24, r24
    14b6:	21 f0       	breq	.+8      	; 0x14c0 <display_transfer()+0x38>
    14b8:	90 e0       	ldi	r25, 0x00	; 0
    14ba:	89 2f       	mov	r24, r25
    14bc:	0f 91       	pop	r16
    14be:	08 95       	ret
    14c0:	6f e3       	ldi	r22, 0x3F	; 63
    14c2:	8f e7       	ldi	r24, 0x7F	; 127
    14c4:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    14c8:	91 e0       	ldi	r25, 0x01	; 1
    14ca:	81 11       	cpse	r24, r1
    14cc:	f5 cf       	rjmp	.-22     	; 0x14b8 <display_transfer()+0x30>
    14ce:	89 2f       	mov	r24, r25
    14d0:	0f 91       	pop	r16
    14d2:	08 95       	ret

000014d4 <game_frame()>:
    14d4:	9f 92       	push	r9
    14d6:	af 92       	push	r10
    14d8:	bf 92       	push	r11
    14da:	cf 92       	push	r12
    14dc:	df 92       	push	r13
    14de:	ef 92       	push	r14
    14e0:	ff 92       	push	r15
    14e2:	0f 93       	push	r16
    14e4:	1f 93       	push	r17
    14e6:	cf 93       	push	r28
    14e8:	df 93       	push	r29
    14ea:	cd b7       	in	r28, 0x3d	; 61
    14ec:	de b7       	in	r29, 0x3e	; 62
    14ee:	2c 97       	sbiw	r28, 0x0c	; 12
    14f0:	0f b6       	in	r0, 0x3f	; 63
    14f2:	f8 94       	cli
    14f4:	de bf       	out	0x3e, r29	; 62
    14f6:	0f be       	out	0x3f, r0	; 63
    14f8:	cd bf       	out	0x3d, r28	; 61
    14fa:	c0 90 05 01 	lds	r12, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    14fe:	d0 90 06 01 	lds	r13, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1502:	b0 90 04 01 	lds	r11, 0x0104	; 0x800104 <(anonymous namespace)::points>
    1506:	0e 94 11 19 	call	0x3222	; 0x3222 <Arduboy2Base::pollButtons()>
    150a:	86 e0       	ldi	r24, 0x06	; 6
    150c:	e5 e1       	ldi	r30, 0x15	; 21
    150e:	f1 e0       	ldi	r31, 0x01	; 1
    1510:	de 01       	movw	r26, r28
    1512:	17 96       	adiw	r26, 0x07	; 7
    1514:	01 90       	ld	r0, Z+
    1516:	0d 92       	st	X+, r0
    1518:	8a 95       	dec	r24
    151a:	e1 f7       	brne	.-8      	; 0x1514 <game_frame()+0x40>
    151c:	98 95       	break
    151e:	0e 94 11 19 	call	0x3222	; 0x3222 <Arduboy2Base::pollButtons()>
    1522:	80 e4       	ldi	r24, 0x40	; 64
    1524:	0e 94 f2 18 	call	0x31e4	; 0x31e4 <Arduboy2Base::pressed(unsigned char)>
    1528:	88 23       	and	r24, r24
    152a:	19 f0       	breq	.+6      	; 0x1532 <game_frame()+0x5e>
    152c:	83 e0       	ldi	r24, 0x03	; 3
    152e:	c8 0e       	add	r12, r24
    1530:	d1 1c       	adc	r13, r1
    1532:	88 e0       	ldi	r24, 0x08	; 8
    1534:	0e 94 1a 19 	call	0x3234	; 0x3234 <Arduboy2Base::justPressed(unsigned char)>
    1538:	24 e2       	ldi	r18, 0x24	; 36
    153a:	a2 2e       	mov	r10, r18
    153c:	91 2c       	mov	r9, r1
    153e:	81 11       	cpse	r24, r1
    1540:	03 c0       	rjmp	.+6      	; 0x1548 <game_frame()+0x74>
    1542:	98 e2       	ldi	r25, 0x28	; 40
    1544:	a9 2e       	mov	r10, r25
    1546:	91 2c       	mov	r9, r1
    1548:	4c 2d       	mov	r20, r12
    154a:	da 82       	std	Y+2, r13	; 0x02
    154c:	c9 82       	std	Y+1, r12	; 0x01
    154e:	6a 2d       	mov	r22, r10
    1550:	ab 82       	std	Y+3, r10	; 0x03
    1552:	9c 82       	std	Y+4, r9	; 0x04
    1554:	88 e0       	ldi	r24, 0x08	; 8
    1556:	8d 83       	std	Y+5, r24	; 0x05
    1558:	8e 83       	std	Y+6, r24	; 0x06
    155a:	ef 80       	ldd	r14, Y+7	; 0x07
    155c:	f8 84       	ldd	r15, Y+8	; 0x08
    155e:	09 85       	ldd	r16, Y+9	; 0x09
    1560:	1a 85       	ldd	r17, Y+10	; 0x0a
    1562:	2b 85       	ldd	r18, Y+11	; 0x0b
    1564:	3c 85       	ldd	r19, Y+12	; 0x0c
    1566:	5a 81       	ldd	r21, Y+2	; 0x02
    1568:	79 2d       	mov	r23, r9
    156a:	98 e0       	ldi	r25, 0x08	; 8
    156c:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2Base::collide(Rect, Rect)>
    1570:	81 11       	cpse	r24, r1
    1572:	b3 94       	inc	r11
    1574:	d0 92 06 01 	sts	0x0106, r13	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1578:	c0 92 05 01 	sts	0x0105, r12	; 0x800105 <(anonymous namespace)::player_x>
    157c:	b0 92 04 01 	sts	0x0104, r11	; 0x800104 <(anonymous namespace)::points>
    1580:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1584:	01 e0       	ldi	r16, 0x01	; 1
    1586:	20 e1       	ldi	r18, 0x10	; 16
    1588:	40 e8       	ldi	r20, 0x80	; 128
    158a:	60 e3       	ldi	r22, 0x30	; 48
    158c:	70 e0       	ldi	r23, 0x00	; 0
    158e:	90 e0       	ldi	r25, 0x00	; 0
    1590:	80 e0       	ldi	r24, 0x00	; 0
    1592:	0e 94 c3 14 	call	0x2986	; 0x2986 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1596:	10 e0       	ldi	r17, 0x00	; 0
    1598:	00 e0       	ldi	r16, 0x00	; 0
    159a:	f1 2c       	mov	r15, r1
    159c:	6f 2d       	mov	r22, r15
    159e:	63 70       	andi	r22, 0x03	; 3
    15a0:	70 e0       	ldi	r23, 0x00	; 0
    15a2:	6d 5c       	subi	r22, 0xCD	; 205
    15a4:	7f 4f       	sbci	r23, 0xFF	; 255
    15a6:	20 e0       	ldi	r18, 0x00	; 0
    15a8:	48 e0       	ldi	r20, 0x08	; 8
    15aa:	c8 01       	movw	r24, r16
    15ac:	0e 94 bd 14 	call	0x297a	; 0x297a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>
    15b0:	f3 94       	inc	r15
    15b2:	03 5f       	subi	r16, 0xF3	; 243
    15b4:	1f 4f       	sbci	r17, 0xFF	; 255
    15b6:	8a e0       	ldi	r24, 0x0A	; 10
    15b8:	f8 12       	cpse	r15, r24
    15ba:	f0 cf       	rjmp	.-32     	; 0x159c <game_frame()+0xc8>
    15bc:	20 e0       	ldi	r18, 0x00	; 0
    15be:	47 e7       	ldi	r20, 0x77	; 119
    15c0:	51 e0       	ldi	r21, 0x01	; 1
    15c2:	6a 2d       	mov	r22, r10
    15c4:	79 2d       	mov	r23, r9
    15c6:	c6 01       	movw	r24, r12
    15c8:	0e 94 62 1e 	call	0x3cc4	; 0x3cc4 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    15cc:	8c e0       	ldi	r24, 0x0C	; 12
    15ce:	c8 2e       	mov	r12, r24
    15d0:	d1 2c       	mov	r13, r1
    15d2:	10 e0       	ldi	r17, 0x00	; 0
    15d4:	09 e0       	ldi	r16, 0x09	; 9
    15d6:	61 2f       	mov	r22, r17
    15d8:	61 70       	andi	r22, 0x01	; 1
    15da:	60 9f       	mul	r22, r16
    15dc:	b0 01       	movw	r22, r0
    15de:	11 24       	eor	r1, r1
    15e0:	6e 5e       	subi	r22, 0xEE	; 238
    15e2:	7f 4f       	sbci	r23, 0xFF	; 255
    15e4:	20 e0       	ldi	r18, 0x00	; 0
    15e6:	47 e7       	ldi	r20, 0x77	; 119
    15e8:	51 e0       	ldi	r21, 0x01	; 1
    15ea:	c6 01       	movw	r24, r12
    15ec:	0e 94 62 1e 	call	0x3cc4	; 0x3cc4 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    15f0:	1f 5f       	subi	r17, 0xFF	; 255
    15f2:	8c e1       	ldi	r24, 0x1C	; 28
    15f4:	c8 0e       	add	r12, r24
    15f6:	d1 1c       	adc	r13, r1
    15f8:	14 30       	cpi	r17, 0x04	; 4
    15fa:	69 f7       	brne	.-38     	; 0x15d6 <game_frame()+0x102>
    15fc:	70 e0       	ldi	r23, 0x00	; 0
    15fe:	60 e0       	ldi	r22, 0x00	; 0
    1600:	90 e0       	ldi	r25, 0x00	; 0
    1602:	80 e0       	ldi	r24, 0x00	; 0
    1604:	0e 94 b0 1a 	call	0x3560	; 0x3560 <Arduboy2::setCursor(int, int)>
    1608:	60 e7       	ldi	r22, 0x70	; 112
    160a:	71 e0       	ldi	r23, 0x01	; 1
    160c:	88 e2       	ldi	r24, 0x28	; 40
    160e:	91 e0       	ldi	r25, 0x01	; 1
    1610:	0e 94 dd 20 	call	0x41ba	; 0x41ba <Print::print(__FlashStringHelper const*)>
    1614:	4a e0       	ldi	r20, 0x0A	; 10
    1616:	50 e0       	ldi	r21, 0x00	; 0
    1618:	6b 2d       	mov	r22, r11
    161a:	88 e2       	ldi	r24, 0x28	; 40
    161c:	91 e0       	ldi	r25, 0x01	; 1
    161e:	0e 94 c8 21 	call	0x4390	; 0x4390 <Print::print(unsigned char, int)>
    1622:	0e 94 e5 18 	call	0x31ca	; 0x31ca <Arduboy2Base::display()>
    1626:	98 95       	break
    1628:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    162c:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1630:	c3 97       	sbiw	r24, 0x33	; 51
    1632:	a1 f0       	breq	.+40     	; 0x165c <game_frame()+0x188>
    1634:	90 e0       	ldi	r25, 0x00	; 0
    1636:	89 2f       	mov	r24, r25
    1638:	2c 96       	adiw	r28, 0x0c	; 12
    163a:	0f b6       	in	r0, 0x3f	; 63
    163c:	f8 94       	cli
    163e:	de bf       	out	0x3e, r29	; 62
    1640:	0f be       	out	0x3f, r0	; 63
    1642:	cd bf       	out	0x3d, r28	; 61
    1644:	df 91       	pop	r29
    1646:	cf 91       	pop	r28
    1648:	1f 91       	pop	r17
    164a:	0f 91       	pop	r16
    164c:	ff 90       	pop	r15
    164e:	ef 90       	pop	r14
    1650:	df 90       	pop	r13
    1652:	cf 90       	pop	r12
    1654:	bf 90       	pop	r11
    1656:	af 90       	pop	r10
    1658:	9f 90       	pop	r9
    165a:	08 95       	ret
    165c:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <(anonymous namespace)::points>
    1660:	83 30       	cpi	r24, 0x03	; 3
    1662:	41 f7       	brne	.-48     	; 0x1634 <game_frame()+0x160>
    1664:	68 e2       	ldi	r22, 0x28	; 40
    1666:	83 e3       	ldi	r24, 0x33	; 51
    1668:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    166c:	91 e0       	ldi	r25, 0x01	; 1
    166e:	81 11       	cpse	r24, r1
    1670:	e2 cf       	rjmp	.-60     	; 0x1636 <game_frame()+0x162>
    1672:	e0 cf       	rjmp	.-64     	; 0x1634 <game_frame()+0x160>

00001674 <framebuffer_fill()>:
    1674:	cf 93       	push	r28
    1676:	df 93       	push	r29
    1678:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    167c:	98 95       	break
    167e:	81 e0       	ldi	r24, 0x01	; 1
    1680:	0e 94 e7 14 	call	0x29ce	; 0x29ce <Arduboy2Base::fillScreen(unsigned char)>
    1684:	98 95       	break
    1686:	d0 e0       	ldi	r29, 0x00	; 0
    1688:	c0 e0       	ldi	r28, 0x00	; 0
    168a:	05 c0       	rjmp	.+10     	; 0x1696 <framebuffer_fill()+0x22>
    168c:	21 96       	adiw	r28, 0x01	; 1
    168e:	c1 15       	cp	r28, r1
    1690:	f4 e0       	ldi	r31, 0x04	; 4
    1692:	df 07       	cpc	r29, r31
    1694:	61 f0       	breq	.+24     	; 0x16ae <framebuffer_fill()+0x3a>
    1696:	0e 94 ef 18 	call	0x31de	; 0x31de <Arduboy2Base::getBuffer()>
    169a:	8c 0f       	add	r24, r28
    169c:	9d 1f       	adc	r25, r29
    169e:	fc 01       	movw	r30, r24
    16a0:	80 81       	ld	r24, Z
    16a2:	8f 3f       	cpi	r24, 0xFF	; 255
    16a4:	99 f3       	breq	.-26     	; 0x168c <framebuffer_fill()+0x18>
    16a6:	80 e0       	ldi	r24, 0x00	; 0
    16a8:	df 91       	pop	r29
    16aa:	cf 91       	pop	r28
    16ac:	08 95       	ret
    16ae:	81 e0       	ldi	r24, 0x01	; 1
    16b0:	df 91       	pop	r29
    16b2:	cf 91       	pop	r28
    16b4:	08 95       	ret

000016b6 <outline_triangles()>:
    16b6:	cf 92       	push	r12
    16b8:	ef 92       	push	r14
    16ba:	ff 92       	push	r15
    16bc:	0f 93       	push	r16
    16be:	1f 93       	push	r17
    16c0:	cf 93       	push	r28
    16c2:	df 93       	push	r29
    16c4:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    16c8:	98 95       	break
    16ca:	d0 e0       	ldi	r29, 0x00	; 0
    16cc:	c0 e0       	ldi	r28, 0x00	; 0
    16ce:	4c 2f       	mov	r20, r28
    16d0:	43 70       	andi	r20, 0x03	; 3
    16d2:	20 e2       	ldi	r18, 0x20	; 32
    16d4:	42 9f       	mul	r20, r18
    16d6:	c0 01       	movw	r24, r0
    16d8:	11 24       	eor	r1, r1
    16da:	9e 01       	movw	r18, r28
    16dc:	35 95       	asr	r19
    16de:	27 95       	ror	r18
    16e0:	35 95       	asr	r19
    16e2:	27 95       	ror	r18
    16e4:	b9 01       	movw	r22, r18
    16e6:	66 0f       	add	r22, r22
    16e8:	77 1f       	adc	r23, r23
    16ea:	62 95       	swap	r22
    16ec:	72 95       	swap	r23
    16ee:	70 7f       	andi	r23, 0xF0	; 240
    16f0:	76 27       	eor	r23, r22
    16f2:	60 7f       	andi	r22, 0xF0	; 240
    16f4:	76 27       	eor	r23, r22
    16f6:	22 0f       	add	r18, r18
    16f8:	22 0f       	add	r18, r18
    16fa:	f3 e1       	ldi	r31, 0x13	; 19
    16fc:	ef 2e       	mov	r14, r31
    16fe:	e2 0e       	add	r14, r18
    1700:	e6 0e       	add	r14, r22
    1702:	f7 2e       	mov	r15, r23
    1704:	f1 1c       	adc	r15, r1
    1706:	24 e0       	ldi	r18, 0x04	; 4
    1708:	e2 0e       	add	r14, r18
    170a:	f1 1c       	adc	r15, r1
    170c:	8c 01       	movw	r16, r24
    170e:	03 5f       	subi	r16, 0xF3	; 243
    1710:	1f 4f       	sbci	r17, 0xFF	; 255
    1712:	9b 01       	movw	r18, r22
    1714:	2a 5f       	subi	r18, 0xFA	; 250
    1716:	3f 4f       	sbci	r19, 0xFF	; 255
    1718:	46 5f       	subi	r20, 0xF6	; 246
    171a:	44 0f       	add	r20, r20
    171c:	48 0f       	add	r20, r24
    171e:	59 2f       	mov	r21, r25
    1720:	51 1d       	adc	r21, r1
    1722:	6c 5f       	subi	r22, 0xFC	; 252
    1724:	7f 4f       	sbci	r23, 0xFF	; 255
    1726:	cc 24       	eor	r12, r12
    1728:	c3 94       	inc	r12
    172a:	04 96       	adiw	r24, 0x04	; 4
    172c:	0e 94 c9 15 	call	0x2b92	; 0x2b92 <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>
    1730:	21 96       	adiw	r28, 0x01	; 1
    1732:	c8 30       	cpi	r28, 0x08	; 8
    1734:	d1 05       	cpc	r29, r1
    1736:	59 f6       	brne	.-106    	; 0x16ce <outline_triangles()+0x18>
    1738:	98 95       	break
    173a:	10 e0       	ldi	r17, 0x00	; 0
    173c:	00 e0       	ldi	r16, 0x00	; 0
    173e:	d0 2f       	mov	r29, r16
    1740:	d3 70       	andi	r29, 0x03	; 3
    1742:	d2 95       	swap	r29
    1744:	dd 0f       	add	r29, r29
    1746:	d0 7e       	andi	r29, 0xE0	; 224
    1748:	b8 01       	movw	r22, r16
    174a:	75 95       	asr	r23
    174c:	67 95       	ror	r22
    174e:	75 95       	asr	r23
    1750:	67 95       	ror	r22
    1752:	c6 2f       	mov	r28, r22
    1754:	c2 95       	swap	r28
    1756:	cc 0f       	add	r28, r28
    1758:	c0 7e       	andi	r28, 0xE0	; 224
    175a:	64 e0       	ldi	r22, 0x04	; 4
    175c:	6c 0f       	add	r22, r28
    175e:	84 e0       	ldi	r24, 0x04	; 4
    1760:	8d 0f       	add	r24, r29
    1762:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1766:	88 23       	and	r24, r24
    1768:	e1 f0       	breq	.+56     	; 0x17a2 <outline_triangles()+0xec>
    176a:	6c 2f       	mov	r22, r28
    176c:	8d 2f       	mov	r24, r29
    176e:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1772:	81 11       	cpse	r24, r1
    1774:	16 c0       	rjmp	.+44     	; 0x17a2 <outline_triangles()+0xec>
    1776:	6f e0       	ldi	r22, 0x0F	; 15
    1778:	6c 0f       	add	r22, r28
    177a:	8f e0       	ldi	r24, 0x0F	; 15
    177c:	8d 0f       	add	r24, r29
    177e:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1782:	81 11       	cpse	r24, r1
    1784:	0e c0       	rjmp	.+28     	; 0x17a2 <outline_triangles()+0xec>
    1786:	0f 5f       	subi	r16, 0xFF	; 255
    1788:	1f 4f       	sbci	r17, 0xFF	; 255
    178a:	08 30       	cpi	r16, 0x08	; 8
    178c:	11 05       	cpc	r17, r1
    178e:	b9 f6       	brne	.-82     	; 0x173e <outline_triangles()+0x88>
    1790:	81 e0       	ldi	r24, 0x01	; 1
    1792:	df 91       	pop	r29
    1794:	cf 91       	pop	r28
    1796:	1f 91       	pop	r17
    1798:	0f 91       	pop	r16
    179a:	ff 90       	pop	r15
    179c:	ef 90       	pop	r14
    179e:	cf 90       	pop	r12
    17a0:	08 95       	ret
    17a2:	80 e0       	ldi	r24, 0x00	; 0
    17a4:	df 91       	pop	r29
    17a6:	cf 91       	pop	r28
    17a8:	1f 91       	pop	r17
    17aa:	0f 91       	pop	r16
    17ac:	ff 90       	pop	r15
    17ae:	ef 90       	pop	r14
    17b0:	cf 90       	pop	r12
    17b2:	08 95       	ret

000017b4 <filled_triangles()>:
    17b4:	cf 92       	push	r12
    17b6:	ef 92       	push	r14
    17b8:	ff 92       	push	r15
    17ba:	0f 93       	push	r16
    17bc:	1f 93       	push	r17
    17be:	cf 93       	push	r28
    17c0:	df 93       	push	r29
    17c2:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    17c6:	98 95       	break
    17c8:	d0 e0       	ldi	r29, 0x00	; 0
    17ca:	c0 e0       	ldi	r28, 0x00	; 0
    17cc:	4c 2f       	mov	r20, r28
    17ce:	43 70       	andi	r20, 0x03	; 3
    17d0:	20 e2       	ldi	r18, 0x20	; 32
    17d2:	42 9f       	mul	r20, r18
    17d4:	c0 01       	movw	r24, r0
    17d6:	11 24       	eor	r1, r1
    17d8:	9e 01       	movw	r18, r28
    17da:	35 95       	asr	r19
    17dc:	27 95       	ror	r18
    17de:	35 95       	asr	r19
    17e0:	27 95       	ror	r18
    17e2:	b9 01       	movw	r22, r18
    17e4:	66 0f       	add	r22, r22
    17e6:	77 1f       	adc	r23, r23
    17e8:	62 95       	swap	r22
    17ea:	72 95       	swap	r23
    17ec:	70 7f       	andi	r23, 0xF0	; 240
    17ee:	76 27       	eor	r23, r22
    17f0:	60 7f       	andi	r22, 0xF0	; 240
    17f2:	76 27       	eor	r23, r22
    17f4:	22 0f       	add	r18, r18
    17f6:	22 0f       	add	r18, r18
    17f8:	f3 e1       	ldi	r31, 0x13	; 19
    17fa:	ef 2e       	mov	r14, r31
    17fc:	e2 0e       	add	r14, r18
    17fe:	e6 0e       	add	r14, r22
    1800:	f7 2e       	mov	r15, r23
    1802:	f1 1c       	adc	r15, r1
    1804:	24 e0       	ldi	r18, 0x04	; 4
    1806:	e2 0e       	add	r14, r18
    1808:	f1 1c       	adc	r15, r1
    180a:	8c 01       	movw	r16, r24
    180c:	03 5f       	subi	r16, 0xF3	; 243
    180e:	1f 4f       	sbci	r17, 0xFF	; 255
    1810:	9b 01       	movw	r18, r22
    1812:	2a 5f       	subi	r18, 0xFA	; 250
    1814:	3f 4f       	sbci	r19, 0xFF	; 255
    1816:	46 5f       	subi	r20, 0xF6	; 246
    1818:	44 0f       	add	r20, r20
    181a:	48 0f       	add	r20, r24
    181c:	59 2f       	mov	r21, r25
    181e:	51 1d       	adc	r21, r1
    1820:	6c 5f       	subi	r22, 0xFC	; 252
    1822:	7f 4f       	sbci	r23, 0xFF	; 255
    1824:	cc 24       	eor	r12, r12
    1826:	c3 94       	inc	r12
    1828:	04 96       	adiw	r24, 0x04	; 4
    182a:	0e 94 fc 15 	call	0x2bf8	; 0x2bf8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>
    182e:	21 96       	adiw	r28, 0x01	; 1
    1830:	c8 30       	cpi	r28, 0x08	; 8
    1832:	d1 05       	cpc	r29, r1
    1834:	59 f6       	brne	.-106    	; 0x17cc <filled_triangles()+0x18>
    1836:	98 95       	break
    1838:	10 e0       	ldi	r17, 0x00	; 0
    183a:	00 e0       	ldi	r16, 0x00	; 0
    183c:	d0 2f       	mov	r29, r16
    183e:	d3 70       	andi	r29, 0x03	; 3
    1840:	d2 95       	swap	r29
    1842:	dd 0f       	add	r29, r29
    1844:	d0 7e       	andi	r29, 0xE0	; 224
    1846:	b8 01       	movw	r22, r16
    1848:	75 95       	asr	r23
    184a:	67 95       	ror	r22
    184c:	75 95       	asr	r23
    184e:	67 95       	ror	r22
    1850:	c6 2f       	mov	r28, r22
    1852:	c2 95       	swap	r28
    1854:	cc 0f       	add	r28, r28
    1856:	c0 7e       	andi	r28, 0xE0	; 224
    1858:	64 e0       	ldi	r22, 0x04	; 4
    185a:	6c 0f       	add	r22, r28
    185c:	84 e0       	ldi	r24, 0x04	; 4
    185e:	8d 0f       	add	r24, r29
    1860:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1864:	88 23       	and	r24, r24
    1866:	e1 f0       	breq	.+56     	; 0x18a0 <filled_triangles()+0xec>
    1868:	6c 2f       	mov	r22, r28
    186a:	8d 2f       	mov	r24, r29
    186c:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1870:	81 11       	cpse	r24, r1
    1872:	16 c0       	rjmp	.+44     	; 0x18a0 <filled_triangles()+0xec>
    1874:	6f e0       	ldi	r22, 0x0F	; 15
    1876:	6c 0f       	add	r22, r28
    1878:	8f e0       	ldi	r24, 0x0F	; 15
    187a:	8d 0f       	add	r24, r29
    187c:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1880:	81 30       	cpi	r24, 0x01	; 1
    1882:	71 f4       	brne	.+28     	; 0x18a0 <filled_triangles()+0xec>
    1884:	0f 5f       	subi	r16, 0xFF	; 255
    1886:	1f 4f       	sbci	r17, 0xFF	; 255
    1888:	08 30       	cpi	r16, 0x08	; 8
    188a:	11 05       	cpc	r17, r1
    188c:	b9 f6       	brne	.-82     	; 0x183c <filled_triangles()+0x88>
    188e:	81 e0       	ldi	r24, 0x01	; 1
    1890:	df 91       	pop	r29
    1892:	cf 91       	pop	r28
    1894:	1f 91       	pop	r17
    1896:	0f 91       	pop	r16
    1898:	ff 90       	pop	r15
    189a:	ef 90       	pop	r14
    189c:	cf 90       	pop	r12
    189e:	08 95       	ret
    18a0:	80 e0       	ldi	r24, 0x00	; 0
    18a2:	df 91       	pop	r29
    18a4:	cf 91       	pop	r28
    18a6:	1f 91       	pop	r17
    18a8:	0f 91       	pop	r16
    18aa:	ff 90       	pop	r15
    18ac:	ef 90       	pop	r14
    18ae:	cf 90       	pop	r12
    18b0:	08 95       	ret

000018b2 <outline_circles()>:
    18b2:	ef 92       	push	r14
    18b4:	ff 92       	push	r15
    18b6:	0f 93       	push	r16
    18b8:	1f 93       	push	r17
    18ba:	cf 93       	push	r28
    18bc:	df 93       	push	r29
    18be:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    18c2:	98 95       	break
    18c4:	15 e0       	ldi	r17, 0x05	; 5
    18c6:	d0 e0       	ldi	r29, 0x00	; 0
    18c8:	c0 e0       	ldi	r28, 0x00	; 0
    18ca:	be 01       	movw	r22, r28
    18cc:	75 95       	asr	r23
    18ce:	67 95       	ror	r22
    18d0:	75 95       	asr	r23
    18d2:	67 95       	ror	r22
    18d4:	66 0f       	add	r22, r22
    18d6:	77 1f       	adc	r23, r23
    18d8:	62 95       	swap	r22
    18da:	72 95       	swap	r23
    18dc:	70 7f       	andi	r23, 0xF0	; 240
    18de:	76 27       	eor	r23, r22
    18e0:	60 7f       	andi	r22, 0xF0	; 240
    18e2:	76 27       	eor	r23, r22
    18e4:	61 5f       	subi	r22, 0xF1	; 241
    18e6:	7f 4f       	sbci	r23, 0xFF	; 255
    18e8:	8c 2f       	mov	r24, r28
    18ea:	83 70       	andi	r24, 0x03	; 3
    18ec:	20 e2       	ldi	r18, 0x20	; 32
    18ee:	82 9f       	mul	r24, r18
    18f0:	c0 01       	movw	r24, r0
    18f2:	11 24       	eor	r1, r1
    18f4:	21 e0       	ldi	r18, 0x01	; 1
    18f6:	41 2f       	mov	r20, r17
    18f8:	0f 96       	adiw	r24, 0x0f	; 15
    18fa:	0e 94 fd 0f 	call	0x1ffa	; 0x1ffa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
    18fe:	21 96       	adiw	r28, 0x01	; 1
    1900:	1f 5f       	subi	r17, 0xFF	; 255
    1902:	c8 30       	cpi	r28, 0x08	; 8
    1904:	d1 05       	cpc	r29, r1
    1906:	09 f7       	brne	.-62     	; 0x18ca <outline_circles()+0x18>
    1908:	98 95       	break
    190a:	2a e0       	ldi	r18, 0x0A	; 10
    190c:	f2 2e       	mov	r15, r18
    190e:	10 e0       	ldi	r17, 0x00	; 0
    1910:	00 e0       	ldi	r16, 0x00	; 0
    1912:	d0 2f       	mov	r29, r16
    1914:	d3 70       	andi	r29, 0x03	; 3
    1916:	d2 95       	swap	r29
    1918:	dd 0f       	add	r29, r29
    191a:	d0 7e       	andi	r29, 0xE0	; 224
    191c:	b8 01       	movw	r22, r16
    191e:	75 95       	asr	r23
    1920:	67 95       	ror	r22
    1922:	75 95       	asr	r23
    1924:	67 95       	ror	r22
    1926:	c6 2f       	mov	r28, r22
    1928:	c2 95       	swap	r28
    192a:	cc 0f       	add	r28, r28
    192c:	c0 7e       	andi	r28, 0xE0	; 224
    192e:	9f e0       	ldi	r25, 0x0F	; 15
    1930:	e9 2e       	mov	r14, r25
    1932:	ed 0e       	add	r14, r29
    1934:	6c 2f       	mov	r22, r28
    1936:	6f 0d       	add	r22, r15
    1938:	8e 2d       	mov	r24, r14
    193a:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    193e:	88 23       	and	r24, r24
    1940:	d9 f0       	breq	.+54     	; 0x1978 <outline_circles()+0xc6>
    1942:	6c 2f       	mov	r22, r28
    1944:	8d 2f       	mov	r24, r29
    1946:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    194a:	81 11       	cpse	r24, r1
    194c:	15 c0       	rjmp	.+42     	; 0x1978 <outline_circles()+0xc6>
    194e:	6f e0       	ldi	r22, 0x0F	; 15
    1950:	6c 0f       	add	r22, r28
    1952:	8e 2d       	mov	r24, r14
    1954:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1958:	81 11       	cpse	r24, r1
    195a:	0e c0       	rjmp	.+28     	; 0x1978 <outline_circles()+0xc6>
    195c:	0f 5f       	subi	r16, 0xFF	; 255
    195e:	1f 4f       	sbci	r17, 0xFF	; 255
    1960:	fa 94       	dec	r15
    1962:	08 30       	cpi	r16, 0x08	; 8
    1964:	11 05       	cpc	r17, r1
    1966:	a9 f6       	brne	.-86     	; 0x1912 <outline_circles()+0x60>
    1968:	81 e0       	ldi	r24, 0x01	; 1
    196a:	df 91       	pop	r29
    196c:	cf 91       	pop	r28
    196e:	1f 91       	pop	r17
    1970:	0f 91       	pop	r16
    1972:	ff 90       	pop	r15
    1974:	ef 90       	pop	r14
    1976:	08 95       	ret
    1978:	80 e0       	ldi	r24, 0x00	; 0
    197a:	df 91       	pop	r29
    197c:	cf 91       	pop	r28
    197e:	1f 91       	pop	r17
    1980:	0f 91       	pop	r16
    1982:	ff 90       	pop	r15
    1984:	ef 90       	pop	r14
    1986:	08 95       	ret

00001988 <filled_circles()>:
    1988:	ef 92       	push	r14
    198a:	ff 92       	push	r15
    198c:	0f 93       	push	r16
    198e:	1f 93       	push	r17
    1990:	cf 93       	push	r28
    1992:	df 93       	push	r29
    1994:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1998:	98 95       	break
    199a:	15 e0       	ldi	r17, 0x05	; 5
    199c:	d0 e0       	ldi	r29, 0x00	; 0
    199e:	c0 e0       	ldi	r28, 0x00	; 0
    19a0:	be 01       	movw	r22, r28
    19a2:	75 95       	asr	r23
    19a4:	67 95       	ror	r22
    19a6:	75 95       	asr	r23
    19a8:	67 95       	ror	r22
    19aa:	66 0f       	add	r22, r22
    19ac:	77 1f       	adc	r23, r23
    19ae:	62 95       	swap	r22
    19b0:	72 95       	swap	r23
    19b2:	70 7f       	andi	r23, 0xF0	; 240
    19b4:	76 27       	eor	r23, r22
    19b6:	60 7f       	andi	r22, 0xF0	; 240
    19b8:	76 27       	eor	r23, r22
    19ba:	61 5f       	subi	r22, 0xF1	; 241
    19bc:	7f 4f       	sbci	r23, 0xFF	; 255
    19be:	8c 2f       	mov	r24, r28
    19c0:	83 70       	andi	r24, 0x03	; 3
    19c2:	20 e2       	ldi	r18, 0x20	; 32
    19c4:	82 9f       	mul	r24, r18
    19c6:	c0 01       	movw	r24, r0
    19c8:	11 24       	eor	r1, r1
    19ca:	21 e0       	ldi	r18, 0x01	; 1
    19cc:	41 2f       	mov	r20, r17
    19ce:	0f 96       	adiw	r24, 0x0f	; 15
    19d0:	0e 94 65 14 	call	0x28ca	; 0x28ca <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    19d4:	21 96       	adiw	r28, 0x01	; 1
    19d6:	1f 5f       	subi	r17, 0xFF	; 255
    19d8:	c8 30       	cpi	r28, 0x08	; 8
    19da:	d1 05       	cpc	r29, r1
    19dc:	09 f7       	brne	.-62     	; 0x19a0 <filled_circles()+0x18>
    19de:	98 95       	break
    19e0:	2a e0       	ldi	r18, 0x0A	; 10
    19e2:	f2 2e       	mov	r15, r18
    19e4:	10 e0       	ldi	r17, 0x00	; 0
    19e6:	00 e0       	ldi	r16, 0x00	; 0
    19e8:	d0 2f       	mov	r29, r16
    19ea:	d3 70       	andi	r29, 0x03	; 3
    19ec:	d2 95       	swap	r29
    19ee:	dd 0f       	add	r29, r29
    19f0:	d0 7e       	andi	r29, 0xE0	; 224
    19f2:	b8 01       	movw	r22, r16
    19f4:	75 95       	asr	r23
    19f6:	67 95       	ror	r22
    19f8:	75 95       	asr	r23
    19fa:	67 95       	ror	r22
    19fc:	c6 2f       	mov	r28, r22
    19fe:	c2 95       	swap	r28
    1a00:	cc 0f       	add	r28, r28
    1a02:	c0 7e       	andi	r28, 0xE0	; 224
    1a04:	9f e0       	ldi	r25, 0x0F	; 15
    1a06:	e9 2e       	mov	r14, r25
    1a08:	ed 0e       	add	r14, r29
    1a0a:	6c 2f       	mov	r22, r28
    1a0c:	6f 0d       	add	r22, r15
    1a0e:	8e 2d       	mov	r24, r14
    1a10:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a14:	88 23       	and	r24, r24
    1a16:	d9 f0       	breq	.+54     	; 0x1a4e <filled_circles()+0xc6>
    1a18:	6c 2f       	mov	r22, r28
    1a1a:	8d 2f       	mov	r24, r29
    1a1c:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a20:	81 11       	cpse	r24, r1
    1a22:	15 c0       	rjmp	.+42     	; 0x1a4e <filled_circles()+0xc6>
    1a24:	6f e0       	ldi	r22, 0x0F	; 15
    1a26:	6c 0f       	add	r22, r28
    1a28:	8e 2d       	mov	r24, r14
    1a2a:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a2e:	81 30       	cpi	r24, 0x01	; 1
    1a30:	71 f4       	brne	.+28     	; 0x1a4e <filled_circles()+0xc6>
    1a32:	0f 5f       	subi	r16, 0xFF	; 255
    1a34:	1f 4f       	sbci	r17, 0xFF	; 255
    1a36:	fa 94       	dec	r15
    1a38:	08 30       	cpi	r16, 0x08	; 8
    1a3a:	11 05       	cpc	r17, r1
    1a3c:	a9 f6       	brne	.-86     	; 0x19e8 <filled_circles()+0x60>
    1a3e:	81 e0       	ldi	r24, 0x01	; 1
    1a40:	df 91       	pop	r29
    1a42:	cf 91       	pop	r28
    1a44:	1f 91       	pop	r17
    1a46:	0f 91       	pop	r16
    1a48:	ff 90       	pop	r15
    1a4a:	ef 90       	pop	r14
    1a4c:	08 95       	ret
    1a4e:	80 e0       	ldi	r24, 0x00	; 0
    1a50:	df 91       	pop	r29
    1a52:	cf 91       	pop	r28
    1a54:	1f 91       	pop	r17
    1a56:	0f 91       	pop	r16
    1a58:	ff 90       	pop	r15
    1a5a:	ef 90       	pop	r14
    1a5c:	08 95       	ret

00001a5e <outline_rounded_rectangles()>:
    1a5e:	ef 92       	push	r14
    1a60:	ff 92       	push	r15
    1a62:	0f 93       	push	r16
    1a64:	1f 93       	push	r17
    1a66:	cf 93       	push	r28
    1a68:	df 93       	push	r29
    1a6a:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1a6e:	98 95       	break
    1a70:	d0 e0       	ldi	r29, 0x00	; 0
    1a72:	c0 e0       	ldi	r28, 0x00	; 0
    1a74:	8c 2f       	mov	r24, r28
    1a76:	83 70       	andi	r24, 0x03	; 3
    1a78:	be 01       	movw	r22, r28
    1a7a:	75 95       	asr	r23
    1a7c:	67 95       	ror	r22
    1a7e:	75 95       	asr	r23
    1a80:	67 95       	ror	r22
    1a82:	03 e0       	ldi	r16, 0x03	; 3
    1a84:	08 0f       	add	r16, r24
    1a86:	26 2f       	mov	r18, r22
    1a88:	22 0f       	add	r18, r18
    1a8a:	22 0f       	add	r18, r18
    1a8c:	2d 5e       	subi	r18, 0xED	; 237
    1a8e:	4a e0       	ldi	r20, 0x0A	; 10
    1a90:	48 0f       	add	r20, r24
    1a92:	44 0f       	add	r20, r20
    1a94:	66 0f       	add	r22, r22
    1a96:	77 1f       	adc	r23, r23
    1a98:	62 95       	swap	r22
    1a9a:	72 95       	swap	r23
    1a9c:	70 7f       	andi	r23, 0xF0	; 240
    1a9e:	76 27       	eor	r23, r22
    1aa0:	60 7f       	andi	r22, 0xF0	; 240
    1aa2:	76 27       	eor	r23, r22
    1aa4:	6c 5f       	subi	r22, 0xFC	; 252
    1aa6:	7f 4f       	sbci	r23, 0xFF	; 255
    1aa8:	30 e2       	ldi	r19, 0x20	; 32
    1aaa:	83 9f       	mul	r24, r19
    1aac:	c0 01       	movw	r24, r0
    1aae:	11 24       	eor	r1, r1
    1ab0:	ee 24       	eor	r14, r14
    1ab2:	e3 94       	inc	r14
    1ab4:	03 96       	adiw	r24, 0x03	; 3
    1ab6:	0e 94 f3 14 	call	0x29e6	; 0x29e6 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1aba:	21 96       	adiw	r28, 0x01	; 1
    1abc:	c8 30       	cpi	r28, 0x08	; 8
    1abe:	d1 05       	cpc	r29, r1
    1ac0:	c9 f6       	brne	.-78     	; 0x1a74 <outline_rounded_rectangles()+0x16>
    1ac2:	98 95       	break
    1ac4:	10 e0       	ldi	r17, 0x00	; 0
    1ac6:	00 e0       	ldi	r16, 0x00	; 0
    1ac8:	d0 2f       	mov	r29, r16
    1aca:	d3 70       	andi	r29, 0x03	; 3
    1acc:	d2 95       	swap	r29
    1ace:	dd 0f       	add	r29, r29
    1ad0:	d0 7e       	andi	r29, 0xE0	; 224
    1ad2:	b8 01       	movw	r22, r16
    1ad4:	75 95       	asr	r23
    1ad6:	67 95       	ror	r22
    1ad8:	75 95       	asr	r23
    1ada:	67 95       	ror	r22
    1adc:	c6 2f       	mov	r28, r22
    1ade:	c2 95       	swap	r28
    1ae0:	cc 0f       	add	r28, r28
    1ae2:	c0 7e       	andi	r28, 0xE0	; 224
    1ae4:	9f e0       	ldi	r25, 0x0F	; 15
    1ae6:	f9 2e       	mov	r15, r25
    1ae8:	fd 0e       	add	r15, r29
    1aea:	64 e0       	ldi	r22, 0x04	; 4
    1aec:	6c 0f       	add	r22, r28
    1aee:	8f 2d       	mov	r24, r15
    1af0:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1af4:	88 23       	and	r24, r24
    1af6:	d1 f0       	breq	.+52     	; 0x1b2c <outline_rounded_rectangles()+0xce>
    1af8:	6c 2f       	mov	r22, r28
    1afa:	8d 2f       	mov	r24, r29
    1afc:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b00:	81 11       	cpse	r24, r1
    1b02:	14 c0       	rjmp	.+40     	; 0x1b2c <outline_rounded_rectangles()+0xce>
    1b04:	6f e0       	ldi	r22, 0x0F	; 15
    1b06:	6c 0f       	add	r22, r28
    1b08:	8f 2d       	mov	r24, r15
    1b0a:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b0e:	81 11       	cpse	r24, r1
    1b10:	0d c0       	rjmp	.+26     	; 0x1b2c <outline_rounded_rectangles()+0xce>
    1b12:	0f 5f       	subi	r16, 0xFF	; 255
    1b14:	1f 4f       	sbci	r17, 0xFF	; 255
    1b16:	08 30       	cpi	r16, 0x08	; 8
    1b18:	11 05       	cpc	r17, r1
    1b1a:	b1 f6       	brne	.-84     	; 0x1ac8 <outline_rounded_rectangles()+0x6a>
    1b1c:	81 e0       	ldi	r24, 0x01	; 1
    1b1e:	df 91       	pop	r29
    1b20:	cf 91       	pop	r28
    1b22:	1f 91       	pop	r17
    1b24:	0f 91       	pop	r16
    1b26:	ff 90       	pop	r15
    1b28:	ef 90       	pop	r14
    1b2a:	08 95       	ret
    1b2c:	80 e0       	ldi	r24, 0x00	; 0
    1b2e:	df 91       	pop	r29
    1b30:	cf 91       	pop	r28
    1b32:	1f 91       	pop	r17
    1b34:	0f 91       	pop	r16
    1b36:	ff 90       	pop	r15
    1b38:	ef 90       	pop	r14
    1b3a:	08 95       	ret

00001b3c <filled_rounded_rectangles()>:
    1b3c:	ef 92       	push	r14
    1b3e:	ff 92       	push	r15
    1b40:	0f 93       	push	r16
    1b42:	1f 93       	push	r17
    1b44:	cf 93       	push	r28
    1b46:	df 93       	push	r29
    1b48:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1b4c:	98 95       	break
    1b4e:	d0 e0       	ldi	r29, 0x00	; 0
    1b50:	c0 e0       	ldi	r28, 0x00	; 0
    1b52:	8c 2f       	mov	r24, r28
    1b54:	83 70       	andi	r24, 0x03	; 3
    1b56:	be 01       	movw	r22, r28
    1b58:	75 95       	asr	r23
    1b5a:	67 95       	ror	r22
    1b5c:	75 95       	asr	r23
    1b5e:	67 95       	ror	r22
    1b60:	03 e0       	ldi	r16, 0x03	; 3
    1b62:	08 0f       	add	r16, r24
    1b64:	26 2f       	mov	r18, r22
    1b66:	22 0f       	add	r18, r18
    1b68:	22 0f       	add	r18, r18
    1b6a:	2d 5e       	subi	r18, 0xED	; 237
    1b6c:	4a e0       	ldi	r20, 0x0A	; 10
    1b6e:	48 0f       	add	r20, r24
    1b70:	44 0f       	add	r20, r20
    1b72:	66 0f       	add	r22, r22
    1b74:	77 1f       	adc	r23, r23
    1b76:	62 95       	swap	r22
    1b78:	72 95       	swap	r23
    1b7a:	70 7f       	andi	r23, 0xF0	; 240
    1b7c:	76 27       	eor	r23, r22
    1b7e:	60 7f       	andi	r22, 0xF0	; 240
    1b80:	76 27       	eor	r23, r22
    1b82:	6c 5f       	subi	r22, 0xFC	; 252
    1b84:	7f 4f       	sbci	r23, 0xFF	; 255
    1b86:	30 e2       	ldi	r19, 0x20	; 32
    1b88:	83 9f       	mul	r24, r19
    1b8a:	c0 01       	movw	r24, r0
    1b8c:	11 24       	eor	r1, r1
    1b8e:	ee 24       	eor	r14, r14
    1b90:	e3 94       	inc	r14
    1b92:	03 96       	adiw	r24, 0x03	; 3
    1b94:	0e 94 6c 15 	call	0x2ad8	; 0x2ad8 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1b98:	21 96       	adiw	r28, 0x01	; 1
    1b9a:	c8 30       	cpi	r28, 0x08	; 8
    1b9c:	d1 05       	cpc	r29, r1
    1b9e:	c9 f6       	brne	.-78     	; 0x1b52 <filled_rounded_rectangles()+0x16>
    1ba0:	98 95       	break
    1ba2:	10 e0       	ldi	r17, 0x00	; 0
    1ba4:	00 e0       	ldi	r16, 0x00	; 0
    1ba6:	d0 2f       	mov	r29, r16
    1ba8:	d3 70       	andi	r29, 0x03	; 3
    1baa:	d2 95       	swap	r29
    1bac:	dd 0f       	add	r29, r29
    1bae:	d0 7e       	andi	r29, 0xE0	; 224
    1bb0:	b8 01       	movw	r22, r16
    1bb2:	75 95       	asr	r23
    1bb4:	67 95       	ror	r22
    1bb6:	75 95       	asr	r23
    1bb8:	67 95       	ror	r22
    1bba:	c6 2f       	mov	r28, r22
    1bbc:	c2 95       	swap	r28
    1bbe:	cc 0f       	add	r28, r28
    1bc0:	c0 7e       	andi	r28, 0xE0	; 224
    1bc2:	9f e0       	ldi	r25, 0x0F	; 15
    1bc4:	f9 2e       	mov	r15, r25
    1bc6:	fd 0e       	add	r15, r29
    1bc8:	64 e0       	ldi	r22, 0x04	; 4
    1bca:	6c 0f       	add	r22, r28
    1bcc:	8f 2d       	mov	r24, r15
    1bce:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1bd2:	88 23       	and	r24, r24
    1bd4:	d1 f0       	breq	.+52     	; 0x1c0a <filled_rounded_rectangles()+0xce>
    1bd6:	6c 2f       	mov	r22, r28
    1bd8:	8d 2f       	mov	r24, r29
    1bda:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1bde:	81 11       	cpse	r24, r1
    1be0:	14 c0       	rjmp	.+40     	; 0x1c0a <filled_rounded_rectangles()+0xce>
    1be2:	6f e0       	ldi	r22, 0x0F	; 15
    1be4:	6c 0f       	add	r22, r28
    1be6:	8f 2d       	mov	r24, r15
    1be8:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1bec:	81 30       	cpi	r24, 0x01	; 1
    1bee:	69 f4       	brne	.+26     	; 0x1c0a <filled_rounded_rectangles()+0xce>
    1bf0:	0f 5f       	subi	r16, 0xFF	; 255
    1bf2:	1f 4f       	sbci	r17, 0xFF	; 255
    1bf4:	08 30       	cpi	r16, 0x08	; 8
    1bf6:	11 05       	cpc	r17, r1
    1bf8:	b1 f6       	brne	.-84     	; 0x1ba6 <filled_rounded_rectangles()+0x6a>
    1bfa:	81 e0       	ldi	r24, 0x01	; 1
    1bfc:	df 91       	pop	r29
    1bfe:	cf 91       	pop	r28
    1c00:	1f 91       	pop	r17
    1c02:	0f 91       	pop	r16
    1c04:	ff 90       	pop	r15
    1c06:	ef 90       	pop	r14
    1c08:	08 95       	ret
    1c0a:	80 e0       	ldi	r24, 0x00	; 0
    1c0c:	df 91       	pop	r29
    1c0e:	cf 91       	pop	r28
    1c10:	1f 91       	pop	r17
    1c12:	0f 91       	pop	r16
    1c14:	ff 90       	pop	r15
    1c16:	ef 90       	pop	r14
    1c18:	08 95       	ret

00001c1a <outline_rectangles()>:
    1c1a:	ff 92       	push	r15
    1c1c:	0f 93       	push	r16
    1c1e:	1f 93       	push	r17
    1c20:	cf 93       	push	r28
    1c22:	df 93       	push	r29
    1c24:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1c28:	98 95       	break
    1c2a:	d0 e0       	ldi	r29, 0x00	; 0
    1c2c:	c0 e0       	ldi	r28, 0x00	; 0
    1c2e:	8c 2f       	mov	r24, r28
    1c30:	83 70       	andi	r24, 0x03	; 3
    1c32:	be 01       	movw	r22, r28
    1c34:	75 95       	asr	r23
    1c36:	67 95       	ror	r22
    1c38:	75 95       	asr	r23
    1c3a:	67 95       	ror	r22
    1c3c:	26 2f       	mov	r18, r22
    1c3e:	22 0f       	add	r18, r18
    1c40:	22 0f       	add	r18, r18
    1c42:	2d 5e       	subi	r18, 0xED	; 237
    1c44:	4a e0       	ldi	r20, 0x0A	; 10
    1c46:	48 0f       	add	r20, r24
    1c48:	44 0f       	add	r20, r20
    1c4a:	66 0f       	add	r22, r22
    1c4c:	77 1f       	adc	r23, r23
    1c4e:	62 95       	swap	r22
    1c50:	72 95       	swap	r23
    1c52:	70 7f       	andi	r23, 0xF0	; 240
    1c54:	76 27       	eor	r23, r22
    1c56:	60 7f       	andi	r22, 0xF0	; 240
    1c58:	76 27       	eor	r23, r22
    1c5a:	6c 5f       	subi	r22, 0xFC	; 252
    1c5c:	7f 4f       	sbci	r23, 0xFF	; 255
    1c5e:	30 e2       	ldi	r19, 0x20	; 32
    1c60:	83 9f       	mul	r24, r19
    1c62:	c0 01       	movw	r24, r0
    1c64:	11 24       	eor	r1, r1
    1c66:	01 e0       	ldi	r16, 0x01	; 1
    1c68:	03 96       	adiw	r24, 0x03	; 3
    1c6a:	0e 94 88 14 	call	0x2910	; 0x2910 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
    1c6e:	21 96       	adiw	r28, 0x01	; 1
    1c70:	c8 30       	cpi	r28, 0x08	; 8
    1c72:	d1 05       	cpc	r29, r1
    1c74:	e1 f6       	brne	.-72     	; 0x1c2e <outline_rectangles()+0x14>
    1c76:	98 95       	break
    1c78:	10 e0       	ldi	r17, 0x00	; 0
    1c7a:	00 e0       	ldi	r16, 0x00	; 0
    1c7c:	d0 2f       	mov	r29, r16
    1c7e:	d3 70       	andi	r29, 0x03	; 3
    1c80:	d2 95       	swap	r29
    1c82:	dd 0f       	add	r29, r29
    1c84:	d0 7e       	andi	r29, 0xE0	; 224
    1c86:	b8 01       	movw	r22, r16
    1c88:	75 95       	asr	r23
    1c8a:	67 95       	ror	r22
    1c8c:	75 95       	asr	r23
    1c8e:	67 95       	ror	r22
    1c90:	c6 2f       	mov	r28, r22
    1c92:	c2 95       	swap	r28
    1c94:	cc 0f       	add	r28, r28
    1c96:	c0 7e       	andi	r28, 0xE0	; 224
    1c98:	9f e0       	ldi	r25, 0x0F	; 15
    1c9a:	f9 2e       	mov	r15, r25
    1c9c:	fd 0e       	add	r15, r29
    1c9e:	64 e0       	ldi	r22, 0x04	; 4
    1ca0:	6c 0f       	add	r22, r28
    1ca2:	8f 2d       	mov	r24, r15
    1ca4:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1ca8:	88 23       	and	r24, r24
    1caa:	c9 f0       	breq	.+50     	; 0x1cde <outline_rectangles()+0xc4>
    1cac:	6c 2f       	mov	r22, r28
    1cae:	8d 2f       	mov	r24, r29
    1cb0:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1cb4:	81 11       	cpse	r24, r1
    1cb6:	13 c0       	rjmp	.+38     	; 0x1cde <outline_rectangles()+0xc4>
    1cb8:	6f e0       	ldi	r22, 0x0F	; 15
    1cba:	6c 0f       	add	r22, r28
    1cbc:	8f 2d       	mov	r24, r15
    1cbe:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1cc2:	81 11       	cpse	r24, r1
    1cc4:	0c c0       	rjmp	.+24     	; 0x1cde <outline_rectangles()+0xc4>
    1cc6:	0f 5f       	subi	r16, 0xFF	; 255
    1cc8:	1f 4f       	sbci	r17, 0xFF	; 255
    1cca:	08 30       	cpi	r16, 0x08	; 8
    1ccc:	11 05       	cpc	r17, r1
    1cce:	b1 f6       	brne	.-84     	; 0x1c7c <outline_rectangles()+0x62>
    1cd0:	81 e0       	ldi	r24, 0x01	; 1
    1cd2:	df 91       	pop	r29
    1cd4:	cf 91       	pop	r28
    1cd6:	1f 91       	pop	r17
    1cd8:	0f 91       	pop	r16
    1cda:	ff 90       	pop	r15
    1cdc:	08 95       	ret
    1cde:	80 e0       	ldi	r24, 0x00	; 0
    1ce0:	df 91       	pop	r29
    1ce2:	cf 91       	pop	r28
    1ce4:	1f 91       	pop	r17
    1ce6:	0f 91       	pop	r16
    1ce8:	ff 90       	pop	r15
    1cea:	08 95       	ret

00001cec <filled_rectangles()>:
    1cec:	ff 92       	push	r15
    1cee:	0f 93       	push	r16
    1cf0:	1f 93       	push	r17
    1cf2:	cf 93       	push	r28
    1cf4:	df 93       	push	r29
    1cf6:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1cfa:	98 95       	break
    1cfc:	d0 e0       	ldi	r29, 0x00	; 0
    1cfe:	c0 e0       	ldi	r28, 0x00	; 0
    1d00:	8c 2f       	mov	r24, r28
    1d02:	83 70       	andi	r24, 0x03	; 3
    1d04:	be 01       	movw	r22, r28
    1d06:	75 95       	asr	r23
    1d08:	67 95       	ror	r22
    1d0a:	75 95       	asr	r23
    1d0c:	67 95       	ror	r22
    1d0e:	26 2f       	mov	r18, r22
    1d10:	22 0f       	add	r18, r18
    1d12:	22 0f       	add	r18, r18
    1d14:	2d 5e       	subi	r18, 0xED	; 237
    1d16:	4a e0       	ldi	r20, 0x0A	; 10
    1d18:	48 0f       	add	r20, r24
    1d1a:	44 0f       	add	r20, r20
    1d1c:	66 0f       	add	r22, r22
    1d1e:	77 1f       	adc	r23, r23
    1d20:	62 95       	swap	r22
    1d22:	72 95       	swap	r23
    1d24:	70 7f       	andi	r23, 0xF0	; 240
    1d26:	76 27       	eor	r23, r22
    1d28:	60 7f       	andi	r22, 0xF0	; 240
    1d2a:	76 27       	eor	r23, r22
    1d2c:	6c 5f       	subi	r22, 0xFC	; 252
    1d2e:	7f 4f       	sbci	r23, 0xFF	; 255
    1d30:	30 e2       	ldi	r19, 0x20	; 32
    1d32:	83 9f       	mul	r24, r19
    1d34:	c0 01       	movw	r24, r0
    1d36:	11 24       	eor	r1, r1
    1d38:	01 e0       	ldi	r16, 0x01	; 1
    1d3a:	03 96       	adiw	r24, 0x03	; 3
    1d3c:	0e 94 c3 14 	call	0x2986	; 0x2986 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1d40:	21 96       	adiw	r28, 0x01	; 1
    1d42:	c8 30       	cpi	r28, 0x08	; 8
    1d44:	d1 05       	cpc	r29, r1
    1d46:	e1 f6       	brne	.-72     	; 0x1d00 <filled_rectangles()+0x14>
    1d48:	98 95       	break
    1d4a:	10 e0       	ldi	r17, 0x00	; 0
    1d4c:	00 e0       	ldi	r16, 0x00	; 0
    1d4e:	d0 2f       	mov	r29, r16
    1d50:	d3 70       	andi	r29, 0x03	; 3
    1d52:	d2 95       	swap	r29
    1d54:	dd 0f       	add	r29, r29
    1d56:	d0 7e       	andi	r29, 0xE0	; 224
    1d58:	b8 01       	movw	r22, r16
    1d5a:	75 95       	asr	r23
    1d5c:	67 95       	ror	r22
    1d5e:	75 95       	asr	r23
    1d60:	67 95       	ror	r22
    1d62:	c6 2f       	mov	r28, r22
    1d64:	c2 95       	swap	r28
    1d66:	cc 0f       	add	r28, r28
    1d68:	c0 7e       	andi	r28, 0xE0	; 224
    1d6a:	9f e0       	ldi	r25, 0x0F	; 15
    1d6c:	f9 2e       	mov	r15, r25
    1d6e:	fd 0e       	add	r15, r29
    1d70:	64 e0       	ldi	r22, 0x04	; 4
    1d72:	6c 0f       	add	r22, r28
    1d74:	8f 2d       	mov	r24, r15
    1d76:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1d7a:	88 23       	and	r24, r24
    1d7c:	c9 f0       	breq	.+50     	; 0x1db0 <filled_rectangles()+0xc4>
    1d7e:	6c 2f       	mov	r22, r28
    1d80:	8d 2f       	mov	r24, r29
    1d82:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1d86:	81 11       	cpse	r24, r1
    1d88:	13 c0       	rjmp	.+38     	; 0x1db0 <filled_rectangles()+0xc4>
    1d8a:	6f e0       	ldi	r22, 0x0F	; 15
    1d8c:	6c 0f       	add	r22, r28
    1d8e:	8f 2d       	mov	r24, r15
    1d90:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1d94:	81 30       	cpi	r24, 0x01	; 1
    1d96:	61 f4       	brne	.+24     	; 0x1db0 <filled_rectangles()+0xc4>
    1d98:	0f 5f       	subi	r16, 0xFF	; 255
    1d9a:	1f 4f       	sbci	r17, 0xFF	; 255
    1d9c:	08 30       	cpi	r16, 0x08	; 8
    1d9e:	11 05       	cpc	r17, r1
    1da0:	b1 f6       	brne	.-84     	; 0x1d4e <filled_rectangles()+0x62>
    1da2:	81 e0       	ldi	r24, 0x01	; 1
    1da4:	df 91       	pop	r29
    1da6:	cf 91       	pop	r28
    1da8:	1f 91       	pop	r17
    1daa:	0f 91       	pop	r16
    1dac:	ff 90       	pop	r15
    1dae:	08 95       	ret
    1db0:	80 e0       	ldi	r24, 0x00	; 0
    1db2:	df 91       	pop	r29
    1db4:	cf 91       	pop	r28
    1db6:	1f 91       	pop	r17
    1db8:	0f 91       	pop	r16
    1dba:	ff 90       	pop	r15
    1dbc:	08 95       	ret

00001dbe <lines()>:
    1dbe:	cf 92       	push	r12
    1dc0:	df 92       	push	r13
    1dc2:	ef 92       	push	r14
    1dc4:	ff 92       	push	r15
    1dc6:	0f 93       	push	r16
    1dc8:	1f 93       	push	r17
    1dca:	cf 93       	push	r28
    1dcc:	df 93       	push	r29
    1dce:	0e 94 cc 1a 	call	0x3598	; 0x3598 <Arduboy2::clear()>
    1dd2:	98 95       	break
    1dd4:	c4 e0       	ldi	r28, 0x04	; 4
    1dd6:	d0 e0       	ldi	r29, 0x00	; 0
    1dd8:	01 e0       	ldi	r16, 0x01	; 1
    1dda:	9e 01       	movw	r18, r28
    1ddc:	4c e1       	ldi	r20, 0x1C	; 28
    1dde:	50 e0       	ldi	r21, 0x00	; 0
    1de0:	be 01       	movw	r22, r28
    1de2:	83 e0       	ldi	r24, 0x03	; 3
    1de4:	90 e0       	ldi	r25, 0x00	; 0
    1de6:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1dea:	6e 01       	movw	r12, r28
    1dec:	8a e0       	ldi	r24, 0x0A	; 10
    1dee:	c8 0e       	add	r12, r24
    1df0:	d1 1c       	adc	r13, r1
    1df2:	7e 01       	movw	r14, r28
    1df4:	82 e0       	ldi	r24, 0x02	; 2
    1df6:	e8 1a       	sub	r14, r24
    1df8:	f1 08       	sbc	r15, r1
    1dfa:	96 01       	movw	r18, r12
    1dfc:	45 e2       	ldi	r20, 0x25	; 37
    1dfe:	50 e0       	ldi	r21, 0x00	; 0
    1e00:	b7 01       	movw	r22, r14
    1e02:	85 e2       	ldi	r24, 0x25	; 37
    1e04:	90 e0       	ldi	r25, 0x00	; 0
    1e06:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1e0a:	9e 01       	movw	r18, r28
    1e0c:	27 5f       	subi	r18, 0xF7	; 247
    1e0e:	3f 4f       	sbci	r19, 0xFF	; 255
    1e10:	4c e5       	ldi	r20, 0x5C	; 92
    1e12:	50 e0       	ldi	r21, 0x00	; 0
    1e14:	b7 01       	movw	r22, r14
    1e16:	83 e4       	ldi	r24, 0x43	; 67
    1e18:	90 e0       	ldi	r25, 0x00	; 0
    1e1a:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1e1e:	97 01       	movw	r18, r14
    1e20:	43 e6       	ldi	r20, 0x63	; 99
    1e22:	50 e0       	ldi	r21, 0x00	; 0
    1e24:	b6 01       	movw	r22, r12
    1e26:	88 e6       	ldi	r24, 0x68	; 104
    1e28:	90 e0       	ldi	r25, 0x00	; 0
    1e2a:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    1e2e:	60 96       	adiw	r28, 0x10	; 16
    1e30:	c4 34       	cpi	r28, 0x44	; 68
    1e32:	d1 05       	cpc	r29, r1
    1e34:	89 f6       	brne	.-94     	; 0x1dd8 <lines()+0x1a>
    1e36:	98 95       	break
    1e38:	c4 e0       	ldi	r28, 0x04	; 4
    1e3a:	1c ef       	ldi	r17, 0xFC	; 252
    1e3c:	1c 0f       	add	r17, r28
    1e3e:	6c 2f       	mov	r22, r28
    1e40:	80 e1       	ldi	r24, 0x10	; 16
    1e42:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e46:	88 23       	and	r24, r24
    1e48:	b1 f1       	breq	.+108    	; 0x1eb6 <lines()+0xf8>
    1e4a:	64 e0       	ldi	r22, 0x04	; 4
    1e4c:	6c 0f       	add	r22, r28
    1e4e:	85 e2       	ldi	r24, 0x25	; 37
    1e50:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e54:	88 23       	and	r24, r24
    1e56:	79 f1       	breq	.+94     	; 0x1eb6 <lines()+0xf8>
    1e58:	de ef       	ldi	r29, 0xFE	; 254
    1e5a:	dc 0f       	add	r29, r28
    1e5c:	6d 2f       	mov	r22, r29
    1e5e:	83 e4       	ldi	r24, 0x43	; 67
    1e60:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e64:	88 23       	and	r24, r24
    1e66:	39 f1       	breq	.+78     	; 0x1eb6 <lines()+0xf8>
    1e68:	69 e0       	ldi	r22, 0x09	; 9
    1e6a:	6c 0f       	add	r22, r28
    1e6c:	8c e5       	ldi	r24, 0x5C	; 92
    1e6e:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e72:	88 23       	and	r24, r24
    1e74:	01 f1       	breq	.+64     	; 0x1eb6 <lines()+0xf8>
    1e76:	6d 2f       	mov	r22, r29
    1e78:	83 e6       	ldi	r24, 0x63	; 99
    1e7a:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e7e:	88 23       	and	r24, r24
    1e80:	d1 f0       	breq	.+52     	; 0x1eb6 <lines()+0xf8>
    1e82:	6a e0       	ldi	r22, 0x0A	; 10
    1e84:	6c 0f       	add	r22, r28
    1e86:	88 e6       	ldi	r24, 0x68	; 104
    1e88:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e8c:	88 23       	and	r24, r24
    1e8e:	99 f0       	breq	.+38     	; 0x1eb6 <lines()+0xf8>
    1e90:	61 2f       	mov	r22, r17
    1e92:	80 e4       	ldi	r24, 0x40	; 64
    1e94:	0e 94 dc 0f 	call	0x1fb8	; 0x1fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1e98:	81 11       	cpse	r24, r1
    1e9a:	0d c0       	rjmp	.+26     	; 0x1eb6 <lines()+0xf8>
    1e9c:	c0 5f       	subi	r28, 0xF0	; 240
    1e9e:	c4 34       	cpi	r28, 0x44	; 68
    1ea0:	61 f6       	brne	.-104    	; 0x1e3a <lines()+0x7c>
    1ea2:	81 e0       	ldi	r24, 0x01	; 1
    1ea4:	df 91       	pop	r29
    1ea6:	cf 91       	pop	r28
    1ea8:	1f 91       	pop	r17
    1eaa:	0f 91       	pop	r16
    1eac:	ff 90       	pop	r15
    1eae:	ef 90       	pop	r14
    1eb0:	df 90       	pop	r13
    1eb2:	cf 90       	pop	r12
    1eb4:	08 95       	ret
    1eb6:	80 e0       	ldi	r24, 0x00	; 0
    1eb8:	f5 cf       	rjmp	.-22     	; 0x1ea4 <lines()+0xe6>

00001eba <Print::availableForWrite()>:
    1eba:	90 e0       	ldi	r25, 0x00	; 0
    1ebc:	80 e0       	ldi	r24, 0x00	; 0
    1ebe:	08 95       	ret

00001ec0 <Print::flush()>:
    1ec0:	08 95       	ret

00001ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>:
    1ec2:	90 e1       	ldi	r25, 0x10	; 16
    1ec4:	21 e0       	ldi	r18, 0x01	; 1
    1ec6:	61 fd       	sbrc	r22, 1
    1ec8:	24 e0       	ldi	r18, 0x04	; 4
    1eca:	60 fd       	sbrc	r22, 0
    1ecc:	22 0f       	add	r18, r18
    1ece:	62 fd       	sbrc	r22, 2
    1ed0:	22 95       	swap	r18
    1ed2:	68 7f       	andi	r22, 0xF8	; 248
    1ed4:	96 9f       	mul	r25, r22
    1ed6:	d0 01       	movw	r26, r0
    1ed8:	11 24       	eor	r1, r1
    1eda:	a8 0f       	add	r26, r24
    1edc:	a2 5c       	subi	r26, 0xC2	; 194
    1ede:	be 4f       	sbci	r27, 0xFE	; 254
    1ee0:	8c 91       	ld	r24, X
    1ee2:	40 ff       	sbrs	r20, 0
    1ee4:	03 c0       	rjmp	.+6      	; 0x1eec <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]+0x2a>
    1ee6:	82 2b       	or	r24, r18
    1ee8:	8c 93       	st	X, r24
    1eea:	08 95       	ret
    1eec:	20 95       	com	r18
    1eee:	82 23       	and	r24, r18
    1ef0:	8c 93       	st	X, r24
    1ef2:	08 95       	ret

00001ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>:
    1ef4:	48 0f       	add	r20, r24
    1ef6:	59 2f       	mov	r21, r25
    1ef8:	51 1d       	adc	r21, r1
    1efa:	14 16       	cp	r1, r20
    1efc:	15 06       	cpc	r1, r21
    1efe:	0c f0       	brlt	.+2      	; 0x1f02 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xe>
    1f00:	4e c0       	rjmp	.+156    	; 0x1f9e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1f02:	80 38       	cpi	r24, 0x80	; 128
    1f04:	91 05       	cpc	r25, r1
    1f06:	0c f0       	brlt	.+2      	; 0x1f0a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x16>
    1f08:	4a c0       	rjmp	.+148    	; 0x1f9e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1f0a:	97 ff       	sbrs	r25, 7
    1f0c:	02 c0       	rjmp	.+4      	; 0x1f12 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x1e>
    1f0e:	90 e0       	ldi	r25, 0x00	; 0
    1f10:	80 e0       	ldi	r24, 0x00	; 0
    1f12:	41 38       	cpi	r20, 0x81	; 129
    1f14:	51 05       	cpc	r21, r1
    1f16:	0c f0       	brlt	.+2      	; 0x1f1a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>
    1f18:	43 c0       	rjmp	.+134    	; 0x1fa0 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xac>
    1f1a:	48 1b       	sub	r20, r24
    1f1c:	fb 01       	movw	r30, r22
    1f1e:	77 fd       	sbrc	r23, 7
    1f20:	37 96       	adiw	r30, 0x07	; 7
    1f22:	f5 95       	asr	r31
    1f24:	e7 95       	ror	r30
    1f26:	f5 95       	asr	r31
    1f28:	e7 95       	ror	r30
    1f2a:	f5 95       	asr	r31
    1f2c:	e7 95       	ror	r30
    1f2e:	f6 95       	lsr	r31
    1f30:	fe 2f       	mov	r31, r30
    1f32:	ee 27       	eor	r30, r30
    1f34:	f7 95       	ror	r31
    1f36:	e7 95       	ror	r30
    1f38:	e8 0f       	add	r30, r24
    1f3a:	f9 1f       	adc	r31, r25
    1f3c:	e2 5c       	subi	r30, 0xC2	; 194
    1f3e:	fe 4f       	sbci	r31, 0xFE	; 254
    1f40:	67 70       	andi	r22, 0x07	; 7
    1f42:	77 27       	eor	r23, r23
    1f44:	81 e0       	ldi	r24, 0x01	; 1
    1f46:	90 e0       	ldi	r25, 0x00	; 0
    1f48:	01 c0       	rjmp	.+2      	; 0x1f4c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x58>
    1f4a:	88 0f       	add	r24, r24
    1f4c:	6a 95       	dec	r22
    1f4e:	ea f7       	brpl	.-6      	; 0x1f4a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x56>
    1f50:	38 2f       	mov	r19, r24
    1f52:	22 23       	and	r18, r18
    1f54:	91 f0       	breq	.+36     	; 0x1f7a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x86>
    1f56:	21 30       	cpi	r18, 0x01	; 1
    1f58:	11 f5       	brne	.+68     	; 0x1f9e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1f5a:	8f ef       	ldi	r24, 0xFF	; 255
    1f5c:	84 0f       	add	r24, r20
    1f5e:	44 23       	and	r20, r20
    1f60:	f1 f0       	breq	.+60     	; 0x1f9e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1f62:	af 01       	movw	r20, r30
    1f64:	4f 5f       	subi	r20, 0xFF	; 255
    1f66:	5f 4f       	sbci	r21, 0xFF	; 255
    1f68:	48 0f       	add	r20, r24
    1f6a:	51 1d       	adc	r21, r1
    1f6c:	80 81       	ld	r24, Z
    1f6e:	83 2b       	or	r24, r19
    1f70:	81 93       	st	Z+, r24
    1f72:	e4 17       	cp	r30, r20
    1f74:	f5 07       	cpc	r31, r21
    1f76:	d1 f7       	brne	.-12     	; 0x1f6c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x78>
    1f78:	08 95       	ret
    1f7a:	98 2f       	mov	r25, r24
    1f7c:	90 95       	com	r25
    1f7e:	2f ef       	ldi	r18, 0xFF	; 255
    1f80:	24 0f       	add	r18, r20
    1f82:	44 23       	and	r20, r20
    1f84:	61 f0       	breq	.+24     	; 0x1f9e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1f86:	af 01       	movw	r20, r30
    1f88:	4f 5f       	subi	r20, 0xFF	; 255
    1f8a:	5f 4f       	sbci	r21, 0xFF	; 255
    1f8c:	24 0f       	add	r18, r20
    1f8e:	35 2f       	mov	r19, r21
    1f90:	31 1d       	adc	r19, r1
    1f92:	80 81       	ld	r24, Z
    1f94:	89 23       	and	r24, r25
    1f96:	81 93       	st	Z+, r24
    1f98:	2e 17       	cp	r18, r30
    1f9a:	3f 07       	cpc	r19, r31
    1f9c:	d1 f7       	brne	.-12     	; 0x1f92 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x9e>
    1f9e:	08 95       	ret
    1fa0:	40 e8       	ldi	r20, 0x80	; 128
    1fa2:	50 e0       	ldi	r21, 0x00	; 0
    1fa4:	ba cf       	rjmp	.-140    	; 0x1f1a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>

00001fa6 <Arduboy2Base::drawPixel(int, int, unsigned char)>:
    1fa6:	80 38       	cpi	r24, 0x80	; 128
    1fa8:	91 05       	cpc	r25, r1
    1faa:	28 f4       	brcc	.+10     	; 0x1fb6 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1fac:	60 34       	cpi	r22, 0x40	; 64
    1fae:	71 05       	cpc	r23, r1
    1fb0:	10 f4       	brcc	.+4      	; 0x1fb6 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1fb2:	0c 94 61 0f 	jmp	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1fb6:	08 95       	ret

00001fb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)>:
    1fb8:	46 2f       	mov	r20, r22
    1fba:	47 70       	andi	r20, 0x07	; 7
    1fbc:	66 95       	lsr	r22
    1fbe:	66 95       	lsr	r22
    1fc0:	66 95       	lsr	r22
    1fc2:	90 e8       	ldi	r25, 0x80	; 128
    1fc4:	69 9f       	mul	r22, r25
    1fc6:	b0 01       	movw	r22, r0
    1fc8:	11 24       	eor	r1, r1
    1fca:	62 5c       	subi	r22, 0xC2	; 194
    1fcc:	7e 4f       	sbci	r23, 0xFE	; 254
    1fce:	86 0f       	add	r24, r22
    1fd0:	97 2f       	mov	r25, r23
    1fd2:	91 1d       	adc	r25, r1
    1fd4:	fc 01       	movw	r30, r24
    1fd6:	80 81       	ld	r24, Z
    1fd8:	90 e0       	ldi	r25, 0x00	; 0
    1fda:	21 e0       	ldi	r18, 0x01	; 1
    1fdc:	30 e0       	ldi	r19, 0x00	; 0
    1fde:	04 2e       	mov	r0, r20
    1fe0:	02 c0       	rjmp	.+4      	; 0x1fe6 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2e>
    1fe2:	22 0f       	add	r18, r18
    1fe4:	33 1f       	adc	r19, r19
    1fe6:	0a 94       	dec	r0
    1fe8:	e2 f7       	brpl	.-8      	; 0x1fe2 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2a>
    1fea:	82 23       	and	r24, r18
    1fec:	93 23       	and	r25, r19
    1fee:	02 c0       	rjmp	.+4      	; 0x1ff4 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x3c>
    1ff0:	95 95       	asr	r25
    1ff2:	87 95       	ror	r24
    1ff4:	4a 95       	dec	r20
    1ff6:	e2 f7       	brpl	.-8      	; 0x1ff0 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x38>
    1ff8:	08 95       	ret

00001ffa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
    1ffa:	2f 92       	push	r2
    1ffc:	3f 92       	push	r3
    1ffe:	4f 92       	push	r4
    2000:	5f 92       	push	r5
    2002:	6f 92       	push	r6
    2004:	7f 92       	push	r7
    2006:	8f 92       	push	r8
    2008:	9f 92       	push	r9
    200a:	af 92       	push	r10
    200c:	bf 92       	push	r11
    200e:	cf 92       	push	r12
    2010:	df 92       	push	r13
    2012:	ef 92       	push	r14
    2014:	ff 92       	push	r15
    2016:	0f 93       	push	r16
    2018:	1f 93       	push	r17
    201a:	cf 93       	push	r28
    201c:	df 93       	push	r29
    201e:	cd b7       	in	r28, 0x3d	; 61
    2020:	de b7       	in	r29, 0x3e	; 62
    2022:	2b 97       	sbiw	r28, 0x0b	; 11
    2024:	0f b6       	in	r0, 0x3f	; 63
    2026:	f8 94       	cli
    2028:	de bf       	out	0x3e, r29	; 62
    202a:	0f be       	out	0x3f, r0	; 63
    202c:	cd bf       	out	0x3d, r28	; 61
    202e:	6c 01       	movw	r12, r24
    2030:	7b 01       	movw	r14, r22
    2032:	29 87       	std	Y+9, r18	; 0x09
    2034:	24 2f       	mov	r18, r20
    2036:	30 e0       	ldi	r19, 0x00	; 0
    2038:	3b 87       	std	Y+11, r19	; 0x0b
    203a:	2a 87       	std	Y+10, r18	; 0x0a
    203c:	01 e0       	ldi	r16, 0x01	; 1
    203e:	10 e0       	ldi	r17, 0x00	; 0
    2040:	02 1b       	sub	r16, r18
    2042:	13 0b       	sbc	r17, r19
    2044:	c9 01       	movw	r24, r18
    2046:	91 95       	neg	r25
    2048:	81 95       	neg	r24
    204a:	91 09       	sbc	r25, r1
    204c:	9c 01       	movw	r18, r24
    204e:	22 0f       	add	r18, r18
    2050:	33 1f       	adc	r19, r19
    2052:	38 87       	std	Y+8, r19	; 0x08
    2054:	2f 83       	std	Y+7, r18	; 0x07
    2056:	30 e8       	ldi	r19, 0x80	; 128
    2058:	c3 16       	cp	r12, r19
    205a:	d1 04       	cpc	r13, r1
    205c:	88 f4       	brcc	.+34     	; 0x2080 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    205e:	6a 85       	ldd	r22, Y+10	; 0x0a
    2060:	7b 85       	ldd	r23, Y+11	; 0x0b
    2062:	6e 0d       	add	r22, r14
    2064:	7f 1d       	adc	r23, r15
    2066:	60 34       	cpi	r22, 0x40	; 64
    2068:	71 05       	cpc	r23, r1
    206a:	08 f4       	brcc	.+2      	; 0x206e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>
    206c:	7b c1       	rjmp	.+758    	; 0x2364 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x36a>
    206e:	b7 01       	movw	r22, r14
    2070:	8a 85       	ldd	r24, Y+10	; 0x0a
    2072:	9b 85       	ldd	r25, Y+11	; 0x0b
    2074:	68 1b       	sub	r22, r24
    2076:	79 0b       	sbc	r23, r25
    2078:	60 34       	cpi	r22, 0x40	; 64
    207a:	71 05       	cpc	r23, r1
    207c:	08 f4       	brcc	.+2      	; 0x2080 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    207e:	64 c1       	rjmp	.+712    	; 0x2348 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x34e>
    2080:	8a 85       	ldd	r24, Y+10	; 0x0a
    2082:	9b 85       	ldd	r25, Y+11	; 0x0b
    2084:	8c 0d       	add	r24, r12
    2086:	9d 1d       	adc	r25, r13
    2088:	9e 83       	std	Y+6, r25	; 0x06
    208a:	8d 83       	std	Y+5, r24	; 0x05
    208c:	80 38       	cpi	r24, 0x80	; 128
    208e:	91 05       	cpc	r25, r1
    2090:	08 f0       	brcs	.+2      	; 0x2094 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x9a>
    2092:	43 c1       	rjmp	.+646    	; 0x231a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x320>
    2094:	f7 fc       	sbrc	r15, 7
    2096:	0a c0       	rjmp	.+20     	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2098:	56 01       	movw	r10, r12
    209a:	2a 85       	ldd	r18, Y+10	; 0x0a
    209c:	3b 85       	ldd	r19, Y+11	; 0x0b
    209e:	a2 1a       	sub	r10, r18
    20a0:	b3 0a       	sbc	r11, r19
    20a2:	30 e4       	ldi	r19, 0x40	; 64
    20a4:	e3 16       	cp	r14, r19
    20a6:	f1 04       	cpc	r15, r1
    20a8:	0c f4       	brge	.+2      	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    20aa:	53 c1       	rjmp	.+678    	; 0x2352 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x358>
    20ac:	2a 85       	ldd	r18, Y+10	; 0x0a
    20ae:	3b 85       	ldd	r19, Y+11	; 0x0b
    20b0:	23 2b       	or	r18, r19
    20b2:	09 f4       	brne	.+2      	; 0x20b6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xbc>
    20b4:	c2 c0       	rjmp	.+388    	; 0x223a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    20b6:	c6 01       	movw	r24, r12
    20b8:	01 97       	sbiw	r24, 0x01	; 1
    20ba:	9c 83       	std	Y+4, r25	; 0x04
    20bc:	8b 83       	std	Y+3, r24	; 0x03
    20be:	96 01       	movw	r18, r12
    20c0:	2f 5f       	subi	r18, 0xFF	; 255
    20c2:	3f 4f       	sbci	r19, 0xFF	; 255
    20c4:	3a 83       	std	Y+2, r19	; 0x02
    20c6:	29 83       	std	Y+1, r18	; 0x01
    20c8:	17 01       	movw	r2, r14
    20ca:	3f ef       	ldi	r19, 0xFF	; 255
    20cc:	23 1a       	sub	r2, r19
    20ce:	33 0a       	sbc	r3, r19
    20d0:	71 2c       	mov	r7, r1
    20d2:	61 2c       	mov	r6, r1
    20d4:	44 24       	eor	r4, r4
    20d6:	43 94       	inc	r4
    20d8:	51 2c       	mov	r5, r1
    20da:	43 c0       	rjmp	.+134    	; 0x2162 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    20dc:	47 01       	movw	r8, r14
    20de:	2a 85       	ldd	r18, Y+10	; 0x0a
    20e0:	3b 85       	ldd	r19, Y+11	; 0x0b
    20e2:	82 1a       	sub	r8, r18
    20e4:	93 0a       	sbc	r9, r19
    20e6:	b7 fc       	sbrc	r11, 7
    20e8:	05 c0       	rjmp	.+10     	; 0x20f4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    20ea:	30 e4       	ldi	r19, 0x40	; 64
    20ec:	a3 16       	cp	r10, r19
    20ee:	b1 04       	cpc	r11, r1
    20f0:	0c f4       	brge	.+2      	; 0x20f4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    20f2:	bc c0       	rjmp	.+376    	; 0x226c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x272>
    20f4:	97 fc       	sbrc	r9, 7
    20f6:	05 c0       	rjmp	.+10     	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    20f8:	90 e4       	ldi	r25, 0x40	; 64
    20fa:	89 16       	cp	r8, r25
    20fc:	91 04       	cpc	r9, r1
    20fe:	0c f4       	brge	.+2      	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    2100:	df c0       	rjmp	.+446    	; 0x22c0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2c6>
    2102:	46 01       	movw	r8, r12
    2104:	8a 85       	ldd	r24, Y+10	; 0x0a
    2106:	9b 85       	ldd	r25, Y+11	; 0x0b
    2108:	88 1a       	sub	r8, r24
    210a:	99 0a       	sbc	r9, r25
    210c:	2d 81       	ldd	r18, Y+5	; 0x05
    210e:	3e 81       	ldd	r19, Y+6	; 0x06
    2110:	20 38       	cpi	r18, 0x80	; 128
    2112:	31 05       	cpc	r19, r1
    2114:	08 f0       	brcs	.+2      	; 0x2118 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x11e>
    2116:	71 c0       	rjmp	.+226    	; 0x21fa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x200>
    2118:	57 01       	movw	r10, r14
    211a:	a6 18       	sub	r10, r6
    211c:	b7 08       	sbc	r11, r7
    211e:	37 fc       	sbrc	r3, 7
    2120:	05 c0       	rjmp	.+10     	; 0x212c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    2122:	30 e4       	ldi	r19, 0x40	; 64
    2124:	23 16       	cp	r2, r19
    2126:	31 04       	cpc	r3, r1
    2128:	0c f4       	brge	.+2      	; 0x212c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    212a:	de c0       	rjmp	.+444    	; 0x22e8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ee>
    212c:	b7 fc       	sbrc	r11, 7
    212e:	05 c0       	rjmp	.+10     	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2130:	90 e4       	ldi	r25, 0x40	; 64
    2132:	a9 16       	cp	r10, r25
    2134:	b1 04       	cpc	r11, r1
    2136:	0c f4       	brge	.+2      	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2138:	b2 c0       	rjmp	.+356    	; 0x229e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a4>
    213a:	8b 81       	ldd	r24, Y+3	; 0x03
    213c:	9c 81       	ldd	r25, Y+4	; 0x04
    213e:	01 97       	sbiw	r24, 0x01	; 1
    2140:	9c 83       	std	Y+4, r25	; 0x04
    2142:	8b 83       	std	Y+3, r24	; 0x03
    2144:	29 81       	ldd	r18, Y+1	; 0x01
    2146:	3a 81       	ldd	r19, Y+2	; 0x02
    2148:	2f 5f       	subi	r18, 0xFF	; 255
    214a:	3f 4f       	sbci	r19, 0xFF	; 255
    214c:	3a 83       	std	Y+2, r19	; 0x02
    214e:	29 83       	std	Y+1, r18	; 0x01
    2150:	3f ef       	ldi	r19, 0xFF	; 255
    2152:	23 1a       	sub	r2, r19
    2154:	33 0a       	sbc	r3, r19
    2156:	8a 85       	ldd	r24, Y+10	; 0x0a
    2158:	9b 85       	ldd	r25, Y+11	; 0x0b
    215a:	68 16       	cp	r6, r24
    215c:	79 06       	cpc	r7, r25
    215e:	0c f0       	brlt	.+2      	; 0x2162 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    2160:	6c c0       	rjmp	.+216    	; 0x223a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    2162:	17 fd       	sbrc	r17, 7
    2164:	11 c0       	rjmp	.+34     	; 0x2188 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x18e>
    2166:	2a 85       	ldd	r18, Y+10	; 0x0a
    2168:	3b 85       	ldd	r19, Y+11	; 0x0b
    216a:	21 50       	subi	r18, 0x01	; 1
    216c:	31 09       	sbc	r19, r1
    216e:	3b 87       	std	Y+11, r19	; 0x0b
    2170:	2a 87       	std	Y+10, r18	; 0x0a
    2172:	8f 81       	ldd	r24, Y+7	; 0x07
    2174:	98 85       	ldd	r25, Y+8	; 0x08
    2176:	02 96       	adiw	r24, 0x02	; 2
    2178:	98 87       	std	Y+8, r25	; 0x08
    217a:	8f 83       	std	Y+7, r24	; 0x07
    217c:	08 0f       	add	r16, r24
    217e:	19 1f       	adc	r17, r25
    2180:	2c 0d       	add	r18, r12
    2182:	3d 1d       	adc	r19, r13
    2184:	3e 83       	std	Y+6, r19	; 0x06
    2186:	2d 83       	std	Y+5, r18	; 0x05
    2188:	9f ef       	ldi	r25, 0xFF	; 255
    218a:	69 1a       	sub	r6, r25
    218c:	79 0a       	sbc	r7, r25
    218e:	22 e0       	ldi	r18, 0x02	; 2
    2190:	42 0e       	add	r4, r18
    2192:	51 1c       	adc	r5, r1
    2194:	04 0d       	add	r16, r4
    2196:	15 1d       	adc	r17, r5
    2198:	aa 84       	ldd	r10, Y+10	; 0x0a
    219a:	bb 84       	ldd	r11, Y+11	; 0x0b
    219c:	ae 0c       	add	r10, r14
    219e:	bf 1c       	adc	r11, r15
    21a0:	89 81       	ldd	r24, Y+1	; 0x01
    21a2:	9a 81       	ldd	r25, Y+2	; 0x02
    21a4:	80 38       	cpi	r24, 0x80	; 128
    21a6:	91 05       	cpc	r25, r1
    21a8:	08 f4       	brcc	.+2      	; 0x21ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1b2>
    21aa:	98 cf       	rjmp	.-208    	; 0x20dc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xe2>
    21ac:	2b 81       	ldd	r18, Y+3	; 0x03
    21ae:	3c 81       	ldd	r19, Y+4	; 0x04
    21b0:	20 38       	cpi	r18, 0x80	; 128
    21b2:	31 05       	cpc	r19, r1
    21b4:	08 f0       	brcs	.+2      	; 0x21b8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1be>
    21b6:	a5 cf       	rjmp	.-182    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    21b8:	47 01       	movw	r8, r14
    21ba:	8a 85       	ldd	r24, Y+10	; 0x0a
    21bc:	9b 85       	ldd	r25, Y+11	; 0x0b
    21be:	88 1a       	sub	r8, r24
    21c0:	99 0a       	sbc	r9, r25
    21c2:	b7 fc       	sbrc	r11, 7
    21c4:	a2 c0       	rjmp	.+324    	; 0x230a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x310>
    21c6:	80 e4       	ldi	r24, 0x40	; 64
    21c8:	a8 16       	cp	r10, r24
    21ca:	b1 04       	cpc	r11, r1
    21cc:	0c f4       	brge	.+2      	; 0x21d0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1d6>
    21ce:	59 c0       	rjmp	.+178    	; 0x2282 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    21d0:	c6 01       	movw	r24, r12
    21d2:	86 19       	sub	r24, r6
    21d4:	97 09       	sbc	r25, r7
    21d6:	80 38       	cpi	r24, 0x80	; 128
    21d8:	91 05       	cpc	r25, r1
    21da:	08 f0       	brcs	.+2      	; 0x21de <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    21dc:	92 cf       	rjmp	.-220    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    21de:	97 fc       	sbrc	r9, 7
    21e0:	90 cf       	rjmp	.-224    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    21e2:	20 e4       	ldi	r18, 0x40	; 64
    21e4:	82 16       	cp	r8, r18
    21e6:	91 04       	cpc	r9, r1
    21e8:	0c f0       	brlt	.+2      	; 0x21ec <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1f2>
    21ea:	8b cf       	rjmp	.-234    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    21ec:	49 85       	ldd	r20, Y+9	; 0x09
    21ee:	b4 01       	movw	r22, r8
    21f0:	8b 81       	ldd	r24, Y+3	; 0x03
    21f2:	9c 81       	ldd	r25, Y+4	; 0x04
    21f4:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    21f8:	84 cf       	rjmp	.-248    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    21fa:	90 e8       	ldi	r25, 0x80	; 128
    21fc:	89 16       	cp	r8, r25
    21fe:	91 04       	cpc	r9, r1
    2200:	08 f0       	brcs	.+2      	; 0x2204 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x20a>
    2202:	9b cf       	rjmp	.-202    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2204:	57 01       	movw	r10, r14
    2206:	a6 18       	sub	r10, r6
    2208:	b7 08       	sbc	r11, r7
    220a:	37 fc       	sbrc	r3, 7
    220c:	09 c0       	rjmp	.+18     	; 0x2220 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    220e:	20 e4       	ldi	r18, 0x40	; 64
    2210:	22 16       	cp	r2, r18
    2212:	31 04       	cpc	r3, r1
    2214:	2c f4       	brge	.+10     	; 0x2220 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    2216:	49 85       	ldd	r20, Y+9	; 0x09
    2218:	b1 01       	movw	r22, r2
    221a:	c4 01       	movw	r24, r8
    221c:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2220:	b7 fc       	sbrc	r11, 7
    2222:	8b cf       	rjmp	.-234    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    2224:	30 e4       	ldi	r19, 0x40	; 64
    2226:	a3 16       	cp	r10, r19
    2228:	b1 04       	cpc	r11, r1
    222a:	0c f0       	brlt	.+2      	; 0x222e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x234>
    222c:	86 cf       	rjmp	.-244    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    222e:	49 85       	ldd	r20, Y+9	; 0x09
    2230:	b5 01       	movw	r22, r10
    2232:	c4 01       	movw	r24, r8
    2234:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2238:	80 cf       	rjmp	.-256    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    223a:	2b 96       	adiw	r28, 0x0b	; 11
    223c:	0f b6       	in	r0, 0x3f	; 63
    223e:	f8 94       	cli
    2240:	de bf       	out	0x3e, r29	; 62
    2242:	0f be       	out	0x3f, r0	; 63
    2244:	cd bf       	out	0x3d, r28	; 61
    2246:	df 91       	pop	r29
    2248:	cf 91       	pop	r28
    224a:	1f 91       	pop	r17
    224c:	0f 91       	pop	r16
    224e:	ff 90       	pop	r15
    2250:	ef 90       	pop	r14
    2252:	df 90       	pop	r13
    2254:	cf 90       	pop	r12
    2256:	bf 90       	pop	r11
    2258:	af 90       	pop	r10
    225a:	9f 90       	pop	r9
    225c:	8f 90       	pop	r8
    225e:	7f 90       	pop	r7
    2260:	6f 90       	pop	r6
    2262:	5f 90       	pop	r5
    2264:	4f 90       	pop	r4
    2266:	3f 90       	pop	r3
    2268:	2f 90       	pop	r2
    226a:	08 95       	ret
    226c:	49 85       	ldd	r20, Y+9	; 0x09
    226e:	b5 01       	movw	r22, r10
    2270:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2274:	c6 01       	movw	r24, r12
    2276:	86 19       	sub	r24, r6
    2278:	97 09       	sbc	r25, r7
    227a:	80 38       	cpi	r24, 0x80	; 128
    227c:	91 05       	cpc	r25, r1
    227e:	08 f0       	brcs	.+2      	; 0x2282 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    2280:	39 cf       	rjmp	.-398    	; 0x20f4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    2282:	49 85       	ldd	r20, Y+9	; 0x09
    2284:	b5 01       	movw	r22, r10
    2286:	8b 81       	ldd	r24, Y+3	; 0x03
    2288:	9c 81       	ldd	r25, Y+4	; 0x04
    228a:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    228e:	c3 01       	movw	r24, r6
    2290:	8c 0d       	add	r24, r12
    2292:	9d 1d       	adc	r25, r13
    2294:	80 38       	cpi	r24, 0x80	; 128
    2296:	91 05       	cpc	r25, r1
    2298:	08 f0       	brcs	.+2      	; 0x229c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a2>
    229a:	a1 cf       	rjmp	.-190    	; 0x21de <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    229c:	2b cf       	rjmp	.-426    	; 0x20f4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    229e:	49 85       	ldd	r20, Y+9	; 0x09
    22a0:	b5 01       	movw	r22, r10
    22a2:	8d 81       	ldd	r24, Y+5	; 0x05
    22a4:	9e 81       	ldd	r25, Y+6	; 0x06
    22a6:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    22aa:	20 e8       	ldi	r18, 0x80	; 128
    22ac:	82 16       	cp	r8, r18
    22ae:	91 04       	cpc	r9, r1
    22b0:	08 f0       	brcs	.+2      	; 0x22b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ba>
    22b2:	43 cf       	rjmp	.-378    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    22b4:	49 85       	ldd	r20, Y+9	; 0x09
    22b6:	b5 01       	movw	r22, r10
    22b8:	c4 01       	movw	r24, r8
    22ba:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    22be:	3d cf       	rjmp	.-390    	; 0x213a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    22c0:	49 85       	ldd	r20, Y+9	; 0x09
    22c2:	b4 01       	movw	r22, r8
    22c4:	89 81       	ldd	r24, Y+1	; 0x01
    22c6:	9a 81       	ldd	r25, Y+2	; 0x02
    22c8:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    22cc:	c6 01       	movw	r24, r12
    22ce:	86 19       	sub	r24, r6
    22d0:	97 09       	sbc	r25, r7
    22d2:	80 38       	cpi	r24, 0x80	; 128
    22d4:	91 05       	cpc	r25, r1
    22d6:	08 f0       	brcs	.+2      	; 0x22da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2e0>
    22d8:	14 cf       	rjmp	.-472    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    22da:	49 85       	ldd	r20, Y+9	; 0x09
    22dc:	b4 01       	movw	r22, r8
    22de:	8b 81       	ldd	r24, Y+3	; 0x03
    22e0:	9c 81       	ldd	r25, Y+4	; 0x04
    22e2:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    22e6:	0d cf       	rjmp	.-486    	; 0x2102 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    22e8:	49 85       	ldd	r20, Y+9	; 0x09
    22ea:	b1 01       	movw	r22, r2
    22ec:	8d 81       	ldd	r24, Y+5	; 0x05
    22ee:	9e 81       	ldd	r25, Y+6	; 0x06
    22f0:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    22f4:	80 e8       	ldi	r24, 0x80	; 128
    22f6:	88 16       	cp	r8, r24
    22f8:	91 04       	cpc	r9, r1
    22fa:	08 f0       	brcs	.+2      	; 0x22fe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x304>
    22fc:	17 cf       	rjmp	.-466    	; 0x212c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    22fe:	49 85       	ldd	r20, Y+9	; 0x09
    2300:	b1 01       	movw	r22, r2
    2302:	c4 01       	movw	r24, r8
    2304:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2308:	11 cf       	rjmp	.-478    	; 0x212c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    230a:	c3 01       	movw	r24, r6
    230c:	8c 0d       	add	r24, r12
    230e:	9d 1d       	adc	r25, r13
    2310:	80 38       	cpi	r24, 0x80	; 128
    2312:	91 05       	cpc	r25, r1
    2314:	08 f4       	brcc	.+2      	; 0x2318 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x31e>
    2316:	ee ce       	rjmp	.-548    	; 0x20f4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    2318:	62 cf       	rjmp	.-316    	; 0x21de <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    231a:	56 01       	movw	r10, r12
    231c:	2a 85       	ldd	r18, Y+10	; 0x0a
    231e:	3b 85       	ldd	r19, Y+11	; 0x0b
    2320:	a2 1a       	sub	r10, r18
    2322:	b3 0a       	sbc	r11, r19
    2324:	30 e8       	ldi	r19, 0x80	; 128
    2326:	a3 16       	cp	r10, r19
    2328:	b1 04       	cpc	r11, r1
    232a:	08 f0       	brcs	.+2      	; 0x232e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x334>
    232c:	bf ce       	rjmp	.-642    	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    232e:	f7 fc       	sbrc	r15, 7
    2330:	bd ce       	rjmp	.-646    	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2332:	80 e4       	ldi	r24, 0x40	; 64
    2334:	e8 16       	cp	r14, r24
    2336:	f1 04       	cpc	r15, r1
    2338:	0c f0       	brlt	.+2      	; 0x233c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    233a:	b8 ce       	rjmp	.-656    	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    233c:	49 85       	ldd	r20, Y+9	; 0x09
    233e:	b7 01       	movw	r22, r14
    2340:	c5 01       	movw	r24, r10
    2342:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2346:	b2 ce       	rjmp	.-668    	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2348:	49 85       	ldd	r20, Y+9	; 0x09
    234a:	c6 01       	movw	r24, r12
    234c:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2350:	97 ce       	rjmp	.-722    	; 0x2080 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    2352:	49 85       	ldd	r20, Y+9	; 0x09
    2354:	b7 01       	movw	r22, r14
    2356:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    235a:	80 e8       	ldi	r24, 0x80	; 128
    235c:	a8 16       	cp	r10, r24
    235e:	b1 04       	cpc	r11, r1
    2360:	68 f3       	brcs	.-38     	; 0x233c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    2362:	a4 ce       	rjmp	.-696    	; 0x20ac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2364:	49 85       	ldd	r20, Y+9	; 0x09
    2366:	c6 01       	movw	r24, r12
    2368:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    236c:	80 ce       	rjmp	.-768    	; 0x206e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>

0000236e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>:
    236e:	2f 92       	push	r2
    2370:	3f 92       	push	r3
    2372:	4f 92       	push	r4
    2374:	5f 92       	push	r5
    2376:	6f 92       	push	r6
    2378:	7f 92       	push	r7
    237a:	8f 92       	push	r8
    237c:	9f 92       	push	r9
    237e:	af 92       	push	r10
    2380:	bf 92       	push	r11
    2382:	cf 92       	push	r12
    2384:	df 92       	push	r13
    2386:	ef 92       	push	r14
    2388:	ff 92       	push	r15
    238a:	0f 93       	push	r16
    238c:	1f 93       	push	r17
    238e:	cf 93       	push	r28
    2390:	df 93       	push	r29
    2392:	00 d0       	rcall	.+0      	; 0x2394 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x26>
    2394:	1f 92       	push	r1
    2396:	cd b7       	in	r28, 0x3d	; 61
    2398:	de b7       	in	r29, 0x3e	; 62
    239a:	e4 2f       	mov	r30, r20
    239c:	f0 e0       	ldi	r31, 0x00	; 0
    239e:	fb 83       	std	Y+3, r31	; 0x03
    23a0:	ea 83       	std	Y+2, r30	; 0x02
    23a2:	41 e0       	ldi	r20, 0x01	; 1
    23a4:	50 e0       	ldi	r21, 0x00	; 0
    23a6:	7a 01       	movw	r14, r20
    23a8:	ee 1a       	sub	r14, r30
    23aa:	ff 0a       	sbc	r15, r31
    23ac:	4f 01       	movw	r8, r30
    23ae:	91 94       	neg	r9
    23b0:	81 94       	neg	r8
    23b2:	91 08       	sbc	r9, r1
    23b4:	88 0c       	add	r8, r8
    23b6:	99 1c       	adc	r9, r9
    23b8:	ef 2b       	or	r30, r31
    23ba:	09 f4       	brne	.+2      	; 0x23be <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x50>
    23bc:	a6 c0       	rjmp	.+332    	; 0x250a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    23be:	09 83       	std	Y+1, r16	; 0x01
    23c0:	3b 01       	movw	r6, r22
    23c2:	6c 01       	movw	r12, r24
    23c4:	f2 2f       	mov	r31, r18
    23c6:	f4 70       	andi	r31, 0x04	; 4
    23c8:	2f 2e       	mov	r2, r31
    23ca:	32 2f       	mov	r19, r18
    23cc:	32 70       	andi	r19, 0x02	; 2
    23ce:	33 2e       	mov	r3, r19
    23d0:	42 2f       	mov	r20, r18
    23d2:	48 70       	andi	r20, 0x08	; 8
    23d4:	44 2e       	mov	r4, r20
    23d6:	21 70       	andi	r18, 0x01	; 1
    23d8:	52 2e       	mov	r5, r18
    23da:	10 e0       	ldi	r17, 0x00	; 0
    23dc:	00 e0       	ldi	r16, 0x00	; 0
    23de:	aa 24       	eor	r10, r10
    23e0:	a3 94       	inc	r10
    23e2:	b1 2c       	mov	r11, r1
    23e4:	f7 fc       	sbrc	r15, 7
    23e6:	0a c0       	rjmp	.+20     	; 0x23fc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x8e>
    23e8:	ea 81       	ldd	r30, Y+2	; 0x02
    23ea:	fb 81       	ldd	r31, Y+3	; 0x03
    23ec:	31 97       	sbiw	r30, 0x01	; 1
    23ee:	fb 83       	std	Y+3, r31	; 0x03
    23f0:	ea 83       	std	Y+2, r30	; 0x02
    23f2:	f2 e0       	ldi	r31, 0x02	; 2
    23f4:	8f 0e       	add	r8, r31
    23f6:	91 1c       	adc	r9, r1
    23f8:	e8 0c       	add	r14, r8
    23fa:	f9 1c       	adc	r15, r9
    23fc:	0f 5f       	subi	r16, 0xFF	; 255
    23fe:	1f 4f       	sbci	r17, 0xFF	; 255
    2400:	22 e0       	ldi	r18, 0x02	; 2
    2402:	a2 0e       	add	r10, r18
    2404:	b1 1c       	adc	r11, r1
    2406:	ea 0c       	add	r14, r10
    2408:	fb 1c       	adc	r15, r11
    240a:	22 20       	and	r2, r2
    240c:	e1 f0       	breq	.+56     	; 0x2446 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    240e:	c6 01       	movw	r24, r12
    2410:	80 0f       	add	r24, r16
    2412:	91 1f       	adc	r25, r17
    2414:	80 38       	cpi	r24, 0x80	; 128
    2416:	91 05       	cpc	r25, r1
    2418:	40 f4       	brcc	.+16     	; 0x242a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    241a:	6a 81       	ldd	r22, Y+2	; 0x02
    241c:	7b 81       	ldd	r23, Y+3	; 0x03
    241e:	66 0d       	add	r22, r6
    2420:	77 1d       	adc	r23, r7
    2422:	60 34       	cpi	r22, 0x40	; 64
    2424:	71 05       	cpc	r23, r1
    2426:	08 f4       	brcc	.+2      	; 0x242a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    2428:	86 c0       	rjmp	.+268    	; 0x2536 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1c8>
    242a:	8a 81       	ldd	r24, Y+2	; 0x02
    242c:	9b 81       	ldd	r25, Y+3	; 0x03
    242e:	8c 0d       	add	r24, r12
    2430:	9d 1d       	adc	r25, r13
    2432:	80 38       	cpi	r24, 0x80	; 128
    2434:	91 05       	cpc	r25, r1
    2436:	38 f4       	brcc	.+14     	; 0x2446 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    2438:	b3 01       	movw	r22, r6
    243a:	60 0f       	add	r22, r16
    243c:	71 1f       	adc	r23, r17
    243e:	60 34       	cpi	r22, 0x40	; 64
    2440:	71 05       	cpc	r23, r1
    2442:	08 f4       	brcc	.+2      	; 0x2446 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    2444:	94 c0       	rjmp	.+296    	; 0x256e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x200>
    2446:	33 20       	and	r3, r3
    2448:	e9 f0       	breq	.+58     	; 0x2484 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    244a:	c6 01       	movw	r24, r12
    244c:	80 0f       	add	r24, r16
    244e:	91 1f       	adc	r25, r17
    2450:	80 38       	cpi	r24, 0x80	; 128
    2452:	91 05       	cpc	r25, r1
    2454:	48 f4       	brcc	.+18     	; 0x2468 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2456:	b3 01       	movw	r22, r6
    2458:	4a 81       	ldd	r20, Y+2	; 0x02
    245a:	5b 81       	ldd	r21, Y+3	; 0x03
    245c:	64 1b       	sub	r22, r20
    245e:	75 0b       	sbc	r23, r21
    2460:	60 34       	cpi	r22, 0x40	; 64
    2462:	71 05       	cpc	r23, r1
    2464:	08 f4       	brcc	.+2      	; 0x2468 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2466:	7f c0       	rjmp	.+254    	; 0x2566 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f8>
    2468:	8a 81       	ldd	r24, Y+2	; 0x02
    246a:	9b 81       	ldd	r25, Y+3	; 0x03
    246c:	8c 0d       	add	r24, r12
    246e:	9d 1d       	adc	r25, r13
    2470:	80 38       	cpi	r24, 0x80	; 128
    2472:	91 05       	cpc	r25, r1
    2474:	38 f4       	brcc	.+14     	; 0x2484 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2476:	b3 01       	movw	r22, r6
    2478:	60 1b       	sub	r22, r16
    247a:	71 0b       	sbc	r23, r17
    247c:	60 34       	cpi	r22, 0x40	; 64
    247e:	71 05       	cpc	r23, r1
    2480:	08 f4       	brcc	.+2      	; 0x2484 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2482:	6d c0       	rjmp	.+218    	; 0x255e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f0>
    2484:	44 20       	and	r4, r4
    2486:	e9 f0       	breq	.+58     	; 0x24c2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2488:	c6 01       	movw	r24, r12
    248a:	ea 81       	ldd	r30, Y+2	; 0x02
    248c:	fb 81       	ldd	r31, Y+3	; 0x03
    248e:	8e 1b       	sub	r24, r30
    2490:	9f 0b       	sbc	r25, r31
    2492:	80 38       	cpi	r24, 0x80	; 128
    2494:	91 05       	cpc	r25, r1
    2496:	38 f4       	brcc	.+14     	; 0x24a6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    2498:	b8 01       	movw	r22, r16
    249a:	66 0d       	add	r22, r6
    249c:	77 1d       	adc	r23, r7
    249e:	60 34       	cpi	r22, 0x40	; 64
    24a0:	71 05       	cpc	r23, r1
    24a2:	08 f4       	brcc	.+2      	; 0x24a6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    24a4:	58 c0       	rjmp	.+176    	; 0x2556 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e8>
    24a6:	c6 01       	movw	r24, r12
    24a8:	80 1b       	sub	r24, r16
    24aa:	91 0b       	sbc	r25, r17
    24ac:	80 38       	cpi	r24, 0x80	; 128
    24ae:	91 05       	cpc	r25, r1
    24b0:	40 f4       	brcc	.+16     	; 0x24c2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    24b2:	6a 81       	ldd	r22, Y+2	; 0x02
    24b4:	7b 81       	ldd	r23, Y+3	; 0x03
    24b6:	66 0d       	add	r22, r6
    24b8:	77 1d       	adc	r23, r7
    24ba:	60 34       	cpi	r22, 0x40	; 64
    24bc:	71 05       	cpc	r23, r1
    24be:	08 f4       	brcc	.+2      	; 0x24c2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    24c0:	46 c0       	rjmp	.+140    	; 0x254e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e0>
    24c2:	55 20       	and	r5, r5
    24c4:	e1 f0       	breq	.+56     	; 0x24fe <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    24c6:	c6 01       	movw	r24, r12
    24c8:	2a 81       	ldd	r18, Y+2	; 0x02
    24ca:	3b 81       	ldd	r19, Y+3	; 0x03
    24cc:	82 1b       	sub	r24, r18
    24ce:	93 0b       	sbc	r25, r19
    24d0:	80 38       	cpi	r24, 0x80	; 128
    24d2:	91 05       	cpc	r25, r1
    24d4:	30 f4       	brcc	.+12     	; 0x24e2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    24d6:	b3 01       	movw	r22, r6
    24d8:	60 1b       	sub	r22, r16
    24da:	71 0b       	sbc	r23, r17
    24dc:	60 34       	cpi	r22, 0x40	; 64
    24de:	71 05       	cpc	r23, r1
    24e0:	90 f1       	brcs	.+100    	; 0x2546 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d8>
    24e2:	c6 01       	movw	r24, r12
    24e4:	80 1b       	sub	r24, r16
    24e6:	91 0b       	sbc	r25, r17
    24e8:	80 38       	cpi	r24, 0x80	; 128
    24ea:	91 05       	cpc	r25, r1
    24ec:	40 f4       	brcc	.+16     	; 0x24fe <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    24ee:	b3 01       	movw	r22, r6
    24f0:	4a 81       	ldd	r20, Y+2	; 0x02
    24f2:	5b 81       	ldd	r21, Y+3	; 0x03
    24f4:	64 1b       	sub	r22, r20
    24f6:	75 0b       	sbc	r23, r21
    24f8:	60 34       	cpi	r22, 0x40	; 64
    24fa:	71 05       	cpc	r23, r1
    24fc:	00 f1       	brcs	.+64     	; 0x253e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d0>
    24fe:	8a 81       	ldd	r24, Y+2	; 0x02
    2500:	9b 81       	ldd	r25, Y+3	; 0x03
    2502:	08 17       	cp	r16, r24
    2504:	19 07       	cpc	r17, r25
    2506:	0c f4       	brge	.+2      	; 0x250a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    2508:	6d cf       	rjmp	.-294    	; 0x23e4 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x76>
    250a:	0f 90       	pop	r0
    250c:	0f 90       	pop	r0
    250e:	0f 90       	pop	r0
    2510:	df 91       	pop	r29
    2512:	cf 91       	pop	r28
    2514:	1f 91       	pop	r17
    2516:	0f 91       	pop	r16
    2518:	ff 90       	pop	r15
    251a:	ef 90       	pop	r14
    251c:	df 90       	pop	r13
    251e:	cf 90       	pop	r12
    2520:	bf 90       	pop	r11
    2522:	af 90       	pop	r10
    2524:	9f 90       	pop	r9
    2526:	8f 90       	pop	r8
    2528:	7f 90       	pop	r7
    252a:	6f 90       	pop	r6
    252c:	5f 90       	pop	r5
    252e:	4f 90       	pop	r4
    2530:	3f 90       	pop	r3
    2532:	2f 90       	pop	r2
    2534:	08 95       	ret
    2536:	49 81       	ldd	r20, Y+1	; 0x01
    2538:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    253c:	76 cf       	rjmp	.-276    	; 0x242a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    253e:	49 81       	ldd	r20, Y+1	; 0x01
    2540:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2544:	dc cf       	rjmp	.-72     	; 0x24fe <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    2546:	49 81       	ldd	r20, Y+1	; 0x01
    2548:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    254c:	ca cf       	rjmp	.-108    	; 0x24e2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    254e:	49 81       	ldd	r20, Y+1	; 0x01
    2550:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2554:	b6 cf       	rjmp	.-148    	; 0x24c2 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2556:	49 81       	ldd	r20, Y+1	; 0x01
    2558:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    255c:	a4 cf       	rjmp	.-184    	; 0x24a6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    255e:	49 81       	ldd	r20, Y+1	; 0x01
    2560:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2564:	8f cf       	rjmp	.-226    	; 0x2484 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2566:	49 81       	ldd	r20, Y+1	; 0x01
    2568:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    256c:	7d cf       	rjmp	.-262    	; 0x2468 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    256e:	49 81       	ldd	r20, Y+1	; 0x01
    2570:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2574:	68 cf       	rjmp	.-304    	; 0x2446 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>

00002576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
    2576:	2f 92       	push	r2
    2578:	3f 92       	push	r3
    257a:	4f 92       	push	r4
    257c:	5f 92       	push	r5
    257e:	6f 92       	push	r6
    2580:	7f 92       	push	r7
    2582:	8f 92       	push	r8
    2584:	9f 92       	push	r9
    2586:	af 92       	push	r10
    2588:	bf 92       	push	r11
    258a:	cf 92       	push	r12
    258c:	df 92       	push	r13
    258e:	ef 92       	push	r14
    2590:	ff 92       	push	r15
    2592:	0f 93       	push	r16
    2594:	1f 93       	push	r17
    2596:	cf 93       	push	r28
    2598:	df 93       	push	r29
    259a:	00 d0       	rcall	.+0      	; 0x259c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x26>
    259c:	1f 92       	push	r1
    259e:	cd b7       	in	r28, 0x3d	; 61
    25a0:	de b7       	in	r29, 0x3e	; 62
    25a2:	9b 83       	std	Y+3, r25	; 0x03
    25a4:	8a 83       	std	Y+2, r24	; 0x02
    25a6:	7b 01       	movw	r14, r22
    25a8:	6a 01       	movw	r12, r20
    25aa:	09 83       	std	Y+1, r16	; 0x01
    25ac:	39 01       	movw	r6, r18
    25ae:	66 1a       	sub	r6, r22
    25b0:	77 0a       	sbc	r7, r23
    25b2:	77 fe       	sbrs	r7, 7
    25b4:	03 c0       	rjmp	.+6      	; 0x25bc <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x46>
    25b6:	71 94       	neg	r7
    25b8:	61 94       	neg	r6
    25ba:	71 08       	sbc	r7, r1
    25bc:	56 01       	movw	r10, r12
    25be:	8a 81       	ldd	r24, Y+2	; 0x02
    25c0:	9b 81       	ldd	r25, Y+3	; 0x03
    25c2:	a8 1a       	sub	r10, r24
    25c4:	b9 0a       	sbc	r11, r25
    25c6:	b7 fe       	sbrs	r11, 7
    25c8:	03 c0       	rjmp	.+6      	; 0x25d0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x5a>
    25ca:	b1 94       	neg	r11
    25cc:	a1 94       	neg	r10
    25ce:	b1 08       	sbc	r11, r1
    25d0:	a6 14       	cp	r10, r6
    25d2:	b7 04       	cpc	r11, r7
    25d4:	5c f4       	brge	.+22     	; 0x25ec <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x76>
    25d6:	9c 2d       	mov	r25, r12
    25d8:	8d 2d       	mov	r24, r13
    25da:	69 01       	movw	r12, r18
    25dc:	29 2f       	mov	r18, r25
    25de:	38 2f       	mov	r19, r24
    25e0:	9a 81       	ldd	r25, Y+2	; 0x02
    25e2:	8b 81       	ldd	r24, Y+3	; 0x03
    25e4:	fb 82       	std	Y+3, r15	; 0x03
    25e6:	ea 82       	std	Y+2, r14	; 0x02
    25e8:	e9 2e       	mov	r14, r25
    25ea:	f8 2e       	mov	r15, r24
    25ec:	8a 81       	ldd	r24, Y+2	; 0x02
    25ee:	9b 81       	ldd	r25, Y+3	; 0x03
    25f0:	c8 16       	cp	r12, r24
    25f2:	d9 06       	cpc	r13, r25
    25f4:	0c f0       	brlt	.+2      	; 0x25f8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x82>
    25f6:	5e c0       	rjmp	.+188    	; 0x26b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x13e>
    25f8:	1c 01       	movw	r2, r24
    25fa:	2c 18       	sub	r2, r12
    25fc:	3d 08       	sbc	r3, r13
    25fe:	27 01       	movw	r4, r14
    2600:	42 1a       	sub	r4, r18
    2602:	53 0a       	sbc	r5, r19
    2604:	57 fc       	sbrc	r5, 7
    2606:	7e c0       	rjmp	.+252    	; 0x2704 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18e>
    2608:	81 01       	movw	r16, r2
    260a:	15 95       	asr	r17
    260c:	07 95       	ror	r16
    260e:	81 e0       	ldi	r24, 0x01	; 1
    2610:	2e 15       	cp	r18, r14
    2612:	3f 05       	cpc	r19, r15
    2614:	0c f0       	brlt	.+2      	; 0x2618 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    2616:	62 c0       	rjmp	.+196    	; 0x26dc <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>
    2618:	79 01       	movw	r14, r18
    261a:	2a 81       	ldd	r18, Y+2	; 0x02
    261c:	9b 81       	ldd	r25, Y+3	; 0x03
    261e:	db 82       	std	Y+3, r13	; 0x03
    2620:	ca 82       	std	Y+2, r12	; 0x02
    2622:	c2 2e       	mov	r12, r18
    2624:	d9 2e       	mov	r13, r25
    2626:	88 2e       	mov	r8, r24
    2628:	88 0f       	add	r24, r24
    262a:	99 08       	sbc	r9, r9
    262c:	1a c0       	rjmp	.+52     	; 0x2662 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xec>
    262e:	90 e8       	ldi	r25, 0x80	; 128
    2630:	e9 16       	cp	r14, r25
    2632:	f1 04       	cpc	r15, r1
    2634:	30 f4       	brcc	.+12     	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2636:	8a 81       	ldd	r24, Y+2	; 0x02
    2638:	9b 81       	ldd	r25, Y+3	; 0x03
    263a:	80 34       	cpi	r24, 0x40	; 64
    263c:	91 05       	cpc	r25, r1
    263e:	08 f4       	brcc	.+2      	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2640:	4f c0       	rjmp	.+158    	; 0x26e0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x16a>
    2642:	04 19       	sub	r16, r4
    2644:	15 09       	sbc	r17, r5
    2646:	17 ff       	sbrs	r17, 7
    2648:	04 c0       	rjmp	.+8      	; 0x2652 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xdc>
    264a:	e8 0c       	add	r14, r8
    264c:	f9 1c       	adc	r15, r9
    264e:	02 0d       	add	r16, r2
    2650:	13 1d       	adc	r17, r3
    2652:	8a 81       	ldd	r24, Y+2	; 0x02
    2654:	9b 81       	ldd	r25, Y+3	; 0x03
    2656:	01 96       	adiw	r24, 0x01	; 1
    2658:	9b 83       	std	Y+3, r25	; 0x03
    265a:	8a 83       	std	Y+2, r24	; 0x02
    265c:	c8 16       	cp	r12, r24
    265e:	d9 06       	cpc	r13, r25
    2660:	9c f0       	brlt	.+38     	; 0x2688 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x112>
    2662:	a6 14       	cp	r10, r6
    2664:	b7 04       	cpc	r11, r7
    2666:	1c f3       	brlt	.-58     	; 0x262e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb8>
    2668:	8a 81       	ldd	r24, Y+2	; 0x02
    266a:	9b 81       	ldd	r25, Y+3	; 0x03
    266c:	80 38       	cpi	r24, 0x80	; 128
    266e:	91 05       	cpc	r25, r1
    2670:	40 f7       	brcc	.-48     	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2672:	90 e4       	ldi	r25, 0x40	; 64
    2674:	e9 16       	cp	r14, r25
    2676:	f1 04       	cpc	r15, r1
    2678:	20 f7       	brcc	.-56     	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    267a:	49 81       	ldd	r20, Y+1	; 0x01
    267c:	b7 01       	movw	r22, r14
    267e:	8a 81       	ldd	r24, Y+2	; 0x02
    2680:	9b 81       	ldd	r25, Y+3	; 0x03
    2682:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2686:	dd cf       	rjmp	.-70     	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2688:	0f 90       	pop	r0
    268a:	0f 90       	pop	r0
    268c:	0f 90       	pop	r0
    268e:	df 91       	pop	r29
    2690:	cf 91       	pop	r28
    2692:	1f 91       	pop	r17
    2694:	0f 91       	pop	r16
    2696:	ff 90       	pop	r15
    2698:	ef 90       	pop	r14
    269a:	df 90       	pop	r13
    269c:	cf 90       	pop	r12
    269e:	bf 90       	pop	r11
    26a0:	af 90       	pop	r10
    26a2:	9f 90       	pop	r9
    26a4:	8f 90       	pop	r8
    26a6:	7f 90       	pop	r7
    26a8:	6f 90       	pop	r6
    26aa:	5f 90       	pop	r5
    26ac:	4f 90       	pop	r4
    26ae:	3f 90       	pop	r3
    26b0:	2f 90       	pop	r2
    26b2:	08 95       	ret
    26b4:	16 01       	movw	r2, r12
    26b6:	8a 81       	ldd	r24, Y+2	; 0x02
    26b8:	9b 81       	ldd	r25, Y+3	; 0x03
    26ba:	28 1a       	sub	r2, r24
    26bc:	39 0a       	sbc	r3, r25
    26be:	29 01       	movw	r4, r18
    26c0:	4e 18       	sub	r4, r14
    26c2:	5f 08       	sbc	r5, r15
    26c4:	57 fc       	sbrc	r5, 7
    26c6:	12 c0       	rjmp	.+36     	; 0x26ec <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x176>
    26c8:	81 01       	movw	r16, r2
    26ca:	15 95       	asr	r17
    26cc:	07 95       	ror	r16
    26ce:	8f ef       	ldi	r24, 0xFF	; 255
    26d0:	e2 16       	cp	r14, r18
    26d2:	f3 06       	cpc	r15, r19
    26d4:	0c f0       	brlt	.+2      	; 0x26d8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    26d6:	a7 cf       	rjmp	.-178    	; 0x2626 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    26d8:	81 e0       	ldi	r24, 0x01	; 1
    26da:	a5 cf       	rjmp	.-182    	; 0x2626 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    26dc:	8f ef       	ldi	r24, 0xFF	; 255
    26de:	9c cf       	rjmp	.-200    	; 0x2618 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    26e0:	49 81       	ldd	r20, Y+1	; 0x01
    26e2:	bc 01       	movw	r22, r24
    26e4:	c7 01       	movw	r24, r14
    26e6:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    26ea:	ab cf       	rjmp	.-170    	; 0x2642 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    26ec:	51 94       	neg	r5
    26ee:	41 94       	neg	r4
    26f0:	51 08       	sbc	r5, r1
    26f2:	81 01       	movw	r16, r2
    26f4:	15 95       	asr	r17
    26f6:	07 95       	ror	r16
    26f8:	8f ef       	ldi	r24, 0xFF	; 255
    26fa:	e2 16       	cp	r14, r18
    26fc:	f3 06       	cpc	r15, r19
    26fe:	0c f0       	brlt	.+2      	; 0x2702 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18c>
    2700:	92 cf       	rjmp	.-220    	; 0x2626 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    2702:	ea cf       	rjmp	.-44     	; 0x26d8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    2704:	51 94       	neg	r5
    2706:	41 94       	neg	r4
    2708:	51 08       	sbc	r5, r1
    270a:	81 01       	movw	r16, r2
    270c:	15 95       	asr	r17
    270e:	07 95       	ror	r16
    2710:	81 e0       	ldi	r24, 0x01	; 1
    2712:	2e 15       	cp	r18, r14
    2714:	3f 05       	cpc	r19, r15
    2716:	0c f4       	brge	.+2      	; 0x271a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x1a4>
    2718:	7f cf       	rjmp	.-258    	; 0x2618 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    271a:	e0 cf       	rjmp	.-64     	; 0x26dc <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>

0000271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>:
    271c:	df 92       	push	r13
    271e:	ef 92       	push	r14
    2720:	ff 92       	push	r15
    2722:	0f 93       	push	r16
    2724:	1f 93       	push	r17
    2726:	cf 93       	push	r28
    2728:	df 93       	push	r29
    272a:	7c 01       	movw	r14, r24
    272c:	d2 2e       	mov	r13, r18
    272e:	eb 01       	movw	r28, r22
    2730:	77 ff       	sbrs	r23, 7
    2732:	02 c0       	rjmp	.+4      	; 0x2738 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x1c>
    2734:	d0 e0       	ldi	r29, 0x00	; 0
    2736:	c0 e0       	ldi	r28, 0x00	; 0
    2738:	8b 01       	movw	r16, r22
    273a:	04 0f       	add	r16, r20
    273c:	11 1d       	adc	r17, r1
    273e:	01 34       	cpi	r16, 0x41	; 65
    2740:	11 05       	cpc	r17, r1
    2742:	14 f0       	brlt	.+4      	; 0x2748 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x2c>
    2744:	00 e4       	ldi	r16, 0x40	; 64
    2746:	10 e0       	ldi	r17, 0x00	; 0
    2748:	c0 17       	cp	r28, r16
    274a:	d1 07       	cpc	r29, r17
    274c:	6c f4       	brge	.+26     	; 0x2768 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x4c>
    274e:	80 e8       	ldi	r24, 0x80	; 128
    2750:	e8 16       	cp	r14, r24
    2752:	f1 04       	cpc	r15, r1
    2754:	28 f4       	brcc	.+10     	; 0x2760 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x44>
    2756:	4d 2d       	mov	r20, r13
    2758:	be 01       	movw	r22, r28
    275a:	c7 01       	movw	r24, r14
    275c:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2760:	21 96       	adiw	r28, 0x01	; 1
    2762:	c0 17       	cp	r28, r16
    2764:	d1 07       	cpc	r29, r17
    2766:	99 f7       	brne	.-26     	; 0x274e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x32>
    2768:	df 91       	pop	r29
    276a:	cf 91       	pop	r28
    276c:	1f 91       	pop	r17
    276e:	0f 91       	pop	r16
    2770:	ff 90       	pop	r15
    2772:	ef 90       	pop	r14
    2774:	df 90       	pop	r13
    2776:	08 95       	ret

00002778 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>:
    2778:	2f 92       	push	r2
    277a:	3f 92       	push	r3
    277c:	4f 92       	push	r4
    277e:	5f 92       	push	r5
    2780:	6f 92       	push	r6
    2782:	7f 92       	push	r7
    2784:	8f 92       	push	r8
    2786:	9f 92       	push	r9
    2788:	af 92       	push	r10
    278a:	bf 92       	push	r11
    278c:	cf 92       	push	r12
    278e:	df 92       	push	r13
    2790:	ef 92       	push	r14
    2792:	ff 92       	push	r15
    2794:	0f 93       	push	r16
    2796:	1f 93       	push	r17
    2798:	cf 93       	push	r28
    279a:	df 93       	push	r29
    279c:	00 d0       	rcall	.+0      	; 0x279e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x26>
    279e:	1f 92       	push	r1
    27a0:	cd b7       	in	r28, 0x3d	; 61
    27a2:	de b7       	in	r29, 0x3e	; 62
    27a4:	e4 2f       	mov	r30, r20
    27a6:	f0 e0       	ldi	r31, 0x00	; 0
    27a8:	fb 83       	std	Y+3, r31	; 0x03
    27aa:	ea 83       	std	Y+2, r30	; 0x02
    27ac:	41 e0       	ldi	r20, 0x01	; 1
    27ae:	50 e0       	ldi	r21, 0x00	; 0
    27b0:	6a 01       	movw	r12, r20
    27b2:	ce 1a       	sub	r12, r30
    27b4:	df 0a       	sbc	r13, r31
    27b6:	4f 01       	movw	r8, r30
    27b8:	91 94       	neg	r9
    27ba:	81 94       	neg	r8
    27bc:	91 08       	sbc	r9, r1
    27be:	88 0c       	add	r8, r8
    27c0:	99 1c       	adc	r9, r9
    27c2:	ef 2b       	or	r30, r31
    27c4:	09 f4       	brne	.+2      	; 0x27c8 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x50>
    27c6:	6b c0       	rjmp	.+214    	; 0x289e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    27c8:	30 2e       	mov	r3, r16
    27ca:	3b 01       	movw	r6, r22
    27cc:	2c 01       	movw	r4, r24
    27ce:	f2 2f       	mov	r31, r18
    27d0:	f1 70       	andi	r31, 0x01	; 1
    27d2:	2f 2e       	mov	r2, r31
    27d4:	22 70       	andi	r18, 0x02	; 2
    27d6:	f2 2e       	mov	r15, r18
    27d8:	b1 2c       	mov	r11, r1
    27da:	a1 2c       	mov	r10, r1
    27dc:	01 e0       	ldi	r16, 0x01	; 1
    27de:	10 e0       	ldi	r17, 0x00	; 0
    27e0:	43 0d       	add	r20, r3
    27e2:	49 83       	std	Y+1, r20	; 0x01
    27e4:	08 c0       	rjmp	.+16     	; 0x27f6 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    27e6:	f1 10       	cpse	r15, r1
    27e8:	38 c0       	rjmp	.+112    	; 0x285a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0xe2>
    27ea:	8a 81       	ldd	r24, Y+2	; 0x02
    27ec:	9b 81       	ldd	r25, Y+3	; 0x03
    27ee:	a8 16       	cp	r10, r24
    27f0:	b9 06       	cpc	r11, r25
    27f2:	0c f0       	brlt	.+2      	; 0x27f6 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    27f4:	54 c0       	rjmp	.+168    	; 0x289e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    27f6:	d7 fc       	sbrc	r13, 7
    27f8:	0a c0       	rjmp	.+20     	; 0x280e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x96>
    27fa:	ea 81       	ldd	r30, Y+2	; 0x02
    27fc:	fb 81       	ldd	r31, Y+3	; 0x03
    27fe:	31 97       	sbiw	r30, 0x01	; 1
    2800:	fb 83       	std	Y+3, r31	; 0x03
    2802:	ea 83       	std	Y+2, r30	; 0x02
    2804:	f2 e0       	ldi	r31, 0x02	; 2
    2806:	8f 0e       	add	r8, r31
    2808:	91 1c       	adc	r9, r1
    280a:	c8 0c       	add	r12, r8
    280c:	d9 1c       	adc	r13, r9
    280e:	4f ef       	ldi	r20, 0xFF	; 255
    2810:	a4 1a       	sub	r10, r20
    2812:	b4 0a       	sbc	r11, r20
    2814:	0e 5f       	subi	r16, 0xFE	; 254
    2816:	1f 4f       	sbci	r17, 0xFF	; 255
    2818:	c0 0e       	add	r12, r16
    281a:	d1 1e       	adc	r13, r17
    281c:	22 20       	and	r2, r2
    281e:	19 f3       	breq	.-58     	; 0x27e6 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x6e>
    2820:	4a 81       	ldd	r20, Y+2	; 0x02
    2822:	44 0f       	add	r20, r20
    2824:	59 81       	ldd	r21, Y+1	; 0x01
    2826:	45 0f       	add	r20, r21
    2828:	2e 2d       	mov	r18, r14
    282a:	b3 01       	movw	r22, r6
    282c:	8a 81       	ldd	r24, Y+2	; 0x02
    282e:	9b 81       	ldd	r25, Y+3	; 0x03
    2830:	68 1b       	sub	r22, r24
    2832:	79 0b       	sbc	r23, r25
    2834:	c2 01       	movw	r24, r4
    2836:	8a 0d       	add	r24, r10
    2838:	9b 1d       	adc	r25, r11
    283a:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    283e:	2e 2d       	mov	r18, r14
    2840:	43 2d       	mov	r20, r3
    2842:	40 0f       	add	r20, r16
    2844:	b3 01       	movw	r22, r6
    2846:	6a 19       	sub	r22, r10
    2848:	7b 09       	sbc	r23, r11
    284a:	8a 81       	ldd	r24, Y+2	; 0x02
    284c:	9b 81       	ldd	r25, Y+3	; 0x03
    284e:	84 0d       	add	r24, r4
    2850:	95 1d       	adc	r25, r5
    2852:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2856:	ff 20       	and	r15, r15
    2858:	41 f2       	breq	.-112    	; 0x27ea <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x72>
    285a:	4a 81       	ldd	r20, Y+2	; 0x02
    285c:	44 0f       	add	r20, r20
    285e:	99 81       	ldd	r25, Y+1	; 0x01
    2860:	49 0f       	add	r20, r25
    2862:	2e 2d       	mov	r18, r14
    2864:	b3 01       	movw	r22, r6
    2866:	ea 81       	ldd	r30, Y+2	; 0x02
    2868:	fb 81       	ldd	r31, Y+3	; 0x03
    286a:	6e 1b       	sub	r22, r30
    286c:	7f 0b       	sbc	r23, r31
    286e:	c2 01       	movw	r24, r4
    2870:	8a 19       	sub	r24, r10
    2872:	9b 09       	sbc	r25, r11
    2874:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2878:	2e 2d       	mov	r18, r14
    287a:	43 2d       	mov	r20, r3
    287c:	40 0f       	add	r20, r16
    287e:	b3 01       	movw	r22, r6
    2880:	6a 19       	sub	r22, r10
    2882:	7b 09       	sbc	r23, r11
    2884:	c2 01       	movw	r24, r4
    2886:	ea 81       	ldd	r30, Y+2	; 0x02
    2888:	fb 81       	ldd	r31, Y+3	; 0x03
    288a:	8e 1b       	sub	r24, r30
    288c:	9f 0b       	sbc	r25, r31
    288e:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2892:	8a 81       	ldd	r24, Y+2	; 0x02
    2894:	9b 81       	ldd	r25, Y+3	; 0x03
    2896:	a8 16       	cp	r10, r24
    2898:	b9 06       	cpc	r11, r25
    289a:	0c f4       	brge	.+2      	; 0x289e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    289c:	ac cf       	rjmp	.-168    	; 0x27f6 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    289e:	0f 90       	pop	r0
    28a0:	0f 90       	pop	r0
    28a2:	0f 90       	pop	r0
    28a4:	df 91       	pop	r29
    28a6:	cf 91       	pop	r28
    28a8:	1f 91       	pop	r17
    28aa:	0f 91       	pop	r16
    28ac:	ff 90       	pop	r15
    28ae:	ef 90       	pop	r14
    28b0:	df 90       	pop	r13
    28b2:	cf 90       	pop	r12
    28b4:	bf 90       	pop	r11
    28b6:	af 90       	pop	r10
    28b8:	9f 90       	pop	r9
    28ba:	8f 90       	pop	r8
    28bc:	7f 90       	pop	r7
    28be:	6f 90       	pop	r6
    28c0:	5f 90       	pop	r5
    28c2:	4f 90       	pop	r4
    28c4:	3f 90       	pop	r3
    28c6:	2f 90       	pop	r2
    28c8:	08 95       	ret

000028ca <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
    28ca:	af 92       	push	r10
    28cc:	bf 92       	push	r11
    28ce:	cf 92       	push	r12
    28d0:	df 92       	push	r13
    28d2:	ef 92       	push	r14
    28d4:	0f 93       	push	r16
    28d6:	1f 93       	push	r17
    28d8:	cf 93       	push	r28
    28da:	6c 01       	movw	r12, r24
    28dc:	5b 01       	movw	r10, r22
    28de:	c4 2f       	mov	r28, r20
    28e0:	e2 2e       	mov	r14, r18
    28e2:	44 0f       	add	r20, r20
    28e4:	4f 5f       	subi	r20, 0xFF	; 255
    28e6:	6c 1b       	sub	r22, r28
    28e8:	71 09       	sbc	r23, r1
    28ea:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    28ee:	10 e0       	ldi	r17, 0x00	; 0
    28f0:	00 e0       	ldi	r16, 0x00	; 0
    28f2:	23 e0       	ldi	r18, 0x03	; 3
    28f4:	4c 2f       	mov	r20, r28
    28f6:	b5 01       	movw	r22, r10
    28f8:	c6 01       	movw	r24, r12
    28fa:	0e 94 bc 13 	call	0x2778	; 0x2778 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    28fe:	cf 91       	pop	r28
    2900:	1f 91       	pop	r17
    2902:	0f 91       	pop	r16
    2904:	ef 90       	pop	r14
    2906:	df 90       	pop	r13
    2908:	cf 90       	pop	r12
    290a:	bf 90       	pop	r11
    290c:	af 90       	pop	r10
    290e:	08 95       	ret

00002910 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
    2910:	cf 92       	push	r12
    2912:	df 92       	push	r13
    2914:	ff 92       	push	r15
    2916:	0f 93       	push	r16
    2918:	1f 93       	push	r17
    291a:	cf 93       	push	r28
    291c:	df 93       	push	r29
    291e:	6c 01       	movw	r12, r24
    2920:	eb 01       	movw	r28, r22
    2922:	14 2f       	mov	r17, r20
    2924:	f2 2e       	mov	r15, r18
    2926:	60 34       	cpi	r22, 0x40	; 64
    2928:	71 05       	cpc	r23, r1
    292a:	18 f1       	brcs	.+70     	; 0x2972 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x62>
    292c:	be 01       	movw	r22, r28
    292e:	6f 0d       	add	r22, r15
    2930:	71 1d       	adc	r23, r1
    2932:	61 50       	subi	r22, 0x01	; 1
    2934:	71 09       	sbc	r23, r1
    2936:	60 34       	cpi	r22, 0x40	; 64
    2938:	71 05       	cpc	r23, r1
    293a:	28 f4       	brcc	.+10     	; 0x2946 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    293c:	20 2f       	mov	r18, r16
    293e:	41 2f       	mov	r20, r17
    2940:	c6 01       	movw	r24, r12
    2942:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2946:	20 2f       	mov	r18, r16
    2948:	4f 2d       	mov	r20, r15
    294a:	be 01       	movw	r22, r28
    294c:	c6 01       	movw	r24, r12
    294e:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2952:	c6 01       	movw	r24, r12
    2954:	81 0f       	add	r24, r17
    2956:	91 1d       	adc	r25, r1
    2958:	20 2f       	mov	r18, r16
    295a:	4f 2d       	mov	r20, r15
    295c:	be 01       	movw	r22, r28
    295e:	01 97       	sbiw	r24, 0x01	; 1
    2960:	df 91       	pop	r29
    2962:	cf 91       	pop	r28
    2964:	1f 91       	pop	r17
    2966:	0f 91       	pop	r16
    2968:	ff 90       	pop	r15
    296a:	df 90       	pop	r13
    296c:	cf 90       	pop	r12
    296e:	0c 94 8e 13 	jmp	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2972:	20 2f       	mov	r18, r16
    2974:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2978:	d9 cf       	rjmp	.-78     	; 0x292c <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x1c>

0000297a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>:
    297a:	60 34       	cpi	r22, 0x40	; 64
    297c:	71 05       	cpc	r23, r1
    297e:	10 f4       	brcc	.+4      	; 0x2984 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)+0xa>
    2980:	0c 94 7a 0f 	jmp	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2984:	08 95       	ret

00002986 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
    2986:	cf 92       	push	r12
    2988:	df 92       	push	r13
    298a:	ef 92       	push	r14
    298c:	ff 92       	push	r15
    298e:	0f 93       	push	r16
    2990:	1f 93       	push	r17
    2992:	cf 93       	push	r28
    2994:	df 93       	push	r29
    2996:	ec 01       	movw	r28, r24
    2998:	6b 01       	movw	r12, r22
    299a:	12 2f       	mov	r17, r18
    299c:	7c 01       	movw	r14, r24
    299e:	e4 0e       	add	r14, r20
    29a0:	f1 1c       	adc	r15, r1
    29a2:	8e 15       	cp	r24, r14
    29a4:	9f 05       	cpc	r25, r15
    29a6:	54 f4       	brge	.+20     	; 0x29bc <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    29a8:	20 2f       	mov	r18, r16
    29aa:	41 2f       	mov	r20, r17
    29ac:	b6 01       	movw	r22, r12
    29ae:	ce 01       	movw	r24, r28
    29b0:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    29b4:	21 96       	adiw	r28, 0x01	; 1
    29b6:	ce 15       	cp	r28, r14
    29b8:	df 05       	cpc	r29, r15
    29ba:	b1 f7       	brne	.-20     	; 0x29a8 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x22>
    29bc:	df 91       	pop	r29
    29be:	cf 91       	pop	r28
    29c0:	1f 91       	pop	r17
    29c2:	0f 91       	pop	r16
    29c4:	ff 90       	pop	r15
    29c6:	ef 90       	pop	r14
    29c8:	df 90       	pop	r13
    29ca:	cf 90       	pop	r12
    29cc:	08 95       	ret

000029ce <Arduboy2Base::fillScreen(unsigned char)>:
    29ce:	ee e3       	ldi	r30, 0x3E	; 62
    29d0:	f1 e0       	ldi	r31, 0x01	; 1
    29d2:	81 11       	cpse	r24, r1
    29d4:	8f ef       	ldi	r24, 0xFF	; 255
    29d6:	00 24       	eor	r0, r0
    29d8:	81 93       	st	Z+, r24
    29da:	81 93       	st	Z+, r24
    29dc:	81 93       	st	Z+, r24
    29de:	81 93       	st	Z+, r24
    29e0:	03 94       	inc	r0
    29e2:	d1 f7       	brne	.-12     	; 0x29d8 <Arduboy2Base::fillScreen(unsigned char)+0xa>
    29e4:	08 95       	ret

000029e6 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    29e6:	4f 92       	push	r4
    29e8:	5f 92       	push	r5
    29ea:	6f 92       	push	r6
    29ec:	7f 92       	push	r7
    29ee:	8f 92       	push	r8
    29f0:	9f 92       	push	r9
    29f2:	af 92       	push	r10
    29f4:	bf 92       	push	r11
    29f6:	cf 92       	push	r12
    29f8:	df 92       	push	r13
    29fa:	ef 92       	push	r14
    29fc:	ff 92       	push	r15
    29fe:	0f 93       	push	r16
    2a00:	1f 93       	push	r17
    2a02:	cf 93       	push	r28
    2a04:	df 93       	push	r29
    2a06:	ec 01       	movw	r28, r24
    2a08:	6b 01       	movw	r12, r22
    2a0a:	54 2e       	mov	r5, r20
    2a0c:	f2 2e       	mov	r15, r18
    2a0e:	10 2f       	mov	r17, r16
    2a10:	00 0f       	add	r16, r16
    2a12:	44 2e       	mov	r4, r20
    2a14:	40 1a       	sub	r4, r16
    2a16:	a1 2e       	mov	r10, r17
    2a18:	b1 2c       	mov	r11, r1
    2a1a:	45 01       	movw	r8, r10
    2a1c:	88 0e       	add	r8, r24
    2a1e:	99 1e       	adc	r9, r25
    2a20:	60 34       	cpi	r22, 0x40	; 64
    2a22:	71 05       	cpc	r23, r1
    2a24:	08 f4       	brcc	.+2      	; 0x2a28 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>
    2a26:	52 c0       	rjmp	.+164    	; 0x2acc <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xe6>
    2a28:	36 01       	movw	r6, r12
    2a2a:	6f 0c       	add	r6, r15
    2a2c:	71 1c       	adc	r7, r1
    2a2e:	b3 01       	movw	r22, r6
    2a30:	61 50       	subi	r22, 0x01	; 1
    2a32:	71 09       	sbc	r23, r1
    2a34:	60 34       	cpi	r22, 0x40	; 64
    2a36:	71 05       	cpc	r23, r1
    2a38:	28 f4       	brcc	.+10     	; 0x2a44 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    2a3a:	2e 2d       	mov	r18, r14
    2a3c:	44 2d       	mov	r20, r4
    2a3e:	c4 01       	movw	r24, r8
    2a40:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2a44:	f0 1a       	sub	r15, r16
    2a46:	ca 0c       	add	r12, r10
    2a48:	db 1c       	adc	r13, r11
    2a4a:	2e 2d       	mov	r18, r14
    2a4c:	4f 2d       	mov	r20, r15
    2a4e:	b6 01       	movw	r22, r12
    2a50:	ce 01       	movw	r24, r28
    2a52:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2a56:	c5 0d       	add	r28, r5
    2a58:	d1 1d       	adc	r29, r1
    2a5a:	2e 2d       	mov	r18, r14
    2a5c:	4f 2d       	mov	r20, r15
    2a5e:	b6 01       	movw	r22, r12
    2a60:	ce 01       	movw	r24, r28
    2a62:	01 97       	sbiw	r24, 0x01	; 1
    2a64:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2a68:	0e 2d       	mov	r16, r14
    2a6a:	21 e0       	ldi	r18, 0x01	; 1
    2a6c:	41 2f       	mov	r20, r17
    2a6e:	b6 01       	movw	r22, r12
    2a70:	c4 01       	movw	r24, r8
    2a72:	0e 94 b7 11 	call	0x236e	; 0x236e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2a76:	ca 19       	sub	r28, r10
    2a78:	db 09       	sbc	r29, r11
    2a7a:	21 97       	sbiw	r28, 0x01	; 1
    2a7c:	22 e0       	ldi	r18, 0x02	; 2
    2a7e:	41 2f       	mov	r20, r17
    2a80:	b6 01       	movw	r22, r12
    2a82:	ce 01       	movw	r24, r28
    2a84:	0e 94 b7 11 	call	0x236e	; 0x236e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2a88:	6a 18       	sub	r6, r10
    2a8a:	7b 08       	sbc	r7, r11
    2a8c:	81 e0       	ldi	r24, 0x01	; 1
    2a8e:	68 1a       	sub	r6, r24
    2a90:	71 08       	sbc	r7, r1
    2a92:	24 e0       	ldi	r18, 0x04	; 4
    2a94:	41 2f       	mov	r20, r17
    2a96:	b3 01       	movw	r22, r6
    2a98:	ce 01       	movw	r24, r28
    2a9a:	0e 94 b7 11 	call	0x236e	; 0x236e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2a9e:	28 e0       	ldi	r18, 0x08	; 8
    2aa0:	41 2f       	mov	r20, r17
    2aa2:	b3 01       	movw	r22, r6
    2aa4:	c4 01       	movw	r24, r8
    2aa6:	0e 94 b7 11 	call	0x236e	; 0x236e <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2aaa:	df 91       	pop	r29
    2aac:	cf 91       	pop	r28
    2aae:	1f 91       	pop	r17
    2ab0:	0f 91       	pop	r16
    2ab2:	ff 90       	pop	r15
    2ab4:	ef 90       	pop	r14
    2ab6:	df 90       	pop	r13
    2ab8:	cf 90       	pop	r12
    2aba:	bf 90       	pop	r11
    2abc:	af 90       	pop	r10
    2abe:	9f 90       	pop	r9
    2ac0:	8f 90       	pop	r8
    2ac2:	7f 90       	pop	r7
    2ac4:	6f 90       	pop	r6
    2ac6:	5f 90       	pop	r5
    2ac8:	4f 90       	pop	r4
    2aca:	08 95       	ret
    2acc:	2e 2d       	mov	r18, r14
    2ace:	44 2d       	mov	r20, r4
    2ad0:	c4 01       	movw	r24, r8
    2ad2:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2ad6:	a8 cf       	rjmp	.-176    	; 0x2a28 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>

00002ad8 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    2ad8:	4f 92       	push	r4
    2ada:	5f 92       	push	r5
    2adc:	6f 92       	push	r6
    2ade:	7f 92       	push	r7
    2ae0:	8f 92       	push	r8
    2ae2:	9f 92       	push	r9
    2ae4:	af 92       	push	r10
    2ae6:	bf 92       	push	r11
    2ae8:	cf 92       	push	r12
    2aea:	df 92       	push	r13
    2aec:	ef 92       	push	r14
    2aee:	ff 92       	push	r15
    2af0:	0f 93       	push	r16
    2af2:	1f 93       	push	r17
    2af4:	cf 93       	push	r28
    2af6:	df 93       	push	r29
    2af8:	3c 01       	movw	r6, r24
    2afa:	6b 01       	movw	r12, r22
    2afc:	54 2e       	mov	r5, r20
    2afe:	42 2e       	mov	r4, r18
    2b00:	80 2e       	mov	r8, r16
    2b02:	9e 2c       	mov	r9, r14
    2b04:	10 e0       	ldi	r17, 0x00	; 0
    2b06:	58 01       	movw	r10, r16
    2b08:	a8 0e       	add	r10, r24
    2b0a:	b9 1e       	adc	r11, r25
    2b0c:	80 2f       	mov	r24, r16
    2b0e:	88 0f       	add	r24, r24
    2b10:	e4 2e       	mov	r14, r20
    2b12:	e8 1a       	sub	r14, r24
    2b14:	ea 0c       	add	r14, r10
    2b16:	fb 2c       	mov	r15, r11
    2b18:	f1 1c       	adc	r15, r1
    2b1a:	ae 14       	cp	r10, r14
    2b1c:	bf 04       	cpc	r11, r15
    2b1e:	5c f4       	brge	.+22     	; 0x2b36 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    2b20:	e5 01       	movw	r28, r10
    2b22:	29 2d       	mov	r18, r9
    2b24:	44 2d       	mov	r20, r4
    2b26:	b6 01       	movw	r22, r12
    2b28:	ce 01       	movw	r24, r28
    2b2a:	0e 94 8e 13 	call	0x271c	; 0x271c <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2b2e:	21 96       	adiw	r28, 0x01	; 1
    2b30:	ce 15       	cp	r28, r14
    2b32:	df 05       	cpc	r29, r15
    2b34:	b1 f7       	brne	.-20     	; 0x2b22 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x4a>
    2b36:	c4 2d       	mov	r28, r4
    2b38:	d0 e0       	ldi	r29, 0x00	; 0
    2b3a:	c8 01       	movw	r24, r16
    2b3c:	88 0f       	add	r24, r24
    2b3e:	99 1f       	adc	r25, r25
    2b40:	c8 1b       	sub	r28, r24
    2b42:	d9 0b       	sbc	r29, r25
    2b44:	21 97       	sbiw	r28, 0x01	; 1
    2b46:	c0 0e       	add	r12, r16
    2b48:	d1 1e       	adc	r13, r17
    2b4a:	65 0c       	add	r6, r5
    2b4c:	71 1c       	adc	r7, r1
    2b4e:	c3 01       	movw	r24, r6
    2b50:	80 1b       	sub	r24, r16
    2b52:	91 0b       	sbc	r25, r17
    2b54:	e9 2c       	mov	r14, r9
    2b56:	8e 01       	movw	r16, r28
    2b58:	21 e0       	ldi	r18, 0x01	; 1
    2b5a:	48 2d       	mov	r20, r8
    2b5c:	b6 01       	movw	r22, r12
    2b5e:	01 97       	sbiw	r24, 0x01	; 1
    2b60:	0e 94 bc 13 	call	0x2778	; 0x2778 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    2b64:	22 e0       	ldi	r18, 0x02	; 2
    2b66:	48 2d       	mov	r20, r8
    2b68:	b6 01       	movw	r22, r12
    2b6a:	c5 01       	movw	r24, r10
    2b6c:	0e 94 bc 13 	call	0x2778	; 0x2778 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    2b70:	df 91       	pop	r29
    2b72:	cf 91       	pop	r28
    2b74:	1f 91       	pop	r17
    2b76:	0f 91       	pop	r16
    2b78:	ff 90       	pop	r15
    2b7a:	ef 90       	pop	r14
    2b7c:	df 90       	pop	r13
    2b7e:	cf 90       	pop	r12
    2b80:	bf 90       	pop	r11
    2b82:	af 90       	pop	r10
    2b84:	9f 90       	pop	r9
    2b86:	8f 90       	pop	r8
    2b88:	7f 90       	pop	r7
    2b8a:	6f 90       	pop	r6
    2b8c:	5f 90       	pop	r5
    2b8e:	4f 90       	pop	r4
    2b90:	08 95       	ret

00002b92 <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>:
    2b92:	4f 92       	push	r4
    2b94:	5f 92       	push	r5
    2b96:	6f 92       	push	r6
    2b98:	7f 92       	push	r7
    2b9a:	8f 92       	push	r8
    2b9c:	9f 92       	push	r9
    2b9e:	af 92       	push	r10
    2ba0:	bf 92       	push	r11
    2ba2:	cf 92       	push	r12
    2ba4:	ef 92       	push	r14
    2ba6:	ff 92       	push	r15
    2ba8:	0f 93       	push	r16
    2baa:	1f 93       	push	r17
    2bac:	cf 93       	push	r28
    2bae:	df 93       	push	r29
    2bb0:	ec 01       	movw	r28, r24
    2bb2:	5b 01       	movw	r10, r22
    2bb4:	4a 01       	movw	r8, r20
    2bb6:	39 01       	movw	r6, r18
    2bb8:	28 01       	movw	r4, r16
    2bba:	0c 2d       	mov	r16, r12
    2bbc:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    2bc0:	97 01       	movw	r18, r14
    2bc2:	a2 01       	movw	r20, r4
    2bc4:	b3 01       	movw	r22, r6
    2bc6:	c4 01       	movw	r24, r8
    2bc8:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    2bcc:	95 01       	movw	r18, r10
    2bce:	ae 01       	movw	r20, r28
    2bd0:	b7 01       	movw	r22, r14
    2bd2:	c2 01       	movw	r24, r4
    2bd4:	0e 94 bb 12 	call	0x2576	; 0x2576 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    2bd8:	df 91       	pop	r29
    2bda:	cf 91       	pop	r28
    2bdc:	1f 91       	pop	r17
    2bde:	0f 91       	pop	r16
    2be0:	ff 90       	pop	r15
    2be2:	ef 90       	pop	r14
    2be4:	cf 90       	pop	r12
    2be6:	bf 90       	pop	r11
    2be8:	af 90       	pop	r10
    2bea:	9f 90       	pop	r9
    2bec:	8f 90       	pop	r8
    2bee:	7f 90       	pop	r7
    2bf0:	6f 90       	pop	r6
    2bf2:	5f 90       	pop	r5
    2bf4:	4f 90       	pop	r4
    2bf6:	08 95       	ret

00002bf8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>:
    2bf8:	2f 92       	push	r2
    2bfa:	3f 92       	push	r3
    2bfc:	4f 92       	push	r4
    2bfe:	5f 92       	push	r5
    2c00:	6f 92       	push	r6
    2c02:	7f 92       	push	r7
    2c04:	8f 92       	push	r8
    2c06:	9f 92       	push	r9
    2c08:	af 92       	push	r10
    2c0a:	bf 92       	push	r11
    2c0c:	cf 92       	push	r12
    2c0e:	df 92       	push	r13
    2c10:	ef 92       	push	r14
    2c12:	ff 92       	push	r15
    2c14:	0f 93       	push	r16
    2c16:	1f 93       	push	r17
    2c18:	cf 93       	push	r28
    2c1a:	df 93       	push	r29
    2c1c:	cd b7       	in	r28, 0x3d	; 61
    2c1e:	de b7       	in	r29, 0x3e	; 62
    2c20:	61 97       	sbiw	r28, 0x11	; 17
    2c22:	0f b6       	in	r0, 0x3f	; 63
    2c24:	f8 94       	cli
    2c26:	de bf       	out	0x3e, r29	; 62
    2c28:	0f be       	out	0x3f, r0	; 63
    2c2a:	cd bf       	out	0x3d, r28	; 61
    2c2c:	5c 01       	movw	r10, r24
    2c2e:	7a 83       	std	Y+2, r23	; 0x02
    2c30:	69 83       	std	Y+1, r22	; 0x01
    2c32:	4a 01       	movw	r8, r20
    2c34:	cb 86       	std	Y+11, r12	; 0x0b
    2c36:	26 17       	cp	r18, r22
    2c38:	37 07       	cpc	r19, r23
    2c3a:	84 f5       	brge	.+96     	; 0x2c9c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xa4>
    2c3c:	e6 16       	cp	r14, r22
    2c3e:	f7 06       	cpc	r15, r23
    2c40:	0c f0       	brlt	.+2      	; 0x2c44 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x4c>
    2c42:	b8 c0       	rjmp	.+368    	; 0x2db4 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1bc>
    2c44:	e2 16       	cp	r14, r18
    2c46:	f3 06       	cpc	r15, r19
    2c48:	0c f0       	brlt	.+2      	; 0x2c4c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x54>
    2c4a:	71 c1       	rjmp	.+738    	; 0x2f2e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x336>
    2c4c:	ca 01       	movw	r24, r20
    2c4e:	80 1b       	sub	r24, r16
    2c50:	91 0b       	sbc	r25, r17
    2c52:	9e 83       	std	Y+6, r25	; 0x06
    2c54:	8d 83       	std	Y+5, r24	; 0x05
    2c56:	a9 01       	movw	r20, r18
    2c58:	4e 19       	sub	r20, r14
    2c5a:	5f 09       	sbc	r21, r15
    2c5c:	58 87       	std	Y+8, r21	; 0x08
    2c5e:	4f 83       	std	Y+7, r20	; 0x07
    2c60:	15 01       	movw	r2, r10
    2c62:	20 1a       	sub	r2, r16
    2c64:	31 0a       	sbc	r3, r17
    2c66:	49 80       	ldd	r4, Y+1	; 0x01
    2c68:	5a 80       	ldd	r5, Y+2	; 0x02
    2c6a:	4e 18       	sub	r4, r14
    2c6c:	5f 08       	sbc	r5, r15
    2c6e:	c5 01       	movw	r24, r10
    2c70:	88 19       	sub	r24, r8
    2c72:	99 09       	sbc	r25, r9
    2c74:	9c 83       	std	Y+4, r25	; 0x04
    2c76:	8b 83       	std	Y+3, r24	; 0x03
    2c78:	c9 80       	ldd	r12, Y+1	; 0x01
    2c7a:	da 80       	ldd	r13, Y+2	; 0x02
    2c7c:	c2 1a       	sub	r12, r18
    2c7e:	d3 0a       	sbc	r13, r19
    2c80:	3d 87       	std	Y+13, r19	; 0x0d
    2c82:	2c 87       	std	Y+12, r18	; 0x0c
    2c84:	9e 2d       	mov	r25, r14
    2c86:	8f 2d       	mov	r24, r15
    2c88:	e9 80       	ldd	r14, Y+1	; 0x01
    2c8a:	fa 80       	ldd	r15, Y+2	; 0x02
    2c8c:	99 83       	std	Y+1, r25	; 0x01
    2c8e:	8a 83       	std	Y+2, r24	; 0x02
    2c90:	58 01       	movw	r10, r16
    2c92:	2c 85       	ldd	r18, Y+12	; 0x0c
    2c94:	3d 85       	ldd	r19, Y+13	; 0x0d
    2c96:	21 50       	subi	r18, 0x01	; 1
    2c98:	31 09       	sbc	r19, r1
    2c9a:	37 c0       	rjmp	.+110    	; 0x2d0a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x112>
    2c9c:	e2 16       	cp	r14, r18
    2c9e:	f3 06       	cpc	r15, r19
    2ca0:	0c f0       	brlt	.+2      	; 0x2ca4 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xac>
    2ca2:	93 c0       	rjmp	.+294    	; 0x2dca <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1d2>
    2ca4:	49 81       	ldd	r20, Y+1	; 0x01
    2ca6:	5a 81       	ldd	r21, Y+2	; 0x02
    2ca8:	e4 16       	cp	r14, r20
    2caa:	f5 06       	cpc	r15, r21
    2cac:	0c f0       	brlt	.+2      	; 0x2cb0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xb8>
    2cae:	75 c0       	rjmp	.+234    	; 0x2d9a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1a2>
    2cb0:	99 81       	ldd	r25, Y+1	; 0x01
    2cb2:	8a 81       	ldd	r24, Y+2	; 0x02
    2cb4:	fa 82       	std	Y+2, r15	; 0x02
    2cb6:	e9 82       	std	Y+1, r14	; 0x01
    2cb8:	79 01       	movw	r14, r18
    2cba:	29 2f       	mov	r18, r25
    2cbc:	38 2f       	mov	r19, r24
    2cbe:	9a 2d       	mov	r25, r10
    2cc0:	8b 2d       	mov	r24, r11
    2cc2:	58 01       	movw	r10, r16
    2cc4:	84 01       	movw	r16, r8
    2cc6:	89 2e       	mov	r8, r25
    2cc8:	98 2e       	mov	r9, r24
    2cca:	a4 01       	movw	r20, r8
    2ccc:	4a 19       	sub	r20, r10
    2cce:	5b 09       	sbc	r21, r11
    2cd0:	5e 83       	std	Y+6, r21	; 0x06
    2cd2:	4d 83       	std	Y+5, r20	; 0x05
    2cd4:	c9 01       	movw	r24, r18
    2cd6:	49 81       	ldd	r20, Y+1	; 0x01
    2cd8:	5a 81       	ldd	r21, Y+2	; 0x02
    2cda:	84 1b       	sub	r24, r20
    2cdc:	95 0b       	sbc	r25, r21
    2cde:	98 87       	std	Y+8, r25	; 0x08
    2ce0:	8f 83       	std	Y+7, r24	; 0x07
    2ce2:	18 01       	movw	r2, r16
    2ce4:	2a 18       	sub	r2, r10
    2ce6:	3b 08       	sbc	r3, r11
    2ce8:	27 01       	movw	r4, r14
    2cea:	44 1a       	sub	r4, r20
    2cec:	55 0a       	sbc	r5, r21
    2cee:	c8 01       	movw	r24, r16
    2cf0:	88 19       	sub	r24, r8
    2cf2:	99 09       	sbc	r25, r9
    2cf4:	9c 83       	std	Y+4, r25	; 0x04
    2cf6:	8b 83       	std	Y+3, r24	; 0x03
    2cf8:	67 01       	movw	r12, r14
    2cfa:	c2 1a       	sub	r12, r18
    2cfc:	d3 0a       	sbc	r13, r19
    2cfe:	e2 16       	cp	r14, r18
    2d00:	f3 06       	cpc	r15, r19
    2d02:	09 f0       	breq	.+2      	; 0x2d06 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x10e>
    2d04:	37 c1       	rjmp	.+622    	; 0x2f74 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x37c>
    2d06:	fd 86       	std	Y+13, r15	; 0x0d
    2d08:	ec 86       	std	Y+12, r14	; 0x0c
    2d0a:	49 81       	ldd	r20, Y+1	; 0x01
    2d0c:	5a 81       	ldd	r21, Y+2	; 0x02
    2d0e:	24 17       	cp	r18, r20
    2d10:	35 07       	cpc	r19, r21
    2d12:	0c f4       	brge	.+2      	; 0x2d16 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x11e>
    2d14:	32 c1       	rjmp	.+612    	; 0x2f7a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x382>
    2d16:	c9 01       	movw	r24, r18
    2d18:	01 96       	adiw	r24, 0x01	; 1
    2d1a:	9a 87       	std	Y+10, r25	; 0x0a
    2d1c:	89 87       	std	Y+9, r24	; 0x09
    2d1e:	59 8b       	std	Y+17, r21	; 0x11
    2d20:	48 8b       	std	Y+16, r20	; 0x10
    2d22:	71 2c       	mov	r7, r1
    2d24:	61 2c       	mov	r6, r1
    2d26:	10 e0       	ldi	r17, 0x00	; 0
    2d28:	00 e0       	ldi	r16, 0x00	; 0
    2d2a:	ff 86       	std	Y+15, r15	; 0x0f
    2d2c:	ee 86       	std	Y+14, r14	; 0x0e
    2d2e:	fb 84       	ldd	r15, Y+11	; 0x0b
    2d30:	0b c0       	rjmp	.+22     	; 0x2d48 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2d32:	88 89       	ldd	r24, Y+16	; 0x10
    2d34:	99 89       	ldd	r25, Y+17	; 0x11
    2d36:	01 96       	adiw	r24, 0x01	; 1
    2d38:	99 8b       	std	Y+17, r25	; 0x11
    2d3a:	88 8b       	std	Y+16, r24	; 0x10
    2d3c:	29 85       	ldd	r18, Y+9	; 0x09
    2d3e:	3a 85       	ldd	r19, Y+10	; 0x0a
    2d40:	82 17       	cp	r24, r18
    2d42:	93 07       	cpc	r25, r19
    2d44:	09 f4       	brne	.+2      	; 0x2d48 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2d46:	72 c0       	rjmp	.+228    	; 0x2e2c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x234>
    2d48:	c8 01       	movw	r24, r16
    2d4a:	6f 81       	ldd	r22, Y+7	; 0x07
    2d4c:	78 85       	ldd	r23, Y+8	; 0x08
    2d4e:	0e 94 06 23 	call	0x460c	; 0x460c <__divmodhi4>
    2d52:	9b 01       	movw	r18, r22
    2d54:	2a 0d       	add	r18, r10
    2d56:	3b 1d       	adc	r19, r11
    2d58:	c3 01       	movw	r24, r6
    2d5a:	b2 01       	movw	r22, r4
    2d5c:	0e 94 06 23 	call	0x460c	; 0x460c <__divmodhi4>
    2d60:	cb 01       	movw	r24, r22
    2d62:	8a 0d       	add	r24, r10
    2d64:	9b 1d       	adc	r25, r11
    2d66:	4d 81       	ldd	r20, Y+5	; 0x05
    2d68:	5e 81       	ldd	r21, Y+6	; 0x06
    2d6a:	04 0f       	add	r16, r20
    2d6c:	15 1f       	adc	r17, r21
    2d6e:	62 0c       	add	r6, r2
    2d70:	73 1c       	adc	r7, r3
    2d72:	82 17       	cp	r24, r18
    2d74:	93 07       	cpc	r25, r19
    2d76:	1c f0       	brlt	.+6      	; 0x2d7e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x186>
    2d78:	58 2f       	mov	r21, r24
    2d7a:	c9 01       	movw	r24, r18
    2d7c:	25 2f       	mov	r18, r21
    2d7e:	48 89       	ldd	r20, Y+16	; 0x10
    2d80:	59 89       	ldd	r21, Y+17	; 0x11
    2d82:	40 34       	cpi	r20, 0x40	; 64
    2d84:	51 05       	cpc	r21, r1
    2d86:	a8 f6       	brcc	.-86     	; 0x2d32 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2d88:	41 e0       	ldi	r20, 0x01	; 1
    2d8a:	42 0f       	add	r20, r18
    2d8c:	48 1b       	sub	r20, r24
    2d8e:	2f 2d       	mov	r18, r15
    2d90:	68 89       	ldd	r22, Y+16	; 0x10
    2d92:	79 89       	ldd	r23, Y+17	; 0x11
    2d94:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2d98:	cc cf       	rjmp	.-104    	; 0x2d32 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2d9a:	92 2f       	mov	r25, r18
    2d9c:	83 2f       	mov	r24, r19
    2d9e:	9a 01       	movw	r18, r20
    2da0:	fa 82       	std	Y+2, r15	; 0x02
    2da2:	e9 82       	std	Y+1, r14	; 0x01
    2da4:	e9 2e       	mov	r14, r25
    2da6:	f8 2e       	mov	r15, r24
    2da8:	98 2d       	mov	r25, r8
    2daa:	89 2d       	mov	r24, r9
    2dac:	45 01       	movw	r8, r10
    2dae:	58 01       	movw	r10, r16
    2db0:	09 2f       	mov	r16, r25
    2db2:	18 2f       	mov	r17, r24
    2db4:	99 81       	ldd	r25, Y+1	; 0x01
    2db6:	8a 81       	ldd	r24, Y+2	; 0x02
    2db8:	3a 83       	std	Y+2, r19	; 0x02
    2dba:	29 83       	std	Y+1, r18	; 0x01
    2dbc:	29 2f       	mov	r18, r25
    2dbe:	38 2f       	mov	r19, r24
    2dc0:	9a 2d       	mov	r25, r10
    2dc2:	8b 2d       	mov	r24, r11
    2dc4:	54 01       	movw	r10, r8
    2dc6:	89 2e       	mov	r8, r25
    2dc8:	98 2e       	mov	r9, r24
    2dca:	49 81       	ldd	r20, Y+1	; 0x01
    2dcc:	5a 81       	ldd	r21, Y+2	; 0x02
    2dce:	4e 15       	cp	r20, r14
    2dd0:	5f 05       	cpc	r21, r15
    2dd2:	09 f0       	breq	.+2      	; 0x2dd6 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1de>
    2dd4:	7a cf       	rjmp	.-268    	; 0x2cca <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xd2>
    2dd6:	8a 14       	cp	r8, r10
    2dd8:	9b 04       	cpc	r9, r11
    2dda:	2c f4       	brge	.+10     	; 0x2de6 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1ee>
    2ddc:	9a 2d       	mov	r25, r10
    2dde:	8b 2d       	mov	r24, r11
    2de0:	54 01       	movw	r10, r8
    2de2:	89 2e       	mov	r8, r25
    2de4:	98 2e       	mov	r9, r24
    2de6:	0a 15       	cp	r16, r10
    2de8:	1b 05       	cpc	r17, r11
    2dea:	0c f0       	brlt	.+2      	; 0x2dee <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1f6>
    2dec:	75 c0       	rjmp	.+234    	; 0x2ed8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e0>
    2dee:	89 81       	ldd	r24, Y+1	; 0x01
    2df0:	9a 81       	ldd	r25, Y+2	; 0x02
    2df2:	80 34       	cpi	r24, 0x40	; 64
    2df4:	91 05       	cpc	r25, r1
    2df6:	08 f4       	brcc	.+2      	; 0x2dfa <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2df8:	7a c0       	rjmp	.+244    	; 0x2eee <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2dfa:	61 96       	adiw	r28, 0x11	; 17
    2dfc:	0f b6       	in	r0, 0x3f	; 63
    2dfe:	f8 94       	cli
    2e00:	de bf       	out	0x3e, r29	; 62
    2e02:	0f be       	out	0x3f, r0	; 63
    2e04:	cd bf       	out	0x3d, r28	; 61
    2e06:	df 91       	pop	r29
    2e08:	cf 91       	pop	r28
    2e0a:	1f 91       	pop	r17
    2e0c:	0f 91       	pop	r16
    2e0e:	ff 90       	pop	r15
    2e10:	ef 90       	pop	r14
    2e12:	df 90       	pop	r13
    2e14:	cf 90       	pop	r12
    2e16:	bf 90       	pop	r11
    2e18:	af 90       	pop	r10
    2e1a:	9f 90       	pop	r9
    2e1c:	8f 90       	pop	r8
    2e1e:	7f 90       	pop	r7
    2e20:	6f 90       	pop	r6
    2e22:	5f 90       	pop	r5
    2e24:	4f 90       	pop	r4
    2e26:	3f 90       	pop	r3
    2e28:	2f 90       	pop	r2
    2e2a:	08 95       	ret
    2e2c:	ee 84       	ldd	r14, Y+14	; 0x0e
    2e2e:	ff 84       	ldd	r15, Y+15	; 0x0f
    2e30:	49 81       	ldd	r20, Y+1	; 0x01
    2e32:	5a 81       	ldd	r21, Y+2	; 0x02
    2e34:	84 1b       	sub	r24, r20
    2e36:	95 0b       	sbc	r25, r21
    2e38:	82 9d       	mul	r24, r2
    2e3a:	30 01       	movw	r6, r0
    2e3c:	83 9d       	mul	r24, r3
    2e3e:	70 0c       	add	r7, r0
    2e40:	92 9d       	mul	r25, r2
    2e42:	70 0c       	add	r7, r0
    2e44:	11 24       	eor	r1, r1
    2e46:	88 89       	ldd	r24, Y+16	; 0x10
    2e48:	99 89       	ldd	r25, Y+17	; 0x11
    2e4a:	2c 85       	ldd	r18, Y+12	; 0x0c
    2e4c:	3d 85       	ldd	r19, Y+13	; 0x0d
    2e4e:	82 1b       	sub	r24, r18
    2e50:	93 0b       	sbc	r25, r19
    2e52:	4b 81       	ldd	r20, Y+3	; 0x03
    2e54:	5c 81       	ldd	r21, Y+4	; 0x04
    2e56:	84 9f       	mul	r24, r20
    2e58:	80 01       	movw	r16, r0
    2e5a:	85 9f       	mul	r24, r21
    2e5c:	10 0d       	add	r17, r0
    2e5e:	94 9f       	mul	r25, r20
    2e60:	10 0d       	add	r17, r0
    2e62:	11 24       	eor	r1, r1
    2e64:	88 89       	ldd	r24, Y+16	; 0x10
    2e66:	99 89       	ldd	r25, Y+17	; 0x11
    2e68:	e8 16       	cp	r14, r24
    2e6a:	f9 06       	cpc	r15, r25
    2e6c:	34 f2       	brlt	.-116    	; 0x2dfa <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2e6e:	9f ef       	ldi	r25, 0xFF	; 255
    2e70:	e9 1a       	sub	r14, r25
    2e72:	f9 0a       	sbc	r15, r25
    2e74:	09 c0       	rjmp	.+18     	; 0x2e88 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2e76:	88 89       	ldd	r24, Y+16	; 0x10
    2e78:	99 89       	ldd	r25, Y+17	; 0x11
    2e7a:	01 96       	adiw	r24, 0x01	; 1
    2e7c:	99 8b       	std	Y+17, r25	; 0x11
    2e7e:	88 8b       	std	Y+16, r24	; 0x10
    2e80:	8e 15       	cp	r24, r14
    2e82:	9f 05       	cpc	r25, r15
    2e84:	09 f4       	brne	.+2      	; 0x2e88 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2e86:	b9 cf       	rjmp	.-142    	; 0x2dfa <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2e88:	c8 01       	movw	r24, r16
    2e8a:	b6 01       	movw	r22, r12
    2e8c:	0e 94 06 23 	call	0x460c	; 0x460c <__divmodhi4>
    2e90:	9b 01       	movw	r18, r22
    2e92:	28 0d       	add	r18, r8
    2e94:	39 1d       	adc	r19, r9
    2e96:	c3 01       	movw	r24, r6
    2e98:	b2 01       	movw	r22, r4
    2e9a:	0e 94 06 23 	call	0x460c	; 0x460c <__divmodhi4>
    2e9e:	cb 01       	movw	r24, r22
    2ea0:	8a 0d       	add	r24, r10
    2ea2:	9b 1d       	adc	r25, r11
    2ea4:	4b 81       	ldd	r20, Y+3	; 0x03
    2ea6:	5c 81       	ldd	r21, Y+4	; 0x04
    2ea8:	04 0f       	add	r16, r20
    2eaa:	15 1f       	adc	r17, r21
    2eac:	62 0c       	add	r6, r2
    2eae:	73 1c       	adc	r7, r3
    2eb0:	82 17       	cp	r24, r18
    2eb2:	93 07       	cpc	r25, r19
    2eb4:	1c f0       	brlt	.+6      	; 0x2ebc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2c4>
    2eb6:	58 2f       	mov	r21, r24
    2eb8:	c9 01       	movw	r24, r18
    2eba:	25 2f       	mov	r18, r21
    2ebc:	48 89       	ldd	r20, Y+16	; 0x10
    2ebe:	59 89       	ldd	r21, Y+17	; 0x11
    2ec0:	40 34       	cpi	r20, 0x40	; 64
    2ec2:	51 05       	cpc	r21, r1
    2ec4:	c0 f6       	brcc	.-80     	; 0x2e76 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2ec6:	41 e0       	ldi	r20, 0x01	; 1
    2ec8:	42 0f       	add	r20, r18
    2eca:	48 1b       	sub	r20, r24
    2ecc:	2b 85       	ldd	r18, Y+11	; 0x0b
    2ece:	68 89       	ldd	r22, Y+16	; 0x10
    2ed0:	79 89       	ldd	r23, Y+17	; 0x11
    2ed2:	0e 94 7a 0f 	call	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2ed6:	cf cf       	rjmp	.-98     	; 0x2e76 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2ed8:	80 16       	cp	r8, r16
    2eda:	91 06       	cpc	r9, r17
    2edc:	0c f4       	brge	.+2      	; 0x2ee0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e8>
    2ede:	48 01       	movw	r8, r16
    2ee0:	85 01       	movw	r16, r10
    2ee2:	89 81       	ldd	r24, Y+1	; 0x01
    2ee4:	9a 81       	ldd	r25, Y+2	; 0x02
    2ee6:	80 34       	cpi	r24, 0x40	; 64
    2ee8:	91 05       	cpc	r25, r1
    2eea:	08 f0       	brcs	.+2      	; 0x2eee <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2eec:	86 cf       	rjmp	.-244    	; 0x2dfa <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2eee:	41 e0       	ldi	r20, 0x01	; 1
    2ef0:	48 0d       	add	r20, r8
    2ef2:	40 1b       	sub	r20, r16
    2ef4:	2b 85       	ldd	r18, Y+11	; 0x0b
    2ef6:	bc 01       	movw	r22, r24
    2ef8:	c8 01       	movw	r24, r16
    2efa:	61 96       	adiw	r28, 0x11	; 17
    2efc:	0f b6       	in	r0, 0x3f	; 63
    2efe:	f8 94       	cli
    2f00:	de bf       	out	0x3e, r29	; 62
    2f02:	0f be       	out	0x3f, r0	; 63
    2f04:	cd bf       	out	0x3d, r28	; 61
    2f06:	df 91       	pop	r29
    2f08:	cf 91       	pop	r28
    2f0a:	1f 91       	pop	r17
    2f0c:	0f 91       	pop	r16
    2f0e:	ff 90       	pop	r15
    2f10:	ef 90       	pop	r14
    2f12:	df 90       	pop	r13
    2f14:	cf 90       	pop	r12
    2f16:	bf 90       	pop	r11
    2f18:	af 90       	pop	r10
    2f1a:	9f 90       	pop	r9
    2f1c:	8f 90       	pop	r8
    2f1e:	7f 90       	pop	r7
    2f20:	6f 90       	pop	r6
    2f22:	5f 90       	pop	r5
    2f24:	4f 90       	pop	r4
    2f26:	3f 90       	pop	r3
    2f28:	2f 90       	pop	r2
    2f2a:	0c 94 7a 0f 	jmp	0x1ef4	; 0x1ef4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2f2e:	a8 01       	movw	r20, r16
    2f30:	48 19       	sub	r20, r8
    2f32:	59 09       	sbc	r21, r9
    2f34:	5e 83       	std	Y+6, r21	; 0x06
    2f36:	4d 83       	std	Y+5, r20	; 0x05
    2f38:	c7 01       	movw	r24, r14
    2f3a:	82 1b       	sub	r24, r18
    2f3c:	93 0b       	sbc	r25, r19
    2f3e:	98 87       	std	Y+8, r25	; 0x08
    2f40:	8f 83       	std	Y+7, r24	; 0x07
    2f42:	15 01       	movw	r2, r10
    2f44:	28 18       	sub	r2, r8
    2f46:	39 08       	sbc	r3, r9
    2f48:	49 80       	ldd	r4, Y+1	; 0x01
    2f4a:	5a 80       	ldd	r5, Y+2	; 0x02
    2f4c:	42 1a       	sub	r4, r18
    2f4e:	53 0a       	sbc	r5, r19
    2f50:	a5 01       	movw	r20, r10
    2f52:	40 1b       	sub	r20, r16
    2f54:	51 0b       	sbc	r21, r17
    2f56:	5c 83       	std	Y+4, r21	; 0x04
    2f58:	4b 83       	std	Y+3, r20	; 0x03
    2f5a:	c9 80       	ldd	r12, Y+1	; 0x01
    2f5c:	da 80       	ldd	r13, Y+2	; 0x02
    2f5e:	ce 18       	sub	r12, r14
    2f60:	df 08       	sbc	r13, r15
    2f62:	fd 86       	std	Y+13, r15	; 0x0d
    2f64:	ec 86       	std	Y+12, r14	; 0x0c
    2f66:	e9 80       	ldd	r14, Y+1	; 0x01
    2f68:	fa 80       	ldd	r15, Y+2	; 0x02
    2f6a:	3a 83       	std	Y+2, r19	; 0x02
    2f6c:	29 83       	std	Y+1, r18	; 0x01
    2f6e:	54 01       	movw	r10, r8
    2f70:	48 01       	movw	r8, r16
    2f72:	8f ce       	rjmp	.-738    	; 0x2c92 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2f74:	3d 87       	std	Y+13, r19	; 0x0d
    2f76:	2c 87       	std	Y+12, r18	; 0x0c
    2f78:	8c ce       	rjmp	.-744    	; 0x2c92 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2f7a:	89 81       	ldd	r24, Y+1	; 0x01
    2f7c:	9a 81       	ldd	r25, Y+2	; 0x02
    2f7e:	99 8b       	std	Y+17, r25	; 0x11
    2f80:	88 8b       	std	Y+16, r24	; 0x10
    2f82:	71 2c       	mov	r7, r1
    2f84:	61 2c       	mov	r6, r1
    2f86:	5f cf       	rjmp	.-322    	; 0x2e46 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x24e>

00002f88 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2f88:	2f 92       	push	r2
    2f8a:	3f 92       	push	r3
    2f8c:	4f 92       	push	r4
    2f8e:	5f 92       	push	r5
    2f90:	6f 92       	push	r6
    2f92:	7f 92       	push	r7
    2f94:	8f 92       	push	r8
    2f96:	9f 92       	push	r9
    2f98:	af 92       	push	r10
    2f9a:	bf 92       	push	r11
    2f9c:	cf 92       	push	r12
    2f9e:	df 92       	push	r13
    2fa0:	ef 92       	push	r14
    2fa2:	ff 92       	push	r15
    2fa4:	0f 93       	push	r16
    2fa6:	1f 93       	push	r17
    2fa8:	cf 93       	push	r28
    2faa:	df 93       	push	r29
    2fac:	9e 2c       	mov	r9, r14
    2fae:	30 e0       	ldi	r19, 0x00	; 0
    2fb0:	f9 01       	movw	r30, r18
    2fb2:	e8 0f       	add	r30, r24
    2fb4:	f9 1f       	adc	r31, r25
    2fb6:	1e 16       	cp	r1, r30
    2fb8:	1f 06       	cpc	r1, r31
    2fba:	0c f0       	brlt	.+2      	; 0x2fbe <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x36>
    2fbc:	c0 c0       	rjmp	.+384    	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2fbe:	80 38       	cpi	r24, 0x80	; 128
    2fc0:	91 05       	cpc	r25, r1
    2fc2:	0c f0       	brlt	.+2      	; 0x2fc6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e>
    2fc4:	bc c0       	rjmp	.+376    	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2fc6:	fb 01       	movw	r30, r22
    2fc8:	e0 0f       	add	r30, r16
    2fca:	f1 1d       	adc	r31, r1
    2fcc:	1e 16       	cp	r1, r30
    2fce:	1f 06       	cpc	r1, r31
    2fd0:	0c f0       	brlt	.+2      	; 0x2fd4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4c>
    2fd2:	b5 c0       	rjmp	.+362    	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2fd4:	60 34       	cpi	r22, 0x40	; 64
    2fd6:	71 05       	cpc	r23, r1
    2fd8:	0c f0       	brlt	.+2      	; 0x2fdc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x54>
    2fda:	b1 c0       	rjmp	.+354    	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2fdc:	7b 01       	movw	r14, r22
    2fde:	77 ff       	sbrs	r23, 7
    2fe0:	04 c0       	rjmp	.+8      	; 0x2fea <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x62>
    2fe2:	ee 24       	eor	r14, r14
    2fe4:	ff 24       	eor	r15, r15
    2fe6:	e6 1a       	sub	r14, r22
    2fe8:	f7 0a       	sbc	r15, r23
    2fea:	e7 e0       	ldi	r30, 0x07	; 7
    2fec:	ee 22       	and	r14, r30
    2fee:	ff 24       	eor	r15, r15
    2ff0:	db 01       	movw	r26, r22
    2ff2:	77 fd       	sbrc	r23, 7
    2ff4:	17 96       	adiw	r26, 0x07	; 7
    2ff6:	b5 95       	asr	r27
    2ff8:	a7 95       	ror	r26
    2ffa:	b5 95       	asr	r27
    2ffc:	a7 95       	ror	r26
    2ffe:	b5 95       	asr	r27
    3000:	a7 95       	ror	r26
    3002:	77 ff       	sbrs	r23, 7
    3004:	07 c0       	rjmp	.+14     	; 0x3014 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x8c>
    3006:	11 97       	sbiw	r26, 0x01	; 1
    3008:	68 e0       	ldi	r22, 0x08	; 8
    300a:	70 e0       	ldi	r23, 0x00	; 0
    300c:	fb 01       	movw	r30, r22
    300e:	ee 19       	sub	r30, r14
    3010:	ff 09       	sbc	r31, r15
    3012:	7f 01       	movw	r14, r30
    3014:	60 2e       	mov	r6, r16
    3016:	66 94       	lsr	r6
    3018:	66 94       	lsr	r6
    301a:	66 94       	lsr	r6
    301c:	71 2c       	mov	r7, r1
    301e:	07 70       	andi	r16, 0x07	; 7
    3020:	09 f4       	brne	.+2      	; 0x3024 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9c>
    3022:	ce c0       	rjmp	.+412    	; 0x31c0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    3024:	ff ef       	ldi	r31, 0xFF	; 255
    3026:	6f 1a       	sub	r6, r31
    3028:	7f 0a       	sbc	r7, r31
    302a:	8d 01       	movw	r16, r26
    302c:	0f 5f       	subi	r16, 0xFF	; 255
    302e:	1f 4f       	sbci	r17, 0xFF	; 255
    3030:	16 95       	lsr	r17
    3032:	10 2f       	mov	r17, r16
    3034:	00 27       	eor	r16, r16
    3036:	17 95       	ror	r17
    3038:	07 95       	ror	r16
    303a:	08 0f       	add	r16, r24
    303c:	19 1f       	adc	r17, r25
    303e:	02 5c       	subi	r16, 0xC2	; 194
    3040:	1e 4f       	sbci	r17, 0xFE	; 254
    3042:	ba 01       	movw	r22, r20
    3044:	ad 01       	movw	r20, r26
    3046:	41 50       	subi	r20, 0x01	; 1
    3048:	51 09       	sbc	r21, r1
    304a:	64 0e       	add	r6, r20
    304c:	75 1e       	adc	r7, r21
    304e:	40 e8       	ldi	r20, 0x80	; 128
    3050:	50 e0       	ldi	r21, 0x00	; 0
    3052:	5a 01       	movw	r10, r20
    3054:	a8 1a       	sub	r10, r24
    3056:	b9 0a       	sbc	r11, r25
    3058:	48 e0       	ldi	r20, 0x08	; 8
    305a:	50 e0       	ldi	r21, 0x00	; 0
    305c:	2a 01       	movw	r4, r20
    305e:	4e 18       	sub	r4, r14
    3060:	5f 08       	sbc	r5, r15
    3062:	af 3f       	cpi	r26, 0xFF	; 255
    3064:	4f ef       	ldi	r20, 0xFF	; 255
    3066:	b4 07       	cpc	r27, r20
    3068:	0c f4       	brge	.+2      	; 0x306c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe4>
    306a:	5d c0       	rjmp	.+186    	; 0x3126 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    306c:	21 15       	cp	r18, r1
    306e:	31 05       	cpc	r19, r1
    3070:	09 f4       	brne	.+2      	; 0x3074 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xec>
    3072:	59 c0       	rjmp	.+178    	; 0x3126 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    3074:	e8 01       	movw	r28, r16
    3076:	c0 58       	subi	r28, 0x80	; 128
    3078:	d1 09       	sbc	r29, r1
    307a:	50 e0       	ldi	r21, 0x00	; 0
    307c:	40 e0       	ldi	r20, 0x00	; 0
    307e:	26 c0       	rjmp	.+76     	; 0x30cc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x144>
    3080:	88 80       	ld	r8, Y
    3082:	1a 01       	movw	r2, r20
    3084:	26 0e       	add	r2, r22
    3086:	37 1e       	adc	r3, r23
    3088:	f1 e0       	ldi	r31, 0x01	; 1
    308a:	9f 16       	cp	r9, r31
    308c:	09 f4       	brne	.+2      	; 0x3090 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x108>
    308e:	6a c0       	rjmp	.+212    	; 0x3164 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1dc>
    3090:	f1 01       	movw	r30, r2
    3092:	91 10       	cpse	r9, r1
    3094:	71 c0       	rjmp	.+226    	; 0x3178 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f0>
    3096:	c4 90       	lpm	r12, Z
    3098:	d1 2c       	mov	r13, r1
    309a:	0e 2c       	mov	r0, r14
    309c:	02 c0       	rjmp	.+4      	; 0x30a2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x11a>
    309e:	cc 0c       	add	r12, r12
    30a0:	dd 1c       	adc	r13, r13
    30a2:	0a 94       	dec	r0
    30a4:	e2 f7       	brpl	.-8      	; 0x309e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x116>
    30a6:	c0 94       	com	r12
    30a8:	d0 94       	com	r13
    30aa:	c8 20       	and	r12, r8
    30ac:	c8 82       	st	Y, r12
    30ae:	e1 14       	cp	r14, r1
    30b0:	f1 04       	cpc	r15, r1
    30b2:	19 f0       	breq	.+6      	; 0x30ba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    30b4:	a7 30       	cpi	r26, 0x07	; 7
    30b6:	b1 05       	cpc	r27, r1
    30b8:	b9 f4       	brne	.+46     	; 0x30e8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x160>
    30ba:	4f 5f       	subi	r20, 0xFF	; 255
    30bc:	5f 4f       	sbci	r21, 0xFF	; 255
    30be:	24 17       	cp	r18, r20
    30c0:	35 07       	cpc	r19, r21
    30c2:	89 f1       	breq	.+98     	; 0x3126 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    30c4:	21 96       	adiw	r28, 0x01	; 1
    30c6:	4a 15       	cp	r20, r10
    30c8:	5b 05       	cpc	r21, r11
    30ca:	69 f1       	breq	.+90     	; 0x3126 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    30cc:	fa 01       	movw	r30, r20
    30ce:	e8 0f       	add	r30, r24
    30d0:	f9 1f       	adc	r31, r25
    30d2:	f7 fd       	sbrc	r31, 7
    30d4:	f2 cf       	rjmp	.-28     	; 0x30ba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    30d6:	af 3f       	cpi	r26, 0xFF	; 255
    30d8:	ba 07       	cpc	r27, r26
    30da:	91 f6       	brne	.-92     	; 0x3080 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xf8>
    30dc:	e1 14       	cp	r14, r1
    30de:	f1 04       	cpc	r15, r1
    30e0:	61 f3       	breq	.-40     	; 0x30ba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    30e2:	1a 01       	movw	r2, r20
    30e4:	26 0e       	add	r2, r22
    30e6:	37 1e       	adc	r3, r23
    30e8:	68 01       	movw	r12, r16
    30ea:	c4 0e       	add	r12, r20
    30ec:	d5 1e       	adc	r13, r21
    30ee:	f6 01       	movw	r30, r12
    30f0:	80 80       	ld	r8, Z
    30f2:	f1 e0       	ldi	r31, 0x01	; 1
    30f4:	9f 16       	cp	r9, r31
    30f6:	09 f4       	brne	.+2      	; 0x30fa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x172>
    30f8:	48 c0       	rjmp	.+144    	; 0x318a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x202>
    30fa:	f1 01       	movw	r30, r2
    30fc:	91 10       	cpse	r9, r1
    30fe:	53 c0       	rjmp	.+166    	; 0x31a6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    3100:	24 90       	lpm	r2, Z
    3102:	e2 2d       	mov	r30, r2
    3104:	f0 e0       	ldi	r31, 0x00	; 0
    3106:	04 2c       	mov	r0, r4
    3108:	02 c0       	rjmp	.+4      	; 0x310e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x186>
    310a:	f5 95       	asr	r31
    310c:	e7 95       	ror	r30
    310e:	0a 94       	dec	r0
    3110:	e2 f7       	brpl	.-8      	; 0x310a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x182>
    3112:	e0 95       	com	r30
    3114:	f0 95       	com	r31
    3116:	8e 22       	and	r8, r30
    3118:	f6 01       	movw	r30, r12
    311a:	80 82       	st	Z, r8
    311c:	4f 5f       	subi	r20, 0xFF	; 255
    311e:	5f 4f       	sbci	r21, 0xFF	; 255
    3120:	24 17       	cp	r18, r20
    3122:	35 07       	cpc	r19, r21
    3124:	79 f6       	brne	.-98     	; 0x30c4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13c>
    3126:	a6 15       	cp	r26, r6
    3128:	b7 05       	cpc	r27, r7
    312a:	49 f0       	breq	.+18     	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    312c:	11 96       	adiw	r26, 0x01	; 1
    312e:	00 58       	subi	r16, 0x80	; 128
    3130:	1f 4f       	sbci	r17, 0xFF	; 255
    3132:	62 0f       	add	r22, r18
    3134:	73 1f       	adc	r23, r19
    3136:	a8 30       	cpi	r26, 0x08	; 8
    3138:	b1 05       	cpc	r27, r1
    313a:	09 f0       	breq	.+2      	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    313c:	92 cf       	rjmp	.-220    	; 0x3062 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xda>
    313e:	df 91       	pop	r29
    3140:	cf 91       	pop	r28
    3142:	1f 91       	pop	r17
    3144:	0f 91       	pop	r16
    3146:	ff 90       	pop	r15
    3148:	ef 90       	pop	r14
    314a:	df 90       	pop	r13
    314c:	cf 90       	pop	r12
    314e:	bf 90       	pop	r11
    3150:	af 90       	pop	r10
    3152:	9f 90       	pop	r9
    3154:	8f 90       	pop	r8
    3156:	7f 90       	pop	r7
    3158:	6f 90       	pop	r6
    315a:	5f 90       	pop	r5
    315c:	4f 90       	pop	r4
    315e:	3f 90       	pop	r3
    3160:	2f 90       	pop	r2
    3162:	08 95       	ret
    3164:	f1 01       	movw	r30, r2
    3166:	c4 90       	lpm	r12, Z
    3168:	0e 2c       	mov	r0, r14
    316a:	01 c0       	rjmp	.+2      	; 0x316e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e6>
    316c:	cc 0c       	add	r12, r12
    316e:	0a 94       	dec	r0
    3170:	ea f7       	brpl	.-6      	; 0x316c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e4>
    3172:	c8 28       	or	r12, r8
    3174:	c8 82       	st	Y, r12
    3176:	9b cf       	rjmp	.-202    	; 0x30ae <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    3178:	c4 90       	lpm	r12, Z
    317a:	0e 2c       	mov	r0, r14
    317c:	01 c0       	rjmp	.+2      	; 0x3180 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f8>
    317e:	cc 0c       	add	r12, r12
    3180:	0a 94       	dec	r0
    3182:	ea f7       	brpl	.-6      	; 0x317e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    3184:	c8 24       	eor	r12, r8
    3186:	c8 82       	st	Y, r12
    3188:	92 cf       	rjmp	.-220    	; 0x30ae <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    318a:	f1 01       	movw	r30, r2
    318c:	24 90       	lpm	r2, Z
    318e:	e2 2d       	mov	r30, r2
    3190:	f0 e0       	ldi	r31, 0x00	; 0
    3192:	04 2c       	mov	r0, r4
    3194:	02 c0       	rjmp	.+4      	; 0x319a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x212>
    3196:	f5 95       	asr	r31
    3198:	e7 95       	ror	r30
    319a:	0a 94       	dec	r0
    319c:	e2 f7       	brpl	.-8      	; 0x3196 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20e>
    319e:	8e 2a       	or	r8, r30
    31a0:	f6 01       	movw	r30, r12
    31a2:	80 82       	st	Z, r8
    31a4:	8a cf       	rjmp	.-236    	; 0x30ba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    31a6:	24 90       	lpm	r2, Z
    31a8:	e2 2d       	mov	r30, r2
    31aa:	f0 e0       	ldi	r31, 0x00	; 0
    31ac:	04 2c       	mov	r0, r4
    31ae:	02 c0       	rjmp	.+4      	; 0x31b4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22c>
    31b0:	f5 95       	asr	r31
    31b2:	e7 95       	ror	r30
    31b4:	0a 94       	dec	r0
    31b6:	e2 f7       	brpl	.-8      	; 0x31b0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x228>
    31b8:	8e 26       	eor	r8, r30
    31ba:	f6 01       	movw	r30, r12
    31bc:	80 82       	st	Z, r8
    31be:	7d cf       	rjmp	.-262    	; 0x30ba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    31c0:	61 14       	cp	r6, r1
    31c2:	71 04       	cpc	r7, r1
    31c4:	09 f0       	breq	.+2      	; 0x31c8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x240>
    31c6:	31 cf       	rjmp	.-414    	; 0x302a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa2>
    31c8:	ba cf       	rjmp	.-140    	; 0x313e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>

000031ca <Arduboy2Base::display()>:
    31ca:	60 e0       	ldi	r22, 0x00	; 0
    31cc:	8e e3       	ldi	r24, 0x3E	; 62
    31ce:	91 e0       	ldi	r25, 0x01	; 1
    31d0:	0c 94 f9 1a 	jmp	0x35f2	; 0x35f2 <Arduboy2Core::paintScreen(unsigned char*, bool)>

000031d4 <Arduboy2Base::display(bool)>:
    31d4:	68 2f       	mov	r22, r24
    31d6:	8e e3       	ldi	r24, 0x3E	; 62
    31d8:	91 e0       	ldi	r25, 0x01	; 1
    31da:	0c 94 f9 1a 	jmp	0x35f2	; 0x35f2 <Arduboy2Core::paintScreen(unsigned char*, bool)>

000031de <Arduboy2Base::getBuffer()>:
    31de:	8e e3       	ldi	r24, 0x3E	; 62
    31e0:	91 e0       	ldi	r25, 0x01	; 1
    31e2:	08 95       	ret

000031e4 <Arduboy2Base::pressed(unsigned char)>:
    31e4:	cf 93       	push	r28
    31e6:	c8 2f       	mov	r28, r24
    31e8:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
    31ec:	98 2f       	mov	r25, r24
    31ee:	9c 23       	and	r25, r28
    31f0:	81 e0       	ldi	r24, 0x01	; 1
    31f2:	9c 13       	cpse	r25, r28
    31f4:	80 e0       	ldi	r24, 0x00	; 0
    31f6:	cf 91       	pop	r28
    31f8:	08 95       	ret

000031fa <Arduboy2Base::anyPressed(unsigned char)>:
    31fa:	cf 93       	push	r28
    31fc:	c8 2f       	mov	r28, r24
    31fe:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
    3202:	c8 23       	and	r28, r24
    3204:	81 e0       	ldi	r24, 0x01	; 1
    3206:	09 f4       	brne	.+2      	; 0x320a <Arduboy2Base::anyPressed(unsigned char)+0x10>
    3208:	80 e0       	ldi	r24, 0x00	; 0
    320a:	cf 91       	pop	r28
    320c:	08 95       	ret

0000320e <Arduboy2Base::notPressed(unsigned char)>:
    320e:	cf 93       	push	r28
    3210:	c8 2f       	mov	r28, r24
    3212:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
    3216:	c8 23       	and	r28, r24
    3218:	81 e0       	ldi	r24, 0x01	; 1
    321a:	09 f0       	breq	.+2      	; 0x321e <Arduboy2Base::notPressed(unsigned char)+0x10>
    321c:	80 e0       	ldi	r24, 0x00	; 0
    321e:	cf 91       	pop	r28
    3220:	08 95       	ret

00003222 <Arduboy2Base::pollButtons()>:
    3222:	80 91 3d 01 	lds	r24, 0x013D	; 0x80013d <Arduboy2Base::currentButtonState>
    3226:	80 93 3c 01 	sts	0x013C, r24	; 0x80013c <Arduboy2Base::previousButtonState>
    322a:	0e 94 07 1b 	call	0x360e	; 0x360e <Arduboy2Core::buttonsState()>
    322e:	80 93 3d 01 	sts	0x013D, r24	; 0x80013d <Arduboy2Base::currentButtonState>
    3232:	08 95       	ret

00003234 <Arduboy2Base::justPressed(unsigned char)>:
    3234:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <Arduboy2Base::previousButtonState>
    3238:	98 23       	and	r25, r24
    323a:	31 f4       	brne	.+12     	; 0x3248 <Arduboy2Base::justPressed(unsigned char)+0x14>
    323c:	90 91 3d 01 	lds	r25, 0x013D	; 0x80013d <Arduboy2Base::currentButtonState>
    3240:	98 23       	and	r25, r24
    3242:	81 e0       	ldi	r24, 0x01	; 1
    3244:	09 f0       	breq	.+2      	; 0x3248 <Arduboy2Base::justPressed(unsigned char)+0x14>
    3246:	08 95       	ret
    3248:	80 e0       	ldi	r24, 0x00	; 0
    324a:	08 95       	ret

0000324c <Arduboy2Base::justReleased(unsigned char)>:
    324c:	90 91 3c 01 	lds	r25, 0x013C	; 0x80013c <Arduboy2Base::previousButtonState>
    3250:	98 23       	and	r25, r24
    3252:	31 f0       	breq	.+12     	; 0x3260 <Arduboy2Base::justReleased(unsigned char)+0x14>
    3254:	90 91 3d 01 	lds	r25, 0x013D	; 0x80013d <Arduboy2Base::currentButtonState>
    3258:	98 23       	and	r25, r24
    325a:	81 e0       	ldi	r24, 0x01	; 1
    325c:	09 f4       	brne	.+2      	; 0x3260 <Arduboy2Base::justReleased(unsigned char)+0x14>
    325e:	08 95       	ret
    3260:	80 e0       	ldi	r24, 0x00	; 0
    3262:	08 95       	ret

00003264 <Arduboy2Base::collide(Rect, Rect)>:
    3264:	ef 92       	push	r14
    3266:	ff 92       	push	r15
    3268:	0f 93       	push	r16
    326a:	1f 93       	push	r17
    326c:	cf 93       	push	r28
    326e:	df 93       	push	r29
    3270:	cd b7       	in	r28, 0x3d	; 61
    3272:	de b7       	in	r29, 0x3e	; 62
    3274:	2c 97       	sbiw	r28, 0x0c	; 12
    3276:	0f b6       	in	r0, 0x3f	; 63
    3278:	f8 94       	cli
    327a:	de bf       	out	0x3e, r29	; 62
    327c:	0f be       	out	0x3f, r0	; 63
    327e:	cd bf       	out	0x3d, r28	; 61
    3280:	49 83       	std	Y+1, r20	; 0x01
    3282:	5a 83       	std	Y+2, r21	; 0x02
    3284:	6b 83       	std	Y+3, r22	; 0x03
    3286:	7c 83       	std	Y+4, r23	; 0x04
    3288:	9e 83       	std	Y+6, r25	; 0x06
    328a:	ef 82       	std	Y+7, r14	; 0x07
    328c:	f8 86       	std	Y+8, r15	; 0x08
    328e:	09 87       	std	Y+9, r16	; 0x09
    3290:	1a 87       	std	Y+10, r17	; 0x0a
    3292:	2b 87       	std	Y+11, r18	; 0x0b
    3294:	3c 87       	std	Y+12, r19	; 0x0c
    3296:	29 81       	ldd	r18, Y+1	; 0x01
    3298:	3a 81       	ldd	r19, Y+2	; 0x02
    329a:	4f 81       	ldd	r20, Y+7	; 0x07
    329c:	58 85       	ldd	r21, Y+8	; 0x08
    329e:	82 0f       	add	r24, r18
    32a0:	93 2f       	mov	r25, r19
    32a2:	91 1d       	adc	r25, r1
    32a4:	48 17       	cp	r20, r24
    32a6:	59 07       	cpc	r21, r25
    32a8:	34 f4       	brge	.+12     	; 0x32b6 <Arduboy2Base::collide(Rect, Rect)+0x52>
    32aa:	8b 85       	ldd	r24, Y+11	; 0x0b
    32ac:	48 0f       	add	r20, r24
    32ae:	51 1d       	adc	r21, r1
    32b0:	24 17       	cp	r18, r20
    32b2:	35 07       	cpc	r19, r21
    32b4:	74 f0       	brlt	.+28     	; 0x32d2 <Arduboy2Base::collide(Rect, Rect)+0x6e>
    32b6:	80 e0       	ldi	r24, 0x00	; 0
    32b8:	2c 96       	adiw	r28, 0x0c	; 12
    32ba:	0f b6       	in	r0, 0x3f	; 63
    32bc:	f8 94       	cli
    32be:	de bf       	out	0x3e, r29	; 62
    32c0:	0f be       	out	0x3f, r0	; 63
    32c2:	cd bf       	out	0x3d, r28	; 61
    32c4:	df 91       	pop	r29
    32c6:	cf 91       	pop	r28
    32c8:	1f 91       	pop	r17
    32ca:	0f 91       	pop	r16
    32cc:	ff 90       	pop	r15
    32ce:	ef 90       	pop	r14
    32d0:	08 95       	ret
    32d2:	2b 81       	ldd	r18, Y+3	; 0x03
    32d4:	3c 81       	ldd	r19, Y+4	; 0x04
    32d6:	49 85       	ldd	r20, Y+9	; 0x09
    32d8:	5a 85       	ldd	r21, Y+10	; 0x0a
    32da:	8e 81       	ldd	r24, Y+6	; 0x06
    32dc:	82 0f       	add	r24, r18
    32de:	93 2f       	mov	r25, r19
    32e0:	91 1d       	adc	r25, r1
    32e2:	48 17       	cp	r20, r24
    32e4:	59 07       	cpc	r21, r25
    32e6:	3c f7       	brge	.-50     	; 0x32b6 <Arduboy2Base::collide(Rect, Rect)+0x52>
    32e8:	8c 85       	ldd	r24, Y+12	; 0x0c
    32ea:	48 0f       	add	r20, r24
    32ec:	51 1d       	adc	r21, r1
    32ee:	81 e0       	ldi	r24, 0x01	; 1
    32f0:	24 17       	cp	r18, r20
    32f2:	35 07       	cpc	r19, r21
    32f4:	0c f3       	brlt	.-62     	; 0x32b8 <Arduboy2Base::collide(Rect, Rect)+0x54>
    32f6:	df cf       	rjmp	.-66     	; 0x32b6 <Arduboy2Base::collide(Rect, Rect)+0x52>

000032f8 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    32f8:	2f 92       	push	r2
    32fa:	3f 92       	push	r3
    32fc:	4f 92       	push	r4
    32fe:	5f 92       	push	r5
    3300:	6f 92       	push	r6
    3302:	7f 92       	push	r7
    3304:	8f 92       	push	r8
    3306:	9f 92       	push	r9
    3308:	af 92       	push	r10
    330a:	bf 92       	push	r11
    330c:	cf 92       	push	r12
    330e:	df 92       	push	r13
    3310:	ef 92       	push	r14
    3312:	ff 92       	push	r15
    3314:	0f 93       	push	r16
    3316:	1f 93       	push	r17
    3318:	cf 93       	push	r28
    331a:	df 93       	push	r29
    331c:	cd b7       	in	r28, 0x3d	; 61
    331e:	de b7       	in	r29, 0x3e	; 62
    3320:	2d 97       	sbiw	r28, 0x0d	; 13
    3322:	0f b6       	in	r0, 0x3f	; 63
    3324:	f8 94       	cli
    3326:	de bf       	out	0x3e, r29	; 62
    3328:	0f be       	out	0x3f, r0	; 63
    332a:	cd bf       	out	0x3d, r28	; 61
    332c:	79 87       	std	Y+9, r23	; 0x09
    332e:	68 87       	std	Y+8, r22	; 0x08
    3330:	2c 87       	std	Y+12, r18	; 0x0c
    3332:	09 83       	std	Y+1, r16	; 0x01
    3334:	25 e0       	ldi	r18, 0x05	; 5
    3336:	42 9f       	mul	r20, r18
    3338:	a0 01       	movw	r20, r0
    333a:	11 24       	eor	r1, r1
    333c:	fa 01       	movw	r30, r20
    333e:	e2 57       	subi	r30, 0x72	; 114
    3340:	fe 4f       	sbci	r31, 0xFE	; 254
    3342:	fd 83       	std	Y+5, r31	; 0x05
    3344:	ec 83       	std	Y+4, r30	; 0x04
    3346:	6e 2c       	mov	r6, r14
    3348:	71 2c       	mov	r7, r1
    334a:	1c 01       	movw	r2, r24
    334c:	8f ef       	ldi	r24, 0xFF	; 255
    334e:	8e 0d       	add	r24, r14
    3350:	28 2f       	mov	r18, r24
    3352:	30 e0       	ldi	r19, 0x00	; 0
    3354:	3f 83       	std	Y+7, r19	; 0x07
    3356:	2e 83       	std	Y+6, r18	; 0x06
    3358:	41 01       	movw	r8, r2
    335a:	3f ef       	ldi	r19, 0xFF	; 255
    335c:	83 1a       	sub	r8, r19
    335e:	93 0a       	sbc	r9, r19
    3360:	8e 81       	ldd	r24, Y+6	; 0x06
    3362:	9f 81       	ldd	r25, Y+7	; 0x07
    3364:	88 0e       	add	r8, r24
    3366:	99 1e       	adc	r9, r25
    3368:	1b 82       	std	Y+3, r1	; 0x03
    336a:	fb 01       	movw	r30, r22
    336c:	31 96       	adiw	r30, 0x01	; 1
    336e:	fb 87       	std	Y+11, r31	; 0x0b
    3370:	ea 87       	std	Y+10, r30	; 0x0a
    3372:	ea 82       	std	Y+2, r14	; 0x02
    3374:	ec 84       	ldd	r14, Y+12	; 0x0c
    3376:	fb 81       	ldd	r31, Y+3	; 0x03
    3378:	f1 2c       	mov	r15, r1
    337a:	f5 30       	cpi	r31, 0x05	; 5
    337c:	41 f0       	breq	.+16     	; 0x338e <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x96>
    337e:	8c 81       	ldd	r24, Y+4	; 0x04
    3380:	9d 81       	ldd	r25, Y+5	; 0x05
    3382:	01 96       	adiw	r24, 0x01	; 1
    3384:	ec 81       	ldd	r30, Y+4	; 0x04
    3386:	fd 81       	ldd	r31, Y+5	; 0x05
    3388:	f4 90       	lpm	r15, Z
    338a:	9d 83       	std	Y+5, r25	; 0x05
    338c:	8c 83       	std	Y+4, r24	; 0x04
    338e:	c8 84       	ldd	r12, Y+8	; 0x08
    3390:	d9 84       	ldd	r13, Y+9	; 0x09
    3392:	aa 84       	ldd	r10, Y+10	; 0x0a
    3394:	bb 84       	ldd	r11, Y+11	; 0x0b
    3396:	2e 81       	ldd	r18, Y+6	; 0x06
    3398:	3f 81       	ldd	r19, Y+7	; 0x07
    339a:	a2 0e       	add	r10, r18
    339c:	b3 1e       	adc	r11, r19
    339e:	88 e0       	ldi	r24, 0x08	; 8
    33a0:	58 2e       	mov	r5, r24
    33a2:	8f 2d       	mov	r24, r15
    33a4:	81 70       	andi	r24, 0x01	; 1
    33a6:	f0 fc       	sbrc	r15, 0
    33a8:	03 c0       	rjmp	.+6      	; 0x33b0 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xb8>
    33aa:	39 81       	ldd	r19, Y+1	; 0x01
    33ac:	3e 15       	cp	r19, r14
    33ae:	f9 f0       	breq	.+62     	; 0x33ee <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    33b0:	9a 81       	ldd	r25, Y+2	; 0x02
    33b2:	99 23       	and	r25, r25
    33b4:	e1 f0       	breq	.+56     	; 0x33ee <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    33b6:	49 80       	ldd	r4, Y+1	; 0x01
    33b8:	81 11       	cpse	r24, r1
    33ba:	4e 2c       	mov	r4, r14
    33bc:	81 01       	movw	r16, r2
    33be:	dd 86       	std	Y+13, r13	; 0x0d
    33c0:	cc 86       	std	Y+12, r12	; 0x0c
    33c2:	00 38       	cpi	r16, 0x80	; 128
    33c4:	11 05       	cpc	r17, r1
    33c6:	28 f4       	brcc	.+10     	; 0x33d2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>
    33c8:	ec 85       	ldd	r30, Y+12	; 0x0c
    33ca:	fd 85       	ldd	r31, Y+13	; 0x0d
    33cc:	e0 34       	cpi	r30, 0x40	; 64
    33ce:	f1 05       	cpc	r31, r1
    33d0:	c8 f1       	brcs	.+114    	; 0x3444 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x14c>
    33d2:	2c 85       	ldd	r18, Y+12	; 0x0c
    33d4:	3d 85       	ldd	r19, Y+13	; 0x0d
    33d6:	2f 5f       	subi	r18, 0xFF	; 255
    33d8:	3f 4f       	sbci	r19, 0xFF	; 255
    33da:	3d 87       	std	Y+13, r19	; 0x0d
    33dc:	2c 87       	std	Y+12, r18	; 0x0c
    33de:	2a 15       	cp	r18, r10
    33e0:	3b 05       	cpc	r19, r11
    33e2:	79 f7       	brne	.-34     	; 0x33c2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xca>
    33e4:	0f 5f       	subi	r16, 0xFF	; 255
    33e6:	1f 4f       	sbci	r17, 0xFF	; 255
    33e8:	80 16       	cp	r8, r16
    33ea:	91 06       	cpc	r9, r17
    33ec:	41 f7       	brne	.-48     	; 0x33be <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xc6>
    33ee:	f6 94       	lsr	r15
    33f0:	5a 94       	dec	r5
    33f2:	a6 0c       	add	r10, r6
    33f4:	b7 1c       	adc	r11, r7
    33f6:	c6 0c       	add	r12, r6
    33f8:	d7 1c       	adc	r13, r7
    33fa:	51 10       	cpse	r5, r1
    33fc:	d2 cf       	rjmp	.-92     	; 0x33a2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xaa>
    33fe:	3b 81       	ldd	r19, Y+3	; 0x03
    3400:	3f 5f       	subi	r19, 0xFF	; 255
    3402:	3b 83       	std	Y+3, r19	; 0x03
    3404:	86 0c       	add	r8, r6
    3406:	97 1c       	adc	r9, r7
    3408:	26 0c       	add	r2, r6
    340a:	37 1c       	adc	r3, r7
    340c:	36 30       	cpi	r19, 0x06	; 6
    340e:	09 f0       	breq	.+2      	; 0x3412 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x11a>
    3410:	b2 cf       	rjmp	.-156    	; 0x3376 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x7e>
    3412:	2d 96       	adiw	r28, 0x0d	; 13
    3414:	0f b6       	in	r0, 0x3f	; 63
    3416:	f8 94       	cli
    3418:	de bf       	out	0x3e, r29	; 62
    341a:	0f be       	out	0x3f, r0	; 63
    341c:	cd bf       	out	0x3d, r28	; 61
    341e:	df 91       	pop	r29
    3420:	cf 91       	pop	r28
    3422:	1f 91       	pop	r17
    3424:	0f 91       	pop	r16
    3426:	ff 90       	pop	r15
    3428:	ef 90       	pop	r14
    342a:	df 90       	pop	r13
    342c:	cf 90       	pop	r12
    342e:	bf 90       	pop	r11
    3430:	af 90       	pop	r10
    3432:	9f 90       	pop	r9
    3434:	8f 90       	pop	r8
    3436:	7f 90       	pop	r7
    3438:	6f 90       	pop	r6
    343a:	5f 90       	pop	r5
    343c:	4f 90       	pop	r4
    343e:	3f 90       	pop	r3
    3440:	2f 90       	pop	r2
    3442:	08 95       	ret
    3444:	44 2d       	mov	r20, r4
    3446:	bf 01       	movw	r22, r30
    3448:	c8 01       	movw	r24, r16
    344a:	0e 94 61 0f 	call	0x1ec2	; 0x1ec2 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    344e:	c1 cf       	rjmp	.-126    	; 0x33d2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>

00003450 <Arduboy2::write(unsigned char)>:
    3450:	ef 92       	push	r14
    3452:	0f 93       	push	r16
    3454:	1f 93       	push	r17
    3456:	6d 30       	cpi	r22, 0x0D	; 13
    3458:	09 f4       	brne	.+2      	; 0x345c <Arduboy2::write(unsigned char)+0xc>
    345a:	64 c0       	rjmp	.+200    	; 0x3524 <Arduboy2::write(unsigned char)+0xd4>
    345c:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    3460:	6a 30       	cpi	r22, 0x0A	; 10
    3462:	09 f4       	brne	.+2      	; 0x3466 <Arduboy2::write(unsigned char)+0x16>
    3464:	44 c0       	rjmp	.+136    	; 0x34ee <Arduboy2::write(unsigned char)+0x9e>
    3466:	20 91 3a 01 	lds	r18, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    346a:	30 91 3b 01 	lds	r19, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    346e:	c9 01       	movw	r24, r18
    3470:	40 91 36 01 	lds	r20, 0x0136	; 0x800136 <Arduboy2::textWrap>
    3474:	44 23       	and	r20, r20
    3476:	d9 f0       	breq	.+54     	; 0x34ae <Arduboy2::write(unsigned char)+0x5e>
    3478:	8e 2d       	mov	r24, r14
    347a:	90 e0       	ldi	r25, 0x00	; 0
    347c:	1e 2d       	mov	r17, r14
    347e:	7b ef       	ldi	r23, 0xFB	; 251
    3480:	71 03       	mulsu	r23, r17
    3482:	a0 01       	movw	r20, r0
    3484:	11 24       	eor	r1, r1
    3486:	40 58       	subi	r20, 0x80	; 128
    3488:	5f 4f       	sbci	r21, 0xFF	; 255
    348a:	42 17       	cp	r20, r18
    348c:	53 07       	cpc	r21, r19
    348e:	ac f1       	brlt	.+106    	; 0x34fa <Arduboy2::write(unsigned char)+0xaa>
    3490:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    3494:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    3498:	6a 30       	cpi	r22, 0x0A	; 10
    349a:	49 f4       	brne	.+18     	; 0x34ae <Arduboy2::write(unsigned char)+0x5e>
    349c:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <Arduboy2::textRaw>
    34a0:	88 23       	and	r24, r24
    34a2:	f9 f0       	breq	.+62     	; 0x34e2 <Arduboy2::write(unsigned char)+0x92>
    34a4:	20 91 3a 01 	lds	r18, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    34a8:	30 91 3b 01 	lds	r19, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    34ac:	c9 01       	movw	r24, r18
    34ae:	46 2f       	mov	r20, r22
    34b0:	60 91 38 01 	lds	r22, 0x0138	; 0x800138 <Arduboy2::cursor_y>
    34b4:	70 91 39 01 	lds	r23, 0x0139	; 0x800139 <Arduboy2::cursor_y+0x1>
    34b8:	00 91 37 01 	lds	r16, 0x0137	; 0x800137 <Arduboy2::textBackground>
    34bc:	20 91 08 01 	lds	r18, 0x0108	; 0x800108 <Arduboy2::textColor>
    34c0:	0e 94 7c 19 	call	0x32f8	; 0x32f8 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    34c4:	20 91 07 01 	lds	r18, 0x0107	; 0x800107 <Arduboy2::textSize>
    34c8:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    34cc:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    34d0:	16 e0       	ldi	r17, 0x06	; 6
    34d2:	21 9f       	mul	r18, r17
    34d4:	80 0d       	add	r24, r0
    34d6:	91 1d       	adc	r25, r1
    34d8:	11 24       	eor	r1, r1
    34da:	90 93 3b 01 	sts	0x013B, r25	; 0x80013b <Arduboy2::cursor_x+0x1>
    34de:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <Arduboy2::cursor_x>
    34e2:	81 e0       	ldi	r24, 0x01	; 1
    34e4:	90 e0       	ldi	r25, 0x00	; 0
    34e6:	1f 91       	pop	r17
    34e8:	0f 91       	pop	r16
    34ea:	ef 90       	pop	r14
    34ec:	08 95       	ret
    34ee:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <Arduboy2::textRaw>
    34f2:	81 11       	cpse	r24, r1
    34f4:	1e c0       	rjmp	.+60     	; 0x3532 <Arduboy2::write(unsigned char)+0xe2>
    34f6:	8e 2d       	mov	r24, r14
    34f8:	90 e0       	ldi	r25, 0x00	; 0
    34fa:	10 92 3b 01 	sts	0x013B, r1	; 0x80013b <Arduboy2::cursor_x+0x1>
    34fe:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <Arduboy2::cursor_x>
    3502:	88 0f       	add	r24, r24
    3504:	99 1f       	adc	r25, r25
    3506:	88 0f       	add	r24, r24
    3508:	99 1f       	adc	r25, r25
    350a:	88 0f       	add	r24, r24
    350c:	99 1f       	adc	r25, r25
    350e:	20 91 38 01 	lds	r18, 0x0138	; 0x800138 <Arduboy2::cursor_y>
    3512:	30 91 39 01 	lds	r19, 0x0139	; 0x800139 <Arduboy2::cursor_y+0x1>
    3516:	82 0f       	add	r24, r18
    3518:	93 1f       	adc	r25, r19
    351a:	90 93 39 01 	sts	0x0139, r25	; 0x800139 <Arduboy2::cursor_y+0x1>
    351e:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <Arduboy2::cursor_y>
    3522:	b6 cf       	rjmp	.-148    	; 0x3490 <Arduboy2::write(unsigned char)+0x40>
    3524:	80 91 35 01 	lds	r24, 0x0135	; 0x800135 <Arduboy2::textRaw>
    3528:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    352c:	81 11       	cpse	r24, r1
    352e:	9b cf       	rjmp	.-202    	; 0x3466 <Arduboy2::write(unsigned char)+0x16>
    3530:	d8 cf       	rjmp	.-80     	; 0x34e2 <Arduboy2::write(unsigned char)+0x92>
    3532:	20 91 3a 01 	lds	r18, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    3536:	30 91 3b 01 	lds	r19, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    353a:	c9 01       	movw	r24, r18
    353c:	40 91 36 01 	lds	r20, 0x0136	; 0x800136 <Arduboy2::textWrap>
    3540:	44 23       	and	r20, r20
    3542:	09 f4       	brne	.+2      	; 0x3546 <Arduboy2::write(unsigned char)+0xf6>
    3544:	b4 cf       	rjmp	.-152    	; 0x34ae <Arduboy2::write(unsigned char)+0x5e>
    3546:	8e 2d       	mov	r24, r14
    3548:	90 e0       	ldi	r25, 0x00	; 0
    354a:	7e 2d       	mov	r23, r14
    354c:	1b ef       	ldi	r17, 0xFB	; 251
    354e:	17 03       	mulsu	r17, r23
    3550:	a0 01       	movw	r20, r0
    3552:	11 24       	eor	r1, r1
    3554:	40 58       	subi	r20, 0x80	; 128
    3556:	5f 4f       	sbci	r21, 0xFF	; 255
    3558:	42 17       	cp	r20, r18
    355a:	53 07       	cpc	r21, r19
    355c:	74 f2       	brlt	.-100    	; 0x34fa <Arduboy2::write(unsigned char)+0xaa>
    355e:	a6 cf       	rjmp	.-180    	; 0x34ac <Arduboy2::write(unsigned char)+0x5c>

00003560 <Arduboy2::setCursor(int, int)>:
    3560:	90 93 3b 01 	sts	0x013B, r25	; 0x80013b <Arduboy2::cursor_x+0x1>
    3564:	80 93 3a 01 	sts	0x013A, r24	; 0x80013a <Arduboy2::cursor_x>
    3568:	70 93 39 01 	sts	0x0139, r23	; 0x800139 <Arduboy2::cursor_y+0x1>
    356c:	60 93 38 01 	sts	0x0138, r22	; 0x800138 <Arduboy2::cursor_y>
    3570:	08 95       	ret

00003572 <Arduboy2::getCursorX()>:
    3572:	80 91 3a 01 	lds	r24, 0x013A	; 0x80013a <Arduboy2::cursor_x>
    3576:	90 91 3b 01 	lds	r25, 0x013B	; 0x80013b <Arduboy2::cursor_x+0x1>
    357a:	08 95       	ret

0000357c <Arduboy2::getCursorY()>:
    357c:	80 91 38 01 	lds	r24, 0x0138	; 0x800138 <Arduboy2::cursor_y>
    3580:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2::cursor_y+0x1>
    3584:	08 95       	ret

00003586 <Arduboy2::setTextSize(unsigned char)>:
    3586:	81 11       	cpse	r24, r1
    3588:	01 c0       	rjmp	.+2      	; 0x358c <Arduboy2::setTextSize(unsigned char)+0x6>
    358a:	81 e0       	ldi	r24, 0x01	; 1
    358c:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <Arduboy2::textSize>
    3590:	08 95       	ret

00003592 <Arduboy2::setTextWrap(bool)>:
    3592:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::textWrap>
    3596:	08 95       	ret

00003598 <Arduboy2::clear()>:
    3598:	80 e0       	ldi	r24, 0x00	; 0
    359a:	ee e3       	ldi	r30, 0x3E	; 62
    359c:	f1 e0       	ldi	r31, 0x01	; 1
    359e:	81 11       	cpse	r24, r1
    35a0:	8f ef       	ldi	r24, 0xFF	; 255
    35a2:	00 24       	eor	r0, r0
    35a4:	81 93       	st	Z+, r24
    35a6:	81 93       	st	Z+, r24
    35a8:	81 93       	st	Z+, r24
    35aa:	81 93       	st	Z+, r24
    35ac:	03 94       	inc	r0
    35ae:	d1 f7       	brne	.-12     	; 0x35a4 <Arduboy2::clear()+0xc>
    35b0:	10 92 39 01 	sts	0x0139, r1	; 0x800139 <Arduboy2::cursor_y+0x1>
    35b4:	10 92 38 01 	sts	0x0138, r1	; 0x800138 <Arduboy2::cursor_y>
    35b8:	10 92 3b 01 	sts	0x013B, r1	; 0x80013b <Arduboy2::cursor_x+0x1>
    35bc:	10 92 3a 01 	sts	0x013A, r1	; 0x80013a <Arduboy2::cursor_x>
    35c0:	08 95       	ret

000035c2 <Arduboy2Core::bootPins()>:
    35c2:	85 b1       	in	r24, 0x05	; 5
    35c4:	80 6f       	ori	r24, 0xF0	; 240
    35c6:	85 b9       	out	0x05, r24	; 5
    35c8:	84 b1       	in	r24, 0x04	; 4
    35ca:	87 7e       	andi	r24, 0xE7	; 231
    35cc:	84 b9       	out	0x04, r24	; 4
    35ce:	84 b1       	in	r24, 0x04	; 4
    35d0:	87 6e       	ori	r24, 0xE7	; 231
    35d2:	84 b9       	out	0x04, r24	; 4
    35d4:	5e 9a       	sbi	0x0b, 6	; 11
    35d6:	5f 98       	cbi	0x0b, 7	; 11
    35d8:	8a b1       	in	r24, 0x0a	; 10
    35da:	80 6d       	ori	r24, 0xD0	; 208
    35dc:	8a b9       	out	0x0a, r24	; 10
    35de:	76 9a       	sbi	0x0e, 6	; 14
    35e0:	6e 98       	cbi	0x0d, 6	; 13
    35e2:	81 b3       	in	r24, 0x11	; 17
    35e4:	80 6f       	ori	r24, 0xF0	; 240
    35e6:	81 bb       	out	0x11, r24	; 17
    35e8:	89 98       	cbi	0x11, 1	; 17
    35ea:	80 b3       	in	r24, 0x10	; 16
    35ec:	8d 70       	andi	r24, 0x0D	; 13
    35ee:	80 bb       	out	0x10, r24	; 16
    35f0:	08 95       	ret

000035f2 <Arduboy2Core::paintScreen(unsigned char*, bool)>:
    35f2:	dc 01       	movw	r26, r24
    35f4:	e0 e0       	ldi	r30, 0x00	; 0
    35f6:	f8 e0       	ldi	r31, 0x08	; 8
    35f8:	0c 90       	ld	r0, X
    35fa:	0e bc       	out	0x2e, r0	; 46
    35fc:	61 11       	cpse	r22, r1
    35fe:	01 2c       	mov	r0, r1
    3600:	31 97       	sbiw	r30, 0x01	; 1
    3602:	e0 fd       	sbrc	r30, 0
    3604:	fd cf       	rjmp	.-6      	; 0x3600 <Arduboy2Core::paintScreen(unsigned char*, bool)+0xe>
    3606:	0d 92       	st	X+, r0
    3608:	b9 f7       	brne	.-18     	; 0x35f8 <Arduboy2Core::paintScreen(unsigned char*, bool)+0x6>
    360a:	0d b4       	in	r0, 0x2d	; 45
    360c:	08 95       	ret

0000360e <Arduboy2Core::buttonsState()>:
    360e:	8f b1       	in	r24, 0x0f	; 15
    3610:	80 95       	com	r24
    3612:	80 7f       	andi	r24, 0xF0	; 240
    3614:	66 9b       	sbis	0x0c, 6	; 12
    3616:	88 60       	ori	r24, 0x08	; 8
    3618:	1c 9b       	sbis	0x03, 4	; 3
    361a:	84 60       	ori	r24, 0x04	; 4
    361c:	08 95       	ret

0000361e <Arduboy2Core::delayShort(unsigned int)>:
    361e:	bc 01       	movw	r22, r24
    3620:	90 e0       	ldi	r25, 0x00	; 0
    3622:	80 e0       	ldi	r24, 0x00	; 0
    3624:	0c 94 1f 22 	jmp	0x443e	; 0x443e <delay>

00003628 <Arduboy2Core::bootOLED()>:
    3628:	85 e0       	ldi	r24, 0x05	; 5
    362a:	90 e0       	ldi	r25, 0x00	; 0
    362c:	0e 94 0f 1b 	call	0x361e	; 0x361e <Arduboy2Core::delayShort(unsigned int)>
    3630:	5f 9a       	sbi	0x0b, 7	; 11
    3632:	85 e0       	ldi	r24, 0x05	; 5
    3634:	90 e0       	ldi	r25, 0x00	; 0
    3636:	0e 94 0f 1b 	call	0x361e	; 0x361e <Arduboy2Core::delayShort(unsigned int)>
    363a:	5e 98       	cbi	0x0b, 6	; 11
    363c:	5c 98       	cbi	0x0b, 4	; 11
    363e:	e1 e8       	ldi	r30, 0x81	; 129
    3640:	f1 e0       	ldi	r31, 0x01	; 1
    3642:	84 91       	lpm	r24, Z
    3644:	8e bd       	out	0x2e, r24	; 46
    3646:	00 00       	nop
    3648:	0d b4       	in	r0, 0x2d	; 45
    364a:	07 fe       	sbrs	r0, 7
    364c:	fd cf       	rjmp	.-6      	; 0x3648 <Arduboy2Core::bootOLED()+0x20>
    364e:	31 96       	adiw	r30, 0x01	; 1
    3650:	81 e0       	ldi	r24, 0x01	; 1
    3652:	ee 38       	cpi	r30, 0x8E	; 142
    3654:	f8 07       	cpc	r31, r24
    3656:	a9 f7       	brne	.-22     	; 0x3642 <Arduboy2Core::bootOLED()+0x1a>
    3658:	5c 9a       	sbi	0x0b, 4	; 11
    365a:	08 95       	ret

0000365c <Arduboy2Core::boot()>:
    365c:	81 ec       	ldi	r24, 0xC1	; 193
    365e:	80 93 7c 00 	sts	0x007C, r24	; 0x80007c <__TEXT_REGION_LENGTH__+0x7f807c>
    3662:	0e 94 e1 1a 	call	0x35c2	; 0x35c2 <Arduboy2Core::bootPins()>
    3666:	80 e5       	ldi	r24, 0x50	; 80
    3668:	8c bd       	out	0x2c, r24	; 44
    366a:	81 e0       	ldi	r24, 0x01	; 1
    366c:	8d bd       	out	0x2d, r24	; 45
    366e:	0e 94 14 1b 	call	0x3628	; 0x3628 <Arduboy2Core::bootOLED()>
    3672:	81 e8       	ldi	r24, 0x81	; 129
    3674:	80 93 64 00 	sts	0x0064, r24	; 0x800064 <__TEXT_REGION_LENGTH__+0x7f8064>
    3678:	e5 e6       	ldi	r30, 0x65	; 101
    367a:	f0 e0       	ldi	r31, 0x00	; 0
    367c:	80 81       	ld	r24, Z
    367e:	81 60       	ori	r24, 0x01	; 1
    3680:	80 83       	st	Z, r24
    3682:	08 95       	ret

00003684 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    3684:	2f 92       	push	r2
    3686:	3f 92       	push	r3
    3688:	4f 92       	push	r4
    368a:	5f 92       	push	r5
    368c:	6f 92       	push	r6
    368e:	7f 92       	push	r7
    3690:	8f 92       	push	r8
    3692:	9f 92       	push	r9
    3694:	af 92       	push	r10
    3696:	bf 92       	push	r11
    3698:	cf 92       	push	r12
    369a:	df 92       	push	r13
    369c:	ef 92       	push	r14
    369e:	ff 92       	push	r15
    36a0:	0f 93       	push	r16
    36a2:	1f 93       	push	r17
    36a4:	cf 93       	push	r28
    36a6:	df 93       	push	r29
    36a8:	00 d0       	rcall	.+0      	; 0x36aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26>
    36aa:	00 d0       	rcall	.+0      	; 0x36ac <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28>
    36ac:	00 d0       	rcall	.+0      	; 0x36ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a>
    36ae:	cd b7       	in	r28, 0x3d	; 61
    36b0:	de b7       	in	r29, 0x3e	; 62
    36b2:	80 2e       	mov	r8, r16
    36b4:	91 2c       	mov	r9, r1
    36b6:	f4 01       	movw	r30, r8
    36b8:	e8 0f       	add	r30, r24
    36ba:	f9 1f       	adc	r31, r25
    36bc:	1e 16       	cp	r1, r30
    36be:	1f 06       	cpc	r1, r31
    36c0:	0c f0       	brlt	.+2      	; 0x36c4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x40>
    36c2:	c7 c0       	rjmp	.+398    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36c4:	80 38       	cpi	r24, 0x80	; 128
    36c6:	91 05       	cpc	r25, r1
    36c8:	0c f0       	brlt	.+2      	; 0x36cc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x48>
    36ca:	c3 c0       	rjmp	.+390    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36cc:	db 01       	movw	r26, r22
    36ce:	ae 0d       	add	r26, r14
    36d0:	b1 1d       	adc	r27, r1
    36d2:	1a 16       	cp	r1, r26
    36d4:	1b 06       	cpc	r1, r27
    36d6:	0c f0       	brlt	.+2      	; 0x36da <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x56>
    36d8:	bc c0       	rjmp	.+376    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36da:	60 34       	cpi	r22, 0x40	; 64
    36dc:	71 05       	cpc	r23, r1
    36de:	0c f0       	brlt	.+2      	; 0x36e2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x5e>
    36e0:	b8 c0       	rjmp	.+368    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36e2:	41 15       	cp	r20, r1
    36e4:	51 05       	cpc	r21, r1
    36e6:	09 f4       	brne	.+2      	; 0x36ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x66>
    36e8:	b4 c0       	rjmp	.+360    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36ea:	16 2f       	mov	r17, r22
    36ec:	17 70       	andi	r17, 0x07	; 7
    36ee:	61 2e       	mov	r6, r17
    36f0:	db 01       	movw	r26, r22
    36f2:	77 fd       	sbrc	r23, 7
    36f4:	17 96       	adiw	r26, 0x07	; 7
    36f6:	b5 95       	asr	r27
    36f8:	a7 95       	ror	r26
    36fa:	b5 95       	asr	r27
    36fc:	a7 95       	ror	r26
    36fe:	b5 95       	asr	r27
    3700:	a7 95       	ror	r26
    3702:	7a 2e       	mov	r7, r26
    3704:	77 fd       	sbrc	r23, 7
    3706:	29 c1       	rjmp	.+594    	; 0x395a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d6>
    3708:	60 e0       	ldi	r22, 0x00	; 0
    370a:	b0 e0       	ldi	r27, 0x00	; 0
    370c:	a0 e0       	ldi	r26, 0x00	; 0
    370e:	97 ff       	sbrs	r25, 7
    3710:	05 c0       	rjmp	.+10     	; 0x371c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x98>
    3712:	aa 27       	eor	r26, r26
    3714:	bb 27       	eor	r27, r27
    3716:	a8 1b       	sub	r26, r24
    3718:	b9 0b       	sbc	r27, r25
    371a:	6a 2f       	mov	r22, r26
    371c:	50 2e       	mov	r5, r16
    371e:	56 1a       	sub	r5, r22
    3720:	e0 38       	cpi	r30, 0x80	; 128
    3722:	f1 05       	cpc	r31, r1
    3724:	0c f0       	brlt	.+2      	; 0x3728 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    3726:	b4 c0       	rjmp	.+360    	; 0x3890 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20c>
    3728:	e7 2d       	mov	r30, r7
    372a:	07 2c       	mov	r0, r7
    372c:	00 0c       	add	r0, r0
    372e:	ff 0b       	sbc	r31, r31
    3730:	f7 2c       	mov	r15, r7
    3732:	6f ef       	ldi	r22, 0xFF	; 255
    3734:	76 16       	cp	r7, r22
    3736:	0c f4       	brge	.+2      	; 0x373a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb6>
    3738:	01 c1       	rjmp	.+514    	; 0x393c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2b8>
    373a:	ba 83       	std	Y+2, r27	; 0x02
    373c:	a9 83       	std	Y+1, r26	; 0x01
    373e:	bf 01       	movw	r22, r30
    3740:	10 e0       	ldi	r17, 0x00	; 0
    3742:	44 24       	eor	r4, r4
    3744:	43 94       	inc	r4
    3746:	0e 2d       	mov	r16, r14
    3748:	07 70       	andi	r16, 0x07	; 7
    374a:	09 f4       	brne	.+2      	; 0x374e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    374c:	9f c0       	rjmp	.+318    	; 0x388c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x208>
    374e:	e6 94       	lsr	r14
    3750:	e6 94       	lsr	r14
    3752:	e6 94       	lsr	r14
    3754:	e4 0c       	add	r14, r4
    3756:	ee 0d       	add	r30, r14
    3758:	f1 1d       	adc	r31, r1
    375a:	39 97       	sbiw	r30, 0x09	; 9
    375c:	0c f0       	brlt	.+2      	; 0x3760 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    375e:	92 c0       	rjmp	.+292    	; 0x3884 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x200>
    3760:	4e 2c       	mov	r4, r14
    3762:	41 1a       	sub	r4, r17
    3764:	76 95       	lsr	r23
    3766:	76 2f       	mov	r23, r22
    3768:	66 27       	eor	r22, r22
    376a:	77 95       	ror	r23
    376c:	67 95       	ror	r22
    376e:	86 0f       	add	r24, r22
    3770:	97 1f       	adc	r25, r23
    3772:	8a 0f       	add	r24, r26
    3774:	9b 1f       	adc	r25, r27
    3776:	09 81       	ldd	r16, Y+1	; 0x01
    3778:	1a 81       	ldd	r17, Y+2	; 0x02
    377a:	40 0f       	add	r20, r16
    377c:	51 1f       	adc	r21, r17
    377e:	a6 2d       	mov	r26, r6
    3780:	06 2c       	mov	r0, r6
    3782:	00 0c       	add	r0, r0
    3784:	bb 0b       	sbc	r27, r27
    3786:	13 e0       	ldi	r17, 0x03	; 3
    3788:	c1 16       	cp	r12, r17
    378a:	09 f4       	brne	.+2      	; 0x378e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10a>
    378c:	b0 c1       	rjmp	.+864    	; 0x3aee <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x46a>
    378e:	1c 15       	cp	r17, r12
    3790:	08 f4       	brcc	.+2      	; 0x3794 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x110>
    3792:	83 c0       	rjmp	.+262    	; 0x389a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3794:	61 e0       	ldi	r22, 0x01	; 1
    3796:	c6 16       	cp	r12, r22
    3798:	09 f4       	brne	.+2      	; 0x379c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x118>
    379a:	2d c1       	rjmp	.+602    	; 0x39f6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x372>
    379c:	72 e0       	ldi	r23, 0x02	; 2
    379e:	c7 12       	cpse	r12, r23
    37a0:	58 c0       	rjmp	.+176    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    37a2:	0f ef       	ldi	r16, 0xFF	; 255
    37a4:	10 e0       	ldi	r17, 0x00	; 0
    37a6:	06 2c       	mov	r0, r6
    37a8:	02 c0       	rjmp	.+4      	; 0x37ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x12a>
    37aa:	00 0f       	add	r16, r16
    37ac:	11 1f       	adc	r17, r17
    37ae:	0a 94       	dec	r0
    37b0:	e2 f7       	brpl	.-8      	; 0x37aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    37b2:	00 95       	com	r16
    37b4:	10 95       	com	r17
    37b6:	44 20       	and	r4, r4
    37b8:	09 f4       	brne	.+2      	; 0x37bc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x138>
    37ba:	4b c0       	rjmp	.+150    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    37bc:	b1 2e       	mov	r11, r17
    37be:	25 2d       	mov	r18, r5
    37c0:	30 e0       	ldi	r19, 0x00	; 0
    37c2:	82 1a       	sub	r8, r18
    37c4:	93 0a       	sbc	r9, r19
    37c6:	60 e8       	ldi	r22, 0x80	; 128
    37c8:	70 e0       	ldi	r23, 0x00	; 0
    37ca:	6b 01       	movw	r12, r22
    37cc:	c2 1a       	sub	r12, r18
    37ce:	d3 0a       	sbc	r13, r19
    37d0:	47 0c       	add	r4, r7
    37d2:	ee 24       	eor	r14, r14
    37d4:	ea 94       	dec	r14
    37d6:	e5 0c       	add	r14, r5
    37d8:	f1 2c       	mov	r15, r1
    37da:	2f ef       	ldi	r18, 0xFF	; 255
    37dc:	e2 1a       	sub	r14, r18
    37de:	f2 0a       	sbc	r15, r18
    37e0:	55 20       	and	r5, r5
    37e2:	81 f1       	breq	.+96     	; 0x3844 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c0>
    37e4:	bc 01       	movw	r22, r24
    37e6:	62 5c       	subi	r22, 0xC2	; 194
    37e8:	7e 4f       	sbci	r23, 0xFE	; 254
    37ea:	1b 01       	movw	r2, r22
    37ec:	ba 01       	movw	r22, r20
    37ee:	6e 0d       	add	r22, r14
    37f0:	7f 1d       	adc	r23, r15
    37f2:	fa 01       	movw	r30, r20
    37f4:	24 91       	lpm	r18, Z
    37f6:	30 e0       	ldi	r19, 0x00	; 0
    37f8:	0a 2e       	mov	r0, r26
    37fa:	02 c0       	rjmp	.+4      	; 0x3800 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x17c>
    37fc:	22 0f       	add	r18, r18
    37fe:	33 1f       	adc	r19, r19
    3800:	0a 94       	dec	r0
    3802:	e2 f7       	brpl	.-8      	; 0x37fc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x178>
    3804:	77 fc       	sbrc	r7, 7
    3806:	08 c0       	rjmp	.+16     	; 0x3818 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x194>
    3808:	f1 01       	movw	r30, r2
    380a:	a0 80       	ld	r10, Z
    380c:	ea 2d       	mov	r30, r10
    380e:	e0 23       	and	r30, r16
    3810:	ae 2e       	mov	r10, r30
    3812:	a2 2a       	or	r10, r18
    3814:	f1 01       	movw	r30, r2
    3816:	a0 82       	st	Z, r10
    3818:	66 20       	and	r6, r6
    381a:	51 f0       	breq	.+20     	; 0x3830 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    381c:	f6 e0       	ldi	r31, 0x06	; 6
    381e:	f7 15       	cp	r31, r7
    3820:	3c f0       	brlt	.+14     	; 0x3830 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    3822:	f1 01       	movw	r30, r2
    3824:	e0 58       	subi	r30, 0x80	; 128
    3826:	ff 4f       	sbci	r31, 0xFF	; 255
    3828:	20 81       	ld	r18, Z
    382a:	2b 21       	and	r18, r11
    382c:	23 2b       	or	r18, r19
    382e:	20 83       	st	Z, r18
    3830:	4f 5f       	subi	r20, 0xFF	; 255
    3832:	5f 4f       	sbci	r21, 0xFF	; 255
    3834:	2f ef       	ldi	r18, 0xFF	; 255
    3836:	22 1a       	sub	r2, r18
    3838:	32 0a       	sbc	r3, r18
    383a:	64 17       	cp	r22, r20
    383c:	75 07       	cpc	r23, r21
    383e:	c9 f6       	brne	.-78     	; 0x37f2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x16e>
    3840:	8e 0d       	add	r24, r14
    3842:	9f 1d       	adc	r25, r15
    3844:	73 94       	inc	r7
    3846:	48 0d       	add	r20, r8
    3848:	59 1d       	adc	r21, r9
    384a:	8c 0d       	add	r24, r12
    384c:	9d 1d       	adc	r25, r13
    384e:	74 10       	cpse	r7, r4
    3850:	c7 cf       	rjmp	.-114    	; 0x37e0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x15c>
    3852:	26 96       	adiw	r28, 0x06	; 6
    3854:	0f b6       	in	r0, 0x3f	; 63
    3856:	f8 94       	cli
    3858:	de bf       	out	0x3e, r29	; 62
    385a:	0f be       	out	0x3f, r0	; 63
    385c:	cd bf       	out	0x3d, r28	; 61
    385e:	df 91       	pop	r29
    3860:	cf 91       	pop	r28
    3862:	1f 91       	pop	r17
    3864:	0f 91       	pop	r16
    3866:	ff 90       	pop	r15
    3868:	ef 90       	pop	r14
    386a:	df 90       	pop	r13
    386c:	cf 90       	pop	r12
    386e:	bf 90       	pop	r11
    3870:	af 90       	pop	r10
    3872:	9f 90       	pop	r9
    3874:	8f 90       	pop	r8
    3876:	7f 90       	pop	r7
    3878:	6f 90       	pop	r6
    387a:	5f 90       	pop	r5
    387c:	4f 90       	pop	r4
    387e:	3f 90       	pop	r3
    3880:	2f 90       	pop	r2
    3882:	08 95       	ret
    3884:	f8 e0       	ldi	r31, 0x08	; 8
    3886:	ef 2e       	mov	r14, r31
    3888:	ef 18       	sub	r14, r15
    388a:	6a cf       	rjmp	.-300    	; 0x3760 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    388c:	41 2c       	mov	r4, r1
    388e:	5f cf       	rjmp	.-322    	; 0x374e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3890:	10 e8       	ldi	r17, 0x80	; 128
    3892:	51 2e       	mov	r5, r17
    3894:	58 1a       	sub	r5, r24
    3896:	56 1a       	sub	r5, r22
    3898:	47 cf       	rjmp	.-370    	; 0x3728 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    389a:	ea ef       	ldi	r30, 0xFA	; 250
    389c:	ce 16       	cp	r12, r30
    389e:	09 f4       	brne	.+2      	; 0x38a2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    38a0:	63 c0       	rjmp	.+198    	; 0x3968 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e4>
    38a2:	fb ef       	ldi	r31, 0xFB	; 251
    38a4:	cf 12       	cpse	r12, r31
    38a6:	d5 cf       	rjmp	.-86     	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    38a8:	44 20       	and	r4, r4
    38aa:	99 f2       	breq	.-90     	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    38ac:	25 2d       	mov	r18, r5
    38ae:	30 e0       	ldi	r19, 0x00	; 0
    38b0:	82 1a       	sub	r8, r18
    38b2:	93 0a       	sbc	r9, r19
    38b4:	60 e8       	ldi	r22, 0x80	; 128
    38b6:	70 e0       	ldi	r23, 0x00	; 0
    38b8:	7b 01       	movw	r14, r22
    38ba:	e2 1a       	sub	r14, r18
    38bc:	f3 0a       	sbc	r15, r19
    38be:	47 0c       	add	r4, r7
    38c0:	0f ef       	ldi	r16, 0xFF	; 255
    38c2:	05 0d       	add	r16, r5
    38c4:	10 e0       	ldi	r17, 0x00	; 0
    38c6:	0f 5f       	subi	r16, 0xFF	; 255
    38c8:	1f 4f       	sbci	r17, 0xFF	; 255
    38ca:	55 20       	and	r5, r5
    38cc:	79 f1       	breq	.+94     	; 0x392c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a8>
    38ce:	bc 01       	movw	r22, r24
    38d0:	62 5c       	subi	r22, 0xC2	; 194
    38d2:	7e 4f       	sbci	r23, 0xFE	; 254
    38d4:	6b 01       	movw	r12, r22
    38d6:	ba 01       	movw	r22, r20
    38d8:	60 0f       	add	r22, r16
    38da:	71 1f       	adc	r23, r17
    38dc:	fa 01       	movw	r30, r20
    38de:	24 91       	lpm	r18, Z
    38e0:	30 e0       	ldi	r19, 0x00	; 0
    38e2:	0a 2e       	mov	r0, r26
    38e4:	02 c0       	rjmp	.+4      	; 0x38ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x266>
    38e6:	22 0f       	add	r18, r18
    38e8:	33 1f       	adc	r19, r19
    38ea:	0a 94       	dec	r0
    38ec:	e2 f7       	brpl	.-8      	; 0x38e6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x262>
    38ee:	77 fc       	sbrc	r7, 7
    38f0:	07 c0       	rjmp	.+14     	; 0x3900 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x27c>
    38f2:	f6 01       	movw	r30, r12
    38f4:	b0 80       	ld	r11, Z
    38f6:	f2 2f       	mov	r31, r18
    38f8:	f0 95       	com	r31
    38fa:	bf 22       	and	r11, r31
    38fc:	f6 01       	movw	r30, r12
    38fe:	b0 82       	st	Z, r11
    3900:	66 20       	and	r6, r6
    3902:	51 f0       	breq	.+20     	; 0x3918 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    3904:	f6 e0       	ldi	r31, 0x06	; 6
    3906:	f7 15       	cp	r31, r7
    3908:	3c f0       	brlt	.+14     	; 0x3918 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    390a:	f6 01       	movw	r30, r12
    390c:	e0 58       	subi	r30, 0x80	; 128
    390e:	ff 4f       	sbci	r31, 0xFF	; 255
    3910:	30 95       	com	r19
    3912:	20 81       	ld	r18, Z
    3914:	23 23       	and	r18, r19
    3916:	20 83       	st	Z, r18
    3918:	4f 5f       	subi	r20, 0xFF	; 255
    391a:	5f 4f       	sbci	r21, 0xFF	; 255
    391c:	2f ef       	ldi	r18, 0xFF	; 255
    391e:	c2 1a       	sub	r12, r18
    3920:	d2 0a       	sbc	r13, r18
    3922:	46 17       	cp	r20, r22
    3924:	57 07       	cpc	r21, r23
    3926:	d1 f6       	brne	.-76     	; 0x38dc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x258>
    3928:	80 0f       	add	r24, r16
    392a:	91 1f       	adc	r25, r17
    392c:	48 0d       	add	r20, r8
    392e:	59 1d       	adc	r21, r9
    3930:	8e 0d       	add	r24, r14
    3932:	9f 1d       	adc	r25, r15
    3934:	73 94       	inc	r7
    3936:	47 10       	cpse	r4, r7
    3938:	c8 cf       	rjmp	.-112    	; 0x38ca <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x246>
    393a:	8b cf       	rjmp	.-234    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    393c:	1e 2f       	mov	r17, r30
    393e:	10 95       	com	r17
    3940:	71 0e       	add	r7, r17
    3942:	67 2d       	mov	r22, r7
    3944:	07 2c       	mov	r0, r7
    3946:	00 0c       	add	r0, r0
    3948:	77 0b       	sbc	r23, r23
    394a:	5d 01       	movw	r10, r26
    394c:	01 9f       	mul	r16, r17
    394e:	a0 0c       	add	r10, r0
    3950:	b1 1c       	adc	r11, r1
    3952:	11 24       	eor	r1, r1
    3954:	ba 82       	std	Y+2, r11	; 0x02
    3956:	a9 82       	std	Y+1, r10	; 0x01
    3958:	f4 ce       	rjmp	.-536    	; 0x3742 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xbe>
    395a:	66 20       	and	r6, r6
    395c:	09 f4       	brne	.+2      	; 0x3960 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2dc>
    395e:	d4 ce       	rjmp	.-600    	; 0x3708 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    3960:	77 24       	eor	r7, r7
    3962:	7a 94       	dec	r7
    3964:	7a 0e       	add	r7, r26
    3966:	d0 ce       	rjmp	.-608    	; 0x3708 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    3968:	44 20       	and	r4, r4
    396a:	09 f4       	brne	.+2      	; 0x396e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2ea>
    396c:	72 cf       	rjmp	.-284    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    396e:	25 2d       	mov	r18, r5
    3970:	30 e0       	ldi	r19, 0x00	; 0
    3972:	82 1a       	sub	r8, r18
    3974:	93 0a       	sbc	r9, r19
    3976:	60 e8       	ldi	r22, 0x80	; 128
    3978:	70 e0       	ldi	r23, 0x00	; 0
    397a:	7b 01       	movw	r14, r22
    397c:	e2 1a       	sub	r14, r18
    397e:	f3 0a       	sbc	r15, r19
    3980:	47 0c       	add	r4, r7
    3982:	0f ef       	ldi	r16, 0xFF	; 255
    3984:	05 0d       	add	r16, r5
    3986:	10 e0       	ldi	r17, 0x00	; 0
    3988:	0f 5f       	subi	r16, 0xFF	; 255
    398a:	1f 4f       	sbci	r17, 0xFF	; 255
    398c:	55 20       	and	r5, r5
    398e:	59 f1       	breq	.+86     	; 0x39e6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x362>
    3990:	bc 01       	movw	r22, r24
    3992:	62 5c       	subi	r22, 0xC2	; 194
    3994:	7e 4f       	sbci	r23, 0xFE	; 254
    3996:	6b 01       	movw	r12, r22
    3998:	ba 01       	movw	r22, r20
    399a:	60 0f       	add	r22, r16
    399c:	71 1f       	adc	r23, r17
    399e:	fa 01       	movw	r30, r20
    39a0:	24 91       	lpm	r18, Z
    39a2:	30 e0       	ldi	r19, 0x00	; 0
    39a4:	0a 2e       	mov	r0, r26
    39a6:	02 c0       	rjmp	.+4      	; 0x39ac <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x328>
    39a8:	22 0f       	add	r18, r18
    39aa:	33 1f       	adc	r19, r19
    39ac:	0a 94       	dec	r0
    39ae:	e2 f7       	brpl	.-8      	; 0x39a8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x324>
    39b0:	77 fc       	sbrc	r7, 7
    39b2:	04 c0       	rjmp	.+8      	; 0x39bc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x338>
    39b4:	f6 01       	movw	r30, r12
    39b6:	b0 80       	ld	r11, Z
    39b8:	b2 2a       	or	r11, r18
    39ba:	b0 82       	st	Z, r11
    39bc:	66 20       	and	r6, r6
    39be:	49 f0       	breq	.+18     	; 0x39d2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    39c0:	f6 e0       	ldi	r31, 0x06	; 6
    39c2:	f7 15       	cp	r31, r7
    39c4:	34 f0       	brlt	.+12     	; 0x39d2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    39c6:	f6 01       	movw	r30, r12
    39c8:	e0 58       	subi	r30, 0x80	; 128
    39ca:	ff 4f       	sbci	r31, 0xFF	; 255
    39cc:	20 81       	ld	r18, Z
    39ce:	23 2b       	or	r18, r19
    39d0:	20 83       	st	Z, r18
    39d2:	4f 5f       	subi	r20, 0xFF	; 255
    39d4:	5f 4f       	sbci	r21, 0xFF	; 255
    39d6:	2f ef       	ldi	r18, 0xFF	; 255
    39d8:	c2 1a       	sub	r12, r18
    39da:	d2 0a       	sbc	r13, r18
    39dc:	64 17       	cp	r22, r20
    39de:	75 07       	cpc	r23, r21
    39e0:	f1 f6       	brne	.-68     	; 0x399e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x31a>
    39e2:	80 0f       	add	r24, r16
    39e4:	91 1f       	adc	r25, r17
    39e6:	48 0d       	add	r20, r8
    39e8:	59 1d       	adc	r21, r9
    39ea:	8e 0d       	add	r24, r14
    39ec:	9f 1d       	adc	r25, r15
    39ee:	73 94       	inc	r7
    39f0:	47 10       	cpse	r4, r7
    39f2:	cc cf       	rjmp	.-104    	; 0x398c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x308>
    39f4:	2e cf       	rjmp	.-420    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    39f6:	69 81       	ldd	r22, Y+1	; 0x01
    39f8:	7a 81       	ldd	r23, Y+2	; 0x02
    39fa:	62 0f       	add	r22, r18
    39fc:	73 1f       	adc	r23, r19
    39fe:	7c 83       	std	Y+4, r23	; 0x04
    3a00:	6b 83       	std	Y+3, r22	; 0x03
    3a02:	44 20       	and	r4, r4
    3a04:	09 f4       	brne	.+2      	; 0x3a08 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x384>
    3a06:	25 cf       	rjmp	.-438    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3a08:	65 2d       	mov	r22, r5
    3a0a:	70 e0       	ldi	r23, 0x00	; 0
    3a0c:	86 1a       	sub	r8, r22
    3a0e:	97 0a       	sbc	r9, r23
    3a10:	e0 e8       	ldi	r30, 0x80	; 128
    3a12:	f0 e0       	ldi	r31, 0x00	; 0
    3a14:	1f 01       	movw	r2, r30
    3a16:	26 1a       	sub	r2, r22
    3a18:	37 0a       	sbc	r3, r23
    3a1a:	47 0c       	add	r4, r7
    3a1c:	cc 24       	eor	r12, r12
    3a1e:	ca 94       	dec	r12
    3a20:	c5 0c       	add	r12, r5
    3a22:	d1 2c       	mov	r13, r1
    3a24:	7f ef       	ldi	r23, 0xFF	; 255
    3a26:	c7 1a       	sub	r12, r23
    3a28:	d7 0a       	sbc	r13, r23
    3a2a:	55 20       	and	r5, r5
    3a2c:	09 f4       	brne	.+2      	; 0x3a30 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ac>
    3a2e:	51 c0       	rjmp	.+162    	; 0x3ad2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x44e>
    3a30:	8c 01       	movw	r16, r24
    3a32:	02 5c       	subi	r16, 0xC2	; 194
    3a34:	1e 4f       	sbci	r17, 0xFE	; 254
    3a36:	1e 83       	std	Y+6, r17	; 0x06
    3a38:	0d 83       	std	Y+5, r16	; 0x05
    3a3a:	7a 01       	movw	r14, r20
    3a3c:	ec 0c       	add	r14, r12
    3a3e:	fd 1c       	adc	r15, r13
    3a40:	0b 81       	ldd	r16, Y+3	; 0x03
    3a42:	1c 81       	ldd	r17, Y+4	; 0x04
    3a44:	f8 01       	movw	r30, r16
    3a46:	64 91       	lpm	r22, Z
    3a48:	70 e0       	ldi	r23, 0x00	; 0
    3a4a:	0a 2e       	mov	r0, r26
    3a4c:	02 c0       	rjmp	.+4      	; 0x3a52 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ce>
    3a4e:	66 0f       	add	r22, r22
    3a50:	77 1f       	adc	r23, r23
    3a52:	0a 94       	dec	r0
    3a54:	e2 f7       	brpl	.-8      	; 0x3a4e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ca>
    3a56:	60 95       	com	r22
    3a58:	70 95       	com	r23
    3a5a:	fa 01       	movw	r30, r20
    3a5c:	24 91       	lpm	r18, Z
    3a5e:	e2 2f       	mov	r30, r18
    3a60:	f0 e0       	ldi	r31, 0x00	; 0
    3a62:	5f 01       	movw	r10, r30
    3a64:	0a 2e       	mov	r0, r26
    3a66:	02 c0       	rjmp	.+4      	; 0x3a6c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e8>
    3a68:	aa 0c       	add	r10, r10
    3a6a:	bb 1c       	adc	r11, r11
    3a6c:	0a 94       	dec	r0
    3a6e:	e2 f7       	brpl	.-8      	; 0x3a68 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e4>
    3a70:	ba 82       	std	Y+2, r11	; 0x02
    3a72:	a9 82       	std	Y+1, r10	; 0x01
    3a74:	77 fc       	sbrc	r7, 7
    3a76:	06 c0       	rjmp	.+12     	; 0x3a84 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x400>
    3a78:	ed 81       	ldd	r30, Y+5	; 0x05
    3a7a:	fe 81       	ldd	r31, Y+6	; 0x06
    3a7c:	b0 80       	ld	r11, Z
    3a7e:	b6 22       	and	r11, r22
    3a80:	ba 28       	or	r11, r10
    3a82:	b0 82       	st	Z, r11
    3a84:	66 20       	and	r6, r6
    3a86:	79 f0       	breq	.+30     	; 0x3aa6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    3a88:	f6 e0       	ldi	r31, 0x06	; 6
    3a8a:	f7 15       	cp	r31, r7
    3a8c:	64 f0       	brlt	.+24     	; 0x3aa6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    3a8e:	ad 80       	ldd	r10, Y+5	; 0x05
    3a90:	be 80       	ldd	r11, Y+6	; 0x06
    3a92:	20 e8       	ldi	r18, 0x80	; 128
    3a94:	a2 0e       	add	r10, r18
    3a96:	b1 1c       	adc	r11, r1
    3a98:	f5 01       	movw	r30, r10
    3a9a:	60 81       	ld	r22, Z
    3a9c:	67 23       	and	r22, r23
    3a9e:	fa 81       	ldd	r31, Y+2	; 0x02
    3aa0:	6f 2b       	or	r22, r31
    3aa2:	f5 01       	movw	r30, r10
    3aa4:	60 83       	st	Z, r22
    3aa6:	0f 5f       	subi	r16, 0xFF	; 255
    3aa8:	1f 4f       	sbci	r17, 0xFF	; 255
    3aaa:	4f 5f       	subi	r20, 0xFF	; 255
    3aac:	5f 4f       	sbci	r21, 0xFF	; 255
    3aae:	2d 81       	ldd	r18, Y+5	; 0x05
    3ab0:	3e 81       	ldd	r19, Y+6	; 0x06
    3ab2:	2f 5f       	subi	r18, 0xFF	; 255
    3ab4:	3f 4f       	sbci	r19, 0xFF	; 255
    3ab6:	3e 83       	std	Y+6, r19	; 0x06
    3ab8:	2d 83       	std	Y+5, r18	; 0x05
    3aba:	4e 15       	cp	r20, r14
    3abc:	5f 05       	cpc	r21, r15
    3abe:	09 f0       	breq	.+2      	; 0x3ac2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x43e>
    3ac0:	c1 cf       	rjmp	.-126    	; 0x3a44 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3c0>
    3ac2:	8c 0d       	add	r24, r12
    3ac4:	9d 1d       	adc	r25, r13
    3ac6:	6b 81       	ldd	r22, Y+3	; 0x03
    3ac8:	7c 81       	ldd	r23, Y+4	; 0x04
    3aca:	6c 0d       	add	r22, r12
    3acc:	7d 1d       	adc	r23, r13
    3ace:	7c 83       	std	Y+4, r23	; 0x04
    3ad0:	6b 83       	std	Y+3, r22	; 0x03
    3ad2:	73 94       	inc	r7
    3ad4:	48 0d       	add	r20, r8
    3ad6:	59 1d       	adc	r21, r9
    3ad8:	ab 80       	ldd	r10, Y+3	; 0x03
    3ada:	bc 80       	ldd	r11, Y+4	; 0x04
    3adc:	a8 0c       	add	r10, r8
    3ade:	b9 1c       	adc	r11, r9
    3ae0:	bc 82       	std	Y+4, r11	; 0x04
    3ae2:	ab 82       	std	Y+3, r10	; 0x03
    3ae4:	82 0d       	add	r24, r2
    3ae6:	93 1d       	adc	r25, r3
    3ae8:	74 10       	cpse	r7, r4
    3aea:	9f cf       	rjmp	.-194    	; 0x3a2a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3a6>
    3aec:	b2 ce       	rjmp	.-668    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3aee:	65 2d       	mov	r22, r5
    3af0:	70 e0       	ldi	r23, 0x00	; 0
    3af2:	a9 80       	ldd	r10, Y+1	; 0x01
    3af4:	ba 80       	ldd	r11, Y+2	; 0x02
    3af6:	a4 0e       	add	r10, r20
    3af8:	b5 1e       	adc	r11, r21
    3afa:	dc 01       	movw	r26, r24
    3afc:	a2 5c       	subi	r26, 0xC2	; 194
    3afe:	be 4f       	sbci	r27, 0xFE	; 254
    3b00:	20 e8       	ldi	r18, 0x80	; 128
    3b02:	30 e0       	ldi	r19, 0x00	; 0
    3b04:	69 01       	movw	r12, r18
    3b06:	c6 1a       	sub	r12, r22
    3b08:	d7 0a       	sbc	r13, r23
    3b0a:	86 1a       	sub	r8, r22
    3b0c:	97 0a       	sbc	r9, r23
    3b0e:	88 0c       	add	r8, r8
    3b10:	99 1c       	adc	r9, r9
    3b12:	81 e0       	ldi	r24, 0x01	; 1
    3b14:	90 e0       	ldi	r25, 0x00	; 0
    3b16:	7c 01       	movw	r14, r24
    3b18:	06 2c       	mov	r0, r6
    3b1a:	01 c0       	rjmp	.+2      	; 0x3b1e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x49a>
    3b1c:	ee 0c       	add	r14, r14
    3b1e:	0a 94       	dec	r0
    3b20:	ea f7       	brpl	.-6      	; 0x3b1c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x498>
    3b22:	45 2d       	mov	r20, r5
    3b24:	54 2d       	mov	r21, r4
    3b26:	67 2d       	mov	r22, r7
    3b28:	f5 01       	movw	r30, r10
    3b2a:	86 01       	movw	r16, r12
    3b2c:	94 01       	movw	r18, r8
    3b2e:	cf 93       	push	r28
    3b30:	df 93       	push	r29
    3b32:	ed 01       	movw	r28, r26
    3b34:	ef 96       	adiw	r28, 0x3f	; 63
    3b36:	ef 96       	adiw	r28, 0x3f	; 63
    3b38:	22 96       	adiw	r28, 0x02	; 2

00003b3a <loop_x>:
    3b3a:	a5 90       	lpm	r10, Z+
    3b3c:	c5 90       	lpm	r12, Z+
    3b3e:	66 20       	and	r6, r6
    3b40:	59 f0       	breq	.+22     	; 0x3b58 <end_second_page>
    3b42:	ae 9c       	mul	r10, r14
    3b44:	50 01       	movw	r10, r0
    3b46:	ce 9c       	mul	r12, r14
    3b48:	60 01       	movw	r12, r0
    3b4a:	67 30       	cpi	r22, 0x07	; 7
    3b4c:	2c f4       	brge	.+10     	; 0x3b58 <end_second_page>
    3b4e:	88 80       	ld	r8, Y
    3b50:	d0 94       	com	r13
    3b52:	8d 20       	and	r8, r13
    3b54:	8b 28       	or	r8, r11
    3b56:	89 92       	st	Y+, r8

00003b58 <end_second_page>:
    3b58:	66 23       	and	r22, r22
    3b5a:	3a f0       	brmi	.+14     	; 0x3b6a <skip_first_page>
    3b5c:	8c 90       	ld	r8, X
    3b5e:	c0 94       	com	r12
    3b60:	8c 20       	and	r8, r12
    3b62:	8a 28       	or	r8, r10
    3b64:	8d 92       	st	X+, r8
    3b66:	0c 94 b6 1d 	jmp	0x3b6c	; 0x3b6c <end_first_page>

00003b6a <skip_first_page>:
    3b6a:	11 96       	adiw	r26, 0x01	; 1

00003b6c <end_first_page>:
    3b6c:	4a 95       	dec	r20
    3b6e:	29 f7       	brne	.-54     	; 0x3b3a <loop_x>

00003b70 <next_loop_y>:
    3b70:	5a 95       	dec	r21
    3b72:	51 f0       	breq	.+20     	; 0x3b88 <finished>
    3b74:	45 2d       	mov	r20, r5
    3b76:	63 95       	inc	r22
    3b78:	11 24       	eor	r1, r1
    3b7a:	e2 0f       	add	r30, r18
    3b7c:	f1 1d       	adc	r31, r1
    3b7e:	a0 0f       	add	r26, r16
    3b80:	b1 1d       	adc	r27, r1
    3b82:	c0 0f       	add	r28, r16
    3b84:	d1 1d       	adc	r29, r1
    3b86:	d9 cf       	rjmp	.-78     	; 0x3b3a <loop_x>

00003b88 <finished>:
    3b88:	df 91       	pop	r29
    3b8a:	cf 91       	pop	r28
    3b8c:	11 24       	eor	r1, r1
    3b8e:	61 ce       	rjmp	.-830    	; 0x3852 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>

00003b90 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    3b90:	8f 92       	push	r8
    3b92:	9f 92       	push	r9
    3b94:	af 92       	push	r10
    3b96:	bf 92       	push	r11
    3b98:	cf 92       	push	r12
    3b9a:	ef 92       	push	r14
    3b9c:	0f 93       	push	r16
    3b9e:	1f 93       	push	r17
    3ba0:	cf 93       	push	r28
    3ba2:	df 93       	push	r29
    3ba4:	e8 01       	movw	r28, r16
    3ba6:	41 15       	cp	r20, r1
    3ba8:	51 05       	cpc	r21, r1
    3baa:	09 f4       	brne	.+2      	; 0x3bae <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    3bac:	3d c0       	rjmp	.+122    	; 0x3c28 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3bae:	fa 01       	movw	r30, r20
    3bb0:	04 91       	lpm	r16, Z
    3bb2:	31 96       	adiw	r30, 0x01	; 1
    3bb4:	e4 91       	lpm	r30, Z
    3bb6:	4e 5f       	subi	r20, 0xFE	; 254
    3bb8:	5f 4f       	sbci	r21, 0xFF	; 255
    3bba:	22 23       	and	r18, r18
    3bbc:	09 f4       	brne	.+2      	; 0x3bc0 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    3bbe:	3f c0       	rjmp	.+126    	; 0x3c3e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    3bc0:	a1 e0       	ldi	r26, 0x01	; 1
    3bc2:	b0 e0       	ldi	r27, 0x00	; 0
    3bc4:	3e 2f       	mov	r19, r30
    3bc6:	37 70       	andi	r19, 0x07	; 7
    3bc8:	09 f4       	brne	.+2      	; 0x3bcc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3bca:	41 c0       	rjmp	.+130    	; 0x3c4e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3bcc:	ae 2e       	mov	r10, r30
    3bce:	a6 94       	lsr	r10
    3bd0:	a6 94       	lsr	r10
    3bd2:	a6 94       	lsr	r10
    3bd4:	aa 0e       	add	r10, r26
    3bd6:	bb 2e       	mov	r11, r27
    3bd8:	b1 1c       	adc	r11, r1
    3bda:	0a 9d       	mul	r16, r10
    3bdc:	40 01       	movw	r8, r0
    3bde:	0b 9d       	mul	r16, r11
    3be0:	90 0c       	add	r9, r0
    3be2:	11 24       	eor	r1, r1
    3be4:	a2 2f       	mov	r26, r18
    3be6:	b0 e0       	ldi	r27, 0x00	; 0
    3be8:	f3 e0       	ldi	r31, 0x03	; 3
    3bea:	cf 16       	cp	r12, r31
    3bec:	99 f1       	breq	.+102    	; 0x3c54 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    3bee:	8a 9e       	mul	r8, r26
    3bf0:	90 01       	movw	r18, r0
    3bf2:	8b 9e       	mul	r8, r27
    3bf4:	30 0d       	add	r19, r0
    3bf6:	9a 9e       	mul	r9, r26
    3bf8:	30 0d       	add	r19, r0
    3bfa:	11 24       	eor	r1, r1
    3bfc:	42 0f       	add	r20, r18
    3bfe:	53 1f       	adc	r21, r19
    3c00:	20 97       	sbiw	r28, 0x00	; 0
    3c02:	c1 f1       	breq	.+112    	; 0x3c74 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    3c04:	e8 9c       	mul	r14, r8
    3c06:	90 01       	movw	r18, r0
    3c08:	e9 9c       	mul	r14, r9
    3c0a:	30 0d       	add	r19, r0
    3c0c:	11 24       	eor	r1, r1
    3c0e:	c2 0f       	add	r28, r18
    3c10:	d3 1f       	adc	r29, r19
    3c12:	ff ef       	ldi	r31, 0xFF	; 255
    3c14:	cf 12       	cpse	r12, r31
    3c16:	04 c0       	rjmp	.+8      	; 0x3c20 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3c18:	cc 24       	eor	r12, r12
    3c1a:	c3 94       	inc	r12
    3c1c:	20 97       	sbiw	r28, 0x00	; 0
    3c1e:	69 f1       	breq	.+90     	; 0x3c7a <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    3c20:	ee 2e       	mov	r14, r30
    3c22:	9e 01       	movw	r18, r28
    3c24:	0e 94 42 1b 	call	0x3684	; 0x3684 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3c28:	df 91       	pop	r29
    3c2a:	cf 91       	pop	r28
    3c2c:	1f 91       	pop	r17
    3c2e:	0f 91       	pop	r16
    3c30:	ef 90       	pop	r14
    3c32:	cf 90       	pop	r12
    3c34:	bf 90       	pop	r11
    3c36:	af 90       	pop	r10
    3c38:	9f 90       	pop	r9
    3c3a:	8f 90       	pop	r8
    3c3c:	08 95       	ret
    3c3e:	ee 20       	and	r14, r14
    3c40:	41 f3       	breq	.-48     	; 0x3c12 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    3c42:	a1 e0       	ldi	r26, 0x01	; 1
    3c44:	b0 e0       	ldi	r27, 0x00	; 0
    3c46:	3e 2f       	mov	r19, r30
    3c48:	37 70       	andi	r19, 0x07	; 7
    3c4a:	09 f0       	breq	.+2      	; 0x3c4e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3c4c:	bf cf       	rjmp	.-130    	; 0x3bcc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3c4e:	b0 e0       	ldi	r27, 0x00	; 0
    3c50:	a0 e0       	ldi	r26, 0x00	; 0
    3c52:	bc cf       	rjmp	.-136    	; 0x3bcc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3c54:	aa 0f       	add	r26, r26
    3c56:	bb 1f       	adc	r27, r27
    3c58:	a8 9d       	mul	r26, r8
    3c5a:	90 01       	movw	r18, r0
    3c5c:	a9 9d       	mul	r26, r9
    3c5e:	30 0d       	add	r19, r0
    3c60:	b8 9d       	mul	r27, r8
    3c62:	30 0d       	add	r19, r0
    3c64:	11 24       	eor	r1, r1
    3c66:	42 0f       	add	r20, r18
    3c68:	53 1f       	adc	r21, r19
    3c6a:	ee 2e       	mov	r14, r30
    3c6c:	9e 01       	movw	r18, r28
    3c6e:	0e 94 42 1b 	call	0x3684	; 0x3684 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3c72:	da cf       	rjmp	.-76     	; 0x3c28 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3c74:	2f ef       	ldi	r18, 0xFF	; 255
    3c76:	c2 12       	cpse	r12, r18
    3c78:	d3 cf       	rjmp	.-90     	; 0x3c20 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3c7a:	d0 e0       	ldi	r29, 0x00	; 0
    3c7c:	c0 e0       	ldi	r28, 0x00	; 0
    3c7e:	22 e0       	ldi	r18, 0x02	; 2
    3c80:	c2 2e       	mov	r12, r18
    3c82:	ce cf       	rjmp	.-100    	; 0x3c20 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00003c84 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>:
    3c84:	cf 92       	push	r12
    3c86:	ef 92       	push	r14
    3c88:	0f 93       	push	r16
    3c8a:	1f 93       	push	r17
    3c8c:	f9 01       	movw	r30, r18
    3c8e:	20 2f       	mov	r18, r16
    3c90:	cc 24       	eor	r12, r12
    3c92:	c3 94       	inc	r12
    3c94:	8f 01       	movw	r16, r30
    3c96:	0e 94 c8 1d 	call	0x3b90	; 0x3b90 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3c9a:	1f 91       	pop	r17
    3c9c:	0f 91       	pop	r16
    3c9e:	ef 90       	pop	r14
    3ca0:	cf 90       	pop	r12
    3ca2:	08 95       	ret

00003ca4 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>:
    3ca4:	cf 92       	push	r12
    3ca6:	ef 92       	push	r14
    3ca8:	0f 93       	push	r16
    3caa:	1f 93       	push	r17
    3cac:	32 e0       	ldi	r19, 0x02	; 2
    3cae:	c3 2e       	mov	r12, r19
    3cb0:	e1 2c       	mov	r14, r1
    3cb2:	10 e0       	ldi	r17, 0x00	; 0
    3cb4:	00 e0       	ldi	r16, 0x00	; 0
    3cb6:	0e 94 c8 1d 	call	0x3b90	; 0x3b90 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3cba:	1f 91       	pop	r17
    3cbc:	0f 91       	pop	r16
    3cbe:	ef 90       	pop	r14
    3cc0:	cf 90       	pop	r12
    3cc2:	08 95       	ret

00003cc4 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    3cc4:	cf 92       	push	r12
    3cc6:	ef 92       	push	r14
    3cc8:	0f 93       	push	r16
    3cca:	1f 93       	push	r17
    3ccc:	3a ef       	ldi	r19, 0xFA	; 250
    3cce:	c3 2e       	mov	r12, r19
    3cd0:	e1 2c       	mov	r14, r1
    3cd2:	10 e0       	ldi	r17, 0x00	; 0
    3cd4:	00 e0       	ldi	r16, 0x00	; 0
    3cd6:	0e 94 c8 1d 	call	0x3b90	; 0x3b90 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3cda:	1f 91       	pop	r17
    3cdc:	0f 91       	pop	r16
    3cde:	ef 90       	pop	r14
    3ce0:	cf 90       	pop	r12
    3ce2:	08 95       	ret

00003ce4 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>:
    3ce4:	cf 92       	push	r12
    3ce6:	ef 92       	push	r14
    3ce8:	0f 93       	push	r16
    3cea:	1f 93       	push	r17
    3cec:	33 e0       	ldi	r19, 0x03	; 3
    3cee:	c3 2e       	mov	r12, r19
    3cf0:	e1 2c       	mov	r14, r1
    3cf2:	10 e0       	ldi	r17, 0x00	; 0
    3cf4:	00 e0       	ldi	r16, 0x00	; 0
    3cf6:	0e 94 c8 1d 	call	0x3b90	; 0x3b90 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3cfa:	1f 91       	pop	r17
    3cfc:	0f 91       	pop	r16
    3cfe:	ef 90       	pop	r14
    3d00:	cf 90       	pop	r12
    3d02:	08 95       	ret

00003d04 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    3d04:	2f 92       	push	r2
    3d06:	3f 92       	push	r3
    3d08:	4f 92       	push	r4
    3d0a:	5f 92       	push	r5
    3d0c:	6f 92       	push	r6
    3d0e:	7f 92       	push	r7
    3d10:	8f 92       	push	r8
    3d12:	9f 92       	push	r9
    3d14:	af 92       	push	r10
    3d16:	bf 92       	push	r11
    3d18:	cf 92       	push	r12
    3d1a:	df 92       	push	r13
    3d1c:	ef 92       	push	r14
    3d1e:	ff 92       	push	r15
    3d20:	0f 93       	push	r16
    3d22:	1f 93       	push	r17
    3d24:	cf 93       	push	r28
    3d26:	df 93       	push	r29
    3d28:	cd b7       	in	r28, 0x3d	; 61
    3d2a:	de b7       	in	r29, 0x3e	; 62
    3d2c:	61 97       	sbiw	r28, 0x11	; 17
    3d2e:	0f b6       	in	r0, 0x3f	; 63
    3d30:	f8 94       	cli
    3d32:	de bf       	out	0x3e, r29	; 62
    3d34:	0f be       	out	0x3f, r0	; 63
    3d36:	cd bf       	out	0x3d, r28	; 61
    3d38:	fc 01       	movw	r30, r24
    3d3a:	e0 0f       	add	r30, r16
    3d3c:	f1 1d       	adc	r31, r1
    3d3e:	1e 16       	cp	r1, r30
    3d40:	1f 06       	cpc	r1, r31
    3d42:	0c f0       	brlt	.+2      	; 0x3d46 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x42>
    3d44:	24 c1       	rjmp	.+584    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3d46:	80 38       	cpi	r24, 0x80	; 128
    3d48:	91 05       	cpc	r25, r1
    3d4a:	0c f0       	brlt	.+2      	; 0x3d4e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4a>
    3d4c:	20 c1       	rjmp	.+576    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3d4e:	db 01       	movw	r26, r22
    3d50:	ae 0d       	add	r26, r14
    3d52:	b1 1d       	adc	r27, r1
    3d54:	1a 16       	cp	r1, r26
    3d56:	1b 06       	cpc	r1, r27
    3d58:	0c f0       	brlt	.+2      	; 0x3d5c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x58>
    3d5a:	19 c1       	rjmp	.+562    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3d5c:	60 34       	cpi	r22, 0x40	; 64
    3d5e:	71 05       	cpc	r23, r1
    3d60:	0c f0       	brlt	.+2      	; 0x3d64 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x60>
    3d62:	15 c1       	rjmp	.+554    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3d64:	41 15       	cp	r20, r1
    3d66:	51 05       	cpc	r21, r1
    3d68:	09 f4       	brne	.+2      	; 0x3d6c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x68>
    3d6a:	11 c1       	rjmp	.+546    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3d6c:	a6 2f       	mov	r26, r22
    3d6e:	a7 70       	andi	r26, 0x07	; 7
    3d70:	5a 2e       	mov	r5, r26
    3d72:	db 01       	movw	r26, r22
    3d74:	77 fd       	sbrc	r23, 7
    3d76:	17 96       	adiw	r26, 0x07	; 7
    3d78:	b5 95       	asr	r27
    3d7a:	a7 95       	ror	r26
    3d7c:	b5 95       	asr	r27
    3d7e:	a7 95       	ror	r26
    3d80:	b5 95       	asr	r27
    3d82:	a7 95       	ror	r26
    3d84:	da 2e       	mov	r13, r26
    3d86:	77 fd       	sbrc	r23, 7
    3d88:	3d c1       	rjmp	.+634    	; 0x4004 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x300>
    3d8a:	60 e0       	ldi	r22, 0x00	; 0
    3d8c:	b0 e0       	ldi	r27, 0x00	; 0
    3d8e:	a0 e0       	ldi	r26, 0x00	; 0
    3d90:	97 ff       	sbrs	r25, 7
    3d92:	05 c0       	rjmp	.+10     	; 0x3d9e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9a>
    3d94:	aa 27       	eor	r26, r26
    3d96:	bb 27       	eor	r27, r27
    3d98:	a8 1b       	sub	r26, r24
    3d9a:	b9 0b       	sbc	r27, r25
    3d9c:	6a 2f       	mov	r22, r26
    3d9e:	40 2e       	mov	r4, r16
    3da0:	46 1a       	sub	r4, r22
    3da2:	e0 38       	cpi	r30, 0x80	; 128
    3da4:	f1 05       	cpc	r31, r1
    3da6:	0c f0       	brlt	.+2      	; 0x3daa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3da8:	15 c1       	rjmp	.+554    	; 0x3fd4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d0>
    3daa:	ad 2c       	mov	r10, r13
    3dac:	0d 2c       	mov	r0, r13
    3dae:	00 0c       	add	r0, r0
    3db0:	bb 08       	sbc	r11, r11
    3db2:	fd 2c       	mov	r15, r13
    3db4:	ef ef       	ldi	r30, 0xFF	; 255
    3db6:	de 16       	cp	r13, r30
    3db8:	0c f4       	brge	.+2      	; 0x3dbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb8>
    3dba:	15 c1       	rjmp	.+554    	; 0x3fe6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e2>
    3dbc:	fd 01       	movw	r30, r26
    3dbe:	ba 82       	std	Y+2, r11	; 0x02
    3dc0:	a9 82       	std	Y+1, r10	; 0x01
    3dc2:	10 e0       	ldi	r17, 0x00	; 0
    3dc4:	61 e0       	ldi	r22, 0x01	; 1
    3dc6:	7e 2d       	mov	r23, r14
    3dc8:	77 70       	andi	r23, 0x07	; 7
    3dca:	09 f4       	brne	.+2      	; 0x3dce <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3dcc:	01 c1       	rjmp	.+514    	; 0x3fd0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2cc>
    3dce:	e6 94       	lsr	r14
    3dd0:	e6 94       	lsr	r14
    3dd2:	e6 94       	lsr	r14
    3dd4:	e6 0e       	add	r14, r22
    3dd6:	ae 0c       	add	r10, r14
    3dd8:	b1 1c       	adc	r11, r1
    3dda:	69 e0       	ldi	r22, 0x09	; 9
    3ddc:	a6 16       	cp	r10, r22
    3dde:	b1 04       	cpc	r11, r1
    3de0:	0c f0       	brlt	.+2      	; 0x3de4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3de2:	fd c0       	rjmp	.+506    	; 0x3fde <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2da>
    3de4:	6e 2d       	mov	r22, r14
    3de6:	61 1b       	sub	r22, r17
    3de8:	e9 80       	ldd	r14, Y+1	; 0x01
    3dea:	fa 80       	ldd	r15, Y+2	; 0x02
    3dec:	f6 94       	lsr	r15
    3dee:	fe 2c       	mov	r15, r14
    3df0:	ee 24       	eor	r14, r14
    3df2:	f7 94       	ror	r15
    3df4:	e7 94       	ror	r14
    3df6:	e8 0e       	add	r14, r24
    3df8:	f9 1e       	adc	r15, r25
    3dfa:	ea 0e       	add	r14, r26
    3dfc:	fb 1e       	adc	r15, r27
    3dfe:	65 2c       	mov	r6, r5
    3e00:	05 2c       	mov	r0, r5
    3e02:	00 0c       	add	r0, r0
    3e04:	77 08       	sbc	r7, r7
    3e06:	73 e0       	ldi	r23, 0x03	; 3
    3e08:	5f 01       	movw	r10, r30
    3e0a:	c7 16       	cp	r12, r23
    3e0c:	09 f4       	brne	.+2      	; 0x3e10 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10c>
    3e0e:	01 c1       	rjmp	.+514    	; 0x4012 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x30e>
    3e10:	81 e0       	ldi	r24, 0x01	; 1
    3e12:	90 e0       	ldi	r25, 0x00	; 0
    3e14:	9d 87       	std	Y+13, r25	; 0x0d
    3e16:	8c 87       	std	Y+12, r24	; 0x0c
    3e18:	04 19       	sub	r16, r4
    3e1a:	08 9f       	mul	r16, r24
    3e1c:	00 2d       	mov	r16, r0
    3e1e:	11 24       	eor	r1, r1
    3e20:	a4 0e       	add	r10, r20
    3e22:	b5 1e       	adc	r11, r21
    3e24:	21 15       	cp	r18, r1
    3e26:	31 05       	cpc	r19, r1
    3e28:	09 f4       	brne	.+2      	; 0x3e2c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>
    3e2a:	fc c0       	rjmp	.+504    	; 0x4024 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x320>
    3e2c:	2e 0f       	add	r18, r30
    3e2e:	3f 1f       	adc	r19, r31
    3e30:	66 23       	and	r22, r22
    3e32:	09 f4       	brne	.+2      	; 0x3e36 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    3e34:	ac c0       	rjmp	.+344    	; 0x3f8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3e36:	8f ef       	ldi	r24, 0xFF	; 255
    3e38:	90 e0       	ldi	r25, 0x00	; 0
    3e3a:	05 2c       	mov	r0, r5
    3e3c:	02 c0       	rjmp	.+4      	; 0x3e42 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13e>
    3e3e:	88 0f       	add	r24, r24
    3e40:	99 1f       	adc	r25, r25
    3e42:	0a 94       	dec	r0
    3e44:	e2 f7       	brpl	.-8      	; 0x3e3e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13a>
    3e46:	1c 01       	movw	r2, r24
    3e48:	20 94       	com	r2
    3e4a:	30 94       	com	r3
    3e4c:	3c 82       	std	Y+4, r3	; 0x04
    3e4e:	2b 82       	std	Y+3, r2	; 0x03
    3e50:	10 e0       	ldi	r17, 0x00	; 0
    3e52:	80 e8       	ldi	r24, 0x80	; 128
    3e54:	90 e0       	ldi	r25, 0x00	; 0
    3e56:	ac 01       	movw	r20, r24
    3e58:	44 19       	sub	r20, r4
    3e5a:	51 09       	sbc	r21, r1
    3e5c:	58 87       	std	Y+8, r21	; 0x08
    3e5e:	4f 83       	std	Y+7, r20	; 0x07
    3e60:	6d 0d       	add	r22, r13
    3e62:	22 24       	eor	r2, r2
    3e64:	2a 94       	dec	r2
    3e66:	24 0c       	add	r2, r4
    3e68:	31 2c       	mov	r3, r1
    3e6a:	c1 01       	movw	r24, r2
    3e6c:	01 96       	adiw	r24, 0x01	; 1
    3e6e:	9b 87       	std	Y+11, r25	; 0x0b
    3e70:	8a 87       	std	Y+10, r24	; 0x0a
    3e72:	ec 85       	ldd	r30, Y+12	; 0x0c
    3e74:	fd 85       	ldd	r31, Y+13	; 0x0d
    3e76:	8e 9f       	mul	r24, r30
    3e78:	a0 01       	movw	r20, r0
    3e7a:	8f 9f       	mul	r24, r31
    3e7c:	50 0d       	add	r21, r0
    3e7e:	9e 9f       	mul	r25, r30
    3e80:	50 0d       	add	r21, r0
    3e82:	11 24       	eor	r1, r1
    3e84:	5e 83       	std	Y+6, r21	; 0x06
    3e86:	4d 83       	std	Y+5, r20	; 0x05
    3e88:	a1 01       	movw	r20, r2
    3e8a:	41 5c       	subi	r20, 0xC1	; 193
    3e8c:	5e 4f       	sbci	r21, 0xFE	; 254
    3e8e:	49 86       	std	Y+9, r4	; 0x09
    3e90:	3a 83       	std	Y+2, r19	; 0x02
    3e92:	29 83       	std	Y+1, r18	; 0x01
    3e94:	46 2e       	mov	r4, r22
    3e96:	ff 87       	std	Y+15, r31	; 0x0f
    3e98:	ee 87       	std	Y+14, r30	; 0x0e
    3e9a:	3c 2d       	mov	r19, r12
    3e9c:	5d 87       	std	Y+13, r21	; 0x0d
    3e9e:	4c 87       	std	Y+12, r20	; 0x0c
    3ea0:	35 2c       	mov	r3, r5
    3ea2:	5d 2c       	mov	r5, r13
    3ea4:	68 01       	movw	r12, r16
    3ea6:	59 85       	ldd	r21, Y+9	; 0x09
    3ea8:	55 23       	and	r21, r21
    3eaa:	09 f4       	brne	.+2      	; 0x3eae <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1aa>
    3eac:	61 c0       	rjmp	.+194    	; 0x3f70 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26c>
    3eae:	d7 01       	movw	r26, r14
    3eb0:	a2 5c       	subi	r26, 0xC2	; 194
    3eb2:	be 4f       	sbci	r27, 0xFE	; 254
    3eb4:	0c 85       	ldd	r16, Y+12	; 0x0c
    3eb6:	1d 85       	ldd	r17, Y+13	; 0x0d
    3eb8:	0e 0d       	add	r16, r14
    3eba:	1f 1d       	adc	r17, r15
    3ebc:	69 81       	ldd	r22, Y+1	; 0x01
    3ebe:	7a 81       	ldd	r23, Y+2	; 0x02
    3ec0:	a5 01       	movw	r20, r10
    3ec2:	84 2c       	mov	r8, r4
    3ec4:	43 2c       	mov	r4, r3
    3ec6:	33 c0       	rjmp	.+102    	; 0x3f2e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22a>
    3ec8:	3b 3f       	cpi	r19, 0xFB	; 251
    3eca:	09 f4       	brne	.+2      	; 0x3ece <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ca>
    3ecc:	79 c0       	rjmp	.+242    	; 0x3fc0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2bc>
    3ece:	fb 01       	movw	r30, r22
    3ed0:	24 91       	lpm	r18, Z
    3ed2:	e2 2f       	mov	r30, r18
    3ed4:	f0 e0       	ldi	r31, 0x00	; 0
    3ed6:	06 2c       	mov	r0, r6
    3ed8:	02 c0       	rjmp	.+4      	; 0x3ede <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1da>
    3eda:	ee 0f       	add	r30, r30
    3edc:	ff 1f       	adc	r31, r31
    3ede:	0a 94       	dec	r0
    3ee0:	e2 f7       	brpl	.-8      	; 0x3eda <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1d6>
    3ee2:	1f 01       	movw	r2, r30
    3ee4:	20 94       	com	r2
    3ee6:	30 94       	com	r3
    3ee8:	39 8a       	std	Y+17, r3	; 0x11
    3eea:	28 8a       	std	Y+16, r2	; 0x10
    3eec:	57 fc       	sbrc	r5, 7
    3eee:	05 c0       	rjmp	.+10     	; 0x3efa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    3ef0:	9c 90       	ld	r9, X
    3ef2:	38 88       	ldd	r3, Y+16	; 0x10
    3ef4:	93 20       	and	r9, r3
    3ef6:	98 2a       	or	r9, r24
    3ef8:	9c 92       	st	X, r9
    3efa:	44 20       	and	r4, r4
    3efc:	71 f0       	breq	.+28     	; 0x3f1a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3efe:	26 e0       	ldi	r18, 0x06	; 6
    3f00:	25 15       	cp	r18, r5
    3f02:	5c f0       	brlt	.+22     	; 0x3f1a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3f04:	1d 01       	movw	r2, r26
    3f06:	e0 e8       	ldi	r30, 0x80	; 128
    3f08:	2e 0e       	add	r2, r30
    3f0a:	31 1c       	adc	r3, r1
    3f0c:	f1 01       	movw	r30, r2
    3f0e:	80 81       	ld	r24, Z
    3f10:	f9 89       	ldd	r31, Y+17	; 0x11
    3f12:	8f 23       	and	r24, r31
    3f14:	89 2b       	or	r24, r25
    3f16:	f1 01       	movw	r30, r2
    3f18:	80 83       	st	Z, r24
    3f1a:	2e 84       	ldd	r2, Y+14	; 0x0e
    3f1c:	3f 84       	ldd	r3, Y+15	; 0x0f
    3f1e:	62 0d       	add	r22, r2
    3f20:	73 1d       	adc	r23, r3
    3f22:	42 0d       	add	r20, r2
    3f24:	53 1d       	adc	r21, r3
    3f26:	11 96       	adiw	r26, 0x01	; 1
    3f28:	0a 17       	cp	r16, r26
    3f2a:	1b 07       	cpc	r17, r27
    3f2c:	89 f0       	breq	.+34     	; 0x3f50 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x24c>
    3f2e:	fa 01       	movw	r30, r20
    3f30:	84 91       	lpm	r24, Z
    3f32:	90 e0       	ldi	r25, 0x00	; 0
    3f34:	06 2c       	mov	r0, r6
    3f36:	02 c0       	rjmp	.+4      	; 0x3f3c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    3f38:	88 0f       	add	r24, r24
    3f3a:	99 1f       	adc	r25, r25
    3f3c:	0a 94       	dec	r0
    3f3e:	e2 f7       	brpl	.-8      	; 0x3f38 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x234>
    3f40:	32 30       	cpi	r19, 0x02	; 2
    3f42:	09 f0       	breq	.+2      	; 0x3f46 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x242>
    3f44:	c1 cf       	rjmp	.-126    	; 0x3ec8 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c4>
    3f46:	2b 80       	ldd	r2, Y+3	; 0x03
    3f48:	3c 80       	ldd	r3, Y+4	; 0x04
    3f4a:	39 8a       	std	Y+17, r3	; 0x11
    3f4c:	28 8a       	std	Y+16, r2	; 0x10
    3f4e:	ce cf       	rjmp	.-100    	; 0x3eec <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3f50:	34 2c       	mov	r3, r4
    3f52:	48 2c       	mov	r4, r8
    3f54:	4a 85       	ldd	r20, Y+10	; 0x0a
    3f56:	5b 85       	ldd	r21, Y+11	; 0x0b
    3f58:	e4 0e       	add	r14, r20
    3f5a:	f5 1e       	adc	r15, r21
    3f5c:	69 81       	ldd	r22, Y+1	; 0x01
    3f5e:	7a 81       	ldd	r23, Y+2	; 0x02
    3f60:	8d 81       	ldd	r24, Y+5	; 0x05
    3f62:	9e 81       	ldd	r25, Y+6	; 0x06
    3f64:	68 0f       	add	r22, r24
    3f66:	79 1f       	adc	r23, r25
    3f68:	7a 83       	std	Y+2, r23	; 0x02
    3f6a:	69 83       	std	Y+1, r22	; 0x01
    3f6c:	a8 0e       	add	r10, r24
    3f6e:	b9 1e       	adc	r11, r25
    3f70:	53 94       	inc	r5
    3f72:	ac 0c       	add	r10, r12
    3f74:	bd 1c       	adc	r11, r13
    3f76:	49 81       	ldd	r20, Y+1	; 0x01
    3f78:	5a 81       	ldd	r21, Y+2	; 0x02
    3f7a:	4c 0d       	add	r20, r12
    3f7c:	5d 1d       	adc	r21, r13
    3f7e:	5a 83       	std	Y+2, r21	; 0x02
    3f80:	49 83       	std	Y+1, r20	; 0x01
    3f82:	6f 81       	ldd	r22, Y+7	; 0x07
    3f84:	78 85       	ldd	r23, Y+8	; 0x08
    3f86:	e6 0e       	add	r14, r22
    3f88:	f7 1e       	adc	r15, r23
    3f8a:	54 10       	cpse	r5, r4
    3f8c:	8c cf       	rjmp	.-232    	; 0x3ea6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1a2>
    3f8e:	61 96       	adiw	r28, 0x11	; 17
    3f90:	0f b6       	in	r0, 0x3f	; 63
    3f92:	f8 94       	cli
    3f94:	de bf       	out	0x3e, r29	; 62
    3f96:	0f be       	out	0x3f, r0	; 63
    3f98:	cd bf       	out	0x3d, r28	; 61
    3f9a:	df 91       	pop	r29
    3f9c:	cf 91       	pop	r28
    3f9e:	1f 91       	pop	r17
    3fa0:	0f 91       	pop	r16
    3fa2:	ff 90       	pop	r15
    3fa4:	ef 90       	pop	r14
    3fa6:	df 90       	pop	r13
    3fa8:	cf 90       	pop	r12
    3faa:	bf 90       	pop	r11
    3fac:	af 90       	pop	r10
    3fae:	9f 90       	pop	r9
    3fb0:	8f 90       	pop	r8
    3fb2:	7f 90       	pop	r7
    3fb4:	6f 90       	pop	r6
    3fb6:	5f 90       	pop	r5
    3fb8:	4f 90       	pop	r4
    3fba:	3f 90       	pop	r3
    3fbc:	2f 90       	pop	r2
    3fbe:	08 95       	ret
    3fc0:	1c 01       	movw	r2, r24
    3fc2:	20 94       	com	r2
    3fc4:	30 94       	com	r3
    3fc6:	39 8a       	std	Y+17, r3	; 0x11
    3fc8:	28 8a       	std	Y+16, r2	; 0x10
    3fca:	90 e0       	ldi	r25, 0x00	; 0
    3fcc:	80 e0       	ldi	r24, 0x00	; 0
    3fce:	8e cf       	rjmp	.-228    	; 0x3eec <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3fd0:	60 e0       	ldi	r22, 0x00	; 0
    3fd2:	fd ce       	rjmp	.-518    	; 0x3dce <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3fd4:	70 e8       	ldi	r23, 0x80	; 128
    3fd6:	47 2e       	mov	r4, r23
    3fd8:	48 1a       	sub	r4, r24
    3fda:	46 1a       	sub	r4, r22
    3fdc:	e6 ce       	rjmp	.-564    	; 0x3daa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3fde:	68 e0       	ldi	r22, 0x08	; 8
    3fe0:	e6 2e       	mov	r14, r22
    3fe2:	ef 18       	sub	r14, r15
    3fe4:	ff ce       	rjmp	.-514    	; 0x3de4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3fe6:	1a 2d       	mov	r17, r10
    3fe8:	10 95       	com	r17
    3fea:	d1 0e       	add	r13, r17
    3fec:	2d 2c       	mov	r2, r13
    3fee:	0d 2c       	mov	r0, r13
    3ff0:	00 0c       	add	r0, r0
    3ff2:	33 08       	sbc	r3, r3
    3ff4:	3a 82       	std	Y+2, r3	; 0x02
    3ff6:	29 82       	std	Y+1, r2	; 0x01
    3ff8:	fd 01       	movw	r30, r26
    3ffa:	01 9f       	mul	r16, r17
    3ffc:	e0 0d       	add	r30, r0
    3ffe:	f1 1d       	adc	r31, r1
    4000:	11 24       	eor	r1, r1
    4002:	e0 ce       	rjmp	.-576    	; 0x3dc4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xc0>
    4004:	55 20       	and	r5, r5
    4006:	09 f4       	brne	.+2      	; 0x400a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x306>
    4008:	c0 ce       	rjmp	.-640    	; 0x3d8a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    400a:	dd 24       	eor	r13, r13
    400c:	da 94       	dec	r13
    400e:	da 0e       	add	r13, r26
    4010:	bc ce       	rjmp	.-648    	; 0x3d8a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    4012:	aa 0c       	add	r10, r10
    4014:	bb 1c       	adc	r11, r11
    4016:	f5 01       	movw	r30, r10
    4018:	31 96       	adiw	r30, 0x01	; 1
    401a:	82 e0       	ldi	r24, 0x02	; 2
    401c:	90 e0       	ldi	r25, 0x00	; 0
    401e:	9d 87       	std	Y+13, r25	; 0x0d
    4020:	8c 87       	std	Y+12, r24	; 0x0c
    4022:	fa ce       	rjmp	.-524    	; 0x3e18 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x114>
    4024:	9a 01       	movw	r18, r20
    4026:	02 cf       	rjmp	.-508    	; 0x3e2c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>

00004028 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    4028:	8f 92       	push	r8
    402a:	9f 92       	push	r9
    402c:	af 92       	push	r10
    402e:	bf 92       	push	r11
    4030:	cf 92       	push	r12
    4032:	ef 92       	push	r14
    4034:	0f 93       	push	r16
    4036:	1f 93       	push	r17
    4038:	cf 93       	push	r28
    403a:	df 93       	push	r29
    403c:	e8 01       	movw	r28, r16
    403e:	41 15       	cp	r20, r1
    4040:	51 05       	cpc	r21, r1
    4042:	09 f4       	brne	.+2      	; 0x4046 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    4044:	3d c0       	rjmp	.+122    	; 0x40c0 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    4046:	fa 01       	movw	r30, r20
    4048:	04 91       	lpm	r16, Z
    404a:	31 96       	adiw	r30, 0x01	; 1
    404c:	e4 91       	lpm	r30, Z
    404e:	4e 5f       	subi	r20, 0xFE	; 254
    4050:	5f 4f       	sbci	r21, 0xFF	; 255
    4052:	22 23       	and	r18, r18
    4054:	09 f4       	brne	.+2      	; 0x4058 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    4056:	3f c0       	rjmp	.+126    	; 0x40d6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    4058:	a1 e0       	ldi	r26, 0x01	; 1
    405a:	b0 e0       	ldi	r27, 0x00	; 0
    405c:	3e 2f       	mov	r19, r30
    405e:	37 70       	andi	r19, 0x07	; 7
    4060:	09 f4       	brne	.+2      	; 0x4064 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    4062:	41 c0       	rjmp	.+130    	; 0x40e6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    4064:	ae 2e       	mov	r10, r30
    4066:	a6 94       	lsr	r10
    4068:	a6 94       	lsr	r10
    406a:	a6 94       	lsr	r10
    406c:	aa 0e       	add	r10, r26
    406e:	bb 2e       	mov	r11, r27
    4070:	b1 1c       	adc	r11, r1
    4072:	0a 9d       	mul	r16, r10
    4074:	40 01       	movw	r8, r0
    4076:	0b 9d       	mul	r16, r11
    4078:	90 0c       	add	r9, r0
    407a:	11 24       	eor	r1, r1
    407c:	a2 2f       	mov	r26, r18
    407e:	b0 e0       	ldi	r27, 0x00	; 0
    4080:	f3 e0       	ldi	r31, 0x03	; 3
    4082:	cf 16       	cp	r12, r31
    4084:	99 f1       	breq	.+102    	; 0x40ec <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    4086:	8a 9e       	mul	r8, r26
    4088:	90 01       	movw	r18, r0
    408a:	8b 9e       	mul	r8, r27
    408c:	30 0d       	add	r19, r0
    408e:	9a 9e       	mul	r9, r26
    4090:	30 0d       	add	r19, r0
    4092:	11 24       	eor	r1, r1
    4094:	42 0f       	add	r20, r18
    4096:	53 1f       	adc	r21, r19
    4098:	20 97       	sbiw	r28, 0x00	; 0
    409a:	c1 f1       	breq	.+112    	; 0x410c <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    409c:	e8 9c       	mul	r14, r8
    409e:	90 01       	movw	r18, r0
    40a0:	e9 9c       	mul	r14, r9
    40a2:	30 0d       	add	r19, r0
    40a4:	11 24       	eor	r1, r1
    40a6:	c2 0f       	add	r28, r18
    40a8:	d3 1f       	adc	r29, r19
    40aa:	ff ef       	ldi	r31, 0xFF	; 255
    40ac:	cf 12       	cpse	r12, r31
    40ae:	04 c0       	rjmp	.+8      	; 0x40b8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    40b0:	cc 24       	eor	r12, r12
    40b2:	c3 94       	inc	r12
    40b4:	20 97       	sbiw	r28, 0x00	; 0
    40b6:	69 f1       	breq	.+90     	; 0x4112 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    40b8:	ee 2e       	mov	r14, r30
    40ba:	9e 01       	movw	r18, r28
    40bc:	0e 94 82 1e 	call	0x3d04	; 0x3d04 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    40c0:	df 91       	pop	r29
    40c2:	cf 91       	pop	r28
    40c4:	1f 91       	pop	r17
    40c6:	0f 91       	pop	r16
    40c8:	ef 90       	pop	r14
    40ca:	cf 90       	pop	r12
    40cc:	bf 90       	pop	r11
    40ce:	af 90       	pop	r10
    40d0:	9f 90       	pop	r9
    40d2:	8f 90       	pop	r8
    40d4:	08 95       	ret
    40d6:	ee 20       	and	r14, r14
    40d8:	41 f3       	breq	.-48     	; 0x40aa <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    40da:	a1 e0       	ldi	r26, 0x01	; 1
    40dc:	b0 e0       	ldi	r27, 0x00	; 0
    40de:	3e 2f       	mov	r19, r30
    40e0:	37 70       	andi	r19, 0x07	; 7
    40e2:	09 f0       	breq	.+2      	; 0x40e6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    40e4:	bf cf       	rjmp	.-130    	; 0x4064 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    40e6:	b0 e0       	ldi	r27, 0x00	; 0
    40e8:	a0 e0       	ldi	r26, 0x00	; 0
    40ea:	bc cf       	rjmp	.-136    	; 0x4064 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    40ec:	aa 0f       	add	r26, r26
    40ee:	bb 1f       	adc	r27, r27
    40f0:	a8 9d       	mul	r26, r8
    40f2:	90 01       	movw	r18, r0
    40f4:	a9 9d       	mul	r26, r9
    40f6:	30 0d       	add	r19, r0
    40f8:	b8 9d       	mul	r27, r8
    40fa:	30 0d       	add	r19, r0
    40fc:	11 24       	eor	r1, r1
    40fe:	42 0f       	add	r20, r18
    4100:	53 1f       	adc	r21, r19
    4102:	ee 2e       	mov	r14, r30
    4104:	9e 01       	movw	r18, r28
    4106:	0e 94 82 1e 	call	0x3d04	; 0x3d04 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    410a:	da cf       	rjmp	.-76     	; 0x40c0 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    410c:	2f ef       	ldi	r18, 0xFF	; 255
    410e:	c2 12       	cpse	r12, r18
    4110:	d3 cf       	rjmp	.-90     	; 0x40b8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    4112:	d0 e0       	ldi	r29, 0x00	; 0
    4114:	c0 e0       	ldi	r28, 0x00	; 0
    4116:	22 e0       	ldi	r18, 0x02	; 2
    4118:	c2 2e       	mov	r12, r18
    411a:	ce cf       	rjmp	.-100    	; 0x40b8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

0000411c <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>:
    411c:	cf 92       	push	r12
    411e:	ef 92       	push	r14
    4120:	0f 93       	push	r16
    4122:	1f 93       	push	r17
    4124:	3b ef       	ldi	r19, 0xFB	; 251
    4126:	c3 2e       	mov	r12, r19
    4128:	e1 2c       	mov	r14, r1
    412a:	10 e0       	ldi	r17, 0x00	; 0
    412c:	00 e0       	ldi	r16, 0x00	; 0
    412e:	0e 94 14 20 	call	0x4028	; 0x4028 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    4132:	1f 91       	pop	r17
    4134:	0f 91       	pop	r16
    4136:	ef 90       	pop	r14
    4138:	cf 90       	pop	r12
    413a:	08 95       	ret

0000413c <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    413c:	cf 92       	push	r12
    413e:	ef 92       	push	r14
    4140:	0f 93       	push	r16
    4142:	1f 93       	push	r17
    4144:	3a ef       	ldi	r19, 0xFA	; 250
    4146:	c3 2e       	mov	r12, r19
    4148:	e1 2c       	mov	r14, r1
    414a:	10 e0       	ldi	r17, 0x00	; 0
    414c:	00 e0       	ldi	r16, 0x00	; 0
    414e:	0e 94 14 20 	call	0x4028	; 0x4028 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    4152:	1f 91       	pop	r17
    4154:	0f 91       	pop	r16
    4156:	ef 90       	pop	r14
    4158:	cf 90       	pop	r12
    415a:	08 95       	ret

0000415c <Print::write(unsigned char const*, unsigned int)>:
    415c:	cf 92       	push	r12
    415e:	df 92       	push	r13
    4160:	ef 92       	push	r14
    4162:	ff 92       	push	r15
    4164:	0f 93       	push	r16
    4166:	1f 93       	push	r17
    4168:	cf 93       	push	r28
    416a:	df 93       	push	r29
    416c:	41 15       	cp	r20, r1
    416e:	51 05       	cpc	r21, r1
    4170:	09 f1       	breq	.+66     	; 0x41b4 <Print::write(unsigned char const*, unsigned int)+0x58>
    4172:	6a 01       	movw	r12, r20
    4174:	8c 01       	movw	r16, r24
    4176:	7b 01       	movw	r14, r22
    4178:	d0 e0       	ldi	r29, 0x00	; 0
    417a:	c0 e0       	ldi	r28, 0x00	; 0
    417c:	04 c0       	rjmp	.+8      	; 0x4186 <Print::write(unsigned char const*, unsigned int)+0x2a>
    417e:	21 96       	adiw	r28, 0x01	; 1
    4180:	cc 16       	cp	r12, r28
    4182:	dd 06       	cpc	r13, r29
    4184:	69 f0       	breq	.+26     	; 0x41a0 <Print::write(unsigned char const*, unsigned int)+0x44>
    4186:	d7 01       	movw	r26, r14
    4188:	6d 91       	ld	r22, X+
    418a:	7d 01       	movw	r14, r26
    418c:	d8 01       	movw	r26, r16
    418e:	ed 91       	ld	r30, X+
    4190:	fc 91       	ld	r31, X
    4192:	01 90       	ld	r0, Z+
    4194:	f0 81       	ld	r31, Z
    4196:	e0 2d       	mov	r30, r0
    4198:	c8 01       	movw	r24, r16
    419a:	09 95       	icall
    419c:	89 2b       	or	r24, r25
    419e:	79 f7       	brne	.-34     	; 0x417e <Print::write(unsigned char const*, unsigned int)+0x22>
    41a0:	ce 01       	movw	r24, r28
    41a2:	df 91       	pop	r29
    41a4:	cf 91       	pop	r28
    41a6:	1f 91       	pop	r17
    41a8:	0f 91       	pop	r16
    41aa:	ff 90       	pop	r15
    41ac:	ef 90       	pop	r14
    41ae:	df 90       	pop	r13
    41b0:	cf 90       	pop	r12
    41b2:	08 95       	ret
    41b4:	d0 e0       	ldi	r29, 0x00	; 0
    41b6:	c0 e0       	ldi	r28, 0x00	; 0
    41b8:	f3 cf       	rjmp	.-26     	; 0x41a0 <Print::write(unsigned char const*, unsigned int)+0x44>

000041ba <Print::print(__FlashStringHelper const*)>:
    41ba:	ef 92       	push	r14
    41bc:	ff 92       	push	r15
    41be:	0f 93       	push	r16
    41c0:	1f 93       	push	r17
    41c2:	cf 93       	push	r28
    41c4:	df 93       	push	r29
    41c6:	fb 01       	movw	r30, r22
    41c8:	64 91       	lpm	r22, Z
    41ca:	66 23       	and	r22, r22
    41cc:	f1 f0       	breq	.+60     	; 0x420a <Print::print(__FlashStringHelper const*)+0x50>
    41ce:	7f 01       	movw	r14, r30
    41d0:	8c 01       	movw	r16, r24
    41d2:	d0 e0       	ldi	r29, 0x00	; 0
    41d4:	c0 e0       	ldi	r28, 0x00	; 0
    41d6:	07 c0       	rjmp	.+14     	; 0x41e6 <Print::print(__FlashStringHelper const*)+0x2c>
    41d8:	21 96       	adiw	r28, 0x01	; 1
    41da:	fe 01       	movw	r30, r28
    41dc:	ee 0d       	add	r30, r14
    41de:	ff 1d       	adc	r31, r15
    41e0:	64 91       	lpm	r22, Z
    41e2:	66 23       	and	r22, r22
    41e4:	51 f0       	breq	.+20     	; 0x41fa <Print::print(__FlashStringHelper const*)+0x40>
    41e6:	d8 01       	movw	r26, r16
    41e8:	ed 91       	ld	r30, X+
    41ea:	fc 91       	ld	r31, X
    41ec:	01 90       	ld	r0, Z+
    41ee:	f0 81       	ld	r31, Z
    41f0:	e0 2d       	mov	r30, r0
    41f2:	c8 01       	movw	r24, r16
    41f4:	09 95       	icall
    41f6:	89 2b       	or	r24, r25
    41f8:	79 f7       	brne	.-34     	; 0x41d8 <Print::print(__FlashStringHelper const*)+0x1e>
    41fa:	ce 01       	movw	r24, r28
    41fc:	df 91       	pop	r29
    41fe:	cf 91       	pop	r28
    4200:	1f 91       	pop	r17
    4202:	0f 91       	pop	r16
    4204:	ff 90       	pop	r15
    4206:	ef 90       	pop	r14
    4208:	08 95       	ret
    420a:	d0 e0       	ldi	r29, 0x00	; 0
    420c:	c0 e0       	ldi	r28, 0x00	; 0
    420e:	f5 cf       	rjmp	.-22     	; 0x41fa <Print::print(__FlashStringHelper const*)+0x40>

00004210 <Print::printNumber(unsigned long, unsigned char)>:
    4210:	8f 92       	push	r8
    4212:	9f 92       	push	r9
    4214:	af 92       	push	r10
    4216:	bf 92       	push	r11
    4218:	ef 92       	push	r14
    421a:	ff 92       	push	r15
    421c:	0f 93       	push	r16
    421e:	1f 93       	push	r17
    4220:	cf 93       	push	r28
    4222:	df 93       	push	r29
    4224:	cd b7       	in	r28, 0x3d	; 61
    4226:	de b7       	in	r29, 0x3e	; 62
    4228:	a1 97       	sbiw	r28, 0x21	; 33
    422a:	0f b6       	in	r0, 0x3f	; 63
    422c:	f8 94       	cli
    422e:	de bf       	out	0x3e, r29	; 62
    4230:	0f be       	out	0x3f, r0	; 63
    4232:	cd bf       	out	0x3d, r28	; 61
    4234:	7c 01       	movw	r14, r24
    4236:	fa 01       	movw	r30, r20
    4238:	cb 01       	movw	r24, r22
    423a:	19 a2       	std	Y+33, r1	; 0x21
    423c:	22 30       	cpi	r18, 0x02	; 2
    423e:	08 f4       	brcc	.+2      	; 0x4242 <Print::printNumber(unsigned long, unsigned char)+0x32>
    4240:	2a e0       	ldi	r18, 0x0A	; 10
    4242:	82 2e       	mov	r8, r18
    4244:	91 2c       	mov	r9, r1
    4246:	b1 2c       	mov	r11, r1
    4248:	a1 2c       	mov	r10, r1
    424a:	8e 01       	movw	r16, r28
    424c:	0f 5d       	subi	r16, 0xDF	; 223
    424e:	1f 4f       	sbci	r17, 0xFF	; 255
    4250:	08 c0       	rjmp	.+16     	; 0x4262 <Print::printNumber(unsigned long, unsigned char)+0x52>
    4252:	60 5d       	subi	r22, 0xD0	; 208
    4254:	d8 01       	movw	r26, r16
    4256:	6e 93       	st	-X, r22
    4258:	8d 01       	movw	r16, r26
    425a:	23 2b       	or	r18, r19
    425c:	24 2b       	or	r18, r20
    425e:	25 2b       	or	r18, r21
    4260:	89 f0       	breq	.+34     	; 0x4284 <Print::printNumber(unsigned long, unsigned char)+0x74>
    4262:	bf 01       	movw	r22, r30
    4264:	a5 01       	movw	r20, r10
    4266:	94 01       	movw	r18, r8
    4268:	0e 94 1a 23 	call	0x4634	; 0x4634 <__udivmodsi4>
    426c:	f9 01       	movw	r30, r18
    426e:	ca 01       	movw	r24, r20
    4270:	6a 30       	cpi	r22, 0x0A	; 10
    4272:	7c f3       	brlt	.-34     	; 0x4252 <Print::printNumber(unsigned long, unsigned char)+0x42>
    4274:	69 5c       	subi	r22, 0xC9	; 201
    4276:	d8 01       	movw	r26, r16
    4278:	6e 93       	st	-X, r22
    427a:	8d 01       	movw	r16, r26
    427c:	23 2b       	or	r18, r19
    427e:	24 2b       	or	r18, r20
    4280:	25 2b       	or	r18, r21
    4282:	79 f7       	brne	.-34     	; 0x4262 <Print::printNumber(unsigned long, unsigned char)+0x52>
    4284:	90 e0       	ldi	r25, 0x00	; 0
    4286:	80 e0       	ldi	r24, 0x00	; 0
    4288:	10 97       	sbiw	r26, 0x00	; 0
    428a:	89 f0       	breq	.+34     	; 0x42ae <Print::printNumber(unsigned long, unsigned char)+0x9e>
    428c:	fd 01       	movw	r30, r26
    428e:	01 90       	ld	r0, Z+
    4290:	00 20       	and	r0, r0
    4292:	e9 f7       	brne	.-6      	; 0x428e <Print::printNumber(unsigned long, unsigned char)+0x7e>
    4294:	31 97       	sbiw	r30, 0x01	; 1
    4296:	af 01       	movw	r20, r30
    4298:	4a 1b       	sub	r20, r26
    429a:	5b 0b       	sbc	r21, r27
    429c:	d7 01       	movw	r26, r14
    429e:	ed 91       	ld	r30, X+
    42a0:	fc 91       	ld	r31, X
    42a2:	02 80       	ldd	r0, Z+2	; 0x02
    42a4:	f3 81       	ldd	r31, Z+3	; 0x03
    42a6:	e0 2d       	mov	r30, r0
    42a8:	b8 01       	movw	r22, r16
    42aa:	c7 01       	movw	r24, r14
    42ac:	09 95       	icall
    42ae:	a1 96       	adiw	r28, 0x21	; 33
    42b0:	0f b6       	in	r0, 0x3f	; 63
    42b2:	f8 94       	cli
    42b4:	de bf       	out	0x3e, r29	; 62
    42b6:	0f be       	out	0x3f, r0	; 63
    42b8:	cd bf       	out	0x3d, r28	; 61
    42ba:	df 91       	pop	r29
    42bc:	cf 91       	pop	r28
    42be:	1f 91       	pop	r17
    42c0:	0f 91       	pop	r16
    42c2:	ff 90       	pop	r15
    42c4:	ef 90       	pop	r14
    42c6:	bf 90       	pop	r11
    42c8:	af 90       	pop	r10
    42ca:	9f 90       	pop	r9
    42cc:	8f 90       	pop	r8
    42ce:	08 95       	ret

000042d0 <Print::print(long, int)>:
    42d0:	cf 92       	push	r12
    42d2:	df 92       	push	r13
    42d4:	ef 92       	push	r14
    42d6:	ff 92       	push	r15
    42d8:	0f 93       	push	r16
    42da:	1f 93       	push	r17
    42dc:	cf 93       	push	r28
    42de:	df 93       	push	r29
    42e0:	21 15       	cp	r18, r1
    42e2:	31 05       	cpc	r19, r1
    42e4:	81 f0       	breq	.+32     	; 0x4306 <Print::print(long, int)+0x36>
    42e6:	2a 30       	cpi	r18, 0x0A	; 10
    42e8:	31 05       	cpc	r19, r1
    42ea:	19 f4       	brne	.+6      	; 0x42f2 <Print::print(long, int)+0x22>
    42ec:	2a e0       	ldi	r18, 0x0A	; 10
    42ee:	77 fd       	sbrc	r23, 7
    42f0:	1a c0       	rjmp	.+52     	; 0x4326 <Print::print(long, int)+0x56>
    42f2:	df 91       	pop	r29
    42f4:	cf 91       	pop	r28
    42f6:	1f 91       	pop	r17
    42f8:	0f 91       	pop	r16
    42fa:	ff 90       	pop	r15
    42fc:	ef 90       	pop	r14
    42fe:	df 90       	pop	r13
    4300:	cf 90       	pop	r12
    4302:	0c 94 08 21 	jmp	0x4210	; 0x4210 <Print::printNumber(unsigned long, unsigned char)>
    4306:	dc 01       	movw	r26, r24
    4308:	ed 91       	ld	r30, X+
    430a:	fc 91       	ld	r31, X
    430c:	01 90       	ld	r0, Z+
    430e:	f0 81       	ld	r31, Z
    4310:	e0 2d       	mov	r30, r0
    4312:	64 2f       	mov	r22, r20
    4314:	df 91       	pop	r29
    4316:	cf 91       	pop	r28
    4318:	1f 91       	pop	r17
    431a:	0f 91       	pop	r16
    431c:	ff 90       	pop	r15
    431e:	ef 90       	pop	r14
    4320:	df 90       	pop	r13
    4322:	cf 90       	pop	r12
    4324:	09 94       	ijmp
    4326:	6a 01       	movw	r12, r20
    4328:	7b 01       	movw	r14, r22
    432a:	ec 01       	movw	r28, r24
    432c:	e8 81       	ld	r30, Y
    432e:	f9 81       	ldd	r31, Y+1	; 0x01
    4330:	01 90       	ld	r0, Z+
    4332:	f0 81       	ld	r31, Z
    4334:	e0 2d       	mov	r30, r0
    4336:	6d e2       	ldi	r22, 0x2D	; 45
    4338:	09 95       	icall
    433a:	8c 01       	movw	r16, r24
    433c:	44 27       	eor	r20, r20
    433e:	55 27       	eor	r21, r21
    4340:	ba 01       	movw	r22, r20
    4342:	4c 19       	sub	r20, r12
    4344:	5d 09       	sbc	r21, r13
    4346:	6e 09       	sbc	r22, r14
    4348:	7f 09       	sbc	r23, r15
    434a:	2a e0       	ldi	r18, 0x0A	; 10
    434c:	ce 01       	movw	r24, r28
    434e:	0e 94 08 21 	call	0x4210	; 0x4210 <Print::printNumber(unsigned long, unsigned char)>
    4352:	80 0f       	add	r24, r16
    4354:	91 1f       	adc	r25, r17
    4356:	df 91       	pop	r29
    4358:	cf 91       	pop	r28
    435a:	1f 91       	pop	r17
    435c:	0f 91       	pop	r16
    435e:	ff 90       	pop	r15
    4360:	ef 90       	pop	r14
    4362:	df 90       	pop	r13
    4364:	cf 90       	pop	r12
    4366:	08 95       	ret

00004368 <Print::print(int, int)>:
    4368:	9a 01       	movw	r18, r20
    436a:	ab 01       	movw	r20, r22
    436c:	77 0f       	add	r23, r23
    436e:	66 0b       	sbc	r22, r22
    4370:	77 0b       	sbc	r23, r23
    4372:	0c 94 68 21 	jmp	0x42d0	; 0x42d0 <Print::print(long, int)>

00004376 <Print::print(unsigned long, int)>:
    4376:	21 15       	cp	r18, r1
    4378:	31 05       	cpc	r19, r1
    437a:	41 f4       	brne	.+16     	; 0x438c <Print::print(unsigned long, int)+0x16>
    437c:	dc 01       	movw	r26, r24
    437e:	ed 91       	ld	r30, X+
    4380:	fc 91       	ld	r31, X
    4382:	01 90       	ld	r0, Z+
    4384:	f0 81       	ld	r31, Z
    4386:	e0 2d       	mov	r30, r0
    4388:	64 2f       	mov	r22, r20
    438a:	09 94       	ijmp
    438c:	0c 94 08 21 	jmp	0x4210	; 0x4210 <Print::printNumber(unsigned long, unsigned char)>

00004390 <Print::print(unsigned char, int)>:
    4390:	9a 01       	movw	r18, r20
    4392:	46 2f       	mov	r20, r22
    4394:	50 e0       	ldi	r21, 0x00	; 0
    4396:	70 e0       	ldi	r23, 0x00	; 0
    4398:	60 e0       	ldi	r22, 0x00	; 0
    439a:	0c 94 bb 21 	jmp	0x4376	; 0x4376 <Print::print(unsigned long, int)>

0000439e <Print::print(unsigned int, int)>:
    439e:	9a 01       	movw	r18, r20
    43a0:	ab 01       	movw	r20, r22
    43a2:	70 e0       	ldi	r23, 0x00	; 0
    43a4:	60 e0       	ldi	r22, 0x00	; 0
    43a6:	0c 94 bb 21 	jmp	0x4376	; 0x4376 <Print::print(unsigned long, int)>

000043aa <__vector_23>:
    43aa:	1f 92       	push	r1
    43ac:	0f 92       	push	r0
    43ae:	0f b6       	in	r0, 0x3f	; 63
    43b0:	0f 92       	push	r0
    43b2:	11 24       	eor	r1, r1
    43b4:	2f 93       	push	r18
    43b6:	3f 93       	push	r19
    43b8:	8f 93       	push	r24
    43ba:	9f 93       	push	r25
    43bc:	af 93       	push	r26
    43be:	bf 93       	push	r27
    43c0:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_millis>
    43c4:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_millis+0x1>
    43c8:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_millis+0x2>
    43cc:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_millis+0x3>
    43d0:	30 91 3e 05 	lds	r19, 0x053E	; 0x80053e <timer0_fract>
    43d4:	23 e0       	ldi	r18, 0x03	; 3
    43d6:	23 0f       	add	r18, r19
    43d8:	2d 37       	cpi	r18, 0x7D	; 125
    43da:	68 f1       	brcs	.+90     	; 0x4436 <__vector_23+0x8c>
    43dc:	26 e8       	ldi	r18, 0x86	; 134
    43de:	23 0f       	add	r18, r19
    43e0:	02 96       	adiw	r24, 0x02	; 2
    43e2:	a1 1d       	adc	r26, r1
    43e4:	b1 1d       	adc	r27, r1
    43e6:	20 93 3e 05 	sts	0x053E, r18	; 0x80053e <timer0_fract>
    43ea:	80 93 3f 05 	sts	0x053F, r24	; 0x80053f <timer0_millis>
    43ee:	90 93 40 05 	sts	0x0540, r25	; 0x800540 <timer0_millis+0x1>
    43f2:	a0 93 41 05 	sts	0x0541, r26	; 0x800541 <timer0_millis+0x2>
    43f6:	b0 93 42 05 	sts	0x0542, r27	; 0x800542 <timer0_millis+0x3>
    43fa:	80 91 43 05 	lds	r24, 0x0543	; 0x800543 <timer0_overflow_count>
    43fe:	90 91 44 05 	lds	r25, 0x0544	; 0x800544 <timer0_overflow_count+0x1>
    4402:	a0 91 45 05 	lds	r26, 0x0545	; 0x800545 <timer0_overflow_count+0x2>
    4406:	b0 91 46 05 	lds	r27, 0x0546	; 0x800546 <timer0_overflow_count+0x3>
    440a:	01 96       	adiw	r24, 0x01	; 1
    440c:	a1 1d       	adc	r26, r1
    440e:	b1 1d       	adc	r27, r1
    4410:	80 93 43 05 	sts	0x0543, r24	; 0x800543 <timer0_overflow_count>
    4414:	90 93 44 05 	sts	0x0544, r25	; 0x800544 <timer0_overflow_count+0x1>
    4418:	a0 93 45 05 	sts	0x0545, r26	; 0x800545 <timer0_overflow_count+0x2>
    441c:	b0 93 46 05 	sts	0x0546, r27	; 0x800546 <timer0_overflow_count+0x3>
    4420:	bf 91       	pop	r27
    4422:	af 91       	pop	r26
    4424:	9f 91       	pop	r25
    4426:	8f 91       	pop	r24
    4428:	3f 91       	pop	r19
    442a:	2f 91       	pop	r18
    442c:	0f 90       	pop	r0
    442e:	0f be       	out	0x3f, r0	; 63
    4430:	0f 90       	pop	r0
    4432:	1f 90       	pop	r1
    4434:	18 95       	reti
    4436:	01 96       	adiw	r24, 0x01	; 1
    4438:	a1 1d       	adc	r26, r1
    443a:	b1 1d       	adc	r27, r1
    443c:	d4 cf       	rjmp	.-88     	; 0x43e6 <__vector_23+0x3c>

0000443e <delay>:
    443e:	8f 92       	push	r8
    4440:	9f 92       	push	r9
    4442:	af 92       	push	r10
    4444:	bf 92       	push	r11
    4446:	cf 92       	push	r12
    4448:	df 92       	push	r13
    444a:	ef 92       	push	r14
    444c:	ff 92       	push	r15
    444e:	4b 01       	movw	r8, r22
    4450:	5c 01       	movw	r10, r24
    4452:	9f b7       	in	r25, 0x3f	; 63
    4454:	f8 94       	cli
    4456:	c0 90 43 05 	lds	r12, 0x0543	; 0x800543 <timer0_overflow_count>
    445a:	d0 90 44 05 	lds	r13, 0x0544	; 0x800544 <timer0_overflow_count+0x1>
    445e:	e0 90 45 05 	lds	r14, 0x0545	; 0x800545 <timer0_overflow_count+0x2>
    4462:	f0 90 46 05 	lds	r15, 0x0546	; 0x800546 <timer0_overflow_count+0x3>
    4466:	86 b5       	in	r24, 0x26	; 38
    4468:	a8 9b       	sbis	0x15, 0	; 21
    446a:	07 c0       	rjmp	.+14     	; 0x447a <delay+0x3c>
    446c:	8f 3f       	cpi	r24, 0xFF	; 255
    446e:	29 f0       	breq	.+10     	; 0x447a <delay+0x3c>
    4470:	2f ef       	ldi	r18, 0xFF	; 255
    4472:	c2 1a       	sub	r12, r18
    4474:	d2 0a       	sbc	r13, r18
    4476:	e2 0a       	sbc	r14, r18
    4478:	f2 0a       	sbc	r15, r18
    447a:	9f bf       	out	0x3f, r25	; 63
    447c:	fe 2c       	mov	r15, r14
    447e:	ed 2c       	mov	r14, r13
    4480:	dc 2c       	mov	r13, r12
    4482:	cc 24       	eor	r12, r12
    4484:	c8 0e       	add	r12, r24
    4486:	d1 1c       	adc	r13, r1
    4488:	e1 1c       	adc	r14, r1
    448a:	f1 1c       	adc	r15, r1
    448c:	cc 0c       	add	r12, r12
    448e:	dd 1c       	adc	r13, r13
    4490:	ee 1c       	adc	r14, r14
    4492:	ff 1c       	adc	r15, r15
    4494:	cc 0c       	add	r12, r12
    4496:	dd 1c       	adc	r13, r13
    4498:	ee 1c       	adc	r14, r14
    449a:	ff 1c       	adc	r15, r15
    449c:	81 14       	cp	r8, r1
    449e:	91 04       	cpc	r9, r1
    44a0:	a1 04       	cpc	r10, r1
    44a2:	b1 04       	cpc	r11, r1
    44a4:	09 f4       	brne	.+2      	; 0x44a8 <delay+0x6a>
    44a6:	3e c0       	rjmp	.+124    	; 0x4524 <delay+0xe6>
    44a8:	0e 94 f1 22 	call	0x45e2	; 0x45e2 <yield>
    44ac:	3f b7       	in	r19, 0x3f	; 63
    44ae:	f8 94       	cli
    44b0:	80 91 43 05 	lds	r24, 0x0543	; 0x800543 <timer0_overflow_count>
    44b4:	90 91 44 05 	lds	r25, 0x0544	; 0x800544 <timer0_overflow_count+0x1>
    44b8:	a0 91 45 05 	lds	r26, 0x0545	; 0x800545 <timer0_overflow_count+0x2>
    44bc:	b0 91 46 05 	lds	r27, 0x0546	; 0x800546 <timer0_overflow_count+0x3>
    44c0:	26 b5       	in	r18, 0x26	; 38
    44c2:	a8 9b       	sbis	0x15, 0	; 21
    44c4:	05 c0       	rjmp	.+10     	; 0x44d0 <delay+0x92>
    44c6:	2f 3f       	cpi	r18, 0xFF	; 255
    44c8:	19 f0       	breq	.+6      	; 0x44d0 <delay+0x92>
    44ca:	01 96       	adiw	r24, 0x01	; 1
    44cc:	a1 1d       	adc	r26, r1
    44ce:	b1 1d       	adc	r27, r1
    44d0:	3f bf       	out	0x3f, r19	; 63
    44d2:	ba 2f       	mov	r27, r26
    44d4:	a9 2f       	mov	r26, r25
    44d6:	98 2f       	mov	r25, r24
    44d8:	88 27       	eor	r24, r24
    44da:	82 0f       	add	r24, r18
    44dc:	91 1d       	adc	r25, r1
    44de:	a1 1d       	adc	r26, r1
    44e0:	b1 1d       	adc	r27, r1
    44e2:	88 0f       	add	r24, r24
    44e4:	99 1f       	adc	r25, r25
    44e6:	aa 1f       	adc	r26, r26
    44e8:	bb 1f       	adc	r27, r27
    44ea:	88 0f       	add	r24, r24
    44ec:	99 1f       	adc	r25, r25
    44ee:	aa 1f       	adc	r26, r26
    44f0:	bb 1f       	adc	r27, r27
    44f2:	8c 19       	sub	r24, r12
    44f4:	9d 09       	sbc	r25, r13
    44f6:	ae 09       	sbc	r26, r14
    44f8:	bf 09       	sbc	r27, r15
    44fa:	88 3e       	cpi	r24, 0xE8	; 232
    44fc:	93 40       	sbci	r25, 0x03	; 3
    44fe:	a1 05       	cpc	r26, r1
    4500:	b1 05       	cpc	r27, r1
    4502:	90 f2       	brcs	.-92     	; 0x44a8 <delay+0x6a>
    4504:	81 e0       	ldi	r24, 0x01	; 1
    4506:	88 1a       	sub	r8, r24
    4508:	91 08       	sbc	r9, r1
    450a:	a1 08       	sbc	r10, r1
    450c:	b1 08       	sbc	r11, r1
    450e:	28 ee       	ldi	r18, 0xE8	; 232
    4510:	c2 0e       	add	r12, r18
    4512:	23 e0       	ldi	r18, 0x03	; 3
    4514:	d2 1e       	adc	r13, r18
    4516:	e1 1c       	adc	r14, r1
    4518:	f1 1c       	adc	r15, r1
    451a:	81 14       	cp	r8, r1
    451c:	91 04       	cpc	r9, r1
    451e:	a1 04       	cpc	r10, r1
    4520:	b1 04       	cpc	r11, r1
    4522:	21 f6       	brne	.-120    	; 0x44ac <delay+0x6e>
    4524:	ff 90       	pop	r15
    4526:	ef 90       	pop	r14
    4528:	df 90       	pop	r13
    452a:	cf 90       	pop	r12
    452c:	bf 90       	pop	r11
    452e:	af 90       	pop	r10
    4530:	9f 90       	pop	r9
    4532:	8f 90       	pop	r8
    4534:	08 95       	ret

00004536 <init>:
    4536:	78 94       	sei
    4538:	84 b5       	in	r24, 0x24	; 36
    453a:	82 60       	ori	r24, 0x02	; 2
    453c:	84 bd       	out	0x24, r24	; 36
    453e:	84 b5       	in	r24, 0x24	; 36
    4540:	81 60       	ori	r24, 0x01	; 1
    4542:	84 bd       	out	0x24, r24	; 36
    4544:	85 b5       	in	r24, 0x25	; 37
    4546:	82 60       	ori	r24, 0x02	; 2
    4548:	85 bd       	out	0x25, r24	; 37
    454a:	85 b5       	in	r24, 0x25	; 37
    454c:	81 60       	ori	r24, 0x01	; 1
    454e:	85 bd       	out	0x25, r24	; 37
    4550:	ee e6       	ldi	r30, 0x6E	; 110
    4552:	f0 e0       	ldi	r31, 0x00	; 0
    4554:	80 81       	ld	r24, Z
    4556:	81 60       	ori	r24, 0x01	; 1
    4558:	80 83       	st	Z, r24
    455a:	e1 e8       	ldi	r30, 0x81	; 129
    455c:	f0 e0       	ldi	r31, 0x00	; 0
    455e:	10 82       	st	Z, r1
    4560:	80 81       	ld	r24, Z
    4562:	82 60       	ori	r24, 0x02	; 2
    4564:	80 83       	st	Z, r24
    4566:	80 81       	ld	r24, Z
    4568:	81 60       	ori	r24, 0x01	; 1
    456a:	80 83       	st	Z, r24
    456c:	e0 e8       	ldi	r30, 0x80	; 128
    456e:	f0 e0       	ldi	r31, 0x00	; 0
    4570:	80 81       	ld	r24, Z
    4572:	81 60       	ori	r24, 0x01	; 1
    4574:	80 83       	st	Z, r24
    4576:	e1 e9       	ldi	r30, 0x91	; 145
    4578:	f0 e0       	ldi	r31, 0x00	; 0
    457a:	80 81       	ld	r24, Z
    457c:	82 60       	ori	r24, 0x02	; 2
    457e:	80 83       	st	Z, r24
    4580:	80 81       	ld	r24, Z
    4582:	81 60       	ori	r24, 0x01	; 1
    4584:	80 83       	st	Z, r24
    4586:	e0 e9       	ldi	r30, 0x90	; 144
    4588:	f0 e0       	ldi	r31, 0x00	; 0
    458a:	80 81       	ld	r24, Z
    458c:	81 60       	ori	r24, 0x01	; 1
    458e:	80 83       	st	Z, r24
    4590:	e1 ec       	ldi	r30, 0xC1	; 193
    4592:	f0 e0       	ldi	r31, 0x00	; 0
    4594:	80 81       	ld	r24, Z
    4596:	84 60       	ori	r24, 0x04	; 4
    4598:	80 83       	st	Z, r24
    459a:	80 81       	ld	r24, Z
    459c:	82 60       	ori	r24, 0x02	; 2
    459e:	80 83       	st	Z, r24
    45a0:	80 81       	ld	r24, Z
    45a2:	81 60       	ori	r24, 0x01	; 1
    45a4:	80 83       	st	Z, r24
    45a6:	e3 ec       	ldi	r30, 0xC3	; 195
    45a8:	f0 e0       	ldi	r31, 0x00	; 0
    45aa:	80 81       	ld	r24, Z
    45ac:	81 60       	ori	r24, 0x01	; 1
    45ae:	80 83       	st	Z, r24
    45b0:	e0 ec       	ldi	r30, 0xC0	; 192
    45b2:	f0 e0       	ldi	r31, 0x00	; 0
    45b4:	80 81       	ld	r24, Z
    45b6:	82 60       	ori	r24, 0x02	; 2
    45b8:	80 83       	st	Z, r24
    45ba:	e2 ec       	ldi	r30, 0xC2	; 194
    45bc:	f0 e0       	ldi	r31, 0x00	; 0
    45be:	80 81       	ld	r24, Z
    45c0:	81 60       	ori	r24, 0x01	; 1
    45c2:	80 83       	st	Z, r24
    45c4:	ea e7       	ldi	r30, 0x7A	; 122
    45c6:	f0 e0       	ldi	r31, 0x00	; 0
    45c8:	80 81       	ld	r24, Z
    45ca:	84 60       	ori	r24, 0x04	; 4
    45cc:	80 83       	st	Z, r24
    45ce:	80 81       	ld	r24, Z
    45d0:	82 60       	ori	r24, 0x02	; 2
    45d2:	80 83       	st	Z, r24
    45d4:	80 81       	ld	r24, Z
    45d6:	81 60       	ori	r24, 0x01	; 1
    45d8:	80 83       	st	Z, r24
    45da:	80 81       	ld	r24, Z
    45dc:	80 68       	ori	r24, 0x80	; 128
    45de:	80 83       	st	Z, r24
    45e0:	08 95       	ret

000045e2 <yield>:
    45e2:	08 95       	ret

000045e4 <__udivmodhi4>:
    45e4:	aa 1b       	sub	r26, r26
    45e6:	bb 1b       	sub	r27, r27
    45e8:	51 e1       	ldi	r21, 0x11	; 17
    45ea:	07 c0       	rjmp	.+14     	; 0x45fa <__udivmodhi4_ep>

000045ec <__udivmodhi4_loop>:
    45ec:	aa 1f       	adc	r26, r26
    45ee:	bb 1f       	adc	r27, r27
    45f0:	a6 17       	cp	r26, r22
    45f2:	b7 07       	cpc	r27, r23
    45f4:	10 f0       	brcs	.+4      	; 0x45fa <__udivmodhi4_ep>
    45f6:	a6 1b       	sub	r26, r22
    45f8:	b7 0b       	sbc	r27, r23

000045fa <__udivmodhi4_ep>:
    45fa:	88 1f       	adc	r24, r24
    45fc:	99 1f       	adc	r25, r25
    45fe:	5a 95       	dec	r21
    4600:	a9 f7       	brne	.-22     	; 0x45ec <__udivmodhi4_loop>
    4602:	80 95       	com	r24
    4604:	90 95       	com	r25
    4606:	bc 01       	movw	r22, r24
    4608:	cd 01       	movw	r24, r26
    460a:	08 95       	ret

0000460c <__divmodhi4>:
    460c:	97 fb       	bst	r25, 7
    460e:	07 2e       	mov	r0, r23
    4610:	16 f4       	brtc	.+4      	; 0x4616 <__divmodhi4+0xa>
    4612:	00 94       	com	r0
    4614:	07 d0       	rcall	.+14     	; 0x4624 <__divmodhi4_neg1>
    4616:	77 fd       	sbrc	r23, 7
    4618:	09 d0       	rcall	.+18     	; 0x462c <__divmodhi4_neg2>
    461a:	0e 94 f2 22 	call	0x45e4	; 0x45e4 <__udivmodhi4>
    461e:	07 fc       	sbrc	r0, 7
    4620:	05 d0       	rcall	.+10     	; 0x462c <__divmodhi4_neg2>
    4622:	3e f4       	brtc	.+14     	; 0x4632 <__divmodhi4_exit>

00004624 <__divmodhi4_neg1>:
    4624:	90 95       	com	r25
    4626:	81 95       	neg	r24
    4628:	9f 4f       	sbci	r25, 0xFF	; 255
    462a:	08 95       	ret

0000462c <__divmodhi4_neg2>:
    462c:	70 95       	com	r23
    462e:	61 95       	neg	r22
    4630:	7f 4f       	sbci	r23, 0xFF	; 255

00004632 <__divmodhi4_exit>:
    4632:	08 95       	ret

00004634 <__udivmodsi4>:
    4634:	a1 e2       	ldi	r26, 0x21	; 33
    4636:	1a 2e       	mov	r1, r26
    4638:	aa 1b       	sub	r26, r26
    463a:	bb 1b       	sub	r27, r27
    463c:	fd 01       	movw	r30, r26
    463e:	0d c0       	rjmp	.+26     	; 0x465a <__udivmodsi4_ep>

00004640 <__udivmodsi4_loop>:
    4640:	aa 1f       	adc	r26, r26
    4642:	bb 1f       	adc	r27, r27
    4644:	ee 1f       	adc	r30, r30
    4646:	ff 1f       	adc	r31, r31
    4648:	a2 17       	cp	r26, r18
    464a:	b3 07       	cpc	r27, r19
    464c:	e4 07       	cpc	r30, r20
    464e:	f5 07       	cpc	r31, r21
    4650:	20 f0       	brcs	.+8      	; 0x465a <__udivmodsi4_ep>
    4652:	a2 1b       	sub	r26, r18
    4654:	b3 0b       	sbc	r27, r19
    4656:	e4 0b       	sbc	r30, r20
    4658:	f5 0b       	sbc	r31, r21

0000465a <__udivmodsi4_ep>:
    465a:	66 1f       	adc	r22, r22
    465c:	77 1f       	adc	r23, r23
    465e:	88 1f       	adc	r24, r24
    4660:	99 1f       	adc	r25, r25
    4662:	1a 94       	dec	r1
    4664:	69 f7       	brne	.-38     	; 0x4640 <__udivmodsi4_loop>
    4666:	60 95       	com	r22
    4668:	70 95       	com	r23
    466a:	80 95       	com	r24
    466c:	90 95       	com	r25
    466e:	9b 01       	movw	r18, r22
    4670:	ac 01       	movw	r20, r24
    4672:	bd 01       	movw	r22, r26
    4674:	cf 01       	movw	r24, r30
    4676:	08 95       	ret

00004678 <__tablejump2__>:
    4678:	ee 0f       	add	r30, r30
    467a:	ff 1f       	adc	r31, r31
    467c:	05 90       	lpm	r0, Z+
    467e:	f4 91       	lpm	r31, Z
    4680:	e0 2d       	mov	r30, r0
    4682:	09 94       	ijmp

00004684 <__subsf3>:
    4684:	50 58       	subi	r21, 0x80	; 128

00004686 <__addsf3>:
    4686:	bb 27       	eor	r27, r27
    4688:	aa 27       	eor	r26, r26
    468a:	0e 94 5a 23 	call	0x46b4	; 0x46b4 <__addsf3x>
    468e:	0c 94 62 24 	jmp	0x48c4	; 0x48c4 <__fp_round>
    4692:	0e 94 54 24 	call	0x48a8	; 0x48a8 <__fp_pscA>
    4696:	38 f0       	brcs	.+14     	; 0x46a6 <__addsf3+0x20>
    4698:	0e 94 5b 24 	call	0x48b6	; 0x48b6 <__fp_pscB>
    469c:	20 f0       	brcs	.+8      	; 0x46a6 <__addsf3+0x20>
    469e:	39 f4       	brne	.+14     	; 0x46ae <__addsf3+0x28>
    46a0:	9f 3f       	cpi	r25, 0xFF	; 255
    46a2:	19 f4       	brne	.+6      	; 0x46aa <__addsf3+0x24>
    46a4:	26 f4       	brtc	.+8      	; 0x46ae <__addsf3+0x28>
    46a6:	0c 94 51 24 	jmp	0x48a2	; 0x48a2 <__fp_nan>
    46aa:	0e f4       	brtc	.+2      	; 0x46ae <__addsf3+0x28>
    46ac:	e0 95       	com	r30
    46ae:	e7 fb       	bst	r30, 7
    46b0:	0c 94 4b 24 	jmp	0x4896	; 0x4896 <__fp_inf>

000046b4 <__addsf3x>:
    46b4:	e9 2f       	mov	r30, r25
    46b6:	0e 94 73 24 	call	0x48e6	; 0x48e6 <__fp_split3>
    46ba:	58 f3       	brcs	.-42     	; 0x4692 <__addsf3+0xc>
    46bc:	ba 17       	cp	r27, r26
    46be:	62 07       	cpc	r22, r18
    46c0:	73 07       	cpc	r23, r19
    46c2:	84 07       	cpc	r24, r20
    46c4:	95 07       	cpc	r25, r21
    46c6:	20 f0       	brcs	.+8      	; 0x46d0 <__addsf3x+0x1c>
    46c8:	79 f4       	brne	.+30     	; 0x46e8 <__addsf3x+0x34>
    46ca:	a6 f5       	brtc	.+104    	; 0x4734 <__addsf3x+0x80>
    46cc:	0c 94 95 24 	jmp	0x492a	; 0x492a <__fp_zero>
    46d0:	0e f4       	brtc	.+2      	; 0x46d4 <__addsf3x+0x20>
    46d2:	e0 95       	com	r30
    46d4:	0b 2e       	mov	r0, r27
    46d6:	ba 2f       	mov	r27, r26
    46d8:	a0 2d       	mov	r26, r0
    46da:	0b 01       	movw	r0, r22
    46dc:	b9 01       	movw	r22, r18
    46de:	90 01       	movw	r18, r0
    46e0:	0c 01       	movw	r0, r24
    46e2:	ca 01       	movw	r24, r20
    46e4:	a0 01       	movw	r20, r0
    46e6:	11 24       	eor	r1, r1
    46e8:	ff 27       	eor	r31, r31
    46ea:	59 1b       	sub	r21, r25
    46ec:	99 f0       	breq	.+38     	; 0x4714 <__addsf3x+0x60>
    46ee:	59 3f       	cpi	r21, 0xF9	; 249
    46f0:	50 f4       	brcc	.+20     	; 0x4706 <__addsf3x+0x52>
    46f2:	50 3e       	cpi	r21, 0xE0	; 224
    46f4:	68 f1       	brcs	.+90     	; 0x4750 <__addsf3x+0x9c>
    46f6:	1a 16       	cp	r1, r26
    46f8:	f0 40       	sbci	r31, 0x00	; 0
    46fa:	a2 2f       	mov	r26, r18
    46fc:	23 2f       	mov	r18, r19
    46fe:	34 2f       	mov	r19, r20
    4700:	44 27       	eor	r20, r20
    4702:	58 5f       	subi	r21, 0xF8	; 248
    4704:	f3 cf       	rjmp	.-26     	; 0x46ec <__addsf3x+0x38>
    4706:	46 95       	lsr	r20
    4708:	37 95       	ror	r19
    470a:	27 95       	ror	r18
    470c:	a7 95       	ror	r26
    470e:	f0 40       	sbci	r31, 0x00	; 0
    4710:	53 95       	inc	r21
    4712:	c9 f7       	brne	.-14     	; 0x4706 <__addsf3x+0x52>
    4714:	7e f4       	brtc	.+30     	; 0x4734 <__addsf3x+0x80>
    4716:	1f 16       	cp	r1, r31
    4718:	ba 0b       	sbc	r27, r26
    471a:	62 0b       	sbc	r22, r18
    471c:	73 0b       	sbc	r23, r19
    471e:	84 0b       	sbc	r24, r20
    4720:	ba f0       	brmi	.+46     	; 0x4750 <__addsf3x+0x9c>
    4722:	91 50       	subi	r25, 0x01	; 1
    4724:	a1 f0       	breq	.+40     	; 0x474e <__addsf3x+0x9a>
    4726:	ff 0f       	add	r31, r31
    4728:	bb 1f       	adc	r27, r27
    472a:	66 1f       	adc	r22, r22
    472c:	77 1f       	adc	r23, r23
    472e:	88 1f       	adc	r24, r24
    4730:	c2 f7       	brpl	.-16     	; 0x4722 <__addsf3x+0x6e>
    4732:	0e c0       	rjmp	.+28     	; 0x4750 <__addsf3x+0x9c>
    4734:	ba 0f       	add	r27, r26
    4736:	62 1f       	adc	r22, r18
    4738:	73 1f       	adc	r23, r19
    473a:	84 1f       	adc	r24, r20
    473c:	48 f4       	brcc	.+18     	; 0x4750 <__addsf3x+0x9c>
    473e:	87 95       	ror	r24
    4740:	77 95       	ror	r23
    4742:	67 95       	ror	r22
    4744:	b7 95       	ror	r27
    4746:	f7 95       	ror	r31
    4748:	9e 3f       	cpi	r25, 0xFE	; 254
    474a:	08 f0       	brcs	.+2      	; 0x474e <__addsf3x+0x9a>
    474c:	b0 cf       	rjmp	.-160    	; 0x46ae <__addsf3+0x28>
    474e:	93 95       	inc	r25
    4750:	88 0f       	add	r24, r24
    4752:	08 f0       	brcs	.+2      	; 0x4756 <__addsf3x+0xa2>
    4754:	99 27       	eor	r25, r25
    4756:	ee 0f       	add	r30, r30
    4758:	97 95       	ror	r25
    475a:	87 95       	ror	r24
    475c:	08 95       	ret

0000475e <__cmpsf2>:
    475e:	0e 94 27 24 	call	0x484e	; 0x484e <__fp_cmp>
    4762:	08 f4       	brcc	.+2      	; 0x4766 <__cmpsf2+0x8>
    4764:	81 e0       	ldi	r24, 0x01	; 1
    4766:	08 95       	ret

00004768 <__fixsfsi>:
    4768:	0e 94 bb 23 	call	0x4776	; 0x4776 <__fixunssfsi>
    476c:	68 94       	set
    476e:	b1 11       	cpse	r27, r1
    4770:	0c 94 96 24 	jmp	0x492c	; 0x492c <__fp_szero>
    4774:	08 95       	ret

00004776 <__fixunssfsi>:
    4776:	0e 94 7b 24 	call	0x48f6	; 0x48f6 <__fp_splitA>
    477a:	88 f0       	brcs	.+34     	; 0x479e <__fixunssfsi+0x28>
    477c:	9f 57       	subi	r25, 0x7F	; 127
    477e:	98 f0       	brcs	.+38     	; 0x47a6 <__fixunssfsi+0x30>
    4780:	b9 2f       	mov	r27, r25
    4782:	99 27       	eor	r25, r25
    4784:	b7 51       	subi	r27, 0x17	; 23
    4786:	b0 f0       	brcs	.+44     	; 0x47b4 <__fixunssfsi+0x3e>
    4788:	e1 f0       	breq	.+56     	; 0x47c2 <__fixunssfsi+0x4c>
    478a:	66 0f       	add	r22, r22
    478c:	77 1f       	adc	r23, r23
    478e:	88 1f       	adc	r24, r24
    4790:	99 1f       	adc	r25, r25
    4792:	1a f0       	brmi	.+6      	; 0x479a <__fixunssfsi+0x24>
    4794:	ba 95       	dec	r27
    4796:	c9 f7       	brne	.-14     	; 0x478a <__fixunssfsi+0x14>
    4798:	14 c0       	rjmp	.+40     	; 0x47c2 <__fixunssfsi+0x4c>
    479a:	b1 30       	cpi	r27, 0x01	; 1
    479c:	91 f0       	breq	.+36     	; 0x47c2 <__fixunssfsi+0x4c>
    479e:	0e 94 95 24 	call	0x492a	; 0x492a <__fp_zero>
    47a2:	b1 e0       	ldi	r27, 0x01	; 1
    47a4:	08 95       	ret
    47a6:	0c 94 95 24 	jmp	0x492a	; 0x492a <__fp_zero>
    47aa:	67 2f       	mov	r22, r23
    47ac:	78 2f       	mov	r23, r24
    47ae:	88 27       	eor	r24, r24
    47b0:	b8 5f       	subi	r27, 0xF8	; 248
    47b2:	39 f0       	breq	.+14     	; 0x47c2 <__fixunssfsi+0x4c>
    47b4:	b9 3f       	cpi	r27, 0xF9	; 249
    47b6:	cc f3       	brlt	.-14     	; 0x47aa <__fixunssfsi+0x34>
    47b8:	86 95       	lsr	r24
    47ba:	77 95       	ror	r23
    47bc:	67 95       	ror	r22
    47be:	b3 95       	inc	r27
    47c0:	d9 f7       	brne	.-10     	; 0x47b8 <__fixunssfsi+0x42>
    47c2:	3e f4       	brtc	.+14     	; 0x47d2 <__fixunssfsi+0x5c>
    47c4:	90 95       	com	r25
    47c6:	80 95       	com	r24
    47c8:	70 95       	com	r23
    47ca:	61 95       	neg	r22
    47cc:	7f 4f       	sbci	r23, 0xFF	; 255
    47ce:	8f 4f       	sbci	r24, 0xFF	; 255
    47d0:	9f 4f       	sbci	r25, 0xFF	; 255
    47d2:	08 95       	ret

000047d4 <__floatunsisf>:
    47d4:	e8 94       	clt
    47d6:	09 c0       	rjmp	.+18     	; 0x47ea <__floatsisf+0x12>

000047d8 <__floatsisf>:
    47d8:	97 fb       	bst	r25, 7
    47da:	3e f4       	brtc	.+14     	; 0x47ea <__floatsisf+0x12>
    47dc:	90 95       	com	r25
    47de:	80 95       	com	r24
    47e0:	70 95       	com	r23
    47e2:	61 95       	neg	r22
    47e4:	7f 4f       	sbci	r23, 0xFF	; 255
    47e6:	8f 4f       	sbci	r24, 0xFF	; 255
    47e8:	9f 4f       	sbci	r25, 0xFF	; 255
    47ea:	99 23       	and	r25, r25
    47ec:	a9 f0       	breq	.+42     	; 0x4818 <__floatsisf+0x40>
    47ee:	f9 2f       	mov	r31, r25
    47f0:	96 e9       	ldi	r25, 0x96	; 150
    47f2:	bb 27       	eor	r27, r27
    47f4:	93 95       	inc	r25
    47f6:	f6 95       	lsr	r31
    47f8:	87 95       	ror	r24
    47fa:	77 95       	ror	r23
    47fc:	67 95       	ror	r22
    47fe:	b7 95       	ror	r27
    4800:	f1 11       	cpse	r31, r1
    4802:	f8 cf       	rjmp	.-16     	; 0x47f4 <__floatsisf+0x1c>
    4804:	fa f4       	brpl	.+62     	; 0x4844 <__floatsisf+0x6c>
    4806:	bb 0f       	add	r27, r27
    4808:	11 f4       	brne	.+4      	; 0x480e <__floatsisf+0x36>
    480a:	60 ff       	sbrs	r22, 0
    480c:	1b c0       	rjmp	.+54     	; 0x4844 <__floatsisf+0x6c>
    480e:	6f 5f       	subi	r22, 0xFF	; 255
    4810:	7f 4f       	sbci	r23, 0xFF	; 255
    4812:	8f 4f       	sbci	r24, 0xFF	; 255
    4814:	9f 4f       	sbci	r25, 0xFF	; 255
    4816:	16 c0       	rjmp	.+44     	; 0x4844 <__floatsisf+0x6c>
    4818:	88 23       	and	r24, r24
    481a:	11 f0       	breq	.+4      	; 0x4820 <__floatsisf+0x48>
    481c:	96 e9       	ldi	r25, 0x96	; 150
    481e:	11 c0       	rjmp	.+34     	; 0x4842 <__floatsisf+0x6a>
    4820:	77 23       	and	r23, r23
    4822:	21 f0       	breq	.+8      	; 0x482c <__floatsisf+0x54>
    4824:	9e e8       	ldi	r25, 0x8E	; 142
    4826:	87 2f       	mov	r24, r23
    4828:	76 2f       	mov	r23, r22
    482a:	05 c0       	rjmp	.+10     	; 0x4836 <__floatsisf+0x5e>
    482c:	66 23       	and	r22, r22
    482e:	71 f0       	breq	.+28     	; 0x484c <__floatsisf+0x74>
    4830:	96 e8       	ldi	r25, 0x86	; 134
    4832:	86 2f       	mov	r24, r22
    4834:	70 e0       	ldi	r23, 0x00	; 0
    4836:	60 e0       	ldi	r22, 0x00	; 0
    4838:	2a f0       	brmi	.+10     	; 0x4844 <__floatsisf+0x6c>
    483a:	9a 95       	dec	r25
    483c:	66 0f       	add	r22, r22
    483e:	77 1f       	adc	r23, r23
    4840:	88 1f       	adc	r24, r24
    4842:	da f7       	brpl	.-10     	; 0x483a <__floatsisf+0x62>
    4844:	88 0f       	add	r24, r24
    4846:	96 95       	lsr	r25
    4848:	87 95       	ror	r24
    484a:	97 f9       	bld	r25, 7
    484c:	08 95       	ret

0000484e <__fp_cmp>:
    484e:	99 0f       	add	r25, r25
    4850:	00 08       	sbc	r0, r0
    4852:	55 0f       	add	r21, r21
    4854:	aa 0b       	sbc	r26, r26
    4856:	e0 e8       	ldi	r30, 0x80	; 128
    4858:	fe ef       	ldi	r31, 0xFE	; 254
    485a:	16 16       	cp	r1, r22
    485c:	17 06       	cpc	r1, r23
    485e:	e8 07       	cpc	r30, r24
    4860:	f9 07       	cpc	r31, r25
    4862:	c0 f0       	brcs	.+48     	; 0x4894 <__fp_cmp+0x46>
    4864:	12 16       	cp	r1, r18
    4866:	13 06       	cpc	r1, r19
    4868:	e4 07       	cpc	r30, r20
    486a:	f5 07       	cpc	r31, r21
    486c:	98 f0       	brcs	.+38     	; 0x4894 <__fp_cmp+0x46>
    486e:	62 1b       	sub	r22, r18
    4870:	73 0b       	sbc	r23, r19
    4872:	84 0b       	sbc	r24, r20
    4874:	95 0b       	sbc	r25, r21
    4876:	39 f4       	brne	.+14     	; 0x4886 <__fp_cmp+0x38>
    4878:	0a 26       	eor	r0, r26
    487a:	61 f0       	breq	.+24     	; 0x4894 <__fp_cmp+0x46>
    487c:	23 2b       	or	r18, r19
    487e:	24 2b       	or	r18, r20
    4880:	25 2b       	or	r18, r21
    4882:	21 f4       	brne	.+8      	; 0x488c <__fp_cmp+0x3e>
    4884:	08 95       	ret
    4886:	0a 26       	eor	r0, r26
    4888:	09 f4       	brne	.+2      	; 0x488c <__fp_cmp+0x3e>
    488a:	a1 40       	sbci	r26, 0x01	; 1
    488c:	a6 95       	lsr	r26
    488e:	8f ef       	ldi	r24, 0xFF	; 255
    4890:	81 1d       	adc	r24, r1
    4892:	81 1d       	adc	r24, r1
    4894:	08 95       	ret

00004896 <__fp_inf>:
    4896:	97 f9       	bld	r25, 7
    4898:	9f 67       	ori	r25, 0x7F	; 127
    489a:	80 e8       	ldi	r24, 0x80	; 128
    489c:	70 e0       	ldi	r23, 0x00	; 0
    489e:	60 e0       	ldi	r22, 0x00	; 0
    48a0:	08 95       	ret

000048a2 <__fp_nan>:
    48a2:	9f ef       	ldi	r25, 0xFF	; 255
    48a4:	80 ec       	ldi	r24, 0xC0	; 192
    48a6:	08 95       	ret

000048a8 <__fp_pscA>:
    48a8:	00 24       	eor	r0, r0
    48aa:	0a 94       	dec	r0
    48ac:	16 16       	cp	r1, r22
    48ae:	17 06       	cpc	r1, r23
    48b0:	18 06       	cpc	r1, r24
    48b2:	09 06       	cpc	r0, r25
    48b4:	08 95       	ret

000048b6 <__fp_pscB>:
    48b6:	00 24       	eor	r0, r0
    48b8:	0a 94       	dec	r0
    48ba:	12 16       	cp	r1, r18
    48bc:	13 06       	cpc	r1, r19
    48be:	14 06       	cpc	r1, r20
    48c0:	05 06       	cpc	r0, r21
    48c2:	08 95       	ret

000048c4 <__fp_round>:
    48c4:	09 2e       	mov	r0, r25
    48c6:	03 94       	inc	r0
    48c8:	00 0c       	add	r0, r0
    48ca:	11 f4       	brne	.+4      	; 0x48d0 <__fp_round+0xc>
    48cc:	88 23       	and	r24, r24
    48ce:	52 f0       	brmi	.+20     	; 0x48e4 <__fp_round+0x20>
    48d0:	bb 0f       	add	r27, r27
    48d2:	40 f4       	brcc	.+16     	; 0x48e4 <__fp_round+0x20>
    48d4:	bf 2b       	or	r27, r31
    48d6:	11 f4       	brne	.+4      	; 0x48dc <__fp_round+0x18>
    48d8:	60 ff       	sbrs	r22, 0
    48da:	04 c0       	rjmp	.+8      	; 0x48e4 <__fp_round+0x20>
    48dc:	6f 5f       	subi	r22, 0xFF	; 255
    48de:	7f 4f       	sbci	r23, 0xFF	; 255
    48e0:	8f 4f       	sbci	r24, 0xFF	; 255
    48e2:	9f 4f       	sbci	r25, 0xFF	; 255
    48e4:	08 95       	ret

000048e6 <__fp_split3>:
    48e6:	57 fd       	sbrc	r21, 7
    48e8:	90 58       	subi	r25, 0x80	; 128
    48ea:	44 0f       	add	r20, r20
    48ec:	55 1f       	adc	r21, r21
    48ee:	59 f0       	breq	.+22     	; 0x4906 <__fp_splitA+0x10>
    48f0:	5f 3f       	cpi	r21, 0xFF	; 255
    48f2:	71 f0       	breq	.+28     	; 0x4910 <__fp_splitA+0x1a>
    48f4:	47 95       	ror	r20

000048f6 <__fp_splitA>:
    48f6:	88 0f       	add	r24, r24
    48f8:	97 fb       	bst	r25, 7
    48fa:	99 1f       	adc	r25, r25
    48fc:	61 f0       	breq	.+24     	; 0x4916 <__fp_splitA+0x20>
    48fe:	9f 3f       	cpi	r25, 0xFF	; 255
    4900:	79 f0       	breq	.+30     	; 0x4920 <__fp_splitA+0x2a>
    4902:	87 95       	ror	r24
    4904:	08 95       	ret
    4906:	12 16       	cp	r1, r18
    4908:	13 06       	cpc	r1, r19
    490a:	14 06       	cpc	r1, r20
    490c:	55 1f       	adc	r21, r21
    490e:	f2 cf       	rjmp	.-28     	; 0x48f4 <__fp_split3+0xe>
    4910:	46 95       	lsr	r20
    4912:	f1 df       	rcall	.-30     	; 0x48f6 <__fp_splitA>
    4914:	08 c0       	rjmp	.+16     	; 0x4926 <__fp_splitA+0x30>
    4916:	16 16       	cp	r1, r22
    4918:	17 06       	cpc	r1, r23
    491a:	18 06       	cpc	r1, r24
    491c:	99 1f       	adc	r25, r25
    491e:	f1 cf       	rjmp	.-30     	; 0x4902 <__fp_splitA+0xc>
    4920:	86 95       	lsr	r24
    4922:	71 05       	cpc	r23, r1
    4924:	61 05       	cpc	r22, r1
    4926:	08 94       	sec
    4928:	08 95       	ret

0000492a <__fp_zero>:
    492a:	e8 94       	clt

0000492c <__fp_szero>:
    492c:	bb 27       	eor	r27, r27
    492e:	66 27       	eor	r22, r22
    4930:	77 27       	eor	r23, r23
    4932:	cb 01       	movw	r24, r22
    4934:	97 f9       	bld	r25, 7
    4936:	08 95       	ret

00004938 <__gesf2>:
    4938:	0e 94 27 24 	call	0x484e	; 0x484e <__fp_cmp>
    493c:	08 f4       	brcc	.+2      	; 0x4940 <__gesf2+0x8>
    493e:	8f ef       	ldi	r24, 0xFF	; 255
    4940:	08 95       	ret

00004942 <_exit>:
    4942:	f8 94       	cli

00004944 <__stop_program>:
    4944:	ff cf       	rjmp	.-2      	; 0x4944 <__stop_program>
