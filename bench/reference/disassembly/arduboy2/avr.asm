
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
      5c:	0c 94 bd 18 	jmp	0x317a	; 0x317a <__vector_23>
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
     68e:	c4 03       	fmuls	r20, r20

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
     6a2:	e8 e0       	ldi	r30, 0x08	; 8
     6a4:	f4 e3       	ldi	r31, 0x34	; 52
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
     6ce:	0e 94 fc 19 	call	0x33f8	; 0x33f8 <__tablejump2__>
     6d2:	c7 34       	cpi	r28, 0x47	; 71
     6d4:	d1 07       	cpc	r29, r17
     6d6:	c9 f7       	brne	.-14     	; 0x6ca <__do_global_ctors+0x8>
     6d8:	0e 94 72 03 	call	0x6e4	; 0x6e4 <main>
     6dc:	0c 94 02 1a 	jmp	0x3404	; 0x3404 <_exit>

000006e0 <__bad_interrupt>:
     6e0:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

000006e4 <main>:
     6e4:	0e 94 83 19 	call	0x3306	; 0x3306 <init>
     6e8:	0e 94 16 12 	call	0x242c	; 0x242c <Arduboy2Core::boot()>
     6ec:	98 95       	break
     6ee:	98 95       	break
     6f0:	0e 94 cd 03 	call	0x79a	; 0x79a <button_press()>
     6f4:	81 11       	cpse	r24, r1
     6f6:	03 c0       	rjmp	.+6      	; 0x6fe <main+0x1a>
     6f8:	81 e0       	ldi	r24, 0x01	; 1
     6fa:	90 e0       	ldi	r25, 0x00	; 0
     6fc:	08 95       	ret
     6fe:	0e 94 02 04 	call	0x804	; 0x804 <button_release()>
     702:	88 23       	and	r24, r24
     704:	c9 f3       	breq	.-14     	; 0x6f8 <main+0x14>
     706:	0e 94 1f 04 	call	0x83e	; 0x83e <enemy_turn()>
     70a:	88 23       	and	r24, r24
     70c:	a9 f3       	breq	.-22     	; 0x6f8 <main+0x14>
     70e:	0e 94 fb 04 	call	0x9f6	; 0x9f6 <platform_physics()>
     712:	88 23       	and	r24, r24
     714:	89 f3       	breq	.-30     	; 0x6f8 <main+0x14>
     716:	0e 94 af 05 	call	0xb5e	; 0xb5e <particle_update()>
     71a:	88 23       	and	r24, r24
     71c:	69 f3       	breq	.-38     	; 0x6f8 <main+0x14>
     71e:	0e 94 3e 06 	call	0xc7c	; 0xc7c <tile_background()>
     722:	88 23       	and	r24, r24
     724:	49 f3       	breq	.-46     	; 0x6f8 <main+0x14>
     726:	0e 94 8b 06 	call	0xd16	; 0xd16 <animated_actors()>
     72a:	88 23       	and	r24, r24
     72c:	29 f3       	breq	.-54     	; 0x6f8 <main+0x14>
     72e:	0e 94 c2 06 	call	0xd84	; 0xd84 <sprite_effects()>
     732:	88 23       	and	r24, r24
     734:	09 f3       	breq	.-62     	; 0x6f8 <main+0x14>
     736:	0e 94 0c 07 	call	0xe18	; 0xe18 <separate_masks()>
     73a:	88 23       	and	r24, r24
     73c:	e9 f2       	breq	.-70     	; 0x6f8 <main+0x14>
     73e:	0e 94 4b 07 	call	0xe96	; 0xe96 <raw_bitmaps()>
     742:	88 23       	and	r24, r24
     744:	c9 f2       	breq	.-78     	; 0x6f8 <main+0x14>
     746:	0e 94 9a 07 	call	0xf34	; 0xf34 <vector_hud()>
     74a:	88 23       	and	r24, r24
     74c:	a9 f2       	breq	.-86     	; 0x6f8 <main+0x14>
     74e:	0e 94 00 08 	call	0x1000	; 0x1000 <score_text()>
     752:	88 23       	and	r24, r24
     754:	89 f2       	breq	.-94     	; 0x6f8 <main+0x14>
     756:	0e 94 9d 08 	call	0x113a	; 0x113a <dialog_text()>
     75a:	88 23       	and	r24, r24
     75c:	69 f2       	breq	.-102    	; 0x6f8 <main+0x14>
     75e:	0e 94 c3 08 	call	0x1186	; 0x1186 <title_text()>
     762:	88 23       	and	r24, r24
     764:	49 f2       	breq	.-110    	; 0x6f8 <main+0x14>
     766:	0e 94 03 09 	call	0x1206	; 0x1206 <display_transfer()>
     76a:	88 23       	and	r24, r24
     76c:	29 f2       	breq	.-118    	; 0x6f8 <main+0x14>
     76e:	0e 94 29 09 	call	0x1252	; 0x1252 <game_frame()>
     772:	88 23       	and	r24, r24
     774:	09 f2       	breq	.-126    	; 0x6f8 <main+0x14>
     776:	0e 94 f9 09 	call	0x13f2	; 0x13f2 <framebuffer_fill()>
     77a:	88 23       	and	r24, r24
     77c:	09 f4       	brne	.+2      	; 0x780 <main+0x9c>
     77e:	bc cf       	rjmp	.-136    	; 0x6f8 <main+0x14>
     780:	98 95       	break
     782:	90 e0       	ldi	r25, 0x00	; 0
     784:	80 e0       	ldi	r24, 0x00	; 0
     786:	08 95       	ret

00000788 <_GLOBAL__sub_I_arduboy>:
     788:	e8 e2       	ldi	r30, 0x28	; 40
     78a:	f1 e0       	ldi	r31, 0x01	; 1
     78c:	13 82       	std	Z+3, r1	; 0x03
     78e:	12 82       	std	Z+2, r1	; 0x02
     790:	8f e1       	ldi	r24, 0x1F	; 31
     792:	91 e0       	ldi	r25, 0x01	; 1
     794:	91 83       	std	Z+1, r25	; 0x01
     796:	80 83       	st	Z, r24
     798:	08 95       	ret

0000079a <button_press()>:
     79a:	cf 93       	push	r28
     79c:	0e 94 f9 0f 	call	0x1ff2	; 0x1ff2 <Arduboy2Base::pollButtons()>
     7a0:	98 95       	break
     7a2:	0e 94 f9 0f 	call	0x1ff2	; 0x1ff2 <Arduboy2Base::pollButtons()>
     7a6:	80 e4       	ldi	r24, 0x40	; 64
     7a8:	0e 94 da 0f 	call	0x1fb4	; 0x1fb4 <Arduboy2Base::pressed(unsigned char)>
     7ac:	c0 e0       	ldi	r28, 0x00	; 0
     7ae:	81 11       	cpse	r24, r1
     7b0:	14 c0       	rjmp	.+40     	; 0x7da <button_press()+0x40>
     7b2:	88 e0       	ldi	r24, 0x08	; 8
     7b4:	0e 94 02 10 	call	0x2004	; 0x2004 <Arduboy2Base::justPressed(unsigned char)>
     7b8:	81 11       	cpse	r24, r1
     7ba:	18 c0       	rjmp	.+48     	; 0x7ec <button_press()+0x52>
     7bc:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
     7c0:	88 34       	cpi	r24, 0x48	; 72
     7c2:	f1 f0       	breq	.+60     	; 0x800 <button_press()+0x66>
     7c4:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     7c8:	98 95       	break
     7ca:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     7ce:	81 e0       	ldi	r24, 0x01	; 1
     7d0:	97 30       	cpi	r25, 0x07	; 7
     7d2:	09 f0       	breq	.+2      	; 0x7d6 <button_press()+0x3c>
     7d4:	80 e0       	ldi	r24, 0x00	; 0
     7d6:	cf 91       	pop	r28
     7d8:	08 95       	ret
     7da:	80 e2       	ldi	r24, 0x20	; 32
     7dc:	0e 94 ef 0f 	call	0x1fde	; 0x1fde <Arduboy2Base::notPressed(unsigned char)>
     7e0:	c8 2f       	mov	r28, r24
     7e2:	88 e0       	ldi	r24, 0x08	; 8
     7e4:	0e 94 02 10 	call	0x2004	; 0x2004 <Arduboy2Base::justPressed(unsigned char)>
     7e8:	88 23       	and	r24, r24
     7ea:	41 f3       	breq	.-48     	; 0x7bc <button_press()+0x22>
     7ec:	8c e0       	ldi	r24, 0x0C	; 12
     7ee:	0e 94 e5 0f 	call	0x1fca	; 0x1fca <Arduboy2Base::anyPressed(unsigned char)>
     7f2:	88 23       	and	r24, r24
     7f4:	19 f3       	breq	.-58     	; 0x7bc <button_press()+0x22>
     7f6:	c2 60       	ori	r28, 0x02	; 2
     7f8:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
     7fc:	88 34       	cpi	r24, 0x48	; 72
     7fe:	11 f7       	brne	.-60     	; 0x7c4 <button_press()+0x2a>
     800:	c4 60       	ori	r28, 0x04	; 4
     802:	e0 cf       	rjmp	.-64     	; 0x7c4 <button_press()+0x2a>

00000804 <button_release()>:
     804:	cf 93       	push	r28
     806:	98 95       	break
     808:	0e 94 f9 0f 	call	0x1ff2	; 0x1ff2 <Arduboy2Base::pollButtons()>
     80c:	88 e0       	ldi	r24, 0x08	; 8
     80e:	0e 94 0e 10 	call	0x201c	; 0x201c <Arduboy2Base::justReleased(unsigned char)>
     812:	c8 2f       	mov	r28, r24
     814:	80 e4       	ldi	r24, 0x40	; 64
     816:	0e 94 0e 10 	call	0x201c	; 0x201c <Arduboy2Base::justReleased(unsigned char)>
     81a:	81 11       	cpse	r24, r1
     81c:	c2 60       	ori	r28, 0x02	; 2
     81e:	88 e4       	ldi	r24, 0x48	; 72
     820:	0e 94 ef 0f 	call	0x1fde	; 0x1fde <Arduboy2Base::notPressed(unsigned char)>
     824:	81 11       	cpse	r24, r1
     826:	c4 60       	ori	r28, 0x04	; 4
     828:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     82c:	98 95       	break
     82e:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     832:	81 e0       	ldi	r24, 0x01	; 1
     834:	97 30       	cpi	r25, 0x07	; 7
     836:	09 f0       	breq	.+2      	; 0x83a <button_release()+0x36>
     838:	80 e0       	ldi	r24, 0x00	; 0
     83a:	cf 91       	pop	r28
     83c:	08 95       	ret

0000083e <enemy_turn()>:
     83e:	2f 92       	push	r2
     840:	3f 92       	push	r3
     842:	4f 92       	push	r4
     844:	5f 92       	push	r5
     846:	6f 92       	push	r6
     848:	7f 92       	push	r7
     84a:	8f 92       	push	r8
     84c:	9f 92       	push	r9
     84e:	af 92       	push	r10
     850:	bf 92       	push	r11
     852:	cf 92       	push	r12
     854:	df 92       	push	r13
     856:	ef 92       	push	r14
     858:	ff 92       	push	r15
     85a:	0f 93       	push	r16
     85c:	1f 93       	push	r17
     85e:	cf 93       	push	r28
     860:	df 93       	push	r29
     862:	cd b7       	in	r28, 0x3d	; 61
     864:	de b7       	in	r29, 0x3e	; 62
     866:	c8 54       	subi	r28, 0x48	; 72
     868:	d1 09       	sbc	r29, r1
     86a:	0f b6       	in	r0, 0x3f	; 63
     86c:	f8 94       	cli
     86e:	de bf       	out	0x3e, r29	; 62
     870:	0f be       	out	0x3f, r0	; 63
     872:	cd bf       	out	0x3d, r28	; 61
     874:	fe 01       	movw	r30, r28
     876:	31 96       	adiw	r30, 0x01	; 1
     878:	50 e0       	ldi	r21, 0x00	; 0
     87a:	40 e0       	ldi	r20, 0x00	; 0
     87c:	20 e0       	ldi	r18, 0x00	; 0
     87e:	35 e0       	ldi	r19, 0x05	; 5
     880:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     884:	84 0f       	add	r24, r20
     886:	95 2f       	mov	r25, r21
     888:	91 1d       	adc	r25, r1
     88a:	91 83       	std	Z+1, r25	; 0x01
     88c:	80 83       	st	Z, r24
     88e:	82 2f       	mov	r24, r18
     890:	83 70       	andi	r24, 0x03	; 3
     892:	83 9f       	mul	r24, r19
     894:	c0 01       	movw	r24, r0
     896:	11 24       	eor	r1, r1
     898:	45 96       	adiw	r24, 0x15	; 21
     89a:	93 83       	std	Z+3, r25	; 0x03
     89c:	82 83       	std	Z+2, r24	; 0x02
     89e:	14 82       	std	Z+4, r1	; 0x04
     8a0:	15 82       	std	Z+5, r1	; 0x05
     8a2:	2f 5f       	subi	r18, 0xFF	; 255
     8a4:	4c 5f       	subi	r20, 0xFC	; 252
     8a6:	5f 4f       	sbci	r21, 0xFF	; 255
     8a8:	36 96       	adiw	r30, 0x06	; 6
     8aa:	2a 30       	cpi	r18, 0x0A	; 10
     8ac:	49 f7       	brne	.-46     	; 0x880 <enemy_turn()+0x42>
     8ae:	86 e0       	ldi	r24, 0x06	; 6
     8b0:	e9 e0       	ldi	r30, 0x09	; 9
     8b2:	f1 e0       	ldi	r31, 0x01	; 1
     8b4:	de 01       	movw	r26, r28
     8b6:	ad 5b       	subi	r26, 0xBD	; 189
     8b8:	bf 4f       	sbci	r27, 0xFF	; 255
     8ba:	01 90       	ld	r0, Z+
     8bc:	0d 92       	st	X+, r0
     8be:	8a 95       	dec	r24
     8c0:	e1 f7       	brne	.-8      	; 0x8ba <enemy_turn()+0x7c>
     8c2:	98 95       	break
     8c4:	86 e0       	ldi	r24, 0x06	; 6
     8c6:	28 2e       	mov	r2, r24
     8c8:	91 2c       	mov	r9, r1
     8ca:	81 2c       	mov	r8, r1
     8cc:	81 e0       	ldi	r24, 0x01	; 1
     8ce:	90 e0       	ldi	r25, 0x00	; 0
     8d0:	8c 0f       	add	r24, r28
     8d2:	9d 1f       	adc	r25, r29
     8d4:	cc 96       	adiw	r24, 0x3c	; 60
     8d6:	3c 01       	movw	r6, r24
     8d8:	95 e0       	ldi	r25, 0x05	; 5
     8da:	59 2e       	mov	r5, r25
     8dc:	22 e3       	ldi	r18, 0x32	; 50
     8de:	a2 2e       	mov	r10, r18
     8e0:	31 2c       	mov	r3, r1
     8e2:	3e e1       	ldi	r19, 0x1E	; 30
     8e4:	b3 2e       	mov	r11, r19
     8e6:	41 2c       	mov	r4, r1
     8e8:	fe 01       	movw	r30, r28
     8ea:	31 96       	adiw	r30, 0x01	; 1
     8ec:	6f 01       	movw	r12, r30
     8ee:	f6 01       	movw	r30, r12
     8f0:	20 81       	ld	r18, Z
     8f2:	31 81       	ldd	r19, Z+1	; 0x01
     8f4:	8f ef       	ldi	r24, 0xFF	; 255
     8f6:	9f ef       	ldi	r25, 0xFF	; 255
     8f8:	22 33       	cpi	r18, 0x32	; 50
     8fa:	31 05       	cpc	r19, r1
     8fc:	14 f4       	brge	.+4      	; 0x902 <enemy_turn()+0xc4>
     8fe:	81 e0       	ldi	r24, 0x01	; 1
     900:	90 e0       	ldi	r25, 0x00	; 0
     902:	28 0f       	add	r18, r24
     904:	39 1f       	adc	r19, r25
     906:	f6 01       	movw	r30, r12
     908:	31 83       	std	Z+1, r19	; 0x01
     90a:	20 83       	st	Z, r18
     90c:	82 81       	ldd	r24, Z+2	; 0x02
     90e:	93 81       	ldd	r25, Z+3	; 0x03
     910:	4f ef       	ldi	r20, 0xFF	; 255
     912:	5f ef       	ldi	r21, 0xFF	; 255
     914:	8e 31       	cpi	r24, 0x1E	; 30
     916:	91 05       	cpc	r25, r1
     918:	14 f4       	brge	.+4      	; 0x91e <enemy_turn()+0xe0>
     91a:	41 e0       	ldi	r20, 0x01	; 1
     91c:	50 e0       	ldi	r21, 0x00	; 0
     91e:	84 0f       	add	r24, r20
     920:	95 1f       	adc	r25, r21
     922:	f6 01       	movw	r30, r12
     924:	93 83       	std	Z+3, r25	; 0x03
     926:	82 83       	std	Z+2, r24	; 0x02
     928:	42 2f       	mov	r20, r18
     92a:	3e af       	std	Y+62, r19	; 0x3e
     92c:	2d af       	std	Y+61, r18	; 0x3d
     92e:	68 2f       	mov	r22, r24
     930:	21 96       	adiw	r28, 0x01	; 1
     932:	9f af       	std	Y+63, r25	; 0x3f
     934:	8e af       	std	Y+62, r24	; 0x3e
     936:	21 97       	sbiw	r28, 0x01	; 1
     938:	22 96       	adiw	r28, 0x02	; 2
     93a:	5f ae       	std	Y+63, r5	; 0x3f
     93c:	22 97       	sbiw	r28, 0x02	; 2
     93e:	23 96       	adiw	r28, 0x03	; 3
     940:	5f ae       	std	Y+63, r5	; 0x3f
     942:	23 97       	sbiw	r28, 0x03	; 3
     944:	ea 2c       	mov	r14, r10
     946:	24 96       	adiw	r28, 0x04	; 4
     948:	af ae       	std	Y+63, r10	; 0x3f
     94a:	24 97       	sbiw	r28, 0x04	; 4
     94c:	25 96       	adiw	r28, 0x05	; 5
     94e:	3f ae       	std	Y+63, r3	; 0x3f
     950:	25 97       	sbiw	r28, 0x05	; 5
     952:	0b 2d       	mov	r16, r11
     954:	26 96       	adiw	r28, 0x06	; 6
     956:	bf ae       	std	Y+63, r11	; 0x3f
     958:	26 97       	sbiw	r28, 0x06	; 6
     95a:	27 96       	adiw	r28, 0x07	; 7
     95c:	4f ae       	std	Y+63, r4	; 0x3f
     95e:	27 97       	sbiw	r28, 0x07	; 7
     960:	f3 2c       	mov	r15, r3
     962:	14 2d       	mov	r17, r4
     964:	28 96       	adiw	r28, 0x08	; 8
     966:	2f ad       	ldd	r18, Y+63	; 0x3f
     968:	28 97       	sbiw	r28, 0x08	; 8
     96a:	29 96       	adiw	r28, 0x09	; 9
     96c:	3f ad       	ldd	r19, Y+63	; 0x3f
     96e:	29 97       	sbiw	r28, 0x09	; 9
     970:	5e ad       	ldd	r21, Y+62	; 0x3e
     972:	21 96       	adiw	r28, 0x01	; 1
     974:	7f ad       	ldd	r23, Y+63	; 0x3f
     976:	21 97       	sbiw	r28, 0x01	; 1
     978:	85 e0       	ldi	r24, 0x05	; 5
     97a:	95 e0       	ldi	r25, 0x05	; 5
     97c:	0e 94 1a 10 	call	0x2034	; 0x2034 <Arduboy2Base::collide(Rect, Rect)>
     980:	88 23       	and	r24, r24
     982:	19 f0       	breq	.+6      	; 0x98a <enemy_turn()+0x14c>
     984:	ff ef       	ldi	r31, 0xFF	; 255
     986:	8f 1a       	sub	r8, r31
     988:	9f 0a       	sbc	r9, r31
     98a:	86 e0       	ldi	r24, 0x06	; 6
     98c:	c8 0e       	add	r12, r24
     98e:	d1 1c       	adc	r13, r1
     990:	c6 14       	cp	r12, r6
     992:	d7 04       	cpc	r13, r7
     994:	09 f0       	breq	.+2      	; 0x998 <enemy_turn()+0x15a>
     996:	ab cf       	rjmp	.-170    	; 0x8ee <enemy_turn()+0xb0>
     998:	2a 94       	dec	r2
     99a:	21 10       	cpse	r2, r1
     99c:	a5 cf       	rjmp	.-182    	; 0x8e8 <enemy_turn()+0xaa>
     99e:	89 81       	ldd	r24, Y+1	; 0x01
     9a0:	9a 81       	ldd	r25, Y+2	; 0x02
     9a2:	88 0e       	add	r8, r24
     9a4:	99 1e       	adc	r9, r25
     9a6:	90 92 2d 01 	sts	0x012D, r9	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     9aa:	80 92 2c 01 	sts	0x012C, r8	; 0x80012c <(anonymous namespace)::logic_result>
     9ae:	98 95       	break
     9b0:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     9b4:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     9b8:	81 e0       	ldi	r24, 0x01	; 1
     9ba:	2d 33       	cpi	r18, 0x3D	; 61
     9bc:	31 05       	cpc	r19, r1
     9be:	09 f0       	breq	.+2      	; 0x9c2 <enemy_turn()+0x184>
     9c0:	80 e0       	ldi	r24, 0x00	; 0
     9c2:	c8 5b       	subi	r28, 0xB8	; 184
     9c4:	df 4f       	sbci	r29, 0xFF	; 255
     9c6:	0f b6       	in	r0, 0x3f	; 63
     9c8:	f8 94       	cli
     9ca:	de bf       	out	0x3e, r29	; 62
     9cc:	0f be       	out	0x3f, r0	; 63
     9ce:	cd bf       	out	0x3d, r28	; 61
     9d0:	df 91       	pop	r29
     9d2:	cf 91       	pop	r28
     9d4:	1f 91       	pop	r17
     9d6:	0f 91       	pop	r16
     9d8:	ff 90       	pop	r15
     9da:	ef 90       	pop	r14
     9dc:	df 90       	pop	r13
     9de:	cf 90       	pop	r12
     9e0:	bf 90       	pop	r11
     9e2:	af 90       	pop	r10
     9e4:	9f 90       	pop	r9
     9e6:	8f 90       	pop	r8
     9e8:	7f 90       	pop	r7
     9ea:	6f 90       	pop	r6
     9ec:	5f 90       	pop	r5
     9ee:	4f 90       	pop	r4
     9f0:	3f 90       	pop	r3
     9f2:	2f 90       	pop	r2
     9f4:	08 95       	ret

000009f6 <platform_physics()>:
     9f6:	2f 92       	push	r2
     9f8:	3f 92       	push	r3
     9fa:	4f 92       	push	r4
     9fc:	5f 92       	push	r5
     9fe:	6f 92       	push	r6
     a00:	7f 92       	push	r7
     a02:	8f 92       	push	r8
     a04:	9f 92       	push	r9
     a06:	af 92       	push	r10
     a08:	bf 92       	push	r11
     a0a:	cf 92       	push	r12
     a0c:	df 92       	push	r13
     a0e:	ef 92       	push	r14
     a10:	ff 92       	push	r15
     a12:	0f 93       	push	r16
     a14:	1f 93       	push	r17
     a16:	cf 93       	push	r28
     a18:	df 93       	push	r29
     a1a:	cd b7       	in	r28, 0x3d	; 61
     a1c:	de b7       	in	r29, 0x3e	; 62
     a1e:	2c 97       	sbiw	r28, 0x0c	; 12
     a20:	0f b6       	in	r0, 0x3f	; 63
     a22:	f8 94       	cli
     a24:	de bf       	out	0x3e, r29	; 62
     a26:	0f be       	out	0x3f, r0	; 63
     a28:	cd bf       	out	0x3d, r28	; 61
     a2a:	80 90 00 01 	lds	r8, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     a2e:	80 e4       	ldi	r24, 0x40	; 64
     a30:	88 9e       	mul	r8, r24
     a32:	40 01       	movw	r8, r0
     a34:	11 24       	eor	r1, r1
     a36:	86 e0       	ldi	r24, 0x06	; 6
     a38:	ef e0       	ldi	r30, 0x0F	; 15
     a3a:	f1 e0       	ldi	r31, 0x01	; 1
     a3c:	de 01       	movw	r26, r28
     a3e:	17 96       	adiw	r26, 0x07	; 7
     a40:	01 90       	ld	r0, Z+
     a42:	0d 92       	st	X+, r0
     a44:	8a 95       	dec	r24
     a46:	e1 f7       	brne	.-8      	; 0xa40 <__DATA_REGION_LENGTH__+0x40>
     a48:	98 95       	break
     a4a:	48 e1       	ldi	r20, 0x18	; 24
     a4c:	54 2e       	mov	r5, r20
     a4e:	56 e0       	ldi	r21, 0x06	; 6
     a50:	c5 2e       	mov	r12, r21
     a52:	dd 24       	eor	r13, r13
     a54:	da 94       	dec	r13
     a56:	6c e6       	ldi	r22, 0x6C	; 108
     a58:	66 2e       	mov	r6, r22
     a5a:	71 2c       	mov	r7, r1
     a5c:	70 e8       	ldi	r23, 0x80	; 128
     a5e:	a7 2e       	mov	r10, r23
     a60:	7a e0       	ldi	r23, 0x0A	; 10
     a62:	b7 2e       	mov	r11, r23
     a64:	e6 e0       	ldi	r30, 0x06	; 6
     a66:	2e 2e       	mov	r2, r30
     a68:	f1 e3       	ldi	r31, 0x31	; 49
     a6a:	4f 2e       	mov	r4, r31
     a6c:	31 2c       	mov	r3, r1
     a6e:	04 c0       	rjmp	.+8      	; 0xa78 <__DATA_REGION_LENGTH__+0x78>
     a70:	5a 94       	dec	r5
     a72:	55 20       	and	r5, r5
     a74:	09 f4       	brne	.+2      	; 0xa78 <__DATA_REGION_LENGTH__+0x78>
     a76:	4a c0       	rjmp	.+148    	; 0xb0c <__stack+0xd>
     a78:	86 0c       	add	r8, r6
     a7a:	97 1c       	adc	r9, r7
     a7c:	ac 0c       	add	r10, r12
     a7e:	bd 1c       	adc	r11, r13
     a80:	92 e2       	ldi	r25, 0x22	; 34
     a82:	c9 0e       	add	r12, r25
     a84:	d1 1c       	adc	r13, r1
     a86:	89 e1       	ldi	r24, 0x19	; 25
     a88:	68 16       	cp	r6, r24
     a8a:	71 04       	cpc	r7, r1
     a8c:	1c f0       	brlt	.+6      	; 0xa94 <__DATA_REGION_LENGTH__+0x94>
     a8e:	93 e0       	ldi	r25, 0x03	; 3
     a90:	69 1a       	sub	r6, r25
     a92:	71 08       	sbc	r7, r1
     a94:	1c 14       	cp	r1, r12
     a96:	1d 04       	cpc	r1, r13
     a98:	5c f7       	brge	.-42     	; 0xa70 <__DATA_REGION_LENGTH__+0x70>
     a9a:	c4 01       	movw	r24, r8
     a9c:	97 fc       	sbrc	r9, 7
     a9e:	cf 96       	adiw	r24, 0x3f	; 63
     aa0:	08 2e       	mov	r0, r24
     aa2:	89 2f       	mov	r24, r25
     aa4:	00 0c       	add	r0, r0
     aa6:	88 1f       	adc	r24, r24
     aa8:	99 0b       	sbc	r25, r25
     aaa:	00 0c       	add	r0, r0
     aac:	88 1f       	adc	r24, r24
     aae:	99 1f       	adc	r25, r25
     ab0:	9a 83       	std	Y+2, r25	; 0x02
     ab2:	89 83       	std	Y+1, r24	; 0x01
     ab4:	c5 01       	movw	r24, r10
     ab6:	b7 fc       	sbrc	r11, 7
     ab8:	cf 96       	adiw	r24, 0x3f	; 63
     aba:	08 2e       	mov	r0, r24
     abc:	89 2f       	mov	r24, r25
     abe:	00 0c       	add	r0, r0
     ac0:	88 1f       	adc	r24, r24
     ac2:	99 0b       	sbc	r25, r25
     ac4:	00 0c       	add	r0, r0
     ac6:	88 1f       	adc	r24, r24
     ac8:	99 1f       	adc	r25, r25
     aca:	68 2f       	mov	r22, r24
     acc:	9c 83       	std	Y+4, r25	; 0x04
     ace:	8b 83       	std	Y+3, r24	; 0x03
     ad0:	2d 82       	std	Y+5, r2	; 0x05
     ad2:	87 e0       	ldi	r24, 0x07	; 7
     ad4:	8e 83       	std	Y+6, r24	; 0x06
     ad6:	04 2d       	mov	r16, r4
     ad8:	49 86       	std	Y+9, r4	; 0x09
     ada:	3a 86       	std	Y+10, r3	; 0x0a
     adc:	ef 80       	ldd	r14, Y+7	; 0x07
     ade:	f8 84       	ldd	r15, Y+8	; 0x08
     ae0:	13 2d       	mov	r17, r3
     ae2:	2b 85       	ldd	r18, Y+11	; 0x0b
     ae4:	3c 85       	ldd	r19, Y+12	; 0x0c
     ae6:	49 81       	ldd	r20, Y+1	; 0x01
     ae8:	5a 81       	ldd	r21, Y+2	; 0x02
     aea:	7c 81       	ldd	r23, Y+4	; 0x04
     aec:	86 e0       	ldi	r24, 0x06	; 6
     aee:	97 e0       	ldi	r25, 0x07	; 7
     af0:	0e 94 1a 10 	call	0x2034	; 0x2034 <Arduboy2Base::collide(Rect, Rect)>
     af4:	88 23       	and	r24, r24
     af6:	09 f4       	brne	.+2      	; 0xafa <__DATA_REGION_LENGTH__+0xfa>
     af8:	bb cf       	rjmp	.-138    	; 0xa70 <__DATA_REGION_LENGTH__+0x70>
     afa:	d1 2c       	mov	r13, r1
     afc:	c1 2c       	mov	r12, r1
     afe:	80 e8       	ldi	r24, 0x80	; 128
     b00:	a8 2e       	mov	r10, r24
     b02:	8a e0       	ldi	r24, 0x0A	; 10
     b04:	b8 2e       	mov	r11, r24
     b06:	5a 94       	dec	r5
     b08:	51 10       	cpse	r5, r1
     b0a:	b6 cf       	rjmp	.-148    	; 0xa78 <__DATA_REGION_LENGTH__+0x78>
     b0c:	a8 0c       	add	r10, r8
     b0e:	b9 1c       	adc	r11, r9
     b10:	b0 92 2d 01 	sts	0x012D, r11	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b14:	a0 92 2c 01 	sts	0x012C, r10	; 0x80012c <(anonymous namespace)::logic_result>
     b18:	98 95       	break
     b1a:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     b1e:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b22:	81 e0       	ldi	r24, 0x01	; 1
     b24:	26 30       	cpi	r18, 0x06	; 6
     b26:	39 41       	sbci	r19, 0x19	; 25
     b28:	09 f0       	breq	.+2      	; 0xb2c <__stack+0x2d>
     b2a:	80 e0       	ldi	r24, 0x00	; 0
     b2c:	2c 96       	adiw	r28, 0x0c	; 12
     b2e:	0f b6       	in	r0, 0x3f	; 63
     b30:	f8 94       	cli
     b32:	de bf       	out	0x3e, r29	; 62
     b34:	0f be       	out	0x3f, r0	; 63
     b36:	cd bf       	out	0x3d, r28	; 61
     b38:	df 91       	pop	r29
     b3a:	cf 91       	pop	r28
     b3c:	1f 91       	pop	r17
     b3e:	0f 91       	pop	r16
     b40:	ff 90       	pop	r15
     b42:	ef 90       	pop	r14
     b44:	df 90       	pop	r13
     b46:	cf 90       	pop	r12
     b48:	bf 90       	pop	r11
     b4a:	af 90       	pop	r10
     b4c:	9f 90       	pop	r9
     b4e:	8f 90       	pop	r8
     b50:	7f 90       	pop	r7
     b52:	6f 90       	pop	r6
     b54:	5f 90       	pop	r5
     b56:	4f 90       	pop	r4
     b58:	3f 90       	pop	r3
     b5a:	2f 90       	pop	r2
     b5c:	08 95       	ret

00000b5e <particle_update()>:
     b5e:	ef 92       	push	r14
     b60:	ff 92       	push	r15
     b62:	0f 93       	push	r16
     b64:	1f 93       	push	r17
     b66:	cf 93       	push	r28
     b68:	df 93       	push	r29
     b6a:	cd b7       	in	r28, 0x3d	; 61
     b6c:	de b7       	in	r29, 0x3e	; 62
     b6e:	c0 59       	subi	r28, 0x90	; 144
     b70:	d1 09       	sbc	r29, r1
     b72:	0f b6       	in	r0, 0x3f	; 63
     b74:	f8 94       	cli
     b76:	de bf       	out	0x3e, r29	; 62
     b78:	0f be       	out	0x3f, r0	; 63
     b7a:	cd bf       	out	0x3d, r28	; 61
     b7c:	8e 01       	movw	r16, r28
     b7e:	0f 5f       	subi	r16, 0xFF	; 255
     b80:	1f 4f       	sbci	r17, 0xFF	; 255
     b82:	f8 01       	movw	r30, r16
     b84:	90 e0       	ldi	r25, 0x00	; 0
     b86:	5d ec       	ldi	r21, 0xCD	; 205
     b88:	45 e2       	ldi	r20, 0x25	; 37
     b8a:	30 91 00 01 	lds	r19, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     b8e:	95 9f       	mul	r25, r21
     b90:	81 2d       	mov	r24, r1
     b92:	11 24       	eor	r1, r1
     b94:	86 95       	lsr	r24
     b96:	86 95       	lsr	r24
     b98:	28 2f       	mov	r18, r24
     b9a:	22 0f       	add	r18, r18
     b9c:	22 0f       	add	r18, r18
     b9e:	82 0f       	add	r24, r18
     ba0:	29 2f       	mov	r18, r25
     ba2:	28 1b       	sub	r18, r24
     ba4:	82 2f       	mov	r24, r18
     ba6:	29 2f       	mov	r18, r25
     ba8:	26 95       	lsr	r18
     baa:	26 95       	lsr	r18
     bac:	23 0f       	add	r18, r19
     bae:	33 27       	eor	r19, r19
     bb0:	33 1f       	adc	r19, r19
     bb2:	31 83       	std	Z+1, r19	; 0x01
     bb4:	20 83       	st	Z, r18
     bb6:	28 2f       	mov	r18, r24
     bb8:	30 e0       	ldi	r19, 0x00	; 0
     bba:	2c 5e       	subi	r18, 0xEC	; 236
     bbc:	3f 4f       	sbci	r19, 0xFF	; 255
     bbe:	33 83       	std	Z+3, r19	; 0x03
     bc0:	22 83       	std	Z+2, r18	; 0x02
     bc2:	94 9f       	mul	r25, r20
     bc4:	21 2d       	mov	r18, r1
     bc6:	11 24       	eor	r1, r1
     bc8:	39 2f       	mov	r19, r25
     bca:	32 1b       	sub	r19, r18
     bcc:	36 95       	lsr	r19
     bce:	23 0f       	add	r18, r19
     bd0:	26 95       	lsr	r18
     bd2:	26 95       	lsr	r18
     bd4:	32 2f       	mov	r19, r18
     bd6:	33 0f       	add	r19, r19
     bd8:	33 0f       	add	r19, r19
     bda:	33 0f       	add	r19, r19
     bdc:	32 1b       	sub	r19, r18
     bde:	23 2f       	mov	r18, r19
     be0:	39 2f       	mov	r19, r25
     be2:	32 1b       	sub	r19, r18
     be4:	23 2f       	mov	r18, r19
     be6:	23 50       	subi	r18, 0x03	; 3
     be8:	24 83       	std	Z+4, r18	; 0x04
     bea:	84 50       	subi	r24, 0x04	; 4
     bec:	85 83       	std	Z+5, r24	; 0x05
     bee:	9f 5f       	subi	r25, 0xFF	; 255
     bf0:	36 96       	adiw	r30, 0x06	; 6
     bf2:	98 31       	cpi	r25, 0x18	; 24
     bf4:	51 f6       	brne	.-108    	; 0xb8a <particle_update()+0x2c>
     bf6:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
     bfa:	98 95       	break
     bfc:	78 01       	movw	r14, r16
     bfe:	80 e9       	ldi	r24, 0x90	; 144
     c00:	e8 0e       	add	r14, r24
     c02:	f1 1c       	adc	r15, r1
     c04:	f8 01       	movw	r30, r16
     c06:	24 81       	ldd	r18, Z+4	; 0x04
     c08:	80 81       	ld	r24, Z
     c0a:	91 81       	ldd	r25, Z+1	; 0x01
     c0c:	82 0f       	add	r24, r18
     c0e:	91 1d       	adc	r25, r1
     c10:	27 fd       	sbrc	r18, 7
     c12:	9a 95       	dec	r25
     c14:	91 83       	std	Z+1, r25	; 0x01
     c16:	80 83       	st	Z, r24
     c18:	25 81       	ldd	r18, Z+5	; 0x05
     c1a:	2f 5f       	subi	r18, 0xFF	; 255
     c1c:	25 83       	std	Z+5, r18	; 0x05
     c1e:	62 81       	ldd	r22, Z+2	; 0x02
     c20:	73 81       	ldd	r23, Z+3	; 0x03
     c22:	62 0f       	add	r22, r18
     c24:	71 1d       	adc	r23, r1
     c26:	27 fd       	sbrc	r18, 7
     c28:	7a 95       	dec	r23
     c2a:	73 83       	std	Z+3, r23	; 0x03
     c2c:	62 83       	std	Z+2, r22	; 0x02
     c2e:	41 e0       	ldi	r20, 0x01	; 1
     c30:	0e 94 90 0a 	call	0x1520	; 0x1520 <Arduboy2Base::drawPixel(int, int, unsigned char)>
     c34:	0a 5f       	subi	r16, 0xFA	; 250
     c36:	1f 4f       	sbci	r17, 0xFF	; 255
     c38:	e0 16       	cp	r14, r16
     c3a:	f1 06       	cpc	r15, r17
     c3c:	19 f7       	brne	.-58     	; 0xc04 <particle_update()+0xa6>
     c3e:	98 95       	break
     c40:	61 e1       	ldi	r22, 0x11	; 17
     c42:	8b e1       	ldi	r24, 0x1B	; 27
     c44:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     c48:	81 11       	cpse	r24, r1
     c4a:	10 c0       	rjmp	.+32     	; 0xc6c <particle_update()+0x10e>
     c4c:	90 e0       	ldi	r25, 0x00	; 0
     c4e:	89 2f       	mov	r24, r25
     c50:	c0 57       	subi	r28, 0x70	; 112
     c52:	df 4f       	sbci	r29, 0xFF	; 255
     c54:	0f b6       	in	r0, 0x3f	; 63
     c56:	f8 94       	cli
     c58:	de bf       	out	0x3e, r29	; 62
     c5a:	0f be       	out	0x3f, r0	; 63
     c5c:	cd bf       	out	0x3d, r28	; 61
     c5e:	df 91       	pop	r29
     c60:	cf 91       	pop	r28
     c62:	1f 91       	pop	r17
     c64:	0f 91       	pop	r16
     c66:	ff 90       	pop	r15
     c68:	ef 90       	pop	r14
     c6a:	08 95       	ret
     c6c:	60 e0       	ldi	r22, 0x00	; 0
     c6e:	80 e0       	ldi	r24, 0x00	; 0
     c70:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     c74:	91 e0       	ldi	r25, 0x01	; 1
     c76:	88 23       	and	r24, r24
     c78:	51 f3       	breq	.-44     	; 0xc4e <particle_update()+0xf0>
     c7a:	e8 cf       	rjmp	.-48     	; 0xc4c <particle_update()+0xee>

