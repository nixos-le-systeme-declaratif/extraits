# 13 · Structurer sa configuration — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Découper sans rien changer

readlink /run/current-system

sudo mkdir /etc/nixos/modules

sudo nixos-rebuild test
readlink /run/current-system


## La première option maison

sudo nixos-rebuild dry-activate

sudo nixos-rebuild test


## Sous git, enfin

sudo chown -R camille:users /etc/nixos
cd /etc/nixos

git config --global init.defaultBranch main
git init

git add -A
git commit -m "atelier : état connu — installée, éprouvée, structurée"

git config --global user.name "Camille"
git config --global user.email "camille@exemple.org"
git commit -m "atelier : état connu — installée, éprouvée, structurée"

sudo nixos-rebuild switch
