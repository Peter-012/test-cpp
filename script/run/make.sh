#!/bin/bash
set -e

source ./script/cmake/helper.sh

# Parse Arguments

if [ $# -eq 0 ]; then
	build_prod
fi

while [[ $# -gt 0 ]]; do
	case "$1" in
		-p|--prod)
			echo "Starting cmake in profile prod..."

			build_prod

			echo
			echo "Run the following execute project:"
			echo "./build/src/main"
			echo

			shift
			;;

		-d|--dev)
			echo "Starting cmake in profile dev..."

			build_dev

			echo
			echo "Run the following to debug:"
			echo "gdb ./build/src/main"
			echo

			shift
			;;

		-t|--test)
			echo "Starting unit tests..."

			build_test

			echo
			echo "Run the following to test:"
			echo "./build/tests/main-test"
			echo

			shift
			;;

		--tidy)
			echo "Starting static analysis..."

			build_tidy

			echo
			echo "Run the following to start static analysis:"
			echo "./ci/static-analysis.sh"
			echo

			shift
			;;

		--gcovr)
			echo "Starting code coverage..."

			build_coverage

			echo
			echo "Run the following to start code coverage:"
			echo "./ci/coverage.sh"
			echo

			shift
			;;

		-c|--clean)
			echo "Cleaning build directory..."
			clean_build
			shift
			;;
			
		-l|--lib-clean)
			echo "Cleaning lib directory..."
			clean_lib
			shift
			;;

		-h|--help)
			print_help
			exit 1
			;;

		*)
			echo "Unknown option: $1"
			echo "Use --help for usage."
			print_help
			exit 1
			;;
	esac
done
