FROM debian:trixie

ENV DEBIAN_FRONTEND=noninteractive \
	TZ=Europe/Paris

RUN	apt update -y \
&&	apt install -y --no-install-recommends \
		sudo ca-certificates \
		ssh git bash-completion \
&&	apt clean \
&&	rm -rf /var/lib/apt/lists/*

RUN	groupadd --gid 1000 devgroup \
&&	useradd --uid 1000 --gid devgroup --shell /bin/bash --create-home devuser \
&&	ln -sf /usr/share/zoneinfo/$TZ /etc/localtime \
&&	echo $TZ > /etc/timezone
