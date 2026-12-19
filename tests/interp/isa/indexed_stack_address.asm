.include "include/primitive_output.inc"

.section .text,"ax",@progbits
.globl _start
.type _start, @function
_start:
    ldi16 r4, 0x0910
    setsp r4
    ldi16 r0, 0xfff0
    cmp r0, r4
    lea.sp r7, r0, 255
    lea.sp r0, r0, 0
    brult16 .Lfail
    brsge16 .Lfail
    breq16 .Lfail
    ldi16 r1, 0x09ff
    cmp r7, r1
    brne16 .Lfail
    ldi16 r1, 0x0900
    cmp r0, r1
    brne16 .Lfail
    getsp r0
    cmp r0, r4
    brne16 .Lfail

    debug_emit_char 'P'
    debug_emit_newline
    sys debug_break
.Lfail:
    debug_emit_char 'F'
    debug_emit_newline
    sys debug_break
.size _start, .-_start
