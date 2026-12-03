set(crt_lto_sources runtime/startup)
set(crt_lto_opaque "${crt_lto_sources}/crt_lto_opaque.c")
avm_fixture(${crt_lto_sources}/crt_lto_main.c KIND C SUITE crt_lto OPT_LEVELS O2
    STARTUP crt0.o COMPILE_OPTIONS -flto=full -g
    SUPPORT_SOURCES "${crt_lto_opaque}" SUPPORT_OPTIONS -fno-lto
    EXPECTED ${crt_lto_sources}/crt_lto_main_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_sketch.c KIND C SUITE crt_lto OPT_LEVELS O2
    STARTUP crt0_sketch.o COMPILE_OPTIONS -flto=full
    SUPPORT_SOURCES ${crt_lto_sources}/crt_lto_loop.c "${crt_lto_opaque}"
    EXPECTED ${crt_lto_sources}/crt_lto_sketch_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_stack.c KIND C SUITE crt_lto OPT_LEVELS O2
    STARTUP crt0_sketch.o COMPILE_OPTIONS -flto=full
    SUPPORT_SOURCES "${crt_lto_opaque}" SUPPORT_OPTIONS -fno-lto
    EXPECTED ${crt_lto_sources}/crt_lto_stack_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_pass.c KIND C SUITE crt_lto OPT_LEVELS O2
    COMPILE_OPTIONS -flto=full EXPECTED ${crt_lto_sources}/crt_lto_pass_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_fail.c KIND C SUITE crt_lto OPT_LEVELS O2
    COMPILE_OPTIONS -flto=full EXPECTED ${crt_lto_sources}/crt_lto_fail_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_limit.c KIND C SUITE crt_lto OPT_LEVELS O2
    STARTUP crt0_sketch.o COMPILE_OPTIONS -flto=full -DCRT_FRAME_BYTES=251
    EXPECTED ${crt_lto_sources}/crt_lto_limit_output.txt)
avm_fixture(${crt_lto_sources}/crt_lto_eh.cpp KIND CXX SUITE crt_lto OPT_LEVELS O2
    STARTUP crt0_sketch.o COMPILE_OPTIONS -flto=full -fexceptions -g
    EXPECTED ${crt_lto_sources}/crt_lto_eh_output.txt)
