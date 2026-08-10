#!/bin/bash

build_project() {
	local -r BUILD_TYPE="${1}"
	local -r ENABLE_TESTS="${2}"
	local -r ENABLE_COVERAGE="${3}"

	cmake \
		-G "Ninja" \
		-DCMAKE_BUILD_TYPE="${BUILD_TYPE}" \
		-DENABLE_TESTS="${ENABLE_TESTS}" \
		-DENABLE_COVERAGE="${ENABLE_COVERAGE}" \
		-DHOST_PROJECT_PATH="${HOST_PROJECT_PATH}" \
		-DCMAKE_C_COMPILER=gcc \
		-DCMAKE_CXX_COMPILER=g++ \
		..
	
	# Build Project
	ninja
}

build_prod() {
	# Generate CMake
	if [ ! -d "./build/" ]; then
		mkdir build
	fi

	cd build
	build_project Release OFF	OFF
	
	# Format Compilation Database
	sed -i "s|/app|${HOST_PROJECT_PATH}|g" compile_commands.json

	cd ..
}

build_dev() {
	# Generate CMake
	if [ ! -d "./build/" ]; then
		mkdir build
	fi

	cd build
	build_project Debug OFF	OFF
	
	# Format Compilation Database
	sed -i "s|/app|${HOST_PROJECT_PATH}|g" compile_commands.json

	cd ..
}

build_test() {
	# Generate CMake
	if [ ! -d "./build/" ]; then
		mkdir build
	fi

	cd build
	build_project Debug ON OFF
	
	# Format Compilation Database
	sed -i "s|/app|${HOST_PROJECT_PATH}|g" compile_commands.json

	cd ..
}

build_tidy() {
	# Generate CMake
	if [ ! -d "./build/" ]; then
		mkdir build
	fi

	cd build
	build_project Debug ON OFF
	cd ..
}

build_coverage() {
	# Install Python Packages
	uv sync --frozen --group cpp
	
	# Generate CMake
	if [ ! -d "./build/" ]; then
		mkdir build
	fi

	cd build

	build_project Debug ON ON
	
	# Process Tests
	./tests/main-test &> /dev/null

	cd ..
}

clean_build() {
	if [ -d "./build/" ]; then
		rm -rf ./build/*
	fi
}

clean_lib() {
	if [ -d "./lib/" ]; then
		echo "Removing ./lib/ folder"
		rm -rf ./lib/
	fi

	if [ -d "./venv/" ]; then
		echo "Removing ./venv/ folder"
		rm -rf ./lib/
	fi
}

print_help() {
	cat <<EOF
Usage: $0 [OPTIONS]

Run and Manage CMake Build

Options:
	-h, --help    			  Show this help message and exit
	-p, --prod						Build project to run in prod mode (Optimized version)
	-d, --debug						Build project to run in debug mode (GDB)
	-t, --test						Build project to run in test mode (GTest and GDB)
	--tidy								Build project to run in static analysis mode (clang-tidy)
	--gcovr								Build project to run in coverage mode (gcovr)
	-c, --clean						Remove build files
	-l, --lib-clean				Remove lib files (eg. GTest)

EOF
}
