include_guard(GLOBAL)

include(CMakeParseArguments)

set(AVM_CAPTURE_STDERR_SCRIPT
    "${CMAKE_CURRENT_LIST_DIR}/RunAndCaptureStderr.cmake")
set(AVM_FOCUSED_DISASSEMBLE_SCRIPT
    "${CMAKE_CURRENT_LIST_DIR}/../tools/disassemble_avm.py")

set(AVM_TARGET_TRIPLE "avm-unknown-arduboyfx")
set(AVM_OPT_LEVEL "-O2" CACHE STRING
    "Optimization level used for AVM runtime, tests, and benchmarks")
set(AVM_COMMON_COMPILE_OPTIONS
    -ffreestanding
    -fomit-frame-pointer
    -fno-stack-protector
    -funwind-tables
    -fasynchronous-unwind-tables
    -ffunction-sections
    -fdata-sections
    "${AVM_OPT_LEVEL}"
    -Wall
    -Wextra
    -Werror
)

function(avm_add_object)
    set(options INTERNAL_CXX)
    set(one_value_args OUTPUT SOURCE LANGUAGE STDERR_OUTPUT)
    set(multi_value_args INCLUDE_DIRS DEPENDS COMPILE_OPTIONS)
    cmake_parse_arguments(ARG "${options}" "${one_value_args}" "${multi_value_args}" ${ARGN})

    foreach(required_arg OUTPUT SOURCE LANGUAGE)
        if(NOT ARG_${required_arg})
            message(FATAL_ERROR "avm_add_object requires ${required_arg}")
        endif()
    endforeach()
    if(ARG_UNPARSED_ARGUMENTS)
        message(FATAL_ERROR
            "Unknown avm_add_object arguments: ${ARG_UNPARSED_ARGUMENTS}")
    endif()

    get_filename_component(output_dir "${ARG_OUTPUT}" DIRECTORY)

    if(ARG_LANGUAGE STREQUAL "ASM")
        if(ARG_STDERR_OUTPUT)
            message(FATAL_ERROR
                "avm_add_object STDERR_OUTPUT is only supported for C/CXX")
        endif()
        set(include_options)
        foreach(include_dir IN LISTS ARG_INCLUDE_DIRS)
            list(APPEND include_options -I "${include_dir}")
        endforeach()

        add_custom_command(
            OUTPUT "${ARG_OUTPUT}"
            COMMAND "${CMAKE_COMMAND}" -E make_directory "${output_dir}"
            COMMAND
                "$<TARGET_FILE:llvm-mc>"
                "-triple=${AVM_TARGET_TRIPLE}"
                -filetype=obj
                ${include_options}
                ${ARG_COMPILE_OPTIONS}
                "${ARG_SOURCE}"
                -o "${ARG_OUTPUT}"
            DEPENDS
                llvm-mc
                "${ARG_SOURCE}"
                ${ARG_DEPENDS}
            COMMENT "Assembling AVM object ${ARG_OUTPUT}"
            VERBATIM
        )
        return()
    endif()

    if(ARG_LANGUAGE STREQUAL "C")
        set(language_options -std=c11)
    elseif(ARG_LANGUAGE STREQUAL "CXX")
        set(language_options
            -std=c++23
            -fno-exceptions
            -fno-rtti
            -fno-threadsafe-statics
            -fno-use-cxa-atexit
        )
    else()
        message(FATAL_ERROR
            "avm_add_object LANGUAGE must be C, CXX, or ASM, not ${ARG_LANGUAGE}")
    endif()

    set(include_options)
    foreach(include_dir IN LISTS ARG_INCLUDE_DIRS)
        list(APPEND include_options -isystem "${include_dir}")
    endforeach()

    if(ARG_INTERNAL_CXX)
        if(NOT ARG_LANGUAGE STREQUAL "CXX")
            message(FATAL_ERROR "INTERNAL_CXX is only valid for C++ compilations")
        endif()
        list(PREPEND include_options
            -isystem "${AVM_LIBCXX_GENERATED_INCLUDE_DIR}"
            -isystem "${AVM_LIBCXX_SOURCE_INCLUDE_DIR}"
            -nostdinc++)
        list(FIND ARG_INCLUDE_DIRS "${AVM_RUNTIME_INCLUDE_DIR}" runtime_include_index)
        if(runtime_include_index EQUAL -1)
            list(APPEND include_options -isystem "${AVM_RUNTIME_INCLUDE_DIR}")
        endif()
    endif()

    set(compile_action -c)
    if("-S" IN_LIST ARG_COMPILE_OPTIONS OR "-E" IN_LIST ARG_COMPILE_OPTIONS)
        set(compile_action)
    endif()

    set(compile_command
        "$<TARGET_FILE:clang>"
        "--target=${AVM_TARGET_TRIPLE}"
        ${AVM_COMMON_COMPILE_OPTIONS}
        ${language_options}
        ${include_options}
        ${ARG_COMPILE_OPTIONS}
        -MD -MF "${ARG_OUTPUT}.d" -MQ "${ARG_OUTPUT}"
        ${compile_action} "${ARG_SOURCE}"
        -o "${ARG_OUTPUT}"
    )

    set(outputs "${ARG_OUTPUT}")
    set(commands
        COMMAND "${CMAKE_COMMAND}" -E make_directory "${output_dir}")
    set(extra_dependencies)

    if(ARG_STDERR_OUTPUT)
        get_filename_component(diagnostic_dir
            "${ARG_STDERR_OUTPUT}" DIRECTORY)
        list(APPEND outputs "${ARG_STDERR_OUTPUT}")
        list(APPEND commands
            COMMAND "${CMAKE_COMMAND}" -E make_directory "${diagnostic_dir}"
            COMMAND
                "${CMAKE_COMMAND}"
                "-DAVM_STDERR_OUTPUT:FILEPATH=${ARG_STDERR_OUTPUT}"
                -P "${AVM_CAPTURE_STDERR_SCRIPT}"
                --
                ${compile_command}
        )
        list(APPEND extra_dependencies "${AVM_CAPTURE_STDERR_SCRIPT}")
    else()
        list(APPEND commands COMMAND ${compile_command})
    endif()

    add_custom_command(
        OUTPUT ${outputs}
        ${commands}
        DEPENDS
            clang
            "${ARG_SOURCE}"
            ${ARG_DEPENDS}
            ${extra_dependencies}
        DEPFILE "${ARG_OUTPUT}.d"
        COMMENT "Compiling AVM ${ARG_LANGUAGE} object ${ARG_OUTPUT}"
        VERBATIM
    )
