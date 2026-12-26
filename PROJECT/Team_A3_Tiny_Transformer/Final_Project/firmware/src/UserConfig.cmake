
# Copyright (C) 2023-2025 Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

cmake_minimum_required(VERSION 3.16)
enable_language(C ASM CXX)

### USER SETTINGS START ###

# Compiler definitions
set(USER_COMPILE_DEFINITIONS
    ""
)

set(USER_UNDEFINED_SYMBOLS
    "__clang__"
)

# Transformer model include directory
set(USER_INCLUDE_DIRECTORIES
    "${CMAKE_SOURCE_DIR}"
    "${CMAKE_SOURCE_DIR}/../model"
)

# Transformer application source files
set(USER_COMPILE_SOURCES
    "${CMAKE_SOURCE_DIR}/main.cpp"
    "${CMAKE_SOURCE_DIR}/attention_fpga.cpp"
    "${CMAKE_SOURCE_DIR}/../model/attention_resource_limited_v2.cpp"
    "${CMAKE_SOURCE_DIR}/../model/transformer_layers.cpp"
    "${CMAKE_SOURCE_DIR}/../model/transformer_top.cpp"
)

# Compiler warnings
set(USER_COMPILE_WARNINGS_ALL -Wall)
set(USER_COMPILE_WARNINGS_EXTRA -Wextra)
set(USER_COMPILE_WARNINGS_AS_ERRORS )
set(USER_COMPILE_WARNINGS_CHECK_SYNTAX_ONLY )
set(USER_COMPILE_WARNINGS_PEDANTIC )
set(USER_COMPILE_WARNINGS_PEDANTIC_AS_ERRORS )
set(USER_COMPILE_WARNINGS_INHIBIT_ALL )

# Optimize for limited MicroBlaze memory
set(USER_COMPILE_OPTIMIZATION_LEVEL -Os)
set(USER_COMPILE_OPTIMIZATION_OTHER_FLAGS )

# Debug information
set(USER_COMPILE_DEBUG_LEVEL -g3)
set(USER_COMPILE_DEBUG_OTHER_FLAGS )

# Compiler options
set(USER_COMPILE_VERBOSE )
set(USER_COMPILE_ANSI )
set(USER_COMPILE_RELAXATION "-Wl,--no-relax")
set(USER_COMPILE_GARBAGE "-Wl,--gc-sections")
set(USER_COMPILE_OTHER_FLAGS )

# Linker settings
set(USER_LINK_NO_START_FILES )
set(USER_LINK_NO_DEFAULT_LIBS )
set(USER_LINK_NO_STDLIB )
set(USER_LINK_OMIT_ALL_SYMBOL_INFO )

# Math library required by LayerNorm and Attention
set(USER_LINK_LIBRARIES
    m
)

set(USER_LINK_DIRECTORIES
)

# MicroBlaze linker script
set(USER_LINKER_SCRIPT
    "${CMAKE_SOURCE_DIR}/lscript.ld"
)

# Remove unused sections
set(USER_LINK_OTHER_FLAGS
    "-Wl,--gc-sections"
)

### END OF USER SETTINGS SECTION ###
### DO NOT EDIT BEYOND THIS LINE ###

set(USER_COMPILE_OPTIONS
    " ${USER_COMPILE_WARNINGS_ALL}"
    " ${USER_COMPILE_WARNINGS_EXTRA}"
    " ${USER_COMPILE_WARNINGS_AS_ERRORS}"
    " ${USER_COMPILE_WARNINGS_CHECK_SYNTAX_ONLY}"
    " ${USER_COMPILE_WARNINGS_PEDANTIC}"
    " ${USER_COMPILE_WARNINGS_PEDANTIC_AS_ERRORS}"
    " ${USER_COMPILE_WARNINGS_INHIBIT_ALL}"
    " ${USER_COMPILE_OPTIMIZATION_LEVEL}"
    " ${USER_COMPILE_OPTIMIZATION_OTHER_FLAGS}"
    " ${USER_COMPILE_DEBUG_LEVEL}"
    " ${USER_COMPILE_DEBUG_OTHER_FLAGS}"
    " ${USER_COMPILE_VERBOSE}"
    " ${USER_COMPILE_ANSI}"
    " ${USER_COMPILE_OTHER_FLAGS}"
)

foreach(entry ${USER_UNDEFINED_SYMBOLS})
    list(APPEND USER_COMPILE_OPTIONS " -U${entry}")
endforeach()

set(USER_LINK_OPTIONS
    " ${USER_LINK_NO_START_FILES}"
    " ${USER_LINK_NO_DEFAULT_LIBS}"
    " ${USER_LINK_NO_STDLIB}"
    " ${USER_LINK_OMIT_ALL_SYMBOL_INFO}"
    " ${USER_LINK_OTHER_FLAGS}"
)

if(("${CMAKE_SYSTEM_PROCESSOR}" STREQUAL "microblaze") OR
   ("${CMAKE_SYSTEM_PROCESSOR}" STREQUAL "microblaze_riscv"))

    if(USER_COMPILE_RELAXATION)

        string(FIND "${CMAKE_C_LINK_FLAGS}"
            "-Wl,--no-relax" POSITION)

        if(POSITION EQUAL -1)

            set(CMAKE_C_LINK_FLAGS
                " -Wl,--no-relax ${CMAKE_C_LINK_FLAGS}"
                CACHE STRING "CMAKE C LINK FLAGS" FORCE)

            set(CMAKE_ASM_LINK_FLAGS
                " -Wl,--no-relax ${CMAKE_ASM_LINK_FLAGS}"
                CACHE STRING "CMAKE ASM LINK FLAGS" FORCE)

            set(CMAKE_CXX_LINK_FLAGS
                " -Wl,--no-relax ${CMAKE_CXX_LINK_FLAGS}"
                CACHE STRING "CMAKE CXX LINK FLAGS" FORCE)

        endif()

    else()

        string(REPLACE "-Wl,--no-relax" ""
            CMAKE_C_LINK_FLAGS "${CMAKE_C_LINK_FLAGS}")

        string(REPLACE "-Wl,--no-relax" ""
            CMAKE_ASM_LINK_FLAGS "${CMAKE_ASM_LINK_FLAGS}")

        string(REPLACE "-Wl,--no-relax" ""
            CMAKE_CXX_LINK_FLAGS "${CMAKE_CXX_LINK_FLAGS}")

    endif()

    if(USER_COMPILE_GARBAGE)

        string(FIND "${CMAKE_C_FLAGS}"
            "-ffunction-sections -fdata-sections" POSITION)

        if(POSITION EQUAL -1)

            set(CMAKE_C_FLAGS
                " -ffunction-sections -fdata-sections ${CMAKE_C_FLAGS}"
                CACHE STRING "CMAKE C FLAGS" FORCE)

            set(CMAKE_CXX_FLAGS
                " -ffunction-sections -fdata-sections ${CMAKE_CXX_FLAGS}"
                CACHE STRING "CMAKE CXX FLAGS" FORCE)

            set(CMAKE_ASM_FLAGS
                " -ffunction-sections -fdata-sections ${CMAKE_ASM_FLAGS}"
                CACHE STRING "CMAKE ASM FLAGS" FORCE)

        endif()

    else()

        string(REPLACE "-ffunction-sections -fdata-sections" ""
            CMAKE_C_FLAGS "${CMAKE_C_FLAGS}")

        string(REPLACE "-ffunction-sections -fdata-sections" ""
            CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")

        string(REPLACE "-ffunction-sections -fdata-sections" ""
            CMAKE_ASM_FLAGS "${CMAKE_ASM_FLAGS}")

    endif()

endif()
