.PHONY: build
build:
	docker build . --tag linuxdev:local

.PHONY: publish
publish:
	docker buildx build . --platform linux/amd64,linux/arm64 --tag ghcr.io/scopreon/linuxdev:latest --push
