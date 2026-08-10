#!/bin/bash

set_docker_config() {
	declare -r CONFIG_FILE=".env"

	sed -i "s/\(DEV_IMAGE_NAME=\).*/\1${PROJECT_NAME}-image-dev/g" $CONFIG_FILE
	sed -i "s/\(DEV_CONTAINER_NAME=\).*/\1${PROJECT_NAME}-dev/g" $CONFIG_FILE

	sed -i "s/\(PROD_IMAGE_NAME=\).*/\1${PROJECT_NAME}-image-prod/g" $CONFIG_FILE
	sed -i "s/\(PROD_CONTAINER_NAME=\).*/\1${PROJECT_NAME}-prod/g" $CONFIG_FILE
}
