# extraits, version 26.11 : les commandes du livre, pour une machine née en 26.11

Ce dépôt accompagne *NixOS : Le système déclaratif*. Le livre a été écrit et
vérifié sur NixOS 26.05, et la branche `main` en tient les feuilles. Vous êtes
sur la branche **`nixos-26.11`** : les mêmes feuilles et les mêmes états, pour
une machine **née en 26.11**, avec ce que la [« Mise à jour 26.11 »](https://github.com/nixos-le-systeme-declaratif/livre/blob/main/mise-a-jour-26.11.md) change.
`git diff main nixos-26.11` les montre, ligne par ligne :

- les états d'avant git portent `system.stateVersion = "26.11"`, la valeur
  qu'écrit l'installateur de la 26.11 ;
- « Home Manager » : le canal `release-26.11` ;
- « Les flakes : migration » : l'exemple d'`api.github.com` sur le commit de
  la 26.11 que la version 26.11 épingle, `c8885d2a398f` (prenez celui de
  *votre* canal) ;
- « Déployer à distance » : la clé de signature naît en `umask 077`, lisible
  par vous seul ;
- « Provisionner de zéro » et « Reconstruire de zéro » : la réservation par
  `virsh net-update`, qui ne coupe pas les VM allumées (voir les [errata](https://github.com/nixos-le-systeme-declaratif/livre/blob/main/errata.md)), et,
  si la morte tient encore son bail, le geste qui le rend ;
- « Images et conteneurs » : le re-tamponnage, si le déploiement de l'agent
  est refusé ;
- l'annexe F : l'exécuteur sur `services.forgejo-runner` ;
- l'annexe G : le nom de l'ISO que construit la version 26.11.

**Votre machine est née en 26.05 ?** Suivez la branche `main`, puis, avant
toute machine réelle, le guide [« Monter votre dépôt en 26.11 »](https://github.com/nixos-le-systeme-declaratif/livre/blob/main/monter-en-26.11.md).

Le dépôt tient un dossier par chapitre et par annexe pratique où l'on tape des
commandes, nommé d'après son numéro ou sa lettre : `04-le-laboratoire`,
`19-flakes`, `F-executeur`…

## Les feuilles de commandes

Chaque dossier porte un `commandes.sh` : les commandes des blocs du chapitre,
dans l'ordre, rangées sous les titres de ses sections, avec la machine où les
taper (`# — invite atelier$`, `# — en root`…). Les gestes courts que la prose
glisse en passant (un `git commit`, un `nixos-rebuild switch`) n'y figurent
pas : ils restent dans le livre.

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
« Structurer sa configuration » à la fin du livre, est dans la branche
`nixos-26.11` du dépôt
[compagnon](https://github.com/nixos-le-systeme-declaratif/compagnon/tree/nixos-26.11),
commit par commit.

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
