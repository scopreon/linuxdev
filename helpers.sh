function _activate_linux() {
	container_id=$(docker ps --filter name=linuxdev --quiet)
	if [[ -z $container_id ]]; then
		docker run -dit --name linuxdev -v ~/Programming:/workspace --cap-add=SYS_PTRACE --privileged --rm linuxdev
	fi
}

function linux() {
	_activate_linux
	container_id=$(docker ps --filter name=linuxdev --quiet)
	docker exec -it $container_id bash
}

