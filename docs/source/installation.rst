Installation
============

Poste de gestion
----------------

Ubuntu 24.04 (WSL sous Windows). Ansible est installé dans un environnement
virtuel Python::

   python3 -m venv ~/venv-ansible
   source ~/venv-ansible/bin/activate
   pip install ansible passlib
   cd ansible
   ansible-galaxy collection install -r requirements.yml

VM
--

Ubuntu Server 24.04, carte 1 en NAT, carte 2 en réseau privé hôte avec
l'adresse 192.168.56.10. La clé SSH du poste de gestion est copiée avec
``ssh-copy-id``.

Secrets
-------

Le fichier ``ansible/group_vars/all/vault.yml`` est chiffré avec ansible-vault.
Il contient la clé privée du serveur WireGuard et le mot de passe sudo.
Les clés des salariés et le dossier ``livrables/`` ne sont jamais envoyés sur GitHub.

Déploiement
-----------

::

   cd ansible
   ansible-playbook site.yml --ask-vault-pass

Le playbook part d'une VM vide et se termine avec ``failed=0``. Relancé sans
changement, il se termine avec ``changed=0``.
