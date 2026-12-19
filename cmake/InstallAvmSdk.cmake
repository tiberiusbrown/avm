# Installs the avm-sdk component and, for Release and MinSizeRel only, strips
# the host executables and packages the result. Invoked by the avm_sdk_install
# and avm_sdk_package targets with:
#   -DAVM_BUILD_DIR= -DAVM_CONFIG= -DAVM_PREFIX= -DAVM_STRIP= -DAVM_PACKAGE=
#   -DAVM_ARCHIVE=
set(optimized FALSE)
if(AVM_CONFIG STREQUAL "Release" OR AVM_CONFIG STREQUAL "MinSizeRel")
    set(optimized TRUE)
endif()

if(AVM_PACKAGE AND NOT optimized)
    message(STATUS "Skipping SDK packaging for ${AVM_CONFIG}; use Release or MinSizeRel.")
    return()
endif()

# A previous install may hold files that are no longer part of the SDK.
file(REMOVE_RECURSE "${AVM_PREFIX}")
execute_process(
    COMMAND "${CMAKE_COMMAND}" --install "${AVM_BUILD_DIR}"
        --config "${AVM_CONFIG}" --component avm-sdk --prefix "${AVM_PREFIX}"
    RESULT_VARIABLE result)
if(NOT result EQUAL 0)
    message(FATAL_ERROR "Installing the AVM SDK failed")
endif()

if(optimized AND AVM_STRIP)
    file(GLOB tools "${AVM_PREFIX}/bin/*")
    foreach(tool IN LISTS tools)
        # Scripts, data files, and the Windows toolchain's debug databases are
        # left alone; only native executables and shared libraries are stripped.
        if(IS_DIRECTORY "${tool}" OR IS_SYMLINK "${tool}" OR tool MATCHES "\\.(py|pdb)$")
            continue()
        endif()
        set(strip_options)
        if(CMAKE_HOST_SYSTEM_NAME STREQUAL "Darwin")
            set(strip_options -x)
        endif()
        execute_process(COMMAND "${AVM_STRIP}" ${strip_options} "${tool}"
            RESULT_VARIABLE result ERROR_VARIABLE error)
        if(NOT result EQUAL 0)
            # Not a native binary (for example a data file); leave it as is.
            message(STATUS "Not stripping ${tool}: ${error}")
        elseif(CMAKE_HOST_SYSTEM_NAME STREQUAL "Darwin")
            # Stripping invalidates the ad-hoc signature that arm64 requires.
            execute_process(COMMAND codesign --force --sign - "${tool}"
                RESULT_VARIABLE result)
            if(NOT result EQUAL 0)
                message(FATAL_ERROR "Signing ${tool} failed")
            endif()
        endif()
    endforeach()
endif()

if(AVM_PACKAGE)
    get_filename_component(prefix_dir "${AVM_PREFIX}" DIRECTORY)
    get_filename_component(prefix_name "${AVM_PREFIX}" NAME)
    set(archive "${prefix_dir}/${AVM_ARCHIVE}")
    file(REMOVE "${archive}")
    if(archive MATCHES "\\.zip$")
        set(mode cf)
        set(format --format=zip)
    else()
        set(mode cJf)
        set(format)
    endif()
    execute_process(
        COMMAND "${CMAKE_COMMAND}" -E tar ${mode} "${archive}" ${format} "${prefix_name}"
        WORKING_DIRECTORY "${prefix_dir}" RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "Creating ${archive} failed")
    endif()
    message(STATUS "Created ${archive}")
endif()
