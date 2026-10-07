# 23 · Naissance du serveur : plusieurs machines, un seul dépôt — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## Faire de la place : un dossier par machine

cd /etc/nixos
mkdir -p machines/atelier machines/vitrine
git mv configuration.nix hardware-configuration.nix machines/atelier/

sudo nixos-rebuild test --flake /etc/nixos
readlink /run/current-system
nix store diff-closures /nix/var/nix/profiles/system /run/current-system
# sortie vide


## Les interrupteurs promis

sudo nixos-rebuild test --flake /etc/nixos
nixos-option --flake /etc/nixos#atelier networking.firewall.allowedTCPPorts
curl http://localhost


## Le corps : la machine minimale

# — invite hôte$
virt-install \
    --name vitrine \
    --memory 4096 --vcpus 4 \
    --disk size=40,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --boot uefi \
    --osinfo generic

# ⚠ ATTENTION (livre) : Tout ce qui suit efface le disque visé
# — en root
parted /dev/vda -- mklabel gpt
parted /dev/vda -- mkpart ESP fat32 1MB 1GB
parted /dev/vda -- set 1 esp on
parted /dev/vda -- mkpart root ext4 1GB -4GB
parted /dev/vda -- mkpart swap linux-swap -4GB 100%

mkfs.fat -F 32 -n BOOT /dev/disk/by-partlabel/ESP
mkfs.ext4 -L nixos /dev/disk/by-partlabel/root
mount /dev/disk/by-label/nixos /mnt
mkdir -p /mnt/boot
mount -o umask=077 /dev/disk/by-label/BOOT /mnt/boot
nixos-generate-config --root /mnt

nixos-install
nixos-enter --root /mnt -c 'passwd camille'
poweroff

# — invite vitrine$
ip -4 addr show ens3


## Le tour de table s'élargit

# — invite atelier$
nix shell nixpkgs#ssh-to-age
ssh-keyscan -t ed25519 vitrine 2>/dev/null | ssh-to-age

nix shell nixpkgs#sops
sops secrets/vitrine.yaml


## L'adoption

# — invite atelier$
scp camille@vitrine:/etc/nixos/hardware-configuration.nix machines/vitrine/
git add machines/vitrine/ && git commit -m "vitrine : le constat du matériel"

# — invite vitrine$
ssh-keygen -t ed25519
cat ~/.ssh/id_ed25519.pub

nix-shell -p git --run "git clone camille@192.168.122.33:/etc/nixos nixos"
sudo mv /etc/nixos /etc/nixos.premier-jour
sudo mv nixos /etc/nixos

sudo nixos-rebuild switch --flake /etc/nixos#vitrine \
    --option experimental-features "nix-command flakes"


## La vitrine au travail

# — invite atelier$
ssh camille@vitrine

curl http://vitrine

# — invite camille@vitrine$
sudo mkdir -p /srv/www
echo '<h1>vitrine — premier service du parc</h1>' | sudo tee /srv/www/index.html

# — invite atelier$
curl http://vitrine

psql -h vitrine -U camille
# — invite camille=>
\conninfo
