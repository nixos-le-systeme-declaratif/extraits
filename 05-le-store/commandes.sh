# 05 · Le store : l'anatomie — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Suivre le fil : où vit vraiment bash

which bash
readlink -f $(which bash)

ls $(dirname $(readlink -f $(which bash)))/..
ls /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin

ls /nix/store | wc -l
ls /nix/store | head -4


## Un entrepôt en lecture seule

touch /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin/bashbug
sudo touch /nix/store/0641h8qfqaxnwrsw2nzrz6i1wbzyx92l-bash-interactive-5.3p9/bin/bashbug

mount | grep /nix/store


## Là où le FHS s'efface

ldd $(readlink -f $(which bash))

readlink -f /etc/os-release
ls -l /etc/ssh/ssh_config /etc/fstab
readlink -f /etc/static/fstab /etc/static/ssh/ssh_config
