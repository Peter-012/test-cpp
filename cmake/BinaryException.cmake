# Throw Error For Invalid Binary Name
if(BINARY_NAME MATCHES "[^a-zA-Z0-9-]")
	message(FATAL_ERROR 
		"ERROR: The variable BINARY_NAME = '${BINARY_NAME}' is invalid.\n"
		"BINARY_NAME cannot contain whitespaces or symbols (except hyphens -)."
	)
endif()
