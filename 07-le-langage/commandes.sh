# 07 · Le langage Nix : kit de survie — les commandes du chapitre
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez le chapitre, il vous apprend à relever les vôtres.

## La paillasse du linguiste : nix repl

nix repl
# — invite nix-repl>
1 + 1                  # deux entiers
"NixOS " + "26.05"     # deux chaînes
"NixOS " + 26.05       # chaîne + flottant : refus
443 == 80              # cette comparaison produit un booléen
[ 1 2 3 ]              # une liste


## L'attrset : la brique universelle

# — invite nix-repl>
{ domaine = "exemple.org"; port = 443; }
{ serveur = { port = 443; }; }
:p { serveur = { port = 443; }; }
{ serveur = { port = 443; }; }.serveur.port


## Les fonctions : deux points, et c'est tout

# — invite nix-repl>
doubler = x: x * 2
doubler 21

aire = { largeur, hauteur ? 1 }: largeur * hauteur
aire { largeur = 6; hauteur = 7; }
aire { largeur = 6; }

ajouter = a: b: a + b
ajouter 40 2


## let, with, inherit : les trois raccourcis d'écriture

# — invite nix-repl>
let port = 8080; in "écoute sur ${toString port}"


## L'épreuve du feu : relire sa configuration

cat /etc/nixos/configuration.nix
