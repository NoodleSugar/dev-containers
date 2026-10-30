FROM noodle/debian

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Paris

RUN	apt update -y \
&&	apt install -y --no-install-recommends \
		cmake make clang lld rustup libclang-dev mingw-w64 \
&&	apt clean \
&&	rm -rf /var/lib/apt/lists/*

USER devuser
RUN	rustup default stable \
&&	rustup target add x86_64-pc-windows-gnu \
&&	cargo install cargo-nextest \
&&	cargo install cargo-audit \
&&	cargo install cargo-machete \
&&	rm -r ~/.cargo/registry/*

USER root
