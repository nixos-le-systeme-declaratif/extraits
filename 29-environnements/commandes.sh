# 29 · Environnements de développement — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## Le flake sort de /etc/nixos

# — invite atelier$
git clone https://github.com/nixos-le-systeme-declaratif/tomate ~/src/tomate
cd ~/src/tomate
git switch -c point-fantome v1.2.0

git add flake.nix
nix develop
gcc --version
which gcc
make && ./tomate 25
exit
gcc --version

git add flake.nix flake.lock
git commit -m "Environnement de développement : gcc, make, gdb"

nix develop
./tomate 100

make && ./tomate 100

git commit -am "Minuteur : plus de point fantôme au passage sous 100 minutes"
exit


## La recette et l'établi : une seule vérité

# — invite atelier$
git add tomate.nix flake.nix
nix flake show

nix build
./result/bin/tomate 100

echo "result" >> .gitignore
git add .gitignore
git commit -m "Recette au dépôt : nix build pour l'objet, nix develop pour l'atelier"


## pilotage : un Python chargé

# — invite atelier$
git clone https://github.com/nixos-le-systeme-declaratif/pilotage ~/src/pilotage
cd ~/src/pilotage

git add flake.nix
nix develop
python -c "import psycopg; print(psycopg.connect().execute('SELECT current_database()').fetchone())"

uvicorn main:app

curl localhost:8000/sante

exit
git add flake.lock
git commit -m "Environnement de développement : Python 3.12, fastapi, psycopg, uvicorn"


## Le site du client : un Node d'un autre âge

# — invite atelier$
mkdir ~/src/site-client && cd ~/src/site-client
git init

git add flake.nix
nix develop
node --version
exit
git add flake.lock
git commit -m "Environnement de développement : Node 18, épinglé sur nixos-24.05"


## L'environnement qui se charge tout seul : direnv

# — invite atelier$
sudo nixos-rebuild test --flake /etc/nixos

cd ~/src/pilotage
echo "use flake" > .envrc
echo ".direnv/" >> .gitignore
git add .envrc .gitignore
git commit -m "Le mot d'ordre du veilleur : use flake"

cd ~/src/pilotage
direnv allow
python --version
cd ~
python --version

cat ~/.local/share/direnv/allow/f342d489c9c155443e188c552bbaa689775077e11bbc40ea875a928a873bb35f

cd /etc/nixos
git commit -am "espace personnel : direnv, le veilleur de répertoire"
sudo nixos-rebuild switch --flake /etc/nixos
