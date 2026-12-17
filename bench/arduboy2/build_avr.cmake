cmake_minimum_required(VERSION 3.20)

get_filename_component(tool_dir "${AVR_GCC}" DIRECTORY)
if(NOT AVR_GCC)
    find_program(default_avr_gcc avr-gcc REQUIRED)
    set(AVR_GCC "${default_avr_gcc}")
    get_filename_component(tool_dir "${AVR_GCC}" DIRECTORY)
endif()
find_program(AVR_GXX avr-g++ HINTS "${tool_dir}" REQUIRED)
if(NOT AVR_OBJCOPY)
    find_program(default_avr_objcopy avr-objcopy HINTS "${tool_dir}" REQUIRED)
    set(AVR_OBJCOPY "${default_avr_objcopy}")
endif()
if(NOT AVR_OBJDUMP)
    find_program(default_avr_objdump avr-objdump HINTS "${tool_dir}" REQUIRED)
    set(AVR_OBJDUMP "${default_avr_objdump}")
endif()

set(core "${ARDUINO_AVR}/cores/arduino")
set(library "${ARDUBOY2}/src")
set(flags -mmcu=atmega32u4 -DF_CPU=16000000UL -DARDUINO=10819
    -DARDUINO_AVR_LEONARDO -DARDUINO_ARCH_AVR -O2 -g -ffunction-sections -fdata-sections
    "-I${library}" "-I${core}" "-I${ARDUINO_AVR}/variants/leonardo"
    "-I${ARDUINO_AVR}/libraries/EEPROM/src")

file(MAKE_DIRECTORY "${OUTPUT_DIR}")
set(core_objects)
foreach(source wiring hooks)
    set(object "${OUTPUT_DIR}/${source}.o")
    execute_process(COMMAND "${AVR_GCC}" ${flags} -std=gnu11
        -c "${core}/${source}.c" -o "${object}" COMMAND_ERROR_IS_FATAL ANY)
    list(APPEND core_objects "${object}")
endforeach()

# Arduino init() supplies the timers for the real Arduboy2 boot sequence.
# The benchmark supplies main() and does not use USB or the Arduino sketch loop.
file(GLOB library_sources "${library}/*.cpp")
execute_process(COMMAND "${AVR_GXX}" ${flags} -std=gnu++11 -fno-exceptions
    -fno-threadsafe-statics -Wl,--gc-sections
    "${SOURCE_DIR}/main.cpp" "${SOURCE_DIR}/logic.cpp" "${SOURCE_DIR}/sprites.cpp"
    "${SOURCE_DIR}/hud.cpp" "${SOURCE_DIR}/frame.cpp" "${SOURCE_DIR}/shapes.cpp"
    ${library_sources} "${core}/Print.cpp" "${core}/WMath.cpp" "${core}/new.cpp"
    ${core_objects} -o "${OUTPUT_DIR}/arduboy2.elf" COMMAND_ERROR_IS_FATAL ANY)
execute_process(COMMAND "${AVR_OBJCOPY}" -O ihex -R .eeprom "${OUTPUT_DIR}/arduboy2.elf"
    "${OUTPUT_DIR}/arduboy2.hex" COMMAND_ERROR_IS_FATAL ANY)
execute_process(COMMAND "${AVR_OBJDUMP}" -d -C "arduboy2.elf"
    WORKING_DIRECTORY "${OUTPUT_DIR}" OUTPUT_FILE "${LISTING}" COMMAND_ERROR_IS_FATAL ANY)
