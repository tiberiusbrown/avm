
eh_unwind_resume.o:	file format elf32-avm

SYMBOL TABLE:
00000000 g     F .text	00000004 _Unwind_Resume
00000000         *UND*	00000000 __avm_eh_resume

Disassembly of section .text:

<_Unwind_Resume>:
 e2 00 00 00           jmpf	_Unwind_Resume
		R_AVM_ALIGN	*ABS*+0x182
		R_AVM_RELAX	*ABS*
		R_AVM_FAR24	__avm_eh_resume
