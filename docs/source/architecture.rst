Architecture
============

Machine hôte
------------

Une VM Ubuntu Server 24.04 dans VirtualBox (adresse 192.168.56.10).
Tous les services tournent dans des conteneurs Docker lancés avec Docker Compose.
Ansible tourne sur le poste de gestion et se connecte à la VM en SSH avec une clé.

Réseaux
-------

============== =============== ===============================================
Réseau         Plage           Rôle
============== =============== ===============================================
net_interne    172.20.0.0/24   Réseau de l'entreprise, sans sortie (internal)
net_externe    172.30.0.0/24   Simule Internet, là où sont les salariés
Tunnel wg0     10.8.0.0/24     Adresses données aux salariés connectés
============== =============== ===============================================

Conteneurs
----------

========== ======================================= ==========================
Conteneur  Adresses                                Service
========== ======================================= ==========================
vpn        172.30.0.2, 172.20.0.2, 10.8.0.1        WireGuard, 51820/udp
intranet   172.20.0.3                              Nginx en HTTPS, 443/tcp
dns        172.20.0.4                              dnsmasq, 53/udp et tcp
salarie1   172.30.0.11, tunnel 10.8.0.11           Client de test
salarie2   172.30.0.12, tunnel 10.8.0.12           Client de test
========== ======================================= ==========================

Le conteneur vpn est le seul à être sur les deux réseaux. Un salarié ne peut
atteindre le réseau interne qu'en passant par le tunnel.

Pare-feu
--------

Sur la VM (ufw) : entrant refusé par défaut, SSH seulement depuis le poste de
gestion, 51820/udp depuis partout. Seul le port 51820/udp est publié par Docker.

Dans le conteneur vpn (iptables) : politique FORWARD à DROP. Le tunnel peut
joindre l'intranet en 443/tcp et le DNS en 53. Un salarié ne peut pas joindre
un autre salarié. Le vpn traduit l'adresse des salariés (MASQUERADE) vers le
réseau interne.

Rôles Ansible
-------------

1. docker : Docker Engine et le plugin Compose.
2. securite : utilisateur adminvpn, SSH sans mot de passe ni root, ufw.
3. certificats : autorité de certification et certificat de l'intranet.
4. wireguard : clés des salariés, wg0.conf, règles iptables, retrait.
5. services : configuration Nginx et dnsmasq, lancement des conteneurs.
6. clients : fichiers de connexion et guides des salariés.
