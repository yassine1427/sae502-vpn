#!/bin/bash
# Démarrage du serveur VPN dans le conteneur
wg-quick down wg0 2>/dev/null
wg-quick up wg0 || exit 1
sh /etc/wireguard/regles.sh || exit 1
echo "Serveur VPN démarré"
trap 'wg-quick down wg0; exit 0' TERM INT
tail -f /dev/null &
wait $!
