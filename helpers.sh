function _activate_linux() {
	container_id=$(docker ps --filter name=linuxdev --quiet)
	if [[ -z $container_id ]]; then
		docker run -dit --name linuxdev -v ~/Programming:/workspace --cap-add=SYS_PTRACE --privileged --rm linuxdev > /dev/null
	fi
}

function linux() {
	if [[ $PWD/ != $HOME/Programming/* ]]; then
		echo "YOU CAN'T EXECUTE THIS OUTSIDE OF $HOME/Programming"
		return 1
	fi
	
	my_dir=$(sed -n 's/\/Users\/cooperman\/Programming\///p' <<< "$PWD")
	_activate_linux
	container_id=$(docker ps --filter name=linuxdev --quiet)
	docker exec -it -w /workspace/$my_dir $container_id bash
}

