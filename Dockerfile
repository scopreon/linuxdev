FROM ubuntu:latest

RUN apt update && \
	apt install -y software-properties-common && \
	add-apt-repository ppa:longsleep/golang-backports && \
	apt update && \
	apt-get install -y \
		build-essential \		
		curl \
		gdb \
		golang-go \
		make \
		strace \
		tmux \
		vim

RUN curl https://sh.rustup.rs -sSf | sh -s -- -y 
			
