# Setup
set(BINARY ${BINARY_NAME})
file(GLOB_RECURSE SOURCE_FILES LIST_DIRECTORIES false *.cpp *.h)

# Build Executable
add_executable(${BINARY} ${SOURCE_FILES})
add_library(${BINARY}_lib STATIC ${SOURCE_FILES})

# Packaging - For Distribution
if(ENABLE_DIST)
	include(${CMAKE_SOURCE_DIR}/cmake/CPackSetup.cmake)
endif()
