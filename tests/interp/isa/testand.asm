.include "include/primitive_output.inc"

.section .text,"ax",@progbits
.globl _start
.type _start, @function
_start:
    ldi16 r0, 0x8080
    ldi16 r4, 0xff00
    cmp r0, r4
    testand8 r4, r0
    brne16 .Lfail
    brult16 .Lfail
    brslt16 .Lfail
    testand16 r0, r4
    breq16 .Lfail
    brult16 .Lfail
    brsge16 .Lfail
    ldi16 r1, 0x8080
    cmp r0, r1
    brne16 .Lfail
    ldi16 r1, 0xff00
    cmp r4, r1
    brne16 .Lfail
    testand8 r0, r0
    brsge16 .Lfail
    testand16 r4, r4
    brsge16 .Lfail

    debug_emit_char 'P'
    debug_emit_newline
    sys debug_break
.Lfail:
    debug_emit_char 'F'
    debug_emit_newline
    sys debug_break
.size _start, .-_start
