"""Check final CRT calls, inline debug information and physical stack bounds."""

import argparse
from pathlib import Path
import re
import subprocess


def run(*command, check=True, timeout=None):
    return subprocess.run(command, check=check, text=True, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, timeout=timeout)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("lld", "objdump", "nm", "dwarfdump", "lib", "c", "cpp", "work"):
        parser.add_argument(f"--{name}", type=Path, required=True)
    parser.add_argument("--lldb", type=Path)
    parser.add_argument("--debug-elf", type=Path)
    args = parser.parse_args()

    def calls(directory, fixture, present=(), absent=()):
        path = directory / f"{fixture}.elf"
        disassembly = run(args.objdump, "-d", "--disassemble-symbols=_start",
                          "--symbolize-operands", path).stdout
        assert "<_start>:" in disassembly, (path, disassembly)
        assert not re.search(r"\sret\s*$", disassembly, re.M), (path, disassembly)
        for name in present + absent:
            found = re.search(rf"\bcall\w*[ \t]+{name}$", disassembly, re.M)
            assert bool(found) == (name in present), (path, name, disassembly)

    entries = (("main", ("main",)), ("sketch", ("setup", "loop")),
               ("pass", ("avm_test_main",)))
    for fixture, names in entries:
        fixture = f"crt_lto_{fixture}"
        calls(args.c, fixture, absent=names)
        calls(args.work / "preserve/O2", fixture, absent=names)
        calls(args.work / "retained/O2", fixture, present=names)
    calls(args.c, "crt_lto_fail", absent=("avm_test_main",))
    calls(args.c, "crt_lto_stack", present=("stack_helper",), absent=("loop",))
    calls(args.work / "native-start/O2", "crt_lto_main", present=("main",))
    calls(args.work / "native-entry/O2", "crt_lto_main", present=("main",))
    calls(args.work / "native-loop/O2", "crt_lto_sketch", present=("loop",), absent=("setup",))
    calls(args.cpp, "crt_lto_eh", absent=("loop",))
    calls(args.work / "eh/O2", "crt_lto_eh", present=("loop",))
    escaping = args.work / "escaping/O2"
    calls(escaping, "crt_lto_main", absent=("main",))
    symbols = run(args.nm, "--defined-only", escaping / "crt_lto_main.elf").stdout
    assert re.search(r"\bt main$", symbols, re.M), symbols
    dwarf = run(args.dwarfdump, "--debug-info", args.c / "crt_lto_main.elf").stdout
    assert re.search(r'DW_TAG_inlined_subroutine\s+DW_AT_abstract_origin[^\n]*"main"', dwarf), dwarf
    if args.lldb:
        dwarf = run(args.dwarfdump, "--debug-info", args.debug_elf).stdout
        inlined_loop = re.search(r'DW_TAG_inlined_subroutine\s+DW_AT_abstract_origin[^\n]*"loop"\)'
                                 r'\s+DW_AT_low_pc\s+\((0x[0-9a-f]+)\)', dwarf)
        assert inlined_loop, dwarf
        sections = run(args.objdump, "-h", args.debug_elf).stdout
        flash = re.search(r"^\s*\d+\s+\.flash\s+([0-9a-f]+)\s+([0-9a-f]+)", sections, re.M)
        assert flash, sections
        size, start = (int(value, 16) for value in flash.groups())
        assert start <= int(inlined_loop[1], 16) < start + size, (inlined_loop[1], flash[0])
        source = Path(__file__).with_name("crt_lto_debug.c")
        line = next(i for i, text in enumerate(source.read_text().splitlines(), 1)
                    if "__avm_debug_putc('L')" in text)
        for breakpoint in ("--name loop", f"--file {source.name} --line {line}"):
            output = run(args.lldb, "--no-lldbinit", "--batch",
                         "-o", f"breakpoint set {breakpoint}", "-o", "run",
                         "-o", "thread backtrace", args.debug_elf, timeout=20).stdout
            assert "stop reason = breakpoint 1.1" in output, output
            assert re.search(r"`loop at .*?\[inlined\]", output), output
            raw_entry = re.search(r"frame #\d+: (0x[0-9a-f]+) [^\n]*`_start at ", output)
            assert raw_entry and int(raw_entry[1], 16) == int(inlined_loop[1], 16), output

    def stack(label, startup, *objects, error=None):
        path = args.work / f"{label}.stack.elf"
        result = run(args.lld, "--entry=_start", "--gc-sections", "--avm-print-stack-usage",
                     "-o", path, args.lib / startup, *objects, args.lib / "libavm.a",
                     args.lib / "libavm-builtins.a", check=False)
        report = result.stdout
        (args.work / f"{label}.stack.log").write_text(report, encoding="utf-8")
        if error:
            assert result.returncode and re.search(error, report), report
            return None, report
        assert result.returncode == 0, report
        bound = re.search(r"AVM maximum provable stack usage is (\d+) bytes; complete bound: yes",
                          report)
        assert bound, report
        return int(bound[1]), report

    objects = [args.c / f"crt_lto_stack{suffix}.o" for suffix in ("", "_crt_lto_opaque")]
    native, native_path = stack("native-entry-call", "crt0_sketch.o", *objects)
    full, full_path = stack("inlined-entry-call", "crt0_sketch.lto.o", *objects)
    assert "loop: frame 0" in native_path and "loop:" not in full_path, (
        native_path, full_path)
    assert "stack_helper: frame" in native_path and "stack_helper: frame" in full_path, (
        native_path, full_path)
    assert native - full == 3, (native_path, full_path)
    calls(args.work / "native-start/O2", "crt_lto_stack", present=("loop",))

    for mode, startup in (("native", "crt0_sketch.o"), ("full", "crt0_sketch.lto.o")):
        directory = args.work / f"{mode}-setup-storage/O2"
        units = [directory / f"crt_lto_sketch{suffix}.o"
                 for suffix in ("", "_crt_lto_loop", "_crt_lto_opaque")]
        bound, report = stack(f"{mode}-setup-storage", startup, *units)
        frame = re.search(r"_start: frame (\d+)", report)
        assert frame and "emit_loop_count: frame" in report, report
        print(f"{mode} CRT setup storage has a {frame[1]}-byte startup frame "
              f"and a {bound}-byte stack bound.")
    calls(args.work / "full-setup-storage/O2", "crt_lto_sketch", absent=("setup", "loop"))

    exact, report = stack("exact", "crt0_sketch.lto.o", args.c / "crt_lto_limit.o")
    assert exact == 256 and "_start: frame 253" in report and "emit_limit: frame 0" in report, report
    stack("overflow", "crt0_sketch.lto.o", args.work / "overflow.o",
          error=r"AVM maximum provable stack usage is 257 bytes; limit is 256 bytes")
    stack("oversized-frame", "crt0_sketch.lto.o", args.work / "oversized_frame.o",
          error=r"AVM stack frame size \(\d+\) exceeds limit \(256\).*'_start'")
    print(f"Removing the entry call reduced the complete bound from {native} to {full} bytes.")


if __name__ == "__main__":
    main()
