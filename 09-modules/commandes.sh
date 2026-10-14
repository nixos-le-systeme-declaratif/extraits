# 09 · Le système de modules — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Explorer les options

nixos-option services.openssh.enable


## La fusion à l'œuvre

sudo nano /etc/nixos/labo.nix

sudo nixos-rebuild switch


## Les conflits et les priorités

sudo nixos-rebuild switch

sudo nixos-rebuild switch

nixos-option time.timeZone
