; Ordinary AVM ABI wrappers for the tone commands of SYS_AUDIO, which preserves
; all registers. The play source occupies q2 and its voice r6.
.section .text,"ax",@progbits
.macro tones_api name, command
    .globl \name
    .type \name, @function
\name:
    ldi8 r7, \command
    sys 0x38
    ret
    .size \name, .-\name
    .pushsection .stack_sizes,"o",@progbits,.text
    .3byte \name
    .uleb128 0
    .popsection
    .pushsection .avm.stackcalls,"o",@progbits,.text
    .3byte \name
    .3byte 0
    .short 0
    .byte 8
    .popsection
.endm
; Legacy play uses bit 23 of the source to select SRAM.
tones_api __avm_tones_play, 17
tones_api avm_tones_stop, 18
tones_api avm_tones_volume_mode, 19
; Flash play uses all 24 bits of the source address.
tones_api __avm_tones_play_flash, 20