00000c7c <tile_background()>:
     c7c:	af 92       	push	r10
     c7e:	bf 92       	push	r11
     c80:	cf 92       	push	r12
     c82:	df 92       	push	r13
     c84:	ef 92       	push	r14
     c86:	ff 92       	push	r15
     c88:	0f 93       	push	r16
     c8a:	1f 93       	push	r17
     c8c:	cf 93       	push	r28
     c8e:	df 93       	push	r29
     c90:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
     c94:	98 95       	break
     c96:	20 91 01 01 	lds	r18, 0x0101	; 0x800101 <(anonymous namespace)::scroll>
     c9a:	30 e0       	ldi	r19, 0x00	; 0
     c9c:	f1 2c       	mov	r15, r1
     c9e:	e1 2c       	mov	r14, r1
     ca0:	00 e0       	ldi	r16, 0x00	; 0
     ca2:	aa 24       	eor	r10, r10
     ca4:	bb 24       	eor	r11, r11
     ca6:	a2 1a       	sub	r10, r18
     ca8:	b3 0a       	sbc	r11, r19
     caa:	88 e8       	ldi	r24, 0x88	; 136
     cac:	90 e0       	ldi	r25, 0x00	; 0
     cae:	6c 01       	movw	r12, r24
     cb0:	c2 1a       	sub	r12, r18
     cb2:	d3 0a       	sbc	r13, r19
     cb4:	e5 01       	movw	r28, r10
     cb6:	10 2f       	mov	r17, r16
     cb8:	21 2f       	mov	r18, r17
     cba:	23 70       	andi	r18, 0x03	; 3
     cbc:	42 ef       	ldi	r20, 0xF2	; 242
     cbe:	50 e0       	ldi	r21, 0x00	; 0
     cc0:	b7 01       	movw	r22, r14
     cc2:	ce 01       	movw	r24, r28
     cc4:	0e 94 3a 15 	call	0x2a74	; 0x2a74 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>
     cc8:	1f 5f       	subi	r17, 0xFF	; 255
     cca:	28 96       	adiw	r28, 0x08	; 8
     ccc:	cc 15       	cp	r28, r12
     cce:	dd 05       	cpc	r29, r13
     cd0:	99 f7       	brne	.-26     	; 0xcb8 <tile_background()+0x3c>
     cd2:	0f 5f       	subi	r16, 0xFF	; 255
     cd4:	88 e0       	ldi	r24, 0x08	; 8
     cd6:	e8 0e       	add	r14, r24
     cd8:	f1 1c       	adc	r15, r1
     cda:	08 30       	cpi	r16, 0x08	; 8
     cdc:	59 f7       	brne	.-42     	; 0xcb4 <tile_background()+0x38>
     cde:	98 95       	break
     ce0:	60 e0       	ldi	r22, 0x00	; 0
     ce2:	80 e0       	ldi	r24, 0x00	; 0
     ce4:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ce8:	88 23       	and	r24, r24
     cea:	69 f0       	breq	.+26     	; 0xd06 <tile_background()+0x8a>
     cec:	90 e0       	ldi	r25, 0x00	; 0
     cee:	89 2f       	mov	r24, r25
     cf0:	df 91       	pop	r29
     cf2:	cf 91       	pop	r28
     cf4:	1f 91       	pop	r17
     cf6:	0f 91       	pop	r16
     cf8:	ff 90       	pop	r15
     cfa:	ef 90       	pop	r14
     cfc:	df 90       	pop	r13
     cfe:	cf 90       	pop	r12
     d00:	bf 90       	pop	r11
     d02:	af 90       	pop	r10
     d04:	08 95       	ret
     d06:	60 e0       	ldi	r22, 0x00	; 0
     d08:	85 e0       	ldi	r24, 0x05	; 5
     d0a:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d0e:	91 e0       	ldi	r25, 0x01	; 1
     d10:	81 11       	cpse	r24, r1
     d12:	ed cf       	rjmp	.-38     	; 0xcee <tile_background()+0x72>
     d14:	eb cf       	rjmp	.-42     	; 0xcec <tile_background()+0x70>

00000d16 <animated_actors()>:
     d16:	cf 93       	push	r28
     d18:	df 93       	push	r29
     d1a:	81 e0       	ldi	r24, 0x01	; 1
     d1c:	0e 94 a0 0e 	call	0x1d40	; 0x1d40 <Arduboy2Base::fillScreen(unsigned char)>
     d20:	98 95       	break
     d22:	c0 e0       	ldi	r28, 0x00	; 0
     d24:	d1 e1       	ldi	r29, 0x11	; 17
     d26:	2c 2f       	mov	r18, r28
     d28:	21 70       	andi	r18, 0x01	; 1
     d2a:	6c 2f       	mov	r22, r28
     d2c:	66 95       	lsr	r22
     d2e:	66 95       	lsr	r22
     d30:	66 95       	lsr	r22
     d32:	80 e1       	ldi	r24, 0x10	; 16
     d34:	68 9f       	mul	r22, r24
     d36:	b0 01       	movw	r22, r0
     d38:	11 24       	eor	r1, r1
     d3a:	6d 5f       	subi	r22, 0xFD	; 253
     d3c:	7f 4f       	sbci	r23, 0xFF	; 255
     d3e:	8c 2f       	mov	r24, r28
     d40:	87 70       	andi	r24, 0x07	; 7
     d42:	8d 9f       	mul	r24, r29
     d44:	c0 01       	movw	r24, r0
     d46:	11 24       	eor	r1, r1
     d48:	40 ed       	ldi	r20, 0xD0	; 208
     d4a:	50 e0       	ldi	r21, 0x00	; 0
     d4c:	03 97       	sbiw	r24, 0x03	; 3
     d4e:	0e 94 5a 15 	call	0x2ab4	; 0x2ab4 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>
     d52:	cf 5f       	subi	r28, 0xFF	; 255
     d54:	c0 32       	cpi	r28, 0x20	; 32
     d56:	39 f7       	brne	.-50     	; 0xd26 <animated_actors()+0x10>
     d58:	98 95       	break
     d5a:	63 e0       	ldi	r22, 0x03	; 3
     d5c:	80 e0       	ldi	r24, 0x00	; 0
     d5e:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d62:	88 23       	and	r24, r24
     d64:	29 f0       	breq	.+10     	; 0xd70 <animated_actors()+0x5a>
     d66:	90 e0       	ldi	r25, 0x00	; 0
     d68:	89 2f       	mov	r24, r25
     d6a:	df 91       	pop	r29
     d6c:	cf 91       	pop	r28
     d6e:	08 95       	ret
     d70:	64 e0       	ldi	r22, 0x04	; 4
     d72:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d76:	91 e0       	ldi	r25, 0x01	; 1
     d78:	88 23       	and	r24, r24
     d7a:	a9 f3       	breq	.-22     	; 0xd66 <animated_actors()+0x50>
     d7c:	89 2f       	mov	r24, r25
     d7e:	df 91       	pop	r29
     d80:	cf 91       	pop	r28
     d82:	08 95       	ret

00000d84 <sprite_effects()>:
     d84:	ef 92       	push	r14
     d86:	ff 92       	push	r15
     d88:	0f 93       	push	r16
     d8a:	1f 93       	push	r17
     d8c:	cf 93       	push	r28
     d8e:	df 93       	push	r29
     d90:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
     d94:	98 95       	break
     d96:	10 e0       	ldi	r17, 0x00	; 0
     d98:	05 e1       	ldi	r16, 0x15	; 21
     d9a:	81 2f       	mov	r24, r17
     d9c:	87 70       	andi	r24, 0x07	; 7
     d9e:	90 e1       	ldi	r25, 0x10	; 16
     da0:	89 9f       	mul	r24, r25
     da2:	70 01       	movw	r14, r0
     da4:	11 24       	eor	r1, r1
     da6:	c1 2f       	mov	r28, r17
     da8:	c6 95       	lsr	r28
     daa:	c6 95       	lsr	r28
     dac:	c6 95       	lsr	r28
     dae:	c0 9f       	mul	r28, r16
     db0:	e0 01       	movw	r28, r0
     db2:	11 24       	eor	r1, r1
     db4:	23 96       	adiw	r28, 0x03	; 3
     db6:	20 e0       	ldi	r18, 0x00	; 0
     db8:	46 ec       	ldi	r20, 0xC6	; 198
     dba:	50 e0       	ldi	r21, 0x00	; 0
     dbc:	be 01       	movw	r22, r28
     dbe:	c7 01       	movw	r24, r14
     dc0:	0e 94 86 17 	call	0x2f0c	; 0x2f0c <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
     dc4:	20 e0       	ldi	r18, 0x00	; 0
     dc6:	46 ec       	ldi	r20, 0xC6	; 198
     dc8:	50 e0       	ldi	r21, 0x00	; 0
     dca:	be 01       	movw	r22, r28
     dcc:	c7 01       	movw	r24, r14
     dce:	02 96       	adiw	r24, 0x02	; 2
     dd0:	0e 94 76 17 	call	0x2eec	; 0x2eec <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>
     dd4:	1f 5f       	subi	r17, 0xFF	; 255
     dd6:	10 31       	cpi	r17, 0x10	; 16
     dd8:	01 f7       	brne	.-64     	; 0xd9a <sprite_effects()+0x16>
     dda:	98 95       	break
     ddc:	64 e0       	ldi	r22, 0x04	; 4
     dde:	81 e0       	ldi	r24, 0x01	; 1
     de0:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     de4:	81 11       	cpse	r24, r1
     de6:	09 c0       	rjmp	.+18     	; 0xdfa <sprite_effects()+0x76>
     de8:	90 e0       	ldi	r25, 0x00	; 0
     dea:	89 2f       	mov	r24, r25
     dec:	df 91       	pop	r29
     dee:	cf 91       	pop	r28
     df0:	1f 91       	pop	r17
     df2:	0f 91       	pop	r16
     df4:	ff 90       	pop	r15
     df6:	ef 90       	pop	r14
     df8:	08 95       	ret
     dfa:	63 e0       	ldi	r22, 0x03	; 3
     dfc:	80 e0       	ldi	r24, 0x00	; 0
     dfe:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e02:	91 e0       	ldi	r25, 0x01	; 1
     e04:	81 11       	cpse	r24, r1
     e06:	f0 cf       	rjmp	.-32     	; 0xde8 <sprite_effects()+0x64>
     e08:	89 2f       	mov	r24, r25
     e0a:	df 91       	pop	r29
     e0c:	cf 91       	pop	r28
     e0e:	1f 91       	pop	r17
     e10:	0f 91       	pop	r16
     e12:	ff 90       	pop	r15
     e14:	ef 90       	pop	r14
     e16:	08 95       	ret

00000e18 <separate_masks()>:
     e18:	ef 92       	push	r14
     e1a:	0f 93       	push	r16
     e1c:	cf 93       	push	r28
     e1e:	df 93       	push	r29
     e20:	81 e0       	ldi	r24, 0x01	; 1
     e22:	0e 94 a0 0e 	call	0x1d40	; 0x1d40 <Arduboy2Base::fillScreen(unsigned char)>
     e26:	98 95       	break
     e28:	c0 e0       	ldi	r28, 0x00	; 0
     e2a:	d1 e1       	ldi	r29, 0x11	; 17
     e2c:	6c 2f       	mov	r22, r28
     e2e:	66 95       	lsr	r22
     e30:	66 95       	lsr	r22
     e32:	66 95       	lsr	r22
     e34:	6d 9f       	mul	r22, r29
     e36:	b0 01       	movw	r22, r0
     e38:	11 24       	eor	r1, r1
     e3a:	6b 5f       	subi	r22, 0xFB	; 251
     e3c:	7f 4f       	sbci	r23, 0xFF	; 255
     e3e:	8c 2f       	mov	r24, r28
     e40:	87 70       	andi	r24, 0x07	; 7
     e42:	e1 2c       	mov	r14, r1
     e44:	00 e0       	ldi	r16, 0x00	; 0
     e46:	24 eb       	ldi	r18, 0xB4	; 180
     e48:	30 e0       	ldi	r19, 0x00	; 0
     e4a:	4c eb       	ldi	r20, 0xBC	; 188
     e4c:	50 e0       	ldi	r21, 0x00	; 0
     e4e:	e0 e1       	ldi	r30, 0x10	; 16
     e50:	8e 9f       	mul	r24, r30
     e52:	c0 01       	movw	r24, r0
     e54:	11 24       	eor	r1, r1
     e56:	0e 94 2a 15 	call	0x2a54	; 0x2a54 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>
     e5a:	cf 5f       	subi	r28, 0xFF	; 255
     e5c:	c0 31       	cpi	r28, 0x10	; 16
     e5e:	31 f7       	brne	.-52     	; 0xe2c <separate_masks()+0x14>
     e60:	98 95       	break
     e62:	65 e0       	ldi	r22, 0x05	; 5
     e64:	83 e0       	ldi	r24, 0x03	; 3
     e66:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e6a:	88 23       	and	r24, r24
     e6c:	39 f0       	breq	.+14     	; 0xe7c <separate_masks()+0x64>
     e6e:	90 e0       	ldi	r25, 0x00	; 0
     e70:	89 2f       	mov	r24, r25
     e72:	df 91       	pop	r29
     e74:	cf 91       	pop	r28
     e76:	0f 91       	pop	r16
     e78:	ef 90       	pop	r14
     e7a:	08 95       	ret
     e7c:	66 e0       	ldi	r22, 0x06	; 6
     e7e:	83 e0       	ldi	r24, 0x03	; 3
     e80:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e84:	91 e0       	ldi	r25, 0x01	; 1
     e86:	88 23       	and	r24, r24
     e88:	91 f3       	breq	.-28     	; 0xe6e <separate_masks()+0x56>
     e8a:	89 2f       	mov	r24, r25
     e8c:	df 91       	pop	r29
     e8e:	cf 91       	pop	r28
     e90:	0f 91       	pop	r16
     e92:	ef 90       	pop	r14
     e94:	08 95       	ret

00000e96 <raw_bitmaps()>:
     e96:	ef 92       	push	r14
     e98:	ff 92       	push	r15
     e9a:	0f 93       	push	r16
     e9c:	1f 93       	push	r17
     e9e:	cf 93       	push	r28
     ea0:	df 93       	push	r29
     ea2:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
     ea6:	98 95       	break
     ea8:	c0 e0       	ldi	r28, 0x00	; 0
     eaa:	8d ec       	ldi	r24, 0xCD	; 205
     eac:	f8 2e       	mov	r15, r24
     eae:	1d e0       	ldi	r17, 0x0D	; 13
     eb0:	db e0       	ldi	r29, 0x0B	; 11
     eb2:	cf 9d       	mul	r28, r15
     eb4:	81 2d       	mov	r24, r1
     eb6:	11 24       	eor	r1, r1
     eb8:	98 2f       	mov	r25, r24
     eba:	96 95       	lsr	r25
     ebc:	96 95       	lsr	r25
     ebe:	96 95       	lsr	r25
     ec0:	91 9f       	mul	r25, r17
     ec2:	b0 01       	movw	r22, r0
     ec4:	11 24       	eor	r1, r1
     ec6:	6e 5f       	subi	r22, 0xFE	; 254
     ec8:	7f 4f       	sbci	r23, 0xFF	; 255
     eca:	89 2f       	mov	r24, r25
     ecc:	88 0f       	add	r24, r24
     ece:	88 0f       	add	r24, r24
     ed0:	89 0f       	add	r24, r25
     ed2:	88 0f       	add	r24, r24
     ed4:	9c 2f       	mov	r25, r28
     ed6:	98 1b       	sub	r25, r24
     ed8:	9d 9f       	mul	r25, r29
     eda:	c0 01       	movw	r24, r0
     edc:	11 24       	eor	r1, r1
     ede:	ee 24       	eor	r14, r14
     ee0:	e3 94       	inc	r14
     ee2:	08 e0       	ldi	r16, 0x08	; 8
     ee4:	28 e0       	ldi	r18, 0x08	; 8
     ee6:	4c ea       	ldi	r20, 0xAC	; 172
     ee8:	50 e0       	ldi	r21, 0x00	; 0
     eea:	03 97       	sbiw	r24, 0x03	; 3
     eec:	0e 94 ac 0e 	call	0x1d58	; 0x1d58 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>
     ef0:	cf 5f       	subi	r28, 0xFF	; 255
     ef2:	c4 31       	cpi	r28, 0x14	; 20
     ef4:	f1 f6       	brne	.-68     	; 0xeb2 <raw_bitmaps()+0x1c>
     ef6:	98 95       	break
     ef8:	67 e0       	ldi	r22, 0x07	; 7
     efa:	80 e0       	ldi	r24, 0x00	; 0
     efc:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f00:	81 11       	cpse	r24, r1
     f02:	09 c0       	rjmp	.+18     	; 0xf16 <raw_bitmaps()+0x80>
     f04:	90 e0       	ldi	r25, 0x00	; 0
     f06:	89 2f       	mov	r24, r25
     f08:	df 91       	pop	r29
     f0a:	cf 91       	pop	r28
     f0c:	1f 91       	pop	r17
     f0e:	0f 91       	pop	r16
     f10:	ff 90       	pop	r15
     f12:	ef 90       	pop	r14
     f14:	08 95       	ret
     f16:	67 e0       	ldi	r22, 0x07	; 7
     f18:	86 e0       	ldi	r24, 0x06	; 6
     f1a:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f1e:	91 e0       	ldi	r25, 0x01	; 1
     f20:	81 11       	cpse	r24, r1
     f22:	f0 cf       	rjmp	.-32     	; 0xf04 <raw_bitmaps()+0x6e>
     f24:	89 2f       	mov	r24, r25
     f26:	df 91       	pop	r29
     f28:	cf 91       	pop	r28
     f2a:	1f 91       	pop	r17
     f2c:	0f 91       	pop	r16
     f2e:	ff 90       	pop	r15
     f30:	ef 90       	pop	r14
     f32:	08 95       	ret

00000f34 <vector_hud()>:
     f34:	0f 93       	push	r16
     f36:	1f 93       	push	r17
     f38:	cf 93       	push	r28
     f3a:	df 93       	push	r29
     f3c:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
     f40:	98 95       	break
     f42:	18 e2       	ldi	r17, 0x28	; 40
     f44:	c2 e0       	ldi	r28, 0x02	; 2
     f46:	d0 e0       	ldi	r29, 0x00	; 0
     f48:	01 e0       	ldi	r16, 0x01	; 1
     f4a:	26 e0       	ldi	r18, 0x06	; 6
     f4c:	4d e2       	ldi	r20, 0x2D	; 45
     f4e:	be 01       	movw	r22, r28
     f50:	81 e0       	ldi	r24, 0x01	; 1
     f52:	90 e0       	ldi	r25, 0x00	; 0
     f54:	0e 94 41 0e 	call	0x1c82	; 0x1c82 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
     f58:	be 01       	movw	r22, r28
     f5a:	6f 5f       	subi	r22, 0xFF	; 255
     f5c:	7f 4f       	sbci	r23, 0xFF	; 255
     f5e:	24 e0       	ldi	r18, 0x04	; 4
     f60:	41 2f       	mov	r20, r17
     f62:	82 e0       	ldi	r24, 0x02	; 2
     f64:	90 e0       	ldi	r25, 0x00	; 0
     f66:	0e 94 7c 0e 	call	0x1cf8	; 0x1cf8 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
     f6a:	2a 96       	adiw	r28, 0x0a	; 10
     f6c:	18 50       	subi	r17, 0x08	; 8
     f6e:	ca 32       	cpi	r28, 0x2A	; 42
     f70:	d1 05       	cpc	r29, r1
     f72:	51 f7       	brne	.-44     	; 0xf48 <vector_hud()+0x14>
     f74:	29 e2       	ldi	r18, 0x29	; 41
     f76:	30 e0       	ldi	r19, 0x00	; 0
     f78:	49 e7       	ldi	r20, 0x79	; 121
     f7a:	50 e0       	ldi	r21, 0x00	; 0
     f7c:	65 e0       	ldi	r22, 0x05	; 5
     f7e:	70 e0       	ldi	r23, 0x00	; 0
     f80:	88 e3       	ldi	r24, 0x38	; 56
     f82:	90 e0       	ldi	r25, 0x00	; 0
     f84:	0e 94 74 0c 	call	0x18e8	; 0x18e8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     f88:	28 e3       	ldi	r18, 0x38	; 56
     f8a:	30 e0       	ldi	r19, 0x00	; 0
     f8c:	43 e5       	ldi	r20, 0x53	; 83
     f8e:	50 e0       	ldi	r21, 0x00	; 0
     f90:	69 e2       	ldi	r22, 0x29	; 41
     f92:	70 e0       	ldi	r23, 0x00	; 0
     f94:	89 e7       	ldi	r24, 0x79	; 121
     f96:	90 e0       	ldi	r25, 0x00	; 0
     f98:	0e 94 74 0c 	call	0x18e8	; 0x18e8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     f9c:	21 e0       	ldi	r18, 0x01	; 1
     f9e:	4c e0       	ldi	r20, 0x0C	; 12
     fa0:	63 e1       	ldi	r22, 0x13	; 19
     fa2:	70 e0       	ldi	r23, 0x00	; 0
     fa4:	86 e5       	ldi	r24, 0x56	; 86
     fa6:	90 e0       	ldi	r25, 0x00	; 0
     fa8:	0e 94 ba 0a 	call	0x1574	; 0x1574 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
     fac:	21 e0       	ldi	r18, 0x01	; 1
     fae:	47 e0       	ldi	r20, 0x07	; 7
     fb0:	64 e1       	ldi	r22, 0x14	; 20
     fb2:	70 e0       	ldi	r23, 0x00	; 0
     fb4:	80 e7       	ldi	r24, 0x70	; 112
     fb6:	90 e0       	ldi	r25, 0x00	; 0
     fb8:	0e 94 1e 0e 	call	0x1c3c	; 0x1c3c <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
     fbc:	98 95       	break
     fbe:	63 e0       	ldi	r22, 0x03	; 3
     fc0:	89 e1       	ldi	r24, 0x19	; 25
     fc2:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fc6:	81 11       	cpse	r24, r1
     fc8:	07 c0       	rjmp	.+14     	; 0xfd8 <vector_hud()+0xa4>
     fca:	90 e0       	ldi	r25, 0x00	; 0
     fcc:	89 2f       	mov	r24, r25
     fce:	df 91       	pop	r29
     fd0:	cf 91       	pop	r28
     fd2:	1f 91       	pop	r17
     fd4:	0f 91       	pop	r16
     fd6:	08 95       	ret
     fd8:	61 e2       	ldi	r22, 0x21	; 33
     fda:	8c e2       	ldi	r24, 0x2C	; 44
     fdc:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fe0:	81 11       	cpse	r24, r1
     fe2:	f3 cf       	rjmp	.-26     	; 0xfca <vector_hud()+0x96>
     fe4:	67 e0       	ldi	r22, 0x07	; 7
     fe6:	86 e5       	ldi	r24, 0x56	; 86
     fe8:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fec:	88 23       	and	r24, r24
     fee:	69 f3       	breq	.-38     	; 0xfca <vector_hud()+0x96>
     ff0:	64 e1       	ldi	r22, 0x14	; 20
     ff2:	80 e7       	ldi	r24, 0x70	; 112
     ff4:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ff8:	91 e0       	ldi	r25, 0x01	; 1
     ffa:	81 11       	cpse	r24, r1
     ffc:	e7 cf       	rjmp	.-50     	; 0xfcc <vector_hud()+0x98>
     ffe:	e5 cf       	rjmp	.-54     	; 0xfca <vector_hud()+0x96>

00001000 <score_text()>:
    1000:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
    1004:	81 e0       	ldi	r24, 0x01	; 1
    1006:	0e 94 ab 11 	call	0x2356	; 0x2356 <Arduboy2::setTextSize(unsigned char)>
    100a:	80 e0       	ldi	r24, 0x00	; 0
    100c:	0e 94 b1 11 	call	0x2362	; 0x2362 <Arduboy2::setTextWrap(bool)>
    1010:	98 95       	break
    1012:	70 e0       	ldi	r23, 0x00	; 0
    1014:	60 e0       	ldi	r22, 0x00	; 0
    1016:	90 e0       	ldi	r25, 0x00	; 0
    1018:	80 e0       	ldi	r24, 0x00	; 0
    101a:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    101e:	69 e6       	ldi	r22, 0x69	; 105
    1020:	71 e0       	ldi	r23, 0x01	; 1
    1022:	88 e2       	ldi	r24, 0x28	; 40
    1024:	91 e0       	ldi	r25, 0x01	; 1
    1026:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    102a:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    102e:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1032:	60 91 02 01 	lds	r22, 0x0102	; 0x800102 <(anonymous namespace)::score>
    1036:	70 91 03 01 	lds	r23, 0x0103	; 0x800103 <(anonymous namespace)::score+0x1>
    103a:	4a e0       	ldi	r20, 0x0A	; 10
    103c:	50 e0       	ldi	r21, 0x00	; 0
    103e:	88 e2       	ldi	r24, 0x28	; 40
    1040:	91 e0       	ldi	r25, 0x01	; 1
    1042:	0e 94 b7 18 	call	0x316e	; 0x316e <Print::print(unsigned int, int)>
    1046:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    104a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    104e:	82 0f       	add	r24, r18
    1050:	93 1f       	adc	r25, r19
    1052:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1056:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    105a:	6b e0       	ldi	r22, 0x0B	; 11
    105c:	70 e0       	ldi	r23, 0x00	; 0
    105e:	90 e0       	ldi	r25, 0x00	; 0
    1060:	80 e0       	ldi	r24, 0x00	; 0
    1062:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    1066:	63 e6       	ldi	r22, 0x63	; 99
    1068:	71 e0       	ldi	r23, 0x01	; 1
    106a:	88 e2       	ldi	r24, 0x28	; 40
    106c:	91 e0       	ldi	r25, 0x01	; 1
    106e:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    1072:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1076:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    107a:	82 0f       	add	r24, r18
    107c:	93 1f       	adc	r25, r19
    107e:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1082:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1086:	40 e1       	ldi	r20, 0x10	; 16
    1088:	50 e0       	ldi	r21, 0x00	; 0
    108a:	6e e2       	ldi	r22, 0x2E	; 46
    108c:	70 e0       	ldi	r23, 0x00	; 0
    108e:	88 e2       	ldi	r24, 0x28	; 40
    1090:	91 e0       	ldi	r25, 0x01	; 1
    1092:	0e 94 9c 18 	call	0x3138	; 0x3138 <Print::print(int, int)>
    1096:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    109a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    109e:	82 0f       	add	r24, r18
    10a0:	93 1f       	adc	r25, r19
    10a2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10a6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10aa:	66 e1       	ldi	r22, 0x16	; 22
    10ac:	70 e0       	ldi	r23, 0x00	; 0
    10ae:	90 e0       	ldi	r25, 0x00	; 0
    10b0:	80 e0       	ldi	r24, 0x00	; 0
    10b2:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    10b6:	6f e5       	ldi	r22, 0x5F	; 95
    10b8:	71 e0       	ldi	r23, 0x01	; 1
    10ba:	88 e2       	ldi	r24, 0x28	; 40
    10bc:	91 e0       	ldi	r25, 0x01	; 1
    10be:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    10c2:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10c6:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10ca:	82 0f       	add	r24, r18
    10cc:	93 1f       	adc	r25, r19
    10ce:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10d2:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10d6:	4a e0       	ldi	r20, 0x0A	; 10
    10d8:	50 e0       	ldi	r21, 0x00	; 0
    10da:	61 e1       	ldi	r22, 0x11	; 17
    10dc:	70 e0       	ldi	r23, 0x00	; 0
    10de:	88 e2       	ldi	r24, 0x28	; 40
    10e0:	91 e0       	ldi	r25, 0x01	; 1
    10e2:	0e 94 9c 18 	call	0x3138	; 0x3138 <Print::print(int, int)>
    10e6:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10ea:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10ee:	82 0f       	add	r24, r18
    10f0:	93 1f       	adc	r25, r19
    10f2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10f6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10fa:	6b e5       	ldi	r22, 0x5B	; 91
    10fc:	71 e0       	ldi	r23, 0x01	; 1
    10fe:	88 e2       	ldi	r24, 0x28	; 40
    1100:	91 e0       	ldi	r25, 0x01	; 1
    1102:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    1106:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    110a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    110e:	82 0f       	add	r24, r18
    1110:	93 1f       	adc	r25, r19
    1112:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1116:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    111a:	98 95       	break
    111c:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1120:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1124:	49 97       	sbiw	r24, 0x19	; 25
    1126:	19 f0       	breq	.+6      	; 0x112e <score_text()+0x12e>
    1128:	20 e0       	ldi	r18, 0x00	; 0
    112a:	82 2f       	mov	r24, r18
    112c:	08 95       	ret
    112e:	0e 94 a1 11 	call	0x2342	; 0x2342 <Arduboy2::getCursorX()>
    1132:	21 e0       	ldi	r18, 0x01	; 1
    1134:	c0 97       	sbiw	r24, 0x30	; 48
    1136:	c1 f7       	brne	.-16     	; 0x1128 <score_text()+0x128>
    1138:	f8 cf       	rjmp	.-16     	; 0x112a <score_text()+0x12a>

0000113a <dialog_text()>:
    113a:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
    113e:	81 e0       	ldi	r24, 0x01	; 1
    1140:	0e 94 ab 11 	call	0x2356	; 0x2356 <Arduboy2::setTextSize(unsigned char)>
    1144:	81 e0       	ldi	r24, 0x01	; 1
    1146:	0e 94 b1 11 	call	0x2362	; 0x2362 <Arduboy2::setTextWrap(bool)>
    114a:	98 95       	break
    114c:	66 e2       	ldi	r22, 0x26	; 38
    114e:	71 e0       	ldi	r23, 0x01	; 1
    1150:	88 e2       	ldi	r24, 0x28	; 40
    1152:	91 e0       	ldi	r25, 0x01	; 1
    1154:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    1158:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    115c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1160:	98 95       	break
    1162:	80 e0       	ldi	r24, 0x00	; 0
    1164:	0e 94 b1 11 	call	0x2362	; 0x2362 <Arduboy2::setTextWrap(bool)>
    1168:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    116c:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1170:	c4 97       	sbiw	r24, 0x34	; 52
    1172:	19 f0       	breq	.+6      	; 0x117a <dialog_text()+0x40>
    1174:	20 e0       	ldi	r18, 0x00	; 0
    1176:	82 2f       	mov	r24, r18
    1178:	08 95       	ret
    117a:	0e 94 a6 11 	call	0x234c	; 0x234c <Arduboy2::getCursorY()>
    117e:	21 e0       	ldi	r18, 0x01	; 1
    1180:	40 97       	sbiw	r24, 0x10	; 16
    1182:	c1 f7       	brne	.-16     	; 0x1174 <dialog_text()+0x3a>
    1184:	f8 cf       	rjmp	.-16     	; 0x1176 <dialog_text()+0x3c>

00001186 <title_text()>:
    1186:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
    118a:	82 e0       	ldi	r24, 0x02	; 2
    118c:	0e 94 ab 11 	call	0x2356	; 0x2356 <Arduboy2::setTextSize(unsigned char)>
    1190:	6c e0       	ldi	r22, 0x0C	; 12
    1192:	70 e0       	ldi	r23, 0x00	; 0
    1194:	89 e0       	ldi	r24, 0x09	; 9
    1196:	90 e0       	ldi	r25, 0x00	; 0
    1198:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    119c:	98 95       	break
    119e:	6c e1       	ldi	r22, 0x1C	; 28
    11a0:	71 e0       	ldi	r23, 0x01	; 1
    11a2:	88 e2       	ldi	r24, 0x28	; 40
    11a4:	91 e0       	ldi	r25, 0x01	; 1
    11a6:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    11aa:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11ae:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11b2:	81 e0       	ldi	r24, 0x01	; 1
    11b4:	0e 94 ab 11 	call	0x2356	; 0x2356 <Arduboy2::setTextSize(unsigned char)>
    11b8:	6a e2       	ldi	r22, 0x2A	; 42
    11ba:	70 e0       	ldi	r23, 0x00	; 0
    11bc:	87 e2       	ldi	r24, 0x27	; 39
    11be:	90 e0       	ldi	r25, 0x00	; 0
    11c0:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    11c4:	64 e1       	ldi	r22, 0x14	; 20
    11c6:	71 e0       	ldi	r23, 0x01	; 1
    11c8:	88 e2       	ldi	r24, 0x28	; 40
    11ca:	91 e0       	ldi	r25, 0x01	; 1
    11cc:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    11d0:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11d4:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11d8:	82 0f       	add	r24, r18
    11da:	93 1f       	adc	r25, r19
    11dc:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11e0:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11e4:	98 95       	break
    11e6:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11ea:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11ee:	40 97       	sbiw	r24, 0x10	; 16
    11f0:	19 f0       	breq	.+6      	; 0x11f8 <title_text()+0x72>
    11f2:	20 e0       	ldi	r18, 0x00	; 0
    11f4:	82 2f       	mov	r24, r18
    11f6:	08 95       	ret
    11f8:	0e 94 a1 11 	call	0x2342	; 0x2342 <Arduboy2::getCursorX()>
    11fc:	21 e0       	ldi	r18, 0x01	; 1
    11fe:	81 35       	cpi	r24, 0x51	; 81
    1200:	91 05       	cpc	r25, r1
    1202:	b9 f7       	brne	.-18     	; 0x11f2 <title_text()+0x6c>
    1204:	f7 cf       	rjmp	.-18     	; 0x11f4 <title_text()+0x6e>

00001206 <display_transfer()>:
    1206:	0f 93       	push	r16
    1208:	81 e0       	ldi	r24, 0x01	; 1
    120a:	0e 94 a0 0e 	call	0x1d40	; 0x1d40 <Arduboy2Base::fillScreen(unsigned char)>
    120e:	00 e0       	ldi	r16, 0x00	; 0
    1210:	2d e0       	ldi	r18, 0x0D	; 13
    1212:	4b e2       	ldi	r20, 0x2B	; 43
    1214:	62 e1       	ldi	r22, 0x12	; 18
    1216:	70 e0       	ldi	r23, 0x00	; 0
    1218:	8c e0       	ldi	r24, 0x0C	; 12
    121a:	90 e0       	ldi	r25, 0x00	; 0
    121c:	0e 94 7c 0e 	call	0x1cf8	; 0x1cf8 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1220:	98 95       	break
    1222:	81 e0       	ldi	r24, 0x01	; 1
    1224:	0e 94 d2 0f 	call	0x1fa4	; 0x1fa4 <Arduboy2Base::display(bool)>
    1228:	98 95       	break
    122a:	60 e0       	ldi	r22, 0x00	; 0
    122c:	80 e0       	ldi	r24, 0x00	; 0
    122e:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1232:	88 23       	and	r24, r24
    1234:	21 f0       	breq	.+8      	; 0x123e <display_transfer()+0x38>
    1236:	90 e0       	ldi	r25, 0x00	; 0
    1238:	89 2f       	mov	r24, r25
    123a:	0f 91       	pop	r16
    123c:	08 95       	ret
    123e:	6f e3       	ldi	r22, 0x3F	; 63
    1240:	8f e7       	ldi	r24, 0x7F	; 127
    1242:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1246:	91 e0       	ldi	r25, 0x01	; 1
    1248:	81 11       	cpse	r24, r1
    124a:	f5 cf       	rjmp	.-22     	; 0x1236 <display_transfer()+0x30>
    124c:	89 2f       	mov	r24, r25
    124e:	0f 91       	pop	r16
    1250:	08 95       	ret

