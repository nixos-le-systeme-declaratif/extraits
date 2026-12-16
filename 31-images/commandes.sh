# 31 · Images et conteneurs — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## L'ISO : votre clé de secours, à vos couleurs

# — invite atelier$
git add machines/secours/

nix build .#nixosConfigurations.secours.config.system.build.isoImage

nix eval .#nixosConfigurations.secours.config.boot.supportedFilesystems

ls result/iso/

scp result/iso/nixos-minimal-*.iso vous@192.168.122.1:

# — invite hôte$
virt-install --name essai-secours --memory 2048 --vcpus 2 \
    --cdrom nixos-minimal-*.iso --disk none --osinfo generic --boot uefi

virsh net-dhcp-leases default

# — invite atelier$
ssh root@192.168.122.246

git commit -am "secours : l'ISO du parc — la clé remplace le mot de passe de l'urgence"


## La VM de poche

# — invite atelier$
nixos-rebuild build-vm --flake /etc/nixos#atelier

./result/bin/run-atelier-vm

nixos-rebuild build-vm --flake /etc/nixos#atelier
./result/bin/run-atelier-vm

journalctl -b | grep -i sops

echo "*.qcow2" >> .gitignore

git commit -am "atelier : la variante VM reçoit ses réglages de brouillon"


## L'image machine : le format est un paramètre

# — invite atelier$
nixos-rebuild build-image --flake /etc/nixos#vitrine

nixos-rebuild build-image --image-variant qemu-efi --flake /etc/nixos#vitrine

time nixos-rebuild build-image --image-variant qemu-efi --flake /etc/nixos#vitrine
ls -lh result/

scp result/nixos-image-efi-qcow2-*.qcow2 \
    vous@192.168.122.1:essai-vitrine-image.qcow2

# — invite hôte$
chmod +w essai-vitrine-image.qcow2
virt-install --name essai-vitrine-image --memory 2048 --vcpus 2 --import \
    --disk path=essai-vitrine-image.qcow2 --osinfo generic --boot uefi

# — invite atelier$
ssh camille@192.168.122.247
# — invite vitrine$
systemctl --failed

journalctl -b -u nginx
ls /run/secrets

# — invite atelier$
git commit -am "vitrine : l'image a son portrait — disko s'efface pour la variante"


## Le conteneur : une closure qui voyage

# — invite atelier$
podman info

git commit -am "atelier : podman — des conteneurs sans démon ni privilège"
sudo nixos-rebuild switch --flake /etc/nixos#atelier

nix build .#tomate-image
podman load < result
podman run --rm tomate:1.2.0 25

nix build .#tomate-image && podman load < result
podman run --rm tomate:1.2.0 25

podman ps --format '{{.Names}}  {{.Status}}'
time podman stop compassionate_davinci

podman run --rm --init tomate:1.2.0 100

ls -lhL result
podman images

nix path-info -rsSh .#tomate

podman inspect tomate:1.2.0 \
    --format '{{range .RootFS.Layers}}{{println .}}{{end}}'

git commit -am "flake : la tomate s'emballe — une image OCI au catalogue"


## L'image des autres

# — invite atelier$
nix store prefetch-file https://github.com/nixos-le-systeme-declaratif/\
sentinelle/releases/download/agent-3.0/sentinelle-agent-3.0.tar

git commit -am "vitrine : l'agent de l'éditeur surveille la forge"

nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

# si ce déploiement est refusé, « lacks a signature » (Mise à jour 26.11, ch. 31) :
sudo nix store sign --recursive --key-file /run/secrets/nix/cle-signature $(nix build \
    --no-link --print-out-paths /etc/nixos#nixosConfigurations.vitrine.config.system.build.toplevel)
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

# — invite vitrine$
systemctl status podman-sentinelle

podman images
sudo podman images

journalctl -u podman-sentinelle -n 3

# — invite atelier$
git commit -am "vitrine : le pont du nom — forge, c'est l'hôte"

# — invite vitrine$
journalctl -u podman-sentinelle -n 3

# — invite atelier$
git commit -am "vitrine : les papiers de l'agent — l'autorité interne passe le pont"

# — invite vitrine$
journalctl -u podman-sentinelle -n 3


## Le conteneur système : un NixOS dans le NixOS

# — invite atelier$
time sudo nixos-rebuild test --flake /etc/nixos#atelier

machinectl list
sudo nixos-container root-login essai
# — invite [root@essai:~]#
readlink /run/current-system

systemctl status nginx | head -3
journalctl -u nginx -n 3

ip a
curl http://localhost/

# — invite atelier$
sudo nixos-rebuild test --flake /etc/nixos#atelier
machinectl list
curl http://10.233.1.2/

sudo nixos-rebuild test --flake /etc/nixos#atelier
curl http://10.233.1.2/
sudo nixos-container run essai -- systemctl status nginx | head -3

sudo nixos-container destroy essai

ls /var/lib/nixos-containers/
sudo nixos-container destroy essai

nix shell nixpkgs#nixos-container
sudo nixos-container destroy essai
echo $?
sudo du -sh /var/lib/nixos-containers/

sudo rm -rf /var/lib/nixos-containers/essai
tree /var/lib/nixos-containers/

lsattr -d /var/lib/nixos-containers/essai/var/empty
sudo chattr -i /var/lib/nixos-containers/essai/var/empty
sudo rm -rf /var/lib/nixos-containers/essai
ls /var/lib/nixos-containers/
