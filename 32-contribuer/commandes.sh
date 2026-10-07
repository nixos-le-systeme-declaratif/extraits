# 32 · Contribuer à nixpkgs — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## La pull request : tomate change de maison

# — invite atelier$
nix build .#tomate

nix build .#tomate
./result/bin/tomate 100

sudo nixos-rebuild test --flake /etc/nixos
git add -A && git commit -m "tomate 1.2.1 : la recette suit léa, l'overlay se vide"
sudo nixos-rebuild switch --flake /etc/nixos

cd ~/src
git clone --filter=blob:none git@github.com:camille/nixpkgs.git
cd nixpkgs && git switch -c tomate-init
mkdir -p pkgs/by-name/to/tomate
cp /etc/nixos/paquets/tomate.nix pkgs/by-name/to/tomate/package.nix

nix build .#tomate

nix eval .#tomat.meta.description --raw

git add pkgs/by-name/to/tomate
nix build .#tomate
./result/bin/tomate 25
