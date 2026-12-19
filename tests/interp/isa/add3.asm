.include "include/primitive_output.inc"

.section .text,"ax",@progbits
.globl _start
.type _start, @function
_start:
    ldi16 r0, 0xfffe
    ldi16 r3, 0x0003
    cmp r3, r0
    add3 r4, r0, r3
    add3 r7, r3, r3
    bruge16 .Lfail
    brslt16 .Lfail
    breq16 .Lfail
    ldi16 r5, 1
    cmp r4, r5
    brne16 .Lfail
    ldi16 r5, 6
    cmp r7, r5
    brne16 .Lfail
    ldi16 r5, 0xfffe
    cmp r0, r5
    brne16 .Lfail
    ldi16 r5, 3
    cmp r3, r5
    brne16 .Lfail

    debug_emit_char 'P'
    debug_emit_newline
    sys debug_break
.Lfail:
    debug_emit_char 'F'
    debug_emit_newline
    sys debug_break
.size _start, .-_start
