# 16 · Le bureau — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Le laboratoire reprend du service

virsh snapshot-create-as labo-nixos avant-bureaux

sudo nixos-rebuild test

gnome-session-quit --logout

ls ~/.config

virsh snapshot-revert labo-nixos avant-bureaux

ls ~/.config


## Le bureau en cinq lignes

sudo nixos-rebuild test

git add -A && git commit -m "bureau : GNOME sur la station"
sudo nixos-rebuild switch
sudo reboot

git add -A && git commit -m "bureau : presse-papier de l'hyperviseur"
sudo nixos-rebuild switch


## Le son : une ligne, trente ans d'histoire

nix-shell -p pulseaudio --run "pactl info"

nixos-option services.pipewire.enable


## L'imprimante qui se présente elle-même

git add -A && git commit -m "bureau : impression et découverte réseau"
sudo nixos-rebuild switch
