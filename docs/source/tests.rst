Tests de validation
===================

Les tests T2 à T6 et T10 sont automatisés dans ``tests.yml``::

   ansible-playbook tests.yml --ask-vault-pass

==== ================ ===========================================================
Test Sujet            Résultat attendu
==== ================ ===========================================================
T1   Déploiement      site.yml sur une VM vide finit avec failed=0
T2   Connexion VPN    wg show affiche une poignée de main
T3   Accès intranet   curl https://intranet.entreprise.local renvoie 200
T4   DNS              nslookup intranet.entreprise.local renvoie 172.20.0.3
T5   Sans VPN         l'intranet ne répond pas
T6   Pare-feu         seuls 443 et 53 sont ouverts, ping entre salariés refusé
T7   Retrait          salarie2 retiré ne se connecte plus, salarie1 marche
T8   Rotation         l'ancienne configuration ne marche plus, la nouvelle oui
T9   Idempotence      site.yml relancé finit avec changed=0
T10  Secrets          aucune clé privée en clair dans le dépôt
==== ================ ===========================================================
