# F · L'exécuteur de la forge — les commandes de l'annexe
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez l'annexe, il vous apprend à relever les vôtres.
# Les disques, adresses et noms de réseau sont ceux de notre machine :
# relevez les vôtres comme l'annexe l'enseigne (lsblk, le bail DHCP)
# avant de copier.
# Les lignes « ⚠ ATTENTION » reprennent les encadrés du livre : la commande
# qui suit peut effacer un disque ou des données. Relisez l'encadré d'abord.

## Une machine de plus, pas un privilège de plus

# — invite hôte$
cat /sys/module/kvm_amd/parameters/nested

# — invite atelier$
git add machines/jury machines/atelier/configuration.nix flake.nix
sudo nixos-rebuild test --flake /etc/nixos
git commit -m "jury entre au dépôt — une machine pour l'exécuteur"
sudo nixos-rebuild switch --flake /etc/nixos

mkdir -p /tmp/graine-jury/etc/ssh
ssh-keygen -t ed25519 -N "" -C "root@jury" \
    -f /tmp/graine-jury/etc/ssh/ssh_host_ed25519_key
nix shell nixpkgs#ssh-to-age
ssh-to-age < /tmp/graine-jury/etc/ssh/ssh_host_ed25519_key.pub

nix shell nixpkgs#sops
sops secrets/jury.yaml

git add .sops.yaml secrets/jury.yaml
git commit -m "le tour de table accueille jury — avant sa naissance"

# ⚠ ATTENTION (livre) : Une seule adresse recevra disko
nix run github:nix-community/nixos-anywhere -- \
    --flake /etc/nixos#jury \
    --extra-files /tmp/graine-jury \
    root@192.168.122.98

ssh-keygen -lf /tmp/graine-jury/etc/ssh/ssh_host_ed25519_key.pub
ssh camille@jury

rm -r /tmp/graine-jury

# — invite hôte$
virsh net-dhcp-leases default | grep jury

# — invite camille@jury$
ls -l /dev/kvm


## La forge ouvre son guichet

# — invite atelier$
git add modules/forge.nix
git commit -m "la forge résout ses actions chez elle — deux miroirs et une adresse"
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

sops secrets/jury.yaml

git add secrets/jury.yaml
git commit -m "les jetons des exécuteurs entrent au coffre de jury"


## L'enrôlement de jury

# — invite atelier$
git add modules/executeur.nix machines/jury/configuration.nix
git commit -m "jury : l'exécuteur s'enrôle — l'import est la décision"
nixos-rebuild switch --flake /etc/nixos#jury \
    --target-host camille@jury --sudo --ask-sudo-password

# — invite camille@jury$
systemctl list-units 'forgejo-runner*'

journalctl -u forgejo-runner-jury -n 15


## Le premier verdict

# — invite atelier$
git push

# — invite camille@jury$
pgrep -a qemu | cut -c1-140


## Les deux salles d'audience

# — invite atelier$
nix eval nixpkgs#zola.version

cd ~/carnet
git add .forgejo/workflows/liens.yaml
git commit -m "le carnet vérifie ses liens à chaque poussée"
git push

# — invite camille@jury$
sudo podman images
