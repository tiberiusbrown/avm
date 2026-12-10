cmake_minimum_required(VERSION 3.20)
project(lasertank_port LANGUAGES NONE)

if(NOT COMMAND avm_add_program)
    find_package(AVM CONFIG REQUIRED HINTS "${AVM_SDK_ROOT}/share/avm/cmake")
endif()

avm_add_program(lasertank_port_game
    SOURCES main.c board.c play.c render.c ui.c data.c catalog.S
    STARTUP crt0_sketch.o
    COMPILE_OPTIONS -std=c23 -flto=full "-DLASERTANK_LEVELS=\"${CMAKE_CURRENT_SOURCE_DIR}/levels.bin\""
    LINK_OPTIONS -flto=full -Wl,--lto-O2
    DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/levels.bin"
    BUILD_DIR "${CMAKE_CURRENT_BINARY_DIR}")

get_target_property(game_elf lasertank_port_game AVM_ELF)
if(TARGET avm_sdk_tools)
    set(packer "$<TARGET_FILE:llvm-avm-image>")
    set(firmware_dir "${AVM_SDK_BUILD_BIN}/avm")
    set(packaging_dependencies llvm-avm-image avm_interpreter_sdk)
else()
    set(packer "${AVM_SDK_ROOT}/bin/avm-image")
    if(CMAKE_HOST_WIN32)
        string(APPEND packer ".exe")
    endif()
    set(firmware_dir "${AVM_SDK_ROOT}/bin/avm")
    set(packaging_dependencies "${packer}")
endif()

set(fx_package "${CMAKE_CURRENT_BINARY_DIR}/lasertank_port.arduboy")
set(fxc_package "${CMAKE_CURRENT_BINARY_DIR}/lasertank_port.fxc.arduboy")
set(fx_firmware "${firmware_dir}/interp.hex")
set(fxc_firmware "${firmware_dir}/interp.fxc.hex")
set(metadata --title "LaserTank" --author "Peter Brown" --game-version "1.0"
    --description "Guide your tank to the flag in 2,250 puzzles.")
add_custom_command(OUTPUT "${fx_package}"
    COMMAND "${packer}" "${game_elf}" --interpreter "${fx_firmware}" ${metadata} -o "${fx_package}"
    DEPENDS "${game_elf}" "${fx_firmware}" ${packaging_dependencies}
    VERBATIM)
add_custom_command(OUTPUT "${fxc_package}"
    COMMAND "${packer}" "${game_elf}" --interpreter "${fxc_firmware}" ${metadata} -o "${fxc_package}"
    DEPENDS "${game_elf}" "${fxc_firmware}" ${packaging_dependencies}
    VERBATIM)

# Keep the playable copies when cleaning the build directory.
add_custom_target(lasertank_port ALL
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${fx_package}" "${CMAKE_CURRENT_SOURCE_DIR}/lasertank_port.arduboy"
    COMMAND "${CMAKE_COMMAND}" -E copy_if_different "${fxc_package}" "${CMAKE_CURRENT_SOURCE_DIR}/lasertank_port.fxc.arduboy"
    DEPENDS "${fx_package}" "${fxc_package}"
    VERBATIM)
