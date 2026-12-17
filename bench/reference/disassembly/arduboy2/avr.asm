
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
      5c:	0c 94 3e 20 	jmp	0x407c	; 0x407c <__vector_23>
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
     68e:	ec 03       	fmulsu	r22, r20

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
     6a2:	ea e5       	ldi	r30, 0x5A	; 90
     6a4:	f3 e4       	ldi	r31, 0x43	; 67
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
     6ce:	0e 94 a5 21 	call	0x434a	; 0x434a <__tablejump2__>
     6d2:	c7 34       	cpi	r28, 0x47	; 71
     6d4:	d1 07       	cpc	r29, r17
     6d6:	c9 f7       	brne	.-14     	; 0x6ca <__do_global_ctors+0x8>
     6d8:	0e 94 72 03 	call	0x6e4	; 0x6e4 <main>
     6dc:	0c 94 ab 21 	jmp	0x4356	; 0x4356 <_exit>

000006e0 <__bad_interrupt>:
     6e0:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

000006e4 <main>:
     6e4:	0e 94 04 21 	call	0x4208	; 0x4208 <init>
     6e8:	0e 94 97 19 	call	0x332e	; 0x332e <Arduboy2Core::boot()>
     6ec:	98 95       	break
     6ee:	98 95       	break
     6f0:	0e 94 f5 03 	call	0x7ea	; 0x7ea <button_press()>
     6f4:	81 11       	cpse	r24, r1
     6f6:	03 c0       	rjmp	.+6      	; 0x6fe <main+0x1a>
     6f8:	81 e0       	ldi	r24, 0x01	; 1
     6fa:	90 e0       	ldi	r25, 0x00	; 0
     6fc:	08 95       	ret
     6fe:	0e 94 2a 04 	call	0x854	; 0x854 <button_release()>
     702:	88 23       	and	r24, r24
     704:	c9 f3       	breq	.-14     	; 0x6f8 <main+0x14>
     706:	0e 94 47 04 	call	0x88e	; 0x88e <enemy_turn()>
     70a:	88 23       	and	r24, r24
     70c:	a9 f3       	breq	.-22     	; 0x6f8 <main+0x14>
     70e:	0e 94 23 05 	call	0xa46	; 0xa46 <platform_physics()>
     712:	88 23       	and	r24, r24
     714:	89 f3       	breq	.-30     	; 0x6f8 <main+0x14>
     716:	0e 94 d7 05 	call	0xbae	; 0xbae <particle_update()>
     71a:	88 23       	and	r24, r24
     71c:	69 f3       	breq	.-38     	; 0x6f8 <main+0x14>
     71e:	0e 94 66 06 	call	0xccc	; 0xccc <tile_background()>
     722:	88 23       	and	r24, r24
     724:	49 f3       	breq	.-46     	; 0x6f8 <main+0x14>
     726:	0e 94 b3 06 	call	0xd66	; 0xd66 <animated_actors()>
     72a:	88 23       	and	r24, r24
     72c:	29 f3       	breq	.-54     	; 0x6f8 <main+0x14>
     72e:	0e 94 ea 06 	call	0xdd4	; 0xdd4 <sprite_effects()>
     732:	88 23       	and	r24, r24
     734:	09 f3       	breq	.-62     	; 0x6f8 <main+0x14>
     736:	0e 94 34 07 	call	0xe68	; 0xe68 <separate_masks()>
     73a:	88 23       	and	r24, r24
     73c:	e9 f2       	breq	.-70     	; 0x6f8 <main+0x14>
     73e:	0e 94 73 07 	call	0xee6	; 0xee6 <raw_bitmaps()>
     742:	88 23       	and	r24, r24
     744:	c9 f2       	breq	.-78     	; 0x6f8 <main+0x14>
     746:	0e 94 c2 07 	call	0xf84	; 0xf84 <vector_hud()>
     74a:	88 23       	and	r24, r24
     74c:	a9 f2       	breq	.-86     	; 0x6f8 <main+0x14>
     74e:	0e 94 28 08 	call	0x1050	; 0x1050 <score_text()>
     752:	88 23       	and	r24, r24
     754:	89 f2       	breq	.-94     	; 0x6f8 <main+0x14>
     756:	0e 94 c5 08 	call	0x118a	; 0x118a <dialog_text()>
     75a:	88 23       	and	r24, r24
     75c:	69 f2       	breq	.-102    	; 0x6f8 <main+0x14>
     75e:	0e 94 eb 08 	call	0x11d6	; 0x11d6 <title_text()>
     762:	88 23       	and	r24, r24
     764:	49 f2       	breq	.-110    	; 0x6f8 <main+0x14>
     766:	0e 94 2b 09 	call	0x1256	; 0x1256 <display_transfer()>
     76a:	88 23       	and	r24, r24
     76c:	29 f2       	breq	.-118    	; 0x6f8 <main+0x14>
     76e:	0e 94 51 09 	call	0x12a2	; 0x12a2 <game_frame()>
     772:	88 23       	and	r24, r24
     774:	09 f2       	breq	.-126    	; 0x6f8 <main+0x14>
     776:	0e 94 21 0a 	call	0x1442	; 0x1442 <framebuffer_fill()>
     77a:	88 23       	and	r24, r24
     77c:	09 f4       	brne	.+2      	; 0x780 <main+0x9c>
     77e:	bc cf       	rjmp	.-136    	; 0x6f8 <main+0x14>
     780:	0e 94 42 0a 	call	0x1484	; 0x1484 <outline_triangles()>
     784:	88 23       	and	r24, r24
     786:	09 f4       	brne	.+2      	; 0x78a <main+0xa6>
     788:	b7 cf       	rjmp	.-146    	; 0x6f8 <main+0x14>
     78a:	0e 94 c1 0a 	call	0x1582	; 0x1582 <filled_triangles()>
     78e:	88 23       	and	r24, r24
     790:	09 f4       	brne	.+2      	; 0x794 <main+0xb0>
     792:	b2 cf       	rjmp	.-156    	; 0x6f8 <main+0x14>
     794:	0e 94 40 0b 	call	0x1680	; 0x1680 <outline_circles()>
     798:	88 23       	and	r24, r24
     79a:	09 f4       	brne	.+2      	; 0x79e <main+0xba>
     79c:	ad cf       	rjmp	.-166    	; 0x6f8 <main+0x14>
     79e:	0e 94 ab 0b 	call	0x1756	; 0x1756 <filled_circles()>
     7a2:	88 23       	and	r24, r24
     7a4:	09 f4       	brne	.+2      	; 0x7a8 <main+0xc4>
     7a6:	a8 cf       	rjmp	.-176    	; 0x6f8 <main+0x14>
     7a8:	0e 94 16 0c 	call	0x182c	; 0x182c <outline_rounded_rectangles()>
     7ac:	88 23       	and	r24, r24
     7ae:	09 f4       	brne	.+2      	; 0x7b2 <main+0xce>
     7b0:	a3 cf       	rjmp	.-186    	; 0x6f8 <main+0x14>
     7b2:	0e 94 85 0c 	call	0x190a	; 0x190a <filled_rounded_rectangles()>
     7b6:	88 23       	and	r24, r24
     7b8:	09 f4       	brne	.+2      	; 0x7bc <main+0xd8>
     7ba:	9e cf       	rjmp	.-196    	; 0x6f8 <main+0x14>
     7bc:	0e 94 f4 0c 	call	0x19e8	; 0x19e8 <outline_rectangles()>
     7c0:	88 23       	and	r24, r24
     7c2:	09 f4       	brne	.+2      	; 0x7c6 <main+0xe2>
     7c4:	99 cf       	rjmp	.-206    	; 0x6f8 <main+0x14>
     7c6:	0e 94 5d 0d 	call	0x1aba	; 0x1aba <filled_rectangles()>
     7ca:	88 23       	and	r24, r24
     7cc:	09 f4       	brne	.+2      	; 0x7d0 <main+0xec>
     7ce:	94 cf       	rjmp	.-216    	; 0x6f8 <main+0x14>
     7d0:	98 95       	break
     7d2:	90 e0       	ldi	r25, 0x00	; 0
     7d4:	80 e0       	ldi	r24, 0x00	; 0
     7d6:	08 95       	ret

000007d8 <_GLOBAL__sub_I_arduboy>:
     7d8:	e8 e2       	ldi	r30, 0x28	; 40
     7da:	f1 e0       	ldi	r31, 0x01	; 1
     7dc:	13 82       	std	Z+3, r1	; 0x03
     7de:	12 82       	std	Z+2, r1	; 0x02
     7e0:	8f e1       	ldi	r24, 0x1F	; 31
     7e2:	91 e0       	ldi	r25, 0x01	; 1
     7e4:	91 83       	std	Z+1, r25	; 0x01
     7e6:	80 83       	st	Z, r24
     7e8:	08 95       	ret

000007ea <button_press()>:
     7ea:	cf 93       	push	r28
     7ec:	0e 94 7a 17 	call	0x2ef4	; 0x2ef4 <Arduboy2Base::pollButtons()>
     7f0:	98 95       	break
     7f2:	0e 94 7a 17 	call	0x2ef4	; 0x2ef4 <Arduboy2Base::pollButtons()>
     7f6:	80 e4       	ldi	r24, 0x40	; 64
     7f8:	0e 94 5b 17 	call	0x2eb6	; 0x2eb6 <Arduboy2Base::pressed(unsigned char)>
     7fc:	c0 e0       	ldi	r28, 0x00	; 0
     7fe:	81 11       	cpse	r24, r1
     800:	14 c0       	rjmp	.+40     	; 0x82a <button_press()+0x40>
     802:	88 e0       	ldi	r24, 0x08	; 8
     804:	0e 94 83 17 	call	0x2f06	; 0x2f06 <Arduboy2Base::justPressed(unsigned char)>
     808:	81 11       	cpse	r24, r1
     80a:	18 c0       	rjmp	.+48     	; 0x83c <button_press()+0x52>
     80c:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
     810:	88 34       	cpi	r24, 0x48	; 72
     812:	f1 f0       	breq	.+60     	; 0x850 <button_press()+0x66>
     814:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     818:	98 95       	break
     81a:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     81e:	81 e0       	ldi	r24, 0x01	; 1
     820:	97 30       	cpi	r25, 0x07	; 7
     822:	09 f0       	breq	.+2      	; 0x826 <button_press()+0x3c>
     824:	80 e0       	ldi	r24, 0x00	; 0
     826:	cf 91       	pop	r28
     828:	08 95       	ret
     82a:	80 e2       	ldi	r24, 0x20	; 32
     82c:	0e 94 70 17 	call	0x2ee0	; 0x2ee0 <Arduboy2Base::notPressed(unsigned char)>
     830:	c8 2f       	mov	r28, r24
     832:	88 e0       	ldi	r24, 0x08	; 8
     834:	0e 94 83 17 	call	0x2f06	; 0x2f06 <Arduboy2Base::justPressed(unsigned char)>
     838:	88 23       	and	r24, r24
     83a:	41 f3       	breq	.-48     	; 0x80c <button_press()+0x22>
     83c:	8c e0       	ldi	r24, 0x0C	; 12
     83e:	0e 94 66 17 	call	0x2ecc	; 0x2ecc <Arduboy2Base::anyPressed(unsigned char)>
     842:	88 23       	and	r24, r24
     844:	19 f3       	breq	.-58     	; 0x80c <button_press()+0x22>
     846:	c2 60       	ori	r28, 0x02	; 2
     848:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
     84c:	88 34       	cpi	r24, 0x48	; 72
     84e:	11 f7       	brne	.-60     	; 0x814 <button_press()+0x2a>
     850:	c4 60       	ori	r28, 0x04	; 4
     852:	e0 cf       	rjmp	.-64     	; 0x814 <button_press()+0x2a>

00000854 <button_release()>:
     854:	cf 93       	push	r28
     856:	98 95       	break
     858:	0e 94 7a 17 	call	0x2ef4	; 0x2ef4 <Arduboy2Base::pollButtons()>
     85c:	88 e0       	ldi	r24, 0x08	; 8
     85e:	0e 94 8f 17 	call	0x2f1e	; 0x2f1e <Arduboy2Base::justReleased(unsigned char)>
     862:	c8 2f       	mov	r28, r24
     864:	80 e4       	ldi	r24, 0x40	; 64
     866:	0e 94 8f 17 	call	0x2f1e	; 0x2f1e <Arduboy2Base::justReleased(unsigned char)>
     86a:	81 11       	cpse	r24, r1
     86c:	c2 60       	ori	r28, 0x02	; 2
     86e:	88 e4       	ldi	r24, 0x48	; 72
     870:	0e 94 70 17 	call	0x2ee0	; 0x2ee0 <Arduboy2Base::notPressed(unsigned char)>
     874:	81 11       	cpse	r24, r1
     876:	c4 60       	ori	r28, 0x04	; 4
     878:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     87c:	98 95       	break
     87e:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     882:	81 e0       	ldi	r24, 0x01	; 1
     884:	97 30       	cpi	r25, 0x07	; 7
     886:	09 f0       	breq	.+2      	; 0x88a <button_release()+0x36>
     888:	80 e0       	ldi	r24, 0x00	; 0
     88a:	cf 91       	pop	r28
     88c:	08 95       	ret

0000088e <enemy_turn()>:
     88e:	2f 92       	push	r2
     890:	3f 92       	push	r3
     892:	4f 92       	push	r4
     894:	5f 92       	push	r5
     896:	6f 92       	push	r6
     898:	7f 92       	push	r7
     89a:	8f 92       	push	r8
     89c:	9f 92       	push	r9
     89e:	af 92       	push	r10
     8a0:	bf 92       	push	r11
     8a2:	cf 92       	push	r12
     8a4:	df 92       	push	r13
     8a6:	ef 92       	push	r14
     8a8:	ff 92       	push	r15
     8aa:	0f 93       	push	r16
     8ac:	1f 93       	push	r17
     8ae:	cf 93       	push	r28
     8b0:	df 93       	push	r29
     8b2:	cd b7       	in	r28, 0x3d	; 61
     8b4:	de b7       	in	r29, 0x3e	; 62
     8b6:	c8 54       	subi	r28, 0x48	; 72
     8b8:	d1 09       	sbc	r29, r1
     8ba:	0f b6       	in	r0, 0x3f	; 63
     8bc:	f8 94       	cli
     8be:	de bf       	out	0x3e, r29	; 62
     8c0:	0f be       	out	0x3f, r0	; 63
     8c2:	cd bf       	out	0x3d, r28	; 61
     8c4:	fe 01       	movw	r30, r28
     8c6:	31 96       	adiw	r30, 0x01	; 1
     8c8:	50 e0       	ldi	r21, 0x00	; 0
     8ca:	40 e0       	ldi	r20, 0x00	; 0
     8cc:	20 e0       	ldi	r18, 0x00	; 0
     8ce:	35 e0       	ldi	r19, 0x05	; 5
     8d0:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     8d4:	84 0f       	add	r24, r20
     8d6:	95 2f       	mov	r25, r21
     8d8:	91 1d       	adc	r25, r1
     8da:	91 83       	std	Z+1, r25	; 0x01
     8dc:	80 83       	st	Z, r24
     8de:	82 2f       	mov	r24, r18
     8e0:	83 70       	andi	r24, 0x03	; 3
     8e2:	83 9f       	mul	r24, r19
     8e4:	c0 01       	movw	r24, r0
     8e6:	11 24       	eor	r1, r1
     8e8:	45 96       	adiw	r24, 0x15	; 21
     8ea:	93 83       	std	Z+3, r25	; 0x03
     8ec:	82 83       	std	Z+2, r24	; 0x02
     8ee:	14 82       	std	Z+4, r1	; 0x04
     8f0:	15 82       	std	Z+5, r1	; 0x05
     8f2:	2f 5f       	subi	r18, 0xFF	; 255
     8f4:	4c 5f       	subi	r20, 0xFC	; 252
     8f6:	5f 4f       	sbci	r21, 0xFF	; 255
     8f8:	36 96       	adiw	r30, 0x06	; 6
     8fa:	2a 30       	cpi	r18, 0x0A	; 10
     8fc:	49 f7       	brne	.-46     	; 0x8d0 <enemy_turn()+0x42>
     8fe:	86 e0       	ldi	r24, 0x06	; 6
     900:	e9 e0       	ldi	r30, 0x09	; 9
     902:	f1 e0       	ldi	r31, 0x01	; 1
     904:	de 01       	movw	r26, r28
     906:	ad 5b       	subi	r26, 0xBD	; 189
     908:	bf 4f       	sbci	r27, 0xFF	; 255
     90a:	01 90       	ld	r0, Z+
     90c:	0d 92       	st	X+, r0
     90e:	8a 95       	dec	r24
     910:	e1 f7       	brne	.-8      	; 0x90a <enemy_turn()+0x7c>
     912:	98 95       	break
     914:	86 e0       	ldi	r24, 0x06	; 6
     916:	28 2e       	mov	r2, r24
     918:	91 2c       	mov	r9, r1
     91a:	81 2c       	mov	r8, r1
     91c:	81 e0       	ldi	r24, 0x01	; 1
     91e:	90 e0       	ldi	r25, 0x00	; 0
     920:	8c 0f       	add	r24, r28
     922:	9d 1f       	adc	r25, r29
     924:	cc 96       	adiw	r24, 0x3c	; 60
     926:	3c 01       	movw	r6, r24
     928:	95 e0       	ldi	r25, 0x05	; 5
     92a:	59 2e       	mov	r5, r25
     92c:	22 e3       	ldi	r18, 0x32	; 50
     92e:	a2 2e       	mov	r10, r18
     930:	31 2c       	mov	r3, r1
     932:	3e e1       	ldi	r19, 0x1E	; 30
     934:	b3 2e       	mov	r11, r19
     936:	41 2c       	mov	r4, r1
     938:	fe 01       	movw	r30, r28
     93a:	31 96       	adiw	r30, 0x01	; 1
     93c:	6f 01       	movw	r12, r30
     93e:	f6 01       	movw	r30, r12
     940:	20 81       	ld	r18, Z
     942:	31 81       	ldd	r19, Z+1	; 0x01
     944:	8f ef       	ldi	r24, 0xFF	; 255
     946:	9f ef       	ldi	r25, 0xFF	; 255
     948:	22 33       	cpi	r18, 0x32	; 50
     94a:	31 05       	cpc	r19, r1
     94c:	14 f4       	brge	.+4      	; 0x952 <enemy_turn()+0xc4>
     94e:	81 e0       	ldi	r24, 0x01	; 1
     950:	90 e0       	ldi	r25, 0x00	; 0
     952:	28 0f       	add	r18, r24
     954:	39 1f       	adc	r19, r25
     956:	f6 01       	movw	r30, r12
     958:	31 83       	std	Z+1, r19	; 0x01
     95a:	20 83       	st	Z, r18
     95c:	82 81       	ldd	r24, Z+2	; 0x02
     95e:	93 81       	ldd	r25, Z+3	; 0x03
     960:	4f ef       	ldi	r20, 0xFF	; 255
     962:	5f ef       	ldi	r21, 0xFF	; 255
     964:	8e 31       	cpi	r24, 0x1E	; 30
     966:	91 05       	cpc	r25, r1
     968:	14 f4       	brge	.+4      	; 0x96e <enemy_turn()+0xe0>
     96a:	41 e0       	ldi	r20, 0x01	; 1
     96c:	50 e0       	ldi	r21, 0x00	; 0
     96e:	84 0f       	add	r24, r20
     970:	95 1f       	adc	r25, r21
     972:	f6 01       	movw	r30, r12
     974:	93 83       	std	Z+3, r25	; 0x03
     976:	82 83       	std	Z+2, r24	; 0x02
     978:	42 2f       	mov	r20, r18
     97a:	3e af       	std	Y+62, r19	; 0x3e
     97c:	2d af       	std	Y+61, r18	; 0x3d
     97e:	68 2f       	mov	r22, r24
     980:	21 96       	adiw	r28, 0x01	; 1
     982:	9f af       	std	Y+63, r25	; 0x3f
     984:	8e af       	std	Y+62, r24	; 0x3e
     986:	21 97       	sbiw	r28, 0x01	; 1
     988:	22 96       	adiw	r28, 0x02	; 2
     98a:	5f ae       	std	Y+63, r5	; 0x3f
     98c:	22 97       	sbiw	r28, 0x02	; 2
     98e:	23 96       	adiw	r28, 0x03	; 3
     990:	5f ae       	std	Y+63, r5	; 0x3f
     992:	23 97       	sbiw	r28, 0x03	; 3
     994:	ea 2c       	mov	r14, r10
     996:	24 96       	adiw	r28, 0x04	; 4
     998:	af ae       	std	Y+63, r10	; 0x3f
     99a:	24 97       	sbiw	r28, 0x04	; 4
     99c:	25 96       	adiw	r28, 0x05	; 5
     99e:	3f ae       	std	Y+63, r3	; 0x3f
     9a0:	25 97       	sbiw	r28, 0x05	; 5
     9a2:	0b 2d       	mov	r16, r11
     9a4:	26 96       	adiw	r28, 0x06	; 6
     9a6:	bf ae       	std	Y+63, r11	; 0x3f
     9a8:	26 97       	sbiw	r28, 0x06	; 6
     9aa:	27 96       	adiw	r28, 0x07	; 7
     9ac:	4f ae       	std	Y+63, r4	; 0x3f
     9ae:	27 97       	sbiw	r28, 0x07	; 7
     9b0:	f3 2c       	mov	r15, r3
     9b2:	14 2d       	mov	r17, r4
     9b4:	28 96       	adiw	r28, 0x08	; 8
     9b6:	2f ad       	ldd	r18, Y+63	; 0x3f
     9b8:	28 97       	sbiw	r28, 0x08	; 8
     9ba:	29 96       	adiw	r28, 0x09	; 9
     9bc:	3f ad       	ldd	r19, Y+63	; 0x3f
     9be:	29 97       	sbiw	r28, 0x09	; 9
     9c0:	5e ad       	ldd	r21, Y+62	; 0x3e
     9c2:	21 96       	adiw	r28, 0x01	; 1
     9c4:	7f ad       	ldd	r23, Y+63	; 0x3f
     9c6:	21 97       	sbiw	r28, 0x01	; 1
     9c8:	85 e0       	ldi	r24, 0x05	; 5
     9ca:	95 e0       	ldi	r25, 0x05	; 5
     9cc:	0e 94 9b 17 	call	0x2f36	; 0x2f36 <Arduboy2Base::collide(Rect, Rect)>
     9d0:	88 23       	and	r24, r24
     9d2:	19 f0       	breq	.+6      	; 0x9da <enemy_turn()+0x14c>
     9d4:	ff ef       	ldi	r31, 0xFF	; 255
     9d6:	8f 1a       	sub	r8, r31
     9d8:	9f 0a       	sbc	r9, r31
     9da:	86 e0       	ldi	r24, 0x06	; 6
     9dc:	c8 0e       	add	r12, r24
     9de:	d1 1c       	adc	r13, r1
     9e0:	c6 14       	cp	r12, r6
     9e2:	d7 04       	cpc	r13, r7
     9e4:	09 f0       	breq	.+2      	; 0x9e8 <enemy_turn()+0x15a>
     9e6:	ab cf       	rjmp	.-170    	; 0x93e <enemy_turn()+0xb0>
     9e8:	2a 94       	dec	r2
     9ea:	21 10       	cpse	r2, r1
     9ec:	a5 cf       	rjmp	.-182    	; 0x938 <enemy_turn()+0xaa>
     9ee:	89 81       	ldd	r24, Y+1	; 0x01
     9f0:	9a 81       	ldd	r25, Y+2	; 0x02
     9f2:	88 0e       	add	r8, r24
     9f4:	99 1e       	adc	r9, r25
     9f6:	90 92 2d 01 	sts	0x012D, r9	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     9fa:	80 92 2c 01 	sts	0x012C, r8	; 0x80012c <(anonymous namespace)::logic_result>
     9fe:	98 95       	break
     a00:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     a04:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     a08:	81 e0       	ldi	r24, 0x01	; 1
     a0a:	2d 33       	cpi	r18, 0x3D	; 61
     a0c:	31 05       	cpc	r19, r1
     a0e:	09 f0       	breq	.+2      	; 0xa12 <__DATA_REGION_LENGTH__+0x12>
     a10:	80 e0       	ldi	r24, 0x00	; 0
     a12:	c8 5b       	subi	r28, 0xB8	; 184
     a14:	df 4f       	sbci	r29, 0xFF	; 255
     a16:	0f b6       	in	r0, 0x3f	; 63
     a18:	f8 94       	cli
     a1a:	de bf       	out	0x3e, r29	; 62
     a1c:	0f be       	out	0x3f, r0	; 63
     a1e:	cd bf       	out	0x3d, r28	; 61
     a20:	df 91       	pop	r29
     a22:	cf 91       	pop	r28
     a24:	1f 91       	pop	r17
     a26:	0f 91       	pop	r16
     a28:	ff 90       	pop	r15
     a2a:	ef 90       	pop	r14
     a2c:	df 90       	pop	r13
     a2e:	cf 90       	pop	r12
     a30:	bf 90       	pop	r11
     a32:	af 90       	pop	r10
     a34:	9f 90       	pop	r9
     a36:	8f 90       	pop	r8
     a38:	7f 90       	pop	r7
     a3a:	6f 90       	pop	r6
     a3c:	5f 90       	pop	r5
     a3e:	4f 90       	pop	r4
     a40:	3f 90       	pop	r3
     a42:	2f 90       	pop	r2
     a44:	08 95       	ret

00000a46 <platform_physics()>:
     a46:	2f 92       	push	r2
     a48:	3f 92       	push	r3
     a4a:	4f 92       	push	r4
     a4c:	5f 92       	push	r5
     a4e:	6f 92       	push	r6
     a50:	7f 92       	push	r7
     a52:	8f 92       	push	r8
     a54:	9f 92       	push	r9
     a56:	af 92       	push	r10
     a58:	bf 92       	push	r11
     a5a:	cf 92       	push	r12
     a5c:	df 92       	push	r13
     a5e:	ef 92       	push	r14
     a60:	ff 92       	push	r15
     a62:	0f 93       	push	r16
     a64:	1f 93       	push	r17
     a66:	cf 93       	push	r28
     a68:	df 93       	push	r29
     a6a:	cd b7       	in	r28, 0x3d	; 61
     a6c:	de b7       	in	r29, 0x3e	; 62
     a6e:	2c 97       	sbiw	r28, 0x0c	; 12
     a70:	0f b6       	in	r0, 0x3f	; 63
     a72:	f8 94       	cli
     a74:	de bf       	out	0x3e, r29	; 62
     a76:	0f be       	out	0x3f, r0	; 63
     a78:	cd bf       	out	0x3d, r28	; 61
     a7a:	80 90 00 01 	lds	r8, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     a7e:	80 e4       	ldi	r24, 0x40	; 64
     a80:	88 9e       	mul	r8, r24
     a82:	40 01       	movw	r8, r0
     a84:	11 24       	eor	r1, r1
     a86:	86 e0       	ldi	r24, 0x06	; 6
     a88:	ef e0       	ldi	r30, 0x0F	; 15
     a8a:	f1 e0       	ldi	r31, 0x01	; 1
     a8c:	de 01       	movw	r26, r28
     a8e:	17 96       	adiw	r26, 0x07	; 7
     a90:	01 90       	ld	r0, Z+
     a92:	0d 92       	st	X+, r0
     a94:	8a 95       	dec	r24
     a96:	e1 f7       	brne	.-8      	; 0xa90 <platform_physics()+0x4a>
     a98:	98 95       	break
     a9a:	48 e1       	ldi	r20, 0x18	; 24
     a9c:	54 2e       	mov	r5, r20
     a9e:	56 e0       	ldi	r21, 0x06	; 6
     aa0:	c5 2e       	mov	r12, r21
     aa2:	dd 24       	eor	r13, r13
     aa4:	da 94       	dec	r13
     aa6:	6c e6       	ldi	r22, 0x6C	; 108
     aa8:	66 2e       	mov	r6, r22
     aaa:	71 2c       	mov	r7, r1
     aac:	70 e8       	ldi	r23, 0x80	; 128
     aae:	a7 2e       	mov	r10, r23
     ab0:	7a e0       	ldi	r23, 0x0A	; 10
     ab2:	b7 2e       	mov	r11, r23
     ab4:	e6 e0       	ldi	r30, 0x06	; 6
     ab6:	2e 2e       	mov	r2, r30
     ab8:	f1 e3       	ldi	r31, 0x31	; 49
     aba:	4f 2e       	mov	r4, r31
     abc:	31 2c       	mov	r3, r1
     abe:	04 c0       	rjmp	.+8      	; 0xac8 <platform_physics()+0x82>
     ac0:	5a 94       	dec	r5
     ac2:	55 20       	and	r5, r5
     ac4:	09 f4       	brne	.+2      	; 0xac8 <platform_physics()+0x82>
     ac6:	4a c0       	rjmp	.+148    	; 0xb5c <__stack+0x5d>
     ac8:	86 0c       	add	r8, r6
     aca:	97 1c       	adc	r9, r7
     acc:	ac 0c       	add	r10, r12
     ace:	bd 1c       	adc	r11, r13
     ad0:	92 e2       	ldi	r25, 0x22	; 34
     ad2:	c9 0e       	add	r12, r25
     ad4:	d1 1c       	adc	r13, r1
     ad6:	89 e1       	ldi	r24, 0x19	; 25
     ad8:	68 16       	cp	r6, r24
     ada:	71 04       	cpc	r7, r1
     adc:	1c f0       	brlt	.+6      	; 0xae4 <platform_physics()+0x9e>
     ade:	93 e0       	ldi	r25, 0x03	; 3
     ae0:	69 1a       	sub	r6, r25
     ae2:	71 08       	sbc	r7, r1
     ae4:	1c 14       	cp	r1, r12
     ae6:	1d 04       	cpc	r1, r13
     ae8:	5c f7       	brge	.-42     	; 0xac0 <platform_physics()+0x7a>
     aea:	c4 01       	movw	r24, r8
     aec:	97 fc       	sbrc	r9, 7
     aee:	cf 96       	adiw	r24, 0x3f	; 63
     af0:	08 2e       	mov	r0, r24
     af2:	89 2f       	mov	r24, r25
     af4:	00 0c       	add	r0, r0
     af6:	88 1f       	adc	r24, r24
     af8:	99 0b       	sbc	r25, r25
     afa:	00 0c       	add	r0, r0
     afc:	88 1f       	adc	r24, r24
     afe:	99 1f       	adc	r25, r25
     b00:	9a 83       	std	Y+2, r25	; 0x02
     b02:	89 83       	std	Y+1, r24	; 0x01
     b04:	c5 01       	movw	r24, r10
     b06:	b7 fc       	sbrc	r11, 7
     b08:	cf 96       	adiw	r24, 0x3f	; 63
     b0a:	08 2e       	mov	r0, r24
     b0c:	89 2f       	mov	r24, r25
     b0e:	00 0c       	add	r0, r0
     b10:	88 1f       	adc	r24, r24
     b12:	99 0b       	sbc	r25, r25
     b14:	00 0c       	add	r0, r0
     b16:	88 1f       	adc	r24, r24
     b18:	99 1f       	adc	r25, r25
     b1a:	68 2f       	mov	r22, r24
     b1c:	9c 83       	std	Y+4, r25	; 0x04
     b1e:	8b 83       	std	Y+3, r24	; 0x03
     b20:	2d 82       	std	Y+5, r2	; 0x05
     b22:	87 e0       	ldi	r24, 0x07	; 7
     b24:	8e 83       	std	Y+6, r24	; 0x06
     b26:	04 2d       	mov	r16, r4
     b28:	49 86       	std	Y+9, r4	; 0x09
     b2a:	3a 86       	std	Y+10, r3	; 0x0a
     b2c:	ef 80       	ldd	r14, Y+7	; 0x07
     b2e:	f8 84       	ldd	r15, Y+8	; 0x08
     b30:	13 2d       	mov	r17, r3
     b32:	2b 85       	ldd	r18, Y+11	; 0x0b
     b34:	3c 85       	ldd	r19, Y+12	; 0x0c
     b36:	49 81       	ldd	r20, Y+1	; 0x01
     b38:	5a 81       	ldd	r21, Y+2	; 0x02
     b3a:	7c 81       	ldd	r23, Y+4	; 0x04
     b3c:	86 e0       	ldi	r24, 0x06	; 6
     b3e:	97 e0       	ldi	r25, 0x07	; 7
     b40:	0e 94 9b 17 	call	0x2f36	; 0x2f36 <Arduboy2Base::collide(Rect, Rect)>
     b44:	88 23       	and	r24, r24
     b46:	09 f4       	brne	.+2      	; 0xb4a <__stack+0x4b>
     b48:	bb cf       	rjmp	.-138    	; 0xac0 <platform_physics()+0x7a>
     b4a:	d1 2c       	mov	r13, r1
     b4c:	c1 2c       	mov	r12, r1
     b4e:	80 e8       	ldi	r24, 0x80	; 128
     b50:	a8 2e       	mov	r10, r24
     b52:	8a e0       	ldi	r24, 0x0A	; 10
     b54:	b8 2e       	mov	r11, r24
     b56:	5a 94       	dec	r5
     b58:	51 10       	cpse	r5, r1
     b5a:	b6 cf       	rjmp	.-148    	; 0xac8 <platform_physics()+0x82>
     b5c:	a8 0c       	add	r10, r8
     b5e:	b9 1c       	adc	r11, r9
     b60:	b0 92 2d 01 	sts	0x012D, r11	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b64:	a0 92 2c 01 	sts	0x012C, r10	; 0x80012c <(anonymous namespace)::logic_result>
     b68:	98 95       	break
     b6a:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     b6e:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b72:	81 e0       	ldi	r24, 0x01	; 1
     b74:	26 30       	cpi	r18, 0x06	; 6
     b76:	39 41       	sbci	r19, 0x19	; 25
     b78:	09 f0       	breq	.+2      	; 0xb7c <__stack+0x7d>
     b7a:	80 e0       	ldi	r24, 0x00	; 0
     b7c:	2c 96       	adiw	r28, 0x0c	; 12
     b7e:	0f b6       	in	r0, 0x3f	; 63
     b80:	f8 94       	cli
     b82:	de bf       	out	0x3e, r29	; 62
     b84:	0f be       	out	0x3f, r0	; 63
     b86:	cd bf       	out	0x3d, r28	; 61
     b88:	df 91       	pop	r29
     b8a:	cf 91       	pop	r28
     b8c:	1f 91       	pop	r17
     b8e:	0f 91       	pop	r16
     b90:	ff 90       	pop	r15
     b92:	ef 90       	pop	r14
     b94:	df 90       	pop	r13
     b96:	cf 90       	pop	r12
     b98:	bf 90       	pop	r11
     b9a:	af 90       	pop	r10
     b9c:	9f 90       	pop	r9
     b9e:	8f 90       	pop	r8
     ba0:	7f 90       	pop	r7
     ba2:	6f 90       	pop	r6
     ba4:	5f 90       	pop	r5
     ba6:	4f 90       	pop	r4
     ba8:	3f 90       	pop	r3
     baa:	2f 90       	pop	r2
     bac:	08 95       	ret

00000bae <particle_update()>:
     bae:	ef 92       	push	r14
     bb0:	ff 92       	push	r15
     bb2:	0f 93       	push	r16
     bb4:	1f 93       	push	r17
     bb6:	cf 93       	push	r28
     bb8:	df 93       	push	r29
     bba:	cd b7       	in	r28, 0x3d	; 61
     bbc:	de b7       	in	r29, 0x3e	; 62
     bbe:	c0 59       	subi	r28, 0x90	; 144
     bc0:	d1 09       	sbc	r29, r1
     bc2:	0f b6       	in	r0, 0x3f	; 63
     bc4:	f8 94       	cli
     bc6:	de bf       	out	0x3e, r29	; 62
     bc8:	0f be       	out	0x3f, r0	; 63
     bca:	cd bf       	out	0x3d, r28	; 61
     bcc:	8e 01       	movw	r16, r28
     bce:	0f 5f       	subi	r16, 0xFF	; 255
     bd0:	1f 4f       	sbci	r17, 0xFF	; 255
     bd2:	f8 01       	movw	r30, r16
     bd4:	90 e0       	ldi	r25, 0x00	; 0
     bd6:	5d ec       	ldi	r21, 0xCD	; 205
     bd8:	45 e2       	ldi	r20, 0x25	; 37
     bda:	30 91 00 01 	lds	r19, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     bde:	95 9f       	mul	r25, r21
     be0:	81 2d       	mov	r24, r1
     be2:	11 24       	eor	r1, r1
     be4:	86 95       	lsr	r24
     be6:	86 95       	lsr	r24
     be8:	28 2f       	mov	r18, r24
     bea:	22 0f       	add	r18, r18
     bec:	22 0f       	add	r18, r18
     bee:	82 0f       	add	r24, r18
     bf0:	29 2f       	mov	r18, r25
     bf2:	28 1b       	sub	r18, r24
     bf4:	82 2f       	mov	r24, r18
     bf6:	29 2f       	mov	r18, r25
     bf8:	26 95       	lsr	r18
     bfa:	26 95       	lsr	r18
     bfc:	23 0f       	add	r18, r19
     bfe:	33 27       	eor	r19, r19
     c00:	33 1f       	adc	r19, r19
     c02:	31 83       	std	Z+1, r19	; 0x01
     c04:	20 83       	st	Z, r18
     c06:	28 2f       	mov	r18, r24
     c08:	30 e0       	ldi	r19, 0x00	; 0
     c0a:	2c 5e       	subi	r18, 0xEC	; 236
     c0c:	3f 4f       	sbci	r19, 0xFF	; 255
     c0e:	33 83       	std	Z+3, r19	; 0x03
     c10:	22 83       	std	Z+2, r18	; 0x02
     c12:	94 9f       	mul	r25, r20
     c14:	21 2d       	mov	r18, r1
     c16:	11 24       	eor	r1, r1
     c18:	39 2f       	mov	r19, r25
     c1a:	32 1b       	sub	r19, r18
     c1c:	36 95       	lsr	r19
     c1e:	23 0f       	add	r18, r19
     c20:	26 95       	lsr	r18
     c22:	26 95       	lsr	r18
     c24:	32 2f       	mov	r19, r18
     c26:	33 0f       	add	r19, r19
     c28:	33 0f       	add	r19, r19
     c2a:	33 0f       	add	r19, r19
     c2c:	32 1b       	sub	r19, r18
     c2e:	23 2f       	mov	r18, r19
     c30:	39 2f       	mov	r19, r25
     c32:	32 1b       	sub	r19, r18
     c34:	23 2f       	mov	r18, r19
     c36:	23 50       	subi	r18, 0x03	; 3
     c38:	24 83       	std	Z+4, r18	; 0x04
     c3a:	84 50       	subi	r24, 0x04	; 4
     c3c:	85 83       	std	Z+5, r24	; 0x05
     c3e:	9f 5f       	subi	r25, 0xFF	; 255
     c40:	36 96       	adiw	r30, 0x06	; 6
     c42:	98 31       	cpi	r25, 0x18	; 24
     c44:	51 f6       	brne	.-108    	; 0xbda <particle_update()+0x2c>
     c46:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
     c4a:	98 95       	break
     c4c:	78 01       	movw	r14, r16
     c4e:	80 e9       	ldi	r24, 0x90	; 144
     c50:	e8 0e       	add	r14, r24
     c52:	f1 1c       	adc	r15, r1
     c54:	f8 01       	movw	r30, r16
     c56:	24 81       	ldd	r18, Z+4	; 0x04
     c58:	80 81       	ld	r24, Z
     c5a:	91 81       	ldd	r25, Z+1	; 0x01
     c5c:	82 0f       	add	r24, r18
     c5e:	91 1d       	adc	r25, r1
     c60:	27 fd       	sbrc	r18, 7
     c62:	9a 95       	dec	r25
     c64:	91 83       	std	Z+1, r25	; 0x01
     c66:	80 83       	st	Z, r24
     c68:	25 81       	ldd	r18, Z+5	; 0x05
     c6a:	2f 5f       	subi	r18, 0xFF	; 255
     c6c:	25 83       	std	Z+5, r18	; 0x05
     c6e:	62 81       	ldd	r22, Z+2	; 0x02
     c70:	73 81       	ldd	r23, Z+3	; 0x03
     c72:	62 0f       	add	r22, r18
     c74:	71 1d       	adc	r23, r1
     c76:	27 fd       	sbrc	r18, 7
     c78:	7a 95       	dec	r23
     c7a:	73 83       	std	Z+3, r23	; 0x03
     c7c:	62 83       	std	Z+2, r22	; 0x02
     c7e:	41 e0       	ldi	r20, 0x01	; 1
     c80:	0e 94 3c 0e 	call	0x1c78	; 0x1c78 <Arduboy2Base::drawPixel(int, int, unsigned char)>
     c84:	0a 5f       	subi	r16, 0xFA	; 250
     c86:	1f 4f       	sbci	r17, 0xFF	; 255
     c88:	e0 16       	cp	r14, r16
     c8a:	f1 06       	cpc	r15, r17
     c8c:	19 f7       	brne	.-58     	; 0xc54 <particle_update()+0xa6>
     c8e:	98 95       	break
     c90:	61 e1       	ldi	r22, 0x11	; 17
     c92:	8b e1       	ldi	r24, 0x1B	; 27
     c94:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     c98:	81 11       	cpse	r24, r1
     c9a:	10 c0       	rjmp	.+32     	; 0xcbc <particle_update()+0x10e>
     c9c:	90 e0       	ldi	r25, 0x00	; 0
     c9e:	89 2f       	mov	r24, r25
     ca0:	c0 57       	subi	r28, 0x70	; 112
     ca2:	df 4f       	sbci	r29, 0xFF	; 255
     ca4:	0f b6       	in	r0, 0x3f	; 63
     ca6:	f8 94       	cli
     ca8:	de bf       	out	0x3e, r29	; 62
     caa:	0f be       	out	0x3f, r0	; 63
     cac:	cd bf       	out	0x3d, r28	; 61
     cae:	df 91       	pop	r29
     cb0:	cf 91       	pop	r28
     cb2:	1f 91       	pop	r17
     cb4:	0f 91       	pop	r16
     cb6:	ff 90       	pop	r15
     cb8:	ef 90       	pop	r14
     cba:	08 95       	ret
     cbc:	60 e0       	ldi	r22, 0x00	; 0
     cbe:	80 e0       	ldi	r24, 0x00	; 0
     cc0:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     cc4:	91 e0       	ldi	r25, 0x01	; 1
     cc6:	88 23       	and	r24, r24
     cc8:	51 f3       	breq	.-44     	; 0xc9e <particle_update()+0xf0>
     cca:	e8 cf       	rjmp	.-48     	; 0xc9c <particle_update()+0xee>

00000ccc <tile_background()>:
     ccc:	af 92       	push	r10
     cce:	bf 92       	push	r11
     cd0:	cf 92       	push	r12
     cd2:	df 92       	push	r13
     cd4:	ef 92       	push	r14
     cd6:	ff 92       	push	r15
     cd8:	0f 93       	push	r16
     cda:	1f 93       	push	r17
     cdc:	cf 93       	push	r28
     cde:	df 93       	push	r29
     ce0:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
     ce4:	98 95       	break
     ce6:	20 91 01 01 	lds	r18, 0x0101	; 0x800101 <(anonymous namespace)::scroll>
     cea:	30 e0       	ldi	r19, 0x00	; 0
     cec:	f1 2c       	mov	r15, r1
     cee:	e1 2c       	mov	r14, r1
     cf0:	00 e0       	ldi	r16, 0x00	; 0
     cf2:	aa 24       	eor	r10, r10
     cf4:	bb 24       	eor	r11, r11
     cf6:	a2 1a       	sub	r10, r18
     cf8:	b3 0a       	sbc	r11, r19
     cfa:	88 e8       	ldi	r24, 0x88	; 136
     cfc:	90 e0       	ldi	r25, 0x00	; 0
     cfe:	6c 01       	movw	r12, r24
     d00:	c2 1a       	sub	r12, r18
     d02:	d3 0a       	sbc	r13, r19
     d04:	e5 01       	movw	r28, r10
     d06:	10 2f       	mov	r17, r16
     d08:	21 2f       	mov	r18, r17
     d0a:	23 70       	andi	r18, 0x03	; 3
     d0c:	42 ef       	ldi	r20, 0xF2	; 242
     d0e:	50 e0       	ldi	r21, 0x00	; 0
     d10:	b7 01       	movw	r22, r14
     d12:	ce 01       	movw	r24, r28
     d14:	0e 94 bb 1c 	call	0x3976	; 0x3976 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>
     d18:	1f 5f       	subi	r17, 0xFF	; 255
     d1a:	28 96       	adiw	r28, 0x08	; 8
     d1c:	cc 15       	cp	r28, r12
     d1e:	dd 05       	cpc	r29, r13
     d20:	99 f7       	brne	.-26     	; 0xd08 <tile_background()+0x3c>
     d22:	0f 5f       	subi	r16, 0xFF	; 255
     d24:	88 e0       	ldi	r24, 0x08	; 8
     d26:	e8 0e       	add	r14, r24
     d28:	f1 1c       	adc	r15, r1
     d2a:	08 30       	cpi	r16, 0x08	; 8
     d2c:	59 f7       	brne	.-42     	; 0xd04 <tile_background()+0x38>
     d2e:	98 95       	break
     d30:	60 e0       	ldi	r22, 0x00	; 0
     d32:	80 e0       	ldi	r24, 0x00	; 0
     d34:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d38:	88 23       	and	r24, r24
     d3a:	69 f0       	breq	.+26     	; 0xd56 <tile_background()+0x8a>
     d3c:	90 e0       	ldi	r25, 0x00	; 0
     d3e:	89 2f       	mov	r24, r25
     d40:	df 91       	pop	r29
     d42:	cf 91       	pop	r28
     d44:	1f 91       	pop	r17
     d46:	0f 91       	pop	r16
     d48:	ff 90       	pop	r15
     d4a:	ef 90       	pop	r14
     d4c:	df 90       	pop	r13
     d4e:	cf 90       	pop	r12
     d50:	bf 90       	pop	r11
     d52:	af 90       	pop	r10
     d54:	08 95       	ret
     d56:	60 e0       	ldi	r22, 0x00	; 0
     d58:	85 e0       	ldi	r24, 0x05	; 5
     d5a:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d5e:	91 e0       	ldi	r25, 0x01	; 1
     d60:	81 11       	cpse	r24, r1
     d62:	ed cf       	rjmp	.-38     	; 0xd3e <tile_background()+0x72>
     d64:	eb cf       	rjmp	.-42     	; 0xd3c <tile_background()+0x70>

00000d66 <animated_actors()>:
     d66:	cf 93       	push	r28
     d68:	df 93       	push	r29
     d6a:	81 e0       	ldi	r24, 0x01	; 1
     d6c:	0e 94 50 13 	call	0x26a0	; 0x26a0 <Arduboy2Base::fillScreen(unsigned char)>
     d70:	98 95       	break
     d72:	c0 e0       	ldi	r28, 0x00	; 0
     d74:	d1 e1       	ldi	r29, 0x11	; 17
     d76:	2c 2f       	mov	r18, r28
     d78:	21 70       	andi	r18, 0x01	; 1
     d7a:	6c 2f       	mov	r22, r28
     d7c:	66 95       	lsr	r22
     d7e:	66 95       	lsr	r22
     d80:	66 95       	lsr	r22
     d82:	80 e1       	ldi	r24, 0x10	; 16
     d84:	68 9f       	mul	r22, r24
     d86:	b0 01       	movw	r22, r0
     d88:	11 24       	eor	r1, r1
     d8a:	6d 5f       	subi	r22, 0xFD	; 253
     d8c:	7f 4f       	sbci	r23, 0xFF	; 255
     d8e:	8c 2f       	mov	r24, r28
     d90:	87 70       	andi	r24, 0x07	; 7
     d92:	8d 9f       	mul	r24, r29
     d94:	c0 01       	movw	r24, r0
     d96:	11 24       	eor	r1, r1
     d98:	40 ed       	ldi	r20, 0xD0	; 208
     d9a:	50 e0       	ldi	r21, 0x00	; 0
     d9c:	03 97       	sbiw	r24, 0x03	; 3
     d9e:	0e 94 db 1c 	call	0x39b6	; 0x39b6 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>
     da2:	cf 5f       	subi	r28, 0xFF	; 255
     da4:	c0 32       	cpi	r28, 0x20	; 32
     da6:	39 f7       	brne	.-50     	; 0xd76 <animated_actors()+0x10>
     da8:	98 95       	break
     daa:	63 e0       	ldi	r22, 0x03	; 3
     dac:	80 e0       	ldi	r24, 0x00	; 0
     dae:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     db2:	88 23       	and	r24, r24
     db4:	29 f0       	breq	.+10     	; 0xdc0 <animated_actors()+0x5a>
     db6:	90 e0       	ldi	r25, 0x00	; 0
     db8:	89 2f       	mov	r24, r25
     dba:	df 91       	pop	r29
     dbc:	cf 91       	pop	r28
     dbe:	08 95       	ret
     dc0:	64 e0       	ldi	r22, 0x04	; 4
     dc2:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     dc6:	91 e0       	ldi	r25, 0x01	; 1
     dc8:	88 23       	and	r24, r24
     dca:	a9 f3       	breq	.-22     	; 0xdb6 <animated_actors()+0x50>
     dcc:	89 2f       	mov	r24, r25
     dce:	df 91       	pop	r29
     dd0:	cf 91       	pop	r28
     dd2:	08 95       	ret

00000dd4 <sprite_effects()>:
     dd4:	ef 92       	push	r14
     dd6:	ff 92       	push	r15
     dd8:	0f 93       	push	r16
     dda:	1f 93       	push	r17
     ddc:	cf 93       	push	r28
     dde:	df 93       	push	r29
     de0:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
     de4:	98 95       	break
     de6:	10 e0       	ldi	r17, 0x00	; 0
     de8:	05 e1       	ldi	r16, 0x15	; 21
     dea:	81 2f       	mov	r24, r17
     dec:	87 70       	andi	r24, 0x07	; 7
     dee:	90 e1       	ldi	r25, 0x10	; 16
     df0:	89 9f       	mul	r24, r25
     df2:	70 01       	movw	r14, r0
     df4:	11 24       	eor	r1, r1
     df6:	c1 2f       	mov	r28, r17
     df8:	c6 95       	lsr	r28
     dfa:	c6 95       	lsr	r28
     dfc:	c6 95       	lsr	r28
     dfe:	c0 9f       	mul	r28, r16
     e00:	e0 01       	movw	r28, r0
     e02:	11 24       	eor	r1, r1
     e04:	23 96       	adiw	r28, 0x03	; 3
     e06:	20 e0       	ldi	r18, 0x00	; 0
     e08:	46 ec       	ldi	r20, 0xC6	; 198
     e0a:	50 e0       	ldi	r21, 0x00	; 0
     e0c:	be 01       	movw	r22, r28
     e0e:	c7 01       	movw	r24, r14
     e10:	0e 94 07 1f 	call	0x3e0e	; 0x3e0e <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
     e14:	20 e0       	ldi	r18, 0x00	; 0
     e16:	46 ec       	ldi	r20, 0xC6	; 198
     e18:	50 e0       	ldi	r21, 0x00	; 0
     e1a:	be 01       	movw	r22, r28
     e1c:	c7 01       	movw	r24, r14
     e1e:	02 96       	adiw	r24, 0x02	; 2
     e20:	0e 94 f7 1e 	call	0x3dee	; 0x3dee <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>
     e24:	1f 5f       	subi	r17, 0xFF	; 255
     e26:	10 31       	cpi	r17, 0x10	; 16
     e28:	01 f7       	brne	.-64     	; 0xdea <sprite_effects()+0x16>
     e2a:	98 95       	break
     e2c:	64 e0       	ldi	r22, 0x04	; 4
     e2e:	81 e0       	ldi	r24, 0x01	; 1
     e30:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e34:	81 11       	cpse	r24, r1
     e36:	09 c0       	rjmp	.+18     	; 0xe4a <sprite_effects()+0x76>
     e38:	90 e0       	ldi	r25, 0x00	; 0
     e3a:	89 2f       	mov	r24, r25
     e3c:	df 91       	pop	r29
     e3e:	cf 91       	pop	r28
     e40:	1f 91       	pop	r17
     e42:	0f 91       	pop	r16
     e44:	ff 90       	pop	r15
     e46:	ef 90       	pop	r14
     e48:	08 95       	ret
     e4a:	63 e0       	ldi	r22, 0x03	; 3
     e4c:	80 e0       	ldi	r24, 0x00	; 0
     e4e:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e52:	91 e0       	ldi	r25, 0x01	; 1
     e54:	81 11       	cpse	r24, r1
     e56:	f0 cf       	rjmp	.-32     	; 0xe38 <sprite_effects()+0x64>
     e58:	89 2f       	mov	r24, r25
     e5a:	df 91       	pop	r29
     e5c:	cf 91       	pop	r28
     e5e:	1f 91       	pop	r17
     e60:	0f 91       	pop	r16
     e62:	ff 90       	pop	r15
     e64:	ef 90       	pop	r14
     e66:	08 95       	ret

00000e68 <separate_masks()>:
     e68:	ef 92       	push	r14
     e6a:	0f 93       	push	r16
     e6c:	cf 93       	push	r28
     e6e:	df 93       	push	r29
     e70:	81 e0       	ldi	r24, 0x01	; 1
     e72:	0e 94 50 13 	call	0x26a0	; 0x26a0 <Arduboy2Base::fillScreen(unsigned char)>
     e76:	98 95       	break
     e78:	c0 e0       	ldi	r28, 0x00	; 0
     e7a:	d1 e1       	ldi	r29, 0x11	; 17
     e7c:	6c 2f       	mov	r22, r28
     e7e:	66 95       	lsr	r22
     e80:	66 95       	lsr	r22
     e82:	66 95       	lsr	r22
     e84:	6d 9f       	mul	r22, r29
     e86:	b0 01       	movw	r22, r0
     e88:	11 24       	eor	r1, r1
     e8a:	6b 5f       	subi	r22, 0xFB	; 251
     e8c:	7f 4f       	sbci	r23, 0xFF	; 255
     e8e:	8c 2f       	mov	r24, r28
     e90:	87 70       	andi	r24, 0x07	; 7
     e92:	e1 2c       	mov	r14, r1
     e94:	00 e0       	ldi	r16, 0x00	; 0
     e96:	24 eb       	ldi	r18, 0xB4	; 180
     e98:	30 e0       	ldi	r19, 0x00	; 0
     e9a:	4c eb       	ldi	r20, 0xBC	; 188
     e9c:	50 e0       	ldi	r21, 0x00	; 0
     e9e:	e0 e1       	ldi	r30, 0x10	; 16
     ea0:	8e 9f       	mul	r24, r30
     ea2:	c0 01       	movw	r24, r0
     ea4:	11 24       	eor	r1, r1
     ea6:	0e 94 ab 1c 	call	0x3956	; 0x3956 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>
     eaa:	cf 5f       	subi	r28, 0xFF	; 255
     eac:	c0 31       	cpi	r28, 0x10	; 16
     eae:	31 f7       	brne	.-52     	; 0xe7c <separate_masks()+0x14>
     eb0:	98 95       	break
     eb2:	65 e0       	ldi	r22, 0x05	; 5
     eb4:	83 e0       	ldi	r24, 0x03	; 3
     eb6:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     eba:	88 23       	and	r24, r24
     ebc:	39 f0       	breq	.+14     	; 0xecc <separate_masks()+0x64>
     ebe:	90 e0       	ldi	r25, 0x00	; 0
     ec0:	89 2f       	mov	r24, r25
     ec2:	df 91       	pop	r29
     ec4:	cf 91       	pop	r28
     ec6:	0f 91       	pop	r16
     ec8:	ef 90       	pop	r14
     eca:	08 95       	ret
     ecc:	66 e0       	ldi	r22, 0x06	; 6
     ece:	83 e0       	ldi	r24, 0x03	; 3
     ed0:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ed4:	91 e0       	ldi	r25, 0x01	; 1
     ed6:	88 23       	and	r24, r24
     ed8:	91 f3       	breq	.-28     	; 0xebe <separate_masks()+0x56>
     eda:	89 2f       	mov	r24, r25
     edc:	df 91       	pop	r29
     ede:	cf 91       	pop	r28
     ee0:	0f 91       	pop	r16
     ee2:	ef 90       	pop	r14
     ee4:	08 95       	ret

00000ee6 <raw_bitmaps()>:
     ee6:	ef 92       	push	r14
     ee8:	ff 92       	push	r15
     eea:	0f 93       	push	r16
     eec:	1f 93       	push	r17
     eee:	cf 93       	push	r28
     ef0:	df 93       	push	r29
     ef2:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
     ef6:	98 95       	break
     ef8:	c0 e0       	ldi	r28, 0x00	; 0
     efa:	8d ec       	ldi	r24, 0xCD	; 205
     efc:	f8 2e       	mov	r15, r24
     efe:	1d e0       	ldi	r17, 0x0D	; 13
     f00:	db e0       	ldi	r29, 0x0B	; 11
     f02:	cf 9d       	mul	r28, r15
     f04:	81 2d       	mov	r24, r1
     f06:	11 24       	eor	r1, r1
     f08:	98 2f       	mov	r25, r24
     f0a:	96 95       	lsr	r25
     f0c:	96 95       	lsr	r25
     f0e:	96 95       	lsr	r25
     f10:	91 9f       	mul	r25, r17
     f12:	b0 01       	movw	r22, r0
     f14:	11 24       	eor	r1, r1
     f16:	6e 5f       	subi	r22, 0xFE	; 254
     f18:	7f 4f       	sbci	r23, 0xFF	; 255
     f1a:	89 2f       	mov	r24, r25
     f1c:	88 0f       	add	r24, r24
     f1e:	88 0f       	add	r24, r24
     f20:	89 0f       	add	r24, r25
     f22:	88 0f       	add	r24, r24
     f24:	9c 2f       	mov	r25, r28
     f26:	98 1b       	sub	r25, r24
     f28:	9d 9f       	mul	r25, r29
     f2a:	c0 01       	movw	r24, r0
     f2c:	11 24       	eor	r1, r1
     f2e:	ee 24       	eor	r14, r14
     f30:	e3 94       	inc	r14
     f32:	08 e0       	ldi	r16, 0x08	; 8
     f34:	28 e0       	ldi	r18, 0x08	; 8
     f36:	4c ea       	ldi	r20, 0xAC	; 172
     f38:	50 e0       	ldi	r21, 0x00	; 0
     f3a:	03 97       	sbiw	r24, 0x03	; 3
     f3c:	0e 94 2d 16 	call	0x2c5a	; 0x2c5a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>
     f40:	cf 5f       	subi	r28, 0xFF	; 255
     f42:	c4 31       	cpi	r28, 0x14	; 20
     f44:	f1 f6       	brne	.-68     	; 0xf02 <raw_bitmaps()+0x1c>
     f46:	98 95       	break
     f48:	67 e0       	ldi	r22, 0x07	; 7
     f4a:	80 e0       	ldi	r24, 0x00	; 0
     f4c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f50:	81 11       	cpse	r24, r1
     f52:	09 c0       	rjmp	.+18     	; 0xf66 <raw_bitmaps()+0x80>
     f54:	90 e0       	ldi	r25, 0x00	; 0
     f56:	89 2f       	mov	r24, r25
     f58:	df 91       	pop	r29
     f5a:	cf 91       	pop	r28
     f5c:	1f 91       	pop	r17
     f5e:	0f 91       	pop	r16
     f60:	ff 90       	pop	r15
     f62:	ef 90       	pop	r14
     f64:	08 95       	ret
     f66:	67 e0       	ldi	r22, 0x07	; 7
     f68:	86 e0       	ldi	r24, 0x06	; 6
     f6a:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f6e:	91 e0       	ldi	r25, 0x01	; 1
     f70:	81 11       	cpse	r24, r1
     f72:	f0 cf       	rjmp	.-32     	; 0xf54 <raw_bitmaps()+0x6e>
     f74:	89 2f       	mov	r24, r25
     f76:	df 91       	pop	r29
     f78:	cf 91       	pop	r28
     f7a:	1f 91       	pop	r17
     f7c:	0f 91       	pop	r16
     f7e:	ff 90       	pop	r15
     f80:	ef 90       	pop	r14
     f82:	08 95       	ret

00000f84 <vector_hud()>:
     f84:	0f 93       	push	r16
     f86:	1f 93       	push	r17
     f88:	cf 93       	push	r28
     f8a:	df 93       	push	r29
     f8c:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
     f90:	98 95       	break
     f92:	18 e2       	ldi	r17, 0x28	; 40
     f94:	c2 e0       	ldi	r28, 0x02	; 2
     f96:	d0 e0       	ldi	r29, 0x00	; 0
     f98:	01 e0       	ldi	r16, 0x01	; 1
     f9a:	26 e0       	ldi	r18, 0x06	; 6
     f9c:	4d e2       	ldi	r20, 0x2D	; 45
     f9e:	be 01       	movw	r22, r28
     fa0:	81 e0       	ldi	r24, 0x01	; 1
     fa2:	90 e0       	ldi	r25, 0x00	; 0
     fa4:	0e 94 f1 12 	call	0x25e2	; 0x25e2 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
     fa8:	be 01       	movw	r22, r28
     faa:	6f 5f       	subi	r22, 0xFF	; 255
     fac:	7f 4f       	sbci	r23, 0xFF	; 255
     fae:	24 e0       	ldi	r18, 0x04	; 4
     fb0:	41 2f       	mov	r20, r17
     fb2:	82 e0       	ldi	r24, 0x02	; 2
     fb4:	90 e0       	ldi	r25, 0x00	; 0
     fb6:	0e 94 2c 13 	call	0x2658	; 0x2658 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
     fba:	2a 96       	adiw	r28, 0x0a	; 10
     fbc:	18 50       	subi	r17, 0x08	; 8
     fbe:	ca 32       	cpi	r28, 0x2A	; 42
     fc0:	d1 05       	cpc	r29, r1
     fc2:	51 f7       	brne	.-44     	; 0xf98 <vector_hud()+0x14>
     fc4:	29 e2       	ldi	r18, 0x29	; 41
     fc6:	30 e0       	ldi	r19, 0x00	; 0
     fc8:	49 e7       	ldi	r20, 0x79	; 121
     fca:	50 e0       	ldi	r21, 0x00	; 0
     fcc:	65 e0       	ldi	r22, 0x05	; 5
     fce:	70 e0       	ldi	r23, 0x00	; 0
     fd0:	88 e3       	ldi	r24, 0x38	; 56
     fd2:	90 e0       	ldi	r25, 0x00	; 0
     fd4:	0e 94 24 11 	call	0x2248	; 0x2248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     fd8:	28 e3       	ldi	r18, 0x38	; 56
     fda:	30 e0       	ldi	r19, 0x00	; 0
     fdc:	43 e5       	ldi	r20, 0x53	; 83
     fde:	50 e0       	ldi	r21, 0x00	; 0
     fe0:	69 e2       	ldi	r22, 0x29	; 41
     fe2:	70 e0       	ldi	r23, 0x00	; 0
     fe4:	89 e7       	ldi	r24, 0x79	; 121
     fe6:	90 e0       	ldi	r25, 0x00	; 0
     fe8:	0e 94 24 11 	call	0x2248	; 0x2248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     fec:	21 e0       	ldi	r18, 0x01	; 1
     fee:	4c e0       	ldi	r20, 0x0C	; 12
     ff0:	63 e1       	ldi	r22, 0x13	; 19
     ff2:	70 e0       	ldi	r23, 0x00	; 0
     ff4:	86 e5       	ldi	r24, 0x56	; 86
     ff6:	90 e0       	ldi	r25, 0x00	; 0
     ff8:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
     ffc:	21 e0       	ldi	r18, 0x01	; 1
     ffe:	47 e0       	ldi	r20, 0x07	; 7
    1000:	64 e1       	ldi	r22, 0x14	; 20
    1002:	70 e0       	ldi	r23, 0x00	; 0
    1004:	80 e7       	ldi	r24, 0x70	; 112
    1006:	90 e0       	ldi	r25, 0x00	; 0
    1008:	0e 94 ce 12 	call	0x259c	; 0x259c <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    100c:	98 95       	break
    100e:	63 e0       	ldi	r22, 0x03	; 3
    1010:	89 e1       	ldi	r24, 0x19	; 25
    1012:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1016:	81 11       	cpse	r24, r1
    1018:	07 c0       	rjmp	.+14     	; 0x1028 <vector_hud()+0xa4>
    101a:	90 e0       	ldi	r25, 0x00	; 0
    101c:	89 2f       	mov	r24, r25
    101e:	df 91       	pop	r29
    1020:	cf 91       	pop	r28
    1022:	1f 91       	pop	r17
    1024:	0f 91       	pop	r16
    1026:	08 95       	ret
    1028:	61 e2       	ldi	r22, 0x21	; 33
    102a:	8c e2       	ldi	r24, 0x2C	; 44
    102c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1030:	81 11       	cpse	r24, r1
    1032:	f3 cf       	rjmp	.-26     	; 0x101a <vector_hud()+0x96>
    1034:	67 e0       	ldi	r22, 0x07	; 7
    1036:	86 e5       	ldi	r24, 0x56	; 86
    1038:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    103c:	88 23       	and	r24, r24
    103e:	69 f3       	breq	.-38     	; 0x101a <vector_hud()+0x96>
    1040:	64 e1       	ldi	r22, 0x14	; 20
    1042:	80 e7       	ldi	r24, 0x70	; 112
    1044:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1048:	91 e0       	ldi	r25, 0x01	; 1
    104a:	81 11       	cpse	r24, r1
    104c:	e7 cf       	rjmp	.-50     	; 0x101c <vector_hud()+0x98>
    104e:	e5 cf       	rjmp	.-54     	; 0x101a <vector_hud()+0x96>

00001050 <score_text()>:
    1050:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1054:	81 e0       	ldi	r24, 0x01	; 1
    1056:	0e 94 2c 19 	call	0x3258	; 0x3258 <Arduboy2::setTextSize(unsigned char)>
    105a:	80 e0       	ldi	r24, 0x00	; 0
    105c:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2::setTextWrap(bool)>
    1060:	98 95       	break
    1062:	70 e0       	ldi	r23, 0x00	; 0
    1064:	60 e0       	ldi	r22, 0x00	; 0
    1066:	90 e0       	ldi	r25, 0x00	; 0
    1068:	80 e0       	ldi	r24, 0x00	; 0
    106a:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    106e:	69 e6       	ldi	r22, 0x69	; 105
    1070:	71 e0       	ldi	r23, 0x01	; 1
    1072:	88 e2       	ldi	r24, 0x28	; 40
    1074:	91 e0       	ldi	r25, 0x01	; 1
    1076:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    107a:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    107e:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1082:	60 91 02 01 	lds	r22, 0x0102	; 0x800102 <(anonymous namespace)::score>
    1086:	70 91 03 01 	lds	r23, 0x0103	; 0x800103 <(anonymous namespace)::score+0x1>
    108a:	4a e0       	ldi	r20, 0x0A	; 10
    108c:	50 e0       	ldi	r21, 0x00	; 0
    108e:	88 e2       	ldi	r24, 0x28	; 40
    1090:	91 e0       	ldi	r25, 0x01	; 1
    1092:	0e 94 38 20 	call	0x4070	; 0x4070 <Print::print(unsigned int, int)>
    1096:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    109a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    109e:	82 0f       	add	r24, r18
    10a0:	93 1f       	adc	r25, r19
    10a2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10a6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10aa:	6b e0       	ldi	r22, 0x0B	; 11
    10ac:	70 e0       	ldi	r23, 0x00	; 0
    10ae:	90 e0       	ldi	r25, 0x00	; 0
    10b0:	80 e0       	ldi	r24, 0x00	; 0
    10b2:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    10b6:	63 e6       	ldi	r22, 0x63	; 99
    10b8:	71 e0       	ldi	r23, 0x01	; 1
    10ba:	88 e2       	ldi	r24, 0x28	; 40
    10bc:	91 e0       	ldi	r25, 0x01	; 1
    10be:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    10c2:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10c6:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10ca:	82 0f       	add	r24, r18
    10cc:	93 1f       	adc	r25, r19
    10ce:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10d2:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10d6:	40 e1       	ldi	r20, 0x10	; 16
    10d8:	50 e0       	ldi	r21, 0x00	; 0
    10da:	6e e2       	ldi	r22, 0x2E	; 46
    10dc:	70 e0       	ldi	r23, 0x00	; 0
    10de:	88 e2       	ldi	r24, 0x28	; 40
    10e0:	91 e0       	ldi	r25, 0x01	; 1
    10e2:	0e 94 1d 20 	call	0x403a	; 0x403a <Print::print(int, int)>
    10e6:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10ea:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10ee:	82 0f       	add	r24, r18
    10f0:	93 1f       	adc	r25, r19
    10f2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10f6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10fa:	66 e1       	ldi	r22, 0x16	; 22
    10fc:	70 e0       	ldi	r23, 0x00	; 0
    10fe:	90 e0       	ldi	r25, 0x00	; 0
    1100:	80 e0       	ldi	r24, 0x00	; 0
    1102:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    1106:	6f e5       	ldi	r22, 0x5F	; 95
    1108:	71 e0       	ldi	r23, 0x01	; 1
    110a:	88 e2       	ldi	r24, 0x28	; 40
    110c:	91 e0       	ldi	r25, 0x01	; 1
    110e:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    1112:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1116:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    111a:	82 0f       	add	r24, r18
    111c:	93 1f       	adc	r25, r19
    111e:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1122:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1126:	4a e0       	ldi	r20, 0x0A	; 10
    1128:	50 e0       	ldi	r21, 0x00	; 0
    112a:	61 e1       	ldi	r22, 0x11	; 17
    112c:	70 e0       	ldi	r23, 0x00	; 0
    112e:	88 e2       	ldi	r24, 0x28	; 40
    1130:	91 e0       	ldi	r25, 0x01	; 1
    1132:	0e 94 1d 20 	call	0x403a	; 0x403a <Print::print(int, int)>
    1136:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    113a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    113e:	82 0f       	add	r24, r18
    1140:	93 1f       	adc	r25, r19
    1142:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1146:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    114a:	6b e5       	ldi	r22, 0x5B	; 91
    114c:	71 e0       	ldi	r23, 0x01	; 1
    114e:	88 e2       	ldi	r24, 0x28	; 40
    1150:	91 e0       	ldi	r25, 0x01	; 1
    1152:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    1156:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    115a:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    115e:	82 0f       	add	r24, r18
    1160:	93 1f       	adc	r25, r19
    1162:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1166:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    116a:	98 95       	break
    116c:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1170:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1174:	49 97       	sbiw	r24, 0x19	; 25
    1176:	19 f0       	breq	.+6      	; 0x117e <score_text()+0x12e>
    1178:	20 e0       	ldi	r18, 0x00	; 0
    117a:	82 2f       	mov	r24, r18
    117c:	08 95       	ret
    117e:	0e 94 22 19 	call	0x3244	; 0x3244 <Arduboy2::getCursorX()>
    1182:	21 e0       	ldi	r18, 0x01	; 1
    1184:	c0 97       	sbiw	r24, 0x30	; 48
    1186:	c1 f7       	brne	.-16     	; 0x1178 <score_text()+0x128>
    1188:	f8 cf       	rjmp	.-16     	; 0x117a <score_text()+0x12a>

0000118a <dialog_text()>:
    118a:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    118e:	81 e0       	ldi	r24, 0x01	; 1
    1190:	0e 94 2c 19 	call	0x3258	; 0x3258 <Arduboy2::setTextSize(unsigned char)>
    1194:	81 e0       	ldi	r24, 0x01	; 1
    1196:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2::setTextWrap(bool)>
    119a:	98 95       	break
    119c:	66 e2       	ldi	r22, 0x26	; 38
    119e:	71 e0       	ldi	r23, 0x01	; 1
    11a0:	88 e2       	ldi	r24, 0x28	; 40
    11a2:	91 e0       	ldi	r25, 0x01	; 1
    11a4:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    11a8:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11ac:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11b0:	98 95       	break
    11b2:	80 e0       	ldi	r24, 0x00	; 0
    11b4:	0e 94 32 19 	call	0x3264	; 0x3264 <Arduboy2::setTextWrap(bool)>
    11b8:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11bc:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11c0:	c4 97       	sbiw	r24, 0x34	; 52
    11c2:	19 f0       	breq	.+6      	; 0x11ca <dialog_text()+0x40>
    11c4:	20 e0       	ldi	r18, 0x00	; 0
    11c6:	82 2f       	mov	r24, r18
    11c8:	08 95       	ret
    11ca:	0e 94 27 19 	call	0x324e	; 0x324e <Arduboy2::getCursorY()>
    11ce:	21 e0       	ldi	r18, 0x01	; 1
    11d0:	40 97       	sbiw	r24, 0x10	; 16
    11d2:	c1 f7       	brne	.-16     	; 0x11c4 <dialog_text()+0x3a>
    11d4:	f8 cf       	rjmp	.-16     	; 0x11c6 <dialog_text()+0x3c>

000011d6 <title_text()>:
    11d6:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    11da:	82 e0       	ldi	r24, 0x02	; 2
    11dc:	0e 94 2c 19 	call	0x3258	; 0x3258 <Arduboy2::setTextSize(unsigned char)>
    11e0:	6c e0       	ldi	r22, 0x0C	; 12
    11e2:	70 e0       	ldi	r23, 0x00	; 0
    11e4:	89 e0       	ldi	r24, 0x09	; 9
    11e6:	90 e0       	ldi	r25, 0x00	; 0
    11e8:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    11ec:	98 95       	break
    11ee:	6c e1       	ldi	r22, 0x1C	; 28
    11f0:	71 e0       	ldi	r23, 0x01	; 1
    11f2:	88 e2       	ldi	r24, 0x28	; 40
    11f4:	91 e0       	ldi	r25, 0x01	; 1
    11f6:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    11fa:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11fe:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1202:	81 e0       	ldi	r24, 0x01	; 1
    1204:	0e 94 2c 19 	call	0x3258	; 0x3258 <Arduboy2::setTextSize(unsigned char)>
    1208:	6a e2       	ldi	r22, 0x2A	; 42
    120a:	70 e0       	ldi	r23, 0x00	; 0
    120c:	87 e2       	ldi	r24, 0x27	; 39
    120e:	90 e0       	ldi	r25, 0x00	; 0
    1210:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    1214:	64 e1       	ldi	r22, 0x14	; 20
    1216:	71 e0       	ldi	r23, 0x01	; 1
    1218:	88 e2       	ldi	r24, 0x28	; 40
    121a:	91 e0       	ldi	r25, 0x01	; 1
    121c:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    1220:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1224:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1228:	82 0f       	add	r24, r18
    122a:	93 1f       	adc	r25, r19
    122c:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1230:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1234:	98 95       	break
    1236:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    123a:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    123e:	40 97       	sbiw	r24, 0x10	; 16
    1240:	19 f0       	breq	.+6      	; 0x1248 <title_text()+0x72>
    1242:	20 e0       	ldi	r18, 0x00	; 0
    1244:	82 2f       	mov	r24, r18
    1246:	08 95       	ret
    1248:	0e 94 22 19 	call	0x3244	; 0x3244 <Arduboy2::getCursorX()>
    124c:	21 e0       	ldi	r18, 0x01	; 1
    124e:	81 35       	cpi	r24, 0x51	; 81
    1250:	91 05       	cpc	r25, r1
    1252:	b9 f7       	brne	.-18     	; 0x1242 <title_text()+0x6c>
    1254:	f7 cf       	rjmp	.-18     	; 0x1244 <title_text()+0x6e>

00001256 <display_transfer()>:
    1256:	0f 93       	push	r16
    1258:	81 e0       	ldi	r24, 0x01	; 1
    125a:	0e 94 50 13 	call	0x26a0	; 0x26a0 <Arduboy2Base::fillScreen(unsigned char)>
    125e:	00 e0       	ldi	r16, 0x00	; 0
    1260:	2d e0       	ldi	r18, 0x0D	; 13
    1262:	4b e2       	ldi	r20, 0x2B	; 43
    1264:	62 e1       	ldi	r22, 0x12	; 18
    1266:	70 e0       	ldi	r23, 0x00	; 0
    1268:	8c e0       	ldi	r24, 0x0C	; 12
    126a:	90 e0       	ldi	r25, 0x00	; 0
    126c:	0e 94 2c 13 	call	0x2658	; 0x2658 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1270:	98 95       	break
    1272:	81 e0       	ldi	r24, 0x01	; 1
    1274:	0e 94 53 17 	call	0x2ea6	; 0x2ea6 <Arduboy2Base::display(bool)>
    1278:	98 95       	break
    127a:	60 e0       	ldi	r22, 0x00	; 0
    127c:	80 e0       	ldi	r24, 0x00	; 0
    127e:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1282:	88 23       	and	r24, r24
    1284:	21 f0       	breq	.+8      	; 0x128e <display_transfer()+0x38>
    1286:	90 e0       	ldi	r25, 0x00	; 0
    1288:	89 2f       	mov	r24, r25
    128a:	0f 91       	pop	r16
    128c:	08 95       	ret
    128e:	6f e3       	ldi	r22, 0x3F	; 63
    1290:	8f e7       	ldi	r24, 0x7F	; 127
    1292:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1296:	91 e0       	ldi	r25, 0x01	; 1
    1298:	81 11       	cpse	r24, r1
    129a:	f5 cf       	rjmp	.-22     	; 0x1286 <display_transfer()+0x30>
    129c:	89 2f       	mov	r24, r25
    129e:	0f 91       	pop	r16
    12a0:	08 95       	ret

000012a2 <game_frame()>:
    12a2:	9f 92       	push	r9
    12a4:	af 92       	push	r10
    12a6:	bf 92       	push	r11
    12a8:	cf 92       	push	r12
    12aa:	df 92       	push	r13
    12ac:	ef 92       	push	r14
    12ae:	ff 92       	push	r15
    12b0:	0f 93       	push	r16
    12b2:	1f 93       	push	r17
    12b4:	cf 93       	push	r28
    12b6:	df 93       	push	r29
    12b8:	cd b7       	in	r28, 0x3d	; 61
    12ba:	de b7       	in	r29, 0x3e	; 62
    12bc:	2c 97       	sbiw	r28, 0x0c	; 12
    12be:	0f b6       	in	r0, 0x3f	; 63
    12c0:	f8 94       	cli
    12c2:	de bf       	out	0x3e, r29	; 62
    12c4:	0f be       	out	0x3f, r0	; 63
    12c6:	cd bf       	out	0x3d, r28	; 61
    12c8:	c0 90 05 01 	lds	r12, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    12cc:	d0 90 06 01 	lds	r13, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    12d0:	b0 90 04 01 	lds	r11, 0x0104	; 0x800104 <(anonymous namespace)::points>
    12d4:	0e 94 7a 17 	call	0x2ef4	; 0x2ef4 <Arduboy2Base::pollButtons()>
    12d8:	86 e0       	ldi	r24, 0x06	; 6
    12da:	e5 e1       	ldi	r30, 0x15	; 21
    12dc:	f1 e0       	ldi	r31, 0x01	; 1
    12de:	de 01       	movw	r26, r28
    12e0:	17 96       	adiw	r26, 0x07	; 7
    12e2:	01 90       	ld	r0, Z+
    12e4:	0d 92       	st	X+, r0
    12e6:	8a 95       	dec	r24
    12e8:	e1 f7       	brne	.-8      	; 0x12e2 <game_frame()+0x40>
    12ea:	98 95       	break
    12ec:	0e 94 7a 17 	call	0x2ef4	; 0x2ef4 <Arduboy2Base::pollButtons()>
    12f0:	80 e4       	ldi	r24, 0x40	; 64
    12f2:	0e 94 5b 17 	call	0x2eb6	; 0x2eb6 <Arduboy2Base::pressed(unsigned char)>
    12f6:	88 23       	and	r24, r24
    12f8:	19 f0       	breq	.+6      	; 0x1300 <game_frame()+0x5e>
    12fa:	83 e0       	ldi	r24, 0x03	; 3
    12fc:	c8 0e       	add	r12, r24
    12fe:	d1 1c       	adc	r13, r1
    1300:	88 e0       	ldi	r24, 0x08	; 8
    1302:	0e 94 83 17 	call	0x2f06	; 0x2f06 <Arduboy2Base::justPressed(unsigned char)>
    1306:	24 e2       	ldi	r18, 0x24	; 36
    1308:	a2 2e       	mov	r10, r18
    130a:	91 2c       	mov	r9, r1
    130c:	81 11       	cpse	r24, r1
    130e:	03 c0       	rjmp	.+6      	; 0x1316 <game_frame()+0x74>
    1310:	98 e2       	ldi	r25, 0x28	; 40
    1312:	a9 2e       	mov	r10, r25
    1314:	91 2c       	mov	r9, r1
    1316:	4c 2d       	mov	r20, r12
    1318:	da 82       	std	Y+2, r13	; 0x02
    131a:	c9 82       	std	Y+1, r12	; 0x01
    131c:	6a 2d       	mov	r22, r10
    131e:	ab 82       	std	Y+3, r10	; 0x03
    1320:	9c 82       	std	Y+4, r9	; 0x04
    1322:	88 e0       	ldi	r24, 0x08	; 8
    1324:	8d 83       	std	Y+5, r24	; 0x05
    1326:	8e 83       	std	Y+6, r24	; 0x06
    1328:	ef 80       	ldd	r14, Y+7	; 0x07
    132a:	f8 84       	ldd	r15, Y+8	; 0x08
    132c:	09 85       	ldd	r16, Y+9	; 0x09
    132e:	1a 85       	ldd	r17, Y+10	; 0x0a
    1330:	2b 85       	ldd	r18, Y+11	; 0x0b
    1332:	3c 85       	ldd	r19, Y+12	; 0x0c
    1334:	5a 81       	ldd	r21, Y+2	; 0x02
    1336:	79 2d       	mov	r23, r9
    1338:	98 e0       	ldi	r25, 0x08	; 8
    133a:	0e 94 9b 17 	call	0x2f36	; 0x2f36 <Arduboy2Base::collide(Rect, Rect)>
    133e:	81 11       	cpse	r24, r1
    1340:	b3 94       	inc	r11
    1342:	d0 92 06 01 	sts	0x0106, r13	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1346:	c0 92 05 01 	sts	0x0105, r12	; 0x800105 <(anonymous namespace)::player_x>
    134a:	b0 92 04 01 	sts	0x0104, r11	; 0x800104 <(anonymous namespace)::points>
    134e:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1352:	01 e0       	ldi	r16, 0x01	; 1
    1354:	20 e1       	ldi	r18, 0x10	; 16
    1356:	40 e8       	ldi	r20, 0x80	; 128
    1358:	60 e3       	ldi	r22, 0x30	; 48
    135a:	70 e0       	ldi	r23, 0x00	; 0
    135c:	90 e0       	ldi	r25, 0x00	; 0
    135e:	80 e0       	ldi	r24, 0x00	; 0
    1360:	0e 94 2c 13 	call	0x2658	; 0x2658 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1364:	10 e0       	ldi	r17, 0x00	; 0
    1366:	00 e0       	ldi	r16, 0x00	; 0
    1368:	f1 2c       	mov	r15, r1
    136a:	6f 2d       	mov	r22, r15
    136c:	63 70       	andi	r22, 0x03	; 3
    136e:	70 e0       	ldi	r23, 0x00	; 0
    1370:	6d 5c       	subi	r22, 0xCD	; 205
    1372:	7f 4f       	sbci	r23, 0xFF	; 255
    1374:	20 e0       	ldi	r18, 0x00	; 0
    1376:	48 e0       	ldi	r20, 0x08	; 8
    1378:	c8 01       	movw	r24, r16
    137a:	0e 94 26 13 	call	0x264c	; 0x264c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>
    137e:	f3 94       	inc	r15
    1380:	03 5f       	subi	r16, 0xF3	; 243
    1382:	1f 4f       	sbci	r17, 0xFF	; 255
    1384:	8a e0       	ldi	r24, 0x0A	; 10
    1386:	f8 12       	cpse	r15, r24
    1388:	f0 cf       	rjmp	.-32     	; 0x136a <game_frame()+0xc8>
    138a:	20 e0       	ldi	r18, 0x00	; 0
    138c:	47 e7       	ldi	r20, 0x77	; 119
    138e:	51 e0       	ldi	r21, 0x01	; 1
    1390:	6a 2d       	mov	r22, r10
    1392:	79 2d       	mov	r23, r9
    1394:	c6 01       	movw	r24, r12
    1396:	0e 94 cb 1c 	call	0x3996	; 0x3996 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    139a:	8c e0       	ldi	r24, 0x0C	; 12
    139c:	c8 2e       	mov	r12, r24
    139e:	d1 2c       	mov	r13, r1
    13a0:	10 e0       	ldi	r17, 0x00	; 0
    13a2:	09 e0       	ldi	r16, 0x09	; 9
    13a4:	61 2f       	mov	r22, r17
    13a6:	61 70       	andi	r22, 0x01	; 1
    13a8:	60 9f       	mul	r22, r16
    13aa:	b0 01       	movw	r22, r0
    13ac:	11 24       	eor	r1, r1
    13ae:	6e 5e       	subi	r22, 0xEE	; 238
    13b0:	7f 4f       	sbci	r23, 0xFF	; 255
    13b2:	20 e0       	ldi	r18, 0x00	; 0
    13b4:	47 e7       	ldi	r20, 0x77	; 119
    13b6:	51 e0       	ldi	r21, 0x01	; 1
    13b8:	c6 01       	movw	r24, r12
    13ba:	0e 94 cb 1c 	call	0x3996	; 0x3996 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    13be:	1f 5f       	subi	r17, 0xFF	; 255
    13c0:	8c e1       	ldi	r24, 0x1C	; 28
    13c2:	c8 0e       	add	r12, r24
    13c4:	d1 1c       	adc	r13, r1
    13c6:	14 30       	cpi	r17, 0x04	; 4
    13c8:	69 f7       	brne	.-38     	; 0x13a4 <game_frame()+0x102>
    13ca:	70 e0       	ldi	r23, 0x00	; 0
    13cc:	60 e0       	ldi	r22, 0x00	; 0
    13ce:	90 e0       	ldi	r25, 0x00	; 0
    13d0:	80 e0       	ldi	r24, 0x00	; 0
    13d2:	0e 94 19 19 	call	0x3232	; 0x3232 <Arduboy2::setCursor(int, int)>
    13d6:	60 e7       	ldi	r22, 0x70	; 112
    13d8:	71 e0       	ldi	r23, 0x01	; 1
    13da:	88 e2       	ldi	r24, 0x28	; 40
    13dc:	91 e0       	ldi	r25, 0x01	; 1
    13de:	0e 94 46 1f 	call	0x3e8c	; 0x3e8c <Print::print(__FlashStringHelper const*)>
    13e2:	4a e0       	ldi	r20, 0x0A	; 10
    13e4:	50 e0       	ldi	r21, 0x00	; 0
    13e6:	6b 2d       	mov	r22, r11
    13e8:	88 e2       	ldi	r24, 0x28	; 40
    13ea:	91 e0       	ldi	r25, 0x01	; 1
    13ec:	0e 94 31 20 	call	0x4062	; 0x4062 <Print::print(unsigned char, int)>
    13f0:	0e 94 4e 17 	call	0x2e9c	; 0x2e9c <Arduboy2Base::display()>
    13f4:	98 95       	break
    13f6:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    13fa:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    13fe:	c3 97       	sbiw	r24, 0x33	; 51
    1400:	a1 f0       	breq	.+40     	; 0x142a <game_frame()+0x188>
    1402:	90 e0       	ldi	r25, 0x00	; 0
    1404:	89 2f       	mov	r24, r25
    1406:	2c 96       	adiw	r28, 0x0c	; 12
    1408:	0f b6       	in	r0, 0x3f	; 63
    140a:	f8 94       	cli
    140c:	de bf       	out	0x3e, r29	; 62
    140e:	0f be       	out	0x3f, r0	; 63
    1410:	cd bf       	out	0x3d, r28	; 61
    1412:	df 91       	pop	r29
    1414:	cf 91       	pop	r28
    1416:	1f 91       	pop	r17
    1418:	0f 91       	pop	r16
    141a:	ff 90       	pop	r15
    141c:	ef 90       	pop	r14
    141e:	df 90       	pop	r13
    1420:	cf 90       	pop	r12
    1422:	bf 90       	pop	r11
    1424:	af 90       	pop	r10
    1426:	9f 90       	pop	r9
    1428:	08 95       	ret
    142a:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <(anonymous namespace)::points>
    142e:	83 30       	cpi	r24, 0x03	; 3
    1430:	41 f7       	brne	.-48     	; 0x1402 <game_frame()+0x160>
    1432:	68 e2       	ldi	r22, 0x28	; 40
    1434:	83 e3       	ldi	r24, 0x33	; 51
    1436:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    143a:	91 e0       	ldi	r25, 0x01	; 1
    143c:	81 11       	cpse	r24, r1
    143e:	e2 cf       	rjmp	.-60     	; 0x1404 <game_frame()+0x162>
    1440:	e0 cf       	rjmp	.-64     	; 0x1402 <game_frame()+0x160>

00001442 <framebuffer_fill()>:
    1442:	cf 93       	push	r28
    1444:	df 93       	push	r29
    1446:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    144a:	98 95       	break
    144c:	81 e0       	ldi	r24, 0x01	; 1
    144e:	0e 94 50 13 	call	0x26a0	; 0x26a0 <Arduboy2Base::fillScreen(unsigned char)>
    1452:	98 95       	break
    1454:	d0 e0       	ldi	r29, 0x00	; 0
    1456:	c0 e0       	ldi	r28, 0x00	; 0
    1458:	05 c0       	rjmp	.+10     	; 0x1464 <framebuffer_fill()+0x22>
    145a:	21 96       	adiw	r28, 0x01	; 1
    145c:	c1 15       	cp	r28, r1
    145e:	f4 e0       	ldi	r31, 0x04	; 4
    1460:	df 07       	cpc	r29, r31
    1462:	61 f0       	breq	.+24     	; 0x147c <framebuffer_fill()+0x3a>
    1464:	0e 94 58 17 	call	0x2eb0	; 0x2eb0 <Arduboy2Base::getBuffer()>
    1468:	8c 0f       	add	r24, r28
    146a:	9d 1f       	adc	r25, r29
    146c:	fc 01       	movw	r30, r24
    146e:	80 81       	ld	r24, Z
    1470:	8f 3f       	cpi	r24, 0xFF	; 255
    1472:	99 f3       	breq	.-26     	; 0x145a <framebuffer_fill()+0x18>
    1474:	80 e0       	ldi	r24, 0x00	; 0
    1476:	df 91       	pop	r29
    1478:	cf 91       	pop	r28
    147a:	08 95       	ret
    147c:	81 e0       	ldi	r24, 0x01	; 1
    147e:	df 91       	pop	r29
    1480:	cf 91       	pop	r28
    1482:	08 95       	ret

00001484 <outline_triangles()>:
    1484:	cf 92       	push	r12
    1486:	ef 92       	push	r14
    1488:	ff 92       	push	r15
    148a:	0f 93       	push	r16
    148c:	1f 93       	push	r17
    148e:	cf 93       	push	r28
    1490:	df 93       	push	r29
    1492:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1496:	98 95       	break
    1498:	d0 e0       	ldi	r29, 0x00	; 0
    149a:	c0 e0       	ldi	r28, 0x00	; 0
    149c:	4c 2f       	mov	r20, r28
    149e:	43 70       	andi	r20, 0x03	; 3
    14a0:	20 e2       	ldi	r18, 0x20	; 32
    14a2:	42 9f       	mul	r20, r18
    14a4:	c0 01       	movw	r24, r0
    14a6:	11 24       	eor	r1, r1
    14a8:	9e 01       	movw	r18, r28
    14aa:	35 95       	asr	r19
    14ac:	27 95       	ror	r18
    14ae:	35 95       	asr	r19
    14b0:	27 95       	ror	r18
    14b2:	b9 01       	movw	r22, r18
    14b4:	66 0f       	add	r22, r22
    14b6:	77 1f       	adc	r23, r23
    14b8:	62 95       	swap	r22
    14ba:	72 95       	swap	r23
    14bc:	70 7f       	andi	r23, 0xF0	; 240
    14be:	76 27       	eor	r23, r22
    14c0:	60 7f       	andi	r22, 0xF0	; 240
    14c2:	76 27       	eor	r23, r22
    14c4:	22 0f       	add	r18, r18
    14c6:	22 0f       	add	r18, r18
    14c8:	f3 e1       	ldi	r31, 0x13	; 19
    14ca:	ef 2e       	mov	r14, r31
    14cc:	e2 0e       	add	r14, r18
    14ce:	e6 0e       	add	r14, r22
    14d0:	f7 2e       	mov	r15, r23
    14d2:	f1 1c       	adc	r15, r1
    14d4:	24 e0       	ldi	r18, 0x04	; 4
    14d6:	e2 0e       	add	r14, r18
    14d8:	f1 1c       	adc	r15, r1
    14da:	8c 01       	movw	r16, r24
    14dc:	03 5f       	subi	r16, 0xF3	; 243
    14de:	1f 4f       	sbci	r17, 0xFF	; 255
    14e0:	9b 01       	movw	r18, r22
    14e2:	2a 5f       	subi	r18, 0xFA	; 250
    14e4:	3f 4f       	sbci	r19, 0xFF	; 255
    14e6:	46 5f       	subi	r20, 0xF6	; 246
    14e8:	44 0f       	add	r20, r20
    14ea:	48 0f       	add	r20, r24
    14ec:	59 2f       	mov	r21, r25
    14ee:	51 1d       	adc	r21, r1
    14f0:	6c 5f       	subi	r22, 0xFC	; 252
    14f2:	7f 4f       	sbci	r23, 0xFF	; 255
    14f4:	cc 24       	eor	r12, r12
    14f6:	c3 94       	inc	r12
    14f8:	04 96       	adiw	r24, 0x04	; 4
    14fa:	0e 94 32 14 	call	0x2864	; 0x2864 <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>
    14fe:	21 96       	adiw	r28, 0x01	; 1
    1500:	c8 30       	cpi	r28, 0x08	; 8
    1502:	d1 05       	cpc	r29, r1
    1504:	59 f6       	brne	.-106    	; 0x149c <outline_triangles()+0x18>
    1506:	98 95       	break
    1508:	10 e0       	ldi	r17, 0x00	; 0
    150a:	00 e0       	ldi	r16, 0x00	; 0
    150c:	d0 2f       	mov	r29, r16
    150e:	d3 70       	andi	r29, 0x03	; 3
    1510:	d2 95       	swap	r29
    1512:	dd 0f       	add	r29, r29
    1514:	d0 7e       	andi	r29, 0xE0	; 224
    1516:	b8 01       	movw	r22, r16
    1518:	75 95       	asr	r23
    151a:	67 95       	ror	r22
    151c:	75 95       	asr	r23
    151e:	67 95       	ror	r22
    1520:	c6 2f       	mov	r28, r22
    1522:	c2 95       	swap	r28
    1524:	cc 0f       	add	r28, r28
    1526:	c0 7e       	andi	r28, 0xE0	; 224
    1528:	64 e0       	ldi	r22, 0x04	; 4
    152a:	6c 0f       	add	r22, r28
    152c:	84 e0       	ldi	r24, 0x04	; 4
    152e:	8d 0f       	add	r24, r29
    1530:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1534:	88 23       	and	r24, r24
    1536:	e1 f0       	breq	.+56     	; 0x1570 <outline_triangles()+0xec>
    1538:	6c 2f       	mov	r22, r28
    153a:	8d 2f       	mov	r24, r29
    153c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1540:	81 11       	cpse	r24, r1
    1542:	16 c0       	rjmp	.+44     	; 0x1570 <outline_triangles()+0xec>
    1544:	6f e0       	ldi	r22, 0x0F	; 15
    1546:	6c 0f       	add	r22, r28
    1548:	8f e0       	ldi	r24, 0x0F	; 15
    154a:	8d 0f       	add	r24, r29
    154c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1550:	81 11       	cpse	r24, r1
    1552:	0e c0       	rjmp	.+28     	; 0x1570 <outline_triangles()+0xec>
    1554:	0f 5f       	subi	r16, 0xFF	; 255
    1556:	1f 4f       	sbci	r17, 0xFF	; 255
    1558:	08 30       	cpi	r16, 0x08	; 8
    155a:	11 05       	cpc	r17, r1
    155c:	b9 f6       	brne	.-82     	; 0x150c <outline_triangles()+0x88>
    155e:	81 e0       	ldi	r24, 0x01	; 1
    1560:	df 91       	pop	r29
    1562:	cf 91       	pop	r28
    1564:	1f 91       	pop	r17
    1566:	0f 91       	pop	r16
    1568:	ff 90       	pop	r15
    156a:	ef 90       	pop	r14
    156c:	cf 90       	pop	r12
    156e:	08 95       	ret
    1570:	80 e0       	ldi	r24, 0x00	; 0
    1572:	df 91       	pop	r29
    1574:	cf 91       	pop	r28
    1576:	1f 91       	pop	r17
    1578:	0f 91       	pop	r16
    157a:	ff 90       	pop	r15
    157c:	ef 90       	pop	r14
    157e:	cf 90       	pop	r12
    1580:	08 95       	ret

00001582 <filled_triangles()>:
    1582:	cf 92       	push	r12
    1584:	ef 92       	push	r14
    1586:	ff 92       	push	r15
    1588:	0f 93       	push	r16
    158a:	1f 93       	push	r17
    158c:	cf 93       	push	r28
    158e:	df 93       	push	r29
    1590:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1594:	98 95       	break
    1596:	d0 e0       	ldi	r29, 0x00	; 0
    1598:	c0 e0       	ldi	r28, 0x00	; 0
    159a:	4c 2f       	mov	r20, r28
    159c:	43 70       	andi	r20, 0x03	; 3
    159e:	20 e2       	ldi	r18, 0x20	; 32
    15a0:	42 9f       	mul	r20, r18
    15a2:	c0 01       	movw	r24, r0
    15a4:	11 24       	eor	r1, r1
    15a6:	9e 01       	movw	r18, r28
    15a8:	35 95       	asr	r19
    15aa:	27 95       	ror	r18
    15ac:	35 95       	asr	r19
    15ae:	27 95       	ror	r18
    15b0:	b9 01       	movw	r22, r18
    15b2:	66 0f       	add	r22, r22
    15b4:	77 1f       	adc	r23, r23
    15b6:	62 95       	swap	r22
    15b8:	72 95       	swap	r23
    15ba:	70 7f       	andi	r23, 0xF0	; 240
    15bc:	76 27       	eor	r23, r22
    15be:	60 7f       	andi	r22, 0xF0	; 240
    15c0:	76 27       	eor	r23, r22
    15c2:	22 0f       	add	r18, r18
    15c4:	22 0f       	add	r18, r18
    15c6:	f3 e1       	ldi	r31, 0x13	; 19
    15c8:	ef 2e       	mov	r14, r31
    15ca:	e2 0e       	add	r14, r18
    15cc:	e6 0e       	add	r14, r22
    15ce:	f7 2e       	mov	r15, r23
    15d0:	f1 1c       	adc	r15, r1
    15d2:	24 e0       	ldi	r18, 0x04	; 4
    15d4:	e2 0e       	add	r14, r18
    15d6:	f1 1c       	adc	r15, r1
    15d8:	8c 01       	movw	r16, r24
    15da:	03 5f       	subi	r16, 0xF3	; 243
    15dc:	1f 4f       	sbci	r17, 0xFF	; 255
    15de:	9b 01       	movw	r18, r22
    15e0:	2a 5f       	subi	r18, 0xFA	; 250
    15e2:	3f 4f       	sbci	r19, 0xFF	; 255
    15e4:	46 5f       	subi	r20, 0xF6	; 246
    15e6:	44 0f       	add	r20, r20
    15e8:	48 0f       	add	r20, r24
    15ea:	59 2f       	mov	r21, r25
    15ec:	51 1d       	adc	r21, r1
    15ee:	6c 5f       	subi	r22, 0xFC	; 252
    15f0:	7f 4f       	sbci	r23, 0xFF	; 255
    15f2:	cc 24       	eor	r12, r12
    15f4:	c3 94       	inc	r12
    15f6:	04 96       	adiw	r24, 0x04	; 4
    15f8:	0e 94 65 14 	call	0x28ca	; 0x28ca <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>
    15fc:	21 96       	adiw	r28, 0x01	; 1
    15fe:	c8 30       	cpi	r28, 0x08	; 8
    1600:	d1 05       	cpc	r29, r1
    1602:	59 f6       	brne	.-106    	; 0x159a <filled_triangles()+0x18>
    1604:	98 95       	break
    1606:	10 e0       	ldi	r17, 0x00	; 0
    1608:	00 e0       	ldi	r16, 0x00	; 0
    160a:	d0 2f       	mov	r29, r16
    160c:	d3 70       	andi	r29, 0x03	; 3
    160e:	d2 95       	swap	r29
    1610:	dd 0f       	add	r29, r29
    1612:	d0 7e       	andi	r29, 0xE0	; 224
    1614:	b8 01       	movw	r22, r16
    1616:	75 95       	asr	r23
    1618:	67 95       	ror	r22
    161a:	75 95       	asr	r23
    161c:	67 95       	ror	r22
    161e:	c6 2f       	mov	r28, r22
    1620:	c2 95       	swap	r28
    1622:	cc 0f       	add	r28, r28
    1624:	c0 7e       	andi	r28, 0xE0	; 224
    1626:	64 e0       	ldi	r22, 0x04	; 4
    1628:	6c 0f       	add	r22, r28
    162a:	84 e0       	ldi	r24, 0x04	; 4
    162c:	8d 0f       	add	r24, r29
    162e:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1632:	88 23       	and	r24, r24
    1634:	e1 f0       	breq	.+56     	; 0x166e <filled_triangles()+0xec>
    1636:	6c 2f       	mov	r22, r28
    1638:	8d 2f       	mov	r24, r29
    163a:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    163e:	81 11       	cpse	r24, r1
    1640:	16 c0       	rjmp	.+44     	; 0x166e <filled_triangles()+0xec>
    1642:	6f e0       	ldi	r22, 0x0F	; 15
    1644:	6c 0f       	add	r22, r28
    1646:	8f e0       	ldi	r24, 0x0F	; 15
    1648:	8d 0f       	add	r24, r29
    164a:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    164e:	81 30       	cpi	r24, 0x01	; 1
    1650:	71 f4       	brne	.+28     	; 0x166e <filled_triangles()+0xec>
    1652:	0f 5f       	subi	r16, 0xFF	; 255
    1654:	1f 4f       	sbci	r17, 0xFF	; 255
    1656:	08 30       	cpi	r16, 0x08	; 8
    1658:	11 05       	cpc	r17, r1
    165a:	b9 f6       	brne	.-82     	; 0x160a <filled_triangles()+0x88>
    165c:	81 e0       	ldi	r24, 0x01	; 1
    165e:	df 91       	pop	r29
    1660:	cf 91       	pop	r28
    1662:	1f 91       	pop	r17
    1664:	0f 91       	pop	r16
    1666:	ff 90       	pop	r15
    1668:	ef 90       	pop	r14
    166a:	cf 90       	pop	r12
    166c:	08 95       	ret
    166e:	80 e0       	ldi	r24, 0x00	; 0
    1670:	df 91       	pop	r29
    1672:	cf 91       	pop	r28
    1674:	1f 91       	pop	r17
    1676:	0f 91       	pop	r16
    1678:	ff 90       	pop	r15
    167a:	ef 90       	pop	r14
    167c:	cf 90       	pop	r12
    167e:	08 95       	ret

00001680 <outline_circles()>:
    1680:	ef 92       	push	r14
    1682:	ff 92       	push	r15
    1684:	0f 93       	push	r16
    1686:	1f 93       	push	r17
    1688:	cf 93       	push	r28
    168a:	df 93       	push	r29
    168c:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1690:	98 95       	break
    1692:	15 e0       	ldi	r17, 0x05	; 5
    1694:	d0 e0       	ldi	r29, 0x00	; 0
    1696:	c0 e0       	ldi	r28, 0x00	; 0
    1698:	be 01       	movw	r22, r28
    169a:	75 95       	asr	r23
    169c:	67 95       	ror	r22
    169e:	75 95       	asr	r23
    16a0:	67 95       	ror	r22
    16a2:	66 0f       	add	r22, r22
    16a4:	77 1f       	adc	r23, r23
    16a6:	62 95       	swap	r22
    16a8:	72 95       	swap	r23
    16aa:	70 7f       	andi	r23, 0xF0	; 240
    16ac:	76 27       	eor	r23, r22
    16ae:	60 7f       	andi	r22, 0xF0	; 240
    16b0:	76 27       	eor	r23, r22
    16b2:	61 5f       	subi	r22, 0xF1	; 241
    16b4:	7f 4f       	sbci	r23, 0xFF	; 255
    16b6:	8c 2f       	mov	r24, r28
    16b8:	83 70       	andi	r24, 0x03	; 3
    16ba:	20 e2       	ldi	r18, 0x20	; 32
    16bc:	82 9f       	mul	r24, r18
    16be:	c0 01       	movw	r24, r0
    16c0:	11 24       	eor	r1, r1
    16c2:	21 e0       	ldi	r18, 0x01	; 1
    16c4:	41 2f       	mov	r20, r17
    16c6:	0f 96       	adiw	r24, 0x0f	; 15
    16c8:	0e 94 66 0e 	call	0x1ccc	; 0x1ccc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
    16cc:	21 96       	adiw	r28, 0x01	; 1
    16ce:	1f 5f       	subi	r17, 0xFF	; 255
    16d0:	c8 30       	cpi	r28, 0x08	; 8
    16d2:	d1 05       	cpc	r29, r1
    16d4:	09 f7       	brne	.-62     	; 0x1698 <outline_circles()+0x18>
    16d6:	98 95       	break
    16d8:	2a e0       	ldi	r18, 0x0A	; 10
    16da:	f2 2e       	mov	r15, r18
    16dc:	10 e0       	ldi	r17, 0x00	; 0
    16de:	00 e0       	ldi	r16, 0x00	; 0
    16e0:	d0 2f       	mov	r29, r16
    16e2:	d3 70       	andi	r29, 0x03	; 3
    16e4:	d2 95       	swap	r29
    16e6:	dd 0f       	add	r29, r29
    16e8:	d0 7e       	andi	r29, 0xE0	; 224
    16ea:	b8 01       	movw	r22, r16
    16ec:	75 95       	asr	r23
    16ee:	67 95       	ror	r22
    16f0:	75 95       	asr	r23
    16f2:	67 95       	ror	r22
    16f4:	c6 2f       	mov	r28, r22
    16f6:	c2 95       	swap	r28
    16f8:	cc 0f       	add	r28, r28
    16fa:	c0 7e       	andi	r28, 0xE0	; 224
    16fc:	9f e0       	ldi	r25, 0x0F	; 15
    16fe:	e9 2e       	mov	r14, r25
    1700:	ed 0e       	add	r14, r29
    1702:	6c 2f       	mov	r22, r28
    1704:	6f 0d       	add	r22, r15
    1706:	8e 2d       	mov	r24, r14
    1708:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    170c:	88 23       	and	r24, r24
    170e:	d9 f0       	breq	.+54     	; 0x1746 <outline_circles()+0xc6>
    1710:	6c 2f       	mov	r22, r28
    1712:	8d 2f       	mov	r24, r29
    1714:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1718:	81 11       	cpse	r24, r1
    171a:	15 c0       	rjmp	.+42     	; 0x1746 <outline_circles()+0xc6>
    171c:	6f e0       	ldi	r22, 0x0F	; 15
    171e:	6c 0f       	add	r22, r28
    1720:	8e 2d       	mov	r24, r14
    1722:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1726:	81 11       	cpse	r24, r1
    1728:	0e c0       	rjmp	.+28     	; 0x1746 <outline_circles()+0xc6>
    172a:	0f 5f       	subi	r16, 0xFF	; 255
    172c:	1f 4f       	sbci	r17, 0xFF	; 255
    172e:	fa 94       	dec	r15
    1730:	08 30       	cpi	r16, 0x08	; 8
    1732:	11 05       	cpc	r17, r1
    1734:	a9 f6       	brne	.-86     	; 0x16e0 <outline_circles()+0x60>
    1736:	81 e0       	ldi	r24, 0x01	; 1
    1738:	df 91       	pop	r29
    173a:	cf 91       	pop	r28
    173c:	1f 91       	pop	r17
    173e:	0f 91       	pop	r16
    1740:	ff 90       	pop	r15
    1742:	ef 90       	pop	r14
    1744:	08 95       	ret
    1746:	80 e0       	ldi	r24, 0x00	; 0
    1748:	df 91       	pop	r29
    174a:	cf 91       	pop	r28
    174c:	1f 91       	pop	r17
    174e:	0f 91       	pop	r16
    1750:	ff 90       	pop	r15
    1752:	ef 90       	pop	r14
    1754:	08 95       	ret

00001756 <filled_circles()>:
    1756:	ef 92       	push	r14
    1758:	ff 92       	push	r15
    175a:	0f 93       	push	r16
    175c:	1f 93       	push	r17
    175e:	cf 93       	push	r28
    1760:	df 93       	push	r29
    1762:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1766:	98 95       	break
    1768:	15 e0       	ldi	r17, 0x05	; 5
    176a:	d0 e0       	ldi	r29, 0x00	; 0
    176c:	c0 e0       	ldi	r28, 0x00	; 0
    176e:	be 01       	movw	r22, r28
    1770:	75 95       	asr	r23
    1772:	67 95       	ror	r22
    1774:	75 95       	asr	r23
    1776:	67 95       	ror	r22
    1778:	66 0f       	add	r22, r22
    177a:	77 1f       	adc	r23, r23
    177c:	62 95       	swap	r22
    177e:	72 95       	swap	r23
    1780:	70 7f       	andi	r23, 0xF0	; 240
    1782:	76 27       	eor	r23, r22
    1784:	60 7f       	andi	r22, 0xF0	; 240
    1786:	76 27       	eor	r23, r22
    1788:	61 5f       	subi	r22, 0xF1	; 241
    178a:	7f 4f       	sbci	r23, 0xFF	; 255
    178c:	8c 2f       	mov	r24, r28
    178e:	83 70       	andi	r24, 0x03	; 3
    1790:	20 e2       	ldi	r18, 0x20	; 32
    1792:	82 9f       	mul	r24, r18
    1794:	c0 01       	movw	r24, r0
    1796:	11 24       	eor	r1, r1
    1798:	21 e0       	ldi	r18, 0x01	; 1
    179a:	41 2f       	mov	r20, r17
    179c:	0f 96       	adiw	r24, 0x0f	; 15
    179e:	0e 94 ce 12 	call	0x259c	; 0x259c <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
    17a2:	21 96       	adiw	r28, 0x01	; 1
    17a4:	1f 5f       	subi	r17, 0xFF	; 255
    17a6:	c8 30       	cpi	r28, 0x08	; 8
    17a8:	d1 05       	cpc	r29, r1
    17aa:	09 f7       	brne	.-62     	; 0x176e <filled_circles()+0x18>
    17ac:	98 95       	break
    17ae:	2a e0       	ldi	r18, 0x0A	; 10
    17b0:	f2 2e       	mov	r15, r18
    17b2:	10 e0       	ldi	r17, 0x00	; 0
    17b4:	00 e0       	ldi	r16, 0x00	; 0
    17b6:	d0 2f       	mov	r29, r16
    17b8:	d3 70       	andi	r29, 0x03	; 3
    17ba:	d2 95       	swap	r29
    17bc:	dd 0f       	add	r29, r29
    17be:	d0 7e       	andi	r29, 0xE0	; 224
    17c0:	b8 01       	movw	r22, r16
    17c2:	75 95       	asr	r23
    17c4:	67 95       	ror	r22
    17c6:	75 95       	asr	r23
    17c8:	67 95       	ror	r22
    17ca:	c6 2f       	mov	r28, r22
    17cc:	c2 95       	swap	r28
    17ce:	cc 0f       	add	r28, r28
    17d0:	c0 7e       	andi	r28, 0xE0	; 224
    17d2:	9f e0       	ldi	r25, 0x0F	; 15
    17d4:	e9 2e       	mov	r14, r25
    17d6:	ed 0e       	add	r14, r29
    17d8:	6c 2f       	mov	r22, r28
    17da:	6f 0d       	add	r22, r15
    17dc:	8e 2d       	mov	r24, r14
    17de:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    17e2:	88 23       	and	r24, r24
    17e4:	d9 f0       	breq	.+54     	; 0x181c <filled_circles()+0xc6>
    17e6:	6c 2f       	mov	r22, r28
    17e8:	8d 2f       	mov	r24, r29
    17ea:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    17ee:	81 11       	cpse	r24, r1
    17f0:	15 c0       	rjmp	.+42     	; 0x181c <filled_circles()+0xc6>
    17f2:	6f e0       	ldi	r22, 0x0F	; 15
    17f4:	6c 0f       	add	r22, r28
    17f6:	8e 2d       	mov	r24, r14
    17f8:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    17fc:	81 30       	cpi	r24, 0x01	; 1
    17fe:	71 f4       	brne	.+28     	; 0x181c <filled_circles()+0xc6>
    1800:	0f 5f       	subi	r16, 0xFF	; 255
    1802:	1f 4f       	sbci	r17, 0xFF	; 255
    1804:	fa 94       	dec	r15
    1806:	08 30       	cpi	r16, 0x08	; 8
    1808:	11 05       	cpc	r17, r1
    180a:	a9 f6       	brne	.-86     	; 0x17b6 <filled_circles()+0x60>
    180c:	81 e0       	ldi	r24, 0x01	; 1
    180e:	df 91       	pop	r29
    1810:	cf 91       	pop	r28
    1812:	1f 91       	pop	r17
    1814:	0f 91       	pop	r16
    1816:	ff 90       	pop	r15
    1818:	ef 90       	pop	r14
    181a:	08 95       	ret
    181c:	80 e0       	ldi	r24, 0x00	; 0
    181e:	df 91       	pop	r29
    1820:	cf 91       	pop	r28
    1822:	1f 91       	pop	r17
    1824:	0f 91       	pop	r16
    1826:	ff 90       	pop	r15
    1828:	ef 90       	pop	r14
    182a:	08 95       	ret

0000182c <outline_rounded_rectangles()>:
    182c:	ef 92       	push	r14
    182e:	ff 92       	push	r15
    1830:	0f 93       	push	r16
    1832:	1f 93       	push	r17
    1834:	cf 93       	push	r28
    1836:	df 93       	push	r29
    1838:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    183c:	98 95       	break
    183e:	d0 e0       	ldi	r29, 0x00	; 0
    1840:	c0 e0       	ldi	r28, 0x00	; 0
    1842:	8c 2f       	mov	r24, r28
    1844:	83 70       	andi	r24, 0x03	; 3
    1846:	be 01       	movw	r22, r28
    1848:	75 95       	asr	r23
    184a:	67 95       	ror	r22
    184c:	75 95       	asr	r23
    184e:	67 95       	ror	r22
    1850:	03 e0       	ldi	r16, 0x03	; 3
    1852:	08 0f       	add	r16, r24
    1854:	26 2f       	mov	r18, r22
    1856:	22 0f       	add	r18, r18
    1858:	22 0f       	add	r18, r18
    185a:	2d 5e       	subi	r18, 0xED	; 237
    185c:	4a e0       	ldi	r20, 0x0A	; 10
    185e:	48 0f       	add	r20, r24
    1860:	44 0f       	add	r20, r20
    1862:	66 0f       	add	r22, r22
    1864:	77 1f       	adc	r23, r23
    1866:	62 95       	swap	r22
    1868:	72 95       	swap	r23
    186a:	70 7f       	andi	r23, 0xF0	; 240
    186c:	76 27       	eor	r23, r22
    186e:	60 7f       	andi	r22, 0xF0	; 240
    1870:	76 27       	eor	r23, r22
    1872:	6c 5f       	subi	r22, 0xFC	; 252
    1874:	7f 4f       	sbci	r23, 0xFF	; 255
    1876:	30 e2       	ldi	r19, 0x20	; 32
    1878:	83 9f       	mul	r24, r19
    187a:	c0 01       	movw	r24, r0
    187c:	11 24       	eor	r1, r1
    187e:	ee 24       	eor	r14, r14
    1880:	e3 94       	inc	r14
    1882:	03 96       	adiw	r24, 0x03	; 3
    1884:	0e 94 5c 13 	call	0x26b8	; 0x26b8 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1888:	21 96       	adiw	r28, 0x01	; 1
    188a:	c8 30       	cpi	r28, 0x08	; 8
    188c:	d1 05       	cpc	r29, r1
    188e:	c9 f6       	brne	.-78     	; 0x1842 <outline_rounded_rectangles()+0x16>
    1890:	98 95       	break
    1892:	10 e0       	ldi	r17, 0x00	; 0
    1894:	00 e0       	ldi	r16, 0x00	; 0
    1896:	d0 2f       	mov	r29, r16
    1898:	d3 70       	andi	r29, 0x03	; 3
    189a:	d2 95       	swap	r29
    189c:	dd 0f       	add	r29, r29
    189e:	d0 7e       	andi	r29, 0xE0	; 224
    18a0:	b8 01       	movw	r22, r16
    18a2:	75 95       	asr	r23
    18a4:	67 95       	ror	r22
    18a6:	75 95       	asr	r23
    18a8:	67 95       	ror	r22
    18aa:	c6 2f       	mov	r28, r22
    18ac:	c2 95       	swap	r28
    18ae:	cc 0f       	add	r28, r28
    18b0:	c0 7e       	andi	r28, 0xE0	; 224
    18b2:	9f e0       	ldi	r25, 0x0F	; 15
    18b4:	f9 2e       	mov	r15, r25
    18b6:	fd 0e       	add	r15, r29
    18b8:	64 e0       	ldi	r22, 0x04	; 4
    18ba:	6c 0f       	add	r22, r28
    18bc:	8f 2d       	mov	r24, r15
    18be:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18c2:	88 23       	and	r24, r24
    18c4:	d1 f0       	breq	.+52     	; 0x18fa <outline_rounded_rectangles()+0xce>
    18c6:	6c 2f       	mov	r22, r28
    18c8:	8d 2f       	mov	r24, r29
    18ca:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18ce:	81 11       	cpse	r24, r1
    18d0:	14 c0       	rjmp	.+40     	; 0x18fa <outline_rounded_rectangles()+0xce>
    18d2:	6f e0       	ldi	r22, 0x0F	; 15
    18d4:	6c 0f       	add	r22, r28
    18d6:	8f 2d       	mov	r24, r15
    18d8:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    18dc:	81 11       	cpse	r24, r1
    18de:	0d c0       	rjmp	.+26     	; 0x18fa <outline_rounded_rectangles()+0xce>
    18e0:	0f 5f       	subi	r16, 0xFF	; 255
    18e2:	1f 4f       	sbci	r17, 0xFF	; 255
    18e4:	08 30       	cpi	r16, 0x08	; 8
    18e6:	11 05       	cpc	r17, r1
    18e8:	b1 f6       	brne	.-84     	; 0x1896 <outline_rounded_rectangles()+0x6a>
    18ea:	81 e0       	ldi	r24, 0x01	; 1
    18ec:	df 91       	pop	r29
    18ee:	cf 91       	pop	r28
    18f0:	1f 91       	pop	r17
    18f2:	0f 91       	pop	r16
    18f4:	ff 90       	pop	r15
    18f6:	ef 90       	pop	r14
    18f8:	08 95       	ret
    18fa:	80 e0       	ldi	r24, 0x00	; 0
    18fc:	df 91       	pop	r29
    18fe:	cf 91       	pop	r28
    1900:	1f 91       	pop	r17
    1902:	0f 91       	pop	r16
    1904:	ff 90       	pop	r15
    1906:	ef 90       	pop	r14
    1908:	08 95       	ret

0000190a <filled_rounded_rectangles()>:
    190a:	ef 92       	push	r14
    190c:	ff 92       	push	r15
    190e:	0f 93       	push	r16
    1910:	1f 93       	push	r17
    1912:	cf 93       	push	r28
    1914:	df 93       	push	r29
    1916:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    191a:	98 95       	break
    191c:	d0 e0       	ldi	r29, 0x00	; 0
    191e:	c0 e0       	ldi	r28, 0x00	; 0
    1920:	8c 2f       	mov	r24, r28
    1922:	83 70       	andi	r24, 0x03	; 3
    1924:	be 01       	movw	r22, r28
    1926:	75 95       	asr	r23
    1928:	67 95       	ror	r22
    192a:	75 95       	asr	r23
    192c:	67 95       	ror	r22
    192e:	03 e0       	ldi	r16, 0x03	; 3
    1930:	08 0f       	add	r16, r24
    1932:	26 2f       	mov	r18, r22
    1934:	22 0f       	add	r18, r18
    1936:	22 0f       	add	r18, r18
    1938:	2d 5e       	subi	r18, 0xED	; 237
    193a:	4a e0       	ldi	r20, 0x0A	; 10
    193c:	48 0f       	add	r20, r24
    193e:	44 0f       	add	r20, r20
    1940:	66 0f       	add	r22, r22
    1942:	77 1f       	adc	r23, r23
    1944:	62 95       	swap	r22
    1946:	72 95       	swap	r23
    1948:	70 7f       	andi	r23, 0xF0	; 240
    194a:	76 27       	eor	r23, r22
    194c:	60 7f       	andi	r22, 0xF0	; 240
    194e:	76 27       	eor	r23, r22
    1950:	6c 5f       	subi	r22, 0xFC	; 252
    1952:	7f 4f       	sbci	r23, 0xFF	; 255
    1954:	30 e2       	ldi	r19, 0x20	; 32
    1956:	83 9f       	mul	r24, r19
    1958:	c0 01       	movw	r24, r0
    195a:	11 24       	eor	r1, r1
    195c:	ee 24       	eor	r14, r14
    195e:	e3 94       	inc	r14
    1960:	03 96       	adiw	r24, 0x03	; 3
    1962:	0e 94 d5 13 	call	0x27aa	; 0x27aa <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    1966:	21 96       	adiw	r28, 0x01	; 1
    1968:	c8 30       	cpi	r28, 0x08	; 8
    196a:	d1 05       	cpc	r29, r1
    196c:	c9 f6       	brne	.-78     	; 0x1920 <filled_rounded_rectangles()+0x16>
    196e:	98 95       	break
    1970:	10 e0       	ldi	r17, 0x00	; 0
    1972:	00 e0       	ldi	r16, 0x00	; 0
    1974:	d0 2f       	mov	r29, r16
    1976:	d3 70       	andi	r29, 0x03	; 3
    1978:	d2 95       	swap	r29
    197a:	dd 0f       	add	r29, r29
    197c:	d0 7e       	andi	r29, 0xE0	; 224
    197e:	b8 01       	movw	r22, r16
    1980:	75 95       	asr	r23
    1982:	67 95       	ror	r22
    1984:	75 95       	asr	r23
    1986:	67 95       	ror	r22
    1988:	c6 2f       	mov	r28, r22
    198a:	c2 95       	swap	r28
    198c:	cc 0f       	add	r28, r28
    198e:	c0 7e       	andi	r28, 0xE0	; 224
    1990:	9f e0       	ldi	r25, 0x0F	; 15
    1992:	f9 2e       	mov	r15, r25
    1994:	fd 0e       	add	r15, r29
    1996:	64 e0       	ldi	r22, 0x04	; 4
    1998:	6c 0f       	add	r22, r28
    199a:	8f 2d       	mov	r24, r15
    199c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19a0:	88 23       	and	r24, r24
    19a2:	d1 f0       	breq	.+52     	; 0x19d8 <filled_rounded_rectangles()+0xce>
    19a4:	6c 2f       	mov	r22, r28
    19a6:	8d 2f       	mov	r24, r29
    19a8:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19ac:	81 11       	cpse	r24, r1
    19ae:	14 c0       	rjmp	.+40     	; 0x19d8 <filled_rounded_rectangles()+0xce>
    19b0:	6f e0       	ldi	r22, 0x0F	; 15
    19b2:	6c 0f       	add	r22, r28
    19b4:	8f 2d       	mov	r24, r15
    19b6:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    19ba:	81 30       	cpi	r24, 0x01	; 1
    19bc:	69 f4       	brne	.+26     	; 0x19d8 <filled_rounded_rectangles()+0xce>
    19be:	0f 5f       	subi	r16, 0xFF	; 255
    19c0:	1f 4f       	sbci	r17, 0xFF	; 255
    19c2:	08 30       	cpi	r16, 0x08	; 8
    19c4:	11 05       	cpc	r17, r1
    19c6:	b1 f6       	brne	.-84     	; 0x1974 <filled_rounded_rectangles()+0x6a>
    19c8:	81 e0       	ldi	r24, 0x01	; 1
    19ca:	df 91       	pop	r29
    19cc:	cf 91       	pop	r28
    19ce:	1f 91       	pop	r17
    19d0:	0f 91       	pop	r16
    19d2:	ff 90       	pop	r15
    19d4:	ef 90       	pop	r14
    19d6:	08 95       	ret
    19d8:	80 e0       	ldi	r24, 0x00	; 0
    19da:	df 91       	pop	r29
    19dc:	cf 91       	pop	r28
    19de:	1f 91       	pop	r17
    19e0:	0f 91       	pop	r16
    19e2:	ff 90       	pop	r15
    19e4:	ef 90       	pop	r14
    19e6:	08 95       	ret

000019e8 <outline_rectangles()>:
    19e8:	ff 92       	push	r15
    19ea:	0f 93       	push	r16
    19ec:	1f 93       	push	r17
    19ee:	cf 93       	push	r28
    19f0:	df 93       	push	r29
    19f2:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    19f6:	98 95       	break
    19f8:	d0 e0       	ldi	r29, 0x00	; 0
    19fa:	c0 e0       	ldi	r28, 0x00	; 0
    19fc:	8c 2f       	mov	r24, r28
    19fe:	83 70       	andi	r24, 0x03	; 3
    1a00:	be 01       	movw	r22, r28
    1a02:	75 95       	asr	r23
    1a04:	67 95       	ror	r22
    1a06:	75 95       	asr	r23
    1a08:	67 95       	ror	r22
    1a0a:	26 2f       	mov	r18, r22
    1a0c:	22 0f       	add	r18, r18
    1a0e:	22 0f       	add	r18, r18
    1a10:	2d 5e       	subi	r18, 0xED	; 237
    1a12:	4a e0       	ldi	r20, 0x0A	; 10
    1a14:	48 0f       	add	r20, r24
    1a16:	44 0f       	add	r20, r20
    1a18:	66 0f       	add	r22, r22
    1a1a:	77 1f       	adc	r23, r23
    1a1c:	62 95       	swap	r22
    1a1e:	72 95       	swap	r23
    1a20:	70 7f       	andi	r23, 0xF0	; 240
    1a22:	76 27       	eor	r23, r22
    1a24:	60 7f       	andi	r22, 0xF0	; 240
    1a26:	76 27       	eor	r23, r22
    1a28:	6c 5f       	subi	r22, 0xFC	; 252
    1a2a:	7f 4f       	sbci	r23, 0xFF	; 255
    1a2c:	30 e2       	ldi	r19, 0x20	; 32
    1a2e:	83 9f       	mul	r24, r19
    1a30:	c0 01       	movw	r24, r0
    1a32:	11 24       	eor	r1, r1
    1a34:	01 e0       	ldi	r16, 0x01	; 1
    1a36:	03 96       	adiw	r24, 0x03	; 3
    1a38:	0e 94 f1 12 	call	0x25e2	; 0x25e2 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
    1a3c:	21 96       	adiw	r28, 0x01	; 1
    1a3e:	c8 30       	cpi	r28, 0x08	; 8
    1a40:	d1 05       	cpc	r29, r1
    1a42:	e1 f6       	brne	.-72     	; 0x19fc <outline_rectangles()+0x14>
    1a44:	98 95       	break
    1a46:	10 e0       	ldi	r17, 0x00	; 0
    1a48:	00 e0       	ldi	r16, 0x00	; 0
    1a4a:	d0 2f       	mov	r29, r16
    1a4c:	d3 70       	andi	r29, 0x03	; 3
    1a4e:	d2 95       	swap	r29
    1a50:	dd 0f       	add	r29, r29
    1a52:	d0 7e       	andi	r29, 0xE0	; 224
    1a54:	b8 01       	movw	r22, r16
    1a56:	75 95       	asr	r23
    1a58:	67 95       	ror	r22
    1a5a:	75 95       	asr	r23
    1a5c:	67 95       	ror	r22
    1a5e:	c6 2f       	mov	r28, r22
    1a60:	c2 95       	swap	r28
    1a62:	cc 0f       	add	r28, r28
    1a64:	c0 7e       	andi	r28, 0xE0	; 224
    1a66:	9f e0       	ldi	r25, 0x0F	; 15
    1a68:	f9 2e       	mov	r15, r25
    1a6a:	fd 0e       	add	r15, r29
    1a6c:	64 e0       	ldi	r22, 0x04	; 4
    1a6e:	6c 0f       	add	r22, r28
    1a70:	8f 2d       	mov	r24, r15
    1a72:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a76:	88 23       	and	r24, r24
    1a78:	c9 f0       	breq	.+50     	; 0x1aac <outline_rectangles()+0xc4>
    1a7a:	6c 2f       	mov	r22, r28
    1a7c:	8d 2f       	mov	r24, r29
    1a7e:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a82:	81 11       	cpse	r24, r1
    1a84:	13 c0       	rjmp	.+38     	; 0x1aac <outline_rectangles()+0xc4>
    1a86:	6f e0       	ldi	r22, 0x0F	; 15
    1a88:	6c 0f       	add	r22, r28
    1a8a:	8f 2d       	mov	r24, r15
    1a8c:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1a90:	81 11       	cpse	r24, r1
    1a92:	0c c0       	rjmp	.+24     	; 0x1aac <outline_rectangles()+0xc4>
    1a94:	0f 5f       	subi	r16, 0xFF	; 255
    1a96:	1f 4f       	sbci	r17, 0xFF	; 255
    1a98:	08 30       	cpi	r16, 0x08	; 8
    1a9a:	11 05       	cpc	r17, r1
    1a9c:	b1 f6       	brne	.-84     	; 0x1a4a <outline_rectangles()+0x62>
    1a9e:	81 e0       	ldi	r24, 0x01	; 1
    1aa0:	df 91       	pop	r29
    1aa2:	cf 91       	pop	r28
    1aa4:	1f 91       	pop	r17
    1aa6:	0f 91       	pop	r16
    1aa8:	ff 90       	pop	r15
    1aaa:	08 95       	ret
    1aac:	80 e0       	ldi	r24, 0x00	; 0
    1aae:	df 91       	pop	r29
    1ab0:	cf 91       	pop	r28
    1ab2:	1f 91       	pop	r17
    1ab4:	0f 91       	pop	r16
    1ab6:	ff 90       	pop	r15
    1ab8:	08 95       	ret

00001aba <filled_rectangles()>:
    1aba:	ff 92       	push	r15
    1abc:	0f 93       	push	r16
    1abe:	1f 93       	push	r17
    1ac0:	cf 93       	push	r28
    1ac2:	df 93       	push	r29
    1ac4:	0e 94 35 19 	call	0x326a	; 0x326a <Arduboy2::clear()>
    1ac8:	98 95       	break
    1aca:	d0 e0       	ldi	r29, 0x00	; 0
    1acc:	c0 e0       	ldi	r28, 0x00	; 0
    1ace:	8c 2f       	mov	r24, r28
    1ad0:	83 70       	andi	r24, 0x03	; 3
    1ad2:	be 01       	movw	r22, r28
    1ad4:	75 95       	asr	r23
    1ad6:	67 95       	ror	r22
    1ad8:	75 95       	asr	r23
    1ada:	67 95       	ror	r22
    1adc:	26 2f       	mov	r18, r22
    1ade:	22 0f       	add	r18, r18
    1ae0:	22 0f       	add	r18, r18
    1ae2:	2d 5e       	subi	r18, 0xED	; 237
    1ae4:	4a e0       	ldi	r20, 0x0A	; 10
    1ae6:	48 0f       	add	r20, r24
    1ae8:	44 0f       	add	r20, r20
    1aea:	66 0f       	add	r22, r22
    1aec:	77 1f       	adc	r23, r23
    1aee:	62 95       	swap	r22
    1af0:	72 95       	swap	r23
    1af2:	70 7f       	andi	r23, 0xF0	; 240
    1af4:	76 27       	eor	r23, r22
    1af6:	60 7f       	andi	r22, 0xF0	; 240
    1af8:	76 27       	eor	r23, r22
    1afa:	6c 5f       	subi	r22, 0xFC	; 252
    1afc:	7f 4f       	sbci	r23, 0xFF	; 255
    1afe:	30 e2       	ldi	r19, 0x20	; 32
    1b00:	83 9f       	mul	r24, r19
    1b02:	c0 01       	movw	r24, r0
    1b04:	11 24       	eor	r1, r1
    1b06:	01 e0       	ldi	r16, 0x01	; 1
    1b08:	03 96       	adiw	r24, 0x03	; 3
    1b0a:	0e 94 2c 13 	call	0x2658	; 0x2658 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1b0e:	21 96       	adiw	r28, 0x01	; 1
    1b10:	c8 30       	cpi	r28, 0x08	; 8
    1b12:	d1 05       	cpc	r29, r1
    1b14:	e1 f6       	brne	.-72     	; 0x1ace <filled_rectangles()+0x14>
    1b16:	98 95       	break
    1b18:	10 e0       	ldi	r17, 0x00	; 0
    1b1a:	00 e0       	ldi	r16, 0x00	; 0
    1b1c:	d0 2f       	mov	r29, r16
    1b1e:	d3 70       	andi	r29, 0x03	; 3
    1b20:	d2 95       	swap	r29
    1b22:	dd 0f       	add	r29, r29
    1b24:	d0 7e       	andi	r29, 0xE0	; 224
    1b26:	b8 01       	movw	r22, r16
    1b28:	75 95       	asr	r23
    1b2a:	67 95       	ror	r22
    1b2c:	75 95       	asr	r23
    1b2e:	67 95       	ror	r22
    1b30:	c6 2f       	mov	r28, r22
    1b32:	c2 95       	swap	r28
    1b34:	cc 0f       	add	r28, r28
    1b36:	c0 7e       	andi	r28, 0xE0	; 224
    1b38:	9f e0       	ldi	r25, 0x0F	; 15
    1b3a:	f9 2e       	mov	r15, r25
    1b3c:	fd 0e       	add	r15, r29
    1b3e:	64 e0       	ldi	r22, 0x04	; 4
    1b40:	6c 0f       	add	r22, r28
    1b42:	8f 2d       	mov	r24, r15
    1b44:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b48:	88 23       	and	r24, r24
    1b4a:	c9 f0       	breq	.+50     	; 0x1b7e <filled_rectangles()+0xc4>
    1b4c:	6c 2f       	mov	r22, r28
    1b4e:	8d 2f       	mov	r24, r29
    1b50:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b54:	81 11       	cpse	r24, r1
    1b56:	13 c0       	rjmp	.+38     	; 0x1b7e <filled_rectangles()+0xc4>
    1b58:	6f e0       	ldi	r22, 0x0F	; 15
    1b5a:	6c 0f       	add	r22, r28
    1b5c:	8f 2d       	mov	r24, r15
    1b5e:	0e 94 45 0e 	call	0x1c8a	; 0x1c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1b62:	81 30       	cpi	r24, 0x01	; 1
    1b64:	61 f4       	brne	.+24     	; 0x1b7e <filled_rectangles()+0xc4>
    1b66:	0f 5f       	subi	r16, 0xFF	; 255
    1b68:	1f 4f       	sbci	r17, 0xFF	; 255
    1b6a:	08 30       	cpi	r16, 0x08	; 8
    1b6c:	11 05       	cpc	r17, r1
    1b6e:	b1 f6       	brne	.-84     	; 0x1b1c <filled_rectangles()+0x62>
    1b70:	81 e0       	ldi	r24, 0x01	; 1
    1b72:	df 91       	pop	r29
    1b74:	cf 91       	pop	r28
    1b76:	1f 91       	pop	r17
    1b78:	0f 91       	pop	r16
    1b7a:	ff 90       	pop	r15
    1b7c:	08 95       	ret
    1b7e:	80 e0       	ldi	r24, 0x00	; 0
    1b80:	df 91       	pop	r29
    1b82:	cf 91       	pop	r28
    1b84:	1f 91       	pop	r17
    1b86:	0f 91       	pop	r16
    1b88:	ff 90       	pop	r15
    1b8a:	08 95       	ret

00001b8c <Print::availableForWrite()>:
    1b8c:	90 e0       	ldi	r25, 0x00	; 0
    1b8e:	80 e0       	ldi	r24, 0x00	; 0
    1b90:	08 95       	ret

00001b92 <Print::flush()>:
    1b92:	08 95       	ret

00001b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>:
    1b94:	90 e1       	ldi	r25, 0x10	; 16
    1b96:	21 e0       	ldi	r18, 0x01	; 1
    1b98:	61 fd       	sbrc	r22, 1
    1b9a:	24 e0       	ldi	r18, 0x04	; 4
    1b9c:	60 fd       	sbrc	r22, 0
    1b9e:	22 0f       	add	r18, r18
    1ba0:	62 fd       	sbrc	r22, 2
    1ba2:	22 95       	swap	r18
    1ba4:	68 7f       	andi	r22, 0xF8	; 248
    1ba6:	96 9f       	mul	r25, r22
    1ba8:	d0 01       	movw	r26, r0
    1baa:	11 24       	eor	r1, r1
    1bac:	a8 0f       	add	r26, r24
    1bae:	a6 5c       	subi	r26, 0xC6	; 198
    1bb0:	be 4f       	sbci	r27, 0xFE	; 254
    1bb2:	8c 91       	ld	r24, X
    1bb4:	40 ff       	sbrs	r20, 0
    1bb6:	03 c0       	rjmp	.+6      	; 0x1bbe <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]+0x2a>
    1bb8:	82 2b       	or	r24, r18
    1bba:	8c 93       	st	X, r24
    1bbc:	08 95       	ret
    1bbe:	20 95       	com	r18
    1bc0:	82 23       	and	r24, r18
    1bc2:	8c 93       	st	X, r24
    1bc4:	08 95       	ret

00001bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>:
    1bc6:	48 0f       	add	r20, r24
    1bc8:	59 2f       	mov	r21, r25
    1bca:	51 1d       	adc	r21, r1
    1bcc:	14 16       	cp	r1, r20
    1bce:	15 06       	cpc	r1, r21
    1bd0:	0c f0       	brlt	.+2      	; 0x1bd4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xe>
    1bd2:	4e c0       	rjmp	.+156    	; 0x1c70 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1bd4:	80 38       	cpi	r24, 0x80	; 128
    1bd6:	91 05       	cpc	r25, r1
    1bd8:	0c f0       	brlt	.+2      	; 0x1bdc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x16>
    1bda:	4a c0       	rjmp	.+148    	; 0x1c70 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1bdc:	97 ff       	sbrs	r25, 7
    1bde:	02 c0       	rjmp	.+4      	; 0x1be4 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x1e>
    1be0:	90 e0       	ldi	r25, 0x00	; 0
    1be2:	80 e0       	ldi	r24, 0x00	; 0
    1be4:	41 38       	cpi	r20, 0x81	; 129
    1be6:	51 05       	cpc	r21, r1
    1be8:	0c f0       	brlt	.+2      	; 0x1bec <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>
    1bea:	43 c0       	rjmp	.+134    	; 0x1c72 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xac>
    1bec:	48 1b       	sub	r20, r24
    1bee:	fb 01       	movw	r30, r22
    1bf0:	77 fd       	sbrc	r23, 7
    1bf2:	37 96       	adiw	r30, 0x07	; 7
    1bf4:	f5 95       	asr	r31
    1bf6:	e7 95       	ror	r30
    1bf8:	f5 95       	asr	r31
    1bfa:	e7 95       	ror	r30
    1bfc:	f5 95       	asr	r31
    1bfe:	e7 95       	ror	r30
    1c00:	f6 95       	lsr	r31
    1c02:	fe 2f       	mov	r31, r30
    1c04:	ee 27       	eor	r30, r30
    1c06:	f7 95       	ror	r31
    1c08:	e7 95       	ror	r30
    1c0a:	e8 0f       	add	r30, r24
    1c0c:	f9 1f       	adc	r31, r25
    1c0e:	e6 5c       	subi	r30, 0xC6	; 198
    1c10:	fe 4f       	sbci	r31, 0xFE	; 254
    1c12:	67 70       	andi	r22, 0x07	; 7
    1c14:	77 27       	eor	r23, r23
    1c16:	81 e0       	ldi	r24, 0x01	; 1
    1c18:	90 e0       	ldi	r25, 0x00	; 0
    1c1a:	01 c0       	rjmp	.+2      	; 0x1c1e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x58>
    1c1c:	88 0f       	add	r24, r24
    1c1e:	6a 95       	dec	r22
    1c20:	ea f7       	brpl	.-6      	; 0x1c1c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x56>
    1c22:	38 2f       	mov	r19, r24
    1c24:	22 23       	and	r18, r18
    1c26:	91 f0       	breq	.+36     	; 0x1c4c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x86>
    1c28:	21 30       	cpi	r18, 0x01	; 1
    1c2a:	11 f5       	brne	.+68     	; 0x1c70 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1c2c:	8f ef       	ldi	r24, 0xFF	; 255
    1c2e:	84 0f       	add	r24, r20
    1c30:	44 23       	and	r20, r20
    1c32:	f1 f0       	breq	.+60     	; 0x1c70 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1c34:	af 01       	movw	r20, r30
    1c36:	4f 5f       	subi	r20, 0xFF	; 255
    1c38:	5f 4f       	sbci	r21, 0xFF	; 255
    1c3a:	48 0f       	add	r20, r24
    1c3c:	51 1d       	adc	r21, r1
    1c3e:	80 81       	ld	r24, Z
    1c40:	83 2b       	or	r24, r19
    1c42:	81 93       	st	Z+, r24
    1c44:	e4 17       	cp	r30, r20
    1c46:	f5 07       	cpc	r31, r21
    1c48:	d1 f7       	brne	.-12     	; 0x1c3e <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x78>
    1c4a:	08 95       	ret
    1c4c:	98 2f       	mov	r25, r24
    1c4e:	90 95       	com	r25
    1c50:	2f ef       	ldi	r18, 0xFF	; 255
    1c52:	24 0f       	add	r18, r20
    1c54:	44 23       	and	r20, r20
    1c56:	61 f0       	breq	.+24     	; 0x1c70 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1c58:	af 01       	movw	r20, r30
    1c5a:	4f 5f       	subi	r20, 0xFF	; 255
    1c5c:	5f 4f       	sbci	r21, 0xFF	; 255
    1c5e:	24 0f       	add	r18, r20
    1c60:	35 2f       	mov	r19, r21
    1c62:	31 1d       	adc	r19, r1
    1c64:	80 81       	ld	r24, Z
    1c66:	89 23       	and	r24, r25
    1c68:	81 93       	st	Z+, r24
    1c6a:	2e 17       	cp	r18, r30
    1c6c:	3f 07       	cpc	r19, r31
    1c6e:	d1 f7       	brne	.-12     	; 0x1c64 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x9e>
    1c70:	08 95       	ret
    1c72:	40 e8       	ldi	r20, 0x80	; 128
    1c74:	50 e0       	ldi	r21, 0x00	; 0
    1c76:	ba cf       	rjmp	.-140    	; 0x1bec <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>

00001c78 <Arduboy2Base::drawPixel(int, int, unsigned char)>:
    1c78:	80 38       	cpi	r24, 0x80	; 128
    1c7a:	91 05       	cpc	r25, r1
    1c7c:	28 f4       	brcc	.+10     	; 0x1c88 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1c7e:	60 34       	cpi	r22, 0x40	; 64
    1c80:	71 05       	cpc	r23, r1
    1c82:	10 f4       	brcc	.+4      	; 0x1c88 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    1c84:	0c 94 ca 0d 	jmp	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1c88:	08 95       	ret

00001c8a <Arduboy2Base::getPixel(unsigned char, unsigned char)>:
    1c8a:	46 2f       	mov	r20, r22
    1c8c:	47 70       	andi	r20, 0x07	; 7
    1c8e:	66 95       	lsr	r22
    1c90:	66 95       	lsr	r22
    1c92:	66 95       	lsr	r22
    1c94:	90 e8       	ldi	r25, 0x80	; 128
    1c96:	69 9f       	mul	r22, r25
    1c98:	b0 01       	movw	r22, r0
    1c9a:	11 24       	eor	r1, r1
    1c9c:	66 5c       	subi	r22, 0xC6	; 198
    1c9e:	7e 4f       	sbci	r23, 0xFE	; 254
    1ca0:	86 0f       	add	r24, r22
    1ca2:	97 2f       	mov	r25, r23
    1ca4:	91 1d       	adc	r25, r1
    1ca6:	fc 01       	movw	r30, r24
    1ca8:	80 81       	ld	r24, Z
    1caa:	90 e0       	ldi	r25, 0x00	; 0
    1cac:	21 e0       	ldi	r18, 0x01	; 1
    1cae:	30 e0       	ldi	r19, 0x00	; 0
    1cb0:	04 2e       	mov	r0, r20
    1cb2:	02 c0       	rjmp	.+4      	; 0x1cb8 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2e>
    1cb4:	22 0f       	add	r18, r18
    1cb6:	33 1f       	adc	r19, r19
    1cb8:	0a 94       	dec	r0
    1cba:	e2 f7       	brpl	.-8      	; 0x1cb4 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2a>
    1cbc:	82 23       	and	r24, r18
    1cbe:	93 23       	and	r25, r19
    1cc0:	02 c0       	rjmp	.+4      	; 0x1cc6 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x3c>
    1cc2:	95 95       	asr	r25
    1cc4:	87 95       	ror	r24
    1cc6:	4a 95       	dec	r20
    1cc8:	e2 f7       	brpl	.-8      	; 0x1cc2 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x38>
    1cca:	08 95       	ret

00001ccc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
    1ccc:	2f 92       	push	r2
    1cce:	3f 92       	push	r3
    1cd0:	4f 92       	push	r4
    1cd2:	5f 92       	push	r5
    1cd4:	6f 92       	push	r6
    1cd6:	7f 92       	push	r7
    1cd8:	8f 92       	push	r8
    1cda:	9f 92       	push	r9
    1cdc:	af 92       	push	r10
    1cde:	bf 92       	push	r11
    1ce0:	cf 92       	push	r12
    1ce2:	df 92       	push	r13
    1ce4:	ef 92       	push	r14
    1ce6:	ff 92       	push	r15
    1ce8:	0f 93       	push	r16
    1cea:	1f 93       	push	r17
    1cec:	cf 93       	push	r28
    1cee:	df 93       	push	r29
    1cf0:	cd b7       	in	r28, 0x3d	; 61
    1cf2:	de b7       	in	r29, 0x3e	; 62
    1cf4:	2b 97       	sbiw	r28, 0x0b	; 11
    1cf6:	0f b6       	in	r0, 0x3f	; 63
    1cf8:	f8 94       	cli
    1cfa:	de bf       	out	0x3e, r29	; 62
    1cfc:	0f be       	out	0x3f, r0	; 63
    1cfe:	cd bf       	out	0x3d, r28	; 61
    1d00:	6c 01       	movw	r12, r24
    1d02:	7b 01       	movw	r14, r22
    1d04:	29 87       	std	Y+9, r18	; 0x09
    1d06:	24 2f       	mov	r18, r20
    1d08:	30 e0       	ldi	r19, 0x00	; 0
    1d0a:	3b 87       	std	Y+11, r19	; 0x0b
    1d0c:	2a 87       	std	Y+10, r18	; 0x0a
    1d0e:	01 e0       	ldi	r16, 0x01	; 1
    1d10:	10 e0       	ldi	r17, 0x00	; 0
    1d12:	02 1b       	sub	r16, r18
    1d14:	13 0b       	sbc	r17, r19
    1d16:	c9 01       	movw	r24, r18
    1d18:	91 95       	neg	r25
    1d1a:	81 95       	neg	r24
    1d1c:	91 09       	sbc	r25, r1
    1d1e:	9c 01       	movw	r18, r24
    1d20:	22 0f       	add	r18, r18
    1d22:	33 1f       	adc	r19, r19
    1d24:	38 87       	std	Y+8, r19	; 0x08
    1d26:	2f 83       	std	Y+7, r18	; 0x07
    1d28:	30 e8       	ldi	r19, 0x80	; 128
    1d2a:	c3 16       	cp	r12, r19
    1d2c:	d1 04       	cpc	r13, r1
    1d2e:	88 f4       	brcc	.+34     	; 0x1d52 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    1d30:	6a 85       	ldd	r22, Y+10	; 0x0a
    1d32:	7b 85       	ldd	r23, Y+11	; 0x0b
    1d34:	6e 0d       	add	r22, r14
    1d36:	7f 1d       	adc	r23, r15
    1d38:	60 34       	cpi	r22, 0x40	; 64
    1d3a:	71 05       	cpc	r23, r1
    1d3c:	08 f4       	brcc	.+2      	; 0x1d40 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>
    1d3e:	7b c1       	rjmp	.+758    	; 0x2036 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x36a>
    1d40:	b7 01       	movw	r22, r14
    1d42:	8a 85       	ldd	r24, Y+10	; 0x0a
    1d44:	9b 85       	ldd	r25, Y+11	; 0x0b
    1d46:	68 1b       	sub	r22, r24
    1d48:	79 0b       	sbc	r23, r25
    1d4a:	60 34       	cpi	r22, 0x40	; 64
    1d4c:	71 05       	cpc	r23, r1
    1d4e:	08 f4       	brcc	.+2      	; 0x1d52 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    1d50:	64 c1       	rjmp	.+712    	; 0x201a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x34e>
    1d52:	8a 85       	ldd	r24, Y+10	; 0x0a
    1d54:	9b 85       	ldd	r25, Y+11	; 0x0b
    1d56:	8c 0d       	add	r24, r12
    1d58:	9d 1d       	adc	r25, r13
    1d5a:	9e 83       	std	Y+6, r25	; 0x06
    1d5c:	8d 83       	std	Y+5, r24	; 0x05
    1d5e:	80 38       	cpi	r24, 0x80	; 128
    1d60:	91 05       	cpc	r25, r1
    1d62:	08 f0       	brcs	.+2      	; 0x1d66 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x9a>
    1d64:	43 c1       	rjmp	.+646    	; 0x1fec <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x320>
    1d66:	f7 fc       	sbrc	r15, 7
    1d68:	0a c0       	rjmp	.+20     	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1d6a:	56 01       	movw	r10, r12
    1d6c:	2a 85       	ldd	r18, Y+10	; 0x0a
    1d6e:	3b 85       	ldd	r19, Y+11	; 0x0b
    1d70:	a2 1a       	sub	r10, r18
    1d72:	b3 0a       	sbc	r11, r19
    1d74:	30 e4       	ldi	r19, 0x40	; 64
    1d76:	e3 16       	cp	r14, r19
    1d78:	f1 04       	cpc	r15, r1
    1d7a:	0c f4       	brge	.+2      	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1d7c:	53 c1       	rjmp	.+678    	; 0x2024 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x358>
    1d7e:	2a 85       	ldd	r18, Y+10	; 0x0a
    1d80:	3b 85       	ldd	r19, Y+11	; 0x0b
    1d82:	23 2b       	or	r18, r19
    1d84:	09 f4       	brne	.+2      	; 0x1d88 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xbc>
    1d86:	c2 c0       	rjmp	.+388    	; 0x1f0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1d88:	c6 01       	movw	r24, r12
    1d8a:	01 97       	sbiw	r24, 0x01	; 1
    1d8c:	9c 83       	std	Y+4, r25	; 0x04
    1d8e:	8b 83       	std	Y+3, r24	; 0x03
    1d90:	96 01       	movw	r18, r12
    1d92:	2f 5f       	subi	r18, 0xFF	; 255
    1d94:	3f 4f       	sbci	r19, 0xFF	; 255
    1d96:	3a 83       	std	Y+2, r19	; 0x02
    1d98:	29 83       	std	Y+1, r18	; 0x01
    1d9a:	17 01       	movw	r2, r14
    1d9c:	3f ef       	ldi	r19, 0xFF	; 255
    1d9e:	23 1a       	sub	r2, r19
    1da0:	33 0a       	sbc	r3, r19
    1da2:	71 2c       	mov	r7, r1
    1da4:	61 2c       	mov	r6, r1
    1da6:	44 24       	eor	r4, r4
    1da8:	43 94       	inc	r4
    1daa:	51 2c       	mov	r5, r1
    1dac:	43 c0       	rjmp	.+134    	; 0x1e34 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    1dae:	47 01       	movw	r8, r14
    1db0:	2a 85       	ldd	r18, Y+10	; 0x0a
    1db2:	3b 85       	ldd	r19, Y+11	; 0x0b
    1db4:	82 1a       	sub	r8, r18
    1db6:	93 0a       	sbc	r9, r19
    1db8:	b7 fc       	sbrc	r11, 7
    1dba:	05 c0       	rjmp	.+10     	; 0x1dc6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1dbc:	30 e4       	ldi	r19, 0x40	; 64
    1dbe:	a3 16       	cp	r10, r19
    1dc0:	b1 04       	cpc	r11, r1
    1dc2:	0c f4       	brge	.+2      	; 0x1dc6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1dc4:	bc c0       	rjmp	.+376    	; 0x1f3e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x272>
    1dc6:	97 fc       	sbrc	r9, 7
    1dc8:	05 c0       	rjmp	.+10     	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1dca:	90 e4       	ldi	r25, 0x40	; 64
    1dcc:	89 16       	cp	r8, r25
    1dce:	91 04       	cpc	r9, r1
    1dd0:	0c f4       	brge	.+2      	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1dd2:	df c0       	rjmp	.+446    	; 0x1f92 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2c6>
    1dd4:	46 01       	movw	r8, r12
    1dd6:	8a 85       	ldd	r24, Y+10	; 0x0a
    1dd8:	9b 85       	ldd	r25, Y+11	; 0x0b
    1dda:	88 1a       	sub	r8, r24
    1ddc:	99 0a       	sbc	r9, r25
    1dde:	2d 81       	ldd	r18, Y+5	; 0x05
    1de0:	3e 81       	ldd	r19, Y+6	; 0x06
    1de2:	20 38       	cpi	r18, 0x80	; 128
    1de4:	31 05       	cpc	r19, r1
    1de6:	08 f0       	brcs	.+2      	; 0x1dea <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x11e>
    1de8:	71 c0       	rjmp	.+226    	; 0x1ecc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x200>
    1dea:	57 01       	movw	r10, r14
    1dec:	a6 18       	sub	r10, r6
    1dee:	b7 08       	sbc	r11, r7
    1df0:	37 fc       	sbrc	r3, 7
    1df2:	05 c0       	rjmp	.+10     	; 0x1dfe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1df4:	30 e4       	ldi	r19, 0x40	; 64
    1df6:	23 16       	cp	r2, r19
    1df8:	31 04       	cpc	r3, r1
    1dfa:	0c f4       	brge	.+2      	; 0x1dfe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1dfc:	de c0       	rjmp	.+444    	; 0x1fba <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ee>
    1dfe:	b7 fc       	sbrc	r11, 7
    1e00:	05 c0       	rjmp	.+10     	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1e02:	90 e4       	ldi	r25, 0x40	; 64
    1e04:	a9 16       	cp	r10, r25
    1e06:	b1 04       	cpc	r11, r1
    1e08:	0c f4       	brge	.+2      	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1e0a:	b2 c0       	rjmp	.+356    	; 0x1f70 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a4>
    1e0c:	8b 81       	ldd	r24, Y+3	; 0x03
    1e0e:	9c 81       	ldd	r25, Y+4	; 0x04
    1e10:	01 97       	sbiw	r24, 0x01	; 1
    1e12:	9c 83       	std	Y+4, r25	; 0x04
    1e14:	8b 83       	std	Y+3, r24	; 0x03
    1e16:	29 81       	ldd	r18, Y+1	; 0x01
    1e18:	3a 81       	ldd	r19, Y+2	; 0x02
    1e1a:	2f 5f       	subi	r18, 0xFF	; 255
    1e1c:	3f 4f       	sbci	r19, 0xFF	; 255
    1e1e:	3a 83       	std	Y+2, r19	; 0x02
    1e20:	29 83       	std	Y+1, r18	; 0x01
    1e22:	3f ef       	ldi	r19, 0xFF	; 255
    1e24:	23 1a       	sub	r2, r19
    1e26:	33 0a       	sbc	r3, r19
    1e28:	8a 85       	ldd	r24, Y+10	; 0x0a
    1e2a:	9b 85       	ldd	r25, Y+11	; 0x0b
    1e2c:	68 16       	cp	r6, r24
    1e2e:	79 06       	cpc	r7, r25
    1e30:	0c f0       	brlt	.+2      	; 0x1e34 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    1e32:	6c c0       	rjmp	.+216    	; 0x1f0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1e34:	17 fd       	sbrc	r17, 7
    1e36:	11 c0       	rjmp	.+34     	; 0x1e5a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x18e>
    1e38:	2a 85       	ldd	r18, Y+10	; 0x0a
    1e3a:	3b 85       	ldd	r19, Y+11	; 0x0b
    1e3c:	21 50       	subi	r18, 0x01	; 1
    1e3e:	31 09       	sbc	r19, r1
    1e40:	3b 87       	std	Y+11, r19	; 0x0b
    1e42:	2a 87       	std	Y+10, r18	; 0x0a
    1e44:	8f 81       	ldd	r24, Y+7	; 0x07
    1e46:	98 85       	ldd	r25, Y+8	; 0x08
    1e48:	02 96       	adiw	r24, 0x02	; 2
    1e4a:	98 87       	std	Y+8, r25	; 0x08
    1e4c:	8f 83       	std	Y+7, r24	; 0x07
    1e4e:	08 0f       	add	r16, r24
    1e50:	19 1f       	adc	r17, r25
    1e52:	2c 0d       	add	r18, r12
    1e54:	3d 1d       	adc	r19, r13
    1e56:	3e 83       	std	Y+6, r19	; 0x06
    1e58:	2d 83       	std	Y+5, r18	; 0x05
    1e5a:	9f ef       	ldi	r25, 0xFF	; 255
    1e5c:	69 1a       	sub	r6, r25
    1e5e:	79 0a       	sbc	r7, r25
    1e60:	22 e0       	ldi	r18, 0x02	; 2
    1e62:	42 0e       	add	r4, r18
    1e64:	51 1c       	adc	r5, r1
    1e66:	04 0d       	add	r16, r4
    1e68:	15 1d       	adc	r17, r5
    1e6a:	aa 84       	ldd	r10, Y+10	; 0x0a
    1e6c:	bb 84       	ldd	r11, Y+11	; 0x0b
    1e6e:	ae 0c       	add	r10, r14
    1e70:	bf 1c       	adc	r11, r15
    1e72:	89 81       	ldd	r24, Y+1	; 0x01
    1e74:	9a 81       	ldd	r25, Y+2	; 0x02
    1e76:	80 38       	cpi	r24, 0x80	; 128
    1e78:	91 05       	cpc	r25, r1
    1e7a:	08 f4       	brcc	.+2      	; 0x1e7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1b2>
    1e7c:	98 cf       	rjmp	.-208    	; 0x1dae <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xe2>
    1e7e:	2b 81       	ldd	r18, Y+3	; 0x03
    1e80:	3c 81       	ldd	r19, Y+4	; 0x04
    1e82:	20 38       	cpi	r18, 0x80	; 128
    1e84:	31 05       	cpc	r19, r1
    1e86:	08 f0       	brcs	.+2      	; 0x1e8a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1be>
    1e88:	a5 cf       	rjmp	.-182    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1e8a:	47 01       	movw	r8, r14
    1e8c:	8a 85       	ldd	r24, Y+10	; 0x0a
    1e8e:	9b 85       	ldd	r25, Y+11	; 0x0b
    1e90:	88 1a       	sub	r8, r24
    1e92:	99 0a       	sbc	r9, r25
    1e94:	b7 fc       	sbrc	r11, 7
    1e96:	a2 c0       	rjmp	.+324    	; 0x1fdc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x310>
    1e98:	80 e4       	ldi	r24, 0x40	; 64
    1e9a:	a8 16       	cp	r10, r24
    1e9c:	b1 04       	cpc	r11, r1
    1e9e:	0c f4       	brge	.+2      	; 0x1ea2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1d6>
    1ea0:	59 c0       	rjmp	.+178    	; 0x1f54 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    1ea2:	c6 01       	movw	r24, r12
    1ea4:	86 19       	sub	r24, r6
    1ea6:	97 09       	sbc	r25, r7
    1ea8:	80 38       	cpi	r24, 0x80	; 128
    1eaa:	91 05       	cpc	r25, r1
    1eac:	08 f0       	brcs	.+2      	; 0x1eb0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1eae:	92 cf       	rjmp	.-220    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1eb0:	97 fc       	sbrc	r9, 7
    1eb2:	90 cf       	rjmp	.-224    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1eb4:	20 e4       	ldi	r18, 0x40	; 64
    1eb6:	82 16       	cp	r8, r18
    1eb8:	91 04       	cpc	r9, r1
    1eba:	0c f0       	brlt	.+2      	; 0x1ebe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1f2>
    1ebc:	8b cf       	rjmp	.-234    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1ebe:	49 85       	ldd	r20, Y+9	; 0x09
    1ec0:	b4 01       	movw	r22, r8
    1ec2:	8b 81       	ldd	r24, Y+3	; 0x03
    1ec4:	9c 81       	ldd	r25, Y+4	; 0x04
    1ec6:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1eca:	84 cf       	rjmp	.-248    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1ecc:	90 e8       	ldi	r25, 0x80	; 128
    1ece:	89 16       	cp	r8, r25
    1ed0:	91 04       	cpc	r9, r1
    1ed2:	08 f0       	brcs	.+2      	; 0x1ed6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x20a>
    1ed4:	9b cf       	rjmp	.-202    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1ed6:	57 01       	movw	r10, r14
    1ed8:	a6 18       	sub	r10, r6
    1eda:	b7 08       	sbc	r11, r7
    1edc:	37 fc       	sbrc	r3, 7
    1ede:	09 c0       	rjmp	.+18     	; 0x1ef2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1ee0:	20 e4       	ldi	r18, 0x40	; 64
    1ee2:	22 16       	cp	r2, r18
    1ee4:	31 04       	cpc	r3, r1
    1ee6:	2c f4       	brge	.+10     	; 0x1ef2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1ee8:	49 85       	ldd	r20, Y+9	; 0x09
    1eea:	b1 01       	movw	r22, r2
    1eec:	c4 01       	movw	r24, r8
    1eee:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1ef2:	b7 fc       	sbrc	r11, 7
    1ef4:	8b cf       	rjmp	.-234    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1ef6:	30 e4       	ldi	r19, 0x40	; 64
    1ef8:	a3 16       	cp	r10, r19
    1efa:	b1 04       	cpc	r11, r1
    1efc:	0c f0       	brlt	.+2      	; 0x1f00 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x234>
    1efe:	86 cf       	rjmp	.-244    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f00:	49 85       	ldd	r20, Y+9	; 0x09
    1f02:	b5 01       	movw	r22, r10
    1f04:	c4 01       	movw	r24, r8
    1f06:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f0a:	80 cf       	rjmp	.-256    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f0c:	2b 96       	adiw	r28, 0x0b	; 11
    1f0e:	0f b6       	in	r0, 0x3f	; 63
    1f10:	f8 94       	cli
    1f12:	de bf       	out	0x3e, r29	; 62
    1f14:	0f be       	out	0x3f, r0	; 63
    1f16:	cd bf       	out	0x3d, r28	; 61
    1f18:	df 91       	pop	r29
    1f1a:	cf 91       	pop	r28
    1f1c:	1f 91       	pop	r17
    1f1e:	0f 91       	pop	r16
    1f20:	ff 90       	pop	r15
    1f22:	ef 90       	pop	r14
    1f24:	df 90       	pop	r13
    1f26:	cf 90       	pop	r12
    1f28:	bf 90       	pop	r11
    1f2a:	af 90       	pop	r10
    1f2c:	9f 90       	pop	r9
    1f2e:	8f 90       	pop	r8
    1f30:	7f 90       	pop	r7
    1f32:	6f 90       	pop	r6
    1f34:	5f 90       	pop	r5
    1f36:	4f 90       	pop	r4
    1f38:	3f 90       	pop	r3
    1f3a:	2f 90       	pop	r2
    1f3c:	08 95       	ret
    1f3e:	49 85       	ldd	r20, Y+9	; 0x09
    1f40:	b5 01       	movw	r22, r10
    1f42:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f46:	c6 01       	movw	r24, r12
    1f48:	86 19       	sub	r24, r6
    1f4a:	97 09       	sbc	r25, r7
    1f4c:	80 38       	cpi	r24, 0x80	; 128
    1f4e:	91 05       	cpc	r25, r1
    1f50:	08 f0       	brcs	.+2      	; 0x1f54 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    1f52:	39 cf       	rjmp	.-398    	; 0x1dc6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1f54:	49 85       	ldd	r20, Y+9	; 0x09
    1f56:	b5 01       	movw	r22, r10
    1f58:	8b 81       	ldd	r24, Y+3	; 0x03
    1f5a:	9c 81       	ldd	r25, Y+4	; 0x04
    1f5c:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f60:	c3 01       	movw	r24, r6
    1f62:	8c 0d       	add	r24, r12
    1f64:	9d 1d       	adc	r25, r13
    1f66:	80 38       	cpi	r24, 0x80	; 128
    1f68:	91 05       	cpc	r25, r1
    1f6a:	08 f0       	brcs	.+2      	; 0x1f6e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a2>
    1f6c:	a1 cf       	rjmp	.-190    	; 0x1eb0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1f6e:	2b cf       	rjmp	.-426    	; 0x1dc6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1f70:	49 85       	ldd	r20, Y+9	; 0x09
    1f72:	b5 01       	movw	r22, r10
    1f74:	8d 81       	ldd	r24, Y+5	; 0x05
    1f76:	9e 81       	ldd	r25, Y+6	; 0x06
    1f78:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f7c:	20 e8       	ldi	r18, 0x80	; 128
    1f7e:	82 16       	cp	r8, r18
    1f80:	91 04       	cpc	r9, r1
    1f82:	08 f0       	brcs	.+2      	; 0x1f86 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ba>
    1f84:	43 cf       	rjmp	.-378    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f86:	49 85       	ldd	r20, Y+9	; 0x09
    1f88:	b5 01       	movw	r22, r10
    1f8a:	c4 01       	movw	r24, r8
    1f8c:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f90:	3d cf       	rjmp	.-390    	; 0x1e0c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1f92:	49 85       	ldd	r20, Y+9	; 0x09
    1f94:	b4 01       	movw	r22, r8
    1f96:	89 81       	ldd	r24, Y+1	; 0x01
    1f98:	9a 81       	ldd	r25, Y+2	; 0x02
    1f9a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1f9e:	c6 01       	movw	r24, r12
    1fa0:	86 19       	sub	r24, r6
    1fa2:	97 09       	sbc	r25, r7
    1fa4:	80 38       	cpi	r24, 0x80	; 128
    1fa6:	91 05       	cpc	r25, r1
    1fa8:	08 f0       	brcs	.+2      	; 0x1fac <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2e0>
    1faa:	14 cf       	rjmp	.-472    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fac:	49 85       	ldd	r20, Y+9	; 0x09
    1fae:	b4 01       	movw	r22, r8
    1fb0:	8b 81       	ldd	r24, Y+3	; 0x03
    1fb2:	9c 81       	ldd	r25, Y+4	; 0x04
    1fb4:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1fb8:	0d cf       	rjmp	.-486    	; 0x1dd4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1fba:	49 85       	ldd	r20, Y+9	; 0x09
    1fbc:	b1 01       	movw	r22, r2
    1fbe:	8d 81       	ldd	r24, Y+5	; 0x05
    1fc0:	9e 81       	ldd	r25, Y+6	; 0x06
    1fc2:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1fc6:	80 e8       	ldi	r24, 0x80	; 128
    1fc8:	88 16       	cp	r8, r24
    1fca:	91 04       	cpc	r9, r1
    1fcc:	08 f0       	brcs	.+2      	; 0x1fd0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x304>
    1fce:	17 cf       	rjmp	.-466    	; 0x1dfe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1fd0:	49 85       	ldd	r20, Y+9	; 0x09
    1fd2:	b1 01       	movw	r22, r2
    1fd4:	c4 01       	movw	r24, r8
    1fd6:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1fda:	11 cf       	rjmp	.-478    	; 0x1dfe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1fdc:	c3 01       	movw	r24, r6
    1fde:	8c 0d       	add	r24, r12
    1fe0:	9d 1d       	adc	r25, r13
    1fe2:	80 38       	cpi	r24, 0x80	; 128
    1fe4:	91 05       	cpc	r25, r1
    1fe6:	08 f4       	brcc	.+2      	; 0x1fea <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x31e>
    1fe8:	ee ce       	rjmp	.-548    	; 0x1dc6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1fea:	62 cf       	rjmp	.-316    	; 0x1eb0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1fec:	56 01       	movw	r10, r12
    1fee:	2a 85       	ldd	r18, Y+10	; 0x0a
    1ff0:	3b 85       	ldd	r19, Y+11	; 0x0b
    1ff2:	a2 1a       	sub	r10, r18
    1ff4:	b3 0a       	sbc	r11, r19
    1ff6:	30 e8       	ldi	r19, 0x80	; 128
    1ff8:	a3 16       	cp	r10, r19
    1ffa:	b1 04       	cpc	r11, r1
    1ffc:	08 f0       	brcs	.+2      	; 0x2000 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x334>
    1ffe:	bf ce       	rjmp	.-642    	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2000:	f7 fc       	sbrc	r15, 7
    2002:	bd ce       	rjmp	.-646    	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2004:	80 e4       	ldi	r24, 0x40	; 64
    2006:	e8 16       	cp	r14, r24
    2008:	f1 04       	cpc	r15, r1
    200a:	0c f0       	brlt	.+2      	; 0x200e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    200c:	b8 ce       	rjmp	.-656    	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    200e:	49 85       	ldd	r20, Y+9	; 0x09
    2010:	b7 01       	movw	r22, r14
    2012:	c5 01       	movw	r24, r10
    2014:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2018:	b2 ce       	rjmp	.-668    	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    201a:	49 85       	ldd	r20, Y+9	; 0x09
    201c:	c6 01       	movw	r24, r12
    201e:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2022:	97 ce       	rjmp	.-722    	; 0x1d52 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    2024:	49 85       	ldd	r20, Y+9	; 0x09
    2026:	b7 01       	movw	r22, r14
    2028:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    202c:	80 e8       	ldi	r24, 0x80	; 128
    202e:	a8 16       	cp	r10, r24
    2030:	b1 04       	cpc	r11, r1
    2032:	68 f3       	brcs	.-38     	; 0x200e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    2034:	a4 ce       	rjmp	.-696    	; 0x1d7e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    2036:	49 85       	ldd	r20, Y+9	; 0x09
    2038:	c6 01       	movw	r24, r12
    203a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    203e:	80 ce       	rjmp	.-768    	; 0x1d40 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>

00002040 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>:
    2040:	2f 92       	push	r2
    2042:	3f 92       	push	r3
    2044:	4f 92       	push	r4
    2046:	5f 92       	push	r5
    2048:	6f 92       	push	r6
    204a:	7f 92       	push	r7
    204c:	8f 92       	push	r8
    204e:	9f 92       	push	r9
    2050:	af 92       	push	r10
    2052:	bf 92       	push	r11
    2054:	cf 92       	push	r12
    2056:	df 92       	push	r13
    2058:	ef 92       	push	r14
    205a:	ff 92       	push	r15
    205c:	0f 93       	push	r16
    205e:	1f 93       	push	r17
    2060:	cf 93       	push	r28
    2062:	df 93       	push	r29
    2064:	00 d0       	rcall	.+0      	; 0x2066 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x26>
    2066:	1f 92       	push	r1
    2068:	cd b7       	in	r28, 0x3d	; 61
    206a:	de b7       	in	r29, 0x3e	; 62
    206c:	e4 2f       	mov	r30, r20
    206e:	f0 e0       	ldi	r31, 0x00	; 0
    2070:	fb 83       	std	Y+3, r31	; 0x03
    2072:	ea 83       	std	Y+2, r30	; 0x02
    2074:	41 e0       	ldi	r20, 0x01	; 1
    2076:	50 e0       	ldi	r21, 0x00	; 0
    2078:	7a 01       	movw	r14, r20
    207a:	ee 1a       	sub	r14, r30
    207c:	ff 0a       	sbc	r15, r31
    207e:	4f 01       	movw	r8, r30
    2080:	91 94       	neg	r9
    2082:	81 94       	neg	r8
    2084:	91 08       	sbc	r9, r1
    2086:	88 0c       	add	r8, r8
    2088:	99 1c       	adc	r9, r9
    208a:	ef 2b       	or	r30, r31
    208c:	09 f4       	brne	.+2      	; 0x2090 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x50>
    208e:	a6 c0       	rjmp	.+332    	; 0x21dc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    2090:	09 83       	std	Y+1, r16	; 0x01
    2092:	3b 01       	movw	r6, r22
    2094:	6c 01       	movw	r12, r24
    2096:	f2 2f       	mov	r31, r18
    2098:	f4 70       	andi	r31, 0x04	; 4
    209a:	2f 2e       	mov	r2, r31
    209c:	32 2f       	mov	r19, r18
    209e:	32 70       	andi	r19, 0x02	; 2
    20a0:	33 2e       	mov	r3, r19
    20a2:	42 2f       	mov	r20, r18
    20a4:	48 70       	andi	r20, 0x08	; 8
    20a6:	44 2e       	mov	r4, r20
    20a8:	21 70       	andi	r18, 0x01	; 1
    20aa:	52 2e       	mov	r5, r18
    20ac:	10 e0       	ldi	r17, 0x00	; 0
    20ae:	00 e0       	ldi	r16, 0x00	; 0
    20b0:	aa 24       	eor	r10, r10
    20b2:	a3 94       	inc	r10
    20b4:	b1 2c       	mov	r11, r1
    20b6:	f7 fc       	sbrc	r15, 7
    20b8:	0a c0       	rjmp	.+20     	; 0x20ce <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x8e>
    20ba:	ea 81       	ldd	r30, Y+2	; 0x02
    20bc:	fb 81       	ldd	r31, Y+3	; 0x03
    20be:	31 97       	sbiw	r30, 0x01	; 1
    20c0:	fb 83       	std	Y+3, r31	; 0x03
    20c2:	ea 83       	std	Y+2, r30	; 0x02
    20c4:	f2 e0       	ldi	r31, 0x02	; 2
    20c6:	8f 0e       	add	r8, r31
    20c8:	91 1c       	adc	r9, r1
    20ca:	e8 0c       	add	r14, r8
    20cc:	f9 1c       	adc	r15, r9
    20ce:	0f 5f       	subi	r16, 0xFF	; 255
    20d0:	1f 4f       	sbci	r17, 0xFF	; 255
    20d2:	22 e0       	ldi	r18, 0x02	; 2
    20d4:	a2 0e       	add	r10, r18
    20d6:	b1 1c       	adc	r11, r1
    20d8:	ea 0c       	add	r14, r10
    20da:	fb 1c       	adc	r15, r11
    20dc:	22 20       	and	r2, r2
    20de:	e1 f0       	breq	.+56     	; 0x2118 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    20e0:	c6 01       	movw	r24, r12
    20e2:	80 0f       	add	r24, r16
    20e4:	91 1f       	adc	r25, r17
    20e6:	80 38       	cpi	r24, 0x80	; 128
    20e8:	91 05       	cpc	r25, r1
    20ea:	40 f4       	brcc	.+16     	; 0x20fc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    20ec:	6a 81       	ldd	r22, Y+2	; 0x02
    20ee:	7b 81       	ldd	r23, Y+3	; 0x03
    20f0:	66 0d       	add	r22, r6
    20f2:	77 1d       	adc	r23, r7
    20f4:	60 34       	cpi	r22, 0x40	; 64
    20f6:	71 05       	cpc	r23, r1
    20f8:	08 f4       	brcc	.+2      	; 0x20fc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    20fa:	86 c0       	rjmp	.+268    	; 0x2208 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1c8>
    20fc:	8a 81       	ldd	r24, Y+2	; 0x02
    20fe:	9b 81       	ldd	r25, Y+3	; 0x03
    2100:	8c 0d       	add	r24, r12
    2102:	9d 1d       	adc	r25, r13
    2104:	80 38       	cpi	r24, 0x80	; 128
    2106:	91 05       	cpc	r25, r1
    2108:	38 f4       	brcc	.+14     	; 0x2118 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    210a:	b3 01       	movw	r22, r6
    210c:	60 0f       	add	r22, r16
    210e:	71 1f       	adc	r23, r17
    2110:	60 34       	cpi	r22, 0x40	; 64
    2112:	71 05       	cpc	r23, r1
    2114:	08 f4       	brcc	.+2      	; 0x2118 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>
    2116:	94 c0       	rjmp	.+296    	; 0x2240 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x200>
    2118:	33 20       	and	r3, r3
    211a:	e9 f0       	breq	.+58     	; 0x2156 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    211c:	c6 01       	movw	r24, r12
    211e:	80 0f       	add	r24, r16
    2120:	91 1f       	adc	r25, r17
    2122:	80 38       	cpi	r24, 0x80	; 128
    2124:	91 05       	cpc	r25, r1
    2126:	48 f4       	brcc	.+18     	; 0x213a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2128:	b3 01       	movw	r22, r6
    212a:	4a 81       	ldd	r20, Y+2	; 0x02
    212c:	5b 81       	ldd	r21, Y+3	; 0x03
    212e:	64 1b       	sub	r22, r20
    2130:	75 0b       	sbc	r23, r21
    2132:	60 34       	cpi	r22, 0x40	; 64
    2134:	71 05       	cpc	r23, r1
    2136:	08 f4       	brcc	.+2      	; 0x213a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2138:	7f c0       	rjmp	.+254    	; 0x2238 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f8>
    213a:	8a 81       	ldd	r24, Y+2	; 0x02
    213c:	9b 81       	ldd	r25, Y+3	; 0x03
    213e:	8c 0d       	add	r24, r12
    2140:	9d 1d       	adc	r25, r13
    2142:	80 38       	cpi	r24, 0x80	; 128
    2144:	91 05       	cpc	r25, r1
    2146:	38 f4       	brcc	.+14     	; 0x2156 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2148:	b3 01       	movw	r22, r6
    214a:	60 1b       	sub	r22, r16
    214c:	71 0b       	sbc	r23, r17
    214e:	60 34       	cpi	r22, 0x40	; 64
    2150:	71 05       	cpc	r23, r1
    2152:	08 f4       	brcc	.+2      	; 0x2156 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2154:	6d c0       	rjmp	.+218    	; 0x2230 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1f0>
    2156:	44 20       	and	r4, r4
    2158:	e9 f0       	breq	.+58     	; 0x2194 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    215a:	c6 01       	movw	r24, r12
    215c:	ea 81       	ldd	r30, Y+2	; 0x02
    215e:	fb 81       	ldd	r31, Y+3	; 0x03
    2160:	8e 1b       	sub	r24, r30
    2162:	9f 0b       	sbc	r25, r31
    2164:	80 38       	cpi	r24, 0x80	; 128
    2166:	91 05       	cpc	r25, r1
    2168:	38 f4       	brcc	.+14     	; 0x2178 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    216a:	b8 01       	movw	r22, r16
    216c:	66 0d       	add	r22, r6
    216e:	77 1d       	adc	r23, r7
    2170:	60 34       	cpi	r22, 0x40	; 64
    2172:	71 05       	cpc	r23, r1
    2174:	08 f4       	brcc	.+2      	; 0x2178 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    2176:	58 c0       	rjmp	.+176    	; 0x2228 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e8>
    2178:	c6 01       	movw	r24, r12
    217a:	80 1b       	sub	r24, r16
    217c:	91 0b       	sbc	r25, r17
    217e:	80 38       	cpi	r24, 0x80	; 128
    2180:	91 05       	cpc	r25, r1
    2182:	40 f4       	brcc	.+16     	; 0x2194 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2184:	6a 81       	ldd	r22, Y+2	; 0x02
    2186:	7b 81       	ldd	r23, Y+3	; 0x03
    2188:	66 0d       	add	r22, r6
    218a:	77 1d       	adc	r23, r7
    218c:	60 34       	cpi	r22, 0x40	; 64
    218e:	71 05       	cpc	r23, r1
    2190:	08 f4       	brcc	.+2      	; 0x2194 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2192:	46 c0       	rjmp	.+140    	; 0x2220 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1e0>
    2194:	55 20       	and	r5, r5
    2196:	e1 f0       	breq	.+56     	; 0x21d0 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    2198:	c6 01       	movw	r24, r12
    219a:	2a 81       	ldd	r18, Y+2	; 0x02
    219c:	3b 81       	ldd	r19, Y+3	; 0x03
    219e:	82 1b       	sub	r24, r18
    21a0:	93 0b       	sbc	r25, r19
    21a2:	80 38       	cpi	r24, 0x80	; 128
    21a4:	91 05       	cpc	r25, r1
    21a6:	30 f4       	brcc	.+12     	; 0x21b4 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    21a8:	b3 01       	movw	r22, r6
    21aa:	60 1b       	sub	r22, r16
    21ac:	71 0b       	sbc	r23, r17
    21ae:	60 34       	cpi	r22, 0x40	; 64
    21b0:	71 05       	cpc	r23, r1
    21b2:	90 f1       	brcs	.+100    	; 0x2218 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d8>
    21b4:	c6 01       	movw	r24, r12
    21b6:	80 1b       	sub	r24, r16
    21b8:	91 0b       	sbc	r25, r17
    21ba:	80 38       	cpi	r24, 0x80	; 128
    21bc:	91 05       	cpc	r25, r1
    21be:	40 f4       	brcc	.+16     	; 0x21d0 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    21c0:	b3 01       	movw	r22, r6
    21c2:	4a 81       	ldd	r20, Y+2	; 0x02
    21c4:	5b 81       	ldd	r21, Y+3	; 0x03
    21c6:	64 1b       	sub	r22, r20
    21c8:	75 0b       	sbc	r23, r21
    21ca:	60 34       	cpi	r22, 0x40	; 64
    21cc:	71 05       	cpc	r23, r1
    21ce:	00 f1       	brcs	.+64     	; 0x2210 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x1d0>
    21d0:	8a 81       	ldd	r24, Y+2	; 0x02
    21d2:	9b 81       	ldd	r25, Y+3	; 0x03
    21d4:	08 17       	cp	r16, r24
    21d6:	19 07       	cpc	r17, r25
    21d8:	0c f4       	brge	.+2      	; 0x21dc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x19c>
    21da:	6d cf       	rjmp	.-294    	; 0x20b6 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x76>
    21dc:	0f 90       	pop	r0
    21de:	0f 90       	pop	r0
    21e0:	0f 90       	pop	r0
    21e2:	df 91       	pop	r29
    21e4:	cf 91       	pop	r28
    21e6:	1f 91       	pop	r17
    21e8:	0f 91       	pop	r16
    21ea:	ff 90       	pop	r15
    21ec:	ef 90       	pop	r14
    21ee:	df 90       	pop	r13
    21f0:	cf 90       	pop	r12
    21f2:	bf 90       	pop	r11
    21f4:	af 90       	pop	r10
    21f6:	9f 90       	pop	r9
    21f8:	8f 90       	pop	r8
    21fa:	7f 90       	pop	r7
    21fc:	6f 90       	pop	r6
    21fe:	5f 90       	pop	r5
    2200:	4f 90       	pop	r4
    2202:	3f 90       	pop	r3
    2204:	2f 90       	pop	r2
    2206:	08 95       	ret
    2208:	49 81       	ldd	r20, Y+1	; 0x01
    220a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    220e:	76 cf       	rjmp	.-276    	; 0x20fc <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xbc>
    2210:	49 81       	ldd	r20, Y+1	; 0x01
    2212:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2216:	dc cf       	rjmp	.-72     	; 0x21d0 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x190>
    2218:	49 81       	ldd	r20, Y+1	; 0x01
    221a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    221e:	ca cf       	rjmp	.-108    	; 0x21b4 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x174>
    2220:	49 81       	ldd	r20, Y+1	; 0x01
    2222:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2226:	b6 cf       	rjmp	.-148    	; 0x2194 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x154>
    2228:	49 81       	ldd	r20, Y+1	; 0x01
    222a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    222e:	a4 cf       	rjmp	.-184    	; 0x2178 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x138>
    2230:	49 81       	ldd	r20, Y+1	; 0x01
    2232:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2236:	8f cf       	rjmp	.-226    	; 0x2156 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0x116>
    2238:	49 81       	ldd	r20, Y+1	; 0x01
    223a:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    223e:	7d cf       	rjmp	.-262    	; 0x213a <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xfa>
    2240:	49 81       	ldd	r20, Y+1	; 0x01
    2242:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2246:	68 cf       	rjmp	.-304    	; 0x2118 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)+0xd8>

00002248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
    2248:	2f 92       	push	r2
    224a:	3f 92       	push	r3
    224c:	4f 92       	push	r4
    224e:	5f 92       	push	r5
    2250:	6f 92       	push	r6
    2252:	7f 92       	push	r7
    2254:	8f 92       	push	r8
    2256:	9f 92       	push	r9
    2258:	af 92       	push	r10
    225a:	bf 92       	push	r11
    225c:	cf 92       	push	r12
    225e:	df 92       	push	r13
    2260:	ef 92       	push	r14
    2262:	ff 92       	push	r15
    2264:	0f 93       	push	r16
    2266:	1f 93       	push	r17
    2268:	cf 93       	push	r28
    226a:	df 93       	push	r29
    226c:	00 d0       	rcall	.+0      	; 0x226e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x26>
    226e:	1f 92       	push	r1
    2270:	cd b7       	in	r28, 0x3d	; 61
    2272:	de b7       	in	r29, 0x3e	; 62
    2274:	9b 83       	std	Y+3, r25	; 0x03
    2276:	8a 83       	std	Y+2, r24	; 0x02
    2278:	7b 01       	movw	r14, r22
    227a:	6a 01       	movw	r12, r20
    227c:	09 83       	std	Y+1, r16	; 0x01
    227e:	39 01       	movw	r6, r18
    2280:	66 1a       	sub	r6, r22
    2282:	77 0a       	sbc	r7, r23
    2284:	77 fe       	sbrs	r7, 7
    2286:	03 c0       	rjmp	.+6      	; 0x228e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x46>
    2288:	71 94       	neg	r7
    228a:	61 94       	neg	r6
    228c:	71 08       	sbc	r7, r1
    228e:	56 01       	movw	r10, r12
    2290:	8a 81       	ldd	r24, Y+2	; 0x02
    2292:	9b 81       	ldd	r25, Y+3	; 0x03
    2294:	a8 1a       	sub	r10, r24
    2296:	b9 0a       	sbc	r11, r25
    2298:	b7 fe       	sbrs	r11, 7
    229a:	03 c0       	rjmp	.+6      	; 0x22a2 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x5a>
    229c:	b1 94       	neg	r11
    229e:	a1 94       	neg	r10
    22a0:	b1 08       	sbc	r11, r1
    22a2:	a6 14       	cp	r10, r6
    22a4:	b7 04       	cpc	r11, r7
    22a6:	5c f4       	brge	.+22     	; 0x22be <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x76>
    22a8:	9c 2d       	mov	r25, r12
    22aa:	8d 2d       	mov	r24, r13
    22ac:	69 01       	movw	r12, r18
    22ae:	29 2f       	mov	r18, r25
    22b0:	38 2f       	mov	r19, r24
    22b2:	9a 81       	ldd	r25, Y+2	; 0x02
    22b4:	8b 81       	ldd	r24, Y+3	; 0x03
    22b6:	fb 82       	std	Y+3, r15	; 0x03
    22b8:	ea 82       	std	Y+2, r14	; 0x02
    22ba:	e9 2e       	mov	r14, r25
    22bc:	f8 2e       	mov	r15, r24
    22be:	8a 81       	ldd	r24, Y+2	; 0x02
    22c0:	9b 81       	ldd	r25, Y+3	; 0x03
    22c2:	c8 16       	cp	r12, r24
    22c4:	d9 06       	cpc	r13, r25
    22c6:	0c f0       	brlt	.+2      	; 0x22ca <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x82>
    22c8:	5e c0       	rjmp	.+188    	; 0x2386 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x13e>
    22ca:	1c 01       	movw	r2, r24
    22cc:	2c 18       	sub	r2, r12
    22ce:	3d 08       	sbc	r3, r13
    22d0:	27 01       	movw	r4, r14
    22d2:	42 1a       	sub	r4, r18
    22d4:	53 0a       	sbc	r5, r19
    22d6:	57 fc       	sbrc	r5, 7
    22d8:	7e c0       	rjmp	.+252    	; 0x23d6 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18e>
    22da:	81 01       	movw	r16, r2
    22dc:	15 95       	asr	r17
    22de:	07 95       	ror	r16
    22e0:	81 e0       	ldi	r24, 0x01	; 1
    22e2:	2e 15       	cp	r18, r14
    22e4:	3f 05       	cpc	r19, r15
    22e6:	0c f0       	brlt	.+2      	; 0x22ea <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    22e8:	62 c0       	rjmp	.+196    	; 0x23ae <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>
    22ea:	79 01       	movw	r14, r18
    22ec:	2a 81       	ldd	r18, Y+2	; 0x02
    22ee:	9b 81       	ldd	r25, Y+3	; 0x03
    22f0:	db 82       	std	Y+3, r13	; 0x03
    22f2:	ca 82       	std	Y+2, r12	; 0x02
    22f4:	c2 2e       	mov	r12, r18
    22f6:	d9 2e       	mov	r13, r25
    22f8:	88 2e       	mov	r8, r24
    22fa:	88 0f       	add	r24, r24
    22fc:	99 08       	sbc	r9, r9
    22fe:	1a c0       	rjmp	.+52     	; 0x2334 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xec>
    2300:	90 e8       	ldi	r25, 0x80	; 128
    2302:	e9 16       	cp	r14, r25
    2304:	f1 04       	cpc	r15, r1
    2306:	30 f4       	brcc	.+12     	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2308:	8a 81       	ldd	r24, Y+2	; 0x02
    230a:	9b 81       	ldd	r25, Y+3	; 0x03
    230c:	80 34       	cpi	r24, 0x40	; 64
    230e:	91 05       	cpc	r25, r1
    2310:	08 f4       	brcc	.+2      	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2312:	4f c0       	rjmp	.+158    	; 0x23b2 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x16a>
    2314:	04 19       	sub	r16, r4
    2316:	15 09       	sbc	r17, r5
    2318:	17 ff       	sbrs	r17, 7
    231a:	04 c0       	rjmp	.+8      	; 0x2324 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xdc>
    231c:	e8 0c       	add	r14, r8
    231e:	f9 1c       	adc	r15, r9
    2320:	02 0d       	add	r16, r2
    2322:	13 1d       	adc	r17, r3
    2324:	8a 81       	ldd	r24, Y+2	; 0x02
    2326:	9b 81       	ldd	r25, Y+3	; 0x03
    2328:	01 96       	adiw	r24, 0x01	; 1
    232a:	9b 83       	std	Y+3, r25	; 0x03
    232c:	8a 83       	std	Y+2, r24	; 0x02
    232e:	c8 16       	cp	r12, r24
    2330:	d9 06       	cpc	r13, r25
    2332:	9c f0       	brlt	.+38     	; 0x235a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x112>
    2334:	a6 14       	cp	r10, r6
    2336:	b7 04       	cpc	r11, r7
    2338:	1c f3       	brlt	.-58     	; 0x2300 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb8>
    233a:	8a 81       	ldd	r24, Y+2	; 0x02
    233c:	9b 81       	ldd	r25, Y+3	; 0x03
    233e:	80 38       	cpi	r24, 0x80	; 128
    2340:	91 05       	cpc	r25, r1
    2342:	40 f7       	brcc	.-48     	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    2344:	90 e4       	ldi	r25, 0x40	; 64
    2346:	e9 16       	cp	r14, r25
    2348:	f1 04       	cpc	r15, r1
    234a:	20 f7       	brcc	.-56     	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    234c:	49 81       	ldd	r20, Y+1	; 0x01
    234e:	b7 01       	movw	r22, r14
    2350:	8a 81       	ldd	r24, Y+2	; 0x02
    2352:	9b 81       	ldd	r25, Y+3	; 0x03
    2354:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2358:	dd cf       	rjmp	.-70     	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    235a:	0f 90       	pop	r0
    235c:	0f 90       	pop	r0
    235e:	0f 90       	pop	r0
    2360:	df 91       	pop	r29
    2362:	cf 91       	pop	r28
    2364:	1f 91       	pop	r17
    2366:	0f 91       	pop	r16
    2368:	ff 90       	pop	r15
    236a:	ef 90       	pop	r14
    236c:	df 90       	pop	r13
    236e:	cf 90       	pop	r12
    2370:	bf 90       	pop	r11
    2372:	af 90       	pop	r10
    2374:	9f 90       	pop	r9
    2376:	8f 90       	pop	r8
    2378:	7f 90       	pop	r7
    237a:	6f 90       	pop	r6
    237c:	5f 90       	pop	r5
    237e:	4f 90       	pop	r4
    2380:	3f 90       	pop	r3
    2382:	2f 90       	pop	r2
    2384:	08 95       	ret
    2386:	16 01       	movw	r2, r12
    2388:	8a 81       	ldd	r24, Y+2	; 0x02
    238a:	9b 81       	ldd	r25, Y+3	; 0x03
    238c:	28 1a       	sub	r2, r24
    238e:	39 0a       	sbc	r3, r25
    2390:	29 01       	movw	r4, r18
    2392:	4e 18       	sub	r4, r14
    2394:	5f 08       	sbc	r5, r15
    2396:	57 fc       	sbrc	r5, 7
    2398:	12 c0       	rjmp	.+36     	; 0x23be <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x176>
    239a:	81 01       	movw	r16, r2
    239c:	15 95       	asr	r17
    239e:	07 95       	ror	r16
    23a0:	8f ef       	ldi	r24, 0xFF	; 255
    23a2:	e2 16       	cp	r14, r18
    23a4:	f3 06       	cpc	r15, r19
    23a6:	0c f0       	brlt	.+2      	; 0x23aa <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    23a8:	a7 cf       	rjmp	.-178    	; 0x22f8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    23aa:	81 e0       	ldi	r24, 0x01	; 1
    23ac:	a5 cf       	rjmp	.-182    	; 0x22f8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    23ae:	8f ef       	ldi	r24, 0xFF	; 255
    23b0:	9c cf       	rjmp	.-200    	; 0x22ea <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    23b2:	49 81       	ldd	r20, Y+1	; 0x01
    23b4:	bc 01       	movw	r22, r24
    23b6:	c7 01       	movw	r24, r14
    23b8:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    23bc:	ab cf       	rjmp	.-170    	; 0x2314 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    23be:	51 94       	neg	r5
    23c0:	41 94       	neg	r4
    23c2:	51 08       	sbc	r5, r1
    23c4:	81 01       	movw	r16, r2
    23c6:	15 95       	asr	r17
    23c8:	07 95       	ror	r16
    23ca:	8f ef       	ldi	r24, 0xFF	; 255
    23cc:	e2 16       	cp	r14, r18
    23ce:	f3 06       	cpc	r15, r19
    23d0:	0c f0       	brlt	.+2      	; 0x23d4 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18c>
    23d2:	92 cf       	rjmp	.-220    	; 0x22f8 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    23d4:	ea cf       	rjmp	.-44     	; 0x23aa <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    23d6:	51 94       	neg	r5
    23d8:	41 94       	neg	r4
    23da:	51 08       	sbc	r5, r1
    23dc:	81 01       	movw	r16, r2
    23de:	15 95       	asr	r17
    23e0:	07 95       	ror	r16
    23e2:	81 e0       	ldi	r24, 0x01	; 1
    23e4:	2e 15       	cp	r18, r14
    23e6:	3f 05       	cpc	r19, r15
    23e8:	0c f4       	brge	.+2      	; 0x23ec <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x1a4>
    23ea:	7f cf       	rjmp	.-258    	; 0x22ea <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    23ec:	e0 cf       	rjmp	.-64     	; 0x23ae <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>

000023ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>:
    23ee:	df 92       	push	r13
    23f0:	ef 92       	push	r14
    23f2:	ff 92       	push	r15
    23f4:	0f 93       	push	r16
    23f6:	1f 93       	push	r17
    23f8:	cf 93       	push	r28
    23fa:	df 93       	push	r29
    23fc:	7c 01       	movw	r14, r24
    23fe:	d2 2e       	mov	r13, r18
    2400:	eb 01       	movw	r28, r22
    2402:	77 ff       	sbrs	r23, 7
    2404:	02 c0       	rjmp	.+4      	; 0x240a <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x1c>
    2406:	d0 e0       	ldi	r29, 0x00	; 0
    2408:	c0 e0       	ldi	r28, 0x00	; 0
    240a:	8b 01       	movw	r16, r22
    240c:	04 0f       	add	r16, r20
    240e:	11 1d       	adc	r17, r1
    2410:	01 34       	cpi	r16, 0x41	; 65
    2412:	11 05       	cpc	r17, r1
    2414:	14 f0       	brlt	.+4      	; 0x241a <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x2c>
    2416:	00 e4       	ldi	r16, 0x40	; 64
    2418:	10 e0       	ldi	r17, 0x00	; 0
    241a:	c0 17       	cp	r28, r16
    241c:	d1 07       	cpc	r29, r17
    241e:	6c f4       	brge	.+26     	; 0x243a <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x4c>
    2420:	80 e8       	ldi	r24, 0x80	; 128
    2422:	e8 16       	cp	r14, r24
    2424:	f1 04       	cpc	r15, r1
    2426:	28 f4       	brcc	.+10     	; 0x2432 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x44>
    2428:	4d 2d       	mov	r20, r13
    242a:	be 01       	movw	r22, r28
    242c:	c7 01       	movw	r24, r14
    242e:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    2432:	21 96       	adiw	r28, 0x01	; 1
    2434:	c0 17       	cp	r28, r16
    2436:	d1 07       	cpc	r29, r17
    2438:	99 f7       	brne	.-26     	; 0x2420 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x32>
    243a:	df 91       	pop	r29
    243c:	cf 91       	pop	r28
    243e:	1f 91       	pop	r17
    2440:	0f 91       	pop	r16
    2442:	ff 90       	pop	r15
    2444:	ef 90       	pop	r14
    2446:	df 90       	pop	r13
    2448:	08 95       	ret

0000244a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>:
    244a:	2f 92       	push	r2
    244c:	3f 92       	push	r3
    244e:	4f 92       	push	r4
    2450:	5f 92       	push	r5
    2452:	6f 92       	push	r6
    2454:	7f 92       	push	r7
    2456:	8f 92       	push	r8
    2458:	9f 92       	push	r9
    245a:	af 92       	push	r10
    245c:	bf 92       	push	r11
    245e:	cf 92       	push	r12
    2460:	df 92       	push	r13
    2462:	ef 92       	push	r14
    2464:	ff 92       	push	r15
    2466:	0f 93       	push	r16
    2468:	1f 93       	push	r17
    246a:	cf 93       	push	r28
    246c:	df 93       	push	r29
    246e:	00 d0       	rcall	.+0      	; 0x2470 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x26>
    2470:	1f 92       	push	r1
    2472:	cd b7       	in	r28, 0x3d	; 61
    2474:	de b7       	in	r29, 0x3e	; 62
    2476:	e4 2f       	mov	r30, r20
    2478:	f0 e0       	ldi	r31, 0x00	; 0
    247a:	fb 83       	std	Y+3, r31	; 0x03
    247c:	ea 83       	std	Y+2, r30	; 0x02
    247e:	41 e0       	ldi	r20, 0x01	; 1
    2480:	50 e0       	ldi	r21, 0x00	; 0
    2482:	6a 01       	movw	r12, r20
    2484:	ce 1a       	sub	r12, r30
    2486:	df 0a       	sbc	r13, r31
    2488:	4f 01       	movw	r8, r30
    248a:	91 94       	neg	r9
    248c:	81 94       	neg	r8
    248e:	91 08       	sbc	r9, r1
    2490:	88 0c       	add	r8, r8
    2492:	99 1c       	adc	r9, r9
    2494:	ef 2b       	or	r30, r31
    2496:	09 f4       	brne	.+2      	; 0x249a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x50>
    2498:	6b c0       	rjmp	.+214    	; 0x2570 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    249a:	30 2e       	mov	r3, r16
    249c:	3b 01       	movw	r6, r22
    249e:	2c 01       	movw	r4, r24
    24a0:	f2 2f       	mov	r31, r18
    24a2:	f1 70       	andi	r31, 0x01	; 1
    24a4:	2f 2e       	mov	r2, r31
    24a6:	22 70       	andi	r18, 0x02	; 2
    24a8:	f2 2e       	mov	r15, r18
    24aa:	b1 2c       	mov	r11, r1
    24ac:	a1 2c       	mov	r10, r1
    24ae:	01 e0       	ldi	r16, 0x01	; 1
    24b0:	10 e0       	ldi	r17, 0x00	; 0
    24b2:	43 0d       	add	r20, r3
    24b4:	49 83       	std	Y+1, r20	; 0x01
    24b6:	08 c0       	rjmp	.+16     	; 0x24c8 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    24b8:	f1 10       	cpse	r15, r1
    24ba:	38 c0       	rjmp	.+112    	; 0x252c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0xe2>
    24bc:	8a 81       	ldd	r24, Y+2	; 0x02
    24be:	9b 81       	ldd	r25, Y+3	; 0x03
    24c0:	a8 16       	cp	r10, r24
    24c2:	b9 06       	cpc	r11, r25
    24c4:	0c f0       	brlt	.+2      	; 0x24c8 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    24c6:	54 c0       	rjmp	.+168    	; 0x2570 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    24c8:	d7 fc       	sbrc	r13, 7
    24ca:	0a c0       	rjmp	.+20     	; 0x24e0 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x96>
    24cc:	ea 81       	ldd	r30, Y+2	; 0x02
    24ce:	fb 81       	ldd	r31, Y+3	; 0x03
    24d0:	31 97       	sbiw	r30, 0x01	; 1
    24d2:	fb 83       	std	Y+3, r31	; 0x03
    24d4:	ea 83       	std	Y+2, r30	; 0x02
    24d6:	f2 e0       	ldi	r31, 0x02	; 2
    24d8:	8f 0e       	add	r8, r31
    24da:	91 1c       	adc	r9, r1
    24dc:	c8 0c       	add	r12, r8
    24de:	d9 1c       	adc	r13, r9
    24e0:	4f ef       	ldi	r20, 0xFF	; 255
    24e2:	a4 1a       	sub	r10, r20
    24e4:	b4 0a       	sbc	r11, r20
    24e6:	0e 5f       	subi	r16, 0xFE	; 254
    24e8:	1f 4f       	sbci	r17, 0xFF	; 255
    24ea:	c0 0e       	add	r12, r16
    24ec:	d1 1e       	adc	r13, r17
    24ee:	22 20       	and	r2, r2
    24f0:	19 f3       	breq	.-58     	; 0x24b8 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x6e>
    24f2:	4a 81       	ldd	r20, Y+2	; 0x02
    24f4:	44 0f       	add	r20, r20
    24f6:	59 81       	ldd	r21, Y+1	; 0x01
    24f8:	45 0f       	add	r20, r21
    24fa:	2e 2d       	mov	r18, r14
    24fc:	b3 01       	movw	r22, r6
    24fe:	8a 81       	ldd	r24, Y+2	; 0x02
    2500:	9b 81       	ldd	r25, Y+3	; 0x03
    2502:	68 1b       	sub	r22, r24
    2504:	79 0b       	sbc	r23, r25
    2506:	c2 01       	movw	r24, r4
    2508:	8a 0d       	add	r24, r10
    250a:	9b 1d       	adc	r25, r11
    250c:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2510:	2e 2d       	mov	r18, r14
    2512:	43 2d       	mov	r20, r3
    2514:	40 0f       	add	r20, r16
    2516:	b3 01       	movw	r22, r6
    2518:	6a 19       	sub	r22, r10
    251a:	7b 09       	sbc	r23, r11
    251c:	8a 81       	ldd	r24, Y+2	; 0x02
    251e:	9b 81       	ldd	r25, Y+3	; 0x03
    2520:	84 0d       	add	r24, r4
    2522:	95 1d       	adc	r25, r5
    2524:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2528:	ff 20       	and	r15, r15
    252a:	41 f2       	breq	.-112    	; 0x24bc <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x72>
    252c:	4a 81       	ldd	r20, Y+2	; 0x02
    252e:	44 0f       	add	r20, r20
    2530:	99 81       	ldd	r25, Y+1	; 0x01
    2532:	49 0f       	add	r20, r25
    2534:	2e 2d       	mov	r18, r14
    2536:	b3 01       	movw	r22, r6
    2538:	ea 81       	ldd	r30, Y+2	; 0x02
    253a:	fb 81       	ldd	r31, Y+3	; 0x03
    253c:	6e 1b       	sub	r22, r30
    253e:	7f 0b       	sbc	r23, r31
    2540:	c2 01       	movw	r24, r4
    2542:	8a 19       	sub	r24, r10
    2544:	9b 09       	sbc	r25, r11
    2546:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    254a:	2e 2d       	mov	r18, r14
    254c:	43 2d       	mov	r20, r3
    254e:	40 0f       	add	r20, r16
    2550:	b3 01       	movw	r22, r6
    2552:	6a 19       	sub	r22, r10
    2554:	7b 09       	sbc	r23, r11
    2556:	c2 01       	movw	r24, r4
    2558:	ea 81       	ldd	r30, Y+2	; 0x02
    255a:	fb 81       	ldd	r31, Y+3	; 0x03
    255c:	8e 1b       	sub	r24, r30
    255e:	9f 0b       	sbc	r25, r31
    2560:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2564:	8a 81       	ldd	r24, Y+2	; 0x02
    2566:	9b 81       	ldd	r25, Y+3	; 0x03
    2568:	a8 16       	cp	r10, r24
    256a:	b9 06       	cpc	r11, r25
    256c:	0c f4       	brge	.+2      	; 0x2570 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    256e:	ac cf       	rjmp	.-168    	; 0x24c8 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    2570:	0f 90       	pop	r0
    2572:	0f 90       	pop	r0
    2574:	0f 90       	pop	r0
    2576:	df 91       	pop	r29
    2578:	cf 91       	pop	r28
    257a:	1f 91       	pop	r17
    257c:	0f 91       	pop	r16
    257e:	ff 90       	pop	r15
    2580:	ef 90       	pop	r14
    2582:	df 90       	pop	r13
    2584:	cf 90       	pop	r12
    2586:	bf 90       	pop	r11
    2588:	af 90       	pop	r10
    258a:	9f 90       	pop	r9
    258c:	8f 90       	pop	r8
    258e:	7f 90       	pop	r7
    2590:	6f 90       	pop	r6
    2592:	5f 90       	pop	r5
    2594:	4f 90       	pop	r4
    2596:	3f 90       	pop	r3
    2598:	2f 90       	pop	r2
    259a:	08 95       	ret

0000259c <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
    259c:	af 92       	push	r10
    259e:	bf 92       	push	r11
    25a0:	cf 92       	push	r12
    25a2:	df 92       	push	r13
    25a4:	ef 92       	push	r14
    25a6:	0f 93       	push	r16
    25a8:	1f 93       	push	r17
    25aa:	cf 93       	push	r28
    25ac:	6c 01       	movw	r12, r24
    25ae:	5b 01       	movw	r10, r22
    25b0:	c4 2f       	mov	r28, r20
    25b2:	e2 2e       	mov	r14, r18
    25b4:	44 0f       	add	r20, r20
    25b6:	4f 5f       	subi	r20, 0xFF	; 255
    25b8:	6c 1b       	sub	r22, r28
    25ba:	71 09       	sbc	r23, r1
    25bc:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    25c0:	10 e0       	ldi	r17, 0x00	; 0
    25c2:	00 e0       	ldi	r16, 0x00	; 0
    25c4:	23 e0       	ldi	r18, 0x03	; 3
    25c6:	4c 2f       	mov	r20, r28
    25c8:	b5 01       	movw	r22, r10
    25ca:	c6 01       	movw	r24, r12
    25cc:	0e 94 25 12 	call	0x244a	; 0x244a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    25d0:	cf 91       	pop	r28
    25d2:	1f 91       	pop	r17
    25d4:	0f 91       	pop	r16
    25d6:	ef 90       	pop	r14
    25d8:	df 90       	pop	r13
    25da:	cf 90       	pop	r12
    25dc:	bf 90       	pop	r11
    25de:	af 90       	pop	r10
    25e0:	08 95       	ret

000025e2 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
    25e2:	cf 92       	push	r12
    25e4:	df 92       	push	r13
    25e6:	ff 92       	push	r15
    25e8:	0f 93       	push	r16
    25ea:	1f 93       	push	r17
    25ec:	cf 93       	push	r28
    25ee:	df 93       	push	r29
    25f0:	6c 01       	movw	r12, r24
    25f2:	eb 01       	movw	r28, r22
    25f4:	14 2f       	mov	r17, r20
    25f6:	f2 2e       	mov	r15, r18
    25f8:	60 34       	cpi	r22, 0x40	; 64
    25fa:	71 05       	cpc	r23, r1
    25fc:	18 f1       	brcs	.+70     	; 0x2644 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x62>
    25fe:	be 01       	movw	r22, r28
    2600:	6f 0d       	add	r22, r15
    2602:	71 1d       	adc	r23, r1
    2604:	61 50       	subi	r22, 0x01	; 1
    2606:	71 09       	sbc	r23, r1
    2608:	60 34       	cpi	r22, 0x40	; 64
    260a:	71 05       	cpc	r23, r1
    260c:	28 f4       	brcc	.+10     	; 0x2618 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    260e:	20 2f       	mov	r18, r16
    2610:	41 2f       	mov	r20, r17
    2612:	c6 01       	movw	r24, r12
    2614:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2618:	20 2f       	mov	r18, r16
    261a:	4f 2d       	mov	r20, r15
    261c:	be 01       	movw	r22, r28
    261e:	c6 01       	movw	r24, r12
    2620:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2624:	c6 01       	movw	r24, r12
    2626:	81 0f       	add	r24, r17
    2628:	91 1d       	adc	r25, r1
    262a:	20 2f       	mov	r18, r16
    262c:	4f 2d       	mov	r20, r15
    262e:	be 01       	movw	r22, r28
    2630:	01 97       	sbiw	r24, 0x01	; 1
    2632:	df 91       	pop	r29
    2634:	cf 91       	pop	r28
    2636:	1f 91       	pop	r17
    2638:	0f 91       	pop	r16
    263a:	ff 90       	pop	r15
    263c:	df 90       	pop	r13
    263e:	cf 90       	pop	r12
    2640:	0c 94 f7 11 	jmp	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2644:	20 2f       	mov	r18, r16
    2646:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    264a:	d9 cf       	rjmp	.-78     	; 0x25fe <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x1c>

0000264c <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>:
    264c:	60 34       	cpi	r22, 0x40	; 64
    264e:	71 05       	cpc	r23, r1
    2650:	10 f4       	brcc	.+4      	; 0x2656 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)+0xa>
    2652:	0c 94 e3 0d 	jmp	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2656:	08 95       	ret

00002658 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
    2658:	cf 92       	push	r12
    265a:	df 92       	push	r13
    265c:	ef 92       	push	r14
    265e:	ff 92       	push	r15
    2660:	0f 93       	push	r16
    2662:	1f 93       	push	r17
    2664:	cf 93       	push	r28
    2666:	df 93       	push	r29
    2668:	ec 01       	movw	r28, r24
    266a:	6b 01       	movw	r12, r22
    266c:	12 2f       	mov	r17, r18
    266e:	7c 01       	movw	r14, r24
    2670:	e4 0e       	add	r14, r20
    2672:	f1 1c       	adc	r15, r1
    2674:	8e 15       	cp	r24, r14
    2676:	9f 05       	cpc	r25, r15
    2678:	54 f4       	brge	.+20     	; 0x268e <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    267a:	20 2f       	mov	r18, r16
    267c:	41 2f       	mov	r20, r17
    267e:	b6 01       	movw	r22, r12
    2680:	ce 01       	movw	r24, r28
    2682:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2686:	21 96       	adiw	r28, 0x01	; 1
    2688:	ce 15       	cp	r28, r14
    268a:	df 05       	cpc	r29, r15
    268c:	b1 f7       	brne	.-20     	; 0x267a <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x22>
    268e:	df 91       	pop	r29
    2690:	cf 91       	pop	r28
    2692:	1f 91       	pop	r17
    2694:	0f 91       	pop	r16
    2696:	ff 90       	pop	r15
    2698:	ef 90       	pop	r14
    269a:	df 90       	pop	r13
    269c:	cf 90       	pop	r12
    269e:	08 95       	ret

000026a0 <Arduboy2Base::fillScreen(unsigned char)>:
    26a0:	ea e3       	ldi	r30, 0x3A	; 58
    26a2:	f1 e0       	ldi	r31, 0x01	; 1
    26a4:	81 11       	cpse	r24, r1
    26a6:	8f ef       	ldi	r24, 0xFF	; 255
    26a8:	00 24       	eor	r0, r0
    26aa:	81 93       	st	Z+, r24
    26ac:	81 93       	st	Z+, r24
    26ae:	81 93       	st	Z+, r24
    26b0:	81 93       	st	Z+, r24
    26b2:	03 94       	inc	r0
    26b4:	d1 f7       	brne	.-12     	; 0x26aa <Arduboy2Base::fillScreen(unsigned char)+0xa>
    26b6:	08 95       	ret

000026b8 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    26b8:	4f 92       	push	r4
    26ba:	5f 92       	push	r5
    26bc:	6f 92       	push	r6
    26be:	7f 92       	push	r7
    26c0:	8f 92       	push	r8
    26c2:	9f 92       	push	r9
    26c4:	af 92       	push	r10
    26c6:	bf 92       	push	r11
    26c8:	cf 92       	push	r12
    26ca:	df 92       	push	r13
    26cc:	ef 92       	push	r14
    26ce:	ff 92       	push	r15
    26d0:	0f 93       	push	r16
    26d2:	1f 93       	push	r17
    26d4:	cf 93       	push	r28
    26d6:	df 93       	push	r29
    26d8:	ec 01       	movw	r28, r24
    26da:	6b 01       	movw	r12, r22
    26dc:	54 2e       	mov	r5, r20
    26de:	f2 2e       	mov	r15, r18
    26e0:	10 2f       	mov	r17, r16
    26e2:	00 0f       	add	r16, r16
    26e4:	44 2e       	mov	r4, r20
    26e6:	40 1a       	sub	r4, r16
    26e8:	a1 2e       	mov	r10, r17
    26ea:	b1 2c       	mov	r11, r1
    26ec:	45 01       	movw	r8, r10
    26ee:	88 0e       	add	r8, r24
    26f0:	99 1e       	adc	r9, r25
    26f2:	60 34       	cpi	r22, 0x40	; 64
    26f4:	71 05       	cpc	r23, r1
    26f6:	08 f4       	brcc	.+2      	; 0x26fa <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>
    26f8:	52 c0       	rjmp	.+164    	; 0x279e <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xe6>
    26fa:	36 01       	movw	r6, r12
    26fc:	6f 0c       	add	r6, r15
    26fe:	71 1c       	adc	r7, r1
    2700:	b3 01       	movw	r22, r6
    2702:	61 50       	subi	r22, 0x01	; 1
    2704:	71 09       	sbc	r23, r1
    2706:	60 34       	cpi	r22, 0x40	; 64
    2708:	71 05       	cpc	r23, r1
    270a:	28 f4       	brcc	.+10     	; 0x2716 <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    270c:	2e 2d       	mov	r18, r14
    270e:	44 2d       	mov	r20, r4
    2710:	c4 01       	movw	r24, r8
    2712:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2716:	f0 1a       	sub	r15, r16
    2718:	ca 0c       	add	r12, r10
    271a:	db 1c       	adc	r13, r11
    271c:	2e 2d       	mov	r18, r14
    271e:	4f 2d       	mov	r20, r15
    2720:	b6 01       	movw	r22, r12
    2722:	ce 01       	movw	r24, r28
    2724:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2728:	c5 0d       	add	r28, r5
    272a:	d1 1d       	adc	r29, r1
    272c:	2e 2d       	mov	r18, r14
    272e:	4f 2d       	mov	r20, r15
    2730:	b6 01       	movw	r22, r12
    2732:	ce 01       	movw	r24, r28
    2734:	01 97       	sbiw	r24, 0x01	; 1
    2736:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    273a:	0e 2d       	mov	r16, r14
    273c:	21 e0       	ldi	r18, 0x01	; 1
    273e:	41 2f       	mov	r20, r17
    2740:	b6 01       	movw	r22, r12
    2742:	c4 01       	movw	r24, r8
    2744:	0e 94 20 10 	call	0x2040	; 0x2040 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2748:	ca 19       	sub	r28, r10
    274a:	db 09       	sbc	r29, r11
    274c:	21 97       	sbiw	r28, 0x01	; 1
    274e:	22 e0       	ldi	r18, 0x02	; 2
    2750:	41 2f       	mov	r20, r17
    2752:	b6 01       	movw	r22, r12
    2754:	ce 01       	movw	r24, r28
    2756:	0e 94 20 10 	call	0x2040	; 0x2040 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    275a:	6a 18       	sub	r6, r10
    275c:	7b 08       	sbc	r7, r11
    275e:	81 e0       	ldi	r24, 0x01	; 1
    2760:	68 1a       	sub	r6, r24
    2762:	71 08       	sbc	r7, r1
    2764:	24 e0       	ldi	r18, 0x04	; 4
    2766:	41 2f       	mov	r20, r17
    2768:	b3 01       	movw	r22, r6
    276a:	ce 01       	movw	r24, r28
    276c:	0e 94 20 10 	call	0x2040	; 0x2040 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    2770:	28 e0       	ldi	r18, 0x08	; 8
    2772:	41 2f       	mov	r20, r17
    2774:	b3 01       	movw	r22, r6
    2776:	c4 01       	movw	r24, r8
    2778:	0e 94 20 10 	call	0x2040	; 0x2040 <Arduboy2Base::drawCircleHelper(int, int, unsigned char, unsigned char, unsigned char)>
    277c:	df 91       	pop	r29
    277e:	cf 91       	pop	r28
    2780:	1f 91       	pop	r17
    2782:	0f 91       	pop	r16
    2784:	ff 90       	pop	r15
    2786:	ef 90       	pop	r14
    2788:	df 90       	pop	r13
    278a:	cf 90       	pop	r12
    278c:	bf 90       	pop	r11
    278e:	af 90       	pop	r10
    2790:	9f 90       	pop	r9
    2792:	8f 90       	pop	r8
    2794:	7f 90       	pop	r7
    2796:	6f 90       	pop	r6
    2798:	5f 90       	pop	r5
    279a:	4f 90       	pop	r4
    279c:	08 95       	ret
    279e:	2e 2d       	mov	r18, r14
    27a0:	44 2d       	mov	r20, r4
    27a2:	c4 01       	movw	r24, r8
    27a4:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    27a8:	a8 cf       	rjmp	.-176    	; 0x26fa <Arduboy2Base::drawRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x42>

000027aa <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    27aa:	4f 92       	push	r4
    27ac:	5f 92       	push	r5
    27ae:	6f 92       	push	r6
    27b0:	7f 92       	push	r7
    27b2:	8f 92       	push	r8
    27b4:	9f 92       	push	r9
    27b6:	af 92       	push	r10
    27b8:	bf 92       	push	r11
    27ba:	cf 92       	push	r12
    27bc:	df 92       	push	r13
    27be:	ef 92       	push	r14
    27c0:	ff 92       	push	r15
    27c2:	0f 93       	push	r16
    27c4:	1f 93       	push	r17
    27c6:	cf 93       	push	r28
    27c8:	df 93       	push	r29
    27ca:	3c 01       	movw	r6, r24
    27cc:	6b 01       	movw	r12, r22
    27ce:	54 2e       	mov	r5, r20
    27d0:	42 2e       	mov	r4, r18
    27d2:	80 2e       	mov	r8, r16
    27d4:	9e 2c       	mov	r9, r14
    27d6:	10 e0       	ldi	r17, 0x00	; 0
    27d8:	58 01       	movw	r10, r16
    27da:	a8 0e       	add	r10, r24
    27dc:	b9 1e       	adc	r11, r25
    27de:	80 2f       	mov	r24, r16
    27e0:	88 0f       	add	r24, r24
    27e2:	e4 2e       	mov	r14, r20
    27e4:	e8 1a       	sub	r14, r24
    27e6:	ea 0c       	add	r14, r10
    27e8:	fb 2c       	mov	r15, r11
    27ea:	f1 1c       	adc	r15, r1
    27ec:	ae 14       	cp	r10, r14
    27ee:	bf 04       	cpc	r11, r15
    27f0:	5c f4       	brge	.+22     	; 0x2808 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x5e>
    27f2:	e5 01       	movw	r28, r10
    27f4:	29 2d       	mov	r18, r9
    27f6:	44 2d       	mov	r20, r4
    27f8:	b6 01       	movw	r22, r12
    27fa:	ce 01       	movw	r24, r28
    27fc:	0e 94 f7 11 	call	0x23ee	; 0x23ee <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    2800:	21 96       	adiw	r28, 0x01	; 1
    2802:	ce 15       	cp	r28, r14
    2804:	df 05       	cpc	r29, r15
    2806:	b1 f7       	brne	.-20     	; 0x27f4 <Arduboy2Base::fillRoundRect(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x4a>
    2808:	c4 2d       	mov	r28, r4
    280a:	d0 e0       	ldi	r29, 0x00	; 0
    280c:	c8 01       	movw	r24, r16
    280e:	88 0f       	add	r24, r24
    2810:	99 1f       	adc	r25, r25
    2812:	c8 1b       	sub	r28, r24
    2814:	d9 0b       	sbc	r29, r25
    2816:	21 97       	sbiw	r28, 0x01	; 1
    2818:	c0 0e       	add	r12, r16
    281a:	d1 1e       	adc	r13, r17
    281c:	65 0c       	add	r6, r5
    281e:	71 1c       	adc	r7, r1
    2820:	c3 01       	movw	r24, r6
    2822:	80 1b       	sub	r24, r16
    2824:	91 0b       	sbc	r25, r17
    2826:	e9 2c       	mov	r14, r9
    2828:	8e 01       	movw	r16, r28
    282a:	21 e0       	ldi	r18, 0x01	; 1
    282c:	48 2d       	mov	r20, r8
    282e:	b6 01       	movw	r22, r12
    2830:	01 97       	sbiw	r24, 0x01	; 1
    2832:	0e 94 25 12 	call	0x244a	; 0x244a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    2836:	22 e0       	ldi	r18, 0x02	; 2
    2838:	48 2d       	mov	r20, r8
    283a:	b6 01       	movw	r22, r12
    283c:	c5 01       	movw	r24, r10
    283e:	0e 94 25 12 	call	0x244a	; 0x244a <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    2842:	df 91       	pop	r29
    2844:	cf 91       	pop	r28
    2846:	1f 91       	pop	r17
    2848:	0f 91       	pop	r16
    284a:	ff 90       	pop	r15
    284c:	ef 90       	pop	r14
    284e:	df 90       	pop	r13
    2850:	cf 90       	pop	r12
    2852:	bf 90       	pop	r11
    2854:	af 90       	pop	r10
    2856:	9f 90       	pop	r9
    2858:	8f 90       	pop	r8
    285a:	7f 90       	pop	r7
    285c:	6f 90       	pop	r6
    285e:	5f 90       	pop	r5
    2860:	4f 90       	pop	r4
    2862:	08 95       	ret

00002864 <Arduboy2Base::drawTriangle(int, int, int, int, int, int, unsigned char)>:
    2864:	4f 92       	push	r4
    2866:	5f 92       	push	r5
    2868:	6f 92       	push	r6
    286a:	7f 92       	push	r7
    286c:	8f 92       	push	r8
    286e:	9f 92       	push	r9
    2870:	af 92       	push	r10
    2872:	bf 92       	push	r11
    2874:	cf 92       	push	r12
    2876:	ef 92       	push	r14
    2878:	ff 92       	push	r15
    287a:	0f 93       	push	r16
    287c:	1f 93       	push	r17
    287e:	cf 93       	push	r28
    2880:	df 93       	push	r29
    2882:	ec 01       	movw	r28, r24
    2884:	5b 01       	movw	r10, r22
    2886:	4a 01       	movw	r8, r20
    2888:	39 01       	movw	r6, r18
    288a:	28 01       	movw	r4, r16
    288c:	0c 2d       	mov	r16, r12
    288e:	0e 94 24 11 	call	0x2248	; 0x2248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    2892:	97 01       	movw	r18, r14
    2894:	a2 01       	movw	r20, r4
    2896:	b3 01       	movw	r22, r6
    2898:	c4 01       	movw	r24, r8
    289a:	0e 94 24 11 	call	0x2248	; 0x2248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    289e:	95 01       	movw	r18, r10
    28a0:	ae 01       	movw	r20, r28
    28a2:	b7 01       	movw	r22, r14
    28a4:	c2 01       	movw	r24, r4
    28a6:	0e 94 24 11 	call	0x2248	; 0x2248 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
    28aa:	df 91       	pop	r29
    28ac:	cf 91       	pop	r28
    28ae:	1f 91       	pop	r17
    28b0:	0f 91       	pop	r16
    28b2:	ff 90       	pop	r15
    28b4:	ef 90       	pop	r14
    28b6:	cf 90       	pop	r12
    28b8:	bf 90       	pop	r11
    28ba:	af 90       	pop	r10
    28bc:	9f 90       	pop	r9
    28be:	8f 90       	pop	r8
    28c0:	7f 90       	pop	r7
    28c2:	6f 90       	pop	r6
    28c4:	5f 90       	pop	r5
    28c6:	4f 90       	pop	r4
    28c8:	08 95       	ret

000028ca <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)>:
    28ca:	2f 92       	push	r2
    28cc:	3f 92       	push	r3
    28ce:	4f 92       	push	r4
    28d0:	5f 92       	push	r5
    28d2:	6f 92       	push	r6
    28d4:	7f 92       	push	r7
    28d6:	8f 92       	push	r8
    28d8:	9f 92       	push	r9
    28da:	af 92       	push	r10
    28dc:	bf 92       	push	r11
    28de:	cf 92       	push	r12
    28e0:	df 92       	push	r13
    28e2:	ef 92       	push	r14
    28e4:	ff 92       	push	r15
    28e6:	0f 93       	push	r16
    28e8:	1f 93       	push	r17
    28ea:	cf 93       	push	r28
    28ec:	df 93       	push	r29
    28ee:	cd b7       	in	r28, 0x3d	; 61
    28f0:	de b7       	in	r29, 0x3e	; 62
    28f2:	61 97       	sbiw	r28, 0x11	; 17
    28f4:	0f b6       	in	r0, 0x3f	; 63
    28f6:	f8 94       	cli
    28f8:	de bf       	out	0x3e, r29	; 62
    28fa:	0f be       	out	0x3f, r0	; 63
    28fc:	cd bf       	out	0x3d, r28	; 61
    28fe:	5c 01       	movw	r10, r24
    2900:	7a 83       	std	Y+2, r23	; 0x02
    2902:	69 83       	std	Y+1, r22	; 0x01
    2904:	4a 01       	movw	r8, r20
    2906:	cb 86       	std	Y+11, r12	; 0x0b
    2908:	26 17       	cp	r18, r22
    290a:	37 07       	cpc	r19, r23
    290c:	84 f5       	brge	.+96     	; 0x296e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xa4>
    290e:	e6 16       	cp	r14, r22
    2910:	f7 06       	cpc	r15, r23
    2912:	0c f0       	brlt	.+2      	; 0x2916 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x4c>
    2914:	b8 c0       	rjmp	.+368    	; 0x2a86 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1bc>
    2916:	e2 16       	cp	r14, r18
    2918:	f3 06       	cpc	r15, r19
    291a:	0c f0       	brlt	.+2      	; 0x291e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x54>
    291c:	71 c1       	rjmp	.+738    	; 0x2c00 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x336>
    291e:	ca 01       	movw	r24, r20
    2920:	80 1b       	sub	r24, r16
    2922:	91 0b       	sbc	r25, r17
    2924:	9e 83       	std	Y+6, r25	; 0x06
    2926:	8d 83       	std	Y+5, r24	; 0x05
    2928:	a9 01       	movw	r20, r18
    292a:	4e 19       	sub	r20, r14
    292c:	5f 09       	sbc	r21, r15
    292e:	58 87       	std	Y+8, r21	; 0x08
    2930:	4f 83       	std	Y+7, r20	; 0x07
    2932:	15 01       	movw	r2, r10
    2934:	20 1a       	sub	r2, r16
    2936:	31 0a       	sbc	r3, r17
    2938:	49 80       	ldd	r4, Y+1	; 0x01
    293a:	5a 80       	ldd	r5, Y+2	; 0x02
    293c:	4e 18       	sub	r4, r14
    293e:	5f 08       	sbc	r5, r15
    2940:	c5 01       	movw	r24, r10
    2942:	88 19       	sub	r24, r8
    2944:	99 09       	sbc	r25, r9
    2946:	9c 83       	std	Y+4, r25	; 0x04
    2948:	8b 83       	std	Y+3, r24	; 0x03
    294a:	c9 80       	ldd	r12, Y+1	; 0x01
    294c:	da 80       	ldd	r13, Y+2	; 0x02
    294e:	c2 1a       	sub	r12, r18
    2950:	d3 0a       	sbc	r13, r19
    2952:	3d 87       	std	Y+13, r19	; 0x0d
    2954:	2c 87       	std	Y+12, r18	; 0x0c
    2956:	9e 2d       	mov	r25, r14
    2958:	8f 2d       	mov	r24, r15
    295a:	e9 80       	ldd	r14, Y+1	; 0x01
    295c:	fa 80       	ldd	r15, Y+2	; 0x02
    295e:	99 83       	std	Y+1, r25	; 0x01
    2960:	8a 83       	std	Y+2, r24	; 0x02
    2962:	58 01       	movw	r10, r16
    2964:	2c 85       	ldd	r18, Y+12	; 0x0c
    2966:	3d 85       	ldd	r19, Y+13	; 0x0d
    2968:	21 50       	subi	r18, 0x01	; 1
    296a:	31 09       	sbc	r19, r1
    296c:	37 c0       	rjmp	.+110    	; 0x29dc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x112>
    296e:	e2 16       	cp	r14, r18
    2970:	f3 06       	cpc	r15, r19
    2972:	0c f0       	brlt	.+2      	; 0x2976 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xac>
    2974:	93 c0       	rjmp	.+294    	; 0x2a9c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1d2>
    2976:	49 81       	ldd	r20, Y+1	; 0x01
    2978:	5a 81       	ldd	r21, Y+2	; 0x02
    297a:	e4 16       	cp	r14, r20
    297c:	f5 06       	cpc	r15, r21
    297e:	0c f0       	brlt	.+2      	; 0x2982 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xb8>
    2980:	75 c0       	rjmp	.+234    	; 0x2a6c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1a2>
    2982:	99 81       	ldd	r25, Y+1	; 0x01
    2984:	8a 81       	ldd	r24, Y+2	; 0x02
    2986:	fa 82       	std	Y+2, r15	; 0x02
    2988:	e9 82       	std	Y+1, r14	; 0x01
    298a:	79 01       	movw	r14, r18
    298c:	29 2f       	mov	r18, r25
    298e:	38 2f       	mov	r19, r24
    2990:	9a 2d       	mov	r25, r10
    2992:	8b 2d       	mov	r24, r11
    2994:	58 01       	movw	r10, r16
    2996:	84 01       	movw	r16, r8
    2998:	89 2e       	mov	r8, r25
    299a:	98 2e       	mov	r9, r24
    299c:	a4 01       	movw	r20, r8
    299e:	4a 19       	sub	r20, r10
    29a0:	5b 09       	sbc	r21, r11
    29a2:	5e 83       	std	Y+6, r21	; 0x06
    29a4:	4d 83       	std	Y+5, r20	; 0x05
    29a6:	c9 01       	movw	r24, r18
    29a8:	49 81       	ldd	r20, Y+1	; 0x01
    29aa:	5a 81       	ldd	r21, Y+2	; 0x02
    29ac:	84 1b       	sub	r24, r20
    29ae:	95 0b       	sbc	r25, r21
    29b0:	98 87       	std	Y+8, r25	; 0x08
    29b2:	8f 83       	std	Y+7, r24	; 0x07
    29b4:	18 01       	movw	r2, r16
    29b6:	2a 18       	sub	r2, r10
    29b8:	3b 08       	sbc	r3, r11
    29ba:	27 01       	movw	r4, r14
    29bc:	44 1a       	sub	r4, r20
    29be:	55 0a       	sbc	r5, r21
    29c0:	c8 01       	movw	r24, r16
    29c2:	88 19       	sub	r24, r8
    29c4:	99 09       	sbc	r25, r9
    29c6:	9c 83       	std	Y+4, r25	; 0x04
    29c8:	8b 83       	std	Y+3, r24	; 0x03
    29ca:	67 01       	movw	r12, r14
    29cc:	c2 1a       	sub	r12, r18
    29ce:	d3 0a       	sbc	r13, r19
    29d0:	e2 16       	cp	r14, r18
    29d2:	f3 06       	cpc	r15, r19
    29d4:	09 f0       	breq	.+2      	; 0x29d8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x10e>
    29d6:	37 c1       	rjmp	.+622    	; 0x2c46 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x37c>
    29d8:	fd 86       	std	Y+13, r15	; 0x0d
    29da:	ec 86       	std	Y+12, r14	; 0x0c
    29dc:	49 81       	ldd	r20, Y+1	; 0x01
    29de:	5a 81       	ldd	r21, Y+2	; 0x02
    29e0:	24 17       	cp	r18, r20
    29e2:	35 07       	cpc	r19, r21
    29e4:	0c f4       	brge	.+2      	; 0x29e8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x11e>
    29e6:	32 c1       	rjmp	.+612    	; 0x2c4c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x382>
    29e8:	c9 01       	movw	r24, r18
    29ea:	01 96       	adiw	r24, 0x01	; 1
    29ec:	9a 87       	std	Y+10, r25	; 0x0a
    29ee:	89 87       	std	Y+9, r24	; 0x09
    29f0:	59 8b       	std	Y+17, r21	; 0x11
    29f2:	48 8b       	std	Y+16, r20	; 0x10
    29f4:	71 2c       	mov	r7, r1
    29f6:	61 2c       	mov	r6, r1
    29f8:	10 e0       	ldi	r17, 0x00	; 0
    29fa:	00 e0       	ldi	r16, 0x00	; 0
    29fc:	ff 86       	std	Y+15, r15	; 0x0f
    29fe:	ee 86       	std	Y+14, r14	; 0x0e
    2a00:	fb 84       	ldd	r15, Y+11	; 0x0b
    2a02:	0b c0       	rjmp	.+22     	; 0x2a1a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2a04:	88 89       	ldd	r24, Y+16	; 0x10
    2a06:	99 89       	ldd	r25, Y+17	; 0x11
    2a08:	01 96       	adiw	r24, 0x01	; 1
    2a0a:	99 8b       	std	Y+17, r25	; 0x11
    2a0c:	88 8b       	std	Y+16, r24	; 0x10
    2a0e:	29 85       	ldd	r18, Y+9	; 0x09
    2a10:	3a 85       	ldd	r19, Y+10	; 0x0a
    2a12:	82 17       	cp	r24, r18
    2a14:	93 07       	cpc	r25, r19
    2a16:	09 f4       	brne	.+2      	; 0x2a1a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x150>
    2a18:	72 c0       	rjmp	.+228    	; 0x2afe <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x234>
    2a1a:	c8 01       	movw	r24, r16
    2a1c:	6f 81       	ldd	r22, Y+7	; 0x07
    2a1e:	78 85       	ldd	r23, Y+8	; 0x08
    2a20:	0e 94 6f 21 	call	0x42de	; 0x42de <__divmodhi4>
    2a24:	9b 01       	movw	r18, r22
    2a26:	2a 0d       	add	r18, r10
    2a28:	3b 1d       	adc	r19, r11
    2a2a:	c3 01       	movw	r24, r6
    2a2c:	b2 01       	movw	r22, r4
    2a2e:	0e 94 6f 21 	call	0x42de	; 0x42de <__divmodhi4>
    2a32:	cb 01       	movw	r24, r22
    2a34:	8a 0d       	add	r24, r10
    2a36:	9b 1d       	adc	r25, r11
    2a38:	4d 81       	ldd	r20, Y+5	; 0x05
    2a3a:	5e 81       	ldd	r21, Y+6	; 0x06
    2a3c:	04 0f       	add	r16, r20
    2a3e:	15 1f       	adc	r17, r21
    2a40:	62 0c       	add	r6, r2
    2a42:	73 1c       	adc	r7, r3
    2a44:	82 17       	cp	r24, r18
    2a46:	93 07       	cpc	r25, r19
    2a48:	1c f0       	brlt	.+6      	; 0x2a50 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x186>
    2a4a:	58 2f       	mov	r21, r24
    2a4c:	c9 01       	movw	r24, r18
    2a4e:	25 2f       	mov	r18, r21
    2a50:	48 89       	ldd	r20, Y+16	; 0x10
    2a52:	59 89       	ldd	r21, Y+17	; 0x11
    2a54:	40 34       	cpi	r20, 0x40	; 64
    2a56:	51 05       	cpc	r21, r1
    2a58:	a8 f6       	brcc	.-86     	; 0x2a04 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2a5a:	41 e0       	ldi	r20, 0x01	; 1
    2a5c:	42 0f       	add	r20, r18
    2a5e:	48 1b       	sub	r20, r24
    2a60:	2f 2d       	mov	r18, r15
    2a62:	68 89       	ldd	r22, Y+16	; 0x10
    2a64:	79 89       	ldd	r23, Y+17	; 0x11
    2a66:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2a6a:	cc cf       	rjmp	.-104    	; 0x2a04 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x13a>
    2a6c:	92 2f       	mov	r25, r18
    2a6e:	83 2f       	mov	r24, r19
    2a70:	9a 01       	movw	r18, r20
    2a72:	fa 82       	std	Y+2, r15	; 0x02
    2a74:	e9 82       	std	Y+1, r14	; 0x01
    2a76:	e9 2e       	mov	r14, r25
    2a78:	f8 2e       	mov	r15, r24
    2a7a:	98 2d       	mov	r25, r8
    2a7c:	89 2d       	mov	r24, r9
    2a7e:	45 01       	movw	r8, r10
    2a80:	58 01       	movw	r10, r16
    2a82:	09 2f       	mov	r16, r25
    2a84:	18 2f       	mov	r17, r24
    2a86:	99 81       	ldd	r25, Y+1	; 0x01
    2a88:	8a 81       	ldd	r24, Y+2	; 0x02
    2a8a:	3a 83       	std	Y+2, r19	; 0x02
    2a8c:	29 83       	std	Y+1, r18	; 0x01
    2a8e:	29 2f       	mov	r18, r25
    2a90:	38 2f       	mov	r19, r24
    2a92:	9a 2d       	mov	r25, r10
    2a94:	8b 2d       	mov	r24, r11
    2a96:	54 01       	movw	r10, r8
    2a98:	89 2e       	mov	r8, r25
    2a9a:	98 2e       	mov	r9, r24
    2a9c:	49 81       	ldd	r20, Y+1	; 0x01
    2a9e:	5a 81       	ldd	r21, Y+2	; 0x02
    2aa0:	4e 15       	cp	r20, r14
    2aa2:	5f 05       	cpc	r21, r15
    2aa4:	09 f0       	breq	.+2      	; 0x2aa8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1de>
    2aa6:	7a cf       	rjmp	.-268    	; 0x299c <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0xd2>
    2aa8:	8a 14       	cp	r8, r10
    2aaa:	9b 04       	cpc	r9, r11
    2aac:	2c f4       	brge	.+10     	; 0x2ab8 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1ee>
    2aae:	9a 2d       	mov	r25, r10
    2ab0:	8b 2d       	mov	r24, r11
    2ab2:	54 01       	movw	r10, r8
    2ab4:	89 2e       	mov	r8, r25
    2ab6:	98 2e       	mov	r9, r24
    2ab8:	0a 15       	cp	r16, r10
    2aba:	1b 05       	cpc	r17, r11
    2abc:	0c f0       	brlt	.+2      	; 0x2ac0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x1f6>
    2abe:	75 c0       	rjmp	.+234    	; 0x2baa <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e0>
    2ac0:	89 81       	ldd	r24, Y+1	; 0x01
    2ac2:	9a 81       	ldd	r25, Y+2	; 0x02
    2ac4:	80 34       	cpi	r24, 0x40	; 64
    2ac6:	91 05       	cpc	r25, r1
    2ac8:	08 f4       	brcc	.+2      	; 0x2acc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2aca:	7a c0       	rjmp	.+244    	; 0x2bc0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2acc:	61 96       	adiw	r28, 0x11	; 17
    2ace:	0f b6       	in	r0, 0x3f	; 63
    2ad0:	f8 94       	cli
    2ad2:	de bf       	out	0x3e, r29	; 62
    2ad4:	0f be       	out	0x3f, r0	; 63
    2ad6:	cd bf       	out	0x3d, r28	; 61
    2ad8:	df 91       	pop	r29
    2ada:	cf 91       	pop	r28
    2adc:	1f 91       	pop	r17
    2ade:	0f 91       	pop	r16
    2ae0:	ff 90       	pop	r15
    2ae2:	ef 90       	pop	r14
    2ae4:	df 90       	pop	r13
    2ae6:	cf 90       	pop	r12
    2ae8:	bf 90       	pop	r11
    2aea:	af 90       	pop	r10
    2aec:	9f 90       	pop	r9
    2aee:	8f 90       	pop	r8
    2af0:	7f 90       	pop	r7
    2af2:	6f 90       	pop	r6
    2af4:	5f 90       	pop	r5
    2af6:	4f 90       	pop	r4
    2af8:	3f 90       	pop	r3
    2afa:	2f 90       	pop	r2
    2afc:	08 95       	ret
    2afe:	ee 84       	ldd	r14, Y+14	; 0x0e
    2b00:	ff 84       	ldd	r15, Y+15	; 0x0f
    2b02:	49 81       	ldd	r20, Y+1	; 0x01
    2b04:	5a 81       	ldd	r21, Y+2	; 0x02
    2b06:	84 1b       	sub	r24, r20
    2b08:	95 0b       	sbc	r25, r21
    2b0a:	82 9d       	mul	r24, r2
    2b0c:	30 01       	movw	r6, r0
    2b0e:	83 9d       	mul	r24, r3
    2b10:	70 0c       	add	r7, r0
    2b12:	92 9d       	mul	r25, r2
    2b14:	70 0c       	add	r7, r0
    2b16:	11 24       	eor	r1, r1
    2b18:	88 89       	ldd	r24, Y+16	; 0x10
    2b1a:	99 89       	ldd	r25, Y+17	; 0x11
    2b1c:	2c 85       	ldd	r18, Y+12	; 0x0c
    2b1e:	3d 85       	ldd	r19, Y+13	; 0x0d
    2b20:	82 1b       	sub	r24, r18
    2b22:	93 0b       	sbc	r25, r19
    2b24:	4b 81       	ldd	r20, Y+3	; 0x03
    2b26:	5c 81       	ldd	r21, Y+4	; 0x04
    2b28:	84 9f       	mul	r24, r20
    2b2a:	80 01       	movw	r16, r0
    2b2c:	85 9f       	mul	r24, r21
    2b2e:	10 0d       	add	r17, r0
    2b30:	94 9f       	mul	r25, r20
    2b32:	10 0d       	add	r17, r0
    2b34:	11 24       	eor	r1, r1
    2b36:	88 89       	ldd	r24, Y+16	; 0x10
    2b38:	99 89       	ldd	r25, Y+17	; 0x11
    2b3a:	e8 16       	cp	r14, r24
    2b3c:	f9 06       	cpc	r15, r25
    2b3e:	34 f2       	brlt	.-116    	; 0x2acc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2b40:	9f ef       	ldi	r25, 0xFF	; 255
    2b42:	e9 1a       	sub	r14, r25
    2b44:	f9 0a       	sbc	r15, r25
    2b46:	09 c0       	rjmp	.+18     	; 0x2b5a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2b48:	88 89       	ldd	r24, Y+16	; 0x10
    2b4a:	99 89       	ldd	r25, Y+17	; 0x11
    2b4c:	01 96       	adiw	r24, 0x01	; 1
    2b4e:	99 8b       	std	Y+17, r25	; 0x11
    2b50:	88 8b       	std	Y+16, r24	; 0x10
    2b52:	8e 15       	cp	r24, r14
    2b54:	9f 05       	cpc	r25, r15
    2b56:	09 f4       	brne	.+2      	; 0x2b5a <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x290>
    2b58:	b9 cf       	rjmp	.-142    	; 0x2acc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2b5a:	c8 01       	movw	r24, r16
    2b5c:	b6 01       	movw	r22, r12
    2b5e:	0e 94 6f 21 	call	0x42de	; 0x42de <__divmodhi4>
    2b62:	9b 01       	movw	r18, r22
    2b64:	28 0d       	add	r18, r8
    2b66:	39 1d       	adc	r19, r9
    2b68:	c3 01       	movw	r24, r6
    2b6a:	b2 01       	movw	r22, r4
    2b6c:	0e 94 6f 21 	call	0x42de	; 0x42de <__divmodhi4>
    2b70:	cb 01       	movw	r24, r22
    2b72:	8a 0d       	add	r24, r10
    2b74:	9b 1d       	adc	r25, r11
    2b76:	4b 81       	ldd	r20, Y+3	; 0x03
    2b78:	5c 81       	ldd	r21, Y+4	; 0x04
    2b7a:	04 0f       	add	r16, r20
    2b7c:	15 1f       	adc	r17, r21
    2b7e:	62 0c       	add	r6, r2
    2b80:	73 1c       	adc	r7, r3
    2b82:	82 17       	cp	r24, r18
    2b84:	93 07       	cpc	r25, r19
    2b86:	1c f0       	brlt	.+6      	; 0x2b8e <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2c4>
    2b88:	58 2f       	mov	r21, r24
    2b8a:	c9 01       	movw	r24, r18
    2b8c:	25 2f       	mov	r18, r21
    2b8e:	48 89       	ldd	r20, Y+16	; 0x10
    2b90:	59 89       	ldd	r21, Y+17	; 0x11
    2b92:	40 34       	cpi	r20, 0x40	; 64
    2b94:	51 05       	cpc	r21, r1
    2b96:	c0 f6       	brcc	.-80     	; 0x2b48 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2b98:	41 e0       	ldi	r20, 0x01	; 1
    2b9a:	42 0f       	add	r20, r18
    2b9c:	48 1b       	sub	r20, r24
    2b9e:	2b 85       	ldd	r18, Y+11	; 0x0b
    2ba0:	68 89       	ldd	r22, Y+16	; 0x10
    2ba2:	79 89       	ldd	r23, Y+17	; 0x11
    2ba4:	0e 94 e3 0d 	call	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2ba8:	cf cf       	rjmp	.-98     	; 0x2b48 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x27e>
    2baa:	80 16       	cp	r8, r16
    2bac:	91 06       	cpc	r9, r17
    2bae:	0c f4       	brge	.+2      	; 0x2bb2 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2e8>
    2bb0:	48 01       	movw	r8, r16
    2bb2:	85 01       	movw	r16, r10
    2bb4:	89 81       	ldd	r24, Y+1	; 0x01
    2bb6:	9a 81       	ldd	r25, Y+2	; 0x02
    2bb8:	80 34       	cpi	r24, 0x40	; 64
    2bba:	91 05       	cpc	r25, r1
    2bbc:	08 f0       	brcs	.+2      	; 0x2bc0 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x2f6>
    2bbe:	86 cf       	rjmp	.-244    	; 0x2acc <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x202>
    2bc0:	41 e0       	ldi	r20, 0x01	; 1
    2bc2:	48 0d       	add	r20, r8
    2bc4:	40 1b       	sub	r20, r16
    2bc6:	2b 85       	ldd	r18, Y+11	; 0x0b
    2bc8:	bc 01       	movw	r22, r24
    2bca:	c8 01       	movw	r24, r16
    2bcc:	61 96       	adiw	r28, 0x11	; 17
    2bce:	0f b6       	in	r0, 0x3f	; 63
    2bd0:	f8 94       	cli
    2bd2:	de bf       	out	0x3e, r29	; 62
    2bd4:	0f be       	out	0x3f, r0	; 63
    2bd6:	cd bf       	out	0x3d, r28	; 61
    2bd8:	df 91       	pop	r29
    2bda:	cf 91       	pop	r28
    2bdc:	1f 91       	pop	r17
    2bde:	0f 91       	pop	r16
    2be0:	ff 90       	pop	r15
    2be2:	ef 90       	pop	r14
    2be4:	df 90       	pop	r13
    2be6:	cf 90       	pop	r12
    2be8:	bf 90       	pop	r11
    2bea:	af 90       	pop	r10
    2bec:	9f 90       	pop	r9
    2bee:	8f 90       	pop	r8
    2bf0:	7f 90       	pop	r7
    2bf2:	6f 90       	pop	r6
    2bf4:	5f 90       	pop	r5
    2bf6:	4f 90       	pop	r4
    2bf8:	3f 90       	pop	r3
    2bfa:	2f 90       	pop	r2
    2bfc:	0c 94 e3 0d 	jmp	0x1bc6	; 0x1bc6 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    2c00:	a8 01       	movw	r20, r16
    2c02:	48 19       	sub	r20, r8
    2c04:	59 09       	sbc	r21, r9
    2c06:	5e 83       	std	Y+6, r21	; 0x06
    2c08:	4d 83       	std	Y+5, r20	; 0x05
    2c0a:	c7 01       	movw	r24, r14
    2c0c:	82 1b       	sub	r24, r18
    2c0e:	93 0b       	sbc	r25, r19
    2c10:	98 87       	std	Y+8, r25	; 0x08
    2c12:	8f 83       	std	Y+7, r24	; 0x07
    2c14:	15 01       	movw	r2, r10
    2c16:	28 18       	sub	r2, r8
    2c18:	39 08       	sbc	r3, r9
    2c1a:	49 80       	ldd	r4, Y+1	; 0x01
    2c1c:	5a 80       	ldd	r5, Y+2	; 0x02
    2c1e:	42 1a       	sub	r4, r18
    2c20:	53 0a       	sbc	r5, r19
    2c22:	a5 01       	movw	r20, r10
    2c24:	40 1b       	sub	r20, r16
    2c26:	51 0b       	sbc	r21, r17
    2c28:	5c 83       	std	Y+4, r21	; 0x04
    2c2a:	4b 83       	std	Y+3, r20	; 0x03
    2c2c:	c9 80       	ldd	r12, Y+1	; 0x01
    2c2e:	da 80       	ldd	r13, Y+2	; 0x02
    2c30:	ce 18       	sub	r12, r14
    2c32:	df 08       	sbc	r13, r15
    2c34:	fd 86       	std	Y+13, r15	; 0x0d
    2c36:	ec 86       	std	Y+12, r14	; 0x0c
    2c38:	e9 80       	ldd	r14, Y+1	; 0x01
    2c3a:	fa 80       	ldd	r15, Y+2	; 0x02
    2c3c:	3a 83       	std	Y+2, r19	; 0x02
    2c3e:	29 83       	std	Y+1, r18	; 0x01
    2c40:	54 01       	movw	r10, r8
    2c42:	48 01       	movw	r8, r16
    2c44:	8f ce       	rjmp	.-738    	; 0x2964 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2c46:	3d 87       	std	Y+13, r19	; 0x0d
    2c48:	2c 87       	std	Y+12, r18	; 0x0c
    2c4a:	8c ce       	rjmp	.-744    	; 0x2964 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x9a>
    2c4c:	89 81       	ldd	r24, Y+1	; 0x01
    2c4e:	9a 81       	ldd	r25, Y+2	; 0x02
    2c50:	99 8b       	std	Y+17, r25	; 0x11
    2c52:	88 8b       	std	Y+16, r24	; 0x10
    2c54:	71 2c       	mov	r7, r1
    2c56:	61 2c       	mov	r6, r1
    2c58:	5f cf       	rjmp	.-322    	; 0x2b18 <Arduboy2Base::fillTriangle(int, int, int, int, int, int, unsigned char)+0x24e>

00002c5a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2c5a:	2f 92       	push	r2
    2c5c:	3f 92       	push	r3
    2c5e:	4f 92       	push	r4
    2c60:	5f 92       	push	r5
    2c62:	6f 92       	push	r6
    2c64:	7f 92       	push	r7
    2c66:	8f 92       	push	r8
    2c68:	9f 92       	push	r9
    2c6a:	af 92       	push	r10
    2c6c:	bf 92       	push	r11
    2c6e:	cf 92       	push	r12
    2c70:	df 92       	push	r13
    2c72:	ef 92       	push	r14
    2c74:	ff 92       	push	r15
    2c76:	0f 93       	push	r16
    2c78:	1f 93       	push	r17
    2c7a:	cf 93       	push	r28
    2c7c:	df 93       	push	r29
    2c7e:	9e 2c       	mov	r9, r14
    2c80:	30 e0       	ldi	r19, 0x00	; 0
    2c82:	f9 01       	movw	r30, r18
    2c84:	e8 0f       	add	r30, r24
    2c86:	f9 1f       	adc	r31, r25
    2c88:	1e 16       	cp	r1, r30
    2c8a:	1f 06       	cpc	r1, r31
    2c8c:	0c f0       	brlt	.+2      	; 0x2c90 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x36>
    2c8e:	c0 c0       	rjmp	.+384    	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2c90:	80 38       	cpi	r24, 0x80	; 128
    2c92:	91 05       	cpc	r25, r1
    2c94:	0c f0       	brlt	.+2      	; 0x2c98 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e>
    2c96:	bc c0       	rjmp	.+376    	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2c98:	fb 01       	movw	r30, r22
    2c9a:	e0 0f       	add	r30, r16
    2c9c:	f1 1d       	adc	r31, r1
    2c9e:	1e 16       	cp	r1, r30
    2ca0:	1f 06       	cpc	r1, r31
    2ca2:	0c f0       	brlt	.+2      	; 0x2ca6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4c>
    2ca4:	b5 c0       	rjmp	.+362    	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2ca6:	60 34       	cpi	r22, 0x40	; 64
    2ca8:	71 05       	cpc	r23, r1
    2caa:	0c f0       	brlt	.+2      	; 0x2cae <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x54>
    2cac:	b1 c0       	rjmp	.+354    	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2cae:	7b 01       	movw	r14, r22
    2cb0:	77 ff       	sbrs	r23, 7
    2cb2:	04 c0       	rjmp	.+8      	; 0x2cbc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x62>
    2cb4:	ee 24       	eor	r14, r14
    2cb6:	ff 24       	eor	r15, r15
    2cb8:	e6 1a       	sub	r14, r22
    2cba:	f7 0a       	sbc	r15, r23
    2cbc:	e7 e0       	ldi	r30, 0x07	; 7
    2cbe:	ee 22       	and	r14, r30
    2cc0:	ff 24       	eor	r15, r15
    2cc2:	db 01       	movw	r26, r22
    2cc4:	77 fd       	sbrc	r23, 7
    2cc6:	17 96       	adiw	r26, 0x07	; 7
    2cc8:	b5 95       	asr	r27
    2cca:	a7 95       	ror	r26
    2ccc:	b5 95       	asr	r27
    2cce:	a7 95       	ror	r26
    2cd0:	b5 95       	asr	r27
    2cd2:	a7 95       	ror	r26
    2cd4:	77 ff       	sbrs	r23, 7
    2cd6:	07 c0       	rjmp	.+14     	; 0x2ce6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x8c>
    2cd8:	11 97       	sbiw	r26, 0x01	; 1
    2cda:	68 e0       	ldi	r22, 0x08	; 8
    2cdc:	70 e0       	ldi	r23, 0x00	; 0
    2cde:	fb 01       	movw	r30, r22
    2ce0:	ee 19       	sub	r30, r14
    2ce2:	ff 09       	sbc	r31, r15
    2ce4:	7f 01       	movw	r14, r30
    2ce6:	60 2e       	mov	r6, r16
    2ce8:	66 94       	lsr	r6
    2cea:	66 94       	lsr	r6
    2cec:	66 94       	lsr	r6
    2cee:	71 2c       	mov	r7, r1
    2cf0:	07 70       	andi	r16, 0x07	; 7
    2cf2:	09 f4       	brne	.+2      	; 0x2cf6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9c>
    2cf4:	ce c0       	rjmp	.+412    	; 0x2e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    2cf6:	ff ef       	ldi	r31, 0xFF	; 255
    2cf8:	6f 1a       	sub	r6, r31
    2cfa:	7f 0a       	sbc	r7, r31
    2cfc:	8d 01       	movw	r16, r26
    2cfe:	0f 5f       	subi	r16, 0xFF	; 255
    2d00:	1f 4f       	sbci	r17, 0xFF	; 255
    2d02:	16 95       	lsr	r17
    2d04:	10 2f       	mov	r17, r16
    2d06:	00 27       	eor	r16, r16
    2d08:	17 95       	ror	r17
    2d0a:	07 95       	ror	r16
    2d0c:	08 0f       	add	r16, r24
    2d0e:	19 1f       	adc	r17, r25
    2d10:	06 5c       	subi	r16, 0xC6	; 198
    2d12:	1e 4f       	sbci	r17, 0xFE	; 254
    2d14:	ba 01       	movw	r22, r20
    2d16:	ad 01       	movw	r20, r26
    2d18:	41 50       	subi	r20, 0x01	; 1
    2d1a:	51 09       	sbc	r21, r1
    2d1c:	64 0e       	add	r6, r20
    2d1e:	75 1e       	adc	r7, r21
    2d20:	40 e8       	ldi	r20, 0x80	; 128
    2d22:	50 e0       	ldi	r21, 0x00	; 0
    2d24:	5a 01       	movw	r10, r20
    2d26:	a8 1a       	sub	r10, r24
    2d28:	b9 0a       	sbc	r11, r25
    2d2a:	48 e0       	ldi	r20, 0x08	; 8
    2d2c:	50 e0       	ldi	r21, 0x00	; 0
    2d2e:	2a 01       	movw	r4, r20
    2d30:	4e 18       	sub	r4, r14
    2d32:	5f 08       	sbc	r5, r15
    2d34:	af 3f       	cpi	r26, 0xFF	; 255
    2d36:	4f ef       	ldi	r20, 0xFF	; 255
    2d38:	b4 07       	cpc	r27, r20
    2d3a:	0c f4       	brge	.+2      	; 0x2d3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe4>
    2d3c:	5d c0       	rjmp	.+186    	; 0x2df8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2d3e:	21 15       	cp	r18, r1
    2d40:	31 05       	cpc	r19, r1
    2d42:	09 f4       	brne	.+2      	; 0x2d46 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xec>
    2d44:	59 c0       	rjmp	.+178    	; 0x2df8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2d46:	e8 01       	movw	r28, r16
    2d48:	c0 58       	subi	r28, 0x80	; 128
    2d4a:	d1 09       	sbc	r29, r1
    2d4c:	50 e0       	ldi	r21, 0x00	; 0
    2d4e:	40 e0       	ldi	r20, 0x00	; 0
    2d50:	26 c0       	rjmp	.+76     	; 0x2d9e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x144>
    2d52:	88 80       	ld	r8, Y
    2d54:	1a 01       	movw	r2, r20
    2d56:	26 0e       	add	r2, r22
    2d58:	37 1e       	adc	r3, r23
    2d5a:	f1 e0       	ldi	r31, 0x01	; 1
    2d5c:	9f 16       	cp	r9, r31
    2d5e:	09 f4       	brne	.+2      	; 0x2d62 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x108>
    2d60:	6a c0       	rjmp	.+212    	; 0x2e36 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1dc>
    2d62:	f1 01       	movw	r30, r2
    2d64:	91 10       	cpse	r9, r1
    2d66:	71 c0       	rjmp	.+226    	; 0x2e4a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f0>
    2d68:	c4 90       	lpm	r12, Z
    2d6a:	d1 2c       	mov	r13, r1
    2d6c:	0e 2c       	mov	r0, r14
    2d6e:	02 c0       	rjmp	.+4      	; 0x2d74 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x11a>
    2d70:	cc 0c       	add	r12, r12
    2d72:	dd 1c       	adc	r13, r13
    2d74:	0a 94       	dec	r0
    2d76:	e2 f7       	brpl	.-8      	; 0x2d70 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x116>
    2d78:	c0 94       	com	r12
    2d7a:	d0 94       	com	r13
    2d7c:	c8 20       	and	r12, r8
    2d7e:	c8 82       	st	Y, r12
    2d80:	e1 14       	cp	r14, r1
    2d82:	f1 04       	cpc	r15, r1
    2d84:	19 f0       	breq	.+6      	; 0x2d8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2d86:	a7 30       	cpi	r26, 0x07	; 7
    2d88:	b1 05       	cpc	r27, r1
    2d8a:	b9 f4       	brne	.+46     	; 0x2dba <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x160>
    2d8c:	4f 5f       	subi	r20, 0xFF	; 255
    2d8e:	5f 4f       	sbci	r21, 0xFF	; 255
    2d90:	24 17       	cp	r18, r20
    2d92:	35 07       	cpc	r19, r21
    2d94:	89 f1       	breq	.+98     	; 0x2df8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2d96:	21 96       	adiw	r28, 0x01	; 1
    2d98:	4a 15       	cp	r20, r10
    2d9a:	5b 05       	cpc	r21, r11
    2d9c:	69 f1       	breq	.+90     	; 0x2df8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    2d9e:	fa 01       	movw	r30, r20
    2da0:	e8 0f       	add	r30, r24
    2da2:	f9 1f       	adc	r31, r25
    2da4:	f7 fd       	sbrc	r31, 7
    2da6:	f2 cf       	rjmp	.-28     	; 0x2d8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2da8:	af 3f       	cpi	r26, 0xFF	; 255
    2daa:	ba 07       	cpc	r27, r26
    2dac:	91 f6       	brne	.-92     	; 0x2d52 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xf8>
    2dae:	e1 14       	cp	r14, r1
    2db0:	f1 04       	cpc	r15, r1
    2db2:	61 f3       	breq	.-40     	; 0x2d8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2db4:	1a 01       	movw	r2, r20
    2db6:	26 0e       	add	r2, r22
    2db8:	37 1e       	adc	r3, r23
    2dba:	68 01       	movw	r12, r16
    2dbc:	c4 0e       	add	r12, r20
    2dbe:	d5 1e       	adc	r13, r21
    2dc0:	f6 01       	movw	r30, r12
    2dc2:	80 80       	ld	r8, Z
    2dc4:	f1 e0       	ldi	r31, 0x01	; 1
    2dc6:	9f 16       	cp	r9, r31
    2dc8:	09 f4       	brne	.+2      	; 0x2dcc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x172>
    2dca:	48 c0       	rjmp	.+144    	; 0x2e5c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x202>
    2dcc:	f1 01       	movw	r30, r2
    2dce:	91 10       	cpse	r9, r1
    2dd0:	53 c0       	rjmp	.+166    	; 0x2e78 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    2dd2:	24 90       	lpm	r2, Z
    2dd4:	e2 2d       	mov	r30, r2
    2dd6:	f0 e0       	ldi	r31, 0x00	; 0
    2dd8:	04 2c       	mov	r0, r4
    2dda:	02 c0       	rjmp	.+4      	; 0x2de0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x186>
    2ddc:	f5 95       	asr	r31
    2dde:	e7 95       	ror	r30
    2de0:	0a 94       	dec	r0
    2de2:	e2 f7       	brpl	.-8      	; 0x2ddc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x182>
    2de4:	e0 95       	com	r30
    2de6:	f0 95       	com	r31
    2de8:	8e 22       	and	r8, r30
    2dea:	f6 01       	movw	r30, r12
    2dec:	80 82       	st	Z, r8
    2dee:	4f 5f       	subi	r20, 0xFF	; 255
    2df0:	5f 4f       	sbci	r21, 0xFF	; 255
    2df2:	24 17       	cp	r18, r20
    2df4:	35 07       	cpc	r19, r21
    2df6:	79 f6       	brne	.-98     	; 0x2d96 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13c>
    2df8:	a6 15       	cp	r26, r6
    2dfa:	b7 05       	cpc	r27, r7
    2dfc:	49 f0       	breq	.+18     	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2dfe:	11 96       	adiw	r26, 0x01	; 1
    2e00:	00 58       	subi	r16, 0x80	; 128
    2e02:	1f 4f       	sbci	r17, 0xFF	; 255
    2e04:	62 0f       	add	r22, r18
    2e06:	73 1f       	adc	r23, r19
    2e08:	a8 30       	cpi	r26, 0x08	; 8
    2e0a:	b1 05       	cpc	r27, r1
    2e0c:	09 f0       	breq	.+2      	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    2e0e:	92 cf       	rjmp	.-220    	; 0x2d34 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xda>
    2e10:	df 91       	pop	r29
    2e12:	cf 91       	pop	r28
    2e14:	1f 91       	pop	r17
    2e16:	0f 91       	pop	r16
    2e18:	ff 90       	pop	r15
    2e1a:	ef 90       	pop	r14
    2e1c:	df 90       	pop	r13
    2e1e:	cf 90       	pop	r12
    2e20:	bf 90       	pop	r11
    2e22:	af 90       	pop	r10
    2e24:	9f 90       	pop	r9
    2e26:	8f 90       	pop	r8
    2e28:	7f 90       	pop	r7
    2e2a:	6f 90       	pop	r6
    2e2c:	5f 90       	pop	r5
    2e2e:	4f 90       	pop	r4
    2e30:	3f 90       	pop	r3
    2e32:	2f 90       	pop	r2
    2e34:	08 95       	ret
    2e36:	f1 01       	movw	r30, r2
    2e38:	c4 90       	lpm	r12, Z
    2e3a:	0e 2c       	mov	r0, r14
    2e3c:	01 c0       	rjmp	.+2      	; 0x2e40 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e6>
    2e3e:	cc 0c       	add	r12, r12
    2e40:	0a 94       	dec	r0
    2e42:	ea f7       	brpl	.-6      	; 0x2e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e4>
    2e44:	c8 28       	or	r12, r8
    2e46:	c8 82       	st	Y, r12
    2e48:	9b cf       	rjmp	.-202    	; 0x2d80 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2e4a:	c4 90       	lpm	r12, Z
    2e4c:	0e 2c       	mov	r0, r14
    2e4e:	01 c0       	rjmp	.+2      	; 0x2e52 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f8>
    2e50:	cc 0c       	add	r12, r12
    2e52:	0a 94       	dec	r0
    2e54:	ea f7       	brpl	.-6      	; 0x2e50 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    2e56:	c8 24       	eor	r12, r8
    2e58:	c8 82       	st	Y, r12
    2e5a:	92 cf       	rjmp	.-220    	; 0x2d80 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2e5c:	f1 01       	movw	r30, r2
    2e5e:	24 90       	lpm	r2, Z
    2e60:	e2 2d       	mov	r30, r2
    2e62:	f0 e0       	ldi	r31, 0x00	; 0
    2e64:	04 2c       	mov	r0, r4
    2e66:	02 c0       	rjmp	.+4      	; 0x2e6c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x212>
    2e68:	f5 95       	asr	r31
    2e6a:	e7 95       	ror	r30
    2e6c:	0a 94       	dec	r0
    2e6e:	e2 f7       	brpl	.-8      	; 0x2e68 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20e>
    2e70:	8e 2a       	or	r8, r30
    2e72:	f6 01       	movw	r30, r12
    2e74:	80 82       	st	Z, r8
    2e76:	8a cf       	rjmp	.-236    	; 0x2d8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2e78:	24 90       	lpm	r2, Z
    2e7a:	e2 2d       	mov	r30, r2
    2e7c:	f0 e0       	ldi	r31, 0x00	; 0
    2e7e:	04 2c       	mov	r0, r4
    2e80:	02 c0       	rjmp	.+4      	; 0x2e86 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22c>
    2e82:	f5 95       	asr	r31
    2e84:	e7 95       	ror	r30
    2e86:	0a 94       	dec	r0
    2e88:	e2 f7       	brpl	.-8      	; 0x2e82 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x228>
    2e8a:	8e 26       	eor	r8, r30
    2e8c:	f6 01       	movw	r30, r12
    2e8e:	80 82       	st	Z, r8
    2e90:	7d cf       	rjmp	.-262    	; 0x2d8c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2e92:	61 14       	cp	r6, r1
    2e94:	71 04       	cpc	r7, r1
    2e96:	09 f0       	breq	.+2      	; 0x2e9a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x240>
    2e98:	31 cf       	rjmp	.-414    	; 0x2cfc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa2>
    2e9a:	ba cf       	rjmp	.-140    	; 0x2e10 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>

00002e9c <Arduboy2Base::display()>:
    2e9c:	60 e0       	ldi	r22, 0x00	; 0
    2e9e:	8a e3       	ldi	r24, 0x3A	; 58
    2ea0:	91 e0       	ldi	r25, 0x01	; 1
    2ea2:	0c 94 62 19 	jmp	0x32c4	; 0x32c4 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00002ea6 <Arduboy2Base::display(bool)>:
    2ea6:	68 2f       	mov	r22, r24
    2ea8:	8a e3       	ldi	r24, 0x3A	; 58
    2eaa:	91 e0       	ldi	r25, 0x01	; 1
    2eac:	0c 94 62 19 	jmp	0x32c4	; 0x32c4 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00002eb0 <Arduboy2Base::getBuffer()>:
    2eb0:	8a e3       	ldi	r24, 0x3A	; 58
    2eb2:	91 e0       	ldi	r25, 0x01	; 1
    2eb4:	08 95       	ret

00002eb6 <Arduboy2Base::pressed(unsigned char)>:
    2eb6:	cf 93       	push	r28
    2eb8:	c8 2f       	mov	r28, r24
    2eba:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
    2ebe:	98 2f       	mov	r25, r24
    2ec0:	9c 23       	and	r25, r28
    2ec2:	81 e0       	ldi	r24, 0x01	; 1
    2ec4:	9c 13       	cpse	r25, r28
    2ec6:	80 e0       	ldi	r24, 0x00	; 0
    2ec8:	cf 91       	pop	r28
    2eca:	08 95       	ret

00002ecc <Arduboy2Base::anyPressed(unsigned char)>:
    2ecc:	cf 93       	push	r28
    2ece:	c8 2f       	mov	r28, r24
    2ed0:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
    2ed4:	c8 23       	and	r28, r24
    2ed6:	81 e0       	ldi	r24, 0x01	; 1
    2ed8:	09 f4       	brne	.+2      	; 0x2edc <Arduboy2Base::anyPressed(unsigned char)+0x10>
    2eda:	80 e0       	ldi	r24, 0x00	; 0
    2edc:	cf 91       	pop	r28
    2ede:	08 95       	ret

00002ee0 <Arduboy2Base::notPressed(unsigned char)>:
    2ee0:	cf 93       	push	r28
    2ee2:	c8 2f       	mov	r28, r24
    2ee4:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
    2ee8:	c8 23       	and	r28, r24
    2eea:	81 e0       	ldi	r24, 0x01	; 1
    2eec:	09 f0       	breq	.+2      	; 0x2ef0 <Arduboy2Base::notPressed(unsigned char)+0x10>
    2eee:	80 e0       	ldi	r24, 0x00	; 0
    2ef0:	cf 91       	pop	r28
    2ef2:	08 95       	ret

00002ef4 <Arduboy2Base::pollButtons()>:
    2ef4:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2ef8:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <Arduboy2Base::previousButtonState>
    2efc:	0e 94 70 19 	call	0x32e0	; 0x32e0 <Arduboy2Core::buttonsState()>
    2f00:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <Arduboy2Base::currentButtonState>
    2f04:	08 95       	ret

00002f06 <Arduboy2Base::justPressed(unsigned char)>:
    2f06:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    2f0a:	98 23       	and	r25, r24
    2f0c:	31 f4       	brne	.+12     	; 0x2f1a <Arduboy2Base::justPressed(unsigned char)+0x14>
    2f0e:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2f12:	98 23       	and	r25, r24
    2f14:	81 e0       	ldi	r24, 0x01	; 1
    2f16:	09 f0       	breq	.+2      	; 0x2f1a <Arduboy2Base::justPressed(unsigned char)+0x14>
    2f18:	08 95       	ret
    2f1a:	80 e0       	ldi	r24, 0x00	; 0
    2f1c:	08 95       	ret

00002f1e <Arduboy2Base::justReleased(unsigned char)>:
    2f1e:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    2f22:	98 23       	and	r25, r24
    2f24:	31 f0       	breq	.+12     	; 0x2f32 <Arduboy2Base::justReleased(unsigned char)+0x14>
    2f26:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    2f2a:	98 23       	and	r25, r24
    2f2c:	81 e0       	ldi	r24, 0x01	; 1
    2f2e:	09 f4       	brne	.+2      	; 0x2f32 <Arduboy2Base::justReleased(unsigned char)+0x14>
    2f30:	08 95       	ret
    2f32:	80 e0       	ldi	r24, 0x00	; 0
    2f34:	08 95       	ret

00002f36 <Arduboy2Base::collide(Rect, Rect)>:
    2f36:	ef 92       	push	r14
    2f38:	ff 92       	push	r15
    2f3a:	0f 93       	push	r16
    2f3c:	1f 93       	push	r17
    2f3e:	cf 93       	push	r28
    2f40:	df 93       	push	r29
    2f42:	cd b7       	in	r28, 0x3d	; 61
    2f44:	de b7       	in	r29, 0x3e	; 62
    2f46:	2c 97       	sbiw	r28, 0x0c	; 12
    2f48:	0f b6       	in	r0, 0x3f	; 63
    2f4a:	f8 94       	cli
    2f4c:	de bf       	out	0x3e, r29	; 62
    2f4e:	0f be       	out	0x3f, r0	; 63
    2f50:	cd bf       	out	0x3d, r28	; 61
    2f52:	49 83       	std	Y+1, r20	; 0x01
    2f54:	5a 83       	std	Y+2, r21	; 0x02
    2f56:	6b 83       	std	Y+3, r22	; 0x03
    2f58:	7c 83       	std	Y+4, r23	; 0x04
    2f5a:	9e 83       	std	Y+6, r25	; 0x06
    2f5c:	ef 82       	std	Y+7, r14	; 0x07
    2f5e:	f8 86       	std	Y+8, r15	; 0x08
    2f60:	09 87       	std	Y+9, r16	; 0x09
    2f62:	1a 87       	std	Y+10, r17	; 0x0a
    2f64:	2b 87       	std	Y+11, r18	; 0x0b
    2f66:	3c 87       	std	Y+12, r19	; 0x0c
    2f68:	29 81       	ldd	r18, Y+1	; 0x01
    2f6a:	3a 81       	ldd	r19, Y+2	; 0x02
    2f6c:	4f 81       	ldd	r20, Y+7	; 0x07
    2f6e:	58 85       	ldd	r21, Y+8	; 0x08
    2f70:	82 0f       	add	r24, r18
    2f72:	93 2f       	mov	r25, r19
    2f74:	91 1d       	adc	r25, r1
    2f76:	48 17       	cp	r20, r24
    2f78:	59 07       	cpc	r21, r25
    2f7a:	34 f4       	brge	.+12     	; 0x2f88 <Arduboy2Base::collide(Rect, Rect)+0x52>
    2f7c:	8b 85       	ldd	r24, Y+11	; 0x0b
    2f7e:	48 0f       	add	r20, r24
    2f80:	51 1d       	adc	r21, r1
    2f82:	24 17       	cp	r18, r20
    2f84:	35 07       	cpc	r19, r21
    2f86:	74 f0       	brlt	.+28     	; 0x2fa4 <Arduboy2Base::collide(Rect, Rect)+0x6e>
    2f88:	80 e0       	ldi	r24, 0x00	; 0
    2f8a:	2c 96       	adiw	r28, 0x0c	; 12
    2f8c:	0f b6       	in	r0, 0x3f	; 63
    2f8e:	f8 94       	cli
    2f90:	de bf       	out	0x3e, r29	; 62
    2f92:	0f be       	out	0x3f, r0	; 63
    2f94:	cd bf       	out	0x3d, r28	; 61
    2f96:	df 91       	pop	r29
    2f98:	cf 91       	pop	r28
    2f9a:	1f 91       	pop	r17
    2f9c:	0f 91       	pop	r16
    2f9e:	ff 90       	pop	r15
    2fa0:	ef 90       	pop	r14
    2fa2:	08 95       	ret
    2fa4:	2b 81       	ldd	r18, Y+3	; 0x03
    2fa6:	3c 81       	ldd	r19, Y+4	; 0x04
    2fa8:	49 85       	ldd	r20, Y+9	; 0x09
    2faa:	5a 85       	ldd	r21, Y+10	; 0x0a
    2fac:	8e 81       	ldd	r24, Y+6	; 0x06
    2fae:	82 0f       	add	r24, r18
    2fb0:	93 2f       	mov	r25, r19
    2fb2:	91 1d       	adc	r25, r1
    2fb4:	48 17       	cp	r20, r24
    2fb6:	59 07       	cpc	r21, r25
    2fb8:	3c f7       	brge	.-50     	; 0x2f88 <Arduboy2Base::collide(Rect, Rect)+0x52>
    2fba:	8c 85       	ldd	r24, Y+12	; 0x0c
    2fbc:	48 0f       	add	r20, r24
    2fbe:	51 1d       	adc	r21, r1
    2fc0:	81 e0       	ldi	r24, 0x01	; 1
    2fc2:	24 17       	cp	r18, r20
    2fc4:	35 07       	cpc	r19, r21
    2fc6:	0c f3       	brlt	.-62     	; 0x2f8a <Arduboy2Base::collide(Rect, Rect)+0x54>
    2fc8:	df cf       	rjmp	.-66     	; 0x2f88 <Arduboy2Base::collide(Rect, Rect)+0x52>

00002fca <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    2fca:	2f 92       	push	r2
    2fcc:	3f 92       	push	r3
    2fce:	4f 92       	push	r4
    2fd0:	5f 92       	push	r5
    2fd2:	6f 92       	push	r6
    2fd4:	7f 92       	push	r7
    2fd6:	8f 92       	push	r8
    2fd8:	9f 92       	push	r9
    2fda:	af 92       	push	r10
    2fdc:	bf 92       	push	r11
    2fde:	cf 92       	push	r12
    2fe0:	df 92       	push	r13
    2fe2:	ef 92       	push	r14
    2fe4:	ff 92       	push	r15
    2fe6:	0f 93       	push	r16
    2fe8:	1f 93       	push	r17
    2fea:	cf 93       	push	r28
    2fec:	df 93       	push	r29
    2fee:	cd b7       	in	r28, 0x3d	; 61
    2ff0:	de b7       	in	r29, 0x3e	; 62
    2ff2:	2d 97       	sbiw	r28, 0x0d	; 13
    2ff4:	0f b6       	in	r0, 0x3f	; 63
    2ff6:	f8 94       	cli
    2ff8:	de bf       	out	0x3e, r29	; 62
    2ffa:	0f be       	out	0x3f, r0	; 63
    2ffc:	cd bf       	out	0x3d, r28	; 61
    2ffe:	79 87       	std	Y+9, r23	; 0x09
    3000:	68 87       	std	Y+8, r22	; 0x08
    3002:	2c 87       	std	Y+12, r18	; 0x0c
    3004:	09 83       	std	Y+1, r16	; 0x01
    3006:	25 e0       	ldi	r18, 0x05	; 5
    3008:	42 9f       	mul	r20, r18
    300a:	a0 01       	movw	r20, r0
    300c:	11 24       	eor	r1, r1
    300e:	fa 01       	movw	r30, r20
    3010:	e2 57       	subi	r30, 0x72	; 114
    3012:	fe 4f       	sbci	r31, 0xFE	; 254
    3014:	fd 83       	std	Y+5, r31	; 0x05
    3016:	ec 83       	std	Y+4, r30	; 0x04
    3018:	6e 2c       	mov	r6, r14
    301a:	71 2c       	mov	r7, r1
    301c:	1c 01       	movw	r2, r24
    301e:	8f ef       	ldi	r24, 0xFF	; 255
    3020:	8e 0d       	add	r24, r14
    3022:	28 2f       	mov	r18, r24
    3024:	30 e0       	ldi	r19, 0x00	; 0
    3026:	3f 83       	std	Y+7, r19	; 0x07
    3028:	2e 83       	std	Y+6, r18	; 0x06
    302a:	41 01       	movw	r8, r2
    302c:	3f ef       	ldi	r19, 0xFF	; 255
    302e:	83 1a       	sub	r8, r19
    3030:	93 0a       	sbc	r9, r19
    3032:	8e 81       	ldd	r24, Y+6	; 0x06
    3034:	9f 81       	ldd	r25, Y+7	; 0x07
    3036:	88 0e       	add	r8, r24
    3038:	99 1e       	adc	r9, r25
    303a:	1b 82       	std	Y+3, r1	; 0x03
    303c:	fb 01       	movw	r30, r22
    303e:	31 96       	adiw	r30, 0x01	; 1
    3040:	fb 87       	std	Y+11, r31	; 0x0b
    3042:	ea 87       	std	Y+10, r30	; 0x0a
    3044:	ea 82       	std	Y+2, r14	; 0x02
    3046:	ec 84       	ldd	r14, Y+12	; 0x0c
    3048:	fb 81       	ldd	r31, Y+3	; 0x03
    304a:	f1 2c       	mov	r15, r1
    304c:	f5 30       	cpi	r31, 0x05	; 5
    304e:	41 f0       	breq	.+16     	; 0x3060 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x96>
    3050:	8c 81       	ldd	r24, Y+4	; 0x04
    3052:	9d 81       	ldd	r25, Y+5	; 0x05
    3054:	01 96       	adiw	r24, 0x01	; 1
    3056:	ec 81       	ldd	r30, Y+4	; 0x04
    3058:	fd 81       	ldd	r31, Y+5	; 0x05
    305a:	f4 90       	lpm	r15, Z
    305c:	9d 83       	std	Y+5, r25	; 0x05
    305e:	8c 83       	std	Y+4, r24	; 0x04
    3060:	c8 84       	ldd	r12, Y+8	; 0x08
    3062:	d9 84       	ldd	r13, Y+9	; 0x09
    3064:	aa 84       	ldd	r10, Y+10	; 0x0a
    3066:	bb 84       	ldd	r11, Y+11	; 0x0b
    3068:	2e 81       	ldd	r18, Y+6	; 0x06
    306a:	3f 81       	ldd	r19, Y+7	; 0x07
    306c:	a2 0e       	add	r10, r18
    306e:	b3 1e       	adc	r11, r19
    3070:	88 e0       	ldi	r24, 0x08	; 8
    3072:	58 2e       	mov	r5, r24
    3074:	8f 2d       	mov	r24, r15
    3076:	81 70       	andi	r24, 0x01	; 1
    3078:	f0 fc       	sbrc	r15, 0
    307a:	03 c0       	rjmp	.+6      	; 0x3082 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xb8>
    307c:	39 81       	ldd	r19, Y+1	; 0x01
    307e:	3e 15       	cp	r19, r14
    3080:	f9 f0       	breq	.+62     	; 0x30c0 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    3082:	9a 81       	ldd	r25, Y+2	; 0x02
    3084:	99 23       	and	r25, r25
    3086:	e1 f0       	breq	.+56     	; 0x30c0 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    3088:	49 80       	ldd	r4, Y+1	; 0x01
    308a:	81 11       	cpse	r24, r1
    308c:	4e 2c       	mov	r4, r14
    308e:	81 01       	movw	r16, r2
    3090:	dd 86       	std	Y+13, r13	; 0x0d
    3092:	cc 86       	std	Y+12, r12	; 0x0c
    3094:	00 38       	cpi	r16, 0x80	; 128
    3096:	11 05       	cpc	r17, r1
    3098:	28 f4       	brcc	.+10     	; 0x30a4 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>
    309a:	ec 85       	ldd	r30, Y+12	; 0x0c
    309c:	fd 85       	ldd	r31, Y+13	; 0x0d
    309e:	e0 34       	cpi	r30, 0x40	; 64
    30a0:	f1 05       	cpc	r31, r1
    30a2:	c8 f1       	brcs	.+114    	; 0x3116 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x14c>
    30a4:	2c 85       	ldd	r18, Y+12	; 0x0c
    30a6:	3d 85       	ldd	r19, Y+13	; 0x0d
    30a8:	2f 5f       	subi	r18, 0xFF	; 255
    30aa:	3f 4f       	sbci	r19, 0xFF	; 255
    30ac:	3d 87       	std	Y+13, r19	; 0x0d
    30ae:	2c 87       	std	Y+12, r18	; 0x0c
    30b0:	2a 15       	cp	r18, r10
    30b2:	3b 05       	cpc	r19, r11
    30b4:	79 f7       	brne	.-34     	; 0x3094 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xca>
    30b6:	0f 5f       	subi	r16, 0xFF	; 255
    30b8:	1f 4f       	sbci	r17, 0xFF	; 255
    30ba:	80 16       	cp	r8, r16
    30bc:	91 06       	cpc	r9, r17
    30be:	41 f7       	brne	.-48     	; 0x3090 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xc6>
    30c0:	f6 94       	lsr	r15
    30c2:	5a 94       	dec	r5
    30c4:	a6 0c       	add	r10, r6
    30c6:	b7 1c       	adc	r11, r7
    30c8:	c6 0c       	add	r12, r6
    30ca:	d7 1c       	adc	r13, r7
    30cc:	51 10       	cpse	r5, r1
    30ce:	d2 cf       	rjmp	.-92     	; 0x3074 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xaa>
    30d0:	3b 81       	ldd	r19, Y+3	; 0x03
    30d2:	3f 5f       	subi	r19, 0xFF	; 255
    30d4:	3b 83       	std	Y+3, r19	; 0x03
    30d6:	86 0c       	add	r8, r6
    30d8:	97 1c       	adc	r9, r7
    30da:	26 0c       	add	r2, r6
    30dc:	37 1c       	adc	r3, r7
    30de:	36 30       	cpi	r19, 0x06	; 6
    30e0:	09 f0       	breq	.+2      	; 0x30e4 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x11a>
    30e2:	b2 cf       	rjmp	.-156    	; 0x3048 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x7e>
    30e4:	2d 96       	adiw	r28, 0x0d	; 13
    30e6:	0f b6       	in	r0, 0x3f	; 63
    30e8:	f8 94       	cli
    30ea:	de bf       	out	0x3e, r29	; 62
    30ec:	0f be       	out	0x3f, r0	; 63
    30ee:	cd bf       	out	0x3d, r28	; 61
    30f0:	df 91       	pop	r29
    30f2:	cf 91       	pop	r28
    30f4:	1f 91       	pop	r17
    30f6:	0f 91       	pop	r16
    30f8:	ff 90       	pop	r15
    30fa:	ef 90       	pop	r14
    30fc:	df 90       	pop	r13
    30fe:	cf 90       	pop	r12
    3100:	bf 90       	pop	r11
    3102:	af 90       	pop	r10
    3104:	9f 90       	pop	r9
    3106:	8f 90       	pop	r8
    3108:	7f 90       	pop	r7
    310a:	6f 90       	pop	r6
    310c:	5f 90       	pop	r5
    310e:	4f 90       	pop	r4
    3110:	3f 90       	pop	r3
    3112:	2f 90       	pop	r2
    3114:	08 95       	ret
    3116:	44 2d       	mov	r20, r4
    3118:	bf 01       	movw	r22, r30
    311a:	c8 01       	movw	r24, r16
    311c:	0e 94 ca 0d 	call	0x1b94	; 0x1b94 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    3120:	c1 cf       	rjmp	.-126    	; 0x30a4 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>

00003122 <Arduboy2::write(unsigned char)>:
    3122:	ef 92       	push	r14
    3124:	0f 93       	push	r16
    3126:	1f 93       	push	r17
    3128:	6d 30       	cpi	r22, 0x0D	; 13
    312a:	09 f4       	brne	.+2      	; 0x312e <Arduboy2::write(unsigned char)+0xc>
    312c:	64 c0       	rjmp	.+200    	; 0x31f6 <Arduboy2::write(unsigned char)+0xd4>
    312e:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    3132:	6a 30       	cpi	r22, 0x0A	; 10
    3134:	09 f4       	brne	.+2      	; 0x3138 <Arduboy2::write(unsigned char)+0x16>
    3136:	44 c0       	rjmp	.+136    	; 0x31c0 <Arduboy2::write(unsigned char)+0x9e>
    3138:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    313c:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    3140:	c9 01       	movw	r24, r18
    3142:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    3146:	44 23       	and	r20, r20
    3148:	d9 f0       	breq	.+54     	; 0x3180 <Arduboy2::write(unsigned char)+0x5e>
    314a:	8e 2d       	mov	r24, r14
    314c:	90 e0       	ldi	r25, 0x00	; 0
    314e:	1e 2d       	mov	r17, r14
    3150:	7b ef       	ldi	r23, 0xFB	; 251
    3152:	71 03       	mulsu	r23, r17
    3154:	a0 01       	movw	r20, r0
    3156:	11 24       	eor	r1, r1
    3158:	40 58       	subi	r20, 0x80	; 128
    315a:	5f 4f       	sbci	r21, 0xFF	; 255
    315c:	42 17       	cp	r20, r18
    315e:	53 07       	cpc	r21, r19
    3160:	ac f1       	brlt	.+106    	; 0x31cc <Arduboy2::write(unsigned char)+0xaa>
    3162:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    3166:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    316a:	6a 30       	cpi	r22, 0x0A	; 10
    316c:	49 f4       	brne	.+18     	; 0x3180 <Arduboy2::write(unsigned char)+0x5e>
    316e:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    3172:	88 23       	and	r24, r24
    3174:	f9 f0       	breq	.+62     	; 0x31b4 <Arduboy2::write(unsigned char)+0x92>
    3176:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    317a:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    317e:	c9 01       	movw	r24, r18
    3180:	46 2f       	mov	r20, r22
    3182:	60 91 34 01 	lds	r22, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    3186:	70 91 35 01 	lds	r23, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    318a:	00 91 33 01 	lds	r16, 0x0133	; 0x800133 <Arduboy2::textBackground>
    318e:	20 91 08 01 	lds	r18, 0x0108	; 0x800108 <Arduboy2::textColor>
    3192:	0e 94 e5 17 	call	0x2fca	; 0x2fca <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    3196:	20 91 07 01 	lds	r18, 0x0107	; 0x800107 <Arduboy2::textSize>
    319a:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    319e:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    31a2:	16 e0       	ldi	r17, 0x06	; 6
    31a4:	21 9f       	mul	r18, r17
    31a6:	80 0d       	add	r24, r0
    31a8:	91 1d       	adc	r25, r1
    31aa:	11 24       	eor	r1, r1
    31ac:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    31b0:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    31b4:	81 e0       	ldi	r24, 0x01	; 1
    31b6:	90 e0       	ldi	r25, 0x00	; 0
    31b8:	1f 91       	pop	r17
    31ba:	0f 91       	pop	r16
    31bc:	ef 90       	pop	r14
    31be:	08 95       	ret
    31c0:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    31c4:	81 11       	cpse	r24, r1
    31c6:	1e c0       	rjmp	.+60     	; 0x3204 <Arduboy2::write(unsigned char)+0xe2>
    31c8:	8e 2d       	mov	r24, r14
    31ca:	90 e0       	ldi	r25, 0x00	; 0
    31cc:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    31d0:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    31d4:	88 0f       	add	r24, r24
    31d6:	99 1f       	adc	r25, r25
    31d8:	88 0f       	add	r24, r24
    31da:	99 1f       	adc	r25, r25
    31dc:	88 0f       	add	r24, r24
    31de:	99 1f       	adc	r25, r25
    31e0:	20 91 34 01 	lds	r18, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    31e4:	30 91 35 01 	lds	r19, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    31e8:	82 0f       	add	r24, r18
    31ea:	93 1f       	adc	r25, r19
    31ec:	90 93 35 01 	sts	0x0135, r25	; 0x800135 <Arduboy2::cursor_y+0x1>
    31f0:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <Arduboy2::cursor_y>
    31f4:	b6 cf       	rjmp	.-148    	; 0x3162 <Arduboy2::write(unsigned char)+0x40>
    31f6:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    31fa:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    31fe:	81 11       	cpse	r24, r1
    3200:	9b cf       	rjmp	.-202    	; 0x3138 <Arduboy2::write(unsigned char)+0x16>
    3202:	d8 cf       	rjmp	.-80     	; 0x31b4 <Arduboy2::write(unsigned char)+0x92>
    3204:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    3208:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    320c:	c9 01       	movw	r24, r18
    320e:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    3212:	44 23       	and	r20, r20
    3214:	09 f4       	brne	.+2      	; 0x3218 <Arduboy2::write(unsigned char)+0xf6>
    3216:	b4 cf       	rjmp	.-152    	; 0x3180 <Arduboy2::write(unsigned char)+0x5e>
    3218:	8e 2d       	mov	r24, r14
    321a:	90 e0       	ldi	r25, 0x00	; 0
    321c:	7e 2d       	mov	r23, r14
    321e:	1b ef       	ldi	r17, 0xFB	; 251
    3220:	17 03       	mulsu	r17, r23
    3222:	a0 01       	movw	r20, r0
    3224:	11 24       	eor	r1, r1
    3226:	40 58       	subi	r20, 0x80	; 128
    3228:	5f 4f       	sbci	r21, 0xFF	; 255
    322a:	42 17       	cp	r20, r18
    322c:	53 07       	cpc	r21, r19
    322e:	74 f2       	brlt	.-100    	; 0x31cc <Arduboy2::write(unsigned char)+0xaa>
    3230:	a6 cf       	rjmp	.-180    	; 0x317e <Arduboy2::write(unsigned char)+0x5c>

00003232 <Arduboy2::setCursor(int, int)>:
    3232:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    3236:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    323a:	70 93 35 01 	sts	0x0135, r23	; 0x800135 <Arduboy2::cursor_y+0x1>
    323e:	60 93 34 01 	sts	0x0134, r22	; 0x800134 <Arduboy2::cursor_y>
    3242:	08 95       	ret

00003244 <Arduboy2::getCursorX()>:
    3244:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    3248:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    324c:	08 95       	ret

0000324e <Arduboy2::getCursorY()>:
    324e:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    3252:	90 91 35 01 	lds	r25, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    3256:	08 95       	ret

00003258 <Arduboy2::setTextSize(unsigned char)>:
    3258:	81 11       	cpse	r24, r1
    325a:	01 c0       	rjmp	.+2      	; 0x325e <Arduboy2::setTextSize(unsigned char)+0x6>
    325c:	81 e0       	ldi	r24, 0x01	; 1
    325e:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <Arduboy2::textSize>
    3262:	08 95       	ret

00003264 <Arduboy2::setTextWrap(bool)>:
    3264:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <Arduboy2::textWrap>
    3268:	08 95       	ret

0000326a <Arduboy2::clear()>:
    326a:	80 e0       	ldi	r24, 0x00	; 0
    326c:	ea e3       	ldi	r30, 0x3A	; 58
    326e:	f1 e0       	ldi	r31, 0x01	; 1
    3270:	81 11       	cpse	r24, r1
    3272:	8f ef       	ldi	r24, 0xFF	; 255
    3274:	00 24       	eor	r0, r0
    3276:	81 93       	st	Z+, r24
    3278:	81 93       	st	Z+, r24
    327a:	81 93       	st	Z+, r24
    327c:	81 93       	st	Z+, r24
    327e:	03 94       	inc	r0
    3280:	d1 f7       	brne	.-12     	; 0x3276 <Arduboy2::clear()+0xc>
    3282:	10 92 35 01 	sts	0x0135, r1	; 0x800135 <Arduboy2::cursor_y+0x1>
    3286:	10 92 34 01 	sts	0x0134, r1	; 0x800134 <Arduboy2::cursor_y>
    328a:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    328e:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    3292:	08 95       	ret

00003294 <Arduboy2Core::bootPins()>:
    3294:	85 b1       	in	r24, 0x05	; 5
    3296:	80 6f       	ori	r24, 0xF0	; 240
    3298:	85 b9       	out	0x05, r24	; 5
    329a:	84 b1       	in	r24, 0x04	; 4
    329c:	87 7e       	andi	r24, 0xE7	; 231
    329e:	84 b9       	out	0x04, r24	; 4
    32a0:	84 b1       	in	r24, 0x04	; 4
    32a2:	87 6e       	ori	r24, 0xE7	; 231
    32a4:	84 b9       	out	0x04, r24	; 4
    32a6:	5e 9a       	sbi	0x0b, 6	; 11
    32a8:	5f 98       	cbi	0x0b, 7	; 11
    32aa:	8a b1       	in	r24, 0x0a	; 10
    32ac:	80 6d       	ori	r24, 0xD0	; 208
    32ae:	8a b9       	out	0x0a, r24	; 10
    32b0:	76 9a       	sbi	0x0e, 6	; 14
    32b2:	6e 98       	cbi	0x0d, 6	; 13
    32b4:	81 b3       	in	r24, 0x11	; 17
    32b6:	80 6f       	ori	r24, 0xF0	; 240
    32b8:	81 bb       	out	0x11, r24	; 17
    32ba:	89 98       	cbi	0x11, 1	; 17
    32bc:	80 b3       	in	r24, 0x10	; 16
    32be:	8d 70       	andi	r24, 0x0D	; 13
    32c0:	80 bb       	out	0x10, r24	; 16
    32c2:	08 95       	ret

000032c4 <Arduboy2Core::paintScreen(unsigned char*, bool)>:
    32c4:	dc 01       	movw	r26, r24
    32c6:	e0 e0       	ldi	r30, 0x00	; 0
    32c8:	f8 e0       	ldi	r31, 0x08	; 8
    32ca:	0c 90       	ld	r0, X
    32cc:	0e bc       	out	0x2e, r0	; 46
    32ce:	61 11       	cpse	r22, r1
    32d0:	01 2c       	mov	r0, r1
    32d2:	31 97       	sbiw	r30, 0x01	; 1
    32d4:	e0 fd       	sbrc	r30, 0
    32d6:	fd cf       	rjmp	.-6      	; 0x32d2 <Arduboy2Core::paintScreen(unsigned char*, bool)+0xe>
    32d8:	0d 92       	st	X+, r0
    32da:	b9 f7       	brne	.-18     	; 0x32ca <Arduboy2Core::paintScreen(unsigned char*, bool)+0x6>
    32dc:	0d b4       	in	r0, 0x2d	; 45
    32de:	08 95       	ret

000032e0 <Arduboy2Core::buttonsState()>:
    32e0:	8f b1       	in	r24, 0x0f	; 15
    32e2:	80 95       	com	r24
    32e4:	80 7f       	andi	r24, 0xF0	; 240
    32e6:	66 9b       	sbis	0x0c, 6	; 12
    32e8:	88 60       	ori	r24, 0x08	; 8
    32ea:	1c 9b       	sbis	0x03, 4	; 3
    32ec:	84 60       	ori	r24, 0x04	; 4
    32ee:	08 95       	ret

000032f0 <Arduboy2Core::delayShort(unsigned int)>:
    32f0:	bc 01       	movw	r22, r24
    32f2:	90 e0       	ldi	r25, 0x00	; 0
    32f4:	80 e0       	ldi	r24, 0x00	; 0
    32f6:	0c 94 88 20 	jmp	0x4110	; 0x4110 <delay>

000032fa <Arduboy2Core::bootOLED()>:
    32fa:	85 e0       	ldi	r24, 0x05	; 5
    32fc:	90 e0       	ldi	r25, 0x00	; 0
    32fe:	0e 94 78 19 	call	0x32f0	; 0x32f0 <Arduboy2Core::delayShort(unsigned int)>
    3302:	5f 9a       	sbi	0x0b, 7	; 11
    3304:	85 e0       	ldi	r24, 0x05	; 5
    3306:	90 e0       	ldi	r25, 0x00	; 0
    3308:	0e 94 78 19 	call	0x32f0	; 0x32f0 <Arduboy2Core::delayShort(unsigned int)>
    330c:	5e 98       	cbi	0x0b, 6	; 11
    330e:	5c 98       	cbi	0x0b, 4	; 11
    3310:	e1 e8       	ldi	r30, 0x81	; 129
    3312:	f1 e0       	ldi	r31, 0x01	; 1
    3314:	84 91       	lpm	r24, Z
    3316:	8e bd       	out	0x2e, r24	; 46
    3318:	00 00       	nop
    331a:	0d b4       	in	r0, 0x2d	; 45
    331c:	07 fe       	sbrs	r0, 7
    331e:	fd cf       	rjmp	.-6      	; 0x331a <Arduboy2Core::bootOLED()+0x20>
    3320:	31 96       	adiw	r30, 0x01	; 1
    3322:	81 e0       	ldi	r24, 0x01	; 1
    3324:	ee 38       	cpi	r30, 0x8E	; 142
    3326:	f8 07       	cpc	r31, r24
    3328:	a9 f7       	brne	.-22     	; 0x3314 <Arduboy2Core::bootOLED()+0x1a>
    332a:	5c 9a       	sbi	0x0b, 4	; 11
    332c:	08 95       	ret

0000332e <Arduboy2Core::boot()>:
    332e:	81 ec       	ldi	r24, 0xC1	; 193
    3330:	80 93 7c 00 	sts	0x007C, r24	; 0x80007c <__TEXT_REGION_LENGTH__+0x7f807c>
    3334:	0e 94 4a 19 	call	0x3294	; 0x3294 <Arduboy2Core::bootPins()>
    3338:	80 e5       	ldi	r24, 0x50	; 80
    333a:	8c bd       	out	0x2c, r24	; 44
    333c:	81 e0       	ldi	r24, 0x01	; 1
    333e:	8d bd       	out	0x2d, r24	; 45
    3340:	0e 94 7d 19 	call	0x32fa	; 0x32fa <Arduboy2Core::bootOLED()>
    3344:	81 e8       	ldi	r24, 0x81	; 129
    3346:	80 93 64 00 	sts	0x0064, r24	; 0x800064 <__TEXT_REGION_LENGTH__+0x7f8064>
    334a:	e5 e6       	ldi	r30, 0x65	; 101
    334c:	f0 e0       	ldi	r31, 0x00	; 0
    334e:	80 81       	ld	r24, Z
    3350:	81 60       	ori	r24, 0x01	; 1
    3352:	80 83       	st	Z, r24
    3354:	08 95       	ret

00003356 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    3356:	2f 92       	push	r2
    3358:	3f 92       	push	r3
    335a:	4f 92       	push	r4
    335c:	5f 92       	push	r5
    335e:	6f 92       	push	r6
    3360:	7f 92       	push	r7
    3362:	8f 92       	push	r8
    3364:	9f 92       	push	r9
    3366:	af 92       	push	r10
    3368:	bf 92       	push	r11
    336a:	cf 92       	push	r12
    336c:	df 92       	push	r13
    336e:	ef 92       	push	r14
    3370:	ff 92       	push	r15
    3372:	0f 93       	push	r16
    3374:	1f 93       	push	r17
    3376:	cf 93       	push	r28
    3378:	df 93       	push	r29
    337a:	00 d0       	rcall	.+0      	; 0x337c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26>
    337c:	00 d0       	rcall	.+0      	; 0x337e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28>
    337e:	00 d0       	rcall	.+0      	; 0x3380 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a>
    3380:	cd b7       	in	r28, 0x3d	; 61
    3382:	de b7       	in	r29, 0x3e	; 62
    3384:	80 2e       	mov	r8, r16
    3386:	91 2c       	mov	r9, r1
    3388:	f4 01       	movw	r30, r8
    338a:	e8 0f       	add	r30, r24
    338c:	f9 1f       	adc	r31, r25
    338e:	1e 16       	cp	r1, r30
    3390:	1f 06       	cpc	r1, r31
    3392:	0c f0       	brlt	.+2      	; 0x3396 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x40>
    3394:	c7 c0       	rjmp	.+398    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3396:	80 38       	cpi	r24, 0x80	; 128
    3398:	91 05       	cpc	r25, r1
    339a:	0c f0       	brlt	.+2      	; 0x339e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x48>
    339c:	c3 c0       	rjmp	.+390    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    339e:	db 01       	movw	r26, r22
    33a0:	ae 0d       	add	r26, r14
    33a2:	b1 1d       	adc	r27, r1
    33a4:	1a 16       	cp	r1, r26
    33a6:	1b 06       	cpc	r1, r27
    33a8:	0c f0       	brlt	.+2      	; 0x33ac <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x56>
    33aa:	bc c0       	rjmp	.+376    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    33ac:	60 34       	cpi	r22, 0x40	; 64
    33ae:	71 05       	cpc	r23, r1
    33b0:	0c f0       	brlt	.+2      	; 0x33b4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x5e>
    33b2:	b8 c0       	rjmp	.+368    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    33b4:	41 15       	cp	r20, r1
    33b6:	51 05       	cpc	r21, r1
    33b8:	09 f4       	brne	.+2      	; 0x33bc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x66>
    33ba:	b4 c0       	rjmp	.+360    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    33bc:	16 2f       	mov	r17, r22
    33be:	17 70       	andi	r17, 0x07	; 7
    33c0:	61 2e       	mov	r6, r17
    33c2:	db 01       	movw	r26, r22
    33c4:	77 fd       	sbrc	r23, 7
    33c6:	17 96       	adiw	r26, 0x07	; 7
    33c8:	b5 95       	asr	r27
    33ca:	a7 95       	ror	r26
    33cc:	b5 95       	asr	r27
    33ce:	a7 95       	ror	r26
    33d0:	b5 95       	asr	r27
    33d2:	a7 95       	ror	r26
    33d4:	7a 2e       	mov	r7, r26
    33d6:	77 fd       	sbrc	r23, 7
    33d8:	29 c1       	rjmp	.+594    	; 0x362c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d6>
    33da:	60 e0       	ldi	r22, 0x00	; 0
    33dc:	b0 e0       	ldi	r27, 0x00	; 0
    33de:	a0 e0       	ldi	r26, 0x00	; 0
    33e0:	97 ff       	sbrs	r25, 7
    33e2:	05 c0       	rjmp	.+10     	; 0x33ee <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x98>
    33e4:	aa 27       	eor	r26, r26
    33e6:	bb 27       	eor	r27, r27
    33e8:	a8 1b       	sub	r26, r24
    33ea:	b9 0b       	sbc	r27, r25
    33ec:	6a 2f       	mov	r22, r26
    33ee:	50 2e       	mov	r5, r16
    33f0:	56 1a       	sub	r5, r22
    33f2:	e0 38       	cpi	r30, 0x80	; 128
    33f4:	f1 05       	cpc	r31, r1
    33f6:	0c f0       	brlt	.+2      	; 0x33fa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    33f8:	b4 c0       	rjmp	.+360    	; 0x3562 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20c>
    33fa:	e7 2d       	mov	r30, r7
    33fc:	07 2c       	mov	r0, r7
    33fe:	00 0c       	add	r0, r0
    3400:	ff 0b       	sbc	r31, r31
    3402:	f7 2c       	mov	r15, r7
    3404:	6f ef       	ldi	r22, 0xFF	; 255
    3406:	76 16       	cp	r7, r22
    3408:	0c f4       	brge	.+2      	; 0x340c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb6>
    340a:	01 c1       	rjmp	.+514    	; 0x360e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2b8>
    340c:	ba 83       	std	Y+2, r27	; 0x02
    340e:	a9 83       	std	Y+1, r26	; 0x01
    3410:	bf 01       	movw	r22, r30
    3412:	10 e0       	ldi	r17, 0x00	; 0
    3414:	44 24       	eor	r4, r4
    3416:	43 94       	inc	r4
    3418:	0e 2d       	mov	r16, r14
    341a:	07 70       	andi	r16, 0x07	; 7
    341c:	09 f4       	brne	.+2      	; 0x3420 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    341e:	9f c0       	rjmp	.+318    	; 0x355e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x208>
    3420:	e6 94       	lsr	r14
    3422:	e6 94       	lsr	r14
    3424:	e6 94       	lsr	r14
    3426:	e4 0c       	add	r14, r4
    3428:	ee 0d       	add	r30, r14
    342a:	f1 1d       	adc	r31, r1
    342c:	39 97       	sbiw	r30, 0x09	; 9
    342e:	0c f0       	brlt	.+2      	; 0x3432 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    3430:	92 c0       	rjmp	.+292    	; 0x3556 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x200>
    3432:	4e 2c       	mov	r4, r14
    3434:	41 1a       	sub	r4, r17
    3436:	76 95       	lsr	r23
    3438:	76 2f       	mov	r23, r22
    343a:	66 27       	eor	r22, r22
    343c:	77 95       	ror	r23
    343e:	67 95       	ror	r22
    3440:	86 0f       	add	r24, r22
    3442:	97 1f       	adc	r25, r23
    3444:	8a 0f       	add	r24, r26
    3446:	9b 1f       	adc	r25, r27
    3448:	09 81       	ldd	r16, Y+1	; 0x01
    344a:	1a 81       	ldd	r17, Y+2	; 0x02
    344c:	40 0f       	add	r20, r16
    344e:	51 1f       	adc	r21, r17
    3450:	a6 2d       	mov	r26, r6
    3452:	06 2c       	mov	r0, r6
    3454:	00 0c       	add	r0, r0
    3456:	bb 0b       	sbc	r27, r27
    3458:	13 e0       	ldi	r17, 0x03	; 3
    345a:	c1 16       	cp	r12, r17
    345c:	09 f4       	brne	.+2      	; 0x3460 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10a>
    345e:	b0 c1       	rjmp	.+864    	; 0x37c0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x46a>
    3460:	1c 15       	cp	r17, r12
    3462:	08 f4       	brcc	.+2      	; 0x3466 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x110>
    3464:	83 c0       	rjmp	.+262    	; 0x356c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3466:	61 e0       	ldi	r22, 0x01	; 1
    3468:	c6 16       	cp	r12, r22
    346a:	09 f4       	brne	.+2      	; 0x346e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x118>
    346c:	2d c1       	rjmp	.+602    	; 0x36c8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x372>
    346e:	72 e0       	ldi	r23, 0x02	; 2
    3470:	c7 12       	cpse	r12, r23
    3472:	58 c0       	rjmp	.+176    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3474:	0f ef       	ldi	r16, 0xFF	; 255
    3476:	10 e0       	ldi	r17, 0x00	; 0
    3478:	06 2c       	mov	r0, r6
    347a:	02 c0       	rjmp	.+4      	; 0x3480 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x12a>
    347c:	00 0f       	add	r16, r16
    347e:	11 1f       	adc	r17, r17
    3480:	0a 94       	dec	r0
    3482:	e2 f7       	brpl	.-8      	; 0x347c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    3484:	00 95       	com	r16
    3486:	10 95       	com	r17
    3488:	44 20       	and	r4, r4
    348a:	09 f4       	brne	.+2      	; 0x348e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x138>
    348c:	4b c0       	rjmp	.+150    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    348e:	b1 2e       	mov	r11, r17
    3490:	25 2d       	mov	r18, r5
    3492:	30 e0       	ldi	r19, 0x00	; 0
    3494:	82 1a       	sub	r8, r18
    3496:	93 0a       	sbc	r9, r19
    3498:	60 e8       	ldi	r22, 0x80	; 128
    349a:	70 e0       	ldi	r23, 0x00	; 0
    349c:	6b 01       	movw	r12, r22
    349e:	c2 1a       	sub	r12, r18
    34a0:	d3 0a       	sbc	r13, r19
    34a2:	47 0c       	add	r4, r7
    34a4:	ee 24       	eor	r14, r14
    34a6:	ea 94       	dec	r14
    34a8:	e5 0c       	add	r14, r5
    34aa:	f1 2c       	mov	r15, r1
    34ac:	2f ef       	ldi	r18, 0xFF	; 255
    34ae:	e2 1a       	sub	r14, r18
    34b0:	f2 0a       	sbc	r15, r18
    34b2:	55 20       	and	r5, r5
    34b4:	81 f1       	breq	.+96     	; 0x3516 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c0>
    34b6:	bc 01       	movw	r22, r24
    34b8:	66 5c       	subi	r22, 0xC6	; 198
    34ba:	7e 4f       	sbci	r23, 0xFE	; 254
    34bc:	1b 01       	movw	r2, r22
    34be:	ba 01       	movw	r22, r20
    34c0:	6e 0d       	add	r22, r14
    34c2:	7f 1d       	adc	r23, r15
    34c4:	fa 01       	movw	r30, r20
    34c6:	24 91       	lpm	r18, Z
    34c8:	30 e0       	ldi	r19, 0x00	; 0
    34ca:	0a 2e       	mov	r0, r26
    34cc:	02 c0       	rjmp	.+4      	; 0x34d2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x17c>
    34ce:	22 0f       	add	r18, r18
    34d0:	33 1f       	adc	r19, r19
    34d2:	0a 94       	dec	r0
    34d4:	e2 f7       	brpl	.-8      	; 0x34ce <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x178>
    34d6:	77 fc       	sbrc	r7, 7
    34d8:	08 c0       	rjmp	.+16     	; 0x34ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x194>
    34da:	f1 01       	movw	r30, r2
    34dc:	a0 80       	ld	r10, Z
    34de:	ea 2d       	mov	r30, r10
    34e0:	e0 23       	and	r30, r16
    34e2:	ae 2e       	mov	r10, r30
    34e4:	a2 2a       	or	r10, r18
    34e6:	f1 01       	movw	r30, r2
    34e8:	a0 82       	st	Z, r10
    34ea:	66 20       	and	r6, r6
    34ec:	51 f0       	breq	.+20     	; 0x3502 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    34ee:	f6 e0       	ldi	r31, 0x06	; 6
    34f0:	f7 15       	cp	r31, r7
    34f2:	3c f0       	brlt	.+14     	; 0x3502 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    34f4:	f1 01       	movw	r30, r2
    34f6:	e0 58       	subi	r30, 0x80	; 128
    34f8:	ff 4f       	sbci	r31, 0xFF	; 255
    34fa:	20 81       	ld	r18, Z
    34fc:	2b 21       	and	r18, r11
    34fe:	23 2b       	or	r18, r19
    3500:	20 83       	st	Z, r18
    3502:	4f 5f       	subi	r20, 0xFF	; 255
    3504:	5f 4f       	sbci	r21, 0xFF	; 255
    3506:	2f ef       	ldi	r18, 0xFF	; 255
    3508:	22 1a       	sub	r2, r18
    350a:	32 0a       	sbc	r3, r18
    350c:	64 17       	cp	r22, r20
    350e:	75 07       	cpc	r23, r21
    3510:	c9 f6       	brne	.-78     	; 0x34c4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x16e>
    3512:	8e 0d       	add	r24, r14
    3514:	9f 1d       	adc	r25, r15
    3516:	73 94       	inc	r7
    3518:	48 0d       	add	r20, r8
    351a:	59 1d       	adc	r21, r9
    351c:	8c 0d       	add	r24, r12
    351e:	9d 1d       	adc	r25, r13
    3520:	74 10       	cpse	r7, r4
    3522:	c7 cf       	rjmp	.-114    	; 0x34b2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x15c>
    3524:	26 96       	adiw	r28, 0x06	; 6
    3526:	0f b6       	in	r0, 0x3f	; 63
    3528:	f8 94       	cli
    352a:	de bf       	out	0x3e, r29	; 62
    352c:	0f be       	out	0x3f, r0	; 63
    352e:	cd bf       	out	0x3d, r28	; 61
    3530:	df 91       	pop	r29
    3532:	cf 91       	pop	r28
    3534:	1f 91       	pop	r17
    3536:	0f 91       	pop	r16
    3538:	ff 90       	pop	r15
    353a:	ef 90       	pop	r14
    353c:	df 90       	pop	r13
    353e:	cf 90       	pop	r12
    3540:	bf 90       	pop	r11
    3542:	af 90       	pop	r10
    3544:	9f 90       	pop	r9
    3546:	8f 90       	pop	r8
    3548:	7f 90       	pop	r7
    354a:	6f 90       	pop	r6
    354c:	5f 90       	pop	r5
    354e:	4f 90       	pop	r4
    3550:	3f 90       	pop	r3
    3552:	2f 90       	pop	r2
    3554:	08 95       	ret
    3556:	f8 e0       	ldi	r31, 0x08	; 8
    3558:	ef 2e       	mov	r14, r31
    355a:	ef 18       	sub	r14, r15
    355c:	6a cf       	rjmp	.-300    	; 0x3432 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    355e:	41 2c       	mov	r4, r1
    3560:	5f cf       	rjmp	.-322    	; 0x3420 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3562:	10 e8       	ldi	r17, 0x80	; 128
    3564:	51 2e       	mov	r5, r17
    3566:	58 1a       	sub	r5, r24
    3568:	56 1a       	sub	r5, r22
    356a:	47 cf       	rjmp	.-370    	; 0x33fa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    356c:	ea ef       	ldi	r30, 0xFA	; 250
    356e:	ce 16       	cp	r12, r30
    3570:	09 f4       	brne	.+2      	; 0x3574 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    3572:	63 c0       	rjmp	.+198    	; 0x363a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e4>
    3574:	fb ef       	ldi	r31, 0xFB	; 251
    3576:	cf 12       	cpse	r12, r31
    3578:	d5 cf       	rjmp	.-86     	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    357a:	44 20       	and	r4, r4
    357c:	99 f2       	breq	.-90     	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    357e:	25 2d       	mov	r18, r5
    3580:	30 e0       	ldi	r19, 0x00	; 0
    3582:	82 1a       	sub	r8, r18
    3584:	93 0a       	sbc	r9, r19
    3586:	60 e8       	ldi	r22, 0x80	; 128
    3588:	70 e0       	ldi	r23, 0x00	; 0
    358a:	7b 01       	movw	r14, r22
    358c:	e2 1a       	sub	r14, r18
    358e:	f3 0a       	sbc	r15, r19
    3590:	47 0c       	add	r4, r7
    3592:	0f ef       	ldi	r16, 0xFF	; 255
    3594:	05 0d       	add	r16, r5
    3596:	10 e0       	ldi	r17, 0x00	; 0
    3598:	0f 5f       	subi	r16, 0xFF	; 255
    359a:	1f 4f       	sbci	r17, 0xFF	; 255
    359c:	55 20       	and	r5, r5
    359e:	79 f1       	breq	.+94     	; 0x35fe <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a8>
    35a0:	bc 01       	movw	r22, r24
    35a2:	66 5c       	subi	r22, 0xC6	; 198
    35a4:	7e 4f       	sbci	r23, 0xFE	; 254
    35a6:	6b 01       	movw	r12, r22
    35a8:	ba 01       	movw	r22, r20
    35aa:	60 0f       	add	r22, r16
    35ac:	71 1f       	adc	r23, r17
    35ae:	fa 01       	movw	r30, r20
    35b0:	24 91       	lpm	r18, Z
    35b2:	30 e0       	ldi	r19, 0x00	; 0
    35b4:	0a 2e       	mov	r0, r26
    35b6:	02 c0       	rjmp	.+4      	; 0x35bc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x266>
    35b8:	22 0f       	add	r18, r18
    35ba:	33 1f       	adc	r19, r19
    35bc:	0a 94       	dec	r0
    35be:	e2 f7       	brpl	.-8      	; 0x35b8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x262>
    35c0:	77 fc       	sbrc	r7, 7
    35c2:	07 c0       	rjmp	.+14     	; 0x35d2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x27c>
    35c4:	f6 01       	movw	r30, r12
    35c6:	b0 80       	ld	r11, Z
    35c8:	f2 2f       	mov	r31, r18
    35ca:	f0 95       	com	r31
    35cc:	bf 22       	and	r11, r31
    35ce:	f6 01       	movw	r30, r12
    35d0:	b0 82       	st	Z, r11
    35d2:	66 20       	and	r6, r6
    35d4:	51 f0       	breq	.+20     	; 0x35ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    35d6:	f6 e0       	ldi	r31, 0x06	; 6
    35d8:	f7 15       	cp	r31, r7
    35da:	3c f0       	brlt	.+14     	; 0x35ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    35dc:	f6 01       	movw	r30, r12
    35de:	e0 58       	subi	r30, 0x80	; 128
    35e0:	ff 4f       	sbci	r31, 0xFF	; 255
    35e2:	30 95       	com	r19
    35e4:	20 81       	ld	r18, Z
    35e6:	23 23       	and	r18, r19
    35e8:	20 83       	st	Z, r18
    35ea:	4f 5f       	subi	r20, 0xFF	; 255
    35ec:	5f 4f       	sbci	r21, 0xFF	; 255
    35ee:	2f ef       	ldi	r18, 0xFF	; 255
    35f0:	c2 1a       	sub	r12, r18
    35f2:	d2 0a       	sbc	r13, r18
    35f4:	46 17       	cp	r20, r22
    35f6:	57 07       	cpc	r21, r23
    35f8:	d1 f6       	brne	.-76     	; 0x35ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x258>
    35fa:	80 0f       	add	r24, r16
    35fc:	91 1f       	adc	r25, r17
    35fe:	48 0d       	add	r20, r8
    3600:	59 1d       	adc	r21, r9
    3602:	8e 0d       	add	r24, r14
    3604:	9f 1d       	adc	r25, r15
    3606:	73 94       	inc	r7
    3608:	47 10       	cpse	r4, r7
    360a:	c8 cf       	rjmp	.-112    	; 0x359c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x246>
    360c:	8b cf       	rjmp	.-234    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    360e:	1e 2f       	mov	r17, r30
    3610:	10 95       	com	r17
    3612:	71 0e       	add	r7, r17
    3614:	67 2d       	mov	r22, r7
    3616:	07 2c       	mov	r0, r7
    3618:	00 0c       	add	r0, r0
    361a:	77 0b       	sbc	r23, r23
    361c:	5d 01       	movw	r10, r26
    361e:	01 9f       	mul	r16, r17
    3620:	a0 0c       	add	r10, r0
    3622:	b1 1c       	adc	r11, r1
    3624:	11 24       	eor	r1, r1
    3626:	ba 82       	std	Y+2, r11	; 0x02
    3628:	a9 82       	std	Y+1, r10	; 0x01
    362a:	f4 ce       	rjmp	.-536    	; 0x3414 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xbe>
    362c:	66 20       	and	r6, r6
    362e:	09 f4       	brne	.+2      	; 0x3632 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2dc>
    3630:	d4 ce       	rjmp	.-600    	; 0x33da <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    3632:	77 24       	eor	r7, r7
    3634:	7a 94       	dec	r7
    3636:	7a 0e       	add	r7, r26
    3638:	d0 ce       	rjmp	.-608    	; 0x33da <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    363a:	44 20       	and	r4, r4
    363c:	09 f4       	brne	.+2      	; 0x3640 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2ea>
    363e:	72 cf       	rjmp	.-284    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    3640:	25 2d       	mov	r18, r5
    3642:	30 e0       	ldi	r19, 0x00	; 0
    3644:	82 1a       	sub	r8, r18
    3646:	93 0a       	sbc	r9, r19
    3648:	60 e8       	ldi	r22, 0x80	; 128
    364a:	70 e0       	ldi	r23, 0x00	; 0
    364c:	7b 01       	movw	r14, r22
    364e:	e2 1a       	sub	r14, r18
    3650:	f3 0a       	sbc	r15, r19
    3652:	47 0c       	add	r4, r7
    3654:	0f ef       	ldi	r16, 0xFF	; 255
    3656:	05 0d       	add	r16, r5
    3658:	10 e0       	ldi	r17, 0x00	; 0
    365a:	0f 5f       	subi	r16, 0xFF	; 255
    365c:	1f 4f       	sbci	r17, 0xFF	; 255
    365e:	55 20       	and	r5, r5
    3660:	59 f1       	breq	.+86     	; 0x36b8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x362>
    3662:	bc 01       	movw	r22, r24
    3664:	66 5c       	subi	r22, 0xC6	; 198
    3666:	7e 4f       	sbci	r23, 0xFE	; 254
    3668:	6b 01       	movw	r12, r22
    366a:	ba 01       	movw	r22, r20
    366c:	60 0f       	add	r22, r16
    366e:	71 1f       	adc	r23, r17
    3670:	fa 01       	movw	r30, r20
    3672:	24 91       	lpm	r18, Z
    3674:	30 e0       	ldi	r19, 0x00	; 0
    3676:	0a 2e       	mov	r0, r26
    3678:	02 c0       	rjmp	.+4      	; 0x367e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x328>
    367a:	22 0f       	add	r18, r18
    367c:	33 1f       	adc	r19, r19
    367e:	0a 94       	dec	r0
    3680:	e2 f7       	brpl	.-8      	; 0x367a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x324>
    3682:	77 fc       	sbrc	r7, 7
    3684:	04 c0       	rjmp	.+8      	; 0x368e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x338>
    3686:	f6 01       	movw	r30, r12
    3688:	b0 80       	ld	r11, Z
    368a:	b2 2a       	or	r11, r18
    368c:	b0 82       	st	Z, r11
    368e:	66 20       	and	r6, r6
    3690:	49 f0       	breq	.+18     	; 0x36a4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    3692:	f6 e0       	ldi	r31, 0x06	; 6
    3694:	f7 15       	cp	r31, r7
    3696:	34 f0       	brlt	.+12     	; 0x36a4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    3698:	f6 01       	movw	r30, r12
    369a:	e0 58       	subi	r30, 0x80	; 128
    369c:	ff 4f       	sbci	r31, 0xFF	; 255
    369e:	20 81       	ld	r18, Z
    36a0:	23 2b       	or	r18, r19
    36a2:	20 83       	st	Z, r18
    36a4:	4f 5f       	subi	r20, 0xFF	; 255
    36a6:	5f 4f       	sbci	r21, 0xFF	; 255
    36a8:	2f ef       	ldi	r18, 0xFF	; 255
    36aa:	c2 1a       	sub	r12, r18
    36ac:	d2 0a       	sbc	r13, r18
    36ae:	64 17       	cp	r22, r20
    36b0:	75 07       	cpc	r23, r21
    36b2:	f1 f6       	brne	.-68     	; 0x3670 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x31a>
    36b4:	80 0f       	add	r24, r16
    36b6:	91 1f       	adc	r25, r17
    36b8:	48 0d       	add	r20, r8
    36ba:	59 1d       	adc	r21, r9
    36bc:	8e 0d       	add	r24, r14
    36be:	9f 1d       	adc	r25, r15
    36c0:	73 94       	inc	r7
    36c2:	47 10       	cpse	r4, r7
    36c4:	cc cf       	rjmp	.-104    	; 0x365e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x308>
    36c6:	2e cf       	rjmp	.-420    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36c8:	69 81       	ldd	r22, Y+1	; 0x01
    36ca:	7a 81       	ldd	r23, Y+2	; 0x02
    36cc:	62 0f       	add	r22, r18
    36ce:	73 1f       	adc	r23, r19
    36d0:	7c 83       	std	Y+4, r23	; 0x04
    36d2:	6b 83       	std	Y+3, r22	; 0x03
    36d4:	44 20       	and	r4, r4
    36d6:	09 f4       	brne	.+2      	; 0x36da <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x384>
    36d8:	25 cf       	rjmp	.-438    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    36da:	65 2d       	mov	r22, r5
    36dc:	70 e0       	ldi	r23, 0x00	; 0
    36de:	86 1a       	sub	r8, r22
    36e0:	97 0a       	sbc	r9, r23
    36e2:	e0 e8       	ldi	r30, 0x80	; 128
    36e4:	f0 e0       	ldi	r31, 0x00	; 0
    36e6:	1f 01       	movw	r2, r30
    36e8:	26 1a       	sub	r2, r22
    36ea:	37 0a       	sbc	r3, r23
    36ec:	47 0c       	add	r4, r7
    36ee:	cc 24       	eor	r12, r12
    36f0:	ca 94       	dec	r12
    36f2:	c5 0c       	add	r12, r5
    36f4:	d1 2c       	mov	r13, r1
    36f6:	7f ef       	ldi	r23, 0xFF	; 255
    36f8:	c7 1a       	sub	r12, r23
    36fa:	d7 0a       	sbc	r13, r23
    36fc:	55 20       	and	r5, r5
    36fe:	09 f4       	brne	.+2      	; 0x3702 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ac>
    3700:	51 c0       	rjmp	.+162    	; 0x37a4 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x44e>
    3702:	8c 01       	movw	r16, r24
    3704:	06 5c       	subi	r16, 0xC6	; 198
    3706:	1e 4f       	sbci	r17, 0xFE	; 254
    3708:	1e 83       	std	Y+6, r17	; 0x06
    370a:	0d 83       	std	Y+5, r16	; 0x05
    370c:	7a 01       	movw	r14, r20
    370e:	ec 0c       	add	r14, r12
    3710:	fd 1c       	adc	r15, r13
    3712:	0b 81       	ldd	r16, Y+3	; 0x03
    3714:	1c 81       	ldd	r17, Y+4	; 0x04
    3716:	f8 01       	movw	r30, r16
    3718:	64 91       	lpm	r22, Z
    371a:	70 e0       	ldi	r23, 0x00	; 0
    371c:	0a 2e       	mov	r0, r26
    371e:	02 c0       	rjmp	.+4      	; 0x3724 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ce>
    3720:	66 0f       	add	r22, r22
    3722:	77 1f       	adc	r23, r23
    3724:	0a 94       	dec	r0
    3726:	e2 f7       	brpl	.-8      	; 0x3720 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ca>
    3728:	60 95       	com	r22
    372a:	70 95       	com	r23
    372c:	fa 01       	movw	r30, r20
    372e:	24 91       	lpm	r18, Z
    3730:	e2 2f       	mov	r30, r18
    3732:	f0 e0       	ldi	r31, 0x00	; 0
    3734:	5f 01       	movw	r10, r30
    3736:	0a 2e       	mov	r0, r26
    3738:	02 c0       	rjmp	.+4      	; 0x373e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e8>
    373a:	aa 0c       	add	r10, r10
    373c:	bb 1c       	adc	r11, r11
    373e:	0a 94       	dec	r0
    3740:	e2 f7       	brpl	.-8      	; 0x373a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e4>
    3742:	ba 82       	std	Y+2, r11	; 0x02
    3744:	a9 82       	std	Y+1, r10	; 0x01
    3746:	77 fc       	sbrc	r7, 7
    3748:	06 c0       	rjmp	.+12     	; 0x3756 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x400>
    374a:	ed 81       	ldd	r30, Y+5	; 0x05
    374c:	fe 81       	ldd	r31, Y+6	; 0x06
    374e:	b0 80       	ld	r11, Z
    3750:	b6 22       	and	r11, r22
    3752:	ba 28       	or	r11, r10
    3754:	b0 82       	st	Z, r11
    3756:	66 20       	and	r6, r6
    3758:	79 f0       	breq	.+30     	; 0x3778 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    375a:	f6 e0       	ldi	r31, 0x06	; 6
    375c:	f7 15       	cp	r31, r7
    375e:	64 f0       	brlt	.+24     	; 0x3778 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    3760:	ad 80       	ldd	r10, Y+5	; 0x05
    3762:	be 80       	ldd	r11, Y+6	; 0x06
    3764:	20 e8       	ldi	r18, 0x80	; 128
    3766:	a2 0e       	add	r10, r18
    3768:	b1 1c       	adc	r11, r1
    376a:	f5 01       	movw	r30, r10
    376c:	60 81       	ld	r22, Z
    376e:	67 23       	and	r22, r23
    3770:	fa 81       	ldd	r31, Y+2	; 0x02
    3772:	6f 2b       	or	r22, r31
    3774:	f5 01       	movw	r30, r10
    3776:	60 83       	st	Z, r22
    3778:	0f 5f       	subi	r16, 0xFF	; 255
    377a:	1f 4f       	sbci	r17, 0xFF	; 255
    377c:	4f 5f       	subi	r20, 0xFF	; 255
    377e:	5f 4f       	sbci	r21, 0xFF	; 255
    3780:	2d 81       	ldd	r18, Y+5	; 0x05
    3782:	3e 81       	ldd	r19, Y+6	; 0x06
    3784:	2f 5f       	subi	r18, 0xFF	; 255
    3786:	3f 4f       	sbci	r19, 0xFF	; 255
    3788:	3e 83       	std	Y+6, r19	; 0x06
    378a:	2d 83       	std	Y+5, r18	; 0x05
    378c:	4e 15       	cp	r20, r14
    378e:	5f 05       	cpc	r21, r15
    3790:	09 f0       	breq	.+2      	; 0x3794 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x43e>
    3792:	c1 cf       	rjmp	.-126    	; 0x3716 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3c0>
    3794:	8c 0d       	add	r24, r12
    3796:	9d 1d       	adc	r25, r13
    3798:	6b 81       	ldd	r22, Y+3	; 0x03
    379a:	7c 81       	ldd	r23, Y+4	; 0x04
    379c:	6c 0d       	add	r22, r12
    379e:	7d 1d       	adc	r23, r13
    37a0:	7c 83       	std	Y+4, r23	; 0x04
    37a2:	6b 83       	std	Y+3, r22	; 0x03
    37a4:	73 94       	inc	r7
    37a6:	48 0d       	add	r20, r8
    37a8:	59 1d       	adc	r21, r9
    37aa:	ab 80       	ldd	r10, Y+3	; 0x03
    37ac:	bc 80       	ldd	r11, Y+4	; 0x04
    37ae:	a8 0c       	add	r10, r8
    37b0:	b9 1c       	adc	r11, r9
    37b2:	bc 82       	std	Y+4, r11	; 0x04
    37b4:	ab 82       	std	Y+3, r10	; 0x03
    37b6:	82 0d       	add	r24, r2
    37b8:	93 1d       	adc	r25, r3
    37ba:	74 10       	cpse	r7, r4
    37bc:	9f cf       	rjmp	.-194    	; 0x36fc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3a6>
    37be:	b2 ce       	rjmp	.-668    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    37c0:	65 2d       	mov	r22, r5
    37c2:	70 e0       	ldi	r23, 0x00	; 0
    37c4:	a9 80       	ldd	r10, Y+1	; 0x01
    37c6:	ba 80       	ldd	r11, Y+2	; 0x02
    37c8:	a4 0e       	add	r10, r20
    37ca:	b5 1e       	adc	r11, r21
    37cc:	dc 01       	movw	r26, r24
    37ce:	a6 5c       	subi	r26, 0xC6	; 198
    37d0:	be 4f       	sbci	r27, 0xFE	; 254
    37d2:	20 e8       	ldi	r18, 0x80	; 128
    37d4:	30 e0       	ldi	r19, 0x00	; 0
    37d6:	69 01       	movw	r12, r18
    37d8:	c6 1a       	sub	r12, r22
    37da:	d7 0a       	sbc	r13, r23
    37dc:	86 1a       	sub	r8, r22
    37de:	97 0a       	sbc	r9, r23
    37e0:	88 0c       	add	r8, r8
    37e2:	99 1c       	adc	r9, r9
    37e4:	81 e0       	ldi	r24, 0x01	; 1
    37e6:	90 e0       	ldi	r25, 0x00	; 0
    37e8:	7c 01       	movw	r14, r24
    37ea:	06 2c       	mov	r0, r6
    37ec:	01 c0       	rjmp	.+2      	; 0x37f0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x49a>
    37ee:	ee 0c       	add	r14, r14
    37f0:	0a 94       	dec	r0
    37f2:	ea f7       	brpl	.-6      	; 0x37ee <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x498>
    37f4:	45 2d       	mov	r20, r5
    37f6:	54 2d       	mov	r21, r4
    37f8:	67 2d       	mov	r22, r7
    37fa:	f5 01       	movw	r30, r10
    37fc:	86 01       	movw	r16, r12
    37fe:	94 01       	movw	r18, r8
    3800:	cf 93       	push	r28
    3802:	df 93       	push	r29
    3804:	ed 01       	movw	r28, r26
    3806:	ef 96       	adiw	r28, 0x3f	; 63
    3808:	ef 96       	adiw	r28, 0x3f	; 63
    380a:	22 96       	adiw	r28, 0x02	; 2

0000380c <loop_x>:
    380c:	a5 90       	lpm	r10, Z+
    380e:	c5 90       	lpm	r12, Z+
    3810:	66 20       	and	r6, r6
    3812:	59 f0       	breq	.+22     	; 0x382a <end_second_page>
    3814:	ae 9c       	mul	r10, r14
    3816:	50 01       	movw	r10, r0
    3818:	ce 9c       	mul	r12, r14
    381a:	60 01       	movw	r12, r0
    381c:	67 30       	cpi	r22, 0x07	; 7
    381e:	2c f4       	brge	.+10     	; 0x382a <end_second_page>
    3820:	88 80       	ld	r8, Y
    3822:	d0 94       	com	r13
    3824:	8d 20       	and	r8, r13
    3826:	8b 28       	or	r8, r11
    3828:	89 92       	st	Y+, r8

0000382a <end_second_page>:
    382a:	66 23       	and	r22, r22
    382c:	3a f0       	brmi	.+14     	; 0x383c <skip_first_page>
    382e:	8c 90       	ld	r8, X
    3830:	c0 94       	com	r12
    3832:	8c 20       	and	r8, r12
    3834:	8a 28       	or	r8, r10
    3836:	8d 92       	st	X+, r8
    3838:	0c 94 1f 1c 	jmp	0x383e	; 0x383e <end_first_page>

0000383c <skip_first_page>:
    383c:	11 96       	adiw	r26, 0x01	; 1

0000383e <end_first_page>:
    383e:	4a 95       	dec	r20
    3840:	29 f7       	brne	.-54     	; 0x380c <loop_x>

00003842 <next_loop_y>:
    3842:	5a 95       	dec	r21
    3844:	51 f0       	breq	.+20     	; 0x385a <finished>
    3846:	45 2d       	mov	r20, r5
    3848:	63 95       	inc	r22
    384a:	11 24       	eor	r1, r1
    384c:	e2 0f       	add	r30, r18
    384e:	f1 1d       	adc	r31, r1
    3850:	a0 0f       	add	r26, r16
    3852:	b1 1d       	adc	r27, r1
    3854:	c0 0f       	add	r28, r16
    3856:	d1 1d       	adc	r29, r1
    3858:	d9 cf       	rjmp	.-78     	; 0x380c <loop_x>

0000385a <finished>:
    385a:	df 91       	pop	r29
    385c:	cf 91       	pop	r28
    385e:	11 24       	eor	r1, r1
    3860:	61 ce       	rjmp	.-830    	; 0x3524 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>

00003862 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    3862:	8f 92       	push	r8
    3864:	9f 92       	push	r9
    3866:	af 92       	push	r10
    3868:	bf 92       	push	r11
    386a:	cf 92       	push	r12
    386c:	ef 92       	push	r14
    386e:	0f 93       	push	r16
    3870:	1f 93       	push	r17
    3872:	cf 93       	push	r28
    3874:	df 93       	push	r29
    3876:	e8 01       	movw	r28, r16
    3878:	41 15       	cp	r20, r1
    387a:	51 05       	cpc	r21, r1
    387c:	09 f4       	brne	.+2      	; 0x3880 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    387e:	3d c0       	rjmp	.+122    	; 0x38fa <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3880:	fa 01       	movw	r30, r20
    3882:	04 91       	lpm	r16, Z
    3884:	31 96       	adiw	r30, 0x01	; 1
    3886:	e4 91       	lpm	r30, Z
    3888:	4e 5f       	subi	r20, 0xFE	; 254
    388a:	5f 4f       	sbci	r21, 0xFF	; 255
    388c:	22 23       	and	r18, r18
    388e:	09 f4       	brne	.+2      	; 0x3892 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    3890:	3f c0       	rjmp	.+126    	; 0x3910 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    3892:	a1 e0       	ldi	r26, 0x01	; 1
    3894:	b0 e0       	ldi	r27, 0x00	; 0
    3896:	3e 2f       	mov	r19, r30
    3898:	37 70       	andi	r19, 0x07	; 7
    389a:	09 f4       	brne	.+2      	; 0x389e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    389c:	41 c0       	rjmp	.+130    	; 0x3920 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    389e:	ae 2e       	mov	r10, r30
    38a0:	a6 94       	lsr	r10
    38a2:	a6 94       	lsr	r10
    38a4:	a6 94       	lsr	r10
    38a6:	aa 0e       	add	r10, r26
    38a8:	bb 2e       	mov	r11, r27
    38aa:	b1 1c       	adc	r11, r1
    38ac:	0a 9d       	mul	r16, r10
    38ae:	40 01       	movw	r8, r0
    38b0:	0b 9d       	mul	r16, r11
    38b2:	90 0c       	add	r9, r0
    38b4:	11 24       	eor	r1, r1
    38b6:	a2 2f       	mov	r26, r18
    38b8:	b0 e0       	ldi	r27, 0x00	; 0
    38ba:	f3 e0       	ldi	r31, 0x03	; 3
    38bc:	cf 16       	cp	r12, r31
    38be:	99 f1       	breq	.+102    	; 0x3926 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    38c0:	8a 9e       	mul	r8, r26
    38c2:	90 01       	movw	r18, r0
    38c4:	8b 9e       	mul	r8, r27
    38c6:	30 0d       	add	r19, r0
    38c8:	9a 9e       	mul	r9, r26
    38ca:	30 0d       	add	r19, r0
    38cc:	11 24       	eor	r1, r1
    38ce:	42 0f       	add	r20, r18
    38d0:	53 1f       	adc	r21, r19
    38d2:	20 97       	sbiw	r28, 0x00	; 0
    38d4:	c1 f1       	breq	.+112    	; 0x3946 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    38d6:	e8 9c       	mul	r14, r8
    38d8:	90 01       	movw	r18, r0
    38da:	e9 9c       	mul	r14, r9
    38dc:	30 0d       	add	r19, r0
    38de:	11 24       	eor	r1, r1
    38e0:	c2 0f       	add	r28, r18
    38e2:	d3 1f       	adc	r29, r19
    38e4:	ff ef       	ldi	r31, 0xFF	; 255
    38e6:	cf 12       	cpse	r12, r31
    38e8:	04 c0       	rjmp	.+8      	; 0x38f2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    38ea:	cc 24       	eor	r12, r12
    38ec:	c3 94       	inc	r12
    38ee:	20 97       	sbiw	r28, 0x00	; 0
    38f0:	69 f1       	breq	.+90     	; 0x394c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    38f2:	ee 2e       	mov	r14, r30
    38f4:	9e 01       	movw	r18, r28
    38f6:	0e 94 ab 19 	call	0x3356	; 0x3356 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    38fa:	df 91       	pop	r29
    38fc:	cf 91       	pop	r28
    38fe:	1f 91       	pop	r17
    3900:	0f 91       	pop	r16
    3902:	ef 90       	pop	r14
    3904:	cf 90       	pop	r12
    3906:	bf 90       	pop	r11
    3908:	af 90       	pop	r10
    390a:	9f 90       	pop	r9
    390c:	8f 90       	pop	r8
    390e:	08 95       	ret
    3910:	ee 20       	and	r14, r14
    3912:	41 f3       	breq	.-48     	; 0x38e4 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    3914:	a1 e0       	ldi	r26, 0x01	; 1
    3916:	b0 e0       	ldi	r27, 0x00	; 0
    3918:	3e 2f       	mov	r19, r30
    391a:	37 70       	andi	r19, 0x07	; 7
    391c:	09 f0       	breq	.+2      	; 0x3920 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    391e:	bf cf       	rjmp	.-130    	; 0x389e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3920:	b0 e0       	ldi	r27, 0x00	; 0
    3922:	a0 e0       	ldi	r26, 0x00	; 0
    3924:	bc cf       	rjmp	.-136    	; 0x389e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3926:	aa 0f       	add	r26, r26
    3928:	bb 1f       	adc	r27, r27
    392a:	a8 9d       	mul	r26, r8
    392c:	90 01       	movw	r18, r0
    392e:	a9 9d       	mul	r26, r9
    3930:	30 0d       	add	r19, r0
    3932:	b8 9d       	mul	r27, r8
    3934:	30 0d       	add	r19, r0
    3936:	11 24       	eor	r1, r1
    3938:	42 0f       	add	r20, r18
    393a:	53 1f       	adc	r21, r19
    393c:	ee 2e       	mov	r14, r30
    393e:	9e 01       	movw	r18, r28
    3940:	0e 94 ab 19 	call	0x3356	; 0x3356 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3944:	da cf       	rjmp	.-76     	; 0x38fa <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3946:	2f ef       	ldi	r18, 0xFF	; 255
    3948:	c2 12       	cpse	r12, r18
    394a:	d3 cf       	rjmp	.-90     	; 0x38f2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    394c:	d0 e0       	ldi	r29, 0x00	; 0
    394e:	c0 e0       	ldi	r28, 0x00	; 0
    3950:	22 e0       	ldi	r18, 0x02	; 2
    3952:	c2 2e       	mov	r12, r18
    3954:	ce cf       	rjmp	.-100    	; 0x38f2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00003956 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>:
    3956:	cf 92       	push	r12
    3958:	ef 92       	push	r14
    395a:	0f 93       	push	r16
    395c:	1f 93       	push	r17
    395e:	f9 01       	movw	r30, r18
    3960:	20 2f       	mov	r18, r16
    3962:	cc 24       	eor	r12, r12
    3964:	c3 94       	inc	r12
    3966:	8f 01       	movw	r16, r30
    3968:	0e 94 31 1c 	call	0x3862	; 0x3862 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    396c:	1f 91       	pop	r17
    396e:	0f 91       	pop	r16
    3970:	ef 90       	pop	r14
    3972:	cf 90       	pop	r12
    3974:	08 95       	ret

00003976 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>:
    3976:	cf 92       	push	r12
    3978:	ef 92       	push	r14
    397a:	0f 93       	push	r16
    397c:	1f 93       	push	r17
    397e:	32 e0       	ldi	r19, 0x02	; 2
    3980:	c3 2e       	mov	r12, r19
    3982:	e1 2c       	mov	r14, r1
    3984:	10 e0       	ldi	r17, 0x00	; 0
    3986:	00 e0       	ldi	r16, 0x00	; 0
    3988:	0e 94 31 1c 	call	0x3862	; 0x3862 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    398c:	1f 91       	pop	r17
    398e:	0f 91       	pop	r16
    3990:	ef 90       	pop	r14
    3992:	cf 90       	pop	r12
    3994:	08 95       	ret

00003996 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    3996:	cf 92       	push	r12
    3998:	ef 92       	push	r14
    399a:	0f 93       	push	r16
    399c:	1f 93       	push	r17
    399e:	3a ef       	ldi	r19, 0xFA	; 250
    39a0:	c3 2e       	mov	r12, r19
    39a2:	e1 2c       	mov	r14, r1
    39a4:	10 e0       	ldi	r17, 0x00	; 0
    39a6:	00 e0       	ldi	r16, 0x00	; 0
    39a8:	0e 94 31 1c 	call	0x3862	; 0x3862 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    39ac:	1f 91       	pop	r17
    39ae:	0f 91       	pop	r16
    39b0:	ef 90       	pop	r14
    39b2:	cf 90       	pop	r12
    39b4:	08 95       	ret

000039b6 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>:
    39b6:	cf 92       	push	r12
    39b8:	ef 92       	push	r14
    39ba:	0f 93       	push	r16
    39bc:	1f 93       	push	r17
    39be:	33 e0       	ldi	r19, 0x03	; 3
    39c0:	c3 2e       	mov	r12, r19
    39c2:	e1 2c       	mov	r14, r1
    39c4:	10 e0       	ldi	r17, 0x00	; 0
    39c6:	00 e0       	ldi	r16, 0x00	; 0
    39c8:	0e 94 31 1c 	call	0x3862	; 0x3862 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    39cc:	1f 91       	pop	r17
    39ce:	0f 91       	pop	r16
    39d0:	ef 90       	pop	r14
    39d2:	cf 90       	pop	r12
    39d4:	08 95       	ret

000039d6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    39d6:	2f 92       	push	r2
    39d8:	3f 92       	push	r3
    39da:	4f 92       	push	r4
    39dc:	5f 92       	push	r5
    39de:	6f 92       	push	r6
    39e0:	7f 92       	push	r7
    39e2:	8f 92       	push	r8
    39e4:	9f 92       	push	r9
    39e6:	af 92       	push	r10
    39e8:	bf 92       	push	r11
    39ea:	cf 92       	push	r12
    39ec:	df 92       	push	r13
    39ee:	ef 92       	push	r14
    39f0:	ff 92       	push	r15
    39f2:	0f 93       	push	r16
    39f4:	1f 93       	push	r17
    39f6:	cf 93       	push	r28
    39f8:	df 93       	push	r29
    39fa:	cd b7       	in	r28, 0x3d	; 61
    39fc:	de b7       	in	r29, 0x3e	; 62
    39fe:	61 97       	sbiw	r28, 0x11	; 17
    3a00:	0f b6       	in	r0, 0x3f	; 63
    3a02:	f8 94       	cli
    3a04:	de bf       	out	0x3e, r29	; 62
    3a06:	0f be       	out	0x3f, r0	; 63
    3a08:	cd bf       	out	0x3d, r28	; 61
    3a0a:	fc 01       	movw	r30, r24
    3a0c:	e0 0f       	add	r30, r16
    3a0e:	f1 1d       	adc	r31, r1
    3a10:	1e 16       	cp	r1, r30
    3a12:	1f 06       	cpc	r1, r31
    3a14:	0c f0       	brlt	.+2      	; 0x3a18 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x42>
    3a16:	24 c1       	rjmp	.+584    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3a18:	80 38       	cpi	r24, 0x80	; 128
    3a1a:	91 05       	cpc	r25, r1
    3a1c:	0c f0       	brlt	.+2      	; 0x3a20 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4a>
    3a1e:	20 c1       	rjmp	.+576    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3a20:	db 01       	movw	r26, r22
    3a22:	ae 0d       	add	r26, r14
    3a24:	b1 1d       	adc	r27, r1
    3a26:	1a 16       	cp	r1, r26
    3a28:	1b 06       	cpc	r1, r27
    3a2a:	0c f0       	brlt	.+2      	; 0x3a2e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x58>
    3a2c:	19 c1       	rjmp	.+562    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3a2e:	60 34       	cpi	r22, 0x40	; 64
    3a30:	71 05       	cpc	r23, r1
    3a32:	0c f0       	brlt	.+2      	; 0x3a36 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x60>
    3a34:	15 c1       	rjmp	.+554    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3a36:	41 15       	cp	r20, r1
    3a38:	51 05       	cpc	r21, r1
    3a3a:	09 f4       	brne	.+2      	; 0x3a3e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x68>
    3a3c:	11 c1       	rjmp	.+546    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3a3e:	a6 2f       	mov	r26, r22
    3a40:	a7 70       	andi	r26, 0x07	; 7
    3a42:	5a 2e       	mov	r5, r26
    3a44:	db 01       	movw	r26, r22
    3a46:	77 fd       	sbrc	r23, 7
    3a48:	17 96       	adiw	r26, 0x07	; 7
    3a4a:	b5 95       	asr	r27
    3a4c:	a7 95       	ror	r26
    3a4e:	b5 95       	asr	r27
    3a50:	a7 95       	ror	r26
    3a52:	b5 95       	asr	r27
    3a54:	a7 95       	ror	r26
    3a56:	da 2e       	mov	r13, r26
    3a58:	77 fd       	sbrc	r23, 7
    3a5a:	3d c1       	rjmp	.+634    	; 0x3cd6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x300>
    3a5c:	60 e0       	ldi	r22, 0x00	; 0
    3a5e:	b0 e0       	ldi	r27, 0x00	; 0
    3a60:	a0 e0       	ldi	r26, 0x00	; 0
    3a62:	97 ff       	sbrs	r25, 7
    3a64:	05 c0       	rjmp	.+10     	; 0x3a70 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9a>
    3a66:	aa 27       	eor	r26, r26
    3a68:	bb 27       	eor	r27, r27
    3a6a:	a8 1b       	sub	r26, r24
    3a6c:	b9 0b       	sbc	r27, r25
    3a6e:	6a 2f       	mov	r22, r26
    3a70:	40 2e       	mov	r4, r16
    3a72:	46 1a       	sub	r4, r22
    3a74:	e0 38       	cpi	r30, 0x80	; 128
    3a76:	f1 05       	cpc	r31, r1
    3a78:	0c f0       	brlt	.+2      	; 0x3a7c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3a7a:	15 c1       	rjmp	.+554    	; 0x3ca6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d0>
    3a7c:	ad 2c       	mov	r10, r13
    3a7e:	0d 2c       	mov	r0, r13
    3a80:	00 0c       	add	r0, r0
    3a82:	bb 08       	sbc	r11, r11
    3a84:	fd 2c       	mov	r15, r13
    3a86:	ef ef       	ldi	r30, 0xFF	; 255
    3a88:	de 16       	cp	r13, r30
    3a8a:	0c f4       	brge	.+2      	; 0x3a8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb8>
    3a8c:	15 c1       	rjmp	.+554    	; 0x3cb8 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e2>
    3a8e:	fd 01       	movw	r30, r26
    3a90:	ba 82       	std	Y+2, r11	; 0x02
    3a92:	a9 82       	std	Y+1, r10	; 0x01
    3a94:	10 e0       	ldi	r17, 0x00	; 0
    3a96:	61 e0       	ldi	r22, 0x01	; 1
    3a98:	7e 2d       	mov	r23, r14
    3a9a:	77 70       	andi	r23, 0x07	; 7
    3a9c:	09 f4       	brne	.+2      	; 0x3aa0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3a9e:	01 c1       	rjmp	.+514    	; 0x3ca2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2cc>
    3aa0:	e6 94       	lsr	r14
    3aa2:	e6 94       	lsr	r14
    3aa4:	e6 94       	lsr	r14
    3aa6:	e6 0e       	add	r14, r22
    3aa8:	ae 0c       	add	r10, r14
    3aaa:	b1 1c       	adc	r11, r1
    3aac:	69 e0       	ldi	r22, 0x09	; 9
    3aae:	a6 16       	cp	r10, r22
    3ab0:	b1 04       	cpc	r11, r1
    3ab2:	0c f0       	brlt	.+2      	; 0x3ab6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3ab4:	fd c0       	rjmp	.+506    	; 0x3cb0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2da>
    3ab6:	6e 2d       	mov	r22, r14
    3ab8:	61 1b       	sub	r22, r17
    3aba:	e9 80       	ldd	r14, Y+1	; 0x01
    3abc:	fa 80       	ldd	r15, Y+2	; 0x02
    3abe:	f6 94       	lsr	r15
    3ac0:	fe 2c       	mov	r15, r14
    3ac2:	ee 24       	eor	r14, r14
    3ac4:	f7 94       	ror	r15
    3ac6:	e7 94       	ror	r14
    3ac8:	e8 0e       	add	r14, r24
    3aca:	f9 1e       	adc	r15, r25
    3acc:	ea 0e       	add	r14, r26
    3ace:	fb 1e       	adc	r15, r27
    3ad0:	65 2c       	mov	r6, r5
    3ad2:	05 2c       	mov	r0, r5
    3ad4:	00 0c       	add	r0, r0
    3ad6:	77 08       	sbc	r7, r7
    3ad8:	73 e0       	ldi	r23, 0x03	; 3
    3ada:	5f 01       	movw	r10, r30
    3adc:	c7 16       	cp	r12, r23
    3ade:	09 f4       	brne	.+2      	; 0x3ae2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10c>
    3ae0:	01 c1       	rjmp	.+514    	; 0x3ce4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x30e>
    3ae2:	81 e0       	ldi	r24, 0x01	; 1
    3ae4:	90 e0       	ldi	r25, 0x00	; 0
    3ae6:	9d 87       	std	Y+13, r25	; 0x0d
    3ae8:	8c 87       	std	Y+12, r24	; 0x0c
    3aea:	04 19       	sub	r16, r4
    3aec:	08 9f       	mul	r16, r24
    3aee:	00 2d       	mov	r16, r0
    3af0:	11 24       	eor	r1, r1
    3af2:	a4 0e       	add	r10, r20
    3af4:	b5 1e       	adc	r11, r21
    3af6:	21 15       	cp	r18, r1
    3af8:	31 05       	cpc	r19, r1
    3afa:	09 f4       	brne	.+2      	; 0x3afe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>
    3afc:	fc c0       	rjmp	.+504    	; 0x3cf6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x320>
    3afe:	2e 0f       	add	r18, r30
    3b00:	3f 1f       	adc	r19, r31
    3b02:	66 23       	and	r22, r22
    3b04:	09 f4       	brne	.+2      	; 0x3b08 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    3b06:	ac c0       	rjmp	.+344    	; 0x3c60 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    3b08:	8f ef       	ldi	r24, 0xFF	; 255
    3b0a:	90 e0       	ldi	r25, 0x00	; 0
    3b0c:	05 2c       	mov	r0, r5
    3b0e:	02 c0       	rjmp	.+4      	; 0x3b14 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13e>
    3b10:	88 0f       	add	r24, r24
    3b12:	99 1f       	adc	r25, r25
    3b14:	0a 94       	dec	r0
    3b16:	e2 f7       	brpl	.-8      	; 0x3b10 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13a>
    3b18:	1c 01       	movw	r2, r24
    3b1a:	20 94       	com	r2
    3b1c:	30 94       	com	r3
    3b1e:	3c 82       	std	Y+4, r3	; 0x04
    3b20:	2b 82       	std	Y+3, r2	; 0x03
    3b22:	10 e0       	ldi	r17, 0x00	; 0
    3b24:	80 e8       	ldi	r24, 0x80	; 128
    3b26:	90 e0       	ldi	r25, 0x00	; 0
    3b28:	ac 01       	movw	r20, r24
    3b2a:	44 19       	sub	r20, r4
    3b2c:	51 09       	sbc	r21, r1
    3b2e:	58 87       	std	Y+8, r21	; 0x08
    3b30:	4f 83       	std	Y+7, r20	; 0x07
    3b32:	6d 0d       	add	r22, r13
    3b34:	22 24       	eor	r2, r2
    3b36:	2a 94       	dec	r2
    3b38:	24 0c       	add	r2, r4
    3b3a:	31 2c       	mov	r3, r1
    3b3c:	c1 01       	movw	r24, r2
    3b3e:	01 96       	adiw	r24, 0x01	; 1
    3b40:	9b 87       	std	Y+11, r25	; 0x0b
    3b42:	8a 87       	std	Y+10, r24	; 0x0a
    3b44:	ec 85       	ldd	r30, Y+12	; 0x0c
    3b46:	fd 85       	ldd	r31, Y+13	; 0x0d
    3b48:	8e 9f       	mul	r24, r30
    3b4a:	a0 01       	movw	r20, r0
    3b4c:	8f 9f       	mul	r24, r31
    3b4e:	50 0d       	add	r21, r0
    3b50:	9e 9f       	mul	r25, r30
    3b52:	50 0d       	add	r21, r0
    3b54:	11 24       	eor	r1, r1
    3b56:	5e 83       	std	Y+6, r21	; 0x06
    3b58:	4d 83       	std	Y+5, r20	; 0x05
    3b5a:	a1 01       	movw	r20, r2
    3b5c:	45 5c       	subi	r20, 0xC5	; 197
    3b5e:	5e 4f       	sbci	r21, 0xFE	; 254
    3b60:	49 86       	std	Y+9, r4	; 0x09
    3b62:	3a 83       	std	Y+2, r19	; 0x02
    3b64:	29 83       	std	Y+1, r18	; 0x01
    3b66:	46 2e       	mov	r4, r22
    3b68:	ff 87       	std	Y+15, r31	; 0x0f
    3b6a:	ee 87       	std	Y+14, r30	; 0x0e
    3b6c:	3c 2d       	mov	r19, r12
    3b6e:	5d 87       	std	Y+13, r21	; 0x0d
    3b70:	4c 87       	std	Y+12, r20	; 0x0c
    3b72:	35 2c       	mov	r3, r5
    3b74:	5d 2c       	mov	r5, r13
    3b76:	68 01       	movw	r12, r16
    3b78:	59 85       	ldd	r21, Y+9	; 0x09
    3b7a:	55 23       	and	r21, r21
    3b7c:	09 f4       	brne	.+2      	; 0x3b80 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1aa>
    3b7e:	61 c0       	rjmp	.+194    	; 0x3c42 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26c>
    3b80:	d7 01       	movw	r26, r14
    3b82:	a6 5c       	subi	r26, 0xC6	; 198
    3b84:	be 4f       	sbci	r27, 0xFE	; 254
    3b86:	0c 85       	ldd	r16, Y+12	; 0x0c
    3b88:	1d 85       	ldd	r17, Y+13	; 0x0d
    3b8a:	0e 0d       	add	r16, r14
    3b8c:	1f 1d       	adc	r17, r15
    3b8e:	69 81       	ldd	r22, Y+1	; 0x01
    3b90:	7a 81       	ldd	r23, Y+2	; 0x02
    3b92:	a5 01       	movw	r20, r10
    3b94:	84 2c       	mov	r8, r4
    3b96:	43 2c       	mov	r4, r3
    3b98:	33 c0       	rjmp	.+102    	; 0x3c00 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22a>
    3b9a:	3b 3f       	cpi	r19, 0xFB	; 251
    3b9c:	09 f4       	brne	.+2      	; 0x3ba0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ca>
    3b9e:	79 c0       	rjmp	.+242    	; 0x3c92 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2bc>
    3ba0:	fb 01       	movw	r30, r22
    3ba2:	24 91       	lpm	r18, Z
    3ba4:	e2 2f       	mov	r30, r18
    3ba6:	f0 e0       	ldi	r31, 0x00	; 0
    3ba8:	06 2c       	mov	r0, r6
    3baa:	02 c0       	rjmp	.+4      	; 0x3bb0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1da>
    3bac:	ee 0f       	add	r30, r30
    3bae:	ff 1f       	adc	r31, r31
    3bb0:	0a 94       	dec	r0
    3bb2:	e2 f7       	brpl	.-8      	; 0x3bac <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1d6>
    3bb4:	1f 01       	movw	r2, r30
    3bb6:	20 94       	com	r2
    3bb8:	30 94       	com	r3
    3bba:	39 8a       	std	Y+17, r3	; 0x11
    3bbc:	28 8a       	std	Y+16, r2	; 0x10
    3bbe:	57 fc       	sbrc	r5, 7
    3bc0:	05 c0       	rjmp	.+10     	; 0x3bcc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    3bc2:	9c 90       	ld	r9, X
    3bc4:	38 88       	ldd	r3, Y+16	; 0x10
    3bc6:	93 20       	and	r9, r3
    3bc8:	98 2a       	or	r9, r24
    3bca:	9c 92       	st	X, r9
    3bcc:	44 20       	and	r4, r4
    3bce:	71 f0       	breq	.+28     	; 0x3bec <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3bd0:	26 e0       	ldi	r18, 0x06	; 6
    3bd2:	25 15       	cp	r18, r5
    3bd4:	5c f0       	brlt	.+22     	; 0x3bec <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    3bd6:	1d 01       	movw	r2, r26
    3bd8:	e0 e8       	ldi	r30, 0x80	; 128
    3bda:	2e 0e       	add	r2, r30
    3bdc:	31 1c       	adc	r3, r1
    3bde:	f1 01       	movw	r30, r2
    3be0:	80 81       	ld	r24, Z
    3be2:	f9 89       	ldd	r31, Y+17	; 0x11
    3be4:	8f 23       	and	r24, r31
    3be6:	89 2b       	or	r24, r25
    3be8:	f1 01       	movw	r30, r2
    3bea:	80 83       	st	Z, r24
    3bec:	2e 84       	ldd	r2, Y+14	; 0x0e
    3bee:	3f 84       	ldd	r3, Y+15	; 0x0f
    3bf0:	62 0d       	add	r22, r2
    3bf2:	73 1d       	adc	r23, r3
    3bf4:	42 0d       	add	r20, r2
    3bf6:	53 1d       	adc	r21, r3
    3bf8:	11 96       	adiw	r26, 0x01	; 1
    3bfa:	0a 17       	cp	r16, r26
    3bfc:	1b 07       	cpc	r17, r27
    3bfe:	89 f0       	breq	.+34     	; 0x3c22 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x24c>
    3c00:	fa 01       	movw	r30, r20
    3c02:	84 91       	lpm	r24, Z
    3c04:	90 e0       	ldi	r25, 0x00	; 0
    3c06:	06 2c       	mov	r0, r6
    3c08:	02 c0       	rjmp	.+4      	; 0x3c0e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    3c0a:	88 0f       	add	r24, r24
    3c0c:	99 1f       	adc	r25, r25
    3c0e:	0a 94       	dec	r0
    3c10:	e2 f7       	brpl	.-8      	; 0x3c0a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x234>
    3c12:	32 30       	cpi	r19, 0x02	; 2
    3c14:	09 f0       	breq	.+2      	; 0x3c18 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x242>
    3c16:	c1 cf       	rjmp	.-126    	; 0x3b9a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c4>
    3c18:	2b 80       	ldd	r2, Y+3	; 0x03
    3c1a:	3c 80       	ldd	r3, Y+4	; 0x04
    3c1c:	39 8a       	std	Y+17, r3	; 0x11
    3c1e:	28 8a       	std	Y+16, r2	; 0x10
    3c20:	ce cf       	rjmp	.-100    	; 0x3bbe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3c22:	34 2c       	mov	r3, r4
    3c24:	48 2c       	mov	r4, r8
    3c26:	4a 85       	ldd	r20, Y+10	; 0x0a
    3c28:	5b 85       	ldd	r21, Y+11	; 0x0b
    3c2a:	e4 0e       	add	r14, r20
    3c2c:	f5 1e       	adc	r15, r21
    3c2e:	69 81       	ldd	r22, Y+1	; 0x01
    3c30:	7a 81       	ldd	r23, Y+2	; 0x02
    3c32:	8d 81       	ldd	r24, Y+5	; 0x05
    3c34:	9e 81       	ldd	r25, Y+6	; 0x06
    3c36:	68 0f       	add	r22, r24
    3c38:	79 1f       	adc	r23, r25
    3c3a:	7a 83       	std	Y+2, r23	; 0x02
    3c3c:	69 83       	std	Y+1, r22	; 0x01
    3c3e:	a8 0e       	add	r10, r24
    3c40:	b9 1e       	adc	r11, r25
    3c42:	53 94       	inc	r5
    3c44:	ac 0c       	add	r10, r12
    3c46:	bd 1c       	adc	r11, r13
    3c48:	49 81       	ldd	r20, Y+1	; 0x01
    3c4a:	5a 81       	ldd	r21, Y+2	; 0x02
    3c4c:	4c 0d       	add	r20, r12
    3c4e:	5d 1d       	adc	r21, r13
    3c50:	5a 83       	std	Y+2, r21	; 0x02
    3c52:	49 83       	std	Y+1, r20	; 0x01
    3c54:	6f 81       	ldd	r22, Y+7	; 0x07
    3c56:	78 85       	ldd	r23, Y+8	; 0x08
    3c58:	e6 0e       	add	r14, r22
    3c5a:	f7 1e       	adc	r15, r23
    3c5c:	54 10       	cpse	r5, r4
    3c5e:	8c cf       	rjmp	.-232    	; 0x3b78 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1a2>
    3c60:	61 96       	adiw	r28, 0x11	; 17
    3c62:	0f b6       	in	r0, 0x3f	; 63
    3c64:	f8 94       	cli
    3c66:	de bf       	out	0x3e, r29	; 62
    3c68:	0f be       	out	0x3f, r0	; 63
    3c6a:	cd bf       	out	0x3d, r28	; 61
    3c6c:	df 91       	pop	r29
    3c6e:	cf 91       	pop	r28
    3c70:	1f 91       	pop	r17
    3c72:	0f 91       	pop	r16
    3c74:	ff 90       	pop	r15
    3c76:	ef 90       	pop	r14
    3c78:	df 90       	pop	r13
    3c7a:	cf 90       	pop	r12
    3c7c:	bf 90       	pop	r11
    3c7e:	af 90       	pop	r10
    3c80:	9f 90       	pop	r9
    3c82:	8f 90       	pop	r8
    3c84:	7f 90       	pop	r7
    3c86:	6f 90       	pop	r6
    3c88:	5f 90       	pop	r5
    3c8a:	4f 90       	pop	r4
    3c8c:	3f 90       	pop	r3
    3c8e:	2f 90       	pop	r2
    3c90:	08 95       	ret
    3c92:	1c 01       	movw	r2, r24
    3c94:	20 94       	com	r2
    3c96:	30 94       	com	r3
    3c98:	39 8a       	std	Y+17, r3	; 0x11
    3c9a:	28 8a       	std	Y+16, r2	; 0x10
    3c9c:	90 e0       	ldi	r25, 0x00	; 0
    3c9e:	80 e0       	ldi	r24, 0x00	; 0
    3ca0:	8e cf       	rjmp	.-228    	; 0x3bbe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    3ca2:	60 e0       	ldi	r22, 0x00	; 0
    3ca4:	fd ce       	rjmp	.-518    	; 0x3aa0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    3ca6:	70 e8       	ldi	r23, 0x80	; 128
    3ca8:	47 2e       	mov	r4, r23
    3caa:	48 1a       	sub	r4, r24
    3cac:	46 1a       	sub	r4, r22
    3cae:	e6 ce       	rjmp	.-564    	; 0x3a7c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    3cb0:	68 e0       	ldi	r22, 0x08	; 8
    3cb2:	e6 2e       	mov	r14, r22
    3cb4:	ef 18       	sub	r14, r15
    3cb6:	ff ce       	rjmp	.-514    	; 0x3ab6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    3cb8:	1a 2d       	mov	r17, r10
    3cba:	10 95       	com	r17
    3cbc:	d1 0e       	add	r13, r17
    3cbe:	2d 2c       	mov	r2, r13
    3cc0:	0d 2c       	mov	r0, r13
    3cc2:	00 0c       	add	r0, r0
    3cc4:	33 08       	sbc	r3, r3
    3cc6:	3a 82       	std	Y+2, r3	; 0x02
    3cc8:	29 82       	std	Y+1, r2	; 0x01
    3cca:	fd 01       	movw	r30, r26
    3ccc:	01 9f       	mul	r16, r17
    3cce:	e0 0d       	add	r30, r0
    3cd0:	f1 1d       	adc	r31, r1
    3cd2:	11 24       	eor	r1, r1
    3cd4:	e0 ce       	rjmp	.-576    	; 0x3a96 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xc0>
    3cd6:	55 20       	and	r5, r5
    3cd8:	09 f4       	brne	.+2      	; 0x3cdc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x306>
    3cda:	c0 ce       	rjmp	.-640    	; 0x3a5c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    3cdc:	dd 24       	eor	r13, r13
    3cde:	da 94       	dec	r13
    3ce0:	da 0e       	add	r13, r26
    3ce2:	bc ce       	rjmp	.-648    	; 0x3a5c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    3ce4:	aa 0c       	add	r10, r10
    3ce6:	bb 1c       	adc	r11, r11
    3ce8:	f5 01       	movw	r30, r10
    3cea:	31 96       	adiw	r30, 0x01	; 1
    3cec:	82 e0       	ldi	r24, 0x02	; 2
    3cee:	90 e0       	ldi	r25, 0x00	; 0
    3cf0:	9d 87       	std	Y+13, r25	; 0x0d
    3cf2:	8c 87       	std	Y+12, r24	; 0x0c
    3cf4:	fa ce       	rjmp	.-524    	; 0x3aea <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x114>
    3cf6:	9a 01       	movw	r18, r20
    3cf8:	02 cf       	rjmp	.-508    	; 0x3afe <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>

00003cfa <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    3cfa:	8f 92       	push	r8
    3cfc:	9f 92       	push	r9
    3cfe:	af 92       	push	r10
    3d00:	bf 92       	push	r11
    3d02:	cf 92       	push	r12
    3d04:	ef 92       	push	r14
    3d06:	0f 93       	push	r16
    3d08:	1f 93       	push	r17
    3d0a:	cf 93       	push	r28
    3d0c:	df 93       	push	r29
    3d0e:	e8 01       	movw	r28, r16
    3d10:	41 15       	cp	r20, r1
    3d12:	51 05       	cpc	r21, r1
    3d14:	09 f4       	brne	.+2      	; 0x3d18 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    3d16:	3d c0       	rjmp	.+122    	; 0x3d92 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3d18:	fa 01       	movw	r30, r20
    3d1a:	04 91       	lpm	r16, Z
    3d1c:	31 96       	adiw	r30, 0x01	; 1
    3d1e:	e4 91       	lpm	r30, Z
    3d20:	4e 5f       	subi	r20, 0xFE	; 254
    3d22:	5f 4f       	sbci	r21, 0xFF	; 255
    3d24:	22 23       	and	r18, r18
    3d26:	09 f4       	brne	.+2      	; 0x3d2a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    3d28:	3f c0       	rjmp	.+126    	; 0x3da8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    3d2a:	a1 e0       	ldi	r26, 0x01	; 1
    3d2c:	b0 e0       	ldi	r27, 0x00	; 0
    3d2e:	3e 2f       	mov	r19, r30
    3d30:	37 70       	andi	r19, 0x07	; 7
    3d32:	09 f4       	brne	.+2      	; 0x3d36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3d34:	41 c0       	rjmp	.+130    	; 0x3db8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3d36:	ae 2e       	mov	r10, r30
    3d38:	a6 94       	lsr	r10
    3d3a:	a6 94       	lsr	r10
    3d3c:	a6 94       	lsr	r10
    3d3e:	aa 0e       	add	r10, r26
    3d40:	bb 2e       	mov	r11, r27
    3d42:	b1 1c       	adc	r11, r1
    3d44:	0a 9d       	mul	r16, r10
    3d46:	40 01       	movw	r8, r0
    3d48:	0b 9d       	mul	r16, r11
    3d4a:	90 0c       	add	r9, r0
    3d4c:	11 24       	eor	r1, r1
    3d4e:	a2 2f       	mov	r26, r18
    3d50:	b0 e0       	ldi	r27, 0x00	; 0
    3d52:	f3 e0       	ldi	r31, 0x03	; 3
    3d54:	cf 16       	cp	r12, r31
    3d56:	99 f1       	breq	.+102    	; 0x3dbe <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    3d58:	8a 9e       	mul	r8, r26
    3d5a:	90 01       	movw	r18, r0
    3d5c:	8b 9e       	mul	r8, r27
    3d5e:	30 0d       	add	r19, r0
    3d60:	9a 9e       	mul	r9, r26
    3d62:	30 0d       	add	r19, r0
    3d64:	11 24       	eor	r1, r1
    3d66:	42 0f       	add	r20, r18
    3d68:	53 1f       	adc	r21, r19
    3d6a:	20 97       	sbiw	r28, 0x00	; 0
    3d6c:	c1 f1       	breq	.+112    	; 0x3dde <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    3d6e:	e8 9c       	mul	r14, r8
    3d70:	90 01       	movw	r18, r0
    3d72:	e9 9c       	mul	r14, r9
    3d74:	30 0d       	add	r19, r0
    3d76:	11 24       	eor	r1, r1
    3d78:	c2 0f       	add	r28, r18
    3d7a:	d3 1f       	adc	r29, r19
    3d7c:	ff ef       	ldi	r31, 0xFF	; 255
    3d7e:	cf 12       	cpse	r12, r31
    3d80:	04 c0       	rjmp	.+8      	; 0x3d8a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3d82:	cc 24       	eor	r12, r12
    3d84:	c3 94       	inc	r12
    3d86:	20 97       	sbiw	r28, 0x00	; 0
    3d88:	69 f1       	breq	.+90     	; 0x3de4 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    3d8a:	ee 2e       	mov	r14, r30
    3d8c:	9e 01       	movw	r18, r28
    3d8e:	0e 94 eb 1c 	call	0x39d6	; 0x39d6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3d92:	df 91       	pop	r29
    3d94:	cf 91       	pop	r28
    3d96:	1f 91       	pop	r17
    3d98:	0f 91       	pop	r16
    3d9a:	ef 90       	pop	r14
    3d9c:	cf 90       	pop	r12
    3d9e:	bf 90       	pop	r11
    3da0:	af 90       	pop	r10
    3da2:	9f 90       	pop	r9
    3da4:	8f 90       	pop	r8
    3da6:	08 95       	ret
    3da8:	ee 20       	and	r14, r14
    3daa:	41 f3       	breq	.-48     	; 0x3d7c <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    3dac:	a1 e0       	ldi	r26, 0x01	; 1
    3dae:	b0 e0       	ldi	r27, 0x00	; 0
    3db0:	3e 2f       	mov	r19, r30
    3db2:	37 70       	andi	r19, 0x07	; 7
    3db4:	09 f0       	breq	.+2      	; 0x3db8 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    3db6:	bf cf       	rjmp	.-130    	; 0x3d36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3db8:	b0 e0       	ldi	r27, 0x00	; 0
    3dba:	a0 e0       	ldi	r26, 0x00	; 0
    3dbc:	bc cf       	rjmp	.-136    	; 0x3d36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    3dbe:	aa 0f       	add	r26, r26
    3dc0:	bb 1f       	adc	r27, r27
    3dc2:	a8 9d       	mul	r26, r8
    3dc4:	90 01       	movw	r18, r0
    3dc6:	a9 9d       	mul	r26, r9
    3dc8:	30 0d       	add	r19, r0
    3dca:	b8 9d       	mul	r27, r8
    3dcc:	30 0d       	add	r19, r0
    3dce:	11 24       	eor	r1, r1
    3dd0:	42 0f       	add	r20, r18
    3dd2:	53 1f       	adc	r21, r19
    3dd4:	ee 2e       	mov	r14, r30
    3dd6:	9e 01       	movw	r18, r28
    3dd8:	0e 94 eb 1c 	call	0x39d6	; 0x39d6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    3ddc:	da cf       	rjmp	.-76     	; 0x3d92 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    3dde:	2f ef       	ldi	r18, 0xFF	; 255
    3de0:	c2 12       	cpse	r12, r18
    3de2:	d3 cf       	rjmp	.-90     	; 0x3d8a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    3de4:	d0 e0       	ldi	r29, 0x00	; 0
    3de6:	c0 e0       	ldi	r28, 0x00	; 0
    3de8:	22 e0       	ldi	r18, 0x02	; 2
    3dea:	c2 2e       	mov	r12, r18
    3dec:	ce cf       	rjmp	.-100    	; 0x3d8a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00003dee <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>:
    3dee:	cf 92       	push	r12
    3df0:	ef 92       	push	r14
    3df2:	0f 93       	push	r16
    3df4:	1f 93       	push	r17
    3df6:	3b ef       	ldi	r19, 0xFB	; 251
    3df8:	c3 2e       	mov	r12, r19
    3dfa:	e1 2c       	mov	r14, r1
    3dfc:	10 e0       	ldi	r17, 0x00	; 0
    3dfe:	00 e0       	ldi	r16, 0x00	; 0
    3e00:	0e 94 7d 1e 	call	0x3cfa	; 0x3cfa <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3e04:	1f 91       	pop	r17
    3e06:	0f 91       	pop	r16
    3e08:	ef 90       	pop	r14
    3e0a:	cf 90       	pop	r12
    3e0c:	08 95       	ret

00003e0e <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    3e0e:	cf 92       	push	r12
    3e10:	ef 92       	push	r14
    3e12:	0f 93       	push	r16
    3e14:	1f 93       	push	r17
    3e16:	3a ef       	ldi	r19, 0xFA	; 250
    3e18:	c3 2e       	mov	r12, r19
    3e1a:	e1 2c       	mov	r14, r1
    3e1c:	10 e0       	ldi	r17, 0x00	; 0
    3e1e:	00 e0       	ldi	r16, 0x00	; 0
    3e20:	0e 94 7d 1e 	call	0x3cfa	; 0x3cfa <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    3e24:	1f 91       	pop	r17
    3e26:	0f 91       	pop	r16
    3e28:	ef 90       	pop	r14
    3e2a:	cf 90       	pop	r12
    3e2c:	08 95       	ret

00003e2e <Print::write(unsigned char const*, unsigned int)>:
    3e2e:	cf 92       	push	r12
    3e30:	df 92       	push	r13
    3e32:	ef 92       	push	r14
    3e34:	ff 92       	push	r15
    3e36:	0f 93       	push	r16
    3e38:	1f 93       	push	r17
    3e3a:	cf 93       	push	r28
    3e3c:	df 93       	push	r29
    3e3e:	41 15       	cp	r20, r1
    3e40:	51 05       	cpc	r21, r1
    3e42:	09 f1       	breq	.+66     	; 0x3e86 <Print::write(unsigned char const*, unsigned int)+0x58>
    3e44:	6a 01       	movw	r12, r20
    3e46:	8c 01       	movw	r16, r24
    3e48:	7b 01       	movw	r14, r22
    3e4a:	d0 e0       	ldi	r29, 0x00	; 0
    3e4c:	c0 e0       	ldi	r28, 0x00	; 0
    3e4e:	04 c0       	rjmp	.+8      	; 0x3e58 <Print::write(unsigned char const*, unsigned int)+0x2a>
    3e50:	21 96       	adiw	r28, 0x01	; 1
    3e52:	cc 16       	cp	r12, r28
    3e54:	dd 06       	cpc	r13, r29
    3e56:	69 f0       	breq	.+26     	; 0x3e72 <Print::write(unsigned char const*, unsigned int)+0x44>
    3e58:	d7 01       	movw	r26, r14
    3e5a:	6d 91       	ld	r22, X+
    3e5c:	7d 01       	movw	r14, r26
    3e5e:	d8 01       	movw	r26, r16
    3e60:	ed 91       	ld	r30, X+
    3e62:	fc 91       	ld	r31, X
    3e64:	01 90       	ld	r0, Z+
    3e66:	f0 81       	ld	r31, Z
    3e68:	e0 2d       	mov	r30, r0
    3e6a:	c8 01       	movw	r24, r16
    3e6c:	09 95       	icall
    3e6e:	89 2b       	or	r24, r25
    3e70:	79 f7       	brne	.-34     	; 0x3e50 <Print::write(unsigned char const*, unsigned int)+0x22>
    3e72:	ce 01       	movw	r24, r28
    3e74:	df 91       	pop	r29
    3e76:	cf 91       	pop	r28
    3e78:	1f 91       	pop	r17
    3e7a:	0f 91       	pop	r16
    3e7c:	ff 90       	pop	r15
    3e7e:	ef 90       	pop	r14
    3e80:	df 90       	pop	r13
    3e82:	cf 90       	pop	r12
    3e84:	08 95       	ret
    3e86:	d0 e0       	ldi	r29, 0x00	; 0
    3e88:	c0 e0       	ldi	r28, 0x00	; 0
    3e8a:	f3 cf       	rjmp	.-26     	; 0x3e72 <Print::write(unsigned char const*, unsigned int)+0x44>

00003e8c <Print::print(__FlashStringHelper const*)>:
    3e8c:	ef 92       	push	r14
    3e8e:	ff 92       	push	r15
    3e90:	0f 93       	push	r16
    3e92:	1f 93       	push	r17
    3e94:	cf 93       	push	r28
    3e96:	df 93       	push	r29
    3e98:	fb 01       	movw	r30, r22
    3e9a:	64 91       	lpm	r22, Z
    3e9c:	66 23       	and	r22, r22
    3e9e:	f1 f0       	breq	.+60     	; 0x3edc <Print::print(__FlashStringHelper const*)+0x50>
    3ea0:	7f 01       	movw	r14, r30
    3ea2:	8c 01       	movw	r16, r24
    3ea4:	d0 e0       	ldi	r29, 0x00	; 0
    3ea6:	c0 e0       	ldi	r28, 0x00	; 0
    3ea8:	07 c0       	rjmp	.+14     	; 0x3eb8 <Print::print(__FlashStringHelper const*)+0x2c>
    3eaa:	21 96       	adiw	r28, 0x01	; 1
    3eac:	fe 01       	movw	r30, r28
    3eae:	ee 0d       	add	r30, r14
    3eb0:	ff 1d       	adc	r31, r15
    3eb2:	64 91       	lpm	r22, Z
    3eb4:	66 23       	and	r22, r22
    3eb6:	51 f0       	breq	.+20     	; 0x3ecc <Print::print(__FlashStringHelper const*)+0x40>
    3eb8:	d8 01       	movw	r26, r16
    3eba:	ed 91       	ld	r30, X+
    3ebc:	fc 91       	ld	r31, X
    3ebe:	01 90       	ld	r0, Z+
    3ec0:	f0 81       	ld	r31, Z
    3ec2:	e0 2d       	mov	r30, r0
    3ec4:	c8 01       	movw	r24, r16
    3ec6:	09 95       	icall
    3ec8:	89 2b       	or	r24, r25
    3eca:	79 f7       	brne	.-34     	; 0x3eaa <Print::print(__FlashStringHelper const*)+0x1e>
    3ecc:	ce 01       	movw	r24, r28
    3ece:	df 91       	pop	r29
    3ed0:	cf 91       	pop	r28
    3ed2:	1f 91       	pop	r17
    3ed4:	0f 91       	pop	r16
    3ed6:	ff 90       	pop	r15
    3ed8:	ef 90       	pop	r14
    3eda:	08 95       	ret
    3edc:	d0 e0       	ldi	r29, 0x00	; 0
    3ede:	c0 e0       	ldi	r28, 0x00	; 0
    3ee0:	f5 cf       	rjmp	.-22     	; 0x3ecc <Print::print(__FlashStringHelper const*)+0x40>

00003ee2 <Print::printNumber(unsigned long, unsigned char)>:
    3ee2:	8f 92       	push	r8
    3ee4:	9f 92       	push	r9
    3ee6:	af 92       	push	r10
    3ee8:	bf 92       	push	r11
    3eea:	ef 92       	push	r14
    3eec:	ff 92       	push	r15
    3eee:	0f 93       	push	r16
    3ef0:	1f 93       	push	r17
    3ef2:	cf 93       	push	r28
    3ef4:	df 93       	push	r29
    3ef6:	cd b7       	in	r28, 0x3d	; 61
    3ef8:	de b7       	in	r29, 0x3e	; 62
    3efa:	a1 97       	sbiw	r28, 0x21	; 33
    3efc:	0f b6       	in	r0, 0x3f	; 63
    3efe:	f8 94       	cli
    3f00:	de bf       	out	0x3e, r29	; 62
    3f02:	0f be       	out	0x3f, r0	; 63
    3f04:	cd bf       	out	0x3d, r28	; 61
    3f06:	7c 01       	movw	r14, r24
    3f08:	fa 01       	movw	r30, r20
    3f0a:	cb 01       	movw	r24, r22
    3f0c:	19 a2       	std	Y+33, r1	; 0x21
    3f0e:	22 30       	cpi	r18, 0x02	; 2
    3f10:	08 f4       	brcc	.+2      	; 0x3f14 <Print::printNumber(unsigned long, unsigned char)+0x32>
    3f12:	2a e0       	ldi	r18, 0x0A	; 10
    3f14:	82 2e       	mov	r8, r18
    3f16:	91 2c       	mov	r9, r1
    3f18:	b1 2c       	mov	r11, r1
    3f1a:	a1 2c       	mov	r10, r1
    3f1c:	8e 01       	movw	r16, r28
    3f1e:	0f 5d       	subi	r16, 0xDF	; 223
    3f20:	1f 4f       	sbci	r17, 0xFF	; 255
    3f22:	08 c0       	rjmp	.+16     	; 0x3f34 <Print::printNumber(unsigned long, unsigned char)+0x52>
    3f24:	60 5d       	subi	r22, 0xD0	; 208
    3f26:	d8 01       	movw	r26, r16
    3f28:	6e 93       	st	-X, r22
    3f2a:	8d 01       	movw	r16, r26
    3f2c:	23 2b       	or	r18, r19
    3f2e:	24 2b       	or	r18, r20
    3f30:	25 2b       	or	r18, r21
    3f32:	89 f0       	breq	.+34     	; 0x3f56 <Print::printNumber(unsigned long, unsigned char)+0x74>
    3f34:	bf 01       	movw	r22, r30
    3f36:	a5 01       	movw	r20, r10
    3f38:	94 01       	movw	r18, r8
    3f3a:	0e 94 83 21 	call	0x4306	; 0x4306 <__udivmodsi4>
    3f3e:	f9 01       	movw	r30, r18
    3f40:	ca 01       	movw	r24, r20
    3f42:	6a 30       	cpi	r22, 0x0A	; 10
    3f44:	7c f3       	brlt	.-34     	; 0x3f24 <Print::printNumber(unsigned long, unsigned char)+0x42>
    3f46:	69 5c       	subi	r22, 0xC9	; 201
    3f48:	d8 01       	movw	r26, r16
    3f4a:	6e 93       	st	-X, r22
    3f4c:	8d 01       	movw	r16, r26
    3f4e:	23 2b       	or	r18, r19
    3f50:	24 2b       	or	r18, r20
    3f52:	25 2b       	or	r18, r21
    3f54:	79 f7       	brne	.-34     	; 0x3f34 <Print::printNumber(unsigned long, unsigned char)+0x52>
    3f56:	90 e0       	ldi	r25, 0x00	; 0
    3f58:	80 e0       	ldi	r24, 0x00	; 0
    3f5a:	10 97       	sbiw	r26, 0x00	; 0
    3f5c:	89 f0       	breq	.+34     	; 0x3f80 <Print::printNumber(unsigned long, unsigned char)+0x9e>
    3f5e:	fd 01       	movw	r30, r26
    3f60:	01 90       	ld	r0, Z+
    3f62:	00 20       	and	r0, r0
    3f64:	e9 f7       	brne	.-6      	; 0x3f60 <Print::printNumber(unsigned long, unsigned char)+0x7e>
    3f66:	31 97       	sbiw	r30, 0x01	; 1
    3f68:	af 01       	movw	r20, r30
    3f6a:	4a 1b       	sub	r20, r26
    3f6c:	5b 0b       	sbc	r21, r27
    3f6e:	d7 01       	movw	r26, r14
    3f70:	ed 91       	ld	r30, X+
    3f72:	fc 91       	ld	r31, X
    3f74:	02 80       	ldd	r0, Z+2	; 0x02
    3f76:	f3 81       	ldd	r31, Z+3	; 0x03
    3f78:	e0 2d       	mov	r30, r0
    3f7a:	b8 01       	movw	r22, r16
    3f7c:	c7 01       	movw	r24, r14
    3f7e:	09 95       	icall
    3f80:	a1 96       	adiw	r28, 0x21	; 33
    3f82:	0f b6       	in	r0, 0x3f	; 63
    3f84:	f8 94       	cli
    3f86:	de bf       	out	0x3e, r29	; 62
    3f88:	0f be       	out	0x3f, r0	; 63
    3f8a:	cd bf       	out	0x3d, r28	; 61
    3f8c:	df 91       	pop	r29
    3f8e:	cf 91       	pop	r28
    3f90:	1f 91       	pop	r17
    3f92:	0f 91       	pop	r16
    3f94:	ff 90       	pop	r15
    3f96:	ef 90       	pop	r14
    3f98:	bf 90       	pop	r11
    3f9a:	af 90       	pop	r10
    3f9c:	9f 90       	pop	r9
    3f9e:	8f 90       	pop	r8
    3fa0:	08 95       	ret

00003fa2 <Print::print(long, int)>:
    3fa2:	cf 92       	push	r12
    3fa4:	df 92       	push	r13
    3fa6:	ef 92       	push	r14
    3fa8:	ff 92       	push	r15
    3faa:	0f 93       	push	r16
    3fac:	1f 93       	push	r17
    3fae:	cf 93       	push	r28
    3fb0:	df 93       	push	r29
    3fb2:	21 15       	cp	r18, r1
    3fb4:	31 05       	cpc	r19, r1
    3fb6:	81 f0       	breq	.+32     	; 0x3fd8 <Print::print(long, int)+0x36>
    3fb8:	2a 30       	cpi	r18, 0x0A	; 10
    3fba:	31 05       	cpc	r19, r1
    3fbc:	19 f4       	brne	.+6      	; 0x3fc4 <Print::print(long, int)+0x22>
    3fbe:	2a e0       	ldi	r18, 0x0A	; 10
    3fc0:	77 fd       	sbrc	r23, 7
    3fc2:	1a c0       	rjmp	.+52     	; 0x3ff8 <Print::print(long, int)+0x56>
    3fc4:	df 91       	pop	r29
    3fc6:	cf 91       	pop	r28
    3fc8:	1f 91       	pop	r17
    3fca:	0f 91       	pop	r16
    3fcc:	ff 90       	pop	r15
    3fce:	ef 90       	pop	r14
    3fd0:	df 90       	pop	r13
    3fd2:	cf 90       	pop	r12
    3fd4:	0c 94 71 1f 	jmp	0x3ee2	; 0x3ee2 <Print::printNumber(unsigned long, unsigned char)>
    3fd8:	dc 01       	movw	r26, r24
    3fda:	ed 91       	ld	r30, X+
    3fdc:	fc 91       	ld	r31, X
    3fde:	01 90       	ld	r0, Z+
    3fe0:	f0 81       	ld	r31, Z
    3fe2:	e0 2d       	mov	r30, r0
    3fe4:	64 2f       	mov	r22, r20
    3fe6:	df 91       	pop	r29
    3fe8:	cf 91       	pop	r28
    3fea:	1f 91       	pop	r17
    3fec:	0f 91       	pop	r16
    3fee:	ff 90       	pop	r15
    3ff0:	ef 90       	pop	r14
    3ff2:	df 90       	pop	r13
    3ff4:	cf 90       	pop	r12
    3ff6:	09 94       	ijmp
    3ff8:	6a 01       	movw	r12, r20
    3ffa:	7b 01       	movw	r14, r22
    3ffc:	ec 01       	movw	r28, r24
    3ffe:	e8 81       	ld	r30, Y
    4000:	f9 81       	ldd	r31, Y+1	; 0x01
    4002:	01 90       	ld	r0, Z+
    4004:	f0 81       	ld	r31, Z
    4006:	e0 2d       	mov	r30, r0
    4008:	6d e2       	ldi	r22, 0x2D	; 45
    400a:	09 95       	icall
    400c:	8c 01       	movw	r16, r24
    400e:	44 27       	eor	r20, r20
    4010:	55 27       	eor	r21, r21
    4012:	ba 01       	movw	r22, r20
    4014:	4c 19       	sub	r20, r12
    4016:	5d 09       	sbc	r21, r13
    4018:	6e 09       	sbc	r22, r14
    401a:	7f 09       	sbc	r23, r15
    401c:	2a e0       	ldi	r18, 0x0A	; 10
    401e:	ce 01       	movw	r24, r28
    4020:	0e 94 71 1f 	call	0x3ee2	; 0x3ee2 <Print::printNumber(unsigned long, unsigned char)>
    4024:	80 0f       	add	r24, r16
    4026:	91 1f       	adc	r25, r17
    4028:	df 91       	pop	r29
    402a:	cf 91       	pop	r28
    402c:	1f 91       	pop	r17
    402e:	0f 91       	pop	r16
    4030:	ff 90       	pop	r15
    4032:	ef 90       	pop	r14
    4034:	df 90       	pop	r13
    4036:	cf 90       	pop	r12
    4038:	08 95       	ret

0000403a <Print::print(int, int)>:
    403a:	9a 01       	movw	r18, r20
    403c:	ab 01       	movw	r20, r22
    403e:	77 0f       	add	r23, r23
    4040:	66 0b       	sbc	r22, r22
    4042:	77 0b       	sbc	r23, r23
    4044:	0c 94 d1 1f 	jmp	0x3fa2	; 0x3fa2 <Print::print(long, int)>

00004048 <Print::print(unsigned long, int)>:
    4048:	21 15       	cp	r18, r1
    404a:	31 05       	cpc	r19, r1
    404c:	41 f4       	brne	.+16     	; 0x405e <Print::print(unsigned long, int)+0x16>
    404e:	dc 01       	movw	r26, r24
    4050:	ed 91       	ld	r30, X+
    4052:	fc 91       	ld	r31, X
    4054:	01 90       	ld	r0, Z+
    4056:	f0 81       	ld	r31, Z
    4058:	e0 2d       	mov	r30, r0
    405a:	64 2f       	mov	r22, r20
    405c:	09 94       	ijmp
    405e:	0c 94 71 1f 	jmp	0x3ee2	; 0x3ee2 <Print::printNumber(unsigned long, unsigned char)>

00004062 <Print::print(unsigned char, int)>:
    4062:	9a 01       	movw	r18, r20
    4064:	46 2f       	mov	r20, r22
    4066:	50 e0       	ldi	r21, 0x00	; 0
    4068:	70 e0       	ldi	r23, 0x00	; 0
    406a:	60 e0       	ldi	r22, 0x00	; 0
    406c:	0c 94 24 20 	jmp	0x4048	; 0x4048 <Print::print(unsigned long, int)>

00004070 <Print::print(unsigned int, int)>:
    4070:	9a 01       	movw	r18, r20
    4072:	ab 01       	movw	r20, r22
    4074:	70 e0       	ldi	r23, 0x00	; 0
    4076:	60 e0       	ldi	r22, 0x00	; 0
    4078:	0c 94 24 20 	jmp	0x4048	; 0x4048 <Print::print(unsigned long, int)>

0000407c <__vector_23>:
    407c:	1f 92       	push	r1
    407e:	0f 92       	push	r0
    4080:	0f b6       	in	r0, 0x3f	; 63
    4082:	0f 92       	push	r0
    4084:	11 24       	eor	r1, r1
    4086:	2f 93       	push	r18
    4088:	3f 93       	push	r19
    408a:	8f 93       	push	r24
    408c:	9f 93       	push	r25
    408e:	af 93       	push	r26
    4090:	bf 93       	push	r27
    4092:	80 91 3b 05 	lds	r24, 0x053B	; 0x80053b <timer0_millis>
    4096:	90 91 3c 05 	lds	r25, 0x053C	; 0x80053c <timer0_millis+0x1>
    409a:	a0 91 3d 05 	lds	r26, 0x053D	; 0x80053d <timer0_millis+0x2>
    409e:	b0 91 3e 05 	lds	r27, 0x053E	; 0x80053e <timer0_millis+0x3>
    40a2:	30 91 3a 05 	lds	r19, 0x053A	; 0x80053a <timer0_fract>
    40a6:	23 e0       	ldi	r18, 0x03	; 3
    40a8:	23 0f       	add	r18, r19
    40aa:	2d 37       	cpi	r18, 0x7D	; 125
    40ac:	68 f1       	brcs	.+90     	; 0x4108 <__vector_23+0x8c>
    40ae:	26 e8       	ldi	r18, 0x86	; 134
    40b0:	23 0f       	add	r18, r19
    40b2:	02 96       	adiw	r24, 0x02	; 2
    40b4:	a1 1d       	adc	r26, r1
    40b6:	b1 1d       	adc	r27, r1
    40b8:	20 93 3a 05 	sts	0x053A, r18	; 0x80053a <timer0_fract>
    40bc:	80 93 3b 05 	sts	0x053B, r24	; 0x80053b <timer0_millis>
    40c0:	90 93 3c 05 	sts	0x053C, r25	; 0x80053c <timer0_millis+0x1>
    40c4:	a0 93 3d 05 	sts	0x053D, r26	; 0x80053d <timer0_millis+0x2>
    40c8:	b0 93 3e 05 	sts	0x053E, r27	; 0x80053e <timer0_millis+0x3>
    40cc:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    40d0:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    40d4:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    40d8:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    40dc:	01 96       	adiw	r24, 0x01	; 1
    40de:	a1 1d       	adc	r26, r1
    40e0:	b1 1d       	adc	r27, r1
    40e2:	80 93 3f 05 	sts	0x053F, r24	; 0x80053f <timer0_overflow_count>
    40e6:	90 93 40 05 	sts	0x0540, r25	; 0x800540 <timer0_overflow_count+0x1>
    40ea:	a0 93 41 05 	sts	0x0541, r26	; 0x800541 <timer0_overflow_count+0x2>
    40ee:	b0 93 42 05 	sts	0x0542, r27	; 0x800542 <timer0_overflow_count+0x3>
    40f2:	bf 91       	pop	r27
    40f4:	af 91       	pop	r26
    40f6:	9f 91       	pop	r25
    40f8:	8f 91       	pop	r24
    40fa:	3f 91       	pop	r19
    40fc:	2f 91       	pop	r18
    40fe:	0f 90       	pop	r0
    4100:	0f be       	out	0x3f, r0	; 63
    4102:	0f 90       	pop	r0
    4104:	1f 90       	pop	r1
    4106:	18 95       	reti
    4108:	01 96       	adiw	r24, 0x01	; 1
    410a:	a1 1d       	adc	r26, r1
    410c:	b1 1d       	adc	r27, r1
    410e:	d4 cf       	rjmp	.-88     	; 0x40b8 <__vector_23+0x3c>

00004110 <delay>:
    4110:	8f 92       	push	r8
    4112:	9f 92       	push	r9
    4114:	af 92       	push	r10
    4116:	bf 92       	push	r11
    4118:	cf 92       	push	r12
    411a:	df 92       	push	r13
    411c:	ef 92       	push	r14
    411e:	ff 92       	push	r15
    4120:	4b 01       	movw	r8, r22
    4122:	5c 01       	movw	r10, r24
    4124:	9f b7       	in	r25, 0x3f	; 63
    4126:	f8 94       	cli
    4128:	c0 90 3f 05 	lds	r12, 0x053F	; 0x80053f <timer0_overflow_count>
    412c:	d0 90 40 05 	lds	r13, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    4130:	e0 90 41 05 	lds	r14, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    4134:	f0 90 42 05 	lds	r15, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    4138:	86 b5       	in	r24, 0x26	; 38
    413a:	a8 9b       	sbis	0x15, 0	; 21
    413c:	07 c0       	rjmp	.+14     	; 0x414c <delay+0x3c>
    413e:	8f 3f       	cpi	r24, 0xFF	; 255
    4140:	29 f0       	breq	.+10     	; 0x414c <delay+0x3c>
    4142:	2f ef       	ldi	r18, 0xFF	; 255
    4144:	c2 1a       	sub	r12, r18
    4146:	d2 0a       	sbc	r13, r18
    4148:	e2 0a       	sbc	r14, r18
    414a:	f2 0a       	sbc	r15, r18
    414c:	9f bf       	out	0x3f, r25	; 63
    414e:	fe 2c       	mov	r15, r14
    4150:	ed 2c       	mov	r14, r13
    4152:	dc 2c       	mov	r13, r12
    4154:	cc 24       	eor	r12, r12
    4156:	c8 0e       	add	r12, r24
    4158:	d1 1c       	adc	r13, r1
    415a:	e1 1c       	adc	r14, r1
    415c:	f1 1c       	adc	r15, r1
    415e:	cc 0c       	add	r12, r12
    4160:	dd 1c       	adc	r13, r13
    4162:	ee 1c       	adc	r14, r14
    4164:	ff 1c       	adc	r15, r15
    4166:	cc 0c       	add	r12, r12
    4168:	dd 1c       	adc	r13, r13
    416a:	ee 1c       	adc	r14, r14
    416c:	ff 1c       	adc	r15, r15
    416e:	81 14       	cp	r8, r1
    4170:	91 04       	cpc	r9, r1
    4172:	a1 04       	cpc	r10, r1
    4174:	b1 04       	cpc	r11, r1
    4176:	09 f4       	brne	.+2      	; 0x417a <delay+0x6a>
    4178:	3e c0       	rjmp	.+124    	; 0x41f6 <delay+0xe6>
    417a:	0e 94 5a 21 	call	0x42b4	; 0x42b4 <yield>
    417e:	3f b7       	in	r19, 0x3f	; 63
    4180:	f8 94       	cli
    4182:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    4186:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    418a:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    418e:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    4192:	26 b5       	in	r18, 0x26	; 38
    4194:	a8 9b       	sbis	0x15, 0	; 21
    4196:	05 c0       	rjmp	.+10     	; 0x41a2 <delay+0x92>
    4198:	2f 3f       	cpi	r18, 0xFF	; 255
    419a:	19 f0       	breq	.+6      	; 0x41a2 <delay+0x92>
    419c:	01 96       	adiw	r24, 0x01	; 1
    419e:	a1 1d       	adc	r26, r1
    41a0:	b1 1d       	adc	r27, r1
    41a2:	3f bf       	out	0x3f, r19	; 63
    41a4:	ba 2f       	mov	r27, r26
    41a6:	a9 2f       	mov	r26, r25
    41a8:	98 2f       	mov	r25, r24
    41aa:	88 27       	eor	r24, r24
    41ac:	82 0f       	add	r24, r18
    41ae:	91 1d       	adc	r25, r1
    41b0:	a1 1d       	adc	r26, r1
    41b2:	b1 1d       	adc	r27, r1
    41b4:	88 0f       	add	r24, r24
    41b6:	99 1f       	adc	r25, r25
    41b8:	aa 1f       	adc	r26, r26
    41ba:	bb 1f       	adc	r27, r27
    41bc:	88 0f       	add	r24, r24
    41be:	99 1f       	adc	r25, r25
    41c0:	aa 1f       	adc	r26, r26
    41c2:	bb 1f       	adc	r27, r27
    41c4:	8c 19       	sub	r24, r12
    41c6:	9d 09       	sbc	r25, r13
    41c8:	ae 09       	sbc	r26, r14
    41ca:	bf 09       	sbc	r27, r15
    41cc:	88 3e       	cpi	r24, 0xE8	; 232
    41ce:	93 40       	sbci	r25, 0x03	; 3
    41d0:	a1 05       	cpc	r26, r1
    41d2:	b1 05       	cpc	r27, r1
    41d4:	90 f2       	brcs	.-92     	; 0x417a <delay+0x6a>
    41d6:	81 e0       	ldi	r24, 0x01	; 1
    41d8:	88 1a       	sub	r8, r24
    41da:	91 08       	sbc	r9, r1
    41dc:	a1 08       	sbc	r10, r1
    41de:	b1 08       	sbc	r11, r1
    41e0:	28 ee       	ldi	r18, 0xE8	; 232
    41e2:	c2 0e       	add	r12, r18
    41e4:	23 e0       	ldi	r18, 0x03	; 3
    41e6:	d2 1e       	adc	r13, r18
    41e8:	e1 1c       	adc	r14, r1
    41ea:	f1 1c       	adc	r15, r1
    41ec:	81 14       	cp	r8, r1
    41ee:	91 04       	cpc	r9, r1
    41f0:	a1 04       	cpc	r10, r1
    41f2:	b1 04       	cpc	r11, r1
    41f4:	21 f6       	brne	.-120    	; 0x417e <delay+0x6e>
    41f6:	ff 90       	pop	r15
    41f8:	ef 90       	pop	r14
    41fa:	df 90       	pop	r13
    41fc:	cf 90       	pop	r12
    41fe:	bf 90       	pop	r11
    4200:	af 90       	pop	r10
    4202:	9f 90       	pop	r9
    4204:	8f 90       	pop	r8
    4206:	08 95       	ret

00004208 <init>:
    4208:	78 94       	sei
    420a:	84 b5       	in	r24, 0x24	; 36
    420c:	82 60       	ori	r24, 0x02	; 2
    420e:	84 bd       	out	0x24, r24	; 36
    4210:	84 b5       	in	r24, 0x24	; 36
    4212:	81 60       	ori	r24, 0x01	; 1
    4214:	84 bd       	out	0x24, r24	; 36
    4216:	85 b5       	in	r24, 0x25	; 37
    4218:	82 60       	ori	r24, 0x02	; 2
    421a:	85 bd       	out	0x25, r24	; 37
    421c:	85 b5       	in	r24, 0x25	; 37
    421e:	81 60       	ori	r24, 0x01	; 1
    4220:	85 bd       	out	0x25, r24	; 37
    4222:	ee e6       	ldi	r30, 0x6E	; 110
    4224:	f0 e0       	ldi	r31, 0x00	; 0
    4226:	80 81       	ld	r24, Z
    4228:	81 60       	ori	r24, 0x01	; 1
    422a:	80 83       	st	Z, r24
    422c:	e1 e8       	ldi	r30, 0x81	; 129
    422e:	f0 e0       	ldi	r31, 0x00	; 0
    4230:	10 82       	st	Z, r1
    4232:	80 81       	ld	r24, Z
    4234:	82 60       	ori	r24, 0x02	; 2
    4236:	80 83       	st	Z, r24
    4238:	80 81       	ld	r24, Z
    423a:	81 60       	ori	r24, 0x01	; 1
    423c:	80 83       	st	Z, r24
    423e:	e0 e8       	ldi	r30, 0x80	; 128
    4240:	f0 e0       	ldi	r31, 0x00	; 0
    4242:	80 81       	ld	r24, Z
    4244:	81 60       	ori	r24, 0x01	; 1
    4246:	80 83       	st	Z, r24
    4248:	e1 e9       	ldi	r30, 0x91	; 145
    424a:	f0 e0       	ldi	r31, 0x00	; 0
    424c:	80 81       	ld	r24, Z
    424e:	82 60       	ori	r24, 0x02	; 2
    4250:	80 83       	st	Z, r24
    4252:	80 81       	ld	r24, Z
    4254:	81 60       	ori	r24, 0x01	; 1
    4256:	80 83       	st	Z, r24
    4258:	e0 e9       	ldi	r30, 0x90	; 144
    425a:	f0 e0       	ldi	r31, 0x00	; 0
    425c:	80 81       	ld	r24, Z
    425e:	81 60       	ori	r24, 0x01	; 1
    4260:	80 83       	st	Z, r24
    4262:	e1 ec       	ldi	r30, 0xC1	; 193
    4264:	f0 e0       	ldi	r31, 0x00	; 0
    4266:	80 81       	ld	r24, Z
    4268:	84 60       	ori	r24, 0x04	; 4
    426a:	80 83       	st	Z, r24
    426c:	80 81       	ld	r24, Z
    426e:	82 60       	ori	r24, 0x02	; 2
    4270:	80 83       	st	Z, r24
    4272:	80 81       	ld	r24, Z
    4274:	81 60       	ori	r24, 0x01	; 1
    4276:	80 83       	st	Z, r24
    4278:	e3 ec       	ldi	r30, 0xC3	; 195
    427a:	f0 e0       	ldi	r31, 0x00	; 0
    427c:	80 81       	ld	r24, Z
    427e:	81 60       	ori	r24, 0x01	; 1
    4280:	80 83       	st	Z, r24
    4282:	e0 ec       	ldi	r30, 0xC0	; 192
    4284:	f0 e0       	ldi	r31, 0x00	; 0
    4286:	80 81       	ld	r24, Z
    4288:	82 60       	ori	r24, 0x02	; 2
    428a:	80 83       	st	Z, r24
    428c:	e2 ec       	ldi	r30, 0xC2	; 194
    428e:	f0 e0       	ldi	r31, 0x00	; 0
    4290:	80 81       	ld	r24, Z
    4292:	81 60       	ori	r24, 0x01	; 1
    4294:	80 83       	st	Z, r24
    4296:	ea e7       	ldi	r30, 0x7A	; 122
    4298:	f0 e0       	ldi	r31, 0x00	; 0
    429a:	80 81       	ld	r24, Z
    429c:	84 60       	ori	r24, 0x04	; 4
    429e:	80 83       	st	Z, r24
    42a0:	80 81       	ld	r24, Z
    42a2:	82 60       	ori	r24, 0x02	; 2
    42a4:	80 83       	st	Z, r24
    42a6:	80 81       	ld	r24, Z
    42a8:	81 60       	ori	r24, 0x01	; 1
    42aa:	80 83       	st	Z, r24
    42ac:	80 81       	ld	r24, Z
    42ae:	80 68       	ori	r24, 0x80	; 128
    42b0:	80 83       	st	Z, r24
    42b2:	08 95       	ret

000042b4 <yield>:
    42b4:	08 95       	ret

000042b6 <__udivmodhi4>:
    42b6:	aa 1b       	sub	r26, r26
    42b8:	bb 1b       	sub	r27, r27
    42ba:	51 e1       	ldi	r21, 0x11	; 17
    42bc:	07 c0       	rjmp	.+14     	; 0x42cc <__udivmodhi4_ep>

000042be <__udivmodhi4_loop>:
    42be:	aa 1f       	adc	r26, r26
    42c0:	bb 1f       	adc	r27, r27
    42c2:	a6 17       	cp	r26, r22
    42c4:	b7 07       	cpc	r27, r23
    42c6:	10 f0       	brcs	.+4      	; 0x42cc <__udivmodhi4_ep>
    42c8:	a6 1b       	sub	r26, r22
    42ca:	b7 0b       	sbc	r27, r23

000042cc <__udivmodhi4_ep>:
    42cc:	88 1f       	adc	r24, r24
    42ce:	99 1f       	adc	r25, r25
    42d0:	5a 95       	dec	r21
    42d2:	a9 f7       	brne	.-22     	; 0x42be <__udivmodhi4_loop>
    42d4:	80 95       	com	r24
    42d6:	90 95       	com	r25
    42d8:	bc 01       	movw	r22, r24
    42da:	cd 01       	movw	r24, r26
    42dc:	08 95       	ret

000042de <__divmodhi4>:
    42de:	97 fb       	bst	r25, 7
    42e0:	07 2e       	mov	r0, r23
    42e2:	16 f4       	brtc	.+4      	; 0x42e8 <__divmodhi4+0xa>
    42e4:	00 94       	com	r0
    42e6:	07 d0       	rcall	.+14     	; 0x42f6 <__divmodhi4_neg1>
    42e8:	77 fd       	sbrc	r23, 7
    42ea:	09 d0       	rcall	.+18     	; 0x42fe <__divmodhi4_neg2>
    42ec:	0e 94 5b 21 	call	0x42b6	; 0x42b6 <__udivmodhi4>
    42f0:	07 fc       	sbrc	r0, 7
    42f2:	05 d0       	rcall	.+10     	; 0x42fe <__divmodhi4_neg2>
    42f4:	3e f4       	brtc	.+14     	; 0x4304 <__divmodhi4_exit>

000042f6 <__divmodhi4_neg1>:
    42f6:	90 95       	com	r25
    42f8:	81 95       	neg	r24
    42fa:	9f 4f       	sbci	r25, 0xFF	; 255
    42fc:	08 95       	ret

000042fe <__divmodhi4_neg2>:
    42fe:	70 95       	com	r23
    4300:	61 95       	neg	r22
    4302:	7f 4f       	sbci	r23, 0xFF	; 255

00004304 <__divmodhi4_exit>:
    4304:	08 95       	ret

00004306 <__udivmodsi4>:
    4306:	a1 e2       	ldi	r26, 0x21	; 33
    4308:	1a 2e       	mov	r1, r26
    430a:	aa 1b       	sub	r26, r26
    430c:	bb 1b       	sub	r27, r27
    430e:	fd 01       	movw	r30, r26
    4310:	0d c0       	rjmp	.+26     	; 0x432c <__udivmodsi4_ep>

00004312 <__udivmodsi4_loop>:
    4312:	aa 1f       	adc	r26, r26
    4314:	bb 1f       	adc	r27, r27
    4316:	ee 1f       	adc	r30, r30
    4318:	ff 1f       	adc	r31, r31
    431a:	a2 17       	cp	r26, r18
    431c:	b3 07       	cpc	r27, r19
    431e:	e4 07       	cpc	r30, r20
    4320:	f5 07       	cpc	r31, r21
    4322:	20 f0       	brcs	.+8      	; 0x432c <__udivmodsi4_ep>
    4324:	a2 1b       	sub	r26, r18
    4326:	b3 0b       	sbc	r27, r19
    4328:	e4 0b       	sbc	r30, r20
    432a:	f5 0b       	sbc	r31, r21

0000432c <__udivmodsi4_ep>:
    432c:	66 1f       	adc	r22, r22
    432e:	77 1f       	adc	r23, r23
    4330:	88 1f       	adc	r24, r24
    4332:	99 1f       	adc	r25, r25
    4334:	1a 94       	dec	r1
    4336:	69 f7       	brne	.-38     	; 0x4312 <__udivmodsi4_loop>
    4338:	60 95       	com	r22
    433a:	70 95       	com	r23
    433c:	80 95       	com	r24
    433e:	90 95       	com	r25
    4340:	9b 01       	movw	r18, r22
    4342:	ac 01       	movw	r20, r24
    4344:	bd 01       	movw	r22, r26
    4346:	cf 01       	movw	r24, r30
    4348:	08 95       	ret

0000434a <__tablejump2__>:
    434a:	ee 0f       	add	r30, r30
    434c:	ff 1f       	adc	r31, r31
    434e:	05 90       	lpm	r0, Z+
    4350:	f4 91       	lpm	r31, Z
    4352:	e0 2d       	mov	r30, r0
    4354:	09 94       	ijmp

00004356 <_exit>:
    4356:	f8 94       	cli

00004358 <__stop_program>:
    4358:	ff cf       	rjmp	.-2      	; 0x4358 <__stop_program>
