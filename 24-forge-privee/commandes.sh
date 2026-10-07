# 24 · La forge privée — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## L'autorité de la maison

# — invite atelier$
cd /etc/nixos
nix shell nixpkgs#minica --command minica -domains forge

mkdir certificats
cp minica.pem     certificats/autorite.pem   # l'autorité — la confiance du parc
cp forge/cert.pem certificats/forge.pem      # le certificat — servi par nginx
mkdir -p ~/.config/minica
mv minica.pem minica-key.pem ~/.config/minica/

cat forge/key.pem                        # le contenu à copier
nix shell nixpkgs#sops nixpkgs#openssl   # les coffres et les certificats, une session
sops secrets/vitrine.yaml

ls certificats/
openssl x509 -in certificats/forge.pem -noout -subject -dates
openssl verify -CAfile certificats/autorite.pem certificats/forge.pem
sops -d --extract '["forge"]["cle-tls"]' secrets/vitrine.yaml \
    | openssl pkey -check -noout

rm -rf forge/


## Une forge déclarée

# — invite vitrine$
sudo nixos-rebuild test --flake /etc/nixos

journalctl -u nginx -n 10

# — invite atelier$
curl -I http://vitrine

curl https://forge

curl -I https://forge


## La forge habitée

# — invite vitrine$
sudo -u forgejo env FORGEJO_WORK_DIR=/var/lib/forgejo \
    forgejo admin user create --admin --username camille \
    --email camille@forge --random-password

# — invite atelier$
git remote add origin forgejo@forge:camille/nixos.git
git push -u origin main

# — invite vitrine$
git remote set-url origin forgejo@forge:camille/nixos.git
git pull


## Les accès des machines

# — invite atelier$
sudo nix flake metadata --refresh git+https://forge/camille/nixos

cd /etc/nixos
git clone forgejo@forge:camille/carnet.git ~/carnet
cp -r site/* ~/carnet/
cd ~/carnet && git add -A && git commit -m "le carnet emménage : un dépôt à lui" && git push

cd /etc/nixos
git rm -r site/

sudo nix build /etc/nixos#mon-blog        # réussit
# — invite vitrine$
sudo nix build /etc/nixos#mon-blog

# — invite atelier$
nix flake lock
git diff flake.lock


## La vitrine sert le carnet

# — invite atelier$
curl http://vitrine
