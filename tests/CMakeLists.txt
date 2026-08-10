# Setup
set(BINARY ${BINARY_NAME}-test)
file(GLOB_RECURSE TEST_FILES LIST_DIRECTORIES false *.cpp *.h)

# Install googletest
include(FetchContent)
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest.git
	GIT_TAG ${GOOGLETEST_GIT_TAG}
	SOURCE_DIR ${CMAKE_SOURCE_DIR}/lib/googletest
)
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

# Build Unit Test Executable
add_executable(${BINARY} ${TEST_FILES})
target_link_libraries(${BINARY} PUBLIC ${BINARY_NAME}_lib gtest)
