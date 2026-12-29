FROM ubuntu:latest

RUN --mount=target=/var/lib/apt/lists,type=cache,sharing=locked \
	--mount=target=/var/cache/apt,type=cache,sharing=locked \
	rm -f /etc/apt/apt.conf.d/docker-cleanapt update && \
	apt update && \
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
ENV PATH="/root/.cargo/bin:${PATH}"
RUN rustup component add \
	rustfmt \
	clippy \
	rust-src