00001252 <game_frame()>:
    1252:	9f 92       	push	r9
    1254:	af 92       	push	r10
    1256:	bf 92       	push	r11
    1258:	cf 92       	push	r12
    125a:	df 92       	push	r13
    125c:	ef 92       	push	r14
    125e:	ff 92       	push	r15
    1260:	0f 93       	push	r16
    1262:	1f 93       	push	r17
    1264:	cf 93       	push	r28
    1266:	df 93       	push	r29
    1268:	cd b7       	in	r28, 0x3d	; 61
    126a:	de b7       	in	r29, 0x3e	; 62
    126c:	2c 97       	sbiw	r28, 0x0c	; 12
    126e:	0f b6       	in	r0, 0x3f	; 63
    1270:	f8 94       	cli
    1272:	de bf       	out	0x3e, r29	; 62
    1274:	0f be       	out	0x3f, r0	; 63
    1276:	cd bf       	out	0x3d, r28	; 61
    1278:	c0 90 05 01 	lds	r12, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    127c:	d0 90 06 01 	lds	r13, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1280:	b0 90 04 01 	lds	r11, 0x0104	; 0x800104 <(anonymous namespace)::points>
    1284:	0e 94 f9 0f 	call	0x1ff2	; 0x1ff2 <Arduboy2Base::pollButtons()>
    1288:	86 e0       	ldi	r24, 0x06	; 6
    128a:	e5 e1       	ldi	r30, 0x15	; 21
    128c:	f1 e0       	ldi	r31, 0x01	; 1
    128e:	de 01       	movw	r26, r28
    1290:	17 96       	adiw	r26, 0x07	; 7
    1292:	01 90       	ld	r0, Z+
    1294:	0d 92       	st	X+, r0
    1296:	8a 95       	dec	r24
    1298:	e1 f7       	brne	.-8      	; 0x1292 <game_frame()+0x40>
    129a:	98 95       	break
    129c:	0e 94 f9 0f 	call	0x1ff2	; 0x1ff2 <Arduboy2Base::pollButtons()>
    12a0:	80 e4       	ldi	r24, 0x40	; 64
    12a2:	0e 94 da 0f 	call	0x1fb4	; 0x1fb4 <Arduboy2Base::pressed(unsigned char)>
    12a6:	88 23       	and	r24, r24
    12a8:	19 f0       	breq	.+6      	; 0x12b0 <game_frame()+0x5e>
    12aa:	83 e0       	ldi	r24, 0x03	; 3
    12ac:	c8 0e       	add	r12, r24
    12ae:	d1 1c       	adc	r13, r1
    12b0:	88 e0       	ldi	r24, 0x08	; 8
    12b2:	0e 94 02 10 	call	0x2004	; 0x2004 <Arduboy2Base::justPressed(unsigned char)>
    12b6:	24 e2       	ldi	r18, 0x24	; 36
    12b8:	a2 2e       	mov	r10, r18
    12ba:	91 2c       	mov	r9, r1
    12bc:	81 11       	cpse	r24, r1
    12be:	03 c0       	rjmp	.+6      	; 0x12c6 <game_frame()+0x74>
    12c0:	98 e2       	ldi	r25, 0x28	; 40
    12c2:	a9 2e       	mov	r10, r25
    12c4:	91 2c       	mov	r9, r1
    12c6:	4c 2d       	mov	r20, r12
    12c8:	da 82       	std	Y+2, r13	; 0x02
    12ca:	c9 82       	std	Y+1, r12	; 0x01
    12cc:	6a 2d       	mov	r22, r10
    12ce:	ab 82       	std	Y+3, r10	; 0x03
    12d0:	9c 82       	std	Y+4, r9	; 0x04
    12d2:	88 e0       	ldi	r24, 0x08	; 8
    12d4:	8d 83       	std	Y+5, r24	; 0x05
    12d6:	8e 83       	std	Y+6, r24	; 0x06
    12d8:	ef 80       	ldd	r14, Y+7	; 0x07
    12da:	f8 84       	ldd	r15, Y+8	; 0x08
    12dc:	09 85       	ldd	r16, Y+9	; 0x09
    12de:	1a 85       	ldd	r17, Y+10	; 0x0a
    12e0:	2b 85       	ldd	r18, Y+11	; 0x0b
    12e2:	3c 85       	ldd	r19, Y+12	; 0x0c
    12e4:	5a 81       	ldd	r21, Y+2	; 0x02
    12e6:	79 2d       	mov	r23, r9
    12e8:	98 e0       	ldi	r25, 0x08	; 8
    12ea:	0e 94 1a 10 	call	0x2034	; 0x2034 <Arduboy2Base::collide(Rect, Rect)>
    12ee:	81 11       	cpse	r24, r1
    12f0:	b3 94       	inc	r11
    12f2:	d0 92 06 01 	sts	0x0106, r13	; 0x800106 <(anonymous namespace)::player_x+0x1>
    12f6:	c0 92 05 01 	sts	0x0105, r12	; 0x800105 <(anonymous namespace)::player_x>
    12fa:	b0 92 04 01 	sts	0x0104, r11	; 0x800104 <(anonymous namespace)::points>
    12fe:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
    1302:	01 e0       	ldi	r16, 0x01	; 1
    1304:	20 e1       	ldi	r18, 0x10	; 16
    1306:	40 e8       	ldi	r20, 0x80	; 128
    1308:	60 e3       	ldi	r22, 0x30	; 48
    130a:	70 e0       	ldi	r23, 0x00	; 0
    130c:	90 e0       	ldi	r25, 0x00	; 0
    130e:	80 e0       	ldi	r24, 0x00	; 0
    1310:	0e 94 7c 0e 	call	0x1cf8	; 0x1cf8 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1314:	10 e0       	ldi	r17, 0x00	; 0
    1316:	00 e0       	ldi	r16, 0x00	; 0
    1318:	f1 2c       	mov	r15, r1
    131a:	6f 2d       	mov	r22, r15
    131c:	63 70       	andi	r22, 0x03	; 3
    131e:	70 e0       	ldi	r23, 0x00	; 0
    1320:	6d 5c       	subi	r22, 0xCD	; 205
    1322:	7f 4f       	sbci	r23, 0xFF	; 255
    1324:	20 e0       	ldi	r18, 0x00	; 0
    1326:	48 e0       	ldi	r20, 0x08	; 8
    1328:	c8 01       	movw	r24, r16
    132a:	0e 94 76 0e 	call	0x1cec	; 0x1cec <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>
    132e:	f3 94       	inc	r15
    1330:	03 5f       	subi	r16, 0xF3	; 243
    1332:	1f 4f       	sbci	r17, 0xFF	; 255
    1334:	8a e0       	ldi	r24, 0x0A	; 10
    1336:	f8 12       	cpse	r15, r24
    1338:	f0 cf       	rjmp	.-32     	; 0x131a <game_frame()+0xc8>
    133a:	20 e0       	ldi	r18, 0x00	; 0
    133c:	47 e7       	ldi	r20, 0x77	; 119
    133e:	51 e0       	ldi	r21, 0x01	; 1
    1340:	6a 2d       	mov	r22, r10
    1342:	79 2d       	mov	r23, r9
    1344:	c6 01       	movw	r24, r12
    1346:	0e 94 4a 15 	call	0x2a94	; 0x2a94 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    134a:	8c e0       	ldi	r24, 0x0C	; 12
    134c:	c8 2e       	mov	r12, r24
    134e:	d1 2c       	mov	r13, r1
    1350:	10 e0       	ldi	r17, 0x00	; 0
    1352:	09 e0       	ldi	r16, 0x09	; 9
    1354:	61 2f       	mov	r22, r17
    1356:	61 70       	andi	r22, 0x01	; 1
    1358:	60 9f       	mul	r22, r16
    135a:	b0 01       	movw	r22, r0
    135c:	11 24       	eor	r1, r1
    135e:	6e 5e       	subi	r22, 0xEE	; 238
    1360:	7f 4f       	sbci	r23, 0xFF	; 255
    1362:	20 e0       	ldi	r18, 0x00	; 0
    1364:	47 e7       	ldi	r20, 0x77	; 119
    1366:	51 e0       	ldi	r21, 0x01	; 1
    1368:	c6 01       	movw	r24, r12
    136a:	0e 94 4a 15 	call	0x2a94	; 0x2a94 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    136e:	1f 5f       	subi	r17, 0xFF	; 255
    1370:	8c e1       	ldi	r24, 0x1C	; 28
    1372:	c8 0e       	add	r12, r24
    1374:	d1 1c       	adc	r13, r1
    1376:	14 30       	cpi	r17, 0x04	; 4
    1378:	69 f7       	brne	.-38     	; 0x1354 <game_frame()+0x102>
    137a:	70 e0       	ldi	r23, 0x00	; 0
    137c:	60 e0       	ldi	r22, 0x00	; 0
    137e:	90 e0       	ldi	r25, 0x00	; 0
    1380:	80 e0       	ldi	r24, 0x00	; 0
    1382:	0e 94 98 11 	call	0x2330	; 0x2330 <Arduboy2::setCursor(int, int)>
    1386:	60 e7       	ldi	r22, 0x70	; 112
    1388:	71 e0       	ldi	r23, 0x01	; 1
    138a:	88 e2       	ldi	r24, 0x28	; 40
    138c:	91 e0       	ldi	r25, 0x01	; 1
    138e:	0e 94 c5 17 	call	0x2f8a	; 0x2f8a <Print::print(__FlashStringHelper const*)>
    1392:	4a e0       	ldi	r20, 0x0A	; 10
    1394:	50 e0       	ldi	r21, 0x00	; 0
    1396:	6b 2d       	mov	r22, r11
    1398:	88 e2       	ldi	r24, 0x28	; 40
    139a:	91 e0       	ldi	r25, 0x01	; 1
    139c:	0e 94 b0 18 	call	0x3160	; 0x3160 <Print::print(unsigned char, int)>
    13a0:	0e 94 cd 0f 	call	0x1f9a	; 0x1f9a <Arduboy2Base::display()>
    13a4:	98 95       	break
    13a6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    13aa:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    13ae:	c3 97       	sbiw	r24, 0x33	; 51
    13b0:	a1 f0       	breq	.+40     	; 0x13da <game_frame()+0x188>
    13b2:	90 e0       	ldi	r25, 0x00	; 0
    13b4:	89 2f       	mov	r24, r25
    13b6:	2c 96       	adiw	r28, 0x0c	; 12
    13b8:	0f b6       	in	r0, 0x3f	; 63
    13ba:	f8 94       	cli
    13bc:	de bf       	out	0x3e, r29	; 62
    13be:	0f be       	out	0x3f, r0	; 63
    13c0:	cd bf       	out	0x3d, r28	; 61
    13c2:	df 91       	pop	r29
    13c4:	cf 91       	pop	r28
    13c6:	1f 91       	pop	r17
    13c8:	0f 91       	pop	r16
    13ca:	ff 90       	pop	r15
    13cc:	ef 90       	pop	r14
    13ce:	df 90       	pop	r13
    13d0:	cf 90       	pop	r12
    13d2:	bf 90       	pop	r11
    13d4:	af 90       	pop	r10
    13d6:	9f 90       	pop	r9
    13d8:	08 95       	ret
    13da:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <(anonymous namespace)::points>
    13de:	83 30       	cpi	r24, 0x03	; 3
    13e0:	41 f7       	brne	.-48     	; 0x13b2 <game_frame()+0x160>
    13e2:	68 e2       	ldi	r22, 0x28	; 40
    13e4:	83 e3       	ldi	r24, 0x33	; 51
    13e6:	0e 94 99 0a 	call	0x1532	; 0x1532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    13ea:	91 e0       	ldi	r25, 0x01	; 1
    13ec:	81 11       	cpse	r24, r1
    13ee:	e2 cf       	rjmp	.-60     	; 0x13b4 <game_frame()+0x162>
    13f0:	e0 cf       	rjmp	.-64     	; 0x13b2 <game_frame()+0x160>

000013f2 <framebuffer_fill()>:
    13f2:	cf 93       	push	r28
    13f4:	df 93       	push	r29
    13f6:	0e 94 b4 11 	call	0x2368	; 0x2368 <Arduboy2::clear()>
    13fa:	98 95       	break
    13fc:	81 e0       	ldi	r24, 0x01	; 1
    13fe:	0e 94 a0 0e 	call	0x1d40	; 0x1d40 <Arduboy2Base::fillScreen(unsigned char)>
    1402:	98 95       	break
    1404:	d0 e0       	ldi	r29, 0x00	; 0
    1406:	c0 e0       	ldi	r28, 0x00	; 0
    1408:	05 c0       	rjmp	.+10     	; 0x1414 <framebuffer_fill()+0x22>
    140a:	21 96       	adiw	r28, 0x01	; 1
    140c:	c1 15       	cp	r28, r1
    140e:	f4 e0       	ldi	r31, 0x04	; 4
    1410:	df 07       	cpc	r29, r31
    1412:	61 f0       	breq	.+24     	; 0x142c <framebuffer_fill()+0x3a>
    1414:	0e 94 d7 0f 	call	0x1fae	; 0x1fae <Arduboy2Base::getBuffer()>
    1418:	8c 0f       	add	r24, r28
    141a:	9d 1f       	adc	r25, r29
    141c:	fc 01       	movw	r30, r24
    141e:	80 81       	ld	r24, Z
    1420:	8f 3f       	cpi	r24, 0xFF	; 255
    1422:	99 f3       	breq	.-26     	; 0x140a <framebuffer_fill()+0x18>
    1424:	80 e0       	ldi	r24, 0x00	; 0
    1426:	df 91       	pop	r29
    1428:	cf 91       	pop	r28
    142a:	08 95       	ret
    142c:	81 e0       	ldi	r24, 0x01	; 1
    142e:	df 91       	pop	r29
    1430:	cf 91       	pop	r28
    1432:	08 95       	ret

00001434 <Print::availableForWrite()>:
    1434:	90 e0       	ldi	r25, 0x00	; 0
    1436:	80 e0       	ldi	r24, 0x00	; 0
    1438:	08 95       	ret

0000143a <Print::flush()>:
    143a:	08 95       	ret

0000143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>:
    143c:	90 e1       	ldi	r25, 0x10	; 16
    143e:	21 e0       	ldi	r18, 0x01	; 1
    1440:	61 fd       	sbrc	r22, 1
    1442:	24 e0       	ldi	r18, 0x04	; 4
    1444:	60 fd       	sbrc	r22, 0
    1446:	22 0f       	add	r18, r18
    1448:	62 fd       	sbrc	r22, 2
    144a:	22 95       	swap	r18
    144c:	68 7f       	andi	r22, 0xF8	; 248
    144e:	96 9f       	mul	r25, r22
    1450:	d0 01       	movw	r26, r0
    1452:	11 24       	eor	r1, r1
    1454:	a8 0f       	add	r26, r24
    1456:	a6 5c       	subi	r26, 0xC6	; 198
    1458:	be 4f       	sbci	r27, 0xFE	; 254
    145a:	8c 91       	ld	r24, X
    145c:	40 ff       	sbrs	r20, 0
    145e:	03 c0       	rjmp	.+6      	; 0x1466 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]+0x2a>
    1460:	82 2b       	or	r24, r18
    1462:	8c 93       	st	X, r24
    1464:	08 95       	ret
    1466:	20 95       	com	r18
    1468:	82 23       	and	r24, r18
    146a:	8c 93       	st	X, r24
    146c:	08 95       	ret

0000146e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>:
    146e:	48 0f       	add	r20, r24
    1470:	59 2f       	mov	r21, r25
    1472:	51 1d       	adc	r21, r1
    1474:	14 16       	cp	r1, r20
    1476:	15 06       	cpc	r1, r21
    1478:	0c f0       	brlt	.+2      	; 0x147c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xe>
    147a:	4e c0       	rjmp	.+156    	; 0x1518 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    147c:	80 38       	cpi	r24, 0x80	; 128
    147e:	91 05       	cpc	r25, r1
    1480:	0c f0       	brlt	.+2      	; 0x1484 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x16>
    1482:	4a c0       	rjmp	.+148    	; 0x1518 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1484:	97 ff       	sbrs	r25, 7
    1486:	02 c0       	rjmp	.+4      	; 0x148c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x1e>
    1488:	90 e0       	ldi	r25, 0x00	; 0
    148a:	80 e0       	ldi	r24, 0x00	; 0
    148c:	41 38       	cpi	r20, 0x81	; 129
    148e:	51 05       	cpc	r21, r1
    1490:	0c f0       	brlt	.+2      	; 0x1494 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>
    1492:	43 c0       	rjmp	.+134    	; 0x151a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xac>
    1494:	48 1b       	sub	r20, r24
    1496:	fb 01       	movw	r30, r22
    1498:	77 fd       	sbrc	r23, 7
    149a:	37 96       	adiw	r30, 0x07	; 7
    149c:	f5 95       	asr	r31
    149e:	e7 95       	ror	r30
    14a0:	f5 95       	asr	r31
    14a2:	e7 95       	ror	r30
    14a4:	f5 95       	asr	r31
    14a6:	e7 95       	ror	r30
    14a8:	f6 95       	lsr	r31
    14aa:	fe 2f       	mov	r31, r30
    14ac:	ee 27       	eor	r30, r30
    14ae:	f7 95       	ror	r31
    14b0:	e7 95       	ror	r30
    14b2:	e8 0f       	add	r30, r24
    14b4:	f9 1f       	adc	r31, r25
    14b6:	e6 5c       	subi	r30, 0xC6	; 198
    14b8:	fe 4f       	sbci	r31, 0xFE	; 254
    14ba:	67 70       	andi	r22, 0x07	; 7
    14bc:	77 27       	eor	r23, r23
    14be:	81 e0       	ldi	r24, 0x01	; 1
    14c0:	90 e0       	ldi	r25, 0x00	; 0
    14c2:	01 c0       	rjmp	.+2      	; 0x14c6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x58>
    14c4:	88 0f       	add	r24, r24
    14c6:	6a 95       	dec	r22
    14c8:	ea f7       	brpl	.-6      	; 0x14c4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x56>
    14ca:	38 2f       	mov	r19, r24
    14cc:	22 23       	and	r18, r18
    14ce:	91 f0       	breq	.+36     	; 0x14f4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x86>
    14d0:	21 30       	cpi	r18, 0x01	; 1
    14d2:	11 f5       	brne	.+68     	; 0x1518 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    14d4:	8f ef       	ldi	r24, 0xFF	; 255
    14d6:	84 0f       	add	r24, r20
    14d8:	44 23       	and	r20, r20
    14da:	f1 f0       	breq	.+60     	; 0x1518 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    14dc:	af 01       	movw	r20, r30
    14de:	4f 5f       	subi	r20, 0xFF	; 255
    14e0:	5f 4f       	sbci	r21, 0xFF	; 255
    14e2:	48 0f       	add	r20, r24
    14e4:	51 1d       	adc	r21, r1
    14e6:	80 81       	ld	r24, Z
    14e8:	83 2b       	or	r24, r19
    14ea:	81 93       	st	Z+, r24
    14ec:	e4 17       	cp	r30, r20
    14ee:	f5 07       	cpc	r31, r21
    14f0:	d1 f7       	brne	.-12     	; 0x14e6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x78>
    14f2:	08 95       	ret
    14f4:	98 2f       	mov	r25, r24
    14f6:	90 95       	com	r25
    14f8:	2f ef       	ldi	r18, 0xFF	; 255
    14fa:	24 0f       	add	r18, r20
    14fc:	44 23       	and	r20, r20
    14fe:	61 f0       	breq	.+24     	; 0x1518 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1500:	af 01       	movw	r20, r30
    1502:	4f 5f       	subi	r20, 0xFF	; 255
    1504:	5f 4f       	sbci	r21, 0xFF	; 255
    1506:	24 0f       	add	r18, r20
    1508:	35 2f       	mov	r19, r21
    150a:	31 1d       	adc	r19, r1
    150c:	80 81       	ld	r24, Z
    150e:	89 23       	and	r24, r25
    1510:	81 93       	st	Z+, r24
    1512:	2e 17       	cp	r18, r30
    1514:	3f 07       	cpc	r19, r31
    1516:	d1 f7       	brne	.-12     	; 0x150c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x9e>
    1518:	08 95       	ret
    151a:	40 e8       	ldi	r20, 0x80	; 128
    151c:	50 e0       	ldi	r21, 0x00	; 0
    151e:	ba cf       	rjmp	.-140    	; 0x1494 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>

00001520 <Arduboy2Base::drawPixel(int, int, unsigned char)>:
    1520:	80 38       	cpi	r24, 0x80	; 128
    1522:	91 05       	cpc	r25, r1
    1524:	28 f4       	brcc	.+10     	; 0x1530 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1526:	60 34       	cpi	r22, 0x40	; 64
    1528:	71 05       	cpc	r23, r1
    152a:	10 f4       	brcc	.+4      	; 0x1530 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    152c:	0c 94 1e 0a 	jmp	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1530:	08 95       	ret

00001532 <Arduboy2Base::getPixel(unsigned char, unsigned char)>:
    1532:	46 2f       	mov	r20, r22
    1534:	47 70       	andi	r20, 0x07	; 7
    1536:	66 95       	lsr	r22
    1538:	66 95       	lsr	r22
    153a:	66 95       	lsr	r22
    153c:	90 e8       	ldi	r25, 0x80	; 128
    153e:	69 9f       	mul	r22, r25
    1540:	b0 01       	movw	r22, r0
    1542:	11 24       	eor	r1, r1
    1544:	66 5c       	subi	r22, 0xC6	; 198
    1546:	7e 4f       	sbci	r23, 0xFE	; 254
    1548:	86 0f       	add	r24, r22
    154a:	97 2f       	mov	r25, r23
    154c:	91 1d       	adc	r25, r1
    154e:	fc 01       	movw	r30, r24
    1550:	80 81       	ld	r24, Z
    1552:	90 e0       	ldi	r25, 0x00	; 0
    1554:	21 e0       	ldi	r18, 0x01	; 1
    1556:	30 e0       	ldi	r19, 0x00	; 0
    1558:	04 2e       	mov	r0, r20
    155a:	02 c0       	rjmp	.+4      	; 0x1560 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2e>
    155c:	22 0f       	add	r18, r18
    155e:	33 1f       	adc	r19, r19
    1560:	0a 94       	dec	r0
    1562:	e2 f7       	brpl	.-8      	; 0x155c <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2a>
    1564:	82 23       	and	r24, r18
    1566:	93 23       	and	r25, r19
    1568:	02 c0       	rjmp	.+4      	; 0x156e <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x3c>
    156a:	95 95       	asr	r25
    156c:	87 95       	ror	r24
    156e:	4a 95       	dec	r20
    1570:	e2 f7       	brpl	.-8      	; 0x156a <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x38>
    1572:	08 95       	ret

00001574 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
    1574:	2f 92       	push	r2
    1576:	3f 92       	push	r3
    1578:	4f 92       	push	r4
    157a:	5f 92       	push	r5
    157c:	6f 92       	push	r6
    157e:	7f 92       	push	r7
    1580:	8f 92       	push	r8
    1582:	9f 92       	push	r9
    1584:	af 92       	push	r10
    1586:	bf 92       	push	r11
    1588:	cf 92       	push	r12
    158a:	df 92       	push	r13
    158c:	ef 92       	push	r14
    158e:	ff 92       	push	r15
    1590:	0f 93       	push	r16
    1592:	1f 93       	push	r17
    1594:	cf 93       	push	r28
    1596:	df 93       	push	r29
    1598:	cd b7       	in	r28, 0x3d	; 61
    159a:	de b7       	in	r29, 0x3e	; 62
    159c:	2b 97       	sbiw	r28, 0x0b	; 11
    159e:	0f b6       	in	r0, 0x3f	; 63
    15a0:	f8 94       	cli
    15a2:	de bf       	out	0x3e, r29	; 62
    15a4:	0f be       	out	0x3f, r0	; 63
    15a6:	cd bf       	out	0x3d, r28	; 61
    15a8:	6c 01       	movw	r12, r24
    15aa:	7b 01       	movw	r14, r22
    15ac:	29 87       	std	Y+9, r18	; 0x09
    15ae:	24 2f       	mov	r18, r20
    15b0:	30 e0       	ldi	r19, 0x00	; 0
    15b2:	3b 87       	std	Y+11, r19	; 0x0b
    15b4:	2a 87       	std	Y+10, r18	; 0x0a
    15b6:	01 e0       	ldi	r16, 0x01	; 1
    15b8:	10 e0       	ldi	r17, 0x00	; 0
    15ba:	02 1b       	sub	r16, r18
    15bc:	13 0b       	sbc	r17, r19
    15be:	c9 01       	movw	r24, r18
    15c0:	91 95       	neg	r25
    15c2:	81 95       	neg	r24
    15c4:	91 09       	sbc	r25, r1
    15c6:	9c 01       	movw	r18, r24
    15c8:	22 0f       	add	r18, r18
    15ca:	33 1f       	adc	r19, r19
    15cc:	38 87       	std	Y+8, r19	; 0x08
    15ce:	2f 83       	std	Y+7, r18	; 0x07
    15d0:	30 e8       	ldi	r19, 0x80	; 128
    15d2:	c3 16       	cp	r12, r19
    15d4:	d1 04       	cpc	r13, r1
    15d6:	88 f4       	brcc	.+34     	; 0x15fa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    15d8:	6a 85       	ldd	r22, Y+10	; 0x0a
    15da:	7b 85       	ldd	r23, Y+11	; 0x0b
    15dc:	6e 0d       	add	r22, r14
    15de:	7f 1d       	adc	r23, r15
    15e0:	60 34       	cpi	r22, 0x40	; 64
    15e2:	71 05       	cpc	r23, r1
    15e4:	08 f4       	brcc	.+2      	; 0x15e8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>
    15e6:	7b c1       	rjmp	.+758    	; 0x18de <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x36a>
    15e8:	b7 01       	movw	r22, r14
    15ea:	8a 85       	ldd	r24, Y+10	; 0x0a
    15ec:	9b 85       	ldd	r25, Y+11	; 0x0b
    15ee:	68 1b       	sub	r22, r24
    15f0:	79 0b       	sbc	r23, r25
    15f2:	60 34       	cpi	r22, 0x40	; 64
    15f4:	71 05       	cpc	r23, r1
    15f6:	08 f4       	brcc	.+2      	; 0x15fa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    15f8:	64 c1       	rjmp	.+712    	; 0x18c2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x34e>
    15fa:	8a 85       	ldd	r24, Y+10	; 0x0a
    15fc:	9b 85       	ldd	r25, Y+11	; 0x0b
    15fe:	8c 0d       	add	r24, r12
    1600:	9d 1d       	adc	r25, r13
    1602:	9e 83       	std	Y+6, r25	; 0x06
    1604:	8d 83       	std	Y+5, r24	; 0x05
    1606:	80 38       	cpi	r24, 0x80	; 128
    1608:	91 05       	cpc	r25, r1
    160a:	08 f0       	brcs	.+2      	; 0x160e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x9a>
    160c:	43 c1       	rjmp	.+646    	; 0x1894 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x320>
    160e:	f7 fc       	sbrc	r15, 7
    1610:	0a c0       	rjmp	.+20     	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1612:	56 01       	movw	r10, r12
    1614:	2a 85       	ldd	r18, Y+10	; 0x0a
    1616:	3b 85       	ldd	r19, Y+11	; 0x0b
    1618:	a2 1a       	sub	r10, r18
    161a:	b3 0a       	sbc	r11, r19
    161c:	30 e4       	ldi	r19, 0x40	; 64
    161e:	e3 16       	cp	r14, r19
    1620:	f1 04       	cpc	r15, r1
    1622:	0c f4       	brge	.+2      	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1624:	53 c1       	rjmp	.+678    	; 0x18cc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x358>
    1626:	2a 85       	ldd	r18, Y+10	; 0x0a
    1628:	3b 85       	ldd	r19, Y+11	; 0x0b
    162a:	23 2b       	or	r18, r19
    162c:	09 f4       	brne	.+2      	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xbc>
    162e:	c2 c0       	rjmp	.+388    	; 0x17b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1630:	c6 01       	movw	r24, r12
    1632:	01 97       	sbiw	r24, 0x01	; 1
    1634:	9c 83       	std	Y+4, r25	; 0x04
    1636:	8b 83       	std	Y+3, r24	; 0x03
    1638:	96 01       	movw	r18, r12
    163a:	2f 5f       	subi	r18, 0xFF	; 255
    163c:	3f 4f       	sbci	r19, 0xFF	; 255
    163e:	3a 83       	std	Y+2, r19	; 0x02
    1640:	29 83       	std	Y+1, r18	; 0x01
    1642:	17 01       	movw	r2, r14
    1644:	3f ef       	ldi	r19, 0xFF	; 255
    1646:	23 1a       	sub	r2, r19
    1648:	33 0a       	sbc	r3, r19
    164a:	71 2c       	mov	r7, r1
    164c:	61 2c       	mov	r6, r1
    164e:	44 24       	eor	r4, r4
    1650:	43 94       	inc	r4
    1652:	51 2c       	mov	r5, r1
    1654:	43 c0       	rjmp	.+134    	; 0x16dc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    1656:	47 01       	movw	r8, r14
    1658:	2a 85       	ldd	r18, Y+10	; 0x0a
    165a:	3b 85       	ldd	r19, Y+11	; 0x0b
    165c:	82 1a       	sub	r8, r18
    165e:	93 0a       	sbc	r9, r19
    1660:	b7 fc       	sbrc	r11, 7
    1662:	05 c0       	rjmp	.+10     	; 0x166e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1664:	30 e4       	ldi	r19, 0x40	; 64
    1666:	a3 16       	cp	r10, r19
    1668:	b1 04       	cpc	r11, r1
    166a:	0c f4       	brge	.+2      	; 0x166e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    166c:	bc c0       	rjmp	.+376    	; 0x17e6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x272>
    166e:	97 fc       	sbrc	r9, 7
    1670:	05 c0       	rjmp	.+10     	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1672:	90 e4       	ldi	r25, 0x40	; 64
    1674:	89 16       	cp	r8, r25
    1676:	91 04       	cpc	r9, r1
    1678:	0c f4       	brge	.+2      	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    167a:	df c0       	rjmp	.+446    	; 0x183a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2c6>
    167c:	46 01       	movw	r8, r12
    167e:	8a 85       	ldd	r24, Y+10	; 0x0a
    1680:	9b 85       	ldd	r25, Y+11	; 0x0b
    1682:	88 1a       	sub	r8, r24
    1684:	99 0a       	sbc	r9, r25
    1686:	2d 81       	ldd	r18, Y+5	; 0x05
    1688:	3e 81       	ldd	r19, Y+6	; 0x06
    168a:	20 38       	cpi	r18, 0x80	; 128
    168c:	31 05       	cpc	r19, r1
    168e:	08 f0       	brcs	.+2      	; 0x1692 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x11e>
    1690:	71 c0       	rjmp	.+226    	; 0x1774 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x200>
    1692:	57 01       	movw	r10, r14
    1694:	a6 18       	sub	r10, r6
    1696:	b7 08       	sbc	r11, r7
    1698:	37 fc       	sbrc	r3, 7
    169a:	05 c0       	rjmp	.+10     	; 0x16a6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    169c:	30 e4       	ldi	r19, 0x40	; 64
    169e:	23 16       	cp	r2, r19
    16a0:	31 04       	cpc	r3, r1
    16a2:	0c f4       	brge	.+2      	; 0x16a6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    16a4:	de c0       	rjmp	.+444    	; 0x1862 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ee>
    16a6:	b7 fc       	sbrc	r11, 7
    16a8:	05 c0       	rjmp	.+10     	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    16aa:	90 e4       	ldi	r25, 0x40	; 64
    16ac:	a9 16       	cp	r10, r25
    16ae:	b1 04       	cpc	r11, r1
    16b0:	0c f4       	brge	.+2      	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    16b2:	b2 c0       	rjmp	.+356    	; 0x1818 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a4>
    16b4:	8b 81       	ldd	r24, Y+3	; 0x03
    16b6:	9c 81       	ldd	r25, Y+4	; 0x04
    16b8:	01 97       	sbiw	r24, 0x01	; 1
    16ba:	9c 83       	std	Y+4, r25	; 0x04
    16bc:	8b 83       	std	Y+3, r24	; 0x03
    16be:	29 81       	ldd	r18, Y+1	; 0x01
    16c0:	3a 81       	ldd	r19, Y+2	; 0x02
    16c2:	2f 5f       	subi	r18, 0xFF	; 255
    16c4:	3f 4f       	sbci	r19, 0xFF	; 255
    16c6:	3a 83       	std	Y+2, r19	; 0x02
    16c8:	29 83       	std	Y+1, r18	; 0x01
    16ca:	3f ef       	ldi	r19, 0xFF	; 255
    16cc:	23 1a       	sub	r2, r19
    16ce:	33 0a       	sbc	r3, r19
    16d0:	8a 85       	ldd	r24, Y+10	; 0x0a
    16d2:	9b 85       	ldd	r25, Y+11	; 0x0b
    16d4:	68 16       	cp	r6, r24
    16d6:	79 06       	cpc	r7, r25
    16d8:	0c f0       	brlt	.+2      	; 0x16dc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    16da:	6c c0       	rjmp	.+216    	; 0x17b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    16dc:	17 fd       	sbrc	r17, 7
    16de:	11 c0       	rjmp	.+34     	; 0x1702 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x18e>
    16e0:	2a 85       	ldd	r18, Y+10	; 0x0a
    16e2:	3b 85       	ldd	r19, Y+11	; 0x0b
    16e4:	21 50       	subi	r18, 0x01	; 1
    16e6:	31 09       	sbc	r19, r1
    16e8:	3b 87       	std	Y+11, r19	; 0x0b
    16ea:	2a 87       	std	Y+10, r18	; 0x0a
    16ec:	8f 81       	ldd	r24, Y+7	; 0x07
    16ee:	98 85       	ldd	r25, Y+8	; 0x08
    16f0:	02 96       	adiw	r24, 0x02	; 2
    16f2:	98 87       	std	Y+8, r25	; 0x08
    16f4:	8f 83       	std	Y+7, r24	; 0x07
    16f6:	08 0f       	add	r16, r24
    16f8:	19 1f       	adc	r17, r25
    16fa:	2c 0d       	add	r18, r12
    16fc:	3d 1d       	adc	r19, r13
    16fe:	3e 83       	std	Y+6, r19	; 0x06
    1700:	2d 83       	std	Y+5, r18	; 0x05
    1702:	9f ef       	ldi	r25, 0xFF	; 255
    1704:	69 1a       	sub	r6, r25
    1706:	79 0a       	sbc	r7, r25
    1708:	22 e0       	ldi	r18, 0x02	; 2
    170a:	42 0e       	add	r4, r18
    170c:	51 1c       	adc	r5, r1
    170e:	04 0d       	add	r16, r4
    1710:	15 1d       	adc	r17, r5
    1712:	aa 84       	ldd	r10, Y+10	; 0x0a
    1714:	bb 84       	ldd	r11, Y+11	; 0x0b
    1716:	ae 0c       	add	r10, r14
    1718:	bf 1c       	adc	r11, r15
    171a:	89 81       	ldd	r24, Y+1	; 0x01
    171c:	9a 81       	ldd	r25, Y+2	; 0x02
    171e:	80 38       	cpi	r24, 0x80	; 128
    1720:	91 05       	cpc	r25, r1
    1722:	08 f4       	brcc	.+2      	; 0x1726 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1b2>
    1724:	98 cf       	rjmp	.-208    	; 0x1656 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xe2>
    1726:	2b 81       	ldd	r18, Y+3	; 0x03
    1728:	3c 81       	ldd	r19, Y+4	; 0x04
    172a:	20 38       	cpi	r18, 0x80	; 128
    172c:	31 05       	cpc	r19, r1
    172e:	08 f0       	brcs	.+2      	; 0x1732 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1be>
    1730:	a5 cf       	rjmp	.-182    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1732:	47 01       	movw	r8, r14
    1734:	8a 85       	ldd	r24, Y+10	; 0x0a
    1736:	9b 85       	ldd	r25, Y+11	; 0x0b
    1738:	88 1a       	sub	r8, r24
    173a:	99 0a       	sbc	r9, r25
    173c:	b7 fc       	sbrc	r11, 7
    173e:	a2 c0       	rjmp	.+324    	; 0x1884 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x310>
    1740:	80 e4       	ldi	r24, 0x40	; 64
    1742:	a8 16       	cp	r10, r24
    1744:	b1 04       	cpc	r11, r1
    1746:	0c f4       	brge	.+2      	; 0x174a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1d6>
    1748:	59 c0       	rjmp	.+178    	; 0x17fc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    174a:	c6 01       	movw	r24, r12
    174c:	86 19       	sub	r24, r6
    174e:	97 09       	sbc	r25, r7
    1750:	80 38       	cpi	r24, 0x80	; 128
    1752:	91 05       	cpc	r25, r1
    1754:	08 f0       	brcs	.+2      	; 0x1758 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1756:	92 cf       	rjmp	.-220    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1758:	97 fc       	sbrc	r9, 7
    175a:	90 cf       	rjmp	.-224    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    175c:	20 e4       	ldi	r18, 0x40	; 64
    175e:	82 16       	cp	r8, r18
    1760:	91 04       	cpc	r9, r1
    1762:	0c f0       	brlt	.+2      	; 0x1766 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1f2>
    1764:	8b cf       	rjmp	.-234    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1766:	49 85       	ldd	r20, Y+9	; 0x09
    1768:	b4 01       	movw	r22, r8
    176a:	8b 81       	ldd	r24, Y+3	; 0x03
    176c:	9c 81       	ldd	r25, Y+4	; 0x04
    176e:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1772:	84 cf       	rjmp	.-248    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1774:	90 e8       	ldi	r25, 0x80	; 128
    1776:	89 16       	cp	r8, r25
    1778:	91 04       	cpc	r9, r1
    177a:	08 f0       	brcs	.+2      	; 0x177e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x20a>
    177c:	9b cf       	rjmp	.-202    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    177e:	57 01       	movw	r10, r14
    1780:	a6 18       	sub	r10, r6
    1782:	b7 08       	sbc	r11, r7
    1784:	37 fc       	sbrc	r3, 7
    1786:	09 c0       	rjmp	.+18     	; 0x179a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1788:	20 e4       	ldi	r18, 0x40	; 64
    178a:	22 16       	cp	r2, r18
    178c:	31 04       	cpc	r3, r1
    178e:	2c f4       	brge	.+10     	; 0x179a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1790:	49 85       	ldd	r20, Y+9	; 0x09
    1792:	b1 01       	movw	r22, r2
    1794:	c4 01       	movw	r24, r8
    1796:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    179a:	b7 fc       	sbrc	r11, 7
    179c:	8b cf       	rjmp	.-234    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    179e:	30 e4       	ldi	r19, 0x40	; 64
    17a0:	a3 16       	cp	r10, r19
    17a2:	b1 04       	cpc	r11, r1
    17a4:	0c f0       	brlt	.+2      	; 0x17a8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x234>
    17a6:	86 cf       	rjmp	.-244    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    17a8:	49 85       	ldd	r20, Y+9	; 0x09
    17aa:	b5 01       	movw	r22, r10
    17ac:	c4 01       	movw	r24, r8
    17ae:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17b2:	80 cf       	rjmp	.-256    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    17b4:	2b 96       	adiw	r28, 0x0b	; 11
    17b6:	0f b6       	in	r0, 0x3f	; 63
    17b8:	f8 94       	cli
    17ba:	de bf       	out	0x3e, r29	; 62
    17bc:	0f be       	out	0x3f, r0	; 63
    17be:	cd bf       	out	0x3d, r28	; 61
    17c0:	df 91       	pop	r29
    17c2:	cf 91       	pop	r28
    17c4:	1f 91       	pop	r17
    17c6:	0f 91       	pop	r16
    17c8:	ff 90       	pop	r15
    17ca:	ef 90       	pop	r14
    17cc:	df 90       	pop	r13
    17ce:	cf 90       	pop	r12
    17d0:	bf 90       	pop	r11
    17d2:	af 90       	pop	r10
    17d4:	9f 90       	pop	r9
    17d6:	8f 90       	pop	r8
    17d8:	7f 90       	pop	r7
    17da:	6f 90       	pop	r6
    17dc:	5f 90       	pop	r5
    17de:	4f 90       	pop	r4
    17e0:	3f 90       	pop	r3
    17e2:	2f 90       	pop	r2
    17e4:	08 95       	ret
    17e6:	49 85       	ldd	r20, Y+9	; 0x09
    17e8:	b5 01       	movw	r22, r10
    17ea:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17ee:	c6 01       	movw	r24, r12
    17f0:	86 19       	sub	r24, r6
    17f2:	97 09       	sbc	r25, r7
    17f4:	80 38       	cpi	r24, 0x80	; 128
    17f6:	91 05       	cpc	r25, r1
    17f8:	08 f0       	brcs	.+2      	; 0x17fc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    17fa:	39 cf       	rjmp	.-398    	; 0x166e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    17fc:	49 85       	ldd	r20, Y+9	; 0x09
    17fe:	b5 01       	movw	r22, r10
    1800:	8b 81       	ldd	r24, Y+3	; 0x03
    1802:	9c 81       	ldd	r25, Y+4	; 0x04
    1804:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1808:	c3 01       	movw	r24, r6
    180a:	8c 0d       	add	r24, r12
    180c:	9d 1d       	adc	r25, r13
    180e:	80 38       	cpi	r24, 0x80	; 128
    1810:	91 05       	cpc	r25, r1
    1812:	08 f0       	brcs	.+2      	; 0x1816 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a2>
    1814:	a1 cf       	rjmp	.-190    	; 0x1758 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1816:	2b cf       	rjmp	.-426    	; 0x166e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1818:	49 85       	ldd	r20, Y+9	; 0x09
    181a:	b5 01       	movw	r22, r10
    181c:	8d 81       	ldd	r24, Y+5	; 0x05
    181e:	9e 81       	ldd	r25, Y+6	; 0x06
    1820:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1824:	20 e8       	ldi	r18, 0x80	; 128
    1826:	82 16       	cp	r8, r18
    1828:	91 04       	cpc	r9, r1
    182a:	08 f0       	brcs	.+2      	; 0x182e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ba>
    182c:	43 cf       	rjmp	.-378    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    182e:	49 85       	ldd	r20, Y+9	; 0x09
    1830:	b5 01       	movw	r22, r10
    1832:	c4 01       	movw	r24, r8
    1834:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1838:	3d cf       	rjmp	.-390    	; 0x16b4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    183a:	49 85       	ldd	r20, Y+9	; 0x09
    183c:	b4 01       	movw	r22, r8
    183e:	89 81       	ldd	r24, Y+1	; 0x01
    1840:	9a 81       	ldd	r25, Y+2	; 0x02
    1842:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1846:	c6 01       	movw	r24, r12
    1848:	86 19       	sub	r24, r6
    184a:	97 09       	sbc	r25, r7
    184c:	80 38       	cpi	r24, 0x80	; 128
    184e:	91 05       	cpc	r25, r1
    1850:	08 f0       	brcs	.+2      	; 0x1854 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2e0>
    1852:	14 cf       	rjmp	.-472    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1854:	49 85       	ldd	r20, Y+9	; 0x09
    1856:	b4 01       	movw	r22, r8
    1858:	8b 81       	ldd	r24, Y+3	; 0x03
    185a:	9c 81       	ldd	r25, Y+4	; 0x04
    185c:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1860:	0d cf       	rjmp	.-486    	; 0x167c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1862:	49 85       	ldd	r20, Y+9	; 0x09
    1864:	b1 01       	movw	r22, r2
    1866:	8d 81       	ldd	r24, Y+5	; 0x05
    1868:	9e 81       	ldd	r25, Y+6	; 0x06
    186a:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    186e:	80 e8       	ldi	r24, 0x80	; 128
    1870:	88 16       	cp	r8, r24
    1872:	91 04       	cpc	r9, r1
    1874:	08 f0       	brcs	.+2      	; 0x1878 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x304>
    1876:	17 cf       	rjmp	.-466    	; 0x16a6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1878:	49 85       	ldd	r20, Y+9	; 0x09
    187a:	b1 01       	movw	r22, r2
    187c:	c4 01       	movw	r24, r8
    187e:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1882:	11 cf       	rjmp	.-478    	; 0x16a6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1884:	c3 01       	movw	r24, r6
    1886:	8c 0d       	add	r24, r12
    1888:	9d 1d       	adc	r25, r13
    188a:	80 38       	cpi	r24, 0x80	; 128
    188c:	91 05       	cpc	r25, r1
    188e:	08 f4       	brcc	.+2      	; 0x1892 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x31e>
    1890:	ee ce       	rjmp	.-548    	; 0x166e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1892:	62 cf       	rjmp	.-316    	; 0x1758 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1894:	56 01       	movw	r10, r12
    1896:	2a 85       	ldd	r18, Y+10	; 0x0a
    1898:	3b 85       	ldd	r19, Y+11	; 0x0b
    189a:	a2 1a       	sub	r10, r18
    189c:	b3 0a       	sbc	r11, r19
    189e:	30 e8       	ldi	r19, 0x80	; 128
    18a0:	a3 16       	cp	r10, r19
    18a2:	b1 04       	cpc	r11, r1
    18a4:	08 f0       	brcs	.+2      	; 0x18a8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x334>
    18a6:	bf ce       	rjmp	.-642    	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    18a8:	f7 fc       	sbrc	r15, 7
    18aa:	bd ce       	rjmp	.-646    	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    18ac:	80 e4       	ldi	r24, 0x40	; 64
    18ae:	e8 16       	cp	r14, r24
    18b0:	f1 04       	cpc	r15, r1
    18b2:	0c f0       	brlt	.+2      	; 0x18b6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    18b4:	b8 ce       	rjmp	.-656    	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    18b6:	49 85       	ldd	r20, Y+9	; 0x09
    18b8:	b7 01       	movw	r22, r14
    18ba:	c5 01       	movw	r24, r10
    18bc:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    18c0:	b2 ce       	rjmp	.-668    	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    18c2:	49 85       	ldd	r20, Y+9	; 0x09
    18c4:	c6 01       	movw	r24, r12
    18c6:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    18ca:	97 ce       	rjmp	.-722    	; 0x15fa <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    18cc:	49 85       	ldd	r20, Y+9	; 0x09
    18ce:	b7 01       	movw	r22, r14
    18d0:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    18d4:	80 e8       	ldi	r24, 0x80	; 128
    18d6:	a8 16       	cp	r10, r24
    18d8:	b1 04       	cpc	r11, r1
    18da:	68 f3       	brcs	.-38     	; 0x18b6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    18dc:	a4 ce       	rjmp	.-696    	; 0x1626 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    18de:	49 85       	ldd	r20, Y+9	; 0x09
    18e0:	c6 01       	movw	r24, r12
    18e2:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    18e6:	80 ce       	rjmp	.-768    	; 0x15e8 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>

