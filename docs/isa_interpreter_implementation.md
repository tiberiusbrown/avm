# AVM ISA Opcode Map and AVR Interpreter Implementation Guide

**Status:** ISA architecture and opcode-map specification with AVR implementation design notes
**Target host:** ATmega32U4 Arduboy FX interpreter
**Priority:** Performance of generated code
**Reference timing basis:** Sequential SPI byte fetch using the 17-cycle reverse-order and 18-cycle standard dispatch schedules described in Section 5; slower handlers extend the cadence when their native work exceeds the available slack.

The F8 shared decoder is described in Section 17. Older physical-layout and
reference-size examples below retain the former dense F8 table as design
history.

Proposed, unimplemented ISA and interpreter optimizations, including the free
primary encodings, are recorded in [performance-ideas.md](performance-ideas.md).

---

## 1. Scope

This document defines the AVM opcode map and instruction semantics, then develops an efficient interpreter organization for the ATmega32U4. The ISA encodings and architectural behavior are authoritative. The AVR register allocation, table organization, assembly sequences, cycle counts, physical layout, and code-size figures describe a reference implementation and explain the design choices that make the ISA efficient to interpret; they are not mandatory implementation details or ISA-level performance guarantees.

The reference interpreter is organized around the following design choices:

1. A one-byte opcode directly selects native AVR operands.
2. A hot two-byte instruction uses the entire second byte as an executable-table index.
3. Every directly executing slot under a secondary-table prefix has the same **natural AVR word count**, including its final `RJMP` to a page-local dispatch tail. A forwarding page instead uses equal-width operand-specialized entries that jump to shared implementation bodies.
4. Instructions are not padded into a larger page merely to share a primary prefix.
5. The decoder computes `tableBase + secondary * slotWords` and performs one `IJMP` directly into the final operand-specialized slot. The `FA` page uses immediate body jumps or register-count forwarding entries to reach shared destination-specific shift bodies; the `FE` multiplication page uses equal-width forwarding entries. The `FB-FD` conditional-move prefixes share one 64-entry operand table after a prefix-specific condition gate.
6. A truncated table numbers valid entries contiguously from zero, checks one upper bound, and omits the unused tail.
7. Internal holes that cannot be moved to the tail remain same-width trap slots.
8. Hot dense instructions do not perform run-time architectural-register decoding; the dedicated `EC` divider, the `ED-EE` displaced-memory family, explicitly cold `F0` forms, and the table-free `F9` page may do so. FF has fixed operands and direct sign handlers.
9. Additional encoded bytes normally contain actual immediates, displacements, or addresses.
10. The reference interpreter uses a fixed four-word, eight-byte primary dispatch stride. A primary slot either executes a complete short handler ending in `RJMP` to a shared cadence tail, or performs up to three words of setup and uses its fourth word to forward to an out-of-line continuation.
11. For the size comparisons in this guide, the accounting region begins at the primary table. The primary table is aligned to 256 AVR words (512 bytes); no alignment padding before it is included in the accounted size. The reference layout emits the following code in one text section without interior power-of-two alignment gaps.

Unless otherwise noted, the cycle figures for the reference interpreter are measured from entry to one primary handler through entry to the next primary handler.
Where an exact value is listed, it reflects the current interpreter benchmark; approximate values are retained only for designs not yet represented by a measured implementation.


---

## 2. Register architecture

### 2.1. Sixteen-bit registers

```text
r0 r1 r2 r3 r4 r5 r6 r7
```

Native mapping:

```text
r0 -> AVR r8:r9
r1 -> AVR r10:r11
r2 -> AVR r12:r13
r3 -> AVR r14:r15
r4 -> AVR r16:r17
r5 -> AVR r18:r19
r6 -> AVR r20:r21
r7 -> AVR r22:r23
```

Registers `r4-r7` are called the **upper registers**. They are ordinary
architectural registers, but many short instruction encodings are restricted
to this subset. All eight registers remain semantically interchangeable.

### 2.2. Aligned pair registers

```text
q0 = r0:r1
q1 = r2:r3
q2 = r4:r5
q3 = r6:r7
```

The first register contains bits `15:0`; the second contains bits `31:16`.

A 24-bit program pointer uses the low register for bits `15:0` and the low
byte of the high register for bits `23:16`. The remaining byte is nonsemantic
container padding. Every instruction and SYS service ignores it.

### 2.3. Native AVR register allocation

The following names in this subsection are **native AVR registers**, not AVM architectural registers:

```text
AVR r0:r1    multiply result and unrestricted scratch
AVR r2       permanent zero
AVR r3       permanent one
AVR r4:r6    24-bit VM program counter, little-endian
AVR r7       permanent four; primary-table stride in AVR words
AVR r8:r23   AVM architectural registers r0-r7
AVR r24:r27  general interpreter scratch
AVR r28:r29  AVM stack pointer, native Y
AVR r30:r31  general scratch and dispatch target, native Z
GPIOR0       architectural VM_FLAGS
```

Native `X` is `r26:r27`, native `Y` is `r28:r29`, and native `Z` is `r30:r31`.

Initialization is performed once:

```asm
clr   r2
mov   r3, r2
inc   r3
mov   r7, r3
lsl   r7
lsl   r7
```

This initialization is outside the code-size accounting region unless explicitly placed after `primary_table`.

The allocation is valid subject to these rules:

1. `r2`, `r3`, and `r7` are immutable after startup.
2. Native `r0:r1` are unrestricted scratch; this assembly-only interpreter has no permanent zero-register requirement for `r1`.
3. Every ordinary one-byte PC advance uses:

   ```asm
   add   r4, r3
   adc   r5, r2
   adc   r6, r2
   ```

4. A known four-byte advance, particularly a far-call return address, uses:

   ```asm
   add   r4, r7
   adc   r5, r2
   adc   r6, r2
   ```

5. `MUL16` preserves its original destination in native `Z`, because native `r4:r5` hold the PC.
6. Interrupt handlers must preserve any interpreter registers they clobber and must preserve `GPIOR0`. All ISRs must save exactly the native state they use.
7. Normal interpreter execution, SYS services and fatal-trap entry run with interrupts enabled. Foreground atomic sections use `CLI` followed by `SEI`; they do not save native `SREG` merely to restore its interrupt-enable bit. Startup and ISR bodies have separate interrupt-state requirements. Save native flags when they carry a live arithmetic or T-bit value, and restore interrupted `SREG` in ISRs. Architectural flags remain in `GPIOR0` independently of these foreground critical sections.

The permanent-one register materially shortens `INC16`, `DEC16`, and `BOOL`. The permanent-four register is essential to dispatch and is also useful for known four-byte PC advances. It does not justify a separate width-four page decoder, because duplicating the decoder tail would cost more code than the saved multiplier load.

---

## 3. Condition state

The architectural condition byte contains:

```text
C  unsigned less
Z  equal / zero
S  signed less
```

Only these instructions replace it:

```text
CMP
CMPI.S8
CMP32
TST16
TST8
```

All other instructions preserve architectural condition state even though they may freely modify native `SREG`.

`VM_FLAGS` is stored permanently in `GPIOR0`. This register is in the low I/O range, so it supports all of:

```asm
in    scratch, GPIOR0
out   GPIOR0, scratch
sbic  GPIOR0, bit
sbis  GPIOR0, bit
```

### 3.1. Flag writers

A writer captures native `SREG` and commits it through a nearby shared landing pad:

```asm
cp    lhsL, rhsL
cpc   lhsH, rhsH
in    flag_tmp, SREG
rjmp  flags_commit_18_delay_1
```

The landing pad performs the additional `OUT GPIOR0,flag_tmp` and uses the selected cadence delay. This keeps the one-byte `CMP` inside its four-word primary slot and keeps every fixed-width secondary slot unchanged.

Compared with storing flags in a GPR, writers gain one native cycle for the `OUT`. One-byte and ordinary 16-bit flag writers fit within an 18-cycle final cadence. Cold `CMP32` commits `GPIOR0` inline after its runtime-decoded comparison and has an approximately 81-cycle complete instruction latency.

### 3.2. Flag consumers

Fixed-bit consumers use `SBIC` and `SBIS` directly:

```asm
; Branch or materialize when the saved bit is set
sbic  GPIOR0, flag_bit
rjmp  condition_true

; Branch or materialize when the saved bit is clear
sbis  GPIOR0, flag_bit
rjmp  condition_true
```

`CSET` reads the saved flags once and uses `BST`/`BLD` to materialize the selected bit. Its `SBRC`/`BST` and `SBRC`/`EOR` pairs take two cycles for either bit value, keeping all conditions and outcomes equal-time (Section 17).

`CMOV` uses one `IN ctest,GPIOR0` in its shared gate because the selected bit is prefix-dependent and secondary bit 6 dynamically requests inversion. Direct `SBIC`/`SBIS` variants would require duplicated prefix-specific gates or extra operand preservation and do not reduce the total code.

### 3.3. Interrupt and service rules

Assembly services may use all of `r24-r27` without preserving architectural flags. They must not modify `GPIOR0`. Interrupt handlers must save and restore `GPIOR0` if they use it.

`GPIOR0` is the architectural flag store for the entire interpreter.

---

## 4. Data-width and multiplication strategy

Sixteen-bit scalar operations are the primary arithmetic and data-movement forms. The ISA provides a limited pair-register subset for cases where native 32-bit operations materially reduce instruction count:

```text
ADD32
SUB32
CMP32
LSR32.1
ASR32.1
LD32
ST32
```

Other 32-bit operations use these forms:

```text
32-bit copy       MOV32; upper-pair copies expand to 2x one-byte MOV
32-bit AND        2x AND16
32-bit OR         2x OR16
32-bit XOR        2x XOR16
32-bit left shift ADD32 qD,qD
```

The multiplication forms are:

```text
MULU8.W   unsigned 8 x unsigned 8 -> unsigned 16
MULS8.W   signed 8 x signed 8 -> signed 16
MULSU8.W  signed 8 x unsigned 8 -> signed 16
MUL8      low 8 x low 8 -> low 8, zero-extended
MUL16     low 16 x low 16 -> low 16
```

The four 8-bit multiplication forms require upper registers, which map to AVR `r16-r23` and permit direct use of `MUL`, `MULS`, and `MULSU`. `MUL16` accepts all eight registers and returns the product modulo `2^16`; signed and unsigned multiplication have identical low sixteen bits, so no signedness variants are needed. Widening 16-bit multiplication and wider products use external helpers or synthesized instruction sequences.

The 16-bit division and remainder forms are:

```text
UDIV16   unsigned quotient
UREM16   unsigned remainder
SDIV16   signed quotient, truncated toward zero
SREM16   signed remainder with the dividend's sign
```

All four accept every architectural register and preserve the source operand when distinct from the destination. Primary opcode `EC` uses two table-free, two-way-unrolled restoring cores: a dedicated eight-bit-magnitude core and a general sixteen-bit core. The interpreter recognizes eight-bit magnitudes and executes the shorter core. Wider division uses external helpers.

---

## 5. Timing model

The dispatch cadence is determined by handler work, not by the low-register PC alone.

### 5.1. SPI byte-transfer and handoff rules

The external flash SPI transfer requires sixteen native cycles after an `OUT SPDR,...` before the received byte is complete. With the initiating `OUT` designated cycle 0, the completed byte is available for an `IN SPDR` on cycle 17.

#### Primary-slot entry cycle

For cadence accounting, the first native instruction in the selected primary-table slot begins on **cycle 9 after the dispatch's most recent `OUT SPDR,...`**. Both dispatch forms deliberately move one additional PC-update instruction before that `OUT`:

```asm
; Standard dispatch: OUT is cycle 0; selected primary slot starts at cycle 9.
; ADD executes before IN. IN and OUT preserve carry into the two ADCs.
add   VM_PCL, ONE
in    primary, SPDR
out   SPDR, ZERO
adc   VM_PCM, ZERO
adc   VM_PCH, ZERO
mul   primary, FOUR
movw  r30, r0
subi  r31, hi8(-(pm(primary_table)))
ijmp

; Reverse dispatch: OUT is cycle 0; selected primary slot also starts at 9.
; The complete 24-bit PC increment occurs before the protected handoff.
add   VM_PCL, ONE
adc   VM_PCM, ZERO
adc   VM_PCH, ZERO
cli
out   SPDR, ZERO
in    primary, SPDR
sei
mul   primary, FOUR
movw  r30, r0
subi  r31, hi8(-(pm(primary_table)))
ijmp
```

Using the dispatch `OUT` as cycle 0, both paths execute `MUL` on cycles 3-4, `IJMP` on cycles 7-8, and the selected slot on cycle 9. `IN`, `OUT`, `CLI`, and `SEI` preserve the arithmetic flags, including carry; interrupt handlers must restore the interrupted `SREG`, so the carry chains remain valid. `CLI` and `SEI` intentionally change only the interrupt-enable state around the reverse handoff.

At primary-slot entry, `VM_PC` names the executing primary opcode, not the following byte. A one-byte instruction advances to its successor in its final dispatch. A multi-byte instruction explicitly consumes each additional encoded byte. Consequently, every call must push the address immediately after the complete instruction; in particular, one-byte `CALLP` must push `VM_PC + 1`.

A primary slot that constructs its own cycle-17 reverse handoff has cycles 9 through 15 for slot and continuation work, followed by `CLI` on cycle 16 and `OUT` on cycle 17. A slot containing only `RJMP handler` reaches the handler on cycle 11, leaving five one-cycle work positions before `CLI`.

The standard dispatch moves only the low-byte `ADD` ahead of `IN`; moving either `ADC` there would require the completed opcode read to be delayed or would make the standard and reverse post-`OUT` paths asymmetric. The reverse dispatch moves all three PC-update instructions ahead of `OUT`, which is the minimum post-`OUT` schedule that keeps both dispatches aligned at cycle 9.

There are exactly two legal byte-to-byte handoff schedules:

#### Exact 17-cycle reverse handoff

Use the reverse-order handoff whenever the next `OUT` can be placed **exactly** seventeen cycles after the preceding `OUT`:

```asm
; preceding OUT occurred at cycle 0
; exactly fifteen cycles of work or delay occur here
cli                     ; cycle 16
out   SPDR, ZERO        ; cycle 17: start the next transfer
in    byte, SPDR        ; cycle 18: read the completed previous transfer
sei                     ; cycle 19
```

The `OUT` must land exactly on cycle 17. The received byte from the preceding transfer is already complete at that point, so the interpreter may start the next transfer before reading it. `CLI` and `SEI` protect the critical `OUT`/`IN` pair from interruption; an ISR between them could disturb `SPDR` or extend the interval in which the previous received byte remains unread.

This is the preferred schedule whenever the surrounding instruction work and padding can hit the exact cycle-17 boundary. It produces a 17-cycle `OUT`-to-`OUT` cadence.

#### Standard 18-cycle-or-later handoff

If the interpreter cannot place the next `OUT` exactly on cycle 17, it must read the completed byte first and then start the next transfer:

```asm
; preceding OUT occurred at cycle 0
; sixteen or more cycles of work or delay occur here
in    byte, SPDR        ; cycle 17 or later
out   SPDR, ZERO        ; cycle 18 or later
```

This produces an 18-cycle minimum `OUT`-to-`OUT` cadence. It is not selected according to whether the next transmitted byte is meaningful; it is selected because the handler missed, or cannot use, the exact cycle-17 reverse-handoff boundary.

The reverse form must not be used late. Once cycle 17 cannot be met exactly, use `IN; OUT` so the completed receive byte is consumed before a later transfer is launched.

For every primary tail, operand-fetch continuation, secondary-page decoder, and table handler:

1. Count from the preceding `OUT SPDR,...`.
2. Prefer `CLI; OUT; IN; SEI` if the new `OUT` can occur exactly on cycle 17.
3. Otherwise use `IN; OUT`, with the `OUT` on cycle 18 or later.
4. Add padding only to reach one of those legal boundaries; do not insert an arbitrary one-cycle delay that turns an attainable 17-cycle handoff into an 18-cycle handoff.
5. When an instruction ends the sequential flash stream, such as a taken control transfer, only the final operand `IN` must occur no earlier than cycle 17; no following sequential `OUT` is required before the stream-seek routine begins.

### 5.2. Exact primary cadence tails

The standard dispatch has an 18-cycle `OUT`-to-`OUT` cadence. Its dispatch body takes eleven cycles, leaving seven cycles for the instruction body, its final `RJMP`, and any selected delay:

```asm
cluster_a_tail_18_delay_1:
cluster_tail_18_delay_1:        ; alias: the primary one-cycle landing is in Cluster A
    nop
cluster_a_tail_18:
    add   r4, r3
    in    primary, SPDR
    out   SPDR, r2
    adc   r5, r2
    adc   r6, r2
    mul   primary, r7
    movw  r30, r0
    subi  r31, hi8(-(pm(primary_table)))
    ijmp
```

The reverse-order dispatch has a 17-cycle `OUT`-to-`OUT` cadence. Its body takes thirteen cycles, leaving four cycles for the instruction body, final `RJMP`, and selected delay:

```asm
cluster_tail_17_delay_1:
    nop
cluster_tail_17:
    add   r4, r3
    adc   r5, r2
    adc   r6, r2
    cli
    out   SPDR, r2
    in    primary, SPDR
    sei
    mul   primary, r7
    movw  r30, r0
    subi  r31, hi8(-(pm(primary_table)))
    ijmp
```

Therefore:

```text
handler including final RJMP <= 4 cycles  -> pad to the 17-cycle tail
handler including final RJMP  = 5..7      -> pad to the 18-cycle tail
handler including final RJMP  > 7         -> use the standard tail and run slower
```

Examples:

```asm
; 3 native cycles: 1-cycle MOVW + 2-cycle RJMP
movw  r16, r18
rjmp  cluster_tail_17_delay_1

; 4 native cycles: ADD + ADC + RJMP
add   r16, r18
adc   r17, r19
rjmp  cluster_tail_17
```

The encoded-byte planning targets remain:

| Encoded bytes | Normal target | Complicated target |
|---:|---:|---:|
| 1 | 17 cycles | 18 cycles; checked `PUSH16` takes 19 |
| 2 | 34 cycles | 36 cycles |
| 3 | 51 cycles | 54 cycles |
| 4 | 68 cycles | 72 cycles |

Those are targets, not automatic multiples. Operand-fetch continuations, taken control transfers, program-space reads, and handlers with more than seven native cycles may exceed them.

Taken control flow and program-space loads restart the external-flash stream and remain much slower:

| Class | Reference cycles |
|---|---:|
| Not-taken conditional branch | 34 |
| Taken conditional branch | 118 |
| Relative jump/call | 118 / 127 |
| Near relative jump/call | 135 / 136 |
| Far jump/call | 149 / 149 |
| Indirect jump/call | 110 / 119 |
| Return | 110 |
| Program-space load | 279–346 |


### 5.3. Cycle-9 reference dispatch schedule and family latencies

In the reference schedule, both standard and reverse dispatch begin executing the selected primary slot on cycle 9 after the dispatch `OUT`. The standard form moves `ADD VM_PCL,ONE` before `IN`; the reverse form completes the full 24-bit PC increment before `CLI`. The four handoff instructions preserve carry; this schedule assumes interrupt handlers restore the interrupted `SREG`.

The reference continuations and secondary decoders are scheduled from this cycle-9 entry point:

- direct `00-BF` handlers use the 17- and 18-cycle cadences from Section 5.2, except checked `PUSH16`, which takes 19 cycles;
- upper-register immediate slots preload the apply address and execute one padding word before forwarding;
- two-byte primary continuations place their operand handoff on the earliest legal cycle-17 reverse or cycle-18 standard boundary;
- the generic bounded decoder uses the standard `IN; OUT` handoff, while the shared width-two decoder uses the exact cycle-17 reverse handoff;
- `EC` and `F9` perform useful pointer-high initialization before their reverse handoffs;
- `FB-FD` use the standard `IN; OUT` handoff without an unnecessary native-`SREG` wrapper;
- taken control flow and indirect control enter the common seek/restart path as soon as their target and required return address are complete.

The resulting fixed-width secondary latencies for the shown organization, measured from prefix-slot entry through next-primary-slot entry, are:

| Family | Cycles |
|---|---:|
| `F1` | 37 |
| `F2` | 38 |
| `F3` | 38 |
| `F4` | 38 |
| `F5 CMP`, `F5 LD16`, `F5 ST16` | 39 |
| `F5 LD8U` | 38 |
| `F6 TST16` | 39 |
| Other `F6` forms | 38 |
| `F7 LD8U r0,[r6+]` from SRAM | 51 |
| `F7 LD16 r0,[r6+]` from SRAM | 52 |
| `F7 ST16+` | 40 |
| Other dense `F7` forms | 38 |
| `F8` | 41 |
| `EC` 16-bit division/remainder | 57-266, data-dependent |
| `ED-EE` displaced byte / word memory | 54 / 55 |
| `F9 AND` / `OR` / `XOR` | 49 / 50 / 51 |
| `FB-FD` false / true | 36 / 37 |
| `FE MUL16` | 46 |
| `FF` floating-point page | operation- and helper-dependent |

---

### 5.4. AS0 flash-window reads (interpreter feature)

The compiler, linker, and image packer place immutable AS0 objects in this window, as described in `arch.md` section 9.1. This subsection is the interpreter contract for those reads. It does not change the ISA encoding, the 16-bit AS0 pointer width, the bytecode stream, or the primary/secondary stride.

A read whose effective AS0 address is in `0x0B00-0xFFFF` is performed from the external W25Q128 image at image-relative offset `address - 0x0600` through the existing fixed-count reader, which applies `data_page_data` as for every program-space read. The window is read-only. Writes and guest objects that cross `0x0AFF/0x0B00` are outside this contract. The linker never places a writable object in the window, and it rejects a window section larger than `0xF500` bytes.

The classification is a single `CPI` on the high byte of the captured address. Every slot captures its address before any destination write, so ordinary loads support `rD == rA`. A flash branch abandons the in-flight opcode stream, performs one independent read transaction, advances `VM_PC` past the instruction exactly once, and re-seeks the stream at the following opcode. `VM_FLAGS` is preserved. Post-increment forms advance the 16-bit guest pointer by the access width and keep the ordinary writeback order.

Dense `F7` post-increment loads branch to flash before issuing a native SRAM load. The four-word slots use the reserved destination/pointer alias slots for nearby flash branches. Entry at a reserved opcode still traps. On the SRAM path, byte and word loads share pointer writeback with `ST16`. Instruction benchmarks measure 51 cycles from SRAM and 258 from flash for `LD8U r0,[r6+]`. The corresponding `LD16 r0,[r6+]` takes 52 and 274 cycles. [Instruction timings](../bench/reference/cycles_instruction.txt)

Implemented flash reads:

| Family | Forms |
|---|---|
| Primary `0x40-0x4F`, `0x60-0x6F` | `LD8U`, `LD16` through every destination/pointer pair |
| `F5` dense | `LD8U`, `LD16` into `r0`-`r3` through `r4`-`r7` |
| `F7` post-increment | `LD8U`, `LD16` into `r0`-`r7` through `r4`-`r7`, excluding reserved aliases |
| `ED`-`EE` displaced | `LD8U`, `LD16` with classification after the displacement |
| `F0` absolute | `LDM8U`, `LDM16` |
| `F0` general pointer | `LD8U`, `LD16` through lower pointers `r0`-`r3`, with and without post-increment |
| `F0` `LD32` | four bytes through any valid destination pair |
| `SYS` `memcpy`, `memmove` | flash source copied in one reader transaction; RAM overlap behaviour unchanged |
| `SYS` `strlen`, `strncpy`, `strncat` | flash source through the bounded program-string engine |
| `SYS` `memcmp`, `strcmp` | RAM/flash in either order; both operands in the window through a slow engine |
| `SYS` `memcmp_P`, `strcmp_P` | AS0 window lhs with an AS1 rhs through the same slow engine |
| `SYS` `vsnprintf`, `vsnprintf_P`, `draw_textfv`, `draw_textfv_P`, `debug_printfv` | AS0 window format through the program-format reader |
| `SYS` `draw_text` | AS0 window raw string through the program-string reader |
| `SYS` formatted `%s` | AS0 window string argument through the program-string body; two bytes consumed |

`memcmp` and `strcmp` return the exact signed byte difference only when both operands are RAM. A window operand makes the result `-1`, `0`, or `+1`. `memcmp_P` and `strcmp_P` always return `-1`, `0`, or `+1`.

Writes to window addresses and `%n` destinations in the window remain outside the contract. The window itself needs no compiler or linker support beyond the test-only placement described in [arch.md](arch.md).

Flash `memcmp`, `strcmp`, `memcmp_P`, and `strcmp_P` use one byte-at-a-time engine. Each logical byte is an independent SFC_READ transaction, two per compared position, with image-relative cursors in private call-lifetime scratch at `data_end_private`. This path is deliberately slow and never copies an operand into guest RAM. A zero bound returns before any read. The loop consumes the service byte once and re-seeks once.

