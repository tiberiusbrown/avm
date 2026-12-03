get_property(crt_lto_images GLOBAL PROPERTY AVM_FIXTURE_IMAGES_crt_lto)
set(crt_lto_dir "${CMAKE_CURRENT_BINARY_DIR}/crt_lto")

function(avm_crt_lto_c_variant fixture variant startup)
    avm_fixture_variant("crt_lto_${fixture}" KIND C STARTUP "${startup}"
        DIRECTORY "${crt_lto_dir}/${variant}/O2" OUTPUT_PREFIX result ${ARGN})
    set(crt_lto_images ${crt_lto_images} "${result_IMAGE}" PARENT_SCOPE)
endfunction()

# Baselines preserve the physical startup call with the same application code.
avm_crt_lto_c_variant(main native-start "${AVM_SYSROOT_DIR}/lib/crt0.o"
    COMPILE_OPTIONS -flto=full -g SUPPORT_OPTIONS -fno-lto)
avm_crt_lto_c_variant(stack native-start "${AVM_SYSROOT_DIR}/lib/crt0_sketch.o"
    COMPILE_OPTIONS -flto=full SUPPORT_OPTIONS -fno-lto)
avm_crt_lto_c_variant(main native-entry crt0.lto.o
    COMPILE_OPTIONS -fno-lto SUPPORT_OPTIONS -fno-lto)
avm_crt_lto_c_variant(sketch native-loop crt0_sketch.o
    COMPILE_OPTIONS -flto=full SUPPORT_OPTIONS -fno-lto)
avm_crt_lto_c_variant(main escaping crt0.o
    COMPILE_OPTIONS -flto=full -DCRT_ESCAPE_ENTRY SUPPORT_OPTIONS -fno-lto)
foreach(fixture IN ITEMS main sketch pass)
    if(fixture STREQUAL "main")
        set(startup crt0.o)
    elseif(fixture STREQUAL "sketch")
        set(startup crt0_sketch.o)
    else()
        set(startup crt0_test.o)
    endif()
    avm_crt_lto_c_variant(${fixture} preserve "${startup}"
        COMPILE_OPTIONS -flto=full -DCRT_PRESERVE_NONE)
    avm_crt_lto_c_variant(${fixture} retained "${startup}"
        COMPILE_OPTIONS -flto=full -DCRT_PRESERVE_NONE -DCRT_NOINLINE
        LINK_OPTIONS --lto-O0)
endforeach()
foreach(mode IN ITEMS native full)
    # Compare setup-only frame storage with and without startup inlining.
    if(mode STREQUAL "native")
        set(startup "${AVM_SYSROOT_DIR}/lib/crt0_sketch.o")
    else()
        set(startup crt0_sketch.o)
    endif()
    avm_crt_lto_c_variant(sketch "${mode}-setup-storage" "${startup}"
        COMPILE_OPTIONS -flto=full -DCRT_SETUP_STORAGE)
endforeach()

avm_fixture_variant(crt_lto_eh STARTUP crt0_sketch.o DIRECTORY "${crt_lto_dir}/eh/O2"
    OUTPUT_PREFIX crt_retained_eh COMPILE_OPTIONS -flto=full -fexceptions -DCRT_NOINLINE)
avm_fixture_variant(eh_unhandled DIRECTORY "${crt_lto_dir}/eh/O2"
    OUTPUT_PREFIX crt_unhandled COMPILE_OPTIONS -flto=full -fexceptions)

set(crt_overflow "${crt_lto_dir}/overflow.o")
avm_add_object(OUTPUT "${crt_overflow}"
    SOURCE "${AVM_FIXTURE_C_crt_lto_limit}" LANGUAGE C
    COMPILE_OPTIONS -flto=full -DCRT_FRAME_BYTES=252 DEPENDS avm_sysroot)
set(crt_oversized_frame "${crt_lto_dir}/oversized_frame.o")
avm_add_object(OUTPUT "${crt_oversized_frame}"
    SOURCE "${AVM_FIXTURE_C_crt_lto_limit}" LANGUAGE C
    COMPILE_OPTIONS -flto=full -DCRT_FRAME_BYTES=255 -DCRT_OVERSIZED_FRAME DEPENDS avm_sysroot)

set(crt_debug_options)
set(crt_debug_dependencies)
if(TARGET avm_lldb)
    set(crt_debug "${crt_lto_dir}/crt_lto_debug")
    avm_add_object(OUTPUT "${crt_debug}.o" LANGUAGE C
        SOURCE "${CMAKE_CURRENT_SOURCE_DIR}/runtime/startup/crt_lto_debug.c"
        COMPILE_OPTIONS -g -flto=full DEPENDS avm_sysroot)
    avm_add_image(OBJECTS "${crt_debug}.o" OUTPUT_ELF "${crt_debug}.elf"
        OUTPUT_IMAGE "${crt_debug}.bin" ENTRY _start
        STARTUP "${AVM_SYSROOT_DIR}/lib/crt0_sketch.lto.o"
        GC_SECTIONS DEPENDS avm_sysroot)
    list(APPEND crt_debug_options --debug-elf "${crt_debug}.elf"
        --lldb "${AVM_SDK_BUILD_BIN}/avm-lldb${CMAKE_EXECUTABLE_SUFFIX}")
    list(APPEND crt_debug_dependencies avm_lldb "${crt_debug}.bin")
endif()

avm_add_check(avm_crt_lto_verify
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_" --opt O2
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_(main|stack)$" --opt O2
        --c-bin-dir "${crt_lto_dir}/native-start"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_main$" --opt O2
        --c-bin-dir "${crt_lto_dir}/native-entry"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_sketch$" --opt O2
        --c-bin-dir "${crt_lto_dir}/native-loop"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_main$" --opt O2
        --c-bin-dir "${crt_lto_dir}/escaping"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_(main|sketch|pass)$" --opt O2
        --c-bin-dir "${crt_lto_dir}/preserve"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_(main|sketch|pass)$" --opt O2
        --c-bin-dir "${crt_lto_dir}/retained"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_sketch$" --opt O2
        --c-bin-dir "${crt_lto_dir}/native-setup-storage"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^crt_lto_sketch$" --opt O2
        --c-bin-dir "${crt_lto_dir}/full-setup-storage"
    COMMAND "$<TARGET_FILE:avm_tests>" --filter "^(crt_lto_eh|eh_unhandled)$" --opt O2
        --cpp-bin-dir "${crt_lto_dir}/eh"
    COMMAND "${Python3_EXECUTABLE}" "${CMAKE_CURRENT_SOURCE_DIR}/runtime/startup/verify.py"
        --lld "${AVM_LD_LLD}" --objdump "$<TARGET_FILE:llvm-objdump>"
        --nm "$<TARGET_FILE:llvm-nm>" --dwarfdump "$<TARGET_FILE:llvm-dwarfdump>"
        --lib "${AVM_SYSROOT_DIR}/lib" --c "${AVM_C_TEST_BINARY_DIR}/O2"
        --cpp "${AVM_CXX_TEST_BINARY_DIR}/O2" --work "${crt_lto_dir}" ${crt_debug_options}
    DEPENDS avm_tests llvm-objdump llvm-nm llvm-dwarfdump
        ${crt_lto_images} "${crt_retained_eh_IMAGE}" "${crt_unhandled_IMAGE}"
        "${crt_overflow}" "${crt_oversized_frame}" ${crt_debug_dependencies}
    VERBATIM)
