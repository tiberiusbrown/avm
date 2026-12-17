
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
      5c:	0c 94 94 18 	jmp	0x3128	; 0x3128 <__vector_23>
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
     68e:	bf 03       	fmulsu	r19, r23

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
     6a2:	e6 eb       	ldi	r30, 0xB6	; 182
     6a4:	f3 e3       	ldi	r31, 0x33	; 51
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
     6ce:	0e 94 d3 19 	call	0x33a6	; 0x33a6 <__tablejump2__>
     6d2:	c7 34       	cpi	r28, 0x47	; 71
     6d4:	d1 07       	cpc	r29, r17
     6d6:	c9 f7       	brne	.-14     	; 0x6ca <__do_global_ctors+0x8>
     6d8:	0e 94 72 03 	call	0x6e4	; 0x6e4 <main>
     6dc:	0c 94 d9 19 	jmp	0x33b2	; 0x33b2 <_exit>

000006e0 <__bad_interrupt>:
     6e0:	0c 94 00 00 	jmp	0	; 0x0 <__vectors>

000006e4 <main>:
     6e4:	0e 94 5a 19 	call	0x32b4	; 0x32b4 <init>
     6e8:	0e 94 ed 11 	call	0x23da	; 0x23da <Arduboy2Core::boot()>
     6ec:	98 95       	break
     6ee:	98 95       	break
     6f0:	0e 94 c8 03 	call	0x790	; 0x790 <button_press()>
     6f4:	81 11       	cpse	r24, r1
     6f6:	03 c0       	rjmp	.+6      	; 0x6fe <main+0x1a>
     6f8:	81 e0       	ldi	r24, 0x01	; 1
     6fa:	90 e0       	ldi	r25, 0x00	; 0
     6fc:	08 95       	ret
     6fe:	0e 94 fd 03 	call	0x7fa	; 0x7fa <button_release()>
     702:	88 23       	and	r24, r24
     704:	c9 f3       	breq	.-14     	; 0x6f8 <main+0x14>
     706:	0e 94 1a 04 	call	0x834	; 0x834 <enemy_turn()>
     70a:	88 23       	and	r24, r24
     70c:	a9 f3       	breq	.-22     	; 0x6f8 <main+0x14>
     70e:	0e 94 f6 04 	call	0x9ec	; 0x9ec <platform_physics()>
     712:	88 23       	and	r24, r24
     714:	89 f3       	breq	.-30     	; 0x6f8 <main+0x14>
     716:	0e 94 aa 05 	call	0xb54	; 0xb54 <particle_update()>
     71a:	88 23       	and	r24, r24
     71c:	69 f3       	breq	.-38     	; 0x6f8 <main+0x14>
     71e:	0e 94 39 06 	call	0xc72	; 0xc72 <tile_background()>
     722:	88 23       	and	r24, r24
     724:	49 f3       	breq	.-46     	; 0x6f8 <main+0x14>
     726:	0e 94 86 06 	call	0xd0c	; 0xd0c <animated_actors()>
     72a:	88 23       	and	r24, r24
     72c:	29 f3       	breq	.-54     	; 0x6f8 <main+0x14>
     72e:	0e 94 bd 06 	call	0xd7a	; 0xd7a <sprite_effects()>
     732:	88 23       	and	r24, r24
     734:	09 f3       	breq	.-62     	; 0x6f8 <main+0x14>
     736:	0e 94 07 07 	call	0xe0e	; 0xe0e <separate_masks()>
     73a:	88 23       	and	r24, r24
     73c:	e9 f2       	breq	.-70     	; 0x6f8 <main+0x14>
     73e:	0e 94 46 07 	call	0xe8c	; 0xe8c <raw_bitmaps()>
     742:	88 23       	and	r24, r24
     744:	c9 f2       	breq	.-78     	; 0x6f8 <main+0x14>
     746:	0e 94 95 07 	call	0xf2a	; 0xf2a <vector_hud()>
     74a:	88 23       	and	r24, r24
     74c:	a9 f2       	breq	.-86     	; 0x6f8 <main+0x14>
     74e:	0e 94 fb 07 	call	0xff6	; 0xff6 <score_text()>
     752:	88 23       	and	r24, r24
     754:	89 f2       	breq	.-94     	; 0x6f8 <main+0x14>
     756:	0e 94 98 08 	call	0x1130	; 0x1130 <dialog_text()>
     75a:	88 23       	and	r24, r24
     75c:	69 f2       	breq	.-102    	; 0x6f8 <main+0x14>
     75e:	0e 94 be 08 	call	0x117c	; 0x117c <title_text()>
     762:	88 23       	and	r24, r24
     764:	49 f2       	breq	.-110    	; 0x6f8 <main+0x14>
     766:	0e 94 fe 08 	call	0x11fc	; 0x11fc <display_transfer()>
     76a:	88 23       	and	r24, r24
     76c:	29 f2       	breq	.-118    	; 0x6f8 <main+0x14>
     76e:	0e 94 24 09 	call	0x1248	; 0x1248 <game_frame()>
     772:	88 23       	and	r24, r24
     774:	09 f2       	breq	.-126    	; 0x6f8 <main+0x14>
     776:	98 95       	break
     778:	90 e0       	ldi	r25, 0x00	; 0
     77a:	80 e0       	ldi	r24, 0x00	; 0
     77c:	08 95       	ret

0000077e <_GLOBAL__sub_I_arduboy>:
     77e:	e8 e2       	ldi	r30, 0x28	; 40
     780:	f1 e0       	ldi	r31, 0x01	; 1
     782:	13 82       	std	Z+3, r1	; 0x03
     784:	12 82       	std	Z+2, r1	; 0x02
     786:	8f e1       	ldi	r24, 0x1F	; 31
     788:	91 e0       	ldi	r25, 0x01	; 1
     78a:	91 83       	std	Z+1, r25	; 0x01
     78c:	80 83       	st	Z, r24
     78e:	08 95       	ret

00000790 <button_press()>:
     790:	cf 93       	push	r28
     792:	0e 94 d0 0f 	call	0x1fa0	; 0x1fa0 <Arduboy2Base::pollButtons()>
     796:	98 95       	break
     798:	0e 94 d0 0f 	call	0x1fa0	; 0x1fa0 <Arduboy2Base::pollButtons()>
     79c:	80 e4       	ldi	r24, 0x40	; 64
     79e:	0e 94 b1 0f 	call	0x1f62	; 0x1f62 <Arduboy2Base::pressed(unsigned char)>
     7a2:	c0 e0       	ldi	r28, 0x00	; 0
     7a4:	81 11       	cpse	r24, r1
     7a6:	14 c0       	rjmp	.+40     	; 0x7d0 <button_press()+0x40>
     7a8:	88 e0       	ldi	r24, 0x08	; 8
     7aa:	0e 94 d9 0f 	call	0x1fb2	; 0x1fb2 <Arduboy2Base::justPressed(unsigned char)>
     7ae:	81 11       	cpse	r24, r1
     7b0:	18 c0       	rjmp	.+48     	; 0x7e2 <button_press()+0x52>
     7b2:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
     7b6:	88 34       	cpi	r24, 0x48	; 72
     7b8:	f1 f0       	breq	.+60     	; 0x7f6 <button_press()+0x66>
     7ba:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     7be:	98 95       	break
     7c0:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     7c4:	81 e0       	ldi	r24, 0x01	; 1
     7c6:	97 30       	cpi	r25, 0x07	; 7
     7c8:	09 f0       	breq	.+2      	; 0x7cc <button_press()+0x3c>
     7ca:	80 e0       	ldi	r24, 0x00	; 0
     7cc:	cf 91       	pop	r28
     7ce:	08 95       	ret
     7d0:	80 e2       	ldi	r24, 0x20	; 32
     7d2:	0e 94 c6 0f 	call	0x1f8c	; 0x1f8c <Arduboy2Base::notPressed(unsigned char)>
     7d6:	c8 2f       	mov	r28, r24
     7d8:	88 e0       	ldi	r24, 0x08	; 8
     7da:	0e 94 d9 0f 	call	0x1fb2	; 0x1fb2 <Arduboy2Base::justPressed(unsigned char)>
     7de:	88 23       	and	r24, r24
     7e0:	41 f3       	breq	.-48     	; 0x7b2 <button_press()+0x22>
     7e2:	8c e0       	ldi	r24, 0x0C	; 12
     7e4:	0e 94 bc 0f 	call	0x1f78	; 0x1f78 <Arduboy2Base::anyPressed(unsigned char)>
     7e8:	88 23       	and	r24, r24
     7ea:	19 f3       	breq	.-58     	; 0x7b2 <button_press()+0x22>
     7ec:	c2 60       	ori	r28, 0x02	; 2
     7ee:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
     7f2:	88 34       	cpi	r24, 0x48	; 72
     7f4:	11 f7       	brne	.-60     	; 0x7ba <button_press()+0x2a>
     7f6:	c4 60       	ori	r28, 0x04	; 4
     7f8:	e0 cf       	rjmp	.-64     	; 0x7ba <button_press()+0x2a>

000007fa <button_release()>:
     7fa:	cf 93       	push	r28
     7fc:	98 95       	break
     7fe:	0e 94 d0 0f 	call	0x1fa0	; 0x1fa0 <Arduboy2Base::pollButtons()>
     802:	88 e0       	ldi	r24, 0x08	; 8
     804:	0e 94 e5 0f 	call	0x1fca	; 0x1fca <Arduboy2Base::justReleased(unsigned char)>
     808:	c8 2f       	mov	r28, r24
     80a:	80 e4       	ldi	r24, 0x40	; 64
     80c:	0e 94 e5 0f 	call	0x1fca	; 0x1fca <Arduboy2Base::justReleased(unsigned char)>
     810:	81 11       	cpse	r24, r1
     812:	c2 60       	ori	r28, 0x02	; 2
     814:	88 e4       	ldi	r24, 0x48	; 72
     816:	0e 94 c6 0f 	call	0x1f8c	; 0x1f8c <Arduboy2Base::notPressed(unsigned char)>
     81a:	81 11       	cpse	r24, r1
     81c:	c4 60       	ori	r28, 0x04	; 4
     81e:	c0 93 2e 01 	sts	0x012E, r28	; 0x80012e <(anonymous namespace)::input_result>
     822:	98 95       	break
     824:	90 91 2e 01 	lds	r25, 0x012E	; 0x80012e <(anonymous namespace)::input_result>
     828:	81 e0       	ldi	r24, 0x01	; 1
     82a:	97 30       	cpi	r25, 0x07	; 7
     82c:	09 f0       	breq	.+2      	; 0x830 <button_release()+0x36>
     82e:	80 e0       	ldi	r24, 0x00	; 0
     830:	cf 91       	pop	r28
     832:	08 95       	ret

00000834 <enemy_turn()>:
     834:	2f 92       	push	r2
     836:	3f 92       	push	r3
     838:	4f 92       	push	r4
     83a:	5f 92       	push	r5
     83c:	6f 92       	push	r6
     83e:	7f 92       	push	r7
     840:	8f 92       	push	r8
     842:	9f 92       	push	r9
     844:	af 92       	push	r10
     846:	bf 92       	push	r11
     848:	cf 92       	push	r12
     84a:	df 92       	push	r13
     84c:	ef 92       	push	r14
     84e:	ff 92       	push	r15
     850:	0f 93       	push	r16
     852:	1f 93       	push	r17
     854:	cf 93       	push	r28
     856:	df 93       	push	r29
     858:	cd b7       	in	r28, 0x3d	; 61
     85a:	de b7       	in	r29, 0x3e	; 62
     85c:	c8 54       	subi	r28, 0x48	; 72
     85e:	d1 09       	sbc	r29, r1
     860:	0f b6       	in	r0, 0x3f	; 63
     862:	f8 94       	cli
     864:	de bf       	out	0x3e, r29	; 62
     866:	0f be       	out	0x3f, r0	; 63
     868:	cd bf       	out	0x3d, r28	; 61
     86a:	fe 01       	movw	r30, r28
     86c:	31 96       	adiw	r30, 0x01	; 1
     86e:	50 e0       	ldi	r21, 0x00	; 0
     870:	40 e0       	ldi	r20, 0x00	; 0
     872:	20 e0       	ldi	r18, 0x00	; 0
     874:	35 e0       	ldi	r19, 0x05	; 5
     876:	80 91 00 01 	lds	r24, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     87a:	84 0f       	add	r24, r20
     87c:	95 2f       	mov	r25, r21
     87e:	91 1d       	adc	r25, r1
     880:	91 83       	std	Z+1, r25	; 0x01
     882:	80 83       	st	Z, r24
     884:	82 2f       	mov	r24, r18
     886:	83 70       	andi	r24, 0x03	; 3
     888:	83 9f       	mul	r24, r19
     88a:	c0 01       	movw	r24, r0
     88c:	11 24       	eor	r1, r1
     88e:	45 96       	adiw	r24, 0x15	; 21
     890:	93 83       	std	Z+3, r25	; 0x03
     892:	82 83       	std	Z+2, r24	; 0x02
     894:	14 82       	std	Z+4, r1	; 0x04
     896:	15 82       	std	Z+5, r1	; 0x05
     898:	2f 5f       	subi	r18, 0xFF	; 255
     89a:	4c 5f       	subi	r20, 0xFC	; 252
     89c:	5f 4f       	sbci	r21, 0xFF	; 255
     89e:	36 96       	adiw	r30, 0x06	; 6
     8a0:	2a 30       	cpi	r18, 0x0A	; 10
     8a2:	49 f7       	brne	.-46     	; 0x876 <enemy_turn()+0x42>
     8a4:	86 e0       	ldi	r24, 0x06	; 6
     8a6:	e9 e0       	ldi	r30, 0x09	; 9
     8a8:	f1 e0       	ldi	r31, 0x01	; 1
     8aa:	de 01       	movw	r26, r28
     8ac:	ad 5b       	subi	r26, 0xBD	; 189
     8ae:	bf 4f       	sbci	r27, 0xFF	; 255
     8b0:	01 90       	ld	r0, Z+
     8b2:	0d 92       	st	X+, r0
     8b4:	8a 95       	dec	r24
     8b6:	e1 f7       	brne	.-8      	; 0x8b0 <enemy_turn()+0x7c>
     8b8:	98 95       	break
     8ba:	86 e0       	ldi	r24, 0x06	; 6
     8bc:	28 2e       	mov	r2, r24
     8be:	91 2c       	mov	r9, r1
     8c0:	81 2c       	mov	r8, r1
     8c2:	81 e0       	ldi	r24, 0x01	; 1
     8c4:	90 e0       	ldi	r25, 0x00	; 0
     8c6:	8c 0f       	add	r24, r28
     8c8:	9d 1f       	adc	r25, r29
     8ca:	cc 96       	adiw	r24, 0x3c	; 60
     8cc:	3c 01       	movw	r6, r24
     8ce:	95 e0       	ldi	r25, 0x05	; 5
     8d0:	59 2e       	mov	r5, r25
     8d2:	22 e3       	ldi	r18, 0x32	; 50
     8d4:	a2 2e       	mov	r10, r18
     8d6:	31 2c       	mov	r3, r1
     8d8:	3e e1       	ldi	r19, 0x1E	; 30
     8da:	b3 2e       	mov	r11, r19
     8dc:	41 2c       	mov	r4, r1
     8de:	fe 01       	movw	r30, r28
     8e0:	31 96       	adiw	r30, 0x01	; 1
     8e2:	6f 01       	movw	r12, r30
     8e4:	f6 01       	movw	r30, r12
     8e6:	20 81       	ld	r18, Z
     8e8:	31 81       	ldd	r19, Z+1	; 0x01
     8ea:	8f ef       	ldi	r24, 0xFF	; 255
     8ec:	9f ef       	ldi	r25, 0xFF	; 255
     8ee:	22 33       	cpi	r18, 0x32	; 50
     8f0:	31 05       	cpc	r19, r1
     8f2:	14 f4       	brge	.+4      	; 0x8f8 <enemy_turn()+0xc4>
     8f4:	81 e0       	ldi	r24, 0x01	; 1
     8f6:	90 e0       	ldi	r25, 0x00	; 0
     8f8:	28 0f       	add	r18, r24
     8fa:	39 1f       	adc	r19, r25
     8fc:	f6 01       	movw	r30, r12
     8fe:	31 83       	std	Z+1, r19	; 0x01
     900:	20 83       	st	Z, r18
     902:	82 81       	ldd	r24, Z+2	; 0x02
     904:	93 81       	ldd	r25, Z+3	; 0x03
     906:	4f ef       	ldi	r20, 0xFF	; 255
     908:	5f ef       	ldi	r21, 0xFF	; 255
     90a:	8e 31       	cpi	r24, 0x1E	; 30
     90c:	91 05       	cpc	r25, r1
     90e:	14 f4       	brge	.+4      	; 0x914 <enemy_turn()+0xe0>
     910:	41 e0       	ldi	r20, 0x01	; 1
     912:	50 e0       	ldi	r21, 0x00	; 0
     914:	84 0f       	add	r24, r20
     916:	95 1f       	adc	r25, r21
     918:	f6 01       	movw	r30, r12
     91a:	93 83       	std	Z+3, r25	; 0x03
     91c:	82 83       	std	Z+2, r24	; 0x02
     91e:	42 2f       	mov	r20, r18
     920:	3e af       	std	Y+62, r19	; 0x3e
     922:	2d af       	std	Y+61, r18	; 0x3d
     924:	68 2f       	mov	r22, r24
     926:	21 96       	adiw	r28, 0x01	; 1
     928:	9f af       	std	Y+63, r25	; 0x3f
     92a:	8e af       	std	Y+62, r24	; 0x3e
     92c:	21 97       	sbiw	r28, 0x01	; 1
     92e:	22 96       	adiw	r28, 0x02	; 2
     930:	5f ae       	std	Y+63, r5	; 0x3f
     932:	22 97       	sbiw	r28, 0x02	; 2
     934:	23 96       	adiw	r28, 0x03	; 3
     936:	5f ae       	std	Y+63, r5	; 0x3f
     938:	23 97       	sbiw	r28, 0x03	; 3
     93a:	ea 2c       	mov	r14, r10
     93c:	24 96       	adiw	r28, 0x04	; 4
     93e:	af ae       	std	Y+63, r10	; 0x3f
     940:	24 97       	sbiw	r28, 0x04	; 4
     942:	25 96       	adiw	r28, 0x05	; 5
     944:	3f ae       	std	Y+63, r3	; 0x3f
     946:	25 97       	sbiw	r28, 0x05	; 5
     948:	0b 2d       	mov	r16, r11
     94a:	26 96       	adiw	r28, 0x06	; 6
     94c:	bf ae       	std	Y+63, r11	; 0x3f
     94e:	26 97       	sbiw	r28, 0x06	; 6
     950:	27 96       	adiw	r28, 0x07	; 7
     952:	4f ae       	std	Y+63, r4	; 0x3f
     954:	27 97       	sbiw	r28, 0x07	; 7
     956:	f3 2c       	mov	r15, r3
     958:	14 2d       	mov	r17, r4
     95a:	28 96       	adiw	r28, 0x08	; 8
     95c:	2f ad       	ldd	r18, Y+63	; 0x3f
     95e:	28 97       	sbiw	r28, 0x08	; 8
     960:	29 96       	adiw	r28, 0x09	; 9
     962:	3f ad       	ldd	r19, Y+63	; 0x3f
     964:	29 97       	sbiw	r28, 0x09	; 9
     966:	5e ad       	ldd	r21, Y+62	; 0x3e
     968:	21 96       	adiw	r28, 0x01	; 1
     96a:	7f ad       	ldd	r23, Y+63	; 0x3f
     96c:	21 97       	sbiw	r28, 0x01	; 1
     96e:	85 e0       	ldi	r24, 0x05	; 5
     970:	95 e0       	ldi	r25, 0x05	; 5
     972:	0e 94 f1 0f 	call	0x1fe2	; 0x1fe2 <Arduboy2Base::collide(Rect, Rect)>
     976:	88 23       	and	r24, r24
     978:	19 f0       	breq	.+6      	; 0x980 <enemy_turn()+0x14c>
     97a:	ff ef       	ldi	r31, 0xFF	; 255
     97c:	8f 1a       	sub	r8, r31
     97e:	9f 0a       	sbc	r9, r31
     980:	86 e0       	ldi	r24, 0x06	; 6
     982:	c8 0e       	add	r12, r24
     984:	d1 1c       	adc	r13, r1
     986:	c6 14       	cp	r12, r6
     988:	d7 04       	cpc	r13, r7
     98a:	09 f0       	breq	.+2      	; 0x98e <enemy_turn()+0x15a>
     98c:	ab cf       	rjmp	.-170    	; 0x8e4 <enemy_turn()+0xb0>
     98e:	2a 94       	dec	r2
     990:	21 10       	cpse	r2, r1
     992:	a5 cf       	rjmp	.-182    	; 0x8de <enemy_turn()+0xaa>
     994:	89 81       	ldd	r24, Y+1	; 0x01
     996:	9a 81       	ldd	r25, Y+2	; 0x02
     998:	88 0e       	add	r8, r24
     99a:	99 1e       	adc	r9, r25
     99c:	90 92 2d 01 	sts	0x012D, r9	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     9a0:	80 92 2c 01 	sts	0x012C, r8	; 0x80012c <(anonymous namespace)::logic_result>
     9a4:	98 95       	break
     9a6:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     9aa:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     9ae:	81 e0       	ldi	r24, 0x01	; 1
     9b0:	2d 33       	cpi	r18, 0x3D	; 61
     9b2:	31 05       	cpc	r19, r1
     9b4:	09 f0       	breq	.+2      	; 0x9b8 <enemy_turn()+0x184>
     9b6:	80 e0       	ldi	r24, 0x00	; 0
     9b8:	c8 5b       	subi	r28, 0xB8	; 184
     9ba:	df 4f       	sbci	r29, 0xFF	; 255
     9bc:	0f b6       	in	r0, 0x3f	; 63
     9be:	f8 94       	cli
     9c0:	de bf       	out	0x3e, r29	; 62
     9c2:	0f be       	out	0x3f, r0	; 63
     9c4:	cd bf       	out	0x3d, r28	; 61
     9c6:	df 91       	pop	r29
     9c8:	cf 91       	pop	r28
     9ca:	1f 91       	pop	r17
     9cc:	0f 91       	pop	r16
     9ce:	ff 90       	pop	r15
     9d0:	ef 90       	pop	r14
     9d2:	df 90       	pop	r13
     9d4:	cf 90       	pop	r12
     9d6:	bf 90       	pop	r11
     9d8:	af 90       	pop	r10
     9da:	9f 90       	pop	r9
     9dc:	8f 90       	pop	r8
     9de:	7f 90       	pop	r7
     9e0:	6f 90       	pop	r6
     9e2:	5f 90       	pop	r5
     9e4:	4f 90       	pop	r4
     9e6:	3f 90       	pop	r3
     9e8:	2f 90       	pop	r2
     9ea:	08 95       	ret

000009ec <platform_physics()>:
     9ec:	2f 92       	push	r2
     9ee:	3f 92       	push	r3
     9f0:	4f 92       	push	r4
     9f2:	5f 92       	push	r5
     9f4:	6f 92       	push	r6
     9f6:	7f 92       	push	r7
     9f8:	8f 92       	push	r8
     9fa:	9f 92       	push	r9
     9fc:	af 92       	push	r10
     9fe:	bf 92       	push	r11
     a00:	cf 92       	push	r12
     a02:	df 92       	push	r13
     a04:	ef 92       	push	r14
     a06:	ff 92       	push	r15
     a08:	0f 93       	push	r16
     a0a:	1f 93       	push	r17
     a0c:	cf 93       	push	r28
     a0e:	df 93       	push	r29
     a10:	cd b7       	in	r28, 0x3d	; 61
     a12:	de b7       	in	r29, 0x3e	; 62
     a14:	2c 97       	sbiw	r28, 0x0c	; 12
     a16:	0f b6       	in	r0, 0x3f	; 63
     a18:	f8 94       	cli
     a1a:	de bf       	out	0x3e, r29	; 62
     a1c:	0f be       	out	0x3f, r0	; 63
     a1e:	cd bf       	out	0x3d, r28	; 61
     a20:	80 90 00 01 	lds	r8, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     a24:	80 e4       	ldi	r24, 0x40	; 64
     a26:	88 9e       	mul	r8, r24
     a28:	40 01       	movw	r8, r0
     a2a:	11 24       	eor	r1, r1
     a2c:	86 e0       	ldi	r24, 0x06	; 6
     a2e:	ef e0       	ldi	r30, 0x0F	; 15
     a30:	f1 e0       	ldi	r31, 0x01	; 1
     a32:	de 01       	movw	r26, r28
     a34:	17 96       	adiw	r26, 0x07	; 7
     a36:	01 90       	ld	r0, Z+
     a38:	0d 92       	st	X+, r0
     a3a:	8a 95       	dec	r24
     a3c:	e1 f7       	brne	.-8      	; 0xa36 <__DATA_REGION_LENGTH__+0x36>
     a3e:	98 95       	break
     a40:	48 e1       	ldi	r20, 0x18	; 24
     a42:	54 2e       	mov	r5, r20
     a44:	56 e0       	ldi	r21, 0x06	; 6
     a46:	c5 2e       	mov	r12, r21
     a48:	dd 24       	eor	r13, r13
     a4a:	da 94       	dec	r13
     a4c:	6c e6       	ldi	r22, 0x6C	; 108
     a4e:	66 2e       	mov	r6, r22
     a50:	71 2c       	mov	r7, r1
     a52:	70 e8       	ldi	r23, 0x80	; 128
     a54:	a7 2e       	mov	r10, r23
     a56:	7a e0       	ldi	r23, 0x0A	; 10
     a58:	b7 2e       	mov	r11, r23
     a5a:	e6 e0       	ldi	r30, 0x06	; 6
     a5c:	2e 2e       	mov	r2, r30
     a5e:	f1 e3       	ldi	r31, 0x31	; 49
     a60:	4f 2e       	mov	r4, r31
     a62:	31 2c       	mov	r3, r1
     a64:	04 c0       	rjmp	.+8      	; 0xa6e <__DATA_REGION_LENGTH__+0x6e>
     a66:	5a 94       	dec	r5
     a68:	55 20       	and	r5, r5
     a6a:	09 f4       	brne	.+2      	; 0xa6e <__DATA_REGION_LENGTH__+0x6e>
     a6c:	4a c0       	rjmp	.+148    	; 0xb02 <__stack+0x3>
     a6e:	86 0c       	add	r8, r6
     a70:	97 1c       	adc	r9, r7
     a72:	ac 0c       	add	r10, r12
     a74:	bd 1c       	adc	r11, r13
     a76:	92 e2       	ldi	r25, 0x22	; 34
     a78:	c9 0e       	add	r12, r25
     a7a:	d1 1c       	adc	r13, r1
     a7c:	89 e1       	ldi	r24, 0x19	; 25
     a7e:	68 16       	cp	r6, r24
     a80:	71 04       	cpc	r7, r1
     a82:	1c f0       	brlt	.+6      	; 0xa8a <__DATA_REGION_LENGTH__+0x8a>
     a84:	93 e0       	ldi	r25, 0x03	; 3
     a86:	69 1a       	sub	r6, r25
     a88:	71 08       	sbc	r7, r1
     a8a:	1c 14       	cp	r1, r12
     a8c:	1d 04       	cpc	r1, r13
     a8e:	5c f7       	brge	.-42     	; 0xa66 <__DATA_REGION_LENGTH__+0x66>
     a90:	c4 01       	movw	r24, r8
     a92:	97 fc       	sbrc	r9, 7
     a94:	cf 96       	adiw	r24, 0x3f	; 63
     a96:	08 2e       	mov	r0, r24
     a98:	89 2f       	mov	r24, r25
     a9a:	00 0c       	add	r0, r0
     a9c:	88 1f       	adc	r24, r24
     a9e:	99 0b       	sbc	r25, r25
     aa0:	00 0c       	add	r0, r0
     aa2:	88 1f       	adc	r24, r24
     aa4:	99 1f       	adc	r25, r25
     aa6:	9a 83       	std	Y+2, r25	; 0x02
     aa8:	89 83       	std	Y+1, r24	; 0x01
     aaa:	c5 01       	movw	r24, r10
     aac:	b7 fc       	sbrc	r11, 7
     aae:	cf 96       	adiw	r24, 0x3f	; 63
     ab0:	08 2e       	mov	r0, r24
     ab2:	89 2f       	mov	r24, r25
     ab4:	00 0c       	add	r0, r0
     ab6:	88 1f       	adc	r24, r24
     ab8:	99 0b       	sbc	r25, r25
     aba:	00 0c       	add	r0, r0
     abc:	88 1f       	adc	r24, r24
     abe:	99 1f       	adc	r25, r25
     ac0:	68 2f       	mov	r22, r24
     ac2:	9c 83       	std	Y+4, r25	; 0x04
     ac4:	8b 83       	std	Y+3, r24	; 0x03
     ac6:	2d 82       	std	Y+5, r2	; 0x05
     ac8:	87 e0       	ldi	r24, 0x07	; 7
     aca:	8e 83       	std	Y+6, r24	; 0x06
     acc:	04 2d       	mov	r16, r4
     ace:	49 86       	std	Y+9, r4	; 0x09
     ad0:	3a 86       	std	Y+10, r3	; 0x0a
     ad2:	ef 80       	ldd	r14, Y+7	; 0x07
     ad4:	f8 84       	ldd	r15, Y+8	; 0x08
     ad6:	13 2d       	mov	r17, r3
     ad8:	2b 85       	ldd	r18, Y+11	; 0x0b
     ada:	3c 85       	ldd	r19, Y+12	; 0x0c
     adc:	49 81       	ldd	r20, Y+1	; 0x01
     ade:	5a 81       	ldd	r21, Y+2	; 0x02
     ae0:	7c 81       	ldd	r23, Y+4	; 0x04
     ae2:	86 e0       	ldi	r24, 0x06	; 6
     ae4:	97 e0       	ldi	r25, 0x07	; 7
     ae6:	0e 94 f1 0f 	call	0x1fe2	; 0x1fe2 <Arduboy2Base::collide(Rect, Rect)>
     aea:	88 23       	and	r24, r24
     aec:	09 f4       	brne	.+2      	; 0xaf0 <__DATA_REGION_LENGTH__+0xf0>
     aee:	bb cf       	rjmp	.-138    	; 0xa66 <__DATA_REGION_LENGTH__+0x66>
     af0:	d1 2c       	mov	r13, r1
     af2:	c1 2c       	mov	r12, r1
     af4:	80 e8       	ldi	r24, 0x80	; 128
     af6:	a8 2e       	mov	r10, r24
     af8:	8a e0       	ldi	r24, 0x0A	; 10
     afa:	b8 2e       	mov	r11, r24
     afc:	5a 94       	dec	r5
     afe:	51 10       	cpse	r5, r1
     b00:	b6 cf       	rjmp	.-148    	; 0xa6e <__DATA_REGION_LENGTH__+0x6e>
     b02:	a8 0c       	add	r10, r8
     b04:	b9 1c       	adc	r11, r9
     b06:	b0 92 2d 01 	sts	0x012D, r11	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b0a:	a0 92 2c 01 	sts	0x012C, r10	; 0x80012c <(anonymous namespace)::logic_result>
     b0e:	98 95       	break
     b10:	20 91 2c 01 	lds	r18, 0x012C	; 0x80012c <(anonymous namespace)::logic_result>
     b14:	30 91 2d 01 	lds	r19, 0x012D	; 0x80012d <(anonymous namespace)::logic_result+0x1>
     b18:	81 e0       	ldi	r24, 0x01	; 1
     b1a:	26 30       	cpi	r18, 0x06	; 6
     b1c:	39 41       	sbci	r19, 0x19	; 25
     b1e:	09 f0       	breq	.+2      	; 0xb22 <__stack+0x23>
     b20:	80 e0       	ldi	r24, 0x00	; 0
     b22:	2c 96       	adiw	r28, 0x0c	; 12
     b24:	0f b6       	in	r0, 0x3f	; 63
     b26:	f8 94       	cli
     b28:	de bf       	out	0x3e, r29	; 62
     b2a:	0f be       	out	0x3f, r0	; 63
     b2c:	cd bf       	out	0x3d, r28	; 61
     b2e:	df 91       	pop	r29
     b30:	cf 91       	pop	r28
     b32:	1f 91       	pop	r17
     b34:	0f 91       	pop	r16
     b36:	ff 90       	pop	r15
     b38:	ef 90       	pop	r14
     b3a:	df 90       	pop	r13
     b3c:	cf 90       	pop	r12
     b3e:	bf 90       	pop	r11
     b40:	af 90       	pop	r10
     b42:	9f 90       	pop	r9
     b44:	8f 90       	pop	r8
     b46:	7f 90       	pop	r7
     b48:	6f 90       	pop	r6
     b4a:	5f 90       	pop	r5
     b4c:	4f 90       	pop	r4
     b4e:	3f 90       	pop	r3
     b50:	2f 90       	pop	r2
     b52:	08 95       	ret

00000b54 <particle_update()>:
     b54:	ef 92       	push	r14
     b56:	ff 92       	push	r15
     b58:	0f 93       	push	r16
     b5a:	1f 93       	push	r17
     b5c:	cf 93       	push	r28
     b5e:	df 93       	push	r29
     b60:	cd b7       	in	r28, 0x3d	; 61
     b62:	de b7       	in	r29, 0x3e	; 62
     b64:	c0 59       	subi	r28, 0x90	; 144
     b66:	d1 09       	sbc	r29, r1
     b68:	0f b6       	in	r0, 0x3f	; 63
     b6a:	f8 94       	cli
     b6c:	de bf       	out	0x3e, r29	; 62
     b6e:	0f be       	out	0x3f, r0	; 63
     b70:	cd bf       	out	0x3d, r28	; 61
     b72:	8e 01       	movw	r16, r28
     b74:	0f 5f       	subi	r16, 0xFF	; 255
     b76:	1f 4f       	sbci	r17, 0xFF	; 255
     b78:	f8 01       	movw	r30, r16
     b7a:	90 e0       	ldi	r25, 0x00	; 0
     b7c:	5d ec       	ldi	r21, 0xCD	; 205
     b7e:	45 e2       	ldi	r20, 0x25	; 37
     b80:	30 91 00 01 	lds	r19, 0x0100	; 0x800100 <__DATA_REGION_ORIGIN__>
     b84:	95 9f       	mul	r25, r21
     b86:	81 2d       	mov	r24, r1
     b88:	11 24       	eor	r1, r1
     b8a:	86 95       	lsr	r24
     b8c:	86 95       	lsr	r24
     b8e:	28 2f       	mov	r18, r24
     b90:	22 0f       	add	r18, r18
     b92:	22 0f       	add	r18, r18
     b94:	82 0f       	add	r24, r18
     b96:	29 2f       	mov	r18, r25
     b98:	28 1b       	sub	r18, r24
     b9a:	82 2f       	mov	r24, r18
     b9c:	29 2f       	mov	r18, r25
     b9e:	26 95       	lsr	r18
     ba0:	26 95       	lsr	r18
     ba2:	23 0f       	add	r18, r19
     ba4:	33 27       	eor	r19, r19
     ba6:	33 1f       	adc	r19, r19
     ba8:	31 83       	std	Z+1, r19	; 0x01
     baa:	20 83       	st	Z, r18
     bac:	28 2f       	mov	r18, r24
     bae:	30 e0       	ldi	r19, 0x00	; 0
     bb0:	2c 5e       	subi	r18, 0xEC	; 236
     bb2:	3f 4f       	sbci	r19, 0xFF	; 255
     bb4:	33 83       	std	Z+3, r19	; 0x03
     bb6:	22 83       	std	Z+2, r18	; 0x02
     bb8:	94 9f       	mul	r25, r20
     bba:	21 2d       	mov	r18, r1
     bbc:	11 24       	eor	r1, r1
     bbe:	39 2f       	mov	r19, r25
     bc0:	32 1b       	sub	r19, r18
     bc2:	36 95       	lsr	r19
     bc4:	23 0f       	add	r18, r19
     bc6:	26 95       	lsr	r18
     bc8:	26 95       	lsr	r18
     bca:	32 2f       	mov	r19, r18
     bcc:	33 0f       	add	r19, r19
     bce:	33 0f       	add	r19, r19
     bd0:	33 0f       	add	r19, r19
     bd2:	32 1b       	sub	r19, r18
     bd4:	23 2f       	mov	r18, r19
     bd6:	39 2f       	mov	r19, r25
     bd8:	32 1b       	sub	r19, r18
     bda:	23 2f       	mov	r18, r19
     bdc:	23 50       	subi	r18, 0x03	; 3
     bde:	24 83       	std	Z+4, r18	; 0x04
     be0:	84 50       	subi	r24, 0x04	; 4
     be2:	85 83       	std	Z+5, r24	; 0x05
     be4:	9f 5f       	subi	r25, 0xFF	; 255
     be6:	36 96       	adiw	r30, 0x06	; 6
     be8:	98 31       	cpi	r25, 0x18	; 24
     bea:	51 f6       	brne	.-108    	; 0xb80 <particle_update()+0x2c>
     bec:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     bf0:	98 95       	break
     bf2:	78 01       	movw	r14, r16
     bf4:	80 e9       	ldi	r24, 0x90	; 144
     bf6:	e8 0e       	add	r14, r24
     bf8:	f1 1c       	adc	r15, r1
     bfa:	f8 01       	movw	r30, r16
     bfc:	24 81       	ldd	r18, Z+4	; 0x04
     bfe:	80 81       	ld	r24, Z
     c00:	91 81       	ldd	r25, Z+1	; 0x01
     c02:	82 0f       	add	r24, r18
     c04:	91 1d       	adc	r25, r1
     c06:	27 fd       	sbrc	r18, 7
     c08:	9a 95       	dec	r25
     c0a:	91 83       	std	Z+1, r25	; 0x01
     c0c:	80 83       	st	Z, r24
     c0e:	25 81       	ldd	r18, Z+5	; 0x05
     c10:	2f 5f       	subi	r18, 0xFF	; 255
     c12:	25 83       	std	Z+5, r18	; 0x05
     c14:	62 81       	ldd	r22, Z+2	; 0x02
     c16:	73 81       	ldd	r23, Z+3	; 0x03
     c18:	62 0f       	add	r22, r18
     c1a:	71 1d       	adc	r23, r1
     c1c:	27 fd       	sbrc	r18, 7
     c1e:	7a 95       	dec	r23
     c20:	73 83       	std	Z+3, r23	; 0x03
     c22:	62 83       	std	Z+2, r22	; 0x02
     c24:	41 e0       	ldi	r20, 0x01	; 1
     c26:	0e 94 6a 0a 	call	0x14d4	; 0x14d4 <Arduboy2Base::drawPixel(int, int, unsigned char)>
     c2a:	0a 5f       	subi	r16, 0xFA	; 250
     c2c:	1f 4f       	sbci	r17, 0xFF	; 255
     c2e:	e0 16       	cp	r14, r16
     c30:	f1 06       	cpc	r15, r17
     c32:	19 f7       	brne	.-58     	; 0xbfa <particle_update()+0xa6>
     c34:	98 95       	break
     c36:	61 e1       	ldi	r22, 0x11	; 17
     c38:	8b e1       	ldi	r24, 0x1B	; 27
     c3a:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     c3e:	81 11       	cpse	r24, r1
     c40:	10 c0       	rjmp	.+32     	; 0xc62 <particle_update()+0x10e>
     c42:	90 e0       	ldi	r25, 0x00	; 0
     c44:	89 2f       	mov	r24, r25
     c46:	c0 57       	subi	r28, 0x70	; 112
     c48:	df 4f       	sbci	r29, 0xFF	; 255
     c4a:	0f b6       	in	r0, 0x3f	; 63
     c4c:	f8 94       	cli
     c4e:	de bf       	out	0x3e, r29	; 62
     c50:	0f be       	out	0x3f, r0	; 63
     c52:	cd bf       	out	0x3d, r28	; 61
     c54:	df 91       	pop	r29
     c56:	cf 91       	pop	r28
     c58:	1f 91       	pop	r17
     c5a:	0f 91       	pop	r16
     c5c:	ff 90       	pop	r15
     c5e:	ef 90       	pop	r14
     c60:	08 95       	ret
     c62:	60 e0       	ldi	r22, 0x00	; 0
     c64:	80 e0       	ldi	r24, 0x00	; 0
     c66:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     c6a:	91 e0       	ldi	r25, 0x01	; 1
     c6c:	88 23       	and	r24, r24
     c6e:	51 f3       	breq	.-44     	; 0xc44 <particle_update()+0xf0>
     c70:	e8 cf       	rjmp	.-48     	; 0xc42 <particle_update()+0xee>

00000c72 <tile_background()>:
     c72:	af 92       	push	r10
     c74:	bf 92       	push	r11
     c76:	cf 92       	push	r12
     c78:	df 92       	push	r13
     c7a:	ef 92       	push	r14
     c7c:	ff 92       	push	r15
     c7e:	0f 93       	push	r16
     c80:	1f 93       	push	r17
     c82:	cf 93       	push	r28
     c84:	df 93       	push	r29
     c86:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     c8a:	98 95       	break
     c8c:	20 91 01 01 	lds	r18, 0x0101	; 0x800101 <(anonymous namespace)::scroll>
     c90:	30 e0       	ldi	r19, 0x00	; 0
     c92:	f1 2c       	mov	r15, r1
     c94:	e1 2c       	mov	r14, r1
     c96:	00 e0       	ldi	r16, 0x00	; 0
     c98:	aa 24       	eor	r10, r10
     c9a:	bb 24       	eor	r11, r11
     c9c:	a2 1a       	sub	r10, r18
     c9e:	b3 0a       	sbc	r11, r19
     ca0:	88 e8       	ldi	r24, 0x88	; 136
     ca2:	90 e0       	ldi	r25, 0x00	; 0
     ca4:	6c 01       	movw	r12, r24
     ca6:	c2 1a       	sub	r12, r18
     ca8:	d3 0a       	sbc	r13, r19
     caa:	e5 01       	movw	r28, r10
     cac:	10 2f       	mov	r17, r16
     cae:	21 2f       	mov	r18, r17
     cb0:	23 70       	andi	r18, 0x03	; 3
     cb2:	42 ef       	ldi	r20, 0xF2	; 242
     cb4:	50 e0       	ldi	r21, 0x00	; 0
     cb6:	b7 01       	movw	r22, r14
     cb8:	ce 01       	movw	r24, r28
     cba:	0e 94 11 15 	call	0x2a22	; 0x2a22 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>
     cbe:	1f 5f       	subi	r17, 0xFF	; 255
     cc0:	28 96       	adiw	r28, 0x08	; 8
     cc2:	cc 15       	cp	r28, r12
     cc4:	dd 05       	cpc	r29, r13
     cc6:	99 f7       	brne	.-26     	; 0xcae <tile_background()+0x3c>
     cc8:	0f 5f       	subi	r16, 0xFF	; 255
     cca:	88 e0       	ldi	r24, 0x08	; 8
     ccc:	e8 0e       	add	r14, r24
     cce:	f1 1c       	adc	r15, r1
     cd0:	08 30       	cpi	r16, 0x08	; 8
     cd2:	59 f7       	brne	.-42     	; 0xcaa <tile_background()+0x38>
     cd4:	98 95       	break
     cd6:	60 e0       	ldi	r22, 0x00	; 0
     cd8:	80 e0       	ldi	r24, 0x00	; 0
     cda:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     cde:	88 23       	and	r24, r24
     ce0:	69 f0       	breq	.+26     	; 0xcfc <tile_background()+0x8a>
     ce2:	90 e0       	ldi	r25, 0x00	; 0
     ce4:	89 2f       	mov	r24, r25
     ce6:	df 91       	pop	r29
     ce8:	cf 91       	pop	r28
     cea:	1f 91       	pop	r17
     cec:	0f 91       	pop	r16
     cee:	ff 90       	pop	r15
     cf0:	ef 90       	pop	r14
     cf2:	df 90       	pop	r13
     cf4:	cf 90       	pop	r12
     cf6:	bf 90       	pop	r11
     cf8:	af 90       	pop	r10
     cfa:	08 95       	ret
     cfc:	60 e0       	ldi	r22, 0x00	; 0
     cfe:	85 e0       	ldi	r24, 0x05	; 5
     d00:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d04:	91 e0       	ldi	r25, 0x01	; 1
     d06:	81 11       	cpse	r24, r1
     d08:	ed cf       	rjmp	.-38     	; 0xce4 <tile_background()+0x72>
     d0a:	eb cf       	rjmp	.-42     	; 0xce2 <tile_background()+0x70>

00000d0c <animated_actors()>:
     d0c:	cf 93       	push	r28
     d0e:	df 93       	push	r29
     d10:	81 e0       	ldi	r24, 0x01	; 1
     d12:	0e 94 7a 0e 	call	0x1cf4	; 0x1cf4 <Arduboy2Base::fillScreen(unsigned char)>
     d16:	98 95       	break
     d18:	c0 e0       	ldi	r28, 0x00	; 0
     d1a:	d1 e1       	ldi	r29, 0x11	; 17
     d1c:	2c 2f       	mov	r18, r28
     d1e:	21 70       	andi	r18, 0x01	; 1
     d20:	6c 2f       	mov	r22, r28
     d22:	66 95       	lsr	r22
     d24:	66 95       	lsr	r22
     d26:	66 95       	lsr	r22
     d28:	80 e1       	ldi	r24, 0x10	; 16
     d2a:	68 9f       	mul	r22, r24
     d2c:	b0 01       	movw	r22, r0
     d2e:	11 24       	eor	r1, r1
     d30:	6d 5f       	subi	r22, 0xFD	; 253
     d32:	7f 4f       	sbci	r23, 0xFF	; 255
     d34:	8c 2f       	mov	r24, r28
     d36:	87 70       	andi	r24, 0x07	; 7
     d38:	8d 9f       	mul	r24, r29
     d3a:	c0 01       	movw	r24, r0
     d3c:	11 24       	eor	r1, r1
     d3e:	40 ed       	ldi	r20, 0xD0	; 208
     d40:	50 e0       	ldi	r21, 0x00	; 0
     d42:	03 97       	sbiw	r24, 0x03	; 3
     d44:	0e 94 31 15 	call	0x2a62	; 0x2a62 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>
     d48:	cf 5f       	subi	r28, 0xFF	; 255
     d4a:	c0 32       	cpi	r28, 0x20	; 32
     d4c:	39 f7       	brne	.-50     	; 0xd1c <animated_actors()+0x10>
     d4e:	98 95       	break
     d50:	63 e0       	ldi	r22, 0x03	; 3
     d52:	80 e0       	ldi	r24, 0x00	; 0
     d54:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d58:	88 23       	and	r24, r24
     d5a:	29 f0       	breq	.+10     	; 0xd66 <animated_actors()+0x5a>
     d5c:	90 e0       	ldi	r25, 0x00	; 0
     d5e:	89 2f       	mov	r24, r25
     d60:	df 91       	pop	r29
     d62:	cf 91       	pop	r28
     d64:	08 95       	ret
     d66:	64 e0       	ldi	r22, 0x04	; 4
     d68:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     d6c:	91 e0       	ldi	r25, 0x01	; 1
     d6e:	88 23       	and	r24, r24
     d70:	a9 f3       	breq	.-22     	; 0xd5c <animated_actors()+0x50>
     d72:	89 2f       	mov	r24, r25
     d74:	df 91       	pop	r29
     d76:	cf 91       	pop	r28
     d78:	08 95       	ret

00000d7a <sprite_effects()>:
     d7a:	ef 92       	push	r14
     d7c:	ff 92       	push	r15
     d7e:	0f 93       	push	r16
     d80:	1f 93       	push	r17
     d82:	cf 93       	push	r28
     d84:	df 93       	push	r29
     d86:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     d8a:	98 95       	break
     d8c:	10 e0       	ldi	r17, 0x00	; 0
     d8e:	05 e1       	ldi	r16, 0x15	; 21
     d90:	81 2f       	mov	r24, r17
     d92:	87 70       	andi	r24, 0x07	; 7
     d94:	90 e1       	ldi	r25, 0x10	; 16
     d96:	89 9f       	mul	r24, r25
     d98:	70 01       	movw	r14, r0
     d9a:	11 24       	eor	r1, r1
     d9c:	c1 2f       	mov	r28, r17
     d9e:	c6 95       	lsr	r28
     da0:	c6 95       	lsr	r28
     da2:	c6 95       	lsr	r28
     da4:	c0 9f       	mul	r28, r16
     da6:	e0 01       	movw	r28, r0
     da8:	11 24       	eor	r1, r1
     daa:	23 96       	adiw	r28, 0x03	; 3
     dac:	20 e0       	ldi	r18, 0x00	; 0
     dae:	46 ec       	ldi	r20, 0xC6	; 198
     db0:	50 e0       	ldi	r21, 0x00	; 0
     db2:	be 01       	movw	r22, r28
     db4:	c7 01       	movw	r24, r14
     db6:	0e 94 5d 17 	call	0x2eba	; 0x2eba <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
     dba:	20 e0       	ldi	r18, 0x00	; 0
     dbc:	46 ec       	ldi	r20, 0xC6	; 198
     dbe:	50 e0       	ldi	r21, 0x00	; 0
     dc0:	be 01       	movw	r22, r28
     dc2:	c7 01       	movw	r24, r14
     dc4:	02 96       	adiw	r24, 0x02	; 2
     dc6:	0e 94 4d 17 	call	0x2e9a	; 0x2e9a <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>
     dca:	1f 5f       	subi	r17, 0xFF	; 255
     dcc:	10 31       	cpi	r17, 0x10	; 16
     dce:	01 f7       	brne	.-64     	; 0xd90 <sprite_effects()+0x16>
     dd0:	98 95       	break
     dd2:	64 e0       	ldi	r22, 0x04	; 4
     dd4:	81 e0       	ldi	r24, 0x01	; 1
     dd6:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     dda:	81 11       	cpse	r24, r1
     ddc:	09 c0       	rjmp	.+18     	; 0xdf0 <sprite_effects()+0x76>
     dde:	90 e0       	ldi	r25, 0x00	; 0
     de0:	89 2f       	mov	r24, r25
     de2:	df 91       	pop	r29
     de4:	cf 91       	pop	r28
     de6:	1f 91       	pop	r17
     de8:	0f 91       	pop	r16
     dea:	ff 90       	pop	r15
     dec:	ef 90       	pop	r14
     dee:	08 95       	ret
     df0:	63 e0       	ldi	r22, 0x03	; 3
     df2:	80 e0       	ldi	r24, 0x00	; 0
     df4:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     df8:	91 e0       	ldi	r25, 0x01	; 1
     dfa:	81 11       	cpse	r24, r1
     dfc:	f0 cf       	rjmp	.-32     	; 0xdde <sprite_effects()+0x64>
     dfe:	89 2f       	mov	r24, r25
     e00:	df 91       	pop	r29
     e02:	cf 91       	pop	r28
     e04:	1f 91       	pop	r17
     e06:	0f 91       	pop	r16
     e08:	ff 90       	pop	r15
     e0a:	ef 90       	pop	r14
     e0c:	08 95       	ret

00000e0e <separate_masks()>:
     e0e:	ef 92       	push	r14
     e10:	0f 93       	push	r16
     e12:	cf 93       	push	r28
     e14:	df 93       	push	r29
     e16:	81 e0       	ldi	r24, 0x01	; 1
     e18:	0e 94 7a 0e 	call	0x1cf4	; 0x1cf4 <Arduboy2Base::fillScreen(unsigned char)>
     e1c:	98 95       	break
     e1e:	c0 e0       	ldi	r28, 0x00	; 0
     e20:	d1 e1       	ldi	r29, 0x11	; 17
     e22:	6c 2f       	mov	r22, r28
     e24:	66 95       	lsr	r22
     e26:	66 95       	lsr	r22
     e28:	66 95       	lsr	r22
     e2a:	6d 9f       	mul	r22, r29
     e2c:	b0 01       	movw	r22, r0
     e2e:	11 24       	eor	r1, r1
     e30:	6b 5f       	subi	r22, 0xFB	; 251
     e32:	7f 4f       	sbci	r23, 0xFF	; 255
     e34:	8c 2f       	mov	r24, r28
     e36:	87 70       	andi	r24, 0x07	; 7
     e38:	e1 2c       	mov	r14, r1
     e3a:	00 e0       	ldi	r16, 0x00	; 0
     e3c:	24 eb       	ldi	r18, 0xB4	; 180
     e3e:	30 e0       	ldi	r19, 0x00	; 0
     e40:	4c eb       	ldi	r20, 0xBC	; 188
     e42:	50 e0       	ldi	r21, 0x00	; 0
     e44:	e0 e1       	ldi	r30, 0x10	; 16
     e46:	8e 9f       	mul	r24, r30
     e48:	c0 01       	movw	r24, r0
     e4a:	11 24       	eor	r1, r1
     e4c:	0e 94 01 15 	call	0x2a02	; 0x2a02 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>
     e50:	cf 5f       	subi	r28, 0xFF	; 255
     e52:	c0 31       	cpi	r28, 0x10	; 16
     e54:	31 f7       	brne	.-52     	; 0xe22 <separate_masks()+0x14>
     e56:	98 95       	break
     e58:	65 e0       	ldi	r22, 0x05	; 5
     e5a:	83 e0       	ldi	r24, 0x03	; 3
     e5c:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e60:	88 23       	and	r24, r24
     e62:	39 f0       	breq	.+14     	; 0xe72 <separate_masks()+0x64>
     e64:	90 e0       	ldi	r25, 0x00	; 0
     e66:	89 2f       	mov	r24, r25
     e68:	df 91       	pop	r29
     e6a:	cf 91       	pop	r28
     e6c:	0f 91       	pop	r16
     e6e:	ef 90       	pop	r14
     e70:	08 95       	ret
     e72:	66 e0       	ldi	r22, 0x06	; 6
     e74:	83 e0       	ldi	r24, 0x03	; 3
     e76:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     e7a:	91 e0       	ldi	r25, 0x01	; 1
     e7c:	88 23       	and	r24, r24
     e7e:	91 f3       	breq	.-28     	; 0xe64 <separate_masks()+0x56>
     e80:	89 2f       	mov	r24, r25
     e82:	df 91       	pop	r29
     e84:	cf 91       	pop	r28
     e86:	0f 91       	pop	r16
     e88:	ef 90       	pop	r14
     e8a:	08 95       	ret

00000e8c <raw_bitmaps()>:
     e8c:	ef 92       	push	r14
     e8e:	ff 92       	push	r15
     e90:	0f 93       	push	r16
     e92:	1f 93       	push	r17
     e94:	cf 93       	push	r28
     e96:	df 93       	push	r29
     e98:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     e9c:	98 95       	break
     e9e:	c0 e0       	ldi	r28, 0x00	; 0
     ea0:	8d ec       	ldi	r24, 0xCD	; 205
     ea2:	f8 2e       	mov	r15, r24
     ea4:	1d e0       	ldi	r17, 0x0D	; 13
     ea6:	db e0       	ldi	r29, 0x0B	; 11
     ea8:	cf 9d       	mul	r28, r15
     eaa:	81 2d       	mov	r24, r1
     eac:	11 24       	eor	r1, r1
     eae:	98 2f       	mov	r25, r24
     eb0:	96 95       	lsr	r25
     eb2:	96 95       	lsr	r25
     eb4:	96 95       	lsr	r25
     eb6:	91 9f       	mul	r25, r17
     eb8:	b0 01       	movw	r22, r0
     eba:	11 24       	eor	r1, r1
     ebc:	6e 5f       	subi	r22, 0xFE	; 254
     ebe:	7f 4f       	sbci	r23, 0xFF	; 255
     ec0:	89 2f       	mov	r24, r25
     ec2:	88 0f       	add	r24, r24
     ec4:	88 0f       	add	r24, r24
     ec6:	89 0f       	add	r24, r25
     ec8:	88 0f       	add	r24, r24
     eca:	9c 2f       	mov	r25, r28
     ecc:	98 1b       	sub	r25, r24
     ece:	9d 9f       	mul	r25, r29
     ed0:	c0 01       	movw	r24, r0
     ed2:	11 24       	eor	r1, r1
     ed4:	ee 24       	eor	r14, r14
     ed6:	e3 94       	inc	r14
     ed8:	08 e0       	ldi	r16, 0x08	; 8
     eda:	28 e0       	ldi	r18, 0x08	; 8
     edc:	4c ea       	ldi	r20, 0xAC	; 172
     ede:	50 e0       	ldi	r21, 0x00	; 0
     ee0:	03 97       	sbiw	r24, 0x03	; 3
     ee2:	0e 94 86 0e 	call	0x1d0c	; 0x1d0c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>
     ee6:	cf 5f       	subi	r28, 0xFF	; 255
     ee8:	c4 31       	cpi	r28, 0x14	; 20
     eea:	f1 f6       	brne	.-68     	; 0xea8 <raw_bitmaps()+0x1c>
     eec:	98 95       	break
     eee:	67 e0       	ldi	r22, 0x07	; 7
     ef0:	80 e0       	ldi	r24, 0x00	; 0
     ef2:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     ef6:	81 11       	cpse	r24, r1
     ef8:	09 c0       	rjmp	.+18     	; 0xf0c <raw_bitmaps()+0x80>
     efa:	90 e0       	ldi	r25, 0x00	; 0
     efc:	89 2f       	mov	r24, r25
     efe:	df 91       	pop	r29
     f00:	cf 91       	pop	r28
     f02:	1f 91       	pop	r17
     f04:	0f 91       	pop	r16
     f06:	ff 90       	pop	r15
     f08:	ef 90       	pop	r14
     f0a:	08 95       	ret
     f0c:	67 e0       	ldi	r22, 0x07	; 7
     f0e:	86 e0       	ldi	r24, 0x06	; 6
     f10:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     f14:	91 e0       	ldi	r25, 0x01	; 1
     f16:	81 11       	cpse	r24, r1
     f18:	f0 cf       	rjmp	.-32     	; 0xefa <raw_bitmaps()+0x6e>
     f1a:	89 2f       	mov	r24, r25
     f1c:	df 91       	pop	r29
     f1e:	cf 91       	pop	r28
     f20:	1f 91       	pop	r17
     f22:	0f 91       	pop	r16
     f24:	ff 90       	pop	r15
     f26:	ef 90       	pop	r14
     f28:	08 95       	ret

00000f2a <vector_hud()>:
     f2a:	0f 93       	push	r16
     f2c:	1f 93       	push	r17
     f2e:	cf 93       	push	r28
     f30:	df 93       	push	r29
     f32:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     f36:	98 95       	break
     f38:	18 e2       	ldi	r17, 0x28	; 40
     f3a:	c2 e0       	ldi	r28, 0x02	; 2
     f3c:	d0 e0       	ldi	r29, 0x00	; 0
     f3e:	01 e0       	ldi	r16, 0x01	; 1
     f40:	26 e0       	ldi	r18, 0x06	; 6
     f42:	4d e2       	ldi	r20, 0x2D	; 45
     f44:	be 01       	movw	r22, r28
     f46:	81 e0       	ldi	r24, 0x01	; 1
     f48:	90 e0       	ldi	r25, 0x00	; 0
     f4a:	0e 94 1b 0e 	call	0x1c36	; 0x1c36 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>
     f4e:	be 01       	movw	r22, r28
     f50:	6f 5f       	subi	r22, 0xFF	; 255
     f52:	7f 4f       	sbci	r23, 0xFF	; 255
     f54:	24 e0       	ldi	r18, 0x04	; 4
     f56:	41 2f       	mov	r20, r17
     f58:	82 e0       	ldi	r24, 0x02	; 2
     f5a:	90 e0       	ldi	r25, 0x00	; 0
     f5c:	0e 94 56 0e 	call	0x1cac	; 0x1cac <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
     f60:	2a 96       	adiw	r28, 0x0a	; 10
     f62:	18 50       	subi	r17, 0x08	; 8
     f64:	ca 32       	cpi	r28, 0x2A	; 42
     f66:	d1 05       	cpc	r29, r1
     f68:	51 f7       	brne	.-44     	; 0xf3e <vector_hud()+0x14>
     f6a:	29 e2       	ldi	r18, 0x29	; 41
     f6c:	30 e0       	ldi	r19, 0x00	; 0
     f6e:	49 e7       	ldi	r20, 0x79	; 121
     f70:	50 e0       	ldi	r21, 0x00	; 0
     f72:	65 e0       	ldi	r22, 0x05	; 5
     f74:	70 e0       	ldi	r23, 0x00	; 0
     f76:	88 e3       	ldi	r24, 0x38	; 56
     f78:	90 e0       	ldi	r25, 0x00	; 0
     f7a:	0e 94 4e 0c 	call	0x189c	; 0x189c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     f7e:	28 e3       	ldi	r18, 0x38	; 56
     f80:	30 e0       	ldi	r19, 0x00	; 0
     f82:	43 e5       	ldi	r20, 0x53	; 83
     f84:	50 e0       	ldi	r21, 0x00	; 0
     f86:	69 e2       	ldi	r22, 0x29	; 41
     f88:	70 e0       	ldi	r23, 0x00	; 0
     f8a:	89 e7       	ldi	r24, 0x79	; 121
     f8c:	90 e0       	ldi	r25, 0x00	; 0
     f8e:	0e 94 4e 0c 	call	0x189c	; 0x189c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>
     f92:	21 e0       	ldi	r18, 0x01	; 1
     f94:	4c e0       	ldi	r20, 0x0C	; 12
     f96:	63 e1       	ldi	r22, 0x13	; 19
     f98:	70 e0       	ldi	r23, 0x00	; 0
     f9a:	86 e5       	ldi	r24, 0x56	; 86
     f9c:	90 e0       	ldi	r25, 0x00	; 0
     f9e:	0e 94 94 0a 	call	0x1528	; 0x1528 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>
     fa2:	21 e0       	ldi	r18, 0x01	; 1
     fa4:	47 e0       	ldi	r20, 0x07	; 7
     fa6:	64 e1       	ldi	r22, 0x14	; 20
     fa8:	70 e0       	ldi	r23, 0x00	; 0
     faa:	80 e7       	ldi	r24, 0x70	; 112
     fac:	90 e0       	ldi	r25, 0x00	; 0
     fae:	0e 94 f8 0d 	call	0x1bf0	; 0x1bf0 <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>
     fb2:	98 95       	break
     fb4:	63 e0       	ldi	r22, 0x03	; 3
     fb6:	89 e1       	ldi	r24, 0x19	; 25
     fb8:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fbc:	81 11       	cpse	r24, r1
     fbe:	07 c0       	rjmp	.+14     	; 0xfce <vector_hud()+0xa4>
     fc0:	90 e0       	ldi	r25, 0x00	; 0
     fc2:	89 2f       	mov	r24, r25
     fc4:	df 91       	pop	r29
     fc6:	cf 91       	pop	r28
     fc8:	1f 91       	pop	r17
     fca:	0f 91       	pop	r16
     fcc:	08 95       	ret
     fce:	61 e2       	ldi	r22, 0x21	; 33
     fd0:	8c e2       	ldi	r24, 0x2C	; 44
     fd2:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fd6:	81 11       	cpse	r24, r1
     fd8:	f3 cf       	rjmp	.-26     	; 0xfc0 <vector_hud()+0x96>
     fda:	67 e0       	ldi	r22, 0x07	; 7
     fdc:	86 e5       	ldi	r24, 0x56	; 86
     fde:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fe2:	88 23       	and	r24, r24
     fe4:	69 f3       	breq	.-38     	; 0xfc0 <vector_hud()+0x96>
     fe6:	64 e1       	ldi	r22, 0x14	; 20
     fe8:	80 e7       	ldi	r24, 0x70	; 112
     fea:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
     fee:	91 e0       	ldi	r25, 0x01	; 1
     ff0:	81 11       	cpse	r24, r1
     ff2:	e7 cf       	rjmp	.-50     	; 0xfc2 <vector_hud()+0x98>
     ff4:	e5 cf       	rjmp	.-54     	; 0xfc0 <vector_hud()+0x96>

00000ff6 <score_text()>:
     ff6:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
     ffa:	81 e0       	ldi	r24, 0x01	; 1
     ffc:	0e 94 82 11 	call	0x2304	; 0x2304 <Arduboy2::setTextSize(unsigned char)>
    1000:	80 e0       	ldi	r24, 0x00	; 0
    1002:	0e 94 88 11 	call	0x2310	; 0x2310 <Arduboy2::setTextWrap(bool)>
    1006:	98 95       	break
    1008:	70 e0       	ldi	r23, 0x00	; 0
    100a:	60 e0       	ldi	r22, 0x00	; 0
    100c:	90 e0       	ldi	r25, 0x00	; 0
    100e:	80 e0       	ldi	r24, 0x00	; 0
    1010:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    1014:	69 e6       	ldi	r22, 0x69	; 105
    1016:	71 e0       	ldi	r23, 0x01	; 1
    1018:	88 e2       	ldi	r24, 0x28	; 40
    101a:	91 e0       	ldi	r25, 0x01	; 1
    101c:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    1020:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1024:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1028:	60 91 02 01 	lds	r22, 0x0102	; 0x800102 <(anonymous namespace)::score>
    102c:	70 91 03 01 	lds	r23, 0x0103	; 0x800103 <(anonymous namespace)::score+0x1>
    1030:	4a e0       	ldi	r20, 0x0A	; 10
    1032:	50 e0       	ldi	r21, 0x00	; 0
    1034:	88 e2       	ldi	r24, 0x28	; 40
    1036:	91 e0       	ldi	r25, 0x01	; 1
    1038:	0e 94 8e 18 	call	0x311c	; 0x311c <Print::print(unsigned int, int)>
    103c:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1040:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1044:	82 0f       	add	r24, r18
    1046:	93 1f       	adc	r25, r19
    1048:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    104c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1050:	6b e0       	ldi	r22, 0x0B	; 11
    1052:	70 e0       	ldi	r23, 0x00	; 0
    1054:	90 e0       	ldi	r25, 0x00	; 0
    1056:	80 e0       	ldi	r24, 0x00	; 0
    1058:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    105c:	63 e6       	ldi	r22, 0x63	; 99
    105e:	71 e0       	ldi	r23, 0x01	; 1
    1060:	88 e2       	ldi	r24, 0x28	; 40
    1062:	91 e0       	ldi	r25, 0x01	; 1
    1064:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    1068:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    106c:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1070:	82 0f       	add	r24, r18
    1072:	93 1f       	adc	r25, r19
    1074:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1078:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    107c:	40 e1       	ldi	r20, 0x10	; 16
    107e:	50 e0       	ldi	r21, 0x00	; 0
    1080:	6e e2       	ldi	r22, 0x2E	; 46
    1082:	70 e0       	ldi	r23, 0x00	; 0
    1084:	88 e2       	ldi	r24, 0x28	; 40
    1086:	91 e0       	ldi	r25, 0x01	; 1
    1088:	0e 94 73 18 	call	0x30e6	; 0x30e6 <Print::print(int, int)>
    108c:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1090:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1094:	82 0f       	add	r24, r18
    1096:	93 1f       	adc	r25, r19
    1098:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    109c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10a0:	66 e1       	ldi	r22, 0x16	; 22
    10a2:	70 e0       	ldi	r23, 0x00	; 0
    10a4:	90 e0       	ldi	r25, 0x00	; 0
    10a6:	80 e0       	ldi	r24, 0x00	; 0
    10a8:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    10ac:	6f e5       	ldi	r22, 0x5F	; 95
    10ae:	71 e0       	ldi	r23, 0x01	; 1
    10b0:	88 e2       	ldi	r24, 0x28	; 40
    10b2:	91 e0       	ldi	r25, 0x01	; 1
    10b4:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    10b8:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10bc:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10c0:	82 0f       	add	r24, r18
    10c2:	93 1f       	adc	r25, r19
    10c4:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10c8:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10cc:	4a e0       	ldi	r20, 0x0A	; 10
    10ce:	50 e0       	ldi	r21, 0x00	; 0
    10d0:	61 e1       	ldi	r22, 0x11	; 17
    10d2:	70 e0       	ldi	r23, 0x00	; 0
    10d4:	88 e2       	ldi	r24, 0x28	; 40
    10d6:	91 e0       	ldi	r25, 0x01	; 1
    10d8:	0e 94 73 18 	call	0x30e6	; 0x30e6 <Print::print(int, int)>
    10dc:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    10e0:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    10e4:	82 0f       	add	r24, r18
    10e6:	93 1f       	adc	r25, r19
    10e8:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    10ec:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    10f0:	6b e5       	ldi	r22, 0x5B	; 91
    10f2:	71 e0       	ldi	r23, 0x01	; 1
    10f4:	88 e2       	ldi	r24, 0x28	; 40
    10f6:	91 e0       	ldi	r25, 0x01	; 1
    10f8:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    10fc:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1100:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1104:	82 0f       	add	r24, r18
    1106:	93 1f       	adc	r25, r19
    1108:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    110c:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1110:	98 95       	break
    1112:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1116:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    111a:	49 97       	sbiw	r24, 0x19	; 25
    111c:	19 f0       	breq	.+6      	; 0x1124 <score_text()+0x12e>
    111e:	20 e0       	ldi	r18, 0x00	; 0
    1120:	82 2f       	mov	r24, r18
    1122:	08 95       	ret
    1124:	0e 94 78 11 	call	0x22f0	; 0x22f0 <Arduboy2::getCursorX()>
    1128:	21 e0       	ldi	r18, 0x01	; 1
    112a:	c0 97       	sbiw	r24, 0x30	; 48
    112c:	c1 f7       	brne	.-16     	; 0x111e <score_text()+0x128>
    112e:	f8 cf       	rjmp	.-16     	; 0x1120 <score_text()+0x12a>

00001130 <dialog_text()>:
    1130:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
    1134:	81 e0       	ldi	r24, 0x01	; 1
    1136:	0e 94 82 11 	call	0x2304	; 0x2304 <Arduboy2::setTextSize(unsigned char)>
    113a:	81 e0       	ldi	r24, 0x01	; 1
    113c:	0e 94 88 11 	call	0x2310	; 0x2310 <Arduboy2::setTextWrap(bool)>
    1140:	98 95       	break
    1142:	66 e2       	ldi	r22, 0x26	; 38
    1144:	71 e0       	ldi	r23, 0x01	; 1
    1146:	88 e2       	ldi	r24, 0x28	; 40
    1148:	91 e0       	ldi	r25, 0x01	; 1
    114a:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    114e:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    1152:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    1156:	98 95       	break
    1158:	80 e0       	ldi	r24, 0x00	; 0
    115a:	0e 94 88 11 	call	0x2310	; 0x2310 <Arduboy2::setTextWrap(bool)>
    115e:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    1162:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    1166:	c4 97       	sbiw	r24, 0x34	; 52
    1168:	19 f0       	breq	.+6      	; 0x1170 <dialog_text()+0x40>
    116a:	20 e0       	ldi	r18, 0x00	; 0
    116c:	82 2f       	mov	r24, r18
    116e:	08 95       	ret
    1170:	0e 94 7d 11 	call	0x22fa	; 0x22fa <Arduboy2::getCursorY()>
    1174:	21 e0       	ldi	r18, 0x01	; 1
    1176:	40 97       	sbiw	r24, 0x10	; 16
    1178:	c1 f7       	brne	.-16     	; 0x116a <dialog_text()+0x3a>
    117a:	f8 cf       	rjmp	.-16     	; 0x116c <dialog_text()+0x3c>

0000117c <title_text()>:
    117c:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
    1180:	82 e0       	ldi	r24, 0x02	; 2
    1182:	0e 94 82 11 	call	0x2304	; 0x2304 <Arduboy2::setTextSize(unsigned char)>
    1186:	6c e0       	ldi	r22, 0x0C	; 12
    1188:	70 e0       	ldi	r23, 0x00	; 0
    118a:	89 e0       	ldi	r24, 0x09	; 9
    118c:	90 e0       	ldi	r25, 0x00	; 0
    118e:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    1192:	98 95       	break
    1194:	6c e1       	ldi	r22, 0x1C	; 28
    1196:	71 e0       	ldi	r23, 0x01	; 1
    1198:	88 e2       	ldi	r24, 0x28	; 40
    119a:	91 e0       	ldi	r25, 0x01	; 1
    119c:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    11a0:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11a4:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11a8:	81 e0       	ldi	r24, 0x01	; 1
    11aa:	0e 94 82 11 	call	0x2304	; 0x2304 <Arduboy2::setTextSize(unsigned char)>
    11ae:	6a e2       	ldi	r22, 0x2A	; 42
    11b0:	70 e0       	ldi	r23, 0x00	; 0
    11b2:	87 e2       	ldi	r24, 0x27	; 39
    11b4:	90 e0       	ldi	r25, 0x00	; 0
    11b6:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    11ba:	64 e1       	ldi	r22, 0x14	; 20
    11bc:	71 e0       	ldi	r23, 0x01	; 1
    11be:	88 e2       	ldi	r24, 0x28	; 40
    11c0:	91 e0       	ldi	r25, 0x01	; 1
    11c2:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    11c6:	20 91 2f 01 	lds	r18, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11ca:	30 91 30 01 	lds	r19, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11ce:	82 0f       	add	r24, r18
    11d0:	93 1f       	adc	r25, r19
    11d2:	90 93 30 01 	sts	0x0130, r25	; 0x800130 <(anonymous namespace)::written+0x1>
    11d6:	80 93 2f 01 	sts	0x012F, r24	; 0x80012f <(anonymous namespace)::written>
    11da:	98 95       	break
    11dc:	80 91 2f 01 	lds	r24, 0x012F	; 0x80012f <(anonymous namespace)::written>
    11e0:	90 91 30 01 	lds	r25, 0x0130	; 0x800130 <(anonymous namespace)::written+0x1>
    11e4:	40 97       	sbiw	r24, 0x10	; 16
    11e6:	19 f0       	breq	.+6      	; 0x11ee <title_text()+0x72>
    11e8:	20 e0       	ldi	r18, 0x00	; 0
    11ea:	82 2f       	mov	r24, r18
    11ec:	08 95       	ret
    11ee:	0e 94 78 11 	call	0x22f0	; 0x22f0 <Arduboy2::getCursorX()>
    11f2:	21 e0       	ldi	r18, 0x01	; 1
    11f4:	81 35       	cpi	r24, 0x51	; 81
    11f6:	91 05       	cpc	r25, r1
    11f8:	b9 f7       	brne	.-18     	; 0x11e8 <title_text()+0x6c>
    11fa:	f7 cf       	rjmp	.-18     	; 0x11ea <title_text()+0x6e>

000011fc <display_transfer()>:
    11fc:	0f 93       	push	r16
    11fe:	81 e0       	ldi	r24, 0x01	; 1
    1200:	0e 94 7a 0e 	call	0x1cf4	; 0x1cf4 <Arduboy2Base::fillScreen(unsigned char)>
    1204:	00 e0       	ldi	r16, 0x00	; 0
    1206:	2d e0       	ldi	r18, 0x0D	; 13
    1208:	4b e2       	ldi	r20, 0x2B	; 43
    120a:	62 e1       	ldi	r22, 0x12	; 18
    120c:	70 e0       	ldi	r23, 0x00	; 0
    120e:	8c e0       	ldi	r24, 0x0C	; 12
    1210:	90 e0       	ldi	r25, 0x00	; 0
    1212:	0e 94 56 0e 	call	0x1cac	; 0x1cac <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    1216:	98 95       	break
    1218:	81 e0       	ldi	r24, 0x01	; 1
    121a:	0e 94 ac 0f 	call	0x1f58	; 0x1f58 <Arduboy2Base::display(bool)>
    121e:	98 95       	break
    1220:	60 e0       	ldi	r22, 0x00	; 0
    1222:	80 e0       	ldi	r24, 0x00	; 0
    1224:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    1228:	88 23       	and	r24, r24
    122a:	21 f0       	breq	.+8      	; 0x1234 <display_transfer()+0x38>
    122c:	90 e0       	ldi	r25, 0x00	; 0
    122e:	89 2f       	mov	r24, r25
    1230:	0f 91       	pop	r16
    1232:	08 95       	ret
    1234:	6f e3       	ldi	r22, 0x3F	; 63
    1236:	8f e7       	ldi	r24, 0x7F	; 127
    1238:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    123c:	91 e0       	ldi	r25, 0x01	; 1
    123e:	81 11       	cpse	r24, r1
    1240:	f5 cf       	rjmp	.-22     	; 0x122c <display_transfer()+0x30>
    1242:	89 2f       	mov	r24, r25
    1244:	0f 91       	pop	r16
    1246:	08 95       	ret

00001248 <game_frame()>:
    1248:	9f 92       	push	r9
    124a:	af 92       	push	r10
    124c:	bf 92       	push	r11
    124e:	cf 92       	push	r12
    1250:	df 92       	push	r13
    1252:	ef 92       	push	r14
    1254:	ff 92       	push	r15
    1256:	0f 93       	push	r16
    1258:	1f 93       	push	r17
    125a:	cf 93       	push	r28
    125c:	df 93       	push	r29
    125e:	cd b7       	in	r28, 0x3d	; 61
    1260:	de b7       	in	r29, 0x3e	; 62
    1262:	2c 97       	sbiw	r28, 0x0c	; 12
    1264:	0f b6       	in	r0, 0x3f	; 63
    1266:	f8 94       	cli
    1268:	de bf       	out	0x3e, r29	; 62
    126a:	0f be       	out	0x3f, r0	; 63
    126c:	cd bf       	out	0x3d, r28	; 61
    126e:	c0 90 05 01 	lds	r12, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    1272:	d0 90 06 01 	lds	r13, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    1276:	b0 90 04 01 	lds	r11, 0x0104	; 0x800104 <(anonymous namespace)::points>
    127a:	0e 94 d0 0f 	call	0x1fa0	; 0x1fa0 <Arduboy2Base::pollButtons()>
    127e:	86 e0       	ldi	r24, 0x06	; 6
    1280:	e5 e1       	ldi	r30, 0x15	; 21
    1282:	f1 e0       	ldi	r31, 0x01	; 1
    1284:	de 01       	movw	r26, r28
    1286:	17 96       	adiw	r26, 0x07	; 7
    1288:	01 90       	ld	r0, Z+
    128a:	0d 92       	st	X+, r0
    128c:	8a 95       	dec	r24
    128e:	e1 f7       	brne	.-8      	; 0x1288 <game_frame()+0x40>
    1290:	98 95       	break
    1292:	0e 94 d0 0f 	call	0x1fa0	; 0x1fa0 <Arduboy2Base::pollButtons()>
    1296:	80 e4       	ldi	r24, 0x40	; 64
    1298:	0e 94 b1 0f 	call	0x1f62	; 0x1f62 <Arduboy2Base::pressed(unsigned char)>
    129c:	88 23       	and	r24, r24
    129e:	19 f0       	breq	.+6      	; 0x12a6 <game_frame()+0x5e>
    12a0:	83 e0       	ldi	r24, 0x03	; 3
    12a2:	c8 0e       	add	r12, r24
    12a4:	d1 1c       	adc	r13, r1
    12a6:	88 e0       	ldi	r24, 0x08	; 8
    12a8:	0e 94 d9 0f 	call	0x1fb2	; 0x1fb2 <Arduboy2Base::justPressed(unsigned char)>
    12ac:	24 e2       	ldi	r18, 0x24	; 36
    12ae:	a2 2e       	mov	r10, r18
    12b0:	91 2c       	mov	r9, r1
    12b2:	81 11       	cpse	r24, r1
    12b4:	03 c0       	rjmp	.+6      	; 0x12bc <game_frame()+0x74>
    12b6:	98 e2       	ldi	r25, 0x28	; 40
    12b8:	a9 2e       	mov	r10, r25
    12ba:	91 2c       	mov	r9, r1
    12bc:	4c 2d       	mov	r20, r12
    12be:	da 82       	std	Y+2, r13	; 0x02
    12c0:	c9 82       	std	Y+1, r12	; 0x01
    12c2:	6a 2d       	mov	r22, r10
    12c4:	ab 82       	std	Y+3, r10	; 0x03
    12c6:	9c 82       	std	Y+4, r9	; 0x04
    12c8:	88 e0       	ldi	r24, 0x08	; 8
    12ca:	8d 83       	std	Y+5, r24	; 0x05
    12cc:	8e 83       	std	Y+6, r24	; 0x06
    12ce:	ef 80       	ldd	r14, Y+7	; 0x07
    12d0:	f8 84       	ldd	r15, Y+8	; 0x08
    12d2:	09 85       	ldd	r16, Y+9	; 0x09
    12d4:	1a 85       	ldd	r17, Y+10	; 0x0a
    12d6:	2b 85       	ldd	r18, Y+11	; 0x0b
    12d8:	3c 85       	ldd	r19, Y+12	; 0x0c
    12da:	5a 81       	ldd	r21, Y+2	; 0x02
    12dc:	79 2d       	mov	r23, r9
    12de:	98 e0       	ldi	r25, 0x08	; 8
    12e0:	0e 94 f1 0f 	call	0x1fe2	; 0x1fe2 <Arduboy2Base::collide(Rect, Rect)>
    12e4:	81 11       	cpse	r24, r1
    12e6:	b3 94       	inc	r11
    12e8:	d0 92 06 01 	sts	0x0106, r13	; 0x800106 <(anonymous namespace)::player_x+0x1>
    12ec:	c0 92 05 01 	sts	0x0105, r12	; 0x800105 <(anonymous namespace)::player_x>
    12f0:	b0 92 04 01 	sts	0x0104, r11	; 0x800104 <(anonymous namespace)::points>
    12f4:	0e 94 8b 11 	call	0x2316	; 0x2316 <Arduboy2::clear()>
    12f8:	01 e0       	ldi	r16, 0x01	; 1
    12fa:	20 e1       	ldi	r18, 0x10	; 16
    12fc:	40 e8       	ldi	r20, 0x80	; 128
    12fe:	60 e3       	ldi	r22, 0x30	; 48
    1300:	70 e0       	ldi	r23, 0x00	; 0
    1302:	90 e0       	ldi	r25, 0x00	; 0
    1304:	80 e0       	ldi	r24, 0x00	; 0
    1306:	0e 94 56 0e 	call	0x1cac	; 0x1cac <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>
    130a:	10 e0       	ldi	r17, 0x00	; 0
    130c:	00 e0       	ldi	r16, 0x00	; 0
    130e:	f1 2c       	mov	r15, r1
    1310:	6f 2d       	mov	r22, r15
    1312:	63 70       	andi	r22, 0x03	; 3
    1314:	70 e0       	ldi	r23, 0x00	; 0
    1316:	6d 5c       	subi	r22, 0xCD	; 205
    1318:	7f 4f       	sbci	r23, 0xFF	; 255
    131a:	20 e0       	ldi	r18, 0x00	; 0
    131c:	48 e0       	ldi	r20, 0x08	; 8
    131e:	c8 01       	movw	r24, r16
    1320:	0e 94 50 0e 	call	0x1ca0	; 0x1ca0 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>
    1324:	f3 94       	inc	r15
    1326:	03 5f       	subi	r16, 0xF3	; 243
    1328:	1f 4f       	sbci	r17, 0xFF	; 255
    132a:	8a e0       	ldi	r24, 0x0A	; 10
    132c:	f8 12       	cpse	r15, r24
    132e:	f0 cf       	rjmp	.-32     	; 0x1310 <game_frame()+0xc8>
    1330:	20 e0       	ldi	r18, 0x00	; 0
    1332:	47 e7       	ldi	r20, 0x77	; 119
    1334:	51 e0       	ldi	r21, 0x01	; 1
    1336:	6a 2d       	mov	r22, r10
    1338:	79 2d       	mov	r23, r9
    133a:	c6 01       	movw	r24, r12
    133c:	0e 94 21 15 	call	0x2a42	; 0x2a42 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    1340:	8c e0       	ldi	r24, 0x0C	; 12
    1342:	c8 2e       	mov	r12, r24
    1344:	d1 2c       	mov	r13, r1
    1346:	10 e0       	ldi	r17, 0x00	; 0
    1348:	09 e0       	ldi	r16, 0x09	; 9
    134a:	61 2f       	mov	r22, r17
    134c:	61 70       	andi	r22, 0x01	; 1
    134e:	60 9f       	mul	r22, r16
    1350:	b0 01       	movw	r22, r0
    1352:	11 24       	eor	r1, r1
    1354:	6e 5e       	subi	r22, 0xEE	; 238
    1356:	7f 4f       	sbci	r23, 0xFF	; 255
    1358:	20 e0       	ldi	r18, 0x00	; 0
    135a:	47 e7       	ldi	r20, 0x77	; 119
    135c:	51 e0       	ldi	r21, 0x01	; 1
    135e:	c6 01       	movw	r24, r12
    1360:	0e 94 21 15 	call	0x2a42	; 0x2a42 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>
    1364:	1f 5f       	subi	r17, 0xFF	; 255
    1366:	8c e1       	ldi	r24, 0x1C	; 28
    1368:	c8 0e       	add	r12, r24
    136a:	d1 1c       	adc	r13, r1
    136c:	14 30       	cpi	r17, 0x04	; 4
    136e:	69 f7       	brne	.-38     	; 0x134a <game_frame()+0x102>
    1370:	70 e0       	ldi	r23, 0x00	; 0
    1372:	60 e0       	ldi	r22, 0x00	; 0
    1374:	90 e0       	ldi	r25, 0x00	; 0
    1376:	80 e0       	ldi	r24, 0x00	; 0
    1378:	0e 94 6f 11 	call	0x22de	; 0x22de <Arduboy2::setCursor(int, int)>
    137c:	60 e7       	ldi	r22, 0x70	; 112
    137e:	71 e0       	ldi	r23, 0x01	; 1
    1380:	88 e2       	ldi	r24, 0x28	; 40
    1382:	91 e0       	ldi	r25, 0x01	; 1
    1384:	0e 94 9c 17 	call	0x2f38	; 0x2f38 <Print::print(__FlashStringHelper const*)>
    1388:	4a e0       	ldi	r20, 0x0A	; 10
    138a:	50 e0       	ldi	r21, 0x00	; 0
    138c:	6b 2d       	mov	r22, r11
    138e:	88 e2       	ldi	r24, 0x28	; 40
    1390:	91 e0       	ldi	r25, 0x01	; 1
    1392:	0e 94 87 18 	call	0x310e	; 0x310e <Print::print(unsigned char, int)>
    1396:	0e 94 a7 0f 	call	0x1f4e	; 0x1f4e <Arduboy2Base::display()>
    139a:	98 95       	break
    139c:	80 91 05 01 	lds	r24, 0x0105	; 0x800105 <(anonymous namespace)::player_x>
    13a0:	90 91 06 01 	lds	r25, 0x0106	; 0x800106 <(anonymous namespace)::player_x+0x1>
    13a4:	c3 97       	sbiw	r24, 0x33	; 51
    13a6:	a1 f0       	breq	.+40     	; 0x13d0 <game_frame()+0x188>
    13a8:	90 e0       	ldi	r25, 0x00	; 0
    13aa:	89 2f       	mov	r24, r25
    13ac:	2c 96       	adiw	r28, 0x0c	; 12
    13ae:	0f b6       	in	r0, 0x3f	; 63
    13b0:	f8 94       	cli
    13b2:	de bf       	out	0x3e, r29	; 62
    13b4:	0f be       	out	0x3f, r0	; 63
    13b6:	cd bf       	out	0x3d, r28	; 61
    13b8:	df 91       	pop	r29
    13ba:	cf 91       	pop	r28
    13bc:	1f 91       	pop	r17
    13be:	0f 91       	pop	r16
    13c0:	ff 90       	pop	r15
    13c2:	ef 90       	pop	r14
    13c4:	df 90       	pop	r13
    13c6:	cf 90       	pop	r12
    13c8:	bf 90       	pop	r11
    13ca:	af 90       	pop	r10
    13cc:	9f 90       	pop	r9
    13ce:	08 95       	ret
    13d0:	80 91 04 01 	lds	r24, 0x0104	; 0x800104 <(anonymous namespace)::points>
    13d4:	83 30       	cpi	r24, 0x03	; 3
    13d6:	41 f7       	brne	.-48     	; 0x13a8 <game_frame()+0x160>
    13d8:	68 e2       	ldi	r22, 0x28	; 40
    13da:	83 e3       	ldi	r24, 0x33	; 51
    13dc:	0e 94 73 0a 	call	0x14e6	; 0x14e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>
    13e0:	91 e0       	ldi	r25, 0x01	; 1
    13e2:	81 11       	cpse	r24, r1
    13e4:	e2 cf       	rjmp	.-60     	; 0x13aa <game_frame()+0x162>
    13e6:	e0 cf       	rjmp	.-64     	; 0x13a8 <game_frame()+0x160>

000013e8 <Print::availableForWrite()>:
    13e8:	90 e0       	ldi	r25, 0x00	; 0
    13ea:	80 e0       	ldi	r24, 0x00	; 0
    13ec:	08 95       	ret

000013ee <Print::flush()>:
    13ee:	08 95       	ret

000013f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>:
    13f0:	90 e1       	ldi	r25, 0x10	; 16
    13f2:	21 e0       	ldi	r18, 0x01	; 1
    13f4:	61 fd       	sbrc	r22, 1
    13f6:	24 e0       	ldi	r18, 0x04	; 4
    13f8:	60 fd       	sbrc	r22, 0
    13fa:	22 0f       	add	r18, r18
    13fc:	62 fd       	sbrc	r22, 2
    13fe:	22 95       	swap	r18
    1400:	68 7f       	andi	r22, 0xF8	; 248
    1402:	96 9f       	mul	r25, r22
    1404:	d0 01       	movw	r26, r0
    1406:	11 24       	eor	r1, r1
    1408:	a8 0f       	add	r26, r24
    140a:	a6 5c       	subi	r26, 0xC6	; 198
    140c:	be 4f       	sbci	r27, 0xFE	; 254
    140e:	8c 91       	ld	r24, X
    1410:	40 ff       	sbrs	r20, 0
    1412:	03 c0       	rjmp	.+6      	; 0x141a <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]+0x2a>
    1414:	82 2b       	or	r24, r18
    1416:	8c 93       	st	X, r24
    1418:	08 95       	ret
    141a:	20 95       	com	r18
    141c:	82 23       	and	r24, r18
    141e:	8c 93       	st	X, r24
    1420:	08 95       	ret

00001422 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>:
    1422:	48 0f       	add	r20, r24
    1424:	59 2f       	mov	r21, r25
    1426:	51 1d       	adc	r21, r1
    1428:	14 16       	cp	r1, r20
    142a:	15 06       	cpc	r1, r21
    142c:	0c f0       	brlt	.+2      	; 0x1430 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xe>
    142e:	4e c0       	rjmp	.+156    	; 0x14cc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1430:	80 38       	cpi	r24, 0x80	; 128
    1432:	91 05       	cpc	r25, r1
    1434:	0c f0       	brlt	.+2      	; 0x1438 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x16>
    1436:	4a c0       	rjmp	.+148    	; 0x14cc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1438:	97 ff       	sbrs	r25, 7
    143a:	02 c0       	rjmp	.+4      	; 0x1440 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x1e>
    143c:	90 e0       	ldi	r25, 0x00	; 0
    143e:	80 e0       	ldi	r24, 0x00	; 0
    1440:	41 38       	cpi	r20, 0x81	; 129
    1442:	51 05       	cpc	r21, r1
    1444:	0c f0       	brlt	.+2      	; 0x1448 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>
    1446:	43 c0       	rjmp	.+134    	; 0x14ce <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xac>
    1448:	48 1b       	sub	r20, r24
    144a:	fb 01       	movw	r30, r22
    144c:	77 fd       	sbrc	r23, 7
    144e:	37 96       	adiw	r30, 0x07	; 7
    1450:	f5 95       	asr	r31
    1452:	e7 95       	ror	r30
    1454:	f5 95       	asr	r31
    1456:	e7 95       	ror	r30
    1458:	f5 95       	asr	r31
    145a:	e7 95       	ror	r30
    145c:	f6 95       	lsr	r31
    145e:	fe 2f       	mov	r31, r30
    1460:	ee 27       	eor	r30, r30
    1462:	f7 95       	ror	r31
    1464:	e7 95       	ror	r30
    1466:	e8 0f       	add	r30, r24
    1468:	f9 1f       	adc	r31, r25
    146a:	e6 5c       	subi	r30, 0xC6	; 198
    146c:	fe 4f       	sbci	r31, 0xFE	; 254
    146e:	67 70       	andi	r22, 0x07	; 7
    1470:	77 27       	eor	r23, r23
    1472:	81 e0       	ldi	r24, 0x01	; 1
    1474:	90 e0       	ldi	r25, 0x00	; 0
    1476:	01 c0       	rjmp	.+2      	; 0x147a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x58>
    1478:	88 0f       	add	r24, r24
    147a:	6a 95       	dec	r22
    147c:	ea f7       	brpl	.-6      	; 0x1478 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x56>
    147e:	38 2f       	mov	r19, r24
    1480:	22 23       	and	r18, r18
    1482:	91 f0       	breq	.+36     	; 0x14a8 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x86>
    1484:	21 30       	cpi	r18, 0x01	; 1
    1486:	11 f5       	brne	.+68     	; 0x14cc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1488:	8f ef       	ldi	r24, 0xFF	; 255
    148a:	84 0f       	add	r24, r20
    148c:	44 23       	and	r20, r20
    148e:	f1 f0       	breq	.+60     	; 0x14cc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    1490:	af 01       	movw	r20, r30
    1492:	4f 5f       	subi	r20, 0xFF	; 255
    1494:	5f 4f       	sbci	r21, 0xFF	; 255
    1496:	48 0f       	add	r20, r24
    1498:	51 1d       	adc	r21, r1
    149a:	80 81       	ld	r24, Z
    149c:	83 2b       	or	r24, r19
    149e:	81 93       	st	Z+, r24
    14a0:	e4 17       	cp	r30, r20
    14a2:	f5 07       	cpc	r31, r21
    14a4:	d1 f7       	brne	.-12     	; 0x149a <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x78>
    14a6:	08 95       	ret
    14a8:	98 2f       	mov	r25, r24
    14aa:	90 95       	com	r25
    14ac:	2f ef       	ldi	r18, 0xFF	; 255
    14ae:	24 0f       	add	r18, r20
    14b0:	44 23       	and	r20, r20
    14b2:	61 f0       	breq	.+24     	; 0x14cc <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0xaa>
    14b4:	af 01       	movw	r20, r30
    14b6:	4f 5f       	subi	r20, 0xFF	; 255
    14b8:	5f 4f       	sbci	r21, 0xFF	; 255
    14ba:	24 0f       	add	r18, r20
    14bc:	35 2f       	mov	r19, r21
    14be:	31 1d       	adc	r19, r1
    14c0:	80 81       	ld	r24, Z
    14c2:	89 23       	and	r24, r25
    14c4:	81 93       	st	Z+, r24
    14c6:	2e 17       	cp	r18, r30
    14c8:	3f 07       	cpc	r19, r31
    14ca:	d1 f7       	brne	.-12     	; 0x14c0 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x9e>
    14cc:	08 95       	ret
    14ce:	40 e8       	ldi	r20, 0x80	; 128
    14d0:	50 e0       	ldi	r21, 0x00	; 0
    14d2:	ba cf       	rjmp	.-140    	; 0x1448 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]+0x26>

000014d4 <Arduboy2Base::drawPixel(int, int, unsigned char)>:
    14d4:	80 38       	cpi	r24, 0x80	; 128
    14d6:	91 05       	cpc	r25, r1
    14d8:	28 f4       	brcc	.+10     	; 0x14e4 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    14da:	60 34       	cpi	r22, 0x40	; 64
    14dc:	71 05       	cpc	r23, r1
    14de:	10 f4       	brcc	.+4      	; 0x14e4 <Arduboy2Base::drawPixel(int, int, unsigned char)+0x10>
    14e0:	0c 94 f8 09 	jmp	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    14e4:	08 95       	ret

000014e6 <Arduboy2Base::getPixel(unsigned char, unsigned char)>:
    14e6:	46 2f       	mov	r20, r22
    14e8:	47 70       	andi	r20, 0x07	; 7
    14ea:	66 95       	lsr	r22
    14ec:	66 95       	lsr	r22
    14ee:	66 95       	lsr	r22
    14f0:	90 e8       	ldi	r25, 0x80	; 128
    14f2:	69 9f       	mul	r22, r25
    14f4:	b0 01       	movw	r22, r0
    14f6:	11 24       	eor	r1, r1
    14f8:	66 5c       	subi	r22, 0xC6	; 198
    14fa:	7e 4f       	sbci	r23, 0xFE	; 254
    14fc:	86 0f       	add	r24, r22
    14fe:	97 2f       	mov	r25, r23
    1500:	91 1d       	adc	r25, r1
    1502:	fc 01       	movw	r30, r24
    1504:	80 81       	ld	r24, Z
    1506:	90 e0       	ldi	r25, 0x00	; 0
    1508:	21 e0       	ldi	r18, 0x01	; 1
    150a:	30 e0       	ldi	r19, 0x00	; 0
    150c:	04 2e       	mov	r0, r20
    150e:	02 c0       	rjmp	.+4      	; 0x1514 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2e>
    1510:	22 0f       	add	r18, r18
    1512:	33 1f       	adc	r19, r19
    1514:	0a 94       	dec	r0
    1516:	e2 f7       	brpl	.-8      	; 0x1510 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x2a>
    1518:	82 23       	and	r24, r18
    151a:	93 23       	and	r25, r19
    151c:	02 c0       	rjmp	.+4      	; 0x1522 <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x3c>
    151e:	95 95       	asr	r25
    1520:	87 95       	ror	r24
    1522:	4a 95       	dec	r20
    1524:	e2 f7       	brpl	.-8      	; 0x151e <Arduboy2Base::getPixel(unsigned char, unsigned char)+0x38>
    1526:	08 95       	ret

00001528 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)>:
    1528:	2f 92       	push	r2
    152a:	3f 92       	push	r3
    152c:	4f 92       	push	r4
    152e:	5f 92       	push	r5
    1530:	6f 92       	push	r6
    1532:	7f 92       	push	r7
    1534:	8f 92       	push	r8
    1536:	9f 92       	push	r9
    1538:	af 92       	push	r10
    153a:	bf 92       	push	r11
    153c:	cf 92       	push	r12
    153e:	df 92       	push	r13
    1540:	ef 92       	push	r14
    1542:	ff 92       	push	r15
    1544:	0f 93       	push	r16
    1546:	1f 93       	push	r17
    1548:	cf 93       	push	r28
    154a:	df 93       	push	r29
    154c:	cd b7       	in	r28, 0x3d	; 61
    154e:	de b7       	in	r29, 0x3e	; 62
    1550:	2b 97       	sbiw	r28, 0x0b	; 11
    1552:	0f b6       	in	r0, 0x3f	; 63
    1554:	f8 94       	cli
    1556:	de bf       	out	0x3e, r29	; 62
    1558:	0f be       	out	0x3f, r0	; 63
    155a:	cd bf       	out	0x3d, r28	; 61
    155c:	6c 01       	movw	r12, r24
    155e:	7b 01       	movw	r14, r22
    1560:	29 87       	std	Y+9, r18	; 0x09
    1562:	24 2f       	mov	r18, r20
    1564:	30 e0       	ldi	r19, 0x00	; 0
    1566:	3b 87       	std	Y+11, r19	; 0x0b
    1568:	2a 87       	std	Y+10, r18	; 0x0a
    156a:	01 e0       	ldi	r16, 0x01	; 1
    156c:	10 e0       	ldi	r17, 0x00	; 0
    156e:	02 1b       	sub	r16, r18
    1570:	13 0b       	sbc	r17, r19
    1572:	c9 01       	movw	r24, r18
    1574:	91 95       	neg	r25
    1576:	81 95       	neg	r24
    1578:	91 09       	sbc	r25, r1
    157a:	9c 01       	movw	r18, r24
    157c:	22 0f       	add	r18, r18
    157e:	33 1f       	adc	r19, r19
    1580:	38 87       	std	Y+8, r19	; 0x08
    1582:	2f 83       	std	Y+7, r18	; 0x07
    1584:	30 e8       	ldi	r19, 0x80	; 128
    1586:	c3 16       	cp	r12, r19
    1588:	d1 04       	cpc	r13, r1
    158a:	88 f4       	brcc	.+34     	; 0x15ae <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    158c:	6a 85       	ldd	r22, Y+10	; 0x0a
    158e:	7b 85       	ldd	r23, Y+11	; 0x0b
    1590:	6e 0d       	add	r22, r14
    1592:	7f 1d       	adc	r23, r15
    1594:	60 34       	cpi	r22, 0x40	; 64
    1596:	71 05       	cpc	r23, r1
    1598:	08 f4       	brcc	.+2      	; 0x159c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>
    159a:	7b c1       	rjmp	.+758    	; 0x1892 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x36a>
    159c:	b7 01       	movw	r22, r14
    159e:	8a 85       	ldd	r24, Y+10	; 0x0a
    15a0:	9b 85       	ldd	r25, Y+11	; 0x0b
    15a2:	68 1b       	sub	r22, r24
    15a4:	79 0b       	sbc	r23, r25
    15a6:	60 34       	cpi	r22, 0x40	; 64
    15a8:	71 05       	cpc	r23, r1
    15aa:	08 f4       	brcc	.+2      	; 0x15ae <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    15ac:	64 c1       	rjmp	.+712    	; 0x1876 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x34e>
    15ae:	8a 85       	ldd	r24, Y+10	; 0x0a
    15b0:	9b 85       	ldd	r25, Y+11	; 0x0b
    15b2:	8c 0d       	add	r24, r12
    15b4:	9d 1d       	adc	r25, r13
    15b6:	9e 83       	std	Y+6, r25	; 0x06
    15b8:	8d 83       	std	Y+5, r24	; 0x05
    15ba:	80 38       	cpi	r24, 0x80	; 128
    15bc:	91 05       	cpc	r25, r1
    15be:	08 f0       	brcs	.+2      	; 0x15c2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x9a>
    15c0:	43 c1       	rjmp	.+646    	; 0x1848 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x320>
    15c2:	f7 fc       	sbrc	r15, 7
    15c4:	0a c0       	rjmp	.+20     	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    15c6:	56 01       	movw	r10, r12
    15c8:	2a 85       	ldd	r18, Y+10	; 0x0a
    15ca:	3b 85       	ldd	r19, Y+11	; 0x0b
    15cc:	a2 1a       	sub	r10, r18
    15ce:	b3 0a       	sbc	r11, r19
    15d0:	30 e4       	ldi	r19, 0x40	; 64
    15d2:	e3 16       	cp	r14, r19
    15d4:	f1 04       	cpc	r15, r1
    15d6:	0c f4       	brge	.+2      	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    15d8:	53 c1       	rjmp	.+678    	; 0x1880 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x358>
    15da:	2a 85       	ldd	r18, Y+10	; 0x0a
    15dc:	3b 85       	ldd	r19, Y+11	; 0x0b
    15de:	23 2b       	or	r18, r19
    15e0:	09 f4       	brne	.+2      	; 0x15e4 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xbc>
    15e2:	c2 c0       	rjmp	.+388    	; 0x1768 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    15e4:	c6 01       	movw	r24, r12
    15e6:	01 97       	sbiw	r24, 0x01	; 1
    15e8:	9c 83       	std	Y+4, r25	; 0x04
    15ea:	8b 83       	std	Y+3, r24	; 0x03
    15ec:	96 01       	movw	r18, r12
    15ee:	2f 5f       	subi	r18, 0xFF	; 255
    15f0:	3f 4f       	sbci	r19, 0xFF	; 255
    15f2:	3a 83       	std	Y+2, r19	; 0x02
    15f4:	29 83       	std	Y+1, r18	; 0x01
    15f6:	17 01       	movw	r2, r14
    15f8:	3f ef       	ldi	r19, 0xFF	; 255
    15fa:	23 1a       	sub	r2, r19
    15fc:	33 0a       	sbc	r3, r19
    15fe:	71 2c       	mov	r7, r1
    1600:	61 2c       	mov	r6, r1
    1602:	44 24       	eor	r4, r4
    1604:	43 94       	inc	r4
    1606:	51 2c       	mov	r5, r1
    1608:	43 c0       	rjmp	.+134    	; 0x1690 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    160a:	47 01       	movw	r8, r14
    160c:	2a 85       	ldd	r18, Y+10	; 0x0a
    160e:	3b 85       	ldd	r19, Y+11	; 0x0b
    1610:	82 1a       	sub	r8, r18
    1612:	93 0a       	sbc	r9, r19
    1614:	b7 fc       	sbrc	r11, 7
    1616:	05 c0       	rjmp	.+10     	; 0x1622 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1618:	30 e4       	ldi	r19, 0x40	; 64
    161a:	a3 16       	cp	r10, r19
    161c:	b1 04       	cpc	r11, r1
    161e:	0c f4       	brge	.+2      	; 0x1622 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1620:	bc c0       	rjmp	.+376    	; 0x179a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x272>
    1622:	97 fc       	sbrc	r9, 7
    1624:	05 c0       	rjmp	.+10     	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1626:	90 e4       	ldi	r25, 0x40	; 64
    1628:	89 16       	cp	r8, r25
    162a:	91 04       	cpc	r9, r1
    162c:	0c f4       	brge	.+2      	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    162e:	df c0       	rjmp	.+446    	; 0x17ee <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2c6>
    1630:	46 01       	movw	r8, r12
    1632:	8a 85       	ldd	r24, Y+10	; 0x0a
    1634:	9b 85       	ldd	r25, Y+11	; 0x0b
    1636:	88 1a       	sub	r8, r24
    1638:	99 0a       	sbc	r9, r25
    163a:	2d 81       	ldd	r18, Y+5	; 0x05
    163c:	3e 81       	ldd	r19, Y+6	; 0x06
    163e:	20 38       	cpi	r18, 0x80	; 128
    1640:	31 05       	cpc	r19, r1
    1642:	08 f0       	brcs	.+2      	; 0x1646 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x11e>
    1644:	71 c0       	rjmp	.+226    	; 0x1728 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x200>
    1646:	57 01       	movw	r10, r14
    1648:	a6 18       	sub	r10, r6
    164a:	b7 08       	sbc	r11, r7
    164c:	37 fc       	sbrc	r3, 7
    164e:	05 c0       	rjmp	.+10     	; 0x165a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1650:	30 e4       	ldi	r19, 0x40	; 64
    1652:	23 16       	cp	r2, r19
    1654:	31 04       	cpc	r3, r1
    1656:	0c f4       	brge	.+2      	; 0x165a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1658:	de c0       	rjmp	.+444    	; 0x1816 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ee>
    165a:	b7 fc       	sbrc	r11, 7
    165c:	05 c0       	rjmp	.+10     	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    165e:	90 e4       	ldi	r25, 0x40	; 64
    1660:	a9 16       	cp	r10, r25
    1662:	b1 04       	cpc	r11, r1
    1664:	0c f4       	brge	.+2      	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1666:	b2 c0       	rjmp	.+356    	; 0x17cc <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a4>
    1668:	8b 81       	ldd	r24, Y+3	; 0x03
    166a:	9c 81       	ldd	r25, Y+4	; 0x04
    166c:	01 97       	sbiw	r24, 0x01	; 1
    166e:	9c 83       	std	Y+4, r25	; 0x04
    1670:	8b 83       	std	Y+3, r24	; 0x03
    1672:	29 81       	ldd	r18, Y+1	; 0x01
    1674:	3a 81       	ldd	r19, Y+2	; 0x02
    1676:	2f 5f       	subi	r18, 0xFF	; 255
    1678:	3f 4f       	sbci	r19, 0xFF	; 255
    167a:	3a 83       	std	Y+2, r19	; 0x02
    167c:	29 83       	std	Y+1, r18	; 0x01
    167e:	3f ef       	ldi	r19, 0xFF	; 255
    1680:	23 1a       	sub	r2, r19
    1682:	33 0a       	sbc	r3, r19
    1684:	8a 85       	ldd	r24, Y+10	; 0x0a
    1686:	9b 85       	ldd	r25, Y+11	; 0x0b
    1688:	68 16       	cp	r6, r24
    168a:	79 06       	cpc	r7, r25
    168c:	0c f0       	brlt	.+2      	; 0x1690 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x168>
    168e:	6c c0       	rjmp	.+216    	; 0x1768 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x240>
    1690:	17 fd       	sbrc	r17, 7
    1692:	11 c0       	rjmp	.+34     	; 0x16b6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x18e>
    1694:	2a 85       	ldd	r18, Y+10	; 0x0a
    1696:	3b 85       	ldd	r19, Y+11	; 0x0b
    1698:	21 50       	subi	r18, 0x01	; 1
    169a:	31 09       	sbc	r19, r1
    169c:	3b 87       	std	Y+11, r19	; 0x0b
    169e:	2a 87       	std	Y+10, r18	; 0x0a
    16a0:	8f 81       	ldd	r24, Y+7	; 0x07
    16a2:	98 85       	ldd	r25, Y+8	; 0x08
    16a4:	02 96       	adiw	r24, 0x02	; 2
    16a6:	98 87       	std	Y+8, r25	; 0x08
    16a8:	8f 83       	std	Y+7, r24	; 0x07
    16aa:	08 0f       	add	r16, r24
    16ac:	19 1f       	adc	r17, r25
    16ae:	2c 0d       	add	r18, r12
    16b0:	3d 1d       	adc	r19, r13
    16b2:	3e 83       	std	Y+6, r19	; 0x06
    16b4:	2d 83       	std	Y+5, r18	; 0x05
    16b6:	9f ef       	ldi	r25, 0xFF	; 255
    16b8:	69 1a       	sub	r6, r25
    16ba:	79 0a       	sbc	r7, r25
    16bc:	22 e0       	ldi	r18, 0x02	; 2
    16be:	42 0e       	add	r4, r18
    16c0:	51 1c       	adc	r5, r1
    16c2:	04 0d       	add	r16, r4
    16c4:	15 1d       	adc	r17, r5
    16c6:	aa 84       	ldd	r10, Y+10	; 0x0a
    16c8:	bb 84       	ldd	r11, Y+11	; 0x0b
    16ca:	ae 0c       	add	r10, r14
    16cc:	bf 1c       	adc	r11, r15
    16ce:	89 81       	ldd	r24, Y+1	; 0x01
    16d0:	9a 81       	ldd	r25, Y+2	; 0x02
    16d2:	80 38       	cpi	r24, 0x80	; 128
    16d4:	91 05       	cpc	r25, r1
    16d6:	08 f4       	brcc	.+2      	; 0x16da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1b2>
    16d8:	98 cf       	rjmp	.-208    	; 0x160a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xe2>
    16da:	2b 81       	ldd	r18, Y+3	; 0x03
    16dc:	3c 81       	ldd	r19, Y+4	; 0x04
    16de:	20 38       	cpi	r18, 0x80	; 128
    16e0:	31 05       	cpc	r19, r1
    16e2:	08 f0       	brcs	.+2      	; 0x16e6 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1be>
    16e4:	a5 cf       	rjmp	.-182    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    16e6:	47 01       	movw	r8, r14
    16e8:	8a 85       	ldd	r24, Y+10	; 0x0a
    16ea:	9b 85       	ldd	r25, Y+11	; 0x0b
    16ec:	88 1a       	sub	r8, r24
    16ee:	99 0a       	sbc	r9, r25
    16f0:	b7 fc       	sbrc	r11, 7
    16f2:	a2 c0       	rjmp	.+324    	; 0x1838 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x310>
    16f4:	80 e4       	ldi	r24, 0x40	; 64
    16f6:	a8 16       	cp	r10, r24
    16f8:	b1 04       	cpc	r11, r1
    16fa:	0c f4       	brge	.+2      	; 0x16fe <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1d6>
    16fc:	59 c0       	rjmp	.+178    	; 0x17b0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    16fe:	c6 01       	movw	r24, r12
    1700:	86 19       	sub	r24, r6
    1702:	97 09       	sbc	r25, r7
    1704:	80 38       	cpi	r24, 0x80	; 128
    1706:	91 05       	cpc	r25, r1
    1708:	08 f0       	brcs	.+2      	; 0x170c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    170a:	92 cf       	rjmp	.-220    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    170c:	97 fc       	sbrc	r9, 7
    170e:	90 cf       	rjmp	.-224    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1710:	20 e4       	ldi	r18, 0x40	; 64
    1712:	82 16       	cp	r8, r18
    1714:	91 04       	cpc	r9, r1
    1716:	0c f0       	brlt	.+2      	; 0x171a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1f2>
    1718:	8b cf       	rjmp	.-234    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    171a:	49 85       	ldd	r20, Y+9	; 0x09
    171c:	b4 01       	movw	r22, r8
    171e:	8b 81       	ldd	r24, Y+3	; 0x03
    1720:	9c 81       	ldd	r25, Y+4	; 0x04
    1722:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1726:	84 cf       	rjmp	.-248    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1728:	90 e8       	ldi	r25, 0x80	; 128
    172a:	89 16       	cp	r8, r25
    172c:	91 04       	cpc	r9, r1
    172e:	08 f0       	brcs	.+2      	; 0x1732 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x20a>
    1730:	9b cf       	rjmp	.-202    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1732:	57 01       	movw	r10, r14
    1734:	a6 18       	sub	r10, r6
    1736:	b7 08       	sbc	r11, r7
    1738:	37 fc       	sbrc	r3, 7
    173a:	09 c0       	rjmp	.+18     	; 0x174e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    173c:	20 e4       	ldi	r18, 0x40	; 64
    173e:	22 16       	cp	r2, r18
    1740:	31 04       	cpc	r3, r1
    1742:	2c f4       	brge	.+10     	; 0x174e <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x226>
    1744:	49 85       	ldd	r20, Y+9	; 0x09
    1746:	b1 01       	movw	r22, r2
    1748:	c4 01       	movw	r24, r8
    174a:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    174e:	b7 fc       	sbrc	r11, 7
    1750:	8b cf       	rjmp	.-234    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1752:	30 e4       	ldi	r19, 0x40	; 64
    1754:	a3 16       	cp	r10, r19
    1756:	b1 04       	cpc	r11, r1
    1758:	0c f0       	brlt	.+2      	; 0x175c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x234>
    175a:	86 cf       	rjmp	.-244    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    175c:	49 85       	ldd	r20, Y+9	; 0x09
    175e:	b5 01       	movw	r22, r10
    1760:	c4 01       	movw	r24, r8
    1762:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1766:	80 cf       	rjmp	.-256    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    1768:	2b 96       	adiw	r28, 0x0b	; 11
    176a:	0f b6       	in	r0, 0x3f	; 63
    176c:	f8 94       	cli
    176e:	de bf       	out	0x3e, r29	; 62
    1770:	0f be       	out	0x3f, r0	; 63
    1772:	cd bf       	out	0x3d, r28	; 61
    1774:	df 91       	pop	r29
    1776:	cf 91       	pop	r28
    1778:	1f 91       	pop	r17
    177a:	0f 91       	pop	r16
    177c:	ff 90       	pop	r15
    177e:	ef 90       	pop	r14
    1780:	df 90       	pop	r13
    1782:	cf 90       	pop	r12
    1784:	bf 90       	pop	r11
    1786:	af 90       	pop	r10
    1788:	9f 90       	pop	r9
    178a:	8f 90       	pop	r8
    178c:	7f 90       	pop	r7
    178e:	6f 90       	pop	r6
    1790:	5f 90       	pop	r5
    1792:	4f 90       	pop	r4
    1794:	3f 90       	pop	r3
    1796:	2f 90       	pop	r2
    1798:	08 95       	ret
    179a:	49 85       	ldd	r20, Y+9	; 0x09
    179c:	b5 01       	movw	r22, r10
    179e:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17a2:	c6 01       	movw	r24, r12
    17a4:	86 19       	sub	r24, r6
    17a6:	97 09       	sbc	r25, r7
    17a8:	80 38       	cpi	r24, 0x80	; 128
    17aa:	91 05       	cpc	r25, r1
    17ac:	08 f0       	brcs	.+2      	; 0x17b0 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x288>
    17ae:	39 cf       	rjmp	.-398    	; 0x1622 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    17b0:	49 85       	ldd	r20, Y+9	; 0x09
    17b2:	b5 01       	movw	r22, r10
    17b4:	8b 81       	ldd	r24, Y+3	; 0x03
    17b6:	9c 81       	ldd	r25, Y+4	; 0x04
    17b8:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17bc:	c3 01       	movw	r24, r6
    17be:	8c 0d       	add	r24, r12
    17c0:	9d 1d       	adc	r25, r13
    17c2:	80 38       	cpi	r24, 0x80	; 128
    17c4:	91 05       	cpc	r25, r1
    17c6:	08 f0       	brcs	.+2      	; 0x17ca <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2a2>
    17c8:	a1 cf       	rjmp	.-190    	; 0x170c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    17ca:	2b cf       	rjmp	.-426    	; 0x1622 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    17cc:	49 85       	ldd	r20, Y+9	; 0x09
    17ce:	b5 01       	movw	r22, r10
    17d0:	8d 81       	ldd	r24, Y+5	; 0x05
    17d2:	9e 81       	ldd	r25, Y+6	; 0x06
    17d4:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17d8:	20 e8       	ldi	r18, 0x80	; 128
    17da:	82 16       	cp	r8, r18
    17dc:	91 04       	cpc	r9, r1
    17de:	08 f0       	brcs	.+2      	; 0x17e2 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2ba>
    17e0:	43 cf       	rjmp	.-378    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    17e2:	49 85       	ldd	r20, Y+9	; 0x09
    17e4:	b5 01       	movw	r22, r10
    17e6:	c4 01       	movw	r24, r8
    17e8:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17ec:	3d cf       	rjmp	.-390    	; 0x1668 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x140>
    17ee:	49 85       	ldd	r20, Y+9	; 0x09
    17f0:	b4 01       	movw	r22, r8
    17f2:	89 81       	ldd	r24, Y+1	; 0x01
    17f4:	9a 81       	ldd	r25, Y+2	; 0x02
    17f6:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    17fa:	c6 01       	movw	r24, r12
    17fc:	86 19       	sub	r24, r6
    17fe:	97 09       	sbc	r25, r7
    1800:	80 38       	cpi	r24, 0x80	; 128
    1802:	91 05       	cpc	r25, r1
    1804:	08 f0       	brcs	.+2      	; 0x1808 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x2e0>
    1806:	14 cf       	rjmp	.-472    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1808:	49 85       	ldd	r20, Y+9	; 0x09
    180a:	b4 01       	movw	r22, r8
    180c:	8b 81       	ldd	r24, Y+3	; 0x03
    180e:	9c 81       	ldd	r25, Y+4	; 0x04
    1810:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1814:	0d cf       	rjmp	.-486    	; 0x1630 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x108>
    1816:	49 85       	ldd	r20, Y+9	; 0x09
    1818:	b1 01       	movw	r22, r2
    181a:	8d 81       	ldd	r24, Y+5	; 0x05
    181c:	9e 81       	ldd	r25, Y+6	; 0x06
    181e:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1822:	80 e8       	ldi	r24, 0x80	; 128
    1824:	88 16       	cp	r8, r24
    1826:	91 04       	cpc	r9, r1
    1828:	08 f0       	brcs	.+2      	; 0x182c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x304>
    182a:	17 cf       	rjmp	.-466    	; 0x165a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    182c:	49 85       	ldd	r20, Y+9	; 0x09
    182e:	b1 01       	movw	r22, r2
    1830:	c4 01       	movw	r24, r8
    1832:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1836:	11 cf       	rjmp	.-478    	; 0x165a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x132>
    1838:	c3 01       	movw	r24, r6
    183a:	8c 0d       	add	r24, r12
    183c:	9d 1d       	adc	r25, r13
    183e:	80 38       	cpi	r24, 0x80	; 128
    1840:	91 05       	cpc	r25, r1
    1842:	08 f4       	brcc	.+2      	; 0x1846 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x31e>
    1844:	ee ce       	rjmp	.-548    	; 0x1622 <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xfa>
    1846:	62 cf       	rjmp	.-316    	; 0x170c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x1e4>
    1848:	56 01       	movw	r10, r12
    184a:	2a 85       	ldd	r18, Y+10	; 0x0a
    184c:	3b 85       	ldd	r19, Y+11	; 0x0b
    184e:	a2 1a       	sub	r10, r18
    1850:	b3 0a       	sbc	r11, r19
    1852:	30 e8       	ldi	r19, 0x80	; 128
    1854:	a3 16       	cp	r10, r19
    1856:	b1 04       	cpc	r11, r1
    1858:	08 f0       	brcs	.+2      	; 0x185c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x334>
    185a:	bf ce       	rjmp	.-642    	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    185c:	f7 fc       	sbrc	r15, 7
    185e:	bd ce       	rjmp	.-646    	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1860:	80 e4       	ldi	r24, 0x40	; 64
    1862:	e8 16       	cp	r14, r24
    1864:	f1 04       	cpc	r15, r1
    1866:	0c f0       	brlt	.+2      	; 0x186a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    1868:	b8 ce       	rjmp	.-656    	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    186a:	49 85       	ldd	r20, Y+9	; 0x09
    186c:	b7 01       	movw	r22, r14
    186e:	c5 01       	movw	r24, r10
    1870:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1874:	b2 ce       	rjmp	.-668    	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1876:	49 85       	ldd	r20, Y+9	; 0x09
    1878:	c6 01       	movw	r24, r12
    187a:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    187e:	97 ce       	rjmp	.-722    	; 0x15ae <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x86>
    1880:	49 85       	ldd	r20, Y+9	; 0x09
    1882:	b7 01       	movw	r22, r14
    1884:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1888:	80 e8       	ldi	r24, 0x80	; 128
    188a:	a8 16       	cp	r10, r24
    188c:	b1 04       	cpc	r11, r1
    188e:	68 f3       	brcs	.-38     	; 0x186a <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x342>
    1890:	a4 ce       	rjmp	.-696    	; 0x15da <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0xb2>
    1892:	49 85       	ldd	r20, Y+9	; 0x09
    1894:	c6 01       	movw	r24, r12
    1896:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    189a:	80 ce       	rjmp	.-768    	; 0x159c <Arduboy2Base::drawCircle(int, int, unsigned char, unsigned char)+0x74>

0000189c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)>:
    189c:	2f 92       	push	r2
    189e:	3f 92       	push	r3
    18a0:	4f 92       	push	r4
    18a2:	5f 92       	push	r5
    18a4:	6f 92       	push	r6
    18a6:	7f 92       	push	r7
    18a8:	8f 92       	push	r8
    18aa:	9f 92       	push	r9
    18ac:	af 92       	push	r10
    18ae:	bf 92       	push	r11
    18b0:	cf 92       	push	r12
    18b2:	df 92       	push	r13
    18b4:	ef 92       	push	r14
    18b6:	ff 92       	push	r15
    18b8:	0f 93       	push	r16
    18ba:	1f 93       	push	r17
    18bc:	cf 93       	push	r28
    18be:	df 93       	push	r29
    18c0:	00 d0       	rcall	.+0      	; 0x18c2 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x26>
    18c2:	1f 92       	push	r1
    18c4:	cd b7       	in	r28, 0x3d	; 61
    18c6:	de b7       	in	r29, 0x3e	; 62
    18c8:	9b 83       	std	Y+3, r25	; 0x03
    18ca:	8a 83       	std	Y+2, r24	; 0x02
    18cc:	7b 01       	movw	r14, r22
    18ce:	6a 01       	movw	r12, r20
    18d0:	09 83       	std	Y+1, r16	; 0x01
    18d2:	39 01       	movw	r6, r18
    18d4:	66 1a       	sub	r6, r22
    18d6:	77 0a       	sbc	r7, r23
    18d8:	77 fe       	sbrs	r7, 7
    18da:	03 c0       	rjmp	.+6      	; 0x18e2 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x46>
    18dc:	71 94       	neg	r7
    18de:	61 94       	neg	r6
    18e0:	71 08       	sbc	r7, r1
    18e2:	56 01       	movw	r10, r12
    18e4:	8a 81       	ldd	r24, Y+2	; 0x02
    18e6:	9b 81       	ldd	r25, Y+3	; 0x03
    18e8:	a8 1a       	sub	r10, r24
    18ea:	b9 0a       	sbc	r11, r25
    18ec:	b7 fe       	sbrs	r11, 7
    18ee:	03 c0       	rjmp	.+6      	; 0x18f6 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x5a>
    18f0:	b1 94       	neg	r11
    18f2:	a1 94       	neg	r10
    18f4:	b1 08       	sbc	r11, r1
    18f6:	a6 14       	cp	r10, r6
    18f8:	b7 04       	cpc	r11, r7
    18fa:	5c f4       	brge	.+22     	; 0x1912 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x76>
    18fc:	9c 2d       	mov	r25, r12
    18fe:	8d 2d       	mov	r24, r13
    1900:	69 01       	movw	r12, r18
    1902:	29 2f       	mov	r18, r25
    1904:	38 2f       	mov	r19, r24
    1906:	9a 81       	ldd	r25, Y+2	; 0x02
    1908:	8b 81       	ldd	r24, Y+3	; 0x03
    190a:	fb 82       	std	Y+3, r15	; 0x03
    190c:	ea 82       	std	Y+2, r14	; 0x02
    190e:	e9 2e       	mov	r14, r25
    1910:	f8 2e       	mov	r15, r24
    1912:	8a 81       	ldd	r24, Y+2	; 0x02
    1914:	9b 81       	ldd	r25, Y+3	; 0x03
    1916:	c8 16       	cp	r12, r24
    1918:	d9 06       	cpc	r13, r25
    191a:	0c f0       	brlt	.+2      	; 0x191e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x82>
    191c:	5e c0       	rjmp	.+188    	; 0x19da <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x13e>
    191e:	1c 01       	movw	r2, r24
    1920:	2c 18       	sub	r2, r12
    1922:	3d 08       	sbc	r3, r13
    1924:	27 01       	movw	r4, r14
    1926:	42 1a       	sub	r4, r18
    1928:	53 0a       	sbc	r5, r19
    192a:	57 fc       	sbrc	r5, 7
    192c:	7e c0       	rjmp	.+252    	; 0x1a2a <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18e>
    192e:	81 01       	movw	r16, r2
    1930:	15 95       	asr	r17
    1932:	07 95       	ror	r16
    1934:	81 e0       	ldi	r24, 0x01	; 1
    1936:	2e 15       	cp	r18, r14
    1938:	3f 05       	cpc	r19, r15
    193a:	0c f0       	brlt	.+2      	; 0x193e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    193c:	62 c0       	rjmp	.+196    	; 0x1a02 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>
    193e:	79 01       	movw	r14, r18
    1940:	2a 81       	ldd	r18, Y+2	; 0x02
    1942:	9b 81       	ldd	r25, Y+3	; 0x03
    1944:	db 82       	std	Y+3, r13	; 0x03
    1946:	ca 82       	std	Y+2, r12	; 0x02
    1948:	c2 2e       	mov	r12, r18
    194a:	d9 2e       	mov	r13, r25
    194c:	88 2e       	mov	r8, r24
    194e:	88 0f       	add	r24, r24
    1950:	99 08       	sbc	r9, r9
    1952:	1a c0       	rjmp	.+52     	; 0x1988 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xec>
    1954:	90 e8       	ldi	r25, 0x80	; 128
    1956:	e9 16       	cp	r14, r25
    1958:	f1 04       	cpc	r15, r1
    195a:	30 f4       	brcc	.+12     	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    195c:	8a 81       	ldd	r24, Y+2	; 0x02
    195e:	9b 81       	ldd	r25, Y+3	; 0x03
    1960:	80 34       	cpi	r24, 0x40	; 64
    1962:	91 05       	cpc	r25, r1
    1964:	08 f4       	brcc	.+2      	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    1966:	4f c0       	rjmp	.+158    	; 0x1a06 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x16a>
    1968:	04 19       	sub	r16, r4
    196a:	15 09       	sbc	r17, r5
    196c:	17 ff       	sbrs	r17, 7
    196e:	04 c0       	rjmp	.+8      	; 0x1978 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xdc>
    1970:	e8 0c       	add	r14, r8
    1972:	f9 1c       	adc	r15, r9
    1974:	02 0d       	add	r16, r2
    1976:	13 1d       	adc	r17, r3
    1978:	8a 81       	ldd	r24, Y+2	; 0x02
    197a:	9b 81       	ldd	r25, Y+3	; 0x03
    197c:	01 96       	adiw	r24, 0x01	; 1
    197e:	9b 83       	std	Y+3, r25	; 0x03
    1980:	8a 83       	std	Y+2, r24	; 0x02
    1982:	c8 16       	cp	r12, r24
    1984:	d9 06       	cpc	r13, r25
    1986:	9c f0       	brlt	.+38     	; 0x19ae <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x112>
    1988:	a6 14       	cp	r10, r6
    198a:	b7 04       	cpc	r11, r7
    198c:	1c f3       	brlt	.-58     	; 0x1954 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb8>
    198e:	8a 81       	ldd	r24, Y+2	; 0x02
    1990:	9b 81       	ldd	r25, Y+3	; 0x03
    1992:	80 38       	cpi	r24, 0x80	; 128
    1994:	91 05       	cpc	r25, r1
    1996:	40 f7       	brcc	.-48     	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    1998:	90 e4       	ldi	r25, 0x40	; 64
    199a:	e9 16       	cp	r14, r25
    199c:	f1 04       	cpc	r15, r1
    199e:	20 f7       	brcc	.-56     	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19a0:	49 81       	ldd	r20, Y+1	; 0x01
    19a2:	b7 01       	movw	r22, r14
    19a4:	8a 81       	ldd	r24, Y+2	; 0x02
    19a6:	9b 81       	ldd	r25, Y+3	; 0x03
    19a8:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    19ac:	dd cf       	rjmp	.-70     	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    19ae:	0f 90       	pop	r0
    19b0:	0f 90       	pop	r0
    19b2:	0f 90       	pop	r0
    19b4:	df 91       	pop	r29
    19b6:	cf 91       	pop	r28
    19b8:	1f 91       	pop	r17
    19ba:	0f 91       	pop	r16
    19bc:	ff 90       	pop	r15
    19be:	ef 90       	pop	r14
    19c0:	df 90       	pop	r13
    19c2:	cf 90       	pop	r12
    19c4:	bf 90       	pop	r11
    19c6:	af 90       	pop	r10
    19c8:	9f 90       	pop	r9
    19ca:	8f 90       	pop	r8
    19cc:	7f 90       	pop	r7
    19ce:	6f 90       	pop	r6
    19d0:	5f 90       	pop	r5
    19d2:	4f 90       	pop	r4
    19d4:	3f 90       	pop	r3
    19d6:	2f 90       	pop	r2
    19d8:	08 95       	ret
    19da:	16 01       	movw	r2, r12
    19dc:	8a 81       	ldd	r24, Y+2	; 0x02
    19de:	9b 81       	ldd	r25, Y+3	; 0x03
    19e0:	28 1a       	sub	r2, r24
    19e2:	39 0a       	sbc	r3, r25
    19e4:	29 01       	movw	r4, r18
    19e6:	4e 18       	sub	r4, r14
    19e8:	5f 08       	sbc	r5, r15
    19ea:	57 fc       	sbrc	r5, 7
    19ec:	12 c0       	rjmp	.+36     	; 0x1a12 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x176>
    19ee:	81 01       	movw	r16, r2
    19f0:	15 95       	asr	r17
    19f2:	07 95       	ror	r16
    19f4:	8f ef       	ldi	r24, 0xFF	; 255
    19f6:	e2 16       	cp	r14, r18
    19f8:	f3 06       	cpc	r15, r19
    19fa:	0c f0       	brlt	.+2      	; 0x19fe <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    19fc:	a7 cf       	rjmp	.-178    	; 0x194c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    19fe:	81 e0       	ldi	r24, 0x01	; 1
    1a00:	a5 cf       	rjmp	.-182    	; 0x194c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    1a02:	8f ef       	ldi	r24, 0xFF	; 255
    1a04:	9c cf       	rjmp	.-200    	; 0x193e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    1a06:	49 81       	ldd	r20, Y+1	; 0x01
    1a08:	bc 01       	movw	r22, r24
    1a0a:	c7 01       	movw	r24, r14
    1a0c:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1a10:	ab cf       	rjmp	.-170    	; 0x1968 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xcc>
    1a12:	51 94       	neg	r5
    1a14:	41 94       	neg	r4
    1a16:	51 08       	sbc	r5, r1
    1a18:	81 01       	movw	r16, r2
    1a1a:	15 95       	asr	r17
    1a1c:	07 95       	ror	r16
    1a1e:	8f ef       	ldi	r24, 0xFF	; 255
    1a20:	e2 16       	cp	r14, r18
    1a22:	f3 06       	cpc	r15, r19
    1a24:	0c f0       	brlt	.+2      	; 0x1a28 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x18c>
    1a26:	92 cf       	rjmp	.-220    	; 0x194c <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xb0>
    1a28:	ea cf       	rjmp	.-44     	; 0x19fe <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x162>
    1a2a:	51 94       	neg	r5
    1a2c:	41 94       	neg	r4
    1a2e:	51 08       	sbc	r5, r1
    1a30:	81 01       	movw	r16, r2
    1a32:	15 95       	asr	r17
    1a34:	07 95       	ror	r16
    1a36:	81 e0       	ldi	r24, 0x01	; 1
    1a38:	2e 15       	cp	r18, r14
    1a3a:	3f 05       	cpc	r19, r15
    1a3c:	0c f4       	brge	.+2      	; 0x1a40 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x1a4>
    1a3e:	7f cf       	rjmp	.-258    	; 0x193e <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0xa2>
    1a40:	e0 cf       	rjmp	.-64     	; 0x1a02 <Arduboy2Base::drawLine(int, int, int, int, unsigned char)+0x166>

00001a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>:
    1a42:	df 92       	push	r13
    1a44:	ef 92       	push	r14
    1a46:	ff 92       	push	r15
    1a48:	0f 93       	push	r16
    1a4a:	1f 93       	push	r17
    1a4c:	cf 93       	push	r28
    1a4e:	df 93       	push	r29
    1a50:	7c 01       	movw	r14, r24
    1a52:	d2 2e       	mov	r13, r18
    1a54:	eb 01       	movw	r28, r22
    1a56:	77 ff       	sbrs	r23, 7
    1a58:	02 c0       	rjmp	.+4      	; 0x1a5e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x1c>
    1a5a:	d0 e0       	ldi	r29, 0x00	; 0
    1a5c:	c0 e0       	ldi	r28, 0x00	; 0
    1a5e:	8b 01       	movw	r16, r22
    1a60:	04 0f       	add	r16, r20
    1a62:	11 1d       	adc	r17, r1
    1a64:	01 34       	cpi	r16, 0x41	; 65
    1a66:	11 05       	cpc	r17, r1
    1a68:	14 f0       	brlt	.+4      	; 0x1a6e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x2c>
    1a6a:	00 e4       	ldi	r16, 0x40	; 64
    1a6c:	10 e0       	ldi	r17, 0x00	; 0
    1a6e:	c0 17       	cp	r28, r16
    1a70:	d1 07       	cpc	r29, r17
    1a72:	6c f4       	brge	.+26     	; 0x1a8e <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x4c>
    1a74:	80 e8       	ldi	r24, 0x80	; 128
    1a76:	e8 16       	cp	r14, r24
    1a78:	f1 04       	cpc	r15, r1
    1a7a:	28 f4       	brcc	.+10     	; 0x1a86 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x44>
    1a7c:	4d 2d       	mov	r20, r13
    1a7e:	be 01       	movw	r22, r28
    1a80:	c7 01       	movw	r24, r14
    1a82:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    1a86:	21 96       	adiw	r28, 0x01	; 1
    1a88:	c0 17       	cp	r28, r16
    1a8a:	d1 07       	cpc	r29, r17
    1a8c:	99 f7       	brne	.-26     	; 0x1a74 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)+0x32>
    1a8e:	df 91       	pop	r29
    1a90:	cf 91       	pop	r28
    1a92:	1f 91       	pop	r17
    1a94:	0f 91       	pop	r16
    1a96:	ff 90       	pop	r15
    1a98:	ef 90       	pop	r14
    1a9a:	df 90       	pop	r13
    1a9c:	08 95       	ret

00001a9e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>:
    1a9e:	2f 92       	push	r2
    1aa0:	3f 92       	push	r3
    1aa2:	4f 92       	push	r4
    1aa4:	5f 92       	push	r5
    1aa6:	6f 92       	push	r6
    1aa8:	7f 92       	push	r7
    1aaa:	8f 92       	push	r8
    1aac:	9f 92       	push	r9
    1aae:	af 92       	push	r10
    1ab0:	bf 92       	push	r11
    1ab2:	cf 92       	push	r12
    1ab4:	df 92       	push	r13
    1ab6:	ef 92       	push	r14
    1ab8:	ff 92       	push	r15
    1aba:	0f 93       	push	r16
    1abc:	1f 93       	push	r17
    1abe:	cf 93       	push	r28
    1ac0:	df 93       	push	r29
    1ac2:	00 d0       	rcall	.+0      	; 0x1ac4 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x26>
    1ac4:	1f 92       	push	r1
    1ac6:	cd b7       	in	r28, 0x3d	; 61
    1ac8:	de b7       	in	r29, 0x3e	; 62
    1aca:	e4 2f       	mov	r30, r20
    1acc:	f0 e0       	ldi	r31, 0x00	; 0
    1ace:	fb 83       	std	Y+3, r31	; 0x03
    1ad0:	ea 83       	std	Y+2, r30	; 0x02
    1ad2:	41 e0       	ldi	r20, 0x01	; 1
    1ad4:	50 e0       	ldi	r21, 0x00	; 0
    1ad6:	6a 01       	movw	r12, r20
    1ad8:	ce 1a       	sub	r12, r30
    1ada:	df 0a       	sbc	r13, r31
    1adc:	4f 01       	movw	r8, r30
    1ade:	91 94       	neg	r9
    1ae0:	81 94       	neg	r8
    1ae2:	91 08       	sbc	r9, r1
    1ae4:	88 0c       	add	r8, r8
    1ae6:	99 1c       	adc	r9, r9
    1ae8:	ef 2b       	or	r30, r31
    1aea:	09 f4       	brne	.+2      	; 0x1aee <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x50>
    1aec:	6b c0       	rjmp	.+214    	; 0x1bc4 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1aee:	30 2e       	mov	r3, r16
    1af0:	3b 01       	movw	r6, r22
    1af2:	2c 01       	movw	r4, r24
    1af4:	f2 2f       	mov	r31, r18
    1af6:	f1 70       	andi	r31, 0x01	; 1
    1af8:	2f 2e       	mov	r2, r31
    1afa:	22 70       	andi	r18, 0x02	; 2
    1afc:	f2 2e       	mov	r15, r18
    1afe:	b1 2c       	mov	r11, r1
    1b00:	a1 2c       	mov	r10, r1
    1b02:	01 e0       	ldi	r16, 0x01	; 1
    1b04:	10 e0       	ldi	r17, 0x00	; 0
    1b06:	43 0d       	add	r20, r3
    1b08:	49 83       	std	Y+1, r20	; 0x01
    1b0a:	08 c0       	rjmp	.+16     	; 0x1b1c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1b0c:	f1 10       	cpse	r15, r1
    1b0e:	38 c0       	rjmp	.+112    	; 0x1b80 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0xe2>
    1b10:	8a 81       	ldd	r24, Y+2	; 0x02
    1b12:	9b 81       	ldd	r25, Y+3	; 0x03
    1b14:	a8 16       	cp	r10, r24
    1b16:	b9 06       	cpc	r11, r25
    1b18:	0c f0       	brlt	.+2      	; 0x1b1c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1b1a:	54 c0       	rjmp	.+168    	; 0x1bc4 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1b1c:	d7 fc       	sbrc	r13, 7
    1b1e:	0a c0       	rjmp	.+20     	; 0x1b34 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x96>
    1b20:	ea 81       	ldd	r30, Y+2	; 0x02
    1b22:	fb 81       	ldd	r31, Y+3	; 0x03
    1b24:	31 97       	sbiw	r30, 0x01	; 1
    1b26:	fb 83       	std	Y+3, r31	; 0x03
    1b28:	ea 83       	std	Y+2, r30	; 0x02
    1b2a:	f2 e0       	ldi	r31, 0x02	; 2
    1b2c:	8f 0e       	add	r8, r31
    1b2e:	91 1c       	adc	r9, r1
    1b30:	c8 0c       	add	r12, r8
    1b32:	d9 1c       	adc	r13, r9
    1b34:	4f ef       	ldi	r20, 0xFF	; 255
    1b36:	a4 1a       	sub	r10, r20
    1b38:	b4 0a       	sbc	r11, r20
    1b3a:	0e 5f       	subi	r16, 0xFE	; 254
    1b3c:	1f 4f       	sbci	r17, 0xFF	; 255
    1b3e:	c0 0e       	add	r12, r16
    1b40:	d1 1e       	adc	r13, r17
    1b42:	22 20       	and	r2, r2
    1b44:	19 f3       	breq	.-58     	; 0x1b0c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x6e>
    1b46:	4a 81       	ldd	r20, Y+2	; 0x02
    1b48:	44 0f       	add	r20, r20
    1b4a:	59 81       	ldd	r21, Y+1	; 0x01
    1b4c:	45 0f       	add	r20, r21
    1b4e:	2e 2d       	mov	r18, r14
    1b50:	b3 01       	movw	r22, r6
    1b52:	8a 81       	ldd	r24, Y+2	; 0x02
    1b54:	9b 81       	ldd	r25, Y+3	; 0x03
    1b56:	68 1b       	sub	r22, r24
    1b58:	79 0b       	sbc	r23, r25
    1b5a:	c2 01       	movw	r24, r4
    1b5c:	8a 0d       	add	r24, r10
    1b5e:	9b 1d       	adc	r25, r11
    1b60:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1b64:	2e 2d       	mov	r18, r14
    1b66:	43 2d       	mov	r20, r3
    1b68:	40 0f       	add	r20, r16
    1b6a:	b3 01       	movw	r22, r6
    1b6c:	6a 19       	sub	r22, r10
    1b6e:	7b 09       	sbc	r23, r11
    1b70:	8a 81       	ldd	r24, Y+2	; 0x02
    1b72:	9b 81       	ldd	r25, Y+3	; 0x03
    1b74:	84 0d       	add	r24, r4
    1b76:	95 1d       	adc	r25, r5
    1b78:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1b7c:	ff 20       	and	r15, r15
    1b7e:	41 f2       	breq	.-112    	; 0x1b10 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x72>
    1b80:	4a 81       	ldd	r20, Y+2	; 0x02
    1b82:	44 0f       	add	r20, r20
    1b84:	99 81       	ldd	r25, Y+1	; 0x01
    1b86:	49 0f       	add	r20, r25
    1b88:	2e 2d       	mov	r18, r14
    1b8a:	b3 01       	movw	r22, r6
    1b8c:	ea 81       	ldd	r30, Y+2	; 0x02
    1b8e:	fb 81       	ldd	r31, Y+3	; 0x03
    1b90:	6e 1b       	sub	r22, r30
    1b92:	7f 0b       	sbc	r23, r31
    1b94:	c2 01       	movw	r24, r4
    1b96:	8a 19       	sub	r24, r10
    1b98:	9b 09       	sbc	r25, r11
    1b9a:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1b9e:	2e 2d       	mov	r18, r14
    1ba0:	43 2d       	mov	r20, r3
    1ba2:	40 0f       	add	r20, r16
    1ba4:	b3 01       	movw	r22, r6
    1ba6:	6a 19       	sub	r22, r10
    1ba8:	7b 09       	sbc	r23, r11
    1baa:	c2 01       	movw	r24, r4
    1bac:	ea 81       	ldd	r30, Y+2	; 0x02
    1bae:	fb 81       	ldd	r31, Y+3	; 0x03
    1bb0:	8e 1b       	sub	r24, r30
    1bb2:	9f 0b       	sbc	r25, r31
    1bb4:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1bb8:	8a 81       	ldd	r24, Y+2	; 0x02
    1bba:	9b 81       	ldd	r25, Y+3	; 0x03
    1bbc:	a8 16       	cp	r10, r24
    1bbe:	b9 06       	cpc	r11, r25
    1bc0:	0c f4       	brge	.+2      	; 0x1bc4 <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x126>
    1bc2:	ac cf       	rjmp	.-168    	; 0x1b1c <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)+0x7e>
    1bc4:	0f 90       	pop	r0
    1bc6:	0f 90       	pop	r0
    1bc8:	0f 90       	pop	r0
    1bca:	df 91       	pop	r29
    1bcc:	cf 91       	pop	r28
    1bce:	1f 91       	pop	r17
    1bd0:	0f 91       	pop	r16
    1bd2:	ff 90       	pop	r15
    1bd4:	ef 90       	pop	r14
    1bd6:	df 90       	pop	r13
    1bd8:	cf 90       	pop	r12
    1bda:	bf 90       	pop	r11
    1bdc:	af 90       	pop	r10
    1bde:	9f 90       	pop	r9
    1be0:	8f 90       	pop	r8
    1be2:	7f 90       	pop	r7
    1be4:	6f 90       	pop	r6
    1be6:	5f 90       	pop	r5
    1be8:	4f 90       	pop	r4
    1bea:	3f 90       	pop	r3
    1bec:	2f 90       	pop	r2
    1bee:	08 95       	ret

00001bf0 <Arduboy2Base::fillCircle(int, int, unsigned char, unsigned char)>:
    1bf0:	af 92       	push	r10
    1bf2:	bf 92       	push	r11
    1bf4:	cf 92       	push	r12
    1bf6:	df 92       	push	r13
    1bf8:	ef 92       	push	r14
    1bfa:	0f 93       	push	r16
    1bfc:	1f 93       	push	r17
    1bfe:	cf 93       	push	r28
    1c00:	6c 01       	movw	r12, r24
    1c02:	5b 01       	movw	r10, r22
    1c04:	c4 2f       	mov	r28, r20
    1c06:	e2 2e       	mov	r14, r18
    1c08:	44 0f       	add	r20, r20
    1c0a:	4f 5f       	subi	r20, 0xFF	; 255
    1c0c:	6c 1b       	sub	r22, r28
    1c0e:	71 09       	sbc	r23, r1
    1c10:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1c14:	10 e0       	ldi	r17, 0x00	; 0
    1c16:	00 e0       	ldi	r16, 0x00	; 0
    1c18:	23 e0       	ldi	r18, 0x03	; 3
    1c1a:	4c 2f       	mov	r20, r28
    1c1c:	b5 01       	movw	r22, r10
    1c1e:	c6 01       	movw	r24, r12
    1c20:	0e 94 4f 0d 	call	0x1a9e	; 0x1a9e <Arduboy2Base::fillCircleHelper(int, int, unsigned char, unsigned char, int, unsigned char)>
    1c24:	cf 91       	pop	r28
    1c26:	1f 91       	pop	r17
    1c28:	0f 91       	pop	r16
    1c2a:	ef 90       	pop	r14
    1c2c:	df 90       	pop	r13
    1c2e:	cf 90       	pop	r12
    1c30:	bf 90       	pop	r11
    1c32:	af 90       	pop	r10
    1c34:	08 95       	ret

00001c36 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)>:
    1c36:	cf 92       	push	r12
    1c38:	df 92       	push	r13
    1c3a:	ff 92       	push	r15
    1c3c:	0f 93       	push	r16
    1c3e:	1f 93       	push	r17
    1c40:	cf 93       	push	r28
    1c42:	df 93       	push	r29
    1c44:	6c 01       	movw	r12, r24
    1c46:	eb 01       	movw	r28, r22
    1c48:	14 2f       	mov	r17, r20
    1c4a:	f2 2e       	mov	r15, r18
    1c4c:	60 34       	cpi	r22, 0x40	; 64
    1c4e:	71 05       	cpc	r23, r1
    1c50:	18 f1       	brcs	.+70     	; 0x1c98 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x62>
    1c52:	be 01       	movw	r22, r28
    1c54:	6f 0d       	add	r22, r15
    1c56:	71 1d       	adc	r23, r1
    1c58:	61 50       	subi	r22, 0x01	; 1
    1c5a:	71 09       	sbc	r23, r1
    1c5c:	60 34       	cpi	r22, 0x40	; 64
    1c5e:	71 05       	cpc	r23, r1
    1c60:	28 f4       	brcc	.+10     	; 0x1c6c <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    1c62:	20 2f       	mov	r18, r16
    1c64:	41 2f       	mov	r20, r17
    1c66:	c6 01       	movw	r24, r12
    1c68:	0e 94 11 0a 	call	0x1422	; 0x1422 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1c6c:	20 2f       	mov	r18, r16
    1c6e:	4f 2d       	mov	r20, r15
    1c70:	be 01       	movw	r22, r28
    1c72:	c6 01       	movw	r24, r12
    1c74:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1c78:	c6 01       	movw	r24, r12
    1c7a:	81 0f       	add	r24, r17
    1c7c:	91 1d       	adc	r25, r1
    1c7e:	20 2f       	mov	r18, r16
    1c80:	4f 2d       	mov	r20, r15
    1c82:	be 01       	movw	r22, r28
    1c84:	01 97       	sbiw	r24, 0x01	; 1
    1c86:	df 91       	pop	r29
    1c88:	cf 91       	pop	r28
    1c8a:	1f 91       	pop	r17
    1c8c:	0f 91       	pop	r16
    1c8e:	ff 90       	pop	r15
    1c90:	df 90       	pop	r13
    1c92:	cf 90       	pop	r12
    1c94:	0c 94 21 0d 	jmp	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1c98:	20 2f       	mov	r18, r16
    1c9a:	0e 94 11 0a 	call	0x1422	; 0x1422 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1c9e:	d9 cf       	rjmp	.-78     	; 0x1c52 <Arduboy2Base::drawRect(int, int, unsigned char, unsigned char, unsigned char)+0x1c>

00001ca0 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)>:
    1ca0:	60 34       	cpi	r22, 0x40	; 64
    1ca2:	71 05       	cpc	r23, r1
    1ca4:	10 f4       	brcc	.+4      	; 0x1caa <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char)+0xa>
    1ca6:	0c 94 11 0a 	jmp	0x1422	; 0x1422 <Arduboy2Base::drawFastHLine(int, int, unsigned char, unsigned char) [clone .part.3]>
    1caa:	08 95       	ret

00001cac <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)>:
    1cac:	cf 92       	push	r12
    1cae:	df 92       	push	r13
    1cb0:	ef 92       	push	r14
    1cb2:	ff 92       	push	r15
    1cb4:	0f 93       	push	r16
    1cb6:	1f 93       	push	r17
    1cb8:	cf 93       	push	r28
    1cba:	df 93       	push	r29
    1cbc:	ec 01       	movw	r28, r24
    1cbe:	6b 01       	movw	r12, r22
    1cc0:	12 2f       	mov	r17, r18
    1cc2:	7c 01       	movw	r14, r24
    1cc4:	e4 0e       	add	r14, r20
    1cc6:	f1 1c       	adc	r15, r1
    1cc8:	8e 15       	cp	r24, r14
    1cca:	9f 05       	cpc	r25, r15
    1ccc:	54 f4       	brge	.+20     	; 0x1ce2 <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x36>
    1cce:	20 2f       	mov	r18, r16
    1cd0:	41 2f       	mov	r20, r17
    1cd2:	b6 01       	movw	r22, r12
    1cd4:	ce 01       	movw	r24, r28
    1cd6:	0e 94 21 0d 	call	0x1a42	; 0x1a42 <Arduboy2Base::drawFastVLine(int, int, unsigned char, unsigned char)>
    1cda:	21 96       	adiw	r28, 0x01	; 1
    1cdc:	ce 15       	cp	r28, r14
    1cde:	df 05       	cpc	r29, r15
    1ce0:	b1 f7       	brne	.-20     	; 0x1cce <Arduboy2Base::fillRect(int, int, unsigned char, unsigned char, unsigned char)+0x22>
    1ce2:	df 91       	pop	r29
    1ce4:	cf 91       	pop	r28
    1ce6:	1f 91       	pop	r17
    1ce8:	0f 91       	pop	r16
    1cea:	ff 90       	pop	r15
    1cec:	ef 90       	pop	r14
    1cee:	df 90       	pop	r13
    1cf0:	cf 90       	pop	r12
    1cf2:	08 95       	ret

00001cf4 <Arduboy2Base::fillScreen(unsigned char)>:
    1cf4:	ea e3       	ldi	r30, 0x3A	; 58
    1cf6:	f1 e0       	ldi	r31, 0x01	; 1
    1cf8:	81 11       	cpse	r24, r1
    1cfa:	8f ef       	ldi	r24, 0xFF	; 255
    1cfc:	00 24       	eor	r0, r0
    1cfe:	81 93       	st	Z+, r24
    1d00:	81 93       	st	Z+, r24
    1d02:	81 93       	st	Z+, r24
    1d04:	81 93       	st	Z+, r24
    1d06:	03 94       	inc	r0
    1d08:	d1 f7       	brne	.-12     	; 0x1cfe <Arduboy2Base::fillScreen(unsigned char)+0xa>
    1d0a:	08 95       	ret

00001d0c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    1d0c:	2f 92       	push	r2
    1d0e:	3f 92       	push	r3
    1d10:	4f 92       	push	r4
    1d12:	5f 92       	push	r5
    1d14:	6f 92       	push	r6
    1d16:	7f 92       	push	r7
    1d18:	8f 92       	push	r8
    1d1a:	9f 92       	push	r9
    1d1c:	af 92       	push	r10
    1d1e:	bf 92       	push	r11
    1d20:	cf 92       	push	r12
    1d22:	df 92       	push	r13
    1d24:	ef 92       	push	r14
    1d26:	ff 92       	push	r15
    1d28:	0f 93       	push	r16
    1d2a:	1f 93       	push	r17
    1d2c:	cf 93       	push	r28
    1d2e:	df 93       	push	r29
    1d30:	9e 2c       	mov	r9, r14
    1d32:	30 e0       	ldi	r19, 0x00	; 0
    1d34:	f9 01       	movw	r30, r18
    1d36:	e8 0f       	add	r30, r24
    1d38:	f9 1f       	adc	r31, r25
    1d3a:	1e 16       	cp	r1, r30
    1d3c:	1f 06       	cpc	r1, r31
    1d3e:	0c f0       	brlt	.+2      	; 0x1d42 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x36>
    1d40:	c0 c0       	rjmp	.+384    	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d42:	80 38       	cpi	r24, 0x80	; 128
    1d44:	91 05       	cpc	r25, r1
    1d46:	0c f0       	brlt	.+2      	; 0x1d4a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e>
    1d48:	bc c0       	rjmp	.+376    	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d4a:	fb 01       	movw	r30, r22
    1d4c:	e0 0f       	add	r30, r16
    1d4e:	f1 1d       	adc	r31, r1
    1d50:	1e 16       	cp	r1, r30
    1d52:	1f 06       	cpc	r1, r31
    1d54:	0c f0       	brlt	.+2      	; 0x1d58 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4c>
    1d56:	b5 c0       	rjmp	.+362    	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d58:	60 34       	cpi	r22, 0x40	; 64
    1d5a:	71 05       	cpc	r23, r1
    1d5c:	0c f0       	brlt	.+2      	; 0x1d60 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x54>
    1d5e:	b1 c0       	rjmp	.+354    	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1d60:	7b 01       	movw	r14, r22
    1d62:	77 ff       	sbrs	r23, 7
    1d64:	04 c0       	rjmp	.+8      	; 0x1d6e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x62>
    1d66:	ee 24       	eor	r14, r14
    1d68:	ff 24       	eor	r15, r15
    1d6a:	e6 1a       	sub	r14, r22
    1d6c:	f7 0a       	sbc	r15, r23
    1d6e:	e7 e0       	ldi	r30, 0x07	; 7
    1d70:	ee 22       	and	r14, r30
    1d72:	ff 24       	eor	r15, r15
    1d74:	db 01       	movw	r26, r22
    1d76:	77 fd       	sbrc	r23, 7
    1d78:	17 96       	adiw	r26, 0x07	; 7
    1d7a:	b5 95       	asr	r27
    1d7c:	a7 95       	ror	r26
    1d7e:	b5 95       	asr	r27
    1d80:	a7 95       	ror	r26
    1d82:	b5 95       	asr	r27
    1d84:	a7 95       	ror	r26
    1d86:	77 ff       	sbrs	r23, 7
    1d88:	07 c0       	rjmp	.+14     	; 0x1d98 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x8c>
    1d8a:	11 97       	sbiw	r26, 0x01	; 1
    1d8c:	68 e0       	ldi	r22, 0x08	; 8
    1d8e:	70 e0       	ldi	r23, 0x00	; 0
    1d90:	fb 01       	movw	r30, r22
    1d92:	ee 19       	sub	r30, r14
    1d94:	ff 09       	sbc	r31, r15
    1d96:	7f 01       	movw	r14, r30
    1d98:	60 2e       	mov	r6, r16
    1d9a:	66 94       	lsr	r6
    1d9c:	66 94       	lsr	r6
    1d9e:	66 94       	lsr	r6
    1da0:	71 2c       	mov	r7, r1
    1da2:	07 70       	andi	r16, 0x07	; 7
    1da4:	09 f4       	brne	.+2      	; 0x1da8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9c>
    1da6:	ce c0       	rjmp	.+412    	; 0x1f44 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    1da8:	ff ef       	ldi	r31, 0xFF	; 255
    1daa:	6f 1a       	sub	r6, r31
    1dac:	7f 0a       	sbc	r7, r31
    1dae:	8d 01       	movw	r16, r26
    1db0:	0f 5f       	subi	r16, 0xFF	; 255
    1db2:	1f 4f       	sbci	r17, 0xFF	; 255
    1db4:	16 95       	lsr	r17
    1db6:	10 2f       	mov	r17, r16
    1db8:	00 27       	eor	r16, r16
    1dba:	17 95       	ror	r17
    1dbc:	07 95       	ror	r16
    1dbe:	08 0f       	add	r16, r24
    1dc0:	19 1f       	adc	r17, r25
    1dc2:	06 5c       	subi	r16, 0xC6	; 198
    1dc4:	1e 4f       	sbci	r17, 0xFE	; 254
    1dc6:	ba 01       	movw	r22, r20
    1dc8:	ad 01       	movw	r20, r26
    1dca:	41 50       	subi	r20, 0x01	; 1
    1dcc:	51 09       	sbc	r21, r1
    1dce:	64 0e       	add	r6, r20
    1dd0:	75 1e       	adc	r7, r21
    1dd2:	40 e8       	ldi	r20, 0x80	; 128
    1dd4:	50 e0       	ldi	r21, 0x00	; 0
    1dd6:	5a 01       	movw	r10, r20
    1dd8:	a8 1a       	sub	r10, r24
    1dda:	b9 0a       	sbc	r11, r25
    1ddc:	48 e0       	ldi	r20, 0x08	; 8
    1dde:	50 e0       	ldi	r21, 0x00	; 0
    1de0:	2a 01       	movw	r4, r20
    1de2:	4e 18       	sub	r4, r14
    1de4:	5f 08       	sbc	r5, r15
    1de6:	af 3f       	cpi	r26, 0xFF	; 255
    1de8:	4f ef       	ldi	r20, 0xFF	; 255
    1dea:	b4 07       	cpc	r27, r20
    1dec:	0c f4       	brge	.+2      	; 0x1df0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe4>
    1dee:	5d c0       	rjmp	.+186    	; 0x1eaa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1df0:	21 15       	cp	r18, r1
    1df2:	31 05       	cpc	r19, r1
    1df4:	09 f4       	brne	.+2      	; 0x1df8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xec>
    1df6:	59 c0       	rjmp	.+178    	; 0x1eaa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1df8:	e8 01       	movw	r28, r16
    1dfa:	c0 58       	subi	r28, 0x80	; 128
    1dfc:	d1 09       	sbc	r29, r1
    1dfe:	50 e0       	ldi	r21, 0x00	; 0
    1e00:	40 e0       	ldi	r20, 0x00	; 0
    1e02:	26 c0       	rjmp	.+76     	; 0x1e50 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x144>
    1e04:	88 80       	ld	r8, Y
    1e06:	1a 01       	movw	r2, r20
    1e08:	26 0e       	add	r2, r22
    1e0a:	37 1e       	adc	r3, r23
    1e0c:	f1 e0       	ldi	r31, 0x01	; 1
    1e0e:	9f 16       	cp	r9, r31
    1e10:	09 f4       	brne	.+2      	; 0x1e14 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x108>
    1e12:	6a c0       	rjmp	.+212    	; 0x1ee8 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1dc>
    1e14:	f1 01       	movw	r30, r2
    1e16:	91 10       	cpse	r9, r1
    1e18:	71 c0       	rjmp	.+226    	; 0x1efc <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f0>
    1e1a:	c4 90       	lpm	r12, Z
    1e1c:	d1 2c       	mov	r13, r1
    1e1e:	0e 2c       	mov	r0, r14
    1e20:	02 c0       	rjmp	.+4      	; 0x1e26 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x11a>
    1e22:	cc 0c       	add	r12, r12
    1e24:	dd 1c       	adc	r13, r13
    1e26:	0a 94       	dec	r0
    1e28:	e2 f7       	brpl	.-8      	; 0x1e22 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x116>
    1e2a:	c0 94       	com	r12
    1e2c:	d0 94       	com	r13
    1e2e:	c8 20       	and	r12, r8
    1e30:	c8 82       	st	Y, r12
    1e32:	e1 14       	cp	r14, r1
    1e34:	f1 04       	cpc	r15, r1
    1e36:	19 f0       	breq	.+6      	; 0x1e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1e38:	a7 30       	cpi	r26, 0x07	; 7
    1e3a:	b1 05       	cpc	r27, r1
    1e3c:	b9 f4       	brne	.+46     	; 0x1e6c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x160>
    1e3e:	4f 5f       	subi	r20, 0xFF	; 255
    1e40:	5f 4f       	sbci	r21, 0xFF	; 255
    1e42:	24 17       	cp	r18, r20
    1e44:	35 07       	cpc	r19, r21
    1e46:	89 f1       	breq	.+98     	; 0x1eaa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e48:	21 96       	adiw	r28, 0x01	; 1
    1e4a:	4a 15       	cp	r20, r10
    1e4c:	5b 05       	cpc	r21, r11
    1e4e:	69 f1       	breq	.+90     	; 0x1eaa <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x19e>
    1e50:	fa 01       	movw	r30, r20
    1e52:	e8 0f       	add	r30, r24
    1e54:	f9 1f       	adc	r31, r25
    1e56:	f7 fd       	sbrc	r31, 7
    1e58:	f2 cf       	rjmp	.-28     	; 0x1e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1e5a:	af 3f       	cpi	r26, 0xFF	; 255
    1e5c:	ba 07       	cpc	r27, r26
    1e5e:	91 f6       	brne	.-92     	; 0x1e04 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xf8>
    1e60:	e1 14       	cp	r14, r1
    1e62:	f1 04       	cpc	r15, r1
    1e64:	61 f3       	breq	.-40     	; 0x1e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1e66:	1a 01       	movw	r2, r20
    1e68:	26 0e       	add	r2, r22
    1e6a:	37 1e       	adc	r3, r23
    1e6c:	68 01       	movw	r12, r16
    1e6e:	c4 0e       	add	r12, r20
    1e70:	d5 1e       	adc	r13, r21
    1e72:	f6 01       	movw	r30, r12
    1e74:	80 80       	ld	r8, Z
    1e76:	f1 e0       	ldi	r31, 0x01	; 1
    1e78:	9f 16       	cp	r9, r31
    1e7a:	09 f4       	brne	.+2      	; 0x1e7e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x172>
    1e7c:	48 c0       	rjmp	.+144    	; 0x1f0e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x202>
    1e7e:	f1 01       	movw	r30, r2
    1e80:	91 10       	cpse	r9, r1
    1e82:	53 c0       	rjmp	.+166    	; 0x1f2a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    1e84:	24 90       	lpm	r2, Z
    1e86:	e2 2d       	mov	r30, r2
    1e88:	f0 e0       	ldi	r31, 0x00	; 0
    1e8a:	04 2c       	mov	r0, r4
    1e8c:	02 c0       	rjmp	.+4      	; 0x1e92 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x186>
    1e8e:	f5 95       	asr	r31
    1e90:	e7 95       	ror	r30
    1e92:	0a 94       	dec	r0
    1e94:	e2 f7       	brpl	.-8      	; 0x1e8e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x182>
    1e96:	e0 95       	com	r30
    1e98:	f0 95       	com	r31
    1e9a:	8e 22       	and	r8, r30
    1e9c:	f6 01       	movw	r30, r12
    1e9e:	80 82       	st	Z, r8
    1ea0:	4f 5f       	subi	r20, 0xFF	; 255
    1ea2:	5f 4f       	sbci	r21, 0xFF	; 255
    1ea4:	24 17       	cp	r18, r20
    1ea6:	35 07       	cpc	r19, r21
    1ea8:	79 f6       	brne	.-98     	; 0x1e48 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13c>
    1eaa:	a6 15       	cp	r26, r6
    1eac:	b7 05       	cpc	r27, r7
    1eae:	49 f0       	breq	.+18     	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1eb0:	11 96       	adiw	r26, 0x01	; 1
    1eb2:	00 58       	subi	r16, 0x80	; 128
    1eb4:	1f 4f       	sbci	r17, 0xFF	; 255
    1eb6:	62 0f       	add	r22, r18
    1eb8:	73 1f       	adc	r23, r19
    1eba:	a8 30       	cpi	r26, 0x08	; 8
    1ebc:	b1 05       	cpc	r27, r1
    1ebe:	09 f0       	breq	.+2      	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>
    1ec0:	92 cf       	rjmp	.-220    	; 0x1de6 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xda>
    1ec2:	df 91       	pop	r29
    1ec4:	cf 91       	pop	r28
    1ec6:	1f 91       	pop	r17
    1ec8:	0f 91       	pop	r16
    1eca:	ff 90       	pop	r15
    1ecc:	ef 90       	pop	r14
    1ece:	df 90       	pop	r13
    1ed0:	cf 90       	pop	r12
    1ed2:	bf 90       	pop	r11
    1ed4:	af 90       	pop	r10
    1ed6:	9f 90       	pop	r9
    1ed8:	8f 90       	pop	r8
    1eda:	7f 90       	pop	r7
    1edc:	6f 90       	pop	r6
    1ede:	5f 90       	pop	r5
    1ee0:	4f 90       	pop	r4
    1ee2:	3f 90       	pop	r3
    1ee4:	2f 90       	pop	r2
    1ee6:	08 95       	ret
    1ee8:	f1 01       	movw	r30, r2
    1eea:	c4 90       	lpm	r12, Z
    1eec:	0e 2c       	mov	r0, r14
    1eee:	01 c0       	rjmp	.+2      	; 0x1ef2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e6>
    1ef0:	cc 0c       	add	r12, r12
    1ef2:	0a 94       	dec	r0
    1ef4:	ea f7       	brpl	.-6      	; 0x1ef0 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e4>
    1ef6:	c8 28       	or	r12, r8
    1ef8:	c8 82       	st	Y, r12
    1efa:	9b cf       	rjmp	.-202    	; 0x1e32 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    1efc:	c4 90       	lpm	r12, Z
    1efe:	0e 2c       	mov	r0, r14
    1f00:	01 c0       	rjmp	.+2      	; 0x1f04 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f8>
    1f02:	cc 0c       	add	r12, r12
    1f04:	0a 94       	dec	r0
    1f06:	ea f7       	brpl	.-6      	; 0x1f02 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    1f08:	c8 24       	eor	r12, r8
    1f0a:	c8 82       	st	Y, r12
    1f0c:	92 cf       	rjmp	.-220    	; 0x1e32 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    1f0e:	f1 01       	movw	r30, r2
    1f10:	24 90       	lpm	r2, Z
    1f12:	e2 2d       	mov	r30, r2
    1f14:	f0 e0       	ldi	r31, 0x00	; 0
    1f16:	04 2c       	mov	r0, r4
    1f18:	02 c0       	rjmp	.+4      	; 0x1f1e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x212>
    1f1a:	f5 95       	asr	r31
    1f1c:	e7 95       	ror	r30
    1f1e:	0a 94       	dec	r0
    1f20:	e2 f7       	brpl	.-8      	; 0x1f1a <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20e>
    1f22:	8e 2a       	or	r8, r30
    1f24:	f6 01       	movw	r30, r12
    1f26:	80 82       	st	Z, r8
    1f28:	8a cf       	rjmp	.-236    	; 0x1e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1f2a:	24 90       	lpm	r2, Z
    1f2c:	e2 2d       	mov	r30, r2
    1f2e:	f0 e0       	ldi	r31, 0x00	; 0
    1f30:	04 2c       	mov	r0, r4
    1f32:	02 c0       	rjmp	.+4      	; 0x1f38 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22c>
    1f34:	f5 95       	asr	r31
    1f36:	e7 95       	ror	r30
    1f38:	0a 94       	dec	r0
    1f3a:	e2 f7       	brpl	.-8      	; 0x1f34 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x228>
    1f3c:	8e 26       	eor	r8, r30
    1f3e:	f6 01       	movw	r30, r12
    1f40:	80 82       	st	Z, r8
    1f42:	7d cf       	rjmp	.-262    	; 0x1e3e <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    1f44:	61 14       	cp	r6, r1
    1f46:	71 04       	cpc	r7, r1
    1f48:	09 f0       	breq	.+2      	; 0x1f4c <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x240>
    1f4a:	31 cf       	rjmp	.-414    	; 0x1dae <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa2>
    1f4c:	ba cf       	rjmp	.-140    	; 0x1ec2 <Arduboy2Base::drawBitmap(int, int, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1b6>

00001f4e <Arduboy2Base::display()>:
    1f4e:	60 e0       	ldi	r22, 0x00	; 0
    1f50:	8a e3       	ldi	r24, 0x3A	; 58
    1f52:	91 e0       	ldi	r25, 0x01	; 1
    1f54:	0c 94 b8 11 	jmp	0x2370	; 0x2370 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00001f58 <Arduboy2Base::display(bool)>:
    1f58:	68 2f       	mov	r22, r24
    1f5a:	8a e3       	ldi	r24, 0x3A	; 58
    1f5c:	91 e0       	ldi	r25, 0x01	; 1
    1f5e:	0c 94 b8 11 	jmp	0x2370	; 0x2370 <Arduboy2Core::paintScreen(unsigned char*, bool)>

00001f62 <Arduboy2Base::pressed(unsigned char)>:
    1f62:	cf 93       	push	r28
    1f64:	c8 2f       	mov	r28, r24
    1f66:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
    1f6a:	98 2f       	mov	r25, r24
    1f6c:	9c 23       	and	r25, r28
    1f6e:	81 e0       	ldi	r24, 0x01	; 1
    1f70:	9c 13       	cpse	r25, r28
    1f72:	80 e0       	ldi	r24, 0x00	; 0
    1f74:	cf 91       	pop	r28
    1f76:	08 95       	ret

00001f78 <Arduboy2Base::anyPressed(unsigned char)>:
    1f78:	cf 93       	push	r28
    1f7a:	c8 2f       	mov	r28, r24
    1f7c:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
    1f80:	c8 23       	and	r28, r24
    1f82:	81 e0       	ldi	r24, 0x01	; 1
    1f84:	09 f4       	brne	.+2      	; 0x1f88 <Arduboy2Base::anyPressed(unsigned char)+0x10>
    1f86:	80 e0       	ldi	r24, 0x00	; 0
    1f88:	cf 91       	pop	r28
    1f8a:	08 95       	ret

00001f8c <Arduboy2Base::notPressed(unsigned char)>:
    1f8c:	cf 93       	push	r28
    1f8e:	c8 2f       	mov	r28, r24
    1f90:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
    1f94:	c8 23       	and	r28, r24
    1f96:	81 e0       	ldi	r24, 0x01	; 1
    1f98:	09 f0       	breq	.+2      	; 0x1f9c <Arduboy2Base::notPressed(unsigned char)+0x10>
    1f9a:	80 e0       	ldi	r24, 0x00	; 0
    1f9c:	cf 91       	pop	r28
    1f9e:	08 95       	ret

00001fa0 <Arduboy2Base::pollButtons()>:
    1fa0:	80 91 39 01 	lds	r24, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    1fa4:	80 93 38 01 	sts	0x0138, r24	; 0x800138 <Arduboy2Base::previousButtonState>
    1fa8:	0e 94 c6 11 	call	0x238c	; 0x238c <Arduboy2Core::buttonsState()>
    1fac:	80 93 39 01 	sts	0x0139, r24	; 0x800139 <Arduboy2Base::currentButtonState>
    1fb0:	08 95       	ret

00001fb2 <Arduboy2Base::justPressed(unsigned char)>:
    1fb2:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    1fb6:	98 23       	and	r25, r24
    1fb8:	31 f4       	brne	.+12     	; 0x1fc6 <Arduboy2Base::justPressed(unsigned char)+0x14>
    1fba:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    1fbe:	98 23       	and	r25, r24
    1fc0:	81 e0       	ldi	r24, 0x01	; 1
    1fc2:	09 f0       	breq	.+2      	; 0x1fc6 <Arduboy2Base::justPressed(unsigned char)+0x14>
    1fc4:	08 95       	ret
    1fc6:	80 e0       	ldi	r24, 0x00	; 0
    1fc8:	08 95       	ret

00001fca <Arduboy2Base::justReleased(unsigned char)>:
    1fca:	90 91 38 01 	lds	r25, 0x0138	; 0x800138 <Arduboy2Base::previousButtonState>
    1fce:	98 23       	and	r25, r24
    1fd0:	31 f0       	breq	.+12     	; 0x1fde <Arduboy2Base::justReleased(unsigned char)+0x14>
    1fd2:	90 91 39 01 	lds	r25, 0x0139	; 0x800139 <Arduboy2Base::currentButtonState>
    1fd6:	98 23       	and	r25, r24
    1fd8:	81 e0       	ldi	r24, 0x01	; 1
    1fda:	09 f4       	brne	.+2      	; 0x1fde <Arduboy2Base::justReleased(unsigned char)+0x14>
    1fdc:	08 95       	ret
    1fde:	80 e0       	ldi	r24, 0x00	; 0
    1fe0:	08 95       	ret

00001fe2 <Arduboy2Base::collide(Rect, Rect)>:
    1fe2:	ef 92       	push	r14
    1fe4:	ff 92       	push	r15
    1fe6:	0f 93       	push	r16
    1fe8:	1f 93       	push	r17
    1fea:	cf 93       	push	r28
    1fec:	df 93       	push	r29
    1fee:	cd b7       	in	r28, 0x3d	; 61
    1ff0:	de b7       	in	r29, 0x3e	; 62
    1ff2:	2c 97       	sbiw	r28, 0x0c	; 12
    1ff4:	0f b6       	in	r0, 0x3f	; 63
    1ff6:	f8 94       	cli
    1ff8:	de bf       	out	0x3e, r29	; 62
    1ffa:	0f be       	out	0x3f, r0	; 63
    1ffc:	cd bf       	out	0x3d, r28	; 61
    1ffe:	49 83       	std	Y+1, r20	; 0x01
    2000:	5a 83       	std	Y+2, r21	; 0x02
    2002:	6b 83       	std	Y+3, r22	; 0x03
    2004:	7c 83       	std	Y+4, r23	; 0x04
    2006:	9e 83       	std	Y+6, r25	; 0x06
    2008:	ef 82       	std	Y+7, r14	; 0x07
    200a:	f8 86       	std	Y+8, r15	; 0x08
    200c:	09 87       	std	Y+9, r16	; 0x09
    200e:	1a 87       	std	Y+10, r17	; 0x0a
    2010:	2b 87       	std	Y+11, r18	; 0x0b
    2012:	3c 87       	std	Y+12, r19	; 0x0c
    2014:	29 81       	ldd	r18, Y+1	; 0x01
    2016:	3a 81       	ldd	r19, Y+2	; 0x02
    2018:	4f 81       	ldd	r20, Y+7	; 0x07
    201a:	58 85       	ldd	r21, Y+8	; 0x08
    201c:	82 0f       	add	r24, r18
    201e:	93 2f       	mov	r25, r19
    2020:	91 1d       	adc	r25, r1
    2022:	48 17       	cp	r20, r24
    2024:	59 07       	cpc	r21, r25
    2026:	34 f4       	brge	.+12     	; 0x2034 <Arduboy2Base::collide(Rect, Rect)+0x52>
    2028:	8b 85       	ldd	r24, Y+11	; 0x0b
    202a:	48 0f       	add	r20, r24
    202c:	51 1d       	adc	r21, r1
    202e:	24 17       	cp	r18, r20
    2030:	35 07       	cpc	r19, r21
    2032:	74 f0       	brlt	.+28     	; 0x2050 <Arduboy2Base::collide(Rect, Rect)+0x6e>
    2034:	80 e0       	ldi	r24, 0x00	; 0
    2036:	2c 96       	adiw	r28, 0x0c	; 12
    2038:	0f b6       	in	r0, 0x3f	; 63
    203a:	f8 94       	cli
    203c:	de bf       	out	0x3e, r29	; 62
    203e:	0f be       	out	0x3f, r0	; 63
    2040:	cd bf       	out	0x3d, r28	; 61
    2042:	df 91       	pop	r29
    2044:	cf 91       	pop	r28
    2046:	1f 91       	pop	r17
    2048:	0f 91       	pop	r16
    204a:	ff 90       	pop	r15
    204c:	ef 90       	pop	r14
    204e:	08 95       	ret
    2050:	2b 81       	ldd	r18, Y+3	; 0x03
    2052:	3c 81       	ldd	r19, Y+4	; 0x04
    2054:	49 85       	ldd	r20, Y+9	; 0x09
    2056:	5a 85       	ldd	r21, Y+10	; 0x0a
    2058:	8e 81       	ldd	r24, Y+6	; 0x06
    205a:	82 0f       	add	r24, r18
    205c:	93 2f       	mov	r25, r19
    205e:	91 1d       	adc	r25, r1
    2060:	48 17       	cp	r20, r24
    2062:	59 07       	cpc	r21, r25
    2064:	3c f7       	brge	.-50     	; 0x2034 <Arduboy2Base::collide(Rect, Rect)+0x52>
    2066:	8c 85       	ldd	r24, Y+12	; 0x0c
    2068:	48 0f       	add	r20, r24
    206a:	51 1d       	adc	r21, r1
    206c:	81 e0       	ldi	r24, 0x01	; 1
    206e:	24 17       	cp	r18, r20
    2070:	35 07       	cpc	r19, r21
    2072:	0c f3       	brlt	.-62     	; 0x2036 <Arduboy2Base::collide(Rect, Rect)+0x54>
    2074:	df cf       	rjmp	.-66     	; 0x2034 <Arduboy2Base::collide(Rect, Rect)+0x52>

00002076 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>:
    2076:	2f 92       	push	r2
    2078:	3f 92       	push	r3
    207a:	4f 92       	push	r4
    207c:	5f 92       	push	r5
    207e:	6f 92       	push	r6
    2080:	7f 92       	push	r7
    2082:	8f 92       	push	r8
    2084:	9f 92       	push	r9
    2086:	af 92       	push	r10
    2088:	bf 92       	push	r11
    208a:	cf 92       	push	r12
    208c:	df 92       	push	r13
    208e:	ef 92       	push	r14
    2090:	ff 92       	push	r15
    2092:	0f 93       	push	r16
    2094:	1f 93       	push	r17
    2096:	cf 93       	push	r28
    2098:	df 93       	push	r29
    209a:	cd b7       	in	r28, 0x3d	; 61
    209c:	de b7       	in	r29, 0x3e	; 62
    209e:	2d 97       	sbiw	r28, 0x0d	; 13
    20a0:	0f b6       	in	r0, 0x3f	; 63
    20a2:	f8 94       	cli
    20a4:	de bf       	out	0x3e, r29	; 62
    20a6:	0f be       	out	0x3f, r0	; 63
    20a8:	cd bf       	out	0x3d, r28	; 61
    20aa:	79 87       	std	Y+9, r23	; 0x09
    20ac:	68 87       	std	Y+8, r22	; 0x08
    20ae:	2c 87       	std	Y+12, r18	; 0x0c
    20b0:	09 83       	std	Y+1, r16	; 0x01
    20b2:	25 e0       	ldi	r18, 0x05	; 5
    20b4:	42 9f       	mul	r20, r18
    20b6:	a0 01       	movw	r20, r0
    20b8:	11 24       	eor	r1, r1
    20ba:	fa 01       	movw	r30, r20
    20bc:	e2 57       	subi	r30, 0x72	; 114
    20be:	fe 4f       	sbci	r31, 0xFE	; 254
    20c0:	fd 83       	std	Y+5, r31	; 0x05
    20c2:	ec 83       	std	Y+4, r30	; 0x04
    20c4:	6e 2c       	mov	r6, r14
    20c6:	71 2c       	mov	r7, r1
    20c8:	1c 01       	movw	r2, r24
    20ca:	8f ef       	ldi	r24, 0xFF	; 255
    20cc:	8e 0d       	add	r24, r14
    20ce:	28 2f       	mov	r18, r24
    20d0:	30 e0       	ldi	r19, 0x00	; 0
    20d2:	3f 83       	std	Y+7, r19	; 0x07
    20d4:	2e 83       	std	Y+6, r18	; 0x06
    20d6:	41 01       	movw	r8, r2
    20d8:	3f ef       	ldi	r19, 0xFF	; 255
    20da:	83 1a       	sub	r8, r19
    20dc:	93 0a       	sbc	r9, r19
    20de:	8e 81       	ldd	r24, Y+6	; 0x06
    20e0:	9f 81       	ldd	r25, Y+7	; 0x07
    20e2:	88 0e       	add	r8, r24
    20e4:	99 1e       	adc	r9, r25
    20e6:	1b 82       	std	Y+3, r1	; 0x03
    20e8:	fb 01       	movw	r30, r22
    20ea:	31 96       	adiw	r30, 0x01	; 1
    20ec:	fb 87       	std	Y+11, r31	; 0x0b
    20ee:	ea 87       	std	Y+10, r30	; 0x0a
    20f0:	ea 82       	std	Y+2, r14	; 0x02
    20f2:	ec 84       	ldd	r14, Y+12	; 0x0c
    20f4:	fb 81       	ldd	r31, Y+3	; 0x03
    20f6:	f1 2c       	mov	r15, r1
    20f8:	f5 30       	cpi	r31, 0x05	; 5
    20fa:	41 f0       	breq	.+16     	; 0x210c <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x96>
    20fc:	8c 81       	ldd	r24, Y+4	; 0x04
    20fe:	9d 81       	ldd	r25, Y+5	; 0x05
    2100:	01 96       	adiw	r24, 0x01	; 1
    2102:	ec 81       	ldd	r30, Y+4	; 0x04
    2104:	fd 81       	ldd	r31, Y+5	; 0x05
    2106:	f4 90       	lpm	r15, Z
    2108:	9d 83       	std	Y+5, r25	; 0x05
    210a:	8c 83       	std	Y+4, r24	; 0x04
    210c:	c8 84       	ldd	r12, Y+8	; 0x08
    210e:	d9 84       	ldd	r13, Y+9	; 0x09
    2110:	aa 84       	ldd	r10, Y+10	; 0x0a
    2112:	bb 84       	ldd	r11, Y+11	; 0x0b
    2114:	2e 81       	ldd	r18, Y+6	; 0x06
    2116:	3f 81       	ldd	r19, Y+7	; 0x07
    2118:	a2 0e       	add	r10, r18
    211a:	b3 1e       	adc	r11, r19
    211c:	88 e0       	ldi	r24, 0x08	; 8
    211e:	58 2e       	mov	r5, r24
    2120:	8f 2d       	mov	r24, r15
    2122:	81 70       	andi	r24, 0x01	; 1
    2124:	f0 fc       	sbrc	r15, 0
    2126:	03 c0       	rjmp	.+6      	; 0x212e <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xb8>
    2128:	39 81       	ldd	r19, Y+1	; 0x01
    212a:	3e 15       	cp	r19, r14
    212c:	f9 f0       	breq	.+62     	; 0x216c <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    212e:	9a 81       	ldd	r25, Y+2	; 0x02
    2130:	99 23       	and	r25, r25
    2132:	e1 f0       	breq	.+56     	; 0x216c <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xf6>
    2134:	49 80       	ldd	r4, Y+1	; 0x01
    2136:	81 11       	cpse	r24, r1
    2138:	4e 2c       	mov	r4, r14
    213a:	81 01       	movw	r16, r2
    213c:	dd 86       	std	Y+13, r13	; 0x0d
    213e:	cc 86       	std	Y+12, r12	; 0x0c
    2140:	00 38       	cpi	r16, 0x80	; 128
    2142:	11 05       	cpc	r17, r1
    2144:	28 f4       	brcc	.+10     	; 0x2150 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>
    2146:	ec 85       	ldd	r30, Y+12	; 0x0c
    2148:	fd 85       	ldd	r31, Y+13	; 0x0d
    214a:	e0 34       	cpi	r30, 0x40	; 64
    214c:	f1 05       	cpc	r31, r1
    214e:	c8 f1       	brcs	.+114    	; 0x21c2 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x14c>
    2150:	2c 85       	ldd	r18, Y+12	; 0x0c
    2152:	3d 85       	ldd	r19, Y+13	; 0x0d
    2154:	2f 5f       	subi	r18, 0xFF	; 255
    2156:	3f 4f       	sbci	r19, 0xFF	; 255
    2158:	3d 87       	std	Y+13, r19	; 0x0d
    215a:	2c 87       	std	Y+12, r18	; 0x0c
    215c:	2a 15       	cp	r18, r10
    215e:	3b 05       	cpc	r19, r11
    2160:	79 f7       	brne	.-34     	; 0x2140 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xca>
    2162:	0f 5f       	subi	r16, 0xFF	; 255
    2164:	1f 4f       	sbci	r17, 0xFF	; 255
    2166:	80 16       	cp	r8, r16
    2168:	91 06       	cpc	r9, r17
    216a:	41 f7       	brne	.-48     	; 0x213c <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xc6>
    216c:	f6 94       	lsr	r15
    216e:	5a 94       	dec	r5
    2170:	a6 0c       	add	r10, r6
    2172:	b7 1c       	adc	r11, r7
    2174:	c6 0c       	add	r12, r6
    2176:	d7 1c       	adc	r13, r7
    2178:	51 10       	cpse	r5, r1
    217a:	d2 cf       	rjmp	.-92     	; 0x2120 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xaa>
    217c:	3b 81       	ldd	r19, Y+3	; 0x03
    217e:	3f 5f       	subi	r19, 0xFF	; 255
    2180:	3b 83       	std	Y+3, r19	; 0x03
    2182:	86 0c       	add	r8, r6
    2184:	97 1c       	adc	r9, r7
    2186:	26 0c       	add	r2, r6
    2188:	37 1c       	adc	r3, r7
    218a:	36 30       	cpi	r19, 0x06	; 6
    218c:	09 f0       	breq	.+2      	; 0x2190 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x11a>
    218e:	b2 cf       	rjmp	.-156    	; 0x20f4 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0x7e>
    2190:	2d 96       	adiw	r28, 0x0d	; 13
    2192:	0f b6       	in	r0, 0x3f	; 63
    2194:	f8 94       	cli
    2196:	de bf       	out	0x3e, r29	; 62
    2198:	0f be       	out	0x3f, r0	; 63
    219a:	cd bf       	out	0x3d, r28	; 61
    219c:	df 91       	pop	r29
    219e:	cf 91       	pop	r28
    21a0:	1f 91       	pop	r17
    21a2:	0f 91       	pop	r16
    21a4:	ff 90       	pop	r15
    21a6:	ef 90       	pop	r14
    21a8:	df 90       	pop	r13
    21aa:	cf 90       	pop	r12
    21ac:	bf 90       	pop	r11
    21ae:	af 90       	pop	r10
    21b0:	9f 90       	pop	r9
    21b2:	8f 90       	pop	r8
    21b4:	7f 90       	pop	r7
    21b6:	6f 90       	pop	r6
    21b8:	5f 90       	pop	r5
    21ba:	4f 90       	pop	r4
    21bc:	3f 90       	pop	r3
    21be:	2f 90       	pop	r2
    21c0:	08 95       	ret
    21c2:	44 2d       	mov	r20, r4
    21c4:	bf 01       	movw	r22, r30
    21c6:	c8 01       	movw	r24, r16
    21c8:	0e 94 f8 09 	call	0x13f0	; 0x13f0 <Arduboy2Base::drawPixel(int, int, unsigned char) [clone .part.2]>
    21cc:	c1 cf       	rjmp	.-126    	; 0x2150 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)+0xda>

000021ce <Arduboy2::write(unsigned char)>:
    21ce:	ef 92       	push	r14
    21d0:	0f 93       	push	r16
    21d2:	1f 93       	push	r17
    21d4:	6d 30       	cpi	r22, 0x0D	; 13
    21d6:	09 f4       	brne	.+2      	; 0x21da <Arduboy2::write(unsigned char)+0xc>
    21d8:	64 c0       	rjmp	.+200    	; 0x22a2 <Arduboy2::write(unsigned char)+0xd4>
    21da:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    21de:	6a 30       	cpi	r22, 0x0A	; 10
    21e0:	09 f4       	brne	.+2      	; 0x21e4 <Arduboy2::write(unsigned char)+0x16>
    21e2:	44 c0       	rjmp	.+136    	; 0x226c <Arduboy2::write(unsigned char)+0x9e>
    21e4:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    21e8:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    21ec:	c9 01       	movw	r24, r18
    21ee:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    21f2:	44 23       	and	r20, r20
    21f4:	d9 f0       	breq	.+54     	; 0x222c <Arduboy2::write(unsigned char)+0x5e>
    21f6:	8e 2d       	mov	r24, r14
    21f8:	90 e0       	ldi	r25, 0x00	; 0
    21fa:	1e 2d       	mov	r17, r14
    21fc:	7b ef       	ldi	r23, 0xFB	; 251
    21fe:	71 03       	mulsu	r23, r17
    2200:	a0 01       	movw	r20, r0
    2202:	11 24       	eor	r1, r1
    2204:	40 58       	subi	r20, 0x80	; 128
    2206:	5f 4f       	sbci	r21, 0xFF	; 255
    2208:	42 17       	cp	r20, r18
    220a:	53 07       	cpc	r21, r19
    220c:	ac f1       	brlt	.+106    	; 0x2278 <Arduboy2::write(unsigned char)+0xaa>
    220e:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2212:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    2216:	6a 30       	cpi	r22, 0x0A	; 10
    2218:	49 f4       	brne	.+18     	; 0x222c <Arduboy2::write(unsigned char)+0x5e>
    221a:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    221e:	88 23       	and	r24, r24
    2220:	f9 f0       	breq	.+62     	; 0x2260 <Arduboy2::write(unsigned char)+0x92>
    2222:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    2226:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    222a:	c9 01       	movw	r24, r18
    222c:	46 2f       	mov	r20, r22
    222e:	60 91 34 01 	lds	r22, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    2232:	70 91 35 01 	lds	r23, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    2236:	00 91 33 01 	lds	r16, 0x0133	; 0x800133 <Arduboy2::textBackground>
    223a:	20 91 08 01 	lds	r18, 0x0108	; 0x800108 <Arduboy2::textColor>
    223e:	0e 94 3b 10 	call	0x2076	; 0x2076 <Arduboy2::drawChar(int, int, unsigned char, unsigned char, unsigned char, unsigned char)>
    2242:	20 91 07 01 	lds	r18, 0x0107	; 0x800107 <Arduboy2::textSize>
    2246:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    224a:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    224e:	16 e0       	ldi	r17, 0x06	; 6
    2250:	21 9f       	mul	r18, r17
    2252:	80 0d       	add	r24, r0
    2254:	91 1d       	adc	r25, r1
    2256:	11 24       	eor	r1, r1
    2258:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    225c:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    2260:	81 e0       	ldi	r24, 0x01	; 1
    2262:	90 e0       	ldi	r25, 0x00	; 0
    2264:	1f 91       	pop	r17
    2266:	0f 91       	pop	r16
    2268:	ef 90       	pop	r14
    226a:	08 95       	ret
    226c:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    2270:	81 11       	cpse	r24, r1
    2272:	1e c0       	rjmp	.+60     	; 0x22b0 <Arduboy2::write(unsigned char)+0xe2>
    2274:	8e 2d       	mov	r24, r14
    2276:	90 e0       	ldi	r25, 0x00	; 0
    2278:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    227c:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    2280:	88 0f       	add	r24, r24
    2282:	99 1f       	adc	r25, r25
    2284:	88 0f       	add	r24, r24
    2286:	99 1f       	adc	r25, r25
    2288:	88 0f       	add	r24, r24
    228a:	99 1f       	adc	r25, r25
    228c:	20 91 34 01 	lds	r18, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    2290:	30 91 35 01 	lds	r19, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    2294:	82 0f       	add	r24, r18
    2296:	93 1f       	adc	r25, r19
    2298:	90 93 35 01 	sts	0x0135, r25	; 0x800135 <Arduboy2::cursor_y+0x1>
    229c:	80 93 34 01 	sts	0x0134, r24	; 0x800134 <Arduboy2::cursor_y>
    22a0:	b6 cf       	rjmp	.-148    	; 0x220e <Arduboy2::write(unsigned char)+0x40>
    22a2:	80 91 31 01 	lds	r24, 0x0131	; 0x800131 <Arduboy2::textRaw>
    22a6:	e0 90 07 01 	lds	r14, 0x0107	; 0x800107 <Arduboy2::textSize>
    22aa:	81 11       	cpse	r24, r1
    22ac:	9b cf       	rjmp	.-202    	; 0x21e4 <Arduboy2::write(unsigned char)+0x16>
    22ae:	d8 cf       	rjmp	.-80     	; 0x2260 <Arduboy2::write(unsigned char)+0x92>
    22b0:	20 91 36 01 	lds	r18, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    22b4:	30 91 37 01 	lds	r19, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    22b8:	c9 01       	movw	r24, r18
    22ba:	40 91 32 01 	lds	r20, 0x0132	; 0x800132 <Arduboy2::textWrap>
    22be:	44 23       	and	r20, r20
    22c0:	09 f4       	brne	.+2      	; 0x22c4 <Arduboy2::write(unsigned char)+0xf6>
    22c2:	b4 cf       	rjmp	.-152    	; 0x222c <Arduboy2::write(unsigned char)+0x5e>
    22c4:	8e 2d       	mov	r24, r14
    22c6:	90 e0       	ldi	r25, 0x00	; 0
    22c8:	7e 2d       	mov	r23, r14
    22ca:	1b ef       	ldi	r17, 0xFB	; 251
    22cc:	17 03       	mulsu	r17, r23
    22ce:	a0 01       	movw	r20, r0
    22d0:	11 24       	eor	r1, r1
    22d2:	40 58       	subi	r20, 0x80	; 128
    22d4:	5f 4f       	sbci	r21, 0xFF	; 255
    22d6:	42 17       	cp	r20, r18
    22d8:	53 07       	cpc	r21, r19
    22da:	74 f2       	brlt	.-100    	; 0x2278 <Arduboy2::write(unsigned char)+0xaa>
    22dc:	a6 cf       	rjmp	.-180    	; 0x222a <Arduboy2::write(unsigned char)+0x5c>

000022de <Arduboy2::setCursor(int, int)>:
    22de:	90 93 37 01 	sts	0x0137, r25	; 0x800137 <Arduboy2::cursor_x+0x1>
    22e2:	80 93 36 01 	sts	0x0136, r24	; 0x800136 <Arduboy2::cursor_x>
    22e6:	70 93 35 01 	sts	0x0135, r23	; 0x800135 <Arduboy2::cursor_y+0x1>
    22ea:	60 93 34 01 	sts	0x0134, r22	; 0x800134 <Arduboy2::cursor_y>
    22ee:	08 95       	ret

000022f0 <Arduboy2::getCursorX()>:
    22f0:	80 91 36 01 	lds	r24, 0x0136	; 0x800136 <Arduboy2::cursor_x>
    22f4:	90 91 37 01 	lds	r25, 0x0137	; 0x800137 <Arduboy2::cursor_x+0x1>
    22f8:	08 95       	ret

000022fa <Arduboy2::getCursorY()>:
    22fa:	80 91 34 01 	lds	r24, 0x0134	; 0x800134 <Arduboy2::cursor_y>
    22fe:	90 91 35 01 	lds	r25, 0x0135	; 0x800135 <Arduboy2::cursor_y+0x1>
    2302:	08 95       	ret

00002304 <Arduboy2::setTextSize(unsigned char)>:
    2304:	81 11       	cpse	r24, r1
    2306:	01 c0       	rjmp	.+2      	; 0x230a <Arduboy2::setTextSize(unsigned char)+0x6>
    2308:	81 e0       	ldi	r24, 0x01	; 1
    230a:	80 93 07 01 	sts	0x0107, r24	; 0x800107 <Arduboy2::textSize>
    230e:	08 95       	ret

00002310 <Arduboy2::setTextWrap(bool)>:
    2310:	80 93 32 01 	sts	0x0132, r24	; 0x800132 <Arduboy2::textWrap>
    2314:	08 95       	ret

00002316 <Arduboy2::clear()>:
    2316:	80 e0       	ldi	r24, 0x00	; 0
    2318:	ea e3       	ldi	r30, 0x3A	; 58
    231a:	f1 e0       	ldi	r31, 0x01	; 1
    231c:	81 11       	cpse	r24, r1
    231e:	8f ef       	ldi	r24, 0xFF	; 255
    2320:	00 24       	eor	r0, r0
    2322:	81 93       	st	Z+, r24
    2324:	81 93       	st	Z+, r24
    2326:	81 93       	st	Z+, r24
    2328:	81 93       	st	Z+, r24
    232a:	03 94       	inc	r0
    232c:	d1 f7       	brne	.-12     	; 0x2322 <Arduboy2::clear()+0xc>
    232e:	10 92 35 01 	sts	0x0135, r1	; 0x800135 <Arduboy2::cursor_y+0x1>
    2332:	10 92 34 01 	sts	0x0134, r1	; 0x800134 <Arduboy2::cursor_y>
    2336:	10 92 37 01 	sts	0x0137, r1	; 0x800137 <Arduboy2::cursor_x+0x1>
    233a:	10 92 36 01 	sts	0x0136, r1	; 0x800136 <Arduboy2::cursor_x>
    233e:	08 95       	ret

00002340 <Arduboy2Core::bootPins()>:
    2340:	85 b1       	in	r24, 0x05	; 5
    2342:	80 6f       	ori	r24, 0xF0	; 240
    2344:	85 b9       	out	0x05, r24	; 5
    2346:	84 b1       	in	r24, 0x04	; 4
    2348:	87 7e       	andi	r24, 0xE7	; 231
    234a:	84 b9       	out	0x04, r24	; 4
    234c:	84 b1       	in	r24, 0x04	; 4
    234e:	87 6e       	ori	r24, 0xE7	; 231
    2350:	84 b9       	out	0x04, r24	; 4
    2352:	5e 9a       	sbi	0x0b, 6	; 11
    2354:	5f 98       	cbi	0x0b, 7	; 11
    2356:	8a b1       	in	r24, 0x0a	; 10
    2358:	80 6d       	ori	r24, 0xD0	; 208
    235a:	8a b9       	out	0x0a, r24	; 10
    235c:	76 9a       	sbi	0x0e, 6	; 14
    235e:	6e 98       	cbi	0x0d, 6	; 13
    2360:	81 b3       	in	r24, 0x11	; 17
    2362:	80 6f       	ori	r24, 0xF0	; 240
    2364:	81 bb       	out	0x11, r24	; 17
    2366:	89 98       	cbi	0x11, 1	; 17
    2368:	80 b3       	in	r24, 0x10	; 16
    236a:	8d 70       	andi	r24, 0x0D	; 13
    236c:	80 bb       	out	0x10, r24	; 16
    236e:	08 95       	ret

00002370 <Arduboy2Core::paintScreen(unsigned char*, bool)>:
    2370:	dc 01       	movw	r26, r24
    2372:	e0 e0       	ldi	r30, 0x00	; 0
    2374:	f8 e0       	ldi	r31, 0x08	; 8
    2376:	0c 90       	ld	r0, X
    2378:	0e bc       	out	0x2e, r0	; 46
    237a:	61 11       	cpse	r22, r1
    237c:	01 2c       	mov	r0, r1
    237e:	31 97       	sbiw	r30, 0x01	; 1
    2380:	e0 fd       	sbrc	r30, 0
    2382:	fd cf       	rjmp	.-6      	; 0x237e <Arduboy2Core::paintScreen(unsigned char*, bool)+0xe>
    2384:	0d 92       	st	X+, r0
    2386:	b9 f7       	brne	.-18     	; 0x2376 <Arduboy2Core::paintScreen(unsigned char*, bool)+0x6>
    2388:	0d b4       	in	r0, 0x2d	; 45
    238a:	08 95       	ret

0000238c <Arduboy2Core::buttonsState()>:
    238c:	8f b1       	in	r24, 0x0f	; 15
    238e:	80 95       	com	r24
    2390:	80 7f       	andi	r24, 0xF0	; 240
    2392:	66 9b       	sbis	0x0c, 6	; 12
    2394:	88 60       	ori	r24, 0x08	; 8
    2396:	1c 9b       	sbis	0x03, 4	; 3
    2398:	84 60       	ori	r24, 0x04	; 4
    239a:	08 95       	ret

0000239c <Arduboy2Core::delayShort(unsigned int)>:
    239c:	bc 01       	movw	r22, r24
    239e:	90 e0       	ldi	r25, 0x00	; 0
    23a0:	80 e0       	ldi	r24, 0x00	; 0
    23a2:	0c 94 de 18 	jmp	0x31bc	; 0x31bc <delay>

000023a6 <Arduboy2Core::bootOLED()>:
    23a6:	85 e0       	ldi	r24, 0x05	; 5
    23a8:	90 e0       	ldi	r25, 0x00	; 0
    23aa:	0e 94 ce 11 	call	0x239c	; 0x239c <Arduboy2Core::delayShort(unsigned int)>
    23ae:	5f 9a       	sbi	0x0b, 7	; 11
    23b0:	85 e0       	ldi	r24, 0x05	; 5
    23b2:	90 e0       	ldi	r25, 0x00	; 0
    23b4:	0e 94 ce 11 	call	0x239c	; 0x239c <Arduboy2Core::delayShort(unsigned int)>
    23b8:	5e 98       	cbi	0x0b, 6	; 11
    23ba:	5c 98       	cbi	0x0b, 4	; 11
    23bc:	e1 e8       	ldi	r30, 0x81	; 129
    23be:	f1 e0       	ldi	r31, 0x01	; 1
    23c0:	84 91       	lpm	r24, Z
    23c2:	8e bd       	out	0x2e, r24	; 46
    23c4:	00 00       	nop
    23c6:	0d b4       	in	r0, 0x2d	; 45
    23c8:	07 fe       	sbrs	r0, 7
    23ca:	fd cf       	rjmp	.-6      	; 0x23c6 <Arduboy2Core::bootOLED()+0x20>
    23cc:	31 96       	adiw	r30, 0x01	; 1
    23ce:	81 e0       	ldi	r24, 0x01	; 1
    23d0:	ee 38       	cpi	r30, 0x8E	; 142
    23d2:	f8 07       	cpc	r31, r24
    23d4:	a9 f7       	brne	.-22     	; 0x23c0 <Arduboy2Core::bootOLED()+0x1a>
    23d6:	5c 9a       	sbi	0x0b, 4	; 11
    23d8:	08 95       	ret

000023da <Arduboy2Core::boot()>:
    23da:	81 ec       	ldi	r24, 0xC1	; 193
    23dc:	80 93 7c 00 	sts	0x007C, r24	; 0x80007c <__TEXT_REGION_LENGTH__+0x7f807c>
    23e0:	0e 94 a0 11 	call	0x2340	; 0x2340 <Arduboy2Core::bootPins()>
    23e4:	80 e5       	ldi	r24, 0x50	; 80
    23e6:	8c bd       	out	0x2c, r24	; 44
    23e8:	81 e0       	ldi	r24, 0x01	; 1
    23ea:	8d bd       	out	0x2d, r24	; 45
    23ec:	0e 94 d3 11 	call	0x23a6	; 0x23a6 <Arduboy2Core::bootOLED()>
    23f0:	81 e8       	ldi	r24, 0x81	; 129
    23f2:	80 93 64 00 	sts	0x0064, r24	; 0x800064 <__TEXT_REGION_LENGTH__+0x7f8064>
    23f6:	e5 e6       	ldi	r30, 0x65	; 101
    23f8:	f0 e0       	ldi	r31, 0x00	; 0
    23fa:	80 81       	ld	r24, Z
    23fc:	81 60       	ori	r24, 0x01	; 1
    23fe:	80 83       	st	Z, r24
    2400:	08 95       	ret

00002402 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2402:	2f 92       	push	r2
    2404:	3f 92       	push	r3
    2406:	4f 92       	push	r4
    2408:	5f 92       	push	r5
    240a:	6f 92       	push	r6
    240c:	7f 92       	push	r7
    240e:	8f 92       	push	r8
    2410:	9f 92       	push	r9
    2412:	af 92       	push	r10
    2414:	bf 92       	push	r11
    2416:	cf 92       	push	r12
    2418:	df 92       	push	r13
    241a:	ef 92       	push	r14
    241c:	ff 92       	push	r15
    241e:	0f 93       	push	r16
    2420:	1f 93       	push	r17
    2422:	cf 93       	push	r28
    2424:	df 93       	push	r29
    2426:	00 d0       	rcall	.+0      	; 0x2428 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26>
    2428:	00 d0       	rcall	.+0      	; 0x242a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28>
    242a:	00 d0       	rcall	.+0      	; 0x242c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a>
    242c:	cd b7       	in	r28, 0x3d	; 61
    242e:	de b7       	in	r29, 0x3e	; 62
    2430:	80 2e       	mov	r8, r16
    2432:	91 2c       	mov	r9, r1
    2434:	f4 01       	movw	r30, r8
    2436:	e8 0f       	add	r30, r24
    2438:	f9 1f       	adc	r31, r25
    243a:	1e 16       	cp	r1, r30
    243c:	1f 06       	cpc	r1, r31
    243e:	0c f0       	brlt	.+2      	; 0x2442 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x40>
    2440:	c7 c0       	rjmp	.+398    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2442:	80 38       	cpi	r24, 0x80	; 128
    2444:	91 05       	cpc	r25, r1
    2446:	0c f0       	brlt	.+2      	; 0x244a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x48>
    2448:	c3 c0       	rjmp	.+390    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    244a:	db 01       	movw	r26, r22
    244c:	ae 0d       	add	r26, r14
    244e:	b1 1d       	adc	r27, r1
    2450:	1a 16       	cp	r1, r26
    2452:	1b 06       	cpc	r1, r27
    2454:	0c f0       	brlt	.+2      	; 0x2458 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x56>
    2456:	bc c0       	rjmp	.+376    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2458:	60 34       	cpi	r22, 0x40	; 64
    245a:	71 05       	cpc	r23, r1
    245c:	0c f0       	brlt	.+2      	; 0x2460 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x5e>
    245e:	b8 c0       	rjmp	.+368    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2460:	41 15       	cp	r20, r1
    2462:	51 05       	cpc	r21, r1
    2464:	09 f4       	brne	.+2      	; 0x2468 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x66>
    2466:	b4 c0       	rjmp	.+360    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2468:	16 2f       	mov	r17, r22
    246a:	17 70       	andi	r17, 0x07	; 7
    246c:	61 2e       	mov	r6, r17
    246e:	db 01       	movw	r26, r22
    2470:	77 fd       	sbrc	r23, 7
    2472:	17 96       	adiw	r26, 0x07	; 7
    2474:	b5 95       	asr	r27
    2476:	a7 95       	ror	r26
    2478:	b5 95       	asr	r27
    247a:	a7 95       	ror	r26
    247c:	b5 95       	asr	r27
    247e:	a7 95       	ror	r26
    2480:	7a 2e       	mov	r7, r26
    2482:	77 fd       	sbrc	r23, 7
    2484:	29 c1       	rjmp	.+594    	; 0x26d8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d6>
    2486:	60 e0       	ldi	r22, 0x00	; 0
    2488:	b0 e0       	ldi	r27, 0x00	; 0
    248a:	a0 e0       	ldi	r26, 0x00	; 0
    248c:	97 ff       	sbrs	r25, 7
    248e:	05 c0       	rjmp	.+10     	; 0x249a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x98>
    2490:	aa 27       	eor	r26, r26
    2492:	bb 27       	eor	r27, r27
    2494:	a8 1b       	sub	r26, r24
    2496:	b9 0b       	sbc	r27, r25
    2498:	6a 2f       	mov	r22, r26
    249a:	50 2e       	mov	r5, r16
    249c:	56 1a       	sub	r5, r22
    249e:	e0 38       	cpi	r30, 0x80	; 128
    24a0:	f1 05       	cpc	r31, r1
    24a2:	0c f0       	brlt	.+2      	; 0x24a6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    24a4:	b4 c0       	rjmp	.+360    	; 0x260e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x20c>
    24a6:	e7 2d       	mov	r30, r7
    24a8:	07 2c       	mov	r0, r7
    24aa:	00 0c       	add	r0, r0
    24ac:	ff 0b       	sbc	r31, r31
    24ae:	f7 2c       	mov	r15, r7
    24b0:	6f ef       	ldi	r22, 0xFF	; 255
    24b2:	76 16       	cp	r7, r22
    24b4:	0c f4       	brge	.+2      	; 0x24b8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb6>
    24b6:	01 c1       	rjmp	.+514    	; 0x26ba <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2b8>
    24b8:	ba 83       	std	Y+2, r27	; 0x02
    24ba:	a9 83       	std	Y+1, r26	; 0x01
    24bc:	bf 01       	movw	r22, r30
    24be:	10 e0       	ldi	r17, 0x00	; 0
    24c0:	44 24       	eor	r4, r4
    24c2:	43 94       	inc	r4
    24c4:	0e 2d       	mov	r16, r14
    24c6:	07 70       	andi	r16, 0x07	; 7
    24c8:	09 f4       	brne	.+2      	; 0x24cc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    24ca:	9f c0       	rjmp	.+318    	; 0x260a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x208>
    24cc:	e6 94       	lsr	r14
    24ce:	e6 94       	lsr	r14
    24d0:	e6 94       	lsr	r14
    24d2:	e4 0c       	add	r14, r4
    24d4:	ee 0d       	add	r30, r14
    24d6:	f1 1d       	adc	r31, r1
    24d8:	39 97       	sbiw	r30, 0x09	; 9
    24da:	0c f0       	brlt	.+2      	; 0x24de <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    24dc:	92 c0       	rjmp	.+292    	; 0x2602 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x200>
    24de:	4e 2c       	mov	r4, r14
    24e0:	41 1a       	sub	r4, r17
    24e2:	76 95       	lsr	r23
    24e4:	76 2f       	mov	r23, r22
    24e6:	66 27       	eor	r22, r22
    24e8:	77 95       	ror	r23
    24ea:	67 95       	ror	r22
    24ec:	86 0f       	add	r24, r22
    24ee:	97 1f       	adc	r25, r23
    24f0:	8a 0f       	add	r24, r26
    24f2:	9b 1f       	adc	r25, r27
    24f4:	09 81       	ldd	r16, Y+1	; 0x01
    24f6:	1a 81       	ldd	r17, Y+2	; 0x02
    24f8:	40 0f       	add	r20, r16
    24fa:	51 1f       	adc	r21, r17
    24fc:	a6 2d       	mov	r26, r6
    24fe:	06 2c       	mov	r0, r6
    2500:	00 0c       	add	r0, r0
    2502:	bb 0b       	sbc	r27, r27
    2504:	13 e0       	ldi	r17, 0x03	; 3
    2506:	c1 16       	cp	r12, r17
    2508:	09 f4       	brne	.+2      	; 0x250c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10a>
    250a:	b0 c1       	rjmp	.+864    	; 0x286c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x46a>
    250c:	1c 15       	cp	r17, r12
    250e:	08 f4       	brcc	.+2      	; 0x2512 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x110>
    2510:	83 c0       	rjmp	.+262    	; 0x2618 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2512:	61 e0       	ldi	r22, 0x01	; 1
    2514:	c6 16       	cp	r12, r22
    2516:	09 f4       	brne	.+2      	; 0x251a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x118>
    2518:	2d c1       	rjmp	.+602    	; 0x2774 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x372>
    251a:	72 e0       	ldi	r23, 0x02	; 2
    251c:	c7 12       	cpse	r12, r23
    251e:	58 c0       	rjmp	.+176    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2520:	0f ef       	ldi	r16, 0xFF	; 255
    2522:	10 e0       	ldi	r17, 0x00	; 0
    2524:	06 2c       	mov	r0, r6
    2526:	02 c0       	rjmp	.+4      	; 0x252c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x12a>
    2528:	00 0f       	add	r16, r16
    252a:	11 1f       	adc	r17, r17
    252c:	0a 94       	dec	r0
    252e:	e2 f7       	brpl	.-8      	; 0x2528 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x126>
    2530:	00 95       	com	r16
    2532:	10 95       	com	r17
    2534:	44 20       	and	r4, r4
    2536:	09 f4       	brne	.+2      	; 0x253a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x138>
    2538:	4b c0       	rjmp	.+150    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    253a:	b1 2e       	mov	r11, r17
    253c:	25 2d       	mov	r18, r5
    253e:	30 e0       	ldi	r19, 0x00	; 0
    2540:	82 1a       	sub	r8, r18
    2542:	93 0a       	sbc	r9, r19
    2544:	60 e8       	ldi	r22, 0x80	; 128
    2546:	70 e0       	ldi	r23, 0x00	; 0
    2548:	6b 01       	movw	r12, r22
    254a:	c2 1a       	sub	r12, r18
    254c:	d3 0a       	sbc	r13, r19
    254e:	47 0c       	add	r4, r7
    2550:	ee 24       	eor	r14, r14
    2552:	ea 94       	dec	r14
    2554:	e5 0c       	add	r14, r5
    2556:	f1 2c       	mov	r15, r1
    2558:	2f ef       	ldi	r18, 0xFF	; 255
    255a:	e2 1a       	sub	r14, r18
    255c:	f2 0a       	sbc	r15, r18
    255e:	55 20       	and	r5, r5
    2560:	81 f1       	breq	.+96     	; 0x25c2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c0>
    2562:	bc 01       	movw	r22, r24
    2564:	66 5c       	subi	r22, 0xC6	; 198
    2566:	7e 4f       	sbci	r23, 0xFE	; 254
    2568:	1b 01       	movw	r2, r22
    256a:	ba 01       	movw	r22, r20
    256c:	6e 0d       	add	r22, r14
    256e:	7f 1d       	adc	r23, r15
    2570:	fa 01       	movw	r30, r20
    2572:	24 91       	lpm	r18, Z
    2574:	30 e0       	ldi	r19, 0x00	; 0
    2576:	0a 2e       	mov	r0, r26
    2578:	02 c0       	rjmp	.+4      	; 0x257e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x17c>
    257a:	22 0f       	add	r18, r18
    257c:	33 1f       	adc	r19, r19
    257e:	0a 94       	dec	r0
    2580:	e2 f7       	brpl	.-8      	; 0x257a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x178>
    2582:	77 fc       	sbrc	r7, 7
    2584:	08 c0       	rjmp	.+16     	; 0x2596 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x194>
    2586:	f1 01       	movw	r30, r2
    2588:	a0 80       	ld	r10, Z
    258a:	ea 2d       	mov	r30, r10
    258c:	e0 23       	and	r30, r16
    258e:	ae 2e       	mov	r10, r30
    2590:	a2 2a       	or	r10, r18
    2592:	f1 01       	movw	r30, r2
    2594:	a0 82       	st	Z, r10
    2596:	66 20       	and	r6, r6
    2598:	51 f0       	breq	.+20     	; 0x25ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    259a:	f6 e0       	ldi	r31, 0x06	; 6
    259c:	f7 15       	cp	r31, r7
    259e:	3c f0       	brlt	.+14     	; 0x25ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ac>
    25a0:	f1 01       	movw	r30, r2
    25a2:	e0 58       	subi	r30, 0x80	; 128
    25a4:	ff 4f       	sbci	r31, 0xFF	; 255
    25a6:	20 81       	ld	r18, Z
    25a8:	2b 21       	and	r18, r11
    25aa:	23 2b       	or	r18, r19
    25ac:	20 83       	st	Z, r18
    25ae:	4f 5f       	subi	r20, 0xFF	; 255
    25b0:	5f 4f       	sbci	r21, 0xFF	; 255
    25b2:	2f ef       	ldi	r18, 0xFF	; 255
    25b4:	22 1a       	sub	r2, r18
    25b6:	32 0a       	sbc	r3, r18
    25b8:	64 17       	cp	r22, r20
    25ba:	75 07       	cpc	r23, r21
    25bc:	c9 f6       	brne	.-78     	; 0x2570 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x16e>
    25be:	8e 0d       	add	r24, r14
    25c0:	9f 1d       	adc	r25, r15
    25c2:	73 94       	inc	r7
    25c4:	48 0d       	add	r20, r8
    25c6:	59 1d       	adc	r21, r9
    25c8:	8c 0d       	add	r24, r12
    25ca:	9d 1d       	adc	r25, r13
    25cc:	74 10       	cpse	r7, r4
    25ce:	c7 cf       	rjmp	.-114    	; 0x255e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x15c>
    25d0:	26 96       	adiw	r28, 0x06	; 6
    25d2:	0f b6       	in	r0, 0x3f	; 63
    25d4:	f8 94       	cli
    25d6:	de bf       	out	0x3e, r29	; 62
    25d8:	0f be       	out	0x3f, r0	; 63
    25da:	cd bf       	out	0x3d, r28	; 61
    25dc:	df 91       	pop	r29
    25de:	cf 91       	pop	r28
    25e0:	1f 91       	pop	r17
    25e2:	0f 91       	pop	r16
    25e4:	ff 90       	pop	r15
    25e6:	ef 90       	pop	r14
    25e8:	df 90       	pop	r13
    25ea:	cf 90       	pop	r12
    25ec:	bf 90       	pop	r11
    25ee:	af 90       	pop	r10
    25f0:	9f 90       	pop	r9
    25f2:	8f 90       	pop	r8
    25f4:	7f 90       	pop	r7
    25f6:	6f 90       	pop	r6
    25f8:	5f 90       	pop	r5
    25fa:	4f 90       	pop	r4
    25fc:	3f 90       	pop	r3
    25fe:	2f 90       	pop	r2
    2600:	08 95       	ret
    2602:	f8 e0       	ldi	r31, 0x08	; 8
    2604:	ef 2e       	mov	r14, r31
    2606:	ef 18       	sub	r14, r15
    2608:	6a cf       	rjmp	.-300    	; 0x24de <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xdc>
    260a:	41 2c       	mov	r4, r1
    260c:	5f cf       	rjmp	.-322    	; 0x24cc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    260e:	10 e8       	ldi	r17, 0x80	; 128
    2610:	51 2e       	mov	r5, r17
    2612:	58 1a       	sub	r5, r24
    2614:	56 1a       	sub	r5, r22
    2616:	47 cf       	rjmp	.-370    	; 0x24a6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa4>
    2618:	ea ef       	ldi	r30, 0xFA	; 250
    261a:	ce 16       	cp	r12, r30
    261c:	09 f4       	brne	.+2      	; 0x2620 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x21e>
    261e:	63 c0       	rjmp	.+198    	; 0x26e6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e4>
    2620:	fb ef       	ldi	r31, 0xFB	; 251
    2622:	cf 12       	cpse	r12, r31
    2624:	d5 cf       	rjmp	.-86     	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2626:	44 20       	and	r4, r4
    2628:	99 f2       	breq	.-90     	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    262a:	25 2d       	mov	r18, r5
    262c:	30 e0       	ldi	r19, 0x00	; 0
    262e:	82 1a       	sub	r8, r18
    2630:	93 0a       	sbc	r9, r19
    2632:	60 e8       	ldi	r22, 0x80	; 128
    2634:	70 e0       	ldi	r23, 0x00	; 0
    2636:	7b 01       	movw	r14, r22
    2638:	e2 1a       	sub	r14, r18
    263a:	f3 0a       	sbc	r15, r19
    263c:	47 0c       	add	r4, r7
    263e:	0f ef       	ldi	r16, 0xFF	; 255
    2640:	05 0d       	add	r16, r5
    2642:	10 e0       	ldi	r17, 0x00	; 0
    2644:	0f 5f       	subi	r16, 0xFF	; 255
    2646:	1f 4f       	sbci	r17, 0xFF	; 255
    2648:	55 20       	and	r5, r5
    264a:	79 f1       	breq	.+94     	; 0x26aa <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2a8>
    264c:	bc 01       	movw	r22, r24
    264e:	66 5c       	subi	r22, 0xC6	; 198
    2650:	7e 4f       	sbci	r23, 0xFE	; 254
    2652:	6b 01       	movw	r12, r22
    2654:	ba 01       	movw	r22, r20
    2656:	60 0f       	add	r22, r16
    2658:	71 1f       	adc	r23, r17
    265a:	fa 01       	movw	r30, r20
    265c:	24 91       	lpm	r18, Z
    265e:	30 e0       	ldi	r19, 0x00	; 0
    2660:	0a 2e       	mov	r0, r26
    2662:	02 c0       	rjmp	.+4      	; 0x2668 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x266>
    2664:	22 0f       	add	r18, r18
    2666:	33 1f       	adc	r19, r19
    2668:	0a 94       	dec	r0
    266a:	e2 f7       	brpl	.-8      	; 0x2664 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x262>
    266c:	77 fc       	sbrc	r7, 7
    266e:	07 c0       	rjmp	.+14     	; 0x267e <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x27c>
    2670:	f6 01       	movw	r30, r12
    2672:	b0 80       	ld	r11, Z
    2674:	f2 2f       	mov	r31, r18
    2676:	f0 95       	com	r31
    2678:	bf 22       	and	r11, r31
    267a:	f6 01       	movw	r30, r12
    267c:	b0 82       	st	Z, r11
    267e:	66 20       	and	r6, r6
    2680:	51 f0       	breq	.+20     	; 0x2696 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    2682:	f6 e0       	ldi	r31, 0x06	; 6
    2684:	f7 15       	cp	r31, r7
    2686:	3c f0       	brlt	.+14     	; 0x2696 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x294>
    2688:	f6 01       	movw	r30, r12
    268a:	e0 58       	subi	r30, 0x80	; 128
    268c:	ff 4f       	sbci	r31, 0xFF	; 255
    268e:	30 95       	com	r19
    2690:	20 81       	ld	r18, Z
    2692:	23 23       	and	r18, r19
    2694:	20 83       	st	Z, r18
    2696:	4f 5f       	subi	r20, 0xFF	; 255
    2698:	5f 4f       	sbci	r21, 0xFF	; 255
    269a:	2f ef       	ldi	r18, 0xFF	; 255
    269c:	c2 1a       	sub	r12, r18
    269e:	d2 0a       	sbc	r13, r18
    26a0:	46 17       	cp	r20, r22
    26a2:	57 07       	cpc	r21, r23
    26a4:	d1 f6       	brne	.-76     	; 0x265a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x258>
    26a6:	80 0f       	add	r24, r16
    26a8:	91 1f       	adc	r25, r17
    26aa:	48 0d       	add	r20, r8
    26ac:	59 1d       	adc	r21, r9
    26ae:	8e 0d       	add	r24, r14
    26b0:	9f 1d       	adc	r25, r15
    26b2:	73 94       	inc	r7
    26b4:	47 10       	cpse	r4, r7
    26b6:	c8 cf       	rjmp	.-112    	; 0x2648 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x246>
    26b8:	8b cf       	rjmp	.-234    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    26ba:	1e 2f       	mov	r17, r30
    26bc:	10 95       	com	r17
    26be:	71 0e       	add	r7, r17
    26c0:	67 2d       	mov	r22, r7
    26c2:	07 2c       	mov	r0, r7
    26c4:	00 0c       	add	r0, r0
    26c6:	77 0b       	sbc	r23, r23
    26c8:	5d 01       	movw	r10, r26
    26ca:	01 9f       	mul	r16, r17
    26cc:	a0 0c       	add	r10, r0
    26ce:	b1 1c       	adc	r11, r1
    26d0:	11 24       	eor	r1, r1
    26d2:	ba 82       	std	Y+2, r11	; 0x02
    26d4:	a9 82       	std	Y+1, r10	; 0x01
    26d6:	f4 ce       	rjmp	.-536    	; 0x24c0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xbe>
    26d8:	66 20       	and	r6, r6
    26da:	09 f4       	brne	.+2      	; 0x26de <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2dc>
    26dc:	d4 ce       	rjmp	.-600    	; 0x2486 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    26de:	77 24       	eor	r7, r7
    26e0:	7a 94       	dec	r7
    26e2:	7a 0e       	add	r7, r26
    26e4:	d0 ce       	rjmp	.-608    	; 0x2486 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x84>
    26e6:	44 20       	and	r4, r4
    26e8:	09 f4       	brne	.+2      	; 0x26ec <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2ea>
    26ea:	72 cf       	rjmp	.-284    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    26ec:	25 2d       	mov	r18, r5
    26ee:	30 e0       	ldi	r19, 0x00	; 0
    26f0:	82 1a       	sub	r8, r18
    26f2:	93 0a       	sbc	r9, r19
    26f4:	60 e8       	ldi	r22, 0x80	; 128
    26f6:	70 e0       	ldi	r23, 0x00	; 0
    26f8:	7b 01       	movw	r14, r22
    26fa:	e2 1a       	sub	r14, r18
    26fc:	f3 0a       	sbc	r15, r19
    26fe:	47 0c       	add	r4, r7
    2700:	0f ef       	ldi	r16, 0xFF	; 255
    2702:	05 0d       	add	r16, r5
    2704:	10 e0       	ldi	r17, 0x00	; 0
    2706:	0f 5f       	subi	r16, 0xFF	; 255
    2708:	1f 4f       	sbci	r17, 0xFF	; 255
    270a:	55 20       	and	r5, r5
    270c:	59 f1       	breq	.+86     	; 0x2764 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x362>
    270e:	bc 01       	movw	r22, r24
    2710:	66 5c       	subi	r22, 0xC6	; 198
    2712:	7e 4f       	sbci	r23, 0xFE	; 254
    2714:	6b 01       	movw	r12, r22
    2716:	ba 01       	movw	r22, r20
    2718:	60 0f       	add	r22, r16
    271a:	71 1f       	adc	r23, r17
    271c:	fa 01       	movw	r30, r20
    271e:	24 91       	lpm	r18, Z
    2720:	30 e0       	ldi	r19, 0x00	; 0
    2722:	0a 2e       	mov	r0, r26
    2724:	02 c0       	rjmp	.+4      	; 0x272a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x328>
    2726:	22 0f       	add	r18, r18
    2728:	33 1f       	adc	r19, r19
    272a:	0a 94       	dec	r0
    272c:	e2 f7       	brpl	.-8      	; 0x2726 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x324>
    272e:	77 fc       	sbrc	r7, 7
    2730:	04 c0       	rjmp	.+8      	; 0x273a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x338>
    2732:	f6 01       	movw	r30, r12
    2734:	b0 80       	ld	r11, Z
    2736:	b2 2a       	or	r11, r18
    2738:	b0 82       	st	Z, r11
    273a:	66 20       	and	r6, r6
    273c:	49 f0       	breq	.+18     	; 0x2750 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    273e:	f6 e0       	ldi	r31, 0x06	; 6
    2740:	f7 15       	cp	r31, r7
    2742:	34 f0       	brlt	.+12     	; 0x2750 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x34e>
    2744:	f6 01       	movw	r30, r12
    2746:	e0 58       	subi	r30, 0x80	; 128
    2748:	ff 4f       	sbci	r31, 0xFF	; 255
    274a:	20 81       	ld	r18, Z
    274c:	23 2b       	or	r18, r19
    274e:	20 83       	st	Z, r18
    2750:	4f 5f       	subi	r20, 0xFF	; 255
    2752:	5f 4f       	sbci	r21, 0xFF	; 255
    2754:	2f ef       	ldi	r18, 0xFF	; 255
    2756:	c2 1a       	sub	r12, r18
    2758:	d2 0a       	sbc	r13, r18
    275a:	64 17       	cp	r22, r20
    275c:	75 07       	cpc	r23, r21
    275e:	f1 f6       	brne	.-68     	; 0x271c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x31a>
    2760:	80 0f       	add	r24, r16
    2762:	91 1f       	adc	r25, r17
    2764:	48 0d       	add	r20, r8
    2766:	59 1d       	adc	r21, r9
    2768:	8e 0d       	add	r24, r14
    276a:	9f 1d       	adc	r25, r15
    276c:	73 94       	inc	r7
    276e:	47 10       	cpse	r4, r7
    2770:	cc cf       	rjmp	.-104    	; 0x270a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x308>
    2772:	2e cf       	rjmp	.-420    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2774:	69 81       	ldd	r22, Y+1	; 0x01
    2776:	7a 81       	ldd	r23, Y+2	; 0x02
    2778:	62 0f       	add	r22, r18
    277a:	73 1f       	adc	r23, r19
    277c:	7c 83       	std	Y+4, r23	; 0x04
    277e:	6b 83       	std	Y+3, r22	; 0x03
    2780:	44 20       	and	r4, r4
    2782:	09 f4       	brne	.+2      	; 0x2786 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x384>
    2784:	25 cf       	rjmp	.-438    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    2786:	65 2d       	mov	r22, r5
    2788:	70 e0       	ldi	r23, 0x00	; 0
    278a:	86 1a       	sub	r8, r22
    278c:	97 0a       	sbc	r9, r23
    278e:	e0 e8       	ldi	r30, 0x80	; 128
    2790:	f0 e0       	ldi	r31, 0x00	; 0
    2792:	1f 01       	movw	r2, r30
    2794:	26 1a       	sub	r2, r22
    2796:	37 0a       	sbc	r3, r23
    2798:	47 0c       	add	r4, r7
    279a:	cc 24       	eor	r12, r12
    279c:	ca 94       	dec	r12
    279e:	c5 0c       	add	r12, r5
    27a0:	d1 2c       	mov	r13, r1
    27a2:	7f ef       	ldi	r23, 0xFF	; 255
    27a4:	c7 1a       	sub	r12, r23
    27a6:	d7 0a       	sbc	r13, r23
    27a8:	55 20       	and	r5, r5
    27aa:	09 f4       	brne	.+2      	; 0x27ae <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ac>
    27ac:	51 c0       	rjmp	.+162    	; 0x2850 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x44e>
    27ae:	8c 01       	movw	r16, r24
    27b0:	06 5c       	subi	r16, 0xC6	; 198
    27b2:	1e 4f       	sbci	r17, 0xFE	; 254
    27b4:	1e 83       	std	Y+6, r17	; 0x06
    27b6:	0d 83       	std	Y+5, r16	; 0x05
    27b8:	7a 01       	movw	r14, r20
    27ba:	ec 0c       	add	r14, r12
    27bc:	fd 1c       	adc	r15, r13
    27be:	0b 81       	ldd	r16, Y+3	; 0x03
    27c0:	1c 81       	ldd	r17, Y+4	; 0x04
    27c2:	f8 01       	movw	r30, r16
    27c4:	64 91       	lpm	r22, Z
    27c6:	70 e0       	ldi	r23, 0x00	; 0
    27c8:	0a 2e       	mov	r0, r26
    27ca:	02 c0       	rjmp	.+4      	; 0x27d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ce>
    27cc:	66 0f       	add	r22, r22
    27ce:	77 1f       	adc	r23, r23
    27d0:	0a 94       	dec	r0
    27d2:	e2 f7       	brpl	.-8      	; 0x27cc <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3ca>
    27d4:	60 95       	com	r22
    27d6:	70 95       	com	r23
    27d8:	fa 01       	movw	r30, r20
    27da:	24 91       	lpm	r18, Z
    27dc:	e2 2f       	mov	r30, r18
    27de:	f0 e0       	ldi	r31, 0x00	; 0
    27e0:	5f 01       	movw	r10, r30
    27e2:	0a 2e       	mov	r0, r26
    27e4:	02 c0       	rjmp	.+4      	; 0x27ea <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e8>
    27e6:	aa 0c       	add	r10, r10
    27e8:	bb 1c       	adc	r11, r11
    27ea:	0a 94       	dec	r0
    27ec:	e2 f7       	brpl	.-8      	; 0x27e6 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3e4>
    27ee:	ba 82       	std	Y+2, r11	; 0x02
    27f0:	a9 82       	std	Y+1, r10	; 0x01
    27f2:	77 fc       	sbrc	r7, 7
    27f4:	06 c0       	rjmp	.+12     	; 0x2802 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x400>
    27f6:	ed 81       	ldd	r30, Y+5	; 0x05
    27f8:	fe 81       	ldd	r31, Y+6	; 0x06
    27fa:	b0 80       	ld	r11, Z
    27fc:	b6 22       	and	r11, r22
    27fe:	ba 28       	or	r11, r10
    2800:	b0 82       	st	Z, r11
    2802:	66 20       	and	r6, r6
    2804:	79 f0       	breq	.+30     	; 0x2824 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    2806:	f6 e0       	ldi	r31, 0x06	; 6
    2808:	f7 15       	cp	r31, r7
    280a:	64 f0       	brlt	.+24     	; 0x2824 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x422>
    280c:	ad 80       	ldd	r10, Y+5	; 0x05
    280e:	be 80       	ldd	r11, Y+6	; 0x06
    2810:	20 e8       	ldi	r18, 0x80	; 128
    2812:	a2 0e       	add	r10, r18
    2814:	b1 1c       	adc	r11, r1
    2816:	f5 01       	movw	r30, r10
    2818:	60 81       	ld	r22, Z
    281a:	67 23       	and	r22, r23
    281c:	fa 81       	ldd	r31, Y+2	; 0x02
    281e:	6f 2b       	or	r22, r31
    2820:	f5 01       	movw	r30, r10
    2822:	60 83       	st	Z, r22
    2824:	0f 5f       	subi	r16, 0xFF	; 255
    2826:	1f 4f       	sbci	r17, 0xFF	; 255
    2828:	4f 5f       	subi	r20, 0xFF	; 255
    282a:	5f 4f       	sbci	r21, 0xFF	; 255
    282c:	2d 81       	ldd	r18, Y+5	; 0x05
    282e:	3e 81       	ldd	r19, Y+6	; 0x06
    2830:	2f 5f       	subi	r18, 0xFF	; 255
    2832:	3f 4f       	sbci	r19, 0xFF	; 255
    2834:	3e 83       	std	Y+6, r19	; 0x06
    2836:	2d 83       	std	Y+5, r18	; 0x05
    2838:	4e 15       	cp	r20, r14
    283a:	5f 05       	cpc	r21, r15
    283c:	09 f0       	breq	.+2      	; 0x2840 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x43e>
    283e:	c1 cf       	rjmp	.-126    	; 0x27c2 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3c0>
    2840:	8c 0d       	add	r24, r12
    2842:	9d 1d       	adc	r25, r13
    2844:	6b 81       	ldd	r22, Y+3	; 0x03
    2846:	7c 81       	ldd	r23, Y+4	; 0x04
    2848:	6c 0d       	add	r22, r12
    284a:	7d 1d       	adc	r23, r13
    284c:	7c 83       	std	Y+4, r23	; 0x04
    284e:	6b 83       	std	Y+3, r22	; 0x03
    2850:	73 94       	inc	r7
    2852:	48 0d       	add	r20, r8
    2854:	59 1d       	adc	r21, r9
    2856:	ab 80       	ldd	r10, Y+3	; 0x03
    2858:	bc 80       	ldd	r11, Y+4	; 0x04
    285a:	a8 0c       	add	r10, r8
    285c:	b9 1c       	adc	r11, r9
    285e:	bc 82       	std	Y+4, r11	; 0x04
    2860:	ab 82       	std	Y+3, r10	; 0x03
    2862:	82 0d       	add	r24, r2
    2864:	93 1d       	adc	r25, r3
    2866:	74 10       	cpse	r7, r4
    2868:	9f cf       	rjmp	.-194    	; 0x27a8 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x3a6>
    286a:	b2 ce       	rjmp	.-668    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>
    286c:	65 2d       	mov	r22, r5
    286e:	70 e0       	ldi	r23, 0x00	; 0
    2870:	a9 80       	ldd	r10, Y+1	; 0x01
    2872:	ba 80       	ldd	r11, Y+2	; 0x02
    2874:	a4 0e       	add	r10, r20
    2876:	b5 1e       	adc	r11, r21
    2878:	dc 01       	movw	r26, r24
    287a:	a6 5c       	subi	r26, 0xC6	; 198
    287c:	be 4f       	sbci	r27, 0xFE	; 254
    287e:	20 e8       	ldi	r18, 0x80	; 128
    2880:	30 e0       	ldi	r19, 0x00	; 0
    2882:	69 01       	movw	r12, r18
    2884:	c6 1a       	sub	r12, r22
    2886:	d7 0a       	sbc	r13, r23
    2888:	86 1a       	sub	r8, r22
    288a:	97 0a       	sbc	r9, r23
    288c:	88 0c       	add	r8, r8
    288e:	99 1c       	adc	r9, r9
    2890:	81 e0       	ldi	r24, 0x01	; 1
    2892:	90 e0       	ldi	r25, 0x00	; 0
    2894:	7c 01       	movw	r14, r24
    2896:	06 2c       	mov	r0, r6
    2898:	01 c0       	rjmp	.+2      	; 0x289c <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x49a>
    289a:	ee 0c       	add	r14, r14
    289c:	0a 94       	dec	r0
    289e:	ea f7       	brpl	.-6      	; 0x289a <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x498>
    28a0:	45 2d       	mov	r20, r5
    28a2:	54 2d       	mov	r21, r4
    28a4:	67 2d       	mov	r22, r7
    28a6:	f5 01       	movw	r30, r10
    28a8:	86 01       	movw	r16, r12
    28aa:	94 01       	movw	r18, r8
    28ac:	cf 93       	push	r28
    28ae:	df 93       	push	r29
    28b0:	ed 01       	movw	r28, r26
    28b2:	ef 96       	adiw	r28, 0x3f	; 63
    28b4:	ef 96       	adiw	r28, 0x3f	; 63
    28b6:	22 96       	adiw	r28, 0x02	; 2

000028b8 <loop_x>:
    28b8:	a5 90       	lpm	r10, Z+
    28ba:	c5 90       	lpm	r12, Z+
    28bc:	66 20       	and	r6, r6
    28be:	59 f0       	breq	.+22     	; 0x28d6 <end_second_page>
    28c0:	ae 9c       	mul	r10, r14
    28c2:	50 01       	movw	r10, r0
    28c4:	ce 9c       	mul	r12, r14
    28c6:	60 01       	movw	r12, r0
    28c8:	67 30       	cpi	r22, 0x07	; 7
    28ca:	2c f4       	brge	.+10     	; 0x28d6 <end_second_page>
    28cc:	88 80       	ld	r8, Y
    28ce:	d0 94       	com	r13
    28d0:	8d 20       	and	r8, r13
    28d2:	8b 28       	or	r8, r11
    28d4:	89 92       	st	Y+, r8

000028d6 <end_second_page>:
    28d6:	66 23       	and	r22, r22
    28d8:	3a f0       	brmi	.+14     	; 0x28e8 <skip_first_page>
    28da:	8c 90       	ld	r8, X
    28dc:	c0 94       	com	r12
    28de:	8c 20       	and	r8, r12
    28e0:	8a 28       	or	r8, r10
    28e2:	8d 92       	st	X+, r8
    28e4:	0c 94 75 14 	jmp	0x28ea	; 0x28ea <end_first_page>

000028e8 <skip_first_page>:
    28e8:	11 96       	adiw	r26, 0x01	; 1

000028ea <end_first_page>:
    28ea:	4a 95       	dec	r20
    28ec:	29 f7       	brne	.-54     	; 0x28b8 <loop_x>

000028ee <next_loop_y>:
    28ee:	5a 95       	dec	r21
    28f0:	51 f0       	breq	.+20     	; 0x2906 <finished>
    28f2:	45 2d       	mov	r20, r5
    28f4:	63 95       	inc	r22
    28f6:	11 24       	eor	r1, r1
    28f8:	e2 0f       	add	r30, r18
    28fa:	f1 1d       	adc	r31, r1
    28fc:	a0 0f       	add	r26, r16
    28fe:	b1 1d       	adc	r27, r1
    2900:	c0 0f       	add	r28, r16
    2902:	d1 1d       	adc	r29, r1
    2904:	d9 cf       	rjmp	.-78     	; 0x28b8 <loop_x>

00002906 <finished>:
    2906:	df 91       	pop	r29
    2908:	cf 91       	pop	r28
    290a:	11 24       	eor	r1, r1
    290c:	61 ce       	rjmp	.-830    	; 0x25d0 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ce>

0000290e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    290e:	8f 92       	push	r8
    2910:	9f 92       	push	r9
    2912:	af 92       	push	r10
    2914:	bf 92       	push	r11
    2916:	cf 92       	push	r12
    2918:	ef 92       	push	r14
    291a:	0f 93       	push	r16
    291c:	1f 93       	push	r17
    291e:	cf 93       	push	r28
    2920:	df 93       	push	r29
    2922:	e8 01       	movw	r28, r16
    2924:	41 15       	cp	r20, r1
    2926:	51 05       	cpc	r21, r1
    2928:	09 f4       	brne	.+2      	; 0x292c <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    292a:	3d c0       	rjmp	.+122    	; 0x29a6 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    292c:	fa 01       	movw	r30, r20
    292e:	04 91       	lpm	r16, Z
    2930:	31 96       	adiw	r30, 0x01	; 1
    2932:	e4 91       	lpm	r30, Z
    2934:	4e 5f       	subi	r20, 0xFE	; 254
    2936:	5f 4f       	sbci	r21, 0xFF	; 255
    2938:	22 23       	and	r18, r18
    293a:	09 f4       	brne	.+2      	; 0x293e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    293c:	3f c0       	rjmp	.+126    	; 0x29bc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    293e:	a1 e0       	ldi	r26, 0x01	; 1
    2940:	b0 e0       	ldi	r27, 0x00	; 0
    2942:	3e 2f       	mov	r19, r30
    2944:	37 70       	andi	r19, 0x07	; 7
    2946:	09 f4       	brne	.+2      	; 0x294a <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2948:	41 c0       	rjmp	.+130    	; 0x29cc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    294a:	ae 2e       	mov	r10, r30
    294c:	a6 94       	lsr	r10
    294e:	a6 94       	lsr	r10
    2950:	a6 94       	lsr	r10
    2952:	aa 0e       	add	r10, r26
    2954:	bb 2e       	mov	r11, r27
    2956:	b1 1c       	adc	r11, r1
    2958:	0a 9d       	mul	r16, r10
    295a:	40 01       	movw	r8, r0
    295c:	0b 9d       	mul	r16, r11
    295e:	90 0c       	add	r9, r0
    2960:	11 24       	eor	r1, r1
    2962:	a2 2f       	mov	r26, r18
    2964:	b0 e0       	ldi	r27, 0x00	; 0
    2966:	f3 e0       	ldi	r31, 0x03	; 3
    2968:	cf 16       	cp	r12, r31
    296a:	99 f1       	breq	.+102    	; 0x29d2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    296c:	8a 9e       	mul	r8, r26
    296e:	90 01       	movw	r18, r0
    2970:	8b 9e       	mul	r8, r27
    2972:	30 0d       	add	r19, r0
    2974:	9a 9e       	mul	r9, r26
    2976:	30 0d       	add	r19, r0
    2978:	11 24       	eor	r1, r1
    297a:	42 0f       	add	r20, r18
    297c:	53 1f       	adc	r21, r19
    297e:	20 97       	sbiw	r28, 0x00	; 0
    2980:	c1 f1       	breq	.+112    	; 0x29f2 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    2982:	e8 9c       	mul	r14, r8
    2984:	90 01       	movw	r18, r0
    2986:	e9 9c       	mul	r14, r9
    2988:	30 0d       	add	r19, r0
    298a:	11 24       	eor	r1, r1
    298c:	c2 0f       	add	r28, r18
    298e:	d3 1f       	adc	r29, r19
    2990:	ff ef       	ldi	r31, 0xFF	; 255
    2992:	cf 12       	cpse	r12, r31
    2994:	04 c0       	rjmp	.+8      	; 0x299e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2996:	cc 24       	eor	r12, r12
    2998:	c3 94       	inc	r12
    299a:	20 97       	sbiw	r28, 0x00	; 0
    299c:	69 f1       	breq	.+90     	; 0x29f8 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    299e:	ee 2e       	mov	r14, r30
    29a0:	9e 01       	movw	r18, r28
    29a2:	0e 94 01 12 	call	0x2402	; 0x2402 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    29a6:	df 91       	pop	r29
    29a8:	cf 91       	pop	r28
    29aa:	1f 91       	pop	r17
    29ac:	0f 91       	pop	r16
    29ae:	ef 90       	pop	r14
    29b0:	cf 90       	pop	r12
    29b2:	bf 90       	pop	r11
    29b4:	af 90       	pop	r10
    29b6:	9f 90       	pop	r9
    29b8:	8f 90       	pop	r8
    29ba:	08 95       	ret
    29bc:	ee 20       	and	r14, r14
    29be:	41 f3       	breq	.-48     	; 0x2990 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    29c0:	a1 e0       	ldi	r26, 0x01	; 1
    29c2:	b0 e0       	ldi	r27, 0x00	; 0
    29c4:	3e 2f       	mov	r19, r30
    29c6:	37 70       	andi	r19, 0x07	; 7
    29c8:	09 f0       	breq	.+2      	; 0x29cc <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    29ca:	bf cf       	rjmp	.-130    	; 0x294a <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    29cc:	b0 e0       	ldi	r27, 0x00	; 0
    29ce:	a0 e0       	ldi	r26, 0x00	; 0
    29d0:	bc cf       	rjmp	.-136    	; 0x294a <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    29d2:	aa 0f       	add	r26, r26
    29d4:	bb 1f       	adc	r27, r27
    29d6:	a8 9d       	mul	r26, r8
    29d8:	90 01       	movw	r18, r0
    29da:	a9 9d       	mul	r26, r9
    29dc:	30 0d       	add	r19, r0
    29de:	b8 9d       	mul	r27, r8
    29e0:	30 0d       	add	r19, r0
    29e2:	11 24       	eor	r1, r1
    29e4:	42 0f       	add	r20, r18
    29e6:	53 1f       	adc	r21, r19
    29e8:	ee 2e       	mov	r14, r30
    29ea:	9e 01       	movw	r18, r28
    29ec:	0e 94 01 12 	call	0x2402	; 0x2402 <Sprites::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    29f0:	da cf       	rjmp	.-76     	; 0x29a6 <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    29f2:	2f ef       	ldi	r18, 0xFF	; 255
    29f4:	c2 12       	cpse	r12, r18
    29f6:	d3 cf       	rjmp	.-90     	; 0x299e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    29f8:	d0 e0       	ldi	r29, 0x00	; 0
    29fa:	c0 e0       	ldi	r28, 0x00	; 0
    29fc:	22 e0       	ldi	r18, 0x02	; 2
    29fe:	c2 2e       	mov	r12, r18
    2a00:	ce cf       	rjmp	.-100    	; 0x299e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00002a02 <Sprites::drawExternalMask(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char)>:
    2a02:	cf 92       	push	r12
    2a04:	ef 92       	push	r14
    2a06:	0f 93       	push	r16
    2a08:	1f 93       	push	r17
    2a0a:	f9 01       	movw	r30, r18
    2a0c:	20 2f       	mov	r18, r16
    2a0e:	cc 24       	eor	r12, r12
    2a10:	c3 94       	inc	r12
    2a12:	8f 01       	movw	r16, r30
    2a14:	0e 94 87 14 	call	0x290e	; 0x290e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a18:	1f 91       	pop	r17
    2a1a:	0f 91       	pop	r16
    2a1c:	ef 90       	pop	r14
    2a1e:	cf 90       	pop	r12
    2a20:	08 95       	ret

00002a22 <Sprites::drawOverwrite(int, int, unsigned char const*, unsigned char)>:
    2a22:	cf 92       	push	r12
    2a24:	ef 92       	push	r14
    2a26:	0f 93       	push	r16
    2a28:	1f 93       	push	r17
    2a2a:	32 e0       	ldi	r19, 0x02	; 2
    2a2c:	c3 2e       	mov	r12, r19
    2a2e:	e1 2c       	mov	r14, r1
    2a30:	10 e0       	ldi	r17, 0x00	; 0
    2a32:	00 e0       	ldi	r16, 0x00	; 0
    2a34:	0e 94 87 14 	call	0x290e	; 0x290e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a38:	1f 91       	pop	r17
    2a3a:	0f 91       	pop	r16
    2a3c:	ef 90       	pop	r14
    2a3e:	cf 90       	pop	r12
    2a40:	08 95       	ret

00002a42 <Sprites::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    2a42:	cf 92       	push	r12
    2a44:	ef 92       	push	r14
    2a46:	0f 93       	push	r16
    2a48:	1f 93       	push	r17
    2a4a:	3a ef       	ldi	r19, 0xFA	; 250
    2a4c:	c3 2e       	mov	r12, r19
    2a4e:	e1 2c       	mov	r14, r1
    2a50:	10 e0       	ldi	r17, 0x00	; 0
    2a52:	00 e0       	ldi	r16, 0x00	; 0
    2a54:	0e 94 87 14 	call	0x290e	; 0x290e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a58:	1f 91       	pop	r17
    2a5a:	0f 91       	pop	r16
    2a5c:	ef 90       	pop	r14
    2a5e:	cf 90       	pop	r12
    2a60:	08 95       	ret

00002a62 <Sprites::drawPlusMask(int, int, unsigned char const*, unsigned char)>:
    2a62:	cf 92       	push	r12
    2a64:	ef 92       	push	r14
    2a66:	0f 93       	push	r16
    2a68:	1f 93       	push	r17
    2a6a:	33 e0       	ldi	r19, 0x03	; 3
    2a6c:	c3 2e       	mov	r12, r19
    2a6e:	e1 2c       	mov	r14, r1
    2a70:	10 e0       	ldi	r17, 0x00	; 0
    2a72:	00 e0       	ldi	r16, 0x00	; 0
    2a74:	0e 94 87 14 	call	0x290e	; 0x290e <Sprites::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2a78:	1f 91       	pop	r17
    2a7a:	0f 91       	pop	r16
    2a7c:	ef 90       	pop	r14
    2a7e:	cf 90       	pop	r12
    2a80:	08 95       	ret

00002a82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>:
    2a82:	2f 92       	push	r2
    2a84:	3f 92       	push	r3
    2a86:	4f 92       	push	r4
    2a88:	5f 92       	push	r5
    2a8a:	6f 92       	push	r6
    2a8c:	7f 92       	push	r7
    2a8e:	8f 92       	push	r8
    2a90:	9f 92       	push	r9
    2a92:	af 92       	push	r10
    2a94:	bf 92       	push	r11
    2a96:	cf 92       	push	r12
    2a98:	df 92       	push	r13
    2a9a:	ef 92       	push	r14
    2a9c:	ff 92       	push	r15
    2a9e:	0f 93       	push	r16
    2aa0:	1f 93       	push	r17
    2aa2:	cf 93       	push	r28
    2aa4:	df 93       	push	r29
    2aa6:	cd b7       	in	r28, 0x3d	; 61
    2aa8:	de b7       	in	r29, 0x3e	; 62
    2aaa:	61 97       	sbiw	r28, 0x11	; 17
    2aac:	0f b6       	in	r0, 0x3f	; 63
    2aae:	f8 94       	cli
    2ab0:	de bf       	out	0x3e, r29	; 62
    2ab2:	0f be       	out	0x3f, r0	; 63
    2ab4:	cd bf       	out	0x3d, r28	; 61
    2ab6:	fc 01       	movw	r30, r24
    2ab8:	e0 0f       	add	r30, r16
    2aba:	f1 1d       	adc	r31, r1
    2abc:	1e 16       	cp	r1, r30
    2abe:	1f 06       	cpc	r1, r31
    2ac0:	0c f0       	brlt	.+2      	; 0x2ac4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x42>
    2ac2:	24 c1       	rjmp	.+584    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2ac4:	80 38       	cpi	r24, 0x80	; 128
    2ac6:	91 05       	cpc	r25, r1
    2ac8:	0c f0       	brlt	.+2      	; 0x2acc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x4a>
    2aca:	20 c1       	rjmp	.+576    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2acc:	db 01       	movw	r26, r22
    2ace:	ae 0d       	add	r26, r14
    2ad0:	b1 1d       	adc	r27, r1
    2ad2:	1a 16       	cp	r1, r26
    2ad4:	1b 06       	cpc	r1, r27
    2ad6:	0c f0       	brlt	.+2      	; 0x2ada <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x58>
    2ad8:	19 c1       	rjmp	.+562    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2ada:	60 34       	cpi	r22, 0x40	; 64
    2adc:	71 05       	cpc	r23, r1
    2ade:	0c f0       	brlt	.+2      	; 0x2ae2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x60>
    2ae0:	15 c1       	rjmp	.+554    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2ae2:	41 15       	cp	r20, r1
    2ae4:	51 05       	cpc	r21, r1
    2ae6:	09 f4       	brne	.+2      	; 0x2aea <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x68>
    2ae8:	11 c1       	rjmp	.+546    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2aea:	a6 2f       	mov	r26, r22
    2aec:	a7 70       	andi	r26, 0x07	; 7
    2aee:	5a 2e       	mov	r5, r26
    2af0:	db 01       	movw	r26, r22
    2af2:	77 fd       	sbrc	r23, 7
    2af4:	17 96       	adiw	r26, 0x07	; 7
    2af6:	b5 95       	asr	r27
    2af8:	a7 95       	ror	r26
    2afa:	b5 95       	asr	r27
    2afc:	a7 95       	ror	r26
    2afe:	b5 95       	asr	r27
    2b00:	a7 95       	ror	r26
    2b02:	da 2e       	mov	r13, r26
    2b04:	77 fd       	sbrc	r23, 7
    2b06:	3d c1       	rjmp	.+634    	; 0x2d82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x300>
    2b08:	60 e0       	ldi	r22, 0x00	; 0
    2b0a:	b0 e0       	ldi	r27, 0x00	; 0
    2b0c:	a0 e0       	ldi	r26, 0x00	; 0
    2b0e:	97 ff       	sbrs	r25, 7
    2b10:	05 c0       	rjmp	.+10     	; 0x2b1c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x9a>
    2b12:	aa 27       	eor	r26, r26
    2b14:	bb 27       	eor	r27, r27
    2b16:	a8 1b       	sub	r26, r24
    2b18:	b9 0b       	sbc	r27, r25
    2b1a:	6a 2f       	mov	r22, r26
    2b1c:	40 2e       	mov	r4, r16
    2b1e:	46 1a       	sub	r4, r22
    2b20:	e0 38       	cpi	r30, 0x80	; 128
    2b22:	f1 05       	cpc	r31, r1
    2b24:	0c f0       	brlt	.+2      	; 0x2b28 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    2b26:	15 c1       	rjmp	.+554    	; 0x2d52 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2d0>
    2b28:	ad 2c       	mov	r10, r13
    2b2a:	0d 2c       	mov	r0, r13
    2b2c:	00 0c       	add	r0, r0
    2b2e:	bb 08       	sbc	r11, r11
    2b30:	fd 2c       	mov	r15, r13
    2b32:	ef ef       	ldi	r30, 0xFF	; 255
    2b34:	de 16       	cp	r13, r30
    2b36:	0c f4       	brge	.+2      	; 0x2b3a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xb8>
    2b38:	15 c1       	rjmp	.+554    	; 0x2d64 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2e2>
    2b3a:	fd 01       	movw	r30, r26
    2b3c:	ba 82       	std	Y+2, r11	; 0x02
    2b3e:	a9 82       	std	Y+1, r10	; 0x01
    2b40:	10 e0       	ldi	r17, 0x00	; 0
    2b42:	61 e0       	ldi	r22, 0x01	; 1
    2b44:	7e 2d       	mov	r23, r14
    2b46:	77 70       	andi	r23, 0x07	; 7
    2b48:	09 f4       	brne	.+2      	; 0x2b4c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    2b4a:	01 c1       	rjmp	.+514    	; 0x2d4e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2cc>
    2b4c:	e6 94       	lsr	r14
    2b4e:	e6 94       	lsr	r14
    2b50:	e6 94       	lsr	r14
    2b52:	e6 0e       	add	r14, r22
    2b54:	ae 0c       	add	r10, r14
    2b56:	b1 1c       	adc	r11, r1
    2b58:	69 e0       	ldi	r22, 0x09	; 9
    2b5a:	a6 16       	cp	r10, r22
    2b5c:	b1 04       	cpc	r11, r1
    2b5e:	0c f0       	brlt	.+2      	; 0x2b62 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    2b60:	fd c0       	rjmp	.+506    	; 0x2d5c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2da>
    2b62:	6e 2d       	mov	r22, r14
    2b64:	61 1b       	sub	r22, r17
    2b66:	e9 80       	ldd	r14, Y+1	; 0x01
    2b68:	fa 80       	ldd	r15, Y+2	; 0x02
    2b6a:	f6 94       	lsr	r15
    2b6c:	fe 2c       	mov	r15, r14
    2b6e:	ee 24       	eor	r14, r14
    2b70:	f7 94       	ror	r15
    2b72:	e7 94       	ror	r14
    2b74:	e8 0e       	add	r14, r24
    2b76:	f9 1e       	adc	r15, r25
    2b78:	ea 0e       	add	r14, r26
    2b7a:	fb 1e       	adc	r15, r27
    2b7c:	65 2c       	mov	r6, r5
    2b7e:	05 2c       	mov	r0, r5
    2b80:	00 0c       	add	r0, r0
    2b82:	77 08       	sbc	r7, r7
    2b84:	73 e0       	ldi	r23, 0x03	; 3
    2b86:	5f 01       	movw	r10, r30
    2b88:	c7 16       	cp	r12, r23
    2b8a:	09 f4       	brne	.+2      	; 0x2b8e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x10c>
    2b8c:	01 c1       	rjmp	.+514    	; 0x2d90 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x30e>
    2b8e:	81 e0       	ldi	r24, 0x01	; 1
    2b90:	90 e0       	ldi	r25, 0x00	; 0
    2b92:	9d 87       	std	Y+13, r25	; 0x0d
    2b94:	8c 87       	std	Y+12, r24	; 0x0c
    2b96:	04 19       	sub	r16, r4
    2b98:	08 9f       	mul	r16, r24
    2b9a:	00 2d       	mov	r16, r0
    2b9c:	11 24       	eor	r1, r1
    2b9e:	a4 0e       	add	r10, r20
    2ba0:	b5 1e       	adc	r11, r21
    2ba2:	21 15       	cp	r18, r1
    2ba4:	31 05       	cpc	r19, r1
    2ba6:	09 f4       	brne	.+2      	; 0x2baa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>
    2ba8:	fc c0       	rjmp	.+504    	; 0x2da2 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x320>
    2baa:	2e 0f       	add	r18, r30
    2bac:	3f 1f       	adc	r19, r31
    2bae:	66 23       	and	r22, r22
    2bb0:	09 f4       	brne	.+2      	; 0x2bb4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x132>
    2bb2:	ac c0       	rjmp	.+344    	; 0x2d0c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x28a>
    2bb4:	8f ef       	ldi	r24, 0xFF	; 255
    2bb6:	90 e0       	ldi	r25, 0x00	; 0
    2bb8:	05 2c       	mov	r0, r5
    2bba:	02 c0       	rjmp	.+4      	; 0x2bc0 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13e>
    2bbc:	88 0f       	add	r24, r24
    2bbe:	99 1f       	adc	r25, r25
    2bc0:	0a 94       	dec	r0
    2bc2:	e2 f7       	brpl	.-8      	; 0x2bbc <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x13a>
    2bc4:	1c 01       	movw	r2, r24
    2bc6:	20 94       	com	r2
    2bc8:	30 94       	com	r3
    2bca:	3c 82       	std	Y+4, r3	; 0x04
    2bcc:	2b 82       	std	Y+3, r2	; 0x03
    2bce:	10 e0       	ldi	r17, 0x00	; 0
    2bd0:	80 e8       	ldi	r24, 0x80	; 128
    2bd2:	90 e0       	ldi	r25, 0x00	; 0
    2bd4:	ac 01       	movw	r20, r24
    2bd6:	44 19       	sub	r20, r4
    2bd8:	51 09       	sbc	r21, r1
    2bda:	58 87       	std	Y+8, r21	; 0x08
    2bdc:	4f 83       	std	Y+7, r20	; 0x07
    2bde:	6d 0d       	add	r22, r13
    2be0:	22 24       	eor	r2, r2
    2be2:	2a 94       	dec	r2
    2be4:	24 0c       	add	r2, r4
    2be6:	31 2c       	mov	r3, r1
    2be8:	c1 01       	movw	r24, r2
    2bea:	01 96       	adiw	r24, 0x01	; 1
    2bec:	9b 87       	std	Y+11, r25	; 0x0b
    2bee:	8a 87       	std	Y+10, r24	; 0x0a
    2bf0:	ec 85       	ldd	r30, Y+12	; 0x0c
    2bf2:	fd 85       	ldd	r31, Y+13	; 0x0d
    2bf4:	8e 9f       	mul	r24, r30
    2bf6:	a0 01       	movw	r20, r0
    2bf8:	8f 9f       	mul	r24, r31
    2bfa:	50 0d       	add	r21, r0
    2bfc:	9e 9f       	mul	r25, r30
    2bfe:	50 0d       	add	r21, r0
    2c00:	11 24       	eor	r1, r1
    2c02:	5e 83       	std	Y+6, r21	; 0x06
    2c04:	4d 83       	std	Y+5, r20	; 0x05
    2c06:	a1 01       	movw	r20, r2
    2c08:	45 5c       	subi	r20, 0xC5	; 197
    2c0a:	5e 4f       	sbci	r21, 0xFE	; 254
    2c0c:	49 86       	std	Y+9, r4	; 0x09
    2c0e:	3a 83       	std	Y+2, r19	; 0x02
    2c10:	29 83       	std	Y+1, r18	; 0x01
    2c12:	46 2e       	mov	r4, r22
    2c14:	ff 87       	std	Y+15, r31	; 0x0f
    2c16:	ee 87       	std	Y+14, r30	; 0x0e
    2c18:	3c 2d       	mov	r19, r12
    2c1a:	5d 87       	std	Y+13, r21	; 0x0d
    2c1c:	4c 87       	std	Y+12, r20	; 0x0c
    2c1e:	35 2c       	mov	r3, r5
    2c20:	5d 2c       	mov	r5, r13
    2c22:	68 01       	movw	r12, r16
    2c24:	59 85       	ldd	r21, Y+9	; 0x09
    2c26:	55 23       	and	r21, r21
    2c28:	09 f4       	brne	.+2      	; 0x2c2c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1aa>
    2c2a:	61 c0       	rjmp	.+194    	; 0x2cee <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x26c>
    2c2c:	d7 01       	movw	r26, r14
    2c2e:	a6 5c       	subi	r26, 0xC6	; 198
    2c30:	be 4f       	sbci	r27, 0xFE	; 254
    2c32:	0c 85       	ldd	r16, Y+12	; 0x0c
    2c34:	1d 85       	ldd	r17, Y+13	; 0x0d
    2c36:	0e 0d       	add	r16, r14
    2c38:	1f 1d       	adc	r17, r15
    2c3a:	69 81       	ldd	r22, Y+1	; 0x01
    2c3c:	7a 81       	ldd	r23, Y+2	; 0x02
    2c3e:	a5 01       	movw	r20, r10
    2c40:	84 2c       	mov	r8, r4
    2c42:	43 2c       	mov	r4, r3
    2c44:	33 c0       	rjmp	.+102    	; 0x2cac <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x22a>
    2c46:	3b 3f       	cpi	r19, 0xFB	; 251
    2c48:	09 f4       	brne	.+2      	; 0x2c4c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1ca>
    2c4a:	79 c0       	rjmp	.+242    	; 0x2d3e <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x2bc>
    2c4c:	fb 01       	movw	r30, r22
    2c4e:	24 91       	lpm	r18, Z
    2c50:	e2 2f       	mov	r30, r18
    2c52:	f0 e0       	ldi	r31, 0x00	; 0
    2c54:	06 2c       	mov	r0, r6
    2c56:	02 c0       	rjmp	.+4      	; 0x2c5c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1da>
    2c58:	ee 0f       	add	r30, r30
    2c5a:	ff 1f       	adc	r31, r31
    2c5c:	0a 94       	dec	r0
    2c5e:	e2 f7       	brpl	.-8      	; 0x2c58 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1d6>
    2c60:	1f 01       	movw	r2, r30
    2c62:	20 94       	com	r2
    2c64:	30 94       	com	r3
    2c66:	39 8a       	std	Y+17, r3	; 0x11
    2c68:	28 8a       	std	Y+16, r2	; 0x10
    2c6a:	57 fc       	sbrc	r5, 7
    2c6c:	05 c0       	rjmp	.+10     	; 0x2c78 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1f6>
    2c6e:	9c 90       	ld	r9, X
    2c70:	38 88       	ldd	r3, Y+16	; 0x10
    2c72:	93 20       	and	r9, r3
    2c74:	98 2a       	or	r9, r24
    2c76:	9c 92       	st	X, r9
    2c78:	44 20       	and	r4, r4
    2c7a:	71 f0       	breq	.+28     	; 0x2c98 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2c7c:	26 e0       	ldi	r18, 0x06	; 6
    2c7e:	25 15       	cp	r18, r5
    2c80:	5c f0       	brlt	.+22     	; 0x2c98 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x216>
    2c82:	1d 01       	movw	r2, r26
    2c84:	e0 e8       	ldi	r30, 0x80	; 128
    2c86:	2e 0e       	add	r2, r30
    2c88:	31 1c       	adc	r3, r1
    2c8a:	f1 01       	movw	r30, r2
    2c8c:	80 81       	ld	r24, Z
    2c8e:	f9 89       	ldd	r31, Y+17	; 0x11
    2c90:	8f 23       	and	r24, r31
    2c92:	89 2b       	or	r24, r25
    2c94:	f1 01       	movw	r30, r2
    2c96:	80 83       	st	Z, r24
    2c98:	2e 84       	ldd	r2, Y+14	; 0x0e
    2c9a:	3f 84       	ldd	r3, Y+15	; 0x0f
    2c9c:	62 0d       	add	r22, r2
    2c9e:	73 1d       	adc	r23, r3
    2ca0:	42 0d       	add	r20, r2
    2ca2:	53 1d       	adc	r21, r3
    2ca4:	11 96       	adiw	r26, 0x01	; 1
    2ca6:	0a 17       	cp	r16, r26
    2ca8:	1b 07       	cpc	r17, r27
    2caa:	89 f0       	breq	.+34     	; 0x2cce <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x24c>
    2cac:	fa 01       	movw	r30, r20
    2cae:	84 91       	lpm	r24, Z
    2cb0:	90 e0       	ldi	r25, 0x00	; 0
    2cb2:	06 2c       	mov	r0, r6
    2cb4:	02 c0       	rjmp	.+4      	; 0x2cba <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x238>
    2cb6:	88 0f       	add	r24, r24
    2cb8:	99 1f       	adc	r25, r25
    2cba:	0a 94       	dec	r0
    2cbc:	e2 f7       	brpl	.-8      	; 0x2cb6 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x234>
    2cbe:	32 30       	cpi	r19, 0x02	; 2
    2cc0:	09 f0       	breq	.+2      	; 0x2cc4 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x242>
    2cc2:	c1 cf       	rjmp	.-126    	; 0x2c46 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1c4>
    2cc4:	2b 80       	ldd	r2, Y+3	; 0x03
    2cc6:	3c 80       	ldd	r3, Y+4	; 0x04
    2cc8:	39 8a       	std	Y+17, r3	; 0x11
    2cca:	28 8a       	std	Y+16, r2	; 0x10
    2ccc:	ce cf       	rjmp	.-100    	; 0x2c6a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    2cce:	34 2c       	mov	r3, r4
    2cd0:	48 2c       	mov	r4, r8
    2cd2:	4a 85       	ldd	r20, Y+10	; 0x0a
    2cd4:	5b 85       	ldd	r21, Y+11	; 0x0b
    2cd6:	e4 0e       	add	r14, r20
    2cd8:	f5 1e       	adc	r15, r21
    2cda:	69 81       	ldd	r22, Y+1	; 0x01
    2cdc:	7a 81       	ldd	r23, Y+2	; 0x02
    2cde:	8d 81       	ldd	r24, Y+5	; 0x05
    2ce0:	9e 81       	ldd	r25, Y+6	; 0x06
    2ce2:	68 0f       	add	r22, r24
    2ce4:	79 1f       	adc	r23, r25
    2ce6:	7a 83       	std	Y+2, r23	; 0x02
    2ce8:	69 83       	std	Y+1, r22	; 0x01
    2cea:	a8 0e       	add	r10, r24
    2cec:	b9 1e       	adc	r11, r25
    2cee:	53 94       	inc	r5
    2cf0:	ac 0c       	add	r10, r12
    2cf2:	bd 1c       	adc	r11, r13
    2cf4:	49 81       	ldd	r20, Y+1	; 0x01
    2cf6:	5a 81       	ldd	r21, Y+2	; 0x02
    2cf8:	4c 0d       	add	r20, r12
    2cfa:	5d 1d       	adc	r21, r13
    2cfc:	5a 83       	std	Y+2, r21	; 0x02
    2cfe:	49 83       	std	Y+1, r20	; 0x01
    2d00:	6f 81       	ldd	r22, Y+7	; 0x07
    2d02:	78 85       	ldd	r23, Y+8	; 0x08
    2d04:	e6 0e       	add	r14, r22
    2d06:	f7 1e       	adc	r15, r23
    2d08:	54 10       	cpse	r5, r4
    2d0a:	8c cf       	rjmp	.-232    	; 0x2c24 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1a2>
    2d0c:	61 96       	adiw	r28, 0x11	; 17
    2d0e:	0f b6       	in	r0, 0x3f	; 63
    2d10:	f8 94       	cli
    2d12:	de bf       	out	0x3e, r29	; 62
    2d14:	0f be       	out	0x3f, r0	; 63
    2d16:	cd bf       	out	0x3d, r28	; 61
    2d18:	df 91       	pop	r29
    2d1a:	cf 91       	pop	r28
    2d1c:	1f 91       	pop	r17
    2d1e:	0f 91       	pop	r16
    2d20:	ff 90       	pop	r15
    2d22:	ef 90       	pop	r14
    2d24:	df 90       	pop	r13
    2d26:	cf 90       	pop	r12
    2d28:	bf 90       	pop	r11
    2d2a:	af 90       	pop	r10
    2d2c:	9f 90       	pop	r9
    2d2e:	8f 90       	pop	r8
    2d30:	7f 90       	pop	r7
    2d32:	6f 90       	pop	r6
    2d34:	5f 90       	pop	r5
    2d36:	4f 90       	pop	r4
    2d38:	3f 90       	pop	r3
    2d3a:	2f 90       	pop	r2
    2d3c:	08 95       	ret
    2d3e:	1c 01       	movw	r2, r24
    2d40:	20 94       	com	r2
    2d42:	30 94       	com	r3
    2d44:	39 8a       	std	Y+17, r3	; 0x11
    2d46:	28 8a       	std	Y+16, r2	; 0x10
    2d48:	90 e0       	ldi	r25, 0x00	; 0
    2d4a:	80 e0       	ldi	r24, 0x00	; 0
    2d4c:	8e cf       	rjmp	.-228    	; 0x2c6a <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x1e8>
    2d4e:	60 e0       	ldi	r22, 0x00	; 0
    2d50:	fd ce       	rjmp	.-518    	; 0x2b4c <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xca>
    2d52:	70 e8       	ldi	r23, 0x80	; 128
    2d54:	47 2e       	mov	r4, r23
    2d56:	48 1a       	sub	r4, r24
    2d58:	46 1a       	sub	r4, r22
    2d5a:	e6 ce       	rjmp	.-564    	; 0x2b28 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xa6>
    2d5c:	68 e0       	ldi	r22, 0x08	; 8
    2d5e:	e6 2e       	mov	r14, r22
    2d60:	ef 18       	sub	r14, r15
    2d62:	ff ce       	rjmp	.-514    	; 0x2b62 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xe0>
    2d64:	1a 2d       	mov	r17, r10
    2d66:	10 95       	com	r17
    2d68:	d1 0e       	add	r13, r17
    2d6a:	2d 2c       	mov	r2, r13
    2d6c:	0d 2c       	mov	r0, r13
    2d6e:	00 0c       	add	r0, r0
    2d70:	33 08       	sbc	r3, r3
    2d72:	3a 82       	std	Y+2, r3	; 0x02
    2d74:	29 82       	std	Y+1, r2	; 0x01
    2d76:	fd 01       	movw	r30, r26
    2d78:	01 9f       	mul	r16, r17
    2d7a:	e0 0d       	add	r30, r0
    2d7c:	f1 1d       	adc	r31, r1
    2d7e:	11 24       	eor	r1, r1
    2d80:	e0 ce       	rjmp	.-576    	; 0x2b42 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0xc0>
    2d82:	55 20       	and	r5, r5
    2d84:	09 f4       	brne	.+2      	; 0x2d88 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x306>
    2d86:	c0 ce       	rjmp	.-640    	; 0x2b08 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    2d88:	dd 24       	eor	r13, r13
    2d8a:	da 94       	dec	r13
    2d8c:	da 0e       	add	r13, r26
    2d8e:	bc ce       	rjmp	.-648    	; 0x2b08 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x86>
    2d90:	aa 0c       	add	r10, r10
    2d92:	bb 1c       	adc	r11, r11
    2d94:	f5 01       	movw	r30, r10
    2d96:	31 96       	adiw	r30, 0x01	; 1
    2d98:	82 e0       	ldi	r24, 0x02	; 2
    2d9a:	90 e0       	ldi	r25, 0x00	; 0
    2d9c:	9d 87       	std	Y+13, r25	; 0x0d
    2d9e:	8c 87       	std	Y+12, r24	; 0x0c
    2da0:	fa ce       	rjmp	.-524    	; 0x2b96 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x114>
    2da2:	9a 01       	movw	r18, r20
    2da4:	02 cf       	rjmp	.-508    	; 0x2baa <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)+0x128>

00002da6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>:
    2da6:	8f 92       	push	r8
    2da8:	9f 92       	push	r9
    2daa:	af 92       	push	r10
    2dac:	bf 92       	push	r11
    2dae:	cf 92       	push	r12
    2db0:	ef 92       	push	r14
    2db2:	0f 93       	push	r16
    2db4:	1f 93       	push	r17
    2db6:	cf 93       	push	r28
    2db8:	df 93       	push	r29
    2dba:	e8 01       	movw	r28, r16
    2dbc:	41 15       	cp	r20, r1
    2dbe:	51 05       	cpc	r21, r1
    2dc0:	09 f4       	brne	.+2      	; 0x2dc4 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x1e>
    2dc2:	3d c0       	rjmp	.+122    	; 0x2e3e <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    2dc4:	fa 01       	movw	r30, r20
    2dc6:	04 91       	lpm	r16, Z
    2dc8:	31 96       	adiw	r30, 0x01	; 1
    2dca:	e4 91       	lpm	r30, Z
    2dcc:	4e 5f       	subi	r20, 0xFE	; 254
    2dce:	5f 4f       	sbci	r21, 0xFF	; 255
    2dd0:	22 23       	and	r18, r18
    2dd2:	09 f4       	brne	.+2      	; 0x2dd6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x30>
    2dd4:	3f c0       	rjmp	.+126    	; 0x2e54 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xae>
    2dd6:	a1 e0       	ldi	r26, 0x01	; 1
    2dd8:	b0 e0       	ldi	r27, 0x00	; 0
    2dda:	3e 2f       	mov	r19, r30
    2ddc:	37 70       	andi	r19, 0x07	; 7
    2dde:	09 f4       	brne	.+2      	; 0x2de2 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2de0:	41 c0       	rjmp	.+130    	; 0x2e64 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    2de2:	ae 2e       	mov	r10, r30
    2de4:	a6 94       	lsr	r10
    2de6:	a6 94       	lsr	r10
    2de8:	a6 94       	lsr	r10
    2dea:	aa 0e       	add	r10, r26
    2dec:	bb 2e       	mov	r11, r27
    2dee:	b1 1c       	adc	r11, r1
    2df0:	0a 9d       	mul	r16, r10
    2df2:	40 01       	movw	r8, r0
    2df4:	0b 9d       	mul	r16, r11
    2df6:	90 0c       	add	r9, r0
    2df8:	11 24       	eor	r1, r1
    2dfa:	a2 2f       	mov	r26, r18
    2dfc:	b0 e0       	ldi	r27, 0x00	; 0
    2dfe:	f3 e0       	ldi	r31, 0x03	; 3
    2e00:	cf 16       	cp	r12, r31
    2e02:	99 f1       	breq	.+102    	; 0x2e6a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xc4>
    2e04:	8a 9e       	mul	r8, r26
    2e06:	90 01       	movw	r18, r0
    2e08:	8b 9e       	mul	r8, r27
    2e0a:	30 0d       	add	r19, r0
    2e0c:	9a 9e       	mul	r9, r26
    2e0e:	30 0d       	add	r19, r0
    2e10:	11 24       	eor	r1, r1
    2e12:	42 0f       	add	r20, r18
    2e14:	53 1f       	adc	r21, r19
    2e16:	20 97       	sbiw	r28, 0x00	; 0
    2e18:	c1 f1       	breq	.+112    	; 0x2e8a <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xe4>
    2e1a:	e8 9c       	mul	r14, r8
    2e1c:	90 01       	movw	r18, r0
    2e1e:	e9 9c       	mul	r14, r9
    2e20:	30 0d       	add	r19, r0
    2e22:	11 24       	eor	r1, r1
    2e24:	c2 0f       	add	r28, r18
    2e26:	d3 1f       	adc	r29, r19
    2e28:	ff ef       	ldi	r31, 0xFF	; 255
    2e2a:	cf 12       	cpse	r12, r31
    2e2c:	04 c0       	rjmp	.+8      	; 0x2e36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2e2e:	cc 24       	eor	r12, r12
    2e30:	c3 94       	inc	r12
    2e32:	20 97       	sbiw	r28, 0x00	; 0
    2e34:	69 f1       	breq	.+90     	; 0x2e90 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xea>
    2e36:	ee 2e       	mov	r14, r30
    2e38:	9e 01       	movw	r18, r28
    2e3a:	0e 94 41 15 	call	0x2a82	; 0x2a82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    2e3e:	df 91       	pop	r29
    2e40:	cf 91       	pop	r28
    2e42:	1f 91       	pop	r17
    2e44:	0f 91       	pop	r16
    2e46:	ef 90       	pop	r14
    2e48:	cf 90       	pop	r12
    2e4a:	bf 90       	pop	r11
    2e4c:	af 90       	pop	r10
    2e4e:	9f 90       	pop	r9
    2e50:	8f 90       	pop	r8
    2e52:	08 95       	ret
    2e54:	ee 20       	and	r14, r14
    2e56:	41 f3       	breq	.-48     	; 0x2e28 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x82>
    2e58:	a1 e0       	ldi	r26, 0x01	; 1
    2e5a:	b0 e0       	ldi	r27, 0x00	; 0
    2e5c:	3e 2f       	mov	r19, r30
    2e5e:	37 70       	andi	r19, 0x07	; 7
    2e60:	09 f0       	breq	.+2      	; 0x2e64 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0xbe>
    2e62:	bf cf       	rjmp	.-130    	; 0x2de2 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2e64:	b0 e0       	ldi	r27, 0x00	; 0
    2e66:	a0 e0       	ldi	r26, 0x00	; 0
    2e68:	bc cf       	rjmp	.-136    	; 0x2de2 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x3c>
    2e6a:	aa 0f       	add	r26, r26
    2e6c:	bb 1f       	adc	r27, r27
    2e6e:	a8 9d       	mul	r26, r8
    2e70:	90 01       	movw	r18, r0
    2e72:	a9 9d       	mul	r26, r9
    2e74:	30 0d       	add	r19, r0
    2e76:	b8 9d       	mul	r27, r8
    2e78:	30 0d       	add	r19, r0
    2e7a:	11 24       	eor	r1, r1
    2e7c:	42 0f       	add	r20, r18
    2e7e:	53 1f       	adc	r21, r19
    2e80:	ee 2e       	mov	r14, r30
    2e82:	9e 01       	movw	r18, r28
    2e84:	0e 94 41 15 	call	0x2a82	; 0x2a82 <SpritesB::drawBitmap(int, int, unsigned char const*, unsigned char const*, unsigned char, unsigned char, unsigned char)>
    2e88:	da cf       	rjmp	.-76     	; 0x2e3e <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x98>
    2e8a:	2f ef       	ldi	r18, 0xFF	; 255
    2e8c:	c2 12       	cpse	r12, r18
    2e8e:	d3 cf       	rjmp	.-90     	; 0x2e36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>
    2e90:	d0 e0       	ldi	r29, 0x00	; 0
    2e92:	c0 e0       	ldi	r28, 0x00	; 0
    2e94:	22 e0       	ldi	r18, 0x02	; 2
    2e96:	c2 2e       	mov	r12, r18
    2e98:	ce cf       	rjmp	.-100    	; 0x2e36 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)+0x90>

00002e9a <SpritesB::drawErase(int, int, unsigned char const*, unsigned char)>:
    2e9a:	cf 92       	push	r12
    2e9c:	ef 92       	push	r14
    2e9e:	0f 93       	push	r16
    2ea0:	1f 93       	push	r17
    2ea2:	3b ef       	ldi	r19, 0xFB	; 251
    2ea4:	c3 2e       	mov	r12, r19
    2ea6:	e1 2c       	mov	r14, r1
    2ea8:	10 e0       	ldi	r17, 0x00	; 0
    2eaa:	00 e0       	ldi	r16, 0x00	; 0
    2eac:	0e 94 d3 16 	call	0x2da6	; 0x2da6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2eb0:	1f 91       	pop	r17
    2eb2:	0f 91       	pop	r16
    2eb4:	ef 90       	pop	r14
    2eb6:	cf 90       	pop	r12
    2eb8:	08 95       	ret

00002eba <SpritesB::drawSelfMasked(int, int, unsigned char const*, unsigned char)>:
    2eba:	cf 92       	push	r12
    2ebc:	ef 92       	push	r14
    2ebe:	0f 93       	push	r16
    2ec0:	1f 93       	push	r17
    2ec2:	3a ef       	ldi	r19, 0xFA	; 250
    2ec4:	c3 2e       	mov	r12, r19
    2ec6:	e1 2c       	mov	r14, r1
    2ec8:	10 e0       	ldi	r17, 0x00	; 0
    2eca:	00 e0       	ldi	r16, 0x00	; 0
    2ecc:	0e 94 d3 16 	call	0x2da6	; 0x2da6 <SpritesB::draw(int, int, unsigned char const*, unsigned char, unsigned char const*, unsigned char, unsigned char)>
    2ed0:	1f 91       	pop	r17
    2ed2:	0f 91       	pop	r16
    2ed4:	ef 90       	pop	r14
    2ed6:	cf 90       	pop	r12
    2ed8:	08 95       	ret

00002eda <Print::write(unsigned char const*, unsigned int)>:
    2eda:	cf 92       	push	r12
    2edc:	df 92       	push	r13
    2ede:	ef 92       	push	r14
    2ee0:	ff 92       	push	r15
    2ee2:	0f 93       	push	r16
    2ee4:	1f 93       	push	r17
    2ee6:	cf 93       	push	r28
    2ee8:	df 93       	push	r29
    2eea:	41 15       	cp	r20, r1
    2eec:	51 05       	cpc	r21, r1
    2eee:	09 f1       	breq	.+66     	; 0x2f32 <Print::write(unsigned char const*, unsigned int)+0x58>
    2ef0:	6a 01       	movw	r12, r20
    2ef2:	8c 01       	movw	r16, r24
    2ef4:	7b 01       	movw	r14, r22
    2ef6:	d0 e0       	ldi	r29, 0x00	; 0
    2ef8:	c0 e0       	ldi	r28, 0x00	; 0
    2efa:	04 c0       	rjmp	.+8      	; 0x2f04 <Print::write(unsigned char const*, unsigned int)+0x2a>
    2efc:	21 96       	adiw	r28, 0x01	; 1
    2efe:	cc 16       	cp	r12, r28
    2f00:	dd 06       	cpc	r13, r29
    2f02:	69 f0       	breq	.+26     	; 0x2f1e <Print::write(unsigned char const*, unsigned int)+0x44>
    2f04:	d7 01       	movw	r26, r14
    2f06:	6d 91       	ld	r22, X+
    2f08:	7d 01       	movw	r14, r26
    2f0a:	d8 01       	movw	r26, r16
    2f0c:	ed 91       	ld	r30, X+
    2f0e:	fc 91       	ld	r31, X
    2f10:	01 90       	ld	r0, Z+
    2f12:	f0 81       	ld	r31, Z
    2f14:	e0 2d       	mov	r30, r0
    2f16:	c8 01       	movw	r24, r16
    2f18:	09 95       	icall
    2f1a:	89 2b       	or	r24, r25
    2f1c:	79 f7       	brne	.-34     	; 0x2efc <Print::write(unsigned char const*, unsigned int)+0x22>
    2f1e:	ce 01       	movw	r24, r28
    2f20:	df 91       	pop	r29
    2f22:	cf 91       	pop	r28
    2f24:	1f 91       	pop	r17
    2f26:	0f 91       	pop	r16
    2f28:	ff 90       	pop	r15
    2f2a:	ef 90       	pop	r14
    2f2c:	df 90       	pop	r13
    2f2e:	cf 90       	pop	r12
    2f30:	08 95       	ret
    2f32:	d0 e0       	ldi	r29, 0x00	; 0
    2f34:	c0 e0       	ldi	r28, 0x00	; 0
    2f36:	f3 cf       	rjmp	.-26     	; 0x2f1e <Print::write(unsigned char const*, unsigned int)+0x44>

00002f38 <Print::print(__FlashStringHelper const*)>:
    2f38:	ef 92       	push	r14
    2f3a:	ff 92       	push	r15
    2f3c:	0f 93       	push	r16
    2f3e:	1f 93       	push	r17
    2f40:	cf 93       	push	r28
    2f42:	df 93       	push	r29
    2f44:	fb 01       	movw	r30, r22
    2f46:	64 91       	lpm	r22, Z
    2f48:	66 23       	and	r22, r22
    2f4a:	f1 f0       	breq	.+60     	; 0x2f88 <Print::print(__FlashStringHelper const*)+0x50>
    2f4c:	7f 01       	movw	r14, r30
    2f4e:	8c 01       	movw	r16, r24
    2f50:	d0 e0       	ldi	r29, 0x00	; 0
    2f52:	c0 e0       	ldi	r28, 0x00	; 0
    2f54:	07 c0       	rjmp	.+14     	; 0x2f64 <Print::print(__FlashStringHelper const*)+0x2c>
    2f56:	21 96       	adiw	r28, 0x01	; 1
    2f58:	fe 01       	movw	r30, r28
    2f5a:	ee 0d       	add	r30, r14
    2f5c:	ff 1d       	adc	r31, r15
    2f5e:	64 91       	lpm	r22, Z
    2f60:	66 23       	and	r22, r22
    2f62:	51 f0       	breq	.+20     	; 0x2f78 <Print::print(__FlashStringHelper const*)+0x40>
    2f64:	d8 01       	movw	r26, r16
    2f66:	ed 91       	ld	r30, X+
    2f68:	fc 91       	ld	r31, X
    2f6a:	01 90       	ld	r0, Z+
    2f6c:	f0 81       	ld	r31, Z
    2f6e:	e0 2d       	mov	r30, r0
    2f70:	c8 01       	movw	r24, r16
    2f72:	09 95       	icall
    2f74:	89 2b       	or	r24, r25
    2f76:	79 f7       	brne	.-34     	; 0x2f56 <Print::print(__FlashStringHelper const*)+0x1e>
    2f78:	ce 01       	movw	r24, r28
    2f7a:	df 91       	pop	r29
    2f7c:	cf 91       	pop	r28
    2f7e:	1f 91       	pop	r17
    2f80:	0f 91       	pop	r16
    2f82:	ff 90       	pop	r15
    2f84:	ef 90       	pop	r14
    2f86:	08 95       	ret
    2f88:	d0 e0       	ldi	r29, 0x00	; 0
    2f8a:	c0 e0       	ldi	r28, 0x00	; 0
    2f8c:	f5 cf       	rjmp	.-22     	; 0x2f78 <Print::print(__FlashStringHelper const*)+0x40>

00002f8e <Print::printNumber(unsigned long, unsigned char)>:
    2f8e:	8f 92       	push	r8
    2f90:	9f 92       	push	r9
    2f92:	af 92       	push	r10
    2f94:	bf 92       	push	r11
    2f96:	ef 92       	push	r14
    2f98:	ff 92       	push	r15
    2f9a:	0f 93       	push	r16
    2f9c:	1f 93       	push	r17
    2f9e:	cf 93       	push	r28
    2fa0:	df 93       	push	r29
    2fa2:	cd b7       	in	r28, 0x3d	; 61
    2fa4:	de b7       	in	r29, 0x3e	; 62
    2fa6:	a1 97       	sbiw	r28, 0x21	; 33
    2fa8:	0f b6       	in	r0, 0x3f	; 63
    2faa:	f8 94       	cli
    2fac:	de bf       	out	0x3e, r29	; 62
    2fae:	0f be       	out	0x3f, r0	; 63
    2fb0:	cd bf       	out	0x3d, r28	; 61
    2fb2:	7c 01       	movw	r14, r24
    2fb4:	fa 01       	movw	r30, r20
    2fb6:	cb 01       	movw	r24, r22
    2fb8:	19 a2       	std	Y+33, r1	; 0x21
    2fba:	22 30       	cpi	r18, 0x02	; 2
    2fbc:	08 f4       	brcc	.+2      	; 0x2fc0 <Print::printNumber(unsigned long, unsigned char)+0x32>
    2fbe:	2a e0       	ldi	r18, 0x0A	; 10
    2fc0:	82 2e       	mov	r8, r18
    2fc2:	91 2c       	mov	r9, r1
    2fc4:	b1 2c       	mov	r11, r1
    2fc6:	a1 2c       	mov	r10, r1
    2fc8:	8e 01       	movw	r16, r28
    2fca:	0f 5d       	subi	r16, 0xDF	; 223
    2fcc:	1f 4f       	sbci	r17, 0xFF	; 255
    2fce:	08 c0       	rjmp	.+16     	; 0x2fe0 <Print::printNumber(unsigned long, unsigned char)+0x52>
    2fd0:	60 5d       	subi	r22, 0xD0	; 208
    2fd2:	d8 01       	movw	r26, r16
    2fd4:	6e 93       	st	-X, r22
    2fd6:	8d 01       	movw	r16, r26
    2fd8:	23 2b       	or	r18, r19
    2fda:	24 2b       	or	r18, r20
    2fdc:	25 2b       	or	r18, r21
    2fde:	89 f0       	breq	.+34     	; 0x3002 <Print::printNumber(unsigned long, unsigned char)+0x74>
    2fe0:	bf 01       	movw	r22, r30
    2fe2:	a5 01       	movw	r20, r10
    2fe4:	94 01       	movw	r18, r8
    2fe6:	0e 94 b1 19 	call	0x3362	; 0x3362 <__udivmodsi4>
    2fea:	f9 01       	movw	r30, r18
    2fec:	ca 01       	movw	r24, r20
    2fee:	6a 30       	cpi	r22, 0x0A	; 10
    2ff0:	7c f3       	brlt	.-34     	; 0x2fd0 <Print::printNumber(unsigned long, unsigned char)+0x42>
    2ff2:	69 5c       	subi	r22, 0xC9	; 201
    2ff4:	d8 01       	movw	r26, r16
    2ff6:	6e 93       	st	-X, r22
    2ff8:	8d 01       	movw	r16, r26
    2ffa:	23 2b       	or	r18, r19
    2ffc:	24 2b       	or	r18, r20
    2ffe:	25 2b       	or	r18, r21
    3000:	79 f7       	brne	.-34     	; 0x2fe0 <Print::printNumber(unsigned long, unsigned char)+0x52>
    3002:	90 e0       	ldi	r25, 0x00	; 0
    3004:	80 e0       	ldi	r24, 0x00	; 0
    3006:	10 97       	sbiw	r26, 0x00	; 0
    3008:	89 f0       	breq	.+34     	; 0x302c <Print::printNumber(unsigned long, unsigned char)+0x9e>
    300a:	fd 01       	movw	r30, r26
    300c:	01 90       	ld	r0, Z+
    300e:	00 20       	and	r0, r0
    3010:	e9 f7       	brne	.-6      	; 0x300c <Print::printNumber(unsigned long, unsigned char)+0x7e>
    3012:	31 97       	sbiw	r30, 0x01	; 1
    3014:	af 01       	movw	r20, r30
    3016:	4a 1b       	sub	r20, r26
    3018:	5b 0b       	sbc	r21, r27
    301a:	d7 01       	movw	r26, r14
    301c:	ed 91       	ld	r30, X+
    301e:	fc 91       	ld	r31, X
    3020:	02 80       	ldd	r0, Z+2	; 0x02
    3022:	f3 81       	ldd	r31, Z+3	; 0x03
    3024:	e0 2d       	mov	r30, r0
    3026:	b8 01       	movw	r22, r16
    3028:	c7 01       	movw	r24, r14
    302a:	09 95       	icall
    302c:	a1 96       	adiw	r28, 0x21	; 33
    302e:	0f b6       	in	r0, 0x3f	; 63
    3030:	f8 94       	cli
    3032:	de bf       	out	0x3e, r29	; 62
    3034:	0f be       	out	0x3f, r0	; 63
    3036:	cd bf       	out	0x3d, r28	; 61
    3038:	df 91       	pop	r29
    303a:	cf 91       	pop	r28
    303c:	1f 91       	pop	r17
    303e:	0f 91       	pop	r16
    3040:	ff 90       	pop	r15
    3042:	ef 90       	pop	r14
    3044:	bf 90       	pop	r11
    3046:	af 90       	pop	r10
    3048:	9f 90       	pop	r9
    304a:	8f 90       	pop	r8
    304c:	08 95       	ret

0000304e <Print::print(long, int)>:
    304e:	cf 92       	push	r12
    3050:	df 92       	push	r13
    3052:	ef 92       	push	r14
    3054:	ff 92       	push	r15
    3056:	0f 93       	push	r16
    3058:	1f 93       	push	r17
    305a:	cf 93       	push	r28
    305c:	df 93       	push	r29
    305e:	21 15       	cp	r18, r1
    3060:	31 05       	cpc	r19, r1
    3062:	81 f0       	breq	.+32     	; 0x3084 <Print::print(long, int)+0x36>
    3064:	2a 30       	cpi	r18, 0x0A	; 10
    3066:	31 05       	cpc	r19, r1
    3068:	19 f4       	brne	.+6      	; 0x3070 <Print::print(long, int)+0x22>
    306a:	2a e0       	ldi	r18, 0x0A	; 10
    306c:	77 fd       	sbrc	r23, 7
    306e:	1a c0       	rjmp	.+52     	; 0x30a4 <Print::print(long, int)+0x56>
    3070:	df 91       	pop	r29
    3072:	cf 91       	pop	r28
    3074:	1f 91       	pop	r17
    3076:	0f 91       	pop	r16
    3078:	ff 90       	pop	r15
    307a:	ef 90       	pop	r14
    307c:	df 90       	pop	r13
    307e:	cf 90       	pop	r12
    3080:	0c 94 c7 17 	jmp	0x2f8e	; 0x2f8e <Print::printNumber(unsigned long, unsigned char)>
    3084:	dc 01       	movw	r26, r24
    3086:	ed 91       	ld	r30, X+
    3088:	fc 91       	ld	r31, X
    308a:	01 90       	ld	r0, Z+
    308c:	f0 81       	ld	r31, Z
    308e:	e0 2d       	mov	r30, r0
    3090:	64 2f       	mov	r22, r20
    3092:	df 91       	pop	r29
    3094:	cf 91       	pop	r28
    3096:	1f 91       	pop	r17
    3098:	0f 91       	pop	r16
    309a:	ff 90       	pop	r15
    309c:	ef 90       	pop	r14
    309e:	df 90       	pop	r13
    30a0:	cf 90       	pop	r12
    30a2:	09 94       	ijmp
    30a4:	6a 01       	movw	r12, r20
    30a6:	7b 01       	movw	r14, r22
    30a8:	ec 01       	movw	r28, r24
    30aa:	e8 81       	ld	r30, Y
    30ac:	f9 81       	ldd	r31, Y+1	; 0x01
    30ae:	01 90       	ld	r0, Z+
    30b0:	f0 81       	ld	r31, Z
    30b2:	e0 2d       	mov	r30, r0
    30b4:	6d e2       	ldi	r22, 0x2D	; 45
    30b6:	09 95       	icall
    30b8:	8c 01       	movw	r16, r24
    30ba:	44 27       	eor	r20, r20
    30bc:	55 27       	eor	r21, r21
    30be:	ba 01       	movw	r22, r20
    30c0:	4c 19       	sub	r20, r12
    30c2:	5d 09       	sbc	r21, r13
    30c4:	6e 09       	sbc	r22, r14
    30c6:	7f 09       	sbc	r23, r15
    30c8:	2a e0       	ldi	r18, 0x0A	; 10
    30ca:	ce 01       	movw	r24, r28
    30cc:	0e 94 c7 17 	call	0x2f8e	; 0x2f8e <Print::printNumber(unsigned long, unsigned char)>
    30d0:	80 0f       	add	r24, r16
    30d2:	91 1f       	adc	r25, r17
    30d4:	df 91       	pop	r29
    30d6:	cf 91       	pop	r28
    30d8:	1f 91       	pop	r17
    30da:	0f 91       	pop	r16
    30dc:	ff 90       	pop	r15
    30de:	ef 90       	pop	r14
    30e0:	df 90       	pop	r13
    30e2:	cf 90       	pop	r12
    30e4:	08 95       	ret

000030e6 <Print::print(int, int)>:
    30e6:	9a 01       	movw	r18, r20
    30e8:	ab 01       	movw	r20, r22
    30ea:	77 0f       	add	r23, r23
    30ec:	66 0b       	sbc	r22, r22
    30ee:	77 0b       	sbc	r23, r23
    30f0:	0c 94 27 18 	jmp	0x304e	; 0x304e <Print::print(long, int)>

000030f4 <Print::print(unsigned long, int)>:
    30f4:	21 15       	cp	r18, r1
    30f6:	31 05       	cpc	r19, r1
    30f8:	41 f4       	brne	.+16     	; 0x310a <Print::print(unsigned long, int)+0x16>
    30fa:	dc 01       	movw	r26, r24
    30fc:	ed 91       	ld	r30, X+
    30fe:	fc 91       	ld	r31, X
    3100:	01 90       	ld	r0, Z+
    3102:	f0 81       	ld	r31, Z
    3104:	e0 2d       	mov	r30, r0
    3106:	64 2f       	mov	r22, r20
    3108:	09 94       	ijmp
    310a:	0c 94 c7 17 	jmp	0x2f8e	; 0x2f8e <Print::printNumber(unsigned long, unsigned char)>

0000310e <Print::print(unsigned char, int)>:
    310e:	9a 01       	movw	r18, r20
    3110:	46 2f       	mov	r20, r22
    3112:	50 e0       	ldi	r21, 0x00	; 0
    3114:	70 e0       	ldi	r23, 0x00	; 0
    3116:	60 e0       	ldi	r22, 0x00	; 0
    3118:	0c 94 7a 18 	jmp	0x30f4	; 0x30f4 <Print::print(unsigned long, int)>

0000311c <Print::print(unsigned int, int)>:
    311c:	9a 01       	movw	r18, r20
    311e:	ab 01       	movw	r20, r22
    3120:	70 e0       	ldi	r23, 0x00	; 0
    3122:	60 e0       	ldi	r22, 0x00	; 0
    3124:	0c 94 7a 18 	jmp	0x30f4	; 0x30f4 <Print::print(unsigned long, int)>

00003128 <__vector_23>:
    3128:	1f 92       	push	r1
    312a:	0f 92       	push	r0
    312c:	0f b6       	in	r0, 0x3f	; 63
    312e:	0f 92       	push	r0
    3130:	11 24       	eor	r1, r1
    3132:	2f 93       	push	r18
    3134:	3f 93       	push	r19
    3136:	8f 93       	push	r24
    3138:	9f 93       	push	r25
    313a:	af 93       	push	r26
    313c:	bf 93       	push	r27
    313e:	80 91 3b 05 	lds	r24, 0x053B	; 0x80053b <timer0_millis>
    3142:	90 91 3c 05 	lds	r25, 0x053C	; 0x80053c <timer0_millis+0x1>
    3146:	a0 91 3d 05 	lds	r26, 0x053D	; 0x80053d <timer0_millis+0x2>
    314a:	b0 91 3e 05 	lds	r27, 0x053E	; 0x80053e <timer0_millis+0x3>
    314e:	30 91 3a 05 	lds	r19, 0x053A	; 0x80053a <timer0_fract>
    3152:	23 e0       	ldi	r18, 0x03	; 3
    3154:	23 0f       	add	r18, r19
    3156:	2d 37       	cpi	r18, 0x7D	; 125
    3158:	68 f1       	brcs	.+90     	; 0x31b4 <__vector_23+0x8c>
    315a:	26 e8       	ldi	r18, 0x86	; 134
    315c:	23 0f       	add	r18, r19
    315e:	02 96       	adiw	r24, 0x02	; 2
    3160:	a1 1d       	adc	r26, r1
    3162:	b1 1d       	adc	r27, r1
    3164:	20 93 3a 05 	sts	0x053A, r18	; 0x80053a <timer0_fract>
    3168:	80 93 3b 05 	sts	0x053B, r24	; 0x80053b <timer0_millis>
    316c:	90 93 3c 05 	sts	0x053C, r25	; 0x80053c <timer0_millis+0x1>
    3170:	a0 93 3d 05 	sts	0x053D, r26	; 0x80053d <timer0_millis+0x2>
    3174:	b0 93 3e 05 	sts	0x053E, r27	; 0x80053e <timer0_millis+0x3>
    3178:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    317c:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    3180:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    3184:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    3188:	01 96       	adiw	r24, 0x01	; 1
    318a:	a1 1d       	adc	r26, r1
    318c:	b1 1d       	adc	r27, r1
    318e:	80 93 3f 05 	sts	0x053F, r24	; 0x80053f <timer0_overflow_count>
    3192:	90 93 40 05 	sts	0x0540, r25	; 0x800540 <timer0_overflow_count+0x1>
    3196:	a0 93 41 05 	sts	0x0541, r26	; 0x800541 <timer0_overflow_count+0x2>
    319a:	b0 93 42 05 	sts	0x0542, r27	; 0x800542 <timer0_overflow_count+0x3>
    319e:	bf 91       	pop	r27
    31a0:	af 91       	pop	r26
    31a2:	9f 91       	pop	r25
    31a4:	8f 91       	pop	r24
    31a6:	3f 91       	pop	r19
    31a8:	2f 91       	pop	r18
    31aa:	0f 90       	pop	r0
    31ac:	0f be       	out	0x3f, r0	; 63
    31ae:	0f 90       	pop	r0
    31b0:	1f 90       	pop	r1
    31b2:	18 95       	reti
    31b4:	01 96       	adiw	r24, 0x01	; 1
    31b6:	a1 1d       	adc	r26, r1
    31b8:	b1 1d       	adc	r27, r1
    31ba:	d4 cf       	rjmp	.-88     	; 0x3164 <__vector_23+0x3c>

000031bc <delay>:
    31bc:	8f 92       	push	r8
    31be:	9f 92       	push	r9
    31c0:	af 92       	push	r10
    31c2:	bf 92       	push	r11
    31c4:	cf 92       	push	r12
    31c6:	df 92       	push	r13
    31c8:	ef 92       	push	r14
    31ca:	ff 92       	push	r15
    31cc:	4b 01       	movw	r8, r22
    31ce:	5c 01       	movw	r10, r24
    31d0:	9f b7       	in	r25, 0x3f	; 63
    31d2:	f8 94       	cli
    31d4:	c0 90 3f 05 	lds	r12, 0x053F	; 0x80053f <timer0_overflow_count>
    31d8:	d0 90 40 05 	lds	r13, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    31dc:	e0 90 41 05 	lds	r14, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    31e0:	f0 90 42 05 	lds	r15, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    31e4:	86 b5       	in	r24, 0x26	; 38
    31e6:	a8 9b       	sbis	0x15, 0	; 21
    31e8:	07 c0       	rjmp	.+14     	; 0x31f8 <delay+0x3c>
    31ea:	8f 3f       	cpi	r24, 0xFF	; 255
    31ec:	29 f0       	breq	.+10     	; 0x31f8 <delay+0x3c>
    31ee:	2f ef       	ldi	r18, 0xFF	; 255
    31f0:	c2 1a       	sub	r12, r18
    31f2:	d2 0a       	sbc	r13, r18
    31f4:	e2 0a       	sbc	r14, r18
    31f6:	f2 0a       	sbc	r15, r18
    31f8:	9f bf       	out	0x3f, r25	; 63
    31fa:	fe 2c       	mov	r15, r14
    31fc:	ed 2c       	mov	r14, r13
    31fe:	dc 2c       	mov	r13, r12
    3200:	cc 24       	eor	r12, r12
    3202:	c8 0e       	add	r12, r24
    3204:	d1 1c       	adc	r13, r1
    3206:	e1 1c       	adc	r14, r1
    3208:	f1 1c       	adc	r15, r1
    320a:	cc 0c       	add	r12, r12
    320c:	dd 1c       	adc	r13, r13
    320e:	ee 1c       	adc	r14, r14
    3210:	ff 1c       	adc	r15, r15
    3212:	cc 0c       	add	r12, r12
    3214:	dd 1c       	adc	r13, r13
    3216:	ee 1c       	adc	r14, r14
    3218:	ff 1c       	adc	r15, r15
    321a:	81 14       	cp	r8, r1
    321c:	91 04       	cpc	r9, r1
    321e:	a1 04       	cpc	r10, r1
    3220:	b1 04       	cpc	r11, r1
    3222:	09 f4       	brne	.+2      	; 0x3226 <delay+0x6a>
    3224:	3e c0       	rjmp	.+124    	; 0x32a2 <delay+0xe6>
    3226:	0e 94 b0 19 	call	0x3360	; 0x3360 <yield>
    322a:	3f b7       	in	r19, 0x3f	; 63
    322c:	f8 94       	cli
    322e:	80 91 3f 05 	lds	r24, 0x053F	; 0x80053f <timer0_overflow_count>
    3232:	90 91 40 05 	lds	r25, 0x0540	; 0x800540 <timer0_overflow_count+0x1>
    3236:	a0 91 41 05 	lds	r26, 0x0541	; 0x800541 <timer0_overflow_count+0x2>
    323a:	b0 91 42 05 	lds	r27, 0x0542	; 0x800542 <timer0_overflow_count+0x3>
    323e:	26 b5       	in	r18, 0x26	; 38
    3240:	a8 9b       	sbis	0x15, 0	; 21
    3242:	05 c0       	rjmp	.+10     	; 0x324e <delay+0x92>
    3244:	2f 3f       	cpi	r18, 0xFF	; 255
    3246:	19 f0       	breq	.+6      	; 0x324e <delay+0x92>
    3248:	01 96       	adiw	r24, 0x01	; 1
    324a:	a1 1d       	adc	r26, r1
    324c:	b1 1d       	adc	r27, r1
    324e:	3f bf       	out	0x3f, r19	; 63
    3250:	ba 2f       	mov	r27, r26
    3252:	a9 2f       	mov	r26, r25
    3254:	98 2f       	mov	r25, r24
    3256:	88 27       	eor	r24, r24
    3258:	82 0f       	add	r24, r18
    325a:	91 1d       	adc	r25, r1
    325c:	a1 1d       	adc	r26, r1
    325e:	b1 1d       	adc	r27, r1
    3260:	88 0f       	add	r24, r24
    3262:	99 1f       	adc	r25, r25
    3264:	aa 1f       	adc	r26, r26
    3266:	bb 1f       	adc	r27, r27
    3268:	88 0f       	add	r24, r24
    326a:	99 1f       	adc	r25, r25
    326c:	aa 1f       	adc	r26, r26
    326e:	bb 1f       	adc	r27, r27
    3270:	8c 19       	sub	r24, r12
    3272:	9d 09       	sbc	r25, r13
    3274:	ae 09       	sbc	r26, r14
    3276:	bf 09       	sbc	r27, r15
    3278:	88 3e       	cpi	r24, 0xE8	; 232
    327a:	93 40       	sbci	r25, 0x03	; 3
    327c:	a1 05       	cpc	r26, r1
    327e:	b1 05       	cpc	r27, r1
    3280:	90 f2       	brcs	.-92     	; 0x3226 <delay+0x6a>
    3282:	81 e0       	ldi	r24, 0x01	; 1
    3284:	88 1a       	sub	r8, r24
    3286:	91 08       	sbc	r9, r1
    3288:	a1 08       	sbc	r10, r1
    328a:	b1 08       	sbc	r11, r1
    328c:	28 ee       	ldi	r18, 0xE8	; 232
    328e:	c2 0e       	add	r12, r18
    3290:	23 e0       	ldi	r18, 0x03	; 3
    3292:	d2 1e       	adc	r13, r18
    3294:	e1 1c       	adc	r14, r1
    3296:	f1 1c       	adc	r15, r1
    3298:	81 14       	cp	r8, r1
    329a:	91 04       	cpc	r9, r1
    329c:	a1 04       	cpc	r10, r1
    329e:	b1 04       	cpc	r11, r1
    32a0:	21 f6       	brne	.-120    	; 0x322a <delay+0x6e>
    32a2:	ff 90       	pop	r15
    32a4:	ef 90       	pop	r14
    32a6:	df 90       	pop	r13
    32a8:	cf 90       	pop	r12
    32aa:	bf 90       	pop	r11
    32ac:	af 90       	pop	r10
    32ae:	9f 90       	pop	r9
    32b0:	8f 90       	pop	r8
    32b2:	08 95       	ret

000032b4 <init>:
    32b4:	78 94       	sei
    32b6:	84 b5       	in	r24, 0x24	; 36
    32b8:	82 60       	ori	r24, 0x02	; 2
    32ba:	84 bd       	out	0x24, r24	; 36
    32bc:	84 b5       	in	r24, 0x24	; 36
    32be:	81 60       	ori	r24, 0x01	; 1
    32c0:	84 bd       	out	0x24, r24	; 36
    32c2:	85 b5       	in	r24, 0x25	; 37
    32c4:	82 60       	ori	r24, 0x02	; 2
    32c6:	85 bd       	out	0x25, r24	; 37
    32c8:	85 b5       	in	r24, 0x25	; 37
    32ca:	81 60       	ori	r24, 0x01	; 1
    32cc:	85 bd       	out	0x25, r24	; 37
    32ce:	ee e6       	ldi	r30, 0x6E	; 110
    32d0:	f0 e0       	ldi	r31, 0x00	; 0
    32d2:	80 81       	ld	r24, Z
    32d4:	81 60       	ori	r24, 0x01	; 1
    32d6:	80 83       	st	Z, r24
    32d8:	e1 e8       	ldi	r30, 0x81	; 129
    32da:	f0 e0       	ldi	r31, 0x00	; 0
    32dc:	10 82       	st	Z, r1
    32de:	80 81       	ld	r24, Z
    32e0:	82 60       	ori	r24, 0x02	; 2
    32e2:	80 83       	st	Z, r24
    32e4:	80 81       	ld	r24, Z
    32e6:	81 60       	ori	r24, 0x01	; 1
    32e8:	80 83       	st	Z, r24
    32ea:	e0 e8       	ldi	r30, 0x80	; 128
    32ec:	f0 e0       	ldi	r31, 0x00	; 0
    32ee:	80 81       	ld	r24, Z
    32f0:	81 60       	ori	r24, 0x01	; 1
    32f2:	80 83       	st	Z, r24
    32f4:	e1 e9       	ldi	r30, 0x91	; 145
    32f6:	f0 e0       	ldi	r31, 0x00	; 0
    32f8:	80 81       	ld	r24, Z
    32fa:	82 60       	ori	r24, 0x02	; 2
    32fc:	80 83       	st	Z, r24
    32fe:	80 81       	ld	r24, Z
    3300:	81 60       	ori	r24, 0x01	; 1
    3302:	80 83       	st	Z, r24
    3304:	e0 e9       	ldi	r30, 0x90	; 144
    3306:	f0 e0       	ldi	r31, 0x00	; 0
    3308:	80 81       	ld	r24, Z
    330a:	81 60       	ori	r24, 0x01	; 1
    330c:	80 83       	st	Z, r24
    330e:	e1 ec       	ldi	r30, 0xC1	; 193
    3310:	f0 e0       	ldi	r31, 0x00	; 0
    3312:	80 81       	ld	r24, Z
    3314:	84 60       	ori	r24, 0x04	; 4
    3316:	80 83       	st	Z, r24
    3318:	80 81       	ld	r24, Z
    331a:	82 60       	ori	r24, 0x02	; 2
    331c:	80 83       	st	Z, r24
    331e:	80 81       	ld	r24, Z
    3320:	81 60       	ori	r24, 0x01	; 1
    3322:	80 83       	st	Z, r24
    3324:	e3 ec       	ldi	r30, 0xC3	; 195
    3326:	f0 e0       	ldi	r31, 0x00	; 0
    3328:	80 81       	ld	r24, Z
    332a:	81 60       	ori	r24, 0x01	; 1
    332c:	80 83       	st	Z, r24
    332e:	e0 ec       	ldi	r30, 0xC0	; 192
    3330:	f0 e0       	ldi	r31, 0x00	; 0
    3332:	80 81       	ld	r24, Z
    3334:	82 60       	ori	r24, 0x02	; 2
    3336:	80 83       	st	Z, r24
    3338:	e2 ec       	ldi	r30, 0xC2	; 194
    333a:	f0 e0       	ldi	r31, 0x00	; 0
    333c:	80 81       	ld	r24, Z
    333e:	81 60       	ori	r24, 0x01	; 1
    3340:	80 83       	st	Z, r24
    3342:	ea e7       	ldi	r30, 0x7A	; 122
    3344:	f0 e0       	ldi	r31, 0x00	; 0
    3346:	80 81       	ld	r24, Z
    3348:	84 60       	ori	r24, 0x04	; 4
    334a:	80 83       	st	Z, r24
    334c:	80 81       	ld	r24, Z
    334e:	82 60       	ori	r24, 0x02	; 2
    3350:	80 83       	st	Z, r24
    3352:	80 81       	ld	r24, Z
    3354:	81 60       	ori	r24, 0x01	; 1
    3356:	80 83       	st	Z, r24
    3358:	80 81       	ld	r24, Z
    335a:	80 68       	ori	r24, 0x80	; 128
    335c:	80 83       	st	Z, r24
    335e:	08 95       	ret

00003360 <yield>:
    3360:	08 95       	ret

00003362 <__udivmodsi4>:
    3362:	a1 e2       	ldi	r26, 0x21	; 33
    3364:	1a 2e       	mov	r1, r26
    3366:	aa 1b       	sub	r26, r26
    3368:	bb 1b       	sub	r27, r27
    336a:	fd 01       	movw	r30, r26
    336c:	0d c0       	rjmp	.+26     	; 0x3388 <__udivmodsi4_ep>

0000336e <__udivmodsi4_loop>:
    336e:	aa 1f       	adc	r26, r26
    3370:	bb 1f       	adc	r27, r27
    3372:	ee 1f       	adc	r30, r30
    3374:	ff 1f       	adc	r31, r31
    3376:	a2 17       	cp	r26, r18
    3378:	b3 07       	cpc	r27, r19
    337a:	e4 07       	cpc	r30, r20
    337c:	f5 07       	cpc	r31, r21
    337e:	20 f0       	brcs	.+8      	; 0x3388 <__udivmodsi4_ep>
    3380:	a2 1b       	sub	r26, r18
    3382:	b3 0b       	sbc	r27, r19
    3384:	e4 0b       	sbc	r30, r20
    3386:	f5 0b       	sbc	r31, r21

00003388 <__udivmodsi4_ep>:
    3388:	66 1f       	adc	r22, r22
    338a:	77 1f       	adc	r23, r23
    338c:	88 1f       	adc	r24, r24
    338e:	99 1f       	adc	r25, r25
    3390:	1a 94       	dec	r1
    3392:	69 f7       	brne	.-38     	; 0x336e <__udivmodsi4_loop>
    3394:	60 95       	com	r22
    3396:	70 95       	com	r23
    3398:	80 95       	com	r24
    339a:	90 95       	com	r25
    339c:	9b 01       	movw	r18, r22
    339e:	ac 01       	movw	r20, r24
    33a0:	bd 01       	movw	r22, r26
    33a2:	cf 01       	movw	r24, r30
    33a4:	08 95       	ret

000033a6 <__tablejump2__>:
    33a6:	ee 0f       	add	r30, r30
    33a8:	ff 1f       	adc	r31, r31
    33aa:	05 90       	lpm	r0, Z+
    33ac:	f4 91       	lpm	r31, Z
    33ae:	e0 2d       	mov	r30, r0
    33b0:	09 94       	ijmp

000033b2 <_exit>:
    33b2:	f8 94       	cli

000033b4 <__stop_program>:
    33b4:	ff cf       	rjmp	.-2      	; 0x33b4 <__stop_program>
