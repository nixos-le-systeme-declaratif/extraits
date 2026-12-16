# 26 · Provisionner de zéro : disko et nixos-anywhere — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Le corps, avant la description

# — en root
lsblk

nixos-generate-config --show-hardware-config


## La recette du disque : disko

# — invite atelier$
nix flake lock


## La machine d'essai

# — invite atelier$
git add machines/essai flake.nix flake.lock
git commit -m "l'essai entre au dépôt — disque compris"


## La graine d'identité

# — invite atelier$
mkdir -p /tmp/graine-essai/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@essai" \
    -f /tmp/graine-essai/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-essai/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
sops secrets/essai.yaml

git add .sops.yaml secrets/essai.yaml
git commit -m "le tour de table accueille l'essai — avant sa naissance"


## Une seule commande

# — invite atelier$
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#essai \
    --extra-files /tmp/graine-essai \
    root@192.168.122.41

ssh camille@192.168.122.41
# — invite camille@essai$
sudo -v        # le mot de passe du coffre, déchiffré par la graine
exit
# — invite atelier$
ssh camille@192.168.122.41 nixos-rebuild list-generations


## Le serveur du bout du monde

# — invite hôte$
virsh net-update default add ip-dhcp-host \
    "<host mac='52:54:00:…' name='granit' ip='192.168.122.62'/>" \
    --live --config

virsh snapshot-create-as granit livraison

# — invite atelier$
mkdir -p /tmp/graine-granit/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@granit" \
    -f /tmp/graine-granit/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-granit/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#mkpasswd
mkpasswd -m sha-512

nix shell nixpkgs#sops
sops secrets/granit.yaml

nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#granit \
    --generate-hardware-config nixos-generate-config \
        ./machines/granit/hardware-configuration.nix \
    --extra-files /tmp/graine-granit \
    root@192.168.122.62

git status --short machines/granit/

git add machines/granit/hardware-configuration.nix
git commit -m "granit est né — le dossier complet, le constat dicté par la machine"

ssh camille@192.168.122.62 nixos-rebuild list-generations