000018e8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
    18e8:	2f 92       	push	r2
    18ea:	3f 92       	push	r3
    18ec:	4f 92       	push	r4
    18ee:	5f 92       	push	r5
    18f0:	6f 92       	push	r6
    18f2:	7f 92       	push	r7
    18f4:	8f 92       	push	r8
    18f6:	9f 92       	push	r9
    18f8:	af 92       	push	r10
    18fa:	bf 92       	push	r11
    18fc:	cf 92       	push	r12
    18fe:	df 92       	push	r13
    1900:	ef 92       	push	r14
    1902:	ff 92       	push	r15
    1904:	0f 93       	push	r16
    1906:	1f 93       	push	r17
    1908:	cf 93       	push	r28
    190a:	df 93       	push	r29
    190c:	00 d0       	rcall	.+0      	; 0x190e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x26>
    190e:	1f 92       	push	r1
    1910:	cd b7       	in	r28, 0x3d	; 61
    1912:	de b7       	in	r29, 0x3e	; 62
    1914:	9b 83       	std	Y+3, r25	; 0x03
    1916:	8a 83       	std	Y+2, r24	; 0x02
    1918:	7b 01       	movw	r14, r22
    191a:	6a 01       	movw	r12, r20
    191c:	09 83       	std	Y+1, r16	; 0x01
    191e:	39 01       	movw	r6, r18
    1920:	66 1a       	sub	r6, r22
    1922:	77 0a       	sbc	r7, r23
    1924:	77 fe       	sbrs	r7, 7
    1926:	03 c0       	rjmp	.+6      	; 0x192e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x46>
    1928:	71 94       	neg	r7
    192a:	61 94       	neg	r6
    192c:	71 08       	sbc	r7, r1
    192e:	56 01       	movw	r10, r12
    1930:	8a 81       	ldd	r24, Y+2	; 0x02
    1932:	9b 81       	ldd	r25, Y+3	; 0x03
    1934:	a8 1a       	sub	r10, r24
    1936:	b9 0a       	sbc	r11, r25
    1938:	b7 fe       	sbrs	r11, 7
    193a:	03 c0       	rjmp	.+6      	; 0x1942 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x5a>
    193c:	b1 94       	neg	r11
    193e:	a1 94       	neg	r10
    1940:	b1 08       	sbc	r11, r1
    1942:	a6 14       	cp	r10, r6
    1944:	b7 04       	cpc	r11, r7
    1946:	5c f4       	brge	.+22     	; 0x195e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x76>
    1948:	9c 2d       	mov	r25, r12
    194a:	8d 2d       	mov	r24, r13
    194c:	69 01       	movw	r12, r18
    194e:	29 2f       	mov	r18, r25
    1950:	38 2f       	mov	r19, r24
    1952:	9a 81       	ldd	r25, Y+2	; 0x02
    1954:	8b 81       	ldd	r24, Y+3	; 0x03
    1956:	fb 82       	std	Y+3, r15	; 0x03
    1958:	ea 82       	std	Y+2, r14	; 0x02
    195a:	e9 2e       	mov	r14, r25
    195c:	f8 2e       	mov	r15, r24
    195e:	8a 81       	ldd	r24, Y+2	; 0x02
    1960:	9b 81       	ldd	r25, Y+3	; 0x03
    1962:	c8 16       	cp	r12, r24
    1964:	d9 06       	cpc	r13, r25
    1966:	0c f0       	brlt	.+2      	; 0x196a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x82>
    1968:	5e c0       	rjmp	.+188    	; 0x1a26 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x13e>
    196a:	1c 01       	movw	r2, r24
    196c:	2c 18       	sub	r2, r12
    196e:	3d 08       	sbc	r3, r13
    1970:	27 01       	movw	r4, r14
    1972:	42 1a       	sub	r4, r18
    1974:	53 0a       	sbc	r5, r19
    1976:	57 fc       	sbrc	r5, 7
    1978:	7e c0       	rjmp	.+252    	; 0x1a76 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18e>
    197a:	81 01       	movw	r16, r2
    197c:	15 95       	asr	r17
    197e:	07 95       	ror	r16
    1980:	81 e0       	ldi	r24, 0x01	; 1
    1982:	2e 15       	cp	r18, r14
    1984:	3f 05       	cpc	r19, r15
    1986:	0c f0       	brlt	.+2      	; 0x198a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    1988:	62 c0       	rjmp	.+196    	; 0x1a4e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>
    198a:	79 01       	movw	r14, r18
    198c:	2a 81       	ldd	r18, Y+2	; 0x02
    198e:	9b 81       	ldd	r25, Y+3	; 0x03
    1990:	db 82       	std	Y+3, r13	; 0x03
    1992:	ca 82       	std	Y+2, r12	; 0x02
    1994:	c2 2e       	mov	r12, r18
    1996:	d9 2e       	mov	r13, r25
    1998:	88 2e       	mov	r8, r24
    199a:	88 0f       	add	r24, r24
    199c:	99 08       	sbc	r9, r9
    199e:	1a c0       	rjmp	.+52     	; 0x19d4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xec>
    19a0:	90 e8       	ldi	r25, 0x80	; 128
    19a2:	e9 16       	cp	r14, r25
    19a4:	f1 04       	cpc	r15, r1
    19a6:	30 f4       	brcc	.+12     	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19a8:	8a 81       	ldd	r24, Y+2	; 0x02
    19aa:	9b 81       	ldd	r25, Y+3	; 0x03
    19ac:	80 34       	cpi	r24, 0x40	; 64
    19ae:	91 05       	cpc	r25, r1
    19b0:	08 f4       	brcc	.+2      	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19b2:	4f c0       	rjmp	.+158    	; 0x1a52 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x16a>
    19b4:	04 19       	sub	r16, r4
    19b6:	15 09       	sbc	r17, r5
    19b8:	17 ff       	sbrs	r17, 7
    19ba:	04 c0       	rjmp	.+8      	; 0x19c4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xdc>
    19bc:	e8 0c       	add	r14, r8
    19be:	f9 1c       	adc	r15, r9
    19c0:	02 0d       	add	r16, r2
    19c2:	13 1d       	adc	r17, r3
    19c4:	8a 81       	ldd	r24, Y+2	; 0x02
    19c6:	9b 81       	ldd	r25, Y+3	; 0x03
    19c8:	01 96       	adiw	r24, 0x01	; 1
    19ca:	9b 83       	std	Y+3, r25	; 0x03
    19cc:	8a 83       	std	Y+2, r24	; 0x02
    19ce:	c8 16       	cp	r12, r24
    19d0:	d9 06       	cpc	r13, r25
    19d2:	9c f0       	brlt	.+38     	; 0x19fa <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x112>
    19d4:	a6 14       	cp	r10, r6
    19d6:	b7 04       	cpc	r11, r7
    19d8:	1c f3       	brlt	.-58     	; 0x19a0 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb8>
    19da:	8a 81       	ldd	r24, Y+2	; 0x02
    19dc:	9b 81       	ldd	r25, Y+3	; 0x03
    19de:	80 38       	cpi	r24, 0x80	; 128
    19e0:	91 05       	cpc	r25, r1
    19e2:	40 f7       	brcc	.-48     	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19e4:	90 e4       	ldi	r25, 0x40	; 64
    19e6:	e9 16       	cp	r14, r25
    19e8:	f1 04       	cpc	r15, r1
    19ea:	20 f7       	brcc	.-56     	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19ec:	49 81       	ldd	r20, Y+1	; 0x01
    19ee:	b7 01       	movw	r22, r14
    19f0:	8a 81       	ldd	r24, Y+2	; 0x02
    19f2:	9b 81       	ldd	r25, Y+3	; 0x03
    19f4:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    19f8:	dd cf       	rjmp	.-70     	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19fa:	0f 90       	pop	r0
    19fc:	0f 90       	pop	r0
    19fe:	0f 90       	pop	r0
    1a00:	df 91       	pop	r29
    1a02:	cf 91       	pop	r28
    1a04:	1f 91       	pop	r17
    1a06:	0f 91       	pop	r16
    1a08:	ff 90       	pop	r15
    1a0a:	ef 90       	pop	r14
    1a0c:	df 90       	pop	r13
    1a0e:	cf 90       	pop	r12
    1a10:	bf 90       	pop	r11
    1a12:	af 90       	pop	r10
    1a14:	9f 90       	pop	r9
    1a16:	8f 90       	pop	r8
    1a18:	7f 90       	pop	r7
    1a1a:	6f 90       	pop	r6
    1a1c:	5f 90       	pop	r5
    1a1e:	4f 90       	pop	r4
    1a20:	3f 90       	pop	r3
    1a22:	2f 90       	pop	r2
    1a24:	08 95       	ret
    1a26:	16 01       	movw	r2, r12
    1a28:	8a 81       	ldd	r24, Y+2	; 0x02
    1a2a:	9b 81       	ldd	r25, Y+3	; 0x03
    1a2c:	28 1a       	sub	r2, r24
    1a2e:	39 0a       	sbc	r3, r25
    1a30:	29 01       	movw	r4, r18
    1a32:	4e 18       	sub	r4, r14
    1a34:	5f 08       	sbc	r5, r15
    1a36:	57 fc       	sbrc	r5, 7
    1a38:	12 c0       	rjmp	.+36     	; 0x1a5e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x176>
    1a3a:	81 01       	movw	r16, r2
    1a3c:	15 95       	asr	r17
    1a3e:	07 95       	ror	r16
    1a40:	8f ef       	ldi	r24, 0xFF	; 255
    1a42:	e2 16       	cp	r14, r18
    1a44:	f3 06       	cpc	r15, r19
    1a46:	0c f0       	brlt	.+2      	; 0x1a4a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    1a48:	a7 cf       	rjmp	.-178    	; 0x1998 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    1a4a:	81 e0       	ldi	r24, 0x01	; 1
    1a4c:	a5 cf       	rjmp	.-182    	; 0x1998 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    1a4e:	8f ef       	ldi	r24, 0xFF	; 255
    1a50:	9c cf       	rjmp	.-200    	; 0x198a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    1a52:	49 81       	ldd	r20, Y+1	; 0x01
    1a54:	bc 01       	movw	r22, r24
    1a56:	c7 01       	movw	r24, r14
    1a58:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1a5c:	ab cf       	rjmp	.-170    	; 0x19b4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    1a5e:	51 94       	neg	r5
    1a60:	41 94       	neg	r4
    1a62:	51 08       	sbc	r5, r1
    1a64:	81 01       	movw	r16, r2
    1a66:	15 95       	asr	r17
    1a68:	07 95       	ror	r16
    1a6a:	8f ef       	ldi	r24, 0xFF	; 255
    1a6c:	e2 16       	cp	r14, r18
    1a6e:	f3 06       	cpc	r15, r19
    1a70:	0c f0       	brlt	.+2      	; 0x1a74 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18c>
    1a72:	92 cf       	rjmp	.-220    	; 0x1998 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    1a74:	ea cf       	rjmp	.-44     	; 0x1a4a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    1a76:	51 94       	neg	r5
    1a78:	41 94       	neg	r4
    1a7a:	51 08       	sbc	r5, r1
    1a7c:	81 01       	movw	r16, r2
    1a7e:	15 95       	asr	r17
    1a80:	07 95       	ror	r16
    1a82:	81 e0       	ldi	r24, 0x01	; 1
    1a84:	2e 15       	cp	r18, r14
    1a86:	3f 05       	cpc	r19, r15
    1a88:	0c f4       	brge	.+2      	; 0x1a8c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x1a4>
    1a8a:	7f cf       	rjmp	.-258    	; 0x198a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    1a8c:	e0 cf       	rjmp	.-64     	; 0x1a4e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>

00001a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>:
    1a8e:	df 92       	push	r13
    1a90:	ef 92       	push	r14
    1a92:	ff 92       	push	r15
    1a94:	0f 93       	push	r16
    1a96:	1f 93       	push	r17
    1a98:	cf 93       	push	r28
    1a9a:	df 93       	push	r29
    1a9c:	7c 01       	movw	r14, r24
    1a9e:	d2 2e       	mov	r13, r18
    1aa0:	eb 01       	movw	r28, r22
    1aa2:	77 ff       	sbrs	r23, 7
    1aa4:	02 c0       	rjmp	.+4      	; 0x1aaa <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x1c>
    1aa6:	d0 e0       	ldi	r29, 0x00	; 0
    1aa8:	c0 e0       	ldi	r28, 0x00	; 0
    1aaa:	8b 01       	movw	r16, r22
    1aac:	04 0f       	add	r16, r20
    1aae:	11 1d       	adc	r17, r1
    1ab0:	01 34       	cpi	r16, 0x41	; 65
    1ab2:	11 05       	cpc	r17, r1
    1ab4:	14 f0       	brlt	.+4      	; 0x1aba <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x2c>
    1ab6:	00 e4       	ldi	r16, 0x40	; 64
    1ab8:	10 e0       	ldi	r17, 0x00	; 0
    1aba:	c0 17       	cp	r28, r16
    1abc:	d1 07       	cpc	r29, r17
    1abe:	6c f4       	brge	.+26     	; 0x1ada <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x4c>
    1ac0:	80 e8       	ldi	r24, 0x80	; 128
    1ac2:	e8 16       	cp	r14, r24
    1ac4:	f1 04       	cpc	r15, r1
    1ac6:	28 f4       	brcc	.+10     	; 0x1ad2 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x44>
    1ac8:	4d 2d       	mov	r20, r13
    1aca:	be 01       	movw	r22, r28
    1acc:	c7 01       	movw	r24, r14
    1ace:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1ad2:	21 96       	adiw	r28, 0x01	; 1
    1ad4:	c0 17       	cp	r28, r16
    1ad6:	d1 07       	cpc	r29, r17
    1ad8:	99 f7       	brne	.-26     	; 0x1ac0 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x32>
    1ada:	df 91       	pop	r29
    1adc:	cf 91       	pop	r28
    1ade:	1f 91       	pop	r17
    1ae0:	0f 91       	pop	r16
    1ae2:	ff 90       	pop	r15
    1ae4:	ef 90       	pop	r14
    1ae6:	df 90       	pop	r13
    1ae8:	08 95       	ret

00001aea <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>:
    1aea:	2f 92       	push	r2
    1aec:	3f 92       	push	r3
    1aee:	4f 92       	push	r4
    1af0:	5f 92       	push	r5
    1af2:	6f 92       	push	r6
    1af4:	7f 92       	push	r7
    1af6:	8f 92       	push	r8
    1af8:	9f 92       	push	r9
    1afa:	af 92       	push	r10
    1afc:	bf 92       	push	r11
    1afe:	cf 92       	push	r12
    1b00:	df 92       	push	r13
    1b02:	ef 92       	push	r14
    1b04:	ff 92       	push	r15
    1b06:	0f 93       	push	r16
    1b08:	1f 93       	push	r17
    1b0a:	cf 93       	push	r28
    1b0c:	df 93       	push	r29
    1b0e:	00 d0       	rcall	.+0      	; 0x1b10 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x26>
    1b10:	1f 92       	push	r1
    1b12:	cd b7       	in	r28, 0x3d	; 61
    1b14:	de b7       	in	r29, 0x3e	; 62
    1b16:	e4 2f       	mov	r30, r20
    1b18:	f0 e0       	ldi	r31, 0x00	; 0
    1b1a:	fb 83       	std	Y+3, r31	; 0x03
    1b1c:	ea 83       	std	Y+2, r30	; 0x02
    1b1e:	41 e0       	ldi	r20, 0x01	; 1
    1b20:	50 e0       	ldi	r21, 0x00	; 0
    1b22:	6a 01       	movw	r12, r20
    1b24:	ce 1a       	sub	r12, r30
    1b26:	df 0a       	sbc	r13, r31
    1b28:	4f 01       	movw	r8, r30
    1b2a:	91 94       	neg	r9
    1b2c:	81 94       	neg	r8
    1b2e:	91 08       	sbc	r9, r1
    1b30:	88 0c       	add	r8, r8
    1b32:	99 1c       	adc	r9, r9
    1b34:	ef 2b       	or	r30, r31
    1b36:	09 f4       	brne	.+2      	; 0x1b3a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x50>
    1b38:	6b c0       	rjmp	.+214    	; 0x1c10 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1b3a:	30 2e       	mov	r3, r16
    1b3c:	3b 01       	movw	r6, r22
    1b3e:	2c 01       	movw	r4, r24
    1b40:	f2 2f       	mov	r31, r18
    1b42:	f1 70       	andi	r31, 0x01	; 1
    1b44:	2f 2e       	mov	r2, r31
    1b46:	22 70       	andi	r18, 0x02	; 2
    1b48:	f2 2e       	mov	r15, r18
    1b4a:	b1 2c       	mov	r11, r1
    1b4c:	a1 2c       	mov	r10, r1
    1b4e:	01 e0       	ldi	r16, 0x01	; 1
    1b50:	10 e0       	ldi	r17, 0x00	; 0
    1b52:	43 0d       	add	r20, r3
    1b54:	49 83       	std	Y+1, r20	; 0x01
    1b56:	08 c0       	rjmp	.+16     	; 0x1b68 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1b58:	f1 10       	cpse	r15, r1
    1b5a:	38 c0       	rjmp	.+112    	; 0x1bcc <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0xe2>
    1b5c:	8a 81       	ldd	r24, Y+2	; 0x02
    1b5e:	9b 81       	ldd	r25, Y+3	; 0x03
    1b60:	a8 16       	cp	r10, r24
    1b62:	b9 06       	cpc	r11, r25
    1b64:	0c f0       	brlt	.+2      	; 0x1b68 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1b66:	54 c0       	rjmp	.+168    	; 0x1c10 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1b68:	d7 fc       	sbrc	r13, 7
    1b6a:	0a c0       	rjmp	.+20     	; 0x1b80 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x96>
    1b6c:	ea 81       	ldd	r30, Y+2	; 0x02
    1b6e:	fb 81       	ldd	r31, Y+3	; 0x03
    1b70:	31 97       	sbiw	r30, 0x01	; 1
    1b72:	fb 83       	std	Y+3, r31	; 0x03
    1b74:	ea 83       	std	Y+2, r30	; 0x02
    1b76:	f2 e0       	ldi	r31, 0x02	; 2
    1b78:	8f 0e       	add	r8, r31
    1b7a:	91 1c       	adc	r9, r1
    1b7c:	c8 0c       	add	r12, r8
    1b7e:	d9 1c       	adc	r13, r9
    1b80:	4f ef       	ldi	r20, 0xFF	; 255
    1b82:	a4 1a       	sub	r10, r20
    1b84:	b4 0a       	sbc	r11, r20
    1b86:	0e 5f       	subi	r16, 0xFE	; 254
    1b88:	1f 4f       	sbci	r17, 0xFF	; 255
    1b8a:	c0 0e       	add	r12, r16
    1b8c:	d1 1e       	adc	r13, r17
    1b8e:	22 20       	and	r2, r2
    1b90:	19 f3       	breq	.-58     	; 0x1b58 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x6e>
    1b92:	4a 81       	ldd	r20, Y+2	; 0x02
    1b94:	44 0f       	add	r20, r20
    1b96:	59 81       	ldd	r21, Y+1	; 0x01
    1b98:	45 0f       	add	r20, r21
    1b9a:	2e 2d       	mov	r18, r14
    1b9c:	b3 01       	movw	r22, r6
    1b9e:	8a 81       	ldd	r24, Y+2	; 0x02
    1ba0:	9b 81       	ldd	r25, Y+3	; 0x03
    1ba2:	68 1b       	sub	r22, r24
    1ba4:	79 0b       	sbc	r23, r25
    1ba6:	c2 01       	movw	r24, r4
    1ba8:	8a 0d       	add	r24, r10
    1baa:	9b 1d       	adc	r25, r11
    1bac:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1bb0:	2e 2d       	mov	r18, r14
    1bb2:	43 2d       	mov	r20, r3
    1bb4:	40 0f       	add	r20, r16
    1bb6:	b3 01       	movw	r22, r6
    1bb8:	6a 19       	sub	r22, r10
    1bba:	7b 09       	sbc	r23, r11
    1bbc:	8a 81       	ldd	r24, Y+2	; 0x02
    1bbe:	9b 81       	ldd	r25, Y+3	; 0x03
    1bc0:	84 0d       	add	r24, r4
    1bc2:	95 1d       	adc	r25, r5
    1bc4:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1bc8:	ff 20       	and	r15, r15
    1bca:	41 f2       	breq	.-112    	; 0x1b5c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x72>
    1bcc:	4a 81       	ldd	r20, Y+2	; 0x02
    1bce:	44 0f       	add	r20, r20
    1bd0:	99 81       	ldd	r25, Y+1	; 0x01
    1bd2:	49 0f       	add	r20, r25
    1bd4:	2e 2d       	mov	r18, r14
    1bd6:	b3 01       	movw	r22, r6
    1bd8:	ea 81       	ldd	r30, Y+2	; 0x02
    1bda:	fb 81       	ldd	r31, Y+3	; 0x03
    1bdc:	6e 1b       	sub	r22, r30
    1bde:	7f 0b       	sbc	r23, r31
    1be0:	c2 01       	movw	r24, r4
    1be2:	8a 19       	sub	r24, r10
    1be4:	9b 09       	sbc	r25, r11
    1be6:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1bea:	2e 2d       	mov	r18, r14
    1bec:	43 2d       	mov	r20, r3
    1bee:	40 0f       	add	r20, r16
    1bf0:	b3 01       	movw	r22, r6
    1bf2:	6a 19       	sub	r22, r10
    1bf4:	7b 09       	sbc	r23, r11
    1bf6:	c2 01       	movw	r24, r4
    1bf8:	ea 81       	ldd	r30, Y+2	; 0x02
    1bfa:	fb 81       	ldd	r31, Y+3	; 0x03
    1bfc:	8e 1b       	sub	r24, r30
    1bfe:	9f 0b       	sbc	r25, r31
    1c00:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1c04:	8a 81       	ldd	r24, Y+2	; 0x02
    1c06:	9b 81       	ldd	r25, Y+3	; 0x03
    1c08:	a8 16       	cp	r10, r24
    1c0a:	b9 06       	cpc	r11, r25
    1c0c:	0c f4       	brge	.+2      	; 0x1c10 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1c0e:	ac cf       	rjmp	.-168    	; 0x1b68 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1c10:	0f 90       	pop	r0
    1c12:	0f 90       	pop	r0
    1c14:	0f 90       	pop	r0
    1c16:	df 91       	pop	r29
    1c18:	cf 91       	pop	r28
    1c1a:	1f 91       	pop	r17
    1c1c:	0f 91       	pop	r16
    1c1e:	ff 90       	pop	r15
    1c20:	ef 90       	pop	r14
    1c22:	df 90       	pop	r13
    1c24:	cf 90       	pop	r12
    1c26:	bf 90       	pop	r11
    1c28:	af 90       	pop	r10
    1c2a:	9f 90       	pop	r9
    1c2c:	8f 90       	pop	r8
    1c2e:	7f 90       	pop	r7
    1c30:	6f 90       	pop	r6
    1c32:	5f 90       	pop	r5
    1c34:	4f 90       	pop	r4
    1c36:	3f 90       	pop	r3
    1c38:	2f 90       	pop	r2
    1c3a:	08 95       	ret

00001c3c <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
    1c3c:	af 92       	push	r10
    1c3e:	bf 92       	push	r11
    1c40:	cf 92       	push	r12
    1c42:	df 92       	push	r13
    1c44:	ef 92       	push	r14
    1c46:	0f 93       	push	r16
    1c48:	1f 93       	push	r17
    1c4a:	cf 93       	push	r28
    1c4c:	6c 01       	movw	r12, r24
    1c4e:	5b 01       	movw	r10, r22
    1c50:	c4 2f       	mov	r28, r20
    1c52:	e2 2e       	mov	r14, r18
    1c54:	44 0f       	add	r20, r20
    1c56:	4f 5f       	subi	r20, 0xFF	; 255
    1c58:	6c 1b       	sub	r22, r28
    1c5a:	71 09       	sbc	r23, r1
    1c5c:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1c60:	10 e0       	ldi	r17, 0x00	; 0
    1c62:	00 e0       	ldi	r16, 0x00	; 0
    1c64:	23 e0       	ldi	r18, 0x03	; 3
    1c66:	4c 2f       	mov	r20, r28
    1c68:	b5 01       	movw	r22, r10
    1c6a:	c6 01       	movw	r24, r12
    1c6c:	0e 94 75 0d 	call	0x1aea	; 0x1aea <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    1c70:	cf 91       	pop	r28
    1c72:	1f 91       	pop	r17
    1c74:	0f 91       	pop	r16
    1c76:	ef 90       	pop	r14
    1c78:	df 90       	pop	r13
    1c7a:	cf 90       	pop	r12
    1c7c:	bf 90       	pop	r11
    1c7e:	af 90       	pop	r10
    1c80:	08 95       	ret

00001c82 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
    1c82:	cf 92       	push	r12
    1c84:	df 92       	push	r13
    1c86:	ff 92       	push	r15
    1c88:	0f 93       	push	r16
    1c8a:	1f 93       	push	r17
    1c8c:	cf 93       	push	r28
    1c8e:	df 93       	push	r29
    1c90:	6c 01       	movw	r12, r24
    1c92:	eb 01       	movw	r28, r22
    1c94:	14 2f       	mov	r17, r20
    1c96:	f2 2e       	mov	r15, r18
    1c98:	60 34       	cpi	r22, 0x40	; 64
    1c9a:	71 05       	cpc	r23, r1
    1c9c:	18 f1       	brcs	.+70     	; 0x1ce4 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x62>
    1c9e:	be 01       	movw	r22, r28
    1ca0:	6f 0d       	add	r22, r15
    1ca2:	71 1d       	adc	r23, r1
    1ca4:	61 50       	subi	r22, 0x01	; 1
    1ca6:	71 09       	sbc	r23, r1
    1ca8:	60 34       	cpi	r22, 0x40	; 64
    1caa:	71 05       	cpc	r23, r1
    1cac:	28 f4       	brcc	.+10     	; 0x1cb8 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    1cae:	20 2f       	mov	r18, r16
    1cb0:	41 2f       	mov	r20, r17
    1cb2:	c6 01       	movw	r24, r12
    1cb4:	0e 94 37 0a 	call	0x146e	; 0x146e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1cb8:	20 2f       	mov	r18, r16
    1cba:	4f 2d       	mov	r20, r15
    1cbc:	be 01       	movw	r22, r28
    1cbe:	c6 01       	movw	r24, r12
    1cc0:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1cc4:	c6 01       	movw	r24, r12
    1cc6:	81 0f       	add	r24, r17
    1cc8:	91 1d       	adc	r25, r1
    1cca:	20 2f       	mov	r18, r16
    1ccc:	4f 2d       	mov	r20, r15
    1cce:	be 01       	movw	r22, r28
    1cd0:	01 97       	sbiw	r24, 0x01	; 1
    1cd2:	df 91       	pop	r29
    1cd4:	cf 91       	pop	r28
    1cd6:	1f 91       	pop	r17
    1cd8:	0f 91       	pop	r16
    1cda:	ff 90       	pop	r15
    1cdc:	df 90       	pop	r13
    1cde:	cf 90       	pop	r12
    1ce0:	0c 94 47 0d 	jmp	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1ce4:	20 2f       	mov	r18, r16
    1ce6:	0e 94 37 0a 	call	0x146e	; 0x146e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1cea:	d9 cf       	rjmp	.-78     	; 0x1c9e <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x1c>

00001cec <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>:
    1cec:	60 34       	cpi	r22, 0x40	; 64
    1cee:	71 05       	cpc	r23, r1
    1cf0:	10 f4       	brcc	.+4      	; 0x1cf6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)+0xa>
    1cf2:	0c 94 37 0a 	jmp	0x146e	; 0x146e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1cf6:	08 95       	ret

00001cf8 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
    1cf8:	cf 92       	push	r12
    1cfa:	df 92       	push	r13
    1cfc:	ef 92       	push	r14
    1cfe:	ff 92       	push	r15
    1d00:	0f 93       	push	r16
    1d02:	1f 93       	push	r17
    1d04:	cf 93       	push	r28
    1d06:	df 93       	push	r29
    1d08:	ec 01       	movw	r28, r24
    1d0a:	6b 01       	movw	r12, r22
    1d0c:	12 2f       	mov	r17, r18
    1d0e:	7c 01       	movw	r14, r24
    1d10:	e4 0e       	add	r14, r20
    1d12:	f1 1c       	adc	r15, r1
    1d14:	8e 15       	cp	r24, r14
    1d16:	9f 05       	cpc	r25, r15
    1d18:	54 f4       	brge	.+20     	; 0x1d2e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    1d1a:	20 2f       	mov	r18, r16
    1d1c:	41 2f       	mov	r20, r17
    1d1e:	b6 01       	movw	r22, r12
    1d20:	ce 01       	movw	r24, r28
    1d22:	0e 94 47 0d 	call	0x1a8e	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1d26:	21 96       	adiw	r28, 0x01	; 1
    1d28:	ce 15       	cp	r28, r14
    1d2a:	df 05       	cpc	r29, r15
    1d2c:	b1 f7       	brne	.-20     	; 0x1d1a <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x22>
    1d2e:	df 91       	pop	r29
    1d30:	cf 91       	pop	r28
    1d32:	1f 91       	pop	r17
    1d34:	0f 91       	pop	r16
    1d36:	ff 90       	pop	r15
    1d38:	ef 90       	pop	r14
    1d3a:	df 90       	pop	r13
    1d3c:	cf 90       	pop	r12
    1d3e:	08 95       	ret

00001d40 <Arduboy2Base::fillScreen(unsigned char)>:
    1d40:	ea e3       	ldi	r30, 0x3A	; 58
    1d42:	f1 e0       	ldi	r31, 0x01	; 1
    1d44:	81 11       	cpse	r24, r1
    1d46:	8f ef       	ldi	r24, 0xFF	; 255
    1d48:	00 24       	eor	r0, r0
    1d4a:	81 93       	st	Z+, r24
    1d4c:	81 93       	st	Z+, r24
    1d4e:	81 93       	st	Z+, r24
    1d50:	81 93       	st	Z+, r24
    1d52:	03 94       	inc	r0
    1d54:	d1 f7       	brne	.-12     	; 0x1d4a <Arduboy2Base::fillScreen(unsigned char)+0xa>
    1d56:	08 95       	ret

