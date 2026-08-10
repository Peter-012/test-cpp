cmake_minimum_required(VERSION 3.22)

# Official Binary Name - No Whitespace or Symbols (except "-")
set(BINARY_NAME "Cpp-Template")

# Toggle Variables
option(ENABLE_DIST "Enable to Change To Official Binary Name" OFF)
option(ENABLE_TESTS "Enable Testing and CI Tools" OFF)
option(ENABLE_COVERAGE "Enable gcovr For Code Coverage" OFF)

# Hash for googletest (Update regularly)
set(GOOGLETEST_GIT_TAG "52eb8108c5bdec04579160ae17225d66034bd723") # v1.17.0

# Project Setup
project("C++ Template"
	LANGUAGES C CXX
)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Generate Name For Binary
include(${CMAKE_SOURCE_DIR}/cmake/BinaryException.cmake)

if(NOT ENABLE_DIST)
	set(BINARY_NAME "main")
endif()

# Compilation Database
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Set Compiler Flags
include(${CMAKE_SOURCE_DIR}/cmake/CompilerFlags.cmake)

# Setup Documentation Config
include(${CMAKE_SOURCE_DIR}/cmake/DoxygenConfig.cmake)

# Project Directories
include_directories(include)
add_subdirectory(src)

# Test Directory
if(${ENABLE_TESTS})
	add_subdirectory(tests)
endif()
