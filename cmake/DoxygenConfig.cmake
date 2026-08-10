# Generate Doxyfile For Documentation
if(NOT EXISTS "${CMAKE_CURRENT_BINARY_DIR}/Doxyfile")
	configure_file(
		"${CMAKE_CURRENT_SOURCE_DIR}/docs/Doxyfile.in"
		"${CMAKE_CURRENT_BINARY_DIR}/Doxyfile"
		@ONLY
	)
endif()
