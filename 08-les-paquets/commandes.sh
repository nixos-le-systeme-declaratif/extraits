# 08 · D'où viennent les paquets : dérivations et nixpkgs — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Un paquet au microscope

nix repl
# — invite nix-repl>
:l <nixpkgs>

htop
bashInteractive

# — invite $
nix-store --query --outputs /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv
readlink -f $(which bash)


## La dérivation : le plan gelé

nix derivation show /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv

nix --extra-experimental-features nix-command \
    derivation show /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv


## Le build en sandbox : la pièce blanche

nix-store --query --requisites /nix/store/vg83jav1n0vgigri9vdcj5klpk49ddil-bash-interactive-5.3p9.drv | wc -l


## Construire ou télécharger : la substitution

nix-build '<nixpkgs>' -A hello
./result/bin/hello

nix-build '<nixpkgs>' -A hello --check


## nixpkgs : la bibliothèque des recettes

nix repl
# — invite nix-repl>
:l <nixpkgs>
hello.meta.position
