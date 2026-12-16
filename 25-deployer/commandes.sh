# 25 · Déployer à distance — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## La confiance se déclare

# — invite atelier$
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

(umask 077; nix key generate-secret --key-name atelier-1 > /tmp/atelier-1.secret)
nix key convert-secret-to-public < /tmp/atelier-1.secret

nix shell nixpkgs#sops
sops secrets/atelier.yaml

sops -d --extract '["nix"]["cle-signature"]' secrets/atelier.yaml \
    | nix key convert-secret-to-public

rm /tmp/atelier-1.secret

# — invite camille@vitrine$
nix config show trusted-public-keys


## Le geste

# — invite atelier$
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --target-host camille@vitrine --sudo --ask-sudo-password

ssh camille@vitrine nixos-rebuild list-generations
ssh camille@vitrine systemctl list-timers nix-gc.timer


## Le dépôt quitte la vitrine

# — invite atelier$
ssh -t camille@vitrine sudo rm -r /etc/nixos /etc/nixos.premier-jour


## Le sens inverse : `--build-host`

# — invite atelier$
nixos-rebuild switch --flake /etc/nixos#vitrine \
    --build-host camille@vitrine --target-host camille@vitrine \
    --sudo --ask-sudo-password
