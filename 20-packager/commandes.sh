# 20 · Packager : sa première dérivation — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Brancher au flake

git add paquets/ flake.nix
nix build .#tomate

nix build .#tomate
./result/bin/tomate 25

echo "result" >> .gitignore
git add .gitignore paquets/tomate.nix
git commit -m "paquets : tomate, première recette maison"


## L'intégrer à la station

readlink -f $(which tomate)

git add home.nix
git commit -m "espace personnel : tomate rejoint l'outillage"
sudo nixos-rebuild switch


## La cuisine rapide : vos propres scripts

mkdir -p ~/Projets/essai ~/Sauvegardes && echo bonjour > ~/Projets/essai/note.txt

sauve-projets
ls ~/Sauvegardes/projets/essai/

git restore home.nix
sudo nixos-rebuild test
command -v sauve-projets
rm -r ~/Projets/essai ~/Sauvegardes


## Un paquet qui n'est pas un programme

cd /etc/nixos
git clone https://github.com/nixos-le-systeme-declaratif/carnet site
rm -rf site/.git
git add site/
git commit -m "site : le carnet adopté (cloné, délesté de son historique)"

git add paquets/ flake.nix
nix build .#mon-blog
nix shell nixpkgs#python3 --command python3 -m http.server --directory ./result 8000
xdg-open http://localhost:8000

git commit -m "paquets : mon-blog, le site en recette"
