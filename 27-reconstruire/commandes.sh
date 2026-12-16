# 27 · Reconstruire de zéro — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## La ligne de partage

# — invite camille@vitrine$
sudo ls /var/lib/forgejo

# — invite hôte$
virt-viewer atelier & disown

# — invite atelier$
lsblk

# ⚠ ATTENTION (livre) : La clé visée perd tout
udisksctl unmount -b /dev/sda1
nix shell nixpkgs#parted
sudo parted /dev/sda -- mklabel gpt
sudo parted /dev/sda -- mkpart racines 1MB 100%

sudo cryptsetup luksFormat /dev/disk/by-partlabel/racines
sudo cryptsetup open /dev/disk/by-partlabel/racines racines
sudo mkfs.ext4 -L racines -E root_owner=$(id -u):$(id -g) /dev/mapper/racines
sudo cryptsetup close racines

cp ~/.config/sops/age/keys.txt /run/media/camille/racines/
udisksctl unmount -b /dev/disk/by-label/racines
udisksctl lock -b /dev/disk/by-partlabel/racines


## Ressusciter granit

# — invite hôte$
virsh snapshot-revert granit livraison

# — invite atelier$
mkdir -p /tmp/graine-granit/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@granit" \
    -f /tmp/graine-granit/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-granit/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/granit.yaml

git add .sops.yaml secrets/granit.yaml machines/atelier
git commit -m "granit relevée — clé neuve au tour de table, dossier intact"
sudo nixos-rebuild switch --flake /etc/nixos

nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#granit \
    --extra-files /tmp/graine-granit \
    root@192.168.122.62

ssh camille@granit nixos-rebuild list-generations


## La sauvegarde se décrit

# — invite atelier$
ssh-keygen -t ed25519 -N "" -C "sauvegarde@vitrine" \
    -f /tmp/cle-sauvegarde

sops secrets/vitrine.yaml

ssh-keyscan -t ed25519 granit

nixos-rebuild switch --flake /etc/nixos#granit \
    --target-host camille@granit --sudo --ask-sudo-password
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

ssh -t camille@vitrine sudo systemctl start \
    postgresqlBackup-camille postgresqlBackup-forgejo
ssh -t camille@vitrine sudo systemctl start restic-backups-quotidienne
ssh -t camille@vitrine sudo restic-quotidienne snapshots


## L'exercice : la mort de la vitrine

# — invite atelier$
git rm machines/vitrine/hardware-configuration.nix
git add machines/vitrine flake.nix
git commit -m "la succession de la vitrine — le disque décrit, le constat remercié"

mkdir -p /tmp/graine-vitrine/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@vitrine" \
    -f /tmp/graine-vitrine/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-vitrine/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/vitrine.yaml
git add .sops.yaml secrets/vitrine.yaml
git commit -m "l'identité de la prochaine vitrine — l'ancienne clé sort du tour de table"

git push
ssh -t camille@vitrine sudo systemctl start \
    postgresqlBackup-camille postgresqlBackup-forgejo
ssh -t camille@vitrine sudo systemctl start restic-backups-quotidienne
ssh -t camille@vitrine sudo restic-quotidienne snapshots


## La renaissance

# — invite hôte$
virsh net-update default add ip-dhcp-host \
    "<host mac='52:54:00:…' name='vitrine' ip='192.168.122.97'/>" \
    --live --config

# si la morte tient encore son bail (errata, E15) :
virsh net-dhcp-leases default
sudo dhcp_release virbr0 192.168.122.97 52:54:00:…

# — invite atelier$
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#vitrine \
    --extra-files /tmp/graine-vitrine \
    root@192.168.122.97

ssh camille@vitrine

ssh-keygen -R vitrine
ssh-keygen -R forge
ssh camille@vitrine

curl http://vitrine

ssh camille@vitrine "psql -c '\dt'"

# — invite camille@vitrine$
sudo systemctl stop forgejo
sudo restic-quotidienne restore latest --target /
sudo -u postgres dropdb forgejo
sudo -u postgres createdb -O forgejo forgejo
sudo zcat /var/backup/postgresql/forgejo.sql.gz | sudo -u postgres psql forgejo
sudo zcat /var/backup/postgresql/camille.sql.gz | sudo -u postgres psql camille

sudo systemctl start forgejo
journalctl -u forgejo

sudo ls -ln /var/lib/forgejo
id forgejo

sudo chown -R forgejo:forgejo /var/lib/forgejo
sudo systemctl reset-failed forgejo
sudo systemctl start forgejo


## L'état de l'humain

# — invite atelier$
sops secrets/atelier.yaml

cp -r ~/.config/minica /run/media/camille/racines/
diff -r ~/.config/minica /run/media/camille/racines/minica
rm -r ~/.config/minica
udisksctl unmount -b /dev/disk/by-label/racines
udisksctl lock -b /dev/disk/by-partlabel/racines

nixos-rebuild switch --flake /etc/nixos#granit \
    --target-host camille@granit --sudo --ask-sudo-password
sudo nixos-rebuild switch --flake /etc/nixos
sudo systemctl start restic-backups-quotidienne
sudo restic-quotidienne snapshots
