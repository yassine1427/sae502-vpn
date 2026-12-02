FROM alpine:3.20
RUN apk add --no-cache wireguard-tools iproute2 bash curl bind-tools nmap iputils
RUN mkdir -p /etc/wireguard && chmod 700 /etc/wireguard
CMD ["tail", "-f", "/dev/null"]
