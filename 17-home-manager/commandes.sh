# 17 · Home Manager — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
ls -A ~


## L'accrochage

sudo nix-channel --add \
    https://github.com/nix-community/home-manager/archive/release-26.05.tar.gz \
    home-manager
sudo nix-channel --update
sudo nix-channel --list

sudo nixos-rebuild switch
nixos-version

git add -A && git commit -m "espace personnel : l'attelage Home Manager"
sudo nixos-rebuild switch


## L'outillage déménage

ls /etc/profiles/per-user/camille/bin

git add -A && git commit -m "espace personnel : l'outillage déménage dans home.nix"
sudo nixos-rebuild switch


## Le premier dotfile : votre identité git

ls -l ~/.gitconfig
ls -l ~/.config/git/config

git config --show-origin --get user.name
git config --show-origin --get alias.st

git config --show-origin --get user.name

git config --global core.editor vim

git add -A && git commit -m "espace personnel : identité git déclarée"
sudo nixos-rebuild switch


## Le shell, des deux côtés

cat ~/.zshrc

ls -l ~/.zshrc

git add -A && git commit -m "espace personnel : zsh habillé"
sudo nixos-rebuild switch


## Les réglages du bureau, enfin

dconf watch /

git add -A && git commit -m "espace personnel : les réglages du bureau entrent au dépôt"
sudo nixos-rebuild switch
