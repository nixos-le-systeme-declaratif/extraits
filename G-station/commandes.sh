# G · La station sur machine réelle — les commandes de l'annexe
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez l'annexe, il vous apprend à relever les vôtres.
# Les disques, adresses et noms de réseau sont ceux de notre machine :
# relevez les vôtres comme l'annexe l'enseigne (lsblk, le bail DHCP)
# avant de copier.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## Ce qu'on emporte : rien, et tout ce qui n'est pas décrit

# — invite ancien$
rsync -a --info=progress2 /home/ /run/media/camille/externe/home-ancien/


## La clé dans le tiroir

# — invite atelier$
nix build .#nixosConfigurations.secours.config.system.build.isoImage

ls -l result/iso

# — invite hôte$
virsh net-dhcp-leases default

scp camille@192.168.122.33:/etc/nixos/result/iso/nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso .

rm nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso

lsblk

# ⚠ ATTENTION (livre) : dd écrit là où on le pointe
sudo dd if=nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso \
    of=/dev/sdi bs=4M status=progress conv=fsync


## Le vol de reconnaissance

# — invite hôte$
sha256sum nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso
# — invite atelier$
sha256sum result/iso/nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso

# — invite hôte$
sudo cmp -n "$(stat -c %s nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso)" \
    nixos-minimal-26.11.20261205.c8885d2-x86_64-linux.iso /dev/sdi && echo "clé conforme"

# — invite [root@secours:~]#
lsblk

ls /dev/tpm*
ip -4 a


## Le réseau, au portable

# — invite [root@secours:~]#
nmcli radio wifi on
nmcli device wifi list

nmcli --ask device wifi connect "VotreReseau"
ip -4 a


## La graine, en succession

# — invite atelier$
mkdir -p /tmp/graine-atelier/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@atelier" \
    -f /tmp/graine-atelier/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-atelier/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops updatekeys secrets/atelier.yaml

nano /tmp/cle-luks


## Une commande

# ⚠ ATTENTION (livre) : La machine visée perd tout
# — invite atelier$
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#atelier \
    --generate-hardware-config nixos-generate-config \
        ./machines/atelier/hardware-configuration.nix \
    --extra-files /tmp/graine-atelier \
    --disk-encryption-keys /tmp/cle-luks /tmp/cle-luks \
    root@192.168.8.10


## Le premier redémarrage

# — invite atelier$
lsblk

sudo ls /run/secrets

systemctl --failed


## Le constat rapatrié

# — invite (simu)atelier$
git status --short

git diff machines/atelier/hardware-configuration.nix

git add machines/atelier machines/vitrine flake.nix
git commit -m "atelier : la station change de corps — clé neuve, disque décrit, constat réel"
git push

nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

rm -r /tmp/graine-atelier /tmp/cle-luks

ssh camille@192.168.8.10 hostname


## La puce : le coffre LUKS s'ouvre pour sa machine

# — invite atelier$
sudo cryptsetup luksDump /dev/sda3 | grep -A3 Tokens

sudo systemd-cryptenroll --tpm2-device=auto /dev/sda3

sudo cryptsetup luksDump /dev/sda3 | grep -A3 Tokens

sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto \
    --tpm2-with-pin=yes /dev/sda3

sudo systemd-cryptenroll --wipe-slot=tpm2 /dev/sda3


## La machine sans écran

# — invite atelier$
sudo mkdir -p /etc/secrets/initrd
sudo ssh-keygen -t ed25519 -N "" \
    -f /etc/secrets/initrd/ssh_host_ed25519_key

ls -l /sys/class/net/*/device/driver

# — invite (simu)atelier$
nixos-rebuild switch --flake /etc/nixos#atelier \
    --target-host camille@192.168.8.10 --sudo --ask-sudo-password
# — invite atelier$
sudo reboot

# — invite hôte$
ssh -p 2222 root@192.168.8.10
# — invite -bash-5.3#
systemd-tty-ask-password-agent


## Vos clés

# — invite atelier$
nix shell nixpkgs#sbctl
sudo sbctl create-keys
tree /var/lib/sbctl


## La preuve, le commit, le switch

# — invite (simu)atelier$
nixos-rebuild build --flake /etc/nixos#atelier

git add flake.nix flake.lock machines/atelier/configuration.nix
git commit -m "atelier : la chaîne signée — lanzaboote au flake, le firmware vérifie nos clés"
git push

nixos-rebuild switch --flake /etc/nixos#atelier \
    --target-host camille@192.168.8.10 --sudo --ask-sudo-password

# — invite atelier$
sudo sbctl verify


## L'enrôlement

# — invite atelier$
bootctl status

sudo sbctl enroll-keys --microsoft

sudo reboot
bootctl status


## La passation

# — invite (simu)atelier$
ssh -t camille@192.168.8.10 "sudo chown -R camille /etc/nixos"
rsync -a /etc/nixos/ camille@192.168.8.10:/etc/nixos/

nix flake archive --to ssh-ng://camille@192.168.8.10 /etc/nixos

rsync -a ~/.ssh/ camille@192.168.8.10:.ssh/

# — invite atelier$
mkdir -p ~/.config/sops/age
cp /run/media/camille/racines/keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
udisksctl unmount -b /dev/disk/by-label/racines
udisksctl lock -b /dev/disk/by-partlabel/racines

# — invite (simu)atelier$
ssh -t camille@vitrine sudo systemctl start restic-backups-quotidienne
ssh -t camille@vitrine sudo poweroff


## Le sol se déclare

# — invite atelier$
sudo nixos-rebuild switch --flake /etc/nixos#atelier

virsh uri
virsh list --all
ls -l /dev/kvm


## La vitrine emménage, et sa forge avec elle

# — invite atelier$
nix build .#nixosConfigurations.secours.config.system.build.isoImage

sudo virsh net-edit default

virsh net-dhcp-leases default

mkdir -p /tmp/graine-vitrine/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@vitrine" \
    -f /tmp/graine-vitrine/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age nixpkgs#sops
ssh-to-age < /tmp/graine-vitrine/etc/ssh/ssh_host_ed25519_key.pub
vi /etc/nixos/.sops.yaml

sops updatekeys secrets/vitrine.yaml
git add .sops.yaml secrets/vitrine.yaml
git commit -m "la vitrine change de toit — clé neuve au tour de table"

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

sudo chown -R forgejo:forgejo /var/lib/forgejo

sudo -u postgres dropdb forgejo
sudo -u postgres createdb -O forgejo forgejo
sudo zcat /var/backup/postgresql/forgejo.sql.gz | sudo -u postgres psql forgejo
sudo zcat /var/backup/postgresql/camille.sql.gz | sudo -u postgres psql camille

sudo systemctl start forgejo
systemctl status forgejo


## Le parc au complet, sous son propre toit

# — invite atelier$
git add machines/vitrine/configuration.nix
git commit -m "le parc emménage — la vitrine renaît sous son toit, l'hôte .1 a un nom"

git push


## Le tour d'essai

# — invite atelier$
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

git clone forgejo@forge:camille/carnet.git ~/carnet
