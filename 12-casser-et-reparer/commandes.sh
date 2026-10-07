# 12 · Casser et réparer — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## Le filet zéro : l'erreur refusée

sudo nixos-rebuild switch


## Essayer sans s'engager : test

sudo nixos-rebuild dry-activate

sudo nixos-rebuild test

readlink /run/current-system
readlink /nix/var/nix/profiles/system
nixos-rebuild list-generations


## S'engager et se dédire : le rollback

sudo nixos-rebuild switch

sudo nixos-rebuild switch --rollback
systemctl status sshd

nixos-rebuild list-generations

sudo nixos-rebuild switch
nixos-rebuild list-generations

sudo nix-env --profile /nix/var/nix/profiles/system --switch-generation 2
sudo /nix/var/nix/profiles/system/bin/switch-to-configuration switch


## Casser le démarrage, et n'en rien craindre

# ⚠ ATTENTION (livre) : Ne cassez jamais le démarrage à distance
sudo nixos-rebuild boot
sudo reboot

sudo nixos-rebuild switch

nixos-rebuild list-generations

readlink /nix/var/nix/profiles/system-2-link /nix/var/nix/profiles/system-4-link /nix/var/nix/profiles/system-6-link