The program-space comparison loops use `T` as an entry-once orientation flag: clear for RAM-left, set for flash-left. The shared program-space prepare clears it. The mismatch handler reads it only on a mismatch, so equal bytes never see a per-byte `T` check.

Cycle costs, measured on the instruction benchmark and on a probe image with the same break protocol. Before values come from the pre-change interpreter at `fb48690`. Rows marked new have no before measurement:

| Path | Before | After | Note |
|---|---:|---:|---|
| RAM `LD8U r4,[r6]` | 18 | 20 | classification on the primary slot |
| RAM `LD16 r4,[r6]` | 18 | 21 | classification on the primary slot |
| RAM `F5`/`F7` loads | 38-40 | 43-46 | unchanged by the scalar consolidation |
| RAM `F0`, `ED`, `LD32` loads | 54-82 | 56-84 | one two-cycle check |
| RAM `memcpy`, `memmove`, `strlen`, `strncpy`, `strncat` | — | +2 | one check on entry |
| RAM `memcmp`, `strcmp` | — | +4 | two checks on entry |
| RAM `memcmp_P`, `strcmp_P` mismatch | 254 / 250 | 269 / 265 | one extra `T` branch, plus the exit drain of the in-flight transfer |
| RAM `memcmp_P` equal `n=32` | 781 | 795 | per-byte cadence unchanged; the final exit drains its in-flight transfer |
| Flash `LD8U r4,[r6]` | 230 | 232 | shared primary body with a single `RJMP` |
| Flash `LD16 r4,[r6]` | 246 | 248 | shared primary body |
| Flash `LD8U r0,[r6]` (F5) | 254 | 256 | |
| Flash `LD16 r0,[r6]` (F5) | 270 | 272 | |
| Flash `LD8U r0,[r6+]` (F7) | 259 | 264 | decodes the destination in the shared continuation |
| Flash `LD16 r0,[r6+]` (F7) | 277 | 282 | |
| Flash `LD8U r0,[r1]` (F0) | 262 | 262 | unchanged |
| Flash `LD8U r0,[r1+7]` (ED) | 262 | 262 | unchanged |
| Flash `memcpy` `n=8` / `n=32` | 371 / 779 | 371 / 779 | unchanged |
| Flash `memcpy_P` `n=8` | 369 | 369 | unchanged |
| Flash `strlen` length 8 | 386 | 386 | unchanged |
| Flash `strncpy` `n=8` | 390 | 390 | unchanged |
| Flash `LDM16 r0,[0x0B03]` (F0 absolute) | 300 | 300 | |
| Flash `LD32 q0,[r4]` | 329 | 329 | four bytes |
| Flash `memcpy` `n=1` / `n=16` / `n=256` | 252 / 507 / 4587 | 252 / 507 / 4587 | sequential reader, about 16-18 cycles per byte |
| Flash `strlen` length 6 | 352 | 352 | |
| RAM lhs / flash rhs `strcmp`, equal length 6 | 356 | 357 | `CLT` added to the setup |
| Flash lhs / RAM rhs `strcmp`, equal length 6 | 360 | 359 | |
| RAM lhs / flash rhs `memcmp`, `n=16`, equal | 514 | 515 | `CLT` added to the setup |
| Flash lhs / RAM rhs `memcmp`, `n=16`, equal | 518 | 518 | |
| RAM lhs / flash rhs `memcmp` `n=8`, equal | 378 | 379 | `CLT` added to the setup |
| Flash lhs / RAM rhs `memcmp` `n=8`, equal | 382 | 382 | |
| RAM lhs / flash rhs `strcmp`, equal length 8 | 390 | 391 | `CLT` added to the setup |
| Both AS0 `memcmp` `n=8`, equal | — | 2583 | new; slow engine |
| Both AS0 `memcmp` `n=8`, first byte differs | — | 422 | new; setup and one byte |
| Both AS0 `memcmp` `n=8`, last byte differs | — | 2571 | new |
| Both AS0 `strcmp`, equal length 8 | — | 2818 | new |
| Both AS0 `strcmp`, last byte differs | — | 2513 | new |
| AS0 lhs / AS1 rhs `memcmp_P` `n=8`, last byte differs | — | 2564 | new |
| AS0 lhs / AS1 rhs `strcmp_P`, last byte differs | — | 2504 | new |
| `vsnprintf` flash format `%d` | — | 1337 | new; RAM format `%d` is 1011 |
| `vsnprintf` flash format `[%s]`, flash argument | — | 1726 | new; RAM format and RAM argument is 815 |

The slow compare engine costs about 309 cycles per compared position and about 113 cycles of setup. Its equal-byte path and its mismatch path have the same per-byte cost, because a mismatch returns only after its two reads. The `before` column is blank in the rows marked new. Those paths trapped before this change.

The `FX-C` variant was not cycle-measured: `avm_bench` has no FX-C wiring option.

Both the normal and FX-C interpreters have a `.text` size of 28,692 bytes. That is 1,184 bytes above the 27,508-byte build before the window feature and 1,004 bytes below the 29,696-byte limit. Deduplicating the AS0 and program-memory copy setup saved 76 bytes from the previous 28,720-byte size: 36 bytes from the shared `memcpy`/`memcpy_P` tail, 32 from the single bounded-copy entry with shared `strncpy`/`strncat` setup, and 8 from the shared program-read preparation.

The C23 binary `%b` and `%B` conversions later raised both interpreters to 28,776 bytes, which is 920 bytes below the limit. Binary digits are emitted straight from the SRAM integer value, so the 22-byte digit buffer and the formatter workspace are unchanged. The conversions share the hexadecimal prefix path, whose prefix byte now holds the radix letter itself. The other integer conversions pay for the new code. `avm_bench --instruction-only` shows every decimal integer `vsnprintf` and `vsnprintf_P` row 10 cycles slower (by instruction count, 5 in the conversion's mode selection and 5 in the shared emitter's base test), `%#08x` 13 slower, the mixed `%c %s %S %ld %#x` row 23 slower, and the malformed `%q` exit 2 slower. The `%d` rows in the table above are each 10 cycles higher.

The C23 `wN` and `wfN` length modifiers raise both interpreters to 28,876 bytes, which is 820 bytes below the limit. The parser reads N into `r19`, which `format_get_char` preserves, and accepts only N = 8, 16, 32, and 64 without a leading zero. N = 8 selects the `hh` class, N = 16 selects `h`, and N = 64 selects `ll`. N = 32 has a dedicated class because `l` is also accepted by the character, string, and floating-point conversions, which must reject `wN`. Integer decoding and `%n` treat that class as four bytes. Measured with `avm_bench --instruction-only`, 78 formatter rows moved by 1 to 7 cycles. Every conversion without a length modifier pays one cycle for the `w` test in the length parser. Default and `h` integer widths also pay two cycles for the `w32` comparison in integer decoding, so `%d`, `%#08x`, and `%*.*u` move by 3. `%ld` and `%lu` move by 1, and the mixed `%c %s %S %ld %#x` row moves by 7. The C++ benchmarks are unchanged.

The 2026-11 interpreter timing pass changed only cycle counts, not behaviour, and left both interpreters at 28,004 bytes, 1,692 below the limit (the baseline was 29,332). Every change was found by recording the cycle of each `SPDR` write for every instruction benchmark: the gap between consecutive writes is 17 cycles (a dummy byte) or 18 (a meaningful byte) when nothing is wasted, so any larger gap marks removable slack. The changes, with the instruction-benchmark rows they moved (cycles before to after):

