# D · Résolution des problèmes courants — les commandes de l'annexe
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez l'annexe, il vous apprend à relever les vôtres.

## « Le disque est plein »

nixos-rebuild list-generations
sudo nix-collect-garbage --delete-older-than 30d

nix-store --gc --print-roots | grep -v -e censored -e ^/proc


## « Une génération ne démarre pas »

# — en root
/nix/var/nix/profiles/system-47-link/bin/switch-to-configuration boot


## « Avahi ne redémarre plus »

journalctl -u avahi-daemon -b | grep -E "died|File exists|Failed"
