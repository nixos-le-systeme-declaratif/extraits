# 28 · Les binaires venus d'ailleurs — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
# — invite atelier$
curl -LO https://github.com/nixos-le-systeme-declaratif/sentinelle/\
releases/download/v2.8.0/sentinelle-linux-x86_64.tar.gz
tar xf sentinelle-linux-x86_64.tar.gz
cd sentinelle-2.8.0
./sentinelle --version


## Un refus en toutes lettres

# — invite atelier$
nix shell nixpkgs#file nixpkgs#patchelf
file ./sentinelle

ls -l /lib64/ld-linux-x86-64.so.2

patchelf --print-interpreter ./sentinelle
patchelf --print-needed ./sentinelle

patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)"

"$(patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)")" --version


## patchelf : réparer un binaire, à la main

# — invite atelier$
patchelf --set-interpreter \
    "$(patchelf --print-interpreter "$(readlink -f /run/current-system/sw/bin/ls)")" \
    ./sentinelle
./sentinelle --version

nix build nixpkgs#openssl.out --out-link openssl
patchelf --set-rpath "$(realpath openssl)/lib" ./sentinelle
./sentinelle --version


## En faire un citoyen : autoPatchelfHook

# — invite atelier$
nix store prefetch-file https://github.com/nixos-le-systeme-declaratif/\
sentinelle/releases/download/v2.8.0/sentinelle-linux-x86_64.tar.gz

cd /etc/nixos
git add paquets/sentinelle.nix
sudo nixos-rebuild test --flake /etc/nixos

sentinelle --version
readlink -f "$(command -v sentinelle)"

git commit -am "paquets : sentinelle, le figurant devient citoyen"
sudo nixos-rebuild switch --flake /etc/nixos


## Les binaires qui arrivent tout seuls : nix-ld

# — invite atelier$
ls -l /lib64/ld-linux-x86-64.so.2

./sentinelle --version

cd /etc/nixos
git commit -am "atelier : nix-ld, le rendez-vous tenu par un portier"
sudo nixos-rebuild switch --flake /etc/nixos

cd ~/essai/sentinelle-2.8.0
env -i ./sentinelle --version


## buildFHSEnv : le monde entier, en location

# — invite atelier$
git add paquets/fhs.nix
sudo nixos-rebuild test --flake /etc/nixos

cd ~
fhs
# — invite [fhs]$
ls /usr/bin | head -3
ls -l /lib64/ld-linux-x86-64.so.2
cd ~/essai/sentinelle-2.8.0
./sentinelle --version
exit
# — invite atelier$
ls /usr/bin

cd /etc/nixos
git commit -am "paquets : fhs, un Linux classique de poche"
sudo nixos-rebuild switch --flake /etc/nixos
