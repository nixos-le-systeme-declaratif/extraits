# 22 · Les secrets — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## La place publique

ls -l $(readlink -f /etc/demo.conf)
grep -ri "motdepasse" /nix/store/*-etc-demo.conf

ls -l $(readlink -f /etc/demo.conf)
grep -ri "motdepasse" /nix/store/*-etc-demo.conf


## L'attelage : sops, age et sops-nix

nix flake lock
sudo nixos-rebuild test
git add flake.nix flake.lock
git commit -m "secrets : sops-nix attelé au flake"
sudo nixos-rebuild switch


## Les identités

nix shell nixpkgs#ssh-to-age
ssh-to-age < /etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#age
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt


## Le premier secret

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
mkdir secrets && sops secrets/atelier.yaml

git add secrets/ .sops.yaml


## Le branchement

sudo nixos-rebuild test

sudo ls -l /run/secrets-for-users/camille/
mount | grep /run/secrets

git add configuration.nix modules/utilisateurs.nix
git commit -m "secrets : le mot de passe de camille, chiffré au dépôt"
sudo nixos-rebuild switch
