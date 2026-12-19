cmake_minimum_required(VERSION 3.20)

if(POLICY CMP0141)
    cmake_policy(SET CMP0141 NEW)
    set(CMAKE_MSVC_DEBUG_INFORMATION_FORMAT Embedded)
endif()

project(avm LANGUAGES C CXX ASM)

# llvm-avm-image writes ZIP archives and uses raw DEFLATE streams. Build the
# compressor as a static dependency so SDK exports do not depend on a host
# zlib shared library.
include(FetchContent)
set(ZLIB_BUILD_SHARED OFF CACHE BOOL "" FORCE)
set(ZLIB_BUILD_STATIC ON CACHE BOOL "" FORCE)
set(ZLIB_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
FetchContent_Declare(zlib
    GIT_REPOSITORY https://github.com/madler/zlib.git
    GIT_TAG v1.3.1
    GIT_SHALLOW TRUE)
FetchContent_MakeAvailable(zlib)
set(AVM_ZLIB_ARCHIVE_DIR "${CMAKE_BINARY_DIR}/avm-zlib")
set_target_properties(zlibstatic PROPERTIES
    ARCHIVE_OUTPUT_DIRECTORY "${AVM_ZLIB_ARCHIVE_DIR}")
foreach(AVM_ZLIB_CONFIG IN ITEMS Debug Release RelWithDebInfo MinSizeRel)
    string(TOUPPER "${AVM_ZLIB_CONFIG}" AVM_ZLIB_CONFIG_UPPER)
    set_target_properties(zlibstatic PROPERTIES
        "ARCHIVE_OUTPUT_DIRECTORY_${AVM_ZLIB_CONFIG_UPPER}"
        "${AVM_ZLIB_ARCHIVE_DIR}/${AVM_ZLIB_CONFIG}")
endforeach()
get_target_property(AVM_ZLIB_OUTPUT_NAME zlibstatic OUTPUT_NAME)
if(NOT AVM_ZLIB_OUTPUT_NAME)
    set(AVM_ZLIB_OUTPUT_NAME zlibstatic)
endif()
set(AVM_ZLIB_ARCHIVE
    "${CMAKE_STATIC_LIBRARY_PREFIX}${AVM_ZLIB_OUTPUT_NAME}${CMAKE_STATIC_LIBRARY_SUFFIX}")
add_library(avm_fetched_zlib STATIC IMPORTED GLOBAL)
set_target_properties(avm_fetched_zlib PROPERTIES
    OUTPUT_NAME "${AVM_ZLIB_OUTPUT_NAME}"
    INTERFACE_INCLUDE_DIRECTORIES "${zlib_BINARY_DIR};${zlib_SOURCE_DIR}"
    IMPORTED_LOCATION "${AVM_ZLIB_ARCHIVE_DIR}/RelWithDebInfo/${AVM_ZLIB_ARCHIVE}")
foreach(AVM_ZLIB_CONFIG IN ITEMS Debug Release RelWithDebInfo MinSizeRel)
    string(TOUPPER "${AVM_ZLIB_CONFIG}" AVM_ZLIB_CONFIG_UPPER)
    set_target_properties(avm_fetched_zlib PROPERTIES
        "IMPORTED_LOCATION_${AVM_ZLIB_CONFIG_UPPER}"
        "${AVM_ZLIB_ARCHIVE_DIR}/${AVM_ZLIB_CONFIG}/${AVM_ZLIB_ARCHIVE}")
endforeach()
add_library(ZLIB::ZLIB ALIAS avm_fetched_zlib)

list(APPEND CMAKE_MODULE_PATH "${CMAKE_CURRENT_SOURCE_DIR}/cmake")
include(AvmBuild)
include(AvmTesting)
add_library(avm_runner_support INTERFACE)
target_include_directories(avm_runner_support INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/tools/support")

# Components share Ardens without requiring the debugger or GUI for tests.
set(AVM_ARDENS_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/deps/Ardens")
option(AVM_WITH_ARDENS "Enable Ardens-dependent components" ON)
option(AVM_BUILD_TESTS "Build AVM validation suites" ${AVM_WITH_ARDENS})
option(AVM_BUILD_BENCHMARKS "Build AVM benchmark tools" ${AVM_WITH_ARDENS})
option(AVM_BUILD_DEBUGGER "Build AVM LLDB and profiler" ${AVM_WITH_ARDENS})
option(AVM_BUILD_EXAMPLES "Build SDK examples" OFF)
if(NOT AVM_WITH_ARDENS)
    set(AVM_BUILD_TESTS OFF)
    set(AVM_BUILD_BENCHMARKS OFF)
    set(AVM_BUILD_DEBUGGER OFF)
endif()
set(AVM_NEEDS_ARDENS OFF)
if(AVM_BUILD_TESTS OR AVM_BUILD_BENCHMARKS OR AVM_BUILD_DEBUGGER)
    set(AVM_NEEDS_ARDENS ON)
    if(NOT EXISTS "${AVM_ARDENS_SOURCE_DIR}/CMakeLists.txt")
        message(FATAL_ERROR "Initialize deps/Ardens or disable Ardens components")
    endif()
endif()
if(AVM_BUILD_TESTS)
    enable_testing()
endif()

# Build the AVM Clang/LLVM/LLD toolchain in-tree. The target includes a
# SelectionDAG code generator in addition to its MC and linker components.
set(LLVM_TARGETS_TO_BUILD              ""          CACHE STRING "" FORCE)
set(LLVM_EXPERIMENTAL_TARGETS_TO_BUILD "AVM"       CACHE STRING "" FORCE)
set(LLVM_ENABLE_PIC                     ON          CACHE BOOL   "" FORCE)
set(AVM_LLVM_PROJECTS clang lld)
if(AVM_BUILD_DEBUGGER)
    list(APPEND AVM_LLVM_PROJECTS lldb)
endif()
set(LLVM_ENABLE_PROJECTS "${AVM_LLVM_PROJECTS}" CACHE STRING "" FORCE)
set(LLD_BUILD_ELF_ONLY                  ON          CACHE BOOL   "" FORCE)

# Do not place every LLVM command-line tool in the default build. Explicitly
# requested tools remain available as CMake targets.
set(LLVM_BUILD_TOOLS                   OFF         CACHE BOOL   "" FORCE)
set(CLANG_BUILD_TOOLS                  OFF         CACHE BOOL   "" FORCE)
set(LLD_BUILD_TOOLS                    OFF         CACHE BOOL   "" FORCE)
set(CLANG_ENABLE_STATIC_ANALYZER       OFF         CACHE BOOL   "" FORCE)
set(CLANG_ENABLE_ARCMT                 OFF         CACHE BOOL   "" FORCE)
# ClangIR is unused by AVM and would build MLIR into the compiler.
set(CLANG_ENABLE_CIR                   OFF         CACHE BOOL   "" FORCE)
# AVM tools never symbolize Windows PDB debug info.
set(LLVM_SYMBOLIZE_PDB                 OFF         CACHE BOOL   "" FORCE)
# AVM has no vector registers, no offload targets, and no use for the
# scalable static analysis framework, API extraction, or the modules driver.
set(LLVM_ENABLE_VECTORIZERS            OFF         CACHE BOOL   "" FORCE)
set(CLANG_ENABLE_SSAF                  OFF         CACHE BOOL   "" FORCE)
set(CLANG_ENABLE_EXTRACT_API           OFF         CACHE BOOL   "" FORCE)
set(CLANG_ENABLE_MODULES_DRIVER        OFF         CACHE BOOL   "" FORCE)
set(LLVM_BUILD_TESTS                   OFF         CACHE BOOL   "" FORCE)
set(LLVM_BUILD_EXAMPLES                OFF         CACHE BOOL   "" FORCE)
set(LLVM_BUILD_BENCHMARKS              OFF         CACHE BOOL   "" FORCE)
set(LLVM_BUILD_DOCS                    OFF         CACHE BOOL   "" FORCE)
if(AVM_NEEDS_ARDENS)
    # The SDK debugger uses LLDB's native command interpreter and C++ API.
    # Optional bindings and terminal UI dependencies are unnecessary for it.
    set(LLDB_ENABLE_PYTHON OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_LUA OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_SWIG OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_CURSES OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_LIBEDIT OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_LZMA OFF CACHE STRING "" FORCE)
    set(LLDB_ENABLE_LIBXML2 OFF CACHE STRING "" FORCE)
    # Native-launch routing validation needs a matching host debug server.
    set(avm_protocol_servers OFF)
    if(AVM_BUILD_TESTS AND CMAKE_SYSTEM_NAME STREQUAL "Linux")
        set(avm_protocol_servers ON)
    endif()
    set(LLDB_ENABLE_PROTOCOL_SERVERS ${avm_protocol_servers} CACHE BOOL "" FORCE)

    # The debugger drives AVM guests through Process/AVM and evaluates
    # expressions with the Clang plugins. Build only the plugins that needs,
    # plus the host platform, so LLDB does not compile support for other
    # targets, operating systems, and debug-info formats.
    set(avm_lldb_plugins
        ABI/AVM
        Disassembler/LLVMC
        DynamicLoader/Static
        ExpressionParser/Clang
        Highlighter/Clang
        Highlighter/Default
        Language/CPlusPlus
        LanguageRuntime/CPlusPlus
        # DWARF, the type system, and the expression parser use these.
        Language/ObjC
        LanguageRuntime/ObjC
        LanguageRuntime/ObjC/AppleObjCRuntime
        ObjectFile/ELF
        Platform/POSIX
        Platform/gdb-server
        Process/AVM
        Process/gdb-remote
        Process/Utility
        REPL/Clang
        Register/Core
        RegisterTypeBuilder
        ScriptInterpreter/None
        SymbolFile/DWARF
        SymbolFile/Symtab
        SymbolLocator/Default
        SymbolVendor/ELF
        TypeSystem/Clang
        TypeSystem/Clike
        UnwindAssembly/InstEmulation
        BugReporter/None)
    # Host platform support, and for native-launch tests the matching process
    # plugins.
    if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
        list(APPEND avm_lldb_plugins Platform/Linux Process/Linux Process/POSIX
            DynamicLoader/POSIX-DYLD Process/elf-core ObjectFile/Placeholder
            Register/Native)
    elseif(APPLE)
        list(APPEND avm_lldb_plugins Platform/MacOSX Platform/MacOSX/objcxx
            DynamicLoader/MacOSX-DYLD
            ObjectFile/Mach-O ObjectContainer/Universal-Mach-O
            ObjectContainer/Mach-O-Fileset DynamicLoader/Darwin-Kernel
            Register/Darwin SymbolVendor/MacOSX SymbolLocator/DebugSymbols)
    elseif(WIN32)
        list(APPEND avm_lldb_plugins Platform/Windows Process/Windows/Common
            DynamicLoader/Windows-DYLD ObjectFile/PECOFF SymbolVendor/PECOFF
            Register/Native)
    endif()
    if(avm_protocol_servers)
        # The native-launch tests run lldb-server, which links these.
        list(APPEND avm_lldb_plugins Protocol/MCP Instruction/ARM
            Instruction/LoongArch Instruction/MIPS Instruction/MIPS64
            Instruction/RISCV)
    endif()
    set(LLDB_PLUGINS_TO_BUILD "${avm_lldb_plugins}" CACHE STRING "" FORCE)
    set(LLDB_ENABLE_PDB OFF CACHE BOOL "" FORCE)

    # Define the adapter before entering LLVM so LLDB can discover it as an
    # ordinary CMake target. Ardens's own LLVM loader remains disabled.
    set(ARDENS_LLVM      OFF CACHE BOOL "" FORCE)
    set(ARDENS_DEBUGGER  ${AVM_BUILD_DEBUGGER}  CACHE BOOL "" FORCE)
    set(ARDENS_PLAYER    OFF CACHE BOOL "" FORCE)
    set(ARDENS_FLASHCART OFF CACHE BOOL "" FORCE)
    set(ARDENS_LIB       OFF CACHE BOOL "" FORCE)
    set(ARDENS_LIBRETRO  OFF CACHE BOOL "" FORCE)
    set(ARDENS_DIST      OFF CACHE BOOL "" FORCE)
    set(ARDENS_BENCHMARK OFF CACHE BOOL "" FORCE)
    set(ARDENS_CYCLES    OFF CACHE BOOL "" FORCE)
    set(ARDENS_SDL       ${AVM_BUILD_DEBUGGER}  CACHE BOOL "" FORCE)
    add_subdirectory("${AVM_ARDENS_SOURCE_DIR}" ardens-build EXCLUDE_FROM_ALL)
    # liblldb is shared; its static Ardens dependencies must be PIC.
    set_target_properties(ardensdebuggerlib fmt miniz PROPERTIES
        POSITION_INDEPENDENT_CODE ON)
    if(AVM_BUILD_DEBUGGER)
        add_custom_target(avm_ardens_debugger DEPENDS Ardens)
    endif()

    add_library(avm_debug_emulator STATIC EXCLUDE_FROM_ALL debug/AvmEmulator.cpp debug/AvmHost.cpp)
    target_compile_features(avm_debug_emulator PUBLIC cxx_std_17)
    target_include_directories(avm_debug_emulator
        PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/debug"
        PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/llvm/include"
                "${CMAKE_BINARY_DIR}/llvm-build/include")
    target_link_libraries(avm_debug_emulator
        PUBLIC ardensdebuggerlib LLVMSupport)

    if(AVM_BUILD_DEBUGGER)
        add_library(avm_profile STATIC EXCLUDE_FROM_ALL
            debug/AvmProfileFormat.cpp
            debug/AvmProfileSymbol.cpp
            debug/AvmProfileReport.cpp)
        set_target_properties(avm_debug_emulator avm_profile PROPERTIES
            POSITION_INDEPENDENT_CODE ON)
        target_compile_features(avm_profile PUBLIC cxx_std_17)
        target_include_directories(avm_profile
            PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/debug"
            PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/lldb/include"
                    "${CMAKE_BINARY_DIR}/llvm-build/tools/lldb/include"
                    "${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/llvm/include"
                    "${CMAKE_BINARY_DIR}/llvm-build/include")
        target_link_libraries(avm_profile PUBLIC avm_debug_emulator LLVMSupport)
    endif()
endif()
set(BUG_REPORT_URL "https://github.com/tiberiusbrown/llvm-project/issues/" CACHE STRING "" FORCE)

add_subdirectory(deps/llvm-project/llvm llvm-build EXCLUDE_FROM_ALL)

# Supplement LLVM's native PCH selection for targets that don't already reuse a PCH.
include(AvmLlvmPch)
avm_enable_llvm_pch("${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/llvm")

# libFuzzer drivers compile with -fsanitize=fuzzer, which clang rejects in a
# precompiled header that was built without it.
foreach(avm_fuzzer IN ITEMS llvm-isel-fuzzer llvm-opt-fuzzer)
    if(TARGET ${avm_fuzzer})
        set_target_properties(${avm_fuzzer} PROPERTIES
            DISABLE_PRECOMPILE_HEADERS ON)
    endif()
endforeach()

add_custom_target(avm_toolchain
    DEPENDS
        clang
        llvm-ar
        llvm-mc
        llvm-objdump
        llvm-readobj
        lld
        llvm-avm-image
)

# LLD's CMake target is `lld`; on Windows the GNU driver is emitted as the
# ld.lld sibling alias. Keep the invocation explicit and generator-safe.
set(AVM_LD_LLD "$<TARGET_FILE_DIR:lld>/ld.lld${CMAKE_EXECUTABLE_SUFFIX}")
set(AVM_DISASSEMBLE_SCRIPT
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/DisassembleAvm.cmake")

# These paths are consumed by more than one feature subdirectory.
set(AVM_INTERPRETER_HEX
    "${CMAKE_CURRENT_SOURCE_DIR}/build/interp/interp.hex")

add_subdirectory(runtime)

# Each SDK command is a native executable. Keep the AVM names beside the LLVM
# tools in the build tree, but install only the AVM names.
set(AVM_SDK_BUILD_BIN "${CMAKE_BINARY_DIR}/llvm-build/bin")
file(REMOVE "${AVM_SDK_BUILD_BIN}/avm-clang.py"
            "${AVM_SDK_BUILD_BIN}/avm-clang.cmd")
set(AVM_SDK_ALIAS_OUTPUTS)
foreach(AVM_SDK_ALIAS IN ITEMS
        "clang|clang" "ld|lld" "ar|llvm-ar" "mc|llvm-mc"
        "objdump|llvm-objdump" "readobj|llvm-readobj"
        "image|llvm-avm-image")
    string(REPLACE "|" ";" AVM_SDK_ALIAS_FIELDS "${AVM_SDK_ALIAS}")
    list(GET AVM_SDK_ALIAS_FIELDS 0 AVM_SDK_ALIAS_NAME)
    list(GET AVM_SDK_ALIAS_FIELDS 1 AVM_SDK_ALIAS_TARGET)
    set(AVM_SDK_ALIAS_OUTPUT
        "${AVM_SDK_BUILD_BIN}/avm-${AVM_SDK_ALIAS_NAME}${CMAKE_EXECUTABLE_SUFFIX}")
    add_custom_command(
        OUTPUT "${AVM_SDK_ALIAS_OUTPUT}"
        COMMAND "${CMAKE_COMMAND}" -E copy_if_different
                "$<TARGET_FILE:${AVM_SDK_ALIAS_TARGET}>"
                "${AVM_SDK_ALIAS_OUTPUT}"
        DEPENDS ${AVM_SDK_ALIAS_TARGET}
        VERBATIM)
    list(APPEND AVM_SDK_ALIAS_OUTPUTS "${AVM_SDK_ALIAS_OUTPUT}")
endforeach()
add_custom_target(avm_sdk_tools DEPENDS ${AVM_SDK_ALIAS_OUTPUTS})
add_dependencies(avm_toolchain avm_sdk_tools)

install(PROGRAMS ${AVM_SDK_ALIAS_OUTPUTS}
    DESTINATION bin COMPONENT avm-sdk)
install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/cmake/AvmSdk.cmake"
    "${CMAKE_CURRENT_SOURCE_DIR}/cmake/AVMConfig.cmake"
    DESTINATION share/avm/cmake COMPONENT avm-sdk)
install(PROGRAMS "${CMAKE_CURRENT_SOURCE_DIR}/tools/avm_music.py"
    "${CMAKE_CURRENT_SOURCE_DIR}/tools/avm_playtune.py"
    DESTINATION bin COMPONENT avm-sdk)
# Only Clang's target-independent builtin headers belong in the AVM SDK.
# Get the list and install destination from the Clang header build so they
# track LLVM updates without copying every architecture's resource headers.
get_property(AVM_SDK_CLANG_CORE_HEADERS GLOBAL PROPERTY AVM_SDK_CLANG_CORE_HEADERS)
get_property(AVM_SDK_CLANG_HEADER_DIR GLOBAL PROPERTY AVM_SDK_CLANG_HEADER_DIR)
if(NOT AVM_SDK_CLANG_CORE_HEADERS OR NOT AVM_SDK_CLANG_HEADER_DIR)
    message(FATAL_ERROR "Clang did not provide its core resource headers")
endif()
list(REMOVE_ITEM AVM_SDK_CLANG_CORE_HEADERS module.modulemap)
list(TRANSFORM AVM_SDK_CLANG_CORE_HEADERS PREPEND
    "${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/clang/lib/Headers/")
install(FILES ${AVM_SDK_CLANG_CORE_HEADERS}
    DESTINATION "${AVM_SDK_CLANG_HEADER_DIR}" COMPONENT avm-sdk)
install(DIRECTORY "${AVM_SYSROOT_DIR}/"
    DESTINATION sysroot COMPONENT avm-sdk
    PATTERN ".runtime-stamp" EXCLUDE PATTERN ".avm-headers" EXCLUDE)
install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/deps/llvm-project/LICENSE.TXT"
    DESTINATION share/licenses/libc++ COMPONENT avm-sdk)
install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE"
    "${CMAKE_CURRENT_SOURCE_DIR}/runtime/font-notices.md"
    DESTINATION share/licenses/avm COMPONENT avm-sdk)

add_subdirectory(interp)
include(AvmSdk)
set(AVM_SDK_PREFIX "${CMAKE_BINARY_DIR}/avm-sdk-install")
if(CMAKE_HOST_WIN32)
    set(AVM_SDK_ARCHIVE "avm-sdk-${CMAKE_HOST_SYSTEM_NAME}-${CMAKE_HOST_SYSTEM_PROCESSOR}.zip")
else()
    set(AVM_SDK_ARCHIVE "avm-sdk-${CMAKE_HOST_SYSTEM_NAME}-${CMAKE_HOST_SYSTEM_PROCESSOR}.tar.xz")
endif()
# Release and MinSizeRel installs are stripped; avm_sdk_package archives them.
# Other configurations keep debug info and skip packaging.
foreach(AVM_SDK_STEP IN ITEMS install package)
    set(AVM_SDK_PACKAGE_FLAG OFF)
    if(AVM_SDK_STEP STREQUAL "package")
        set(AVM_SDK_PACKAGE_FLAG ON)
    endif()
    add_custom_target(avm_sdk_${AVM_SDK_STEP}
        COMMAND "${CMAKE_COMMAND}"
            "-DAVM_BUILD_DIR=${CMAKE_BINARY_DIR}" "-DAVM_CONFIG=$<CONFIG>"
            "-DAVM_PREFIX=${AVM_SDK_PREFIX}" "-DAVM_STRIP=${CMAKE_STRIP}"
            "-DAVM_PACKAGE=${AVM_SDK_PACKAGE_FLAG}" "-DAVM_ARCHIVE=${AVM_SDK_ARCHIVE}"
            -P "${CMAKE_CURRENT_SOURCE_DIR}/cmake/InstallAvmSdk.cmake"
        DEPENDS avm_sdk COMMENT "AVM SDK ${AVM_SDK_STEP}" VERBATIM)
endforeach()
if(AVM_BUILD_DEBUGGER)
    add_subdirectory(debug)
endif()
if(AVM_BUILD_EXAMPLES)
    add_subdirectory(projects)
endif()
if(AVM_BUILD_TESTS)
    add_subdirectory(tests EXCLUDE_FROM_ALL)
endif()
if(AVM_BUILD_BENCHMARKS)
    add_subdirectory(bench EXCLUDE_FROM_ALL)
endif()
if(AVM_BUILD_TESTS)
    avm_finalize_testing()
endif()

# The default build produces the SDK; validation and measurement are explicit.
add_custom_target(avm_default ALL DEPENDS avm_sdk)

# Match LLVM's RTTI configuration for custom AVM targets
# that use LLVM's C++ libraries.
if(AVM_BUILD_DEBUGGER AND NOT LLVM_ENABLE_RTTI)
    if(MSVC)
        set(AVM_NO_RTTI_FLAG /GR-)
    else()
        set(AVM_NO_RTTI_FLAG -fno-rtti)
    endif()

    foreach(target IN ITEMS
            avm_debug_emulator
            avm_profile
            avm_prof)
        target_compile_options(${target} PRIVATE
            ${AVM_NO_RTTI_FLAG})
    endforeach()
endif()
