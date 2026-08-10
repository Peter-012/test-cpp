#!/bin/bash
set -e

echo "Running project setup..."

declare -l PROJECT_NAME=$(grep -oP 'set\(BINARY_NAME "\K[^"]+' CMakeLists.txt | head -n 1)

# Update Docker Config Names
source ./script/docker/setup.sh
set_docker_config
