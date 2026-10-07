# 15 · Utilisateurs et paquets — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Le compte, relu et complété

sudo nixos-rebuild test


## Les deux étages déclaratifs

git add -A && git commit -m "utilisateurs : zsh et outillage personnel"
sudo nixos-rebuild switch

readlink -f $(which rg)
ls /etc/profiles/per-user/camille/bin


## Le premier login

cat ~/.zshrc


## L'outil d'un quart d'heure : nix-shell -p

nix-shell -p cowsay
# — invite [nix-shell:~]$
cowsay "essai sans engagement"
exit
# — invite $
cowsay hop


## L'impasse impérative : nix-env

nix-env -iA nixos.hello
hello

readlink -f $(which hello)
readlink ~/.nix-profile

nix-env -e hello


## Où déclarer quoi

echo $PATH
