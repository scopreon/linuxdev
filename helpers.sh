_LINUXDEV_NAME=linuxdev

function _activate_linux() {
	container_id=$(docker ps --filter name=$_LINUXDEV_NAME --quiet)
	if [[ -z $container_id ]]; then
		docker run -dit --name $_LINUXDEV_NAME -v ~/Programming:/workspace --cap-add=SYS_PTRACE --security-opt seccomp=unconfined --privileged --rm linuxdev:local > /dev/null
	fi
}

function linux_restart() {
	container_id=$(docker ps --filter name=$_LINUXDEV_NAME --quiet)
	docker rm --force $container_id
	_activate_linux
}

function linux() {
	if [[ $PWD/ != $HOME/Programming/* ]]; then
		echo "YOU CAN'T EXECUTE THIS OUTSIDE OF $HOME/Programming"
		return 1
	fi

	_activate_linux
	my_dir="${PWD#"$HOME/Programming"}"	
	container_id=$(docker ps --filter name=$_LINUXDEV_NAME --quiet)
	docker exec -it -w /workspace$my_dir $container_id bash
}
