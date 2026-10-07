# 11 · Installation — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## La station : réelle ou virtuelle ?

virt-install \
    --name atelier \
    --memory 8192 --vcpus 4 \
    --disk size=60,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --boot uefi \
    --osinfo generic


## Préparer le disque, les yeux ouverts

# ⚠ ATTENTION (livre) : Tout ce qui suit efface le disque visé
# — en root
parted /dev/vda -- mklabel gpt
parted /dev/vda -- mkpart ESP fat32 1MB 1GB
parted /dev/vda -- set 1 esp on
parted /dev/vda -- mkpart cryptroot 1GB -8GB
parted /dev/vda -- mkpart swap linux-swap -8GB 100%

cryptsetup luksFormat /dev/disk/by-partlabel/cryptroot
cryptsetup open /dev/disk/by-partlabel/cryptroot root

mkfs.fat -F 32 -n BOOT /dev/disk/by-partlabel/ESP
mkfs.ext4 -L nixos /dev/mapper/root
mount /dev/disk/by-label/nixos /mnt
mkdir -p /mnt/boot
mount -o umask=077 /dev/disk/by-label/BOOT /mnt/boot


## Relire ce que la machine écrit

# — en root
nixos-generate-config --root /mnt


## nixos-install, et le premier réveil

# — en root
nixos-install

nixos-enter --root /mnt -c 'passwd camille'
poweroff

# — invite $
nixos-version
hostname
swapon --show


## Génération 2 : le premier geste

htop

sudo nano /etc/nixos/configuration.nix

sudo nixos-rebuild switch

htop

nixos-rebuild list-generations
