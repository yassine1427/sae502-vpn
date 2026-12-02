Veille technologique
====================

WireGuard
---------

Protocole récent intégré au noyau Linux depuis la version 5.6. Environ
4 000 lignes de code, ce qui le rend facile à auditer. Cryptographie fixe
(Curve25519, ChaCha20-Poly1305), pas de négociation d'algorithmes. Chaque
pair est identifié par une clé publique. Très rapide et simple à configurer.
Il ne gère pas d'utilisateurs ni de mots de passe : c'est pour ça que la
gestion des clés est automatisée avec Ansible dans ce projet.

OpenVPN
-------

Solution ancienne et très répandue, basée sur TLS. Elle passe bien les
pare-feu (peut tourner sur TCP 443) et gère l'authentification par
certificats ou par identifiants. En contrepartie, la configuration est plus
lourde, le code est beaucoup plus gros et les débits sont plus faibles que
WireGuard car il tourne en espace utilisateur.

IPsec
-----

Standard de l'IETF, présent nativement dans la plupart des systèmes et des
équipements réseau (routeurs, pare-feu). Très utilisé pour relier deux sites.
La configuration (IKEv2, propositions de chiffrement) est complexe et les
problèmes de traversée de NAT sont fréquents.

Choix pour le projet
--------------------

WireGuard a été choisi pour sa simplicité, ses performances et sa
configuration en fichiers texte, faciles à générer avec des modèles Jinja2.

AWX
---

AWX est la version libre d'Ansible Tower. Il permet de lancer les playbooks
depuis une interface web, avec un historique des lancements et des droits par
utilisateur. Ce serait utile pour qu'un technicien ajoute un salarié sans
ligne de commande. C'est une extension prévue si le temps le permet.
