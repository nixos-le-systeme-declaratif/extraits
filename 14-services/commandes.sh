# 14 · Les services — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Lire un module avant de l'activer

nixos-option services.openssh

nixos-option services.openssh.openFirewall

nixos-option networking.firewall.allowedTCPPorts


## Durcir l'accès

ssh-keygen -t ed25519

git add -A && git commit -m "accès distant : clé seule, root exclu"
sudo nixos-rebuild switch


## Le premier service visible : nginx

sudo mkdir -p /srv/www
echo '<h1>atelier — page locale</h1>' | sudo tee /srv/www/index.html
sudo nixos-rebuild test
curl http://localhost

git add -A && git commit -m "web : nginx sert /srv/www sur localhost"
sudo nixos-rebuild switch

nixos-option networking.firewall.allowedTCPPorts

git add -A && git commit -m "web : port 80 ouvert sur le réseau local"
sudo nixos-rebuild switch

nixos-option networking.firewall.allowedTCPPorts


## L'anatomie : du module à l'unité

systemctl cat nginx.service

readlink -f /etc/systemd/system/nginx.service


## L'état entre en scène : postgresql

sudo -u postgres psql -c 'SELECT version();'
psql -c '\conninfo'

git add -A && git commit -m "base de données : PostgreSQL, base camille"
sudo nixos-rebuild switch

sudo ls /var/lib/postgresql


## La station, en fin de journée

git log --oneline
