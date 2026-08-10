#!/bin/bash

declare -a files=("src/" "include/" "tests/")

find "${files[@]}" \( -name "*.cpp" -o -name "*.h" -o -name "*.hpp" \) | \
	xargs clang-tidy -p build/
