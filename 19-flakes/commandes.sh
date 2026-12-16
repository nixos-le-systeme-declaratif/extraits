# 19 · Les flakes : migration — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Le statut, et la décision

git add configuration.nix
git commit -m "nix : activer flakes et nix-command"
sudo nixos-rebuild switch


## La migration, pas à pas

cd /etc/nixos
nix flake lock

git add flake.nix
nix flake lock

curl -s https://api.github.com/repos/NixOS/nixpkgs/commits/c8885d2a398f \
    | jq -r .sha

sudo nixos-rebuild test --flake /etc/nixos#atelier

git add flake.nix flake.lock modules/utilisateurs.nix
git commit -m "flakes : les entrées rejoignent le dépôt"
sudo nixos-rebuild switch --flake /etc/nixos#atelier

nixos-version
sudo nixos-rebuild list-generations


## La génération qui sait d'où elle vient

sudo nixos-rebuild list-generations

sudo nixos-rebuild test
nixos-version --configuration-revision

git add flake.nix
git commit -m "flake : chaque génération porte son commit"
sudo nixos-rebuild switch

nixos-version --configuration-revision
git log -1 --oneline
sudo nixos-rebuild list-generations


## Les gestes du quotidien, traduits

nix flake update
git diff flake.lock

git restore flake.nix flake.lock

nix registry list

sudo nix-channel --remove nixos
sudo nix-channel --remove home-manager
