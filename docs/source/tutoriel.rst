Tutoriel pour le technicien
===========================

Toutes les commandes se lancent dans le dossier ``ansible`` du dépôt, avec
l'environnement virtuel activé (``source ~/venv-ansible/bin/activate``).

Ajouter un salarié
------------------

1. Ouvrir ``group_vars/all/salaries.yml``.
2. Ajouter deux lignes avec un nom et une adresse libre dans 10.8.0.0/24::

     - nom: dupont
       ip_tunnel: 10.8.0.20

3. Lancer ``ansible-playbook site.yml --ask-vault-pass``.
4. Envoyer au salarié le contenu de ``livrables/dupont/`` (fichier de
   connexion, guide et certificat) par un moyen sûr.

Retirer un salarié
------------------

1. Supprimer ses deux lignes dans ``group_vars/all/salaries.yml``.
2. Lancer ``ansible-playbook site.yml --ask-vault-pass``.
3. Son accès est coupé et ses clés sont supprimées de la VM.

Changer les clés d'un salarié
-----------------------------

En cas de perte ou de vol de son poste, ou tous les 6 mois::

   ansible-playbook rotation.yml -e salarie=dupont --ask-vault-pass

Envoyer ensuite le nouveau fichier de ``livrables/dupont/``.

Changer les clés de tous les salariés
-------------------------------------

::

   ansible-playbook rotation.yml --ask-vault-pass

Changer la clé du serveur
-------------------------

1. Générer une clé : ``wg genkey``.
2. ``ansible-vault edit group_vars/all/vault.yml`` et remplacer
   ``vault_wg_cle_privee_serveur``.
3. Lancer ``ansible-playbook site.yml --ask-vault-pass``.
4. Envoyer à tous les salariés leur nouveau fichier de connexion.
