# 21 · Overlays et surcharges — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Retoucher les ingrédients : override

nix repl nixpkgs
# — invite nix-repl>
pkgs = legacyPackages.x86_64-linux
pkgs.git.version
pkgs.git.override.__functionArgs

# — invite $
sudo nixos-rebuild test

ls /etc/profiles/per-user/camille/bin | grep credential
ls /run/current-system/sw/bin | grep credential


## Avancer la version : le cas htop

sudo nixos-rebuild test

sudo nixos-rebuild test

htop --version
rehash
htop --version

hash | grep htop


## La seconde empreinte : le cas ripgrep

sudo nixos-rebuild test

sudo nixos-rebuild test

sudo nixos-rebuild test
rg --version


## Embarquer le correctif : le patch de tomate

tomate 100


## Le problème de la retouche posée sur place

/run/current-system/sw/bin/htop --version


## L'overlay : la retouche insérée dans le pipeline

git add overlays/ configuration.nix
sudo nixos-rebuild test

htop --version
/run/current-system/sw/bin/htop --version

git commit -m "overlays : les retouches entrent au dépôt"

git add home.nix
sudo nixos-rebuild test
git commit -m "espace personnel : les parenthèses remontent dans la couche"
sudo nixos-rebuild switch

readlink -f $(which tomate)

nix build .#tomate
nix log ./result

git commit -am "flake : la sortie tomate parle la langue du parc"
