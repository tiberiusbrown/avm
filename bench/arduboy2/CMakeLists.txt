include(ExternalProject)
if(POLICY CMP0135)
    cmake_policy(SET CMP0135 NEW)
endif()

# Download only when building the comparison. Pin the Arduino releases so
# the native library and Arduino Print implementation are reproducible.
set(downloads "${CMAKE_BINARY_DIR}/arduboy2-bench-downloads")
set(arduboy_source "${CMAKE_CURRENT_BINARY_DIR}/Arduboy2")
set(arduino_source "${CMAKE_CURRENT_BINARY_DIR}/ArduinoCore-avr")
ExternalProject_Add(avm_bench_arduboy2_upstream
    URL https://downloads.arduino.cc/libraries/github.com/MLXXXp/Arduboy2-6.0.0.zip
    URL_HASH SHA256=fd9e141e97deb5a4e7251fc6761b20ed5bb62785394e55a3ac3df5c31d7e20da
    DOWNLOAD_DIR "${downloads}" SOURCE_DIR "${arduboy_source}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "" EXCLUDE_FROM_ALL TRUE)
ExternalProject_Add(avm_bench_arduino_avr_core
    URL https://downloads.arduino.cc/cores/staging/avr-1.8.6.tar.bz2
    URL_HASH SHA256=ff1d17274b5a952f172074bd36c3924336baefded0232e10982f8999c2f7c3b6
    DOWNLOAD_DIR "${downloads}" SOURCE_DIR "${arduino_source}"
    CONFIGURE_COMMAND "" BUILD_COMMAND "" INSTALL_COMMAND "" EXCLUDE_FROM_ALL TRUE)

set(bench_sources)
set(bench_objects)
foreach(name main logic sprites hud frame shapes)
    set(source "${CMAKE_CURRENT_SOURCE_DIR}/${name}.cpp")
    set(object "${CMAKE_CURRENT_BINARY_DIR}/avm/${name}.o")
    list(APPEND bench_sources "${source}")
    list(APPEND bench_objects "${object}")
    avm_add_object(OUTPUT "${object}" SOURCE "${source}" LANGUAGE CXX
        DEPENDS avm_sysroot)
endforeach()

set(avm_image "${CMAKE_CURRENT_BINARY_DIR}/avm/arduboy2.bin")
set(listings "${AVM_BENCH_BUILD_DIR}/disassembly/arduboy2")
avm_add_image(OBJECTS ${bench_objects}
    OUTPUT_ELF "${CMAKE_CURRENT_BINARY_DIR}/avm/arduboy2.elf"
    OUTPUT_IMAGE "${avm_image}" ENTRY _start
    STARTUP "${AVM_SYSROOT_DIR}/lib/crt0.o"
    LIBRARIES "${AVM_SYSROOT_DIR}/lib/libavm.a" "${AVM_SYSROOT_DIR}/lib/libavm-builtins.a"
    DISASSEMBLY "${listings}/avm.asm" GC_SECTIONS DEPENDS avm_sysroot)

set(avr_dir "${CMAKE_CURRENT_BINARY_DIR}/avr")
set(avr_hex "${avr_dir}/arduboy2.hex")
add_custom_command(OUTPUT "${avr_hex}" "${avr_dir}/arduboy2.elf" "${listings}/avr.asm"
    COMMAND "${CMAKE_COMMAND}" -E make_directory "${listings}"
    COMMAND "${CMAKE_COMMAND}"
        "-DAVR_GCC=${AVM_AVR_GCC}" "-DAVR_OBJCOPY=${AVM_AVR_OBJCOPY}"
        "-DAVR_OBJDUMP=${AVM_AVR_OBJDUMP}"
        "-DARDUINO_AVR=${arduino_source}" "-DARDUBOY2=${arduboy_source}"
        "-DSOURCE_DIR=${CMAKE_CURRENT_SOURCE_DIR}" "-DOUTPUT_DIR=${avr_dir}"
        "-DLISTING=${listings}/avr.asm" -P "${CMAKE_CURRENT_SOURCE_DIR}/build_avr.cmake"
    DEPENDS avm_bench_arduboy2_upstream avm_bench_arduino_avr_core
        ${bench_sources} benchmark.h workloads.inc build_avr.cmake
    COMMENT "Building native ATmega32U4 Arduboy2 benchmarks" VERBATIM)

add_custom_target(avm_arduboy2_bench_run
    COMMAND "$<TARGET_FILE:avm_bench>" --arduboy2-comparison "${avm_image}" "${avr_hex}"
        "${AVM_BENCH_BUILD_DIR}/results/cycles_arduboy2.md"
    DEPENDS avm_bench "${avm_image}" "${avr_hex}" "${listings}/avm.asm" "${listings}/avr.asm"
    COMMENT "Comparing AVM and native AVR Arduboy2 workloads" USES_TERMINAL VERBATIM)
