# 30 · Tester sa configuration — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Une machine jetable dans une dérivation

# — invite atelier$
git add tests/

nix build -L .#checks.x86_64-linux.web

nix build -L .#checks.x86_64-linux.web

git commit -am "tests : web.nix sous examen — le module fournit nginx, il attend sa page"


## Plusieurs machines dans le même test

# — invite atelier$
git add tests/
nix build -L .#checks.x86_64-linux.web-acces-reseau


## Entrer dans la machine du test

# — invite atelier$
nix build .#checks.x86_64-linux.web-acces-reseau.driverInteractive
./result/bin/nixos-test-driver

# — invite $
iptables -L nixos-fw -n
iptables -L nixos-fw-refuse -n

# — invite atelier$
echo ".nixos-test-history" >> .gitignore


## nix flake check : le grand oral

# — invite atelier$
nix flake check

git commit -am "tests : le grand oral — deux machines d'essai et un toplevel dans checks"
