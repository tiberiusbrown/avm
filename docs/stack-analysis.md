# AVM link-time stack analysis

Normal `avm-clang` and `avm-ld` executable links check the 256-byte VM stack
inside LLD, after LTO and section garbage collection. There is no extra build
step. Exactly 256 bytes succeeds; a concrete path over 256 bytes fails with
the functions, finalized frames, outgoing arguments and return records shown.
The backend also retains its early check for an individual oversized frame.

Use `-Wl,--avm-print-stack-usage` with `avm-clang`, or
`--avm-print-stack-usage` with `avm-ld`, to print the largest proven path on a
successful link. `complete bound: no` means the number is a lower bound, not
a guarantee that execution fits. Recursive calls, unresolved indirect calls,
dynamic allocas, opaque inline assembly and objects without frame metadata
can make a bound incomplete. These do not themselves fail linking. Their
known fixed costs and independent direct paths still participate in overflow
checking. Rebuild old objects to get automatic metadata.

## Startup and inlining

Full-LTO links can inline `main`, `setup`, `loop`, and `avm_test_main` into
`_start` when the [bitcode startup](../runtime/README.md#compile-link-and-package)
is selected. The regular LTO backend matches each direct CRT call to its
available definition's calling convention before optimization. Native entry
definitions can still be called from bitcode startup using the CRT convention.
LLVM uses its normal inlining costs. A sole CRT call to a local nonreturning
entry still gets the usual cost calculation when its continuation is
unreachable. A physical call on that path holds a return record for the life
of the program.

Stack analysis counts physical frames and call boundaries in the finalized
code. An inlined entry has no separate machine frame and no three-byte return
record for the removed call. Its stack slots and spills count in the finalized
`_start` frame. Inlining can increase peak usage, for example when setup-only
slots enlarge the fixed startup frame that stays allocated during loop calls.
Compare the full paths printed by `--avm-print-stack-usage` when measuring this
tradeoff. DWARF can still describe the source-level entry as a logical inline
frame. The raw `_start` frame remains the physical unwind boundary. The compact
AVD1 crash mapping records a physical function and a source location for each
address. The full inline call chain is available in the ELF's DWARF.

## Proven indirect-call targets

AVM executable LTO links use closed-world visibility: no dynamically linked
derived classes can appear later. With full LTO (`-flto` or `-flto=full`),
Clang enables whole-program vtable metadata by default. LLVM's whole-program
devirtualization analysis preserves a complete `!callees` set when a virtual
call has several possible implementations and must remain indirect. The
explicit `-fno-whole-program-vtables` option disables this default.
Compile all C++ translation units with full LTO and vtable metadata for this
proof. If native objects define vtables, or a combined IR module contains
unannotated vtable definitions, automatic analysis conservatively leaves the
virtual calls unknown.

Before machine code generation, LLVM's called-value propagation and AVM's
field-sensitive memory analysis prove function-pointer sets through selects,
PHIs, internal function arguments and returns, scalar/aggregate globals, object
fields, aliases, and constant-size memory copies. Full LTO makes this analysis
operate on the combined program. Memory analysis tracks an allocation or global
and a byte offset; writes to another field do not contaminate a pointer field.
Variable offsets into immutable homogeneous pointer tables resolve to the union of
whole elements when stride alignment and nonwrapping index arithmetic are proven,
including a loop's pointer that advances by whole elements. This includes packed
groups of pointer arrays produced by constant splitting. A table whose pointers
are all functions or null is a function table: the analysis carries it as one
item and expands it only where it reports the targets of a call, so a call
through it follows every entry, however many there are. Loads from other pointer
tables list what each element holds. An address that was itself loaded, such as
a table chosen from a table of tables, takes a variable index too when all that
it may hold starts a whole element. A load that would reach outside a constant
is undefined and adds nothing.
Other variable offsets, partial pointer writes, volatile/atomic accesses, unsupported
pointer representations, and unknown writers remain conservative. Escaping
objects can be modified by unmodeled calls; their affected loads become unknown.

The memory analysis traces every pointer in the program, so the pass first tries
to answer from constant data alone every question that it would ask: the targets
of each indirect call without a proven set, and the functions that `atexit` and
local destructor registrations receive. It answers a question when the value
comes only from constants through loads, address arithmetic, casts, selects and
PHIs, and every load reads a constant, and it evaluates just those instructions,
by the same rules. If that answers every question, as in a program whose indirect
calls all load from constant tables, nothing else is traced; if one is left over,
such as a call through writable memory or a function argument, or a call whose
only target is a registration function, the whole-program analysis runs and
answers them all.

A pointer value keeps every function, function table and object that it may name,
however many, since a program has only so many of each. Only the offsets within
one object are bounded, at 8 by default: a loop's pointer gains one offset in
each pass of the analysis, so past the limit the value forgets that object's
offsets and still names the object. A variable load through it resolves from a
constant pointer table as above; from writable memory or other data it is
unknown. The passes that the analysis needs, and so its time, grow with the
limit, which `-mllvm -avm-stack-offset-limit=N` sets. The analysis also stops
after 256 fixed-point iterations, `-mllvm -avm-stack-analysis-iterations=N`.
These configure native Clang compilation; use
`-Wl,-mllvm=-avm-stack-offset-limit=N` and
`-Wl,-mllvm=-avm-stack-analysis-iterations=N` for LTO links. Exhausting the
iteration limit leaves every continuation that needed the analysis unknown;
candidate lists are never truncated into a proof, and a partial fixed point is
never used as a complete set. Gap diagnostics distinguish unsupported/unknown
flow from the iteration limit. Existing LLVM proofs (including virtual-call
metadata and called-value propagation's small sets) remain valid independently
of these additional analysis limits. These settings do not limit diagnostic
path output.

For a proven set, the backend emits one alternative stack edge per candidate
using the ordinary nine-byte records. LLD follows all candidates and takes the
maximum, including finalized frames, outgoing arguments and actual tail-call
behavior. Any overflowing candidate fails the link. A recursive candidate or
one with missing metadata still makes the bound incomplete. The target-set
operands exist only in compiler metadata; stored code addresses remain 24 bits
and the final image contains no target-set tables or extra dispatch operations.

A byte offset applied to a function address preserves the original target
set only when the offset is provably zero. A nonzero or unknown displacement
from a function or a loaded table entry leaves an unresolved call. Indexing
the table before loading an entry still uses the object-offset rules above.

Closed-world visibility does not itself prove arbitrary pointer flow. Unknown
memory loads, integer-derived pointers and opaque assembly remain gaps. ThinLTO
does not yet export multi-target virtual-call sets between its partitions;
use full LTO for that analysis.

## Constructor and destructor dispatch

The runtime uses `__builtin_avm_stack_dispatch(fn, kind)` to preserve its
dispatch contracts through inlining, LTO, and machine tail-call rewrites.
`__builtin_avm_termination_context()` reserves and zero-initializes a two-byte
phase word in the raw `_start` frame. The backend exports its finalized absolute
address as `__avm_crt_termination_phase`; the linker aliases the optional
termination registry's phase to it. No pointer to this word or extra phase word
is stored in static RAM. This reservation participates in finalized frames and
normal stack bounds, including when no termination registry is linked.

Kinds 0 and 1 dispatch the standard init/fini arrays; kind 2 dispatches only
callbacks registered through `__avm_register_local_dtor` or `atexit`; kind 3
performs a null-guarded weak-hook call. The builtin emits the ordinary call and metadata,
with a runtime null check for kind 3. It is a runtime contract, not a way to
assert an arbitrary pointer has known targets.

For the default AVM layout, LLD connects each array dispatch to every live
relocated entry, including priority subsections and COMDAT/GC selection.
Callbacks execute sequentially, so analysis takes their maximum with the actual
caller's frame, outgoing arguments, and return record. Empty arrays add no
edges. Raw/unresolved entries, explicitly overridden array bounds, and custom
SECTIONS layouts retain an unknown continuation. Custom layout support needs
a later analysis of the actual output ranges.

Each local destructor or `atexit` registration emits link-order target metadata.
Registration boundaries remain uninlined through full LTO. Local-static slots
remain five bytes; plain C callback slots remain three bytes. LLD unions the
candidates from live registering code and checks all of them at registry
dispatches. Unknown or unannotated
registrations keep dispatch incomplete. Registration phases are conservatively
merged; recursive destructors remain incomplete. This contract assumes the
standard shared termination registry and exclusive writes through registration.
A runtime pointer passed to `atexit` remains unknown unless compiler pointer analysis proves its
entire target set. Dead registering sections and their analysis records disappear
together under GC. Shared dispatch includes callback frames, outgoing arguments
and actual return records in the 256-byte overflow check. Registration from a
callback may create conservative recursive analysis paths without implying
recursive execution of callbacks by the runtime LIFO.

An absent undefined weak hook is skipped only when metadata proves a non-null
guard (either kind 3 or a dominating IR control-flow edge). An unguarded weak
call continues to be reported as unavailable.

## Inline assembly

Inline assembly is automatically certified for stack analysis when its parsed
AVM instructions neither modify SP nor introduce an untracked control transfer.
The check runs after operand substitution and uses the target assembler and
instruction descriptors, including implicit register definitions. Empty assembly,
arithmetic, reads of SP, stack-relative memory accesses, and defined system
services can pass. Branches and loops pass only when every destination is an
exact label within the same assembly block.

Push/pop, stack adjustment, writes to SP, calls, returns, indirect jumps, and
external or unresolved branch destinations retain the incomplete marker. Even
balanced push/pop pairs need additional peak accounting and remain unsupported.
Raw bytes, assembler directives, and macro invocations also remain opaque;
macros defined earlier cannot disguise a stack operation as an ordinary mnemonic.
Certification uses an isolated assembler context and does not change emitted code.

Every block in a function must pass. Compiler-generated spills and saved registers
are already included in its finalized frame; dynamic allocation independently
keeps the function incomplete. Stack certification does not relax assembly's
declared memory effects or the separate function-pointer flow analysis.

## Optional gap diagnostics

Use `--avm-print-stack-gaps` with `avm-ld` to report why reachable paths are
incomplete. It is independent of `--avm-print-stack-usage` and off by default:

```sh
avm-ld --avm-print-stack-usage --avm-print-stack-gaps --avm-stack-gap-limit=5 ...
avm-clang -Wl,--avm-print-stack-gaps,--avm-stack-gap-limit=5 ...
```

`--avm-stack-gap-limit=N` caps the number of witness paths printed. Its default
is 10; zero prints only the summary count. The limit alone does not enable the
report. The summary always gives the total gap count, paths shown, and omitted
count, so truncation cannot be mistaken for complete coverage. Negative or
invalid limits are rejected. Relocatable (`-r`) links retain metadata for final
analysis and do not print gap diagnostics.

Each report names a function and a local cause: missing frame/call metadata,
an unresolved indirect or unavailable direct call target, a recursive
continuation, or a compiler-marked incomplete function. The current compiler
marker combines dynamic allocation and opaque inline assembly, so the report
does not claim to distinguish those two causes. Unknown call targets have no
callee frame cost to report.

One shortest route from an entry or callback root accompanies each gap, showing
fixed frames, outgoing arguments, return records, and tail-frame releases.
The known stack at the gap is a lower bound for that witness, not the largest
possible caller stack or a bound on the unknown continuation. It is not a
measurement of spare stack space. Metadata currently identifies call edges by
caller and callee, not source line or instruction address.

Shared gaps are reported once per function cause or call edge rather than once
per caller route. A recursive back edge represents the unresolved continuation
of its cycle; the analyzer does not enumerate arbitrary recursion depths.
Independent reachable gaps remain visible even when they are not on the largest
known stack path. Unreachable functions are excluded with or without section
GC. The traversal is iterative, and limiting output does not suppress counting
or existing overflow checks. Reports have no AVM image or runtime cost.

For an ordinary call, the peak is the caller's fixed frame plus that
callsite's outgoing argument area, a three-byte return record and the callee's
peak. Fixed frames include finalized register and callee-save spills and
scavenger slots; outgoing areas are dynamically allocated and counted once.
The ELF entry is entered by the loader without a return record. The linker
also checks callback lower bounds for function addresses in live allocated
data, including constructors and destructors in init/fini arrays. Their
invoking calls are connected only when compiler pointer analysis or a runtime
dispatch contract proves the target set. The linker does not infer a callback's
caller from an arbitrary stored function pointer.
Only functions reachable from these roots are checked, even without GC.

SCC detection and longest-path evaluation use iterative traversals and linear
graph storage. Acyclic direct graphs have exact bounds. In a recursive graph,
DFS back edges terminate at the target's known fixed frame and mark the bound
incomplete; other edges retain concrete finite paths. This proves finite
prefixes and independent overflow paths without choosing a recursion depth or
claiming a maximum within recursive components. Unknown targets still include
the known caller, argument and ordinary-call return-record costs.

`SYS` instructions cross into the native interpreter and do not push an AVM
return record. Interpreter AVR hardware-stack pushes and pops are excluded.
SelectionDAG call lowering disables tail calls, including calls in IR tail
position. Final machine control-flow cleanup can nevertheless turn a
frameless call followed by a return into a genuine jump. Metadata describes
these actual transfers as tail edges: LLD compares the caller peak with the
callee peak after releasing the caller frame, without adding an ordinary-call
return record. A tail-position call that still has a live frame or outgoing
argument area remains an ordinary call.

## Exception runtime stack

Exception propagation adds runtime frames below the application frames that are
still live at the throw. The two unwind contexts already live in the 53-byte
heap-allocated exception header, together with the thrown object. Installing a
landing pad discards the runtime frames. A throw with no intervening cleanup
uses the handler state from the search directly, without a second unwind pass.

Use the emulator measurements alongside link-time stack reports. The exception
fixtures include dynamic frames, rethrows, cleanup dispatch and indirect
destructor calls, so their executed paths are useful even when a static bound
is incomplete. Run the existing measurement and hardening checks with:

```sh
cmake --build build --config RelWithDebInfo --parallel --target avm_eh_hardening_run
```

`tests/debug/eh_stack_report.py` reports both the total high-water mark and the
additional stack below SP at the first `__cxa_throw` entry. The latter measures
the remainder of the fixture, including later throws and destructor calls; it
is not a bound for an arbitrary application. With the production runtime and
the O0/O2 fixture builds, representative additional-stack measurements are:

| Fixture | O0 bytes | O2 bytes |
| --- | ---: | ---: |
| `eh_catch_all` | 85 | 68 |
| `eh_dynamic_handler` | 64 | 64 |
| `eh_cleanup` | 89 | 93 |
| `eh_inheritance` | 154 | 137 |
| `eh_virtual_inheritance` | 142 | 135 |
| `eh_pointer_conversion` | 150 | 138 |

The context layout reductions were measured one at a time, cumulatively, over
32 fixtures at O0 and O2 (64 runs at each stage). Sizes and measured maxima are:

| Cumulative feature | Context bytes | Header bytes | Peak total bytes | Largest runtime increment bytes |
|---|---:|---:|---:|---:|
| Baseline | 15 | 59 | 197 | 158 |
| + eight-bit SP | 14 | 57 | 193 | 154 |
| + remove context.exception | 12 | 53 | 193 | 154 |

The largest total is `eh_virtual_inheritance` at O0; the largest runtime increment
is `eh_inheritance` at O0. These maxima belong to different executed paths.
No measured fixture regressed. The context and header sizes are heap costs, so
the six-byte header reduction is separate from the four-byte peak stack saving.
These changes add no static RAM. SP uses depth `0x0A00 - SP`: a captured caller
SP is at least `0x0903` because the three-byte return record is already present.
Unwinding and argument release only increase SP, with bounds checks before
encoding, so depth stays in 0..253; the full-stack endpoint is never stored.
Both contexts omit the exception pointer because the landing context's address
is already the header address in r4. Pointer-conversion mode retains its separate byte.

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

Integer arithmetic on converted stack addresses retains its 16-bit wrapping
semantics. The backend materializes the frame address before applying a
negative constant, so optimized range checks no longer fail as invalid frame
displacements. Stack-access displacement and frame-size checks remain enforced.
The row-lookup regression calls the SP encoder directly; C and C++ execution
tests cover address subtraction and wraparound with both SP and r3 frame bases.

The action-list validator runs before entering the matcher, so those frames
do not overlap. RTTI address-point offsets stay inside pointer expressions,
allowing the linker to resolve them as 24-bit relocation addends. This keeps
the classifier's saved-register area at four bytes. Stored code pointers and
the exception header retain their 24-bit layouts.

The row scanner compares clamped 16-bit PC deltas instead of retaining the
function's start, end and lookup addresses throughout the walk. One full row
address and a remaining-byte count preserve the complete 24-bit metadata
range, while the previous row's byte size recovers its address. Its fixed frame
is 32 bytes. The AVEH5 format and its validation rules are unchanged; functions
and lookups beyond the 16-bit delta range remain supported.

Function lookup releases the block end before validating a record against its
indexed successor. Site validation derives its predecessor from the fixed
record stride and receives only a one-byte predecessor flag. Their fixed
frames are 40 bytes for `find_function`, 16 for `find_site`, and 20 for
`site_ok`; the latter two overlap with one argument byte and a three-byte
return record, giving another 40-byte path.

Search and cleanup preparation match clauses before looking up the frame's
CFI row, and every successful path still validates the row before landing or
unwinding. This keeps the row address out of the live state across the matcher.
Their fixed frames are 18 and 22 bytes, respectively. Decoding SP increases
`unwind_frame` from 28 to 32 bytes, but this path stays below the measured
maximum; the matcher path determines the four-byte peak reduction.

The hierarchy matchers share 18 bytes of static scratch for their eight path
indices, traversal counters, and accumulated match identity. The descriptor
identity occupies three bytes. The object, pointer and null-pointer matchers
have fixed frames of 46, 36 and 38 bytes. The exception header does not grow.
Only one walk can be active: descriptor and memory helpers invoke no guest
callbacks, and matching completes before any cleanup or handler executes.
Each invocation resets its state, including when matching a rethrown exception.

AVM supports `__attribute__((preserve_none))` with the C argument and return
layout, including 24-bit code pointers. Only SP and the frame-pointer register
r3 remain callee-saved. Callers spill other live registers as needed, and a C
caller cannot use a sibling tail transfer into this convention. The internal
throw, rethrow, primary-rethrow and resume entries use it after their public
assembly shims, with zero-byte fixed frames. The public entries retain their
C argument layout; the shims and landing-context installer never return.

Further reductions require broader work:

- Reduce register pressure in the remaining hierarchy replay and virtual-base
  work. The object matcher still has a 46-byte fixed frame, including saved
  registers. Further scratch storage would trade more static RAM for stack.
- Reduce the remaining metadata-reader register pressure or change the packed
  unwind format. Function lookup and the site-validation chain both reach
  40 bytes, so reducing either path alone soon exposes the other. Predecoded
  records could help, but require
  coordinated runtime, image-packer and malformed-metadata validation work.
- Reclaim the throw shim's captured return record and destructor argument.
  This could recover another six bytes at throw entry, but needs matching
  stack-analysis accounting for releasing caller-owned stack space. The shims
  currently keep those bytes reserved.

## O0 container paths

AVM tree and hash insertion select key-aware and fallback overloads at compile time,
without runtime callback objects. Extraction uses the same exact-key, pair,
two-argument and piecewise-construction cases as libc++'s callback dispatcher.
The key-aware overload searches before constructing a node, so duplicates do
not allocate or move mapped arguments. A separate helper computes whether
rehashing is needed and its requested bucket count; that helper returns before
rehash begins. Bucket-count normalization also finishes before allocation, and
bucket rebuilding starts after allocation returns. A node guard
covers rehash failures, and construction still precedes any bucket changes.

Node allocation precedes argument-forwarding construction. Standard allocators
use direct allocation with alignment and overflow checks; custom allocator hooks
remain in use. Proven non-throwing construction returns an owner directly, while
potentially throwing construction retains a rollback guard. Runtime placement
construction skips redundant `construct_at` wrappers; constant evaluation retains
the standard construction path. Conditional `noexcept` on pair construction and
non-throwing allocation/deallocation helpers removes synthetic terminate paths.
Hash insertion returns the existing public map iterator directly, avoiding an
extra aggregate conversion.

Deque's single-block growth separates map allocation, block allocation, and map
transfer. Reserved map slots use split-buffer operations that cannot allocate;
pointer shifts preserve their element widths, including three-byte code pointers.
Vector append constructs the new element before relocating the old elements,
preserving arguments that alias the vector. Bulk back growth also allocates the
map, allocates all new blocks under a compact rollback guard, and then transfers
the map in separate calls. Element construction runs after capacity growth
returns. Resize keeps its shrinking iterator work out of the growing frame.

Deque insertion decodes its iterator into a scalar position before capacity
growth, then constructs and shifts elements in separate front/back helpers.
Typed slot operations replace nested deque/move-iterator algorithm adapters;
fill insertion tracks an aliased source as elements move. Emplacement retains
allocator-aware temporary construction for aliased arguments. Bulk front growth
uses the same allocation/commit phases as back growth. The standard-allocator
block rollback guard stores only its map pointer; custom allocators retain their
allocation and construction hooks.

Input and forward ranges use an allocator-aware staging buffer with a pointer,
constructed length and actual allocation count (six bytes with `std::allocator`).
Staging, reallocation and transfer run in separate phases. Reserved-capacity
checks tail-transfer into growth, releasing their frames even at O0. The public
input/forward insertion dispatchers are inlined; element-moving loops remain
outlined. C++23 range and initializer-list insertion use the same scalar helpers.

Multi-key hash insertion separates bucket growth from equivalent-key lookup.
Hint validation finishes before growth; a valid hint still inserts before the
hinted equivalent element, and fallback insertion retains contiguous equivalent
groups. The node owner covers construction, hashing, lookup, and bucket failure.
Rehash preserves the order of existing equivalent elements.

AVM rejects bucket counts above its address-difference limit before allocation.
Normalization passes such requests directly to that check, keeping the prime
search within its supported range. Shrink normalization also checks its minimum
bucket requirement before prime rounding. Thus `rehash(SIZE_MAX)` throws
`bad_array_new_length` without allocating or changing the map, and the failure
does not retain the normalization frame on the exception path.

Representative O0 machine frames from the fixtures are:

| Function | Exceptions disabled | Exceptions enabled |
|---|---:|---:|
| Tree piecewise insertion | 69 bytes (43 locals, 26 spills) | 77 bytes (49 locals, 28 spills) |
| Hash piecewise insertion | 69 bytes (41 locals, 28 spills) | 81 bytes (47 locals, 34 spills) |
| Hash growth decision | 29 bytes | 29 bytes |
| Hash bucket-count normalization | 24 bytes | 24 bytes |
| Deque single-block back growth | 26 bytes | 34 bytes |
| Deque bulk back growth | 26 bytes | 32 bytes |
| Deque count insertion | 24 bytes | 24 bytes |

The disabled-exception insertion examples use an rvalue key and empty mapped
tuple; the enabled-exception examples use two const-reference tuples. The
growth-decision and normalization frames are absent from the allocation/throw
paths. Fixture holders use static raw storage with explicit construction and
destruction, and exception operations run directly in small functions rather
than through nested forwarding callbacks.

| O0 fixture | Largest known static path | Measured execution peak |
|---|---:|---:|
| `libcxx_containers` | 238 bytes | 197 bytes |
| `eh_libcxx_containers` | 256 bytes | 217 bytes |
| `libcxx_container_growth` | 254 bytes | 251 bytes |
| `libcxx_unordered_multi` | 256 bytes | 190 bytes |
| `libcxx_deque_growth` | 213 bytes | 148 bytes |
| `libcxx_deque_insert` | 250 bytes | 187 bytes |
| `libcxx_deque_storage` | 239 bytes | 225 bytes |
| `eh_libcxx_deque_insert` | 255 bytes | 213 bytes |

All eight fixtures link and execute at all six optimization levels without
overrides. The first two static maxima pass through associative insertion and allocation
failure into the exception matcher. The linker reports incomplete whole-program
bounds, so these figures describe known paths, not a proof for every execution.
Unwind metadata validation covers all 130 positive exception images.

Representative isolated O0 insertion probes measure:

| Operation | Largest known static path |
|---|---:|
| Empty deque `insert(begin(), 3, 42)` | 229 bytes |
| Single-element insert or emplace | 241 bytes |
| Pointer-range insert | 235 bytes |
| Initializer-list insert | 249 bytes |
| Input or forward iterator insert, with an automatic three-element array | 236 bytes |
| C++23 bidirectional/input/forward range insert | 235 / 246 / 250 bytes |
| C++23 bidirectional/input/forward `prepend_range` | 239 / 250 / 254 bytes |
| C++23 bidirectional/input/forward `append_range` | 212 / 239 / 218 bytes |

The count-insertion frame is 24 bytes rather than 156. Its known path no longer
retains iterator-move adapters, including branches that are inactive when the
deque starts empty.

Hosted allocation also keeps automatic payloads and ownership holders in the
fixtures. AVM inlines `std::function`'s by-value forwarding constructor and the
scalar `make_shared`/`allocate_shared` and allocation-guard forwarding layers.
The function target's empty base constructor is non-throwing; target copy/move
construction is conditionally non-throwing. Throwing targets retain their
allocation rollback and exception propagation.

| O0 hosted fixture | Largest known static path | Measured execution peak |
|---|---:|---:|
| `eh_libcxx_functional` (automatic 24-byte callable) | 245 bytes | 152 bytes |
| `libcxx_vocabulary` (automatic payload, any, shared and weak holders together) | 256 bytes | 197 bytes |
| `eh_libcxx_allocation_failures` | 248 bytes | 202 bytes |
| `eh_libcxx_vocabulary` | 171 bytes | 163 bytes |

All four hosted fixtures execute at all six optimization levels. Their known
paths include allocation failure and the exception matcher. These are fixture
bounds; larger user objects, iterators or callbacks require their own analysis.

## Hosted algorithms, adaptors and numerics

AVM's `stable_sort` avoids libc++'s radix counters and recursive merge machinery.
A small integer probe previously produced a 1091-byte radix-sort frame. The
replacement searches the sorted prefix with binary search, then moves one value
into place in a separate function. It uses O(N log N) comparisons and O(N²)
element moves. It needs no allocation or recursive stack, but large arrays and
expensive element moves can be slower. The exported default scalar `sort`
functions now use the same nonrecursive heap dispatcher as generic AVM sorting.
Scalar byte/word algorithms also avoid vector temporaries on AVM.

The execution-policy backend dispatches directly to serial algorithms. This is
permitted for all four standard policies; the `noexcept` boundary still terminates
on an element callback's exception. Direct dispatch avoids nested default-backend
algorithms, callback objects and optional results. Exclusive scans have direct
policy wrappers as well. The execution feature macro advertises the policy types;
the parallel-algorithm feature macro remains undefined while overloads are missing.

Range adaptors avoid extra invocation layers when piping and binding arguments.
Filter traversal and positive-count dropping use direct loops. Iterator caches
store their active union member directly instead of optional's inheritance layers;
pointer caches need only a pointer and an engagement flag. Their tests cover
constant evaluation, non-propagation, nonmovable cached values, destruction and
throwing replacement. Classic `copy` uses a direct loop for allocating insertion
adaptors, avoiding iterator unwrap/result adapters.

The 32-bit LCG helpers use a genuine 32-bit word, rather than 16-bit `unsigned`.
Ranlux scalar seeding normalizes even a 64-bit seed before using the prescribed
31-bit auxiliary generator. Its modulus and resulting engine sequences are
unchanged. Full-width generators use a compact masking adaptor in
`uniform_int_distribution`, and 16-bit results use 16-bit unsigned range arithmetic.
`random_device` releases its ADC/timer sampling frames before throwing an error.
It returns all 16 result bits and leaves the C PRNG state untouched.

`gslice` allocates only its flattened indices, computing coordinates as mixed-radix
indices without a second traversal array. Its allocation and fill phases are
separate functions. Mask index filling likewise runs after its allocation phase.
The valarray tests separate independent expressions and use static immutable test
inputs/expectations, retaining automatic array owners and selection objects.
The four-view pipeline also keeps its immutable input in static storage and its
view and iterators automatic. Larger compositions and caller frames still need
separate analysis.

| O0 fixture | Largest known static path | Measured execution peak |
|---|---:|---:|
| `libcxx_stable_sort` | 144 bytes | 144 bytes |
| `libcxx_execution` | 234 bytes | 234 bytes |
| `libcxx_range_adaptors` | 254 bytes | 254 bytes |
| `libcxx_random_engines` | 243 bytes | 213 bytes |
| `libcxx_random_device` | 218 bytes | 117 bytes |
| `libcxx_valarray` | 256 bytes | 174 bytes |
| `eh_libcxx_algorithms` | 219 bytes | 173 bytes |
| `eh_libcxx_execution` | 254 bytes | 208 bytes |
| `eh_libcxx_random_device` | 225 bytes | 221 bytes |
| `eh_libcxx_valarray` | 254 bytes | 210 bytes |

All ten fixtures link and execute at O0/O1/O2/O3/Os/Oz without optimization
overrides. The first three have complete linker bounds; the remaining figures
are known-path analyses with incomplete whole-program bounds. Observed peaks
cover the tested inputs only. Unwind validation covers 180 positive images,
including the new ordinary images that retain exception support, and two images
without exception metadata. RTTI/cast checks and the full benchmark suite pass;
existing instruction, C and C++ benchmark timings are unchanged.

The fixed memory layout remains a separate limit: `mt19937` requires 2498 bytes,
`mt19937_64` has a similarly large state, and `knuth_b` requires 1032 bytes.
None fits the 1 KiB static/heap region. Alias parameters are checked, and
small-state instances exercise the MT/shuffle recurrences against independent
sequences; this does not establish execution of the full-state standard aliases.

## ELF metadata

LLVM automatically emits `.stack_sizes` using the finalized machine frame.
AVM supplements the generic emitter for dynamic allocas with the known fixed
frame and an incomplete marker. Each function's `.avm.stackcalls` records are
emitted after its body. Each nine-byte record contains:

| Offset | Field |
| --- | --- |
| 0 | Caller ELF text address, three bytes, `R_AVM_DEBUG24` relocation |
| 3 | Direct callee ELF text address, three bytes, or an indirect gap reason code |
| 6 | Outgoing argument bytes, two bytes, little endian |
| 8 | Flags: 1 = indirect, 2 = true tail transfer, 4 = incomplete, 8 = function marker, 16 = init array, 32 = fini array, 64 = local registry, 128 = guarded weak hook |

Indirect gap codes are 0 (unspecified/legacy), 1 (unsupported or unknown pointer
flow), and 3 (iteration limit). Dispatch flags are exclusive;
array/registry flags require an indirect call, while a guarded weak hook can be
direct or indirect. A separate `.avm.stackdtors` section contains seven-byte
records: relocated caller (3), relocated registered target or zero (3), and
kind (1). Each registration starts with kind 2, followed by candidate records
of kind 0 or an unknown record of kind 1. These sections follow the registering
text through GC and relocatable links and are consumed by final executable links.

Every generated function has a function marker, including leaves, certifying
that its machine calls were recorded. A marker has zero callee and argument
fields and represents no call; adding flag 4 marks it incomplete. This avoids
claiming completeness for legacy objects with only `.stack_sizes`.
`.3byte` emits raw three-byte ELF addresses for analysis and debug
metadata; `.progptr` continues to emit packed interpreter program pointers.

All metadata sections use `SHF_LINK_ORDER` and the defining text section's
COMDAT group, following LLVM's existing `.stack_sizes` convention. Relocations
are resolved by section and offset before relaxation, so local functions,
aliases and multiple functions in one text section are supported. Metadata
does not keep dead text alive. Relocatable (`-r`) links retain the records for
a later executable link. Executable links consume these sections, including
their relocation sections, so the final ELF/image has no metadata or runtime
cost. The report flag prints a diagnostic; it does not retain metadata.

The shared ABI constants and metadata flags are defined in
`llvm/include/llvm/BinaryFormat/AVM.h` in the LLVM fork.
