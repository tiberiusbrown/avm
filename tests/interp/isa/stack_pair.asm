.include "include/primitive_output.inc"

.section .text,"ax",@progbits
.globl _start
.type _start, @function
_start:
    ldi16 r7, 0x0900
    setsp r7
    ldi16 r4, 0x1234
    ldi16 r5, 0xabcd
    cmp r4, r5
    stsp32 [sp+17], q2
    ldsp32 q0, [sp+17]
    bruge16 .Lfail
    breq16 .Lfail
    brslt16 .Lfail
    cmp r0, r4
    brne16 .Lfail
    cmp r1, r5
    brne16 .Lfail
    ldsp16 r2, [sp+17]
    cmp r2, r4
    brne16 .Lfail
    ldsp16 r3, [sp+19]
    cmp r3, r5
    brne16 .Lfail
    stsp32 [sp+252], q1
    ldsp32 q3, [sp+252]
    cmp r6, r4
    brne16 .Lfail
    cmp r7, r5
    brne16 .Lfail
    getsp r6
    ldi16 r7, 0x0900
    cmp r6, r7
    brne16 .Lfail

    debug_emit_char 'P'
    debug_emit_newline
    sys debug_break
.Lfail:
    debug_emit_char 'F'
    debug_emit_newline
    sys debug_break
.size _start, .-_start
