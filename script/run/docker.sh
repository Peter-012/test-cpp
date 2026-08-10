#!/bin/bash
set -e

source ./script/docker/helper.sh

# Parse Arguments

TARGET=""

if [ $# -eq 0 ]; then
	TARGET="prod"
fi

while [[ $# -gt 0 ]]; do
	case "$1" in
		-p|--prod)
			echo "Starting docker in profile prod..."
			TARGET="prod"
			shift
			;;

		-d|--dev)
			echo "Starting docker in profile dev..."
			TARGET="dev"
			shift
			;;

		-c|--clean)
			echo "Cleaning docker containers..."
			clean_container
			exit 0
			;;
			
		-i|--image-clean)
			echo "Cleaning docker images..."
			clean_image
			exit 0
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

# Execute docker commands
docker_run "${TARGET}"