00001d58 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    1d58:	2f 92       	push	r2
    1d5a:	3f 92       	push	r3
    1d5c:	4f 92       	push	r4
    1d5e:	5f 92       	push	r5
    1d60:	6f 92       	push	r6
    1d62:	7f 92       	push	r7
    1d64:	8f 92       	push	r8
    1d66:	9f 92       	push	r9
    1d68:	af 92       	push	r10
    1d6a:	bf 92       	push	r11
    1d6c:	cf 92       	push	r12
    1d6e:	df 92       	push	r13
    1d70:	ef 92       	push	r14
    1d72:	ff 92       	push	r15
    1d74:	0f 93       	push	r16
    1d76:	1f 93       	push	r17
    1d78:	cf 93       	push	r28
    1d7a:	df 93       	push	r29
    1d7c:	9e 2c       	mov	r9, r14
    1d7e:	30 e0       	ldi	r19, 0x00	; 0
    1d80:	f9 01       	movw	r30, r18
    1d82:	e8 0f       	add	r30, r24
    1d84:	f9 1f       	adc	r31, r25
    1d86:	1e 16       	cp	r1, r30
    1d88:	1f 06       	cpc	r1, r31
    1d8a:	0c f0       	brlt	.+2      	; 0x1d8e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x36>
    1d8c:	c0 c0       	rjmp	.+384    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d8e:	80 38       	cpi	r24, 0x80	; 128
    1d90:	91 05       	cpc	r25, r1
    1d92:	0c f0       	brlt	.+2      	; 0x1d96 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e>
    1d94:	bc c0       	rjmp	.+376    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d96:	fb 01       	movw	r30, r22
    1d98:	e0 0f       	add	r30, r16
    1d9a:	f1 1d       	adc	r31, r1
    1d9c:	1e 16       	cp	r1, r30
    1d9e:	1f 06       	cpc	r1, r31
    1da0:	0c f0       	brlt	.+2      	; 0x1da4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4c>
    1da2:	b5 c0       	rjmp	.+362    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1da4:	60 34       	cpi	r22, 0x40	; 64
    1da6:	71 05       	cpc	r23, r1
    1da8:	0c f0       	brlt	.+2      	; 0x1dac <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x54>
    1daa:	b1 c0       	rjmp	.+354    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1dac:	7b 01       	movw	r14, r22
    1dae:	77 ff       	sbrs	r23, 7
    1db0:	04 c0       	rjmp	.+8      	; 0x1dba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x62>
    1db2:	ee 24       	eor	r14, r14
    1db4:	ff 24       	eor	r15, r15
    1db6:	e6 1a       	sub	r14, r22
    1db8:	f7 0a       	sbc	r15, r23
    1dba:	e7 e0       	ldi	r30, 0x07	; 7
    1dbc:	ee 22       	and	r14, r30
    1dbe:	ff 24       	eor	r15, r15
    1dc0:	db 01       	movw	r26, r22
    1dc2:	77 fd       	sbrc	r23, 7
    1dc4:	17 96       	adiw	r26, 0x07	; 7
    1dc6:	b5 95       	asr	r27
    1dc8:	a7 95       	ror	r26
    1dca:	b5 95       	asr	r27
    1dcc:	a7 95       	ror	r26
    1dce:	b5 95       	asr	r27
    1dd0:	a7 95       	ror	r26
    1dd2:	77 ff       	sbrs	r23, 7
    1dd4:	07 c0       	rjmp	.+14     	; 0x1de4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x8c>
    1dd6:	11 97       	sbiw	r26, 0x01	; 1
    1dd8:	68 e0       	ldi	r22, 0x08	; 8
    1dda:	70 e0       	ldi	r23, 0x00	; 0
    1ddc:	fb 01       	movw	r30, r22
    1dde:	ee 19       	sub	r30, r14
    1de0:	ff 09       	sbc	r31, r15
    1de2:	7f 01       	movw	r14, r30
    1de4:	60 2e       	mov	r6, r16
    1de6:	66 94       	lsr	r6
    1de8:	66 94       	lsr	r6
    1dea:	66 94       	lsr	r6
    1dec:	71 2c       	mov	r7, r1
    1dee:	07 70       	andi	r16, 0x07	; 7
    1df0:	09 f4       	brne	.+2      	; 0x1df4 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9c>
    1df2:	ce c0       	rjmp	.+412    	; 0x1f90 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    1df4:	ff ef       	ldi	r31, 0xFF	; 255
    1df6:	6f 1a       	sub	r6, r31
    1df8:	7f 0a       	sbc	r7, r31
    1dfa:	8d 01       	movw	r16, r26
    1dfc:	0f 5f       	subi	r16, 0xFF	; 255
    1dfe:	1f 4f       	sbci	r17, 0xFF	; 255
    1e00:	16 95       	lsr	r17
    1e02:	10 2f       	mov	r17, r16
    1e04:	00 27       	eor	r16, r16
    1e06:	17 95       	ror	r17
    1e08:	07 95       	ror	r16
    1e0a:	08 0f       	add	r16, r24
    1e0c:	19 1f       	adc	r17, r25
    1e0e:	06 5c       	subi	r16, 0xC6	; 198
    1e10:	1e 4f       	sbci	r17, 0xFE	; 254
    1e12:	ba 01       	movw	r22, r20
    1e14:	ad 01       	movw	r20, r26
    1e16:	41 50       	subi	r20, 0x01	; 1
    1e18:	51 09       	sbc	r21, r1
    1e1a:	64 0e       	add	r6, r20
    1e1c:	75 1e       	adc	r7, r21
    1e1e:	40 e8       	ldi	r20, 0x80	; 128
    1e20:	50 e0       	ldi	r21, 0x00	; 0
    1e22:	5a 01       	movw	r10, r20
    1e24:	a8 1a       	sub	r10, r24
    1e26:	b9 0a       	sbc	r11, r25
    1e28:	48 e0       	ldi	r20, 0x08	; 8
    1e2a:	50 e0       	ldi	r21, 0x00	; 0
    1e2c:	2a 01       	movw	r4, r20
    1e2e:	4e 18       	sub	r4, r14
    1e30:	5f 08       	sbc	r5, r15
    1e32:	af 3f       	cpi	r26, 0xFF	; 255
    1e34:	4f ef       	ldi	r20, 0xFF	; 255
    1e36:	b4 07       	cpc	r27, r20
    1e38:	0c f4       	brge	.+2      	; 0x1e3c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe4>
    1e3a:	5d c0       	rjmp	.+186    	; 0x1ef6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e3c:	21 15       	cp	r18, r1
    1e3e:	31 05       	cpc	r19, r1
    1e40:	09 f4       	brne	.+2      	; 0x1e44 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xec>
    1e42:	59 c0       	rjmp	.+178    	; 0x1ef6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e44:	e8 01       	movw	r28, r16
    1e46:	c0 58       	subi	r28, 0x80	; 128
    1e48:	d1 09       	sbc	r29, r1
    1e4a:	50 e0       	ldi	r21, 0x00	; 0
    1e4c:	40 e0       	ldi	r20, 0x00	; 0
    1e4e:	26 c0       	rjmp	.+76     	; 0x1e9c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x144>
    1e50:	88 80       	ld	r8, Y
    1e52:	1a 01       	movw	r2, r20
    1e54:	26 0e       	add	r2, r22
    1e56:	37 1e       	adc	r3, r23
    1e58:	f1 e0       	ldi	r31, 0x01	; 1
    1e5a:	9f 16       	cp	r9, r31
    1e5c:	09 f4       	brne	.+2      	; 0x1e60 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x108>
    1e5e:	6a c0       	rjmp	.+212    	; 0x1f34 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1dc>
    1e60:	f1 01       	movw	r30, r2
    1e62:	91 10       	cpse	r9, r1
    1e64:	71 c0       	rjmp	.+226    	; 0x1f48 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f0>
    1e66:	c4 90       	lpm	r12, Z
    1e68:	d1 2c       	mov	r13, r1
    1e6a:	0e 2c       	mov	r0, r14
    1e6c:	02 c0       	rjmp	.+4      	; 0x1e72 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x11a>
    1e6e:	cc 0c       	add	r12, r12
    1e70:	dd 1c       	adc	r13, r13
    1e72:	0a 94       	dec	r0
    1e74:	e2 f7       	brpl	.-8      	; 0x1e6e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x116>
    1e76:	c0 94       	com	r12
    1e78:	d0 94       	com	r13
    1e7a:	c8 20       	and	r12, r8
    1e7c:	c8 82       	st	Y, r12
    1e7e:	e1 14       	cp	r14, r1
    1e80:	f1 04       	cpc	r15, r1
    1e82:	19 f0       	breq	.+6      	; 0x1e8a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1e84:	a7 30       	cpi	r26, 0x07	; 7
    1e86:	b1 05       	cpc	r27, r1
    1e88:	b9 f4       	brne	.+46     	; 0x1eb8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x160>
    1e8a:	4f 5f       	subi	r20, 0xFF	; 255
    1e8c:	5f 4f       	sbci	r21, 0xFF	; 255
    1e8e:	24 17       	cp	r18, r20
    1e90:	35 07       	cpc	r19, r21
    1e92:	89 f1       	breq	.+98     	; 0x1ef6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e94:	21 96       	adiw	r28, 0x01	; 1
    1e96:	4a 15       	cp	r20, r10
    1e98:	5b 05       	cpc	r21, r11
    1e9a:	69 f1       	breq	.+90     	; 0x1ef6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e9c:	fa 01       	movw	r30, r20
    1e9e:	e8 0f       	add	r30, r24
    1ea0:	f9 1f       	adc	r31, r25
    1ea2:	f7 fd       	sbrc	r31, 7
    1ea4:	f2 cf       	rjmp	.-28     	; 0x1e8a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1ea6:	af 3f       	cpi	r26, 0xFF	; 255
    1ea8:	ba 07       	cpc	r27, r26
    1eaa:	91 f6       	brne	.-92     	; 0x1e50 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xf8>
    1eac:	e1 14       	cp	r14, r1
    1eae:	f1 04       	cpc	r15, r1
    1eb0:	61 f3       	breq	.-40     	; 0x1e8a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1eb2:	1a 01       	movw	r2, r20
    1eb4:	26 0e       	add	r2, r22
    1eb6:	37 1e       	adc	r3, r23
    1eb8:	68 01       	movw	r12, r16
    1eba:	c4 0e       	add	r12, r20
    1ebc:	d5 1e       	adc	r13, r21
    1ebe:	f6 01       	movw	r30, r12
    1ec0:	80 80       	ld	r8, Z
    1ec2:	f1 e0       	ldi	r31, 0x01	; 1
    1ec4:	9f 16       	cp	r9, r31
    1ec6:	09 f4       	brne	.+2      	; 0x1eca <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x172>
    1ec8:	48 c0       	rjmp	.+144    	; 0x1f5a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x202>
    1eca:	f1 01       	movw	r30, r2
    1ecc:	91 10       	cpse	r9, r1
    1ece:	53 c0       	rjmp	.+166    	; 0x1f76 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    1ed0:	24 90       	lpm	r2, Z
    1ed2:	e2 2d       	mov	r30, r2
    1ed4:	f0 e0       	ldi	r31, 0x00	; 0
    1ed6:	04 2c       	mov	r0, r4
    1ed8:	02 c0       	rjmp	.+4      	; 0x1ede <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x186>
    1eda:	f5 95       	asr	r31
    1edc:	e7 95       	ror	r30
    1ede:	0a 94       	dec	r0
    1ee0:	e2 f7       	brpl	.-8      	; 0x1eda <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x182>
    1ee2:	e0 95       	com	r30
    1ee4:	f0 95       	com	r31
    1ee6:	8e 22       	and	r8, r30
    1ee8:	f6 01       	movw	r30, r12
    1eea:	80 82       	st	Z, r8
    1eec:	4f 5f       	subi	r20, 0xFF	; 255
    1eee:	5f 4f       	sbci	r21, 0xFF	; 255
    1ef0:	24 17       	cp	r18, r20
    1ef2:	35 07       	cpc	r19, r21
    1ef4:	79 f6       	brne	.-98     	; 0x1e94 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13c>
    1ef6:	a6 15       	cp	r26, r6
    1ef8:	b7 05       	cpc	r27, r7
    1efa:	49 f0       	breq	.+18     	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1efc:	11 96       	adiw	r26, 0x01	; 1
    1efe:	00 58       	subi	r16, 0x80	; 128
    1f00:	1f 4f       	sbci	r17, 0xFF	; 255
    1f02:	62 0f       	add	r22, r18
    1f04:	73 1f       	adc	r23, r19
    1f06:	a8 30       	cpi	r26, 0x08	; 8
    1f08:	b1 05       	cpc	r27, r1
    1f0a:	09 f0       	breq	.+2      	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1f0c:	92 cf       	rjmp	.-220    	; 0x1e32 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xda>
    1f0e:	df 91       	pop	r29
    1f10:	cf 91       	pop	r28
    1f12:	1f 91       	pop	r17
    1f14:	0f 91       	pop	r16
    1f16:	ff 90       	pop	r15
    1f18:	ef 90       	pop	r14
    1f1a:	df 90       	pop	r13
    1f1c:	cf 90       	pop	r12
    1f1e:	bf 90       	pop	r11
    1f20:	af 90       	pop	r10
    1f22:	9f 90       	pop	r9
    1f24:	8f 90       	pop	r8
    1f26:	7f 90       	pop	r7
    1f28:	6f 90       	pop	r6
    1f2a:	5f 90       	pop	r5
    1f2c:	4f 90       	pop	r4
    1f2e:	3f 90       	pop	r3
    1f30:	2f 90       	pop	r2
    1f32:	08 95       	ret
    1f34:	f1 01       	movw	r30, r2
    1f36:	c4 90       	lpm	r12, Z
    1f38:	0e 2c       	mov	r0, r14
    1f3a:	01 c0       	rjmp	.+2      	; 0x1f3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e6>
    1f3c:	cc 0c       	add	r12, r12
    1f3e:	0a 94       	dec	r0
    1f40:	ea f7       	brpl	.-6      	; 0x1f3c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e4>
    1f42:	c8 28       	or	r12, r8
    1f44:	c8 82       	st	Y, r12
    1f46:	9b cf       	rjmp	.-202    	; 0x1e7e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    1f48:	c4 90       	lpm	r12, Z
    1f4a:	0e 2c       	mov	r0, r14
    1f4c:	01 c0       	rjmp	.+2      	; 0x1f50 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f8>
    1f4e:	cc 0c       	add	r12, r12
    1f50:	0a 94       	dec	r0
    1f52:	ea f7       	brpl	.-6      	; 0x1f4e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    1f54:	c8 24       	eor	r12, r8
    1f56:	c8 82       	st	Y, r12
    1f58:	92 cf       	rjmp	.-220    	; 0x1e7e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    1f5a:	f1 01       	movw	r30, r2
    1f5c:	24 90       	lpm	r2, Z
    1f5e:	e2 2d       	mov	r30, r2
    1f60:	f0 e0       	ldi	r31, 0x00	; 0
    1f62:	04 2c       	mov	r0, r4
    1f64:	02 c0       	rjmp	.+4      	; 0x1f6a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x212>
    1f66:	f5 95       	asr	r31
    1f68:	e7 95       	ror	r30
    1f6a:	0a 94       	dec	r0
    1f6c:	e2 f7       	brpl	.-8      	; 0x1f66 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20e>
    1f6e:	8e 2a       	or	r8, r30
    1f70:	f6 01       	movw	r30, r12
    1f72:	80 82       	st	Z, r8
    1f74:	8a cf       	rjmp	.-236    	; 0x1e8a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1f76:	24 90       	lpm	r2, Z
    1f78:	e2 2d       	mov	r30, r2
    1f7a:	f0 e0       	ldi	r31, 0x00	; 0
    1f7c:	04 2c       	mov	r0, r4
    1f7e:	02 c0       	rjmp	.+4      	; 0x1f84 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22c>
    1f80:	f5 95       	asr	r31
    1f82:	e7 95       	ror	r30
    1f84:	0a 94       	dec	r0
    1f86:	e2 f7       	brpl	.-8      	; 0x1f80 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x228>
    1f88:	8e 26       	eor	r8, r30
    1f8a:	f6 01       	movw	r30, r12
    1f8c:	80 82       	st	Z, r8
    1f8e:	7d cf       	rjmp	.-262    	; 0x1e8a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1f90:	61 14       	cp	r6, r1
    1f92:	71 04       	cpc	r7, r1
    1f94:	09 f0       	breq	.+2      	; 0x1f98 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x240>
    1f96:	31 cf       	rjmp	.-414    	; 0x1dfa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa2>
    1f98:	ba cf       	rjmp	.-140    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>

00001f9a <Arduboy2Base::display()>:
    1f9a:	60 e0       	ldi	r22, 0x00	; 0
    1f9c:	8a e3       	ldi	r24, 0x3A	; 58
    1f9e:	91 e0       	ldi	r25, 0x01	; 1
    1fa0:	0c 94 e1 11 	jmp	0x23c2	; 0x23c2 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00001fa4 <Arduboy2Base::display(bool)>:
    1fa4:	68 2f       	mov	r22, r24
    1fa6:	8a e3       	ldi	r24, 0x3A	; 58
    1fa8:	91 e0       	ldi	r25, 0x01	; 1
    1faa:	0c 94 e1 11 	jmp	0x23c2	; 0x23c2 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00001fae <Arduboy2Base::getBuffer()>:
    1fae:	8a e3       	ldi	r24, 0x3A	; 58
    1fb0:	91 e0       	ldi	r25, 0x01	; 1
    1fb2:	08 95       	ret

00001fb4 <Arduboy2Base::pressed(unsigned char)>:
    1fb4:	cf 93       	push	r28
    1fb6:	c8 2f       	mov	r28, r24
    1fb8:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
    1fbc:	98 2f       	mov	r25, r24
    1fbe:	9c 23       	and	r25, r28
    1fc0:	81 e0       	ldi	r24, 0x01	; 1
    1fc2:	9c 13       	cpse	r25, r28
    1fc4:	80 e0       	ldi	r24, 0x00	; 0
    1fc6:	cf 91       	pop	r28
    1fc8:	08 95       	ret

00001fca <Arduboy2Base::anyPressed(unsigned char)>:
    1fca:	cf 93       	push	r28
    1fcc:	c8 2f       	mov	r28, r24
    1fce:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
    1fd2:	c8 23       	and	r28, r24
    1fd4:	81 e0       	ldi	r24, 0x01	; 1
    1fd6:	09 f4       	brne	.+2      	; 0x1fda <Arduboy2Base::anyPressed(unsigned char)+0x10>
    1fd8:	80 e0       	ldi	r24, 0x00	; 0
    1fda:	cf 91       	pop	r28
    1fdc:	08 95       	ret

00001fde <Arduboy2Base::notPressed(unsigned char)>:
    1fde:	cf 93       	push	r28
    1fe0:	c8 2f       	mov	r28, r24
    1fe2:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
    1fe6:	c8 23       	and	r28, r24
    1fe8:	81 e0       	ldi	r24, 0x01	; 1
    1fea:	09 f0       	breq	.+2      	; 0x1fee <Arduboy2Base::notPressed(unsigned char)+0x10>
    1fec:	80 e0       	ldi	r24, 0x00	; 0
    1fee:	cf 91       	pop	r28
    1ff0:	08 95       	ret

00001ff2 <Arduboy2Base::pollButtons()>:
    1ff2:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    1ff6:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <Arduboy2Base::previousButtonState>
    1ffa:	0e 94 ef 11 	call	0x23de	; 0x23de <Arduboy2Core::buttonsState()>
    1ffe:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <Arduboy2Base::currentButtonState>
    2002:	08 95       	ret

00002004 <Arduboy2Base::justPressed(unsigned char)>:
    2004:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    2008:	98 23       	and	r25, r24
    200a:	31 f4       	brne	.+12     	; 0x2018 <Arduboy2Base::justPressed(unsigned char)+0x14>
    200c:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2010:	98 23       	and	r25, r24
    2012:	81 e0       	ldi	r24, 0x01	; 1
    2014:	09 f0       	breq	.+2      	; 0x2018 <Arduboy2Base::justPressed(unsigned char)+0x14>
    2016:	08 95       	ret
    2018:	80 e0       	ldi	r24, 0x00	; 0
    201a:	08 95       	ret

0000201c <Arduboy2Base::justReleased(unsigned char)>:
    201c:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    2020:	98 23       	and	r25, r24
    2022:	31 f0       	breq	.+12     	; 0x2030 <Arduboy2Base::justReleased(unsigned char)+0x14>
    2024:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2028:	98 23       	and	r25, r24
    202a:	81 e0       	ldi	r24, 0x01	; 1
    202c:	09 f4       	brne	.+2      	; 0x2030 <Arduboy2Base::justReleased(unsigned char)+0x14>
    202e:	08 95       	ret
    2030:	80 e0       	ldi	r24, 0x00	; 0
    2032:	08 95       	ret

00002034 <Arduboy2Base::collide(Rect, Rect)>:
    2034:	ef 92       	push	r14
    2036:	ff 92       	push	r15
    2038:	0f 93       	push	r16
    203a:	1f 93       	push	r17
    203c:	cf 93       	push	r28
    203e:	df 93       	push	r29
    2040:	cd b7       	in	r28, 0x3d	; 61
    2042:	de b7       	in	r29, 0x3e	; 62
    2044:	2c 97       	sbiw	r28, 0x0c	; 12
    2046:	0f b6       	in	r0, 0x3f	; 63
    2048:	f8 94       	cli
    204a:	de bf       	out	0x3e, r29	; 62
    204c:	0f be       	out	0x3f, r0	; 63
    204e:	cd bf       	out	0x3d, r28	; 61
    2050:	49 83       	std	Y+1, r20	; 0x01
    2052:	5a 83       	std	Y+2, r21	; 0x02
    2054:	6b 83       	std	Y+3, r22	; 0x03
    2056:	7c 83       	std	Y+4, r23	; 0x04
    2058:	9e 83       	std	Y+6, r25	; 0x06
    205a:	ef 82       	std	Y+7, r14	; 0x07
    205c:	f8 86       	std	Y+8, r15	; 0x08
    205e:	09 87       	std	Y+9, r16	; 0x09
    2060:	1a 87       	std	Y+10, r17	; 0x0a
    2062:	2b 87       	std	Y+11, r18	; 0x0b
    2064:	3c 87       	std	Y+12, r19	; 0x0c
    2066:	29 81       	ldd	r18, Y+1	; 0x01
    2068:	3a 81       	ldd	r19, Y+2	; 0x02
    206a:	4f 81       	ldd	r20, Y+7	; 0x07
    206c:	58 85       	ldd	r21, Y+8	; 0x08
    206e:	82 0f       	add	r24, r18
    2070:	93 2f       	mov	r25, r19
    2072:	91 1d       	adc	r25, r1
    2074:	48 17       	cp	r20, r24
    2076:	59 07       	cpc	r21, r25
    2078:	34 f4       	brge	.+12     	; 0x2086 <Arduboy2Base::collide(Rect, Rect)+0x52>
    207a:	8b 85       	ldd	r24, Y+11	; 0x0b
    207c:	48 0f       	add	r20, r24
    207e:	51 1d       	adc	r21, r1
    2080:	24 17       	cp	r18, r20
    2082:	35 07       	cpc	r19, r21
    2084:	74 f0       	brlt	.+28     	; 0x20a2 <Arduboy2Base::collide(Rect, Rect)+0x6e>
    2086:	80 e0       	ldi	r24, 0x00	; 0
    2088:	2c 96       	adiw	r28, 0x0c	; 12
    208a:	0f b6       	in	r0, 0x3f	; 63
    208c:	f8 94       	cli
    208e:	de bf       	out	0x3e, r29	; 62
    2090:	0f be       	out	0x3f, r0	; 63
    2092:	cd bf       	out	0x3d, r28	; 61
    2094:	df 91       	pop	r29
    2096:	cf 91       	pop	r28
    2098:	1f 91       	pop	r17
    209a:	0f 91       	pop	r16
    209c:	ff 90       	pop	r15
    209e:	ef 90       	pop	r14
    20a0:	08 95       	ret
    20a2:	2b 81       	ldd	r18, Y+3	; 0x03
    20a4:	3c 81       	ldd	r19, Y+4	; 0x04
    20a6:	49 85       	ldd	r20, Y+9	; 0x09
    20a8:	5a 85       	ldd	r21, Y+10	; 0x0a
    20aa:	8e 81       	ldd	r24, Y+6	; 0x06
    20ac:	82 0f       	add	r24, r18
    20ae:	93 2f       	mov	r25, r19
    20b0:	91 1d       	adc	r25, r1
    20b2:	48 17       	cp	r20, r24
    20b4:	59 07       	cpc	r21, r25
    20b6:	3c f7       	brge	.-50     	; 0x2086 <Arduboy2Base::collide(Rect, Rect)+0x52>
    20b8:	8c 85       	ldd	r24, Y+12	; 0x0c
    20ba:	48 0f       	add	r20, r24
    20bc:	51 1d       	adc	r21, r1
    20be:	81 e0       	ldi	r24, 0x01	; 1
    20c0:	24 17       	cp	r18, r20
    20c2:	35 07       	cpc	r19, r21
    20c4:	0c f3       	brlt	.-62     	; 0x2088 <Arduboy2Base::collide(Rect, Rect)+0x54>
    20c6:	df cf       	rjmp	.-66     	; 0x2086 <Arduboy2Base::collide(Rect, Rect)+0x52>

000020c8 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    20c8:	2f 92       	push	r2
    20ca:	3f 92       	push	r3
    20cc:	4f 92       	push	r4
    20ce:	5f 92       	push	r5
    20d0:	6f 92       	push	r6
    20d2:	7f 92       	push	r7
    20d4:	8f 92       	push	r8
    20d6:	9f 92       	push	r9
    20d8:	af 92       	push	r10
    20da:	bf 92       	push	r11
    20dc:	cf 92       	push	r12
    20de:	df 92       	push	r13
    20e0:	ef 92       	push	r14
    20e2:	ff 92       	push	r15
    20e4:	0f 93       	push	r16
    20e6:	1f 93       	push	r17
    20e8:	cf 93       	push	r28
    20ea:	df 93       	push	r29
    20ec:	cd b7       	in	r28, 0x3d	; 61
    20ee:	de b7       	in	r29, 0x3e	; 62
    20f0:	2d 97       	sbiw	r28, 0x0d	; 13
    20f2:	0f b6       	in	r0, 0x3f	; 63
    20f4:	f8 94       	cli
    20f6:	de bf       	out	0x3e, r29	; 62
    20f8:	0f be       	out	0x3f, r0	; 63
    20fa:	cd bf       	out	0x3d, r28	; 61
    20fc:	79 87       	std	Y+9, r23	; 0x09
    20fe:	68 87       	std	Y+8, r22	; 0x08
    2100:	2c 87       	std	Y+12, r18	; 0x0c
    2102:	09 83       	std	Y+1, r16	; 0x01
    2104:	25 e0       	ldi	r18, 0x05	; 5
    2106:	42 9f       	mul	r20, r18
    2108:	a0 01       	movw	r20, r0
    210a:	11 24       	eor	r1, r1
    210c:	fa 01       	movw	r30, r20
    210e:	e2 57       	subi	r30, 0x72	; 114
    2110:	fe 4f       	sbci	r31, 0xFE	; 254
    2112:	fd 83       	std	Y+5, r31	; 0x05
    2114:	ec 83       	std	Y+4, r30	; 0x04
    2116:	6e 2c       	mov	r6, r14
    2118:	71 2c       	mov	r7, r1
    211a:	1c 01       	movw	r2, r24
    211c:	8f ef       	ldi	r24, 0xFF	; 255
    211e:	8e 0d       	add	r24, r14
    2120:	28 2f       	mov	r18, r24
    2122:	30 e0       	ldi	r19, 0x00	; 0
    2124:	3f 83       	std	Y+7, r19	; 0x07
    2126:	2e 83       	std	Y+6, r18	; 0x06
    2128:	41 01       	movw	r8, r2
    212a:	3f ef       	ldi	r19, 0xFF	; 255
    212c:	83 1a       	sub	r8, r19
    212e:	93 0a       	sbc	r9, r19
    2130:	8e 81       	ldd	r24, Y+6	; 0x06
    2132:	9f 81       	ldd	r25, Y+7	; 0x07
    2134:	88 0e       	add	r8, r24
    2136:	99 1e       	adc	r9, r25
    2138:	1b 82       	std	Y+3, r1	; 0x03
    213a:	fb 01       	movw	r30, r22
    213c:	31 96       	adiw	r30, 0x01	; 1
    213e:	fb 87       	std	Y+11, r31	; 0x0b
    2140:	ea 87       	std	Y+10, r30	; 0x0a
    2142:	ea 82       	std	Y+2, r14	; 0x02
    2144:	ec 84       	ldd	r14, Y+12	; 0x0c
    2146:	fb 81       	ldd	r31, Y+3	; 0x03
    2148:	f1 2c       	mov	r15, r1
    214a:	f5 30       	cpi	r31, 0x05	; 5
    214c:	41 f0       	breq	.+16     	; 0x215e <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x96>
    214e:	8c 81       	ldd	r24, Y+4	; 0x04
    2150:	9d 81       	ldd	r25, Y+5	; 0x05
    2152:	01 96       	adiw	r24, 0x01	; 1
    2154:	ec 81       	ldd	r30, Y+4	; 0x04
    2156:	fd 81       	ldd	r31, Y+5	; 0x05
    2158:	f4 90       	lpm	r15, Z
    215a:	9d 83       	std	Y+5, r25	; 0x05
    215c:	8c 83       	std	Y+4, r24	; 0x04
    215e:	c8 84       	ldd	r12, Y+8	; 0x08
    2160:	d9 84       	ldd	r13, Y+9	; 0x09
    2162:	aa 84       	ldd	r10, Y+10	; 0x0a
    2164:	bb 84       	ldd	r11, Y+11	; 0x0b
    2166:	2e 81       	ldd	r18, Y+6	; 0x06
    2168:	3f 81       	ldd	r19, Y+7	; 0x07
    216a:	a2 0e       	add	r10, r18
    216c:	b3 1e       	adc	r11, r19
    216e:	88 e0       	ldi	r24, 0x08	; 8
    2170:	58 2e       	mov	r5, r24
    2172:	8f 2d       	mov	r24, r15
    2174:	81 70       	andi	r24, 0x01	; 1
    2176:	f0 fc       	sbrc	r15, 0
    2178:	03 c0       	rjmp	.+6      	; 0x2180 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xb8>
    217a:	39 81       	ldd	r19, Y+1	; 0x01
    217c:	3e 15       	cp	r19, r14
    217e:	f9 f0       	breq	.+62     	; 0x21be <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    2180:	9a 81       	ldd	r25, Y+2	; 0x02
    2182:	99 23       	and	r25, r25
    2184:	e1 f0       	breq	.+56     	; 0x21be <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    2186:	49 80       	ldd	r4, Y+1	; 0x01
    2188:	81 11       	cpse	r24, r1
    218a:	4e 2c       	mov	r4, r14
    218c:	81 01       	movw	r16, r2
    218e:	dd 86       	std	Y+13, r13	; 0x0d
    2190:	cc 86       	std	Y+12, r12	; 0x0c
    2192:	00 38       	cpi	r16, 0x80	; 128
    2194:	11 05       	cpc	r17, r1
    2196:	28 f4       	brcc	.+10     	; 0x21a2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>
    2198:	ec 85       	ldd	r30, Y+12	; 0x0c
    219a:	fd 85       	ldd	r31, Y+13	; 0x0d
    219c:	e0 34       	cpi	r30, 0x40	; 64
    219e:	f1 05       	cpc	r31, r1
    21a0:	c8 f1       	brcs	.+114    	; 0x2214 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x14c>
    21a2:	2c 85       	ldd	r18, Y+12	; 0x0c
    21a4:	3d 85       	ldd	r19, Y+13	; 0x0d
    21a6:	2f 5f       	subi	r18, 0xFF	; 255
    21a8:	3f 4f       	sbci	r19, 0xFF	; 255
    21aa:	3d 87       	std	Y+13, r19	; 0x0d
    21ac:	2c 87       	std	Y+12, r18	; 0x0c
    21ae:	2a 15       	cp	r18, r10
    21b0:	3b 05       	cpc	r19, r11
    21b2:	79 f7       	brne	.-34     	; 0x2192 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xca>
    21b4:	0f 5f       	subi	r16, 0xFF	; 255
    21b6:	1f 4f       	sbci	r17, 0xFF	; 255
    21b8:	80 16       	cp	r8, r16
    21ba:	91 06       	cpc	r9, r17
    21bc:	41 f7       	brne	.-48     	; 0x218e <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xc6>
    21be:	f6 94       	lsr	r15
    21c0:	5a 94       	dec	r5
    21c2:	a6 0c       	add	r10, r6
    21c4:	b7 1c       	adc	r11, r7
    21c6:	c6 0c       	add	r12, r6
    21c8:	d7 1c       	adc	r13, r7
    21ca:	51 10       	cpse	r5, r1
    21cc:	d2 cf       	rjmp	.-92     	; 0x2172 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xaa>
    21ce:	3b 81       	ldd	r19, Y+3	; 0x03
    21d0:	3f 5f       	subi	r19, 0xFF	; 255
    21d2:	3b 83       	std	Y+3, r19	; 0x03
    21d4:	86 0c       	add	r8, r6
    21d6:	97 1c       	adc	r9, r7
    21d8:	26 0c       	add	r2, r6
    21da:	37 1c       	adc	r3, r7
    21dc:	36 30       	cpi	r19, 0x06	; 6
    21de:	09 f0       	breq	.+2      	; 0x21e2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x11a>
    21e0:	b2 cf       	rjmp	.-156    	; 0x2146 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x7e>
    21e2:	2d 96       	adiw	r28, 0x0d	; 13
    21e4:	0f b6       	in	r0, 0x3f	; 63
    21e6:	f8 94       	cli
    21e8:	de bf       	out	0x3e, r29	; 62
    21ea:	0f be       	out	0x3f, r0	; 63
    21ec:	cd bf       	out	0x3d, r28	; 61
    21ee:	df 91       	pop	r29
    21f0:	cf 91       	pop	r28
    21f2:	1f 91       	pop	r17
    21f4:	0f 91       	pop	r16
    21f6:	ff 90       	pop	r15
    21f8:	ef 90       	pop	r14
    21fa:	df 90       	pop	r13
    21fc:	cf 90       	pop	r12
    21fe:	bf 90       	pop	r11
    2200:	af 90       	pop	r10
    2202:	9f 90       	pop	r9
    2204:	8f 90       	pop	r8
    2206:	7f 90       	pop	r7
    2208:	6f 90       	pop	r6
    220a:	5f 90       	pop	r5
    220c:	4f 90       	pop	r4
    220e:	3f 90       	pop	r3
    2210:	2f 90       	pop	r2
    2212:	08 95       	ret
    2214:	44 2d       	mov	r20, r4
    2216:	bf 01       	movw	r22, r30
    2218:	c8 01       	movw	r24, r16
    221a:	0e 94 1e 0a 	call	0x143c	; 0x143c <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    221e:	c1 cf       	rjmp	.-126    	; 0x21a2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>

00002220 <Arduboy2::write(unsigned char)>:
    2220:	ef 92       	push	r14
    2222:	0f 93       	push	r16
    2224:	1f 93       	push	r17
    2226:	6d 30       	cpi	r22, 0x0D	; 13
    2228:	09 f4       	brne	.+2      	; 0x222c <Arduboy2::write(unsigned char)+0xc>
    222a:	64 c0       	rjmp	.+200    	; 0x22f4 <Arduboy2::write(unsigned char)+0xd4>
    222c:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    2230:	6a 30       	cpi	r22, 0x0A	; 10
    2232:	09 f4       	brne	.+2      	; 0x2236 <Arduboy2::write(unsigned char)+0x16>
    2234:	44 c0       	rjmp	.+136    	; 0x22be <Arduboy2::write(unsigned char)+0x9e>
    2236:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    223a:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    223e:	c9 01       	movw	r24, r18
    2240:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    2244:	44 23       	and	r20, r20
    2246:	d9 f0       	breq	.+54     	; 0x227e <Arduboy2::write(unsigned char)+0x5e>
    2248:	8e 2d       	mov	r24, r14
    224a:	90 e0       	ldi	r25, 0x00	; 0
    224c:	1e 2d       	mov	r17, r14
    224e:	7b ef       	ldi	r23, 0xFB	; 251
    2250:	71 03       	mulsu	r23, r17
    2252:	a0 01       	movw	r20, r0
    2254:	11 24       	eor	r1, r1
    2256:	40 58       	subi	r20, 0x80	; 128
    2258:	5f 4f       	sbci	r21, 0xFF	; 255
    225a:	42 17       	cp	r20, r18
    225c:	53 07       	cpc	r21, r19
    225e:	ac f1       	brlt	.+106    	; 0x22ca <Arduboy2::write(unsigned char)+0xaa>
    2260:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2264:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    2268:	6a 30       	cpi	r22, 0x0A	; 10
    226a:	49 f4       	brne	.+18     	; 0x227e <Arduboy2::write(unsigned char)+0x5e>
    226c:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    2270:	88 23       	and	r24, r24
    2272:	f9 f0       	breq	.+62     	; 0x22b2 <Arduboy2::write(unsigned char)+0x92>
    2274:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2278:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    227c:	c9 01       	movw	r24, r18
    227e:	46 2f       	mov	r20, r22
    2280:	60 91 34 01 	lds	r22, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    2284:	70 91 35 01 	lds	r23, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    2288:	00 91 33 01 	lds	r16, 0x0133	; 0x800133 <Arduboy2::textBackground>
    228c:	20 91 08 01 	lds	r18, 0x0108	; 0x800108 <Arduboy2::textColor>
    2290:	0e 94 64 10 	call	0x20c8	; 0x20c8 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    2294:	20 91 07 01 	lds	r18, 0x0107	; 0x800107 <Arduboy2::textSize>
    2298:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    229c:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    22a0:	16 e0       	ldi	r17, 0x06	; 6
    22a2:	21 9f       	mul	r18, r17
    22a4:	80 0d       	add	r24, r0
    22a6:	91 1d       	adc	r25, r1
    22a8:	11 24       	eor	r1, r1
    22aa:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    22ae:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    22b2:	81 e0       	ldi	r24, 0x01	; 1
    22b4:	90 e0       	ldi	r25, 0x00	; 0
    22b6:	1f 91       	pop	r17
    22b8:	0f 91       	pop	r16
    22ba:	ef 90       	pop	r14
    22bc:	08 95       	ret
    22be:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    22c2:	81 11       	cpse	r24, r1
    22c4:	1e c0       	rjmp	.+60     	; 0x2302 <Arduboy2::write(unsigned char)+0xe2>
    22c6:	8e 2d       	mov	r24, r14
    22c8:	90 e0       	ldi	r25, 0x00	; 0
    22ca:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    22ce:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    22d2:	88 0f       	add	r24, r24
    22d4:	99 1f       	adc	r25, r25
    22d6:	88 0f       	add	r24, r24
    22d8:	99 1f       	adc	r25, r25
    22da:	88 0f       	add	r24, r24
    22dc:	99 1f       	adc	r25, r25
    22de:	20 91 34 01 	lds	r18, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    22e2:	30 91 35 01 	lds	r19, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    22e6:	82 0f       	add	r24, r18
    22e8:	93 1f       	adc	r25, r19
    22ea:	90 93 35 01 	sts	0x0135, r25	; 0x800135 <Arduboy2::cursor_y+0x1>
    22ee:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <Arduboy2::cursor_y>
    22f2:	b6 cf       	rjmp	.-148    	; 0x2260 <Arduboy2::write(unsigned char)+0x40>
    22f4:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    22f8:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    22fc:	81 11       	cpse	r24, r1
    22fe:	9b cf       	rjmp	.-202    	; 0x2236 <Arduboy2::write(unsigned char)+0x16>
    2300:	d8 cf       	rjmp	.-80     	; 0x22b2 <Arduboy2::write(unsigned char)+0x92>
    2302:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2306:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    230a:	c9 01       	movw	r24, r18
    230c:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    2310:	44 23       	and	r20, r20
    2312:	09 f4       	brne	.+2      	; 0x2316 <Arduboy2::write(unsigned char)+0xf6>
    2314:	b4 cf       	rjmp	.-152    	; 0x227e <Arduboy2::write(unsigned char)+0x5e>
    2316:	8e 2d       	mov	r24, r14
    2318:	90 e0       	ldi	r25, 0x00	; 0
    231a:	7e 2d       	mov	r23, r14
    231c:	1b ef       	ldi	r17, 0xFB	; 251
    231e:	17 03       	mulsu	r17, r23
    2320:	a0 01       	movw	r20, r0
    2322:	11 24       	eor	r1, r1
    2324:	40 58       	subi	r20, 0x80	; 128
    2326:	5f 4f       	sbci	r21, 0xFF	; 255
    2328:	42 17       	cp	r20, r18
    232a:	53 07       	cpc	r21, r19
    232c:	74 f2       	brlt	.-100    	; 0x22ca <Arduboy2::write(unsigned char)+0xaa>
    232e:	a6 cf       	rjmp	.-180    	; 0x227c <Arduboy2::write(unsigned char)+0x5c>

00002330 <Arduboy2::setCursor(int, int)>:
    2330:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    2334:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    2338:	70 93 35 01 	sts	0x0135, r23	; 0x800135 <Arduboy2::cursor_y+0x1>
    233c:	60 93 34 01 	sts	0x0134, r22	; 0x800134 <Arduboy2::cursor_y>
    2340:	08 95       	ret

00002342 <Arduboy2::getCursorX()>:
    2342:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2346:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    234a:	08 95       	ret

0000234c <Arduboy2::getCursorY()>:
    234c:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    2350:	90 91 35 01 	lds	r25, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    2354:	08 95       	ret

00002356 <Arduboy2::setTextSize(unsigned char)>:
    2356:	81 11       	cpse	r24, r1
    2358:	01 c0       	rjmp	.+2      	; 0x235c <Arduboy2::setTextSize(unsigned char)+0x6>
    235a:	81 e0       	ldi	r24, 0x01	; 1
    235c:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <Arduboy2::textSize>
    2360:	08 95       	ret

00002362 <Arduboy2::setTextWrap(bool)>:
    2362:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <Arduboy2::textWrap>
    2366:	08 95       	ret

00002368 <Arduboy2::clear()>:
    2368:	80 e0       	ldi	r24, 0x00	; 0
    236a:	ea e3       	ldi	r30, 0x3A	; 58
    236c:	f1 e0       	ldi	r31, 0x01	; 1
    236e:	81 11       	cpse	r24, r1
    2370:	8f ef       	ldi	r24, 0xFF	; 255
    2372:	00 24       	eor	r0, r0
    2374:	81 93       	st	Z+, r24
    2376:	81 93       	st	Z+, r24
    2378:	81 93       	st	Z+, r24
    237a:	81 93       	st	Z+, r24
    237c:	03 94       	inc	r0
    237e:	d1 f7       	brne	.-12     	; 0x2374 <Arduboy2::clear()+0xc>
    2380:	10 92 35 01 	sts	0x0135, r1	; 0x800135 <Arduboy2::cursor_y+0x1>
    2384:	10 92 34 01 	sts	0x0134, r1	; 0x800134 <Arduboy2::cursor_y>
    2388:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    238c:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    2390:	08 95       	ret

