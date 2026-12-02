FROM alpine:3.20
RUN apk add --no-cache wireguard-tools iptables iproute2 bash
COPY demarrage.sh /demarrage.sh
RUN chmod +x /demarrage.sh
CMD ["/demarrage.sh"]
