# extraits : les commandes du livre, et les états d'avant git

Ce dépôt accompagne *NixOS : Le système déclaratif*. Il tient un dossier par
chapitre et par annexe pratique où l'on tape des commandes, nommé d'après son
numéro ou sa lettre : `04-le-laboratoire`, `19-flakes`, `F-executeur`…

## Les feuilles de commandes

Chaque dossier porte un `commandes.sh` : les commandes des blocs du chapitre,
dans l'ordre, rangées sous les titres de ses sections, avec la machine où les
taper (`# — invite atelier$`, `# — en root`…). Le livre entier en compte 981.
Les gestes courts que la prose glisse en passant (un `git commit`, un
`nixos-rebuild switch`) n'y figurent pas : ils restent dans le livre.

Une feuille se **copie ligne à ligne, en suivant le livre**. Ce n'est **pas** un
script à exécuter : entre deux commandes, le livre vous fait lire une sortie,
éditer un fichier, décider de la suite. Les lignes `# ⚠ ATTENTION (livre)`
reprennent le titre des encadrés qui précèdent une commande capable d'effacer
un disque ou des données : relisez l'encadré d'abord.

Les valeurs que le livre élide faute de place (chemins de store, condensés)
sont ici en toutes lettres : ce sont celles de notre machine. Si les vôtres
diffèrent, suivez le chapitre, il vous apprend à relever les vôtres. Les
annexes F et G vous demandent en plus de relever vos disques et vos adresses
avant de copier quoi que ce soit.

Les chapitres 1 à 3, le glossaire, l'aide-mémoire et les ressources ne font
taper aucune commande : pas de dossier pour eux.

## Les états d'avant git

Votre `/etc/nixos` n'entre sous git qu'au chapitre « Structurer sa
configuration ». Avant, ses états vivent ici, en dossiers :

- `04-le-laboratoire/00-genere` : le fichier que `nixos-generate-config`
  produit dans le laboratoire, qui démarre en BIOS ;
  `04-le-laboratoire/01-fin-de-chapitre` : le même, après vos premières
  retouches ;
- `06-closures/01-fin-de-chapitre` et `09-modules/01-fin-de-chapitre` (avec
  `labo.nix`) : le laboratoire au fil de la Partie II ;
- `11-installation/00-acte-de-naissance` : la station telle qu'« Installation »
  l'imprime en entier ; `11-installation/01-fin-de-chapitre` : à la fin du
  chapitre.

« Casser et réparer » n'a pas d'état propre : chaque panne y est réparée, et
la station finit le chapitre comme elle l'a commencé. La suite, de
« Structurer sa configuration » à la fin du livre, est dans le dépôt
[compagnon](https://github.com/nixos-le-systeme-declaratif/compagnon), commit
par commit.

Aucun `hardware-configuration.nix` ici : c'est le constat de *votre* machine,
et le livre vous le fait générer.

## Une coquille ?

Ouvrez une *issue* sur ce dépôt : votre signalement profitera aussi aux
lecteurs suivants.

## Licence

[CC0 1.0](LICENSE) : copiez, adaptez, sans condition.

---

**Ce projet est indépendant.** Il n'est ni affilié à, ni approuvé par la NixOS
Foundation ou le projet communautaire NixOS ; « NixOS » y est employé
uniquement pour désigner le système d'exploitation dont le livre traite. Site
officiel du projet communautaire : [nixos.org](https://nixos.org).

*This is an independent companion repository for a French-language book about
NixOS. It is not affiliated with or endorsed by the NixOS Foundation.*
