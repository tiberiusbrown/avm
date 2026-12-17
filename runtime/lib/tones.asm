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
; Internal: void __avm_tones_play(uint32_t source, uint8_t voice), where bit 23
; of the source selects SRAM.
tones_api __avm_tones_play, 17
tones_api avm_tones_stop, 18
tones_api avm_tones_volume_mode, 19