endfunction()

function(avm_add_archive)
    set(one_value_args OUTPUT)
    set(multi_value_args OBJECTS DEPENDS)
    cmake_parse_arguments(ARG "" "${one_value_args}" "${multi_value_args}" ${ARGN})

    if(NOT ARG_OUTPUT OR NOT ARG_OBJECTS)
        message(FATAL_ERROR "avm_add_archive requires OUTPUT and OBJECTS")
    endif()
    if(ARG_UNPARSED_ARGUMENTS)
        message(FATAL_ERROR
            "Unknown avm_add_archive arguments: ${ARG_UNPARSED_ARGUMENTS}")
    endif()

    get_filename_component(output_dir "${ARG_OUTPUT}" DIRECTORY)
    add_custom_command(
        OUTPUT "${ARG_OUTPUT}"
        COMMAND "${CMAKE_COMMAND}" -E make_directory "${output_dir}"
        COMMAND "${CMAKE_COMMAND}" -E rm -f "${ARG_OUTPUT}"
        COMMAND
            "$<TARGET_FILE:llvm-ar>"
            rcs
            "${ARG_OUTPUT}"
            ${ARG_OBJECTS}
        DEPENDS
            llvm-ar
            ${ARG_OBJECTS}
            ${ARG_DEPENDS}
        COMMENT "Archiving AVM library ${ARG_OUTPUT}"
        VERBATIM
    )
endfunction()

function(avm_select_startup_object output startup)
    if(startup MATCHES "^crt0(_test|_sketch)?\\.o$")
        set(full_lto OFF)
        foreach(option IN LISTS ARGN)
            if(option STREQUAL "-flto" OR option STREQUAL "-flto=full")
                set(full_lto ON)
            elseif(option STREQUAL "-flto=thin" OR option STREQUAL "-fno-lto")
                set(full_lto OFF)
            endif()
        endforeach()
        if(full_lto)
            string(REGEX REPLACE "\\.o$" ".lto.o" startup "${startup}")
        endif()
    endif()
    if(startup MATCHES "^crt0(_test|_sketch)?(\\.lto)?\\.o$")
        set(startup "${AVM_SYSROOT_DIR}/lib/${startup}")
    endif()
    set(${output} "${startup}" PARENT_SCOPE)
endfunction()

