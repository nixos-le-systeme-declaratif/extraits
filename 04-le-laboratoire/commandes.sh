# 04 · Le laboratoire — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Ce qu'il faut, et ce qu'il ne faut pas

virsh uri
virsh list --all


## Télécharger l'image d'installation

sha256sum latest-nixos-minimal-x86_64-linux.iso


## Créer la machine virtuelle avec QEMU/KVM et libvirt

virt-install \
    --name labo-nixos \
    --memory 4096 --vcpus 2 \
    --disk size=20,format=qcow2,bus=virtio \
    --cdrom latest-nixos-minimal-x86_64-linux.iso \
    --osinfo generic


## Installer le laboratoire, pas à pas

sudo -i

# — en root
loadkeys fr


## Deux vérifications avant de toucher au disque

# — en root
[ -d /sys/firmware/efi ] && echo UEFI || echo BIOS

lsblk


## Préparer le disque

# — en root
parted /dev/vda -- mklabel msdos
parted /dev/vda -- mkpart primary 1MB -2GB
parted /dev/vda -- mkpart primary linux-swap -2GB 100%

mkfs.ext4 -L nixos /dev/vda1
mkswap -L swap /dev/vda2
swapon /dev/vda2
mount /dev/disk/by-label/nixos /mnt


## Générer la configuration initiale

# — en root
nixos-generate-config --root /mnt


## Décrire le laboratoire

# — en root
nano /mnt/etc/nixos/configuration.nix


## Installer

# — en root
nixos-install

poweroff


## Premier contact avec la paillasse

nixos-version
readlink -f $(which bash)
ls /usr/bin

ip a | grep "inet 192"

ssh labo@192.168.122.206
