# 06 · Closures, profils et générations — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## La closure : les dépendances prises au sérieux

nix-store --query --references $(readlink -f $(which bash))

nix-store --query --requisites $(readlink -f $(which bash))
nix-store --query --requisites $(readlink -f $(which bash)) | wc -l

nix-store --query --referrers /nix/store/im7mcigg1x2bq9rg7z3h3i26pjmss0c7-readline-8.3p3


## Les profils : des noms stables pour des chemins mouvants

which bash
readlink /run/current-system
readlink -f /run/current-system/sw

nix-store --query --requisites /run/current-system | wc -l

ls -l /nix/var/nix/profiles/


## Les générations : l'historique démarrable

sudo nano /etc/nixos/configuration.nix

sudo nixos-rebuild switch

ls -l /nix/var/nix/profiles/
nixos-rebuild list-generations

sudo nixos-rebuild switch --rollback
htop
ls -l /nix/var/nix/profiles/ | grep 'system ->'


## Le ramasse-miettes et ses racines

sudo nix-store --gc --print-roots | grep -v /proc

sudo nix-collect-garbage --delete-older-than 7d
