#!/bin/bash

docker_run() {
	local -r TARGET="${1}"

	docker compose up -d ${TARGET}
	docker compose exec ${TARGET} /bin/bash
}

clean_container() {
	docker compose down
}

clean_image() {
	docker compose down --rmi local 
}

print_help() {
	cat <<EOF
Usage: $0 [OPTIONS]

Run and Manage Docker

Options:
	-h, --help    			  Show this help message and exit
	-d, --dev							Create container and image for developement (uses extra dev tools)
	-p, --prod						Create container and image for production (minimal dependencies)
	-c, --clean						Purge docker container
	-i, --image-clean			Purge docker image (prod and dev)

EOF
}