- **Seek restart.** The pending-audio-tick poll moved from in front of the command byte into the command-to-address gap, where it costs nothing; a pending tick waits out the command transfer, services the audio state, and restarts the seek (`audio_service_during_seek`). Every taken transfer, return and service exit is four cycles faster: `RET` and `JMPP` 114 to 110, `CALLP` 123 to 119, `JMP16` 139 to 135, `CALL16` 140 to 136, `JMPF`/`CALLF` 154 to 150, the flash-window and program-space loads and the `memcpy_P`-style services 4 faster. The idle seek is exactly 100 cycles, which the audio suite asserts.
- **8-bit branches and jumps.** See Section 30: a taken branch is 132 to 118 including the seek change, a not-taken branch 35 to 34, `JMP8` 126 to 118.
- **Secondary-page tails.** Handlers whose bodies already reach the dispatch late use the standard tail instead of the reverse one and drop padding that predated a faster decoder: `MOV`, `ZEXT8`, `SWAP8`, `GETSP`, `STSP8` (F1) 37 to 35; `ADD`, `SUB`, `MOV32` (F2) 38 to 36; `ST8`, widening multiplies, `LDSP8U` (F3) 38 to 37; shifts by one, `LSL16.1`, `NOT16`, `INC16`, `DEC16` (F4) 38 to 36; `SEXT8`, `BSWAP16`, `NEG16` (F6) 38 to 37; the flag-committing `CMP`, `TST8` and `TST16` lose one cycle, and the unused reverse and delay landings of Clusters A, B and C are gone (68 bytes). F4 has its own decoder (`f4_decode`) whose PC update fills the three cycles the generic width stub spends loading a multiplier, which takes the compact `LDSP16` and `STSP16` from 38 to 36.
- **Cold stack forms.** `LDSP16` and `STSP16` 64 to 54, as described in Section 9.1.
- **Absolute loads.** `LDM8U` 74 to 72 and `LDM16` 74 to 73.
- **Rare trailing families (size).** `LDSP8U` (F3), `SWAP8`/`GETSP`/`SETSP` (F1) and `ASR32.1`/`BOOL` (F7) moved from dense table slots to runtime-decoded handlers (Section 30.3): 424 bytes smaller, 13 to 28 cycles slower for instructions the benchmark suite executes about 800 times in total.
- **Float formatter (size).** The `%e`, `%f`, `%g` and `%a` conversions share one exponent spelling routine, one field-length routine, one field-start routine (the sign, then the `0x` prefix for `%a`, then zero padding), one fraction emitter, and one marker-and-exponent tail. The exponent is spelled once, before the field length is computed, into `data_format_digit_buffer+10` (clear of every fraction digit) with its length in the otherwise unused workspace byte `data_format_float_exp_length`; `%a` therefore no longer counts the digits and then recomputes them, and the `%e` two-digit special case (a retained negative zero after a rounding carry) lives in the shared routine, where the `%a` path never trips it because it never sets `FTOA_CARRY`. The `%a` classification also stores zero through the normal-value store path, derives the leading digit from bit 23 of the significand instead of a flag byte, and rounds with the guard bit held in the carry flag. The code that is specific to `%a` fell from 734 to 402 bytes, and with the shared routines counted the image is 404 bytes smaller (28,912 to 28,508). `%a` formatting is 15 to 66 cycles faster on the instruction benchmarks (about 1-4% of the call), `%f`, `%e` and `%g` are 9 to 41 cycles slower (0.4-1.8%) because they now reach the shared code through extra calls, and no C or C++ benchmark changes. Output is unchanged: a differential harness that formats 655 values (special values, 288 systematic rounding boundaries around every precision, tie parity and carry, and random patterns of six kinds) through 23 `%a` formats, and 540 values (special values, 252 decimal rounding boundaries, and random patterns) through 26 `%e`/`%f`/`%g` formats, produces identical hashes on the previous and the new interpreter.
- **Startup placement (size).** The primary table must start on a 512-byte boundary (`PRIMARY_TABLE_ORG`), which left 320 bytes of zero padding between the OLED boot program and `0x0200`. `startup_func` and the routines it calls before the image is read (`hardware_init_pins_func`, the OLED reset/boot routines and `fx_startup_wake_delay`) now occupy that gap, and the `.org` fails the build if they ever outgrow it (16 bytes are free). The reset vector jumps straight to `startup_func`, so `reset_handler` is gone; the block reaches the rest of startup through two absolute jumps and one `CALL`, and the halt for a rejected image sits beside the header checks so that every check still reaches it with a short branch. `timer0_init_func` and `audio_init_func` each had one call site, so they are inlined into the startup path (their zero-register table follows the halt). The run-once startup code is unchanged apart from this placement, and the image is 308 bytes smaller (28,508 to 28,200).
- **Raw text through the formatter prologue (size).** `draw_text` and `draw_text_P` used a copy of the formatter's source setup, register frame and finish. They now enter `sys_format_impl` with an extra status bit (`FORMAT_STATUS_RAW_TEXT`, bit 6 of `r17`) and, once the common text setup has run, branch to the raw character loop instead of `format_core`. Output is identical (a differential harness over RAM and program strings, three fonts, all three text modes, clipping, empty strings, and `draw_textf` produces the same framebuffer and cursor on the previous and the new interpreter). The code is 132 bytes smaller (28,200 to 28,068), a raw text call costs 17 more cycles (`draw_text.c` 20,889 to 20,906) and a formatted text call one more.
- **Cold services (size).** `save`, `load` and `save_exists` open the save log through one routine, `fx_save_open_log_func` (the save-page check, the header's `saveSize` read, and the read command), which absorbed `fx_read_image_save_size_func`; the trap handler copies `r8-r23` into the context by walking the register file's data-space addresses with `LD r0,X+`, which is safe because both interrupt handlers preserve `r0`; two `RCALL`/`RET` pairs in the float formatter became tail jumps; and one far `JMP` became an `RJMP`. Together they save 64 bytes (28,068 to 28,004) and make eleven float-printf rows 5 to 10 cycles faster.
- **Sprite services.** The raw renderer is tail-called by its SYS wrapper and never returns. After a drawn bitmap it restores `r23-r20` while the final dummy transfer drains, then restores the other twelve saved registers inside the idle gaps of the stream restart (`sprite_exit_seek_func`, 68 bytes), which removes the 32 cycles of pops, the return and a jump: every drawn sprite service is 31 cycles faster, an invisible one 4. The renderer no longer saves `r17`, which it only reads (two more cycles), and the redundant copy of the draw mode in the SYS wrapper is gone.

On the instruction benchmarks these changes move 397 of the 881 rows: 362 are faster and 35 are slower (the seven rare-family rows above and twenty-eight decimal-float `debug_printfv_P` rows). On the compiled benchmarks the C total falls 4.9% (543.3 M to 516.9 M cycles; 400 of 401 workloads are faster, the exception being `complex_creal_O0` at 1,539 to 1,643 cycles because of the rare-family handlers, and the 64-bit division and string-to-integer programs, which are dominated by `LDSP16` and `STSP16`, gain 6-8%) and the C++ total 3.0% (all nine faster). In the avm_rpg exploration replay (busy cycles excluding the vsync wait, in the 128 M-cycle window) the work falls from 88.09 M to 85.54 M cycles (-2.9%), with an identical final display hash.

**Interior sprite fast path.** A later change added `sprite_fast_try` between the frame-offset computation and the raw renderer (220 bytes including the eligibility test). An `OVERWRITE` or `PLUS_MASK` sprite that lies completely on screen, has `y & 7 == 0` and, for overwrite, a height divisible by eight uses only native scratch registers and needs no register frame. It opens the sprite transaction as soon as the test passes, sends the three address bytes at the minimum 18-cycle spacing while it computes the framebuffer pointer and counters, and reads the first data byte 89 cycles after the command, the earliest the SPI bus allows. Its two loops stream the whole frame in one transaction at 17 cycles per byte (`CLI`, `OUT SPDR,ZERO`, `IN`, `SEI`; the plus-mask loop alternates image and mask bytes, 34 cycles per column), advance to the next page inside the idle cycles of the last byte of each page, and end in `seek_and_dispatch_func_disabled`. Every other sprite continues into `draw_bitmap_seek_func` unchanged. Against `ce20048`, without interrupts, an aligned 16 x 16 draw costs 158 cycles less in overwrite mode and 147 less in plus-mask mode; the aligned instruction-benchmark rows fall by 92 to 1,355 cycles, and sprite calls that fall back pay for the test (4 cycles for unaligned `y`, 4 to 18 for clipped or off-screen draws, up to 26 for a partial final page or an empty sprite, 4 to 6 in self-masked and erase mode). In the exploration replay busy cycles fall 2.18% (85.54 M to 83.68 M) with an identical final display hash. `tests/codegen/c/sprite_interior_aligned.c` checks both paths against a per-pixel model, with guard bands around the framebuffer, at positions on and just outside every eligibility bound.

**Delay padding.** Delay sequences were re-encoded in as few words as each exact cycle count allows: `LPM` (`delay_3`, three cycles in one word, overwrites `r0`) where `r0` is dead, one `RCALL` into a ladder for seven or more cycles, tail jumps into a ladder, and merged ladders (the program-reader, floating-point and formatter ladders now use the interpreter and sprite ladders, and the two text ladders are one). The re-encoding saves 148 bytes and moves no instruction benchmark outside the sprite fast path. Both interpreters are now 28,104 bytes, 1,592 below the limit.

**Tile map service.** `draw_tilemap` (`SYS 0x3E`, Section 30.4) adds 204 bytes, so both interpreters are 28,308 bytes, 1,388 below the limit. Sprite draws now clear `SREG.T`, and the fast path's exit, its fallback and the renderer's rejection test it: each of the 184 single-sprite instruction-benchmark rows rises by one cycle when the sprite is visible (136 rows), two when it is fully off screen (32) and three when it is empty (16). No other row changes.

The fixed setup costs of that deduplication are below, measured against `2282a60` with the same probe protocol. Per-byte streaming rates are unchanged. RAM `memcpy`, `memmove`, `strncpy`, and `strncat`, and every `memcmp_P`, `strcmp_P`, and `strlen_P` instruction row, are unchanged. The `sys_strncpy_p` and `sys_strncat_p` C workloads each drop by one cycle.

| Path | Before | After | Note |
|---|---|---|---|
| Program `memcpy_P`, `n=0` / `1` / `8` / `16` / `32` / `256` | 44 / 250 / 369 / 505 / 777 / 4585 | 43 / 247 / 366 / 502 / 774 / 4582 | command launch three cycles earlier; zero length one cycle faster |
| Flash `memcpy`, `n=0` / `1` / `8` / `16` / `32` / `256` | 44 / 252 / 371 / 507 / 779 / 4587 | 49 / 253 / 372 / 508 / 780 / 4588 | zero length +5 through the shared tail; nonzero +1 |
| Flash `memmove`, `n=8`, forward | 371 | 372 | shares the AS0 `memcpy` prefix |
| Program `strncpy_P`, `n=0` / `8` padded / `8` no NUL / `8` NUL at bound / `8` truncated | 37 / 337 / 383 / 383 / 383 | 41 / 350 / 396 / 396 / 396 | nonzero copy exits +14 from the drain (§30.1.3) |
| Flash `strncpy`, same five cases | 43 / 344 / 390 / 390 / 390 | 46 / 355 / 401 / 401 / 401 | nonzero copy exits +14 from the drain |
| Program `strncat_P`, `n=0` / empty + empty / empty + 3 / 8 + 3 / 8 + 7 NUL at bound / 8 + 32 truncated | 37 / 268 / 319 / 359 / 427 / 428 | 41 / 281 / 332 / 372 / 440 / 441 | nonzero copy exits +14 from the drain |
| Flash `strncat`, same six cases | 43 / 275 / 326 / 366 / 434 / 435 | 46 / 286 / 337 / 377 / 445 / 446 | nonzero copy exits +14 from the drain |

Sharing the startup seek and `JMP8` continuations, shortening operand decode, and simplifying the RAM string-copy loop bring the FX and FX-C images to **28,112 bytes**, leaving 1,584 bytes below the limit. Upper-register `LDI8` and `LDI16` now sustain 17 cycles per byte. The Arduboy FX instruction benchmark measures 120 cycles for an 8-byte truncating RAM `strncpy`, down from 137, and 90 cycles for RAM `strncat` into an empty destination with a three-character source, down from 98. [Instruction timings](../bench/reference/cycles_instruction.txt)

## 6. Primary opcode map

| Primary range | Family | Bytes | Typical cycles |
|---|---|---:|---:|
| `00-0F` | `MOV rD,rS` | 1 | 17 |
| `10-1F` | `ADD rD,rS` | 1 | 17 |
| `20-2F` | `SUB rD,rS` | 1 | 17 |
| `30-3F` | `CMP rL,rR` | 1 | 18 |
| `40-4F` | `LD8U rD,[rA]` | 1 | 18 |
| `50-5F` | `ST8 [rA],rS` | 1 | 18 |
| `60-6F` | `LD16 rD,[rA]` | 1 | 18 |
| `70-7F` | `ST16 [rA],rS` | 1 | 18 |
| `80-8F` | `AND rD,rS` | 1 | 17 |
| `90-9F` | `OR rD,rS` | 1 | 17 |
| `A0-AF` | `XOR rD,rS` | 1 | 17 |
| `B0-B7` | `PUSH16 rN` | 1 | 19 |
| `B8-BF` | `POP16 rN` | 1 | 18 |
| `C0-C3` | `LDI8 rD,imm8` | 2 | 34 |
| `C4-C7` | `LDI16 rD,imm16` | 3 | 51 |
| `C8-CB` | `ADDI.S8 rD,simm8` | 2 | 35 |
| `CC-CF` | `CMPI.S8 rL,simm8` | 2 | 35 |
| `D0` | `BREQ8 rel8` | 2 | 35 not taken; 128 taken |
| `D1` | `BRNE8 rel8` | 2 | 35 not taken; 128 taken |
| `D2` | `BRULT8 rel8` | 2 | 35 not taken; 128 taken |
| `D3` | `BRSLT8 rel8` | 2 | 35 not taken; 128 taken |
| `D4` | `JMP8 rel8` | 2 | 118 |
| `D5` | `CALL8 rel8` | 2 | 127 |
| `D6` | `ADJSP simm8` | 2 | 35 |
| `D7` | `SYS service8` | 2 | 34 / 34 / 36 / 40 for services `00-03` |
| `D8` | `BRUGE8 rel8` | 2 | 35 not taken; 128 taken |
| `D9` | `BRSGE8 rel8` | 2 | 35 not taken; 128 taken |
| `DA` | `BREQ16 rel16` | 3 | 51 not taken; 135 taken |
| `DB` | `BRNE16 rel16` | 3 | 51 not taken; 135 taken |
| `DC` | `BRULT16 rel16` | 3 | 51 not taken; 135 taken |
| `DD` | `BRUGE16 rel16` | 3 | 51 not taken; 135 taken |
| `DE` | `BRSLT16 rel16` | 3 | 51 not taken; 135 taken |
| `DF` | `BRSGE16 rel16` | 3 | 51 not taken; 135 taken |
| `E0` | `JMP16 rel16` | 3 | 135 |
| `E1` | `CALL16 rel16` | 3 | 136 |
| `E2` | `JMPF target24` | 4 | 149 |
| `E3` | `CALLF target24` | 4 | 149 |
| `E4-E7` | `JMPP qN` | 1 | 110 |
| `E8-EB` | `CALLP qN` | 1 | 119 |
| `EC` | `UDIV16` / `UREM16` / `SDIV16` / `SREM16` runtime-decoded page | 2 | 57-266, data-dependent |
| `ED` | `LD8U` / `LD16 rD,[rA+disp]` | 3 | 54 / 55 |
| `EE` | `ST8` / `ST16 [rA+disp],rS` | 3 | 54 / 55 |
| `EF` | `RET` | 1 | 110 |
| `F0` | Bounded 1-word cold-form veneer page | 2-4 | varies |
| `F1` | Bounded dense 2-word page | 2 | 37 |
| `F2` | Bounded dense 3-word page A | 2 | 38 |
| `F3` | Bounded dense 3-word page B | 2 | 38 |
| `F4` | Bounded dense 3-word page C | 2 | 38 |
| `F5` | Bounded dense 4-word page A | 2 | 38-39 |
| `F6` | Bounded dense 4-word page B | 2 | 38-39 |
| `F7` | Four-word load slots, five-word store and arithmetic slots, and decoded trailing forms | 2 | See Section 16 |
| `F8` | Shared runtime simple-condition decoder | 2 | 41 |
| `F9` | Dedicated runtime-decoded full-register bitwise page | 2 | 49-54 |
| `FA` | Upper-register immediate/register-count 16-bit shift page | 2 | count-dependent; 42-80 |
| `FB` | `CMOV.EQ` / `CMOV.NE` condition-family prefix | 2 | 36 false; 37 true |
| `FC` | `CMOV.ULT` / `CMOV.UGE` condition-family prefix | 2 | 36 false; 37 true |
| `FD` | `CMOV.SLT` / `CMOV.SGE` condition-family prefix | 2 | 36 false; 37 true |
| `FE` | Bounded 2-word `MUL16` forwarding page | 2 | 46 |
| `FF` | Dedicated floating-point page | 2; FPOLY 3 + 4N | operation- and helper-dependent |

All sixteen secondary-page prefixes occupy `F0-FF`. `F0-F7` and `FE` use bounded-page machinery; `F8`, `F9`, `FA`, and `FF` use dedicated runtime decoders; `FB-FD` use the shared condition gate. Their decoder entries and gates are emitted immediately after the primary table, while executable tables and shared bodies are ordered later according to the single-section layout in Section 26.

The other primary ranges provide push/pop, immediate, branch, control-flow, and reserved encodings while keeping all secondary prefixes contiguous. `ED` and `EE` are three-byte, table-free primary families: the second byte selects full-register operands and width, and the third byte carries a bias-32 displacement.

## 7. One-byte upper-register matrices

When the two fields are equal, the six overrides in [the primary
matrix](arch.md#201-upper-register-matrices) take precedence over the
general rows. The two SP-relative word loads and two stores use Y at
offsets 0 and 2. These and TST8 take 18 cycles. ZEXT8 clears the high
byte in 17 cycles. Each slot still occupies four native words.

For `00-AF`, the explicit register operands are restricted to `r4-r7`:

```text
bits 3:2  destination / address / left register
bits 1:0  source / address / right register
```

| Range | Instruction | Intended native work |
|---|---|---|
| `00-0F` | `MOV rD,rS` | `MOVW dL,srcL` |
| `10-1F` | `ADD rD,rS` | `ADD dL,srcL`; `ADC dH,srcH` |
| `20-2F` | `SUB rD,rS` | `SUB dL,srcL`; `SBC dH,srcH` |
| `30-3F` | `CMP rL,rR` | `CP`; `CPC`; save `SREG` |
| `40-4F` | `LD8U rD,[rA]` | `MOVW X,aL`; `LD dL,X`; `CLR dH` |
| `50-5F` | `ST8 [rA],rS` | `MOVW X,aL`; `ST X,srcL` |
| `60-6F` | `LD16 rD,[rA]` | `MOVW X,aL`; two `LD` |
| `70-7F` | `ST16 [rA],rS` | `MOVW X,aL`; two `ST` |
| `80-8F` | `AND rD,rS` | two `AND` |
| `90-9F` | `OR rD,rS` | two `OR` |
| `A0-AF` | `XOR rD,rS` | two `EOR` |

Aliases:

```text
CLR rN = XOR rN,rN
NOP    = MOV r4,r4
```

---

# Part I-A — Exact-Width Dense Secondary Tables

## 8. Sequence notation

Each sequence below is one final operand-specialized slot.

```text
dL,dH       low/high bytes of a 16-bit destination
srcL,srcH   low/high bytes of a 16-bit source
aL          low native AVR register of an upper-register 16-bit address pair
lhs0-lhs3   bytes of a 32-bit left operand, least significant first
rhs0-rhs3   bytes of a 32-bit right operand, least significant first
d0-d3       bytes of a 32-bit destination
src0-src3   bytes of a 32-bit source
X            native r26:r27 address scratch
Y            native r28:r29 VM stack pointer
ZERO         native r2, permanent zero
ONE          native r3, permanent one
FOUR         native r7, permanent four
VM_FLAGS     GPIOR0
t0           native interpreter scratch; use r16-r31 when an immediate is needed
tL,tH        native r30:r31 (`Z`) scratch pair when a preserved 16-bit temporary is needed
page_tail    local cadence continuation
```

Every shown `RJMP page_tail` is included in the stated slot width. The `FA` register-count forwarding entries use `MOV` plus `RJMP` to a shared shift body; immediate forms use a one-word body-jump table and enter those same bodies. The `FE` forwarding entries use `MOVW` plus `RJMP` to a shared multiplication body. Each shared body ends at its page-local tail. The `FB-FD` prefixes share one two-word, 64-entry `MOVW` table after a condition gate; those table entries end at `cmov_tail`.

### 8.1. Upper-register indexing for ordinary full-register binary families

A full-register binary family omits the sixteen combinations in which both architectural operands are upper registers, because those combinations have one-byte primary encodings. The remaining 48 combinations are numbered contiguously:

```text
00-1F  first operand r0-r3, second operand r0-r7
20-2F  first operand r4-r7, second operand r0-r3
```

This indexing applies to `MOV16`, `ADD`, `SUB`, and `CMP`. Full-register bitwise operations use the dedicated runtime-decoded `F9` family.

### 8.2. Fast upper-register-pointer memory indexing

All operand-specialized data-space memory instructions require pointer `rA` to be in `r4-r7`.

For ordinary loads and stores, combinations with both pointer and data in upper registers already have one-byte primary encodings. The dense secondary family therefore contains only:

```text
4 upper-register pointers × 4 lower data registers = 16 entries
```

The entry index is:

```text
(pointer_index << 2) | (data_register_index - 4)
```

For postincrement forms there is no one-byte equivalent, so every data register is represented:

```text
4 upper-register pointers × 8 data registers = 32 entries
```

The entry index is:

```text
(pointer_index << 3) | data_register_index
```

The generic assembly syntax is:

```text
LD8U rD,[rA]
LD16 rD,[rA]
ST8  [rA],rS
ST16 [rA],rS

LD8U rD,[rA+]
LD16 rD,[rA+]
ST8  [rA+],rS
ST16 [rA+],rS
```

In these forms, `rA` is restricted to the upper registers `r4-r7`.

When the pointer is in a lower register, the three-byte `F0` cold fallback forms avoid mandatory copy-in/copy-out sequences.

## 9. `F0`: bounded 1-word cold-form veneer table

For `78-7F`, X addresses the first byte at SP plus an unsigned displacement
and Z supplies the pair offset into the register file. Four byte transfers
take 66 cycles for LDSP32 and 67 for STSP32, including dispatch.

The veneer table covers secondaries below `0x6E`. The decoder routes
`6E` and `6F` to ENTER and LEAVE, with an unsigned local byte count.
ENTER checks the address below all four saves and locals before writing
through Y. LEAVE validates the saved words and return record before
loading through Y and restarting the fetch stream. They take 66 and 160 cycles respectively.

Every dense entry is exactly one word:

```asm
rjmp  operation_specific_body
```

The out-of-line bodies fetch remaining immediate, displacement, address, or operand bytes. They are not constrained to the one-word veneer width.

The immediate families contain only `r0-r3`; the equivalent forms for `r4-r7` use the primary opcodes at `C0-CF`.

### 9.1. Immediate and stack-relative forms

| Secondary | Instruction | Total bytes | Cycles |
|---|---|---:|---:|
| `00-03` | `LDI8 r0-r3,imm8` | 3 | 53 |
| `04-07` | `LDI16 r0-r3,imm16` | 4 | 71 |
| `08-0B` | `ADDI.S8 r0-r3,simm8` | 3 | 54 |
| `0C-0F` | `CMPI.S8 r0-r3,simm8` | 3 | 55 |
| `10-17` | `LEASP rN,u8` | 3 | 60 |
| `18-1F` | `LDSP8U rN,[SP+u8]` | 3 | 62 |
| `20-27` | `LDSP8S rN,[SP+u8]` | 3 | 64 |
| `28-2F` | `STSP8 [SP+u8],rN` | 3 | 60 |
| `30-37` | `LDSP16 rN,[SP+u8]` | 3 | 54 |
| `38-3F` | `STSP16 [SP+u8],rN` | 3 | 54 |

The cold stack-relative values include the shared operand fetch, dynamic register decode, and `SP+u8` address construction; these costs are exposed rather than hidden by the encoded-byte transfer windows. `LDSP16` and `STSP16` dominate programs with frames beyond the compact forms' reach (about ten percent of all instructions executed by the benchmark suite), so their bodies are scheduled in full: the register pair is addressed through `Z` with `LDD` offsets 8 and 9 (no register-file base adjustment), `X` holds `SP+u8`, the displacement is read on its first legal cycle (35) and the following opcode launched on cycle 36, and the standard dispatch is inlined so the next launch lands on cycle 54, exactly 17 cycles after the previous one plus the dispatch's own IN/OUT cadence. The other four stack forms keep the shared fetch helper.

### 9.2. Absolute data-space forms

| Secondary | Instruction | Total bytes | Cycles |
|---|---|---:|---:|
| `40-47` | `LDM8U rN,addr16` | 4 | 72 |
| `48-4F` | `STM8 addr16,rN` | 4 | 72 |
| `50-57` | `LDM16 rN,addr16` | 4 | 73 |
| `58-5F` | `STM16 addr16,rN` | 4 | 72 |
| `80-9F` | `LDM8U rN,addr16` (paged SRAM) | 3 | 54 |
| `A0-BF` | `STM8 addr16,rN` (paged SRAM) | 3 | 55 |
| `C0-DF` | `LDM16 rN,addr16` (paged SRAM) | 3 | 55 |
| `E0-FF` | `STM16 addr16,rN` (paged SRAM) | 3 | 57 |

The dedicated F0 decoder advances the guest PC before reading the secondary
at cycle 17. It routes secondaries `00-6D` to the existing veneer dispatch
at cycle 24. For the paged forms it decodes the page and register while
the low address byte is in flight, reads that byte at cycle 35, and starts
the following opcode at cycle 36. A shared byte-copy path swaps the SRAM and
register-file pointers for stores. Loads and stores in this range never enter
the AS0 flash-window reader. [Encoding](arch.md#232-absolute-data-space-forms)

### 9.3. Program-space forms

| Secondary | Instruction | Total bytes | Cycles |
|---:|---|---:|---:|
| `60` | `LDP8U rD,[qA]` | 3 | 279 |
| `61` | `LDP8S rD,[qA]` | 3 | 281 |
| `62` | `LDP16 rD,[qA]` | 3 | 295 |
| `63` | `LDP24 qD,[qA]` | 3 | 315 |
| `64` | `LDP32 qD,[qA]` | 3 | 329 |
| `65` | `LDP8U rD,[qA+]` | 3 | 296 |
| `66` | `LDP16 rD,[qA+]` | 3 | 312 |
| `67` | `LDP24 qD,[qA+]` | 3 | 332 |
| `68` | `LDP32 qD,[qA+]` | 3 | 346 |

Each operation-specific body calls `f0_program_prepare_func` once. After
validating and decoding `PSPEC`, capturing the low 24 bits of the original
program pointer, and applying any postincrement, that helper uses `RJMP` to
enter `fx_read_program_bytes_func` directly. The reader’s final `RET` returns
through the original operation-body `RCALL` return address. The bodies do not
issue a second `RCALL` to the reader. Relative to a prepare-`RET` followed by a
reader-`RCALL`, this tail-call arrangement saves five cycles per instruction
and nine AVR words across the nine program-load bodies. The reader releases
FX before returning, so the handlers use `seek_and_dispatch_func_disabled`
to restart the stream without a second chip-select write.

The former register-padding validation consumed three AVR words and four successful-path cycles. It is omitted rather than replaced with delay instructions. On the shortest ordinary scalar path, `fx_disable` begins approximately 47 cycles after `f0_fetch_spec` launches the speculative following-primary transfer, well after that byte becomes complete on cycle 17. Advancing the independent program-data transaction by four cycles therefore does not affect SPI cadence.

The fixed reader, program-memory SYS services and formatter share the
command and address transfers. Both entry points start physical-address
conversion four cycles after the command `OUT`. They transmit address bytes
18 cycles apart and start the first dummy transfer 17 cycles after the last
address byte. The fixed reader uses the same schedule for all load widths.

`LDP24` loads three packed little-endian bytes into bits `23:0` of `qD` and
clears bits `31:24`, producing a canonical 24-bit program pointer. The
postincrement form advances `qA` by three bytes after capturing the original
address. `LDP24 qD,[qA+]` reserves `qD == qA`, because one pair cannot
simultaneously receive the loaded pointer and the updated source address. Each
postincrement form measures exactly 17 cycles more than its corresponding
ordinary load because alias validation and pointer writeback add one minimum
SPI interval to the complete path.

### 9.4. Shared cold 32-bit forms

The 32-bit cold operations are encoded as three-byte `F0` instructions:

| Secondary | Instruction | Total bytes | Measured cycles |
|---:|---|---:|---:|
| `69` | `CMP32 qL,qR` followed by `RRSPEC` | 3 | 82 |
| `6A` | `LD32 qD,[rA]` followed by `RRSPEC` | 3 | 83 in RAM |
| `6B` | `ST32 [rA],qS` followed by `RRSPEC` | 3 | 80 |

`BOOL rD` is encoded in `F7` and uses the shared runtime handler described in Section 30.3.

#### 9.4.1. `RRSPEC` encoding

`RRSPEC` contains two pre-scaled register-file offsets from native AVR `r8`:

```text
bits 7:4  high operand offset
bits 3:0  low operand offset
```

Valid offsets are:

```text
16-bit rN: 0,2,4,6,8,10,12,14
32-bit qN: 0,4,8,12
```

The byte is interpreted as follows:

```text
CMP32: high=qL, low=qR
LD32:  high=qD, low=rA
ST32:  high=qS, low=rA
```

The store encoding deliberately places the 32-bit data operand in the high nibble, even though assembly syntax writes the address first. This lets all three operations decode the high nibble into `X` as the 32-bit pair and the low nibble into `Z` as the comparison/address operand.

Canonical encodings are validated at runtime:

- The high operand must be aligned to a `q` pair.
- The low operand must be aligned to at least an `r` register.
- `CMP32` additionally requires the low operand to be aligned to a `q` pair.

Malformed specifiers branch to the shared invalid-instruction trap before any register-file access outside native `r8-r23` can occur.

#### 9.4.2. Exact `RRSPEC` handoff and operation normalization

All three one-word veneers jump to the same entry. The generic width-one `F0` decoder launches the `RRSPEC` transfer nine cycles after entry to the `F0` primary slot and reaches the selected veneer body on cycle 23. One cadence slot remains before the exact reverse handoff, so the implementation uses it to normalize secondary values `69-6B` into operation indices `0-2`:

```asm
f0_cold32_delay_1:
    subi  secondary, 0x69       ; 0=CMP32, 1=LD32, 2=ST32
f0_cold32:
    add   r4, r3                ; consume RRSPEC in the VM PC
    cli
    out   SPDR, r2              ; cycle 26: following-primary transfer
    in    spec, SPDR            ; read completed RRSPEC
    sei
    adc   r5, r2
    adc   r6, r2
```

The new `OUT` occurs exactly seventeen cycles after the decoder launched `RRSPEC`. The normalization instruction replaces otherwise idle cadence padding and makes the current subsystem one word smaller than the older three-cycle-landing design.

#### 9.4.3. Validation and common pointer decode

```asm
    ; High operand must be q-aligned; low operand must be r-aligned.
    mov   XL, spec
    andi  XL, 0x31
    brne  f0_cold32_invalid

    ; X = native register-file pointer for the high operand.
    mov   XL, spec
    swap  XL
    andi  XL, 0x0f
    subi  XL, -8
    mov   XH, r2

    ; Z = low operand offset from register-file address 8.
    mov   ZL, spec
    andi  ZL, 0x0f
    mov   ZH, r2

    tst   secondary             ; operation index zero is CMP32
    breq  f0_cmp32
```

Validation occupies three words and the two pointer decoders occupy eight words.

#### 9.4.4. Shared memory-address capture

Both memory operations load the selected 16-bit register using displacements 8 and 9. This captures the effective address before touching a potentially overlapping pair operand.

```asm
    ldd   r0, Z+8
    ldd   r1, Z+9
    movw  Z, r0

    cpi   secondary, 1          ; operation index one is LD32
    breq  f0_ld32
```

This guarantees that `LD32 qD,[rA]` and `ST32 [rA],qS` permit pair/address-register overlap.

#### 9.4.5. Shared `ST32`

```asm
; X = qS register-file pointer
; Z = captured data-space address
f0_st32:
    ld    r24, X+
    st    Z+, r24
    ld    r24, X+
    st    Z+, r24
    ld    r24, X+
    st    Z+, r24
    ld    r24, X
    st    Z,  r24
    rjmp  cluster_a_tail_18
```

The transfer body is nine words and eighteen cycles including the final `RJMP`.

Measured complete latency:

```text
18  prefix-to-secondary interval
17  secondary-to-RRSPEC interval
45  following-primary OUT-to-OUT execution interval
--
80 cycles
```

#### 9.4.6. Shared `LD32`

```asm
; X = qD register-file pointer
; Z = captured data-space address
f0_ld32:
    cpi   ZH, 0x0b
    brsh  f0_cold32_ld32_flash
    ld    r24, Z+
    st    X+, r24
    ld    r24, Z+
    st    X+, r24
    ld    r24, Z+
    st    X+, r24
    ld    r24, Z
    st    X,  r24
    rjmp  cluster_a_tail_18
```

Measured complete latency:

```text
18  prefix-to-secondary interval
17  secondary-to-RRSPEC interval
48  following-primary OUT-to-OUT execution interval
--
83 cycles
```

The taken operation-selection branch and the flash-window check account for the three additional cycles relative to `ST32`.

#### 9.4.7. Shared `CMP32`

`CMP32` requires the low nibble to be pair-aligned as well:

```asm
f0_cmp32:
    sbrc  spec, 1
    rjmp  f0_cold32_invalid

    ; Preserve the complete left operand before XL is reused as scratch.
    ld    r0,  X+
    ld    r1,  X+
    ld    r24, X+
    ld    r25, X

    ldd   r26, Z+8
    cp    r0,  r26
    ldd   r26, Z+9
    cpc   r1,  r26
    ldd   r26, Z+10
    cpc   r24, r26
    ldd   r26, Z+11
    cpc   r25, r26

    in    r24, SREG
    out   GPIOR0, r24
    rjmp  cluster_a_tail_18
```

After all four left bytes are loaded, native `r26` may safely replace `XL` as right-byte scratch. Native `r1` has no permanent zero-register requirement.

Measured complete latency:

```text
18  prefix-to-secondary interval
17  secondary-to-RRSPEC interval
47  following-primary OUT-to-OUT execution interval
--
82 cycles
```

#### 9.4.8. Invalid-specifier shim and exact code size

```asm
f0_cold32_invalid:
    rjmp  invalid_secondary_instruction_func
```

The current common subsystem is exactly:

| Component | Words | Bytes |
|---|---:|---:|
| One-cycle normalization, `RRSPEC` consume, and stream restart | 8 | 16 |
| Common validation | 3 | 6 |
| Two register-file pointer decoders | 8 | 16 |
| CMP-versus-memory selection | 2 | 4 |
| Shared address capture | 3 | 6 |
| LD-versus-ST selection | 2 | 4 |
| `ST32` transfer body | 9 | 18 |
| `LD32` RAM transfer and flash-window check | 11 | 22 |
| `LD32` flash-window continuation | 12 | 24 |
| `CMP32` extra validation and body | 17 | 34 |
| Local invalid-specifier shim | 1 | 2 |
| **Shared cold-32 subsystem** | **76** | **152** |

The three one-word `F0` veneers occupy six bytes in the executable table but replace trap entries, so implementing the family does not enlarge the fixed veneer table.


### 9.5. Shared cold general-pointer data-space forms

Fast dense memory instructions require pointers in upper registers. Two three-byte fallback forms allow any architectural register to serve as the pointer:

| Secondary | Encoding | Operation | Total bytes | Measured cycles |
|---:|---|---|---:|---:|
| `6C` | `dddWaaaP` | Load | 3 | 75–82 (RAM), 278–302 (flash) |
| `6D` | `dddWaaaP` | Store | 3 | 68-74 |

```text
bits 7:5  ddd  data register rD/rS
bit  4    W    width: 0=byte, 1=word
bits 3:1  aaa  pointer register rA
bit  0    P    pointer update: 0=ordinary, 1=postincrement
```

The two secondary opcodes distinguish load from store. `W` and `P` are carried in the trailing specifier, so every one of its 256 bit patterns selects valid architectural registers and a defined width/update combination.

The decoded instructions are:

```text
F0 6C ddd0aaa0    LD8U rD,[rA]
F0 6C ddd1aaa0    LD16 rD,[rA]
F0 6C ddd0aaa1    LD8U rD,[rA+]
F0 6C ddd1aaa1    LD16 rD,[rA+]

F0 6D ddd0aaa0    ST8 [rA],rS
F0 6D ddd1aaa0    ST16 [rA],rS
F0 6D ddd0aaa1    ST8 [rA+],rS
F0 6D ddd1aaa1    ST16 [rA+],rS
```

Postincrement loads with `rD == rA` enter the invalid-secondary trap before reading memory. Ordinary loads and all stores permit data/pointer overlap.

#### 9.5.1. Independent exact-cadence landing

The generic width-one decoder reaches the one-word veneer with one cadence slot remaining before the exact reverse handoff. At that point native `r0` still contains the secondary opcode, so the implementation replaces a padding `NOP` with `BST` and preserves load/store selection in native `SREG.T`:

```asm
f0_coldmem_delay_1:
    bst   r0, 0                 ; T=0 for load, T=1 for store
f0_coldmem:
    add   r4, r3
    cli
    out   SPDR, r2
    in    spec, SPDR
    sei
    adc   r5, r2
    adc   r6, r2
```

The `OUT` starts speculative fetch of the following primary exactly seventeen cycles after the trailing specifier transfer began. `BST` consumes an otherwise idle cadence cycle and does not change architectural condition state, which is stored in `GPIOR0`.

#### 9.5.2. Register-file pointer decode and operation selection

`ddd` and `aaa` are already positioned as doubled register indices. No parity or range validation is required:

```asm
    ; X = register-file pointer for rD/rS.
    mov   XL, spec
    swap  XL
    andi  XL, 0x0e
    subi  XL, -8
    mov   XH, r2

    ; Z = register-file pointer for rA.
    mov   ZL, spec
    andi  ZL, 0x0e
    subi  ZL, -8
    mov   ZH, r2

    brts  f0_coldmem_store
```

The two pointer decoders occupy nine words. `BRTS` replaces the former two-word `SBRC`/`RJMP` selection and saves one cycle on both families.

#### 9.5.3. Unified load path

The load path advances native `Z` while reading memory. The `P` bit decides whether that local advancement is written back to the architectural pointer:

```asm
f0_coldmem_load:
    ; Check for a prohibited alias only on postincrement loads.
    cp    XL, ZL
    sbrc  spec, 0
    breq  f0_cold32_invalid

    ; Preserve the architectural pointer's register-file address.
    mov   r0, ZL

    ; Capture the effective data-space address before writing rD.
    ld    r24, Z+
    ld    r25, Z
    movw  Z, r24
    cpi   ZH, 0x0b
    brsh  f0_coldmem_flash

    ; Load one byte, zero-extend, and conditionally load the high byte.
    ld    r24, Z+
    clr   r25
    sbrc  spec, 4
    ld    r25, Z+

    ; Write the selected byte or word result.
    st    X+, r24
    st    X,  r25

    ; P=0 discards native Z advancement. P=1 writes it back to rA.
    sbrs  spec, 0
    rjmp  cluster_a_tail_18
    mov   XL, r0
    ; fall through
```

For `LD8U`, `r25` remains zero. Ordinary loads permit `rD == rA` because the effective address is captured before destination writeback.

#### 9.5.4. Shared postincrement load writeback

```asm
f0_coldmem_post_writeback:
    st    X+, ZL
    st    X,  ZH
    rjmp  cluster_a_tail_18
```

On the RAM path, native `XH` remains zero throughout the load.

For the flash window, `f0_coldmem_flash` keeps the original address in
`r25:r24` and decodes the width once in `r0`. A postincrement writes back
the updated pointer before the reader uses the scratch registers. The
alias check guarantees a distinct destination. The original address still
selects the flash bytes if the pointer wraps to zero. This path needs no
native stack saves around the reader call.

#### 9.5.5. Direct-X unified store path

The complete source is captured before reading the pointer, preserving every source/pointer overlap case. Both source bytes are always captured; a byte store simply leaves the high byte unused. The effective address is then loaded directly into native `X`, and a postincrement store writes the updated `X` back through `Z`:

```asm
f0_coldmem_store:
    ld    r0, X+
    ld    r25, X

    ; Z addresses architectural rA. Load the effective address into X.
    ld    XL, Z+
    ld    XH, Z

    st    X+, r0
    sbrc  spec, 4
    st    X+, r25

    ; P=0 discards X. P=1 writes updated X back high then low.
    sbrs  spec, 0
    rjmp  cluster_a_tail_18
    st    Z,  XH
    st    -Z, XL
    rjmp  cluster_a_tail_18
```

Loading the effective address directly into `X` removes the old address-copy sequence and avoids an extra jump to the shared load writeback helper.

#### 9.5.6. Exact subsystem size

| Component | Words | Bytes |
|---|---:|---:|
| Cadence-slot classification, specifier consume, and restart | 8 | 16 |
| Two register-file pointer decoders | 9 | 18 |
| Load/store branch | 1 | 2 |
| Unified load path including alias and flash checks | 18 | 36 |
| Shared postincrement load writeback | 3 | 6 |
| Flash-window load and optional pointer writeback | 24 | 48 |
| Direct-X unified store path | 12 | 24 |
| **Cold general-pointer subsystem** | **75** | **150** |

The two one-word `F0` veneers occupy four bytes in the fixed executable table but replace trap entries.

#### 9.5.7. Measured latency derivation

All forms pay two seventeen-cycle encoded-byte intervals:

```text
F0 primary -> secondary    17
secondary -> specifier     17
```

The measured final intervals and complete latencies for RAM accesses are

| Operation | Final execution interval | Complete cycles |
|---|---:|---:|
| `LD8U rD,[rA]` | 41 | **75** |
| `LD16 rD,[rA]` | 42 | **76** |
| `ST8 [rA],rS` | 34 | **68** |
| `ST16 [rA],rS` | 35 | **69** |
| `LD8U rD,[rA+]` | 47 | **81** |
| `LD16 rD,[rA+]` | 48 | **82** |
| `ST8 [rA+],rS` | 39 | **73** |
| `ST16 [rA+],rS` | 40 | **74** |

The direct-X store arrangement makes stores faster than corresponding loads and reduces the subsystem by three words relative to the original shared-store design.

## 10. `F1`: bounded 2-word table

Bounds: `secondary < 0x90`, with the dense table ending at `0x78`. `SWAP8`, `GETSP` and `SETSP` (`0x78-0x8F`) are rarely executed (about 200 executions in the whole benchmark suite), so they are handled by the runtime-decoded overflow handler described in Section 30.3 instead of 24 table slots (96 bytes).

| Secondary | Instruction | Entries | Cycles |
|---|---|---:|---:|
| `00-2F` | `MOV rD,rS` excluding pairs where both operands are upper registers | 48 | 37 |
| `30-6F` | `STSP8 [SP+u4],rS` | 64 | 37 |
| `70-77` | `ZEXT8 rD` | 8 | 37 |
| `78-7F` | `SWAP8 rD` | 8 | 48 (overflow handler) |
| `80-87` | `GETSP rD` | 8 | 48 (overflow handler) |
| `88-8F` | `SETSP rS` | 8 | 55 (overflow handler) |

```asm
; MOV rD,rS
movw  dL, srcL
rjmp  cluster_a_tail_17_delay_1

; STSP8 [SP+q],rS
std   Y+q, srcL
rjmp  cluster_a_tail_17

; ZEXT8 rD
clr   dH
rjmp  cluster_a_tail_17_delay_1

; SWAP8 rD
swap  dL
rjmp  cluster_a_tail_17_delay_1

; GETSP rD
movw  dL, Y
rjmp  cluster_a_tail_17_delay_1

; SETSP rS: post-assignment full-range check, no memory access
movw  Y, srcL
rjmp  stack_bounds_check
```

---

## 11. `F2`: bounded 3-word arithmetic and `MOV32` table

Bounds: `secondary < 0x6C`.

| Secondary | Instruction | Entries | Cycles |
|---|---|---:|---:|
| `00-2F` | `ADD rD,rS`, excluding upper/upper pairs | 48 | 38 |
| `30-5F` | `SUB rD,rS`, excluding upper/upper pairs | 48 | 38 |
| `60-6B` | `MOV32 qD,qS`, excluding `q2/q3` to `q2/q3` | 12 | 38 |

```asm
; ADD rD,rS
add   dL, srcL
adc   dH, srcH
rjmp  cluster_a_tail_17

; SUB rD,rS
sub   dL, srcL
sbc   dH, srcH
rjmp  cluster_a_tail_17

; MOV32 qD,qS
movw  dstLo, srcLo
movw  dstHi, srcHi
rjmp  cluster_a_tail_17
```

The twelve `MOV32` entries use the contiguous `QPAIR12` order from `arch.md`.
When both operands are `q2` or `q3`, emit two one-byte upper-register `MOV`
instructions instead; they take 34 cycles total. The table contains 108 slots,
occupies 648 bytes, and retains the three-word natural width.

Full-register `AND`, `OR`, and `XOR` use the runtime-decoded `F9` page. Upper-
register operands use their one-byte primary forms.

## 12. `F3`: bounded 3-word memory and widening-multiply table

Bounds: `secondary < 0x80`, with the dense table ending at `0x40`. The multiply and stack-load operands, and pointer `rA`, are restricted to `r4-r7` where those families require upper registers. `LDSP8U` (`0x40-0x7F`) executes about 400 times in the whole benchmark suite, so it is handled by the runtime-decoded overflow handler described in Section 30.3 instead of 64 table slots (384 bytes).

| Secondary | Instruction | Entries | Cycles |
|---|---|---:|---:|
| `00-0F` | `ST8 [rA],rS`, `rS` in `r0-r3` only | 16 | 38 |
| `10-1F` | `MULU8.W rD,rS` | 16 | 38 |
| `20-2F` | `MULS8.W rD,rS` | 16 | 38 |
| `30-3F` | `MULSU8.W rD,rS` | 16 | 38 |
| `40-7F` | `LDSP8U rD,[SP+u4]` | 64 | 60 (overflow handler) |

```asm
; ST8 [rA],rS
movw  X, aL
st    X, srcL
rjmp  cluster_a_tail_18_delay_1

; MULU8.W rD,rS
mul   dL, srcL
movw  dL, r0
rjmp  cluster_a_tail_18_delay_1

; MULS8.W rD,rS
muls  dL, srcL
movw  dL, r0
rjmp  cluster_a_tail_18_delay_1

; MULSU8.W rD,rS
mulsu dL, srcL
movw  dL, r0
rjmp  cluster_a_tail_18_delay_1

; LDSP8U rD,[SP+q]
ldd   dL, Y+q
clr   dH
rjmp  cluster_a_tail_18_delay_1
```

Stores with an upper-register source use the one-byte primary family. A pointer in a lower register uses `F0 6D dddWaaaP` with `W=0` and `P=0`.

Native `r0:r1` are interpreter scratch, so multiply slots do not restore a zero register. A 32-bit register copy uses `MOV32`; upper-pair copies expand to two one-byte `MOV` instructions.

## 13. `F4`: bounded 3-word table C

Secondaries below `0xB8` use the table. Values `B8-BF` trap.
ADD3 (`C0-FF`) reads both low-bank operands through Z before writing the
upper-bank destination. The register indices are independent and the
instruction takes 55 cycles.

| Secondary | Instruction | Entries | Final cadence |
|---|---|---:|---:|
| `00-3F` | `LDSP16 rD,[SP+u4]` | 64 | 18 |
| `40-7F` | `STSP16 [SP+u4],rS` | 64 | 18 |
| `80-87` | `LSL16.1 rD` | 8 | 17 |
| `88-8F` | `LSR16.1 rD` | 8 | 17 |
| `90-97` | `ASR16.1 rD` | 8 | 17 |
| `98-9F` | `NOT16 rD` | 8 | 17 |
| `A0-A7` | `TST8 rD` | 8 | 18 |
| `A8-AF` | `INC16 rD` | 8 | 17 |
| `B0-B7` | `DEC16 rD` | 8 | 17 |

```asm
; LDSP16 rD,[SP+q]
ldd   dL, Y+q
ldd   dH, Y+q+1
rjmp  cluster_b_tail_18

; STSP16 [SP+q],rS
std   Y+q,   srcL
std   Y+q+1, srcH
rjmp  cluster_b_tail_18

; LSL16.1 rD
lsl   dL
rol   dH
rjmp  cluster_b_tail_17

; LSR16.1 rD
lsr   dH
ror   dL
rjmp  cluster_b_tail_17

; ASR16.1 rD
asr   dH
ror   dL
rjmp  cluster_b_tail_17

; NOT16 rD
com   dL
com   dH
rjmp  cluster_b_tail_17

; TST8 rD
cp    dL, r2
in    flag_tmp, SREG
rjmp  flags_commit_b_18_delay_1

; INC16 rD
add   dL, r3
adc   dH, r2
rjmp  cluster_b_tail_17

; DEC16 rD
sub   dL, r3
sbc   dH, r2
rjmp  cluster_b_tail_17
```

The permanent-one register reduces `INC16` and `DEC16` to two arithmetic instructions plus the final jump. Moving both families from the four-word page to this three-word page saves 32 bytes net.

---

## 14. `F5`: bounded 4-word table A

Bounds: `secondary < 0x60`.

| Secondary | Instruction | Entries | Cycles |
|---|---|---:|---:|
| `00-2F` | `CMP rL,rR` excluding pairs where both operands are upper registers | 48 | 39 |
| `30-3F` | `LD8U rD,[rA]`, `rD` in `r0-r3` only | 16 | 38 |
| `40-4F` | `LD16 rD,[rA]`, `rD` in `r0-r3` only | 16 | 39 |
| `50-5F` | `ST16 [rA],rS`, `rS` in `r0-r3` only | 16 | 39 |

```asm
; CMP rL,rR
cp    lL, rL
cpc   lH, rH
in    flag_tmp, SREG
rjmp  flags_commit_b_18_delay_1

; LD8U rD,[rA]
movw  X, aL
ld    dL, X
clr   dH
rjmp  cluster_b_tail_18

; LD16 rD,[rA]
movw  X, aL
ld    dL, X+
ld    dH, X
rjmp  cluster_b_tail_18

; ST16 [rA],rS
movw  X, aL
st    X+, srcL
st    X, srcH
rjmp  cluster_b_tail_18
```

Forms with data in upper registers use the one-byte primary families. Pointers in lower registers use `F0 6C` for loads or `F0 6D` for stores, with `W` and `P` supplied by `RRSPEC`.

The address is copied to native `X` before a load overwrites its destination, so ordinary loads permit destination/pointer overlap.

## 15. `F6`: bounded 4-word table B

Bounds: `secondary < 0x50`. Pointer `rA` and the operands of `MUL8` are restricted to `r4-r7`.

| Secondary | Instruction | Entries | Final cadence |
|---|---|---:|---:|
| `00-1F` | `ST8 [rA+],rS` | 32 | 18 |
| `20-27` | `BSWAP16 rD` | 8 | 18 |
| `28-2F` | `TST16 rD` | 8 | 18 |
| `30-3F` | `MUL8 rD,rS` | 16 | 18 |
| `40-47` | `SEXT8 rD` | 8 | 18 |
| `48-4F` | `NEG16 rD` | 8 | 18 |

```asm
; ST8 [rA+],rS
movw  X, aL
st    X+, srcL
movw  aL, X
rjmp  cluster_b_tail_18

; BSWAP16 rD
mov   t0, dL
mov   dL, dH
mov   dH, t0
rjmp  cluster_b_tail_18_delay_1

; TST16 rD
cp    dL, r2
cpc   dH, r2
in    flag_tmp, SREG
rjmp  flags_commit_b_18_delay_1

; MUL8 rD,rS
mul   dL, srcL
mov   dL, r0
clr   dH
rjmp  cluster_b_tail_18

; SEXT8 rD
clr   dH
sbrc  dL, 7
dec   dH
rjmp  cluster_b_tail_18_delay_1

; NEG16 rD
neg   dL
adc   dH, r2
neg   dH
rjmp  cluster_b_tail_18_delay_1
```

A postincrement pointer in a lower register uses `F0 6D dddWaaaP` with `W=0` and `P=1`. The three-operation `NEG16` sequence is smaller and faster than a `COM`/add-one formulation.

## 16. `F7` postincrement and arithmetic page

The decoder uses four-word slots through `0x3F` and five-word slots from `0x40` through `0x83`. It preloads the table base minus 64 AVR words before multiplying the secondary by five. The load path restores the table base before multiplying by four. The overflow handler described in Section 30.3 serves `0x84-0x8F` and rejects `0x90-0xFF`. Postincrement pointers use `r4-r7`.

| Secondary | Instruction | Entries | Complete cycles |
|---|---|---:|---|
| `00-1F` | `LD8U rD,[rA+]` | 32 | 51 SRAM / 258 flash for `rA = r6` |
| `20-3F` | `LD16 rD,[rA+]` | 32 | 52 SRAM / 274 flash for `rA = r6` |
| `40-5F` | `ST16 [rA+],rS` | 32 | 40 |
| `60-6F` | `ADD32 qD,qS` | 16 | 38 |
| `70-7F` | `SUB32 qD,qS` | 16 | 38 |
| `80-83` | `LSR32.1 qD` | 4 | 38 |
| `84-87` | `ASR32.1 qD` | 4 | 61 |
| `88-8F` | `BOOL rD` | 8 | 53 |

Each valid load slot copies the original pointer into `X` and compares its high byte with `0x0B`. SRAM loads jump to a continuation shared by all pointer registers for that destination and width. Bits 4:3 of the secondary select one of the four pointer writeback entries inside the `ST16` slots, after the native stores. Flash loads advance the pointer in the reserved alias slot and pass the original address to the shared flash reader.

```asm
; Valid LD8U or LD16 slot
movw  X, aL
cpi   XH, 0x0B
brsh  width_and_pointer_flash_entry
rjmp  width_and_destination_sram_entry

; ST16 [rA+],rS
movw  X, aL
st    X+, srcL
st    X+, srcH
movw  aL, X
rjmp  cluster_c_tail_18

; ADD32 qD,qS
add   d0, src0
adc   d1, src1
adc   d2, src2
adc   d3, src3
rjmp  cluster_c_tail_18

; SUB32 qD,qS
sub   d0, src0
sbc   d1, src1
sbc   d2, src2
sbc   d3, src3
rjmp  cluster_c_tail_18

; LSR32.1 qD
lsr   d3
ror   d2
ror   d1
ror   d0
rjmp  cluster_c_tail_18
```

Postincrement pointers in lower registers use `F0 6C` for loads or `F0 6D` for stores with `P=1`.

Postincrement loads reserve `rD == rA`. A 32-bit register copy uses two `MOV16` operations, and a one-bit left shift uses `ADD32 qD,qD`.

## 17. `F8`: shared runtime CSET decoder

Bounds: `secondary < 0x30`. All other encodings trap before a destination write.
There is no F8 executable table. A 64-byte decoder/dispatch replaces its former
48 five-word entries (480 bytes), saving 416 bytes.

| Secondary | Instruction | Complete cycles |
|---|---|---:|
| `00-07` | `CSET.EQ rD` | 41 |
| `08-0F` | `CSET.NE rD` | 41 |
| `10-17` | `CSET.ULT rD` | 41 |
| `18-1F` | `CSET.UGE rD` | 41 |
| `20-27` | `CSET.SLT rD` | 41 |
| `28-2F` | `CSET.SGE rD` | 41 |

The fixed four-word primary slot clears XH, reads GPIOR0 into r25, selects Z
in native T, and jumps to the shared decoder. Low/middle PC updates occupy
cycles 14/15 before the protected reverse SPI handoff at cycle 17; the
secondary is read on cycle 18 and the high PC carry is completed afterward.

After validation, `SBRC`/`BST` pairs select C for bit 4 or S for bit 5 of the
secondary. `CLR`/`BLD` materializes the selected bit and an `SBRC`/`EOR` pair
applies bit-3 inversion. Each conditional pair costs two cycles on either
path. The low three bits select the register-file address `8 + 2*rD`, and two
indirect stores write the result and a zero high byte. Architectural GPIOR0
and all other guest state are preserved.

The decoder ends with a local copy of standard dispatch, spending sixteen
bytes to avoid a two-cycle jump on every CSET. Complete latency is constant
for all six conditions, eight registers, and true/false outcomes.

Unsigned `ULE` and `UGT` materialization is canonicalized by swapping comparison
operands and selecting `UGE` or `ULT`.

---

## 18. `F9`: dedicated runtime-decoded full-register bitwise page

`F9` is a two-byte instruction family with no secondary executable table:

```text
F9 dddsssoo
```

```text
bits 7:5  destination register index ddd
bits 4:2  source register index sss
bits 1:0  operation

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

### 18.1. Primary-slot entry and 17-cycle secondary cadence

The fixed four-word primary slot contains:

```asm
rjmp  f9_bitop_entry
nop
nop
nop
```

The slot begins on cycle 9 and reaches the dedicated entry on cycle 11. The entry performs the PC increment and pre-clears the high bytes of the two register-file pointers while the secondary byte is still transferring:

```asm
f9_bitop_entry:
    add   r4, r3
    adc   r5, r2
    adc   r6, r2
    mov   XH, r2
    mov   ZH, r2
    cli
    out   SPDR, r2
    in    secondary, SPDR
    sei
```

The `OUT` lands on cycle 17. Clearing both pointer high bytes before the handoff fills the wait for the secondary byte.

The resulting complete family latencies are 49 cycles for `AND`, 50 for `OR`, and 51 for `XOR`.

### 18.2. Runtime register-file pointer decode

Use:

```text
secondary = native r24
X         = destination register-file pointer
Z         = doubled source register index
r0:r1     = original destination value
r25       = source low byte
r31       = source high byte, reusing ZH after the last load
```

Destination decoding:

```asm
    mov   XL, secondary
    swap  XL
    andi  XL, 0x0e       ; bits 7:5 become 2*d
    subi  XL, -8
```

Source decoding:

```asm
    mov   ZL, secondary
    lsr   ZL
    andi  ZL, 0x0e       ; bits 4:2 become 2*s
```

The source loads use displacements 8 and 9 to reach the register file. `LSR ZL` saves operation bit 0 in carry and leaves bit 1 in the secondary byte. The mask and the operand loads preserve carry.

### 18.3. Capture both operands before modifying the destination

```asm
    ld    r0,  X+
    ld    r1,  X
    ldd   r25, Z+8
    ldd   r31, Z+9
```

The complete original destination is captured before any store, so `rD == rS` is valid.

The last source load reuses `ZH` once the source address is dead.

### 18.4. Operation dispatch and shared writeback

```asm
    sbrc  secondary, 1
    rjmp  .Lf9_high_operation

    ; Low operation group: AND=00, OR=01.
    ; Carry is original op bit 0.
    brcc  .Lf9_and

    ; OR
    or    r0, r25
    or    r1, r31
    rjmp  .Lf9_store

.Lf9_and:
    and   r0, r25
    and   r1, r31
    ; fall through

.Lf9_store:
    st    X,  r1
    st    -X, r0
    rjmp  cluster_a_tail_18

.Lf9_high_operation:
    ; High group: XOR=10, TESTAND=11.
    brcs  .Lf9_test
    eor   r0, r25
    eor   r1, r31
    rjmp  .Lf9_store

.Lf9_test:
    ; X still points at the high byte of rD. Compare its doubled
    ; register index with rS in ZL to select byte (d < s) or word.
    and   r0, r25
    and   r1, r31
    subi  r26, 9
    cp    r26, r30
    brsh  .Lf9_test_word
    cp    r0, ZERO
    rjmp  .Lf9_test_commit
.Lf9_test_word:
    cp    r0, ZERO
    cpc   r1, ZERO
.Lf9_test_commit:
    in    PRIMARY_OPCODE, SREG
    rjmp  flags_commit_18

```

Three-bit register indices always select `r0-r7`.

### 18.5. Exact handler size

| Component | Words | Bytes |
|---|---:|---:|
| PC update, pointer-high preclear, and reverse secondary handoff | 9 | 18 |
| Destination pointer decode | 4 | 8 |
| Source index decode and operation-bit extraction | 3 | 6 |
| Four operand loads | 4 | 8 |
| Operation dispatch, three ALU paths, shared writeback, and mask test | 26 | 52 |
| **Dedicated `F9` handler** | **46** | **92** |

The primary slot is part of the fixed 2,048-byte primary table and adds no incremental bytes to this page-specific total.

### 18.6. Reference latencies

The primary slot and pre-handoff work place the speculative following-primary `OUT` exactly on cycle 17. The operation paths then reach Cluster A at different times because `AND`, `OR`, and `XOR` take different selection paths.

| Operation | Complete instruction latency |
|---|---:|
| `AND rD,rS` | **49 cycles** |
| `OR rD,rS` | **50 cycles** |
| `XOR rD,rS` | **51 cycles** |

These totals are measured from entry to the `F9` primary slot through entry to the following primary slot. Upper-register bitwise operations remain one-byte, 17-cycle instructions.

### 18.7. Size summary

The dedicated `F9` handler occupies 36 AVR words / 72 bytes. It requires no secondary executable table, page stub, bounds check, or additional cadence cluster.

---

## 19. `FA`: upper-register immediate and register-count 16-bit shifts

All scalar operands in this page are restricted to `r4-r7`. In the formulas below, `U(rN) = N - 4`.

Valid secondary range: `00-EF`. `F0-FF` is reserved and traps.

The original register-count encodings remain unchanged. Moving them to `C0-EF` would require an additional rejection path or executable trap slots for `F0-FF`, adding code size or latency without improving valid-instruction performance. The new immediate forms therefore use the previously unused range `30-EF`.

### 19.1. Encoding map

| Secondary | Instruction | Encoding details |
|---|---|---|
| `00-0F` | `SHL16V rD,rCount` | bits `3:2` destination, bits `1:0` count register |
| `10-1F` | `LSR16V rD,rCount` | bits `3:2` destination, bits `1:0` count register |
| `20-2F` | `ASR16V rD,rCount` | bits `3:2` destination, bits `1:0` count register |
| `30-6F` | `LSL16I rD,imm4` | `secondary - 0x30`: bits `5:4` destination, bits `3:0` count |
| `70-AF` | `LSR16I rD,imm4` | `secondary - 0x70`: bits `5:4` destination, bits `3:0` count |
| `B0-EF` | `ASR16I rD,imm4` | `secondary - 0xB0`: bits `5:4` destination, bits `3:0` count |
| `F0-FF` | Reserved | trap |

The immediate count is encoded directly in four bits and is therefore in `0-15`. Equivalently:

```text
LSL16I: secondary = 0x30 + (U(rD) << 4) + imm4
LSR16I: secondary = 0x70 + (U(rD) << 4) + imm4
ASR16I: secondary = 0xB0 + (U(rD) << 4) + imm4
```

For register-count forms, the low four bits of `rCount` select a shift count in `0-15`; the count register is preserved. Copying the count before entering the shared body makes `rD == rCount` valid. All six instruction families preserve architectural condition state.

### 19.2. Decoder and table structure

The primary slot preloads the complete AVR word address of the 48-entry register-count forwarding table. The dedicated decoder performs the exact cycle-17 reverse SPI handoff, then selects one of two paths:

```asm
cpi   secondary, 0x30
brlo  register_count

; FA 30-EF immediate form; FA F0-FF selects the final invalid entry.
mov   t0, secondary              ; preserve the low-four-bit count
swap  secondary
andi  secondary, 0x0f           ; high nibble selects a body jump
sbiw  Z, 16                     ; pre-bias forwarding base to jump table
add   ZL, secondary
adc   ZH, ZERO
ijmp

register_count:
; Original FA 00-2F forwarding index: two words per entry.
lsl   secondary
add   ZL, secondary
adc   ZH, ZERO
ijmp
```

The immediate jump table contains twelve direct `RJMP`s—one for each operation/destination body—and a thirteenth invalid entry selected by secondary values `F0-FF`. The register table remains 48 two-word entries:

```asm
; Example: SHL16V r6,r5
mov   r26, VM_R5L
rjmp  fa_shl_r6

; Example: LSR16V r4,r7
mov   r26, VM_R7L
rjmp  fa_lsr_r4

; Example: ASR16V r7,r7
mov   r26, VM_R7L
rjmp  fa_asr_r7
```

The full 16-bit table-address calculations remove any requirement that the immediate jump table and forwarding table remain within one 256-word program-memory page. Register-count forms enter the twelve destination-specialized bodies on cycle 32. Immediate forms enter on cycle 34 because preserving the count, rebiasing `Z`, and performing a full 16-bit add cost two additional cycles.

`SHL16V`/`LSL16I` and `LSR16V`/`LSR16I` use twelve-word bodies; `ASR16V`/`ASR16I` use thirteen-word bodies. The shift-by-eight path reduces counts `8-15` to a byte transfer followed by at most seven single-bit iterations.

### 19.3. Size and latency

```text
Dedicated FA decoder                    20 words /  40 bytes
Immediate body-jump table               13 words /  26 bytes
48 register forwarding entries          96 words / 192 bytes
8 left/logical-right bodies             96 words / 192 bytes
4 arithmetic-right bodies               52 words / 104 bytes
                                                   ---------
Total FA-specific implementation                    554 bytes
Increase over the former variable-only FA page       66 bytes
```

Immediate forms are exactly two cycles slower than the corresponding register-count forms because they enter the shared bodies two cycles later:

| Count | `SHL16V` / `LSR16V` | `ASR16V` | `LSL16I` / `LSR16I` | `ASR16I` |
|---:|---:|---:|---:|---:|
| 0 | 42 | 42 | 44 | 44 |
| 1 | 45 | 45 | 47 | 47 |
| 2 | 50 | 50 | 52 | 52 |
| 3 | 55 | 55 | 57 | 57 |
| 4 | 60 | 60 | 62 | 62 |
| 5 | 65 | 65 | 67 | 67 |
| 6 | 70 | 70 | 72 | 72 |
| 7 | 75 | 75 | 77 | 77 |
| 8 | 44 | 45 | 46 | 47 |
| 9 | 47 | 48 | 49 | 50 |
| 10 | 52 | 53 | 54 | 55 |
| 11 | 57 | 58 | 59 | 60 |
| 12 | 62 | 63 | 64 | 65 |
| 13 | 67 | 68 | 69 | 70 |
| 14 | 72 | 73 | 74 | 75 |
| 15 | 77 | 78 | 79 | 80 |

Use `LSL16I`, `LSR16I`, or `ASR16I` for constant counts in `0-15`. The register-count forms remain available for variable shifts, while the one-byte `.1` forms may be preferable in short sequences.

## 20. `FB-FD`: condition-family prefixes with one shared move table

The three prefixes provide full-register conditional moves while sharing one 64-entry operand-specialized executable table:

| Prefix | Secondary `00-3F` | Secondary `40-7F` | Saved condition bit |
|---:|---|---|---:|
| `FB` | `CMOV.EQ rD,rS` | `CMOV.NE rD,rS` | `Z` |
| `FC` | `CMOV.ULT rD,rS` | `CMOV.UGE rD,rS` | `C` |
| `FD` | `CMOV.SLT rD,rS` | `CMOV.SGE rD,rS` | `S` |

All three prefixes require:

```text
secondary < 0x80
bit 6      invert the selected condition bit
bits 5:3   destination rD
bits 2:0   source rS
```

Semantics:

```text
if selected condition is true:
    rD = rS
else:
    rD is unchanged
```

`CMOV` preserves the architectural condition byte. `rD == rS` is legal and acts as a conditional no-op. Unsigned `ULE` and `UGT` are formed by swapping the operands of the comparison and using `UGE` or `ULT`, respectively.

### 20.1. Prefix setup

The three primary slots share the same secondary decoder. While the secondary byte is in flight, each primary slot loads a one-bit mask identifying its condition family and preloads the word address of the shared table:

```asm
; FB: EQ / NE
ldi   cmask, (1 << SREG_Z)
ldi   ZL, lo8(pm(cmov_table))
ldi   ZH, hi8(pm(cmov_table))
rjmp  cmov_gate

; FC: ULT / UGE
ldi   cmask, (1 << SREG_C)
ldi   ZL, lo8(pm(cmov_table))
ldi   ZH, hi8(pm(cmov_table))
rjmp  cmov_gate

; FD: SLT / SGE
ldi   cmask, (1 << SREG_S)
ldi   ZL, lo8(pm(cmov_table))
ldi   ZH, hi8(pm(cmov_table))
rjmp  cmov_gate
```

A suitable allocation is:

```text
secondary  = AVR r26
cmask      = AVR r27
ctest      = interpreter scratch r25 or r26
Z          = shared-table word address
```

The speculative secondary byte is already in flight when the primary slot is entered. The four shown setup words therefore fill the four-word primary slot exactly. The common gate consumes the secondary byte, advances `PC`, and starts the following transfer.

### 20.2. Common condition gate

The prefix slot reaches the common gate on cycle 14. The gate completes the 24-bit PC increment on cycles 14-16, reads the completed secondary byte on cycle 17, and launches the speculative following-primary transfer with a standard `IN; OUT` handoff on cycle 18:

```asm
cmov_gate:
    add   r4, r3
    adc   r5, r2
    adc   r6, r2
    in    secondary, SPDR
    out   SPDR, r2              ; begin fetching the following primary opcode

    cpi   secondary, 0x80
    brsh  cmov_invalid

    in    ctest, GPIOR0
    sbrc  secondary, 6          ; bit 6 selects the inverse condition
    com   ctest                 ; skip and execute paths are both two cycles
    and   ctest, cmask
    breq  cmov_no_move

    andi  secondary, 0x3F       ; dddsss operand index
    lsl   secondary             ; two AVR words per shared-table entry
    add   ZL, secondary
    adc   ZH, ZERO
    ijmp

cmov_no_move:
    rjmp  cluster_a_tail

cmov_invalid:
    rjmp  invalid_secondary
```

The standard handoff reads `SPDR` before launching the next transfer, so no interrupt masking or SREG save/restore is required. The complete gate is exactly **19 AVR words / 38 bytes**. Complementing all bits of `ctest` is safe because `cmask` immediately discards every bit except the selected architectural condition.

The `AND` intentionally sets native AVR `Z`; the following `BREQ` tests that temporary native result, not architectural `VM_FLAGS`.

### 20.3. Shared 64-entry move table

After masking bit 6, the remaining six bits are the ordinary full-register operand matrix:

```text
bits 5:3  destination rD
bits 2:0  source rS
```

Every table entry is exactly two AVR words:

```asm
cmov_table:
    ; Entry for CMOV r0,r0
    movw  r8,  r8
    rjmp  cmov_tail

    ; Entry for CMOV r0,r1
    movw  r8,  r10
    rjmp  cmov_tail

    ; ...all remaining operand combinations...

    ; Entry for CMOV r7,r7
    movw  r22, r22
    rjmp  cmov_tail
```

The same table is reached from all six architectural conditions. Condition-false execution bypasses it entirely.

### 20.4. Cadence and performance

The condition-false path performs the bounds check and condition gate but avoids fixed-stride table indexing, `IJMP`, and `MOVW`. The condition-true path adds those operations. Neither path restarts the external-flash stream.

| Path | Reference cycles | Notes |
|---|---:|---|
| Condition false | 36 | Goes directly to Cluster A's reverse tail |
| Condition true | 37 | Indexes the shared table and executes `MOVW` |

The shown implementation does not pad the two paths to equal time; it takes 36 cycles when the condition is false and 37 cycles when it is true.
The PC update executes during the secondary-byte transfer window. The gate uses the earliest legal standard handoff, so no additional wait padding is required.

For conditional selection, initialize the destination with the false value and name the true value as the conditional-move source:

```text
MOV       result,falseValue       ; omitted when coalesced
CMP       lhs,rhs
CMOV.cc   result,trueValue
```

The backend may invert the condition and exchange the true and false values to improve register allocation or eliminate the initializing move.

### 20.5. Exact code size

```text
64 shared entries * 2 words * 2 bytes       = 256 bytes
shared 19-word condition gate                =  38 bytes
three-cycle Cluster-A false-path landing       =   4 bytes
                                                ---------
exact incremental code outside primary slots = 298 bytes
```

The three primary slots are included in the fixed 2,048-byte primary table. The false path uses cluster A's shared cadence tail and true table entries use cluster C's shared cadence tail, so no page-local tail or placement allowance is charged here.

## 21. `FE`: bounded 2-word `MUL16` forwarding table

Bounds: `secondary < 0x40`.

```text
bits 5:3  destination rD
bits 2:0  source rS
```

Instruction semantics:

```text
rD = low16(rD * rS)
```

The operation returns the product modulo `2^16`. Signed and unsigned multiplication therefore use the same instruction. The source is preserved unless it aliases the destination, in which case the original operand value is captured before the destination is overwritten. Architectural condition state is preserved.

Every one of the 64 dense entries is exactly two AVR words. The entry copies the selected source into native `X` and jumps to one of eight shared bodies selected by the destination:

```asm
; Example: MUL16 r2,r6
movw  X, r6L
rjmp  fe_mul16_r2

; General forwarding slot
movw  X, srcL
rjmp  fe_mul16_rD
```

Copying the complete source to `X` makes all operand aliases legal, including `MUL16 rD,rD`. Each destination-specific body first copies the original destination to native scratch `tL:tH`, then evaluates only the partial products that contribute to bits `15:0`:

```text
(aL + 256*aH) * (bL + 256*bH) mod 65536
  = aL*bL + 256*(aH*bL + aL*bH) mod 65536
```

The high-byte product `aH*bH` contributes only at bit 16 and above and is omitted.

```asm
; Shared body specialized for architectural destination rD.
; Input:
;   dL:dH  = original destination operand
;   XL:XH  = preserved source operand
; Scratch:
;   tL:tH  = native r30:r31 (`Z`)
;   r1:r0  = native AVR MUL result

fe_mul16_rD:
    movw  r30, dL         ; preserve original aL:aH in Z

    mul   r30, XL          ; aL * bL
    movw  dL, r0          ; low product supplies result bits 15:0

    mul   r31, XL          ; aH * bL
    add   dH, r0          ; only its low byte contributes

    mul   r30, XH          ; aL * bH
    add   dH, r0          ; only its low byte contributes

    rjmp  fe_tail
```

The shared body is exactly eight AVR words and twelve native cycles:

```text
MOVW                    1
MUL + MOVW              3
MUL + ADD               3
MUL + ADD               3
RJMP                    2
                        --
                        12 cycles
```

The two-word forwarding entry adds three native cycles (`MOVW` plus `RJMP`). Including secondary fetch, bounds checking, fixed-stride dispatch, and the page tail, the shown organization completes in **46 cycles**. The latency is independent of operand values and aliasing.

Exact page-specific code size:

```text
64 forwarding entries * 2 words * 2 bytes   = 256 bytes
8 shared bodies * 8 words * 2 bytes         = 128 bytes
                                                ---------
exact page-specific table and bodies            384 bytes
```

The primary slot, shared width-two decoder, invalid path, and Cluster C cadence tail are accounted for globally in Sections 26 and 34 rather than charged again to `FE`.

Native `r0:r1`, `X`, and `Z` are interpreter scratch and may be clobbered. No explicit clearing of native `r1` is required because architectural zero is held in the separate permanent `ZERO` register.

---

## 21.1. `FF`: dedicated floating-point page

FF uses exactly 30 two-word entries for secondaries `00-1D`. The assembler
asserts `ff_table_end - ff_table == 120`. The range check compares against
`(ff_table_end - ff_table) / 4` and rejects every `1E-FF` value before doubling
the index. Z is `pm(ff_table) + 2 * secondary` in AVR program-memory word units;
the full 16-bit add handles a low-byte carry, then `IJMP` selects the entry.
Twenty-two entries use `JMP` directly to far bodies. Each of the eight nearby
FNEG/FABS entries executes the implementation's first instruction and
then `RJMP`s to its continuation. FABS q2/q3 complete their sign change in the
entry and branch straight to the shared sign tail. There are no veneers,
reserved entries, or additional register-dispatch tables.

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

Five setup instructions retain the protected reverse-order secondary
`CLI/OUT/IN/SEI` handoff. The full 24-bit PC increment finishes before it.
That handoff starts the following primary, except FPOLY starts the count.
Direct FNEG/FABS bodies modify only r11/r15/r19/r23. The two-word-table
dispatch needs no delay NOPs in the shared sign tail. Counting from the
decoder's `ff_next_byte_out` as cycle 0, the shortest FABS q2/q3 path is:

| Work | Native cycles |
|---|---:|
| Read completed secondary; SEI; bounds CPI | 1, 2, 3 |
| Taken BRLO; LSL index; ADD/ADC table address | 4-8 |
| IJMP; table ANDI; RJMP to sign tail | 9-13 |
| RJMP to standard dispatch; ADD low PC | 14-16 |
| IN following primary; OUT next byte | 17, 18 |

FNEG and FABS q0/q1 perform three more work cycles, so their final IN/OUT
occur on cycles 20/21. This follows Section 5.1's standard handoff rule;
the preceding protected reverse handoff remains exactly at cycle 17.
Native tests assert these minimum times on both FX and FX-C presets across
consecutive/mixed instructions, PC carries, and all tested Timer1 phases.
A deliberately altered FABS q2 entry bypasses the tail jump and reads on
cycle 15; the timing observer must reject that negative control.
Mixed and consecutive FF streams use the ordinary tail. No
conversion, comparison, or classification specifier transfers remain.

Binary helpers save r20-r23 (q3). Marshalling captures q2 high in r24:r25,
moves q3 into helper B (r18:r21), then q2 low into A low (r22:r23). This
ordering avoids physical overlap. Helpers receive A=q2 and B=q3. Writeback
defines only q2, then restores q3. The generalized binary bridge, sixteen-row
marshalling table, and destination-specific continuations are removed.

Conversion helpers preserve r18-r21 and save/restore r22:r23 (r7).
S16TOF/U16TOF capture r4 before writing q2; FTOS16/FTOU16 write only r4 and
preserve r5. Other conversions replace q2. General source/destination decoding,
specifier validation, helper lookup tables, and dynamic result routing are removed.
FCMP masks the sign bits of the two high bytes in scratch and compares the
remaining bytes in place when the high bytes match. Testing the maximum magnitude against infinity detects any NaN. For
unequal numeric magnitudes, the sign of the operand with greater magnitude
determines the order. Equal numeric magnitudes compare equal for matching
signs or two zeros. The result goes to r20:r21 (r6) after all reads,
preserving q2 and r7. The 57-word handler takes 48–58 cycles on the
instruction benchmark samples. Every FF operation preserves CC in
GPIOR0, interpreter constants, VM stack pointer, and nondestination registers.
Native numerical helpers leave the active SPI transaction open.

LLVM selected pseudos use Q2Only/Q3Only/R4Only/R6Only before allocation.
Arithmetic and q2-to-q2 conversions tie their source/destination. Partial
register operations use read-before-write defs without early clobbers; existing
aliases model q2=r4:r5 and q3=r6:r7. Fixed machine operands remain explicit
through pseudo expansion for liveness and MachineVerifier, then MC lowering
omits them. Before allocation, the fixed-float pass inserts physical operand
copies and result copies around each operation, then recomputes propagated
singleton classes against all remaining uses. This preserves UpperGPR and
subregister constraints while allowing live values to spill or use other pairs.
FNEG/FABS retain unrestricted q-register allocation.
The assembler, emitter, printer, and disassembler use the map above.
The fixed-register FF encoding first appeared in ELF ABI 2. Its instruction
bytes are unchanged in ABI 3. Recompile object files and LTO inputs for the
current linker. The image packer and debugger accept linked executables
from either version. See [versioning](arch.md#74-versioning).

### Compact native math package (`FF 16-1D`)

`interp/native_math.inc` is included beside FPOLY and the embedded floating
helpers. The implementation follows the
[avr-libc fplib sources](https://github.com/vancegroup-mirrors/avr-libc/tree/master/avr-libc/libm/fplib).
FSQRT uses the smaller restoring-square-root variant and shared split/pack
helpers. FMOD uses normalized 24-bit significands and signed exponent
counters. Four direct policy entries share one exponent/mask/reconstruction
rounding engine. Their native scratch never changes architectural CC.

FREMPIO2 adapts `__fp_rempio2`'s flt40_t integer division, then compares the
unrounded remainder with half the divisor to select the nearest multiple.
It adjusts remainder sign and quotient independently for negative arguments,
normalizes, and rounds once. q3's high half is saved/restored; its low half
is the defined r6 result. NaN/infinity produce NaN with quadrant zero.
`D=0xC90FDAA2/2^31` differs from pi/2 by less than 6.078e-11. For |x|<=128,
n<=81, so constant error is below 4.924e-9 before binary32 output rounding.
Public sine, cosine, tangent, and paired sincos unconditionally use this
reducer for every argument. They evaluate the reduced polynomial and apply
the quadrant without dispatching by magnitude or falling back near poles.
Their accuracy follows avr-libc's flt40_t constant across the full input range.
The legacy guest reducer remains available independently through
`__ieee754_rem_pio2f`; the interpreter contains no higher-precision fallback.

FMA follows avr-libc `fma.S`: `__mulsf3x`, load q0 into helper B, clear B's
extension, `__addsf3x_ext`, and `__fp_round`. The shared extended-add entry
already used by FPOLY preserves fractional subnormal accumulators. Its
precision/range remains that of flt40_t, including cancellation and discarded
small-operand limitations; this is not a full-product correctly rounded FMA.
The common fixed binary bridge preserves q3 and writes only q2. q0/q1 are
untouched. Existing FPOLY arithmetic is unchanged.

The linked RelWithDebInfo interpreter occupies 28,516 bytes on FX and FX-C.
The contiguous FF dispatch table contains 30 two-word entries (120 bytes),
with 22 direct jumps and eight nearby sign entries.

### Accelerator validation and timing

The native harness passes 14,488 FF/FPOLY cases on each of FX and FX-C,
including Timer1 interference, all exponent boundaries, random
bit patterns, pi/2 and half-quadrant neighbors, signed zeros, nonfinite inputs,
three-input FMA, both FREMPIO2 outputs, reserved secondaries, PC carries, mixed
fetch streams, CC, guest memory, and both stack pointers. The negative SPI
timing control still rejects its deliberately early read.

The independent sqrt sweep covers all 16,777,216 normalized mantissa/parity
inputs, all 8,388,607 positive subnormals, exponent boundaries, and one million
random bit patterns, observing 0 ULP error. FMOD matches exact reference bits
in the native corpus; the independent runtime reference checks 1,681,134 fmod
cases with zero error. Existing rounding bit-pattern sweeps and all 15
100-digit mpmath accuracy policies retain their tolerances. Trig references
divide exactly by avr-libc's flt40_t pi/2 constant, then evaluate mathematical
sin/cos/tan on the remainder; this independently checks native reduction and
the polynomial error without requiring greater argument precision.
The dense native-reducer scan verifies every binary32 argument in [pi/4,128],
including exact quadrants and remainder signs; maximum absolute error is
3.17470e-8 at input `0x4245EB9C`. Negative inputs follow by symmetry and have
separate instruction-level coverage. Full-range trig uses the same native
reduction, with no guest fallback.

Measured representative complete instruction cycles (not worst-case bounds):

| Instruction | Representative cycles | Observed native-test range |
|---|---:|---:|
| FSQRT | 629 | 92–784 |
| FTRUNC | 376 | 45–406 |
| FFLOOR | 381 | 45–411 |
| FCEIL | 382 | 45–412 |
| FROUND | 389 | 43–404 |
| FMOD | 189 | 105–4,088 |
| FREMPIO2 | 224 | 83–2,153 |
| FMA (retained-product residual) | 464 | 192–570 |

The shared rounding engine occupies 172 bytes including the policy entries.
The [instruction timings](../bench/reference/cycles_instruction.txt) and
[native test](../tests/interp/fpoly.cpp) cover different inputs, so the
observed ranges are sample ranges. FMA's documented flt40_t
cancellation and intermediate-range limits are intentional avr-libc behavior;
no claim of full-product IEEE FMA rounding is made.

# Part I-B — Dispatch and Implementation Strategy

## 21.2. `EC`: dedicated runtime-decoded 16-bit division/remainder

`EC` is a two-byte, table-free instruction family:

```text
EC oo ddd sss
```

```text
bits 7:6  operation
bits 5:3  destination/dividend rD
bits 2:0  preserved source/divisor rS
```

| `oo` | Instruction | Result written to `rD` |
|---:|---|---|
| `00` | `UDIV16 rD,rS` | Unsigned quotient |
| `01` | `UREM16 rD,rS` | Unsigned remainder |
| `10` | `SDIV16 rD,rS` | Signed quotient, truncated toward zero |
| `11` | `SREM16 rD,rS` | Signed remainder with the dividend's sign |

The source register is preserved. `rD == rS` is legal because the handler captures both complete original operands before writing the destination. All four operations preserve `VM_FLAGS`.

Division by zero is deterministic:

```text
DIV16 by zero -> 0xFFFF
REM16 by zero -> original dividend bit pattern
```

The signed overflow case also has deterministic modulo-16-bit behavior:

```text
SDIV16 0x8000,-1 -> 0x8000
SREM16 0x8000,-1 -> 0
```

### 21.1.1. Exact secondary-byte handoff

The primary slot contains one `RJMP` to the dedicated handler. Primary-slot entry occurs on cycle 9 after the `OUT` that started the operand byte, and the handler begins on cycle 11. Five useful one-cycle instructions fill the remaining transfer window:

```asm
add   VM_PCL, ONE
adc   VM_PCM, ZERO
adc   VM_PCH, ZERO
mov   XH, ZERO
mov   ZH, ZERO
cli
out   SPDR, ZERO
in    secondary, SPDR
sei
```

The speculative following-primary `OUT` therefore lands exactly on cycle 17. Division then runs while that following opcode remains buffered, and the handler finishes through a late standard `IN; OUT` Cluster-A tail.

### 21.1.2. Runtime operand decode and scratch allocation

The secondary byte is decoded arithmetically rather than through an executable table:

```text
ZL =     2*ddd    destination/dividend index, accessed at Z+8 and Z+9
XL = 8 + 2*sss    source/divisor register-file address
```

After both architectural operands are captured, the native scratch allocation is:

```text
r24:r25  shifting dividend and quotient
r26:r27  unsigned divisor magnitude
r0:r1    partial remainder
r30      doubled destination register index plus operation metadata
r31      sign scratch, magnitude-width test, then pair-iteration counter
```

The otherwise-unused high bits of `r30` retain the operation state while the divider uses every other scratch byte:

```text
bit 7  signed operation
bit 6  select remainder rather than quotient
bit 5  negate the selected signed result
```

This avoids hardware-stack spills and leaves the VM stack pointer untouched.

### 21.1.3. Dedicated two-way-unrolled restoring cores

After signed operands have been converted to unsigned magnitudes, the handler tests the two high bytes:

```asm
mov   count, dividendH
or    count, divisorH
breq  divrem8
```

A not-taken test costs three cycles on the general path. When both high bytes are zero, the operands use the dedicated eight-bit-magnitude core. This includes promoted `char` and `unsigned char` values as well as any wider integer values whose magnitudes happen to fit in one byte.

Both cores calculate quotient and remainder together and perform two quotient-bit iterations per loop branch.

The sixteen-bit core uses eight loop groups:

```asm
ldi   count, 8
loop16:
    ; quotient bit A
    lsl   quotientL
    rol   quotientH
    rol   remainderL
    rol   remainderH
    cp    remainderL, divisorL
    cpc   remainderH, divisorH
    brlo  no_subtract16_a
    sub   remainderL, divisorL
    sbc   remainderH, divisorH
    ori   quotientL, 1
no_subtract16_a:

    ; quotient bit B: identical sequence
    ...

    dec   count
    brne  loop16
```

The eight-bit core uses four loop groups and omits all high-byte shift, compare, and subtract operations:

```asm
ldi   count, 4
loop8:
    ; quotient bit A
    lsl   quotientL
    rol   remainderL
    cp    remainderL, divisorL
    brlo  no_subtract8_a
    sub   remainderL, divisorL
    ori   quotientL, 1
no_subtract8_a:

    ; quotient bit B: identical sequence
    ...

    dec   count
    brne  loop8
```

The byte core is emitted after the normal store-and-dispatch path. The magnitude test branches forward to it, and the byte core jumps back to common quotient/remainder selection. Consequently, the common true-16-bit path does not pay an extra jump after its loop.

For the sixteen-bit core, each zero quotient bit costs eight arithmetic cycles and each one bit costs two additional cycles. Two-way unrolling reduces loop-control cost from 47 cycles to 23 cycles, saving 24 cycles before the three-cycle width test.

For the eight-bit core, each zero quotient bit costs five arithmetic cycles and each one bit costs one additional cycle. Its four pair-loop controls cost eleven cycles.

### 21.1.4. Exact code size and latency

The complete shared handler occupies exactly:

```text
105 AVR words
210 bytes
```

This is a 29-word / 58-byte increase over the single rolled sixteen-bit core. The increase consists of:

```text
three-word magnitude-width test             3 words /  6 bytes
second sixteen-bit iteration body          10 words / 20 bytes
dedicated two-way-unrolled eight-bit core  16 words / 32 bytes
                                            --------------------
net growth                                 29 words / 58 bytes
```

No executable operand table is required, and the `EC` primary slot remains part of the fixed 2,048-byte primary table.

For a nonzero divisor whose unsigned magnitudes both fit in eight bits, unsigned forms have the exact complete latency:

```text
121 + popcount(unsigned 8-bit quotient) cycles
```

Therefore byte-magnitude `UDIV16` and `UREM16` span **121-129 cycles**.

When either magnitude requires sixteen bits, unsigned forms have the exact complete latency:

```text
218 + 2*popcount(unsigned 16-bit quotient) cycles
```

Therefore true-16-bit `UDIV16` and `UREM16` span **218-250 cycles**.

For signed forms, let:

```text
Nneg       = number of negative input operands, 0-2
neg_result = 1 when the selected quotient/remainder must be negated
Qmag       = unsigned magnitude quotient
```

For byte-sized magnitudes, exact complete latency is:

```text
131 + 2*Nneg + popcount(Qmag) + 4*neg_result cycles
```

Byte-magnitude `SDIV16` spans **131-145 cycles**, and byte-magnitude `SREM16` spans **131-147 cycles**.

For true-16-bit magnitudes, exact complete latency is:

```text
228 + 2*Nneg + 2*popcount(Qmag) + 4*neg_result cycles
```

True-16-bit `SDIV16` spans **228-264 cycles**, and true-16-bit `SREM16` spans **228-266 cycles**. Division-by-zero exits take **58 cycles** for quotient forms and **57 cycles** for remainder forms.

The long arithmetic bodies do not require additional SPI transfers. The fastest nonzero byte-magnitude path still completes well after the prefetched following opcode is available, and every final handoff remains a legal late standard handoff.

---

## 21.3. `ED-EE`: full-register biased-displacement data-space memory

`ED` and `EE` are three-byte, table-free families:

```text
ED dddWaaa0 off8    load
EE dddWaaa0 off8    store
```

```text
bits 7:5  ddd  data register rD/rS
bit  4    W    width: 0=byte, 1=word
bits 3:1  aaa  pointer register rA
bit  0         reserved and required to be zero
disp = unsigned(off8) - 32
```

All eight data registers and all eight pointer registers are representable. The
displacement range is `-32..+223`; zero is encoded as `0x20`. The pointer is
not modified. The handler captures the original base before any destination
writeback and captures store data before memory writeback, so `rD == rA` and
`rS == rA` are both legal. `VM_FLAGS` is preserved.

### 21.3.1. Primary slots and first handoff

The primary slot must advance `VM_PC` by **two** bytes, from the primary opcode
to the third-byte biased offset. The final cadence tail later advances once
more from the offset to the following primary opcode. Advancing by only one
byte leaves `VM_PC` one byte behind the sequential SPI stream and breaks any
following PC-relative instruction or call.

Native `r25` temporarily supplies the constant two. The original primary opcode
remains in native `r24`, so bit 1 can classify `ED` versus `EE` after the
out-of-line jump:

```asm
; ED load and EE store use the same four-word slot shape.
ldi   spec, 2
add   VM_PCL, spec
adc   VM_PCM, ZERO
rjmp  displaced_memory_entry
```

Each slot fills the fixed four-word primary width exactly. The common entry
finishes the 24-bit `+2` carry chain, copies opcode bit 1 to native `SREG.T`
(`ED` load = 0, `EE` store = 1), clears native `XH`, consumes the specifier on
cycle 17, and starts the offset byte with the standard cycle-18 handoff:

```asm
displaced_memory_entry:
    adc   VM_PCH, ZERO
    bst   PRIMARY_OPCODE, 1
    clr   XH
    in    spec, SPDR
    out   SPDR, ZERO
```

No `CLR ZH` is needed because both bytes of native `Z` are overwritten while
capturing the architectural base address. Replacing that unnecessary clear
with `BST` preserves the original cadence, handler size, and 54/55-cycle
latencies.

### 21.3.2. Decode and bias during the offset transfer

The handler retains the specifier in native `r25`. It rejects bit 0, decodes
`aaa` into native `X`, loads the original architectural base directly into
native `Z`, then decodes `ddd` back into `X`:

```asm
    sbrc  spec, 0
    rjmp  invalid_secondary_instruction_func

    mov   XL, spec
    andi  XL, 0x0e
    subi  XL, -8
    ld    ZL, X+
    ld    ZH, X

    mov   XL, spec
    swap  XL
    andi  XL, 0x0e
    subi  XL, -8
```

The fixed negative bias is independent of the offset byte and therefore fits
inside the same transfer window:

```asm
    sbiw  Z, 32
    cli
    out   SPDR, ZERO            ; exact cycle 35
    in    offset, SPDR
    sei
```

The `OUT` is exactly seventeen cycles after the offset transfer began. This is
the key optimization: the two-cycle bias subtraction is fully hidden rather
than extending the final memory path.

### 21.3.3. Shared byte/word bodies

```asm
    add   ZL, offset
    adc   ZH, ZERO
    brts  displaced_store

displaced_load:
    ld    r0, Z+
    clr   r1
    sbrc  spec, 4
    ld    r1, Z
    st    X+, r0
    st    X,  r1
    rjmp  cluster_a_tail_18

displaced_store:
    ld    r0, X+
    ld    r1, X
    st    Z+, r0
    sbrc  spec, 4
    st    Z,  r1
    rjmp  cluster_a_tail_18
```

The byte paths use the two-cycle skip over the optional high-byte memory
operation. Loads clear the destination high byte. Stores capture both source
bytes so one compact shared body handles both widths.

### 21.3.4. Exact size and latency

The complete shared handler occupies exactly:

```text
37 AVR words
74 bytes
```

The `ED` and `EE` primary slots replace reserved entries inside the fixed
2,048-byte primary table, so they add no table bytes. No executable secondary
table is required.

| Operation | Complete latency |
|---|---:|
| `LD8U rD,[rA+disp]` | **54 cycles** |
| `ST8 [rA+disp],rS` | **54 cycles** |
| `LD16 rD,[rA+disp]` | **55 cycles** |
| `ST16 [rA+disp],rS` | **55 cycles** |

The ordinary `P=0` forms in `F0 6C-6D` remain implemented and architecturally
valid during this transition. Assemblers should prefer one-byte or dense
upper-pointer forms first, then `ED`/`EE` with `off8=0x20`; the cold ordinary
forms are slower duplicate encodings. The cold postincrement forms remain the
fallback for lower-register pointers.

## 22. Primary dispatch organization and locality

The primary dispatch table uses a **four-word, eight-byte stride**:

```text
256 * 8 bytes = 2048 bytes
```

The code-size accounting region begins at `primary_table`, and `primary_table` is aligned to **256 AVR words / 512 bytes**. Because the table-base word address therefore has a zero low byte, primary dispatch adds only the high byte of the table base after multiplying the opcode by four:

```asm
mul   primary, PRIMARY_SLOT_WORDS     ; PRIMARY_SLOT_WORDS = 4
movw  Z, r0
subi  ZH, -hi8(pm(primary_table))     ; low base byte is known zero
ijmp
```

This saves one AVR word and one native cycle relative to a general unaligned-base `SUBI`/`SBCI` pair. The saved cycle is normally cadence slack rather than a reduction below the 18-cycle external-flash byte cadence. Alignment padding before `primary_table` is outside the code-size accounting region by definition.

A primary slot has one of two forms:

```asm
; Complete direct handler: at most three operation words plus the final jump.
operation_word_1
operation_word_2
operation_word_3
rjmp  cluster_a_tail
```

or:

```asm
; Multi-byte, control, or page-prefix setup.
setup_word_1
setup_word_2
setup_word_3
rjmp  out_of_line_continuation
```

Fewer than three setup or operation words leave harmless padding. The speculative byte following the primary opcode is already in flight when the slot is entered. Out-of-line continuations consume that byte, advance `PC`, start the next transfer, and perform the remaining work. Therefore the forwarding `RJMP` normally occupies cycles that would otherwise be transfer-wait padding rather than extending the encoded-byte cadence.

### 22.1. Direct one-byte families

Every one-byte handler from `00-BF` fits in four words including its final `RJMP`:

| Family | Native words before tail | Total slot words | Result |
|---|---:|---:|---|
| `MOV` | 1 | 2 | fits |
| `ADD`, `SUB`, `AND`, `OR`, `XOR` | 2 | 3 | fits |
| `CMP` | 3 | 4 | exact fit |
| `LD8U` | 3 | 4 | exact fit |
| `ST8` | 2 | 3 | fits |
| `LD16`, `ST16` | 3 | 4 | exact fit |
| `PUSH16`, `POP16` | at most 3 | at most 4 | fits |

For example:

```asm
; LD8U rD,[rA] -- exact four-word slot
movw  X, aL
ld    dL, X
clr   dH
rjmp  cluster_a_tail_18_delay_1
```

The exact-fit families cannot carry local delay padding. Their final `RJMP` selects an appropriate shared 17- or 18-cycle cadence tail, which is already included in the shared-tail allowance.

### 22.2. Immediate and control primaries

The `C0-CF` immediate families do not require sixteen fully duplicated continuation bodies. A size-efficient implementation preloads an operation-stub address or an exact native register-file address in the four-word primary slot, then uses one family-shared operand-fetch continuation. The continuation consumes the immediate byte or bytes, starts the following transfer, and enters a short destination-specialized operation stub.

One size-efficient organization is:

```asm
; Primary slot: one of four destination-specialized entries
ldi   ZL, lo8(pm(ldi8_cD_apply))
ldi   ZH, hi8(pm(ldi8_cD_apply))
nop                               ; retiming padding
rjmp  fetch_imm8_then_ijmp

; Shared continuation
fetch_imm8_then_ijmp:
    add   r4, r3
    adc   r5, r2
    cli
    out   SPDR, r2                 ; cycle 17
    in    t0, SPDR
    sei
    adc   r6, r2
    ijmp

ldi8_cD_apply:
    mov   dL, t0
    clr   dH
    rjmp  immediate_result_tail_reverse_delay_3
```

`LDI16` uses two reverse handoffs and writes the little-endian pair with `MOVW`. `ADDI.S8` and `CMPI.S8` share the signed-immediate fetch path and use separate destination-specialized apply stubs.

The `C0-CF` continuation and apply-stub block occupies **170 bytes**. Its complete latencies are:

| Family | Cycles |
|---|---:|
| `LDI8 rD,imm8` | 34 |
| `LDI16 rD,imm16` | 51 |
| `ADDI.S8 rD,simm8` | 35 |
| `CMPI.S8 rL,simm8` | 35 |

The extra `RJMP`/`IJMP` work is hidden inside the operand-transfer windows except where reflected in those exact totals.

The reference handlers use the operand-transfer window for the `D0-D7` two-byte branch, `ADJSP`, and `SYS` forms as described in Section 30. The `E0-E3` handlers use their additional transfer slack to reach the listed latencies.

The one-byte indirect-control and return forms can share the seek/restart handler. In the measured implementation they take 110 cycles for `JMPP`, 119 for checked `CALLP`, and 110 for `RET`. CALLP adds two post-push check cycles to its former 117-cycle path. The shared restart cycle comes from enforcing the 18-cycle command-to-address transmit cadence in the shared stream-restart routine.

### 22.3. Secondary prefixes

The primary slots for `F2`, `F3`, `F5`, and `F6` preload three page-specific values:

```text
entry limit
word-address low byte of the table
word-address high byte of the table
```

and use the fourth word to branch to a tiny page stub. The page stub loads the slot multiplier and enters one generic bounded-page decoder:

```asm
; Primary prefix slot
ldi   page_limit, ENTRY_COUNT
ldi   ZL, lo8(pm(page_table))
ldi   ZH, hi8(pm(page_table))
rjmp  page_stub

page_stub:
    ldi   page_multiplier, SLOT_WORDS
    rjmp  bounded_page_decode
```

The generic decoder consumes the secondary byte, starts the following transfer, checks the loaded limit, multiplies by the loaded slot width, adds the preloaded table base, and performs one `IJMP`.

The generic decoder and its two-word stubs for slot widths three and four occupy 34 bytes. `F1` and `FE` share a 28-byte width-two decoder. `F0`, `F4`, and `F7` use dedicated bounded decoders, with the `F7` decoder selecting between the two slot widths described in Section 16. The 64-byte `F8` decoder/dispatch, the 40-byte `FA` shift decoder, the `F9` and `FF` runtime decoders, and the `FB-FD` condition gate are separate.

The generic and `F7` decoders use the standard cycle-17/18 `IN; OUT` handoff. The shared width-two and `F8` decoders use the exact cycle-17 reverse handoff. PC updates occupy transfer slack. The example physical layout places executable tables and shared bodies in the `RJMP`-reachable clusters described in Section 26.

### 22.4. Reference latency summary

| Instruction class | Reference complete latency |
|---|---|
| `00-BF` direct one-byte instructions | Selected 17- or 18-cycle cadence; checked `PUSH16` takes 19 cycles (Sections 5 and 27) |
| `C0-CF` immediate instructions | 34 / 51 / 35 / 35 by family |
| `D0-D7` branch/`ADJSP`/`SYS` | Exact values in Section 30 |
| `E0-E3` multi-byte direct control | 135 for JMP16, 136 for CALL16, 149 for far forms |
| `E4-EB` `JMPP`/`CALLP` | 110 / 119 |
| `EC` 16-bit division/remainder | 57-266 cycles, with formulas in Section 21.2 |
| `ED-EE` displaced memory | 54 cycles byte; 55 cycles word |
| `EF` `RET` | 110 |
| `F0-F7` dense pages | Fast forms use their page cadence; measured cold forms span 53-352 cycles by family |
| `F8` shared CSET decoder | 41 cycles |
| `F9` runtime bitwise page | AND 49, OR 50, XOR 51, TESTAND 54 cycles |
| `FA` immediate and register-count shifts | Count-dependent values in Section 19; 42-80 cycles |
| `FB-FD` conditional moves | 36 cycles false / 37 cycles true |
| `FE MUL16` | 46 cycles |
| `FF` floating point | operation- and helper-dependent |

The primary dispatch multiplier is a two-cycle AVR `MUL`.

---

## 23. Two-byte dense-page pipeline

1. Primary dispatch consumes the prefix opcode and starts fetching the secondary byte.
2. `F2`, `F3`, `F5`, and `F6` enter the generic multiplier decoder. `F1` and `FE` enter the shared width-two decoder. `FB-FD` enter the shared condition gate. `EC`, `F0`, `F4`, `F7`, `F8`, `F9`, `FA`, and `FF` have dedicated decoders. The three-byte `ED-EE` families use their own two-handoff decoder.
3. The selected decoder advances `PC`, consumes the secondary byte, and starts speculative fetch of the following primary opcode.
4. A truncated page performs one upper-bound check.
5. A direct dense page calculates the slot's word address and executes one `IJMP`. `F7` selects the stride by secondary range. A condition-false `FB-FD` instruction bypasses its shared table.
6. `EC` dynamically decodes two architectural registers and runs its shared 16-iteration divider. `FF` decodes pair operands and enters an inline handler or the soft-float bridge. `F1-F7` slots perform the operation and `RJMP` to their assigned cluster continuation. `F8` selects the saved flag and destination register at runtime and dispatches locally. `F9` dynamically decodes both architectural-register pointers, performs the selected bitwise operation, and returns through Cluster A. `FA` immediate entries jump directly to shared shift bodies while register-count entries forward through `MOV`/`RJMP` pairs. `FB-FD` use the shared conditional-move table, and `FE` slots forward to shared multiplication bodies.
7. The assigned cluster continuation consumes the speculative following primary byte and resumes primary dispatch.

The dense `F1-F7` slots specialize operands at assembly time. The shared `F7` SRAM-load continuations decode the pointer register for writeback, and the flash continuations decode the destination. `EC`, `F0 69-6D`, `F8`, `F9`, and `FF` decode architectural-register operands at runtime. `FA` uses immediate body jumps plus register-count forwarding entries, `FE` uses forwarding entries, and `FB-FD` share one operand table.

---

## 24. Bounds-check strategy

Use a secondary register in AVR `r16-r31`:

```asm
cp    secondary, page_limit
brsh  secondary_overflow
```

Valid path:

```text
CP                   1 cycle
BRSH not taken       1 cycle
                     -------
                     2 cycles
```

Shared code cost:

```text
CP + BRSH in the generic decoder    2 words
adjacent overflow RJMP              1 word
```

Pages using the generic decoder share the comparison and overflow branch. The three-word pages share one multiplier stub and the four-word pages share another. The generic and shared width-two decoders occupy 62 bytes combined.

For two- through four-word pages, these two valid-path cycles can replace cadence padding. For larger pages, the check remains worthwhile even if it contributes to a small overrun: omitting the unused table tail saves hundreds or thousands of bytes.

The nine bounded-table pages check the upper bound in their respective decoders. `F8` checks `secondary < 0x30` in its dedicated decoder. `FB-FD` use `secondary < 0x80`; bit 6 selects the inverse condition and bits 5:0 index the shared table. `F9` needs no register-field bounds check because each operand is a three-bit index; operation value `11` tests the masked result. `FE` uses `secondary < 0x40`. The duplicate upper-register combinations removed from `F1`, `F2`, and `F5`, together with the contiguous `MOV32` additions in `F2`, leave each valid range contiguous.

---

## 25. Fixed-stride address calculation

```text
slotAddressWords = tableBaseWords + secondary * slotWords
```

### 25.1. Generic multiplier decoder

`F2`, `F3`, `F5`, and `F6` use two two-word width stubs and one generic multiplier decoder. With cycle-9 primary entry, the setup/stub path reaches the secondary-byte `IN` on cycle 17 and the following-primary `OUT` on cycle 18:

```asm
bounded_page_decode:
    in    secondary, SPDR
    out   SPDR, ZERO

    add   r4, r3
    adc   r5, r2
    adc   r6, r2

    cp    secondary, page_limit
    brsh  secondary_overflow

    mul   secondary, page_multiplier
    add   ZL, r0
    adc   ZH, r1
    ijmp

secondary_overflow:
    rjmp  secondary_overflow_dispatch
```

Reading `SPDR` before the new `OUT` makes this a standard handoff; it needs no interrupt mask or SREG wrapper. The two width stubs, decoder, and trap and overflow landings occupy **17 words / 34 bytes**.

### 25.2. Shared two-word decoder

`F1` and `FE` bypass a multiplier-loading stub and share a dedicated two-word decoder. Their primary slots jump directly to this path on cycle 14:

```asm
bounded_width_2_decode:
    add   r4, r3
    adc   r5, r2
    cli
    out   SPDR, ZERO             ; exact cycle 17
    in    secondary, SPDR
    sei
    adc   r6, r2

    cp    secondary, page_limit
    brsh  secondary_overflow

    add   ZL, secondary
    adc   ZH, ZERO
    add   ZL, secondary
    adc   ZH, ZERO
    ijmp
```

The two complete 16-bit additions form the slot's word address and preserve carry into the high byte. This decoder occupies **14 words / 28 bytes**.

### 25.3. Dedicated `FA` shift decoder

`FA` uses the cycle-17 reverse handoff shown in Section 19 rather than the shared width-two bounds decoder. A single threshold distinguishes the unchanged register encodings `00-2F` from immediate encodings `30-EF`; the immediate jump table itself maps `F0-FF` to the invalid-secondary trap. Register-count forms enter a shared shift body on cycle 32; immediate forms enter on cycle 34. The decoder occupies **20 words / 40 bytes**.

## 26. Single-section physical layout and jump relaxation

### 26.1. Measurement origin and alignment

The code-size accounting region begins at a 256-word-aligned `primary_table`. Alignment padding before that symbol is outside the reported implementation size. No interior block requires alignment greater than one AVR word.

For the checked `PUSH16` change, the measured core-layout span from `primary_table` through `fe_mul16_bodies_end` grows from **13,742 to 13,746 bytes (+4)**. These actual endpoints include the early `FF` handlers placed in that span; the non-floating estimates below use their own stated scope. The complete linked interpreter `.text`, including vectors, startup, services, and floating routines, grows from **28,160 to 28,164 bytes (+4)**.

The primary table stays at byte address `0x0200` with 256 four-word slots. The old one-word `NOP` beside `cluster_tail_18` is replaced by the two-word `CPI`/`BRLO` check and the one-word native fatal loop: three words replace one, for a net two words. The delay-one label aliases Cluster A's existing `NOP`; there is no added shim, duplicate dispatch, or RAM allocation. Subsequent physical block boundaries shift by two AVR words; their widths, order, and alignment requirements are unchanged. The measured core endpoint moves from `0x37AE` to `0x37B2`. All assembly width assertions and linker `RJMP`/`RCALL` range checks pass unchanged, including the redirected delay-one callers.

The companion CALL/ADJSP/SETSP checks add **20 bytes**, moving the core span from **13,746 to 13,766 bytes** (`0x0200..0x37C6`) and complete linked `.text` from **28,164 to 28,184 bytes**. Both primary and F1 table widths remain unchanged (2,048 and 576 bytes). Two one-word fatal forwarding landings satisfy local conditional-branch reach; all native branch, RJMP/RCALL, slot-width, and cadence-cluster assertions pass. No RAM is allocated.

| Component | Net bytes added |
|---|---:|
| Existing fatal loop and PUSH16 lower check | 0 |
| Shared full-range upper comparison for SETSP/ADJSP | 8 |
| ADJSP routing, removing four-cycle padding | -4 |
| CALL8 check, removing three-cycle padding | 2 |
| CALL16 check, one-word skip and adjusted JMP wait | 4 |
| CALLF check, shortening its wait | 2 |
| CALLP shared check | 4 |
| Two local fatal forwarding landings | 4 |
| Eight SETSP forwarding slots | 0 |
| **Total** | **20** |

### 26.2. Reference order and estimated word ranges

The following reference layout estimates the original fixed-width table arrangement, before the trailing families moved to runtime handlers and the `F7` load slots shrank. It illustrates the placement constraints that keep major static transfers in range. Section 33 gives the current executable table sizes. Implementations keep all static transfers in range and avoid interior power-of-two alignment gaps.

| Order | Block | Start word | End word, exclusive | Words | Bytes |
|---:|---|---:|---:|---:|---:|
| 1 | Four-word primary table | 0 | 1024 | 1024 | 2048 |
| 2 | Shared `ED-EE` biased-displacement handler | 1024 | 1061 | 37 | 74 |
| 3 | Dedicated `EC` 16-bit division/remainder handler | 1061 | 1168 | 107 | 214 |
| 4 | Dedicated `F9` handler | 1168 | 1207 | 39 | 78 |
| 5 | Dedicated `FA` shift decoder | 1207 | 1227 | 20 | 40 |
| 6 | Shared width-two decoder | 1227 | 1241 | 14 | 28 |
| 7 | Generic decoder and four width stubs | 1241 | 1261 | 20 | 40 |
| 8 | Shared `FB-FD` condition gate | 1261 | 1280 | 19 | 38 |
| 9 | Primary continuations, primary tails, `SYS` table, seek/restart, local delays, and traps | 1280 | 1936 | 656 | 1312 |
| 10 | Cluster-A false-path landing and cadence cluster | 1936 | 1962 | 26 | 52 |
| 11 | Local F0 trap plus `F0` veneer table | 1962 | 2073 | 111 | 222 |
| 12 | `F0` immediate, stack, absolute, and program-space bodies | 2073 | 2824 | 751 | 1502 |
| 13 | Program-memory string/comparison SYS subsystem | 2824 | 2952 | 128 | 256 |
| 14 | Data-memory string/comparison SYS subsystem | 2952 | 3023 | 71 | 142 |
| 15 | Shared `F0` cold-32 subsystem | 3023 | 3086 | 63 | 126 |
| 16 | Shared `F0` cold general-pointer subsystem | 3086 | 3132 | 46 | 92 |
| 17 | `F1` table | 3132 | 3420 | 288 | 576 |
| 18 | `F2` table | 3420 | 3744 | 324 | 648 |
| 19 | `F3` table | 3744 | 4128 | 384 | 768 |
| 20 | Cluster B and two local trap shims | 4128 | 4155 | 27 | 54 |
| 21 | `F4` table | 4155 | 4707 | 552 | 1104 |
| 22 | `F5` table | 4707 | 5091 | 384 | 768 |
| 23 | `F6` table | 5091 | 5411 | 320 | 640 |
| 24 | `F7` table | 5411 | 6131 | 720 | 1440 |
| 25 | Cluster C and local trap shim | 6131 | 6155 | 24 | 48 |
| 26 | `F8` table | 6155 | 6395 | 240 | 480 |
| 27 | `FA` immediate body-jump table | 6395 | 6408 | 13 | 26 |
| 28 | `FA` register forwarding table | 6408 | 6504 | 96 | 192 |
| 29 | Twelve shared `FA` shift bodies | 6504 | 6652 | 148 | 296 |
| 30 | Shared `FB-FD` move table | 6652 | 6780 | 128 | 256 |
| 31 | `FE` forwarding table | 6780 | 6908 | 128 | 256 |
| 32 | Eight `FE` multiplication bodies | 6908 | 6972 | 64 | 128 |
|  | **Non-floating reference end** |  | **6972** | **6972** | **13,944** |

The `FF` decoder, bridge, inline floating handlers, and linked soft-float routines are not included in this non-floating endpoint until measured. Startup-only helpers and startup code are also excluded.

### 26.3. Exact shared cadence-tail sequences

The shown cadence tails implement 17- and 18-cycle schedules. Checked `PUSH16` falls directly into the standard body for a 19-cycle schedule.

#### Reverse-order 17-cycle tail

```asm
cluster_tail_17_delay_1:
    nop
cluster_tail_17:
    add   r4, r3
    adc   r5, r2
    adc   r6, r2
    cli
    out   SPDR, r2
    in    primary, SPDR
    sei
    mul   primary, r7
    movw  r30, r0
    subi  r31, hi8(-(pm(primary_table)))
    ijmp
```

The tail body remains eleven words; the optional one-cycle delay makes the complete reverse region twelve words.

#### Standard 18-cycle tail

```asm
cluster_tail_18_delay_2:
    rjmp  cluster_tail_18
stack_overflow_func:
    rjmp  stack_overflow_func
stack_bounds_check:
    ldi   r25, hi8(VM_SP_INITIAL_VALUE)
    cpi   VM_SPL, lo8(VM_SP_INITIAL_VALUE+1) ; compare SP with 0x0A01
    cpc   VM_SPH, r25
    brsh  stack_overflow_func               ; reject SP > 0x0A00
push16_stack_check:
    cpi   VM_SPH, hi8(data_stack)  ; YH < 0x09 is fatal after the stores
    brlo  stack_overflow_func
cluster_tail_18:
    add   r4, r3
    in    primary, SPDR
    out   SPDR, r2
    adc   r5, r2
    adc   r6, r2
    mul   primary, r7
    movw  r30, r0
    subi  r31, hi8(-(pm(primary_table)))
    ijmp
```

The standard tail body remains nine words. A one-word `RJMP` provides a two-cycle delay without two `NOP` words.

The primary `cluster_tail_18_delay_1` label now aliases the existing Cluster A one-cycle landing immediately below. Its callers still execute one `NOP` and the same eleven-cycle standard dispatch body. No unrelated hot path gains cycles, and no dispatch body is duplicated.

#### Checked `PUSH16` schedule and safety policy

All eight `B0-B7` slots retain their one-byte encodings, operand specialization, and four-word stride:

```asm
    st    -Y, srch
    st    -Y, srcl
    rjmp  push16_stack_check
    nop                         ; unreachable slot padding
```

On the valid path, measured by the instruction benchmark and native emulator boundary tests:

| Work | Cycles relative to preceding SPI `OUT` |
|---|---:|
| Primary-slot entry; `ST -Y, high` | 9-10 |
| `ST -Y, low` | 11-12 |
| `RJMP push16_stack_check` | 13-14 |
| `CPI YH, 0x09` | 15 |
| `BRLO` not taken | 16 |
| Standard tail `ADD VM_PCL,ONE`; `IN SPDR`; `OUT SPDR` | 17, 18, 19 |
| Remaining standard dispatch work | 20-27 |
| Next primary-slot entry | 28 |

The complete entry-to-entry latency is **28 - 9 = 19 cycles**, versus the measured former 18 cycles. The shared check replaces the old one-cycle landing with two useful cycles. `POP16` still measures 18 cycles.

This is an interpreter safety policy: `PUSH16` still decrements SP by two and stores the value. After the stores, `YH < 0x09` enters the distinct native self-loop `stack_overflow_func`, before any following guest instruction executes. Starting from a valid SP, the high-byte comparison detects the first downward overflow; it needs no full-width comparison. `SP=0x0902` becomes `0x0900` and continues. `SP=0x0901` writes high to `0x0900`, low to `0x08FF`, then traps with SP `0x08FF`; `SP=0x0900` writes to `0x08FF/0x08FE`, then traps with SP `0x08FE`.

The first overflow may therefore modify the framebuffer. This is intentionally a low-overhead fail-stop check, not memory protection. The trap does not recover, use either stack, allocate RAM, or execute another AVM instruction. The check changes native `SREG` but never writes architectural `VM_FLAGS` in `GPIOR0`; no native flag save/restore is needed. Calls, ADJSP, and SETSP use the same fatal target as described below. POP16 and RET retain their existing behavior; this policy does not add underflow checks.

#### Checked ADJSP, calls, and SETSP policy

The conventional stack occupies `0x0900..0x09FF`, with valid empty SP `0x0A00`. These are reference-interpreter fail-stop policies; opcode encodings, instruction lengths, signed displacement arithmetic, and three-byte return records are unchanged. SETSP must assign within the inclusive interval `0x0900 <= SP <= 0x0A00`. ADJSP validates that same interval after signed arithmetic. Positive ADJSP formerly could create an above-stack SP; the full-range check now rejects it with **zero added cycles**, using the shared SETSP validator.

The full validator compares SP against exclusive upper bound `0x0A01` using `LDI/CPI/CPC/BRSH`, then falls through to PUSH16's existing `CPI YH,0x09` / `BRLO`. It takes six valid-path cycles and preserves all guest registers and GPIOR0. SETSP's eight two-word F1 entries still perform operand-specialized `MOVW Y,src` plus `RJMP`, now to this validator. Assignment precedes validation, but no memory access occurs, and a failure traps before the following guest instruction. SP `0x0900`, `0x0901`, `0x0980`, `0x09FF`, and `0x0A00` succeed; `0x0000`, `0x0800`, `0x08FF`, `0x0A01`, `0x0AFF`, and `0xFFFF` trap.

ADJSP retains its cycle-17 reverse operand handoff. Signed ADD/ADC execute at cycles 23-24, followed by RJMP at 25-26, validation at 27-32, and standard tail ADD/IN/OUT at 33/34/35. The following primary entry is cycle 44: **44 - 9 = 35 cycles**. Replacing four padding cycles and the slower reverse dispatch tail pays for both checks. From `0x0910`, ADJSP -16 reaches `0x0900` and continues; from `0x090F`, it reaches `0x08FF` and traps. Positive adjustment to `0x0A00` succeeds; to `0x0A01` traps. ADJSP performs no memory writes.

Every call stores its complete return record first (`ST -Y,PCH`, `ST -Y,PCM`, `ST -Y,PCL`), then checks `YH < 0x09` before target installation or seek/restart. The checks use native SREG freely and never write architectural VM_FLAGS/GPIOR0. From SP `0x0903`, a call reaches `0x0900`, executes its callee, and RET restores SP and nextPC. From `0x0902`, the last store writes `0x08FF`, then traps before the callee executes. Starting at `0x0900` may write all three bytes below the boundary; this accepted post-write policy provides no restoration or recovery.

- **CALL8:** moves the nextPC increment and three stores into the rel8 transfer window. Entry is cycle 14; nextPC ADD/ADC/ADC run at 14-16, stores at 17-22, and CPI/BRLO at 23-24. The operand IN at 25 safely follows transfer completion. Removing the old three-cycle delay pays for the two-cycle check and saves one cycle overall. Target arithmetic still follows return-record construction.
- **CALL16:** replaces the call/jump selector's two-word JMP with one-word RJMP, shortening the call skip by one cycle. Stores run at 26-31 and validation at 32-33, before the shared CLR/IN at 34/35. One check cycle remains exposed. The JMP16 wait grows from three to four cycles to compensate its shorter selector and retain its cadence; taken conditional branches enter the unchanged signed-displacement suffix directly.
- **CALLF:** replaces its post-store four-cycle wait with CPI/BRLO plus a two-cycle delay. The subsequent target-byte handoff and full 150-cycle cadence stay unchanged.
- **CALLP:** all four one-byte operand-specialized slots share the post-store CPI/BRLO, before copying the preserved 24-bit target into VM_PC. Both check cycles are exposed. JMPP bypasses the nearby fatal shim and retains its original path.

Exact before/after measurements use the repository's 1,018-case instruction benchmark and focused native-emulator boundary tests:

| Instruction | Before | Checked | Delta |
|---|---:|---:|---:|
| ADJSP, either sign (valid) | 35 | 35 | 0 |
| CALL8 | 128 | 127 | -1 |
| CALL16 | 135 | 136 | +1 |
| CALLF | 150 | 150 | 0 |
| CALLP, all q0-q3 | 117 | 119 | +2 |
| SETSP, all r0-r7 | 37 | 40 | +3 |
| PUSH16 | 19 | 19 | 0 |
| POP16 | 18 | 18 | 0 |
| JMP8 | 122 | 122 | 0 |
| JMP16 | 135 | 135 | 0 |
| JMPF | 150 | 150 | 0 |
| JMPP | 110 | 110 | 0 |
| RET | 110 | 110 | 0 |

Only SETSP/CALL8/CALL16/CALLP change among the 1,018 benchmark rows. The focused 1,133-case suite repeats all eight C/Z/S combinations, all call encodings, exact floors and first/deeper overflows, return-record canaries and byte order, real callee/RET execution, 8/16/24-bit PC carries, and every SETSP source with all required valid/invalid inputs. It also proves assignment/adjustment leave guest memory unchanged and the fatal loop preserves SP, guest registers, memory, flags, and native SP while executing no following guest instruction.

#### Cluster A commit arrangement

```asm
cluster_a_tail_18_delay_2:
    rjmp  cluster_a_tail_18
flags_commit_a_18_delay_1:
    out   GPIOR0, flag_tmp
cluster_a_tail_18_delay_1:
cluster_tail_18_delay_1:
    nop
cluster_a_tail_18:
    ; nine-word standard body
```

Together with the twelve-word reverse region, Cluster A occupies 24 words.

#### Cluster B commit arrangement

```asm
flags_commit_b_18_delay_2:
    out   GPIOR0, flag_tmp
cluster_b_tail_18_delay_2:
    rjmp  cluster_b_tail_18
flags_commit_b_18_delay_1:
    out   GPIOR0, flag_tmp
cluster_b_tail_18_delay_1:
    nop
cluster_b_tail_18:
    ; nine-word standard body
```

This supports `TST8` and the longer 16-bit compare/test writers without widening any dense slot. Cluster B occupies 25 words including its reverse region.

#### Cluster C arrangement

```asm
cluster_c_tail_17_delay_1:
    nop
cluster_c_tail_17:
    ; eleven-word reverse body

cluster_c_tail_18_delay_2:
    rjmp  cluster_c_tail_18
cluster_c_tail_18_delay_1:
    nop
cluster_c_tail_18:
    ; nine-word standard body
```

Cluster C occupies 23 words. The cold pointer handlers return through Cluster A, so they require no additional cadence cluster.

### 26.4. Static-transfer reach considerations

AVR `RJMP` and `RCALL` reach `-2048..+2047` words relative to the following instruction. Any layout using these short transfers needs to keep each target within that range.

The reference layout is arranged so that:

- the primary `F9` slot reaches the dedicated `F9` handler directly;
- the `F9` handler reaches Cluster A directly;
- all `F4-F7` entries reach their assigned Cluster B or Cluster C continuation;
- every `FA` immediate jump and register forwarding entry reaches its destination-specific shift body;
- every `FE` forwarding entry reaches its destination-specific multiplication body;
- every `FA` and `FE` shared body reaches Cluster C;
- delay ladders are duplicated locally when a shared `RCALL` delay would exceed range.

A final GNU AVR link is useful for catching out-of-range static transfers. The reference size estimate does not reserve space for automatic trampolines or long-jump expansion.

### 26.5. Conditional-branch relaxation

Short conditional branches inside interpreter handlers target local labels or nearby one-word `RJMP` shims. No assembler-generated long conditional-branch expansion is included.

For AVM code, each condition has both a two-byte `rel8` form and a three-byte `rel16` form. A backend can select among:

```text
BRcond rel8 target       2 bytes
BRcond16 rel16 target    3 bytes
inverse BRcond + JMPF    6 bytes, for targets outside signed rel16 reach
```

The direct `rel16` form replaces the previous five-byte medium-range sequence `inverse BRcond rel8 + JMP16`. Besides saving two executable bytes, it avoids a taken short-branch stream restart on the fallthrough path and avoids decoding a separate `JMP16` on the target path.

### 26.6. Assembly layout assertions

Compile-time assertions for the reference block boundaries, dense slot widths, and static-transfer displacements make layout regressions easier to detect.

### 26.7. Latency consequences of the physical layout

Pointer class determines instruction selection:

- pointer in an upper register and data in an upper register: one-byte 18-cycle primary form;
- pointer in an upper register and data in a lower register: two-byte ~35-38-cycle dense form;
- pointer in a lower register: three-byte 68-77-cycle cold fallback, depending on direction, width, and postincrement.

No additional cadence tail or dispatch stage is introduced for the fast path.

Two pointers in upper registers are sufficient for the bubble-sort loop mappings, one marking pointer in an upper register is sufficient for Sieve, and Fibonacci uses no explicit data-space pointer in its recursive body. Performance falls to the cold fallback only when allocator pressure places a hot pointer in a lower register.

## 27. Native register-allocation rules

This section records every family whose native sequence changes or whose cadence selection is materially constrained by the final register allocation.

### 27.1. Direct one-byte primary families

| Family | Native work before final tail | Handler cycles including `RJMP` | Cadence |
|---|---|---:|---:|
| `MOV` | `MOVW` | 3 | 17 |
| `ADD`, `SUB`, `AND`, `OR`, `XOR` | two byte operations | 4 | 17 |
| `CMP` | `CP`; `CPC`; `IN SREG`; jump to GPIOR0 commit | 7 after commit/pad | 18 |
| `LD8U` | `MOVW X`; `LD`; clear high | 6 | 18 |
| `ST8` | `MOVW X`; `ST` | 5 | 18 |
| `LD16`, `ST16` | `MOVW X`; two memory operations | 7 | 18 |
| `PUSH16` | two Y-based stores; shared post-write `CPI`/`BRLO` | 8 including shared check | 19 |
| `POP16` | two Y-based loads | 6 | 18 |

All fit in the four-word primary slot. The low-register PC changes neither dispatch cadence.

### 27.2. Constant-one optimizations

```asm
; INC16
add   dL, r3
adc   dH, r2
rjmp  cluster_tail_17

; DEC16
sub   dL, r3
sbc   dH, r2
rjmp  cluster_tail_17
```

Both are three-word slots and complete on a 17-cycle final cadence.

```asm
; BOOL
or    dL, dH
clr   dH
cpse  dL, r2
mov   dL, r3
rjmp  cluster_c_tail_18
```

The zero and nonzero paths of the former dense `BOOL` implementation have equal timing. The current shared handler also uses the constant one.

The former five-word `CSET` slots used `MOV dL,r3`. The shared F8 decoder now uses `EOR r25,r3` to invert the materialized bit when secondary bit 3 is set.

### 27.3. Constant-four uses

The permanent four is used directly by primary dispatch:

```asm
mul   primary, r7
```

It is also useful when a control path must add four to the 24-bit PC:

```asm
add   r4, r7
adc   r5, r2
adc   r6, r2
```

This is particularly appropriate for the return address of `CALLF target24`.

It does not shorten ordinary shifts, byte swaps, or page indexing. A separate width-four decoder would duplicate more code than it saves.

### 27.4. Flag writers and consumers

```asm
; 16-bit compare slot
cp    lL, rL
cpc   lH, rH
in    flag_tmp, SREG
rjmp  flags_commit_18_delay_1
```

```asm
; CSET materialization after selecting the saved flag in T
clr   r25
bld   r25, 0
sbrc  secondary, 3
eor   r25, r3
```

Conditional branches use `SBIC`/`SBIS` in the structure shown in this guide. `CMOV` performs one `IN` in its shared gate.

### 27.5. Sequences that do not improve

```asm
; NEG16 uses three operations
neg   dL
adc   dH, r2
neg   dH
```

```asm
; SEXT8 uses three useful operations
clr   dH
sbrc  dL, 7
dec   dH
```

The sequences shown in the page definitions illustrate efficient implementations of `BSWAP16`, widening 8-bit multiplies, variable shifts, fast loads/stores using upper-register pointers, `ADD32`, `SUB32`, and the one-bit 32-bit shifts. Pointers in lower registers can use the separately specified `F0` subsystem.

### 27.6. Fixed-width family latencies

| Page/family | Complete cycles |
|---|---:|
| `F1` all slots | 37 |
| `F2` all slots | 38 |
| `F3` all slots | 38 |
| `F4` all slots | 38 |
| `F5 LD8U` | 38 |
| `F5 CMP`, `LD16`, `ST16` | 39 |
| `F6 TST16` | 39 |
| Other `F6` slots | 38 |
| `F7 LD8U r0,[r6+]` from SRAM | 51 |
| `F7 LD16 r0,[r6+]` from SRAM | 52 |
| `F7 ST16+` | 40 |
| Other dense `F7` slots | 38 |
| `F8` all conditions | 41 |
| `ED-EE` byte / word memory | 54 / 55 |
| `F9 AND` / `OR` / `XOR` | 49 / 50 / 51 |
| `FB-FD` condition false / true | 36 / 37 |
| `FE MUL16` | 46 |
| `FF` floating point | operation- and helper-dependent |

Sections 9 and 19 give the cycle targets used when sizing and arranging the reference `F0` and `FA` handlers.

---

## 28. Aliasing rules

- Ordinary fast loads capture upper-register `rA` in native `X`, so `rD == rA` is valid.
- Fast postincrement stores capture the original upper-register pointer before updating it, so `rA == rS` is valid.
- Fast postincrement loads reserve `rD == rA`, because one register cannot receive both the loaded value and updated pointer.
- `ED-EE` displaced accesses capture the original base before destination or memory writeback, so `rD == rA` and `rS == rA` are valid.
- Cold ordinary loads capture the selected pointer value before writing the destination, so `rD == rA` is valid.
- Cold stores capture the complete source before reading or updating the pointer, so `rS == rA` is valid.
- Cold postincrement loads reserve `rD == rA`, matching the fast forms.
- Cold `LD32` and `ST32` capture the selected address register into native `Z` before touching the selected `q` pair, so pair/address overlap is legal.
- Cold `CMP32` allows `qL == qR`; it captures the entire left operand before reusing native `XL` as comparison scratch.
- `F9` bitwise operations allow every `rD,rS` combination, including `rD == rS`, because both original operands are loaded before writeback.
- `MUL16` permits every `rD,rS` combination, including equality.
- `MOV32` permits every pair alias; upper-pair copies use two compact `MOV` instructions.
- Binary `FF` operations permit `qD == qS`; the helper bridge captures required inputs before writing the destination.
- Every cold-memory `RRSPEC` bit pattern selects valid registers and modifiers. Reserved postincrement-load alias combinations are rejected by the assembler and backend.
- `ED ddd0iii1 k` reads the index, adds SP and an unbiased unsigned offset
  and writes rD in 54 cycles. All other odd ED and EE specifiers are rejected
  before architectural writeback or data-space memory access.

## 29. Bounded-table footprint

| Page | Entries | Words/entry | Exact bytes | Full 256-entry bytes | Unused-tail reduction |
|---:|---:|---:|---:|---:|---:|
| `F0` | 110 | 1 | 220 | 512 | 292 |
| `F1` | 144 | 2 | 576 | 1024 | 448 |
| `F2` | 108 | 3 | 648 | 1536 | 888 |
| `F3` | 128 | 3 | 768 | 1536 | 768 |
| `F4` | 184 | 3 | 1104 | 1536 | 432 |
| `F5` | 96 | 4 | 768 | 2048 | 1280 |
| `F6` | 80 | 4 | 640 | 2048 | 1408 |
| `F7` | 132 | 4 (loads), 5 (others) | 1192 | 2432 | 1240 |
| `FA` register table | 48 | 2 | 192 | 1024 | 832 |
| `FB-FD` shared table | 64 | 2 | 256 | 1024 | 768 |
| `FE` | 64 | 2 | 256 | 1024 | 768 |

`F8` has no executable table; its 64-byte decoder/dispatch replaces the former 480-byte bounded table, saving 416 bytes. The dense tables for upper-register pointers contain only fast forms. The two table-free cold-memory secondaries retain complete ordinary and postincrement register coverage through one 46-word shared handler. `ED-EE` add faster ordinary/displaced full-register coverage through a separate 37-word handler and no executable table.

## 30. Control-flow primaries

| Opcode | Instruction | Bytes | Measured cycles |
|---:|---|---:|---:|
| `D0` | `BREQ8 rel8` | 2 | 35 not taken; 128 taken |
| `D1` | `BRNE8 rel8` | 2 | 35 not taken; 128 taken |
| `D2` | `BRULT8 rel8` | 2 | 35 not taken; 128 taken |
| `D3` | `BRSLT8 rel8` | 2 | 35 not taken; 128 taken |
| `D4` | `JMP8 rel8` | 2 | 118 |
| `D5` | `CALL8 rel8` | 2 | 127 |
| `D6` | `ADJSP simm8` | 2 | 35 |
| `D7` | `SYS service8` | 2 | varies |
| `D8` | `BRUGE8 rel8` | 2 | 35 not taken; 128 taken |
| `D9` | `BRSGE8 rel8` | 2 | 35 not taken; 128 taken |
| `DA` | `BREQ16 rel16` | 3 | 51 not taken; 135 taken |
| `DB` | `BRNE16 rel16` | 3 | 51 not taken; 135 taken |
| `DC` | `BRULT16 rel16` | 3 | 51 not taken; 135 taken |
| `DD` | `BRUGE16 rel16` | 3 | 51 not taken; 135 taken |
| `DE` | `BRSLT16 rel16` | 3 | 51 not taken; 135 taken |
| `DF` | `BRSGE16 rel16` | 3 | 51 not taken; 135 taken |
| `E0` | `JMP16 rel16` | 3 | 135 |
| `E1` | `CALL16 rel16` | 3 | 136 |
| `E2` | `JMPF target24` | 4 | 149 |
| `E3` | `CALLF target24` | 4 | 149 |
| `E4-E7` | `JMPP qN` | 1 | 110 |
| `E8-EB` | `CALLP qN` | 1 | 119 |
| `EF` | `RET` | 1 | 110 |

The shared seek/restart uses 18-cycle `OUT`-to-`OUT` spacing for the `SFC_READ` command and address bytes. `JMP8` shares the target decoder with taken short branches. Section 26.3 records the effect of stack checks on call schedules.

All relative displacements are signed and relative to the address immediately following the complete instruction. The `rel8` branch forms use a signed 8-bit displacement; the corresponding `*16` forms use a signed 16-bit displacement. `JMP16` and `CALL16` retain the active code bank and use their signed 16-bit displacement to select the target within that bank. `JMPF` and `CALLF` carry an explicit 24-bit target and are separate opcodes.

The six conditions are available in both displacement widths:

```text
BREQ8 / BREQ16     Z == 1
BRNE8 / BRNE16     Z == 0
BRULT8 / BRULT16   C == 1
BRUGE8 / BRUGE16   C == 0
BRSLT8 / BRSLT16   S == 1
BRSGE8 / BRSGE16   S == 0
```

The short forms test the saved flag with `SBIC`/`SBIS GPIOR0,bit` in the six primary slots themselves, on cycle 9. A taken branch jumps to one shared handler on cycle 12 without ever launching the speculative fallthrough fetch: it names the operand byte, forms the sign-extension high byte, reads the operand on cycle 17 and adds it to `VM_PC` with a carry-in of one (the `SEC`/`ADC` chain supplies the +1 from the operand's address to `nextPC`), reaching the seek on cycle 25. A not-taken branch skips that jump, finishes the PC increment on cycles 14-15 and launches the fallthrough opcode on cycle 17; its dispatch lands on cycle 34. Taken branches cost 118 cycles and not-taken branches 34. The 16-bit forms share one flag-mask decoder: each primary slot preloads the selected mask, opcode bit 0 selects inversion, and the condition is resolved while the high displacement byte transfers. The shared 16-bit branch subsystem occupies **25 AVR words / 50 bytes** outside the fixed primary table.

For the reference schedule, a not-taken 16-bit branch launches the fallthrough opcode at the second cycle-17 boundary and completes in 51 cycles. A taken branch reuses the `JMP16` signed-displacement suffix and therefore has the same measured 135-cycle latency as `JMP16`. Code generators should choose fallthrough layout based on expected path frequency. `CALLF` uses native `r7` to add four to the low-register 24-bit PC when forming its return address.


## 30.1. Program-memory string and comparison SYS services

The reference interpreter assigns five contiguous services after `memmove`:

| Service | ID | Calling convention | Result |
|---|---:|---|---|
| `memcmp_P` | `0x13` | `r4=RAM lhs`, `q3=program rhs`, `r5=n` | signed `-1`, `0`, or `+1` in `r4` |
| `strcmp_P` | `0x14` | `r4=RAM lhs`, `q3=program rhs` | signed `-1`, `0`, or `+1` in `r4` |
| `strlen_P` | `0x15` | `q3=program string` | `uint16_t` length in `r4` |
| `strncpy_P` | `0x16` | `r4=dst/result`, `q3=program src`, `r5=n` | original `dst` remains in `r4` |
| `strncat_P` | `0x17` | `r4=dst/result`, `q3=program src`, `r5=n` | original `dst` remains in `r4` |

All five services consume only `q3[23:0]` and ignore `q3[31:24]`.
`memcmp_P` with `n=0`, `strncpy_P` with `n=0`, and `strncat_P` with `n=0`
avoid the independent program-data transaction and return through the ordinary
SYS cadence tail.

### 30.1.1. Shared transaction preparation

`memcmp_P` with a RAM left operand, `strcmp_P` with a RAM left operand, and `strlen_P` call `sys_progmem_prepare_func`. It copies program-pointer bits `23:0` into native `r24:r25:r26` without inspecting bits `31:24`, then falls through into `sys_progmem_image_prepare_func`. The image-ready entry is also used by the AS0 comparison, AS0 `strlen`, and bounded-copy callers, which place their translated source in `r24:r26` first. It:

1. advances `VM_PC` from the service byte to the already-fetched following
   primary opcode;
2. tail-enters the alternate shared program-read startup.

`memcpy_P` and the AS0 `memcpy`/`memmove` forms normalize their sources to `r24:r26` and their counts to `r0:r1`, then share one fixed-count tail. Both prefixes consume the service byte only after the zero-length test, so zero length returns through the ordinary SYS tail without touching either pointer.

The `memcpy_P` landing no longer carries the three-cycle padding that preserved timing after its operand validation was removed. That padding was not SPI protection. The SYS decode `OUT` starts the following-opcode transfer at cycle 0, and that transfer completes on cycle 17. Counting from the same `OUT` through the dispatch `IJMP`, the table `RJMP`, and the veneer `JMP`, the new `memcpy_P` path begins chip select at cycle 28 and launches the command at cycle 33. The old path did so at cycles 31 and 36, and flash `memcpy` moves from 33 and 38 to 34 and 39. A scratch logger that records `PORTD` and `SPDR` stores with cycle counts measured these values in both interpreters. Both new `memcpy_P` events remain after completion, so no padding is needed. Every interpreter test also runs under the SPI write observer in `tests/avm_tests.cpp`, which rejects an `SPDR` write issued before the in-flight transfer completes.

The alternate startup duplicates only the four-word command launch:

```asm
fx_disable
ldi   r27, SFC_READ
fx_enable
out   SPDR, r27
```

It then tail-jumps through one `NOP` into the same physical-address and command/address transfer sequence used by `fx_read_program_bytes_func`. The caller’s original `RCALL` return address remains on the hardware stack, so the shared startup’s `RET` returns directly to the service body five cycles after the first data-byte transfer was launched.

The fixed-count reader reaches the shared address phase with `RCALL` inside
the command-transfer window. After the final data byte the reader releases
FX. The copy and comparison services restart through
`seek_and_dispatch_func_disabled` once they have released chip select.

### 30.1.2. Specialized comparison and scan loops

`memcmp_P` and `strcmp_P` use dedicated comparison loops. The RAM byte is loaded ahead of the next program-byte handoff. Comparison is unsigned, matching the C functions. On mismatch, the handlers return only the required sign as `-1` or `+1`; they do not form a potentially overflowing eight-bit subtraction.

`strlen_P` uses a no-store scan loop and increments a 16-bit result with `ADD`/`ADC`. It does not route through the copy engine and does not create an SRAM temporary buffer.

The equal, nonterminal paths use the following exact schedules, with the current program-data `OUT` designated cycle 0:

```text
memcmp_P:
  IN 1, CP 2, BRNE 3, SUB 4, SBC 5, BREQ 6, SEI 7,
  LD 8-9, delay 10-13, RJMP 14-15, CLI 16, OUT 17

strcmp_P:
  IN 1, CP 2, BRNE 3, TST 4, BREQ 5, SEI 6,
  LD 7-8, delay 9-13, RJMP 14-15, CLI 16, OUT 17

strlen_P:
  IN 1, TST 2, BREQ 3, SEI 4, ADD 5, ADC 6,
  seven-cycle delay 7-13, RJMP 14-15, CLI 16, OUT 17
```

A `memcmp_P` or `strcmp_P` mismatch or equal exit, and the `strlen_P` NUL exit, leave before `SEI`, with interrupts still masked, so no interrupt can run between the final `OUT` and the drain. The drain clears the previous byte's SPIF, polls for the final transfer's SPIF, reads SPDR to acknowledge it, disables flash chip select, and then re-enables interrupts. Only continuing paths re-enable interrupts and launch another byte. The `strlen_P` NUL exit reaches the drain through a one-word landing, because `BREQ` cannot reach it. The shared copy engine (§30.1.3) uses the same drain for its exits.

### 30.1.3. Shared bounded copy-until-NUL engine

`strncpy_P`, `strncat_P`, and their AS0 flash-window forms share one bounded streaming engine, `fx_copy_image_string_n_func`:

```text
inputs:
  Z       destination byte pointer
  r0:r1   nonzero maximum count
  r24:r26 image-relative source; the caller normalizes q3 or the AS0 address

outputs:
  Z       one byte past the copied bytes
  r0:r1   unused count
  T       one iff a source NUL was copied
```

`T` is an output status only; it is not a mode input to the existing fixed-count reader. This keeps the fixed reader’s ABI and loop unchanged.

The continuing nonzero-byte path is exactly:

```text
IN 1, ST 2-3, SUB 4, SBC 5, CPSE 6,
RJMP 7-8, BREQ 9, SEI 10, delay 11-13, RJMP 14-15,
CLI 16, OUT 17
```

`CPSE` does not modify the count’s native `Z` flag. A zero source byte skips the nonzero-path jump, sets `T`, and leaves for the done path. Count exhaustion with a nonzero source byte leaves with `T` clear. Both exits drain the final transfer, as the streamed compare exits do (§30.1.2): chip select is released only after it completes, and interrupts are re-enabled before `RET`.

`strncpy_P` copies through the source NUL when it occurs within `n`, then pads the remaining destination bytes with zero. If no NUL occurs in the first `n` bytes, it performs no padding.

`strncat_P` first scans RAM for the existing destination NUL, overwrites it with the program string, and uses the shared engine. If the engine returns with `T` clear, it appends one RAM NUL after the `n` copied bytes. If `T` is set, the copied source NUL is already the required terminator.

### 30.1.4. Code size

The program-memory string and comparison handlers occupy 346 words (692
bytes), including the AS0 variants. Local relays use relative jumps.
The formatter also calls `fx_start_program_read_func` for each chunk.
This shares the command and address transfer while retaining the formatter’s
own byte limit and NUL handling.

## 30.2. Data-memory string and comparison SYS services

Five additional contiguous services follow the program-memory forms:

| Service | ID | Calling convention | Result |
|---|---:|---|---|
| `memcmp` | `0x18` | `r4=lhs/result`, `r5=rhs`, `r6=n` | exact signed unsigned-byte difference in `r4` |
| `strcmp` | `0x19` | `r4=lhs/result`, `r5=rhs` | exact signed unsigned-byte difference in `r4` |
| `strlen` | `0x1A` | `r4=string/result` | `uint16_t` length in `r4` |
| `strncpy` | `0x1B` | `r4=dst/result`, `r5=src`, `r6=n` | original `dst` remains in `r4` |
| `strncat` | `0x1C` | `r4=dst/result`, `r5=src`, `r6=n` | original `dst` remains in `r4` |

The memory services occupy SYS IDs `0x0F-0x1C`. The five data-memory string services have direct table entries and share an implementation block with relays for AS0 flash-window operands.

`memcmp` with `n=0`, `strncpy` with `n=0`, and `strncat` with `n=0` return without accessing either input object. All five services preserve `VM_FLAGS` and every nondestination architectural input. As in C, overlapping source and destination objects for `strncpy` and `strncat` are not supported.

### 30.2.1. Shared comparison-result construction

`memcmp` and `strcmp` load the left operand through native `X` and the right operand through native `Z`. Both use `SUB lhsByte,rhsByte` rather than merely comparing the bytes. On mismatch, the low result byte and carry already encode the exact difference of two unsigned bytes. The common result sequence is:

```asm
mov   VM_R4L, r0             ; low8(unsigned(lhs) - unsigned(rhs))
clr   VM_R4H                 ; CLR preserves carry
sbc   VM_R4H, ZERO           ; 0x00 or 0xFF sign extension
rjmp  cluster_tail_18
```

The result is in the full range `-255..+255`. Equal terminal paths arrive with `r0=0` and carry clear and use the same result sequence. The `memcmp(n=0)` path copies the zero count already in `r24:r25` into the result pair.

The steady equal-byte costs inside the native RAM loops are:

```text
memcmp: LD + LD + SUB + BRNE + SBIW + BRNE = 10 cycles per continuing byte
strcmp: LD + LD + SUB + BRNE + TST + BRNE  =  9 cycles per continuing byte
```

`strcmp` tests the preserved right byte after an equal subtraction, so it can detect the shared NUL without retaining another copy of the left byte.

### 30.2.2. `strlen`

`strlen` copies the source pointer to native `X`, counts nonzero bytes in `r24:r25`, and returns the count in `r4`. The compact loop is:

```asm
ld    r0, X+
tst   r0
breq  done
adiw  r24, 1
rjmp  loop
```

A continuing byte costs eight native cycles. The 16-bit result is sufficient because AVM data-space pointers are sixteen bits.

### 30.2.3. Shared bounded RAM copy engine

`strncpy` and `strncat` share a six-word helper:

```text
inputs:
  X         source pointer
  Z         destination pointer
  r24:r25   nonzero maximum count

outputs:
  X/Z       one byte past the copied bytes
  r24:r25   remaining count
  r0        last byte copied
  native Z  one iff the remaining count is zero
```

The helper copies one byte, decrements the count, and uses `CPSE byte,ZERO` to skip the loop branch after a NUL. `CPSE` and `RET` preserve the native `Z` flag produced by `SBIW`, so `strncpy` can test the remaining count immediately. A continuing nonzero byte costs nine cycles.

`strncpy` copies at most `n` bytes. When the source NUL is copied before count exhaustion, it pads every remaining destination byte with zero. When the count reaches zero first, no padding occurs.

`strncat` first scans the destination for its existing NUL and moves `Z` back to that byte. It then uses the same bounded copy helper and writes one additional terminator at `Z` if the last byte copied was nonzero.

### 30.2.4. Code size and existing-service impact

The block occupies 88 AVR words (176 bytes), including the six-word copy helper and the AS0 flash-window relays.

### 30.2.5. RAM copy, move and fill

`memcpy` and forward `memmove` share a pair loop. Each iteration subtracts
two from the remaining byte count. After underflow, bit zero still records
whether one byte remains. Backward `memmove` can enter its pair loop directly
because the positive overlap distance is strictly less than the count.
`memset` uses the same subtraction and stores the low byte of r5 directly.
All three services return before touching memory for a zero count.

## 30.3. Runtime-decoded trailing families

Moving a trailing family out of its dense table lowers the table bound. An opcode at or above that bound branches to the overflow path. The shared dispatcher identifies the page from the limit register (`r25`) and uses the table base in `Z` to distinguish `F3` from `FE`, which both use `0x40`. The dedicated `F7` decoder branches directly to its overflow handler. Each handler validates the secondary, decodes its operands at runtime, and ends in the standard dispatch.

The table records the original move to runtime handlers. The dedicated `F7` decoder later reduced `ASR32.1` to 61 cycles and `BOOL` to 53 cycles.

| Page | Family | Secondaries | Table bytes removed | Cycles before | Cycles after | Suite executions |
|---|---|---|---:|---:|---:|---:|
| F3 | `LDSP8U rD,[SP+u4]` | `40-7F` | 384 | 37 | 60 | 376 |
| F1 | `SWAP8 rD` | `78-7F` | 32 | 35 | 48 | 0 |
| F1 | `GETSP rD` | `80-87` | 32 | 35 | 48 | 96 |
| F1 | `SETSP rS` | `88-8F` | 32 | 40 | 55 | 96 |
| F7 | `ASR32.1 qD` | `84-87` | 40 | 38 | 66 | 4 |
| F7 | `BOOL rD` | `88-8F` | 80 | 38 | 58 | 218 |

The handlers, dispatcher and trap trampoline occupy about 190 bytes against 600 bytes of removed table, a net saving of 424 bytes. Together the six families are 0.007% of the instructions executed by the benchmark suite and none appears in the avm_rpg exploration replay. A differential run of every (page, secondary) pair for F1-F7 and FE (2,048 pairs) against the interpreter before the change shows identical trap/execute outcomes, register file, stack pointer, architectural flags and stack memory.

## 30.4. Tile map SYS service

`draw_tilemap` (`0x3E`, [architecture Section 49.21.1](arch.md#49211-tile-map-drawing)) draws a window of a tile map with the selected sprite. It has no drawing code of its own: it walks the grid and draws each tile through the cached-pointer draw.

- **Draw reuse.** Each tile calls `.Lsprite_cached_load`, the cached-draw setup inside `sys_draw_cached_impl`, with `SREG.T` set. The interior fast path then ends with `RET` instead of restarting the bytecode stream. Any other tile runs the generic renderer: the fast path's fallback first pushes the nine-register text glyph frame (`r8`, `r9`, `r12-r15`, `r18`, `r19`, `r22`), and the renderer returns through `.Ltext_emit_char_restore` exactly as it does for text, including from its rejection of an empty sprite or an off-screen tile. Single draws clear `SREG.T`.
- **Loop state.** `r8` holds the mode, `r9` the option bits, `r12`/`r17` the x coordinate, `r13` and `r14` the row and column counters, `r15` the sprite width, `r18:r19` the y coordinate, `r22` the column count and `Y` the next entry; both draw paths preserve all of them. Only the two-byte step from one row's end to the next lives in SRAM, in the call-lifetime workspace at `data_end_private`.
- **Entries.** RAM entries are read through `Y`; an entry at `0x0B00` or above is read from the flash window with one `fx_read_program_bytes_func` transaction. With `TILEMAP_OPTION_SKIP` an all-ones entry is not drawn. Rows from the first one below the screen are not visited; other off-screen tiles are rejected one at a time.
- **Empty grids.** A zero row or column count returns through the ordinary dispatch tail with the next opcode still buffered. Text calls with no selected font also take this shortcut before reading a source or consuming arguments.
- **Registers and stack.** A nonempty grid saves native `r8-r29` in a loop, restores them, and ends in `seek_and_dispatch_func`. The call nests deeper in the native stack than a single draw; `avm_audio_tilemap_stack_run` runs its codegen fixture with the sample interrupt and requires the deepest stack to stay clear of the private workspace.
- **Audio.** Nonempty grids service pending audio ticks at the seek after the call. A full-screen window of 16 x 16 tiles takes about 37,000 cycles (2.3 ms).

Instruction-benchmark rows (cycles, without interrupts, 16 x 16 tiles):

| Case | Cycles |
|---|---:|
| empty grid | 40 |
| 1 x 1, overwrite, page aligned | 1,222 |
| 4 x 2, overwrite, page aligned | 6,457 |
| 4 x 2, overwrite, unaligned | 7,721 |
| 9 x 5, overwrite, clipped on every side | 36,429 |
| 4 x 2, plus-mask, page aligned | 10,777 |
| 4 x 2, flash-window map | 7,385 |
| 4 x 2, all entries skipped | 665 |
| 4 x 1, right of the screen | 889 |

The `tile_cache_render` workload (a scrolling 9 x 5 window with 8-bit entries and a skip value) takes 2,150,045 cycles with one call per frame against 3,001,681 with a loop of `draw_overwrite` calls. `tests/codegen/c/tilemap.c` compares every runtime tile map function with the equivalent loop of cached draws.

## 31. Assembler selection rules

Use the one-byte primary form whenever all required operands are upper
registers. Use the dense or runtime-decoded full-register form otherwise.

`MOV32` is a target-selected pseudo:

```text
qD and qS both in q2-q3:
    emit MOV low16(qD),low16(qS)
    emit MOV high16(qD),high16(qS)
    2 bytes, 34 cycles

all other pairs:
    emit F2 60-6B
    2 bytes, 38 cycles
```

The disassembler prints encoded `F2 60-6B` instructions as `MOV32` but does not
combine adjacent `MOV` instructions.

For ordinary memory operations, prefer the one-byte upper/upper form, then the
dense upper-pointer form, then `ED`/`EE`. Encode displacement `d` as
`off8=d+32`, requiring `-32 <= d <= 223`; zero displacement uses `0x20`.
The ordinary `P=0` cold `F0 6C-6D` forms remain valid but are noncanonical.
Use the cold `F0` forms for lower-pointer postincrement operations. Use
immediate `FA` shifts for constant counts in `0-15` and the register-count
forms for variable counts.

## 32. Code-size accounting scope

Included in the reference interpreter-core size estimate:

- the 256-entry primary dispatch area;
- shared sequential dispatch and cadence tails;
- all primary handlers and continuations;
- every non-floating `F0-FE` decoder, table, forwarding page, shared body, and local trap shim;
- branch, jump, call, return, and stream-restart helpers;
- reserved-instruction traps;
- the `SYS` opcode decoder and bridge entry/exit;
- the cadence-critical program-memory string/comparison SYS subsystem, because it shares the `F0` reader and occupies the core layout before the executable tables;
- the compact data-memory string/comparison SYS subsystem, which is placed beside it so all five new table entries use direct `RJMP` dispatch.

Excluded from the reference interpreter-core size estimate:

- startup and vectors;
- interrupt handlers;
- hardware initialization and other service bodies;
- save-flash routines;
- debugger implementation beyond trap entry;
- the `FF` decoder, bridge, and native floating handlers, measured separately in Section 21.1;
- linked runtime-library and soft-float routines.

---

## 33. Exact executable-table size

```text
primary table                    2,048 bytes
F0 veneer table                    220
F1 table                           480
F2 table                           648
F3 table                           384
F4 table                         1,104
F5 table                           768
F6 table                           640
F7 table                         1,192
FA immediate jump table              26
FA register forwarding table         192
shared FB-FD move table             256
FE forwarding table                256
FF fixed-register table            120
                                  ------
all executable tables            8,338 bytes
```

The secondary executable tables total **6,286 bytes**, including the 120-byte FF table (the F1, F3 and F7 tables stop before their runtime-decoded trailing families, Section 30.3). `EC`, `ED-EE`, `F8`, and `F9` have no executable tables. The 64-byte F8 decoder/dispatch is accounted for separately. Runtime-decoded `F0` subsystems and the 74-byte `ED-EE` handler are accounted for separately.

## 34. Reference core-size estimate

### 34.1. Reference baseline and variable components

For the shown layout, the non-floating core with the expanded `F2` table, `FA` bodies, the exact 74-byte `ED-EE` handler, and all other non-floating pages present, but excluding the ordinary `F0` bodies, both string/comparison SYS subsystems, and the two shared `F0` runtime-decoded subsystems, occupies **11,826 bytes**. The remaining components are estimated as follows:

| Component | Reference bytes | Estimated range |
|---|---:|---:|
| `F0` immediate, stack, absolute, and program-space bodies | 1,496 | 1,400-1,656 |
| Program-memory string/comparison SYS subsystem | 256 | exact |
| Data-memory string/comparison SYS subsystem | 142 | exact |
| Shared `F0` cold-32 subsystem | 126 | exact |
| Shared `F0` cold general-pointer subsystem | 92 | exact |

### 34.2. Reference completed-core estimate

| Case | Bytes | KiB |
|---|---:|---:|
| Lower bound | 13,842 | 13.52 |
| Non-floating reference target | **13,938** | **13.61** |
| Upper bound | 14,098 | 13.77 |

The non-floating reference design targets about 13,938 bytes, with 14,098 bytes as a practical upper estimate before adding the `FF` decoder, bridge, inline handlers, and linked soft-float routines. Those components require separate measurement.

## 35. Four-word primary-stride rationale

A four-word primary slot keeps the primary table at 2,048 bytes while allowing:

- complete one-byte handlers that end in `RJMP`;
- up to three setup words followed by one forwarding `RJMP`;
- one fixed dispatch multiplier, `r7 = 4`, measured in AVR words.

An eight-word primary table would consume another 2,048 bytes. The reference `C0-CF` continuation and apply-stub block occupies 182 bytes. Even conservatively charging that entire block against the four-word design, the net code-size advantage is at least:

```text
2,048 - 182 = 1,866 bytes
```

The four-word design preserves direct `RJMP` reach to nearby continuations and keeps the dispatch calculation to one native `MUL`.

## 36. Size-estimate uncertainty

In this estimate, the completed-core range varies mainly with the ordinary `F0` bodies. The `EC` divider, cold-32, cold-pointer, and `FA` shared-body sizes are fixed for the shown implementation sequences.

If the ordinary `F0` bodies change substantially, it is prudent to retain the one-word veneer organization and recheck static-transfer reach, particularly for backward edges into Clusters A and C.

## 37. Suggested validation checklist

A thorough implementation should:

1. verify the cadence of every `F0` veneer body, including program-space stream interruption and restart;
2. verify the measured two-cycle immediate-versus-register offset and count-dependent timing for all twelve shared `FA` bodies;
3. assemble and link with GNU AVR with no truncated `RJMP`, `RCALL`, or relocation;
4. assert every primary slot width, secondary slot width, table bound, table size, and fixed block size;
5. exhaustively test condition flags, invalid encodings, memory aliasing, postincrement reservations, and call/return stack behavior;
6. test every jump, call, and return across low-, middle-, and high-byte PC carry and wrap boundaries;
7. validate `EC` division/remainder exhaustively for source preservation, `rD == rS`, signed truncation, division by zero, `INT_MIN / -1`, and timing bounds;
8. validate `F9`, `MUL16`, and both `MOV32` expansion paths for every operand alias class;
9. validate every `FF` classification, NaN, signed-zero, conversion, bridge-preservation, and SPI-restart case;
10. compile representative programs and compare observed latency and flash use with the reference figures in this guide.

## 38. Suggested validation sequence

1. Assemble and link the complete interpreter with GNU AVR.
2. Verify all compile-time size assertions and static-transfer ranges.
3. Run exhaustive per-encoding tests, including invalid and reserved encodings.
4. Run targeted 24-bit PC and stack tests for every control-flow form.
5. Run operand-alias and boundary-value tests for every memory, arithmetic, division/remainder, multiplication, `MOV32`, and floating-point family.
6. Verify the soft-float bridge preserves interpreter state and restarts the byte stream correctly.
7. Compile a representative Arduboy corpus and compare code size and instruction timing with the reference design.


### Native inline Horner evaluation (`FF 15`)

`ff_poly` reads the coefficient count into scratch register `r24` on cycle
17 after the count fetch starts. A zero count enters the invalid-secondary
trap with the guest registers and native stack intact. For a valid count,
`ff_poly` saves the count register, the two registers retaining the high half
of `x`, and `q3` on the native stack. The low half of `x` stays in its original
`r16:r17`, which the floating helpers do not touch. The accumulator remains in the floating helper A registers
with its low significand byte in `r27`. `ff_poly_coefficient` reads four bytes
from the active instruction-fetch transaction and immediately launches the next
byte, preserving the accumulator and its extension. A single 24-bit addition
advances the VM PC over the count and complete coefficient payload; the normal
dispatch tail consumes the prefetched following opcode.

The loop follows avr-libm's compact `__fp_powser` structure. Its original
five-byte coefficient format is not used. The native `__mulsf3x` takes only a
24-bit input significand, so FPOLY enters a shared core through
`__mulsf3x_ext`, adding the three partial products of the retained low byte.
`__addsf3x_ext` shares the native adder and recognizes fractional subnormal
accumulators. The only `__fp_round` call occurs after the last coefficient.

`avm_fpoly_tests_run` executes the handler with checked SPI writes, verifies
all preserved architectural state and fetch continuation, checks PC carries,
and exercises Timer1 interruptions. Performance and flash measurements are in
[fpoly measurements](../bench/README.md).

## 39. Fatal trap dispatch

The three fatal paths, `stack_overflow_func`,
`invalid_primary_instruction_func`, and `invalid_secondary_instruction_func`,
each load a reason into native `r25` and jump to `trap_dispatch_func`. The reasons
are 1 (stack overflow), 2 (invalid primary), and 3 (invalid secondary). Native
`r25` is interpreter scratch and not guest state.

Reserved `FA F0–FF` shifts, unsupported SYS service identifiers and
aliased `F0 6C` postincrement loads all take the invalid-secondary path.

`trap_dispatch_func` checks, in order:

1. If `STARTUP_TRAP_ACTIVE` (bit 1 of `data_startup_flags`) is set, it jumps to
   `trap_terminal_loop` without changing the saved state.
2. It reads the three-byte `trapEntry` from header offset `0x0C` through the
   FX flash. If the address is zero, it jumps to `trap_terminal_loop`. Guest
   registers, SP, flags, PC, and guest RAM are left as they were, except for
   writes already made by the faulting instruction. The flash read adds about
   380 cycles before the terminal loop is reached.
3. It sets the trap-active bit, saves the 32-byte context at physical `0x0200`
   (`r8-r23` are copied from the register file's data-space addresses by a
   loop, the other fields are stored directly), loads VM_PC from the header
   address, and enters `seek_and_dispatch_func`. The guest stack is never used.

The header address is read when the trap is taken. Startup keeps no copy of it,
so the SRAM layout does not depend on `trapEntry`. It is not copied to guest
static RAM. The trap-active bit is never cleared.

The fast-path stack checks, cycle budgets, branch behavior, and SPI cadence are
unchanged. The forwarders are the only edits to the fatal labels. Stack overflow
may be detected after the offending operation has already written memory, so the
snapshot keeps the post-fault stack. Overwritten bytes are not recovered.