function(avm_add_image)
    set(options GC_SECTIONS NO_CRASH_INFO FOCUSED_DISASSEMBLY)
    set(one_value_args
        OUTPUT_ELF OUTPUT_IMAGE ENTRY STARTUP DISASSEMBLY)
    set(multi_value_args OBJECTS LIBRARIES DEPENDS LINK_OPTIONS)
    cmake_parse_arguments(ARG "${options}" "${one_value_args}" "${multi_value_args}" ${ARGN})

    foreach(required_arg OUTPUT_ELF OUTPUT_IMAGE ENTRY)
        if(NOT ARG_${required_arg})
            message(FATAL_ERROR "avm_add_image requires ${required_arg}")
        endif()
    endforeach()
    if(NOT ARG_OBJECTS)
        message(FATAL_ERROR "avm_add_image requires OBJECTS")
    endif()
    if(ARG_UNPARSED_ARGUMENTS)
        message(FATAL_ERROR
            "Unknown avm_add_image arguments: ${ARG_UNPARSED_ARGUMENTS}")
    endif()
    if(ARG_FOCUSED_DISASSEMBLY AND NOT ARG_DISASSEMBLY)
        message(FATAL_ERROR "FOCUSED_DISASSEMBLY requires DISASSEMBLY")
    endif()

    get_filename_component(elf_dir "${ARG_OUTPUT_ELF}" DIRECTORY)
    get_filename_component(image_dir "${ARG_OUTPUT_IMAGE}" DIRECTORY)

    set(link_options)
    if(ARG_GC_SECTIONS)
        list(APPEND link_options --gc-sections)
    endif()
    # Pull the default trap handler out of libavm.a and keep it as a GC root.
    # Images without the runtime archive are linked with no trap handler.
    foreach(library IN LISTS ARG_LIBRARIES)
        get_filename_component(library_name "${library}" NAME)
        if(library_name STREQUAL "libavm.a")
            list(APPEND link_options --undefined=__avm_trap_entry)
            break()
        endif()
    endforeach()
    list(APPEND link_options ${ARG_LINK_OPTIONS})

    set(outputs "${ARG_OUTPUT_ELF}" "${ARG_OUTPUT_IMAGE}")
    if(ARG_FOCUSED_DISASSEMBLY)
        if(NOT Python3_Interpreter_FOUND)
            find_package(Python3 COMPONENTS Interpreter REQUIRED)
        endif()
        # The map identifies private runtime helpers by their input object,
        # including helpers whose names also occur in the program under test.
        set(disassembly_map "${ARG_OUTPUT_ELF}.map")
        list(APPEND link_options "--Map=${disassembly_map}")
        list(APPEND outputs "${disassembly_map}")
    endif()
    set(commands
        COMMAND "${CMAKE_COMMAND}" -E make_directory "${elf_dir}"
        COMMAND "${CMAKE_COMMAND}" -E make_directory "${image_dir}"
        COMMAND
            "${AVM_LD_LLD}"
            -flavor gnu
            "--entry=${ARG_ENTRY}"
            ${link_options}
            -o "${ARG_OUTPUT_ELF}"
            ${ARG_STARTUP}
            ${ARG_OBJECTS}
            ${ARG_LIBRARIES}
    )
    set(tool_dependencies lld llvm-avm-image)

    if(ARG_DISASSEMBLY)
        if(NOT AVM_DISASSEMBLE_SCRIPT)
            message(FATAL_ERROR
                "AVM_DISASSEMBLE_SCRIPT must be set for linked disassembly")
        endif()
        get_filename_component(disassembly_dir "${ARG_DISASSEMBLY}" DIRECTORY)
        list(APPEND outputs "${ARG_DISASSEMBLY}")
        set(disassembly_options)
        if(ARG_FOCUSED_DISASSEMBLY)
            list(APPEND disassembly_options
                "-DAVM_FOCUSED:BOOL=ON"
                "-DAVM_PYTHON:FILEPATH=${Python3_EXECUTABLE}"
                "-DAVM_FOCUSED_SCRIPT:FILEPATH=${AVM_FOCUSED_DISASSEMBLE_SCRIPT}"
                "-DAVM_LINK_MAP:FILEPATH=${disassembly_map}"
                "-DAVM_STARTUP:FILEPATH=${ARG_STARTUP}")
            list(APPEND tool_dependencies "${AVM_FOCUSED_DISASSEMBLE_SCRIPT}")
        endif()
        list(APPEND commands
            COMMAND "${CMAKE_COMMAND}" -E make_directory "${disassembly_dir}"
            COMMAND
                "${CMAKE_COMMAND}"
                "-DAVM_OBJDUMP:FILEPATH=$<TARGET_FILE:llvm-objdump>"
                "-DAVM_INPUT:FILEPATH=${ARG_OUTPUT_ELF}"
                "-DAVM_OUTPUT:FILEPATH=${ARG_DISASSEMBLY}"
                ${disassembly_options}
                -P "${AVM_DISASSEMBLE_SCRIPT}"
        )
        list(APPEND tool_dependencies
            llvm-objdump
            "${AVM_DISASSEMBLE_SCRIPT}")
    endif()

    set(packer_options --development)
    if(ARG_NO_CRASH_INFO)
        list(APPEND packer_options --no-crash-info)
    endif()
    list(APPEND commands
        COMMAND
            "$<TARGET_FILE:llvm-avm-image>"
            ${packer_options}
            "${ARG_OUTPUT_ELF}"
            -o "${ARG_OUTPUT_IMAGE}"
    )

    add_custom_command(
        OUTPUT ${outputs}
        ${commands}
        DEPENDS
            ${tool_dependencies}
            ${ARG_STARTUP}
            ${ARG_OBJECTS}
            ${ARG_LIBRARIES}
            ${ARG_DEPENDS}
        COMMENT "Linking and packaging AVM image ${ARG_OUTPUT_IMAGE}"
        VERBATIM
    )
endfunction()