00002392 <Arduboy2Core::bootPins()>:
    2392:	85 b1       	in	r24, 0x05	; 5
    2394:	80 6f       	ori	r24, 0xF0	; 240
    2396:	85 b9       	out	0x05, r24	; 5
    2398:	84 b1       	in	r24, 0x04	; 4
    239a:	87 7e       	andi	r24, 0xE7	; 231
    239c:	84 b9       	out	0x04, r24	; 4
    239e:	84 b1       	in	r24, 0x04	; 4
    23a0:	87 6e       	ori	r24, 0xE7	; 231
    23a2:	84 b9       	out	0x04, r24	; 4
    23a4:	5e 9a       	sbi	0x0b, 6	; 11
    23a6:	5f 98       	cbi	0x0b, 7	; 11
    23a8:	8a b1       	in	r24, 0x0a	; 10
    23aa:	80 6d       	ori	r24, 0xD0	; 208
    23ac:	8a b9       	out	0x0a, r24	; 10
    23ae:	76 9a       	sbi	0x0e, 6	; 14
    23b0:	6e 98       	cbi	0x0d, 6	; 13
    23b2:	81 b3       	in	r24, 0x11	; 17
    23b4:	80 6f       	ori	r24, 0xF0	; 240
    23b6:	81 bb       	out	0x11, r24	; 17
    23b8:	89 98       	cbi	0x11, 1	; 17
    23ba:	80 b3       	in	r24, 0x10	; 16
    23bc:	8d 70       	andi	r24, 0x0D	; 13
    23be:	80 bb       	out	0x10, r24	; 16
    23c0:	08 95       	ret

000023c2 <Arduboy2Core::paintScreen(unsigned char*, bool)>:
    23c2:	dc 01       	movw	r26, r24
    23c4:	e0 e0       	ldi	r30, 0x00	; 0
    23c6:	f8 e0       	ldi	r31, 0x08	; 8
    23c8:	0c 90       	ld	r0, X
    23ca:	0e bc       	out	0x2e, r0	; 46
    23cc:	61 11       	cpse	r22, r1
    23ce:	01 2c       	mov	r0, r1
    23d0:	31 97       	sbiw	r30, 0x01	; 1
    23d2:	e0 fd       	sbrc	r30, 0
    23d4:	fd cf       	rjmp	.-6      	; 0x23d0 <Arduboy2Core::paintScreen(unsigned char*, bool)+0xe>
    23d6:	0d 92       	st	X+, r0
    23d8:	b9 f7       	brne	.-18     	; 0x23c8 <Arduboy2Core::paintScreen(unsigned char*, bool)+0x6>
    23da:	0d b4       	in	r0, 0x2d	; 45
    23dc:	08 95       	ret

000023de <Arduboy2Core::buttonsState()>:
    23de:	8f b1       	in	r24, 0x0f	; 15
    23e0:	80 95       	com	r24
    23e2:	80 7f       	andi	r24, 0xF0	; 240
    23e4:	66 9b       	sbis	0x0c, 6	; 12
    23e6:	88 60       	ori	r24, 0x08	; 8
    23e8:	1c 9b       	sbis	0x03, 4	; 3
    23ea:	84 60       	ori	r24, 0x04	; 4
    23ec:	08 95       	ret

000023ee <Arduboy2Core::delayShort(unsigned int)>:
    23ee:	bc 01       	movw	r22, r24
    23f0:	90 e0       	ldi	r25, 0x00	; 0
    23f2:	80 e0       	ldi	r24, 0x00	; 0
    23f4:	0c 94 07 19 	jmp	0x320e	; 0x320e <delay>

000023f8 <Arduboy2Core::bootOLED()>:
    23f8:	85 e0       	ldi	r24, 0x05	; 5
    23fa:	90 e0       	ldi	r25, 0x00	; 0
    23fc:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Core::delayShort(unsigned int)>
    2400:	5f 9a       	sbi	0x0b, 7	; 11
    2402:	85 e0       	ldi	r24, 0x05	; 5
    2404:	90 e0       	ldi	r25, 0x00	; 0
    2406:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Core::delayShort(unsigned int)>
    240a:	5e 98       	cbi	0x0b, 6	; 11
    240c:	5c 98       	cbi	0x0b, 4	; 11
    240e:	e1 e8       	ldi	r30, 0x81	; 129
    2410:	f1 e0       	ldi	r31, 0x01	; 1
    2412:	84 91       	lpm	r24, Z
    2414:	8e bd       	out	0x2e, r24	; 46
    2416:	00 00       	nop
    2418:	0d b4       	in	r0, 0x2d	; 45
    241a:	07 fe       	sbrs	r0, 7
    241c:	fd cf       	rjmp	.-6      	; 0x2418 <Arduboy2Core::bootOLED()+0x20>
    241e:	31 96       	adiw	r30, 0x01	; 1
    2420:	81 e0       	ldi	r24, 0x01	; 1
    2422:	ee 38       	cpi	r30, 0x8E	; 142
    2424:	f8 07       	cpc	r31, r24
    2426:	a9 f7       	brne	.-22     	; 0x2412 <Arduboy2Core::bootOLED()+0x1a>
    2428:	5c 9a       	sbi	0x0b, 4	; 11
    242a:	08 95       	ret

0000242c <Arduboy2Core::boot()>:
    242c:	81 ec       	ldi	r24, 0xC1	; 193
    242e:	80 93 7c 00 	sts	0x007C, r24	; 0x80007c <__TEXT_REGION_LENGTH__+0x7f807c>
    2432:	0e 94 c9 11 	call	0x2392	; 0x2392 <Arduboy2Core::bootPins()>
    2436:	80 e5       	ldi	r24, 0x50	; 80
    2438:	8c bd       	out	0x2c, r24	; 44
    243a:	81 e0       	ldi	r24, 0x01	; 1
    243c:	8d bd       	out	0x2d, r24	; 45
    243e:	0e 94 fc 11 	call	0x23f8	; 0x23f8 <Arduboy2Core::bootOLED()>
    2442:	81 e8       	ldi	r24, 0x81	; 129
    2444:	80 93 64 00 	sts	0x0064, r24	; 0x800064 <__TEXT_REGION_LENGTH__+0x7f8064>
    2448:	e5 e6       	ldi	r30, 0x65	; 101
    244a:	f0 e0       	ldi	r31, 0x00	; 0
    244c:	80 81       	ld	r24, Z
    244e:	81 60       	ori	r24, 0x01	; 1
    2450:	80 83       	st	Z, r24
    2452:	08 95       	ret

00002454 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2454:	2f 92       	push	r2
    2456:	3f 92       	push	r3
    2458:	4f 92       	push	r4
    245a:	5f 92       	push	r5
    245c:	6f 92       	push	r6
    245e:	7f 92       	push	r7
    2460:	8f 92       	push	r8
    2462:	9f 92       	push	r9
    2464:	af 92       	push	r10
    2466:	bf 92       	push	r11
    2468:	cf 92       	push	r12
    246a:	df 92       	push	r13
    246c:	ef 92       	push	r14
    246e:	ff 92       	push	r15
    2470:	0f 93       	push	r16
    2472:	1f 93       	push	r17
    2474:	cf 93       	push	r28
    2476:	df 93       	push	r29
    2478:	00 d0       	rcall	.+0      	; 0x247a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26>
    247a:	00 d0       	rcall	.+0      	; 0x247c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28>
    247c:	00 d0       	rcall	.+0      	; 0x247e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a>
    247e:	cd b7       	in	r28, 0x3d	; 61
    2480:	de b7       	in	r29, 0x3e	; 62
    2482:	80 2e       	mov	r8, r16
    2484:	91 2c       	mov	r9, r1
    2486:	f4 01       	movw	r30, r8
    2488:	e8 0f       	add	r30, r24
    248a:	f9 1f       	adc	r31, r25
    248c:	1e 16       	cp	r1, r30
    248e:	1f 06       	cpc	r1, r31
    2490:	0c f0       	brlt	.+2      	; 0x2494 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x40>
    2492:	c7 c0       	rjmp	.+398    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2494:	80 38       	cpi	r24, 0x80	; 128
    2496:	91 05       	cpc	r25, r1
    2498:	0c f0       	brlt	.+2      	; 0x249c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x48>
    249a:	c3 c0       	rjmp	.+390    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    249c:	db 01       	movw	r26, r22
    249e:	ae 0d       	add	r26, r14
    24a0:	b1 1d       	adc	r27, r1
    24a2:	1a 16       	cp	r1, r26
    24a4:	1b 06       	cpc	r1, r27
    24a6:	0c f0       	brlt	.+2      	; 0x24aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x56>
    24a8:	bc c0       	rjmp	.+376    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    24aa:	60 34       	cpi	r22, 0x40	; 64
    24ac:	71 05       	cpc	r23, r1
    24ae:	0c f0       	brlt	.+2      	; 0x24b2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x5e>
    24b0:	b8 c0       	rjmp	.+368    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    24b2:	41 15       	cp	r20, r1
    24b4:	51 05       	cpc	r21, r1
    24b6:	09 f4       	brne	.+2      	; 0x24ba <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x66>
    24b8:	b4 c0       	rjmp	.+360    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    24ba:	16 2f       	mov	r17, r22
    24bc:	17 70       	andi	r17, 0x07	; 7
    24be:	61 2e       	mov	r6, r17
    24c0:	db 01       	movw	r26, r22
    24c2:	77 fd       	sbrc	r23, 7
    24c4:	17 96       	adiw	r26, 0x07	; 7
    24c6:	b5 95       	asr	r27
    24c8:	a7 95       	ror	r26
    24ca:	b5 95       	asr	r27
    24cc:	a7 95       	ror	r26
    24ce:	b5 95       	asr	r27
    24d0:	a7 95       	ror	r26
    24d2:	7a 2e       	mov	r7, r26
    24d4:	77 fd       	sbrc	r23, 7
    24d6:	29 c1       	rjmp	.+594    	; 0x272a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d6>
    24d8:	60 e0       	ldi	r22, 0x00	; 0
    24da:	b0 e0       	ldi	r27, 0x00	; 0
    24dc:	a0 e0       	ldi	r26, 0x00	; 0
    24de:	97 ff       	sbrs	r25, 7
    24e0:	05 c0       	rjmp	.+10     	; 0x24ec <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x98>
    24e2:	aa 27       	eor	r26, r26
    24e4:	bb 27       	eor	r27, r27
    24e6:	a8 1b       	sub	r26, r24
    24e8:	b9 0b       	sbc	r27, r25
    24ea:	6a 2f       	mov	r22, r26
    24ec:	50 2e       	mov	r5, r16
    24ee:	56 1a       	sub	r5, r22
    24f0:	e0 38       	cpi	r30, 0x80	; 128
    24f2:	f1 05       	cpc	r31, r1
    24f4:	0c f0       	brlt	.+2      	; 0x24f8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    24f6:	b4 c0       	rjmp	.+360    	; 0x2660 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20c>
    24f8:	e7 2d       	mov	r30, r7
    24fa:	07 2c       	mov	r0, r7
    24fc:	00 0c       	add	r0, r0
    24fe:	ff 0b       	sbc	r31, r31
    2500:	f7 2c       	mov	r15, r7
    2502:	6f ef       	ldi	r22, 0xFF	; 255
    2504:	76 16       	cp	r7, r22
    2506:	0c f4       	brge	.+2      	; 0x250a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb6>
    2508:	01 c1       	rjmp	.+514    	; 0x270c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2b8>
    250a:	ba 83       	std	Y+2, r27	; 0x02
    250c:	a9 83       	std	Y+1, r26	; 0x01
    250e:	bf 01       	movw	r22, r30
    2510:	10 e0       	ldi	r17, 0x00	; 0
    2512:	44 24       	eor	r4, r4
    2514:	43 94       	inc	r4
    2516:	0e 2d       	mov	r16, r14
    2518:	07 70       	andi	r16, 0x07	; 7
    251a:	09 f4       	brne	.+2      	; 0x251e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    251c:	9f c0       	rjmp	.+318    	; 0x265c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x208>
    251e:	e6 94       	lsr	r14
    2520:	e6 94       	lsr	r14
    2522:	e6 94       	lsr	r14
    2524:	e4 0c       	add	r14, r4
    2526:	ee 0d       	add	r30, r14
    2528:	f1 1d       	adc	r31, r1
    252a:	39 97       	sbiw	r30, 0x09	; 9
    252c:	0c f0       	brlt	.+2      	; 0x2530 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    252e:	92 c0       	rjmp	.+292    	; 0x2654 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x200>
    2530:	4e 2c       	mov	r4, r14
    2532:	41 1a       	sub	r4, r17
    2534:	76 95       	lsr	r23
    2536:	76 2f       	mov	r23, r22
    2538:	66 27       	eor	r22, r22
    253a:	77 95       	ror	r23
    253c:	67 95       	ror	r22
    253e:	86 0f       	add	r24, r22
    2540:	97 1f       	adc	r25, r23
    2542:	8a 0f       	add	r24, r26
    2544:	9b 1f       	adc	r25, r27
    2546:	09 81       	ldd	r16, Y+1	; 0x01
    2548:	1a 81       	ldd	r17, Y+2	; 0x02
    254a:	40 0f       	add	r20, r16
    254c:	51 1f       	adc	r21, r17
    254e:	a6 2d       	mov	r26, r6
    2550:	06 2c       	mov	r0, r6
    2552:	00 0c       	add	r0, r0
    2554:	bb 0b       	sbc	r27, r27
    2556:	13 e0       	ldi	r17, 0x03	; 3
    2558:	c1 16       	cp	r12, r17
    255a:	09 f4       	brne	.+2      	; 0x255e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10a>
    255c:	b0 c1       	rjmp	.+864    	; 0x28be <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x46a>
    255e:	1c 15       	cp	r17, r12
    2560:	08 f4       	brcc	.+2      	; 0x2564 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x110>
    2562:	83 c0       	rjmp	.+262    	; 0x266a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2564:	61 e0       	ldi	r22, 0x01	; 1
    2566:	c6 16       	cp	r12, r22
    2568:	09 f4       	brne	.+2      	; 0x256c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x118>
    256a:	2d c1       	rjmp	.+602    	; 0x27c6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x372>
    256c:	72 e0       	ldi	r23, 0x02	; 2
    256e:	c7 12       	cpse	r12, r23
    2570:	58 c0       	rjmp	.+176    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2572:	0f ef       	ldi	r16, 0xFF	; 255
    2574:	10 e0       	ldi	r17, 0x00	; 0
    2576:	06 2c       	mov	r0, r6
    2578:	02 c0       	rjmp	.+4      	; 0x257e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x12a>
    257a:	00 0f       	add	r16, r16
    257c:	11 1f       	adc	r17, r17
    257e:	0a 94       	dec	r0
    2580:	e2 f7       	brpl	.-8      	; 0x257a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2582:	00 95       	com	r16
    2584:	10 95       	com	r17
    2586:	44 20       	and	r4, r4
    2588:	09 f4       	brne	.+2      	; 0x258c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x138>
    258a:	4b c0       	rjmp	.+150    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    258c:	b1 2e       	mov	r11, r17
    258e:	25 2d       	mov	r18, r5
    2590:	30 e0       	ldi	r19, 0x00	; 0
    2592:	82 1a       	sub	r8, r18
    2594:	93 0a       	sbc	r9, r19
    2596:	60 e8       	ldi	r22, 0x80	; 128
    2598:	70 e0       	ldi	r23, 0x00	; 0
    259a:	6b 01       	movw	r12, r22
    259c:	c2 1a       	sub	r12, r18
    259e:	d3 0a       	sbc	r13, r19
    25a0:	47 0c       	add	r4, r7
    25a2:	ee 24       	eor	r14, r14
    25a4:	ea 94       	dec	r14
    25a6:	e5 0c       	add	r14, r5
    25a8:	f1 2c       	mov	r15, r1
    25aa:	2f ef       	ldi	r18, 0xFF	; 255
    25ac:	e2 1a       	sub	r14, r18
    25ae:	f2 0a       	sbc	r15, r18
    25b0:	55 20       	and	r5, r5
    25b2:	81 f1       	breq	.+96     	; 0x2614 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c0>
    25b4:	bc 01       	movw	r22, r24
    25b6:	66 5c       	subi	r22, 0xC6	; 198
    25b8:	7e 4f       	sbci	r23, 0xFE	; 254
    25ba:	1b 01       	movw	r2, r22
    25bc:	ba 01       	movw	r22, r20
    25be:	6e 0d       	add	r22, r14
    25c0:	7f 1d       	adc	r23, r15
    25c2:	fa 01       	movw	r30, r20
    25c4:	24 91       	lpm	r18, Z
    25c6:	30 e0       	ldi	r19, 0x00	; 0
    25c8:	0a 2e       	mov	r0, r26
    25ca:	02 c0       	rjmp	.+4      	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x17c>
    25cc:	22 0f       	add	r18, r18
    25ce:	33 1f       	adc	r19, r19
    25d0:	0a 94       	dec	r0
    25d2:	e2 f7       	brpl	.-8      	; 0x25cc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x178>
    25d4:	77 fc       	sbrc	r7, 7
    25d6:	08 c0       	rjmp	.+16     	; 0x25e8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x194>
    25d8:	f1 01       	movw	r30, r2
    25da:	a0 80       	ld	r10, Z
    25dc:	ea 2d       	mov	r30, r10
    25de:	e0 23       	and	r30, r16
    25e0:	ae 2e       	mov	r10, r30
    25e2:	a2 2a       	or	r10, r18
    25e4:	f1 01       	movw	r30, r2
    25e6:	a0 82       	st	Z, r10
    25e8:	66 20       	and	r6, r6
    25ea:	51 f0       	breq	.+20     	; 0x2600 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    25ec:	f6 e0       	ldi	r31, 0x06	; 6
    25ee:	f7 15       	cp	r31, r7
    25f0:	3c f0       	brlt	.+14     	; 0x2600 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    25f2:	f1 01       	movw	r30, r2
    25f4:	e0 58       	subi	r30, 0x80	; 128
    25f6:	ff 4f       	sbci	r31, 0xFF	; 255
    25f8:	20 81       	ld	r18, Z
    25fa:	2b 21       	and	r18, r11
    25fc:	23 2b       	or	r18, r19
    25fe:	20 83       	st	Z, r18
    2600:	4f 5f       	subi	r20, 0xFF	; 255
    2602:	5f 4f       	sbci	r21, 0xFF	; 255
    2604:	2f ef       	ldi	r18, 0xFF	; 255
    2606:	22 1a       	sub	r2, r18
    2608:	32 0a       	sbc	r3, r18
    260a:	64 17       	cp	r22, r20
    260c:	75 07       	cpc	r23, r21
    260e:	c9 f6       	brne	.-78     	; 0x25c2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x16e>
    2610:	8e 0d       	add	r24, r14
    2612:	9f 1d       	adc	r25, r15
    2614:	73 94       	inc	r7
    2616:	48 0d       	add	r20, r8
    2618:	59 1d       	adc	r21, r9
    261a:	8c 0d       	add	r24, r12
    261c:	9d 1d       	adc	r25, r13
    261e:	74 10       	cpse	r7, r4
    2620:	c7 cf       	rjmp	.-114    	; 0x25b0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x15c>
    2622:	26 96       	adiw	r28, 0x06	; 6
    2624:	0f b6       	in	r0, 0x3f	; 63
    2626:	f8 94       	cli
    2628:	de bf       	out	0x3e, r29	; 62
    262a:	0f be       	out	0x3f, r0	; 63
    262c:	cd bf       	out	0x3d, r28	; 61
    262e:	df 91       	pop	r29
    2630:	cf 91       	pop	r28
    2632:	1f 91       	pop	r17
    2634:	0f 91       	pop	r16
    2636:	ff 90       	pop	r15
    2638:	ef 90       	pop	r14
    263a:	df 90       	pop	r13
    263c:	cf 90       	pop	r12
    263e:	bf 90       	pop	r11
    2640:	af 90       	pop	r10
    2642:	9f 90       	pop	r9
    2644:	8f 90       	pop	r8
    2646:	7f 90       	pop	r7
    2648:	6f 90       	pop	r6
    264a:	5f 90       	pop	r5
    264c:	4f 90       	pop	r4
    264e:	3f 90       	pop	r3
    2650:	2f 90       	pop	r2
    2652:	08 95       	ret
    2654:	f8 e0       	ldi	r31, 0x08	; 8
    2656:	ef 2e       	mov	r14, r31
    2658:	ef 18       	sub	r14, r15
    265a:	6a cf       	rjmp	.-300    	; 0x2530 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    265c:	41 2c       	mov	r4, r1
    265e:	5f cf       	rjmp	.-322    	; 0x251e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    2660:	10 e8       	ldi	r17, 0x80	; 128
    2662:	51 2e       	mov	r5, r17
    2664:	58 1a       	sub	r5, r24
    2666:	56 1a       	sub	r5, r22
    2668:	47 cf       	rjmp	.-370    	; 0x24f8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    266a:	ea ef       	ldi	r30, 0xFA	; 250
    266c:	ce 16       	cp	r12, r30
    266e:	09 f4       	brne	.+2      	; 0x2672 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    2670:	63 c0       	rjmp	.+198    	; 0x2738 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e4>
    2672:	fb ef       	ldi	r31, 0xFB	; 251
    2674:	cf 12       	cpse	r12, r31
    2676:	d5 cf       	rjmp	.-86     	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2678:	44 20       	and	r4, r4
    267a:	99 f2       	breq	.-90     	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    267c:	25 2d       	mov	r18, r5
    267e:	30 e0       	ldi	r19, 0x00	; 0
    2680:	82 1a       	sub	r8, r18
    2682:	93 0a       	sbc	r9, r19
    2684:	60 e8       	ldi	r22, 0x80	; 128
    2686:	70 e0       	ldi	r23, 0x00	; 0
    2688:	7b 01       	movw	r14, r22
    268a:	e2 1a       	sub	r14, r18
    268c:	f3 0a       	sbc	r15, r19
    268e:	47 0c       	add	r4, r7
    2690:	0f ef       	ldi	r16, 0xFF	; 255
    2692:	05 0d       	add	r16, r5
    2694:	10 e0       	ldi	r17, 0x00	; 0
    2696:	0f 5f       	subi	r16, 0xFF	; 255
    2698:	1f 4f       	sbci	r17, 0xFF	; 255
    269a:	55 20       	and	r5, r5
    269c:	79 f1       	breq	.+94     	; 0x26fc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a8>
    269e:	bc 01       	movw	r22, r24
    26a0:	66 5c       	subi	r22, 0xC6	; 198
    26a2:	7e 4f       	sbci	r23, 0xFE	; 254
    26a4:	6b 01       	movw	r12, r22
    26a6:	ba 01       	movw	r22, r20
    26a8:	60 0f       	add	r22, r16
    26aa:	71 1f       	adc	r23, r17
    26ac:	fa 01       	movw	r30, r20
    26ae:	24 91       	lpm	r18, Z
    26b0:	30 e0       	ldi	r19, 0x00	; 0
    26b2:	0a 2e       	mov	r0, r26
    26b4:	02 c0       	rjmp	.+4      	; 0x26ba <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x266>
    26b6:	22 0f       	add	r18, r18
    26b8:	33 1f       	adc	r19, r19
    26ba:	0a 94       	dec	r0
    26bc:	e2 f7       	brpl	.-8      	; 0x26b6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x262>
    26be:	77 fc       	sbrc	r7, 7
    26c0:	07 c0       	rjmp	.+14     	; 0x26d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x27c>
    26c2:	f6 01       	movw	r30, r12
    26c4:	b0 80       	ld	r11, Z
    26c6:	f2 2f       	mov	r31, r18
    26c8:	f0 95       	com	r31
    26ca:	bf 22       	and	r11, r31
    26cc:	f6 01       	movw	r30, r12
    26ce:	b0 82       	st	Z, r11
    26d0:	66 20       	and	r6, r6
    26d2:	51 f0       	breq	.+20     	; 0x26e8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    26d4:	f6 e0       	ldi	r31, 0x06	; 6
    26d6:	f7 15       	cp	r31, r7
    26d8:	3c f0       	brlt	.+14     	; 0x26e8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    26da:	f6 01       	movw	r30, r12
    26dc:	e0 58       	subi	r30, 0x80	; 128
    26de:	ff 4f       	sbci	r31, 0xFF	; 255
    26e0:	30 95       	com	r19
    26e2:	20 81       	ld	r18, Z
    26e4:	23 23       	and	r18, r19
    26e6:	20 83       	st	Z, r18
    26e8:	4f 5f       	subi	r20, 0xFF	; 255
    26ea:	5f 4f       	sbci	r21, 0xFF	; 255
    26ec:	2f ef       	ldi	r18, 0xFF	; 255
    26ee:	c2 1a       	sub	r12, r18
    26f0:	d2 0a       	sbc	r13, r18
    26f2:	46 17       	cp	r20, r22
    26f4:	57 07       	cpc	r21, r23
    26f6:	d1 f6       	brne	.-76     	; 0x26ac <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x258>
    26f8:	80 0f       	add	r24, r16
    26fa:	91 1f       	adc	r25, r17
    26fc:	48 0d       	add	r20, r8
    26fe:	59 1d       	adc	r21, r9
    2700:	8e 0d       	add	r24, r14
    2702:	9f 1d       	adc	r25, r15
    2704:	73 94       	inc	r7
    2706:	47 10       	cpse	r4, r7
    2708:	c8 cf       	rjmp	.-112    	; 0x269a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x246>
    270a:	8b cf       	rjmp	.-234    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    270c:	1e 2f       	mov	r17, r30
    270e:	10 95       	com	r17
    2710:	71 0e       	add	r7, r17
    2712:	67 2d       	mov	r22, r7
    2714:	07 2c       	mov	r0, r7
    2716:	00 0c       	add	r0, r0
    2718:	77 0b       	sbc	r23, r23
    271a:	5d 01       	movw	r10, r26
    271c:	01 9f       	mul	r16, r17
    271e:	a0 0c       	add	r10, r0
    2720:	b1 1c       	adc	r11, r1
    2722:	11 24       	eor	r1, r1
    2724:	ba 82       	std	Y+2, r11	; 0x02
    2726:	a9 82       	std	Y+1, r10	; 0x01
    2728:	f4 ce       	rjmp	.-536    	; 0x2512 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xbe>
    272a:	66 20       	and	r6, r6
    272c:	09 f4       	brne	.+2      	; 0x2730 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2dc>
    272e:	d4 ce       	rjmp	.-600    	; 0x24d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    2730:	77 24       	eor	r7, r7
    2732:	7a 94       	dec	r7
    2734:	7a 0e       	add	r7, r26
    2736:	d0 ce       	rjmp	.-608    	; 0x24d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    2738:	44 20       	and	r4, r4
    273a:	09 f4       	brne	.+2      	; 0x273e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2ea>
    273c:	72 cf       	rjmp	.-284    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    273e:	25 2d       	mov	r18, r5
    2740:	30 e0       	ldi	r19, 0x00	; 0
    2742:	82 1a       	sub	r8, r18
    2744:	93 0a       	sbc	r9, r19
    2746:	60 e8       	ldi	r22, 0x80	; 128
    2748:	70 e0       	ldi	r23, 0x00	; 0
    274a:	7b 01       	movw	r14, r22
    274c:	e2 1a       	sub	r14, r18
    274e:	f3 0a       	sbc	r15, r19
    2750:	47 0c       	add	r4, r7
    2752:	0f ef       	ldi	r16, 0xFF	; 255
    2754:	05 0d       	add	r16, r5
    2756:	10 e0       	ldi	r17, 0x00	; 0
    2758:	0f 5f       	subi	r16, 0xFF	; 255
    275a:	1f 4f       	sbci	r17, 0xFF	; 255
    275c:	55 20       	and	r5, r5
    275e:	59 f1       	breq	.+86     	; 0x27b6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x362>
    2760:	bc 01       	movw	r22, r24
    2762:	66 5c       	subi	r22, 0xC6	; 198
    2764:	7e 4f       	sbci	r23, 0xFE	; 254
    2766:	6b 01       	movw	r12, r22
    2768:	ba 01       	movw	r22, r20
    276a:	60 0f       	add	r22, r16
    276c:	71 1f       	adc	r23, r17
    276e:	fa 01       	movw	r30, r20
    2770:	24 91       	lpm	r18, Z
    2772:	30 e0       	ldi	r19, 0x00	; 0
    2774:	0a 2e       	mov	r0, r26
    2776:	02 c0       	rjmp	.+4      	; 0x277c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x328>
    2778:	22 0f       	add	r18, r18
    277a:	33 1f       	adc	r19, r19
    277c:	0a 94       	dec	r0
    277e:	e2 f7       	brpl	.-8      	; 0x2778 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x324>
    2780:	77 fc       	sbrc	r7, 7
    2782:	04 c0       	rjmp	.+8      	; 0x278c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x338>
    2784:	f6 01       	movw	r30, r12
    2786:	b0 80       	ld	r11, Z
    2788:	b2 2a       	or	r11, r18
    278a:	b0 82       	st	Z, r11
    278c:	66 20       	and	r6, r6
    278e:	49 f0       	breq	.+18     	; 0x27a2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    2790:	f6 e0       	ldi	r31, 0x06	; 6
    2792:	f7 15       	cp	r31, r7
    2794:	34 f0       	brlt	.+12     	; 0x27a2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    2796:	f6 01       	movw	r30, r12
    2798:	e0 58       	subi	r30, 0x80	; 128
    279a:	ff 4f       	sbci	r31, 0xFF	; 255
    279c:	20 81       	ld	r18, Z
    279e:	23 2b       	or	r18, r19
    27a0:	20 83       	st	Z, r18
    27a2:	4f 5f       	subi	r20, 0xFF	; 255
    27a4:	5f 4f       	sbci	r21, 0xFF	; 255
    27a6:	2f ef       	ldi	r18, 0xFF	; 255
    27a8:	c2 1a       	sub	r12, r18
    27aa:	d2 0a       	sbc	r13, r18
    27ac:	64 17       	cp	r22, r20
    27ae:	75 07       	cpc	r23, r21
    27b0:	f1 f6       	brne	.-68     	; 0x276e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x31a>
    27b2:	80 0f       	add	r24, r16
    27b4:	91 1f       	adc	r25, r17
    27b6:	48 0d       	add	r20, r8
    27b8:	59 1d       	adc	r21, r9
    27ba:	8e 0d       	add	r24, r14
    27bc:	9f 1d       	adc	r25, r15
    27be:	73 94       	inc	r7
    27c0:	47 10       	cpse	r4, r7
    27c2:	cc cf       	rjmp	.-104    	; 0x275c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x308>
    27c4:	2e cf       	rjmp	.-420    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    27c6:	69 81       	ldd	r22, Y+1	; 0x01
    27c8:	7a 81       	ldd	r23, Y+2	; 0x02
    27ca:	62 0f       	add	r22, r18
    27cc:	73 1f       	adc	r23, r19
    27ce:	7c 83       	std	Y+4, r23	; 0x04
    27d0:	6b 83       	std	Y+3, r22	; 0x03
    27d2:	44 20       	and	r4, r4
    27d4:	09 f4       	brne	.+2      	; 0x27d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x384>
    27d6:	25 cf       	rjmp	.-438    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    27d8:	65 2d       	mov	r22, r5
    27da:	70 e0       	ldi	r23, 0x00	; 0
    27dc:	86 1a       	sub	r8, r22
    27de:	97 0a       	sbc	r9, r23
    27e0:	e0 e8       	ldi	r30, 0x80	; 128
    27e2:	f0 e0       	ldi	r31, 0x00	; 0
    27e4:	1f 01       	movw	r2, r30
    27e6:	26 1a       	sub	r2, r22
    27e8:	37 0a       	sbc	r3, r23
    27ea:	47 0c       	add	r4, r7
    27ec:	cc 24       	eor	r12, r12
    27ee:	ca 94       	dec	r12
    27f0:	c5 0c       	add	r12, r5
    27f2:	d1 2c       	mov	r13, r1
    27f4:	7f ef       	ldi	r23, 0xFF	; 255
    27f6:	c7 1a       	sub	r12, r23
    27f8:	d7 0a       	sbc	r13, r23
    27fa:	55 20       	and	r5, r5
    27fc:	09 f4       	brne	.+2      	; 0x2800 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ac>
    27fe:	51 c0       	rjmp	.+162    	; 0x28a2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x44e>
    2800:	8c 01       	movw	r16, r24
    2802:	06 5c       	subi	r16, 0xC6	; 198
    2804:	1e 4f       	sbci	r17, 0xFE	; 254
    2806:	1e 83       	std	Y+6, r17	; 0x06
    2808:	0d 83       	std	Y+5, r16	; 0x05
    280a:	7a 01       	movw	r14, r20
    280c:	ec 0c       	add	r14, r12
    280e:	fd 1c       	adc	r15, r13
    2810:	0b 81       	ldd	r16, Y+3	; 0x03
    2812:	1c 81       	ldd	r17, Y+4	; 0x04
    2814:	f8 01       	movw	r30, r16
    2816:	64 91       	lpm	r22, Z
    2818:	70 e0       	ldi	r23, 0x00	; 0
    281a:	0a 2e       	mov	r0, r26
    281c:	02 c0       	rjmp	.+4      	; 0x2822 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ce>
    281e:	66 0f       	add	r22, r22
    2820:	77 1f       	adc	r23, r23
    2822:	0a 94       	dec	r0
    2824:	e2 f7       	brpl	.-8      	; 0x281e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ca>
    2826:	60 95       	com	r22
    2828:	70 95       	com	r23
    282a:	fa 01       	movw	r30, r20
    282c:	24 91       	lpm	r18, Z
    282e:	e2 2f       	mov	r30, r18
    2830:	f0 e0       	ldi	r31, 0x00	; 0
    2832:	5f 01       	movw	r10, r30
    2834:	0a 2e       	mov	r0, r26
    2836:	02 c0       	rjmp	.+4      	; 0x283c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e8>
    2838:	aa 0c       	add	r10, r10
    283a:	bb 1c       	adc	r11, r11
    283c:	0a 94       	dec	r0
    283e:	e2 f7       	brpl	.-8      	; 0x2838 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e4>
    2840:	ba 82       	std	Y+2, r11	; 0x02
    2842:	a9 82       	std	Y+1, r10	; 0x01
    2844:	77 fc       	sbrc	r7, 7
    2846:	06 c0       	rjmp	.+12     	; 0x2854 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x400>
    2848:	ed 81       	ldd	r30, Y+5	; 0x05
    284a:	fe 81       	ldd	r31, Y+6	; 0x06
    284c:	b0 80       	ld	r11, Z
    284e:	b6 22       	and	r11, r22
    2850:	ba 28       	or	r11, r10
    2852:	b0 82       	st	Z, r11
    2854:	66 20       	and	r6, r6
    2856:	79 f0       	breq	.+30     	; 0x2876 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    2858:	f6 e0       	ldi	r31, 0x06	; 6
    285a:	f7 15       	cp	r31, r7
    285c:	64 f0       	brlt	.+24     	; 0x2876 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    285e:	ad 80       	ldd	r10, Y+5	; 0x05
    2860:	be 80       	ldd	r11, Y+6	; 0x06
    2862:	20 e8       	ldi	r18, 0x80	; 128
    2864:	a2 0e       	add	r10, r18
    2866:	b1 1c       	adc	r11, r1
    2868:	f5 01       	movw	r30, r10
    286a:	60 81       	ld	r22, Z
    286c:	67 23       	and	r22, r23
    286e:	fa 81       	ldd	r31, Y+2	; 0x02
    2870:	6f 2b       	or	r22, r31
    2872:	f5 01       	movw	r30, r10
    2874:	60 83       	st	Z, r22
    2876:	0f 5f       	subi	r16, 0xFF	; 255
    2878:	1f 4f       	sbci	r17, 0xFF	; 255
    287a:	4f 5f       	subi	r20, 0xFF	; 255
    287c:	5f 4f       	sbci	r21, 0xFF	; 255
    287e:	2d 81       	ldd	r18, Y+5	; 0x05
    2880:	3e 81       	ldd	r19, Y+6	; 0x06
    2882:	2f 5f       	subi	r18, 0xFF	; 255
    2884:	3f 4f       	sbci	r19, 0xFF	; 255
    2886:	3e 83       	std	Y+6, r19	; 0x06
    2888:	2d 83       	std	Y+5, r18	; 0x05
    288a:	4e 15       	cp	r20, r14
    288c:	5f 05       	cpc	r21, r15
    288e:	09 f0       	breq	.+2      	; 0x2892 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x43e>
    2890:	c1 cf       	rjmp	.-126    	; 0x2814 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3c0>
    2892:	8c 0d       	add	r24, r12
    2894:	9d 1d       	adc	r25, r13
    2896:	6b 81       	ldd	r22, Y+3	; 0x03
    2898:	7c 81       	ldd	r23, Y+4	; 0x04
    289a:	6c 0d       	add	r22, r12
    289c:	7d 1d       	adc	r23, r13
    289e:	7c 83       	std	Y+4, r23	; 0x04
    28a0:	6b 83       	std	Y+3, r22	; 0x03
    28a2:	73 94       	inc	r7
    28a4:	48 0d       	add	r20, r8
    28a6:	59 1d       	adc	r21, r9
    28a8:	ab 80       	ldd	r10, Y+3	; 0x03
    28aa:	bc 80       	ldd	r11, Y+4	; 0x04
    28ac:	a8 0c       	add	r10, r8
    28ae:	b9 1c       	adc	r11, r9
    28b0:	bc 82       	std	Y+4, r11	; 0x04
    28b2:	ab 82       	std	Y+3, r10	; 0x03
    28b4:	82 0d       	add	r24, r2
    28b6:	93 1d       	adc	r25, r3
    28b8:	74 10       	cpse	r7, r4
    28ba:	9f cf       	rjmp	.-194    	; 0x27fa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3a6>
    28bc:	b2 ce       	rjmp	.-668    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    28be:	65 2d       	mov	r22, r5
    28c0:	70 e0       	ldi	r23, 0x00	; 0
    28c2:	a9 80       	ldd	r10, Y+1	; 0x01
    28c4:	ba 80       	ldd	r11, Y+2	; 0x02
    28c6:	a4 0e       	add	r10, r20
    28c8:	b5 1e       	adc	r11, r21
    28ca:	dc 01       	movw	r26, r24
    28cc:	a6 5c       	subi	r26, 0xC6	; 198
    28ce:	be 4f       	sbci	r27, 0xFE	; 254
    28d0:	20 e8       	ldi	r18, 0x80	; 128
    28d2:	30 e0       	ldi	r19, 0x00	; 0
    28d4:	69 01       	movw	r12, r18
    28d6:	c6 1a       	sub	r12, r22
    28d8:	d7 0a       	sbc	r13, r23
    28da:	86 1a       	sub	r8, r22
    28dc:	97 0a       	sbc	r9, r23
    28de:	88 0c       	add	r8, r8
    28e0:	99 1c       	adc	r9, r9
    28e2:	81 e0       	ldi	r24, 0x01	; 1
    28e4:	90 e0       	ldi	r25, 0x00	; 0
    28e6:	7c 01       	movw	r14, r24
    28e8:	06 2c       	mov	r0, r6
    28ea:	01 c0       	rjmp	.+2      	; 0x28ee <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x49a>
    28ec:	ee 0c       	add	r14, r14
    28ee:	0a 94       	dec	r0
    28f0:	ea f7       	brpl	.-6      	; 0x28ec <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x498>
    28f2:	45 2d       	mov	r20, r5
    28f4:	54 2d       	mov	r21, r4
    28f6:	67 2d       	mov	r22, r7
    28f8:	f5 01       	movw	r30, r10
    28fa:	86 01       	movw	r16, r12
    28fc:	94 01       	movw	r18, r8
    28fe:	cf 93       	push	r28
    2900:	df 93       	push	r29
    2902:	ed 01       	movw	r28, r26
    2904:	ef 96       	adiw	r28, 0x3f	; 63
    2906:	ef 96       	adiw	r28, 0x3f	; 63
    2908:	22 96       	adiw	r28, 0x02	; 2

