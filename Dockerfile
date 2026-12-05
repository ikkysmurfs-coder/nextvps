FROM alpine:3.23

ARG TARGETARCH
ENV PROOT_VERSION=5.4.0
ENV LANG=en_US.UTF-8

RUN apk add --no-cache bash jq curl ca-certificates iproute2 xz tzdata

RUN set -eu; \
    mkdir -p /usr/local/bin /nextvps-bin; \
    curl -fsSL "https://github.com/ysdragon/proot-static/releases/download/v${PROOT_VERSION}/proot-$(uname -m)-static" -o /usr/local/bin/proot; \
    curl -fsSL "https://github.com/ysdragon/ssh/releases/latest/download/ssh-${TARGETARCH}" -o /nextvps-bin/ssh-server; \
    curl -fsSL "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${TARGETARCH}" -o /nextvps-bin/cloudflared; \
    chmod 755 /usr/local/bin/proot /nextvps-bin/ssh-server /nextvps-bin/cloudflared

RUN adduser -D -h /home/container -s /bin/sh container

COPY ./scripts /nextvps
COPY ./scripts/entrypoint.sh /entrypoint.sh

USER container
ENV USER=container
ENV HOME=/home/container
WORKDIR /home/container

CMD ["/bin/sh", "/entrypoint.sh"]
