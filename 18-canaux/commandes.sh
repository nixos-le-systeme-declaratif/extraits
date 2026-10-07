# 18 · Les canaux et leurs limites — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
sudo nix-channel --update
sudo nixos-rebuild switch


## Le canal, anatomisé

sudo nix-channel --list


## L'expérience des deux machines

nixos-version
sudo nixos-rebuild list-generations
