# B · Déboguer — les commandes de l'annexe
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez l'annexe, il vous apprend à relever les vôtres.

## Lire une trace : la méthode

sudo nixos-rebuild switch --flake /etc/nixos#atelier --show-trace

# — invite nix-repl>
builtins.trace "je passe ici" (1 + 1)


## La construction échoue

nix log .#tomate

nix build .#tomate --keep-failed
sudo ls /nix/var/nix/builds/nix-7939-177761936/build/


## L'activation passe, et pourtant

nix store diff-closures /run/current-system ./result


## Interroger le store

nix why-depends /run/current-system /nix/store/…-openssl-3.6.3

cd ~/src/pilotage
readlink -f $(which python3)
nix-store --query --roots /nix/store/szivyfy…-python3-3.12.13-env

cd ~
nix-store --query --roots /nix/store/szivyfy…-python3-3.12.13-env

nix store diff-closures /nix/var/nix/profiles/system-33-link /nix/var/nix/profiles/system-34-link
