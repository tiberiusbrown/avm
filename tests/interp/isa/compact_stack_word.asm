.include "include/primitive_output.inc"

.section .text,"ax",@progbits

.macro check_stack_word reg, offset, value
    ldi16 \reg, \value
    cmp r0, r1              ; C=1, Z=0, S=1
.Lstore_begin_\@:
    stsp16 [sp+\offset], \reg
.Lstore_end_\@:
    .if (.Lstore_end_\@ - .Lstore_begin_\@) != 1
        .error "compact STSP16 must occupy one byte"
    .endif
    bruge16 .Lfail
    breq16 .Lfail
    brsge16 .Lfail

    ldi16 \reg, 0
    cmp r0, r0              ; C=0, Z=1, S=0
.Lload_begin_\@:
    ldsp16 \reg, [sp+\offset]
.Lload_end_\@:
    .if (.Lload_end_\@ - .Lload_begin_\@) != 1
        .error "compact LDSP16 must occupy one byte"
    .endif
    brult16 .Lfail
    brne16 .Lfail
    brslt16 .Lfail

    ldi16 r2, \value
    cmp \reg, r2
    brne16 .Lfail
.endm

.globl _start
.type _start, @function
_start:
    ldi16 r4, 0x0980
    setsp r4
    ldi16 r0, 1
    ldi16 r1, 2

    check_stack_word r4, 0, 0x1234
    check_stack_word r4, 2, 0x4567
    check_stack_word r5, 0, 0x2345
    check_stack_word r5, 2, 0x5678
    check_stack_word r6, 0, 0x3456
    check_stack_word r6, 2, 0x6789
    check_stack_word r7, 0, 0x89ab
    check_stack_word r7, 2, 0xcdef

    debug_emit_char 'P'
    debug_emit_newline
    sys debug_break

.Lfail:
    debug_emit_char 'F'
    debug_emit_newline
    sys debug_break

.size _start, .-_start
