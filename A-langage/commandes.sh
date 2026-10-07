# A · Le langage Nix en profondeur — les commandes de l'annexe
# Feuille à copier ligne à ligne en suivant le livre — PAS un script à exécuter.
# Les valeurs que le livre élide par manque de place sont ici en toutes lettres —
# ce sont celles de la machine du livre : si les vôtres diffèrent (chemins de
# store, condensés), suivez l'annexe, il vous apprend à relever les vôtres.

## La paillasse : nix repl, nixpkgs sous la main

nix repl nixpkgs
# — invite nix-repl>
pkgs = legacyPackages.x86_64-linux

builtins.attrNames builtins
:doc builtins.intersectAttrs


## L'application, savourée : le currying

# — invite nix-repl>
ajouter = a: b: a + b
ajouter 40
(ajouter 40) 2

map (ajouter 40) [ 1 2 3 ]

builtins.functionArgs ({ largeur, hauteur ? 1, ... }: largeur * hauteur)


## La paresse : rien n'est calculé avant d'être regardé

# — invite nix-repl>
let alarme = throw "sirène"; in "tout va bien"
{ a = throw "sirène"; b = 2; }.b

{ profond = { cache = throw "sirène"; }; }
:p { profond = { cache = throw "sirène"; }; }

naturels = let f = n: { valeur = n; suivant = f (n + 1); }; in f
(naturels 0).suivant.suivant.valeur


## La récursion : rec, if, et pourquoi préférer let

# — invite nix-repl>
rec { version = "1.2.0"; nom = "tomate-${version}"; }

let fact = n: if n < 2 then 1 else n * fact (n - 1); in fact 5

v = rec { version = "1.2.0"; nom = "tomate-${version}"; }
(v // { version = "2.0.0"; }).nom


## Le point fixe : la même idée, rencontrée deux fois

# — invite nix-repl>
fix = f: let x = f x; in x

fix (moi: { a = 1; b = moi.a + 1; })

recette = moi: { a = 1; b = moi.a + 1; }
fix (moi: recette moi // { a = 10; })

couche = final: prev: { a = 10; }
fix (moi: recette moi // couche moi (recette moi))


## callPackage, décortiqué

# — invite nix-repl>
appeler = f: extras: f (builtins.intersectAttrs (builtins.functionArgs f) pkgs // extras)

recette = { curl, jq, titre ? "rapport" }: "${titre} : ${curl.pname} + ${jq.pname}"
appeler recette { }
appeler recette { titre = "sonde"; }


## Les portées : qui voit quoi

# — invite nix-repl>
let git = "le mien"; in with pkgs; git

with { x = "extérieur"; }; with { x = "intérieur"; }; x


## Les pièges de l'auteur

# — invite nix-repl>
:p { a.x = 1; } // { a.y = 2; }

6/3
6 / 3

"${./page.html}"

''echo ''${HOME}''

{ a = null; } ? a
{ a = 1; }.b.c or "rien"