0000290a <loop_x>:
    290a:	a5 90       	lpm	r10, Z+
    290c:	c5 90       	lpm	r12, Z+
    290e:	66 20       	and	r6, r6
    2910:	59 f0       	breq	.+22     	; 0x2928 <end_second_page>
    2912:	ae 9c       	mul	r10, r14
    2914:	50 01       	movw	r10, r0
    2916:	ce 9c       	mul	r12, r14
    2918:	60 01       	movw	r12, r0
    291a:	67 30       	cpi	r22, 0x07	; 7
    291c:	2c f4       	brge	.+10     	; 0x2928 <end_second_page>
    291e:	88 80       	ld	r8, Y
    2920:	d0 94       	com	r13
    2922:	8d 20       	and	r8, r13
    2924:	8b 28       	or	r8, r11
    2926:	89 92       	st	Y+, r8

00002928 <end_second_page>:
    2928:	66 23       	and	r22, r22
    292a:	3a f0       	brmi	.+14     	; 0x293a <skip_first_page>
    292c:	8c 90       	ld	r8, X
    292e:	c0 94       	com	r12
    2930:	8c 20       	and	r8, r12
    2932:	8a 28       	or	r8, r10
    2934:	8d 92       	st	X+, r8
    2936:	0c 94 9e 14 	jmp	0x293c	; 0x293c <end_first_page>

0000293a <skip_first_page>:
    293a:	11 96       	adiw	r26, 0x01	; 1

0000293c <end_first_page>:
    293c:	4a 95       	dec	r20
    293e:	29 f7       	brne	.-54     	; 0x290a <loop_x>

00002940 <next_loop_y>:
    2940:	5a 95       	dec	r21
    2942:	51 f0       	breq	.+20     	; 0x2958 <finished>
    2944:	45 2d       	mov	r20, r5
    2946:	63 95       	inc	r22
    2948:	11 24       	eor	r1, r1
    294a:	e2 0f       	add	r30, r18
    294c:	f1 1d       	adc	r31, r1
    294e:	a0 0f       	add	r26, r16
    2950:	b1 1d       	adc	r27, r1
    2952:	c0 0f       	add	r28, r16
    2954:	d1 1d       	adc	r29, r1
    2956:	d9 cf       	rjmp	.-78     	; 0x290a <loop_x>

00002958 <finished>:
    2958:	df 91       	pop	r29
    295a:	cf 91       	pop	r28
    295c:	11 24       	eor	r1, r1
    295e:	61 ce       	rjmp	.-830    	; 0x2622 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>

00002960 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    2960:	8f 92       	push	r8
    2962:	9f 92       	push	r9
    2964:	af 92       	push	r10
    2966:	bf 92       	push	r11
    2968:	cf 92       	push	r12
    296a:	ef 92       	push	r14
    296c:	0f 93       	push	r16
    296e:	1f 93       	push	r17
    2970:	cf 93       	push	r28
    2972:	df 93       	push	r29
    2974:	e8 01       	movw	r28, r16
    2976:	41 15       	cp	r20, r1
    2978:	51 05       	cpc	r21, r1
    297a:	09 f4       	brne	.+2      	; 0x297e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    297c:	3d c0       	rjmp	.+122    	; 0x29f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    297e:	fa 01       	movw	r30, r20
    2980:	04 91       	lpm	r16, Z
    2982:	31 96       	adiw	r30, 0x01	; 1
    2984:	e4 91       	lpm	r30, Z
    2986:	4e 5f       	subi	r20, 0xFE	; 254
    2988:	5f 4f       	sbci	r21, 0xFF	; 255
    298a:	22 23       	and	r18, r18
    298c:	09 f4       	brne	.+2      	; 0x2990 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    298e:	3f c0       	rjmp	.+126    	; 0x2a0e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    2990:	a1 e0       	ldi	r26, 0x01	; 1
    2992:	b0 e0       	ldi	r27, 0x00	; 0
    2994:	3e 2f       	mov	r19, r30
    2996:	37 70       	andi	r19, 0x07	; 7
    2998:	09 f4       	brne	.+2      	; 0x299c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    299a:	41 c0       	rjmp	.+130    	; 0x2a1e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    299c:	ae 2e       	mov	r10, r30
    299e:	a6 94       	lsr	r10
    29a0:	a6 94       	lsr	r10
    29a2:	a6 94       	lsr	r10
    29a4:	aa 0e       	add	r10, r26
    29a6:	bb 2e       	mov	r11, r27
    29a8:	b1 1c       	adc	r11, r1
    29aa:	0a 9d       	mul	r16, r10
    29ac:	40 01       	movw	r8, r0
    29ae:	0b 9d       	mul	r16, r11
    29b0:	90 0c       	add	r9, r0
    29b2:	11 24       	eor	r1, r1
    29b4:	a2 2f       	mov	r26, r18
    29b6:	b0 e0       	ldi	r27, 0x00	; 0
    29b8:	f3 e0       	ldi	r31, 0x03	; 3
    29ba:	cf 16       	cp	r12, r31
    29bc:	99 f1       	breq	.+102    	; 0x2a24 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    29be:	8a 9e       	mul	r8, r26
    29c0:	90 01       	movw	r18, r0
    29c2:	8b 9e       	mul	r8, r27
    29c4:	30 0d       	add	r19, r0
    29c6:	9a 9e       	mul	r9, r26
    29c8:	30 0d       	add	r19, r0
    29ca:	11 24       	eor	r1, r1
    29cc:	42 0f       	add	r20, r18
    29ce:	53 1f       	adc	r21, r19
    29d0:	20 97       	sbiw	r28, 0x00	; 0
    29d2:	c1 f1       	breq	.+112    	; 0x2a44 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    29d4:	e8 9c       	mul	r14, r8
    29d6:	90 01       	movw	r18, r0
    29d8:	e9 9c       	mul	r14, r9
    29da:	30 0d       	add	r19, r0
    29dc:	11 24       	eor	r1, r1
    29de:	c2 0f       	add	r28, r18
    29e0:	d3 1f       	adc	r29, r19
    29e2:	ff ef       	ldi	r31, 0xFF	; 255
    29e4:	cf 12       	cpse	r12, r31
    29e6:	04 c0       	rjmp	.+8      	; 0x29f0 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    29e8:	cc 24       	eor	r12, r12
    29ea:	c3 94       	inc	r12
    29ec:	20 97       	sbiw	r28, 0x00	; 0
    29ee:	69 f1       	breq	.+90     	; 0x2a4a <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    29f0:	ee 2e       	mov	r14, r30
    29f2:	9e 01       	movw	r18, r28
    29f4:	0e 94 2a 12 	call	0x2454	; 0x2454 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    29f8:	df 91       	pop	r29
    29fa:	cf 91       	pop	r28
    29fc:	1f 91       	pop	r17
    29fe:	0f 91       	pop	r16
    2a00:	ef 90       	pop	r14
    2a02:	cf 90       	pop	r12
    2a04:	bf 90       	pop	r11
    2a06:	af 90       	pop	r10
    2a08:	9f 90       	pop	r9
    2a0a:	8f 90       	pop	r8
    2a0c:	08 95       	ret
    2a0e:	ee 20       	and	r14, r14
    2a10:	41 f3       	breq	.-48     	; 0x29e2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    2a12:	a1 e0       	ldi	r26, 0x01	; 1
    2a14:	b0 e0       	ldi	r27, 0x00	; 0
    2a16:	3e 2f       	mov	r19, r30
    2a18:	37 70       	andi	r19, 0x07	; 7
    2a1a:	09 f0       	breq	.+2      	; 0x2a1e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    2a1c:	bf cf       	rjmp	.-130    	; 0x299c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2a1e:	b0 e0       	ldi	r27, 0x00	; 0
    2a20:	a0 e0       	ldi	r26, 0x00	; 0
    2a22:	bc cf       	rjmp	.-136    	; 0x299c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2a24:	aa 0f       	add	r26, r26
    2a26:	bb 1f       	adc	r27, r27
    2a28:	a8 9d       	mul	r26, r8
    2a2a:	90 01       	movw	r18, r0
    2a2c:	a9 9d       	mul	r26, r9
    2a2e:	30 0d       	add	r19, r0
    2a30:	b8 9d       	mul	r27, r8
    2a32:	30 0d       	add	r19, r0
    2a34:	11 24       	eor	r1, r1
    2a36:	42 0f       	add	r20, r18
    2a38:	53 1f       	adc	r21, r19
    2a3a:	ee 2e       	mov	r14, r30
    2a3c:	9e 01       	movw	r18, r28
    2a3e:	0e 94 2a 12 	call	0x2454	; 0x2454 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    2a42:	da cf       	rjmp	.-76     	; 0x29f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    2a44:	2f ef       	ldi	r18, 0xFF	; 255
    2a46:	c2 12       	cpse	r12, r18
    2a48:	d3 cf       	rjmp	.-90     	; 0x29f0 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2a4a:	d0 e0       	ldi	r29, 0x00	; 0
    2a4c:	c0 e0       	ldi	r28, 0x00	; 0
    2a4e:	22 e0       	ldi	r18, 0x02	; 2
    2a50:	c2 2e       	mov	r12, r18
    2a52:	ce cf       	rjmp	.-100    	; 0x29f0 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00002a54 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>:
    2a54:	cf 92       	push	r12
    2a56:	ef 92       	push	r14
    2a58:	0f 93       	push	r16
    2a5a:	1f 93       	push	r17
    2a5c:	f9 01       	movw	r30, r18
    2a5e:	20 2f       	mov	r18, r16
    2a60:	cc 24       	eor	r12, r12
    2a62:	c3 94       	inc	r12
    2a64:	8f 01       	movw	r16, r30
    2a66:	0e 94 b0 14 	call	0x2960	; 0x2960 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a6a:	1f 91       	pop	r17
    2a6c:	0f 91       	pop	r16
    2a6e:	ef 90       	pop	r14
    2a70:	cf 90       	pop	r12
    2a72:	08 95       	ret

00002a74 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>:
    2a74:	cf 92       	push	r12
    2a76:	ef 92       	push	r14
    2a78:	0f 93       	push	r16
    2a7a:	1f 93       	push	r17
    2a7c:	32 e0       	ldi	r19, 0x02	; 2
    2a7e:	c3 2e       	mov	r12, r19
    2a80:	e1 2c       	mov	r14, r1
    2a82:	10 e0       	ldi	r17, 0x00	; 0
    2a84:	00 e0       	ldi	r16, 0x00	; 0
    2a86:	0e 94 b0 14 	call	0x2960	; 0x2960 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a8a:	1f 91       	pop	r17
    2a8c:	0f 91       	pop	r16
    2a8e:	ef 90       	pop	r14
    2a90:	cf 90       	pop	r12
    2a92:	08 95       	ret

00002a94 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    2a94:	cf 92       	push	r12
    2a96:	ef 92       	push	r14
    2a98:	0f 93       	push	r16
    2a9a:	1f 93       	push	r17
    2a9c:	3a ef       	ldi	r19, 0xFA	; 250
    2a9e:	c3 2e       	mov	r12, r19
    2aa0:	e1 2c       	mov	r14, r1
    2aa2:	10 e0       	ldi	r17, 0x00	; 0
    2aa4:	00 e0       	ldi	r16, 0x00	; 0
    2aa6:	0e 94 b0 14 	call	0x2960	; 0x2960 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2aaa:	1f 91       	pop	r17
    2aac:	0f 91       	pop	r16
    2aae:	ef 90       	pop	r14
    2ab0:	cf 90       	pop	r12
    2ab2:	08 95       	ret

00002ab4 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>:
    2ab4:	cf 92       	push	r12
    2ab6:	ef 92       	push	r14
    2ab8:	0f 93       	push	r16
    2aba:	1f 93       	push	r17
    2abc:	33 e0       	ldi	r19, 0x03	; 3
    2abe:	c3 2e       	mov	r12, r19
    2ac0:	e1 2c       	mov	r14, r1
    2ac2:	10 e0       	ldi	r17, 0x00	; 0
    2ac4:	00 e0       	ldi	r16, 0x00	; 0
    2ac6:	0e 94 b0 14 	call	0x2960	; 0x2960 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2aca:	1f 91       	pop	r17
    2acc:	0f 91       	pop	r16
    2ace:	ef 90       	pop	r14
    2ad0:	cf 90       	pop	r12
    2ad2:	08 95       	ret

00002ad4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2ad4:	2f 92       	push	r2
    2ad6:	3f 92       	push	r3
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
    2af8:	cd b7       	in	r28, 0x3d	; 61
    2afa:	de b7       	in	r29, 0x3e	; 62
    2afc:	61 97       	sbiw	r28, 0x11	; 17
    2afe:	0f b6       	in	r0, 0x3f	; 63
    2b00:	f8 94       	cli
    2b02:	de bf       	out	0x3e, r29	; 62
    2b04:	0f be       	out	0x3f, r0	; 63
    2b06:	cd bf       	out	0x3d, r28	; 61
    2b08:	fc 01       	movw	r30, r24
    2b0a:	e0 0f       	add	r30, r16
    2b0c:	f1 1d       	adc	r31, r1
    2b0e:	1e 16       	cp	r1, r30
    2b10:	1f 06       	cpc	r1, r31
    2b12:	0c f0       	brlt	.+2      	; 0x2b16 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x42>
    2b14:	24 c1       	rjmp	.+584    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2b16:	80 38       	cpi	r24, 0x80	; 128
    2b18:	91 05       	cpc	r25, r1
    2b1a:	0c f0       	brlt	.+2      	; 0x2b1e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4a>
    2b1c:	20 c1       	rjmp	.+576    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2b1e:	db 01       	movw	r26, r22
    2b20:	ae 0d       	add	r26, r14
    2b22:	b1 1d       	adc	r27, r1
    2b24:	1a 16       	cp	r1, r26
    2b26:	1b 06       	cpc	r1, r27
    2b28:	0c f0       	brlt	.+2      	; 0x2b2c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x58>
    2b2a:	19 c1       	rjmp	.+562    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2b2c:	60 34       	cpi	r22, 0x40	; 64
    2b2e:	71 05       	cpc	r23, r1
    2b30:	0c f0       	brlt	.+2      	; 0x2b34 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x60>
    2b32:	15 c1       	rjmp	.+554    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2b34:	41 15       	cp	r20, r1
    2b36:	51 05       	cpc	r21, r1
    2b38:	09 f4       	brne	.+2      	; 0x2b3c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x68>
    2b3a:	11 c1       	rjmp	.+546    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2b3c:	a6 2f       	mov	r26, r22
    2b3e:	a7 70       	andi	r26, 0x07	; 7
    2b40:	5a 2e       	mov	r5, r26
    2b42:	db 01       	movw	r26, r22
    2b44:	77 fd       	sbrc	r23, 7
    2b46:	17 96       	adiw	r26, 0x07	; 7
    2b48:	b5 95       	asr	r27
    2b4a:	a7 95       	ror	r26
    2b4c:	b5 95       	asr	r27
    2b4e:	a7 95       	ror	r26
    2b50:	b5 95       	asr	r27
    2b52:	a7 95       	ror	r26
    2b54:	da 2e       	mov	r13, r26
    2b56:	77 fd       	sbrc	r23, 7
    2b58:	3d c1       	rjmp	.+634    	; 0x2dd4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x300>
    2b5a:	60 e0       	ldi	r22, 0x00	; 0
    2b5c:	b0 e0       	ldi	r27, 0x00	; 0
    2b5e:	a0 e0       	ldi	r26, 0x00	; 0
    2b60:	97 ff       	sbrs	r25, 7
    2b62:	05 c0       	rjmp	.+10     	; 0x2b6e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9a>
    2b64:	aa 27       	eor	r26, r26
    2b66:	bb 27       	eor	r27, r27
    2b68:	a8 1b       	sub	r26, r24
    2b6a:	b9 0b       	sbc	r27, r25
    2b6c:	6a 2f       	mov	r22, r26
    2b6e:	40 2e       	mov	r4, r16
    2b70:	46 1a       	sub	r4, r22
    2b72:	e0 38       	cpi	r30, 0x80	; 128
    2b74:	f1 05       	cpc	r31, r1
    2b76:	0c f0       	brlt	.+2      	; 0x2b7a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    2b78:	15 c1       	rjmp	.+554    	; 0x2da4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d0>
    2b7a:	ad 2c       	mov	r10, r13
    2b7c:	0d 2c       	mov	r0, r13
    2b7e:	00 0c       	add	r0, r0
    2b80:	bb 08       	sbc	r11, r11
    2b82:	fd 2c       	mov	r15, r13
    2b84:	ef ef       	ldi	r30, 0xFF	; 255
    2b86:	de 16       	cp	r13, r30
    2b88:	0c f4       	brge	.+2      	; 0x2b8c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb8>
    2b8a:	15 c1       	rjmp	.+554    	; 0x2db6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e2>
    2b8c:	fd 01       	movw	r30, r26
    2b8e:	ba 82       	std	Y+2, r11	; 0x02
    2b90:	a9 82       	std	Y+1, r10	; 0x01
    2b92:	10 e0       	ldi	r17, 0x00	; 0
    2b94:	61 e0       	ldi	r22, 0x01	; 1
    2b96:	7e 2d       	mov	r23, r14
    2b98:	77 70       	andi	r23, 0x07	; 7
    2b9a:	09 f4       	brne	.+2      	; 0x2b9e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    2b9c:	01 c1       	rjmp	.+514    	; 0x2da0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2cc>
    2b9e:	e6 94       	lsr	r14
    2ba0:	e6 94       	lsr	r14
    2ba2:	e6 94       	lsr	r14
    2ba4:	e6 0e       	add	r14, r22
    2ba6:	ae 0c       	add	r10, r14
    2ba8:	b1 1c       	adc	r11, r1
    2baa:	69 e0       	ldi	r22, 0x09	; 9
    2bac:	a6 16       	cp	r10, r22
    2bae:	b1 04       	cpc	r11, r1
    2bb0:	0c f0       	brlt	.+2      	; 0x2bb4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    2bb2:	fd c0       	rjmp	.+506    	; 0x2dae <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2da>
    2bb4:	6e 2d       	mov	r22, r14
    2bb6:	61 1b       	sub	r22, r17
    2bb8:	e9 80       	ldd	r14, Y+1	; 0x01
    2bba:	fa 80       	ldd	r15, Y+2	; 0x02
    2bbc:	f6 94       	lsr	r15
    2bbe:	fe 2c       	mov	r15, r14
    2bc0:	ee 24       	eor	r14, r14
    2bc2:	f7 94       	ror	r15
    2bc4:	e7 94       	ror	r14
    2bc6:	e8 0e       	add	r14, r24
    2bc8:	f9 1e       	adc	r15, r25
    2bca:	ea 0e       	add	r14, r26
    2bcc:	fb 1e       	adc	r15, r27
    2bce:	65 2c       	mov	r6, r5
    2bd0:	05 2c       	mov	r0, r5
    2bd2:	00 0c       	add	r0, r0
    2bd4:	77 08       	sbc	r7, r7
    2bd6:	73 e0       	ldi	r23, 0x03	; 3
    2bd8:	5f 01       	movw	r10, r30
    2bda:	c7 16       	cp	r12, r23
    2bdc:	09 f4       	brne	.+2      	; 0x2be0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10c>
    2bde:	01 c1       	rjmp	.+514    	; 0x2de2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x30e>
    2be0:	81 e0       	ldi	r24, 0x01	; 1
    2be2:	90 e0       	ldi	r25, 0x00	; 0
    2be4:	9d 87       	std	Y+13, r25	; 0x0d
    2be6:	8c 87       	std	Y+12, r24	; 0x0c
    2be8:	04 19       	sub	r16, r4
    2bea:	08 9f       	mul	r16, r24
    2bec:	00 2d       	mov	r16, r0
    2bee:	11 24       	eor	r1, r1
    2bf0:	a4 0e       	add	r10, r20
    2bf2:	b5 1e       	adc	r11, r21
    2bf4:	21 15       	cp	r18, r1
    2bf6:	31 05       	cpc	r19, r1
    2bf8:	09 f4       	brne	.+2      	; 0x2bfc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>
    2bfa:	fc c0       	rjmp	.+504    	; 0x2df4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x320>
    2bfc:	2e 0f       	add	r18, r30
    2bfe:	3f 1f       	adc	r19, r31
    2c00:	66 23       	and	r22, r22
    2c02:	09 f4       	brne	.+2      	; 0x2c06 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2c04:	ac c0       	rjmp	.+344    	; 0x2d5e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2c06:	8f ef       	ldi	r24, 0xFF	; 255
    2c08:	90 e0       	ldi	r25, 0x00	; 0
    2c0a:	05 2c       	mov	r0, r5
    2c0c:	02 c0       	rjmp	.+4      	; 0x2c12 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13e>
    2c0e:	88 0f       	add	r24, r24
    2c10:	99 1f       	adc	r25, r25
    2c12:	0a 94       	dec	r0
    2c14:	e2 f7       	brpl	.-8      	; 0x2c0e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13a>
    2c16:	1c 01       	movw	r2, r24
    2c18:	20 94       	com	r2
    2c1a:	30 94       	com	r3
    2c1c:	3c 82       	std	Y+4, r3	; 0x04
    2c1e:	2b 82       	std	Y+3, r2	; 0x03
    2c20:	10 e0       	ldi	r17, 0x00	; 0
    2c22:	80 e8       	ldi	r24, 0x80	; 128
    2c24:	90 e0       	ldi	r25, 0x00	; 0
    2c26:	ac 01       	movw	r20, r24
    2c28:	44 19       	sub	r20, r4
    2c2a:	51 09       	sbc	r21, r1
    2c2c:	58 87       	std	Y+8, r21	; 0x08
    2c2e:	4f 83       	std	Y+7, r20	; 0x07
    2c30:	6d 0d       	add	r22, r13
    2c32:	22 24       	eor	r2, r2
    2c34:	2a 94       	dec	r2
    2c36:	24 0c       	add	r2, r4
    2c38:	31 2c       	mov	r3, r1
    2c3a:	c1 01       	movw	r24, r2
    2c3c:	01 96       	adiw	r24, 0x01	; 1
    2c3e:	9b 87       	std	Y+11, r25	; 0x0b
    2c40:	8a 87       	std	Y+10, r24	; 0x0a
    2c42:	ec 85       	ldd	r30, Y+12	; 0x0c
    2c44:	fd 85       	ldd	r31, Y+13	; 0x0d
    2c46:	8e 9f       	mul	r24, r30
    2c48:	a0 01       	movw	r20, r0
    2c4a:	8f 9f       	mul	r24, r31
    2c4c:	50 0d       	add	r21, r0
    2c4e:	9e 9f       	mul	r25, r30
    2c50:	50 0d       	add	r21, r0
    2c52:	11 24       	eor	r1, r1
    2c54:	5e 83       	std	Y+6, r21	; 0x06
    2c56:	4d 83       	std	Y+5, r20	; 0x05
    2c58:	a1 01       	movw	r20, r2
    2c5a:	45 5c       	subi	r20, 0xC5	; 197
    2c5c:	5e 4f       	sbci	r21, 0xFE	; 254
    2c5e:	49 86       	std	Y+9, r4	; 0x09
    2c60:	3a 83       	std	Y+2, r19	; 0x02
    2c62:	29 83       	std	Y+1, r18	; 0x01
    2c64:	46 2e       	mov	r4, r22
    2c66:	ff 87       	std	Y+15, r31	; 0x0f
    2c68:	ee 87       	std	Y+14, r30	; 0x0e
    2c6a:	3c 2d       	mov	r19, r12
    2c6c:	5d 87       	std	Y+13, r21	; 0x0d
    2c6e:	4c 87       	std	Y+12, r20	; 0x0c
    2c70:	35 2c       	mov	r3, r5
    2c72:	5d 2c       	mov	r5, r13
    2c74:	68 01       	movw	r12, r16
    2c76:	59 85       	ldd	r21, Y+9	; 0x09
    2c78:	55 23       	and	r21, r21
    2c7a:	09 f4       	brne	.+2      	; 0x2c7e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1aa>
    2c7c:	61 c0       	rjmp	.+194    	; 0x2d40 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26c>
    2c7e:	d7 01       	movw	r26, r14
    2c80:	a6 5c       	subi	r26, 0xC6	; 198
    2c82:	be 4f       	sbci	r27, 0xFE	; 254
    2c84:	0c 85       	ldd	r16, Y+12	; 0x0c
    2c86:	1d 85       	ldd	r17, Y+13	; 0x0d
    2c88:	0e 0d       	add	r16, r14
    2c8a:	1f 1d       	adc	r17, r15
    2c8c:	69 81       	ldd	r22, Y+1	; 0x01
    2c8e:	7a 81       	ldd	r23, Y+2	; 0x02
    2c90:	a5 01       	movw	r20, r10
    2c92:	84 2c       	mov	r8, r4
    2c94:	43 2c       	mov	r4, r3
    2c96:	33 c0       	rjmp	.+102    	; 0x2cfe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22a>
    2c98:	3b 3f       	cpi	r19, 0xFB	; 251
    2c9a:	09 f4       	brne	.+2      	; 0x2c9e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ca>
    2c9c:	79 c0       	rjmp	.+242    	; 0x2d90 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2bc>
    2c9e:	fb 01       	movw	r30, r22
    2ca0:	24 91       	lpm	r18, Z
    2ca2:	e2 2f       	mov	r30, r18
    2ca4:	f0 e0       	ldi	r31, 0x00	; 0
    2ca6:	06 2c       	mov	r0, r6
    2ca8:	02 c0       	rjmp	.+4      	; 0x2cae <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1da>
    2caa:	ee 0f       	add	r30, r30
    2cac:	ff 1f       	adc	r31, r31
    2cae:	0a 94       	dec	r0
    2cb0:	e2 f7       	brpl	.-8      	; 0x2caa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1d6>
    2cb2:	1f 01       	movw	r2, r30
    2cb4:	20 94       	com	r2
    2cb6:	30 94       	com	r3
    2cb8:	39 8a       	std	Y+17, r3	; 0x11
    2cba:	28 8a       	std	Y+16, r2	; 0x10
    2cbc:	57 fc       	sbrc	r5, 7
    2cbe:	05 c0       	rjmp	.+10     	; 0x2cca <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    2cc0:	9c 90       	ld	r9, X
    2cc2:	38 88       	ldd	r3, Y+16	; 0x10
    2cc4:	93 20       	and	r9, r3
    2cc6:	98 2a       	or	r9, r24
    2cc8:	9c 92       	st	X, r9
    2cca:	44 20       	and	r4, r4
    2ccc:	71 f0       	breq	.+28     	; 0x2cea <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2cce:	26 e0       	ldi	r18, 0x06	; 6
    2cd0:	25 15       	cp	r18, r5
    2cd2:	5c f0       	brlt	.+22     	; 0x2cea <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2cd4:	1d 01       	movw	r2, r26
    2cd6:	e0 e8       	ldi	r30, 0x80	; 128
    2cd8:	2e 0e       	add	r2, r30
    2cda:	31 1c       	adc	r3, r1
    2cdc:	f1 01       	movw	r30, r2
    2cde:	80 81       	ld	r24, Z
    2ce0:	f9 89       	ldd	r31, Y+17	; 0x11
    2ce2:	8f 23       	and	r24, r31
    2ce4:	89 2b       	or	r24, r25
    2ce6:	f1 01       	movw	r30, r2
    2ce8:	80 83       	st	Z, r24
    2cea:	2e 84       	ldd	r2, Y+14	; 0x0e
    2cec:	3f 84       	ldd	r3, Y+15	; 0x0f
    2cee:	62 0d       	add	r22, r2
    2cf0:	73 1d       	adc	r23, r3
    2cf2:	42 0d       	add	r20, r2
    2cf4:	53 1d       	adc	r21, r3
    2cf6:	11 96       	adiw	r26, 0x01	; 1
    2cf8:	0a 17       	cp	r16, r26
    2cfa:	1b 07       	cpc	r17, r27
    2cfc:	89 f0       	breq	.+34     	; 0x2d20 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x24c>
    2cfe:	fa 01       	movw	r30, r20
    2d00:	84 91       	lpm	r24, Z
    2d02:	90 e0       	ldi	r25, 0x00	; 0
    2d04:	06 2c       	mov	r0, r6
    2d06:	02 c0       	rjmp	.+4      	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    2d08:	88 0f       	add	r24, r24
    2d0a:	99 1f       	adc	r25, r25
    2d0c:	0a 94       	dec	r0
    2d0e:	e2 f7       	brpl	.-8      	; 0x2d08 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x234>
    2d10:	32 30       	cpi	r19, 0x02	; 2
    2d12:	09 f0       	breq	.+2      	; 0x2d16 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x242>
    2d14:	c1 cf       	rjmp	.-126    	; 0x2c98 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c4>
    2d16:	2b 80       	ldd	r2, Y+3	; 0x03
    2d18:	3c 80       	ldd	r3, Y+4	; 0x04
    2d1a:	39 8a       	std	Y+17, r3	; 0x11
    2d1c:	28 8a       	std	Y+16, r2	; 0x10
    2d1e:	ce cf       	rjmp	.-100    	; 0x2cbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    2d20:	34 2c       	mov	r3, r4
    2d22:	48 2c       	mov	r4, r8
    2d24:	4a 85       	ldd	r20, Y+10	; 0x0a
    2d26:	5b 85       	ldd	r21, Y+11	; 0x0b
    2d28:	e4 0e       	add	r14, r20
    2d2a:	f5 1e       	adc	r15, r21
    2d2c:	69 81       	ldd	r22, Y+1	; 0x01
    2d2e:	7a 81       	ldd	r23, Y+2	; 0x02
    2d30:	8d 81       	ldd	r24, Y+5	; 0x05
    2d32:	9e 81       	ldd	r25, Y+6	; 0x06
    2d34:	68 0f       	add	r22, r24
    2d36:	79 1f       	adc	r23, r25
    2d38:	7a 83       	std	Y+2, r23	; 0x02
    2d3a:	69 83       	std	Y+1, r22	; 0x01
    2d3c:	a8 0e       	add	r10, r24
    2d3e:	b9 1e       	adc	r11, r25
    2d40:	53 94       	inc	r5
    2d42:	ac 0c       	add	r10, r12
    2d44:	bd 1c       	adc	r11, r13
    2d46:	49 81       	ldd	r20, Y+1	; 0x01
    2d48:	5a 81       	ldd	r21, Y+2	; 0x02
    2d4a:	4c 0d       	add	r20, r12
    2d4c:	5d 1d       	adc	r21, r13
    2d4e:	5a 83       	std	Y+2, r21	; 0x02
    2d50:	49 83       	std	Y+1, r20	; 0x01
    2d52:	6f 81       	ldd	r22, Y+7	; 0x07
    2d54:	78 85       	ldd	r23, Y+8	; 0x08
    2d56:	e6 0e       	add	r14, r22
    2d58:	f7 1e       	adc	r15, r23
    2d5a:	54 10       	cpse	r5, r4
    2d5c:	8c cf       	rjmp	.-232    	; 0x2c76 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1a2>
    2d5e:	61 96       	adiw	r28, 0x11	; 17
    2d60:	0f b6       	in	r0, 0x3f	; 63
    2d62:	f8 94       	cli
    2d64:	de bf       	out	0x3e, r29	; 62
    2d66:	0f be       	out	0x3f, r0	; 63
    2d68:	cd bf       	out	0x3d, r28	; 61
    2d6a:	df 91       	pop	r29
    2d6c:	cf 91       	pop	r28
    2d6e:	1f 91       	pop	r17
    2d70:	0f 91       	pop	r16
    2d72:	ff 90       	pop	r15
    2d74:	ef 90       	pop	r14
    2d76:	df 90       	pop	r13
    2d78:	cf 90       	pop	r12
    2d7a:	bf 90       	pop	r11
    2d7c:	af 90       	pop	r10
    2d7e:	9f 90       	pop	r9
    2d80:	8f 90       	pop	r8
    2d82:	7f 90       	pop	r7
    2d84:	6f 90       	pop	r6
    2d86:	5f 90       	pop	r5
    2d88:	4f 90       	pop	r4
    2d8a:	3f 90       	pop	r3
    2d8c:	2f 90       	pop	r2
    2d8e:	08 95       	ret
    2d90:	1c 01       	movw	r2, r24
    2d92:	20 94       	com	r2
    2d94:	30 94       	com	r3
    2d96:	39 8a       	std	Y+17, r3	; 0x11
    2d98:	28 8a       	std	Y+16, r2	; 0x10
    2d9a:	90 e0       	ldi	r25, 0x00	; 0
    2d9c:	80 e0       	ldi	r24, 0x00	; 0
    2d9e:	8e cf       	rjmp	.-228    	; 0x2cbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    2da0:	60 e0       	ldi	r22, 0x00	; 0
    2da2:	fd ce       	rjmp	.-518    	; 0x2b9e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    2da4:	70 e8       	ldi	r23, 0x80	; 128
    2da6:	47 2e       	mov	r4, r23
    2da8:	48 1a       	sub	r4, r24
    2daa:	46 1a       	sub	r4, r22
    2dac:	e6 ce       	rjmp	.-564    	; 0x2b7a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    2dae:	68 e0       	ldi	r22, 0x08	; 8
    2db0:	e6 2e       	mov	r14, r22
    2db2:	ef 18       	sub	r14, r15
    2db4:	ff ce       	rjmp	.-514    	; 0x2bb4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    2db6:	1a 2d       	mov	r17, r10
    2db8:	10 95       	com	r17
    2dba:	d1 0e       	add	r13, r17
    2dbc:	2d 2c       	mov	r2, r13
    2dbe:	0d 2c       	mov	r0, r13
    2dc0:	00 0c       	add	r0, r0
    2dc2:	33 08       	sbc	r3, r3
    2dc4:	3a 82       	std	Y+2, r3	; 0x02
    2dc6:	29 82       	std	Y+1, r2	; 0x01
    2dc8:	fd 01       	movw	r30, r26
    2dca:	01 9f       	mul	r16, r17
    2dcc:	e0 0d       	add	r30, r0
    2dce:	f1 1d       	adc	r31, r1
    2dd0:	11 24       	eor	r1, r1
    2dd2:	e0 ce       	rjmp	.-576    	; 0x2b94 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xc0>
    2dd4:	55 20       	and	r5, r5
    2dd6:	09 f4       	brne	.+2      	; 0x2dda <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x306>
    2dd8:	c0 ce       	rjmp	.-640    	; 0x2b5a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    2dda:	dd 24       	eor	r13, r13
    2ddc:	da 94       	dec	r13
    2dde:	da 0e       	add	r13, r26
    2de0:	bc ce       	rjmp	.-648    	; 0x2b5a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    2de2:	aa 0c       	add	r10, r10
    2de4:	bb 1c       	adc	r11, r11
    2de6:	f5 01       	movw	r30, r10
    2de8:	31 96       	adiw	r30, 0x01	; 1
    2dea:	82 e0       	ldi	r24, 0x02	; 2
    2dec:	90 e0       	ldi	r25, 0x00	; 0
    2dee:	9d 87       	std	Y+13, r25	; 0x0d
    2df0:	8c 87       	std	Y+12, r24	; 0x0c
    2df2:	fa ce       	rjmp	.-524    	; 0x2be8 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x114>
    2df4:	9a 01       	movw	r18, r20
    2df6:	02 cf       	rjmp	.-508    	; 0x2bfc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>

