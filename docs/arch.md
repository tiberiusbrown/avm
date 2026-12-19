# Arduboy Virtual Machine Interface Specification

**Status:** Execution contract version 2; image layout version 1
**Intended consumers:** LLVM backend, Clang target, assembler, disassembler, linker, image writer, debugger, validator, runtime library, system libraries, and conforming VM implementations

---

## 1. Scope and authority

The Arduboy Virtual Machine, abbreviated **AVM**, is a bytecode architecture with:

- Eight 16-bit general-purpose registers.
- A flat 24-bit program counter and read-only program address space.
- A 16-bit data address space.
- A downward-growing VM stack.
- A three-bit architectural condition state.
- A defined calling convention, system ABI, object-file model, and linked-image format.

This document is the normative version 2 interface specification. It defines:

- Architectural state.
- Scalar, pointer, and aggregate representation.
- Every instruction encoding and operand-byte format.
- Instruction semantics and condition-state behavior.
- Calling convention.
- System-service ABI.
- LLVM and Clang target contracts.
- ELF relocations and linker responsibilities.
- Flat-image layout, startup state, diagnostics, and versioning.

Implementation details and performance estimates are outside this specification.

---

## 2. Terminology and notation

The words **MUST**, **MUST NOT**, **SHOULD**, and **MAY** describe architectural requirements and recommendations.

```text
rN        One of the eight 16-bit registers r0-r7
low8(rN)  Bits 7:0 of rN
high8(rN) Bits 15:8 of rN
qN        Aligned 32-bit pair q0-q3
PC        Flat 24-bit logical program counter
SP        16-bit VM stack pointer
CC        Architectural condition state
```

Multi-byte quantities are little-endian unless stated otherwise.

Arithmetic on 8-, 16-, 24-, and 32-bit values is modulo the corresponding power of two unless the instruction explicitly performs signed extension, comparison, or arithmetic right shift.

---

# Part I — Architectural State

## 3. General-purpose registers

AVM has eight 16-bit registers:

```text
r0  r1  r2  r3  r4  r5  r6  r7
```

Each register may hold:

- A 16-bit integer.
- A 16-bit data pointer.
- A byte value in bits `7:0`.
- One word of a larger integer.
- Part of the register container for a program or function pointer.

There is no separate architectural byte-register file.

## 4. Upper registers

Registers `r4-r7` are called the **upper registers**. They are ordinary
16-bit architectural registers with no separate aliases or semantics. Several
instruction encodings are restricted to this subset, and the assembler selects
those encodings automatically when the operands are in `r4-r7`.

## 5. Aligned 32-bit register pairs

The aligned pair aliases are:

```text
q0 = r0:r1
q1 = r2:r3
q2 = r4:r5
q3 = r6:r7
```

For each `qN`:

```text
first register   = bits 15:0
second register  = bits 31:16
```

The pair aliases do not add storage.

## 6. Program counter

`PC` is a flat 24-bit logical address:

```text
PC[23:0]
```

At instruction execution, `PC` identifies the first byte of the current instruction.

Unless an instruction transfers control, execution continues at:

```text
nextPC = PC + encoded_instruction_length
```

Relative displacements are measured from `nextPC`.


## 7. Stack pointer

`SP` is a 16-bit data-space pointer.

The initial value is:

```text
SP = 0x0A00
```

The conventional VM stack range is:

```text
0x0900-0x09FF
```

The stack grows downward. There is no red zone.

## 8. Architectural condition state

`CC` contains three architecturally visible bits:

| Bit | Name | Meaning after compare/test |
|---:|---|---|
| 0 | `C` | Unsigned left operand is less than unsigned right operand |
| 1 | `Z` | Operands are equal, or tested value is zero |
| 4 | `S` | Signed left operand is less than signed right operand |

Only these instruction families replace `CC`:

```text
CMP
CMPI.S8
CMP32
TST8
TST16
```

All other instructions preserve `CC`.

Nonarchitectural bits in the storage used for `CC` are unspecified and MUST NOT be observed by guest code.

---

# Part II — Memory, Pointers, and Data Representation

## 9. Data address space

Address space zero is a 16-bit byte-addressed data space:

```text
0x0000-0xFFFF
```

A data pointer is the raw 16-bit address. No bias or translation is applied by the ISA.

The conventional runtime layout is:

| Address | Size | Conventional purpose |
|---|---:|---|
| `0x0000-0x00FF` | 256 bytes | Platform-mapped low data space |
| `0x0100-0x04FF` | 1,024 bytes | Static global storage |
| `0x0500-0x08FF` | 1,024 bytes | Display framebuffer |
| `0x0900-0x09FF` | 256 bytes | VM stack |
| `0x0A00-0x0AFF` | 256 bytes | Runtime-reserved data |
| `0x0B00-0xFFFF` | 62,720 bytes | Read-only AS0 flash window for immutable objects (section 9.1); otherwise platform-defined |

The null data pointer is `0x0000`.

### 9.1. AS0 flash window

The AVM interpreter treats a read whose 16-bit AS0 address lies in `0x0B00-0xFFFF` as a read of the external W25Q128 image at the fixed image-relative offset `address - 0x0600`, which covers image offsets `0x0500-0xF9FF`. The current image-page base is applied as for all program-space reads. The window is read-only, and it does not change the ISA encoding, the pointer width, or the program address space. Stores to the window, and guest objects that cross `0x0AFF/0x0B00`, are outside this behaviour.

The compiler, linker, and image packer place immutable AS0 objects in the window automatically:

- An AS0 global variable is placed in the window when LLVM marks it constant (`GlobalVariable::isConstant`), has an initializer, is not thread-local or externally initialized, has no explicit section, and is a definition that contributes storage. Clang clears that property for objects that need runtime initialization and for objects with writable `mutable` subobjects, so those stay in `.data`. Whole-program vtable blobs that carry type metadata also stay in `.data`, because dispatch reads them with program-space loads.
- A string literal is placed in the window unless the translation unit keeps it writable, as `-fwritable-strings` does.
- Writable globals, writable pointers that refer to window objects, and AS1 objects do not move.
- With `-frtti`, each RTTI descriptor and type name is a program-space object in the `.avm.rtti` section, which the linker places directly after the flash image bytes. Section [60.1](#601-flash-resident-rtti) describes their AS0 aliases. The RTTI bytes share the window capacity with `.flash`.
- Each object keeps its own `.flash.<symbol>` input section under `-fdata-sections`, so unused objects are garbage collected. Merged literals keep their merge sections, COMDAT groups keep their group semantics, and weak definitions keep their normal resolution.

A window object has an ELF VMA in `0x0B00-0xFFFF` and stores its bytes at image offset `VMA - 0x0600`. A pointer to a window object is an ordinary 16-bit AS0 address, so `R_AVM_DATA16` produces it with no run-time adjustment. The retained window contents, including alignment padding, merged literals, and the `.avm.rtti` bytes, may not exceed `0xF500` (62,720) bytes. The linker measures this size after garbage collection, COMDAT selection, literal merging, and layout, so an unreferenced oversized object does not count. An overflow fails the link:

```text
ld.lld: error: AVM flash window overflow:
62721 bytes required, 62720 bytes available
(AS0 addresses 0x0B00-0xFFFF)
```

The window section begins on a 256-byte boundary, so an input alignment above 256 bytes is rejected. A `.flash` section that is writable, executable, or not `SHT_PROGBITS` is also rejected. A custom `SECTIONS` layout must place `.flash` at `0x0B00`, and the same checks apply to it. An `.avm.rtti` section must begin at or after the end of `.flash` in the image, and its last program address must be `0xF9FF` or below.

A window load is much slower than the RAM load of the same encoding. The 2026-11-03 cycle report measures window loads at 232 to 329 cycles, against 20 to 84 cycles for the RAM forms ([bench/README.md](../bench/README.md)). The compiler's cost model charges a load from a window object at those measured costs, so an optimization that creates a table weighs the lookup against the work it replaces.

The interpreter implements scalar loads, `memcpy`, `memmove`, `strlen`, `strncpy`, `strncat`, every `memcmp`, `strcmp`, `memcmp_P`, and `strcmp_P` combination of AS0 and AS1 operands, window-backed format strings for `vsnprintf`, `vsnprintf_P`, `draw_textfv`, `draw_textfv_P`, and `debug_printfv`, window `%s` arguments, and window raw text for `draw_text`. A comparison with any window operand returns `-1`, `0`, or `+1`. Stores to the window and `%n` destinations in the window are outside this behaviour. See [isa_interpreter_implementation.md](isa_interpreter_implementation.md) for the implementation contract and cycle costs.

Access to unsupported, reserved, or platform-defined addresses has target-defined behavior and may be rejected by a validating implementation.

## 10. Static storage and framebuffer

Writable static storage occupies:

```text
0x0100-0x04FF
```

All static storage has explicit initializer bytes in the image. AVM has no runtime
`.bss` region and no allocated `SHT_NOBITS` static-storage section. Immutable AS0
objects and string literals are not static storage; they occupy the flash window
described in section 9.1.

Layout:

```text
0x0100                       start of .data
0x0100 + dataSize            first byte after static storage
```

`dataSize` is the byte size of `.data` and must be between 0 and 1024.
Zero-initialized globals contribute explicit zero initializer bytes.

The framebuffer occupies:

```text
0x0500-0x08FF
```

The conventional pixel mapping is:

```text
address = 0x0500 + x + 128 * (y >> 3)
bit     = y & 7
```

## 11. Program address space

Address space one is a 24-bit byte-addressed, read-only program space:

```text
0x000000-0xFFFFFF
```

The first 256 bytes are reserved for the linked-image header:

```text
0x000000-0x0000FF  image header
0x000100-...       linked payload
```

The null program pointer is `0x000000`.

Program-space stores do not exist.

## 12. Program and function pointers

### 12.1. Memory representation

Program and function pointers are packed little-endian 24-bit values:

```text
byte 0 = bits 7:0
byte 1 = bits 15:8
byte 2 = bits 23:16
```

```text
sizeof(program pointer)  = 3
sizeof(function pointer) = 3
alignment                = 1
```

### 12.2. Register representation

A program or function pointer in registers occupies one `qN` container:

```text
low register                  = logical pointer bits 15:0
low byte of high register     = logical pointer bits 23:16
high byte of high register    = register-container padding
```

The logical pointer value is always:

```text
pointerAddress = qN[23:0]
```

Bits `qN[31:24]` are not part of the program- or function-pointer value.
Those register-container padding bits are unspecified and may contain any
value.

A **normalized program pointer** satisfies:

```text
qN[31:24] = 0
```

Every architectural instruction and system service that consumes a program or
function pointer uses only bits `23:0` and ignores bits `31:24`. No instruction
or system service requires a normalized register input. This rule includes all
program-space loads, indirect jump and call targets, and every program-space
pointer accepted by `SYS`.

Program pointers passed through a variadic argument area use the packed
three-byte memory representation from Section 12.1. They have no register-
container padding byte. In particular, the `%S` and `%P` conversions defined
in Section 49.27 each consume exactly three consecutive variadic bytes.

Ordinary function-call ABI boundaries retain normalized register
representation:

- A program- or function-pointer argument passed in a `qN` register is
  normalized when control enters the callee.
- A program- or function-pointer return value is normalized.
- Packed three-byte memory representation contains only the logical 24 bits and
  has no padding byte.

Temporary register values need not be normalized when all consumers interpret
them as program or function pointers.

### 12.3. Pointer arithmetic and observation

Program-pointer arithmetic is unsigned arithmetic modulo `2^24`:

```text
resultAddress = low24(pointerAddress + offset)
```

The padding bits of a register result are unspecified unless the operation
explicitly produces a normalized pointer. A full 32-bit addition may therefore
implement temporary program-pointer arithmetic without subsequently clearing
bits `31:24`, provided every use consumes the result as a program pointer.

Program-pointer equality and ordering compare only the logical 24-bit values.
An implementation using a full 32-bit comparison must normalize the operands
first or otherwise exclude the padding bits.

Conversion of a program pointer to an integer wider than 24 bits zero-extends
the logical 24-bit value. Conversion from an integer to a program pointer uses
the low 24 bits; register-container padding is unspecified until normalization
is required.

Data and program pointers belong to disjoint address spaces. Clang diagnoses
conversions between the two, including casts between a function pointer and
a data pointer. Null pointer constants remain valid for either space. Explicit integer conversion is target-defined
subject to the logical-width rules above.


## 13. Program-space layout constraints

The program address space is flat across the full range:

```text
0x000000-0xFFFFFF
```

The linker MAY place functions, basic blocks, jump tables, constants, and other program-resident objects anywhere in that range, subject only to:

1. No instruction may extend past `0xFFFFFF`.
2. Every control-flow target must identify the first byte of a valid instruction.
3. Every direct or indirect target must satisfy any alignment requirement of the selected instruction form.
4. Every program-resident object must fit entirely within the 24-bit address space.
5. Relative control transfers must fit their encoded displacement range.
6. Absolute and indirect control transfers may cross any `0xXXXXXX` address boundary.

Functions, basic blocks, fallthrough paths, and program data may freely cross 64 KiB boundaries.

C and C++ array, struct, and union types may exceed 64 KiB for objects in
24-bit program memory. Their bounds and layouts are preserved without widening
stored program pointers. Objects in ordinary 16-bit data memory must still fit
within 65,535 bytes; the linker enforces the smaller physical RAM budgets.
`size_t` and `ptrdiff_t` remain 16 bits, so whole-object sizes and pointer
differences beyond their range must not be represented using those types.
Clang diagnoses a constant `sizeof` result greater than 65,535 before it
can wrap. An outer cast to a wider integer cannot change the type of
`sizeof` itself.

## 14. Endianness and alignment

AVM is little-endian.

All scalar ABI alignments are one byte.

Unaligned 16-, 24-, 32-, and 64-bit memory objects are permitted.

The stack pointer has one-byte alignment. For an automatic object with
explicit alignment `A`, the compiler reserves up to `A - 1` additional bytes
and rounds the object's address up within the reservation. The fixed frame
size includes this padding. No extra alignment is assumed for the frame base
or required of the caller.

## 15. C and C++ data model

| Type | Size |
|---|---:|
| `bool` | 1 byte |
| `char` | 1 byte |
| `short` | 2 bytes |
| `int` | 2 bytes |
| `long` | 4 bytes |
| `long long` | 8 bytes |
| `float` | 4 bytes |
| `double` | 4 bytes |
| `long double` | 4 bytes |
| Data pointer | 2 bytes |
| Program pointer | 3 bytes |
| Function pointer | 3 bytes |
| `size_t` | 2 bytes |
| `ptrdiff_t` | 2 bytes |
| `wchar_t` | 1 byte |

Bit-precise integer types `_BitInt(N)` and `unsigned _BitInt(N)` are supported for 1 ≤ N ≤ 64, and `BITINT_MAXWIDTH` is 64. Each occupies ⌈N/8⌉ bytes with one-byte alignment. Arguments and return values use the classes of Section 41.1 for the integer of N bits: one unit for N ≤ 16, two units for N ≤ 32, and four units otherwise. Wider bit-precise types are rejected. Their operations match the integer type of the same width, modulo 2^N for unsigned types.

`wchar_t` has an unsigned 8-bit representation. In C its underlying type is `unsigned char`; in C++ it remains a distinct built-in type. The compiler's `wint_t` underlying type is signed 16-bit `int`, permitting all `wchar_t` values and a separate negative `WEOF` sentinel. The supported execution locale is `"C"`; no Unicode or wide-character glyph rendering is specified.

Plain `char` is signed by default.

`bool` is represented canonically as zero or one.

Source-level `_Float16` is not supported by the AVM C or C++ target.
Clang MUST diagnose its use rather than assigning it an ABI. LLVM IR may still
contain `f16` values for data-layout and IR-compatibility purposes; such values
are not a source-language ABI type and require expansion or promotion before
machine instruction selection.

## 16. Byte and larger values in registers

A byte value occupies `low8(rN)`.

The instruction definition determines the high byte:

- `LD8U`, `LDM8U`, `LDSP8U`, `LDP8U`, `LDI8`, `ZEXT8`, `MUL8`, `BOOL`, and `CSET` clear it.
- `LDSP8S`, `LDP8S`, and `SEXT8` sign-extend it.
- Byte stores use only `low8(rN)`.
- `SWAP8` modifies only `low8(rN)` and preserves `high8(rN)`.

A 32-bit integer occupies one `qN`.

A 64-bit integer occupies four 16-bit registers or is lowered through runtime helpers.


## 16.1. Allocation model

The architecture reserves no separate heap region. The standard runtime provides
`malloc`, `calloc`, `realloc`, and `free` using unused static RAM immediately
after the final `.data` storage, up to the exclusive boundary
`0x0500`. The default linker defines the storage-free, hidden absolute symbol
`__avm_heap_start` at `0x0100 + dataSize`, including any termination reservations
and the allocator's own state. Custom linker scripts must supply this boundary.

The allocator uses a two-byte high-water mark and a two-byte little-endian
implicit block header (allocation flag and total size). It uses first-fit
allocation without alignment padding, immediately coalesces adjacent free blocks,
and reclaims free heap-tail space. `realloc` shrinks or grows in place when
possible, otherwise copying to a new allocation; failure preserves the original.
`calloc` checks multiplication overflow and zeros the requested bytes.
`malloc(0)` returns NULL; `realloc(ptr, 0)` frees a non-NULL allocation and returns
NULL. Allocation failures do not change `errno`. `aligned_alloc` accepts only
alignment 1, the fundamental alignment of every AVM type; it returns NULL for any
other alignment. `free_sized` and `free_aligned_sized` free the block and ignore
their size and alignment arguments.

Allocator code and state are linked only when allocation functionality is used;
there is no reserved heap array or storage overhead otherwise. The allocator is
non-reentrant and must not be called from an interrupt handler that can interrupt
an allocation operation. All types retain their one-byte ABI alignment.
Ordinary C++ `new` and `delete` remain unsupported; placement `new` is permitted.

C99 variable-length arrays and variable-sized `alloca` use the stack as described in Section 47.5. They do not require a heap or global allocation state.

A program may implement a fixed-capacity allocator within its own global or stack storage, but that allocator has no architectural status.
---

# Part III — ISA Encoding

## 17. General encoding rules

Instruction bytes are stored in increasing program-address order.

Immediate and address operands are little-endian:

```text
imm16 / addr16 / rel16:
    low byte, then high byte

target24:
    low byte, middle byte, high byte
```

Reserved primary opcodes, out-of-range secondary bytes, malformed operand specifiers, and prohibited operand aliases are invalid instructions.

Except for the five condition-producing families listed in Section 8, every instruction preserves `CC`.

## 18. Register-field conventions

### 18.1. Upper-register matrix byte

For primary opcodes `00-AF`:

```text
bits 3:2  destination, address, or left upper-register code
bits 1:0  source, address, or right upper-register code
```

Register code `0-3` selects architectural registers `r4-r7`.

For encoding formulas, `U(rN) = N - 4` for an upper register `rN` in `r4-r7`.

### 18.2. Full-register pair index `PAIR48`

Several dense pages omit forms where both operands are upper registers because those have one-byte encodings.

For destination/left register `d` and source/right register `s`:

```text
if d in r0-r3:
    PAIR48(d,s) = 8*d + s                    ; 00-1F

else if d in r4-r7 and s in r0-r3:
    PAIR48(d,s) = 0x20 + 4*(d-4) + s        ; 20-2F

else:
    use the one-byte upper-register form
```

### 18.3. Upper-register-pointer ordinary-memory index

For pointer `rA` in `r4-r7` and data register `rN` in `r0-r3`:

```text
MEM16(rA,rN) = 4*U(rA) + N
```

### 18.4. Upper-register-pointer postincrement-memory index

For pointer `rA` in `r4-r7` and any data register `rN`, where `N=0-7`:

```text
MEM32(rA,rN) = 8*U(rA) + N
```

### 18.5. Stack-offset upper-register index

For unsigned four-bit stack displacement `u4` and `rN` in `r4-r7`:

```text
STACK64(u4,rN) = 4*u4 + U(rN)
```

### 18.6. Program-load operand byte `PSPEC`

Program-space scalar loads use:

```text
bits 7:4  destination register code = 2*rD
bits 3:0  address-pair code         = 4*qA
```

Program-space pair loads use:

```text
bits 7:4  destination-pair code = 4*qD
bits 3:0  address-pair code     = 4*qA
```

Thus:

```text
rN code = 2*N   -> 0,2,4,6,8,10,12,14
qN code = 4*N   -> 0,4,8,12
```

Any other `PSPEC` value is invalid.

### 18.7. Cold 32-bit operand byte `RRSPEC32`

```text
bits 7:4  high operand code
bits 3:0  low operand code
```

Codes:

```text
rN = 2*N
qN = 4*N
```

Interpretation:

```text
CMP32: high=qL, low=qR
LD32:  high=qD, low=rA
ST32:  high=qS, low=rA
```

Malformed alignment codes are invalid.

### 18.8. Cold general-memory operand byte

```text
dddWaaaP
```

| Field | Meaning |
|---|---|
| `ddd` bits `7:5` | Data register `rD` or `rS` |
| `W` bit `4` | `0` byte, `1` word |
| `aaa` bits `3:1` | Pointer register `rA` |
| `P` bit `0` | `0` ordinary, `1` postincrement |

Every bit pattern selects valid registers and modifiers.

### 18.8.1. Biased-displacement general-memory operand bytes

Primary opcodes `ED` and `EE` are followed by a register/width specifier and a
biased unsigned offset byte:

```text
ED dddWaaa0 off8    load
EE dddWaaa0 off8    store
```

| Field | Meaning |
|---|---|
| `ddd` bits `7:5` | Data register `rD` or `rS` |
| `W` bit `4` | `0` byte, `1` word |
| `aaa` bits `3:1` | Pointer register `rA` |
| bit `0` | Zero for a memory transfer. One selects LEA.SP only for ED with W=0 |
| `off8` | Biased displacement byte |

The architectural displacement is:

```text
displacement = unsigned8(off8) - 32
```

Therefore the representable displacement range is `-32..+223`, and zero
displacement is encoded as `off8 = 0x20`.

### 18.9. Division/remainder operand byte

The `EC` instruction family uses:

```text
oo ddd sss
```

| Field | Meaning |
|---|---|
| `oo` bits `7:6` | Operation selector |
| `ddd` bits `5:3` | Destination and dividend register `rD` |
| `sss` bits `2:0` | Preserved source and divisor register `rS` |

Every bit pattern is valid. The complete original values of both operands are
used. `rD == rS` is legal.

### 18.10. `MOV32` pair index `QPAIR12`

The `F2` page omits the four `MOV32` combinations where both operands are
`q2` or `q3`, because those expand to two one-byte upper-register `MOV`
instructions.

```text
if qD < 2:
    QPAIR12(qD,qS) = 4*qD + qS
else if qS < 2:
    QPAIR12(qD,qS) = 8 + 2*(qD - 2) + qS
else:
    use two upper-register MOV instructions
```

### 18.11. Floating-point operands

The FF page has no register-specifier bytes. All operands are fixed except
FNEG/FABS, whose q-register is encoded in the secondary. Only FPOLY has
trailing count/coefficient data. See Section 35.1.

---

# Part IV — Complete Opcode Map

## 19. Primary opcode map

| Primary | Encoding / instruction | Length | `CC` |
|---:|---|---:|---|
| `00-0F` | `MOV rD,rS` | 1 | Preserve |
| `10-1F` | `ADD rD,rS` | 1 | Preserve |
| `20-2F` | `SUB rD,rS` | 1 | Preserve |
| `30-3F` | `CMP rL,rR` | 1 | Replace |
| `40-4F` | `LD8U rD,[rA]` | 1 | Preserve |
| `50-5F` | `ST8 [rA],rS` | 1 | Preserve |
| `60-6F` | `LD16 rD,[rA]` | 1 | Preserve |
| `70-7F` | `ST16 [rA],rS` | 1 | Preserve |
| `80-8F` | `AND rD,rS` | 1 | Preserve |
| `90-9F` | `OR rD,rS` | 1 | Preserve |
| `A0-AF` | `XOR rD,rS` | 1 | Preserve |
| `B0-B7` | `PUSH16 rN` | 1 | Preserve |
| `B8-BF` | `POP16 rN` | 1 | Preserve |
| `C0-C3` | `LDI8 rD,imm8` | 2 | Preserve |
| `C4-C7` | `LDI16 rD,imm16` | 3 | Preserve |
| `C8-CB` | `ADDI.S8 rD,simm8` | 2 | Preserve |
| `CC-CF` | `CMPI.S8 rL,simm8` | 2 | Replace |
| `D0` | `BREQ8 rel8` | 2 | Preserve |
| `D1` | `BRNE8 rel8` | 2 | Preserve |
| `D2` | `BRULT8 rel8` | 2 | Preserve |
| `D3` | `BRSLT8 rel8` | 2 | Preserve |
| `D4` | `JMP8 rel8` | 2 | Preserve |
| `D5` | `CALL8 rel8` | 2 | Preserve |
| `D6` | `ADJSP simm8` | 2 | Preserve |
| `D7` | `SYS service8` | 2 | Service-defined; default preserve |
| `D8` | `BRUGE8 rel8` | 2 | Preserve |
| `D9` | `BRSGE8 rel8` | 2 | Preserve |
| `DA` | `BREQ16 rel16` | 3 | Preserve |
| `DB` | `BRNE16 rel16` | 3 | Preserve |
| `DC` | `BRULT16 rel16` | 3 | Preserve |
| `DD` | `BRUGE16 rel16` | 3 | Preserve |
| `DE` | `BRSLT16 rel16` | 3 | Preserve |
| `DF` | `BRSGE16 rel16` | 3 | Preserve |
| `E0` | `JMP16 rel16` | 3 | Preserve |
| `E1` | `CALL16 rel16` | 3 | Preserve |
| `E2` | `JMPF target24` | 4 | Preserve |
| `E3` | `CALLF target24` | 4 | Preserve |
| `E4-E7` | `JMPP qN` | 1 | Preserve |
| `E8-EB` | `CALLP qN` | 1 | Preserve |
| `EC` | `UDIV16` / `UREM16` / `SDIV16` / `SREM16` | 2 | Preserve |
| `ED` | `LD8U` / `LD16 rD,[rA+disp]` or `LEA.SP rD,rI,u8` | 3 | Preserve |
| `EE` | `ST8` / `ST16 [rA+disp],rS` | 3 | Preserve |
| `EF` | `RET` | 1 | Preserve |
| `F0` | Cold-form page | 2-4 | Instruction-defined |
| `F1` | Dense page 1 | 2 | Instruction-defined |
| `F2` | Dense page 2 | 2 | Preserve |
| `F3` | Byte store, widening multiply, and short stack byte load | 2 | Preserve |
| `F4` | Dense page 4 | 2 | Instruction-defined |
| `F5` | Dense page 5 | 2 | Instruction-defined |
| `F6` | Postincrement byte store, unary operations, and byte multiply | 2 | Instruction-defined |
| `F7` | Dense page 7 | 2 | Preserve |
| `F8` | `CSET` page | 2 | Preserve |
| `F9` | General bitwise and mask-test page | 2 | TESTAND replaces CC |
| `FA` | Upper-register 16-bit shift page | 2 | Preserve |
| `FB-FD` | Conditional-move pages | 2 | Preserve |
| `FE` | `MUL16` page | 2 | Preserve |
| `FF` | Floating-point page | 2; FPOLY 3 + 4N | Preserve |

## 20. One-byte instruction semantics

### 20.1. Upper-register matrices

For `00-AF`, the low nibble is the upper-register matrix from Section 18.1. Every `rD`, `rS`, `rL`, `rR`, and `rA` operand in this table is restricted to `r4-r7`.

| Range | Instruction | Semantics |
|---|---|---|
| `00-0F` | `MOV rD,rS` | `rD = rS` |
| `10-1F` | `ADD rD,rS` | `rD = low16(rD + rS)` |
| `20-2F` | `SUB rD,rS` | `rD = low16(rD - rS)` |
| `30-3F` | `CMP rL,rR` | Replace `CC` from 16-bit comparison; registers unchanged |
| `40-4F` | `LD8U rD,[rA]` | `rD = zero_extend8(mem8[rA])` |
| `50-5F` | `ST8 [rA],rS` | `mem8[rA] = low8(rS)` |
| `60-6F` | `LD16 rD,[rA]` | `rD = mem16le[rA]` |
| `70-7F` | `ST16 [rA],rS` | `mem16le[rA] = rS` |
| `80-8F` | `AND rD,rS` | `rD = rD & rS` |
| `90-9F` | `OR rD,rS` | `rD = rD | rS` |
| `A0-AF` | `XOR rD,rS` | `rD = rD ^ rS` |

The following entries override the table when both fields have the same
code `u`. Each opcode is `base + 5*u`, where `rN` is `r4` through `r7`.
The one-byte forms have the same register, memory and flag effects as their
longer encodings.

| Base | Instruction |
|---|---|
| `20` | `LDSP16 rN,[SP+0]` |
| `30` | `LDSP16 rN,[SP+2]` |
| `50` | `STSP16 [SP+0],rN` |
| `70` | `STSP16 [SP+2],rN` |
| `80` | `TST8 rN` |
| `90` | `ZEXT8 rN` |

For these registers the assembler translates self subtraction to self XOR,
self comparison to `CMP r0,r0`, self AND and OR to NOP, and self stores to
displaced stores with zero displacement.

Canonical aliases:

```text
NOP    = MOV r4,r4
CLR rN = XOR rN,rN    ; rN must be r4-r7
```

### 20.2. Stack register operations

```text
B0 + N    PUSH16 rN
B8 + N    POP16 rN
```

`PUSH16 rN`:

```text
SP = SP - 2
mem8[SP+0] = low8(rN)
mem8[SP+1] = high8(rN)
```

`POP16 rN`:

```text
rN = mem16le[SP]
SP = SP + 2
```

## 21. Immediate instructions

Upper-register destination is selected by the low two bits of the primary opcode.

| Primary | Instruction | Semantics |
|---:|---|---|
| `C0-C3` | `LDI8 rD,imm8` | `rD = zero_extend8(imm8)` |
| `C4-C7` | `LDI16 rD,imm16` | `rD = imm16` |
| `C8-CB` | `ADDI.S8 rD,simm8` | `rD = low16(rD + sign_extend8(simm8))` |
| `CC-CF` | `CMPI.S8 rL,simm8` | Compare `rL` with `sign_extend8(simm8)` and replace `CC` |

## 22. Control-flow and system instructions

### 22.1. Conditions

```text
EQ   CC.Z == 1
NE   CC.Z == 0
ULT  CC.C == 1
UGE  CC.C == 0
SLT  CC.S == 1
SGE  CC.S == 0
```

The ISA directly encodes branches for `EQ`, `NE`, `ULT`, `UGE`, `SLT`, and `SGE` with both signed 8-bit and signed 16-bit relative displacements. Unsigned `ULE` and `UGT` branch conditions are formed by swapping comparison operands and using `UGE` or `ULT`.

### 22.2. Relative branches and transfers

For all relative forms:

```text
target = nextPC + sign_extend(displacement)
```

The target is computed in the full 24-bit program address space.

| Opcode | Instruction | Action |
|---:|---|---|
| `D0` | `BREQ8 rel8` | Set `PC=target` if `Z=1` |
| `D1` | `BRNE8 rel8` | Set `PC=target` if `Z=0` |
| `D2` | `BRULT8 rel8` | Set `PC=target` if `C=1` |
| `D3` | `BRSLT8 rel8` | Set `PC=target` if `S=1` |
| `D4` | `JMP8 rel8` | Set `PC=target` |
| `D5` | `CALL8 rel8` | Push `nextPC`; set `PC=target` |
| `D8` | `BRUGE8 rel8` | Set `PC=target` if `C=0` |
| `D9` | `BRSGE8 rel8` | Set `PC=target` if `S=0` |
| `DA` | `BREQ16 rel16` | Set `PC=target` if `Z=1` |
| `DB` | `BRNE16 rel16` | Set `PC=target` if `Z=0` |
| `DC` | `BRULT16 rel16` | Set `PC=target` if `C=1` |
| `DD` | `BRUGE16 rel16` | Set `PC=target` if `C=0` |
| `DE` | `BRSLT16 rel16` | Set `PC=target` if `S=1` |
| `DF` | `BRSGE16 rel16` | Set `PC=target` if `S=0` |
| `E0` | `JMP16 rel16` | Set `PC=target` |
| `E1` | `CALL16 rel16` | Push `nextPC`; set `PC=target` |

### 22.3. Absolute and indirect transfers

| Opcode | Instruction | Action |
|---:|---|---|
| `E2` | `JMPF target24` | `PC = target24` |
| `E3` | `CALLF target24` | Push `nextPC`; `PC = target24` |
| `E4-E7` | `JMPP qN` | Ignore `qN[31:24]`; `PC = qN[23:0]` |
| `E8-EB` | `CALLP qN` | Push `nextPC`; ignore `qN[31:24]`; `PC = qN[23:0]` |
| `EF` | `RET` | Pop a 24-bit return address into `PC` |

A call pushes its three-byte return address as:

```text
SP = SP - 3
mem8[SP+0] = nextPC[7:0]
mem8[SP+1] = nextPC[15:8]
mem8[SP+2] = nextPC[23:16]
```

`RET` performs the inverse operation and then adds three to `SP`.

### 22.4. 16-bit division and remainder

Encoding:

```text
EC oo ddd sss
```

```text
bits 7:6  operation
bits 5:3  destination and dividend rD
bits 2:0  preserved source and divisor rS
```

| `oo` | Instruction | Result written to `rD` |
|---:|---|---|
| `00` | `UDIV16 rD,rS` | Unsigned quotient |
| `01` | `UREM16 rD,rS` | Unsigned remainder |
| `10` | `SDIV16 rD,rS` | Signed quotient, truncated toward zero |
| `11` | `SREM16 rD,rS` | Signed remainder with the dividend's sign |

`rD` supplies the dividend and receives the selected result. `rS` supplies the
divisor and is not independently written. When the operands are distinct,
`rS` is preserved. The implementation uses both complete original operands
before writing `rD`, so `rD == rS` is legal; in that case the shared register
receives the result.

For nonzero divisors:

```text
UDIV16(a,b) = floor(unsigned16(a) / unsigned16(b))
UREM16(a,b) = unsigned16(a) mod unsigned16(b)

SDIV16(a,b) = trunc_toward_zero(signed16(a) / signed16(b))
SREM16(a,b) = signed16(a) - SDIV16(a,b) * signed16(b)
```

The signed remainder is zero or has the same sign as the dividend.

Division by zero has deterministic architectural results:

```text
UDIV16(a,0) = 0xFFFF
SDIV16(a,0) = 0xFFFF
UREM16(a,0) = a
SREM16(a,0) = a
```

The signed overflow case also has deterministic modulo-16-bit results:

```text
SDIV16(0x8000,0xFFFF) = 0x8000
SREM16(0x8000,0xFFFF) = 0x0000
```

All four instructions preserve every unrelated general-purpose register,
`CC`, and `SP`. A distinct `rS` is preserved.

### 22.5. Biased-displacement data-space memory

The three-byte `ED` and `EE` families use the operand format from Section
18.8.1. All data and pointer registers may be any of `r0-r7`.

```text
ED ddd0aaa0 off8    LD8U rD,[rA+disp]
ED ddd1aaa0 off8    LD16 rD,[rA+disp]
EE ddd0aaa0 off8    ST8  [rA+disp],rS
EE ddd1aaa0 off8    ST16 [rA+disp],rS
```

Let:

```text
disp = unsigned8(off8) - 32
effectiveAddress = low16(original(rA) + disp)
```

Semantics:

```text
LD8U: rD = zero_extend8(mem8[effectiveAddress])
LD16: rD = mem16le[effectiveAddress]
ST8:  mem8[effectiveAddress] = low8(original(rS))
ST16: mem16le[effectiveAddress] = original(rS)
```

The pointer register is not modified. Loads and stores use the original pointer
and source values, so all aliases are legal, including `rD == rA` and
`rS == rA`. Multi-byte accesses are little-endian. All four instructions
preserve `CC`.

For an ordinary access through a general register, assemblers SHOULD prefer an
applicable one-byte or dense upper-pointer encoding first, then use `ED` or
`EE` with `off8 = 0x20`. The ordinary `P=0` forms in `F0 6C-6D` remain valid
but are noncanonical when the corresponding `ED` or `EE` encoding is
available.

`ED ddd0iii1 k` is the indexed address instruction `LEA.SP rD,rI,k`.
It computes `low16(SP + original(rI) + unsigned8(k))`, preserving CC and SP.
The offset is unbiased. The destination may be the index. All other odd
ED or EE specifiers trap before memory access or writeback.

### 22.6. Stack adjustment and services

`ADJSP simm8`:

```text
SP = low16(SP + sign_extend8(simm8))
```

`SYS service8` invokes the service identified by the unsigned byte operand.

---

# Part V — Secondary Opcode Pages

## 23. `F0` cold-form page

Valid secondary values are `00-6F` and `78-FF`. Values `70-77` are invalid.

`F0 78+q k` (LDSP32) and `F0 7C+q k` (STSP32) transfer the four bytes
of q0 through q3 in little-endian order at SP plus an unsigned byte offset.
SP and CC are preserved. The low word is at the lower address.
A stored program pointer still occupies exactly three bytes.

`F0 6E n` (ENTER) pushes r3, r2, r1 and r0 in that order and reserves
`n` additional bytes below the saved words. `F0 6F n` (LEAVE) releases
the locals, restores r0 through r3 and returns through the three-byte
return record. Both forms preserve CC and take an unsigned byte count.
A bounds failure traps with the original SP, registers and stack memory.
The PC in the trap record names the count byte. Each instruction has one
debugger boundary, with no intermediate frame states.

### 23.1. Immediate and stack-relative forms

| Secondary | Instruction | Length | Semantics |
|---:|---|---:|---|
| `00-03` | `LDI8 r0-r3,imm8` | 3 | Zero-extend `imm8` into selected register |
| `04-07` | `LDI16 r0-r3,imm16` | 4 | Load `imm16` |
| `08-0B` | `ADDI.S8 r0-r3,simm8` | 3 | Add sign-extended immediate modulo `2^16` |
| `0C-0F` | `CMPI.S8 r0-r3,simm8` | 3 | Compare against sign-extended immediate; replace `CC` |
| `10-17` | `LEASP rN,u8` | 3 | `rN = low16(SP + u8)` |
| `18-1F` | `LDSP8U rN,[SP+u8]` | 3 | Zero-extended byte load |
| `20-27` | `LDSP8S rN,[SP+u8]` | 3 | Sign-extended byte load |
| `28-2F` | `STSP8 [SP+u8],rN` | 3 | Store `low8(rN)` |
| `30-37` | `LDSP16 rN,[SP+u8]` | 3 | Little-endian word load |
| `38-3F` | `STSP16 [SP+u8],rN` | 3 | Little-endian word store |

Within each eight-entry family, the low three bits select `rN`. Within each four-entry family, the low two bits select `r0-r3`.

The offset does not modify `SP`.

### 23.2. Absolute data-space forms

| Secondary | Instruction | Length | Semantics |
|---:|---|---:|---|
| `40-47` | `LDM8U rN,addr16` | 4 | `rN = zero_extend8(mem8[addr16])` |
| `48-4F` | `STM8 addr16,rN` | 4 | `mem8[addr16] = low8(rN)` |
| `50-57` | `LDM16 rN,addr16` | 4 | `rN = mem16le[addr16]` |
| `58-5F` | `STM16 addr16,rN` | 4 | `mem16le[addr16] = rN` |

The low three secondary bits select `rN`.

The three-byte forms use the same mnemonics and preserve `CC` like the
four-byte forms. The encoding is `F0 1kkrrrpp address_low`. The `kk` field
selects `LDM8U`, `STM8`, `LDM16`, or `STM16` in that order. The `rrr`
field selects `r0-r7`. The high address byte is `pp + 1`, giving a starting
address from `0x0100` through `0x04FF`. A word access increments the full
16-bit address for its second byte.

The assembler uses the three-byte form for a known address in that range.
For a symbolic address it emits the four-byte form with
`R_AVM_RELAX_DATA16` so the linker can choose using the final address.

### 23.3. Program-space forms

Each instruction is followed by `PSPEC` from Section 18.6.

| Secondary | Instruction | Length | Semantics |
|---:|---|---:|---|
| `60` | `LDP8U rD,[qA]` | 3 | Zero-extended program byte load |
| `61` | `LDP8S rD,[qA]` | 3 | Sign-extended program byte load |
| `62` | `LDP16 rD,[qA]` | 3 | Little-endian 16-bit program load |
| `63` | `LDP24 qD,[qA]` | 3 | Load 24 packed bits and normalize `qD` |
| `64` | `LDP32 qD,[qA]` | 3 | Little-endian 32-bit program load |
| `65` | `LDP8U rD,[qA+]` | 3 | Load byte, then add 1 modulo `2^24` to `qA` |
| `66` | `LDP16 rD,[qA+]` | 3 | Load word, then add 2 modulo `2^24` to `qA` |
| `67` | `LDP24 qD,[qA+]` | 3 | Load and normalize a 24-bit value, then add 3 modulo `2^24` to `qA` |
| `68` | `LDP32 qD,[qA+]` | 3 | Load dword, then add 4 modulo `2^24` to `qA` |

Every program-space load uses:

```text
effectiveAddress = qA[23:0]
```

and ignores `qA[31:24]`.

For a postincrement load, let `oldA = qA[23:0]`. The memory access uses `oldA`,
then:

```text
qA[23:0] = low24(oldA + accessWidth)
qA[31:24] = unspecified
```

For postincrement loads, the destination MUST NOT overlap the address pair:

- Scalar destinations may not be either component register of `qA`.
- Pair destinations may not equal `qA`.

Non-postincrement loads permit overlap because the effective address is the original `qA` value.

### 23.4. Cold 32-bit forms

Each instruction is followed by `RRSPEC32` from Section 18.7.

| Secondary | Instruction | Length | Semantics |
|---:|---|---:|---|
| `69` | `CMP32 qL,qR` | 3 | Compare 32-bit values; replace `CC` |
| `6A` | `LD32 qD,[rA]` | 3 | `qD = mem32le[rA]` |
| `6B` | `ST32 [rA],qS` | 3 | `mem32le[rA] = qS` |

`CMP32 qL,qL` is legal.

For ordinary `LD32` and `ST32`, overlap between the pair operand and `rA` is legal; the effective address is the original `rA` value.

### 23.5. Cold general-pointer memory forms

Each instruction is followed by `dddWaaaP` from Section 18.8.

| Secondary | Instruction family | Length |
|---:|---|---:|
| `6C` | Load | 3 |
| `6D` | Store | 3 |

Decoded load semantics:

```text
W=0, P=0  LD8U rD,[rA]
W=1, P=0  LD16 rD,[rA]
W=0, P=1  LD8U rD,[rA+]
W=1, P=1  LD16 rD,[rA+]
```

Decoded store semantics:

```text
W=0, P=0  ST8 [rA],rS
W=1, P=0  ST16 [rA],rS
W=0, P=1  ST8 [rA+],rS
W=1, P=1  ST16 [rA+],rS
```

Postincrement adds one for byte operations and two for word operations.

Ordinary loads and all stores permit `rD/rS == rA`. Postincrement loads reserve `rD == rA`.

The ordinary `P=0` encodings remain architecturally valid. An assembler SHOULD
normally use the `ED` or `EE` biased-displacement form with `off8 = 0x20`
instead, unless a shorter upper-register encoding is available.

## 24. `F1` register, stack-byte, and SP page

Valid secondary values are `00-8F`. Pointer `rA` in the postincrement memory families is restricted to `r4-r7`.

| Secondary | Encoding | Instruction | Semantics |
|---:|---|---|---|
| `00-2F` | `PAIR48(rD,rS)` | `MOV rD,rS` | `rD = rS` |
| `30-6F` | `30 + STACK64(u4,rS)` | `STSP8 [SP+u4],rS` | Store `low8(rS)` |
| `70-77` | `70 + rD` | `ZEXT8 rD` | Clear `high8(rD)` |
| `78-7F` | `78 + rD` | `SWAP8 rD` | Exchange low-byte nibbles; preserve high byte |
| `80-87` | `80 + rD` | `GETSP rD` | `rD = SP` |
| `88-8F` | `88 + rS` | `SETSP rS` | `SP = rS` |

## 25. `F2` full-register arithmetic and `MOV32` page

Valid secondary values are `00-6B`.

| Secondary | Encoding | Instruction | Semantics |
|---:|---|---|---|
| `00-2F` | `PAIR48(rD,rS)` | `ADD rD,rS` | `rD = low16(rD + rS)` |
| `30-5F` | `30 + PAIR48(rD,rS)` | `SUB rD,rS` | `rD = low16(rD - rS)` |
| `60-6B` | `60 + QPAIR12(qD,qS)` | `MOV32 qD,qS` | Copy all 32 bits; preserve source |

Upper-register `ADD` and `SUB` operands use their one-byte forms. When both
`MOV32` operands are `q2` or `q3`, the assembler emits two one-byte `MOV`
instructions instead of an `F2` encoding. All aliases, including `qD == qS`,
are legal.

## 26. `F3` upper-register-pointer byte-store, multiply, and stack-byte page

Valid secondary values are `00-7F`. In this page, `rA`, `rD`, and `rS` in the upper-register-only families are restricted to `r4-r7`.

| Secondary | Encoding | Instruction | Semantics |
|---:|---|---|---|
| `00-0F` | `MEM16(rA,rS)` | `ST8 [rA],rS` for `rS=r0-r3` | Store `low8(rS)` |
| `10-1F` | `10 + 4*U(rD) + U(rS)` | `MULU8.W rD,rS` | `rD = unsigned8(rD) * unsigned8(rS)` |
| `20-2F` | `20 + 4*U(rD) + U(rS)` | `MULS8.W rD,rS` | `rD = signed8(rD) * signed8(rS)` |
| `30-3F` | `30 + 4*U(rD) + U(rS)` | `MULSU8.W rD,rS` | `rD = signed8(rD) * unsigned8(rS)` |
| `40-7F` | `40 + STACK64(u4,rD)` | `LDSP8U rD,[SP+u4]` | Zero-extended byte load |

The widening multiply result is the complete 16-bit product.

## 27. `F4` stack-word, shift, unary, and test page

Valid secondary values are `00-B7` and `C0-FF`. The `LDSP16` and `STSP16` operands in `00-7F` are restricted to `r4-r7`.

| Secondary | Encoding | Instruction | Semantics / `CC` |
|---:|---|---|---|
| `00-3F` | `STACK64(u4,rD)` | `LDSP16 rD,[SP+u4]` | Load word; preserve |
| `40-7F` | `40 + STACK64(u4,rS)` | `STSP16 [SP+u4],rS` | Store word; preserve |
| `80-87` | `80 + rD` | `LSL16.1 rD` | Logical left shift by 1; preserve |
| `88-8F` | `88 + rD` | `LSR16.1 rD` | Logical right shift by 1; preserve |
| `90-97` | `90 + rD` | `ASR16.1 rD` | Arithmetic right shift by 1; preserve |
| `98-9F` | `98 + rD` | `NOT16 rD` | Bitwise complement; preserve |
| `A0-A7` | `A0 + rD` | `TST8 rD` | Compare signed/unsigned low byte with zero; replace |
| `A8-AF` | `A8 + rD` | `INC16 rD` | Add one modulo `2^16`; preserve |
| `B0-B7` | `B0 + rD` | `DEC16 rD` | Subtract one modulo `2^16`; preserve |
| `C0-FF` | `11ddaabb` | `ADD3 rD,rA,rB` | Sum modulo 65536, preserve CC |

ADD3 writes r4 through r7 selected by `dd`. Each source is independently
selected from r0 through r3. Both sources are preserved.

For `TST8`:

```text
C = 0
Z = (low8(rD) == 0)
S = (signed8(low8(rD)) < 0)
```

## 28. `F5` compare and ordinary upper-register-pointer memory page

Valid secondary values are `00-5F`. Memory pointer `rA` in `30-5F` is restricted to `r4-r7`.

| Secondary | Encoding | Instruction | Semantics / `CC` |
|---:|---|---|---|
| `00-2F` | `PAIR48(rL,rR)` | `CMP rL,rR` | Compare 16-bit values; replace |
| `30-3F` | `30 + MEM16(rA,rD)` | `LD8U rD,[rA]`, `rD=r0-r3` | Zero-extended byte load; preserve |
| `40-4F` | `40 + MEM16(rA,rD)` | `LD16 rD,[rA]`, `rD=r0-r3` | Word load; preserve |
| `50-5F` | `50 + MEM16(rA,rS)` | `ST16 [rA],rS`, `rS=r0-r3` | Word store; preserve |

Data operands in upper registers use the one-byte primary forms.

## 29. `F6` postincrement byte-store and unary page

Valid secondary values are `00-4F`. The pointer and multiply operands in the upper-register-only families are restricted to `r4-r7`.

| Secondary | Encoding | Instruction | Semantics / `CC` |
|---:|---|---|---|
| `00-1F` | `MEM32(rA,rS)` | `ST8 [rA+],rS` | Store byte; `rA += 1`; preserve |
| `20-27` | `20 + rD` | `BSWAP16 rD` | Exchange low and high bytes; preserve |
| `28-2F` | `28 + rD` | `TST16 rD` | Compare 16-bit value with zero; replace |
| `30-3F` | `30 + 4*U(rD) + U(rS)` | `MUL8 rD,rS` | `rD = zero_extend8(low8(rD)*low8(rS))` |
| `40-47` | `40 + rD` | `SEXT8 rD` | Sign-extend low byte |
| `48-4F` | `48 + rD` | `NEG16 rD` | `rD = low16(-rD)` |

For `TST16`:

```text
C = 0
Z = (rD == 0)
S = (signed16(rD) < 0)
```

Stores permit `rA == rS`; the stored byte is the original source value.

## 30. `F7` postincrement word-memory and 32-bit page

Valid secondary values are `00-8F`.

| Secondary | Encoding | Instruction | Semantics |
|---:|---|---|---|
| `00-1F` | `MEM32(rA,rD)` | `LD8U rD,[rA+]` | Load byte; zero-extend; `rA += 1` |
| `20-3F` | `20 + MEM32(rA,rD)` | `LD16 rD,[rA+]` | Load word; `rA += 2` |
| `40-5F` | `40 + MEM32(rA,rS)` | `ST16 [rA+],rS` | Store word; `rA += 2` |
| `60-6F` | `60 + 4*qD + qS` | `ADD32 qD,qS` | `qD = low32(qD + qS)` |
| `70-7F` | `70 + 4*qD + qS` | `SUB32 qD,qS` | `qD = low32(qD - qS)` |
| `80-83` | `80 + qD` | `LSR32.1 qD` | Logical right shift by 1 |
| `84-87` | `84 + qD` | `ASR32.1 qD` | Arithmetic right shift by 1 |
| `88-8F` | `88 + rD` | `BOOL rD` | `rD = (rD != 0) ? 1 : 0` |

Postincrement loads reserve `rD == rA`. Stores permit `rS == rA`.

## 31. `F8` condition materialization page

Valid secondary values are `00-2F`.

| Secondary | Instruction | Result |
|---:|---|---|
| `00-07` | `CSET.EQ rD` | `rD = Z ? 1 : 0` |
| `08-0F` | `CSET.NE rD` | `rD = !Z ? 1 : 0` |
| `10-17` | `CSET.ULT rD` | `rD = C ? 1 : 0` |
| `18-1F` | `CSET.UGE rD` | `rD = !C ? 1 : 0` |
| `20-27` | `CSET.SLT rD` | `rD = S ? 1 : 0` |
| `28-2F` | `CSET.SGE rD` | `rD = !S ? 1 : 0` |

The low three bits select `rD`. Results are 16-bit zero or one.

`CSET.ULE` and `CSET.UGT` have no direct encodings. They are formed by swapping comparison operands and using `CSET.UGE` or `CSET.ULT`.

## 32. `F9` full-register bitwise page

```text
F9 dddsssoo
```

| Field | Meaning |
|---|---|
| `ddd` bits `7:5` | Destination `rD` |
| `sss` bits `4:2` | Source `rS` |
| `oo` bits `1:0` | Operation |

Operation codes:

```text
00  AND rD,rS
01  OR  rD,rS
10  XOR rD,rS
11  TESTAND8 if d < s, TESTAND16 otherwise
```

TESTAND sets C, Z and S as TST of the masked byte or word and preserves
both registers. Its operands commute. The assembler sorts them for the
requested width and emits TST8 for a byte test with equal operands.
AND, OR and XOR preserve CC and write rD. For two upper registers the
assembler selects the equivalent one-byte operation.

## 33. `FA` upper-register 16-bit shift page

All instructions in this section use primary opcode `FA` and one secondary
byte. Secondary values `00-EF` are valid. Values `F0-FF` are reserved and
trap as invalid instructions.

| Secondary | Instruction |
|---:|---|
| `00-0F` | `SHL16V rD,rCount` |
| `10-1F` | `LSR16V rD,rCount` |
| `20-2F` | `ASR16V rD,rCount` |
| `30-6F` | `LSL16I rD,imm4` |
| `70-AF` | `LSR16I rD,imm4` |
| `B0-EF` | `ASR16I rD,imm4` |
| `F0-FF` | Reserved / trap |

Variable-count encodings use:

```text
SHL16V secondary = 0x00 + (U(rD) << 2) + U(rCount)
LSR16V secondary = 0x10 + (U(rD) << 2) + U(rCount)
ASR16V secondary = 0x20 + (U(rD) << 2) + U(rCount)
```

For these forms:

```text
bits 3:2  destination upper-register code for rD
bits 1:0  upper-register code for rCount
count     = low8(rCount) & 15
```

The count register is preserved. `rD == rCount` is legal; the original count
is used.

Immediate-count encodings use:

```text
LSL16I secondary = 0x30 + (U(rD) << 4) + imm4
LSR16I secondary = 0x70 + (U(rD) << 4) + imm4
ASR16I secondary = 0xB0 + (U(rD) << 4) + imm4
```

For these forms:

```text
bits 5:4  destination upper-register code for rD
bits 3:0  immediate shift count imm4
imm4      = 0-15
```

Semantics:

```text
SHL16V / LSL16I:
    rD = low16(rD << count)

LSR16V / LSR16I:
    rD = unsigned16(rD) >> count

ASR16V / ASR16I:
    rD = signed16(rD) >> count
```

For an immediate form, `count = imm4`. A count of zero leaves `rD`
unchanged. All six shift families preserve `CC`.

## 34. `FB-FD` conditional-move pages

All three pages require:

```text
secondary < 0x80
bit 6      invert condition
bits 5:3   destination rD
bits 2:0   source rS
```

| Prefix | `00-3F` | `40-7F` |
|---:|---|---|
| `FB` | `CMOV.EQ rD,rS` | `CMOV.NE rD,rS` |
| `FC` | `CMOV.ULT rD,rS` | `CMOV.UGE rD,rS` |
| `FD` | `CMOV.SLT rD,rS` | `CMOV.SGE rD,rS` |

Semantics:

```text
if condition:
    rD = rS
else:
    rD is unchanged
```

`rD == rS` is legal. `CC` is preserved.

Unsigned `ULE` and `UGT` are formed by swapping comparison operands and using `UGE` or `ULT`.

## 35. `FE` multiply page

Valid secondary values are `00-3F`.

```text
bits 5:3  destination rD
bits 2:0  source rS
```

Instruction:

```text
MUL16 rD,rS
```

Semantics:

```text
rD = low16(rD * rS)
```

Signed and unsigned multiplication have identical low sixteen bits, so one instruction serves both.

All aliases, including `rD == rS`, are legal.

## 35.1. `FF` floating-point page

All floating-point operands are IEEE-754 binary32 values held in `q0-q3`.
Floating-point instructions preserve `CC` and expose no architectural
floating-point exception state. Arithmetic and conversion results use
round-to-nearest, ties-to-even unless an instruction specifies another
rounding direction. NaN result payloads are unspecified except for `FNEG` and `FABS`,
whose bit-level behavior is defined below. Math functions live in
the guest runtime; see the [benchmark guide](../bench/README.md).

The C99 `<fenv.h>` interface supports only `FE_TONEAREST` and no
exception flags (`FE_ALL_EXCEPT == 0`). Saved environments are invariant;
the interface adds no architectural state, flags, or traps.

### 35.1.1. Complete secondary map

| Secondary | Assembly | Inputs | Outputs | Bytes |
|---:|---|---|---|---:|
| `00` | `fadd` | `q2, q3` | `q2` | `2` |
| `01` | `fsub` | `q2, q3` | `q2` | `2` |
| `02` | `fmul` | `q2, q3` | `q2` | `2` |
| `03` | `fdiv` | `q2, q3` | `q2` | `2` |
| `04-07` | `fneg q0 through fneg q3` | `selected qN` | `same qN` | `2` |
| `08-0B` | `fabs q0 through fabs q3` | `selected qN` | `same qN` | `2` |
| `0C` | `s16tof` | `r4` | `q2` | `2` |
| `0D` | `u16tof` | `r4` | `q2` | `2` |
| `0E` | `ftos16` | `q2` | `r4` | `2` |
| `0F` | `ftou16` | `q2` | `r4` | `2` |
| `10` | `s32tof` | `q2` | `q2` | `2` |
| `11` | `u32tof` | `q2` | `q2` | `2` |
| `12` | `ftos32` | `q2` | `q2` | `2` |
| `13` | `ftou32` | `q2` | `q2` | `2` |
| `14` | `fcmp` | `q2, q3` | `r6` | `2` |
| `15` | `fpoly count` | `q2, coefficients` | `q2` | `3 + 4N` |
| `16` | `fsqrt` | `q2` | `q2` | `2` |
| `17` | `ftrunc` | `q2` | `q2` | `2` |
| `18` | `ffloor` | `q2` | `q2` | `2` |
| `19` | `fceil` | `q2` | `q2` | `2` |
| `1A` | `fround` | `q2` | `q2` | `2` |
| `1B` | `fmod` | `q2, q3` | `q2` | `2` |
| `1C` | `frempio2` | `q2` | `q2, r6` | `2` |
| `1D` | `fma` | `q2, q3, q0` | `q2` | `2` |
| `1E-FF` | `Reserved` | `—` | `Invalid-secondary trap` | `—` |

Fixed-register mnemonics have no assembly operands. Explicit register operands
are rejected. No legacy FF encoding is supported. Exactly 30 two-word dispatch
entries occupy 120 bytes. Far handlers use direct `JMP` entries; nearby handlers
start in the entry and use `RJMP` to continue. The decoder rejects `>= 0x1E`
before table indexing. This opcode compaction intentionally breaks ISA
compatibility; rebuild all objects and images. No old encoding aliases exist.

### 35.1.2. Arithmetic and sign operations

Arithmetic computes `q2 = binary32(q2 op q3)`, preserving q3, q0, and q1.
Subtraction and division use q2 as the left operand. FNEG toggles bit 31 and
FABS clears it; all other bits, including NaN payloads and signaling state,
are preserved exactly. Every FF operation preserves CC, SP, guest memory, and
all architectural registers except its designated output. PC advances by the
complete instruction length.

### Native math accelerators

FSQRT uses avr-libc's restoring square root, including subnormal normalization
and the final rounding decision. Signed zeros and positive infinity are
preserved; negative nonzero arguments return NaN. The four rounding operations
share one bit-level engine. FROUND uses halfway-away-from-zero C `roundf`
semantics; the others truncate, floor, or ceil. FMOD performs exact normalized
significand shift/subtract division, preserving the dividend's sign on zero.
These operations define only q2 and preserve q0, q1, q3, CC, SP, and guest memory.

FREMPIO2 returns the nearest-multiple remainder in q2 and the signed quotient
modulo four in r6 (0–3). It preserves r7, q0, q1, CC, SP, and guest memory.
Nonfinite inputs return NaN and quadrant zero. Signed zeros pass through.
The compact avr-libc reducer uses `D = 0xC90FDAA2 * 2^-31` for pi/2, with a
32-bit significand in a flt40_t value. Division and nearest-quotient correction
are integer operations; the final remainder rounds once to binary32.
It accepts all finite inputs. Production `sinf`, `cosf`, `tanf`, and `sincosf`
unconditionally reduce with FREMPIO2, then evaluate their polynomial and apply
the quadrant. Their large-angle and tangent-pole accuracy follows avr-libc's
flt40_t constant. No magnitude dispatch or guest fallback is used by these
functions. The separate legacy guest reducer remains available through
`__ieee754_rem_pio2f`.

FMA uses q2*q3+q0 and preserves q0, q1, and q3. Per the compact avr-libc
[fma.S implementation](https://github.com/vancegroup-mirrors/avr-libc/blob/master/avr-libc/libm/fplib/fma.S),
it retains the existing flt40_t multiply/add state and rounds only after the
addition. This is the selected precision contract: the product retains a
32-bit significand, not all 48 product bits. Severe cancellation, intermediate
overflow/underflow, and exponent gaps above 32 can differ from a correctly
rounded mathematical FMA. For example `(1+2^-23)*(1-2^-23)-1` returns `0xAFFF0000` (-255*2^-39),
where the exact fused result is -2^-46. Ordinary multiply/add expressions are
not contracted unless compiler flags permit it.

LLVM models q2 ties, q3 and q0 inputs, and both FREMPIO2 definitions before
allocation, using Q2Only, Q3Only, Q0Only, and R6Only. The r6/q3 alias remains
visible to liveness and spilling. `llvm.avm.rempio2` returns `{float,i16}`;
`__builtin_avm_rempio2(x,&q)` exposes that pair to C/C++ and promotes the local
quadrant store away during optimization. MC syntax remains operand-free.

### 35.1.3. Conversions, comparison, and classification

S16TOF/U16TOF capture original r4 before writing q2 (r4:r5).
FTOS16/FTOU16 write only r4, preserving r5. The four 32-bit conversions read
original q2 before replacing it. FCMP reads both original q2/q3 operands
before defining r6, the low half of q3; q2 and r7 are preserved.
These are ordinary read-before-write operations without early clobbers.

Integer-to-float conversion rounds to nearest with ties to even. Float-to-
integer conversion truncates toward zero for finite in-range inputs. For NaN
or out-of-range float-to-integer inputs, the result is unspecified; the
instruction still completes and preserves `CC`.

`FCMP` treats signed zeros as equal and returns in r6:

```text
0xFFFF  q2 < q3
0x0000  q2 == q3
0x0001  q2 > q3
0x0002  unordered because either operand is NaN
```

### 35.1.4. Inline polynomial evaluation

`FPOLY` has the variable-length encoding `FF 15 N C[0] ... C[N-1]`.
`N` is an unsigned byte in `1..255`; zero enters the invalid-secondary trap.
Each coefficient occupies four little-endian bytes containing an IEEE-754
binary32 value, ordered from highest degree to constant. Total size is
`3 + 4*N` bytes; degree is `N-1`.

`q2` supplies `x` and receives the result:

```text
y = C[0]
for i = 1 .. N-1: y = y*x + C[i]
q2 = roundToBinary32(y)
```

The multiply and add cores retain a 32-bit significand (including the native
eight-bit extension), with the native binary32 exponent range and gradual
underflow. Alignment, packing and sticky bits follow the native helpers;
**only the final result is rounded to binary32**, using nearest, ties to even. This is finite
extended precision, not an exact or fused multiply-add. Results can differ
from a sequence of ordinary `FMUL`/`FADD` instructions. Nonfinite arithmetic
uses the existing native helpers; NaN payloads are unspecified. `N=1` returns
the single coefficient without using `x`.

All other registers, `SP`, `CC`, and guest memory are preserved. `PC` resumes at
the byte immediately following the coefficients, including carries through
all 24 bits. Coefficients are read directly from the current instruction SPI
transaction. Neither RAM nor program-pointer coefficient services are defined.

All three assembly forms produce identical bytes:

```asm
fpoly 3, 2.0, -3.0, 4.0
; or a count header followed by data:
fpoly 3
.float 2.0, -3.0, 4.0
; alternatively, exact binary32 bits (nonfinite payloads use this form in disassembly):
fpoly 3, 0x40000000, 0xc0400000, 0x40800000
```

C/C++ inline assembly can use a fixed register operand, allowing the compiler
to coalesce surrounding values or supply inexpensive `mov32` copies:

```c
register float y __asm__("q2") = x;
__asm__("fpoly 3, 0x40000000, 0xc0400000, 0x40800000" : "+r"(y));
```

Decimal and hexadecimal float literals, optional signs, and `inf`/`nan` are
accepted. Integer expressions denote exact coefficient bits. Finite values
disassemble as round-trippable float literals. Runtime `math/fpoly.h` supplies
constant-coefficient macros. Odd/even components
use ordinary `fpoly(x*x, ...)` with their existing outer factors.


---

# Part VI — Instruction Semantic Details

## 36. Comparison semantics

For an `n`-bit comparison of `L` and `R`:

```text
C = unsigned_n(L) < unsigned_n(R)
Z = bit_pattern_n(L) == bit_pattern_n(R)
S = signed_n(L) < signed_n(R)
```

`CMP` uses `n=16`.

`CMP32` uses `n=32`.

`CMPI.S8` sign-extends its immediate to 16 bits and then performs a 16-bit comparison.

`TST8` compares the low byte with signed/unsigned zero.

`TST16` compares the full register with zero.

## 37. Load and store semantics

All multi-byte memory operations use little-endian byte order.

A biased-displacement operation computes its effective address from the
original pointer, performs no pointer writeback, and interprets its encoded
offset as `unsigned8(off8) - 32`.

For a postincrement operation:

1. The memory access uses the original pointer.
2. The pointer is increased by the access width.
3. Source values are the original register values.
4. Prohibited load aliases are invalid encodings.

Memory access does not change `CC`.

## 38. Arithmetic and logical semantics

All noncomparison arithmetic and logical operations preserve `CC`.

```text
ADD / ADDI / INC     modulo 2^16
SUB / DEC / NEG      modulo 2^16
ADD32 / SUB32        modulo 2^32
MUL8                 low 8 bits, then zero-extension
MUL16                low 16 bits
widening byte MUL    complete 16-bit product
UDIV16 / UREM16      unsigned 16-bit quotient / remainder
SDIV16 / SREM16      signed 16-bit quotient / remainder, truncating toward zero
```

Division and remainder use the deterministic zero-divisor and signed-overflow
results defined in Section 22.4.

Logical and shift operations operate on the stated width. Floating-point
semantics are defined in Section 35.1.

## 39. Canonical assembler pseudos

The following names do not require separate encodings:

```text
NOP         MOV r4,r4
CLR rN      XOR rN,rN    ; rN must be r4-r7
MOV32 qD,qS F2 60-6B, except upper-pair copies use two one-byte MOV instructions
LSL32.1 qD  ADD32 qD,qD
CSET.ULE    swapped compare + CSET.UGE
CSET.UGT    swapped compare + CSET.ULT
CMOV.ULE    swapped compare + CMOV.UGE
CMOV.UGT    swapped compare + CMOV.ULT
```

An assembler MAY expose additional aliases provided they lower to the normative encodings above.

---

# Part VII — Calling Convention

## 40. Register volatility

| State | ABI role |
|---|---|
| `r4-r7` | Caller-saved |
| `r0-r3` | Callee-saved |
| `r3` | Optional frame pointer |
| `CC` | Caller-saved across ordinary function calls |
| `SP` | Restored by the callee |
| `PC` | Controlled by call, jump, tail-call, and return |

A normal call may replace `r4-r7` and `CC`. The callee MUST restore every used register from `r0-r3` and MUST restore `SP` before returning.

Two cases save fewer registers, and both reduce the stack that the callee needs.
A function that neither returns nor unwinds, such as `_start`, has no caller to
restore registers for, so it saves none of `r0-r3`, with or without unwind
tables. A function declared `__attribute__((preserve_none))` need not preserve
`r0-r2`, and still preserves `r3` for callers that use it as a frame pointer.
The runtime entry points call `main`, `setup`, `loop` and the test entry with
that convention, because `_start` keeps nothing live across them. A definition
marked `preserve_none` saves up to six bytes less stack, and an unmarked one
still works. Only a caller that holds nothing in `r0-r2` across the call may
use the convention for a callee that is marked.

## 41. Argument classification and register allocation

Arguments are processed in source order using four 16-bit register units:

```text
unit 0 -> r4
unit 1 -> r5
unit 2 -> r6
unit 3 -> r7
```

### 41.1. Register classes by ABI size

| Argument class | ABI examples | Register units | Unit alignment |
|---|---|---:|---:|
| One-unit scalar | `i8`, `i16`, data pointer | 1 | 1 |
| One-unit aggregate | Aggregate size 1-2 | 1 | 1 |
| Indirect aggregate pointer | Aggregate size greater than 4 | 1 | 1 |
| Two-unit scalar | `i32`, `float` | 2 | 2 |
| Program/function pointer | Packed 24-bit pointer | 2 | 2 |
| Two-unit aggregate | Aggregate size 3-4 | 2 | 2 |
| Four-unit scalar | `i64` | 4 | 2 |

A four-unit argument necessarily begins at unit zero.

### 41.2. Allocation algorithm

The allocation cursor begins at unit zero.

For each argument:

1. Classify the argument and determine its unit count and unit alignment.
2. Round the cursor upward to the required unit alignment.
3. If the complete argument fits in units `0-3`, assign all of its units and advance the cursor.
4. If the aligned argument does not fit, pass it entirely on the stack.
5. After the first stack-assigned argument, register allocation is closed and every later argument is passed on the stack.

Arguments are never split between registers and stack.

Unused alignment units are skipped and are unavailable to later arguments.

Examples:

```text
(i16, i32):
    i16 -> r4
    skip r5
    i32 -> q3 = r6:r7

(i16, i64):
    i16 -> r4
    i64 does not fit at aligned unit 2 -> stack
    all later arguments -> stack

(i32, i16, i16):
    i32 -> q2 = r4:r5
    i16 -> r6
    i16 -> r7

(program pointer, i32):
    pointer -> q2
    i32 -> q3
```

A program- or function-pointer argument assigned to `q2` or `q3` is normalized
before transfer of control to an ordinary callee. This is an ABI-boundary rule,
not a requirement for temporary program-pointer values within a function.
Fixed-register system services ignore program-pointer padding as required by
Section 12.2.

### 41.3. Hidden arguments

A hidden structure-result pointer is logically inserted before all source-language arguments. It is a one-unit data pointer and normally occupies `r4`.

An indirect aggregate argument is represented by a one-unit data pointer to a caller-created private copy. It participates in the allocation algorithm like any other data pointer.

## 42. Narrow argument representation

A narrow integer argument passed in a register occupies a complete 16-bit unit in canonical form:

```text
signed i8       sign-extended to 16 bits
unsigned i8     zero-extended to 16 bits
plain char      sign-extended because plain char is signed
bool            16-bit value zero or one
```

This rule applies to named nonvariadic arguments. A bit-precise integer
narrower than 16 bits extends from its declared sign bit or zero-extends
from its declared width, according to signedness.

A narrow stack argument occupies its ABI size rather than a complete register unit:

```text
i8 / unsigned i8 / bool stack argument = 1 byte
```

The callee performs any extension required for register computation after
loading the stack byte. Stack arguments of type `_BitInt(N)` occupy exactly
`ceil(N / 8)` bytes. The final register part must read or write only the
remaining bytes in that slot. For example, a 41-bit argument transfers four
bytes followed by two bytes.

Default argument promotions apply before variadic arguments are classified, so variadic `char`, signed byte, unsigned byte, and `bool` arguments are passed as 16-bit `int`.

## 43. Aggregate ABI

Zero-sized aggregates consume no register units or stack bytes unless the
source language requires a distinct address.

For C++ records that require indirect passing under the C++ ABI, the caller
constructs the parameter and passes its 16-bit address. The callee uses that
same object. This rule takes precedence over the size-based rules below,
including for records of four bytes or less.

### 43.1. Direct aggregate arguments

Aggregates of one through four bytes are passed directly:

| Aggregate size | Register form | Stack size |
|---:|---|---:|
| 1 | Low byte of one 16-bit unit; high byte unspecified | 1 |
| 2 | One 16-bit unit | 2 |
| 3 | Low 24 bits of one aligned `qN`; bits `31:24` unspecified | 3 |
| 4 | One aligned `qN` | 4 |

Aggregate bytes map into registers in little-endian order:

```text
lowest-addressed aggregate byte -> least-significant register byte
```

Unions follow the same size-based classification.

### 43.2. Indirect aggregate arguments

An aggregate larger than four bytes is passed indirectly.

The caller:

1. Allocates a private writable copy with the aggregate's ABI size.
2. Copies the source value into that object.
3. Passes a 16-bit data pointer to the copy as a one-unit argument.

The copy is valid for the duration of the call. The callee may modify its private copy, but modifications are not written back to the source object.

LLVM should represent this as a `byval` pointer with one-byte ABI alignment.
A callee that requires stronger alignment for an explicitly aligned record
must ensure its private copy meets that requirement.

### 43.3. Aggregate returns

| Aggregate size | Return mechanism |
|---:|---|
| 0 | No result storage |
| 1-2 | Direct in `r4`, with unused high bytes unspecified |
| 3-4 | Direct in `q2`, with unused high bytes unspecified |
| Greater than 4 | Hidden structure-result pointer |

For an indirect return:

- The caller allocates result storage.
- A hidden data pointer to that storage is inserted as the first argument.
- The callee writes the complete result object.
- The callee returns the same pointer unchanged in `r4`.
- User-visible arguments are allocated after the hidden pointer.

LLVM should model the hidden pointer with `sret`, `noalias`, and one-byte ABI alignment.

## 44. Stack arguments

The caller allocates outgoing stack-argument storage immediately before the call.

Stack arguments:

- Appear in source order at ascending addresses.
- Occupy their exact ABI size.
- Have one-byte alignment.
- Are packed without implicit alignment gaps.
- Use packed three-byte representation for program and function pointers.
- Use the aggregate's exact size for direct aggregates.
- Use a two-byte data pointer for indirect aggregates.

A call pushes a three-byte return address below the outgoing arguments. Callee entry therefore sees:

```text
SP+0  return address bits 7:0
SP+1  return address bits 15:8
SP+2  return address bits 23:16
SP+3  first stack-argument byte
```

The caller removes its outgoing stack arguments after return.

## 45. Variadic functions

All arguments to a variadic function are passed on the stack, including named arguments.

Default argument promotions apply before stack layout.

Variadic arguments:

- Appear in source order.
- Use their promoted ABI size.
- Have one-byte alignment.
- Are packed without alignment gaps.

`va_list` is a 16-bit data pointer to the next unread argument byte.

Aggregate variadic arguments follow the ordinary direct-or-indirect aggregate classification after language-required promotions.

## 46. Return values

| Return type | Location |
|---|---|
| `i8`, `bool` | `low8(r4)` |
| `i16` | `r4` |
| Data pointer | `r4` |
| `i32`, `float` | `q2 = r4:r5` |
| Program/function pointer | Normalized pointer in `q2` |
| `i64` | `r4:r7` |
| Aggregate size 1-2 | `r4` |
| Aggregate size 3-4 | `q2` |
| Aggregate size greater than 4 | Hidden result pointer; pointer returned in `r4` |

For `i8` and `bool` returns, only `low8(r4)` is defined. `high8(r4)` is unspecified.

A returned `bool` is zero or one in the low byte.

A returned program or function pointer is normalized at the ordinary ABI
boundary:

```text
q2[31:24] = 0
```

## 47. Frame layout

The stack grows toward lower addresses.

### 47.1. Callee-entry layout

At callee entry:

```text
higher addresses
    incoming stack arguments, in source order
    three-byte return address
SP -> return address byte 0
lower addresses
```

### 47.2. Fixed frame organization

A function saves only the callee-saved registers it uses.

After saving callee-saved registers and allocating the fixed frame, memory from low to high addresses is:

```text
fixed-frame SP / frame base
    local objects
    spill slots
    optional two-byte register-scavenger emergency slot
    saved callee-saved registers
    return address
    incoming stack arguments
```

There is no mandatory padding between areas.

Saved-register slots appear in ascending register-number order in memory:

```text
r0, r1, r2, r3
```

A canonical prologue may achieve this by saving used registers in descending register-number order.

Local objects and spill slots with the greatest dynamic access frequency SHOULD receive the lowest nonnegative offsets from the fixed-frame base.

### 47.3. Frame pointer

Frame-pointer omission is the default.

When a frame pointer is required:

- The incoming value of `r3` is saved.
- `r3` is set to the fixed-frame base after fixed allocation.
- Fixed locals, spills, saved registers, the return address, and incoming arguments are addressed at nonnegative offsets from `r3`.
- Dynamic call-site stack adjustments do not change `r3`.

A function that does not use `r3` as a frame pointer may allocate it as an ordinary callee-saved register.

### 47.4. Outgoing call frames

The canonical policy does not reserve a permanent outgoing-argument area.

Immediately before a call, the caller:

1. Decrements `SP` by the outgoing stack-argument size.
2. Writes stack arguments at ascending addresses beginning at the new `SP`.
3. Executes the call.
4. Restores `SP` after return.

A backend may reserve a maximum outgoing area as an internal optimization if it preserves the externally visible frame and argument layout.

### 47.5. Dynamic allocation and realignment

Variable-sized `alloca` and C99 variable-length arrays allocate below the
current 16-bit `SP`. `GETSP` reads the old pointer, subtraction reserves the
requested byte count, and `SETSP` installs the new stack pointer. Element
counts are multiplied by element sizes using the source language's required
arithmetic. For a variable-length array with explicit alignment, the
reservation also includes the padding described in Section 14. The array
begins at the rounded address inside that reservation.

Only functions requiring a frame pointer reserve `r3`. A function with variable-sized objects saves the incoming `r3` through the normal callee-saved convention and establishes `r3` after allocating its fixed frame. Fixed locals, spills, incoming arguments, and emergency scavenger slots remain relative to that stable base while `SP` changes. Ordinary functions retain frame-pointer omission without additional per-frame storage.

LLVM `stacksave` captures the current `SP`; `stackrestore` restores precisely that value. Clang emits these operations where needed to reclaim VLA storage on lexical scope exits, including nested scopes, loops, `break`, `continue`, and permitted `goto` exits. VLA addresses remain ordinary data pointers across subsequent allocations and calls. Outgoing stack arguments are allocated below the current dynamic `SP` and released after each call. Function epilogues restore `SP` from `r3` before releasing fixed storage and restoring saved registers; tail transfers likewise require the frame to be fully released.

There is no mandatory runtime overflow check. Exceeding the available stack is undefined behavior. Stack-usage metadata reports the known fixed-frame contribution and marks functions with variable-sized objects as having incomplete bounds. LLD continues to diagnose statically provable overflow, but an unknown dynamic contribution alone does not reject a program or certify a complete bound.

### 47.6. Epilogue and tail calls

An epilogue:

1. Discards active dynamic storage by restoring `SP` from `r3`, when a frame pointer is used.
2. Releases fixed local and spill storage.
3. Restores saved registers and the entry `SP`.
4. Executes `RET`.

Mandatory tail-call support is limited to calls that:

- Use the same calling convention.
- Pass no stack arguments.
- Do not require a new hidden result pointer.
- Have restored all callee-saved registers.
- Have fully deallocated the current frame.

An implementation MAY support additional sibling-call cases when it can preserve the caller's existing return record and construct the callee's stack-argument layout correctly.

---

# Part VIII — System ABI

## 48. Service invocation

`SYS service8` invokes the runtime service identified by the unsigned immediate operand.

Every service has an explicit interface consisting of:

- Service identifier.
- Logical arguments and results.
- Fixed physical input and result registers.
- Preserved architectural registers and state.
- Observable side effects.
- Ordering and optimization constraints.

A result register is an explicit definition, not a clobber. “Clobbers nothing else” means that every general-purpose register outside the result, plus `CC` and `SP`, is preserved.

Unsupported service identifiers are invalid instructions.

The assembler exposes the generic machine instruction:

```text
SYS service8
```

LLVM IR SHOULD NOT expose a generic service-number intrinsic. Each supported
service has a typed compiler representation specified in Section 59. Most
services use dedicated target intrinsics. `memcpy`, `memcpy_P`, `memset`, and
`memmove` MAY instead use corresponding generic LLVM memory intrinsics when
those representations preserve the required address spaces and memory
semantics. The comparison, string, and formatted-output services use
dedicated typed target intrinsics because LLVM has no generic intrinsics with
their complete semantics. The display, drawing, and text services also use dedicated typed target
intrinsics because their fixed framebuffer effects, program-space effects,
hidden selected-state dependencies, or externally observable display output
have no generic LLVM representation.

## 49. Defined services

| ID | Name | Inputs | Results | Other clobbers |
|---:|---|---|---|---|
| `0x00` | `debug_putc` | `low8(r4)` | None | None |
| `0x01` | `debug_break` | None | None | None |
| `0x02` | `millis` | None | `r4` | None |
| `0x03` | `millis32` | None | `q2 = r4:r5` | None |
| `0x04-0x0E` | Reserved (former math services) | — | Invalid-secondary trap | — |
| `0x0F` | `memcpy` | `r4 = dst`, `r5 = src`, `r6 = n` | `r4 = dst` | Data-space memory |
| `0x10` | `memcpy_P` | `r4 = dst`, `q3 = src`, `r5 = n` | `r4 = dst` | Data-space memory |
| `0x11` | `memset` | `r4 = dst`, `r5 = val`, `r6 = n` | `r4 = dst` | Data-space memory |
| `0x12` | `memmove` | `r4 = dst`, `r5 = src`, `r6 = n` | `r4 = dst` | Data-space memory |
| `0x13` | `memcmp_P` | `r4 = RAM lhs`, `q3 = program rhs`, `r5 = n` | signed `-1`, `0`, or `+1` in `r4` | Data- and program-space reads |
| `0x14` | `strcmp_P` | `r4 = RAM lhs`, `q3 = program rhs` | signed `-1`, `0`, or `+1` in `r4` | Data- and program-space reads |
| `0x15` | `strlen_P` | `q3 = program string` | `r4 = length` | Program-space reads |
| `0x16` | `strncpy_P` | `r4 = dst`, `q3 = program src`, `r5 = n` | `r4 = dst` | Program-space reads; data-space writes |
| `0x17` | `strncat_P` | `r4 = dst`, `q3 = program src`, `r5 = n` | `r4 = dst` | Data- and program-space reads; data-space writes |
| `0x18` | `memcmp` | `r4 = lhs`, `r5 = rhs`, `r6 = n` | exact signed byte difference in `r4` for RAM operands; `-1`, `0`, or `+1` when an operand is in the AS0 window | Data-space reads; window reads when an operand is in the AS0 window |
| `0x19` | `strcmp` | `r4 = lhs`, `r5 = rhs` | exact signed byte difference in `r4` for RAM operands; `-1`, `0`, or `+1` when an operand is in the AS0 window | Data-space reads; window reads when an operand is in the AS0 window |
| `0x1A` | `strlen` | `r4 = string` | `r4 = length` | Data-space reads |
| `0x1B` | `strncpy` | `r4 = dst`, `r5 = src`, `r6 = n` | `r4 = dst` | Data-space reads and writes |
| `0x1C` | `strncat` | `r4 = dst`, `r5 = src`, `r6 = n` | `r4 = dst` | Data-space reads and writes |
| `0x1D` | `display` | `r4 = clear` | None | Framebuffer reads; optional framebuffer clearing; display output |
| `0x1E` | `draw_sprite_overwrite` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None | Program-space reads; framebuffer reads and writes |
| `0x1F` | `draw_sprite_plus_mask` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None | Program-space reads; framebuffer reads and writes |
| `0x20` | `draw_sprite_self_masked` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None | Program-space reads; framebuffer reads and writes |
| `0x21` | `draw_sprite_erase` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None | Program-space reads; framebuffer reads and writes |
| `0x22` | `set_sprite` | `q2 = sprite` | None | Program-space header read; selected-sprite state update |
| `0x23` | `draw_overwrite` | `r4 = x`, `r5 = y`, `r6 = frame` | None | Selected-sprite and program-space reads; framebuffer reads and writes |
| `0x24` | `draw_plus_mask` | `r4 = x`, `r5 = y`, `r6 = frame` | None | Selected-sprite and program-space reads; framebuffer reads and writes |
| `0x25` | `draw_self_masked` | `r4 = x`, `r5 = y`, `r6 = frame` | None | Selected-sprite and program-space reads; framebuffer reads and writes |
| `0x26` | `draw_erase` | `r4 = x`, `r5 = y`, `r6 = frame` | None | Selected-sprite and program-space reads; framebuffer reads and writes |
| `0x27` | `draw_filled_rect_white` | `r4 = x`, `r5 = y`, `low8(r6) = w`, `low8(r7) = h` | None | Framebuffer reads and writes |
| `0x28` | `draw_filled_rect_black` | `r4 = x`, `r5 = y`, `low8(r6) = w`, `low8(r7) = h` | None | Framebuffer reads and writes |
| `0x29` | `buttons` | None | zero-extended button mask in `r4` | Button input |
| `0x2A` | `idle` | None | None | Processor sleep until the next millisecond tick |
| `0x2B` | `generate_random_seed` | None | `r4` | ADC and Timer0 reads |
| `0x2C` | `save` | `r4 = buffer`, `r5 = size` | None | Buffer read and persistent-storage read, erase, and write |
| `0x2D` | `load` | `r4 = buffer`, `r5 = size` | canonical Boolean in `r4` | Persistent-storage read and buffer write on success |
| `0x2E` | `save_exists` | `r4 = size` | canonical Boolean in `r4` | Persistent-storage read |
| `0x2F` | `vsnprintf` | `r4 = dst`, `r5 = size`, `r6 = RAM format`, `r2 = va_list cursor` | signed count or `-1` in `r4` | Data-space reads and writes; possible program-space reads; the format and `%s` arguments may be AS0 window pointers |
| `0x30` | `vsnprintf_P` | `r4 = dst`, `r5 = size`, `q3 = program format`, `r2 = va_list cursor` | signed count or `-1` in `r4` | Data-space reads and writes; program-space reads |
| `0x31` | `set_text_font` | `q2 = program font` | None | Program-space header read; selected-font state update |
| `0x32` | `set_text_mode` | `low8(r4) = mode` | None | Selected-mode state update |
| `0x33` | `draw_text` | `r4 = x`, `r5 = baseline y`, `r6 = RAM string` | `r4 = final x`, `r5 = final baseline y` | Data-space string read; selected-text and program-space font reads; framebuffer reads and writes |
| `0x34` | `draw_text_P` | `r4 = x`, `r5 = baseline y`, `q3 = program string` | `r4 = final x`, `r5 = final baseline y` | Selected-text, program-space string/font reads; framebuffer reads and writes |
| `0x35` | `draw_textfv` | `r4 = x`, `r5 = baseline y`, `r6 = RAM format`, `r2 = va_list cursor` | `r4 = final x`, `r5 = final baseline y` | Formatted AS0/AS1 reads; selected-text and program-space font reads; framebuffer reads and writes |
| `0x36` | `draw_textfv_P` | `r4 = x`, `r5 = baseline y`, `q3 = program format`, `r2 = va_list cursor` | `r4 = final x`, `r5 = final baseline y` | Formatted AS0/AS1 reads; selected-text and program-space font reads; framebuffer reads and writes |
| `0x37` | `debug_printfv_P` | `q3 = program format`, `r2 = va_list cursor` | signed count or `-1` in `r4` | Formatted AS0/AS1 reads; `%n` AS0 writes; observable debug output |
| `0x38` | `audio` | `low8(r7) = command`; command-specific `r4-r6` | Status command: zero-extended bit mask in `r4`; otherwise none | Program-space song and tone-sequence reads, data-space tone-sequence reads; hidden audio state and speaker output |
| `0x39` | `send_display_command` | `low8(r4) = command` | None | Observable display command |
| `0x3A` | `get_system_width` | None | Width in `r4` | System query |
| `0x3B` | `get_system_height` | None | Height in `r4` | System query |
| `0x3C` | `get_system_display_type` | None | Display type in `r4` | System query |
| `0x3D` | `debug_printfv` | `r6 = RAM format`, `r2 = va_list cursor` | signed count or `-1` in `r4` | AS0 format/argument reads, including window format and `%s` pointers, indirect AS0/AS1 reads, `%n` AS0 writes; observable debug output |
| `0x3E` | `draw_tilemap` | `r4 = x`, `r5 = y`, `r6 = map`, `r7 = rows << 8 \| cols`, `r2 = stride`, `r0 = flags` | None | Data-space (RAM or window) map, selected-sprite and program-space reads; framebuffer reads and writes |
| `0x3F` | `eeprom_program` | Prepared native EEPROM controller registers | None | Starts an internal EEPROM write |
| `0x40-0xFF` | Reserved | — | — | Invalid-secondary trap |

Every defined service preserves:

```text
CC
SP
every general-purpose register not listed as a result
```

An input-only service register is preserved. Guest math functions use the
ordinary C ABI, including its call-clobbered registers and `CC`.

### 49.1. `debug_putc`

Encoding:

```text
D7 00
```

Input:

```text
low8(r4) = byte to emit
```

The service emits one byte to the implementation-defined debug output stream.

The service reads only `low8(r4)`. It preserves the complete value of `r4`, including `high8(r4)`, and preserves every other architectural register and state item.

The output operation is externally observable. It MUST NOT be removed, duplicated, speculated, combined with another call, or reordered across another observable system service.

### 49.2. `debug_break`

Encoding:

```text
D7 01
```

Inputs and results:

```text
none
```

The service requests a debugger or simulator breakpoint. An implementation may stop execution and later resume at the following instruction.

The service preserves all general-purpose registers, `CC`, and `SP`.

The breakpoint is externally observable. It MUST remain at its program-order position and MUST NOT be removed, duplicated, speculated, or commoned.

### 49.3. `millis`

Encoding:

```text
D7 02
```

Input:

```text
none
```

Result:

```text
r4 = low16(elapsed_milliseconds)
```

`elapsed_milliseconds` is an implementation-maintained unsigned millisecond counter whose epoch is runtime startup. The result wraps modulo `2^16`.

The service defines the complete 16-bit `r4` register and preserves `r5-r7`, `r0-r3`, `CC`, and `SP`.

Each invocation observes the current timer state. Calls MUST NOT be removed, duplicated, speculated, common-subexpression eliminated, or hoisted from their program-order position.

### 49.4. `millis32`

Encoding:

```text
D7 03
```

Input:

```text
none
```

Result:

```text
q2 = r4:r5 = low32(elapsed_milliseconds)
```

The result wraps modulo `2^32`.

The service defines the complete 32-bit pair `q2`, and therefore defines both `r4` and `r5`. It preserves `r6-r7`, `r0-r3`, `CC`, and `SP`.

Each invocation observes the current timer state. Calls MUST NOT be removed, duplicated, speculated, common-subexpression eliminated, or hoisted from their program-order position.

### 49.5. Retired floating-point math services

`SYS 0x04-0x0E` are reserved and enter the invalid-secondary trap. Rebuild
applications that used them or the former `FF` math instructions with the
matching compiler and runtime.

The runtime provides `sqrtf`, `sinf`, `cosf`, `atan2f`, `tanf`, `expf`, `logf`,
`log2f`, `log10f`, `exp2f`, `expm1f`, `log1pf`, `cbrtf`, `asinf`, `acosf`,
`ldexpf`, `frexpf`, `modff`, `nextafterf`, `powf`, `hypotf`, `fmodf`, `truncf`, `floorf`, `ceilf`,
`roundf`, `fmaf`, `fminf`, and `fmaxf` as ordinary C ABI functions. Angles are radians;
`atan2f` returns an angle in `[-pi, +pi]`. Math errors are reported through
`errno` (`math_errhandling == MATH_ERRNO`); no floating-point exception state
is exposed. NaN result payloads are unspecified. `fmodf` has
the sign of its first operand and computes the mathematical remainder with
quotient truncated toward zero, without forming an overflowing float quotient.

`math.h` also provides `fpclassify`, `isfinite`, `isinf`, `isnan`, `isnormal`,
`signbit`, and the six C99 ordered/unordered comparison macros. Their arguments
are evaluated once. Classification uses native 16-bit integer bit tests
and sign extraction; comparisons use FCMP. AVM float, double, and long double
are all binary32. All C99 real math functions also have standard unsuffixed
`double` and `l`-suffixed `long double` entry points with correctly typed
parameters and results. These adapters reuse the float kernels, including their
`errno` behavior; `modf` and `modfl` copy the integral output through a float
local rather than aliasing a differently typed pointer. `float_t` and `double_t`
follow `FLT_EVAL_METHOD`. The header retains wider types when compiled for a host.
Signaling NaNs are classified without requiring floating-point exceptions.
`frexpf`, `modff`, and `nextafterf` use exact representation operations;
`ldexpf` shares `scalbnf` and its ties-to-even gradual underflow. See the
[math runtime](../runtime/lib/math/README.md) for algorithms, accuracy policy,
and measured costs.

### 49.6. `memcpy`

Encoding:

```text
D7 0F
```

C interface and fixed service-register assignment:

```c
void *memcpy(void *dst, void const *src, uint16_t n);
```

```text
r4 = dst
r5 = src
r6 = n
```

The service copies exactly `n` bytes from data-space addresses `src` through
`src+n-1` to data-space addresses `dst` through `dst+n-1`, in increasing
address order. If `n` is zero, it performs no memory access. As for the C
`memcpy` function, behavior is undefined when the source and destination
objects overlap. The caller must provide valid source and destination ranges;
otherwise behavior is undefined.

The result is the original `dst` value in `r4`. The service preserves the
bit patterns of `r4`, `r5`, and `r6`, so `r4` simultaneously serves as the
first input and the result. It also preserves `r0-r3`, `r7`, `CC`, and `SP`.

### 49.7. `memcpy_P`

Encoding:

```text
D7 10
```

C interface and fixed service-register assignment:

```c
void *memcpy_P(
    void *dst,
    void const __attribute__((address_space(1))) *src,
    uint16_t n);
```

```text
r4 = dst
q3 = src
r5 = n
```

The logical source address is `q3[23:0]`; the service ignores `q3[31:24]`.
The service copies exactly `n` bytes from program-space addresses `src` through
`src+n-1` to data-space addresses `dst` through `dst+n-1`, in increasing
address order. If
`n` is zero, it performs no program- or data-space memory access. The caller
must provide valid source and destination ranges; otherwise behavior is
undefined.

The result is the original `dst` value in `r4`. The service preserves the bit
patterns of `r4`, `q3`, and `r5`, so `r4` simultaneously serves as the first
input and the result. It also preserves `r0-r3`, `CC`, and `SP`.

The physical service-register order is independent of the source-language
parameter order. Compilers retain the conventional C signature
`(dst, src, n)` while assigning `n` to `r5` and `src` to `q3` when selecting
`SYS 0x10`.


### 49.8. `memset`

Encoding:

```text
D7 11
```

C interface and fixed service-register assignment:

```c
void *memset(void *dst, int16_t val, uint16_t n);
```

```text
r4 = dst
r5 = val
r6 = n
```

The fill byte is:

```text
fill = low8(r5)
```

The service writes `fill` to exactly `n` consecutive data-space bytes at
addresses `dst` through `dst+n-1`, in increasing address order. Bits `15:8` of
`val` do not affect the bytes written. If `n` is zero, the service performs no
memory access. The caller must provide a valid destination range; otherwise
behavior is undefined.

The result is the original `dst` value in `r4`. The service preserves the bit
patterns of `r4`, `r5`, and `r6`, so `r4` simultaneously serves as the first
input and the result and the complete original `val` and `n` remain available
after the service. It also preserves `r0-r3`, `r7`, `CC`, and `SP`.


### 49.9. `memmove`

Encoding:

```text
D7 12
```

C interface and fixed service-register assignment:

```c
void *memmove(void *dst, void const *src, uint16_t n);
```

```text
r4 = dst
r5 = src
r6 = n
```

The service copies exactly `n` bytes from the data-space source range to the
data-space destination range with the semantics of copying through a temporary
array, so overlapping ranges are supported.

If `n` is zero or `dst == src`, the service performs no memory access.

Otherwise, copying proceeds as follows:

```text
if dst < src or dst - src >= n:
    copy forward:
        for i = 0 .. n-1:
            mem8[dst+i] = mem8[src+i]
else:
    copy backward:
        for i = n-1 .. 0:
            mem8[dst+i] = mem8[src+i]
```

Equivalently, backward copying is used exactly when:

```text
dst > src and dst - src < n
```

The caller must provide valid source and destination ranges of `n` bytes;
otherwise behavior is undefined. The valid ranges must not wrap around the
16-bit data address space.

The result is the original `dst` value in `r4`. The service preserves the bit
patterns of `r4`, `r5`, and `r6`, so `r4` simultaneously serves as the first
input and the result. It also preserves `r0-r3`, `r7`, `CC`, and `SP`.


### 49.10. `memcmp_P`

Encoding:

```text
D7 13
```

C interface and fixed service-register assignment:

```c
int memcmp_P(
    void const *lhs,
    void const __attribute__((address_space(1))) *rhs,
    uint16_t n);
```

```text
r4 = lhs
q3 = rhs
r5 = n
```

The logical program address is `q3[23:0]`; the service ignores
`q3[31:24]`. For `i` from zero upward, the service compares
`unsigned(mem8[lhs+i])` with `unsigned(prog8[rhs+i])`. It stops at the first
mismatch or after exactly `n` equal bytes. It returns `-1`, `0`, or `+1` in
`r4` according to whether the first differing RAM byte is less than, equal to,
or greater than the program byte. The magnitude of a nonzero result is not the
byte difference.

If `n` is zero, the result is zero and the service performs no memory access.
The caller must provide valid readable ranges of `n` bytes in the respective
address spaces; otherwise behavior is undefined. The service preserves `q3`,
`r5`, `r0-r3`, `r6`, `CC`, and `SP`.

### 49.11. `strcmp_P`

Encoding:

```text
D7 14
```

C interface and fixed service-register assignment:

```c
int strcmp_P(
    char const *lhs,
    char const __attribute__((address_space(1))) *rhs);
```

```text
r4 = lhs
q3 = rhs
```

The logical program address is `q3[23:0]`; the service ignores
`q3[31:24]`. The service compares corresponding bytes as unsigned
characters. It stops at the first mismatch or when equal zero bytes are found.
It returns `-1`, `0`, or `+1` in `r4` according to the ordering of the first
differing bytes. A nonzero result need not equal their arithmetic difference.
Both pointers must identify readable NUL-terminated strings; otherwise behavior
is undefined. The service preserves `q3`, `r0-r3`, `r5`, `CC`, and `SP`.

### 49.12. `strlen_P`

Encoding:

```text
D7 15
```

C interface and fixed service-register assignment:

```c
uint16_t strlen_P(
    char const __attribute__((address_space(1))) *src);
```

```text
q3 = src
```

The logical program address is `q3[23:0]`; the service ignores
`q3[31:24]`. The service returns in `r4` the number of consecutive nonzero
program-space bytes before the first zero byte. The terminating zero is
not included. The source must identify a readable NUL-terminated string whose
length is representable in `uint16_t`; otherwise behavior is undefined. The
service preserves `q3`, `r0-r3`, `r5`, `CC`, and `SP`.

### 49.13. `strncpy_P`

Encoding:

```text
D7 16
```

C interface and fixed service-register assignment:

```c
char *strncpy_P(
    char *dst,
    char const __attribute__((address_space(1))) *src,
    uint16_t n);
```

```text
r4 = dst
q3 = src
r5 = n
```

The logical program address is `q3[23:0]`; the service ignores
`q3[31:24]`. The service copies at most `n` bytes from program space to data
space. If a source zero byte is encountered before `n` bytes have
been written, that zero is copied and every remaining destination byte through
`dst+n-1` is set to zero. If no source zero occurs in the first `n` bytes,
exactly `n` bytes are copied and no terminating zero is added.

If `n` is zero, no memory is accessed. Source and destination ranges must be
valid and must not overlap through any implementation-defined aliasing of the
address spaces. The result is the original `dst` in `r4`. The service preserves
`q3`, `r5`, `r0-r3`, `r6`, `CC`, and `SP`.

### 49.14. `strncat_P`

Encoding:

```text
D7 17
```

C interface and fixed service-register assignment:

```c
char *strncat_P(
    char *dst,
    char const __attribute__((address_space(1))) *src,
    uint16_t n);
```

```text
r4 = dst
q3 = src
r5 = n
```

The logical program address is `q3[23:0]`; the service ignores
`q3[31:24]`. If `n` is nonzero, the service locates the terminating zero of the
data-space destination, appends at most `n` nonzero source
characters, and writes one terminating zero. A source zero encountered within
the bound is copied as the terminator; otherwise the service writes an
additional zero after the `n` copied characters. If `n` is zero, the service
performs no memory access and returns `dst`.

For nonzero `n`, `dst` must identify a writable NUL-terminated string with
space for the appended bytes and terminator, and `src` must be readable through
the first zero or the first `n` bytes, whichever comes first. The objects must
not overlap. The result is the original `dst` in `r4`. The service preserves
`q3`, `r5`, `r0-r3`, `r6`, `CC`, and `SP`.

### 49.15. `memcmp`

Encoding:

```text
D7 18
```

C interface and fixed service-register assignment:

```c
int memcmp(void const *lhs, void const *rhs, uint16_t n);
```

```text
r4 = lhs
r5 = rhs
r6 = n
```

The service compares corresponding bytes as unsigned values until the first
mismatch or until `n` bytes have compared equal. It returns the exact signed
16-bit value

```text
unsigned(mem8[lhs+i]) - unsigned(mem8[rhs+i])
```

for the first mismatching index `i`, or zero when all `n` bytes compare equal.
The possible result range is `-255..+255`. If `n` is zero, the result is zero
and no memory is accessed. The caller must provide valid readable ranges of
`n` bytes. The service preserves `r5`, `r6`, `r0-r3`, `r7`, `CC`, and `SP`.

### 49.16. `strcmp`

Encoding:

```text
D7 19
```

C interface and fixed service-register assignment:

```c
int strcmp(char const *lhs, char const *rhs);
```

```text
r4 = lhs
r5 = rhs
```

The service compares corresponding bytes as unsigned characters. It returns
the exact signed 16-bit difference of the first unequal bytes, in the range
`-255..+255`, or zero when both strings reach equal zero bytes. Both inputs
must be readable NUL-terminated strings. The service preserves `r5`, `r0-r3`,
`r6-r7`, `CC`, and `SP`.

### 49.17. `strlen`

Encoding:

```text
D7 1A
```

C interface and fixed service-register assignment:

```c
uint16_t strlen(char const *src);
```

```text
r4 = src
```

The service returns in `r4` the number of consecutive nonzero data-space bytes
before the first zero byte. The terminator is not included. The input must be a
readable NUL-terminated string. The service preserves `r0-r3`, `r5-r7`, `CC`,
and `SP`.

### 49.18. `strncpy`

Encoding:

```text
D7 1B
```

C interface and fixed service-register assignment:

```c
char *strncpy(char *dst, char const *src, uint16_t n);
```

```text
r4 = dst
r5 = src
r6 = n
```

The service has the standard bounded-copy semantics described for `strncpy_P`,
with both source and destination in data space. If `n` is zero, no memory is
accessed. Source and destination objects must not overlap. The result is the
original `dst` in `r4`. The service preserves `r5`, `r6`, `r0-r3`, `r7`, `CC`,
and `SP`.

### 49.19. `strncat`

Encoding:

```text
D7 1C
```

C interface and fixed service-register assignment:

```c
char *strncat(char *dst, char const *src, uint16_t n);
```

```text
r4 = dst
r5 = src
r6 = n
```

The service has the bounded-append semantics described for `strncat_P`, with
both strings in data space. If `n` is zero, it performs no memory access and
returns `dst`. For nonzero `n`, the destination must have space for the
appended characters and one terminator. The source and destination objects must
not overlap. The result is the original `dst` in `r4`. The service preserves
`r5`, `r6`, `r0-r3`, `r7`, `CC`, and `SP`.

### 49.20. `display`

Encoding:

```text
D7 1D
```

C interface and fixed service-register assignment:

```c
void display(bool clear);
```

```text
r4 = clear
```

The service updates the configured physical display from the complete
1,024-byte framebuffer at data-space addresses `0x0500-0x08FF`. The bytes are
interpreted using the conventional framebuffer mapping from Section 10.

The logical clear value is:

```text
clear = (low8(r4) != 0)
```

Bits `15:8` of `r4` do not affect the operation. The complete original bit
pattern of `r4` is preserved.

For every framebuffer byte, the value present when the service reads that byte
is transferred to the display. If `clear` is false, the framebuffer is not
modified. If `clear` is true, each framebuffer byte is set to zero after its
display value has been captured. Therefore, when the service returns:

- the physical display shows the framebuffer image that existed when the
  service processed it; and
- the complete framebuffer contains zero when `clear` is true.

The configured display controller may be SSD1306, SSD1309, or SH1106. Controller
commands, transfer ordering, and physical bus timing are implementation details;
all supported controllers provide the same architectural framebuffer and clear
semantics.

Display output is externally observable. The service MUST NOT be removed,
duplicated, speculated, commoned, or reordered across another display update or
across a framebuffer access that could change the image it observes. The
service preserves every general-purpose register, `CC`, and `SP`.

### 49.21. Sprite selection and drawing services

Encodings:

| ID | Encoding | Service |
|---:|---|---|
| `0x1E` | `D7 1E` | `draw_sprite_overwrite` |
| `0x1F` | `D7 1F` | `draw_sprite_plus_mask` |
| `0x20` | `D7 20` | `draw_sprite_self_masked` |
| `0x21` | `D7 21` | `draw_sprite_erase` |
| `0x22` | `D7 22` | `set_sprite` |
| `0x23` | `D7 23` | `draw_overwrite` |
| `0x24` | `D7 24` | `draw_plus_mask` |
| `0x25` | `D7 25` | `draw_self_masked` |
| `0x26` | `D7 26` | `draw_erase` |

The four `draw_sprite_*` services take an explicit program-space sprite pointer:

```text
r4 = signed 16-bit x coordinate
r5 = signed 16-bit y coordinate
q1 = program-space sprite pointer
r6 = unsigned 16-bit frame index
```

The logical sprite address is `q1[23:0]`; bits `q1[31:24]` are ignored.
These services preserve the complete original bit patterns of `r4`, `r5`,
`q1`, and `r6`, and preserve every other general-purpose register, `CC`, and
`SP`. An explicit-pointer draw does not change the selected-sprite state.

`set_sprite` uses:

```text
q2 = program-space sprite pointer
```

The logical sprite address is `q2[23:0]`; bits `q2[31:24]` are ignored.
`set_sprite` reads the two-byte sprite header immediately and selects that
sprite for later cached-pointer drawing. It does not read or modify the
framebuffer. It preserves the complete original `q2` bit pattern and every
other general-purpose register, `CC`, and `SP`.

The four shorter `draw_*` services use the most recently selected sprite:

```text
r4 = signed 16-bit x coordinate
r5 = signed 16-bit y coordinate
r6 = unsigned 16-bit frame index
```

They preserve the complete original bit patterns of `r4`, `r5`, and `r6`, and
preserve every other general-purpose register, `CC`, and `SP`. Runtime startup
has no selected sprite. Until `set_sprite` is invoked, cached-pointer draws are
no-ops. A later `set_sprite` replaces the previous selection. The selected
sprite is runtime-private state and is not addressable as ordinary AVM data
memory.

The program-space sprite object begins with a two-byte header:

```text
sprite[0] = width in pixels, as an unsigned byte
sprite[1] = height in pixels, as an unsigned byte
sprite[2] = first byte of frame zero
```

Let:

```text
pages        = (height + 7) >> 3
             = ceil(height / 8)
bitmapStride = width * pages
```

The overwrite, self-masked, and erase formats use `bitmapStride` bytes per
frame. Frame bytes are page-major: page zero contains `width` consecutive
column bytes, followed by page one, and so on. Bit `b` of the byte for source
column `sx` and source page `sp` represents source pixel `(sx, 8*sp+b)`.

When `height` is not divisible by eight, bits in the final source page whose
source row is greater than or equal to `height` are padding. Their requirements
depend on the drawing mode:

| Mode | Services | Final-page padding requirement |
|---|---|---|
| Overwrite | `draw_sprite_overwrite`, `draw_overwrite` | Padding bits may have any value; the service ignores them. |
| Self-masked | `draw_sprite_self_masked`, `draw_self_masked` | Every padding bit MUST be zero. |
| Erase | `draw_sprite_erase`, `draw_erase` | Every padding bit MUST be zero. |

The plus-mask format uses an interleaved image byte followed by a mask byte for
each source column. For every image/mask pair in the selected frame:

```text
imageByte & ~maskByte = 0
```

Thus an image bit may be set only where the corresponding mask bit is set. When
`height` is not divisible by eight, every padding bit in both the final-page
image byte and its corresponding mask byte MUST be zero. Its frame stride is:

```text
plusMaskStride = 2 * bitmapStride
```

For an explicit-pointer draw, `sprite` is the logical value in `q1`. For a
cached-pointer draw, `sprite` is the most recently selected logical pointer and
`width` and `height` are the header values captured by `set_sprite`. The
selected frame begins at:

```text
frameBase = low24(sprite + 2 + frame * frameStride)
```

where `frameStride` is `bitmapStride` for the single-plane modes and
`plusMaskStride` for the plus-mask mode. An explicit-pointer draw requires a
valid two-byte header and complete selected frame. `set_sprite` requires a
valid readable two-byte header, and each later cached-pointer draw requires a
complete selected frame for the cached dimensions and requested mode. The
selected frame must satisfy the padding and plus-mask restrictions above.
Violating those requirements is an invalid service invocation. The header and
selected frame ranges must not wrap the 24-bit program address space.

The sprite rectangle is positioned with its upper-left source pixel at signed
coordinates `(x,y)` and is clipped to the framebuffer rectangle:

```text
0 <= destination x < 128
0 <= destination y < 64
```

Pixels outside the framebuffer are ignored. A zero-width or zero-height sprite,
or a sprite whose rectangle does not intersect the framebuffer, leaves the
framebuffer unchanged. Drawing never modifies framebuffer pixels outside the
clipped sprite rectangle.

For each visible source pixel, let `d` be the original framebuffer bit, `s` the
source image bit, and, for the plus-mask format, `m` the source mask bit. The
new framebuffer bit is:

```text
overwrite:   s
plus-mask:   (d & !m) | (s & m)
self-masked: d | s
erase:       d & !s
```

The explicit-pointer drawing services read the program-space header and
selected frame. The cached-pointer drawing services read the selected-sprite
state and the selected frame; they do not reread the header. All eight drawing
services read and write the fixed framebuffer at `0x0500-0x08FF`. None updates
the physical display; a later `display` service transfers the modified
framebuffer.

The selected-sprite state imposes an ordering dependency. `set_sprite` MUST NOT
be duplicated, speculated, commoned, or reordered across another `set_sprite`
or a cached-pointer draw. A cached-pointer draw MUST NOT be reordered across a
`set_sprite` that may determine its selected sprite. An explicit-pointer draw
has no selected-state effect and may be reordered relative to `set_sprite` only
when all program-space, framebuffer, and other observable dependencies permit
it.

Framebuffer writes are observable program memory effects. A drawing service
MUST NOT be removed when its writes may be observed and MUST NOT be speculated
or reordered across an access that may alias the framebuffer. It may be
reordered relative to provably disjoint data-space memory only when its
program-space read, selected-state dependencies, and all other observable
service constraints are preserved.

#### 49.21.1. Tile map drawing

Encoding:

| ID | Encoding | Service |
|---:|---|---|
| `0x3E` | `D7 3E` | `draw_tilemap` |

Inputs:

```text
r0 = flags
r2 = stride, in map entries, from the start of one map row to the next
r4 = signed 16-bit x coordinate of the first tile
r5 = signed 16-bit y coordinate of the first tile
r6 = address-space-zero address of the first map entry
r7 = rows << 8 | cols
```

| Flag bits | Meaning |
|---|---|
| `7:0` | Drawing mode: 0 overwrite, 1 plus-mask, 2 self-masked, 3 erase. Other values are invalid. |
| `8` | Map entries are little-endian 16-bit values; otherwise they are bytes. |
| `9` | An all-ones entry (`0xFF`, or `0xFFFF` for 16-bit entries) is not drawn. |
| `15:10` | Reserved; MUST be zero. |

The service draws a window of `rows` by `cols` map entries with the selected
sprite. Let `size` be the entry size in bytes and `width` and `height` the
selected sprite's header values. For each row `r` from zero to `rows - 1`:

```text
rowY = (y + r * height) mod 65536
if signed16(rowY) >= 64: the service ends
for c from 0 to cols - 1:
    address = (r6 + (r * stride + c) * size) mod 65536
    entry   = the size-byte value at address, zero-extended
    if flag bit 9 is set and entry is all ones: continue
    draw frame entry at ((x + c * width) mod 65536, rowY) as the
    cached-pointer draw of the selected mode
```

Because `stride * size` is added modulo 65536, a stride of `65536 - n` steps `n`
entries backwards, and a stride smaller than `cols` makes rows overlap. Every
entry of a visited row is read, including entries of tiles outside the
framebuffer. Each entry must be readable address-space-zero data: either RAM or
an object in the AS0 flash window (section 9.1). Entry values are frame indices;
each drawn frame must satisfy the requirements of the drawing mode in this
section. Clipping and pixel results are those of the cached-pointer draws. A
`rows` or `cols` of zero, an unselected sprite, or a zero sprite dimension leaves
the framebuffer unchanged.

The service preserves every general-purpose register, including its inputs, and
`CC` and `SP`. It reads the map, the selected-sprite state and the selected
frames, and reads and writes the fixed framebuffer. It does not modify the
selected sprite or update the physical display. The ordering rules of the
cached-pointer draws apply: it MUST NOT be reordered across a `set_sprite` that
may determine its sprite, and MUST NOT be removed when its framebuffer writes may
be observed, or speculated or reordered across an access that may alias the
framebuffer or the map.

### 49.22. Filled rectangle drawing services

Encodings:

| ID | Encoding | Service |
|---:|---|---|
| `0x27` | `D7 27` | `draw_filled_rect_white` |
| `0x28` | `D7 28` | `draw_filled_rect_black` |

Both services use the same fixed service-register assignment:

```text
r4       = signed 16-bit x coordinate
r5       = signed 16-bit y coordinate
low8(r6) = unsigned 8-bit width
low8(r7) = unsigned 8-bit height
```

Bits `15:8` of `r6` and `r7` do not affect the operation. Both services
preserve the complete original bit patterns of `r4-r7`, including those ignored
high bytes, and preserve `r0-r3`, `CC`, and `SP`.

Let `x`, `y`, `w`, and `h` denote the input values above. The logical rectangle
uses half-open mathematical-integer bounds:

```text
x <= px < x + w
y <= py < y + h
```

The additions in those bounds are mathematical additions for clipping
purposes; they do not wrap at 8 or 16 bits. The rectangle is clipped to the
framebuffer pixel range:

```text
0 <= px < 128
0 <= py < 64
```

If `w` or `h` is zero, or if the logical rectangle does not intersect the
framebuffer, the framebuffer is unchanged.

For every pixel within the clipped rectangle:

```text
draw_filled_rect_white: framebuffer pixel = 1
draw_filled_rect_black: framebuffer pixel = 0
```

Every framebuffer pixel outside the clipped rectangle is unchanged. The
services read and write the fixed framebuffer at data-space addresses
`0x0500-0x08FF`, using the pixel mapping from Section 10. They do not read
program space, modify selected-sprite state, or update the physical display. A
later `display` service transfers the modified framebuffer to the display.

The framebuffer writes are observable program memory effects. A filled-
rectangle service MUST NOT be speculated or reordered across an access that may
alias the framebuffer. It MAY be removed only when all affected framebuffer
writes are proven dead. It MAY be reordered relative to provably disjoint
memory when all program-order dependencies and observable-service constraints
remain satisfied.

### 49.23. `buttons`

Encoding:

```text
D7 29
```

Inputs:

```text
none
```

Result:

```text
r4 = zero_extend16(buttonMask)
```

The returned active-button mask uses the canonical Arduboy bit assignments:

| Button | Mask |
|---|---:|
| Up | `0x80` |
| Right | `0x40` |
| Left | `0x20` |
| Down | `0x10` |
| A | `0x08` |
| B | `0x04` |

A set bit denotes a currently pressed button. Simultaneous presses are combined
with bitwise OR. Bits `1:0` are zero. The complete high byte of `r4` is zero,
regardless of the ordinary ABI rule for an `uint8_t` function result.

The service observes evolving external input state. It MUST NOT be treated as a
constant, speculated, or common-subexpression eliminated across an operation
that may allow button state to change.

### 49.24. `idle`

Encoding:

```text
D7 2A
```

Inputs and results:

```text
none
```

The service resumes guest execution at the following AVM instruction after
the next millisecond clock tick. The interpreter arms idle sleep with
interrupts enabled. Timer0 advances the clock and clears the sleep-enable bit
on each tick. If Timer0 fires before `SLEEP`, the instruction falls through.
Other interrupts can run while the guest waits. If sleep is still armed when
an interrupt returns, the interpreter goes back to sleep. It services pending
audio ticks before it resumes guest execution.

The runtime's `avm_wait_frame()` uses `idle` between deadline checks. It waits
for the configured frame rate or duration and records the new frame start.
If the frame is already due, it returns immediately.

The service is an observable scheduling and power-management point. It MUST NOT
be removed, duplicated, speculated, or reordered across another observable
system service.

### 49.25. `generate_random_seed`

Encoding:

```text
D7 2B
```

Inputs:

```text
none
```

Result:

```text
r4 = low16(adcReading + timer0Counter)
```

`adcReading` is one conversion from the platform random-seed ADC input.
`timer0Counter` is the unsigned eight-bit Timer0 counter sampled after that
conversion. The addition is unsigned modulo `2^16`.

The service reads evolving hardware state and MUST NOT be constant-folded,
common-subexpression eliminated, speculated, or duplicated.

### 49.26. Persistent save services

Encodings:

| ID | Encoding | Service |
|---:|---|---|
| `0x2C` | `D7 2C` | `save` |
| `0x2D` | `D7 2D` | `load` |
| `0x2E` | `D7 2E` | `save_exists` |

Both `save` and `load` take a data pointer in `r4` and an unsigned byte
count in `r5`. `save_exists` takes the byte count in `r4`. `save` has no
result. `load` and `save_exists` return a canonical Boolean in all 16 bits
of `r4`.

The full half-open buffer range `[buffer, buffer + size)` must lie in guest
RAM at `[0x0100, 0x0A00)`. An invalid buffer, an unavailable save sector,
or a zero size makes `save` a no-op and `load` return false.
`save_exists` returns false for an unavailable save sector or a size outside
1 through 2304 bytes.

#### Persistent record format

The 4,096-byte FX save sector contains an append-only log. Each record starts
with a little-endian 16-bit size followed by that many payload bytes. A record
matches when its stored size equals the requested byte count. The last two
bytes of the sector remain erased, so a record must end at or before offset
4094, exclusive.

#### `save`

`save` scans matching records from sector offset zero and appends the buffer
contents at the first erased header with sufficient space. If the next
header is programmed with a different size or the record would exceed the
limit, the service erases the sector and writes at offset zero. Programming
splits at 256-byte flash-page boundaries. The service waits for flash
operations to finish before returning.

#### `load`

`load` copies the newest complete record from the matching prefix into the
given buffer and returns true. If no complete record matches, it returns
false and leaves the buffer unchanged.

#### `save_exists`

`save_exists` tests whether the first record header equals the requested
size. It reads only the header.

These services access externally retained state. Compilers must preserve the
order of persistence calls and of buffer accesses that alias a call's
reads or writes.

### 49.27. Formatted-output services

Encodings:

| ID | Encoding | Service |
|---:|---|---|
| `0x2F` | `D7 2F` | `vsnprintf` |
| `0x30` | `D7 30` | `vsnprintf_P` |
| `0x37` | `D7 37` | `debug_printfv_P` |

C interfaces:

```c
int vsnprintf(
    char *restrict dst,
    size_t size,
    char const *restrict format,
    va_list ap);

int vsnprintf_P(
    char *restrict dst,
    size_t size,
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);

int debug_printfv_P(
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);
```

The fixed service-register assignments are:

```text
vsnprintf:
    r4 = destination data pointer
    r5 = destination size
    r6 = data-space format pointer
    r2 = va_list cursor

vsnprintf_P:
    r4 = destination data pointer
    r5 = destination size
    q3 = program-space format pointer
    r2 = va_list cursor

debug_printfv_P:
    q3 = program-space format pointer
    r2 = va_list cursor
```

For `vsnprintf_P` and `debug_printfv_P`, the logical format address is
`q3[23:0]` and `q3[31:24]` is ignored. Format-address advancement is modulo
`2^24`.

`r2` is the 16-bit data-space address of the next unread variadic argument
byte. The service advances only an internal copy of this cursor. It preserves
the architectural value of `r2` and does not write an updated cursor back to
caller memory.

#### 49.27.1. Destination and return semantics

The two `vsnprintf` services have standard bounded-buffer counting semantics
for the supported format language:

```text
size == 0:
    do not access dst
    produce no stored bytes or terminator

size > 0:
    store at most size-1 formatted bytes
    store one terminating zero byte
```

Truncation does not stop parsing or argument consumption. The successful result
is the number of bytes that would have been written, excluding the terminating
zero, if the destination had been sufficiently large.

AVM `int` is signed 16-bit. A service returns `-1` in `r4` when:

- the required output count exceeds `INT_MAX` (`32767`); or
- the format string contains a byte not accepted by the grammar below.

When `size` is nonzero, the service writes a terminating zero even on either
error. On a format error, bytes emitted before the invalid construct remain in
the destination, subject to the size bound. Count overflow does not change the
bounded writes or termination behavior.

The original `dst` input in `r4` is replaced by the signed result. The two
buffer services preserve `r0-r3`, `r5-r7`, `CC`, and `SP`. They also preserve
the complete input bit patterns of `r2`, `r5`, and the applicable format
register (`r6` or `q3`).

`debug_printfv` (`SYS 0x3D`, encoding `D7 3D`) uses the same formatter and
debug sink as `debug_printfv_P`, with a 16-bit AS0 format pointer in `r6`
and a packed AS0 argument cursor in `r2`. It preserves every architectural
register except the signed 16-bit count/error result in `r4`, as well as CC
and SP. It reads the RAM format and variadic area, can read indirect AS0/AS1
arguments, and can write guest RAM through `%n`. Output goes directly to
`UEDATX`, without guest scratch buffers, static storage, or a second native
formatter workspace. Both FX and FX-C share this implementation.

`debug_printfv_P` emits every formatted byte to the implementation-defined
debug output stream and emits no terminating zero. On success it returns the
number of emitted bytes in `r4`. It returns `-1` under the same invalid-format
and count-overflow conditions as the buffer services. Bytes emitted before an
invalid construct remain observable, and count overflow does not stop output.
The service preserves `r0-r3`, `r5-r7`, `CC`, `SP`, and the complete input bit
patterns of `r2` and `q3`.

All four services read the variadic argument area in data space and may read
additional data-space objects through `%s` and program-space objects through
`%S`. `vsnprintf_P` and `debug_printfv_P` additionally read their formats from
program space. The buffer services write the bounded destination region
described above and may additionally write through `%n` destination pointers.
`debug_printfv_P` may write through `%n` destination pointers despite having no
ordinary output buffer. `%P` formats a program address value and performs no
program-space read.

Debug output is externally observable. `debug_printfv_P` MUST NOT be removed,
duplicated, speculated, combined with another call, or reordered across another
observable debug-output service.

#### 49.27.2. Accepted format grammar

A conversion begins with `%` and, except for `%%`, has this form:

```text
% [flags] [width] [.precision] [length] conversion
```

Accepted components are:

```text
flags:       -  +  space  #  0
width:       decimal digits or *
precision:   . followed by decimal digits, *, or no characters
length:      hh  h  l  ll  j  z  t  L  wN  wfN
conversion:  c  s  S  d  i  u  o  x  X  b  B  p  P  f  F  e  E  g  G  a  A  n
```

`%lc` and `%ls` use AVM's fixed C locale: `wchar_t` is an unsigned byte,
all 256 byte values are representable, and no shift state is required. `%lc`
consumes a promoted two-byte integer and emits its wide-character byte;
`%ls` consumes a two-byte RAM pointer and uses byte precision and field width.
`%S` remains the separate three-byte program-memory string extension.

`%%` emits one literal `%` and consumes no argument. It accepts no flags,
width, precision, or length modifier.

A decimal width or precision is nonnegative. A `*` width or precision consumes
a promoted signed 16-bit `int`:

- a negative width sets the `-` flag and uses the unsigned magnitude of the
  value as the width;
- a negative precision is treated as though precision were omitted;
- `.` with no digits or `*` specifies precision zero.

The `INT16_MIN` dynamic-width case has width `32768`; it is not subject to
signed negation overflow. Repeated flags are permitted and have the same effect
as one occurrence.

The integer conversions `d`, `i`, `u`, `o`, `x`, `X`, `b`, and `B` accept `hh`,
`h`, `l`, `ll`, `j`, `z`, and `t`; `j` has the same 64-bit width as `ll` on AVM.
They also accept `wN` and `wfN` for N = 8, 16, 32, or 64, the C23 exact-width,
minimum-width, and fastest-width spellings. On AVM each fastest type has the
width of the exact type with the same N, so `wN` and `wfN` select the same width.
Floating-point conversions `f`, `F`, `e`, `E`, `g`, `G`, `a`, and `A` accept
the default length, `l`, and `L`. `l` also retains its existing integer use;
`L` is valid only for floating-point conversions. The complete
length/conversion pair is validated before its conversion value is consumed.
Arguments already consumed for `*` width or precision remain consumed if a
later byte makes the conversion invalid.

Any format byte not accepted in the current parser state causes the deterministic
`-1` result described above. This includes a terminating zero before a
conversion is complete, an unsupported conversion, or an unsupported length.
Incomplete `%ll` or `%j`, excess length characters (for example `%llld`),
noninteger pairs such as `%lls`, `%llc`, `%llp`, `%llf`, and `%jf`, and
integer pairs using `L` are invalid. `%n` accepts no flags, width, or
precision. It accepts `hh`, `h`, no length, `l`, `ll`, `j`, `z`, `t`, and the
`wN` and `wfN` forms for N = 8, 16, 32, or 64; `L` is invalid. Invalid `%n`
syntax is rejected before its destination
pointer is read.
A `wN` or `wfN` modifier with another N, with no N or a leading zero, or with a
conversion other than the integer conversions and `%n` (for example `%w32s`,
`%w16f`, or `%w8c`) is invalid.
The parser does not assign implementation-specific
semantics to an unrecognized form.

#### 49.27.3. Variadic argument representation

All values are read consecutively from the packed variadic area with one-byte
alignment and no implicit gaps:

| Format use | Bytes consumed |
|---|---:|
| `*` width or precision | 2 |
| `%c` | 2 |
| Integer conversion with `hh`, `h`, default, `z`, or `t` | 2 |
| Integer conversion with `l` | 4 |
| Integer conversion with `ll` or `j` | 8 |
| Integer conversion with `w8`, `wf8`, `w16`, or `wf16` | 2 |
| Integer conversion with `w32` or `wf32` | 4 |
| Integer conversion with `w64` or `wf64` | 8 |
| Floating-point conversion with default, `l`, or `L` | 4 |
| `%s` data pointer | 2 |
| `%S` program-string pointer | 3 |
| `%p` data pointer | 2 |
| `%P` program pointer | 3 |
| `%n` destination pointer (any valid length) | 2 |

Default argument promotions apply. In particular, `char`, `signed char`,
`unsigned char`, `bool`, `short`, and `unsigned short` arrive as 16-bit
promoted integers. AVM represents `float`, `double`, and `long double` as the
same 32-bit IEEE-754 binary32 value. `%S` and `%P` consume packed
little-endian program pointers:

```text
byte 0 = address bits 7:0
byte 1 = address bits 15:8
byte 2 = address bits 23:16
```

There is no fourth padding byte. A following variadic argument begins
immediately after byte 2.

For `ll`, all eight bytes are little-endian: byte 0 holds bits 7:0 and byte 7
holds bits 63:56. The next argument begins immediately after byte 7, even when
preceded by a three-byte `%P` or `%S` pointer. Neither the explicit `va_list`
interfaces nor the true-variadic builtins insert alignment padding.

#### 49.27.4. Conversion semantics

| Conversion | Argument and result |
|---|---|
| `%%` | Emit one `%`; consume no argument. |
| `%c` | Consume a promoted 16-bit integer and emit its low byte. |
| `%n` | Consume a 16-bit data pointer and store the logical count of previously formatted bytes without emitting output. |
| `%s` | Consume a 16-bit data pointer and emit its NUL-terminated data-space string. |
| `%S` | Consume a packed 24-bit program pointer and emit its NUL-terminated program-space string. |
| `%d`, `%i` | Format a signed decimal integer. |
| `%u` | Format an unsigned decimal integer. |
| `%o` | Format an unsigned octal integer. |
| `%x` | Format an unsigned hexadecimal integer using lowercase digits. |
| `%X` | Format an unsigned hexadecimal integer using uppercase digits. |
| `%b`, `%B` | Format an unsigned binary integer. The digits are `0` and `1`; `%B` only changes the `#` prefix to `0B`. |
| `%p` | Emit `0x` followed by exactly four lowercase hexadecimal digits for a 16-bit data pointer. |
| `%P` | Emit `0x` followed by exactly six lowercase hexadecimal digits for a packed 24-bit program pointer. |
| `%f`, `%F` | Format fixed-point decimal; `%F` uses uppercase special values. |
| `%e`, `%E` | Format exponential decimal. |
| `%g`, `%G` | Select fixed or exponential decimal form. |
| `%a`, `%A` | Format hexadecimal floating point. |

`%p` and `%P` always include the prefix and complete fixed-width digit field,
including for a null pointer. `%P` does not dereference the pointer.

Integer lengths select these effective widths:

| Length | Effective integer width |
|---|---:|
| `hh` | Low 8 bits of a promoted 16-bit argument |
| `h` | 16 bits |
| default | 16 bits |
| `l` | 32 bits |
| `ll` | 64 bits |
| `j` | 64 bits |
| `z` | 16 bits |
| `t` | 16 bits |
| `w8` or `wf8` | Low 8 bits of a promoted 16-bit argument |
| `w16` or `wf16` | 16 bits |
| `w32` or `wf32` | 32 bits |
| `w64` or `wf64` | 64 bits |

For signed `hh` conversions, the selected low byte is interpreted as signed
8-bit. For unsigned `hh` conversions, it is interpreted as unsigned 8-bit. The
`w8` and `wf8` forms behave as `hh`. `w16` and `wf16` behave as `h`, `w32` and
`wf32` as `l`, and `w64` and `wf64` as `ll`, except that `w32` is rejected by
the conversions that accept `l` for other purposes.
Signed magnitude formation correctly handles `INT16_MIN`, `INT32_MIN`, and
`INT64_MIN`. The `ll` and `j` modifiers both select 64 bits for all eight integer
conversions: `d`, `i`, `u`, `o`, `x`, `X`, `b`, and `B`. Signed decimal supports
`INT64_MIN` through `INT64_MAX`; unsigned conversions support zero through
`UINT64_MAX`. All existing integer flags, width, precision, prefix, and
output-count semantics apply equally to 64-bit values and to every formatting
sink.

The nonreentrant native formatter reuses its existing scratch allocation:
the 22-byte reversed integer digit buffer overlaps conversion-local string
state, the RAM-format cursor aliases the mutually exclusive program-format
cursor, and the eight-byte integer magnitude aliases floating-point state.
All integer lengths use one SRAM conversion engine operating on 1, 2, 4, or
8 active bytes. It tests the sign bit of the highest active byte and negates
only those bytes; it does not sign-extend narrower values to eight bytes.
Decimal digits use the existing bytewise divide-by-ten primitive, while octal
and hexadecimal digits use one variable-width right-shift loop. Binary digits
never enter the digit buffer, which a 64-digit result would overflow: the
conversion records the position of the highest set bit as its digit count, and
the emitter reads each digit from the unchanged SRAM value, most significant
bit first.
These aliases add no native SRAM or persistent guest RAM. Integer and float
conversions initialize their own state before use; `%S` retains separate
program-string cursors and never overwrites the active format cursor.

#### 49.27.5. Flags, width, and precision

Field width counts the complete conversion result, including any sign or base
prefix. When the result is shorter than the width, padding is added; a field is
never truncated to its width.

For integer conversions:

- `-` left-adjusts the field and disables `0` width padding.
- `+` emits a plus sign for a nonnegative signed decimal result.
- space emits a leading space for a nonnegative signed decimal result when `+`
  is absent.
- `#` prefixes a nonzero hexadecimal value with `0x` or `0X`, a nonzero binary
  value with `0b` (`%b`) or `0B` (`%B`), and requests an octal leading zero.
- `0` pads between any sign/prefix and the digits when `-` is absent and no
  precision was specified.
- an explicit precision gives the minimum number of digits and disables `0`
  width padding.
- precision zero suppresses the digits for numeric zero, except that alternate
  octal form still emits one zero.

For `%c`, `%s`, `%S`, `%p`, and `%P`, padding is always spaces. `-` selects
trailing rather than leading padding. The other parsed flags do not alter these
conversions. Precision is invalid for `%c`; for `%s` and `%S`, it limits the
maximum number of emitted string bytes; for `%p` and `%P`, it does not change
the fixed digit count.

For `%s` and `%S`, the effective string length is the number of bytes before
the first zero, capped by precision when specified. The service determines that
length before right-aligned output so leading padding is correct. Precision
zero emits an empty string without dereferencing the string pointer. Program-
string pointer advancement for `%S` is modulo `2^24`. The formatter tracks
the full 24-bit string length independently of the 16-bit output counter.
An unbounded `%S` continues to its terminator even after the count overflows.

Formatting is byte-oriented and locale-independent. The supported language has
no positional-argument or locale-specific conversion. `%lc` and `%ls` use
the one-byte wide characters defined in Section 49.27.2. `%n`
stores one byte for `hh`, two bytes for `h`, default, `z`, or `t`, four bytes
for `l`, and eight bytes for `ll` or `j`. Stores are little-endian; wider
stores zero-extend the shared 16-bit count. It counts logical bytes even when
buffer output is truncated or text glyphs are missing, clipped, or invisible.
It is supported by all five formatting services: `vsnprintf`, `vsnprintf_P`,
`debug_printfv_P`, `draw_textfv`, and `draw_textfv_P`.

All sinks share the native `r8:r9` logical output counter. The text glyph
renderer preserves both registers while processing glyphs. `%n` records counts
through the existing successful 16-bit count range. The counter remains
16-bit; exact wide `%n` values after count overflow are not defined here.

#### 49.27.6. Caller requirements and ordering

The caller must provide:

- a valid writable destination of at least `size` bytes when `size != 0`;
- a readable NUL-terminated format string in the required address space;
- variadic arguments whose promoted types and packed sizes match the accepted
  conversion sequence; and
- readable NUL-terminated `%s` and `%S` strings, except that a zero precision
  permits the corresponding pointer not to be dereferenced.

Violating these requirements is undefined behavior. Source and destination
objects must also satisfy the C `restrict` contract of the interface.

The services have no externally observable effect other than their specified
memory accesses. A compiler must preserve ordering relative to data-space or
program-space accesses that may affect bytes read by the service or observe its
destination writes.

### 49.28. Text-state and text-drawing services

Encodings:

| ID | Encoding | Service |
|---:|---|---|
| `0x31` | `D7 31` | `set_text_font` |
| `0x32` | `D7 32` | `set_text_mode` |
| `0x33` | `D7 33` | `draw_text` |
| `0x34` | `D7 34` | `draw_text_P` |
| `0x35` | `D7 35` | `draw_textfv` |
| `0x36` | `D7 36` | `draw_textfv_P` |

The services use target-private selected-font and selected-mode state. This
state is not addressable through ordinary AVM data memory.

#### 49.28.1. Font object format

A font is a packed program-space object beginning with this three-byte header:

```text
font + 0  line_height
font + 1  glyph_first
font + 2  num_glyphs
font + 3  first glyph record; also the glyph-table base
```

All three header fields are unsigned bytes. The glyph table contains exactly
`num_glyphs` consecutive seven-byte records. Record `i` begins at:

```text
glyphTable + 7 * i
```

Each record has this byte layout:

| Byte | Field | Type |
|---:|---|---|
| `0` | `h` | unsigned 8-bit glyph height |
| `1` | `yoff` | signed 8-bit vertical bearing |
| `2` | `w` | unsigned 8-bit glyph width |
| `3` | `xoff` | signed 8-bit horizontal bearing |
| `4` | `image_offset` bits `7:0` | unsigned little-endian 16-bit offset |
| `5` | `image_offset` bits `15:8` | unsigned little-endian 16-bit offset |
| `6` | `xadv` | unsigned 8-bit cursor advance |

The image offset is relative to `glyphTable`, not to the beginning of the
font object or to the glyph record:

```text
glyphImage = low24(glyphTable + image_offset)
```

All bytes of every referenced glyph image MUST lie within the unsigned 64-KiB
relative window beginning at `glyphTable`. Equivalently, for an image of
`imageSize` bytes:

```text
image_offset + imageSize <= 65536
```

This relative-window restriction does not prohibit the corresponding logical
program-space range from crossing a physical or logical 64-KiB address
boundary. Addition of the glyph-table base is performed modulo `2^24`.

The represented character range does not wrap:

```text
glyph_first + num_glyphs <= 256
```

For an input byte `c`, interpreted as unsigned:

```text
if c < glyph_first:
    missing glyph
else:
    index = c - glyph_first
    if index >= num_glyphs:
        missing glyph
    else:
        use glyph[index]
```

A missing glyph has no framebuffer effect and advances the cursor by zero.
There is no implicit replacement glyph.

A nonempty glyph image uses the single-plane page-major format:

```text
pages     = (h + 7) >> 3
imageSize = w * pages
```

For source page `sp`, the image stores `w` consecutive column bytes. Bit `b`
of the byte for source column `sx` represents source pixel:

```text
(sx, 8 * sp + b)
```

When `h` is not divisible by eight, every unused bit in the final source page
MUST be zero. For `w == 0` or `h == 0`, the service reads no image byte and
ignores `image_offset`, but still applies `xadv`.

A corresponding source-language representation may use:

```c
typedef struct __attribute__((packed)) {
    uint8_t h;
    int8_t  yoff;
    uint8_t w;
    int8_t  xoff;
    uint8_t image_offset[2];
    uint8_t xadv;
} avm_font_glyph_t;

typedef struct __attribute__((packed)) {
    uint8_t line_height;
    uint8_t glyph_first;
    uint8_t num_glyphs;
    uint8_t data[]; /* records followed by page-major images */
} avm_font_t;
```

#### 49.28.2. Selected text state

The runtime provides built-in fonts through `<avm.h>`. Select one with
`avm_set_text_font(AVM_FONT_MONOGRAM)`, for example. Each font in the
[ABC built-in font catalog](https://github.com/tiberiusbrown/abc/blob/ec76bf6d6fc3a97381594bdb72ecc6b09c224dcc/docs/builtin_fonts.md)
is available under its name with the `AVM_` prefix. The SDK also provides
`AVM_FONT_5X7`. Each font is a separate runtime archive member.
See the [font notices](../runtime/font-notices.md) for sources and terms.

Runtime startup has no selected font and uses white-transparent mode:

```text
selected font: none
selected mode: 2
```

A zero selected `line_height` is the architectural no-font state. While no
font is selected, all four drawing services leave the framebuffer unchanged,
do not read or parse their string, format, or variadic arguments, and return
the input cursor unchanged.

`set_text_font` uses:

```text
q2[23:0] = program-space font pointer
q2[31:24] ignored
```

A null logical pointer deselects the font without reading program space. For a
nonnull pointer, the service reads the three-byte font header and replaces the
selected-font state. A header whose `line_height` is zero also selects the
no-font state. The caller must keep the complete selected font object readable
for every later draw that uses it. `set_text_font` preserves the complete
original `q2` container and every other general-purpose register, `CC`, and
`SP`.

`set_text_mode` uses:

```text
low8(r4) = mode
```

Bits `15:8` of `r4` are ignored. Accepted values are:

| Value | Name | Per-pixel effect for glyph bit `s` and original framebuffer bit `d` |
|---:|---|---|
| `0` | `AVM_TEXT_OVERWRITE` | result `s` |
| `2` | `AVM_TEXT_WHITE_TRANSPARENT` | result `d | s` |
| `3` | `AVM_TEXT_BLACK_TRANSPARENT` | result `d & !s` |

Any other low-byte value is ignored and leaves the selected mode unchanged.
The complete original `r4` bit pattern and all other architectural state are
preserved.

#### 49.28.3. Cursor and glyph rendering

All four drawing services take a signed 16-bit initial cursor:

```text
r4 = initial cursor x
r5 = initial baseline y
```

They return the final cursor in the same registers:

```text
r4 = final cursor x
r5 = final baseline y
```

The result therefore occupies `q2`, with x in bits `15:0` and baseline y in
bits `31:16`. Both result registers are complete definitions. All other
input-only registers and every unlisted general-purpose register are
preserved, as are `CC` and `SP`.

For an available ordinary glyph:

```text
glyphLeft = cursorX  + sign_extend(glyph.xoff)
glyphTop  = baselineY + sign_extend(glyph.yoff)
```

The bitmap occupies the half-open mathematical rectangle:

```text
glyphLeft <= px < glyphLeft + glyph.w
glyphTop  <= py < glyphTop  + glyph.h
```

It is clipped to the framebuffer rectangle:

```text
0 <= px < 128
0 <= py < 64
```

Pixels outside the framebuffer are ignored. Rendering never changes a pixel
outside the clipped glyph bitmap rectangle. Overwrite mode does not implicitly
clear the glyph's advance cell or the font's line-height cell.

After every available non-newline glyph, whether visible, empty, or completely
clipped:

```text
cursorX = low16(cursorX + glyph.xadv)
```

Only byte `0x0A` (`'\n'`) has control meaning:

```text
cursorX   = initialX
baselineY = low16(baselineY + line_height)
```

Every other emitted byte, including carriage return and a zero byte produced
by `%c`, undergoes ordinary glyph lookup. Raw-string terminating zero bytes
end their source and are not emitted. Cursor arithmetic is modulo `2^16`; the
resulting bit patterns are interpreted as signed coordinates for clipping.

#### 49.28.4. Raw text services

`draw_text` uses:

```text
r4 = initial x
r5 = initial baseline y
r6 = data-space NUL-terminated string
```

`draw_text_P` uses:

```text
r4 = initial x
r5 = initial baseline y
q3 = program-space NUL-terminated string
```

For `draw_text_P`, the logical string address is `q3[23:0]`, bits
`q3[31:24]` are ignored, and address advancement is modulo `2^24`.

The service consumes consecutive nonzero source bytes and renders them in
order. The terminating zero is read as the terminator but is not passed to
glyph lookup. The caller must supply a readable NUL-terminated string in the
specified address space. `draw_text` preserves `r6`; `draw_text_P` preserves
the complete original `q3` container.

#### 49.28.5. Formatted text services

`draw_textfv` uses:

```text
r4 = initial x
r5 = initial baseline y
r6 = data-space format pointer
r2 = va_list cursor
```

`draw_textfv_P` uses:

```text
r4 = initial x
r5 = initial baseline y
q3 = program-space format pointer
r2 = va_list cursor
```

For `draw_textfv_P`, the logical format address is `q3[23:0]`, bits
`q3[31:24]` are ignored, and format-address advancement is modulo `2^24`.
The architectural `r2` value is preserved; parsing advances only an internal
copy of the packed variadic cursor.

These services use exactly the accepted grammar, argument representation,
conversion semantics, and source/argument requirements from Sections 49.27.2
through 49.27.6. The destination-buffer, size, termination, and `restrict`
requirements that are specific to `vsnprintf` do not apply. Instead of writing
a bounded character buffer or returning an output count, each formatted byte is
passed directly to the glyph processor and the service returns the final
cursor. Consequently:

- there is no destination size, terminating output byte, or truncation;
- no 16-bit formatted-output count limit applies;
- formatter-generated spaces, string bytes, and conversion bytes are rendered
  in order;
- a `%c` argument whose low byte is zero is delivered to ordinary glyph lookup;
- source terminators for `%s` and `%S` are not emitted;
- `%n` stores the count reached so far, while a selected font with zero line
  height retains the existing early return and performs no `%n` store; and
- malformed format syntax stops processing at the malformed conversion and
  returns the cursor reached after all earlier emitted bytes. There is no
  separate error result, and earlier framebuffer writes remain in place.

`draw_textfv` preserves `r6` and `r2`. `draw_textfv_P` preserves `q3` and
`r2`.

#### 49.28.6. Memory effects and ordering

`set_text_font` conditionally reads the program-space header and defines hidden
selected-font state. `set_text_mode` defines hidden selected-mode state. These
state definitions MUST remain ordered relative to draws that may observe them.
A state-setting service MUST NOT be speculated, duplicated, or commoned in a
way that changes the selected state observed by a draw.

Every drawing service reads the hidden selected text state, glyph records and
images in program space, and its explicit source. The formatted services also
read the variadic area in data space and may indirectly read `%s` and `%S`
objects in either address space. Formatted drawing may also write through `%n`
destination pointers. Drawing reads and writes the fixed framebuffer range
`0x0500-0x08FF`; it does not update the physical display.

A drawing service MUST NOT be speculated or reordered across a selected-state
update that may affect it, or across an access that may alias the framebuffer.
It must remain ordered relative to writes that may change any explicit or
indirect string, format, variadic, font-record, or glyph-image byte it reads.
An implementation may eliminate or reorder a draw only when its cursor result,
framebuffer effects, source reads, and selected-state dependencies are all
proven unobservable under the ordinary nonvolatile memory rules.

The text services use nonreentrant call-lifetime runtime workspace. Recursive
or concurrent execution of a text or formatted-output service is unsupported.

### 49.29. Audio control

`SYS 0x38` (`D7 38`) takes its command in `low8(r7)`:

| Command | Operation | Additional inputs / result |
| ---: | --- | --- |
| 0 | Play music | `q2[23:0] = program pointer` to an End-terminated asset; `r6` unused |
| 1 | Play SFX | Same as play music |
| 2 | Stop music | None |
| 3 | Pause music | None |
| 4 | Resume music | None |
| 5 | Set shared output gain | `low8(r4) = 0..255`; 32=100%, default 128 |
| 6 | Enable output | None |
| 7 | Disable output and stop both streams | None |
| 8 | Stop SFX | None |
| 9 | Query status | `r4 = bit 0 playing, bit 1 paused, bit 2 SFX` |
| 10 | Direct SFX tone | `low8(r4) = channel`, `high8(r4) = pulse duty`, `r5 = raw 15625 Hz increment`, `low8(r6) = amplitude 0..31` with bit 5 selecting triangle (clear selects pulse) |
| 11 | Set music attenuation | `low8(r4) = 0..255`; 0=mute, 255=full volume (default) |
| 12 | Set SFX attenuation | Same range as command 11; includes direct tones |
| 13 | Set synthesis rate | `low8(r4) = 0` (7812.5 Hz) or `1` (15625 Hz); other values ignored |
| 14 | Set music looping | `low8(r4) = 0` disables, nonzero enables; default disabled; persists across playback controls |
| 16 | Queue music with a fade | `q2[23:0] = program pointer`; a new fade saves the current music attenuation and reduces it by one per 4 ms, then restores it and uses normal music PLAY; an active fade replaces only the queued pointer |
| 17 | Play tone sequence with tagged pointer | Bit 23 of `q2` selects SRAM (low 16 bits) when set or flash (low 23 bits) when clear. `low8(r6) = voice 0..2` |
| 18 | Stop tone voices | `low8(r4) = voice mask`; no effect outside tone mode |
| 19 | Set tone volume mode | `low8(r4) = 0` per note, 1 always normal, 2 always high |
| 20 | Play tone sequence in flash | `q2[23:0] = program pointer`, `low8(r6) = voice 0..2` |

Commands 17 and 20 enter [tone mode](audio.md#tone-mode), which drives
Timer3 and Timer4 from note sequences without the synthesis interrupt.
Entering tone mode stops both streams. Command 17 retains the original
tagged encoding for existing images. Command 20 takes a full 24-bit flash
address, including when a sequence crosses `0x7FFFFF`.
Commands 0, 1, 7 and 10 leave tone mode. Command 6 has no effect in tone mode.
A zero shared gain mutes tone output.

All inputs and architectural flags are preserved except the status result.
Reserved commands (including the unassigned 15) have no command effect, but may service pending elapsed time.
Pointers retain the existing packed 24-bit program-space representation.
At End, music stops or rewinds according to command 14; SFX always stops.
Loop-setting changes preserve position, and enabling stopped music does not
restart it. Compiled streams contain no terminal Loop command.
Desired channel volumes remain 0..31. Foreground preparation rounds each
owner's volume times its attenuation divided by 255 into a 0..31 amplitude,
or uses 255 for a stopped voice. Commands 11/12 preserve phase and ownership,
including when muted. Command 5 sets the shared output gain, default 128.
Mixing uses biased bytes (128 means silence); four voices
fit in 4..252. Gain applies after noise addition. The hardware
multiply product is rounded, divided by 32, biased and saturated to PWM limits.
Gain changes preserve phases, ownership and stream timing.
Runtime getters read existing interpreter RAM directly: `avm_audio_get_music`
returns the original packed 24-bit music asset pointer while playing or paused,
or null when stopped. `avm_audio_get_volume`, `avm_audio_get_music_volume` and
`avm_audio_get_sfx_volume` return the current gain/attenuation bytes. They do
not issue SYS commands or allocate persistent state.
`avm_audio_get_rate` and `avm_audio_get_music_loop`
read the requested playback settings. `avm_audio_get_fade_volume` reads the
saved gain that arms the fade; `avm_audio_get_fade_song` returns its packed
24-bit queued pointer, or null when the saved gain is zero. These are also
direct RAM reads.
The public `avm_audio_play_fade` wrapper reads fade state and music status
directly: an active fade, or playing/paused music, uses the raw queue command
16. Otherwise it uses ordinary PLAY (command 0). Replacing an active queue
updates only the song pointer; the original saved gain and remaining fade
interval are preserved, including if the old song has ended. This check
requires no new interpreter state.
Command 15 filters the unclipped sum of channels 0..2 before adding noise
channel 3. The level persists across playback controls. Startup, output restart,
and OFF-to-enabled transitions initialize the biased byte filter history to
silence; enabled-level and rate changes retain it. No asset-format change is
required. Stop and pause allow a brief filtered tonal decay while output runs.
Smaller nonzero alpha smooths more. The ISR updates byte history with one
subtract/multiply/add operation; half-rate coefficient conversion occurs in
foreground when alpha or the synthesis rate changes.
Playback is autonomous at normal interpreter stream-restart safe points and
idle wakeups. Timer interrupts synthesize only latched controls; they never
read FX assets or advance the event stream. Audio calls define hidden
playback state and observable speaker output and MUST NOT be removed,
speculated, duplicated, or reordered. See [audio.md](audio.md) for the terminated
asset format, channel priority, timer allocations, timing, and runtime API.

### 49.30. `send_display_command`

Encoding: `D7 39`.

Public runtime interface and fixed service-register assignment:

```c
void avm_send_display_command(uint8_t const *cmd, size_t n);
```

```text
r4 = data-space command-buffer pointer
r5 = unsigned 16-bit byte count
```

The service sends exactly `n` bytes from RAM to the configured display
controller with D/C low. The count includes command opcodes and all parameter
bytes, and may exceed 255. Transmission is complete before return; the caller
can immediately reuse the buffer. The buffer, framebuffer, and all other guest
RAM remain unmodified. When `n == 0`, no memory is accessed and no display
commands are sent; `cmd` may be null. Otherwise, `cmd` must name `n` readable
data-space bytes.

This is a low-level controller interface. Bytes are not validated or translated.
The caller is responsible for selecting commands appropriate to the configured
controller and maintaining or restoring settings required by `avm_display()`,
including addressing mode and column/page state. Display updates do not restore
arbitrary controller state. There is no program-memory `_P` variant.

The interpreter drains its speculative instruction fetch before borrowing the
shared SPI bus, waits for every command byte including the final byte, releases
display CS, restores data mode, and restarts the instruction stream. Every
general-purpose register (including both input registers), `CC`, and `SP` is
preserved. The service's externally observable I/O MUST NOT be removed,
duplicated, speculated, commoned, or reordered across another command stream or
display update. Conflicting command-buffer accesses must retain their ordering.

### 49.31. System configuration queries

| ID | Encoding | Public runtime interface | Complete `r4` result |
|---:|---|---|---|
| `0x3A` | `D7 3A` | `uint16_t avm_get_system_width(void)` | Logical visible width in pixels |
| `0x3B` | `D7 3B` | `uint16_t avm_get_system_height(void)` | Logical visible height in pixels |
| `0x3C` | `D7 3C` | `uint8_t avm_get_system_display_type(void)` | Zero-extended controller identifier |

These services have no arguments. They describe immutable interpreter
configuration, rather than detecting hardware or reading controller registers.
All current display configurations have logical dimensions `128 x 64` and use
the existing 1024-byte framebuffer. These dimensions describe visible pixels,
not the controller's internal RAM geometry, and do not change after raw commands.

The `<avm.h>` controller constants have stable numeric values:

| Constant | Value | Meaning |
|---|---:|---|
| `AVM_DISPLAY_UNKNOWN` | `0` | Other or unknown controller |
| `AVM_DISPLAY_SSD1306` | `1` | SSD1306 |
| `AVM_DISPLAY_SSD1309` | `2` | SSD1309 |
| `AVM_DISPLAY_SH1106` | `3` | SH1106 |

The interpreter reports the corresponding `AVM_DISPLAY_*` build selection,
including accepted `OLED_*` aliases. The default selection is SSD1306. The
public constants do not select the firmware's build configuration.

Each service defines the complete `r4`, preserves every other general-purpose
register, `CC`, and `SP`, and has no guest-memory or externally observable
effects. The compiler may eliminate, common, or speculate these queries.

### 49.32. Internal EEPROM programming

`SYS 0x3F` (`D7 3F`) starts programming the byte selected by the
ATmega32U4's `EEAR` and `EEDR` registers. The caller waits for `EEPE`
to clear and selects the address, data, and programming mode via the
platform-mapped low data space. The service sets `EEMPE` and `EEPE` with
native interrupts masked so both writes fit the four-cycle hardware window.
It preserves guest registers, `CC`, and `SP` and returns while programming
is in progress. [ATmega32U4 datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/Atmel-7766-8-bit-AVR-ATmega16U4-32U4_Datasheet.pdf#page=22)

---

# Part IX — LLVM and Clang Target Contract

## 50. Target identity

```text
target triple:    avm-unknown-arduboyfx
EM_AVM:          0x4156
ISA CPU name:    avm1
default tune CPU: avm-interpreter-32u4-v1
```

AVM defines no optional ISA subtarget features and no feature-dependent
ABI variants. `avm1` identifies the ISA and ABI.
`avm-interpreter-32u4-v1` identifies the measured optimization and scheduling
model for the current ATmega32U4 interpreter; it does not change instruction
semantics, object compatibility, or `runtimeVersion`.

The Clang driver MUST select `avm1` when `-mcpu` is absent and MUST select
`avm-interpreter-32u4-v1` whenever `-mtune` is absent, including when
`-mcpu=avm1` is supplied explicitly. An explicit supported `-mtune` overrides
the tuning model without changing the ISA CPU. Backend entry points that receive
IR without a tune attribute use the same default. Unknown CPU or tune names are
diagnosed. Measured instruction costs belong to the tuning model and are not
architectural timing guarantees.

## 51. LLVM address spaces

```text
address space 0 = 16-bit data space
address space 1 = 24-bit program space
```

Functions reside in address space one. Function pointers therefore use the
24-bit address-space-one representation.

Unqualified C data pointers, ordinary globals, string literals, and automatic
objects use address space zero. A `const` qualifier does not by itself move an
object to program space. Immutable address-space-zero objects and string literals
are placed in the flash window (section 9.1) and remain address space zero.

Program-resident data must be declared explicitly in address space one, using
Clang's generic `__attribute__((address_space(1)))` spelling or a target header
alias such as `__flash`. Dereferencing an address-space-one pointer lowers to
the corresponding native `LDP*` load. Stores through address-space-one pointers
are invalid and MUST be diagnosed.

### 51.1. Known frontend gaps for program-space objects (non-normative)

A `constexpr` object declared in address space one (the `PROGMEM` spelling of
`avm_rpg`, or `__flash`) can be read in a constant expression, and the reads are
folded like any other: a scalar or a member of a struct, indexed by a constant or by a loop
variable inside a `constexpr` function. Clang rejects the operations below, which
all need a whole object in the default address space or a reference to it. This
is a tracked gap in the frontend and its handling of address-space-qualified
class objects, not a limit of the architecture. The checks are by `avm-clang -std=c++20
-fsyntax-only`, on a table of three-byte aggregates (`struct Pos { uint8_t area, x, y; }`
with a defaulted `operator==`) declared `inline constexpr Pos PROGMEM SPOTS[2]`.

| Operation on a program-space `Pos` | Result |
|---|---|
| `SPOTS[1].x`, `ROWS[i].mask`, `BYTES[i]` in a `static_assert` or a `constexpr` loop | Works |
| `Pos{SPOTS[0].area, SPOTS[0].x, SPOTS[0].y}` | Works |
| `Pos p = SPOTS[0]`, `return SPOTS[0]`, or copying a member aggregate such as `ROWS[0].pos` | Error: `no matching constructor for initialization of 'Pos'` |
| `for(Pos p : SPOTS)`, or passing an element to a by-value `Pos` parameter | The same error, from the copy |
| `SPOTS[0] == other`, `!=`, and every other defaulted or user operator that takes `const T&` | Error: `invalid operands to binary expression ('PROGMEM Pos const' and 'const Pos')` |
| Passing an element to a `const Pos&` parameter | Error: `no matching function for call` |
| Calling a `const` member function on an element, `FN.get()` | Error: `cannot initialize object parameter of type 'const Fn' with an expression of type 'PROGMEM Fn const'` |
| `inline constexpr Pos PROGMEM ONE = PLAIN;` | Error: `no matching constructor` |
| `inline constexpr Pos PROGMEM MORE[2] = {PLAIN, PLAIN};` | Error: `no viable conversion from 'const Pos' to 'uint8_t'`, since brace elision then tries to initialize the first field (with `-Wmissing-braces`, "suggest braces around initialization of subobject") |
| `inline constexpr Pos PROGMEM ONE{PLAIN.area, PLAIN.x, PLAIN.y};`, or `{{23, 13, 1}, {23, 7, 7}}` | Works |
| `inline constexpr Row PROGMEM ROW = {PLAIN, 3};`, a struct whose member is a `Pos` | Works: only a whole object or an array element of the class type fails |
| `constexpr PackedBeams PROGMEM B = make();`, an initializer that is a prvalue of the same type | Works |

The common cause is that the implicit copy and move constructors, the defaulted
comparison operators and every member function take `this` or a `const T&` in the
default address space, and Clang will not bind an address-space-one lvalue to it. Two
changes would remove every error above: let a reference or `this` of the class type bind
to an object in address space one when the callee only reads it (for example by
instantiating the implicit members once per address space, as OpenCL C++ does), or let an
address-space-one lvalue of class type be copied out by value, as a scalar already can.

Until then, code that tabulates structured data in program space reads it a field at
a time, compares fields rather than objects, and spells out each element with braces.
A table that is only read at compile time, such as the mirror room's mirrors, plates and
blocks (`projects/avm_rpg/src/logic/mirror_room.h`), can be a plain `constexpr` object:
nothing indexes it at run time, so the compiler emits no storage for it. A table that is
indexed at run time must be program-resident and must be read field by field.

## 52. LLVM data layout

```text
e-m:e-p:16:8-p1:24:8-i8:8-i16:8-i32:8-i64:8-f16:8-f32:8-n8:16-S8-P1-G0-A0
```

Meaning:

- Little-endian.
- Address-space-zero pointers are 16 bits.
- Address-space-one pointers are 24 bits.
- LLVM's program address space is address space one (`P1`), so functions and
  function pointers use the 24-bit representation.
- LLVM's default global and alloca address spaces are address space zero
  (`G0` and `A0`).
- Scalar ABI alignment is one byte.
- Native integer widths are 8 and 16 bits.
- Stack alignment is one byte.
- The `f16` entry defines IR layout only; it does not make `_Float16` a
  supported source-language ABI type.

## 53. LLVM register classes

Required physical register classes are:

```text
GPR16   = r0-r7
UpperGPR16 = r4-r7

GPR8    = low-byte subregisters of r0-r7
UpperGPR8 = low-byte subregisters of r4-r7

PTR16   = r0-r7
UpperPTR16 = r4-r7

GPR32   = q0-q3
UpperGPR32 = q2-q3
```

Class relationships:

```text
UpperGPR16 is a subclass of GPR16
UpperGPR8 is a subclass of GPR8
UpperPTR16 has the same members as UpperGPR16
UpperGPR32 is a subclass of GPR32
```

The required preferred allocation orders are:

```text
GPR16 / GPR8 / PTR16: r4, r5, r6, r7, r0, r1, r2, r3
GPR32:                 q2, q3, q0, q1
```

These orders prefer registers that admit compact encodings while retaining all
physical members in the general classes. `PTR16` contains every register that
may legally hold a data pointer. `UpperPTR16` is used only by final encodings
that require a pointer in `r4-r7`.

The 32-bit pair classes are:

```text
q0 = r0:r1
q1 = r2:r3
q2 = r4:r5
q3 = r6:r7
```

Each `qN` aliases both constituent 16-bit registers. `UpperGPR32` identifies pairs whose two constituent registers are upper registers.

Recommended subregister indices are:

```text
sub_lo16
sub_hi16
```

The byte classes alias only the low-byte subregisters of the corresponding 16-bit registers. They are not independently allocatable storage.

Instructions that define a zero-extended or sign-extended byte result define the complete `GPR16` destination. Instructions that modify only the low byte while preserving the high byte may use a `GPR8` definition.

Program and function pointers use the same physical members as `GPR32`.
Their logical value occupies bits `23:0`; bits `31:24` are machine-level
container padding and are not part of the LLVM `p1:24` value.

The backend SHOULD model these values through a semantic operand class or value
type named `PROGPTR`, backed by `GPR32`. A `PROGPTR` value does not imply that
the padding byte is zero. The backend SHOULD separately track or produce a
normalized form only where the ordinary ABI or an observing operation requires
bits `31:24 = 0`.

The unspecified padding exists only in the target register representation. It
MUST NOT be represented as an undefined, poison, or partially undefined LLVM
pointer value.

`CC`, `SP`, and `PC` are nonallocatable architectural state.

## 54. Type legalization

| LLVM type | Register representation | Legalization policy |
|---|---|---|
| `i1` | `CC` or materialized 16-bit zero/one | Custom |
| `i8` | Low-byte subregister or canonical `GPR16` | Legal for memory/subregister operations; arithmetic custom-promoted |
| `i16` | `GPR16` | Legal |
| `i24` | No general scalar class | Expand; used only as `p1:24` semantics |
| `i32` | `GPR32` | Legal |
| `i64` | Four `GPR16` values or stack | Expand/custom libcall |
| `f16` | No source-language ABI class | IR-layout compatibility only; expand or promote before selection |
| `f32` | `GPR32` | Legal; direct `FF` operations with helper expansion for unsupported operations |
| `f64` | Not an AVM ABI type | Unsupported; frontend maps `double` and `long double` to `f32` |
| `p0:16` | `PTR16` | Legal |
| `p1:24` | Logical 24-bit `PROGPTR` backed by `GPR32`; padding byte unspecified | Custom |

Integer widths other than 8, 16, 32, and 64 bits, and other than `i1`, are legalized by promotion or expansion. The `AVMWidenOddIntegers` IR pass computes their shifts, bit counts, signed division and remainder, signed comparisons, sign extensions, overflow operations, and integer/floating conversions in the next container: `i16` up to 16 bits, `i32` up to 32 bits, and `i64` otherwise. Each result equals the original modulo 2^N.

General `i8` arithmetic is promoted to `i16`, performed at 16-bit width, and truncated when an `i8` result is required.

General `i1` values are materialized as 16-bit zero or one. Compare-and-branch patterns should retain the value in `CC` without materialization when possible.

## 55. Operation legalization

| LLVM operation | `i8` | `i16` | `i32` | `i64` / notes |
|---|---|---|---|---|
| Constant, copy, phi | Legal/custom subregister | Legal | Legal | Expand |
| `ADD`, `SUB` | Promote to `i16`, truncate | Legal | Legal | Expand or helper |
| `MUL` | Custom byte/widening selection | Legal | Helper until direct ISA support | Helper |
| `UDIV`, `SDIV` | Promote to `i16`, select direct instruction, truncate | Legal direct `UDIV16` / `SDIV16` | Helper | Helper |
| `UREM`, `SREM` | Promote to `i16`, select direct instruction, truncate | Legal direct `UREM16` / `SREM16` | Helper | Helper |
| `AND`, `OR`, `XOR` | Promote/truncate | Legal | Split into two `i16` operations | Expand |
| `SHL`, `LSHR`, `ASHR` | Promote/truncate | Custom direct selection | Custom direct/sequence/helper | Helper |
| `ROTL`, `ROTR`, funnel shifts | Expand | Expand | Expand | Expand |
| `BSWAP` | No-op for `i8` | Legal | Split/custom | Expand |
| `CTPOP`, `CTLZ`, `CTTZ` | Expand/helper | Expand/helper | Expand/helper | Helper |
| Integer compare | Custom `CC` | Custom `CC` | Custom `CMP32` | Expand/helper |
| `SETCC` | Custom `CSET`, truncate as needed | Custom `CSET` | Custom compare plus `CSET` | Expand/helper |
| `SELECT` | Custom `CMOV` | Custom `CMOV` | Two word `CMOV` operations | Expand |
| Conditional branch | Custom compare plus branch | Custom | Custom `CMP32` plus branch | Expand/helper |
| AS0 load/store `i8/i16/i32` | Legal/custom addressing | Legal/custom addressing | Legal/custom addressing | Split/helper |
| Extending `i8` load to `i16` | Direct `LD8U`; signed loads use `LD8U` plus `SEXT8` | — | Load plus extension | — |
| Truncating store to `i8` | Direct byte store | Direct byte store | Direct byte store | Split |
| AS1 load | Custom `LDP*` | Custom `LDP*` | Custom `LDP*` | Split/helper |
| AS1 store | Invalid | Invalid | Invalid | Invalid |
| `PTRTOINT` / `INTTOPTR` AS0 | Legal bit-preserving `i16` conversion | — | — | — |
| `PTRTOINT` / `INTTOPTR` AS1 | Custom logical 24-bit conversion; wider integer results zero-extend | — | — | — |
| AS1 pointer comparison | Compare logical bits `23:0`; normalize or use a 24-bit-aware sequence | — | — | — |
| `ADDRSPACECAST` AS0↔AS1 | Unsupported | Unsupported | Unsupported | Must be explicit through integer conversion |
| Dynamic `alloca` | — | Expand through `GETSP` / `SUB` / `SETSP` | — | — |
| `STACKSAVE` / `STACKRESTORE` | — | Expand through `GETSP` / `SETSP` | — | — |
| `VAARG` | Custom packed-stack lowering | — | — | — |
| `BR_JT` / switch | Custom program-space jump table or branch tree | — | — | — |
| AS0-to-AS0 `MEMCPY` | Inline small constants; `SYS 0x0F` or helper otherwise | — | — | — |
| AS1-to-AS0 `MEMCPY` | Inline small constants with `LDP*` plus AS0 stores; `SYS 0x10` otherwise | — | — | — |
| `MEMSET` | Inline small constants; `SYS 0x11` or helper otherwise | — | — | — |
| `MEMMOVE` | Inline small constants; `SYS 0x12` or helper otherwise | — | — | — |
| `memcmp_P`, `strcmp_P`, `strlen_P` | Dedicated typed AVM intrinsic and `SYS 0x13-0x15` | — | — | Read-only AS0/AS1 effects as applicable |
| `strncpy_P`, `strncat_P` | Dedicated typed AVM intrinsic and `SYS 0x16-0x17` | — | — | AS1 read plus AS0 write; `strncat_P` also reads AS0 destination |
| `memcmp`, `strcmp`, `strlen` | Recognized libcall or dedicated AVM intrinsic and `SYS 0x18-0x1A` | — | — | Read-only AS0 effects |
| `strncpy`, `strncat` | Recognized libcall or dedicated AVM intrinsic and `SYS 0x1B-0x1C` | — | — | AS0 read/write effects |
| `display` | Dedicated AVM intrinsic and `SYS 0x1D` | — | — | Reads the fixed framebuffer, may clear it, and has externally observable display output |
| `draw_sprite_overwrite`, `draw_sprite_plus_mask`, `draw_sprite_self_masked`, `draw_sprite_erase` | Dedicated typed AVM intrinsics and `SYS 0x1E-0x21` | — | — | Read an explicit AS1 sprite and read/write the fixed framebuffer |
| `set_sprite`, `draw_overwrite`, `draw_plus_mask`, `draw_self_masked`, `draw_erase` | Dedicated typed AVM intrinsics and `SYS 0x22-0x26` | — | — | Select an AS1 sprite or draw from selected-sprite state into the fixed framebuffer |
| `draw_filled_rect_white`, `draw_filled_rect_black` | Dedicated typed AVM intrinsics and `SYS 0x27-0x28` | — | — | Read/write the fixed framebuffer |
| `draw_tilemap` | Dedicated typed AVM intrinsic and `SYS 0x3E` | — | — | Read an AS0 map and the selected sprite; read/write the fixed framebuffer |
| `vsnprintf`, `vsnprintf_P` | Dedicated typed AVM intrinsics and `SYS 0x2F-0x30` | — | — | Bounded AS0 write; AS0 and AS1 reads selected by the format |
| `debug_printfv_P` | Dedicated typed AVM intrinsic and `SYS 0x37` | — | — | AS0/AS1 reads selected by the format; `%n` AS0 writes; externally observable debug output |
| `set_text_font`, `set_text_mode`, `draw_text`, `draw_text_P`, `draw_textfv`, `draw_textfv_P` | Dedicated typed AVM intrinsics and `SYS 0x31-0x36` | — | — | Hidden selected-text state; AS0/AS1 source reads; fixed-framebuffer read/write effects |

The `FA` page provides variable and immediate 16-bit shifts restricted to the upper registers.
Immediate counts in the range `0-15` select `LSL16I`, `LSR16I`, or `ASR16I`.
Variable shifts mask the hardware count with `& 15`; selecting them is valid
when excess-count cases are already undefined or poison under LLVM semantics,
or when the backend has explicitly constrained the count. Constant shifts
outside `0-15` require normal LLVM legalization rather than truncating the
constant into the four-bit instruction field.

Program-pointer arithmetic is lowered as unsigned 24-bit arithmetic in
`GPR32`. The backend MUST NOT normalize every arithmetic result
unconditionally. It may select a full `ADD32` or `SUB32` when the low 24 result
bits have the required modulo-`2^24` value and leave bits `31:24` unspecified.

Normalization is required only before a use that observes the complete
container or at an ordinary ABI boundary. Required cases include:

- passing a computed program or function pointer in an ordinary call;
- returning a computed program or function pointer;
- `ptrtoint` to an integer wider than 24 bits;
- a full-width comparison unless a 24-bit-aware comparison is selected;
- any explicit operation that observes the complete `GPR32` bit pattern.

Normalization is not required before any instruction or system service,
because every architectural program-pointer consumer uses only the logical low
24 bits. It is also unnecessary before another program-pointer arithmetic
operation or a packed three-byte pointer store. Ordinary ABI boundaries and
operations that explicitly observe a complete `GPR32` value retain the
normalization requirements listed above.

The `EC` family directly implements all four `i16` division and remainder
operations. Wider integer division and remainder continue to use helpers.
The `FF` page directly implements the binary32 operations listed in Section
35.1; unsupported floating operations continue to use helpers.

### 55.1. Floating-point legalization and selection

The backend directly selects `FADD`, `FSUB`, `FMUL`, `FDIV`, `FNEG`, `FABS`,
integer conversions and `FCMP` for matching `f32` operations. Math
intrinsics, including square root, rounding, number-preferred min/max and
transcendentals, lower to ordinary calls into `libavm.a`. Legacy
`llvm.avm.*f` math intrinsics use the same calls. Float/integer bitcasts copy
the shared 32-bit register pair without numerical conversion.

An arbitrary floating compare plus `select` MUST NOT be folded to a min/max
call unless its NaN and signed-zero behavior is equivalent or made
unobservable by fast-math flags.

`llvm.is.fpclass` lowers to native 16-bit integer tests of the binary32
exponent, fraction, quiet bit, and sign. Finite and normal predicates use only
the high word; fraction tests include the low word. Every class-mask
combination, including empty and all-classes masks, is supported. `FCMP` supplies
ordered and unordered predicates without modifying architectural `CC`.

Constrained binary32 addition, subtraction, multiplication, division, square
root, comparisons, and 16-/32-bit integer conversions lower to existing
floating-point operations. The C99 environment fixes dynamic rounding
to nearest-even and has no observable exception state. See the
[floating-point regression fixtures](../tests/runtime/math/c).

Physical `GPR32` copies select `MOV32`. Upper-pair-to-upper-pair copies expand
to two compact `MOV` instructions; all other pair copies use `F2 60-6B`.

## 56. Runtime helper ABI

Runtime helpers use the ordinary AVM calling convention.

Pure arithmetic helpers:

- Preserve `r0-r3` and `SP`.
- May clobber `r4-r7` and `CC`.
- Have no data-memory side effects.
- Are nonthrowing and return normally for defined inputs.

The ISA defines deterministic results for division by zero and signed
`INT_MIN / -1`, as specified in Section 22.4. LLVM IR division and remainder
operations nevertheless retain LLVM's undefined or poison semantics for those
inputs. The backend may therefore select the direct instructions without
inserting guards; the deterministic edge results remain observable to assembly
programs and other producers whose semantics permit those inputs.

### 56.1. Integer division and remainder helpers

Direct `i16` division and remainder use the `EC` instructions. The following
16-bit helper names are reserved compatibility entry points and MAY be supplied
by a runtime for previously generated objects, but new instruction selection
SHOULD NOT call them:

```c
uint16_t __avm_udivhi3(uint16_t, uint16_t);
int16_t  __avm_divhi3(int16_t, int16_t);
uint16_t __avm_umodhi3(uint16_t, uint16_t);
int16_t  __avm_modhi3(int16_t, int16_t);
```

Wide integer division and remainder continue to use helpers:

```c
uint32_t __avm_udivsi3(uint32_t, uint32_t);
int32_t  __avm_divsi3(int32_t, int32_t);
uint32_t __avm_umodsi3(uint32_t, uint32_t);
int32_t  __avm_modsi3(int32_t, int32_t);

uint64_t __avm_udivdi3(uint64_t, uint64_t);
int64_t  __avm_divdi3(int64_t, int64_t);
uint64_t __avm_umoddi3(uint64_t, uint64_t);
int64_t  __avm_moddi3(int64_t, int64_t);
```

### 56.2. Wide arithmetic and shift helpers

```c
uint32_t __avm_mulsi3(uint32_t, uint32_t);

uint64_t __avm_adddi3(uint64_t, uint64_t);
uint64_t __avm_subdi3(uint64_t, uint64_t);
uint64_t __avm_muldi3(uint64_t, uint64_t);

uint32_t __avm_ashlsi3(uint32_t, uint32_t);
uint32_t __avm_lshrsi3(uint32_t, uint32_t);
int32_t  __avm_ashrsi3(int32_t, uint32_t);

uint64_t __avm_ashldi3(uint64_t, uint16_t);
uint64_t __avm_lshrdi3(uint64_t, uint16_t);
int64_t  __avm_ashrdi3(int64_t, uint16_t);
```

The backend may use inline instruction sequences instead of these helpers whenever profitable.
For ordinary LLVM `i32` shifts, only counts from 0 through 31 have defined
results. Inline lowering can use the low five count bits. Explicit calls to
the three 32-bit shift helpers inspect the full count and return zero for
counts of 32 or more, except that arithmetic right shift returns the sign fill.

### 56.3. Floating-point compatibility helpers

The direct `FF` instructions are preferred for supported `f32` operations.
The following symbols remain stable compatibility and fallback entry points:

```c
float __avm_addsf3(float, float);
float __avm_subsf3(float, float);
float __avm_mulsf3(float, float);
float __avm_divsf3(float, float);

float __avm_floathisf(int16_t);
float __avm_floatunshisf(uint16_t);
float __avm_floatsisf(int32_t);
float __avm_floatunsisf(uint32_t);

int16_t  __avm_fixsfhi(float);
uint16_t __avm_fixunssfhi(float);
int32_t  __avm_fixsfsi(float);
uint32_t __avm_fixunssfsi(float);

int16_t __avm_cmpsf2(float, float);
```

`__avm_cmpsf2` uses the same four result values as `FCMP`. New instruction
selection SHOULD use the direct instructions when their semantics match and
MAY use these helpers for compatibility or unsupported strict operations.

### 56.4. Memory helpers

```c
typedef const void __attribute__((address_space(1))) *avm_progmem_cptr;

void *__avm_memcpy(void *dst, const void *src, uint16_t size);
void *__avm_memmove(void *dst, const void *src, uint16_t size);
void *__avm_memset(void *dst, int16_t byte_value, uint16_t size);

void *__avm_memcpy_P(
    void *dst,
    avm_progmem_cptr src,
    uint16_t size);

int      __avm_memcmp_P(const void *lhs, avm_progmem_cptr rhs, uint16_t n);
int      __avm_strcmp_P(const char *lhs, avm_progmem_cptr rhs);
uint16_t __avm_strlen_P(avm_progmem_cptr src);
char    *__avm_strncpy_P(char *dst, avm_progmem_cptr src, uint16_t n);
char    *__avm_strncat_P(char *dst, avm_progmem_cptr src, uint16_t n);

int      __avm_memcmp(const void *lhs, const void *rhs, uint16_t n);
int      __avm_strcmp(const char *lhs, const char *rhs);
uint16_t __avm_strlen(const char *src);
char    *__avm_strncpy(char *dst, const char *src, uint16_t n);
char    *__avm_strncat(char *dst, const char *src, uint16_t n);
```

Pointer-returning copy and concatenation helpers return the original `dst`.
The comparison helpers return the values defined in Sections 49.10, 49.11,
49.15, and 49.16. All helpers have the precise C memory effects of their
corresponding service definitions.

Clang SHOULD provide the target builtin:

```c
void *__builtin_avm_memcpy_p(
    void *dst,
    avm_progmem_cptr src,
    uint16_t size);
```


Clang SHOULD also provide direct target builtins for the comparison and string
services:

```c
int      __builtin_avm_memcmp_p(const void *lhs, avm_progmem_cptr rhs, uint16_t n);
int      __builtin_avm_strcmp_p(const char *lhs, avm_progmem_cptr rhs);
uint16_t __builtin_avm_strlen_p(avm_progmem_cptr src);
char    *__builtin_avm_strncpy_p(char *dst, avm_progmem_cptr src, uint16_t n);
char    *__builtin_avm_strncat_p(char *dst, avm_progmem_cptr src, uint16_t n);

int      __avm_memcmp(const void *lhs, const void *rhs, uint16_t n);
int      __avm_strcmp(const char *lhs, const char *rhs);
uint16_t __avm_strlen(const char *src);
char    *__avm_strncpy(char *dst, const char *src, uint16_t n);
char    *__avm_strncat(char *dst, const char *src, uint16_t n);
```

The `_p` builtins retain conventional source-language argument order. Clang
lowers all ten interfaces to the dedicated typed AVM intrinsics from Section
59. Direct program-memory builtins need not normalize program-pointer operands
before machine selection. Runtime headers MAY expose the conventional `_P`
spellings as function-like macros while retaining addressable out-of-line
wrappers.

The builtin retains the conventional source-language argument order
`(dst, src, size)`. Clang lowers it to an ordinary cross-address-space LLVM
memory copy:

```llvm
call void @llvm.memcpy.p0.p1.i16(
    ptr %dst,
    ptr addrspace(1) %src,
    i16 %size,
    i1 false)
```

The LLVM intrinsic returns `void`; the builtin expression's result is the
original evaluated `dst` value. Each argument is evaluated exactly once using
the source language's ordinary call-argument rules. No
`llvm.avm.memcpy.p` target intrinsic is used.

The backend lowers an AS0-destination, AS1-source nonvolatile `llvm.memcpy` to
one of:

1. An inline sequence of `LDP*` loads and AS0 stores for profitable constant
   sizes.
2. A semantic `SYS_MEMCPY_P` machine pseudo for dynamic or larger copies.

After physical-register assignment, `SYS_MEMCPY_P` has:

```text
use/def r4 = dst
use     q3 = src
use     r5 = size
encoding   = SYS 0x10
```

The `r4` input and definition are tied. The pseudo carries the AS1-read and
AS0-write memory effects of the original `llvm.memcpy` and has no ordinary
call-preserved register mask.

An ordinary function call to `__avm_memcpy_P` or `memcpy_P` uses the normal AVM
calling convention. It remains available as an out-of-line fallback and for
address-taking. Such a wrapper performs the required register shuffle before
issuing `SYS 0x10`. A target header MAY expose ordinary calls through a
function-like macro:

```c
#define memcpy_P(dst, src, size)     __builtin_avm_memcpy_p((dst), (src), (size))
```

Because the macro is function-like, `&memcpy_P` continues to name the
out-of-line function rather than invoking the builtin macro. The compiler MAY
also recognize direct calls to the out-of-line symbol and replace them with the
same generic `llvm.memcpy` representation when interposition and other
language-level rules permit it.


The AS0 `memset` service has the dedicated target intrinsic:

```llvm
declare ptr @llvm.avm.memset(ptr %dst, i16 %val, i16 %size)
```

The intrinsic returns the original `dst` pointer. Only `low8(%val)` determines
the byte written; the high byte is ignored by the memory operation. The backend
also recognizes an ordinary nonvolatile generic LLVM memset:

```llvm
call void @llvm.memset.p0.i16(
    ptr %dst,
    i8 %val,
    i16 %size,
    i1 false)
```

For generic `llvm.memset`, the backend zero-extends the `i8` fill value to the
16-bit service operand. It lowers AS0 memset operations to one of:

1. An inline sequence of AS0 stores for profitable constant sizes.
2. A semantic `SYS_MEMSET` machine pseudo for dynamic or larger fills.

After physical-register assignment, `SYS_MEMSET` has:

```text
use/def r4 = dst
use     r5 = val
use     r6 = size
encoding   = SYS 0x11
```

The `r4` input and definition are tied. The pseudo writes AS0 memory, reads no
memory, and has no ordinary call-preserved register mask. An ordinary function
call to `__avm_memset` or `memset` uses the normal AVM calling convention, which
already assigns `dst`, `val`, and `size` to `r4`, `r5`, and `r6`. The compiler
MAY recognize direct calls to those symbols and replace them with
`llvm.avm.memset` or generic `llvm.memset` when interposition and other
language-level rules permit it.

The AS0 `memmove` service has the dedicated target intrinsic:

```llvm
declare ptr @llvm.avm.memmove(ptr %dst, ptr %src, i16 %size)
```

The intrinsic returns the original `dst` pointer and has ordinary overlapping
AS0 `memmove` effects. The backend also recognizes an ordinary nonvolatile
generic LLVM memmove:

```llvm
call void @llvm.memmove.p0.p0.i16(
    ptr %dst,
    ptr %src,
    i16 %size,
    i1 false)
```

It lowers an AS0 memmove to one of:

1. An overlap-correct inline sequence for profitable constant sizes.
2. A semantic `SYS_MEMMOVE` machine pseudo for dynamic or larger moves.

After physical-register assignment, `SYS_MEMMOVE` has:

```text
use/def r4 = dst
use     r5 = src
use     r6 = size
encoding   = SYS 0x12
```

The `r4` input and definition are tied. The pseudo reads and writes AS0 memory,
preserves the overlap semantics of the originating operation, and has no
ordinary call-preserved register mask. An ordinary function call to
`__avm_memmove` or `memmove` uses the normal AVM calling convention, which
already assigns `dst`, `src`, and `size` to `r4`, `r5`, and `r6`. The compiler
MAY recognize direct calls to those symbols and replace them with
`llvm.avm.memmove` or generic `llvm.memmove` when interposition and other
language-level rules permit it.

### 56.4.1. Formatted-output helpers

The target runtime provides:

```c
int __avm_vsnprintf(
    char *restrict dst,
    size_t size,
    char const *restrict format,
    va_list ap);

int __avm_vsnprintf_P(
    char *restrict dst,
    size_t size,
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);

int __avm_debug_printfv_P(
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);
```

Clang SHOULD provide corresponding target builtins:

```c
int __builtin_avm_vsnprintf(
    char *dst, size_t size, char const *format, va_list ap);
int __builtin_avm_vsnprintf_p(
    char *dst, size_t size,
    char const __attribute__((address_space(1))) *format,
    va_list ap);
int __builtin_avm_debug_printfv_p(
    char const __attribute__((address_space(1))) *format,
    va_list ap);
```

The source-language argument order is `(dst, size, format, ap)` for the buffer
services and `(format, ap)` for `debug_printfv_P`. Direct builtin lowering uses
the typed intrinsics from Section 59. Runtime headers MAY expose `vsnprintf`,
`vsnprintf_P`, and `debug_printfv_P` as function-like macros that call the
target builtins while retaining addressable out-of-line wrappers.

Under the ordinary calling convention, `__avm_vsnprintf` receives `dst`,
`size`, `format`, and `ap` in `r4`, `r5`, `r6`, and `r7`; its wrapper copies
`ap` to the service's fixed `r2` input. `__avm_vsnprintf_P` receives `dst` and
`size` in `r4` and `r5`, the normalized ordinary-ABI program format in `q3`,
and `ap` as the first stack argument at callee entry. Its wrapper loads that
16-bit stack argument into `r2`. Under the ordinary calling convention,
`__avm_debug_printfv_P` receives its normalized program format in `q2` and
`ap` in `r6`; its wrapper moves the logical program pointer to `q3` and the
cursor to `r2`. These wrapper-entry rules do not change the fixed SYS interfaces
in Section 49.27.

Clang checks ordinary string literals and literals wrapped in
`__builtin_avm_flash_string` in direct calls to the true-variadic formatting
builtins. Format diagnostics check the number of arguments, the widths of
promoted values, and the address spaces of pointer arguments. A dynamic
format or an already packed `va_list` remains the caller's responsibility.

The builtin format checker, when enabled, MUST implement the exact grammar from
Section 49.27. It must interpret `%S` as a packed address-space-one character
pointer and `%P` as a packed address-space-one pointer value. A generic host
`printf` checker that treats `%S` as a wide-string conversion or does not know
`%P` MUST NOT be applied without target-specific adjustment.

### 56.5. Display and drawing helpers

The target runtime provides:

```c
void __avm_display(bool clear);
```

Clang SHOULD provide the corresponding target builtin:

```c
void __builtin_avm_display(bool clear);
```

The helper and builtin lower to the typed display intrinsic from Section 59.
The source-language `bool` argument is represented canonically as zero or one.
Machine selection assigns it to `r4` and emits `SYS 0x1D`.

The operation reads the fixed framebuffer range `0x0500-0x08FF`, may write
zeros to that range when `clear` is true, and always has externally observable
display output. It is not an ordinary function call after lowering and carries
no call-preserved register mask.

The display command and configuration interfaces also have recognized target
builtins, exposed by inline public wrappers without the leading underscores:

```c
void __avm_send_display_command(uint8_t const *cmd, size_t n);
uint16_t __avm_get_system_width(void);
uint16_t __avm_get_system_height(void);
uint8_t __avm_get_system_display_type(void);
```

The command builtin lowers to `llvm.avm.send.display.command(ptr,i16)`, with
AS0 argument-memory reads and inaccessible-memory read/write effects for
observable controller I/O. A read-only IR memory effect alone would incorrectly
permit dead-call removal. Its machine
descriptor reads `n` bytes through `cmd`, uses preserved inputs `r4` and `r5`,
and defines no architectural registers. The three queries lower to their
`llvm.avm.get.system.*()` intrinsics as pure, speculatable `i16` results.
Clang truncates the display-type result to the public `uint8_t` type. Their
machine descriptors define only `r4` and have no memory effects. See Sections
49.30 and 49.31 for the contracts and fixed service IDs.

The target runtime and Clang target provide explicit-pointer sprite interfaces:

```c
void __avm_draw_sprite_overwrite(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_plus_mask(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_self_masked(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_erase(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
```

Machine selection assigns `x` to `r4`, `y` to `r5`, `sprite` to `q1`, and
`frame` to `r6`, then emits the corresponding service in `SYS 0x1E-0x21`.
The sprite pointer's padding byte need not be normalized because the services
consume only `q1[23:0]`.

The runtime and Clang target also provide selected-sprite interfaces:

```c
void __avm_set_sprite(avm_progmem_cptr sprite);
void __avm_draw_overwrite(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_plus_mask(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_self_masked(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_erase(int16_t x, int16_t y, uint16_t frame);
```

Machine selection assigns the `set_sprite` pointer to `q2` and emits
`SYS 0x22`. Its padding byte need not be normalized because the service consumes
only `q2[23:0]`. The cached-pointer drawing interfaces assign `x`, `y`, and
`frame` to `r4`, `r5`, and `r6`, then emit `SYS 0x23-0x26`.

Clang SHOULD provide corresponding `__builtin_avm_*` interfaces for all nine
operations. All are represented by typed sprite intrinsics from Section 59.
They are not ordinary function calls after lowering and carry no call-preserved
register mask. Explicit-pointer draws read their AS1 sprite object. `set_sprite`
reads its AS1 header and updates selected-sprite state. Cached-pointer draws read
that state and the selected AS1 frame. All drawing operations read and write the
fixed framebuffer range `0x0500-0x08FF`.

The runtime and Clang target also provide the tile map interface:

```c
void __avm_draw_tilemap(
    int16_t x, int16_t y, const void *map, uint16_t dims,
    uint16_t stride, uint16_t flags);
```

`dims` is `rows << 8 | cols` and `flags` follows Section 49.21.1. Machine
selection assigns `x` to `r4`, `y` to `r5`, `map` to `r6`, `dims` to `r7`,
`stride` to `r2`, and `flags` to `r0`, then emits `SYS 0x3E`. The runtime header
`avm/tilemap.h` builds its `avm_draw_tilemap_*` functions on this interface.

The target runtime and Clang target also provide:

```c
void __avm_draw_filled_rect_white(
    int16_t x, int16_t y, uint8_t width, uint8_t height);
void __avm_draw_filled_rect_black(
    int16_t x, int16_t y, uint8_t width, uint8_t height);

void __builtin_avm_draw_filled_rect_white(
    int16_t x, int16_t y, uint8_t width, uint8_t height);
void __builtin_avm_draw_filled_rect_black(
    int16_t x, int16_t y, uint8_t width, uint8_t height);
```

Clang lowers these interfaces to the two typed filled-rectangle intrinsics from
Section 59. Machine selection assigns `x` to `r4`, `y` to `r5`, `width` to
`low8(r6)`, and `height` to `low8(r7)`, then emits `SYS 0x27` or `SYS 0x28`.
The services ignore the high bytes of `r6` and `r7`.

Each operation reads and writes the fixed framebuffer range
`0x0500-0x08FF`. It is not an ordinary function call after lowering and carries
no call-preserved register mask.


The target runtime and Clang target also provide text-state and text-drawing
interfaces:

```c
typedef struct __attribute__((packed)) {
    uint8_t h;
    int8_t  yoff;
    uint8_t w;
    int8_t  xoff;
    uint8_t image_offset[2];
    uint8_t xadv;
} avm_font_glyph_t;

typedef struct __attribute__((packed)) {
    uint8_t line_height;
    uint8_t glyph_first;
    uint8_t num_glyphs;
    uint8_t data[];
} avm_font_t;

typedef enum {
    AVM_TEXT_OVERWRITE = 0,
    AVM_TEXT_WHITE_TRANSPARENT = 2,
    AVM_TEXT_BLACK_TRANSPARENT = 3,
} avm_text_mode_t;

typedef struct {
    int16_t x;
    int16_t baseline_y;
} avm_text_cursor_t;

void __avm_set_text_font(
    avm_font_t const __attribute__((address_space(1))) *font);
void __avm_set_text_mode(uint8_t mode);

uint32_t __avm_draw_text(
    int16_t x, int16_t baseline_y, char const *string);
uint32_t __avm_draw_text_P(
    int16_t x, int16_t baseline_y,
    char const __attribute__((address_space(1))) *string);
uint32_t __avm_draw_textfv(
    int16_t x, int16_t baseline_y, char const *format, va_list ap);
uint32_t __avm_draw_textfv_P(
    int16_t x, int16_t baseline_y,
    char const __attribute__((address_space(1))) *format, va_list ap);
```

The four drawing helpers return the packed machine result:

```text
bits 15:0  final x
bits 31:16 final baseline y
```

Runtime headers SHOULD expose wrappers returning `avm_text_cursor_t`. Variadic
`avm_draw_textf` and `avm_draw_textf_P` wrappers construct a `va_list` and use
the corresponding `draw_textfv` interface.

Clang SHOULD provide corresponding `__builtin_avm_*` interfaces for all six
operations. They lower to the typed text intrinsics in Section 59 rather than
to ordinary calls. Machine selection assigns the fixed registers from Section
49.28 and emits `SYS 0x31-0x36`. The `i8` text-mode operand is zero-extended
into `r4`; the service observes only its low byte. Program-pointer padding is
not normalized solely for a text service because each program-space input
consumes only its logical low 24 bits.

The compiler representation must retain hidden selected-font and selected-mode
dependencies. Drawing operations also retain their explicit and indirect
source reads, program-space font reads, and fixed framebuffer effects. They
carry no ordinary call-preserved register mask after lowering.

## 57. Atomic and volatile policy

AVM is single-threaded.

The VM interface exposes:

- No threads.
- No user-visible asynchronous signal handlers.
- No user-visible interrupts capable of observing intermediate guest state.

### 57.1. Atomic operations

Atomic operations are accepted for source compatibility. Atomic scalar
objects retain the size and byte alignment of their underlying type.
Program and function pointers occupy three bytes in atomic storage.
Loads, stores, exchanges and compare-exchanges on these pointers use
the generic runtime helpers with a byte count of three. Atomic addition
and subtraction on program-data pointers use a compare-exchange loop.
C11 operations scale the offset by the element size. GNU builtins use
byte offsets. Runtime helper arguments use the C ABI memory-order values.

Because no concurrent AVM observer exists:

- Atomic loads and stores of one, two, and four bytes lower to ordinary loads and stores.
- Atomic read-modify-write operations of those sizes lower to ordinary load/compute/store
  sequences, and `cmpxchg` lowers to one ordinary compare and conditional store sequence.
- Eight-byte atomic loads, stores, read-modify-write operations, and `cmpxchg` call the
  `__atomic_*_8` helpers in `libavm-builtins.a` directly. The helpers accept any address,
  because the stack and every object have byte alignment on AVM. Operations without a helper,
  such as minimum and maximum, stay with LLVM's expansion.
- A memory order that is not a constant is strengthened to `seq_cst`. The runtime ignores
  orders, and a stronger order never violates a requested one. This keeps one operation per
  site, which is what keeps the `-O0` frames of the library wrappers within the stack bound.
- No machine fence instruction is required.
- LLVM ordering constraints remain compiler-ordering constraints.
- An atomic fence emits no instruction but acts as a compiler scheduling barrier.

The target reports these sizes as always lock-free at any data-space alignment:

```text
1 byte
2 bytes
4 bytes
```

Three-byte and eight-byte atomics use the runtime helpers described above
and are reported as non-lock-free.

Atomic operations on platform-defined or externally observed memory do not gain additional hardware-atomic guarantees from this ABI.

Thread-local storage, `-pthread`, and cross-thread synchronization are unsupported.

### 57.2. Volatile accesses

A volatile access:

- Uses the source-requested width.
- Is not removed.
- Is not merged with another volatile access.
- Is not widened or narrowed.
- Preserves LLVM-required ordering relative to other volatile operations.
- May target platform-defined data-space addresses.

Volatile does not imply atomicity and does not create a thread-synchronization operation.

## 58. General instruction selection policy

The backend should:

1. Use semantic machine pseudos before physical register allocation whenever
   the final opcode depends on the assigned registers. Expand those pseudos
   after allocation.
2. Use the exact upper-first allocation orders in Section 53. Prefer upper
   registers for arguments, pointers, and short-lived values when doing so does
   not increase spill cost.
3. Select compact scalar ALU, move, compare, and immediate forms whenever all
   final operands satisfy the upper-register constraints; otherwise select the
   applicable full or cold form.
4. Use a general AS0 memory pseudo before physical register assignment and
   choose the final ordinary-indirect form mechanically:
   - upper pointer and upper data register: compact one-byte form;
   - upper pointer and lower data register: the applicable dense `F3`/`F5` form;
   - lower pointer: the general `F0` form.
5. Choose postincrement AS0 forms mechanically:
   - upper pointer: the applicable `F6`/`F7` form;
   - lower pointer: the general `F0` postincrement form.
6. Choose stack-relative forms mechanically:
   - upper data register and offset `0-15`: compact stack form;
   - otherwise, for offsets `0-255`: the `F0` stack form.
7. Select a native postincrement `LDP*` when an AS1 load is followed by adding
   the access width to the same pointer and the destination obeys the ISA's
   nonoverlap rule. Other AS1 dereferences select the corresponding ordinary
   `LDP*` instruction. All `LDP*` address operands consume only the low 24 bits;
   do not normalize a temporary pointer solely for an `LDP*` use.
8. Select `i16` `UDIV`, `UREM`, `SDIV`, and `SREM` directly to the two-address
   `EC` instructions. The destination is both the original dividend use and the
   result definition; the divisor source is preserved.
9. Prefer `UpperGPR32` for values likely to decompose into compact word
   operations. Select `MOV32` after physical assignment: two compact `MOV`s for
   upper-pair copies and the `F2` form otherwise.
10. Use `GPR32` for pair and binary32 instructions accepting every `qN`.
11. Select direct `FF` operations only when their NaN, signed-zero, rounding,
    and exception semantics match.
12. Represent address-space-one values as logical 24-bit `PROGPTR` values in
    `GPR32`. Treat bits `31:24` as nonsemantic padding, insert normalization only
    at observing uses or ordinary ABI boundaries, and model `CC` definitions
    and uses explicitly.
13. Place frequently accessed stack objects at low offsets and diagnose
    statically provable single-function stack use above 256 bytes.
14. Stack-usage metadata is optional. This contract does not standardize its
    section name, record layout, or semantics; no backend implementation may
    invent a mandatory object-format contract for it.

## 59. LLVM system-service representations

The scalar, floating-point, memory, comparison, string, formatted-output,
display, sprite, rectangle, and text services have dedicated typed target
intrinsics:

```llvm
declare void  @llvm.avm.debug.putc(i8 %value)
declare void  @llvm.avm.debug.break()
declare i16   @llvm.avm.millis()
declare i32   @llvm.avm.millis32()
declare i8    @llvm.avm.buttons()
declare void  @llvm.avm.idle()
declare i16   @llvm.avm.generate.random.seed()
declare void  @llvm.avm.save()
declare i1    @llvm.avm.load()
declare i1    @llvm.avm.save.exists()

declare float @llvm.avm.sinf(float %x)
declare float @llvm.avm.cosf(float %x)
declare float @llvm.avm.atan2f(float %y, float %x)
declare float @llvm.avm.tanf(float %x)
declare float @llvm.avm.expf(float %x)
declare float @llvm.avm.logf(float %x)
declare float @llvm.avm.log2f(float %x)
declare float @llvm.avm.log10f(float %x)
declare float @llvm.avm.powf(float %x, float %y)
declare float @llvm.avm.hypotf(float %x, float %y)
declare float @llvm.avm.fmodf(float %x, float %y)

declare void @llvm.avm.display(i1 %clear)

declare void @llvm.avm.draw.sprite.overwrite(
    i16 %x, i16 %y, ptr addrspace(1) %sprite, i16 %frame)
declare void @llvm.avm.draw.sprite.plus.mask(
    i16 %x, i16 %y, ptr addrspace(1) %sprite, i16 %frame)
declare void @llvm.avm.draw.sprite.self.masked(
    i16 %x, i16 %y, ptr addrspace(1) %sprite, i16 %frame)
declare void @llvm.avm.draw.sprite.erase(
    i16 %x, i16 %y, ptr addrspace(1) %sprite, i16 %frame)

declare void @llvm.avm.set.sprite(ptr addrspace(1) %sprite)
declare void @llvm.avm.draw.overwrite(i16 %x, i16 %y, i16 %frame)
declare void @llvm.avm.draw.plus.mask(i16 %x, i16 %y, i16 %frame)
declare void @llvm.avm.draw.self.masked(i16 %x, i16 %y, i16 %frame)
declare void @llvm.avm.draw.erase(i16 %x, i16 %y, i16 %frame)
declare void @llvm.avm.draw.tilemap(
    i16 %x, i16 %y, ptr %map, i16 %dims, i16 %stride, i16 %flags)

declare void @llvm.avm.draw.filled.rect.white(
    i16 %x, i16 %y, i8 %width, i8 %height)
declare void @llvm.avm.draw.filled.rect.black(
    i16 %x, i16 %y, i8 %width, i8 %height)

declare ptr @llvm.avm.memcpy(ptr %dst, ptr %src, i16 %n)
declare ptr @llvm.avm.memset(ptr %dst, i16 %val, i16 %n)
declare ptr @llvm.avm.memmove(ptr %dst, ptr %src, i16 %n)

declare i16 @llvm.avm.memcmp.p(ptr %lhs, ptr addrspace(1) %rhs, i16 %n)
declare i16 @llvm.avm.strcmp.p(ptr %lhs, ptr addrspace(1) %rhs)
declare i16 @llvm.avm.strlen.p(ptr addrspace(1) %src)
declare ptr @llvm.avm.strncpy.p(ptr %dst, ptr addrspace(1) %src, i16 %n)
declare ptr @llvm.avm.strncat.p(ptr %dst, ptr addrspace(1) %src, i16 %n)

declare i16 @llvm.avm.memcmp(ptr %lhs, ptr %rhs, i16 %n)
declare i16 @llvm.avm.strcmp(ptr %lhs, ptr %rhs)
declare i16 @llvm.avm.strlen(ptr %src)
declare ptr @llvm.avm.strncpy(ptr %dst, ptr %src, i16 %n)
declare ptr @llvm.avm.strncat(ptr %dst, ptr %src, i16 %n)

declare i16 @llvm.avm.vsnprintf(
    ptr %dst, i16 %size, ptr %format, ptr %ap)
declare i16 @llvm.avm.vsnprintf.p(
    ptr %dst, i16 %size, ptr addrspace(1) %format, ptr %ap)
declare i16 @llvm.avm.debug.printfv.p(
    ptr addrspace(1) %format, ptr %ap)

declare void @llvm.avm.set.text.font(ptr addrspace(1) %font)
declare void @llvm.avm.set.text.mode(i8 %mode)
declare i32 @llvm.avm.draw.text(
    i16 %x, i16 %baseline_y, ptr %string)
declare i32 @llvm.avm.draw.text.p(
    i16 %x, i16 %baseline_y, ptr addrspace(1) %string)
declare i32 @llvm.avm.draw.textfv(
    i16 %x, i16 %baseline_y, ptr %format, ptr %ap)
declare i32 @llvm.avm.draw.textfv.p(
    i16 %x, i16 %baseline_y, ptr addrspace(1) %format, ptr %ap)
```

AS1-to-AS0 `memcpy_P` is represented by the generic overloaded LLVM memory
intrinsic with destination address space zero and source address space one:

```llvm
call void @llvm.memcpy.p0.p1.i16(
    ptr %dst,
    ptr addrspace(1) %src,
    i16 %n,
    i1 false)
```

A generic AVM service-number intrinsic and an
`llvm.avm.memcpy.p` target intrinsic SHOULD NOT be public LLVM interfaces.
The `.p` suffix on the comparison, string, formatted-output, and text
intrinsics is part of the target intrinsic name and denotes an
address-space-one format or source. Those operations have no corresponding
generic LLVM intrinsic.

### 59.1. Compiler-representation-to-machine lowering

| LLVM representation | Machine encoding | Fixed physical uses | Fixed physical definitions |
|---|---|---|---|
| `llvm.avm.debug.putc(i8)` | `SYS 0x00` | `low8(r4)` | None |
| `llvm.avm.debug.break()` | `SYS 0x01` | None | None |
| `llvm.avm.millis()` | `SYS 0x02` | None | `r4` |
| `llvm.avm.millis32()` | `SYS 0x03` | None | `q2` |
| `llvm.avm.sinf(...)` | `CALL sinf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.cosf(...)` | `CALL cosf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.atan2f(...)` | `CALL atan2f` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.tanf(...)` | `CALL tanf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.expf(...)` | `CALL expf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.logf(...)` | `CALL logf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.log2f(...)` | `CALL log2f` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.log10f(...)` | `CALL log10f` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.powf(...)` | `CALL powf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.hypotf(...)` | `CALL hypotf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.fmodf(...)` | `CALL fmodf` | C ABI arguments | C ABI result/clobbers |
| `llvm.avm.memcpy(ptr,ptr,i16)` | `SYS 0x0F` | `r4 = dst`, `r5 = src`, `r6 = n` | tied `r4 = dst` |
| AS0-destination, AS1-source `llvm.memcpy` | `SYS 0x10` through `SYS_MEMCPY_P` | `r4 = dst`, `q3 = src`, `r5 = n` | tied `r4 = dst` |
| `llvm.avm.memset(ptr,i16,i16)` or eligible AS0 `llvm.memset` | `SYS 0x11` through `SYS_MEMSET` | `r4 = dst`, `r5 = val`, `r6 = n` | tied `r4 = dst` |
| `llvm.avm.memmove(ptr,ptr,i16)` or eligible AS0 `llvm.memmove` | `SYS 0x12` through `SYS_MEMMOVE` | `r4 = dst`, `r5 = src`, `r6 = n` | tied `r4 = dst` |
| `llvm.avm.memcmp.p(ptr,p1,i16)` | `SYS 0x13` through `SYS_MEMCMP_P` | `r4 = lhs`, `q3 = rhs`, `r5 = n` | tied `r4 = result` |
| `llvm.avm.strcmp.p(ptr,p1)` | `SYS 0x14` through `SYS_STRCMP_P` | `r4 = lhs`, `q3 = rhs` | tied `r4 = result` |
| `llvm.avm.strlen.p(p1)` | `SYS 0x15` through `SYS_STRLEN_P` | `q3 = src` | `r4 = length` |
| `llvm.avm.strncpy.p(ptr,p1,i16)` | `SYS 0x16` through `SYS_STRNCPY_P` | `r4 = dst`, `q3 = src`, `r5 = n` | tied `r4 = dst` |
| `llvm.avm.strncat.p(ptr,p1,i16)` | `SYS 0x17` through `SYS_STRNCAT_P` | `r4 = dst`, `q3 = src`, `r5 = n` | tied `r4 = dst` |
| `llvm.avm.memcmp(ptr,ptr,i16)` | `SYS 0x18` through `SYS_MEMCMP` | `r4 = lhs`, `r5 = rhs`, `r6 = n` | tied `r4 = result` |
| `llvm.avm.strcmp(ptr,ptr)` | `SYS 0x19` through `SYS_STRCMP` | `r4 = lhs`, `r5 = rhs` | tied `r4 = result` |
| `llvm.avm.strlen(ptr)` | `SYS 0x1A` through `SYS_STRLEN` | `r4 = src` | tied `r4 = length` |
| `llvm.avm.strncpy(ptr,ptr,i16)` | `SYS 0x1B` through `SYS_STRNCPY` | `r4 = dst`, `r5 = src`, `r6 = n` | tied `r4 = dst` |
| `llvm.avm.strncat(ptr,ptr,i16)` | `SYS 0x1C` through `SYS_STRNCAT` | `r4 = dst`, `r5 = src`, `r6 = n` | tied `r4 = dst` |
| `llvm.avm.display(i1)` | `SYS 0x1D` through `SYS_DISPLAY` | `r4 = zero_extend(clear)` | None |
| `llvm.avm.draw.sprite.overwrite(i16,i16,p1,i16)` | `SYS 0x1E` through `SYS_DRAW_SPRITE_OVERWRITE` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None |
| `llvm.avm.draw.sprite.plus.mask(i16,i16,p1,i16)` | `SYS 0x1F` through `SYS_DRAW_SPRITE_PLUS_MASK` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None |
| `llvm.avm.draw.sprite.self.masked(i16,i16,p1,i16)` | `SYS 0x20` through `SYS_DRAW_SPRITE_SELF_MASKED` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None |
| `llvm.avm.draw.sprite.erase(i16,i16,p1,i16)` | `SYS 0x21` through `SYS_DRAW_SPRITE_ERASE` | `r4 = x`, `r5 = y`, `q1 = sprite`, `r6 = frame` | None |
| `llvm.avm.set.sprite(p1)` | `SYS 0x22` through `SYS_SET_SPRITE` | `q2 = sprite` | None |
| `llvm.avm.draw.overwrite(i16,i16,i16)` | `SYS 0x23` through `SYS_DRAW_OVERWRITE` | `r4 = x`, `r5 = y`, `r6 = frame` | None |
| `llvm.avm.draw.plus.mask(i16,i16,i16)` | `SYS 0x24` through `SYS_DRAW_PLUS_MASK` | `r4 = x`, `r5 = y`, `r6 = frame` | None |
| `llvm.avm.draw.self.masked(i16,i16,i16)` | `SYS 0x25` through `SYS_DRAW_SELF_MASKED` | `r4 = x`, `r5 = y`, `r6 = frame` | None |
| `llvm.avm.draw.erase(i16,i16,i16)` | `SYS 0x26` through `SYS_DRAW_ERASE` | `r4 = x`, `r5 = y`, `r6 = frame` | None |
| `llvm.avm.draw.tilemap(i16,i16,ptr,i16,i16,i16)` | `SYS 0x3E` through `SYS_DRAW_TILEMAP` | `r4 = x`, `r5 = y`, `r6 = map`, `r7 = dims`, `r2 = stride`, `r0 = flags` | None |
| `llvm.avm.draw.filled.rect.white(i16,i16,i8,i8)` | `SYS 0x27` through `SYS_DRAW_FILLED_RECT_WHITE` | `r4 = x`, `r5 = y`, `low8(r6) = width`, `low8(r7) = height` | None |
| `llvm.avm.draw.filled.rect.black(i16,i16,i8,i8)` | `SYS 0x28` through `SYS_DRAW_FILLED_RECT_BLACK` | `r4 = x`, `r5 = y`, `low8(r6) = width`, `low8(r7) = height` | None |
| `llvm.avm.buttons()` | `SYS 0x29` through `SYS_BUTTONS` | None | `r4 = zero-extended mask` |
| `llvm.avm.idle()` | `SYS 0x2A` through `SYS_IDLE` | None | None |
| `llvm.avm.generate.random.seed()` | `SYS 0x2B` through `SYS_GENERATE_RANDOM_SEED` | None | `r4` |
| `llvm.avm.save(ptr,i16)` | `SYS 0x2C` through `SYS_SAVE` | `r4 = buffer`, `r5 = size` | None |
| `llvm.avm.load(ptr,i16)` | `SYS 0x2D` through `SYS_LOAD` | `r4 = buffer`, `r5 = size` | `r4 = canonical Boolean` |
| `llvm.avm.save.exists(i16)` | `SYS 0x2E` through `SYS_SAVE_EXISTS` | `r4 = size` | `r4 = canonical Boolean` |
| `llvm.avm.vsnprintf(ptr,i16,ptr,ptr)` | `SYS 0x2F` through `SYS_VSNPRINTF` | `r4 = dst`, `r5 = size`, `r6 = format`, `r2 = ap` | tied `r4 = signed result` |
| `llvm.avm.vsnprintf.p(ptr,i16,p1,ptr)` | `SYS 0x30` through `SYS_VSNPRINTF_P` | `r4 = dst`, `r5 = size`, `q3 = format`, `r2 = ap` | tied `r4 = signed result` |
| `llvm.avm.set.text.font(p1)` | `SYS 0x31` through `SYS_SET_TEXT_FONT` | `q2 = font` | None |
| `llvm.avm.set.text.mode(i8)` | `SYS 0x32` through `SYS_SET_TEXT_MODE` | `low8(r4) = mode` | None |
| `llvm.avm.draw.text(i16,i16,ptr)` | `SYS 0x33` through `SYS_DRAW_TEXT` | tied `r4 = x`, tied `r5 = baseline y`, `r6 = string` | tied `q2 = final cursor` |
| `llvm.avm.draw.text.p(i16,i16,p1)` | `SYS 0x34` through `SYS_DRAW_TEXT_P` | tied `r4 = x`, tied `r5 = baseline y`, `q3 = string` | tied `q2 = final cursor` |
| `llvm.avm.draw.textfv(i16,i16,ptr,ptr)` | `SYS 0x35` through `SYS_DRAW_TEXTFV` | tied `r4 = x`, tied `r5 = baseline y`, `r6 = format`, `r2 = ap` | tied `q2 = final cursor` |
| `llvm.avm.draw.textfv.p(i16,i16,p1,ptr)` | `SYS 0x36` through `SYS_DRAW_TEXTFV_P` | tied `r4 = x`, tied `r5 = baseline y`, `q3 = format`, `r2 = ap` | tied `q2 = final cursor` |
| `llvm.avm.debug.printfv(ptr,ptr)` | `SYS 0x3D` through `SYS_DEBUG_PRINTFV_PSEUDO` | `r6 = format`, `r2 = ap` | `r4 = signed result` |
| `llvm.avm.debug.printfv.p(p1,ptr)` | `SYS 0x37` through `SYS_DEBUG_PRINTFV_P` | `q3 = format`, `r2 = ap` | `r4 = signed result` |
| `llvm.avm.send.display.command(ptr,i16)` | `SYS 0x39` through `SYS_SEND_DISPLAY_COMMAND_PSEUDO` | `r4 = cmd`, `r5 = n` | None |
| `llvm.avm.get.system.width()` | `SYS 0x3A` through `SYS_GET_SYSTEM_WIDTH_PSEUDO` | None | `r4 = width` |
| `llvm.avm.get.system.height()` | `SYS 0x3B` through `SYS_GET_SYSTEM_HEIGHT_PSEUDO` | None | `r4 = height` |
| `llvm.avm.get.system.display.type()` | `SYS 0x3C` through `SYS_GET_SYSTEM_DISPLAY_TYPE_PSEUDO` | None | `r4 = zero-extended type` |

The SYS instructions and their machine pseudos carry no call-preserved
register mask. Exact physical uses and definitions are modeled directly, and
input-only registers remain live across them. Math calls carry the ordinary
C ABI call-preserved mask and may clobber `q3` and `CC`.

For `SYS_MEMCPY_P`, `r4` is a tied input/definition containing `dst`; `q3` and
`r5` are input-only and are preserved by the service. The source address is
`q3[23:0]`; `q3[31:24]` is ignored, so no normalization is required solely for
this pseudo. The pseudo retains the AS1-read and AS0-write memory operands,
aliasing information, volatility, and ordering constraints of the generic
`llvm.memcpy`.

For `SYS_MEMSET`, `r4` is a tied input/definition containing `dst`; `r5` and
`r6` are input-only and are preserved by the service. Only `low8(r5)` affects
memory. The pseudo retains the AS0 destination memory operand, aliasing
information, volatility, and ordering constraints of the originating memset
operation.

For `SYS_MEMMOVE`, `r4` is a tied input/definition containing `dst`; `r5` and
`r6` are input-only and are preserved by the service. The pseudo retains both
AS0 memory operands, their aliasing relationship, the possibility of overlap,
the transfer size, volatility, and ordering constraints of the originating
memmove operation.


`SYS_VSNPRINTF` and `SYS_VSNPRINTF_P` have a tied `r4` input and result.
Their `r5` size and `r2` variadic cursor inputs are preserved. `SYS_VSNPRINTF`
uses an input-only `r6` data-space format pointer; `SYS_VSNPRINTF_P` uses an
input-only `q3` program-space format pointer and consumes only `q3[23:0]`, so
selection MUST NOT normalize the pointer solely for this service.

Both pseudos carry a bounded address-space-zero write through `dst`, an
address-space-zero read through `ap`, and conservative indirect reads from both
address spaces because `%s` and `%S` obtain their pointers from the variadic
area. `SYS_VSNPRINTF` also carries its explicit address-space-zero format read;
`SYS_VSNPRINTF_P` carries an explicit address-space-one format read. They MUST
NOT be marked `argmemonly`, because the indirectly obtained string pointers are
not intrinsic pointer operands. They have no ordinary call-preserved register
mask.

`SYS_DEBUG_PRINTFV_P` defines `r4` and has input-only, preserved uses of `q3`
and `r2`. The format address is `q3[23:0]`; `q3[31:24]` is ignored, so selection
MUST NOT normalize the pointer solely for this service. Its pseudo carries an
explicit address-space-one format read, an address-space-zero read through
`ap`, conservative indirect reads from both address spaces, indirect AS0 `%n`
writes, and an unmodeled
externally observable debug-output side effect. It MUST NOT be marked
`argmemonly` and has no ordinary call-preserved register mask.

`SYS_SET_TEXT_FONT` has an input-only fixed use of `q2`, consumes only
`q2[23:0]`, and defines hidden selected-font state. A nonnull font operand
carries an address-space-one header read. `SYS_SET_TEXT_MODE` has an input-only
fixed use of `r4`, observes only `low8(r4)`, and defines hidden selected-mode
state. The backend zero-extends the intrinsic's `i8` mode into the complete
physical `r4` use. Both pseudos have no architectural register definitions and
preserve their input registers.

Each text-drawing pseudo has a tied `q2` coordinate input and final-cursor
result. In the tied input, `r4` is initial x and `r5` is initial baseline y; in
the result they contain final x and final baseline y. `SYS_DRAW_TEXT` has an
input-only `r6` data-space string pointer. `SYS_DRAW_TEXT_P` has an input-only
`q3` program-space string pointer. `SYS_DRAW_TEXTFV` has input-only `r6` format
and `r2` variadic-cursor uses. `SYS_DRAW_TEXTFV_P` has input-only `q3` format
and `r2` variadic-cursor uses. Program pointers consume only their logical low
24 bits, so selection MUST NOT normalize them solely for these services.

The draw pseudos have hidden uses of both selected-font and selected-mode state.
They carry a conservative address-space-one read for the selected font records
and images and conservative address-space-zero read/write effects for the
complete framebuffer. Raw draws additionally carry the explicit string read.
Formatted draws carry the same direct and indirect reads as the corresponding
formatted-output service but no destination-buffer write. None is an ordinary
call or carries a call-preserved register mask.

The four explicit-pointer sprite pseudos have input-only fixed uses of `r4`,
`r5`, `q1`, and `r6`, and no architectural register definitions. Their sprite
address is `q1[23:0]`; `q1[31:24]` is ignored, so selection MUST NOT normalize
the pointer solely for an explicit sprite service. Each pseudo carries an
address-space-one read for the header and selected frame and conservative
address-space-zero read and write effects for the complete 1,024-byte
framebuffer. More precise references MAY be used when the sprite dimensions,
frame, and clipping are statically known.

`SYS_SET_SPRITE` has an input-only fixed use of `q2` and no architectural
register definitions. It consumes `q2[23:0]`, ignores `q2[31:24]`, reads the
two-byte AS1 sprite header, and defines hidden selected-sprite state. The four
cached-pointer drawing pseudos have input-only fixed uses of `r4`, `r5`, and
`r6`, no architectural register definitions, and a hidden use of that selected-
sprite state. They carry a conservative AS1 read for the selected frame and
conservative AS0 read and write effects for the complete framebuffer. The
selected-state definition and uses MUST be represented by a chain, token, or
other unmodeled dependency that prevents illegal reordering of `set_sprite`
and cached-pointer draws.

The tile map pseudo has input-only fixed uses of `r4`, `r5`, `r6`, `r7`, `r2`,
and `r0`, no architectural register definitions, and a hidden use of the
selected-sprite state. It carries an AS0 read of unknown extent around the map
pointer (a stride may step backwards), a conservative AS1 read for the selected
frames, and conservative AS0 read and write effects for the complete
framebuffer.

The two filled-rectangle pseudos have input-only fixed uses of `r4-r7` and no
architectural register definitions. Only `low8(r6)` and `low8(r7)` determine
the width and height, but the complete physical registers are preserved across
the service and therefore remain live. Each pseudo carries conservative
address-space-zero read and write effects for the complete 1,024-byte
framebuffer. More precise framebuffer references MAY be used when the clipped
rectangle is statically known.

The five program-string pseudos consume only `q3[23:0]`; `q3[31:24]` is ignored.
Selection MUST NOT normalize the pointer solely for these services. Their
machine memory operands describe AS1 reads and any AS0 reads or writes listed
in Section 49. `SYS_STRNCPY_P` writes at most `n` destination bytes;
`SYS_STRNCAT_P` has an unbounded destination read and writes the append region
and terminator.

The AS0 comparison and string pseudos use the fixed registers shown in the
table. Result-producing services define the complete `r4`. `SYS_MEMCMP` and
`SYS_STRCMP` replace the original left pointer with the comparison result;
`SYS_STRLEN` replaces the source pointer with the length. `SYS_STRNCPY` and
`SYS_STRNCAT` preserve the original destination bit pattern through the tied
`r4` result.

`SYS_DISPLAY` is not an ordinary call. It has an input-only `r4` use and no
architectural register definition. The backend zero-extends the `i1` clear
operand into `r4`. The machine pseudo carries:

- an address-space-zero read of exactly 1,024 bytes beginning at `0x0500`;
- a conservative address-space-zero write of the same range, because a
  nonconstant true `clear` operand clears the framebuffer; and
- an unmodeled externally observable display side effect.

When `clear` is a compile-time false constant, the backend MAY omit the
framebuffer write effect, but it MUST retain the read and the externally
observable side effect. The pseudo has no call-preserved register mask and
preserves every architectural register.

Generic LLVM math intrinsics and recognized libcalls MAY lower directly to
these services when their required semantics match the service definitions in
Section 49.5. Recognized AS0-to-AS0 `memcpy` operations MAY lower to service
`0x0F`. AS0-destination, AS1-source nonvolatile `llvm.memcpy` operations MAY
lower to service `0x10` when their size and legality make the service preferable
to an inline `LDP*`/store sequence. Recognized nonvolatile AS0 `memset`
operations MAY lower to service `0x11` when preferable to an inline store
sequence. Recognized nonvolatile AS0 `memmove` operations MAY lower to service
`0x12` when preferable to an overlap-correct inline sequence. Direct calls or
target builtins for the comparison and string functions lower to services
`0x13-0x1C`. The target display builtin lowers to service `0x1D`. The four explicit-pointer target sprite builtins lower to services
`0x1E-0x21`; `set_sprite` and the four cached-pointer draw builtins lower to
services `0x22-0x26`. The two filled-rectangle
builtins lower to services `0x27-0x28`. Platform and persistence builtins lower
to services `0x29-0x2E`. The formatted-output builtins lower to services
`0x2F-0x30`, the text-state and text-drawing builtins lower to services
`0x31-0x36`, and `debug_printfv_P` lowers to service `0x37`. A compiler MAY
recognize
ordinary C library calls and replace them with the corresponding target
intrinsic when interposition, object-size, and language rules permit it.

### 59.2. Optimization and scheduling

`debug_putc`, `debug_printfv_P`, `debug_break`, `millis`, and `millis32`
retain the observable or evolving-state constraints specified in their service
definitions. The debug-output services retain an ordering chain or unmodeled
side effect; `debug_printfv_P` additionally carries its explicit and indirect
AS0/AS1 reads. `debug_break` is a scheduling barrier at its source position.

`buttons` and `generate_random_seed` read evolving hardware state and retain a
chain or unmodeled side effect. `idle` is an observable scheduling and power-
management point. None of these services may be speculated, duplicated, or
common-subexpression eliminated.

`save`, `load`, and `save_exists` are mutually ordered externally observable
persistent-storage operations. `save` reads the buffer, `load` may
write it, and `save_exists` has no AVM-memory effect. None may be removed,
duplicated, speculated, or reordered relative to another persistence service.
They also remain ordered relative to AVM memory operations that may alias the
buffer when applicable.

The floating-point math intrinsics are deterministic, have no observable memory effects,
set neither `errno` nor floating-point exception state, and have no observable
side effects. They MAY be common-subexpression eliminated, duplicated,
speculated, or reordered when ordinary data dependencies and the requested
floating-point semantics permit it. This IR contract does not apply to ordinary
`math.h` runtime calls: those entry points report domain and range errors through
`errno` (`math_errhandling == MATH_ERRNO`). Optimizations that discard those
memory effects require an errno-independent math contract.

The memory services have their precise address-space effects:

- `memcpy` reads address space zero and writes address space zero.
- `memcpy_P` reads address space one and writes address space zero.
- `memset` writes address space zero and reads no memory.
- `memmove` reads address space zero and writes address space zero, and its
  source and destination may overlap.
- `memcmp_P` and `strcmp_P` read address spaces zero and one.
- `strlen_P` reads address space one.
- `strncpy_P` reads address space one and writes address space zero.
- `strncat_P` reads address spaces zero and one and writes address space zero.
- `memcmp`, `strcmp`, and `strlen` read address space zero.
- `strncpy` reads and writes address space zero through nonoverlapping source
  and destination objects.
- `strncat` reads and writes address space zero through nonoverlapping source
  and destination objects.
- Each explicit-pointer sprite draw reads its address-space-one sprite object
  and reads and writes the fixed address-space-zero framebuffer range
  `0x0500-0x08FF`.
- `set_sprite` reads a two-byte address-space-one header and updates hidden
  selected-sprite state without accessing the framebuffer.
- Each cached-pointer sprite draw reads the hidden selected-sprite state and the
  selected address-space-one frame, then reads and writes the fixed framebuffer
  range `0x0500-0x08FF`.
- Each filled-rectangle service reads and writes the fixed address-space-zero
  framebuffer range `0x0500-0x08FF`.
- `draw_tilemap` reads an address-space-zero map, the hidden selected-sprite
  state and the selected address-space-one frames, then reads and writes the fixed
  framebuffer range `0x0500-0x08FF`.
- `vsnprintf` reads its AS0 format, the AS0 variadic area, and any AS0 or AS1
  strings selected by the format, and writes its bounded AS0 destination.
- `vsnprintf_P` has the same indirect effects and additionally reads its AS1
  format.
- `debug_printfv_P` reads its AS1 format, the AS0 variadic area, and any AS0 or
  AS1 strings selected by the format, and produces externally observable debug
  output without writing a destination buffer; `%n` may write indirect AS0 RAM.
- `debug_printfv` has the same effects with an AS0 format.
- `set_text_font` conditionally reads an AS1 font header and defines hidden
  selected-font state.
- `set_text_mode` defines hidden selected-mode state.
- `draw_text` reads an AS0 string, hidden text state, and selected AS1 font data,
  then reads and writes the fixed framebuffer.
- `draw_text_P` reads an AS1 string, hidden text state, and selected AS1 font
  data, then reads and writes the fixed framebuffer.
- `draw_textfv` and `draw_textfv_P` have the formatter's explicit and indirect
  AS0/AS1 reads, read hidden text state and selected AS1 font data, and read and
  write the fixed framebuffer; they perform no destination-buffer write.

They MUST NOT be speculated or reordered across accesses that may alias a
written destination or, for a copy or move, the source. They MAY be eliminated,
combined, or otherwise transformed only when the ordinary legality rules for
the corresponding nonvolatile `memcpy`, `memset`, or `memmove` operation
permit it. A `memmove` may be converted to `memcpy` only when overlap is proven
impossible. Read-only comparison and length calls may be eliminated when their
results are dead, but they may not be moved across stores that can modify any
byte they inspect. String-copy and concatenation calls may be transformed only
when their NUL-termination, padding, bound, and aliasing semantics are
preserved. Formatted-output calls must remain ordered relative to stores that may change
their format, variadic arguments, or referenced strings and, for buffer
services, relative to accesses that may observe destination writes.
Both debug formatters additionally remain ordered with other observable debug
output and MUST NOT be removed, duplicated, or speculated. Buffer-service
results and writes may be eliminated only when ordinary nonvolatile memory-
effect and undefined-behavior rules permit it.


Text-state operations and text draws carry an additional hidden-state ordering
chain. `set_text_font` and `set_text_mode` MUST NOT move across a draw that may
observe the changed selection. A draw MUST remain ordered relative to stores
that may change its explicit or indirect strings, format, variadic area, font
records, or glyph images, and relative to accesses that may alias the
framebuffer. A text draw may be removed only when both its cursor result and all
framebuffer writes are dead and its remaining reads and hidden-state uses are
unobservable under the ordinary nonvolatile rules.

`display` reads the complete framebuffer and may clear it. It also performs an
externally observable hardware update regardless of the `clear` value. It MUST
NOT be removed, duplicated, speculated, common-subexpression eliminated, or
reordered across another display operation. It MUST remain ordered relative to
any access that may alias the framebuffer range `0x0500-0x08FF`. Operations on
provably disjoint memory may be reordered only when doing so preserves all
other observable-service ordering constraints.

A sprite drawing service has no physical-display side effect, but its
framebuffer writes are observable. It MUST NOT be speculated or reordered
across an access that may alias `0x0500-0x08FF`. It MAY be removed only when
all of its framebuffer writes are proven dead, and MAY be reordered relative
to provably disjoint memory only when the AS1 sprite read and all other
dependencies remain valid. `set_sprite` and cached-pointer draws additionally
carry a hidden selected-state dependence. `set_sprite` MUST NOT be duplicated,
commoned, or reordered across another `set_sprite` or a cached-pointer draw.
A cached-pointer draw MUST NOT move across a `set_sprite` that may determine its
selection. `set_sprite` MAY be removed only when its selected-state update and
header read are both proven unobservable before replacement or function exit.

A filled-rectangle service likewise has no physical-display side effect, but
its framebuffer writes are observable. It MUST NOT be speculated or reordered
across an access that may alias `0x0500-0x08FF`. It MAY be removed only when
all affected framebuffer writes are proven dead, and MAY be reordered relative
to provably disjoint memory when all other dependencies remain valid.

### 59.3. Source-language interfaces

Recommended target-specific C interfaces:

```c
void     __avm_debug_putc(unsigned char value);
void     __avm_debug_break(void);
uint16_t __avm_millis(void);
uint32_t __avm_millis32(void);
uint8_t  __avm_buttons(void);
void     __avm_idle(void);
uint16_t __avm_generate_random_seed(void);
void     __avm_save(const void *buffer, size_t size);
bool     __avm_load(void *buffer, size_t size);
bool     __avm_save_exists(size_t size);

int __avm_vsnprintf(
    char *restrict dst, size_t size,
    char const *restrict format, va_list ap);
int __avm_vsnprintf_P(
    char *restrict dst, size_t size,
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);
int __avm_debug_printfv_P(
    char const __attribute__((address_space(1))) *restrict format,
    va_list ap);

typedef struct __attribute__((packed)) {
    uint8_t h;
    int8_t  yoff;
    uint8_t w;
    int8_t  xoff;
    uint8_t image_offset[2];
    uint8_t xadv;
} avm_font_glyph_t;

typedef struct __attribute__((packed)) {
    uint8_t line_height;
    uint8_t glyph_first;
    uint8_t num_glyphs;
    uint8_t data[];
} avm_font_t;

typedef enum {
    AVM_TEXT_OVERWRITE = 0,
    AVM_TEXT_WHITE_TRANSPARENT = 2,
    AVM_TEXT_BLACK_TRANSPARENT = 3,
} avm_text_mode_t;

typedef struct {
    int16_t x;
    int16_t baseline_y;
} avm_text_cursor_t;

void __avm_set_text_font(
    avm_font_t const __attribute__((address_space(1))) *font);
void __avm_set_text_mode(uint8_t mode);
uint32_t __avm_draw_text(
    int16_t x, int16_t baseline_y, char const *string);
uint32_t __avm_draw_text_P(
    int16_t x, int16_t baseline_y,
    char const __attribute__((address_space(1))) *string);
uint32_t __avm_draw_textfv(
    int16_t x, int16_t baseline_y, char const *format, va_list ap);
uint32_t __avm_draw_textfv_P(
    int16_t x, int16_t baseline_y,
    char const __attribute__((address_space(1))) *format, va_list ap);

float __avm_sinf(float x);
float __avm_cosf(float x);
float __avm_atan2f(float y, float x);
float __avm_tanf(float x);
float __avm_expf(float x);
float __avm_logf(float x);
float __avm_log2f(float x);
float __avm_log10f(float x);
float __avm_powf(float x, float y);
float __avm_hypotf(float x, float y);
float __avm_fmodf(float x, float y);

void __avm_display(bool clear);

void __avm_draw_sprite_overwrite(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_plus_mask(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_self_masked(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);
void __avm_draw_sprite_erase(
    int16_t x, int16_t y, avm_progmem_cptr sprite, uint16_t frame);

void __avm_set_sprite(avm_progmem_cptr sprite);
void __avm_draw_overwrite(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_plus_mask(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_self_masked(int16_t x, int16_t y, uint16_t frame);
void __avm_draw_erase(int16_t x, int16_t y, uint16_t frame);

void __avm_draw_tilemap(
    int16_t x, int16_t y, const void *map, uint16_t dims,
    uint16_t stride, uint16_t flags);

void __avm_draw_filled_rect_white(
    int16_t x, int16_t y, uint8_t width, uint8_t height);
void __avm_draw_filled_rect_black(
    int16_t x, int16_t y, uint8_t width, uint8_t height);

int      __avm_memcmp_P(const void *lhs, avm_progmem_cptr rhs, uint16_t n);
int      __avm_strcmp_P(const char *lhs, avm_progmem_cptr rhs);
uint16_t __avm_strlen_P(avm_progmem_cptr src);
char    *__avm_strncpy_P(char *dst, avm_progmem_cptr src, uint16_t n);
char    *__avm_strncat_P(char *dst, avm_progmem_cptr src, uint16_t n);

int      __avm_memcmp(const void *lhs, const void *rhs, uint16_t n);
int      __avm_strcmp(const char *lhs, const char *rhs);
uint16_t __avm_strlen(const char *src);
char    *__avm_strncpy(char *dst, const char *src, uint16_t n);
char    *__avm_strncat(char *dst, const char *src, uint16_t n);
```

Clang builtins or runtime wrappers lower these interfaces to the target
intrinsics. The target math library supplies the standard C float math names. The
compatibility math builtins and target intrinsics lower to these ordinary
functions rather than SYS instructions.

`memcpy_P` and `__builtin_avm_memcpy_p` use the conventional source signature
specified in Section 56.4. Clang lowers the builtin to generic
AS0-destination, AS1-source `llvm.memcpy`, returns the original `dst` expression
value, and leaves selection of inline code versus `SYS 0x10` to the AVM
backend.

The standard C `memset` interface and `__avm_memset` use the signature from
Section 56.4. Clang may emit generic `llvm.memset`; the AVM optimizer or backend
may instead use `llvm.avm.memset` when retaining a pointer result is useful.
Both representations preserve the ordinary C rule that the low eight bits of
`val` are repeated and leave selection of inline stores versus `SYS 0x11` to
the backend.

The standard C `memmove` interface and `__avm_memmove` use the signature from
Section 56.4. Clang may emit generic `llvm.memmove`; the AVM optimizer or
backend may instead use `llvm.avm.memmove` when retaining a pointer result is
useful. Both representations preserve overlapping-range semantics and leave
selection of an overlap-correct inline sequence versus `SYS 0x12` to the
backend.


The target comparison and string builtins lower directly to the typed
intrinsics in Section 59. The conventional `_P` spellings may be exposed as
function-like macros or recognized direct builtins; address-taking continues
to use out-of-line runtime wrappers. Standard AS0 names may remain ordinary
Clang library builtins and be recognized during optimization, while target
headers use the `__avm_*` forms when direct service selection is required.

The target builtin spellings `__builtin_avm_vsnprintf` and
`__builtin_avm_vsnprintf_p`, together with the target aliases
`__avm_vsnprintf` and `__avm_vsnprintf_P`, lower to `llvm.avm.vsnprintf` and
`llvm.avm.vsnprintf.p`, respectively. The backend assigns `dst`, `size`,
`format`, and `ap` to the fixed registers listed in Section 59.1 and selects
`SYS 0x2F` or `SYS 0x30`. The program-format operand is not normalized solely
for `SYS 0x30`. Address-taking uses the out-of-line runtime functions. Inline
`snprintf` and `snprintf_P` wrappers may construct a `va_list` and call the
corresponding `vsnprintf` interface; they inherit the format language in
Section 49.27.

`__builtin_avm_debug_printfv_p` and `__avm_debug_printfv_P` lower to
`llvm.avm.debug.printfv.p`. The backend assigns the program format to `q3`, the
cursor to `r2`, selects `SYS 0x37`, and receives the signed result in `r4`.
The program-format operand is not normalized solely for this service.
Address-taking uses the out-of-line runtime function.

Target format diagnostics must understand the AVM `%S` and `%P` extensions and
the supported integer lengths, including `ll`. Applying an unmodified host
`printf` format attribute is not conforming when it diagnoses `%S` as a wide
string or fails to recognize `%P`.

`__avm_display` and `__builtin_avm_display` lower to
`llvm.avm.display(i1)`. The backend materializes the canonical boolean in `r4`
and selects `SYS 0x1D`. The operation retains its framebuffer memory effects
and externally observable display side effect.

The four `__avm_draw_sprite_*` interfaces lower to their corresponding
`llvm.avm.draw.sprite.*` intrinsics. The backend assigns `x`, `y`, `sprite`, and
`frame` to `r4`, `r5`, `q1`, and `r6`, respectively, and selects
`SYS 0x1E-0x21`. These operations retain the explicit AS1 sprite read and fixed
framebuffer read/write effects described in Sections 49.21 and 59.2.

`__avm_set_sprite` lowers to `llvm.avm.set.sprite`; the backend assigns the
pointer to `q2` and selects `SYS 0x22`. The four shorter `__avm_draw_*`
interfaces lower to `llvm.avm.draw.overwrite`, `llvm.avm.draw.plus.mask`,
`llvm.avm.draw.self.masked`, and `llvm.avm.draw.erase`. The backend assigns
`x`, `y`, and `frame` to `r4`, `r5`, and `r6`, respectively, and selects
`SYS 0x23-0x26`. These operations retain the hidden selected-sprite ordering,
AS1 reads, and framebuffer effects described in Sections 49.21 and 59.2.

The two `__avm_draw_filled_rect_*` interfaces lower to their corresponding
`llvm.avm.draw.filled.rect.*` intrinsics. The backend assigns `x`, `y`,
`width`, and `height` to `r4`, `r5`, `low8(r6)`, and `low8(r7)`,
respectively, and selects `SYS 0x27-0x28`. These operations retain the fixed
framebuffer read/write effects described in Sections 49.22 and 59.2.


The text-state and text-drawing interfaces lower to the corresponding
`llvm.avm.set.text.*`, `llvm.avm.draw.text*`, and
`llvm.avm.draw.textfv*` intrinsics. The backend selects `SYS 0x31-0x36` with
the fixed registers from Section 59.1. `set_text_font` and `set_text_mode`
retain hidden selected-state definitions; drawing operations retain hidden uses
of that state, selected-font AS1 reads, their explicit and indirect source
reads, and fixed-framebuffer effects.

The four low-level drawing interfaces return a packed `uint32_t` whose low and
high halves are final x and final baseline y. Runtime headers SHOULD convert
that representation to `avm_text_cursor_t`. They MAY expose inline
`avm_draw_text`, `avm_draw_text_P`, `avm_draw_textfv`, and
`avm_draw_textfv_P` wrappers and variadic `avm_draw_textf` and
`avm_draw_textf_P` conveniences. A variadic convenience must construct a
`va_list` and use the corresponding `fv` interface; it does not receive a
separate SYS identifier.

Target format diagnostics for formatted text use the same grammar and AVM `%S`
and `%P` extensions as Section 49.27. Unlike `vsnprintf`, formatted text has no
bounded destination or output-count result, and diagnostics or lowering MUST
not impose a 32767-byte output-count limit on the text sink.

## 60. Code model and C++ policy

The default code model is large. The supported relocation model is static.

Source-level direct jumps and calls normally use the relaxable pseudos `JMP symbol` and `CALL symbol`, allowing the linker to choose the shortest valid form for the final 24-bit layout. Exact-width forms use the distinct mnemonics `JMP8`, `JMP16`, `JMPF`, `CALL8`, `CALL16`, and `CALLF`.

The initial C++ environment supports:

- Classes and member functions.
- Templates.
- Virtual dispatch.
- Nonlocal static constructors and destructors.
- Function-local static constructors and destructors.
- Placement `new`.
- Function overloading.

Exceptions are disabled by default, and an explicit `-fexceptions` enables the
exception runtime in [Section 69.3](#693-exception-metadata-aveh5). Typed
`typeid` and `dynamic_cast` remain unavailable because RTTI is disabled, and
ordinary C++ allocation operators and thread-local storage remain disabled. The
exception type descriptors of [Section 60.1](#601-flash-resident-rtti) are present
in any program that throws.

AVM vtables and construction vtables reside in AS1 program memory. An object's
vptr is a 24-bit AS1 pointer to the vtable address point. Every vtable
component occupies three little-endian bytes: function entries and RTTI descriptor
addresses hold 24-bit program addresses, and signed offsets use 24-bit
two's-complement form. Virtual calls load function entries with `LDP24`.
A member-function pointer contains a 24-bit field and a signed 16-bit
`this` adjustment, with no padding. A virtual method in zero-based slot `i`
uses `(i << 1) | 1` in the first field. Dispatch removes the tag and
multiplies the slot index by three to find the entry. A nonvirtual member
uses its full code address, whose low bit is zero because member functions
are aligned to two bytes. A zero first field denotes a null member pointer.
VTTs also reside in AS1 and contain 24-bit vtable address points.

Startup runs `.init_array` entries before `main()` or sketch `setup()`.
Clang emits nonlocal global object destructors into program-memory `.fini_array`
entries, visited in reverse order during normal termination. Function-local
static objects register destructors only after construction; the linker reserves
one five-byte RAM slot per live object, plus a two-byte next-slot pointer. The
shared two-byte construction phase lives in the raw startup stack frame and is
counted by ordinary stack analysis. The registry code and static RAM are linked
only when needed. Programs with only nonlocal destructors need no RAM registry.

`<stdlib.h>` provides C99 `atexit`, `exit`, `_Exit`, and `abort`, with C linkage
and nonreturning declarations usable in C99 and C++. Returning from ordinary
`main()` and calling `exit(status)` perform normal termination: registered
callbacks and applicable C++ destructors execute, then `avm_halt()` stops guest
execution. `exit` does not unwind automatic objects. `_Exit(status)` and the
weak `abort()` implementation call `avm_halt()` immediately, skipping normal
cleanup. Calling `avm_halt()` directly also skips cleanup. These operations do
not reset hardware or flush hosted streams. Hardware has no process exit-status
interface, so `exit` and `_Exit` discard their status argument. The test CRT
retains its P/F report from `avm_test_main()`'s return value, after cleanup;
explicit `exit` bypasses that return path and report. The sketch CRT still calls
`setup()` once and `loop()` indefinitely, with no per-iteration termination work.
A sketch can terminate explicitly with `exit`.

`atexit` returns zero on success and nonzero when full. The default capacity is
32 outstanding registrations. Set `-Wl,--avm-atexit-capacity=N` with `avm-clang`
(or `--avm-atexit-capacity=N` with `avm-ld`) to choose 1..255 entries, subject to
the static-RAM limit. A capacity below 32 deliberately relaxes the C99 minimum
guarantee. The linker sizes storage after LTO and section GC; no runtime rebuild
is needed. Repeated registrations are distinct entries. An entry is consumed
before its callback runs. Registrations during cleanup run before earlier
pending entries, reusing consumed capacity. As in C99, recursively calling
`exit` has undefined behavior.

`at_quick_exit` uses a separate table of 32 callbacks, the C11 minimum, and returns
nonzero when the table is full or the function is NULL. `quick_exit(status)`
calls those callbacks in reverse registration order, removing each entry before
its call, and then calls `_Exit(status)`. It never runs `atexit` callbacks or C++
destructors, and it does not depend on the `atexit` capacity option. The table
holds three-byte code pointers and a one-byte count, 97 bytes in total. It is
linked only when a program references `at_quick_exit` or `quick_exit`.

Plain C uses packed three-byte function pointers plus a one-byte count:
`3 * N + 1` bytes (13 at capacity 4; 97 at capacity 32). No callback table or
count is linked without a live `atexit` reference, including programs returning
from `main`, programs using only `exit`, and existing C++ destructor programs.
Immediate termination does not itself pull in the normal termination registry.
With nonlocal or local C++ destructors, callbacks share the local-destructor LIFO:
each slot contains a three-byte code pointer and a two-byte phase/tag. This
preserves exact reverse registration order within a construction phase and
ordering around completed global constructions. Mixed storage is
`5 * (N + L) + 3` bytes, where L is the number of live local-static destructor
slots; static bookkeeping is a shared next pointer and callback count. At
capacity 32 this is 163 bytes plus five per local-static destructor, excluding
the objects and their existing guards. No heap or analysis-only target records
are stored in guest RAM. The shared phase/tag supports at most 32767 fini-array
entries; the linker rejects a larger array when construction tracking is linked.

Global construction/destruction hooks identify the object's fini-array stub
with its ordinary 24-bit code pointer. Its final array position supplies the
phase across translation units and initialization priorities. The phase advances
only after construction completes. Explicit `exit` also links construction
tracking, so unfinished nonlocal objects are skipped when exiting during
initialization. Even an explicit C++ `exit` without callbacks needs no additional
static termination storage: its phase is in the startup frame and there is no
dynamic-table pointer, callback table, or count. The supplied CRTs reserve and
initialize the two-byte phase once at startup, including when unused; this is
stack usage, not static RAM, and adds no sketch-loop work. Rebuild C++
objects when updating this runtime/compiler hook ABI. The default configuration
still disables `__cxa_atexit`.

The default linker places `.data.avm_local_dtor_slot.*` contiguously at the start
of `.data`, followed by optional callback capacity and shared bookkeeping.
Custom SECTIONS layouts must reproduce this contract:
`__avm_local_dtor_slots_start/end` bound the compiler slots;
`__avm_termination_slots_end` follows the callback slots;
`__avm_termination_next` names a zero-initialized two-byte pointer when there is
a mixed dynamic table; `__avm_termination_phase` aliases the absolute
`__avm_crt_termination_phase` address exported for the raw startup frame.
`__builtin_avm_termination_context()` reserves and initializes that word in
`_start`; the backend exports its finalized address relative to the loader's
initial SP of 0x0A00. Absolute `__avm_termination_entry_size` is 3 or 5 and
`__avm_atexit_capacity` is the requested capacity. A custom CRT without the
stack-context contract requires a two-byte static phase fallback. Plain C omits
mixed-registry static bookkeeping. Explicit section-start overrides
also bypass default allocation. The capacity option configures the default AVM
layout, not user-supplied SECTIONS allocation expressions.

Writable AS0 global objects are placed in `.data` or `.data.*`. Immutable AS0
global objects and string literals are placed in `.flash` or `.flash.*` (section
9.1). A source-level `const` qualifier never changes the address space because an
unqualified C pointer must still be able to address the object.

Functions are placed in `.text`. Data objects explicitly declared in AS1 are
placed in `.rodata` or `.rodata.*` and are accessed through 24-bit program
pointers and `LDP*`; they are not writable. The frontend or runtime headers MAY
provide target-specific attributes or macros for selecting AS1 program storage, but the LLVM address space and ELF section
contracts are authoritative.

Zero-initialized AS0 globals in `.data` are emitted with
explicit zero initializer bytes.

### 60.1. Flash-resident RTTI

With `-fexceptions`, Clang emits an Itanium type descriptor for each type that a
`throw` names. Each descriptor, and its mangled type-name string, is an AS1
constant in program flash, so neither occupies RAM. Descriptors and names are
`linkonce_odr` with COMDAT groups, so the linker keeps one copy of each type's
descriptor even when several translation units throw that type, and distinct types
keep distinct descriptors. The fundamental-type descriptors that the standard
library would otherwise supply, such as `_ZTIi`, are emitted by each translation
unit that throws them.

Every pointer field is a 24-bit program address in three little-endian bytes. The
layouts are:

| Descriptor | Layout | Size |
|---|---|---:|
| Class without bases, fundamental types, and function types | vtable address point, type name | 6 bytes |
| Single public nonvirtual base | vtable address point, type name, base descriptor | 9 bytes |
| Multiple or virtual bases | vtable address point, type name, `u16` flags, `u16` base count, then per base a base descriptor and a 32-bit offset-and-flags word | 10 bytes, plus 7 per base |
| Pointer | vtable address point, type name, `u16` flags, pointee descriptor | 11 bytes |
| Reference marker for a non-const pointer caught by reference | vtable address point of the marker vtable, three reserved zero bytes, underlying pointer descriptor | 9 bytes |

A pointer descriptor's flag word holds the pointee's qualifiers and attributes, as
Itanium defines them: `0x01` const, `0x02` volatile, `0x04` restrict, `0x08`
incomplete, and `0x40` noexcept for a function pointee. Clang sets `0x10`, the
class-incomplete bit, only for member pointers, so an ordinary pointer with it is
malformed. AVM adds `0x80` for a pointer whose representation is 24 bits: a function
pointer, or a pointer into program memory. Clang takes the width from the target's
pointer and function-pointer widths, not from the spelling of the type, so a
16-bit data pointer leaves the bit clear. Any other bit is reserved, and the runtime
treats a descriptor that sets one as malformed.

A reference marker is not a standard descriptor. A catch of a pointer that is not
const-qualified, by reference, names the marker of its reference type, `_ZTIR` followed
by the pointer's mangled name. The marker's vtable is `__avm_eh_exact_pointer_ref_type_info`,
so the runtime classifies it by that vtable alone, and it matches the thrown pointer
type exactly. The marker is linkonce_odr with a comdat, like the descriptors it names.

The vtable address point is the vtable symbol plus six: two 24-bit entries precede
it, as in every AVM vtable. Clang names that address point with
`getelementptr` over a zero-length AS1 array declaration and does not mark the
address calculation `inbounds`, because the vtable's length is not known to the
translation unit. The runtime defines each support vtable as a nine-byte object,
which keeps its address point inside the object (see [runtime/README.md](../runtime/README.md)).

The runtime defines the support vtables that descriptors name in program space:
`__class_type_info`, `__fundamental_type_info`, `__si_class_type_info`,
`__vmi_class_type_info`, `__pointer_type_info`, `__enum_type_info`,
`__function_type_info`, `__pointer_to_member_type_info`, and `__array_type_info`.
The runtime interprets the class descriptors to match catch clauses against public base
subobjects, virtual or nonvirtual, as [Section 69.3](#693-exception-metadata-aveh5)
describes. It reads the vtable address point to classify a descriptor, and the base
descriptors and offset-and-flags words of the single and multiple inheritance layouts.
It also reads the pointer descriptors and markers to match pointer catches, as Section
69.3 describes.
For a virtual base, the upper 24 bits of the offset-and-flags word are not an object
offset. They are a signed byte displacement from the vtable address point of the
containing class to a slot, and that slot holds the base's displacement from the
containing subobject. The runtime reads the slot through the vptr of the containing
subobject. Dynamic `typeid` is described in the subsections below, and `dynamic_cast` is not implemented.

Virtual-base slots are three-byte entries. Clang places each one before the address point,
with the offset-to-top and RTTI entries, and `getVirtualBaseOffsetOffset` gives its byte
displacement from the address point. The vptr that a class object stores is also three
bytes. The compiler loads a virtual base displacement with `PtrDiffTy`, which is 16 bits
on AVM, so it reads the low 16 bits of the slot, while the runtime reads all 24 bits and
sign-extends them. The two agree for every displacement that fits a 16-bit signed value,
and a displacement that does not fit would need an object larger than 32 KiB.

With `-frtti`, which the AVM driver leaves off by default, static `typeid` names the type's descriptor in the flash window. Clang places descriptors in `.avm.rtti.type` sections and type names in `.avm.rtti.name` sections. Under `-fdata-sections` each object gets a section named after its symbol, as in `.avm.rtti.type._ZTI5Alpha`, so the linker can discard unused objects independently. The default AVM layout gathers the RTTI inputs into one `.avm.rtti` output section that follows `.flash`, and `.text` follows that section. The section lies in program addresses `0x0500` through `0xF9FF`, which the window aliases, and its bytes count toward the window's 62,720-byte capacity. An overflow fails the link:

```text
ld.lld: error: AVM RTTI flash-window overflow:
RTTI section ends at program address 0x00FA10,
but the last addressable byte is 0x00F9FF
```

The AS0 alias of a descriptor or a type name is its 24-bit program address plus `0x0600`, a 16-bit address in the window. Clang forms the alias with 32-bit arithmetic, truncates the sum to 16 bits, and uses the result as an ordinary AS0 pointer. The same form appears in function bodies and in constant initializers. A constant initializer holds a 16-bit data reference to the descriptor, and the linker resolves it to the alias.

The alias is formed from the program address at run time, so a relocation does not show which descriptors `typeid` names. Each `typeid` operand therefore adds a weak undefined marker, `__avm_rtti_alias.<symbol>`, for its descriptor and its type name. The linker resolves each marker to the definition that the link selected and checks that definition's window placement. If the link keeps a `-fno-rtti` copy of a descriptor that a `-frtti` object names, and that copy lies outside the window, the link fails and the error names the symbol. A window-resident copy wins a link that keeps it, and the other copy is discarded:

```text
ld.lld: error: AVM type_info descriptor '_ZTI5Alpha' is not addressable through the AS0 flash window
```

A `type_info` object is six bytes: a 24-bit vptr, then the 24-bit program address of its mangled name. Its alignment is one byte, and its name pointer is a program address. `name()` returns the AS0 alias of that name as a `const char*`, which points into flash, so the name is never copied. Equality compares the object addresses and the name addresses, and it falls back to comparing the names. `before()` orders the names with `strcmp`. `hash_code()` is a 16-bit FNV-1a hash, and its multiplication by `0x0193` is written as shifts and adds. The runtime defines the out-of-line destructor. Static `typeid` needs no RAM and no initialization. `std::bad_cast` and `dynamic_cast` are not implemented.

#### Dynamic typeid

A polymorphic object stores its vptr in its own RAM, as three bytes that hold a 24-bit
program address. The address names the vtable's address point. Each vtable entry is three
bytes, and the entries before the address point hold the offset to top at vptr - 6, and
the RTTI descriptor address at vptr - 3. A virtual base adds more entries before them,
and the RTTI slot stays immediately before the address point.

Typeid of a polymorphic glvalue calls the runtime helper `__avm_typeid_from_object`
with the AS0 address of the subobject that the operand names. The helper, in
`runtime/lib/rtti_dynamic.c`, reads the three vptr bytes from that RAM, reads the
descriptor address with a 24-bit program-space load at vptr - 3, and checks that
the descriptor's six-byte prefix lies in the window: `0x0500 <= P` and `P + 6 <= 0xFA00`.
It returns the AS0 alias `P + 0x0600` as an ordinary 16-bit pointer, which is the
canonical `std::type_info` that static typeid names, so the two forms compare equal.
The helper uses no heap, no RAM, and no hierarchy walk, and it calls `abort()` on a null
object, an object whose three vptr bytes would pass the end of 16-bit RAM, a vptr too
small to hold its slot, a zero slot, or a slot outside the window.
A malformed slot therefore ends the program at the lookup, and it never yields an
alias of zero or of an arbitrary address.

Clang emits the helper call before any generic vtable load, so the three-byte vptr and
the 24-bit slot never pass through a 16-bit AS1 load. A null pointer operand is checked
first. A null dereference branches to `__cxa_bad_typeid`, which is a potentially
throwing call. Operands that are not polymorphic, and polymorphic operands whose most
derived type is known, keep their static lowering. A polymorphic operand is evaluated
once, and a nonpolymorphic operand is not evaluated.

Each vtable and each construction vtable with RTTI names its class's descriptor and
type name with the same weak markers that static typeid emits, so the linker checks
the window placement of every descriptor that a dynamic lookup can reach. A descriptor
that is outside the window fails the link even when the program never names its type,
and the error names the symbol. The static descriptor is emitted once per class, so the
dynamic and static forms name the same object.

A subobject query uses that subobject's own vptr. Its address is not the complete
object's address, and the offset to top relates the two. During construction and
destruction, each class's vptr names the class whose constructor or destructor is running,
so a construction vtable's RTTI slot names the class under construction. A constructor or
destructor therefore sees the dynamic type that the standard specifies at that point.

A vtable emitted without RTTI has a null RTTI slot, and the runtime does not fabricate a
descriptor for it. A link that keeps such a vtable and links the dynamic helper would
otherwise abort at the first query, so the linker checks it instead. When
`__avm_typeid_from_object` or `__dynamic_cast` is defined in a live section after symbol
resolution, LTO, and garbage collection, every retained ordinary C++ vtable must contain a
valid RTTI reference.
Otherwise the link fails:

```text
ld.lld: error: AVM polymorphic RTTI required, but selected vtable '_ZTVN10rtti_mixed7DerivedE' has no RTTI entry
```

The check covers complete-object vtables (`_ZTV`) and construction vtables (`_ZTC`),
including vtables with local linkage. It reads the definition that the link selected, so
a discarded COMDAT copy does not count, and a retained RTTI-enabled copy that wins is
accepted. Each selected vtable needs a three-byte program-address entry whose target is a
live `_ZTI` descriptor. That descriptor must be nonzero and lie in the flash window, with
the same bounds as the alias check. A reference to an undefined or zero target, or to a
descriptor outside the window, is reported as an invalid RTTI target. A vtable whose extent
cannot be verified, because it is zero-sized or lies outside its input section, is rejected.

The nine `__cxxabiv1` kind placeholders that `eh_cxa.c` defines are excluded, since they
are zero-filled classifiers and not vtables. `_ZTVSt9type_info` is excluded as well. The
runtime compiles its key function without RTTI, and the class has a deleted copy
constructor and no other constructor, so no object can have that exact dynamic type.
`std::exception` and `std::bad_typeid` carry RTTI and are checked like any other vtable.

The check runs only when a live helper exists. A program without dynamic `typeid` or a
class `dynamic_cast` keeps its existing behavior, and an exception-only program never links
the helper. Static
`typeid` alone does not activate the check. An undefined helper, a helper that
`--gc-sections` removes, and an unused archive member do not activate it either. The check
changes only which links are accepted. An accepted image has the same bytes as before.

The check is conservative. The linker does not prove which objects a dynamic query can
reach, so while the helper is live it rejects every retained RTTI-disabled ordinary vtable,
including a class that no query reaches. A mixed program whose selected vtable lacks RTTI
therefore fails at link time, where it previously aborted at the first query. A program that
links without the helper is unaffected.

#### std::bad_typeid

The class is `std::bad_typeid`, and its mangled names use the length of the identifier
(`bad_typeid` has ten characters): the descriptor is `_ZTISt10bad_typeid`, the vtable is
`_ZTVSt10bad_typeid`, and the complete destructor is `_ZNSt10bad_typeidD1Ev`. It derives
publicly from `std::exception`, whose descriptor is `_ZTISt9exception`. The object is three
bytes, its vptr alone. The vtable holds the offset to top, the descriptor, the complete and
deleting destructors, and `what()`, which returns `"std::bad_typeid"`.

`eh_bad_typeid.cpp` defines the out-of-line members and `__cxa_bad_typeid`. It is compiled
with `-frtti -fexceptions`, so the throw is an ordinary `__cxa_allocate_exception` and
`__cxa_throw` with the 53-byte header, and the thrown descriptor is `_ZTISt10bad_typeid`.
`exception_base.cpp` defines the members of `std::exception`, also with `-frtti`. The
runtime keeps no static state for either class. A catch of `std::bad_typeid` or of
`std::exception` matches through the ordinary typed matcher, and the object is destroyed
once by `__cxa_end_catch` and freed once.

Only one exception can be active. A throw from a handler or from a destructor that runs
while another exception unwinds therefore aborts, which means `std::bad_typeid` is not
thrown inside such a context. An uncaught `std::bad_typeid` ends the program through the
unhandled-exception path that the other exceptions use.

#### Dynamic cast

`dynamic_cast` to a class pointer or reference calls `__dynamic_cast`, which
`runtime/lib/dynamic_cast.c` defines. Clang declares it as
`ptr @__dynamic_cast(ptr, ptr addrspace(1), ptr addrspace(1), i16)`, with an AS0 result.
The arguments are assigned as follows, and this was confirmed from the O0 call sites. The source
pointer is in r4. The source descriptor is in r6:r7. The destination descriptor is the first
stack argument, in outgoing bytes 0 to 2, and the signed 16-bit hint is in bytes 3 and 4. Both
descriptors are 24-bit program addresses. The hint is never read. The hierarchy is authoritative,
so a hint of -2 for a cross-cast does not reject it.

Clang keeps its own control flow for the cast. A null source yields null, and a failed reference
cast calls `__cxa_bad_cast`. Three operations are AVM-specific. The exact-vptr path for an
effectively final destination is disabled, because the generic path compares vptrs that are
24 bits wide. `dynamic_cast<void *>` calls `__avm_dynamic_cast_to_void`, and the RTTI parameters
name the program address space. A cast to an unambiguous, accessible base of the static source type
stays the implicit derived-to-base conversion that Sema produces, so it calls no runtime function.

The runtime reads the source vptr from RAM as three bytes. It reads the offset to top at vptr - 6
and the descriptor at vptr - 3 with 24-bit program loads, and the descriptor must lie in the flash
window, `0x0500 <= P` and `P + 6 <= 0xFA00`. The complete object is the source plus the signed
offset to top, which must fit in 16 bits. The dynamic type is the class of that descriptor.

The hierarchy is walked by a nonrecursive depth-first iterator. Its state is in the caller's
frame, and its path keeps one byte per level, so a node is rebuilt by replaying the path from the
root. A walk holds at most eight levels and 512 edges, and an overrun, a malformed descriptor, a
reserved flag bit, an invalid base, a zero vptr, or a slot or displacement outside the address
space ends the program with `abort()`. A subobject is identified by its descriptor and its AS0
address. A virtual base reached through several paths is one subobject, and two copies of a
nonvirtual base at different addresses stay distinct. A virtual edge reads the vptr of the
subobject that holds the edge, and its 24-bit displacement is relative to that subobject, so a
secondary subobject uses its own vtable group.

Every root path to the source subobject is visited. A target that publicly contains the source is
an ancestor of the source on such a path, and the edges from it to the source are all public. The
runtime therefore checks each target ancestor of each source occurrence, and it needs no second
walk. The result follows the two rules of the standard:

- If exactly one distinct subobject of the destination type publicly contains the source, that
  subobject is the result.
- Otherwise, if the source is publicly reachable from the complete object, the complete object has
  exactly one distinct subobject of the destination type, and that subobject is publicly reachable,
  it is the result.
- Otherwise the result is null.

Two subobjects of the destination type that are both public containers of the source are
ambiguous, and so are two distinct targets in the cross-cast rule. A private source never
cross-casts, even when a public target exists. A null result from a valid cast is not an error.

A constructor or destructor sees the class in progress as its dynamic type. The offset to top names
the complete object that holds the source, and the walk starts there. Clang places a construction
vtable only in a virtual base slot, and the virtual base's own constructor overwrites that slot
before any user code runs, so no cast reads a construction vtable. The runtime has one root. If the
hierarchy of the active vptr does not contain the source at its actual address, the object
representation is inconsistent, and the runtime aborts. The standard limits these casts to the class
under construction or destruction and its bases, and the runtime answers exactly those.

`dynamic_cast<void *>` calls `__avm_dynamic_cast_to_void`, which `runtime/lib/dynamic_cast_void.c`
defines in its own archive member. It reads the vptr and the offset to top. It reads no RTTI,
walks no hierarchy, and allocates nothing, so it needs neither the RTTI window nor the exception
runtime. It aborts on a vptr that cannot be a vtable address point, and its only external
reference is `abort`.

The linker treats a live `__dynamic_cast` as a dynamic RTTI reader, so it applies the vtable check
of the typeid helper. `__avm_dynamic_cast_to_void` does not count. Because the two entry points are
in separate archive members, a program that uses only `dynamic_cast<void *>` never extracts
`dynamic_cast.o`, so the check does not apply with or without `--gc-sections`. A class cast extracts
`dynamic_cast.o`, which keeps `__dynamic_cast` live, and without GC that activates the check.

A link without `--gc-sections` keeps the runtime's trap report, which names the text-service anchor
`__avm_text_state` as an undefined global. `llvm-avm-image` rejects such a link, so the no-GC
fixture defines the anchor as an absolute zero in both its variants. No other image needs it.

Host verification. `tests/debug/rtti_dynamic_cast_verify.py` decodes each class cast from the
probe's entry snapshot, which carries the destination descriptor and the hint in the five stack
argument bytes, and guest RAM from 0x0100 through 0x0AFF. The probe adds those fields only on
request, with `--snapshot-stack-args N` (1 to 16 bytes from SP + 3) and
`--snapshot-ram-range START:LENGTH` (hexadecimal, within the 0x0000 to 0x0AFF data space). Both
are read-only, and an invalid request exits with an error before the run. It enumerates the complete object's
subobjects from the packed image and the captured vptrs. A virtual edge reads the vptr of the
subobject that holds it and the displacement at the vtable slot, and no edge that the expected
result needs is skipped. The verifier then requires the returned pointer to be exactly the
subobject that the downcast or cross-cast rule selects, or null when no rule applies. A null result
is accepted only where that rule yields null, and a zero pointer alone is never accepted. A virtual
base occupies one address per complete object. The mutation test in
`tests/debug/rtti_dynamic_cast_verify_mutation_test.py` confirms that the verifier rejects nine
kinds of wrong data, including a source that the active hierarchy lacks. The corruption target
checks the same condition on the image. Its case 14 points the secondary RTTI slot of `Both` at
`Right`, so the source lies outside the hierarchy of the complete object. The image must halt, and a
second run must halt with the same output. `tests/debug/rtti_dynamic_cast_corrupt_verify.py`
checks that premise from the ELF and the patched bytes before it runs the image.

Stack. The final fixtures measure 154 to 214 bytes at their total peak, with 125 to 168 bytes of
that inside the runtime. The void-only images measure 34 to 49 bytes, with 12 bytes inside
`__avm_dynamic_cast_to_void`. The linker's complete static bounds for the complete-object,
cross-unit, high-address, construction, corruption-target, and full-LTO images are 159 to 225 bytes.
The bounds for the bad-cast images are not complete, so the linker proves no maximum for them.

#### std::bad_cast

The class is `std::bad_cast`, with the descriptor `_ZTISt8bad_cast` and the vtable
`_ZTVSt8bad_cast`. It derives publicly from `std::exception`, and its `what()` returns
`"std::bad_cast"`. `eh_bad_cast.cpp` defines its members and `__cxa_bad_cast`, and it is compiled
with `-frtti -fexceptions`. The string is an immutable literal in the flash window, and the object
keeps no static state. The failed reference cast throws it through the ordinary AVEH5 path, so it
is caught by its own type or by `std::exception`, and its object is destroyed once and freed once.

### 60.2. Throw ABI

`__cxa_throw` takes the thrown object's address in `r4`, the type-descriptor program
address in the register pair `r6:r7`, and the destructor's program address as a
three-byte stack argument. A 16-bit object pointer occupies `r4`, so `r5` is left
unused: the next 24-bit program address aligns to `r6:r7`, and the one after it
goes to the stack. On entry the destructor occupies `SP+3..5`, after the 3-byte
return record. A null destructor address is passed for a type with a trivial
destructor. The compiler declares the function as
`__cxa_throw(ptr, ptr addrspace(1), ptr addrspace(1))`, so the call site and the
declaration agree.

The shim stores both program addresses in the 53-byte exception header
([Section 69.3](#693-exception-metadata-aveh5)).

`__cxa_rethrow` takes no argument. The `throw;` in a catch body calls it, and it
propagates the active caught exception with its original header, object, and
destructor. Its shim records the rethrow site in that header, as described in the
rethrow subsection of [Section 69.3](#693-exception-metadata-aveh5).

---

# Part X — MC and Assembly Language Contract

## 61. Canonical assembly syntax

The assembly language follows GNU-style line-oriented syntax.

### 61.1. Lexical rules

- Mnemonics, register names, and directives are case-insensitive.
- Symbol names are case-sensitive.
- The canonical printer emits lowercase mnemonics, register names, and directives.
- `;` begins a comment extending to end of line.
- A label is written `symbol:`.
- Local compiler-generated labels begin with `.L`.
- Operands are separated by commas.
- Whitespace is otherwise insignificant.

Identifiers begin with a letter, `_`, `.`, or `$` and may continue with letters, digits, `_`, `.`, or `$`.

### 61.2. Literals

Accepted integer forms:

```text
123          decimal
0x7b         hexadecimal
0b1111011    binary
0173         octal
-12          signed expression
'A'          character literal
'\n'         escaped character literal
```

Immediates have no prefix character.

Expression operators follow standard GNU assembler precedence for arithmetic and bitwise expressions.

### 61.3. Register spelling

Canonical names:

```text
r0-r7
q0-q3
sp
pc
cc
```

An instruction using a 16-bit register prints `rN`. An instruction using an aligned pair prints `qN`.

`rN` and `qN` are accepted only where the instruction's register constraints permit them.

The canonical division and remainder spellings are:

```text
udiv16 rD,rS
urem16 rD,rS
sdiv16 rD,rS
srem16 rD,rS
```

Both operands must be `r0-r7`. The printer emits the destination/dividend first
and the preserved source/divisor second.

### 61.4. Memory operands

Canonical forms:

```text
[rA]          ordinary data-space indirect
[rA+]         postincrement data-space indirect
[sp+u8]       stack-relative
[addr16]      absolute data-space address
[qA]          program-space indirect
[qA+]         postincrement program-space indirect
```

A zero stack displacement prints as `[sp+0]`.

### 61.5. Exact and relaxable control-transfer spelling

Exact encoded forms use these mnemonics:

```text
breq8 rel8
brne8 rel8
brult8 rel8
bruge8 rel8
brslt8 rel8
brsge8 rel8

breq16 rel16
brne16 rel16
brult16 rel16
bruge16 rel16
brslt16 rel16
brsge16 rel16

jmp8 rel8
jmp16 rel16
jmpf target24
call8 rel8
call16 rel16
callf target24
```

The assembler accepts these relaxable pseudos:

```text
jmp symbol
call symbol
breq symbol
brne symbol
brult symbol
bruge symbol
brslt symbol
brsge symbol
```

Relaxable pseudos emit a maximal valid sequence plus `R_AVM_RELAX`. Their operands MUST be relocatable symbolic program-target expressions, optionally with a constant addend. Pure absolute expressions are invalid for `jmp`, `call`, `breq`, `brne`, `brult`, `bruge`, `brslt`, and `brsge`.

There is no mnemonic overloading between exact and relaxable forms:

```text
breq8 / brne8 / brult8 / bruge8 / brslt8 / brsge8
    exact signed-8-bit conditional branches

breq16 / brne16 / brult16 / bruge16 / brslt16 / brsge16
    exact signed-16-bit conditional branches

jmp8 / jmp16 / jmpf       exact encoded jumps
call8 / call16 / callf    exact encoded calls
jmp / call / breq / brne / brult / bruge / brslt / brsge
    relaxable symbolic pseudos
```

An exact mnemonic without `R_AVM_RELAX` is never widened or shrunk. An overflow in an exact form is an error.

The MC target MUST advertise a maximum instruction length of six bytes, which
is the size of the maximal relaxable conditional-branch sequence.

### 61.6. Canonical printing and pseudos

The disassembler prints actual encoded instructions, not multi-instruction pseudos.

`llvm-objdump --disassemble --symbolize-operands` preserves existing target
symbols and generates local `L0`, `L1`, ... labels for unnamed direct branch and
jump destinations at instruction boundaries within a function. The project build
uses this option when generating disassembly artifacts. Relative branch operands
are offsets from the end of the instruction; the accompanying `<L...>` annotation
identifies the destination. Indirect transfers retain their register operands.

Benchmark listings use `FOCUSED_DISASSEMBLY` in `avm_add_image`. This mode uses the final ELF and its linker map to omit
the selected startup object and the runtime's halt, termination, and trap
infrastructure, including private helpers. It retains benchmark functions,
other library members, instruction bytes, local labels, and symbolic calls,
while omitting absolute listing addresses and the full symbol table. Filtering
does not change the executable or its measured instructions. Runtime object
listings and specialized test listings use the default full disassembly mode.

It may print:

```text
nop
```

for the canonical encoding `mov r4,r4`.

It prints encoded `F2 60-6B` instructions as `mov32`. It does not combine two adjacent compact `mov` instructions into `mov32`, and it does not print `LSL32.1` or synthetic `ULE`/`UGT` aliases as single instructions.

## 62. Assembly directives and symbol expressions

Required directives include:

```text
.text
.rodata
.data
.section
.globl
.weak
.local
.type
.size
.byte
.short
.word
.long
.progptr
.ascii
.asciz
.zero
.align
.p2align
```

Data widths:

```text
.byte      1 byte
.short     2 bytes
.word      2 bytes
.long      4 bytes
.progptr   3-byte packed program pointer
```

`.progptr expression` emits `R_AVM_PROG24` when relocation is required.

Required target expression modifiers:

```text
%lo16(symbol + addend)
%hi8(symbol + addend)
%prog24(symbol + addend)
```

Instruction operands select `R_AVM_PCREL8`, `R_AVM_PCREL16`, or `R_AVM_FAR24` according to the encoded form. The six short conditional branches use `R_AVM_PCREL8`; the six `*16` conditional branches use `R_AVM_PCREL16`.

Sections default to one-byte alignment unless an explicit directive requires
more. When the assembler inserts padding in an executable program-space
section, each padding byte is `0x00`, the canonical one-byte `nop` encoding.

## 63. Inline-assembly constraints

Required target constraints:

| Constraint | Operand class |
|---|---|
| `r` | `GPR16` |
| `c` | `UpperGPR16` |
| `b` | `GPR8` low-byte operand |
| `B` | `UpperGPR8` low-byte operand |
| `p` | `PTR16` |
| `P` | `UpperPTR16` |
| `q` | `GPR32` |
| `Q` | `UpperGPR32` |
| `t` | Logical 24-bit `PROGPTR` backed by `GPR32`; padding byte ignored by pointer consumers |
| `I` | Signed 8-bit immediate |
| `J` | Unsigned 8-bit immediate |
| `K` | Unsigned 4-bit immediate |
| `L` | Signed 16-bit immediate |
| `M` | Unsigned 16-bit immediate |
| `N` | Shift count `0-15` |
| `O` | Constant zero |
| `m` | Address-space-zero memory operand |
| `o` | Offsettable address-space-zero memory operand |

Fixed-register constraints use braces:

```text
{r0} ... {r7}
{q0} ... {q3}
```

Standard matching constraints, early-clobber `&`, read/write `+`, and commutative `%` modifiers are supported.

Special clobbers:

```text
"cc"      architectural CC
"memory"  compiler memory barrier
```

`sp` and `pc` may not be allocated, named as output operands, or listed as ordinary clobbers.

Raw `SYS` may appear in inline assembly, but callers must describe all fixed uses, results, and ordering effects correctly. Target builtins are preferred.

---

# Part XI — ELF, Relocations, Linker, and Image Contract

## 64. ELF header and object format

The toolchain uses ELF32.

Required ELF identification:

```text
EI_CLASS      ELFCLASS32
EI_DATA       ELFDATA2LSB
EI_VERSION    EV_CURRENT
EI_OSABI      ELFOSABI_NONE
EI_ABIVERSION 0
```

Required ELF header fields:

```text
e_machine = EM_AVM = 0x4156
e_version = EV_CURRENT
e_flags   = EF_AVM_ABI_V4 = 0x00000004
```

Relocatable objects use `ET_REL`.

A linked ELF image MAY use `ET_EXEC`; its `e_entry` is the zero-extended 24-bit entry address.

### 64.1. Target section flags

```text
SHF_AVM_PROGSPACE = 0x10000000
SHF_AVM_DATASPACE = 0x20000000
```

For an allocated section, these flags are mutually exclusive and identify the AVM address space.

### 64.2. Standard section contracts

| Section | Type | Required flags | Address space |
|---|---|---|---|
| `.text` | `SHT_PROGBITS` | `SHF_ALLOC | SHF_EXECINSTR | SHF_AVM_PROGSPACE` | Program |
| `.rodata` | `SHT_PROGBITS` | `SHF_ALLOC | SHF_AVM_PROGSPACE` | Program |
| `.data` | `SHT_PROGBITS` | `SHF_ALLOC | SHF_WRITE | SHF_AVM_DATASPACE` | Data |
| `.flash` | `SHT_PROGBITS` | `SHF_ALLOC | SHF_AVM_DATASPACE` (no `SHF_WRITE`, `SHF_EXECINSTR`, or `SHF_AVM_PROGSPACE`) | Data, flash window at VMA `0x0B00` |
| `.init_array` | `SHT_INIT_ARRAY` | `SHF_ALLOC | SHF_AVM_PROGSPACE` | Program |
| `.fini_array` | `SHT_FINI_ARRAY` | `SHF_ALLOC | SHF_AVM_PROGSPACE` | Program |
| `.avm.metadata` | `SHT_PROGBITS` | No `SHF_ALLOC` by default | None |
| `.avm.eh_sites` | `SHT_PROGBITS` | No `SHF_ALLOC`; grouped with its function | None |
| `.debug_*` | Tool-defined nonallocated debug section types | No `SHF_ALLOC` | None |
| `.rela.*` | `SHT_RELA` | No `SHF_ALLOC` | None |

Unwind information is emitted to the nonallocated `.debug_frame` section, not to
an allocated `.eh_frame`. [debugger_abi.md](debugger_abi.md) gives the call-frame
rules.

`.rela.*` sections use the ELF32 `Elf32_Rela` layout:

```text
sh_entsize = 12
sh_link    = associated symbol table
sh_info    = relocated section index
```

`.init_array` and `.fini_array` use:

```text
sh_entsize = 3
element     = packed 24-bit function pointer
relocation  = R_AVM_PROG24
```

`.data` and `.data.*` contain writable static objects. Both initialized and language-level
zero-initialized objects use `SHT_PROGBITS`; zero-initialized objects contribute
explicit zero bytes.

`.flash` and `.flash.*` contain immutable AS0 objects. The linker merges all live
`.flash` inputs into one output section whose VMA is `0x0B00`. Its bytes are
stored once at image offset `0x0500`, and its size may not exceed `0xF500` bytes.

A linked image merges all live `.data` inputs into one output section at
data address `0x0100`.

Allocated AVM data-space `SHT_NOBITS` sections are unsupported.

### 64.3. Symbols and unsupported ELF features

In `ET_REL`, symbol values are section-relative.

In a linked image:

- Program-space symbols have values in `0x000000-0xFFFFFF`.
- Data-space symbols have values in `0x0000-0xFFFF`.
- Section flags identify the address space.

`STT_FUNC` symbols reside in program-space sections.

`STT_OBJECT` symbols may reside in either address space.

Default section alignment is one byte. Explicit stronger alignment is honored.

`SHN_COMMON`, thread-local-storage sections, and target small-data sections are unsupported. Tentative definitions are emitted into `.data` with explicit zero initializer bytes.

COMDAT and ELF section groups use standard ELF semantics.

## 65. Relocation format and identifiers

AVM uses `SHT_RELA` relocation sections with explicit signed 32-bit addends.

`SHT_REL` is unsupported.

Definitions:

```text
S = resolved symbol value
A = explicit relocation addend
P = address of the first byte of the relocated instruction or data field
N = encoded instruction length
```

Relocation identifiers:

| Value | Name |
|---:|---|
| `0` | `R_AVM_NONE` |
| `1` | `R_AVM_DATA16` |
| `2` | `R_AVM_PROG24` |
| `3` | `R_AVM_PROG_LO16` |
| `4` | `R_AVM_PROG_HI8` |
| `5` | `R_AVM_PCREL8` |
| `6` | `R_AVM_PCREL16` |
| `7` | `R_AVM_FAR24` |
| `8` | `R_AVM_RELAX` |
| `9` | `R_AVM_32` |
| `10` | `R_AVM_DEBUG24` |
| `11` | `R_AVM_PAGED_SRAM` |
| `12` | `R_AVM_RELAX_DATA16` |
| `13` | `R_AVM_ALIGN` |
| `14` | `R_AVM_ALIGN_FILL` |

### 65.1. Relocation calculations

| Relocation | Calculation | Field | Range |
|---|---|---|---|
| `R_AVM_NONE` | None | None | — |
| `R_AVM_DATA16` | `S + A` | 16-bit little-endian | `0..0xFFFF` |
| `R_AVM_PROG24` | `S + A` | 24-bit little-endian | `0..0xFFFFFF` |
| `R_AVM_PROG_LO16` | `(S + A) & 0xFFFF` | 16-bit little-endian | Source must fit 24 bits |
| `R_AVM_PROG_HI8` | `((S + A) >> 16) & 0xFF` | 8-bit | Source must fit 24 bits |
| `R_AVM_PCREL8` | `S + A - (P + 2)` | Signed 8-bit operand | `-128..127` |
| `R_AVM_PCREL16` | `S + A - (P + 3)` | Signed 16-bit little-endian operand | `-32768..32767` |
| `R_AVM_FAR24` | `S + A` | 24-bit little-endian target | `0..0xFFFFFF` |
| `R_AVM_RELAX` | Marker only | None | — |
| `R_AVM_32` | `S + A` | 32-bit little-endian | `0..0xFFFFFFFF` |
| `R_AVM_DEBUG24` | `S + A` | 24-bit little-endian | `0..0xFFFFFF` |
| `R_AVM_PAGED_SRAM` | `S + A` | Secondary low two bits contain the page minus one, followed by the low address byte | `0x0100..0x04FF` |
| `R_AVM_RELAX_DATA16` | `S + A` | 16-bit little-endian address at instruction offset two | `0..0xFFFF` |
| `R_AVM_ALIGN` | Alignment marker (Section 66.6) | None | — |
| `R_AVM_ALIGN_FILL` | Padding value (Section 66.6) | None | — |

Every overflow is a link error. Silent truncation is forbidden except for the explicitly extracting `PROG_LO16` and `PROG_HI8` relocations.

For instruction relocations, `P` is the primary opcode address.

`R_AVM_RELAX` appears at the same offset as the relocation-bearing instruction or maximal branch sequence. It uses symbol index zero and addend zero.

## 66. Linker relaxation

Relaxation is iterative and continues until section sizes stabilize.
Range checks account for the size of the candidate instruction and the
resulting location of its target, even across input sections. For a
reference to a section symbol plus an offset, the linker translates the
offset using the changes in the target section. This also applies to
program pointers stored in a different section.

The linker updates:

- Section contents and sizes.
- Symbol values.
- Relocation offsets.
- Line-table and other address-bearing metadata.
- Entry-point and image-layout calculations.

### 66.1. Unconditional jump relaxation

```text
JMPF target24  -> JMP16 rel16 -> JMP8 rel8
```

A step is permitted when the target fits the smaller form after accounting for the smaller instruction's own `nextPC`.

### 66.2. Call relaxation

```text
CALLF target24 -> CALL16 rel16 -> CALL8 rel8
```

The pushed return address is always the address after the final relaxed instruction.

### 66.3. Conditional-branch relaxation

All six conditions use the same maximal relaxable sequence:

```text
inverse-condition +4
JMPF target
```

Condition pairs are:

```text
EQ  <-> NE
ULT <-> UGE
SLT <-> SGE
```

The maximal sequence is six bytes. The linker selects the shortest direct branch whose displacement fits after accounting for the candidate instruction's own length and all other layout changes:

```text
6 bytes: inverse-condition +4; JMPF target
3 bytes: requested-condition16 rel16
2 bytes: requested-condition rel8
```

The direct mappings are:

```text
pseudo   signed-16-bit form   signed-8-bit form

breq     BREQ16               BREQ8
brne     BRNE16               BRNE8
brult    BRULT16              BRULT8
bruge    BRUGE16              BRUGE8
brslt    BRSLT16              BRSLT8
brsge    BRSGE16              BRSGE8
```

For a relaxation site beginning at `P` and final target `T`:

```text
requested-condition rel8:
    displacement = T - (P + 2)
    range        = -128..127

requested-condition16 rel16:
    displacement = T - (P + 3)
    range        = -32768..32767
```

The linker MUST choose the two-byte form when its signed `rel8` displacement fits. Otherwise it MUST choose the three-byte `*16` form when its signed `rel16` displacement fits. Otherwise it retains the six-byte maximal sequence.

There is no five-byte inverse-condition-plus-`JMP16` relaxation form and no four-byte inverse-condition-plus-`JMP8` form. A relaxation is valid only when the final target fits the selected direct form after accounting for all size changes.

### 66.4. Explicit nonrelaxable forms

The exact mnemonics `JMP8`, `JMP16`, `JMPF`, `CALL8`, `CALL16`, `CALLF`, `BREQ8`, `BRNE8`, `BRULT8`, `BRUGE8`, `BRSLT8`, `BRSGE8`, `BREQ16`, `BRNE16`, `BRULT16`, `BRUGE16`, `BRSLT16`, and `BRSGE16` never receive `R_AVM_RELAX` and are never widened or shrunk.

A relocation overflow in an exact form is an error. Both relative and
absolute control transfers require program-space targets.

Indirect `JMPP` and `CALLP` are not relaxed.

### 66.5. Absolute data-space relaxation

`R_AVM_RELAX_DATA16` sits at the primary opcode of a four-byte `LDM8U`,
`STM8`, `LDM16`, or `STM16`. When the final data address `S + A` is in
`0x0100..0x04FF`, the linker replaces the instruction with its three-byte
form and applies `R_AVM_PAGED_SRAM` at the secondary opcode. Other addresses
retain the four-byte encoding. Links with `--no-relax` or `--emit-relocs`
retain the original instruction and relocation field.

### 66.6. Alignment inside a section

An alignment directive following a relaxable instruction can require a
different amount of padding in the final image. The assembler preserves
the original padding and emits `R_AVM_ALIGN` at its start, even when the
original length is zero. A local symbol marks the original end of padding.
For an aligned executable input section, a marker with symbol index zero
records the section's zero-length entry boundary. A relocatable link
preserves the marker if this becomes an internal boundary.
The addend encodes the base-two alignment exponent in bits 0–4, the
base-two fill width exponent in bits 5–6, and the maximum skip in bits
7–31. An optional `R_AVM_ALIGN_FILL` supplies a nonzero fill pattern.
The linker recalculates padding while choosing instruction sizes and
preserves the original padding for unrelaxed and relocatable output.

## 67. Linker responsibilities

The linker must:

1. Lay out code and program-resident data anywhere within the flat 24-bit program space.
2. Ensure no instruction or object extends beyond `0xFFFFFF`.
3. Ensure every control-flow target is a valid instruction boundary.
4. Honor explicit symbol and section alignment.
5. Insert no range veneer when a 24-bit absolute form can express the target.
6. Relax marked calls, jumps, and conditional transfers.
7. Lay out all live `.data` input sections in one contiguous data-space range beginning at `0x0100`.
8. Lay out all live `.flash` input sections as one window section at VMA `0x0B00`, and reject it if it exceeds `0xF500` bytes.
9. Materialize language-level zero-initialized globals as explicit zero bytes; do not create a runtime `.bss`.
10. Emit the complete `.data` initializer into the linked program image.
11. Record `dataSize` in the runtime header.
12. Synthesize the runtime header and tail.
13. Validate encodings, aliases, relocations, section ordering, and address ranges.
14. Fill required padding bytes.

Functions, basic blocks, fallthrough, jump tables, and program data may cross any 64 KiB address boundary.

## 68. Linked-image layout

The executable image is a flat little-endian binary:

```text
0x000000-0x0000FF                           fixed header
0x000100-0x000100+dataSize-1                .data initializer
0x000500-0x000500+flashSize-1               .flash window bytes, when present
...-programStart-1                          0xFF padding
programStart-...                            program-space contents
...-fileSize-9                              0xFF final padding
fileSize-8-fileSize-1                       mandatory tail
```

Definitions:

```text
programStart   = flashSize ? 0x000500 + flashSize : align_up(0x000100 + dataSize, 0x100)
endOfPayload   = first byte after the highest occupied payload byte
fileSize       = align_up(endOfPayload + 8, 0x100)
file offset    = logical program address
fileSize mod 0x100 = 0
```

Here `dataSize` counts the bytes in `.data`. Every static byte, including
every language-level zero-initialized byte, occupies one initializer byte in the
flat image. The default layout places `.text` at `align_up(programStart, text
alignment)`. Program-space code therefore starts after the flash image bytes
when `.flash` is present, and no 256-byte padding is added after them. Without
`.flash`, the layout is the historical one.

Each flash window object occupies image offset `VMA - 0x0600`, and the image
stores its bytes once.

The Version 1 tail uses an unsigned 16-bit page count, so a packaged image is
limited to:

```text
maximum imagePageCount = 0xFFFF
maximum fileSize       = 0xFFFF00 bytes
maximum endOfPayload   = 0xFFFEF8
highest payload byte   = 0xFFFEF7
```

Program-space addresses remain architecturally 24-bit through `0xFFFFFF`, but
program bytes at logical addresses `0xFFFEF8-0xFFFFFF` cannot be represented in
a Version 1 flat image because the mandatory tail and page-aligned file size
would make `imagePageCount` overflow.

A linked AVM `ET_EXEC` may use the full architectural address range. A
Version 1 image packer MUST reject an otherwise valid ELF when packaging it
would require a file larger than `0xFFFF00` bytes.

## 69. Header

The header is exactly 256 bytes.

| Offset | Size | Field | Description |
|---:|---:|---|---|
| `0x00` | 4 | `magic` | `41 56 4D 01` |
| `0x04` | 1 | `runtimeVersion` | Execution-contract version |
| `0x05` | 3 | `entryPoint` | Logical runtime entry address |
| `0x08` | 2 | `dataSize` | `.data` initializer bytes |
| `0x0A` | 2 | `reserved` | Must be zero |
| `0x0C` | 3 | `trapEntry` | Final linked image-relative byte address of `__avm_trap_entry`; zero means no guest trap handler |
| `0x0F` | 3 | `crashInfo` | Final linked image-relative address of the `AVD1` crash metadata block; zero means none |
| `0x12` | 234 | `reserved` | Must be zero |
| `0xFC` | 4 | `headerCrc32` | CRC of bytes `0x00-0xFB`, including `trapEntry` and `crashInfo` |

`trapEntry` is little-endian uint24. The packer stores the final address from
the linked `ET_EXEC` symbol table, after linker relaxation. A zero value means
the image has no guest fatal-trap handler, and fatal traps halt inside the
interpreter.

`crashInfo` is little-endian uint24. The packer stores the address of the
compact crash metadata block by default (Section 69.2). It stores zero when the
ELF has no usable function or source-line data, and when the packer runs with
`--no-crash-info`. The interpreter does not cache it. The guest reads it from
program memory at offset `0x0F` when a fatal trap is reported.

The interpreter requires `runtimeVersion` 7. Save buffers are passed
explicitly and the former size field at offset `0x0A` is reserved.

### 69.1. Fatal trap dispatch

A fatal interpreter trap (stack overflow, invalid primary, or invalid secondary
encoding) is nonresumable. When `trapEntry` is nonzero, the interpreter:

- transfers control to `trapEntry` with a direct jump, not a call, and pushes no
  return record;
- does not use the original guest stack for the transfer;
- saves the complete original register, flag, SP, and raw PC state in a 32-byte
  context at `0x0200`, as specified by `avm/trap.h`;
- preserves the complete 256-byte original stack in `0x0100-0x01FF` after the
  guest trampoline copies it there;
- resets SP to `0x0A00` before the C reporter begins.

All guest static RAM is disposable after a fatal trap. A second fatal trap while
the trap-active flag is set halts immediately without reentering the handler,
rewriting the context, or recopying the stack. The interpreter reads `trapEntry`
from the image header when the trap is taken, so startup keeps no copy of it. A
zero `trapEntry` retains the native fail-stop behavior. The context PC is the raw
interpreter VM_PC at the trap site, not normalized to an opcode start.
Trap entry follows the interpreter's enabled-interrupt foreground contract.
Its atomic header read uses `CLI`/`SEI`; native arithmetic flags are scratch,
while the architectural flags saved in the context come from `GPIOR0`.

`headerCrc32` uses CRC-32/ISO-HDLC and is stored little-endian.

### 69.2. Crash metadata (AVD1)

`crashInfo` names the `AVD1` block that lets the reporter show a function name
and source location for a trapped program address. Compact crash metadata is a
normal part of an AVM image. The packer includes it by default, and a program
needs no special build setting to get function names. Its size is small and it
costs no guest RAM. The packer can omit it with `--no-crash-info`, and the CMake
`NO_CRASH_INFO` argument does the same, which saves flash. Without the block, the
reporter shows only the numeric trap state.

The packer builds the block from the final linked `ET_EXEC`. Function records
come from final `STT_FUNC` symbols in allocated executable program space, and
they need no debug information. Source records come from the final `.debug_line`
rows, which exist only when the program was compiled with `-g`. The AVM assembler
emits each line-row address as a relocated `DW_LNE_set_address`, and the linker
adjusts those addresses for relaxation, so the rows describe final code. The
packer does not read pre-relaxation object addresses.

Metadata is best effort. A part that cannot be built, because the DWARF line
tables are unusable or a name or range exceeds a limit, is omitted with a
warning, and the image is packed without it. When the complete block does not fit
the payload limit, the packer drops the source transitions and keeps the
function records if they fit alone. A missing part never stops the packaging of
an otherwise valid image.

The block is appended after the executable payload. Its start is
`alignTo(payloadEnd, 4)`, which becomes the value of `crashInfo`. It lies before
the eight-byte tail and does not overlap any section. Unused bytes are `0xFF`.
The block is never placed in `.data` or the runtime archive.

#### Layout

All integers are little-endian. Addresses and offsets are uint24 unless noted.
Offsets are relative to the first byte of the block.

The block begins with a 12-byte header:

| Offset | Size | Field | Description |
|---:|---:|---|---|
| `0x00` | 4 | Magic | `41 56 44 31`, ASCII `AVD1` |
| `0x04` | 3 | Total size | Header, directory, and all sections |
| `0x07` | 1 | Section count | Exactly 5 |
| `0x08` | 1 | Flags | Zero |
| `0x09` | 3 | Reserved | Zero |

Five seven-byte directory entries follow the header, in ascending type order:

| Offset | Size | Field |
|---:|---:|---|
| 0 | 1 | Section type |
| 1 | 3 | Section offset |
| 4 | 3 | Section size |

| Type | Section |
|---:|---|
| 1 | Function index |
| 2 | Filename index |
| 3 | Source checkpoints |
| 4 | Source transition stream |
| 5 | String pool |

The first section begins at offset 47. Each section begins where the previous
one ends, with no padding, and the five sections fill the block exactly. A
reader rejects the block unless the type, offset, and size of every entry match
this rule, the flags and reserved bytes are zero, and the total size is inside
the image. The directory order leaves room for a later section type to be
appended without moving existing sections. The present reader requires exactly
five entries, so such a change is a new revision of this layout, not a silent
extension.

#### Function index

The function index is a uint16 count followed by that many 9-byte records:

| Offset | Size | Field |
|---:|---:|---|
| 0 | 3 | `pcStart` |
| 3 | 3 | `pcEndExclusive` |
| 6 | 3 | Name offset in the string pool |

Records are sorted by `pcStart`, and their ranges do not overlap. A record
matches a program address `pc` only when `pcStart <= pc < pcEndExclusive`.

The packer chooses one symbol for each start address. Aliases at one start prefer a
sized symbol, then an externally visible one, then a nonsynthetic one, and then
the name. A sized range is clamped to its section, and an
unsized function ends at the next function start in its section or at the
section end. An earlier range that reaches past a later start is truncated there.

A function name is the complete demangled name. The name keeps its namespaces,
class and template arguments, parameter list, and cv or reference qualifiers, so
`Player::take_damage(int) const` is stored in full. Nothing is shortened or
elided. Every byte outside printable ASCII becomes `?`. A symbol whose name
demangles to nothing has no record.

#### Filename index

The filename index is a uint16 count followed by that many uint24 offsets into
the string pool. File IDs are zero-based. They are assigned in order of first
occurrence over the source intervals sorted by address. Each filename is a
basename of at most 48 bytes, printable ASCII, and keeps its extension when cut.

#### String pool

The string pool is a sequence of records. Each record is a canonical ULEB128 byte
length, that many printable ASCII characters, and one NUL terminator. The length
counts the characters and excludes the terminator. A length of zero is invalid,
so every record holds at least one character.

Each distinct string appears once. Function names are never truncated, and the
only cut is the filename limit above. Function
names are interned first, in function-index order, then filenames in file-ID
order. Every string is referenced by at least one record, and every reference
names the start of a length prefix, not the first character.

The length prefix lets a reader validate a record from its first four bytes at
most. The reader confirms that the terminator lies inside the pool and never scans
the characters. The pool has no padding between records.

#### Source checkpoints

The checkpoint section is a uint16 count followed by 12-byte records:

| Offset | Size | Field |
|---:|---:|---|
| 0 | 3 | `pc` |
| 3 | 3 | Stream offset of the next opcode |
| 6 | 2 | File ID |
| 8 | 3 | Line |
| 11 | 1 | Mapped flag, `0` or `1` |

The first record is always the initial state: `pc` zero, offset zero, file zero,
line zero, unmapped. A record for each 64th transition follows. It holds the
state after that transition and the offset of the opcode that comes next. The
count is `1 + floor(T / 64)`, where `T` is the transition count. The inspection
tool, `tools/dump-crash.py`, checks each record against a full decode of the
stream. The guest never scans the stream, so it trusts a record only as far as
the bounded lookup can check it.

An unmapped checkpoint keeps the file and line of the mapping before it, exactly
as the transitions do. The mapped flag alone says whether the state answers a
lookup.

#### Source transition stream

The stream is a uint24 transition count `T`, followed by opcodes. It begins in
the state `pc = 0`, unmapped, file `0`, line `0`. Each transition advances `pc`,
and the resulting state applies from that address, inclusive, up to the next
transition. A transition moves `pc` forward by at least one byte. Its state
differs from the state before it.

An unmapped state keeps the file and line of the mapping before it, so the next
mapping can resume them. The mapped flag alone decides whether a lookup has a
source. A state that has never been mapped has line `0`, and the same-file
opcodes need a nonzero line.

| Opcode | Operands | Effect |
|---|---|---|
| `0x00`-`0x7F` | none | Combined: `pc += (op & 15) + 1`, `line += ((op >> 4) & 7) - 4`, mapped, file kept. Requires a nonzero line. |
| `0x80` | `ULEB128 pcDelta`, `ULEB128 file`, `ULEB128 line` | Absolute mapping: `pc += pcDelta`, file and line replaced, mapped. |
| `0x81` | `ULEB128 pcDelta`, `ULEB128 zigzag(lineDelta)` | Extended same-file: `pc += pcDelta`, `line += lineDelta`, mapped, file kept. Requires a nonzero line. |
| `0x82` | `ULEB128 pcDelta` | Extended unmapped: `pc += pcDelta`, unmapped, file and line kept. |
| `0x83`-`0x92` | `ULEB128 zigzag(lineDelta)` | Short large: `pc += op - 0x82`, that is 1 to 16, `line += lineDelta`, mapped, file kept. Requires a nonzero line. |
| `0x93`-`0xFF` | none | Short unmapped: `pc += op - 0x92`, that is 1 to 109, unmapped, file and line kept. |

Every byte value is an opcode, so no opcode is invalid. The packer chooses the
first form that applies, in this order:

- An unmapped transition uses `0x93`-`0xFF` when its PC advance is 1 to 109, and
  `0x82` otherwise.
- A mapped transition uses `0x80` when no line has been established yet, or when
  its file differs from the retained file.
- A same-file mapped transition with a PC advance of 1 to 16 and a line change of
  -4 to +3 uses the combined form.
- A same-file mapped transition with a PC advance of 1 to 16 and any other line
  change uses `0x83`-`0x92`.
- Any other same-file mapped transition uses `0x81`.

A mapping after a gap resumes the retained file and line, so it uses the same
same-file forms as any other mapping. Only a file change, or the first mapping,
needs `0x80`.

`ULEB128` operands are canonical unsigned LEB128 values. A value uses the
fewest bytes, so a multi-byte value may not end in a zero byte. An operand has at
most four bytes, and a value that does not fit its operand is invalid. A
`ZigZag` line delta maps `0` to `0`, `-1` to `1`, `+1` to `2`, `-2` to `3`, and so
on. Line arithmetic uses at least 32 bits.

Every transition must satisfy these rules:

- `pcDelta` is at least 1, and `pc` stays at or below `0xFFFFFF`.
- A mapped line is in `1..0xFFFFFF`.
- A file ID is less than the filename count.
- A same-file opcode finds a nonzero line in the retained state.
- An opcode reads its operands entirely inside the stream.

#### Lookup

The guest opens the block once per lookup. Opening reads and validates the
header, the directory, the count of each table, the transition count, and the
checkpoint 0 record. It never scans a table. Each lookup then runs in two
independent steps. The function
step binary-searches the function records for the last `pcStart <= pc` and
accepts it only when `pc < pcEndExclusive`. The source step is bounded as
follows:

1. Binary-search the checkpoints for the last record whose `pc` is at most the
   requested PC, and restore that state.
2. Decode up to 64 transitions. Stop before applying the first transition whose
   `pc` is greater than the requested PC.
3. The state reached is the answer. If it is unmapped, the source is absent.

The checkpoint interval bounds step 2, since the transitions between two
checkpoints number at most 63. A lookup that needs more decodes than that
indicates malformed metadata, and it returns no source. Malformed metadata
never traps and never allocates memory. Opening may read a section count at an
offset that a malformed directory places past the block, but it stays inside the
24-bit program space, and the final size check rejects the block before any
lookup uses it.

An unmapped transition is an explicit answer. An address in a gap between
mapped intervals, after the last one, or before the first one has no source. A
gap is never filled from a neighbouring mapping.

A name is returned as a program address, not a copy. A function name or filename
is the address of its first character, and the caller reads it with the
program-memory string functions. Before returning an address, the reader checks
its record: the length prefix is canonical and nonzero, the terminator lies
inside the pool, and the byte after the characters is the NUL. A record that
fails a check yields a null address, so a malformed name reads as absent. The
reader scans no characters and copies nothing into RAM.

#### Canonical source transitions

The packer builds the transitions from the canonical source intervals. Those
intervals are the same ones described below, and they are not changed by the
encoding. Each mapped interval starts a transition. An unmapped transition marks
the end of an interval that is followed by a gap or ends the sequence, and it
keeps that interval's file and line. Adjacent intervals with the same file and
line are one interval, so no transition repeats its predecessor. Transitions are
emitted in strictly increasing PC order. The packer never fabricates a mapping
across a gap.

The decoded transitions reproduce the intervals exactly. For every program
address, the lookup returns the source of the interval that contains it, or none
when no interval does.

#### Limits and fallback

The packer omits a part, with a warning, when the count of function records,
filenames, checkpoints, or transitions exceeds its field, or when the block does
not fit the payload limit. If the complete block does not fit, it keeps the
function records alone when they fit. The packer never truncates a record or a
string silently. Filenames are the documented exception: each is cut to the
48-byte basename limit above. The previous AVD1 layout is not read or written.

#### Worked example

The following intervals are the packer's input for an image linked at `0x100`:

```text
[0x100, 0x108) a.c:10
[0x108, 0x10C) a.c:11
[0x120, 0x128) b.h:45
```

The packer emits this 96-byte block. The `crashInfo` value is the address of
its first byte.

```text
Offset  Bytes                                     Meaning
0x00    41 56 44 31 60 00 00 05 00 00 00 00       magic, 96 bytes, 5 sections, flags, reserved
0x0C    01 2F 00 00 02 00 00                      type 1: offset 47, size 2
0x13    02 31 00 00 08 00 00                      type 2: offset 49, size 8
0x1A    03 39 00 00 0E 00 00                      type 3: offset 57, size 14
0x21    04 47 00 00 0F 00 00                      type 4: offset 71, size 15
0x28    05 56 00 00 0A 00 00                      type 5: offset 86, size 10
0x2F    00 00                                     function index: 0 records
0x31    02 00 00 00 00 05 00 00                  filename index: 2 files, "a.c" at 0, "b.h" at 5
0x39    01 00                                     checkpoint count 1
0x3B    00 00 00 00 00 00 00 00 00 00 00 00      checkpoint 0: pc 0, offset 0, file 0, line 0, unmapped
0x47    05 00 00                                  transition count 5
0x4A    80 80 02 00 0A                           absolute mapping: pc 0x100, file 0, line 10
0x4F    57                                        combined: pc 0x108, line 11
0x50    96                                        short unmapped: pc 0x10C, advance 4
0x51    80 14 01 2D                               absolute mapping: pc 0x120, file 1, line 45
0x55    9A                                        short unmapped: pc 0x128, advance 8
0x56    03 61 2E 63 00                            string "a.c": length 3, characters, NUL
0x5B    03 62 2E 68 00                            string "b.h": length 3, characters, NUL
```

Decoding the stream gives these states, each applying up to the next address:

| Program address | Source |
|---|---|
| `0x100`-`0x107` | `a.c:10` |
| `0x108`-`0x10B` | `a.c:11` |
| `0x10C`-`0x11F` | none |
| `0x120`-`0x127` | `b.h:45` |
| `0x128` and above | none |

A lookup at `0x10E` restores checkpoint 0. It applies the transitions at
`0x100`, `0x108`, and `0x10C`, then stops before the transition at `0x120`. The
state is unmapped, so the source is absent.

#### Default generation and opt-out

Function names come from `STT_FUNC` symbols, so they need no debug information.
Source transitions come from `-g` line rows. Both are included by default.
`--no-crash-info` and the CMake `NO_CRASH_INFO` argument leave `crashInfo` zero
and omit the block entirely.

The block is part of the image contract, not a debugging feature. It gives names
and lines only. It does not describe stack frames, does not replace
`.debug_frame`, and does not unwind callers. Full host-side debugging still uses
the ELF and DWARF files, including the call-frame information in `.debug_frame`.
The AVD1 layout has no unwind section.

### 69.3. Exception metadata (AVEH5)

A program that references the exception runtime carries one `AVEH5` block. A
program that does not reference it has no block, and its image is unchanged. The
block is not part of the image header and does not depend on `AVD1`.
`--no-crash-info` does not remove it.

AVEH5 is the only exception metadata format. The packer writes it, and the runtime
reads it. The magic identifies the format, so a malformed or mismatched image is
rejected. Nothing else is accepted.

#### Flash pointer anchor

The runtime defines `__avm_eh_metadata_ptr`, a three-byte, read-only
program-space object that the ELF stores as zero. The packer finds exactly one
defined symbol with that name. It must lie in a read-only AVM program-space
section, outside the reserved header range, and it must be three bytes long.
The packer patches its three bytes with the final image address of the `AVEH5`
block. Multiple, undefined, or misplaced anchors are rejected. The block follows
the crash metadata at a 4-byte boundary and must fit in the flash payload limit.
The guest reads the anchor with an AS1 load.

#### Layout

All integers are little-endian. Code addresses and type-descriptor addresses are
24-bit program addresses.

| Field | Size | Contents |
|---|---:|---|
| Magic | 5 | `41 56 45 48 35`, ASCII `AVEH5` |
| `function_count` | 2 | Number of function records and index entries |
| `block_size` | 3 | Total block size in bytes, including this header and the index |

The header is followed by the function index, one six-byte entry for each function,
in ascending order of start address:

| Field | Size | Contents |
|---|---:|---|
| `function_start` | 3 | First address of the function, which equals its record's start |
| `record_offset` | 3 | Offset from the block start to the function's record |

The first record follows the index, so its offset is `10 + 6 * function_count`. Each
record follows the one before it, and the last record ends at `block_size`. The
runtime binary-searches the index, so a lookup reads about `log2(function_count)`
entries and not every record. [Indexed lookup](#indexed-lookup) describes the search.

Each function record is an 18-byte header, then its rows, its sites, its calls, and
its action pool:

| Field | Size | Contents |
|---|---:|---|
| `function_start` | 3 | First address of the function |
| `function_end` | 3 | One past the last address of the function |
| `row_count` | 2 | Number of CFI rows, at least one |
| `site_count` | 2 | Number of site records |
| `call_count` | 2 | Number of call records |
| `sites_offset` | 3 | Offset from the record start to the first site |
| `next_offset` | 3 | Offset from the record start to the next record |

`sites_offset` and `next_offset` are unsigned 24-bit values measured from the start
of their own record. The rows fill the bytes from the header to `sites_offset`.
The sites follow, then the calls, then the action pool, and the pool ends at
`next_offset`:

```text
record + 0             18-byte header
record + 18            rows
record + sites_offset  sites (12 bytes each)
                       calls (5 bytes each)
                       action pool (action lists, back to back)
record + next_offset   next record, or the block end
```

The records are back to back, so the last record ends at `block_size`. The packer
and the runtime require:

- the index entries are in strictly ascending order of start, and each entry's
  start equals its record's `function_start`;
- each entry's `record_offset` names the record that follows the previous one, so
  the first is `10 + 6 * function_count`, and no record starts before its index
  entry or after the block end;
- each record's `next_offset` ends at the next entry's `record_offset`, and the last
  record's `next_offset` ends at `block_size`;
- `18 + 5 * row_count <= sites_offset <= 18 + 13 * row_count`, because a row is
  five to thirteen bytes;
- `next_offset - sites_offset >= 12 * site_count + 5 * call_count`, and the rest of
  the record is the action pool, so the pool's size is implied by `next_offset`;
- `next_offset >= 23`, so every record advances.

A row is `u16 pc_delta`, `u8 flags`, `i16 cfa_offset`, and one `i16` slot for each
saved register. `pc_delta` is measured from `function_start`. The first row has
delta zero, and later deltas increase strictly and stay inside the function. Bit 7
of `flags` selects the CFA base: clear for SP, set for r3. Bits 3:0 are the saved
mask for r0-r3, and bits 6:4 must be zero. Each slot is the offset from the CFA
where that register's caller value is stored, in r0-r3 order. The return address
is implicit: it is the three-byte value at `CFA-3`.

A site is `u24 start`, `u24 end`, `u24 landing_pad`, and `u24 action`. The action is
zero for a site with no handler and no cleanup, and then the landing pad is zero.
Otherwise the action is the offset, from the function record, of an action list in
the function's pool, and the landing pad lies inside the function. Sites are
sorted and do not overlap. A site with an action names a call record whose return
PC lies inside the site, so the call that the landing pad releases is known.

A call is `u24 return_pc` and `u16 outgoing_bytes`. The return PC is the address
after the call instruction, which is the saved return PC of the callee's frame. The
outgoing bytes are the stack arguments that the call left on the stack, which the
landing pad releases. Calls are sorted and strictly increasing inside
`(function_start, function_end]`, and each is below 256 bytes.

#### Indexed lookup

`find_function` maps a return address to its function record. The lookup is the
return PC minus one, which lies in the call instruction. The search is an
upper-bound binary search over the index:

```text
lo = 0, hi = function_count
while lo < hi:
    mid = lo + (hi - lo) / 2
    if index[mid].function_start <= lookup: lo = mid + 1
    else: hi = mid
```

The selected entry is `lo - 1`, and a lookup below the first start selects nothing.
The selected record must pass the checks that a walk would make for it. Its header
start equals the entry's start. Its end lies above its start and above the lookup.
The next entry starts at or after that end. Its `next_offset` ends at the next
entry's record offset, or at the block end for the last record. Any failure returns
no record, so the throw fails, and no landing pad is named.

A lookup reads at most `ceil(log2(function_count + 1))` index entries, then the entry
after the selected one, then the selected record's header. The throw checks no other
entry or record. The packer checks the whole index when it writes the block, so a
corrupt entry that the throw never reads cannot change it.

The exception header caches the block address, the block end, and the function count.
`avm_eh_open_exception` fills them once per throw, so each lookup in that throw reads
none of the anchor, the magic, or the size.

#### Action lists and catch entries

Each action list in the pool is a `u8 flags`, a `u16 catch_count`, and `catch_count`
catch entries:

| Field | Size | Contents |
|---|---:|---|
| `flags` | 1 | Bit 0 is a cleanup. Bits 7:1 must be zero. |
| `catch_count` | 2 | Number of catch entries, which may be zero |
| Catch entry | 5 each | `u16 selector`, then `u24 type_address` |

A list must hold a cleanup, a catch entry, or both, so a list with neither flag set
and no entries is rejected. A selector is the LLVM type ID that the function uses for
the clause, and it is nonzero. The selectors in a list are distinct. The entries are
in clause order, so the first matching entry is the one the handler takes. A type
address is the 24-bit program address of an RTTI descriptor, and a zero address is
`catch(...)`. A catch-all matches every exception, so it must be the last entry.

The examples that the compiler and the packer produce are:

- a cleanup-only pad: `flags = 1`, `catch_count = 0`;
- a catch-all only pad: `flags = 0`, one entry `(selector, 0)`;
- typed catches followed by catch-all: `flags = 0`, entries `(3, _ZTIf)`,
  `(2, _ZTIi)`, `(1, 0)`;
- a cleanup and a typed catch: `flags = 1`, one entry `(2, _ZTIi)`.

The packer stores each distinct list once per function, at its first use, so sites
with identical actions name the same offset. The runtime reads lists from flash
when a throw uses them, and it does not copy them into RAM.

#### Typed matching semantics

A typed catch matches a thrown object in one of these ways, and the first matching
clause in source order wins:

- Exact: the clause's descriptor address equals the thrown object's descriptor address,
  which is the final 24-bit program address that the linker assigned. Two descriptors
  are equal when they are the same linked object, and each type has one descriptor in a
  program, even across translation units. The adjustment is zero, and the handler
  receives the thrown object.
- Reference marker: a catch of a non-const pointer by reference matches only the exact
  pointer type that the marker names. The handler binds to the thrown pointer object.
- Pointer conversion: a thrown pointer converts to a catch pointer by the rules of the
  next subsection. The handler receives the converted value in the header's buffer.
- Null pointer: a thrown `std::nullptr_t` converts to any pointer type, and the handler
  receives a null pointer.
- Base subobject: the thrown class has exactly one base subobject of the clause's type,
  virtual or nonvirtual, and at least one path to it has only public edges. The
  adjustment is that subobject's byte offset from the start of the thrown object.
- Catch-all: `catch (...)` matches everything, with adjustment zero.

Exact matching compares addresses only. The class walk, which
`walk_hierarchy` in `runtime/lib/eh_unwind.c` implements for `match_object_base`,
`match_pointer_base`, and `match_null_base`, reads the program flash of the packed
image and the vptrs of the thrown object or of its pointee in RAM:

- Each descriptor is classified by its vtable address point. A class descriptor without
  bases, a single-inheritance descriptor, and a multiple-inheritance descriptor are
  walked. A pointer descriptor and a marker follow the pointer rules below. Any other
  kind, such as an enum, a function type, or a member pointer, matches by exact address
  only.
- A single-inheritance descriptor has one public nonvirtual base at offset zero. A
  multiple-inheritance entry has the base descriptor's 24-bit address and a 32-bit
  offset-and-flags word. Bit 0 is virtual, bit 1 is public, and bits 2 to 7 are reserved
  and must be zero. Bits 8 to 31 are a signed 24-bit value.
- A nonvirtual edge's value is the base's byte offset within its containing subobject,
  so the base lies at the containing offset plus the value.
- A virtual edge's value is a signed byte displacement from the vtable address point of
  the containing class to the slot that holds the base's displacement. The walk reads the
  containing subobject's vptr from the first three bytes of the thrown object, reads the
  24-bit slot at that vptr plus the value, sign-extends it, and adds it to the containing
  offset. A zero vptr, a slot outside program addresses 0 to 0xFFFFFD, or a base outside
  the thrown object fails the throw. The runtime does not know the packed image's extent,
  so a slot inside the address range is read, and only the effect of its value on the
  object is checked.
- Each subobject has one offset in the thrown object, and every path to a virtual base
  reaches the same offset, so that offset identifies the subobject. The walk records the
  offset of the first match and counts the distinct offsets, saturated at two. A shared
  virtual base reached by two paths is one subobject. Two different subobjects, virtual
  or nonvirtual, are ambiguous. The match is accessible when at least one of its paths is
  public, so a shared base reached by a public path and a private path matches. A private
  or protected virtual base with no public path does not match.
- The walk is depth-first over the whole hierarchy, and it is bounded to eight descriptor
  levels and 512 base edges for one clause. A descriptor past either limit fails the
  throw, because the walk cannot prove the base unique. Malformed means a base count above
  32, a reserved flag bit, a base that is not a class, an offset outside the thrown object,
  or a vptr or slot that the runtime cannot read. A cycle stays on one path until the depth
  limit, so it also fails the throw. The whole hierarchy is walked before the decision,
  because a second match may lie past the first.

The walk keeps one byte per level, the index of the next direct base to visit, and it
replays each level's identity from the root. A replay resolves the virtual edges again,
so the walk needs no per-level storage for offsets or descriptors. The walk's root is the
thrown class, or, for a pointer, the class that the thrown pointer addresses. Its identity
of a subobject is its 16-bit address, or, for a null pointer, its anchor and its offset in
the anchor. The three walks are separate functions, so each keeps only the state of its own
mode, and only one of them is on the stack at a time. The result is the code in its low byte
with the adjustment in bits 31:16. The linker bounds the stack of every image, and each
exception fixture stays under 256 bytes.

Pointer matching follows the C++ pointer conversions, and the runtime applies them to the
thrown pointer's descriptor and its pointee chain:

- Qualification: the source's qualifiers must be a subset of the target's at every
  level. Where a level's qualifiers differ, every target level above it must be const.
  The chain must have the same representation, the AVM bit and restrict, at each level, and
  the bottom pointees must be the same descriptor. The chain is walked up to eight levels,
  and a longer chain fails the throw.
- Void: a top-level pointer converts to a pointer to void when the source pointee is an
  object type, not a function. The representation must match.
- Base class: a top-level pointer to a class converts to a pointer to a public, unique base
  class, through the walk above. A class pointee in 24-bit program memory has no base
  conversion.
- Function pointers: a function pointer converts to a function pointer whose type is the
  same, and it may drop `noexcept` at the top level. The full 24-bit value is kept.
- Null: `std::nullptr_t` converts to any pointer. A null thrown pointer converts to a base
  pointer through the walk by type alone, and it stays null.

The matched value is written to the header's buffer, and the thrown object is never
changed. A data pointer is the thrown value plus the signed adjustment, which must stay in
16-bit RAM. A pointer to a void or a qualified type copies its value. A reference marker and
an exact match leave the conversion mode at none, and the handler binds to the object.

A catch of a non-class type that is not a pointer matches nothing. A thrown pointer
caught by a class clause does not match, and a thrown class does not match a pointer
clause. A program with no matching clause terminates.

The selector of a typed clause is the LLVM type ID of its descriptor in the
function, and the landing pad compares the selector that it receives in r5 against
that ID. The IDs are assigned per function, so the same type can have different
IDs in different functions. The packer and the runtime never renumber them.

#### Why calls have their own records

The compiler's call-site table merges consecutive invokes that share a landing
pad into one range. A site therefore can cover two calls with different
outgoing argument sizes, and no one count is correct for it. Each call in a
function with landing pads gets its own record, and the unwinder matches the
frame's saved return PC against it exactly. The `.avm.stackcalls` record cannot
do this: it is keyed by the function's begin address, not by the call.

#### Compiler and linker

`EHStreamer` writes one intermediate record for each function with landing pads, in
`.avm.eh_sites`. The record is `u24 function start`, `u24 function end`, `u16 site
count`, `u24 action pool size`, the sites, and the action pool. A site is `u24 start`,
`u24 end`, `u24 landing pad`, and `u24 action`, where the action is one plus the
pool offset of its list, or zero. The list entries are the same as the final ones,
except that each descriptor address is a relocation that the linker resolves.

LLVM appends the clauses of a landing pad to the landing pad's type IDs in reverse
source order, after the cleanup marker zero. `EHStreamer` therefore walks the IDs
backward to build each list in source order. A clause after a catch-all can never
run, so it is dropped, and a repeated selector is dropped as unreachable. A landing
pad with no type IDs is a cleanup. The streamer reports these, and it fails the
compile, when it meets an exception filter, a type ID outside the function's type
table, a selector above 65535, more than 65535 call sites, or basic-block sections.

A catch clause, a catchpad argument, and an `llvm.eh.typeid.for` operand must be null,
which is the catch-all, or a global variable, possibly under pointer casts. An alias is
accepted when it names a global variable directly or through other aliases. Any other
operand stops the compile before its type ID is taken, because the exact matcher cannot
represent it and LLVM would otherwise treat it as catch-all. Such operands include an
`inttoptr` constant, a nonzero-offset GEP into a descriptor, an alias whose aliasee is a
constant expression or a function, a function, the `llvm.eh.catch.all.value` indirection,
and `undef`. The diagnostic names the function and the operand's use, and the compiler
exits with status 1. The check is AVM-only, so other targets keep LLVM's handling.

The landing pad's type ID is the same value that the function's `llvm.eh.typeid.for`
calls produce, so the compare in the pad and the list agree by construction. The
backend lowers each comparison to a constant, and the lit test `eh-typed.ll` checks
the pad's compare against its list. The streamer does not emit an LSDA for an AVM
function with landing pads.

For each function with landing pads, the AVM asm printer emits a label after
every ordinary call and writes `.avm.eh_calls`. Each record is `u24` function
start, `u16` count, then one `u24` return label and `u16` outgoing bytes per call.
The label is after the call instruction, so relaxation moves it with the call.
The section is link-ordered with its function, so a discarded function drops its
records. Tail transfers never return, so they get no record.

The packer builds the block from the final linked ELF. Rows come from
`.debug_frame` through LLVM's CFI decoder, sites and action lists come from
`.avm.eh_sites`, and calls come from `.avm.eh_calls`. Those addresses already include
relaxation. Every function with an FDE gets a record. A discarded FDE, whose initial
location is zero, is skipped.

The runtime's own unwinder objects are built without unwind tables
(`-fno-unwind-tables -fno-asynchronous-unwind-tables`, set per source in
`runtime/CMakeLists.txt`). The unwinder never unwinds through its own frames, so
its helpers have no CFI and no records. Without that setting, each helper would
add a record of its own.

The packer computes both offsets, and the pool's size, from the records it writes,
and it checks them against the bounds above before it patches them. It validates
the complete block before it writes the image. It rejects:

- a magic other than `AVEH5`, or a block size that is too small or too large;
- a function without an FDE, an FDE outside executable program code, or an
  overlapping function range;
- a CFA rule other than SP or r3 plus an offset, or a saved-register rule other
  than an offset for r0-r3;
- rows that are empty, unordered, or outside their function, or that set reserved
  bits;
- a `sites_offset` outside the row range, or a `next_offset` that does not equal
  the sites, calls, and pool it bounds;
- a site whose function has no FDE, an empty or overlapping site, a site outside
  its function, a landing pad that is zero for an action or nonzero for no action,
  or a landing pad outside its function;
- an action offset that does not name an action list, or an action list that no
  site uses;
- an action list with reserved flags, neither a cleanup nor a catch, a truncated
  entry, a zero selector, a repeated selector, a catch-all that is not last, or a
  typed address outside program space;
- a site with an action and no call record inside it, since its invoke's call must
  release its outgoing bytes;
- a call record without a function, a return PC outside `(start, end]`, a
  duplicate or unordered return PC, or outgoing bytes of 256 or more;
- any record that extends past the block, or a count above 65535.

It also rejects an image that hides `.debug_frame` or `.avm.eh_calls` while
references remain. `tests/debug/eh_metadata_verify.py` checks these rejections
and decodes the packed sites and lists independently of the packer.

#### Exception object and landing contract

`__cxa_allocate_exception` returns the object, which lies 53 bytes above its
header. The header is `struct avm_eh_exception` in `runtime/lib/eh_unwind_internal.h`:

| Offset | Size | Field | Contents |
|---:|---:|---|---|
| 0 | 12 | `context` | Landing state: encoded SP, 24-bit program address, and r0-r3 |
| 12 | 3 | `type_address` | Type-descriptor program address (r6:r7), 24 bits |
| 15 | 3 | `destructor` | Destructor program address (stack argument), or zero |
| 18 | 2 | `size` | Object size |
| 20 | 1 | `state` | Lifecycle in bits 6:0, pending rethrow in bit 7 |
| 21 | 12 | `resume_context` | Frame cursor for the next step of propagation |
| 33 | 2 | `handler_selector` | Selector of the catch that phase one matched |
| 35 | 2 | `handler_adjustment` | Byte offset of the matched base subobject, zero for an exact or catch-all match |
| 37 | 3 | `eh_block_address` | Program address of the `AVEH5` block, from `avm_eh_open_exception` |
| 40 | 3 | `eh_block_end` | Program address of the block end |
| 43 | 2 | `eh_function_count` | Number of function index entries |
| 45 | 3 | `converted_pointer` | Converted value of a pointer handler, which is the header's own buffer |
| 48 | 1 | `handler_pointer_converted` | Conversion mode of the matched catch: none, data, program, or null |
| 49 | 2 | `next` | Next exception on the caught stack, while this one is caught |
| 51 | 2 | `refcount` | References: the throw or handler's reference, plus each `std::exception_ptr` that names the object |

The header is 53 bytes. The `__cxa_throw` shim captures the throwing frame into
`context` and stores the type-descriptor and destructor program addresses, each in
three bytes so that the high byte is kept. The unwinder then copies `context` into
`resume_context`, and the two cursors move as described below. The header is heap
memory, so each thrown exception costs 53 bytes.

Each context stores one byte of depth at +0, the PC at +1..3, and r0-r3 at
+4..11. Depth is `0x0A00 - SP`. A capture has a valid three-byte ABI return
record, including when reached through a tail jump. Its entry SP is at least
`0x0900`, so the captured caller SP is at least `0x0903`. Unwinding strictly
increases SP, and landing only releases outgoing argument bytes; both check
bounds before encoding. Initialized contexts therefore have SP in
`0x0903..0x0A00`, or depth 0..253. The full-stack endpoint `0x0900` is never
stored. Depth zero retains the empty-stack endpoint, which cannot be searched
as a frame; depths 254 and 255 are invalid. No extra endpoint flag is needed.

The landing context is the header's first member. Its address is already the
exception pointer that the installer receives in r4, so neither context stores
a duplicate exception pointer. The installer retains r4 while restoring SP,
PC, and r0-r3. Conversion mode is stored separately from lifecycle state.
Lifecycle updates preserve the pending-rethrow bit, and exact state checks
reject it when a transition requires the abandoned catch to have ended.

The converted buffer is written only when a pointer handler is entered, and it is never
written for an exact, catch-all, or class handler. The thrown pointer object is never
changed, so a pointer that a handler converts remains the original value for the
destructor and the free. The buffer has three bytes, which hold a 24-bit program pointer. A
16-bit data pointer uses the first two bytes, and its third byte is zero.

The header's address is the exception pointer. A landing pad receives it in r4,
and the installer passes the selector in r5. Selector 0 enters a cleanup-only pad,
and a catch enters its pad with `handler_selector`, which is never zero. A pad that
has both a cleanup and typed clauses is entered with the matched selector when one
clause matches, and with selector 0 when none does. In the second case the cleanup
runs and the exception continues.

The lifecycle states are:

| State | Set by | Allowed next |
|---|---|---|
| `ALLOCATED` | `__cxa_allocate_exception` | `THROWN` |
| `THROWN` | `__avm_eh_throw` and `_Unwind_Resume` | `IN_CLEANUP`, `ENTERING_CATCH` |
| `IN_CLEANUP` | Dispatch that enters a cleanup pad | `THROWN`, through `_Unwind_Resume` |
| `ENTERING_CATCH` | Dispatch that enters the handler | `CAUGHT`, through `__cxa_begin_catch` |
| `CAUGHT` | `__cxa_begin_catch` | Freed by `__cxa_end_catch` |

`__cxa_begin_catch` accepts only `ENTERING_CATCH`, so a cleanup pad cannot begin a
catch. `_Unwind_Resume` accepts only `IN_CLEANUP` for the active header, so a
resume without a cleanup, after a catch, or on a stale pointer terminates.
`__cxa_end_catch` frees the header and calls its destructor, and it accepts only
`CAUGHT`. Cleanup pads never call it, except the cleanup of an abandoned catch during a
rethrow, which releases the catch without ending the exception. The rethrow subsection
below describes that release.

`__cxa_get_exception_ptr` returns the object address while the exception is
`ENTERING_CATCH`, without changing its state. Clang calls it for a by-value catch
that has a copy constructor, because the copy runs before `__cxa_begin_catch`.

A catch of a pointer type receives the caught pointer from the object. On AVM,
`__cxa_begin_catch` returns the object's address, which a data pointer can carry but
which is narrower than a 24-bit program pointer. The landing code therefore loads
the pointer from the object, and the load keeps the pointer's address space. A
function pointer is read as a 24-bit value. AVM has no lowering for a cast between
address spaces 0 and 1, so the catch does not cast the returned address.

#### Rethrow

`throw;` calls `__cxa_rethrow` with no argument, from the catch body that holds the
exception. The call is an ordinary call site, so its return record and its call record
name the rethrow site, and its landing pad is the pad of the enclosing scope. The
getter `__avm_eh_rethrow_header` returns the active exception only while it is
`CAUGHT`, and it terminates in every other state, including a rethrow from a destructor
that runs during propagation. The shim in `runtime/lib/eh_cxa_rethrow.asm` then fills the
header's `context` from the rethrow site: the SP is the caller's SP, the program address is
the return record, and r0-r3 are the site's callee-saved values. It tail-transfers to
`__avm_eh_rethrow`.

The object, its type descriptor, its destructor, and its size are not written. The rethrow
therefore propagates the original object at its original address, and it allocates
nothing. `__avm_eh_rethrow` sets `state` to `THROWN | 0x80`, where `0x80` is
`AVM_EH_RETHROW_PENDING`. The low seven bits hold the lifecycle; pointer-conversion mode has its own byte. The pending bit
means that the caught exception is propagating again, and that the abandoned catch has not
yet released it. Both phases then run from the rethrow site, with the same AVEH5 search as a
throw. A rethrow never takes the direct handler path of a fresh throw. Phase one recomputes
the selector, the base adjustment, and the pointer conversion for the new handler.

The pending bit is cleared only by the release of the abandoned catch. Clang emits that
catch's `__cxa_end_catch` into the landing pad of the rethrow site, ahead of the dispatch.
When an enclosing handler matches in that same pad, the pad is entered with the outer
selector and the state `ENTERING_CATCH | 0x80`. Its `__cxa_end_catch` sees the pending bit,
clears it, keeps the base state, and returns without destroying or freeing the object. A
cleanup-only pad is entered with `IN_CLEANUP | 0x80`, and its release keeps `IN_CLEANUP`, so
`_Unwind_Resume` continues the search. `_Unwind_Resume` accepts the base state and keeps the
bit. `__cxa_begin_catch` and `__cxa_get_exception_ptr` accept only the state without the
bit, so a handler that is reached before the release terminates before its catch body runs.

The header stays the only record of the exception. A rethrow that finds no handler
terminates through `abort()` without releasing, destroying, or freeing the exception, as a
throw with no handler does. The rethrow path adds no persistent RAM and no header field. The
shim `__cxa_rethrow` has no frame, as `__cxa_throw` has none, and `__avm_eh_rethrow` has the
6-byte frame of `__avm_eh_throw`. The shim's getter call uses one temporary return record,
which the stack analysis counts as an ordinary call.

Measured with `tests/debug/eh_stack_report.py`, the rethrow fixtures peak at 203 bytes
(`eh_rethrow_standard` at O0) and the largest static bound of a rethrow image is 214 bytes
(`eh_rethrow_inheritance` at O0). Both are inside the 256-byte guest stack.

The C++ tests are `tests/runtime/cxxabi/cpp/eh_rethrow*.cpp`. `tests/debug/eh_rethrow_verify.py` checks the
probe trace of each linear rethrow image: the header's identity, the state at each runtime
boundary, the order throw, begin, rethrow, release, end, destructor, and free, the rethrow
context against the disassembly, and that the release precedes the next catch. It also decodes
the AVEH5 block, and it requires that at least one rethrow call lies in a site whose action
names a cleanup. The `avm_eh_rethrow_run` target runs it at O0, O2, and full LTO.
`tests/debug/eh_rethrow_corrupt_verify.py` checks the runtime check at which each malformed
state halts. Those states include a rethrow whose action list has a count beyond the list, which
the runtime rejects in phase one.

#### Guest unwinder

The throw path checks each record it consumes, with the same record checks
that `avm_eh_validate_block` applies to every record. A corrupt record fails the
throw. It never ends the search at a handler that the record does not name, and it
never transfers control to a cleanup or handler that the record does not describe.

The search reads each record through its offsets, so no CFI row is read to skip a
record:

- `find_function` binary-searches the index, as described in
  [Indexed lookup](#indexed-lookup). It reads the selected record's header, and it
  checks that the record matches its entry and that the lookup lies in the record. A
  lookup in a gap or past the last record finds no record, and the throw has no
  handler.
- `find_row` reads the rows from the header to `sites_offset`. It checks each
  row it reads, and it stops at the first row past the lookup.
- `find_site` reads the sites at `sites_offset`, and it stops at the first site
  past the lookup. A site with no action must have no landing pad, and a site with
  an action must have a landing pad inside its function.
- `find_call` reads the calls at `sites_offset + 12 * site_count`. It checks each
  call it reads, and it stops at the first call past the return PC.
- `match_list` reads one action list, and only when a throw consumes its site. The
  offset must lie in the pool, the list must lie inside the record, and the list is
  checked in full before its selector is used.

The header check fixes `sites_offset` once `next_offset` and the counts are known,
so any change to either offset alone fails it. A `next_offset` that does not advance,
or that leaves the block, fails it too. Every flash read lies inside the record that
the throw has validated, or inside the block, except the three-byte anchor, which
`avm_eh_open_exception` reads once per throw.

The guest stack holds 256 bytes, from `0xa00` down to `0x900`. Every stack address
that the unwinder reads or writes must lie in that window. Each unwind step
requires its CFA to lie above the current SP and inside the window, so every walk
moves toward the top of the stack and terminates.

`__avm_eh_throw` opens the exception's metadata once, before it searches. The search
then reads the block bounds from the header. A throw with no metadata, or with an
index that does not fit in its block, fails before phase one.

The throw runs in two phases over the same frames, and neither phase runs a
destructor in the search itself. Phase one reports whether a cleanup lies on the way
to the handler. When none does, the handler's landing state is the state that phase
two would produce, so `__avm_eh_throw` installs it directly and never enters
`avm_eh_prepare_next`. A throw with a cleanup on the way runs phase two as described
below.

Matching. A site's action is matched against the thrown type, which the header
holds as a 24-bit address. `match_list` returns one 32-bit result. A matching entry
returns its selector in bits 15:0 and its base adjustment in bits 31:16. The selector
is the first entry whose address is zero, which is catch-all, or equals the thrown
address, or a reference marker or a pointer conversion that Section 69.3 describes, or
the first base entry that the class walk accepts. The walk is `match_object_base` for a
thrown class, and `match_pointer_base` or `match_null_base` for a thrown pointer. When no entry
matches, the selector is zero, and bit 16 is set when the list has a cleanup. A
matching entry never sets bit 16, because its handler ends the search. A malformed
list is an error, which fails the throw, and the result is then `0xffffffff`. Every
entry of the list is validated, including the entries after the match, so a malformed
tail cannot change which handler runs. The site's action offset is read once for the
whole match, and the cleanup flag comes with the same result.

Phase one finds the final handler. It starts from a copy of the throw site in
`resume_context`. Each frame's call site at `PC-1` is looked up. A site whose
action matches the thrown type is the handler. The header records the selector, and
the landing state replaces the cursor. A frame whose action has only a cleanup is
not a handler, and neither is a typed clause that does not match, so both are
unwound with their CFI rows: `CFA = (r3 or SP) + cfa_offset`, the caller PC is the
24-bit value at `CFA-3`, saved r0-r3 values come from `CFA + slot`, and the caller
SP is `CFA`. A frame with a cleanup that is unwound this way sets the header's state
to `SEARCH_HAS_CLEANUP`, which tells `__avm_eh_throw` that phase two must run. The
state is not cleared by later frames. A frame without a function record, without a covering row, or
without a matching handler after the last frame has no handler, so the program
terminates before any cleanup runs. The search then restarts from the throw site.

Phase two enters each cleanup and then the handler. `avm_eh_prepare_next` walks
`resume_context` with the same lookups and the same unwinding. A frame whose action
matches the thrown type gets its landing state and stops the walk. Its selector must
equal the one that phase one recorded, and it is passed to the pad in r5. A frame
whose action has the cleanup flag but no matching clause gets a cleanup landing
state with selector zero, and the cursor moves to the frame's caller before the pad
runs. The cursor therefore never points at the pad, and `_Unwind_Resume` continues
from the caller. A frame whose pad has both kinds of clause is entered as a handler
when its clause matches, and as a cleanup otherwise, so a nonmatching typed catch
does not suppress the local destructors. A cleanup frame and a handler frame both
take their landing SP from the call site:

```text
landing_sp = caller_sp_at_call + outgoing_bytes(return_pc)
```

`caller_sp_at_call` is the SP that the unwinder holds for the frame. It is the
throwing frame's SP for the first frame, and the child's CFA for each frame
above it. The landing pad expects the normal return path's SP after its
cleanup, so this value includes any dynamic allocation that is still live. The
SP is never derived from r3, because r3 gives only the frame base. The installer
then restores the landing SP and r0-r3, sets r4 to the header and r5 to the
selector, and jumps through `JMPP`. Nothing from the dispatch remains on the
guest stack when the pad runs.

`_Unwind_Resume` receives the header from a cleanup pad and resumes phase two from
`resume_context`. The resumed search runs the same way as the first one, so each
cleanup pad is entered once and the next pad is found from the saved cursor. The
resume does not look at the call stack of the cleanup, which is discarded when the
pad was entered.

The throwing frame is captured by `__cxa_throw` before any C code runs. The shim
has no stack frame. It stores the continuation, the caller's SP (the entry SP plus
three), and r0-r3 into the 53-byte header, which lies below the object. It then
tail-transfers to `__avm_eh_throw`, which initializes `resume_context` from
`context`.

`avm_eh_validate_block` applies every record check to the whole block. It parses
each action pool in full, checks each list with the same rules as `match_list`,
requires every site's action to name the start of a list, requires every list to
be named, and requires the pool to end at `next_offset`. Throws do not call it. The
unit test `tests/runtime/cxxabi/cpp/eh_block_validation.cpp` runs it on valid and malformed blocks.

#### Measured stack, cycles, and memory

The context layout changes were measured cumulatively with
`tests/debug/eh_stack_report.py`, using 32 fixtures at O0 and O2. Total is the
high-water mark from program start. Runtime is the additional depth below SP
at the first `__cxa_throw` entry, including later fixture activity. These are
observed paths, not a bound for every application.

| Cumulative feature | Context bytes | Header bytes | Peak total bytes | Largest runtime increment bytes |
|---|---:|---:|---:|---:|
| Baseline | 15 | 59 | 197 | 158 |
| + eight-bit SP | 14 | 57 | 193 | 154 |
| + remove context.exception | 12 | 53 | 193 | 154 |

The maximum total is `eh_virtual_inheritance` at O0, and the maximum runtime
increment is `eh_inheritance` at O0. Representative baseline/final results:

| Fixture | Opt | Before total | Before runtime | After total | After runtime |
|---|---|---:|---:|---:|---:|
| `eh_catch_all` | O0 | 116 | 89 | 112 | 85 |
| `eh_catch_all` | O2 | 97 | 72 | 93 | 68 |
| `eh_dynamic_handler` | O0 | 171 | 68 | 167 | 64 |
| `eh_dynamic_handler` | O2 | 141 | 68 | 137 | 64 |
| `eh_cleanup` | O0 | 164 | 91 | 162 | 89 |
| `eh_cleanup` | O2 | 122 | 95 | 120 | 93 |
| `eh_typed` | O0 | 179 | 137 | 175 | 133 |
| `eh_typed` | O2 | 159 | 133 | 155 | 129 |
| `eh_inheritance` | O0 | 195 | 158 | 191 | 154 |
| `eh_inheritance` | O2 | 163 | 140 | 160 | 137 |
| `eh_virtual_inheritance` | O0 | 197 | 146 | 193 | 142 |
| `eh_virtual_inheritance` | O2 | 161 | 138 | 158 | 135 |
| `eh_pointer_conversion` | O0 | 190 | 154 | 186 | 150 |
| `eh_pointer_conversion` | O2 | 164 | 142 | 160 | 138 |
| `eh_rethrow_inheritance` | O0 | 182 | 150 | 178 | 146 |
| `eh_rethrow_inheritance` | O2 | 162 | 142 | 158 | 138 |

The changes add no static RAM. Heap cost per live exception falls from
59 + object size to 53 + object size. See `docs/stack-analysis.md` for the
frame effects and SP invariant.

The layout alternatives were also timed across six fixtures at O0 and O2 (250
throws across twelve builds), using `tests/debug/eh_throw_cycles.py`. Relative
to the same runtime before each change:

| Change | Entry to landing | Through catch completion | Decision |
|---|---:|---:|---|
| Remove both `context.exception` fields | -0.0961% | -0.0916% | Keep: faster in all twelve builds |
| Pack conversion mode into `state` | +0.0399% | +0.1976% | Revert: slower in all twelve builds, with no stack saving |

Packing would save one more heap byte, but conversion mode remains a separate
byte because the packed representation adds executed flag operations. Removing
the exception fields saves four heap bytes and reduces copies, stores, and the
installer's loads, even though the peak stack is unchanged.

The timing and memory comparisons below record the earlier indexed-unwind
experiment. Their "after" columns describe that experiment, rather than the
current context layout.

Cycles are emulated AVR cycles between entry points, read from the probe's snapshots by
`tests/debug/eh_throw_cycles.py`. "Entry to landing" runs from
`__cxa_throw` until the selected handler's landing state is installed. "Throw to
completion" runs until `__cxa_end_catch` returns, so it includes the destructors that
run on the way. The frame count is the number of frames that phase one searched.

| Case | Run | Throw | Frames searched | Before entry to landing | After entry to landing | Change | Before throw to completion | After throw to completion |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Direct catch | O0-eh_catch_all | 1 | 4 | 394,569 | 144,825 | -63% | 398,727 | 148,938 |
| Direct catch | O2-eh_catch_all | 1 | 4 | 347,203 | 133,875 | -61% | 351,007 | 137,679 |
| Multi-frame, no cleanup | O0-eh_catch_all | 4 | 6 | 1,178,098 | 184,607 | -84% | 1,182,256 | 188,687 |
| Multi-frame, no cleanup | O0-eh_catch_all | 7 | 6 | 1,064,872 | 207,043 | -81% | 1,069,090 | 211,261 |
| Multi-frame, no cleanup | O2-eh_catch_all | 3 | 6 | 950,257 | 168,753 | -82% | 954,061 | 172,557 |
| Multi-frame, no cleanup | O2-eh_catch_all | 7 | 6 | 961,143 | 194,921 | -80% | 965,061 | 198,839 |
| Typed, exact | O0-eh_typed | 0 | 2 | 292,403 | 120,730 | -59% | 297,263 | 125,624 |
| Typed, exact | O2-eh_typed | 0 | 2 | 323,151 | 137,009 | -58% | 327,304 | 141,162 |
| Typed, base subobject | O0-eh_inheritance | 3 | 4 | 1,105,993 | 220,418 | -80% | 1,111,680 | 226,072 |
| Typed, base subobject | O2-eh_inheritance | 2 | 4 | 1,174,868 | 322,168 | -73% | 1,178,766 | 326,066 |
| Cleanup chain | O0-eh_cleanup | 0 | 8 | 1,870,715 | 670,205 | -64% | 1,879,055 | 678,545 |
| Cleanup chain | O0-eh_cleanup | 9 | 10 | 3,224,963 | 765,245 | -76% | 3,234,293 | 774,575 |
| Cleanup chain | O2-eh_cleanup | 0 | 8 | 1,626,949 | 615,362 | -62% | 1,631,327 | 619,773 |
| Cleanup chain | lto-O2-eh_cleanup | 0 | 8 | 3,983,242 | 609,636 | -85% | 3,987,620 | 614,014 |
| Dynamic stack | O0-eh_dynamic_handler | 0 | 4 | 527,879 | 178,551 | -66% | 561,348 | 211,986 |
| Dynamic stack | O2-eh_dynamic_handler | 0 | 4 | 492,577 | 178,896 | -64% | 510,083 | 196,357 |
| Unhandled (phase one only) | O0-eh_unhandled | 0 | 3 | 200,451 (phase one) | 147,273 (phase one) | -27% | - | - |
| Unhandled (phase one only) | O2-eh_unhandled | 0 | 3 | 182,411 (phase one) | 143,973 (phase one) | -21% | - | - |

Each throw's phases were also measured on `eh_catch_all` at O0. The intermediate
stages were measured on that fixture only, so the other fixtures have no intermediate
figures:

| Stage | Direct catch (throw 1) | Change | Three frames, no cleanup (throw 4) | Change |
|---|---:|---:|---:|---:|
| Before | 394,569 | - | 1,178,098 | - |
| Phase two skipped when no cleanup lies on the way | 198,936 | -50% | 590,640 | -50% |
| Indexed function lookup and one match per action | 171,278 | -57% | 221,441 | -81% |
| Header caches the block bounds | 158,442 | -60% | 199,529 | -83% |
| Row walk reads its function bounds once | 144,825 | -63% | 184,607 | -84% |

Remaining cost, from `avm-prof` over the eight throws of `eh_catch_all` at O0:
`find_function` 34%, `find_row` 24%, `avm_eh_find_handler` 6%, `list_ok` 6%,
`avm_eh_open_exception` 5%, `find_call` 4%, `unwind_frame` 4%, `site_ok` 4%, and
`find_site` 3%. Before this change, `find_function` was 72% of the same run. A flash
read costs about 300 emulated cycles, and a simple AVM instruction about 37. In
`find_function`, about two thirds of the cycles are instructions, not flash reads: the
32-bit search arithmetic and its stack spills are longer than the reads, so further
reductions need fewer instructions in the search rather than fewer reads.

Memory:

| Metric | Before | After |
|---|---:|---:|
| Exception header | 43 bytes | 51 bytes |
| Function index | none | 6 bytes per function |
| Runtime text, the four EH objects | 8,050 bytes | 8,675 bytes |
| Linked EH text, `eh_catch_all` at O0 | 4,692 bytes | 5,022 bytes |
| AVEH block, O0 `eh_catch_all` (40 functions) | 2,640 bytes | 2,891 bytes |
| AVEH block, O0 `eh_typed` (54 functions) | 4,755 bytes | 5,090 bytes |
| AVEH block, O0 `eh_inheritance` (84 functions) | 5,858 bytes | 6,373 bytes |
| Packed image, O0 `eh_catch_all` | 19,200 bytes | 19,968 bytes |
| Packed image, O0 `eh_typed` | 24,832 bytes | 25,600 bytes |
| Persistent RAM (`.data` and `.bss`), `eh_catch_all` | 8 bytes | 8 bytes |
| Heap per thrown exception | 43 + object size | 51 + object size |

The index costs six bytes for each function. The rest of the growth in the block comes
from the runtime's own functions, which carry CFI rows, and from the packer's action
lists. The runtime text grows because the binary search, the cached open, and the
index checks are code. The validator is not linked into ordinary images. Persistent
RAM does not change, and the index is never copied: the header caches two 3-byte block
addresses and a 2-byte count, so an exception allocates eight more bytes than before.

Changes that affect code, metadata, or RAM are confined to the exception runtime,
its packer path, and the exception fixtures. Every image in the test and benchmark trees
that does not reference the exception runtime is byte-identical to its image before this
change: 2,355 images. A program that never references the runtime has no block and no
anchor, and `tests/debug/eh_metadata_verify.py` checks that for its no-throw control.

#### Pointer conversions: measured change

This change adds the pointer rules and the reference markers. The "before" column is the
`HEAD` runtime, relinked with the same fixture objects and the same tools, so each row differs
only by the runtime. `eh_inheritance` also lost its pointer case, which the pointer fixture now
covers, so its row includes that fixture change.

| Item | Before | After |
|---|---:|---:|
| Exception header | 51 B | 55 B |
| Pointer RTTI descriptor | 11 B | 11 B |
| Reference marker | none | 9 B per unique marker, in flash |
| `avm_eh_find_handler` frame | 20 B | 20 B |
| `match_list` frame | 10 B | 14 B |
| Object class walk (`match_class_base` before, `match_object_base` after) | 74 B | 64 B |
| Pointer class walk (`match_pointer_base`) | none | 58 B |
| Null pointer walk (`match_null_base`) | none | 58 B |
| Pointer chain (`match_pointer_chain`) | none | 20 B |
| `rtti_kind` | inline | out of line, 11 B per call |
| Max static stack bound, `eh_cleanup` at O0 | 233 B | 238 B |
| Persistent RAM (`.data`), `eh_catch_all` | 8 B | 8 B |
| EH runtime `.text`, the four EH objects | 9,129 B | 12,493 B |
| AVEH5 block, O0 `eh_catch_all` (40 functions) | 2,891 B | 2,891 B |
| Linked image, O0 `eh_catch_all` | 20,224 B | 23,552 B |
| Linked image, O0 `eh_typed` | 25,856 B | 28,928 B |

The matcher's frames grew by at most a few bytes, and the walk that the object path uses is
10 bytes smaller than before, so the object path's peak is about the same. The out-of-line
`rtti_kind` adds its return record and four pushed registers while it runs, which is the
increase in the peaks below. Inlining it made the matcher's frames 40 to 60 bytes larger,
because the compiler keeps its seven vtable addresses in the frame, so it stays out of line.

Stack peaks of the existing fixtures, in bytes. The before values are measured with the HEAD
runtime, and the after values with the current runtime:

| Fixture | Opt | Before total | After total | Change | Before runtime | After runtime | Change |
|---|---|---:|---:|---:|---:|---:|---:|
| `eh_allocation_failure` | O0 | 37 | 37 | +0 | - | - | - |
| `eh_allocation_failure` | O2 | 30 | 30 | +0 | - | - | - |
| `eh_catch_all` | O0 | 138 | 142 | +4 | 111 | 115 | +4 |
| `eh_catch_all` | O2 | 118 | 122 | +4 | 93 | 97 | +4 |
| `eh_cleanup` | O0 | 185 | 189 | +4 | 112 | 116 | +4 |
| `eh_cleanup` | O2 | 141 | 145 | +4 | 114 | 118 | +4 |
| `eh_cleanup_dtor_throw` | O0 | 121 | 125 | +4 | 89 | 93 | +4 |
| `eh_cleanup_dtor_throw` | O2 | 108 | 112 | +4 | 89 | 93 | +4 |
| `eh_cleanup_no_handler` | O0 | 122 | 126 | +4 | 89 | 93 | +4 |
| `eh_cleanup_no_handler` | O2 | 108 | 112 | +4 | 89 | 93 | +4 |
| `eh_dynamic_handler` | O0 | 194 | 198 | +4 | 89 | 93 | +4 |
| `eh_dynamic_handler` | O2 | 162 | 166 | +4 | 89 | 93 | +4 |
| `eh_inheritance` | O0 | 206 | 211 | +5 | 169 | 174 | +5 |
| `eh_inheritance` | O2 | 174 | 179 | +5 | 151 | 156 | +5 |
| `eh_inheritance_corrupt_target` | O0 | 182 | 187 | +5 | 145 | 150 | +5 |
| `eh_inheritance_corrupt_target` | O2 | 166 | 171 | +5 | 145 | 150 | +5 |
| `eh_inheritance_cross_unit` | O0 | 194 | 199 | +5 | 145 | 150 | +5 |
| `eh_inheritance_cross_unit` | O2 | 172 | 177 | +5 | 145 | 150 | +5 |
| `eh_inheritance_high_address` | O0 | 196 | 201 | +5 | 145 | 150 | +5 |
| `eh_inheritance_high_address` | O2 | 168 | 173 | +5 | 145 | 150 | +5 |
| `eh_missing_cfi` | O0 | 110 | 110 | +0 | 80 | 80 | +0 |
| `eh_missing_cfi` | O2 | 102 | 102 | +0 | 80 | 80 | +0 |
| `eh_no_throw` | O0 | - | 19 | - | - | - | - |
| `eh_no_throw` | O2 | - | 19 | - | - | - | - |
| `eh_typed` | O0 | 201 | 195 | -6 | 159 | 153 | -6 |
| `eh_typed` | O2 | 171 | 175 | +4 | 145 | 149 | +4 |
| `eh_typed_high_address` | O0 | 185 | 190 | +5 | 145 | 150 | +5 |
| `eh_typed_high_address` | O2 | 167 | 170 | +3 | 147 | 150 | +3 |
| `eh_unhandled` | O0 | 96 | 96 | +0 | 80 | 80 | +0 |
| `eh_unhandled` | O2 | 96 | 96 | +0 | 80 | 80 | +0 |
| `eh_virtual_corrupt_target` | O0 | 182 | 187 | +5 | 145 | 150 | +5 |
| `eh_virtual_corrupt_target` | O2 | 168 | 173 | +5 | 145 | 150 | +5 |
| `eh_virtual_cross_unit` | O0 | 200 | 205 | +5 | 145 | 150 | +5 |
| `eh_virtual_cross_unit` | O2 | 176 | 181 | +5 | 145 | 150 | +5 |
| `eh_virtual_high_address` | O0 | 198 | 203 | +5 | 145 | 150 | +5 |
| `eh_virtual_high_address` | O2 | 168 | 173 | +5 | 145 | 150 | +5 |
| `eh_virtual_inheritance` | O0 | 208 | 213 | +5 | 157 | 162 | +5 |
| `eh_virtual_inheritance` | O2 | 172 | 177 | +5 | 149 | 154 | +5 |
| `eh_virtual_lattice` | O0 | 178 | 183 | +5 | 145 | 150 | +5 |
| `eh_virtual_lattice` | O2 | 166 | 171 | +5 | 145 | 150 | +5 |
| `eh_virtual_lattice_unhandled` | O0 | 178 | 183 | +5 | 145 | 150 | +5 |
| `eh_virtual_lattice_unhandled` | O2 | 166 | 171 | +5 | 145 | 150 | +5 |

The new fixtures' peaks, in bytes:

| Fixture | Opt | Total peak | Runtime peak |
|---|---|---:|---:|
| `eh_pointer_conversion` | O0 | 204 | 168 |
| `eh_pointer_conversion` | O2 | 178 | 156 |
| `eh_pointer_cross_unit` | O0 | 187 | 144 |
| `eh_pointer_cross_unit` | O2 | 165 | 144 |
| `eh_pointer_high_address` | O0 | 182 | 148 |
| `eh_pointer_high_address` | O2 | 166 | 148 |
| `eh_pointer_corrupt_target` | O0 | 194 | 144 |
| `eh_pointer_corrupt_target` | O2 | 176 | 144 |
| `eh_pointer_depth_unhandled` | O0 | 159 | 106 |
| `eh_pointer_depth_unhandled` | O2 | 145 | 106 |

The guest stack limit of 256 bytes holds for every fixture. The largest static bound is 238
bytes, for `eh_cleanup` at O0, and the largest probe peak is 213 bytes, for
`eh_virtual_inheritance` at O0.

#### Checks and tests

`tests/debug/eh_typed_verify.py` checks each handler that the probe reports. The probe
prints the header at each landing installation, so the check reads the landing state,
the pad, the thrown address, and the recorded selector from the bytes. For each
installation it requires that a handler passes its recorded selector in r5, that the
pad belongs to a site of the packed block, and that the selector names the first
matching entry of the pad's list. A pad that has to choose between clauses must
compare the selector with the type ID of one of its typed clauses in the machine code.
Each cleanup passes selector zero, each handler is begun once, ended once, and freed
once, and the landing SP increases within a throw. The run must include a handler
with a selector above one, and a cleanup, so the nonmatching and combined cases are
exercised. The check runs at O0, O2, and LTO/O2.

`tests/debug/eh_metadata_verify.py` decodes the AVEH5 block independently, checks the
action pools in full, requires every typed address to name an `_ZTI` object in the
ELF, and checks that the descriptors lie in program space. It compares the packed
sites and lists with the records that the compiler wrote into `.avm.eh_sites`, and
the calls with `.avm.eh_calls`. Its mutation set includes action offsets outside the
record, inside a list, and before the pool, reserved flags, a zero selector, a
repeated selector, a catch-all that is not last, and a type address outside program
space.

`tests/runtime/cxxabi/cpp/eh_block_validation.cpp` checks `avm_eh_validate_block` on six valid
blocks, with cleanup-only, combined, typed, and shared action lists, and a two-function
block with its index. It also checks 59 malformed blocks. These cover the index, the
record checks, the action pool, and the catch entries. Each malformed block differs
from its valid neighbor in the one field that its comment names.

`tests/debug/eh_corruption_verify.py` mutates one field of a valid block and runs
the image through the probe. The base mutations run against `eh_corrupt_target`,
and the action mutations change the catch-all list of its protected frame. The index
mutations change the entry count, the block size, the first record's offset, the
start and offset of the protected frame's entry, the order and duplicates of the
entries around it, and the start of an entry that the search reads for the protected
frame without selecting it. Each of these must halt, because the throw reads that
entry or the record it names. The
`--cleanup` mode runs cleanup mutations against `eh_cleanup_corrupt_target`, whose
valid output records each destructor. A mutation that breaks a field the throw
consumes must halt. A halt that comes after destructors have run is accepted, and
such a run prints their digits before the halt report. A run must never print the
catch marker or the unrelated handler's marker. Controls that change records the
throw never reads must still print the valid output.

`tests/debug/eh_cleanup_verify.py` and `tests/debug/eh_landing_pad_verify.py`
check the cleanup chains and landing contracts described above. They read the
calls, the sites, and the pads from the machine code and the packed block, and they
require the probe's events to occur in order.

`tests/debug/eh_rtti_verify.py` checks the flash-resident descriptors of the RTTI
fixtures. It reads the ELF symbols and section flags, and it requires each RTTI
object to be read-only program space with no `_ZTI` object in `.data`. For the
high-address fixture, the probe's `--snapshot-bytes` option prints the 55 header bytes
that the shim captured at `__avm_eh_throw`.

`tests/debug/eh_stack_report.py` reports the stack peaks above for every exception
fixture.

`tests/debug/eh_index_complexity_verify.py` builds synthetic AVEH5 blocks of 1, 4, 16,
64, and 256 functions. It replays the search of `find_function` over the index bytes,
and it counts the entries that each search reads. Every lookup must find the covering
function, or no function in a gap, before the first function, or after the last. Every
search must read no more than `ceil(log2(N + 1))` entries. The runtime's own lookups
are checked by `tests/runtime/cxxabi/cpp/eh_index_lookup.cpp`, which throws through 48 functions, each
caught in its own caller. The index holds about a hundred functions, so the lookups
reach its first, middle, and last entries, and every caught value must match.

`tests/debug/eh_unwind_fastpath_verify.py` reads each throw's events from the probe. It
checks that `avm_eh_prepare_next` runs exactly when the throw has a cleanup landing, so
direct and multi-frame catches skip it. It checks that each cleanup landing is followed
by one `_Unwind_Resume`, that no cleanup pad runs twice in one throw, and that the
handler's selector is in its packed action list. A throw with no handler must install
nothing and enter no phase two, so no destructor runs before the failed search ends.

`llvm/test/CodeGen/AVM/eh-typed.ll` checks the lowered action lists, their selectors,
and their relocations. It also checks that the landing pad compares `r5` with the
type ID that `llvm.eh.typeid.for` produces. `eh-unsupported.ll` checks that an
exception filter still fails the compile. `clang/test/CodeGenCXX/avm-eh-pointer-catch.cpp`
checks the pointer catch and the copy path.

The runtime fixtures are `tests/runtime/cxxabi/cpp/eh_typed.cpp`, which covers the exact cases, with
its cross-translation-unit support in `tests/support/cpp/eh_typed_unit.cpp`, and
`tests/runtime/cxxabi/cpp/eh_typed_high_address.cpp`. Each runs at O0 and O2, and `eh_typed` also runs
under full LTO.

The base-matching fixtures are `tests/runtime/cxxabi/cpp/eh_inheritance.cpp`, which covers the direct,
chained, eight-level, nested, by-reference, by-value, private, protected, ambiguous,
clause-order, cleanup, virtual, and pointer cases, with the cross-translation-unit
support in `tests/support/cpp/eh_inheritance_unit.cpp`. `eh_inheritance_high_address.cpp`
places its descriptors above 0xFFFF, and `eh_inheritance_cross_unit.cpp` runs under
full LTO too. `eh_inheritance_virtual_unhandled.cpp` and
`eh_inheritance_depth_unhandled.cpp` check the two terminating limits, and
`eh_inheritance_corrupt_target.cpp` is the image that `tests/debug/eh_inheritance_corrupt_verify.py`
patches. `tests/debug/eh_inheritance_verify.py` checks each handler's selector,
adjustment, and returned pointers against the emulator and the packed RTTI.

The pointer fixtures are `tests/runtime/cxxabi/cpp/eh_pointer_conversion.cpp`, which covers the base,
qualification, void, noexcept, nullptr, exact and converted reference, clause-order, cleanup,
and exact-regression cases. `tests/runtime/cxxabi/cpp/eh_pointer_high_address.cpp` places a program pointer, a
function, and their descriptors above 0xFFFF. `tests/runtime/cxxabi/cpp/eh_pointer_cross_unit.cpp` catches a
derived pointer that `tests/support/cpp/eh_pointer_conversion_unit.cpp` throws, with the shared
types in `tests/support/cpp/eh_pointer_conversion.h`. Each runs at O0 and O2, and the
cross-unit and main fixtures also run under full LTO. `tests/runtime/cxxabi/cpp/eh_pointer_depth_unhandled.cpp`
is a nine-level chain that must halt. `tests/runtime/cxxabi/cpp/eh_pointer_corrupt_target.cpp` is the image
that `tests/debug/eh_pointer_corrupt_verify.py` patches. Its four paths throw a virtual-base
pointer, a mutable base reference, a noexcept function pointer, and a nested pointer. The
unchanged image reports success on every path, and each of the sixteen patches must halt.

`tests/debug/eh_pointer_conversion_verify.py` checks each pointer handler that the probe
reports, against a model of the conversions that reads the packed RTTI and the thrown
pointer's target. For each handler it checks the selected clause, the clauses before it, the
conversion mode, the adjustment, the returned pointer, and the converted bytes. A virtual base
is located through the vptr of the pointee, which the probe prints with `--target-bytes`.
`tests/debug/eh_rtti_verify.py` decodes the pointer descriptors, the function and fundamental
descriptors, and the markers, and checks their flag words, pointees, and reserved bytes. The
target `avm_eh_pointer_conversion_run` runs all of these, and `avm_eh_catch_all_run` includes it.

#### Limitations

The exception runtime implements exact, public base, virtual or nonvirtual, pointer
conversion, reference marker, null pointer, catch-all handlers, and cleanups. These are not
implemented:

- pointer-to-member conversions, which include the containing-class and member-pointer
  qualification conversions, and `std::nullptr_t` to a pointer-to-member type. A pointer to
  a member matches only its exact type;
- a base conversion of a class pointer into 24-bit program memory. Such a pointer matches no
  base catch;
- a pointer chain deeper than eight levels, which fails the throw. A pointer whose pointee
  object is in 16-bit RAM but whose vptr was overwritten with another RAM address is walked
  as written, because the runtime cannot know the pointee's size;
- any other conversion from a thrown type to a clause's type. A base that the walk cannot decide
  within its limits fails the throw. Shared virtual bases are walked once per path, so a hierarchy
  with many paths can exceed the 512-edge budget: three classes at each of six levels,
  each deriving virtually from all three below, fail the throw
  (`tests/runtime/cxxabi/cpp/eh_virtual_lattice_unhandled.cpp`), while five levels match
  (`tests/runtime/cxxabi/cpp/eh_virtual_lattice.cpp`);
- exception filters, which the backend rejects with a diagnostic;
- nested exceptions: only one exception may be active, so a throw while one is active,
  including from a destructor, terminates;
- overlapping catches of one exception: a rethrow that a handler inside the still-active
  abandoned catch would catch terminates when that catch begins
  (`tests/runtime/cxxabi/cpp/eh_rethrow_nested_handler.cpp`), because the runtime keeps no count of
  simultaneous catches;
- `std::set_terminate` and `std::get_terminate`; `std::terminate` calls `abort()`;
- `typeid` and `dynamic_cast`, which need RTTI and the virtual-base offsets.

Selectors above 65535 are rejected by the compiler, so an action list holds 16-bit
selectors only. The 24-bit descriptor addresses are not truncated.

A class-typed throw links under `-flto=full`. Earlier, the bitcode reader rejected
the module, because the compiler declared `__cxa_throw` with an AS0 destructor
parameter and called it with a program-space destructor. The declaration now names
program space, so the call's operand types match. `tests/runtime/cxxabi/cpp/eh_cleanup_object.cpp`
runs at O0, O2, and O2 with full LTO, and `tests/debug/eh_rtti_verify.py` checks its
descriptor in the linked image.

A frame without CFI in `.debug_frame` terminates the program deterministically,
which `tests/runtime/cxxabi/cpp/eh_missing_cfi.cpp` checks. The metadata that the throw trusts is
checked by the packer and by `avm_eh_validate_block`. A corruption that keeps every
checked field valid, such as a different outgoing byte count within range, is not
detected at run time. The host-side verifier detects it against the ELF.

The default configuration still specifies `-fno-exceptions`.

---

## 70. Tail locator

The final eight bytes are:

| Tail offset | Size | Field | Description |
|---:|---:|---|---|
| `+0x00` | 4 | `magic` | `41 56 54 01` |
| `+0x04` | 2 | `imagePageCount` | File size in 256-byte pages |
| `+0x06` | 2 | `reserved` | Must be zero |

Required:

```text
imagePageCount = fileSize / 256
1 <= imagePageCount <= 0xFFFF
fileSize <= 0xFFFF00
```

The stored value is an unsigned 16-bit little-endian integer. A packer MUST
diagnose an image that would require `imagePageCount = 0x10000` or greater; it
MUST NOT wrap, truncate, or encode zero.

## 71. Startup state

A loader or runtime validates at least:

```text
header magic
supported runtimeVersion
0 <= dataSize <= 1024
valid entry point
```

It establishes:

```text
SP = 0x0A00
CC = 0
PC = entryPoint
```

Static initialization is:

1. Copy all `dataSize` initializer bytes from
   program address `0x000100` to data address `0x0100`.
2. Clear the complete framebuffer at data addresses `0x0500-0x08FF` to zero.
3. Update the configured physical display from the cleared framebuffer before
   beginning guest execution.

A program calls `load` with its RAM buffer to restore a persistent record.
All static bytes have explicit initializers and the loader copies them
before clearing the framebuffer.

General-purpose registers are unspecified at raw image entry unless a higher-level runtime ABI states otherwise.

## 71.1. Persistent save storage

The persistence services operate on caller-supplied RAM buffers as described
in Section 49.26. The application owns the saved payload layout and version.

The packager includes a 4,096-byte erased `fxsave.bin` and the associated
`flashsave` metadata in an `.arduboy` file when final executable AVM code
contains a `save`, `load`, or `save_exists` instruction. With raw output,
`--development` appends an erased save sector after the image tail.

---

# Part XII — Validation, Undefined Behavior, and Versioning

## 72. Validation requirements

A validating tool or VM should detect:

- Reserved or malformed instruction encodings.
- Invalid secondary-page values.
- Malformed `PSPEC` or `RRSPEC32`.
- Prohibited postincrement-load aliases.
- Stack overflow or underflow.
- Invalid or misaligned control-flow targets.
- Instruction or object placement beyond the 24-bit program-space limit.
- Program access outside the image.
- Unsupported system-service identifiers.
- Invalid image header, tail, sizes, CRC, or padding.
- A flat image larger than `0xFFFF00` bytes or an overflowing 16-bit `imagePageCount`.
- Invalid persistent save-object size, format, or integrity when a save object is present.
- Relocation overflow.
- Unsupported TLS or common symbols.

## 73. Unchecked execution

Unchecked execution may treat the following as unrestricted undefined behavior:

- Illegal or reserved instruction.
- Malformed operand byte.
- Prohibited operand alias.
- Jump into the middle of an instruction.
- Stack overflow or underflow.
- Unsupported data-space access.
- Invalid program-space access.
- Instruction or object placement beyond the 24-bit program-space limit.
- Corruption of runtime-reserved data.

Distribution tooling SHOULD validate bytecode before packaging.

## 74. Versioning

The linked image carries:

```text
header magic[3]  file-layout revision
tail magic[3]    tail-locator revision
runtimeVersion   complete execution-contract revision
```

The fixed-register FF ISA uses:

```text
runtimeVersion = 7
EF_AVM_ABI_V4 = 4
```

Version 3 adds the header `trapEntry` field and the fatal-trap contract in
Section 69.1. Version 4 adds the header `crashInfo` field and the crash metadata
in Section 69.2, which the packer includes by default. Version 5 adds compact
absolute SRAM encodings without changing the calling convention, ELF ABI flag
`EF_AVM_ABI_V2`, image magic, header size, or tail format. Version 6 adds the RAM-buffer
arguments to the persistence services and keeps the flash record format.
Version 7 reassigns 24 primary opcodes and requires ELF ABI 4. Rebuild
assembly, bitcode and objects together. Earlier images must be rejected
before dispatch because the same byte can perform a different operation.

`runtimeVersion` covers:

- Architectural state.
- Complete instruction encoding and semantics.
- Pointer representation.
- Calling convention and frame contract.
- System ABI.
- Startup contract.
- Program-visible save behavior.

ELF ABI 3 covers tagged virtual member slots, indirect C++ record arguments,
packed atomics and alignment relocations. Rebuild guest objects, archives
and LTO inputs together. The linker requires ABI 3 objects. Clang records
the same version in the `avm.abi` LLVM module flag. AVM bitcode with the
Clang `wchar_size` flag but no ABI flag is treated as legacy ABI 2.
The image packer and debugger also accept already linked ABI 2 executables
because the instruction set, interpreter services, runtime version and
image layout are unchanged. The interpreter rejects runtimeVersion 1 images.

---

# Part XIII — Consolidated Interface Summary

```text
Registers:
    r0-r7, 16 bits each
    q0-q3 alias aligned register pairs

Special state:
    PC  24 bits
    SP  16 bits
    CC  C/Z/S condition bits

Address spaces:
    AS0 data, 16-bit pointers
    AS1 program, 24-bit pointers, read-only
    AS1 register containers are 32 bits; only bits 23:0 are the pointer value

Calling convention:
    r4-r7 are four 16-bit argument units
    two-unit arguments align to even units
    allocation closes after the first stack argument
    narrow register arguments are canonical 16-bit values
    aggregates 1-4 bytes are direct
    larger aggregates are indirect
    r0-r3 are callee-saved
    three-byte return addresses

Frame:
    locals and spills at low positive frame offsets
    saved r0-r3 above fixed storage
    optional r3 frame pointer
    outgoing arguments allocated at call sites
    dynamic alloca -> generic expansion using 16-bit SP, GETSP/SUB/SETSP

LLVM:
    avm-unknown-arduboyfx
    ISA CPU avm1
    default tune CPU avm-interpreter-32u4-v1
    data layout uses P1-G0-A0
    source-level _Float16 unsupported
    ELF32 little-endian
    PTR16 uses upper-register-first allocation
    PROGPTR is logical p1:24 backed by GPR32 with an unspecified padding byte
    every instruction and SYS program-pointer consumer ignores PROGPTR bits 31:24
    ordinary program-pointer arguments and returns are normalized
    division, remainder, and binary32 arithmetic use direct instructions with stable helper fallbacks
    atomics lower to ordinary operations in the single-thread VM model
    memcpy_P lowers through generic AS0<-AS1 llvm.memcpy and SYS_MEMCPY_P
    memset lowers through llvm.avm.memset or generic llvm.memset and SYS_MEMSET
    memmove lowers through llvm.avm.memmove or generic llvm.memmove and SYS_MEMMOVE
    comparison and string builtins use typed AVM intrinsics and SYS 0x13-0x1C
    display uses llvm.avm.display and SYS 0x1D with fixed framebuffer effects
    explicit sprite drawing uses typed llvm.avm.draw.sprite.* intrinsics and SYS 0x1E-0x21
    explicit sprite services use r4=x, r5=y, q1=sprite, r6=frame and ignore q1 padding
    selected-sprite drawing uses llvm.avm.set.sprite / llvm.avm.draw.* and SYS 0x22-0x26
    set_sprite uses q2=sprite; cached draws use r4=x, r5=y, r6=frame
    overwrite ignores final-page padding; other sprite modes require canonical padding
    filled rectangles use typed llvm.avm.draw.filled.rect.* intrinsics and SYS 0x27-0x28
    filled rectangles use r4=x, r5=y, low8(r6)=width, low8(r7)=height

Assembly:
    GNU-style syntax
    lowercase canonical printer
    exact and relaxable control-transfer spellings
    target register and immediate constraints defined

ELF:
    EM_AVM = 0x4156
    EF_AVM_ABI_V4 = 4
    SHT_RELA only
    R_AVM_PCREL8 and R_AVM_PCREL16
    24-bit absolute relocation and iterative relaxation
    explicit program/data section flags

Startup:
    framebuffer 0x0500-0x08FF is cleared and transferred to the display

Image:
    256-byte header
    dataSize field
    .data initializer at 0x000100
    mandatory 8-byte tail
    unsigned 16-bit imagePageCount
    maximum file size 0xFFFF00 bytes
    highest representable payload byte 0xFFFEF7
    file offsets equal logical program addresses
```

### RAM debug formatting compiler interface

`__builtin_avm_debug_printf` / `__avm_debug_printf` accept a RAM format and
true variadic arguments. `__builtin_avm_debug_printfv` / `__avm_debug_printfv`
accept a RAM format and explicit `va_list`. All lower to
`llvm.avm.debug.printfv(ptr, ptr) -> i16`, selected through
`AVMSystemCalls.inc` into `SYS_DEBUG_PRINTFV_PSEUDO` and finally `SYS 0x3D`.
The descriptor places format in `r6`, arguments in `r2`, and result in `r4`.
Inputs are preserved; no ordinary call register mask applies. Packed slots
retain byte alignment: promoted int/data pointer two bytes, long/float four
bytes, and program pointer three bytes. The intrinsic retains conservative
memory effects and observable side effects. The pseudo and memory operands
model reads and indirect `%n` writes; neither debug formatter may be removed,
speculated, or reordered across output or potentially aliasing memory accesses.
Formatting has variable cost and no fabricated fixed cycle cost.

The public `avm_debug_printf` and `avm_debug_printfv` interfaces complement
the existing `_P` APIs; C++ overloads select by format pointer address space.

## C99 formatted input representations

The guest runtime provides `scanf`, `fscanf`, `sscanf`, and their `va_list`
variants through one streaming scanner. It uses one pending input byte and
constant numeric state, without a token buffer, heap allocation, or persistent
scanner storage. String input uses a RAM cursor; stream input uses `fgetc` and
`ungetc`. Only the stdin wrappers name `stdin`.

For `%[`, an internal ascending `a-z` expands to the inclusive byte range.
Leading and trailing hyphens are literal; reversed ranges are literal.
The `%p` input representation is hexadecimal, with an optional `0x`/`0X`
prefix and optional sign, recovering a 16-bit data pointer. This accepts the
runtime output formatter's pointer representation, including zero.
The `l` character conversions map each byte directly to the current unsigned
8-bit `wchar_t` in the stateless C locale.

Integer overflow uses defined unsigned arithmetic and saturates the magnitude
to the destination limit before applying its sign. Out-of-range destination
values have undefined behavior in C99. Floating input shares the binary32
numeric kernels with `strtof`; observable range errors set `errno` to `ERANGE`.
An application that does not reference `errno` does not retain its storage
solely through the string scanner.
