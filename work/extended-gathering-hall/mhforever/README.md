# MHForever modifié : Extended Gathering Hall

Ce dossier contient les modifications de [MHForever](https://github.com/Mango77x/MHForever) issues de cette recherche,
sous forme de série de patches Git à appliquer sur la version **v0.16.0**. Elles sont mises à jour au fur et à mesure
des progrès. La même série est publiée sous forme de branche : `Skadi92/MHForever`, branche `hub-research`.

MHForever est sous licence GPL-3.0 ; ces patches en sont une modification et restent sous la même licence.
Ils ne contiennent que du code source, des adresses et des noms : aucun contenu du jeu (ISO, exécutable, code
recompilé, textures). Chacun doit utiliser sa propre copie du jeu.

Seule la version européenne **ULES01213 v1.01** est prise en charge pour l'instant.

## Branche d’intégration

Le prototype combiné se trouve sur `hall-no-group-integration` dans les deux forks.
Il part de la PR de Dexter à `c694e80` et ajoute le relais du tableau en `6be8d42`.
Consulter la [note d’intégration](NO_GROUP.md) et le [kit Windows](windows/LISEZMOI.md).
La série de patches ci-dessous couvre la référence 0031.

## Départ en quête

La branche `hall-departure-research` documente la préparation et le départ, avec un correctif
validé en duo sous Linux. Voir [Départ en quête](DEPARTURE.md) et le [kit Windows 0033](windows/LISEZMOI.md).

## Tableau corrigé et préparation

Le kit 0034 suit la branche `hall-board-fixes`. Il applique les [correctifs du tableau](NO_GROUP.md)
au mode de Dexter et ajoute les traces de [préparation chez l’hôte](DEPARTURE.md).
Le [guide Windows](windows/LISEZMOI.md) contient les essais de régression.

## Kit de test à neuf fenêtres

Le [kit Windows 0035](windows/LISEZMOI.md) compile `6b07d90` depuis `hall-windows-nine`.
Le lanceur démarre neuf clients par défaut. Le kit inclut le merge de Dexter, le tableau relayé
et le correctif des accusés de départ.

## Stabilité du tableau

La version 0037 de la branche `hall-board-stability` a été validée à neuf sous Windows.
Le [lanceur Windows pour jouer](windows/play/LISEZMOI.md) utilise le client 0037 compilé
et les sauvegardes habituelles. Le [kit de diagnostic](windows/LISEZMOI.md) sert aux essais
à neuf fenêtres.

Le [portage Windows sur Mango 0.17.1](windows/play/0171.md) conserve ces correctifs
et propose le mode classique pour jouer avec le client officiel. Le
[prototype de départ](DEPARTURE.md) suit une branche distincte.
Consulter la [note sur les résultats Windows à neuf et les corrections](BOARD_STABILITY.md).

## Contenu

| Patch | Ce qu'il fait |
| --- | --- |
| 0001 | `--hall-change-equipment` : Change Equipment au petit coffre du hall, via un emplacement de modèle de préparation (4) qui n'écrase plus l'emplacement 1 d'un autre chasseur. |
| 0002 | Les autres joueurs voient le changement d'équipement : message `MHFX` (type `E`) avec les 6 pièces, puis rechargement du modèle chez eux. |
| 0003 | Launcher : réglage « Change equipment in the hall » (`hallChangeEquipment`). |
| 0004 | « Change Equipment » s'affiche en blanc dans le coffre du hall, comme au village. |
| 0005 | `--hall-felyne-meal` : assis à une table du hall, △ ouvre le menu de la cuisine Felyne (sans scène, son ni musique), avec la ligne « △ : Order Food ». Réglage launcher `hallFelyneMeal`. |
| 0006 | Jauge de tranchant dessinée sur la lame du jeu (`sharpnessGauge`), sans rapport avec le hall. |
| 0007–0011 | Recherche « hall à plus de 4 » : un clone d'un chasseur distant dans l'emplacement 4 (`MHF_HALL_CLONE_TEST=4`). La mémoire vidéo des emplacements 4 et 5, puis l'affichage, le mouvement et l'étiquette de nom du clone. C'est un banc d'essai, pas encore un 5ᵉ joueur. |
| 0012 | `--hall-hub` : un 5ᵉ chasseur dans le hall. Le jeu voit 3 autres joueurs ; un joueur de plus lui est caché et s'affiche comme « figurant » dans l'emplacement 5, avec son apparence, son nom, ses déplacements et ses animations, transmis par des messages `MHFX` (types `A` et `P`). Testé avec 5 instances. Tous les joueurs doivent avoir cette version. |
| 0013 | Correctif de `--hall-hub` : tous les joueurs montrent au jeu les mêmes joueurs (tri par MAC, groupes de 4), sinon l'échange d'arrivée du jeu échouait d'un seul côté ; un joueur seul dans son groupe envoie et reçoit quand même les messages `MHFX`. |
| 0014–0015 | `--hall-hub` à N joueurs : les figurants n'ont plus besoin d'emplacement de joueur. L'emplacement 5 sert de « quai de chargement » : chaque figurant y est chargé avec sa propre mémoire de modèle et de VRAM, puis en est sorti ; le jeu continue de le mettre à jour et de le dessiner. Jusqu'à 16 figurants, avec étiquette de nom. `--hall-hub` tourne en 64 Mo (PSP-2000). |
| 0016–0018 | Correctifs testés sous Windows et Linux : groupes classés à l'ancienneté dans le groupe ad hoc (message `S`, plus de changement de groupe quand un joueur arrive) ; un départ annoncé pour une IP partagée ne vide plus la liste ; les figurants sortis du quai sont replacés et reposés à chaque image (`player_modify`, cheveux), sinon leur modèle restait immobile. |
| 0019–0024 | Départ en quête sans plantage (les figurants sont supprimés avec les chasseurs du hall ; plus rien n'est touché une fois le hall remplacé par la quête) ; une ligne par figurant dans la liste des membres (en haut à droite) ; trace des messages du jeu (`MHF_HUB_TRACE`). **Quêtes entre groupes** : l'hôte annonce sa quête à tout le hall (`MHFX` `Q`) ; au tableau, △ demande à passer dans le groupe d'un hôte d'un autre groupe (échange avec son joueur le plus récent, même calcul chez tous) ; la quête apparaît alors au tableau et se rejoint normalement. |
| 0025 | **Plus de groupes fixes** : par défaut le jeu ne connaît aucun autre joueur, tous sont des figurants ; il ne connaît que les membres de sa quête (l'hôte et ceux qui l'ont choisie au tableau avec △ ou l'ont rejointe, 3 au plus par ancienneté). Le calcul est le même chez tous. |
| 0026 | **Quêtes portées par MHForever** : un joueur devant le tableau le signale ; chaque client lui attribue jusqu'à 3 hôtes ayant de la place, qui le voient aussi, et □ au tableau liste directement leurs quêtes (△ affiche les 3 suivantes s'il y en a plus). Rejoindre fait de l'hôte la cible du joueur jusqu'à la fin de la quête. |
| 0027 | **L'état de quête dure pendant la quête** (session Windows) : il n'est oublié qu'au retour au hall, sinon les membres ne se voyaient plus en quête. |
| 0028 | **Correctif de LeWonkie** (`hub-fix`) : les cibles d'un hôte qui annule deviennent caduques, le rôle d'hôte prime sur une ancienne cible, et quitter le hall efface l'état du tableau. |
| 0029 | Player Info étendu aux figurants avec L/R, trois autres chasseurs par page. La table temporaire sert uniquement au menu. [Kit de compilation Windows et scénario](windows/LISEZMOI.md). |
| 0030 | Guild Card → Give entre figurants. Envoi ciblé en six morceaux et traitement par le jeu. |
| 0031 | Give et Receive entre figurants. Offres ciblées, acceptation et reçu. [Protocole et tests](GIVE_RECEIVE.md). |

Voir aussi les [premiers essais de Guild Card](GUILD_CARD.md) avec deux copies du même personnage.

Les détails, les adresses et les tests sont dans `../HALL_BOX_FINDINGS.md`.

## Compiler

1. Récupérer MHForever v0.16.0 et appliquer la série :
   ```sh
   git clone https://github.com/Mango77x/MHForever.git
   cd MHForever
   git checkout -b hall v0.16.0
   git am /chemin/vers/work/extended-gathering-hall/mhforever/patches/*.patch
   ```
2. Suivre `BUILDING.md` de MHForever, section « Developer build of Freedom Unite » :
   - compiler les outils (`cmake --preset <preset>`, puis `cmake --build --preset <preset>`), avec `linux-clang`,
     `windows-clang` ou `windows-msvc` ;
   - générer le code depuis votre ISO et l'exécutable préparé par le launcher officiel
     (`data/MHForever/games/ULES01213/executable.elf`) :
     `python games/mhfu/tools/prepare.py --iso <votre.iso> --exe <executable.elf> --tools build/<preset>` ;
   - compiler le jeu :
     `cmake --preset <preset> -B build/game -DMHF_MHFU_GENERATED=user_data/generated/ULES01213 -DMHF_BUILD_TESTS=OFF`,
     puis `cmake --build build/game --target mhfu`.
3. Pour jouer avec le launcher : compiler aussi le launcher (patches 0003 et 0005) et remplacer `MHForever` /
   `MHForever.exe` et `app/mhfu` / `app/mhfu.exe` dans une copie de la release 0.16.0, puis activer les réglages.
   Le programme compilé contient le code de **votre** copie du jeu : il ne doit pas être partagé.

## Utiliser

- Avec `--hall-hub`, Start → Player Info permet de parcourir les chasseurs avec L/R. Test local à six instances, cinq figurants affichés sur deux pages (3 + 2). La fiche reprend les données à l’arrivée. Les échanges entre figurants sont décrits dans [Give et Receive](GIVE_RECEIVE.md) et [Guild Card](GUILD_CARD.md).

- Options du jeu : `--hall-change-equipment`, `--hall-felyne-meal` (ou les réglages du launcher du même nom).
- Tous les joueurs d'un même hall doivent avoir cette version avec l'option activée : un client officiel ignore le
  message de changement d'équipement (rien ne plante, il ne voit simplement pas le changement).
- Banc d'essai du clone (développeurs) : `MHF_HALL_CLONE_TEST=4` avec `--hall-change-equipment` ; `MHF_HALL_CLONE_SOURCE`
  choisit le chasseur copié (1 à 3), `MHF_HUB_DUMP=1` vide les objets des chasseurs dans `hub-dump-*.bin`. Le journal est
  `hub-test.log`, à côté du programme.