00002df8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    2df8:	8f 92       	push	r8
    2dfa:	9f 92       	push	r9
    2dfc:	af 92       	push	r10
    2dfe:	bf 92       	push	r11
    2e00:	cf 92       	push	r12
    2e02:	ef 92       	push	r14
    2e04:	0f 93       	push	r16
    2e06:	1f 93       	push	r17
    2e08:	cf 93       	push	r28
    2e0a:	df 93       	push	r29
    2e0c:	e8 01       	movw	r28, r16
    2e0e:	41 15       	cp	r20, r1
    2e10:	51 05       	cpc	r21, r1
    2e12:	09 f4       	brne	.+2      	; 0x2e16 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    2e14:	3d c0       	rjmp	.+122    	; 0x2e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    2e16:	fa 01       	movw	r30, r20
    2e18:	04 91       	lpm	r16, Z
    2e1a:	31 96       	adiw	r30, 0x01	; 1
    2e1c:	e4 91       	lpm	r30, Z
    2e1e:	4e 5f       	subi	r20, 0xFE	; 254
    2e20:	5f 4f       	sbci	r21, 0xFF	; 255
    2e22:	22 23       	and	r18, r18
    2e24:	09 f4       	brne	.+2      	; 0x2e28 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    2e26:	3f c0       	rjmp	.+126    	; 0x2ea6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    2e28:	a1 e0       	ldi	r26, 0x01	; 1
    2e2a:	b0 e0       	ldi	r27, 0x00	; 0
    2e2c:	3e 2f       	mov	r19, r30
    2e2e:	37 70       	andi	r19, 0x07	; 7
    2e30:	09 f4       	brne	.+2      	; 0x2e34 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2e32:	41 c0       	rjmp	.+130    	; 0x2eb6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    2e34:	ae 2e       	mov	r10, r30
    2e36:	a6 94       	lsr	r10
    2e38:	a6 94       	lsr	r10
    2e3a:	a6 94       	lsr	r10
    2e3c:	aa 0e       	add	r10, r26
    2e3e:	bb 2e       	mov	r11, r27
    2e40:	b1 1c       	adc	r11, r1
    2e42:	0a 9d       	mul	r16, r10
    2e44:	40 01       	movw	r8, r0
    2e46:	0b 9d       	mul	r16, r11
    2e48:	90 0c       	add	r9, r0
    2e4a:	11 24       	eor	r1, r1
    2e4c:	a2 2f       	mov	r26, r18
    2e4e:	b0 e0       	ldi	r27, 0x00	; 0
    2e50:	f3 e0       	ldi	r31, 0x03	; 3
    2e52:	cf 16       	cp	r12, r31
    2e54:	99 f1       	breq	.+102    	; 0x2ebc <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    2e56:	8a 9e       	mul	r8, r26
    2e58:	90 01       	movw	r18, r0
    2e5a:	8b 9e       	mul	r8, r27
    2e5c:	30 0d       	add	r19, r0
    2e5e:	9a 9e       	mul	r9, r26
    2e60:	30 0d       	add	r19, r0
    2e62:	11 24       	eor	r1, r1
    2e64:	42 0f       	add	r20, r18
    2e66:	53 1f       	adc	r21, r19
    2e68:	20 97       	sbiw	r28, 0x00	; 0
    2e6a:	c1 f1       	breq	.+112    	; 0x2edc <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    2e6c:	e8 9c       	mul	r14, r8
    2e6e:	90 01       	movw	r18, r0
    2e70:	e9 9c       	mul	r14, r9
    2e72:	30 0d       	add	r19, r0
    2e74:	11 24       	eor	r1, r1
    2e76:	c2 0f       	add	r28, r18
    2e78:	d3 1f       	adc	r29, r19
    2e7a:	ff ef       	ldi	r31, 0xFF	; 255
    2e7c:	cf 12       	cpse	r12, r31
    2e7e:	04 c0       	rjmp	.+8      	; 0x2e88 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2e80:	cc 24       	eor	r12, r12
    2e82:	c3 94       	inc	r12
    2e84:	20 97       	sbiw	r28, 0x00	; 0
    2e86:	69 f1       	breq	.+90     	; 0x2ee2 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    2e88:	ee 2e       	mov	r14, r30
    2e8a:	9e 01       	movw	r18, r28
    2e8c:	0e 94 6a 15 	call	0x2ad4	; 0x2ad4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    2e90:	df 91       	pop	r29
    2e92:	cf 91       	pop	r28
    2e94:	1f 91       	pop	r17
    2e96:	0f 91       	pop	r16
    2e98:	ef 90       	pop	r14
    2e9a:	cf 90       	pop	r12
    2e9c:	bf 90       	pop	r11
    2e9e:	af 90       	pop	r10
    2ea0:	9f 90       	pop	r9
    2ea2:	8f 90       	pop	r8
    2ea4:	08 95       	ret
    2ea6:	ee 20       	and	r14, r14
    2ea8:	41 f3       	breq	.-48     	; 0x2e7a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    2eaa:	a1 e0       	ldi	r26, 0x01	; 1
    2eac:	b0 e0       	ldi	r27, 0x00	; 0
    2eae:	3e 2f       	mov	r19, r30
    2eb0:	37 70       	andi	r19, 0x07	; 7
    2eb2:	09 f0       	breq	.+2      	; 0x2eb6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    2eb4:	bf cf       	rjmp	.-130    	; 0x2e34 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2eb6:	b0 e0       	ldi	r27, 0x00	; 0
    2eb8:	a0 e0       	ldi	r26, 0x00	; 0
    2eba:	bc cf       	rjmp	.-136    	; 0x2e34 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2ebc:	aa 0f       	add	r26, r26
    2ebe:	bb 1f       	adc	r27, r27
    2ec0:	a8 9d       	mul	r26, r8
    2ec2:	90 01       	movw	r18, r0
    2ec4:	a9 9d       	mul	r26, r9
    2ec6:	30 0d       	add	r19, r0
    2ec8:	b8 9d       	mul	r27, r8
    2eca:	30 0d       	add	r19, r0
    2ecc:	11 24       	eor	r1, r1
    2ece:	42 0f       	add	r20, r18
    2ed0:	53 1f       	adc	r21, r19
    2ed2:	ee 2e       	mov	r14, r30
    2ed4:	9e 01       	movw	r18, r28
    2ed6:	0e 94 6a 15 	call	0x2ad4	; 0x2ad4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    2eda:	da cf       	rjmp	.-76     	; 0x2e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    2edc:	2f ef       	ldi	r18, 0xFF	; 255
    2ede:	c2 12       	cpse	r12, r18
    2ee0:	d3 cf       	rjmp	.-90     	; 0x2e88 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2ee2:	d0 e0       	ldi	r29, 0x00	; 0
    2ee4:	c0 e0       	ldi	r28, 0x00	; 0
    2ee6:	22 e0       	ldi	r18, 0x02	; 2
    2ee8:	c2 2e       	mov	r12, r18
    2eea:	ce cf       	rjmp	.-100    	; 0x2e88 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00002eec <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>:
    2eec:	cf 92       	push	r12
    2eee:	ef 92       	push	r14
    2ef0:	0f 93       	push	r16
    2ef2:	1f 93       	push	r17
    2ef4:	3b ef       	ldi	r19, 0xFB	; 251
    2ef6:	c3 2e       	mov	r12, r19
    2ef8:	e1 2c       	mov	r14, r1
    2efa:	10 e0       	ldi	r17, 0x00	; 0
    2efc:	00 e0       	ldi	r16, 0x00	; 0
    2efe:	0e 94 fc 16 	call	0x2df8	; 0x2df8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2f02:	1f 91       	pop	r17
    2f04:	0f 91       	pop	r16
    2f06:	ef 90       	pop	r14
    2f08:	cf 90       	pop	r12
    2f0a:	08 95       	ret

00002f0c <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    2f0c:	cf 92       	push	r12
    2f0e:	ef 92       	push	r14
    2f10:	0f 93       	push	r16
    2f12:	1f 93       	push	r17
    2f14:	3a ef       	ldi	r19, 0xFA	; 250
    2f16:	c3 2e       	mov	r12, r19
    2f18:	e1 2c       	mov	r14, r1
    2f1a:	10 e0       	ldi	r17, 0x00	; 0
    2f1c:	00 e0       	ldi	r16, 0x00	; 0
    2f1e:	0e 94 fc 16 	call	0x2df8	; 0x2df8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2f22:	1f 91       	pop	r17
    2f24:	0f 91       	pop	r16
    2f26:	ef 90       	pop	r14
    2f28:	cf 90       	pop	r12
    2f2a:	08 95       	ret

00002f2c <Print::write(unsigned char const*, unsigned int)>:
    2f2c:	cf 92       	push	r12
    2f2e:	df 92       	push	r13
    2f30:	ef 92       	push	r14
    2f32:	ff 92       	push	r15
    2f34:	0f 93       	push	r16
    2f36:	1f 93       	push	r17
    2f38:	cf 93       	push	r28
    2f3a:	df 93       	push	r29
    2f3c:	41 15       	cp	r20, r1
    2f3e:	51 05       	cpc	r21, r1
    2f40:	09 f1       	breq	.+66     	; 0x2f84 <Print::write(unsigned char const*, unsigned int)+0x58>
    2f42:	6a 01       	movw	r12, r20
    2f44:	8c 01       	movw	r16, r24
    2f46:	7b 01       	movw	r14, r22
    2f48:	d0 e0       	ldi	r29, 0x00	; 0
    2f4a:	c0 e0       	ldi	r28, 0x00	; 0
    2f4c:	04 c0       	rjmp	.+8      	; 0x2f56 <Print::write(unsigned char const*, unsigned int)+0x2a>
    2f4e:	21 96       	adiw	r28, 0x01	; 1
    2f50:	cc 16       	cp	r12, r28
    2f52:	dd 06       	cpc	r13, r29
    2f54:	69 f0       	breq	.+26     	; 0x2f70 <Print::write(unsigned char const*, unsigned int)+0x44>
    2f56:	d7 01       	movw	r26, r14
    2f58:	6d 91       	ld	r22, X+
    2f5a:	7d 01       	movw	r14, r26
    2f5c:	d8 01       	movw	r26, r16
    2f5e:	ed 91       	ld	r30, X+
    2f60:	fc 91       	ld	r31, X
    2f62:	01 90       	ld	r0, Z+
    2f64:	f0 81       	ld	r31, Z
    2f66:	e0 2d       	mov	r30, r0
    2f68:	c8 01       	movw	r24, r16
    2f6a:	09 95       	icall
    2f6c:	89 2b       	or	r24, r25
    2f6e:	79 f7       	brne	.-34     	; 0x2f4e <Print::write(unsigned char const*, unsigned int)+0x22>
    2f70:	ce 01       	movw	r24, r28
    2f72:	df 91       	pop	r29
    2f74:	cf 91       	pop	r28
    2f76:	1f 91       	pop	r17
    2f78:	0f 91       	pop	r16
    2f7a:	ff 90       	pop	r15
    2f7c:	ef 90       	pop	r14
    2f7e:	df 90       	pop	r13
    2f80:	cf 90       	pop	r12
    2f82:	08 95       	ret
    2f84:	d0 e0       	ldi	r29, 0x00	; 0
    2f86:	c0 e0       	ldi	r28, 0x00	; 0
    2f88:	f3 cf       	rjmp	.-26     	; 0x2f70 <Print::write(unsigned char const*, unsigned int)+0x44>

00002f8a <Print::print(__FlashStringHelper const*)>:
    2f8a:	ef 92       	push	r14
    2f8c:	ff 92       	push	r15
    2f8e:	0f 93       	push	r16
    2f90:	1f 93       	push	r17
    2f92:	cf 93       	push	r28
    2f94:	df 93       	push	r29
    2f96:	fb 01       	movw	r30, r22
    2f98:	64 91       	lpm	r22, Z
    2f9a:	66 23       	and	r22, r22
    2f9c:	f1 f0       	breq	.+60     	; 0x2fda <Print::print(__FlashStringHelper const*)+0x50>
    2f9e:	7f 01       	movw	r14, r30
    2fa0:	8c 01       	movw	r16, r24
    2fa2:	d0 e0       	ldi	r29, 0x00	; 0
    2fa4:	c0 e0       	ldi	r28, 0x00	; 0
    2fa6:	07 c0       	rjmp	.+14     	; 0x2fb6 <Print::print(__FlashStringHelper const*)+0x2c>
    2fa8:	21 96       	adiw	r28, 0x01	; 1
    2faa:	fe 01       	movw	r30, r28
    2fac:	ee 0d       	add	r30, r14
    2fae:	ff 1d       	adc	r31, r15
    2fb0:	64 91       	lpm	r22, Z
    2fb2:	66 23       	and	r22, r22
    2fb4:	51 f0       	breq	.+20     	; 0x2fca <Print::print(__FlashStringHelper const*)+0x40>
    2fb6:	d8 01       	movw	r26, r16
    2fb8:	ed 91       	ld	r30, X+
    2fba:	fc 91       	ld	r31, X
    2fbc:	01 90       	ld	r0, Z+
    2fbe:	f0 81       	ld	r31, Z
    2fc0:	e0 2d       	mov	r30, r0
    2fc2:	c8 01       	movw	r24, r16
    2fc4:	09 95       	icall
    2fc6:	89 2b       	or	r24, r25
    2fc8:	79 f7       	brne	.-34     	; 0x2fa8 <Print::print(__FlashStringHelper const*)+0x1e>
    2fca:	ce 01       	movw	r24, r28
    2fcc:	df 91       	pop	r29
    2fce:	cf 91       	pop	r28
    2fd0:	1f 91       	pop	r17
    2fd2:	0f 91       	pop	r16
    2fd4:	ff 90       	pop	r15
    2fd6:	ef 90       	pop	r14
    2fd8:	08 95       	ret
    2fda:	d0 e0       	ldi	r29, 0x00	; 0
    2fdc:	c0 e0       	ldi	r28, 0x00	; 0
    2fde:	f5 cf       	rjmp	.-22     	; 0x2fca <Print::print(__FlashStringHelper const*)+0x40>

00002fe0 <Print::printNumber(unsigned long, unsigned char)>:
    2fe0:	8f 92       	push	r8
    2fe2:	9f 92       	push	r9
    2fe4:	af 92       	push	r10
    2fe6:	bf 92       	push	r11
    2fe8:	ef 92       	push	r14
    2fea:	ff 92       	push	r15
    2fec:	0f 93       	push	r16
    2fee:	1f 93       	push	r17
    2ff0:	cf 93       	push	r28
    2ff2:	df 93       	push	r29
    2ff4:	cd b7       	in	r28, 0x3d	; 61
    2ff6:	de b7       	in	r29, 0x3e	; 62
    2ff8:	a1 97       	sbiw	r28, 0x21	; 33
    2ffa:	0f b6       	in	r0, 0x3f	; 63
    2ffc:	f8 94       	cli
    2ffe:	de bf       	out	0x3e, r29	; 62
    3000:	0f be       	out	0x3f, r0	; 63
    3002:	cd bf       	out	0x3d, r28	; 61
    3004:	7c 01       	movw	r14, r24
    3006:	fa 01       	movw	r30, r20
    3008:	cb 01       	movw	r24, r22
    300a:	19 a2       	std	Y+33, r1	; 0x21
    300c:	22 30       	cpi	r18, 0x02	; 2
    300e:	08 f4       	brcc	.+2      	; 0x3012 <Print::printNumber(unsigned long, unsigned char)+0x32>
    3010:	2a e0       	ldi	r18, 0x0A	; 10
    3012:	82 2e       	mov	r8, r18
    3014:	91 2c       	mov	r9, r1
    3016:	b1 2c       	mov	r11, r1
    3018:	a1 2c       	mov	r10, r1
    301a:	8e 01       	movw	r16, r28
    301c:	0f 5d       	subi	r16, 0xDF	; 223
    301e:	1f 4f       	sbci	r17, 0xFF	; 255
    3020:	08 c0       	rjmp	.+16     	; 0x3032 <Print::printNumber(unsigned long, unsigned char)+0x52>
    3022:	60 5d       	subi	r22, 0xD0	; 208
    3024:	d8 01       	movw	r26, r16
    3026:	6e 93       	st	-X, r22
    3028:	8d 01       	movw	r16, r26
    302a:	23 2b       	or	r18, r19
    302c:	24 2b       	or	r18, r20
    302e:	25 2b       	or	r18, r21
    3030:	89 f0       	breq	.+34     	; 0x3054 <Print::printNumber(unsigned long, unsigned char)+0x74>
    3032:	bf 01       	movw	r22, r30
    3034:	a5 01       	movw	r20, r10
    3036:	94 01       	movw	r18, r8
    3038:	0e 94 da 19 	call	0x33b4	; 0x33b4 <__udivmodsi4>
    303c:	f9 01       	movw	r30, r18
    303e:	ca 01       	movw	r24, r20
    3040:	6a 30       	cpi	r22, 0x0A	; 10
    3042:	7c f3       	brlt	.-34     	; 0x3022 <Print::printNumber(unsigned long, unsigned char)+0x42>
    3044:	69 5c       	subi	r22, 0xC9	; 201
    3046:	d8 01       	movw	r26, r16
    3048:	6e 93       	st	-X, r22
    304a:	8d 01       	movw	r16, r26
    304c:	23 2b       	or	r18, r19
    304e:	24 2b       	or	r18, r20
    3050:	25 2b       	or	r18, r21
    3052:	79 f7       	brne	.-34     	; 0x3032 <Print::printNumber(unsigned long, unsigned char)+0x52>
    3054:	90 e0       	ldi	r25, 0x00	; 0
    3056:	80 e0       	ldi	r24, 0x00	; 0
    3058:	10 97       	sbiw	r26, 0x00	; 0
    305a:	89 f0       	breq	.+34     	; 0x307e <Print::printNumber(unsigned long, unsigned char)+0x9e>
    305c:	fd 01       	movw	r30, r26
    305e:	01 90       	ld	r0, Z+
    3060:	00 20       	and	r0, r0
    3062:	e9 f7       	brne	.-6      	; 0x305e <Print::printNumber(unsigned long, unsigned char)+0x7e>
    3064:	31 97       	sbiw	r30, 0x01	; 1
    3066:	af 01       	movw	r20, r30
    3068:	4a 1b       	sub	r20, r26
    306a:	5b 0b       	sbc	r21, r27
    306c:	d7 01       	movw	r26, r14
    306e:	ed 91       	ld	r30, X+
    3070:	fc 91       	ld	r31, X
    3072:	02 80       	ldd	r0, Z+2	; 0x02
    3074:	f3 81       	ldd	r31, Z+3	; 0x03
    3076:	e0 2d       	mov	r30, r0
    3078:	b8 01       	movw	r22, r16
    307a:	c7 01       	movw	r24, r14
    307c:	09 95       	icall
    307e:	a1 96       	adiw	r28, 0x21	; 33
    3080:	0f b6       	in	r0, 0x3f	; 63
    3082:	f8 94       	cli
    3084:	de bf       	out	0x3e, r29	; 62
    3086:	0f be       	out	0x3f, r0	; 63
    3088:	cd bf       	out	0x3d, r28	; 61
    308a:	df 91       	pop	r29
    308c:	cf 91       	pop	r28
    308e:	1f 91       	pop	r17
    3090:	0f 91       	pop	r16
    3092:	ff 90       	pop	r15
    3094:	ef 90       	pop	r14
    3096:	bf 90       	pop	r11
    3098:	af 90       	pop	r10
    309a:	9f 90       	pop	r9
    309c:	8f 90       	pop	r8
    309e:	08 95       	ret

000030a0 <Print::print(long, int)>:
    30a0:	cf 92       	push	r12
    30a2:	df 92       	push	r13
    30a4:	ef 92       	push	r14
    30a6:	ff 92       	push	r15
    30a8:	0f 93       	push	r16
    30aa:	1f 93       	push	r17
    30ac:	cf 93       	push	r28
    30ae:	df 93       	push	r29
    30b0:	21 15       	cp	r18, r1
    30b2:	31 05       	cpc	r19, r1
    30b4:	81 f0       	breq	.+32     	; 0x30d6 <Print::print(long, int)+0x36>
    30b6:	2a 30       	cpi	r18, 0x0A	; 10
    30b8:	31 05       	cpc	r19, r1
    30ba:	19 f4       	brne	.+6      	; 0x30c2 <Print::print(long, int)+0x22>
    30bc:	2a e0       	ldi	r18, 0x0A	; 10
    30be:	77 fd       	sbrc	r23, 7
    30c0:	1a c0       	rjmp	.+52     	; 0x30f6 <Print::print(long, int)+0x56>
    30c2:	df 91       	pop	r29
    30c4:	cf 91       	pop	r28
    30c6:	1f 91       	pop	r17
    30c8:	0f 91       	pop	r16
    30ca:	ff 90       	pop	r15
    30cc:	ef 90       	pop	r14
    30ce:	df 90       	pop	r13
    30d0:	cf 90       	pop	r12
    30d2:	0c 94 f0 17 	jmp	0x2fe0	; 0x2fe0 <Print::printNumber(unsigned long, unsigned char)>
    30d6:	dc 01       	movw	r26, r24
    30d8:	ed 91       	ld	r30, X+
    30da:	fc 91       	ld	r31, X
    30dc:	01 90       	ld	r0, Z+
    30de:	f0 81       	ld	r31, Z
    30e0:	e0 2d       	mov	r30, r0
    30e2:	64 2f       	mov	r22, r20
    30e4:	df 91       	pop	r29
    30e6:	cf 91       	pop	r28
    30e8:	1f 91       	pop	r17
    30ea:	0f 91       	pop	r16
    30ec:	ff 90       	pop	r15
    30ee:	ef 90       	pop	r14
    30f0:	df 90       	pop	r13
    30f2:	cf 90       	pop	r12
    30f4:	09 94       	ijmp
    30f6:	6a 01       	movw	r12, r20
    30f8:	7b 01       	movw	r14, r22
    30fa:	ec 01       	movw	r28, r24
    30fc:	e8 81       	ld	r30, Y
    30fe:	f9 81       	ldd	r31, Y+1	; 0x01
    3100:	01 90       	ld	r0, Z+
    3102:	f0 81       	ld	r31, Z
    3104:	e0 2d       	mov	r30, r0
    3106:	6d e2       	ldi	r22, 0x2D	; 45
    3108:	09 95       	icall
    310a:	8c 01       	movw	r16, r24
    310c:	44 27       	eor	r20, r20
    310e:	55 27       	eor	r21, r21
    3110:	ba 01       	movw	r22, r20
    3112:	4c 19       	sub	r20, r12
    3114:	5d 09       	sbc	r21, r13
    3116:	6e 09       	sbc	r22, r14
    3118:	7f 09       	sbc	r23, r15
    311a:	2a e0       	ldi	r18, 0x0A	; 10
    311c:	ce 01       	movw	r24, r28
    311e:	0e 94 f0 17 	call	0x2fe0	; 0x2fe0 <Print::printNumber(unsigned long, unsigned char)>
    3122:	80 0f       	add	r24, r16
    3124:	91 1f       	adc	r25, r17
    3126:	df 91       	pop	r29
    3128:	cf 91       	pop	r28
    312a:	1f 91       	pop	r17
    312c:	0f 91       	pop	r16
    312e:	ff 90       	pop	r15
    3130:	ef 90       	pop	r14
    3132:	df 90       	pop	r13
    3134:	cf 90       	pop	r12
    3136:	08 95       	ret

00003138 <Print::print(int, int)>:
    3138:	9a 01       	movw	r18, r20
    313a:	ab 01       	movw	r20, r22
    313c:	77 0f       	add	r23, r23
    313e:	66 0b       	sbc	r22, r22
    3140:	77 0b       	sbc	r23, r23
    3142:	0c 94 50 18 	jmp	0x30a0	; 0x30a0 <Print::print(long, int)>

00003146 <Print::print(unsigned long, int)>:
    3146:	21 15       	cp	r18, r1
    3148:	31 05       	cpc	r19, r1
    314a:	41 f4       	brne	.+16     	; 0x315c <Print::print(unsigned long, int)+0x16>
    314c:	dc 01       	movw	r26, r24
    314e:	ed 91       	ld	r30, X+
    3150:	fc 91       	ld	r31, X
    3152:	01 90       	ld	r0, Z+
    3154:	f0 81       	ld	r31, Z
    3156:	e0 2d       	mov	r30, r0
    3158:	64 2f       	mov	r22, r20
    315a:	09 94       	ijmp
    315c:	0c 94 f0 17 	jmp	0x2fe0	; 0x2fe0 <Print::printNumber(unsigned long, unsigned char)>

00003160 <Print::print(unsigned char, int)>:
    3160:	9a 01       	movw	r18, r20
    3162:	46 2f       	mov	r20, r22
    3164:	50 e0       	ldi	r21, 0x00	; 0
    3166:	70 e0       	ldi	r23, 0x00	; 0
    3168:	60 e0       	ldi	r22, 0x00	; 0
    316a:	0c 94 a3 18 	jmp	0x3146	; 0x3146 <Print::print(unsigned long, int)>

0000316e <Print::print(unsigned int, int)>:
    316e:	9a 01       	movw	r18, r20
    3170:	ab 01       	movw	r20, r22
    3172:	70 e0       	ldi	r23, 0x00	; 0
    3174:	60 e0       	ldi	r22, 0x00	; 0
    3176:	0c 94 a3 18 	jmp	0x3146	; 0x3146 <Print::print(unsigned long, int)>

0000317a <__vector_23>:
    317a:	1f 92       	push	r1
    317c:	0f 92       	push	r0
    317e:	0f b6       	in	r0, 0x3f	; 63
    3180:	0f 92       	push	r0
    3182:	11 24       	eor	r1, r1
    3184:	2f 93       	push	r18
    3186:	3f 93       	push	r19
    3188:	8f 93       	push	r24
    318a:	9f 93       	push	r25
    318c:	af 93       	push	r26
    318e:	bf 93       	push	r27
    3190:	80 91 3b 05 	lds	r24, 0x053B	; 0x80053b <timer0_millis>
    3194:	90 91 3c 05 	lds	r25, 0x053C	; 0x80053c <timer0_millis+0x1>
    3198:	a0 91 3d 05 	lds	r26, 0x053D	; 0x80053d <timer0_millis+0x2>
    319c:	b0 91 3e 05 	lds	r27, 0x053E	; 0x80053e <timer0_millis+0x3>
    31a0:	30 91 3a 05 	lds	r19, 0x053A	; 0x80053a <timer0_fract>
    31a4:	23 e0       	ldi	r18, 0x03	; 3
    31a6:	23 0f       	add	r18, r19
    31a8:	2d 37       	cpi	r18, 0x7D	; 125
    31aa:	68 f1       	brcs	.+90     	; 0x3206 <__vector_23+0x8c>
    31ac:	26 e8       	ldi	r18, 0x86	; 134
    31ae:	23 0f       	add	r18, r19
    31b0:	02 96       	adiw	r24, 0x02	; 2
    31b2:	a1 1d       	adc	r26, r1
    31b4:	b1 1d       	adc	r27, r1
    31b6:	20 93 3a 05 	sts	0x053A, r18	; 0x80053a <timer0_fract>
    31ba:	80 93 3b 05 	sts	0x053B, r24	; 0x80053b <timer0_millis>
    31be:	90 93 3c 05 	sts	0x053C, r25	; 0x80053c <timer0_millis+0x1>
    31c2:	a0 93 3d 05 	sts	0x053D, r26	; 0x80053d <timer0_millis+0x2>
    31c6:	b0 93 3e 05 	sts	0x053E, r27	; 0x80053e <timer0_millis+0x3>
    31ca:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    31ce:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    31d2:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    31d6:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    31da:	01 96       	adiw	r24, 0x01	; 1
    31dc:	a1 1d       	adc	r26, r1
    31de:	b1 1d       	adc	r27, r1
    31e0:	80 93 3f 05 	sts	0x053F, r24	; 0x80053f <timer0_overflow_count>
    31e4:	90 93 40 05 	sts	0x0540, r25	; 0x800540 <timer0_overflow_count+0x1>
    31e8:	a0 93 41 05 	sts	0x0541, r26	; 0x800541 <timer0_overflow_count+0x2>
    31ec:	b0 93 42 05 	sts	0x0542, r27	; 0x800542 <timer0_overflow_count+0x3>
    31f0:	bf 91       	pop	r27
    31f2:	af 91       	pop	r26
    31f4:	9f 91       	pop	r25
    31f6:	8f 91       	pop	r24
    31f8:	3f 91       	pop	r19
    31fa:	2f 91       	pop	r18
    31fc:	0f 90       	pop	r0
    31fe:	0f be       	out	0x3f, r0	; 63
    3200:	0f 90       	pop	r0
    3202:	1f 90       	pop	r1
    3204:	18 95       	reti
    3206:	01 96       	adiw	r24, 0x01	; 1
    3208:	a1 1d       	adc	r26, r1
    320a:	b1 1d       	adc	r27, r1
    320c:	d4 cf       	rjmp	.-88     	; 0x31b6 <__vector_23+0x3c>

0000320e <delay>:
    320e:	8f 92       	push	r8
    3210:	9f 92       	push	r9
    3212:	af 92       	push	r10
    3214:	bf 92       	push	r11
    3216:	cf 92       	push	r12
    3218:	df 92       	push	r13
    321a:	ef 92       	push	r14
    321c:	ff 92       	push	r15
    321e:	4b 01       	movw	r8, r22
    3220:	5c 01       	movw	r10, r24
    3222:	9f b7       	in	r25, 0x3f	; 63
    3224:	f8 94       	cli
    3226:	c0 90 3f 05 	lds	r12, 0x053F	; 0x80053f <timer0_overflow_count>
    322a:	d0 90 40 05 	lds	r13, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    322e:	e0 90 41 05 	lds	r14, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    3232:	f0 90 42 05 	lds	r15, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    3236:	86 b5       	in	r24, 0x26	; 38
    3238:	a8 9b       	sbis	0x15, 0	; 21
    323a:	07 c0       	rjmp	.+14     	; 0x324a <delay+0x3c>
    323c:	8f 3f       	cpi	r24, 0xFF	; 255
    323e:	29 f0       	breq	.+10     	; 0x324a <delay+0x3c>
    3240:	2f ef       	ldi	r18, 0xFF	; 255
    3242:	c2 1a       	sub	r12, r18
    3244:	d2 0a       	sbc	r13, r18
    3246:	e2 0a       	sbc	r14, r18
    3248:	f2 0a       	sbc	r15, r18
    324a:	9f bf       	out	0x3f, r25	; 63
    324c:	fe 2c       	mov	r15, r14
    324e:	ed 2c       	mov	r14, r13
    3250:	dc 2c       	mov	r13, r12
    3252:	cc 24       	eor	r12, r12
    3254:	c8 0e       	add	r12, r24
    3256:	d1 1c       	adc	r13, r1
    3258:	e1 1c       	adc	r14, r1
    325a:	f1 1c       	adc	r15, r1
    325c:	cc 0c       	add	r12, r12
    325e:	dd 1c       	adc	r13, r13
    3260:	ee 1c       	adc	r14, r14
    3262:	ff 1c       	adc	r15, r15
    3264:	cc 0c       	add	r12, r12
    3266:	dd 1c       	adc	r13, r13
    3268:	ee 1c       	adc	r14, r14
    326a:	ff 1c       	adc	r15, r15
    326c:	81 14       	cp	r8, r1
    326e:	91 04       	cpc	r9, r1
    3270:	a1 04       	cpc	r10, r1
    3272:	b1 04       	cpc	r11, r1
    3274:	09 f4       	brne	.+2      	; 0x3278 <delay+0x6a>
    3276:	3e c0       	rjmp	.+124    	; 0x32f4 <delay+0xe6>
    3278:	0e 94 d9 19 	call	0x33b2	; 0x33b2 <yield>
    327c:	3f b7       	in	r19, 0x3f	; 63
    327e:	f8 94       	cli
    3280:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    3284:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    3288:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    328c:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    3290:	26 b5       	in	r18, 0x26	; 38
    3292:	a8 9b       	sbis	0x15, 0	; 21
    3294:	05 c0       	rjmp	.+10     	; 0x32a0 <delay+0x92>
    3296:	2f 3f       	cpi	r18, 0xFF	; 255
    3298:	19 f0       	breq	.+6      	; 0x32a0 <delay+0x92>
    329a:	01 96       	adiw	r24, 0x01	; 1
    329c:	a1 1d       	adc	r26, r1
    329e:	b1 1d       	adc	r27, r1
    32a0:	3f bf       	out	0x3f, r19	; 63
    32a2:	ba 2f       	mov	r27, r26
    32a4:	a9 2f       	mov	r26, r25
    32a6:	98 2f       	mov	r25, r24
    32a8:	88 27       	eor	r24, r24
    32aa:	82 0f       	add	r24, r18
    32ac:	91 1d       	adc	r25, r1
    32ae:	a1 1d       	adc	r26, r1
    32b0:	b1 1d       	adc	r27, r1
    32b2:	88 0f       	add	r24, r24
    32b4:	99 1f       	adc	r25, r25
    32b6:	aa 1f       	adc	r26, r26
    32b8:	bb 1f       	adc	r27, r27
    32ba:	88 0f       	add	r24, r24
    32bc:	99 1f       	adc	r25, r25
    32be:	aa 1f       	adc	r26, r26
    32c0:	bb 1f       	adc	r27, r27
    32c2:	8c 19       	sub	r24, r12
    32c4:	9d 09       	sbc	r25, r13
    32c6:	ae 09       	sbc	r26, r14
    32c8:	bf 09       	sbc	r27, r15
    32ca:	88 3e       	cpi	r24, 0xE8	; 232
    32cc:	93 40       	sbci	r25, 0x03	; 3
    32ce:	a1 05       	cpc	r26, r1
    32d0:	b1 05       	cpc	r27, r1
    32d2:	90 f2       	brcs	.-92     	; 0x3278 <delay+0x6a>
    32d4:	81 e0       	ldi	r24, 0x01	; 1
    32d6:	88 1a       	sub	r8, r24
    32d8:	91 08       	sbc	r9, r1
    32da:	a1 08       	sbc	r10, r1
    32dc:	b1 08       	sbc	r11, r1
    32de:	28 ee       	ldi	r18, 0xE8	; 232
    32e0:	c2 0e       	add	r12, r18
    32e2:	23 e0       	ldi	r18, 0x03	; 3
    32e4:	d2 1e       	adc	r13, r18
    32e6:	e1 1c       	adc	r14, r1
    32e8:	f1 1c       	adc	r15, r1
    32ea:	81 14       	cp	r8, r1
    32ec:	91 04       	cpc	r9, r1
    32ee:	a1 04       	cpc	r10, r1
    32f0:	b1 04       	cpc	r11, r1
    32f2:	21 f6       	brne	.-120    	; 0x327c <delay+0x6e>
    32f4:	ff 90       	pop	r15
    32f6:	ef 90       	pop	r14
    32f8:	df 90       	pop	r13
    32fa:	cf 90       	pop	r12
    32fc:	bf 90       	pop	r11
    32fe:	af 90       	pop	r10
    3300:	9f 90       	pop	r9
    3302:	8f 90       	pop	r8
    3304:	08 95       	ret

00003306 <init>:
    3306:	78 94       	sei
    3308:	84 b5       	in	r24, 0x24	; 36
    330a:	82 60       	ori	r24, 0x02	; 2
    330c:	84 bd       	out	0x24, r24	; 36
    330e:	84 b5       	in	r24, 0x24	; 36
    3310:	81 60       	ori	r24, 0x01	; 1
    3312:	84 bd       	out	0x24, r24	; 36
    3314:	85 b5       	in	r24, 0x25	; 37
    3316:	82 60       	ori	r24, 0x02	; 2
    3318:	85 bd       	out	0x25, r24	; 37
    331a:	85 b5       	in	r24, 0x25	; 37
    331c:	81 60       	ori	r24, 0x01	; 1
    331e:	85 bd       	out	0x25, r24	; 37
    3320:	ee e6       	ldi	r30, 0x6E	; 110
    3322:	f0 e0       	ldi	r31, 0x00	; 0
    3324:	80 81       	ld	r24, Z
    3326:	81 60       	ori	r24, 0x01	; 1
    3328:	80 83       	st	Z, r24
    332a:	e1 e8       	ldi	r30, 0x81	; 129
    332c:	f0 e0       	ldi	r31, 0x00	; 0
    332e:	10 82       	st	Z, r1
    3330:	80 81       	ld	r24, Z
    3332:	82 60       	ori	r24, 0x02	; 2
    3334:	80 83       	st	Z, r24
    3336:	80 81       	ld	r24, Z
    3338:	81 60       	ori	r24, 0x01	; 1
    333a:	80 83       	st	Z, r24
    333c:	e0 e8       	ldi	r30, 0x80	; 128
    333e:	f0 e0       	ldi	r31, 0x00	; 0
    3340:	80 81       	ld	r24, Z
    3342:	81 60       	ori	r24, 0x01	; 1
    3344:	80 83       	st	Z, r24
    3346:	e1 e9       	ldi	r30, 0x91	; 145
    3348:	f0 e0       	ldi	r31, 0x00	; 0
    334a:	80 81       	ld	r24, Z
    334c:	82 60       	ori	r24, 0x02	; 2
    334e:	80 83       	st	Z, r24
    3350:	80 81       	ld	r24, Z
    3352:	81 60       	ori	r24, 0x01	; 1
    3354:	80 83       	st	Z, r24
    3356:	e0 e9       	ldi	r30, 0x90	; 144
    3358:	f0 e0       	ldi	r31, 0x00	; 0
    335a:	80 81       	ld	r24, Z
    335c:	81 60       	ori	r24, 0x01	; 1
    335e:	80 83       	st	Z, r24
    3360:	e1 ec       	ldi	r30, 0xC1	; 193
    3362:	f0 e0       	ldi	r31, 0x00	; 0
    3364:	80 81       	ld	r24, Z
    3366:	84 60       	ori	r24, 0x04	; 4
    3368:	80 83       	st	Z, r24
    336a:	80 81       	ld	r24, Z
    336c:	82 60       	ori	r24, 0x02	; 2
    336e:	80 83       	st	Z, r24
    3370:	80 81       	ld	r24, Z
    3372:	81 60       	ori	r24, 0x01	; 1
    3374:	80 83       	st	Z, r24
    3376:	e3 ec       	ldi	r30, 0xC3	; 195
    3378:	f0 e0       	ldi	r31, 0x00	; 0
    337a:	80 81       	ld	r24, Z
    337c:	81 60       	ori	r24, 0x01	; 1
    337e:	80 83       	st	Z, r24
    3380:	e0 ec       	ldi	r30, 0xC0	; 192
    3382:	f0 e0       	ldi	r31, 0x00	; 0
    3384:	80 81       	ld	r24, Z
    3386:	82 60       	ori	r24, 0x02	; 2
    3388:	80 83       	st	Z, r24
    338a:	e2 ec       	ldi	r30, 0xC2	; 194
    338c:	f0 e0       	ldi	r31, 0x00	; 0
    338e:	80 81       	ld	r24, Z
    3390:	81 60       	ori	r24, 0x01	; 1
    3392:	80 83       	st	Z, r24
    3394:	ea e7       	ldi	r30, 0x7A	; 122
    3396:	f0 e0       	ldi	r31, 0x00	; 0
    3398:	80 81       	ld	r24, Z
    339a:	84 60       	ori	r24, 0x04	; 4
    339c:	80 83       	st	Z, r24
    339e:	80 81       	ld	r24, Z
    33a0:	82 60       	ori	r24, 0x02	; 2
    33a2:	80 83       	st	Z, r24
    33a4:	80 81       	ld	r24, Z
    33a6:	81 60       	ori	r24, 0x01	; 1
    33a8:	80 83       	st	Z, r24
    33aa:	80 81       	ld	r24, Z
    33ac:	80 68       	ori	r24, 0x80	; 128
    33ae:	80 83       	st	Z, r24
    33b0:	08 95       	ret

000033b2 <yield>:
    33b2:	08 95       	ret

000033b4 <__udivmodsi4>:
    33b4:	a1 e2       	ldi	r26, 0x21	; 33
    33b6:	1a 2e       	mov	r1, r26
    33b8:	aa 1b       	sub	r26, r26
    33ba:	bb 1b       	sub	r27, r27
    33bc:	fd 01       	movw	r30, r26
    33be:	0d c0       	rjmp	.+26     	; 0x33da <__udivmodsi4_ep>

000033c0 <__udivmodsi4_loop>:
    33c0:	aa 1f       	adc	r26, r26
    33c2:	bb 1f       	adc	r27, r27
    33c4:	ee 1f       	adc	r30, r30
    33c6:	ff 1f       	adc	r31, r31
    33c8:	a2 17       	cp	r26, r18
    33ca:	b3 07       	cpc	r27, r19
    33cc:	e4 07       	cpc	r30, r20
    33ce:	f5 07       	cpc	r31, r21
    33d0:	20 f0       	brcs	.+8      	; 0x33da <__udivmodsi4_ep>
    33d2:	a2 1b       	sub	r26, r18
    33d4:	b3 0b       	sbc	r27, r19
    33d6:	e4 0b       	sbc	r30, r20
    33d8:	f5 0b       	sbc	r31, r21

000033da <__udivmodsi4_ep>:
    33da:	66 1f       	adc	r22, r22
    33dc:	77 1f       	adc	r23, r23
    33de:	88 1f       	adc	r24, r24
    33e0:	99 1f       	adc	r25, r25
    33e2:	1a 94       	dec	r1
    33e4:	69 f7       	brne	.-38     	; 0x33c0 <__udivmodsi4_loop>
    33e6:	60 95       	com	r22
    33e8:	70 95       	com	r23
    33ea:	80 95       	com	r24
    33ec:	90 95       	com	r25
    33ee:	9b 01       	movw	r18, r22
    33f0:	ac 01       	movw	r20, r24
    33f2:	bd 01       	movw	r22, r26
    33f4:	cf 01       	movw	r24, r30
    33f6:	08 95       	ret

000033f8 <__tablejump2__>:
    33f8:	ee 0f       	add	r30, r30
    33fa:	ff 1f       	adc	r31, r31
    33fc:	05 90       	lpm	r0, Z+
    33fe:	f4 91       	lpm	r31, Z
    3400:	e0 2d       	mov	r30, r0
    3402:	09 94       	ijmp

00003404 <_exit>:
    3404:	f8 94       	cli

00003406 <__stop_program>:
    3406:	ff cf       	rjmp	.-2      	; 0x3406 <__stop_program>
