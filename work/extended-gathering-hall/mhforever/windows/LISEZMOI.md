# Hall étendu · 0037 · Neuf instances

Révision MHForever `d8f9a6e`, MHFU Europe ULES01213 v1.01. Ce kit compile le client sur
le PC Windows à partir de ta copie du jeu et copie les ressources de la release MHForever 0.16.0.
Il inclut le merge de Dexter, le tableau relayé par MHForever et le correctif des accusés de départ.
L’équipe native se forme encore au moment de l’inscription.

## Compiler puis lancer les neuf instances

Ouvre Developer PowerShell for VS 2022 x64 avec Git, clang-cl, CMake, Ninja et Python.
Depuis ce dossier, adapte les chemins à ton installation.

```powershell
$iso = 'E:\MHFU\disc.iso'
$elf = "$env:APPDATA\MHForever\games\ULES01213\executable.elf"
$save = 'E:\MHFU\ULES01213'
.\Build-Hall.ps1 -Iso $iso -Exe $elf -ReleaseApp 'C:\mhf\MHForever-0.16.0\app'
$game = "$env:LOCALAPPDATA\MHForever-builds\hall-d8f9a6e\app\mhfu.exe"
.\Start-Hall9.ps1 -Game $game -Iso $iso -Exe $elf -Save $save -NoGroup
```

Le lanceur démarre neuf fenêtres à l’échelle 1 et 30 images/s avec trois secondes entre les démarrages.
Les copies de sauvegardes et les journaux sont dans `%LOCALAPPDATA%\MHForever-hall9-0037\inst1`
à `inst9`. Ferme les anciennes sessions avant un nouveau lancement. Pour arrêter celle-ci,
utilise `.\Start-Hall9.ps1 -Stop`. Si tu utilises `-Root`, redonne le même chemin à l’arrêt.

Le serveur ad hoc par défaut est socom.cc. `-Server` permet d’utiliser un serveur local.
Avec `-NoGroup`, les clients utilisent le mode d’essai du tableau et les traces de préparation.
Sans ce commutateur, ils utilisent le mode Extended Halls de Dexter avec le même relais du tableau.
Tu peux choisir un salon privé avec `-RoomCode` et un code ad hoc valide de huit caractères.
Fais entrer les neuf fenêtres une par une dans le même Gathering Hall, par exemple le 24 s’il est vide.

## Scénario à neuf

1. Attendre les huit autres modèles sur le client 9. Parcourir Player Info avec L/R et vérifier
   les pages de trois, trois et deux chasseurs.
2. Sur les clients 1 à 4, poster chacun une quête. Sur les clients 5 à 9, ouvrir le tableau
   avec □ après la quatrième publication. Relever les quatre titres et comparer les listes.
   Fermer puis rouvrir pour vérifier que la page reste la même.
3. Lire le détail de la quatrième quête avec × et la rejoindre sur le client 9 dès le premier
   essai. Pour cinq quêtes ou plus, choisir la seconde page avec △ devant le tableau puis
   l’ouvrir avec □. En cas d’échec, relever la ligne `[board] native join result` et le message
   exact affiché. Essayer aussi une inscription après le refus d’une quête pleine.
   Une fois un premier invité inscrit, faire ouvrir la même fiche par un autre
   visiteur. Il doit voir deux places occupées sur quatre, puis pouvoir rejoindre.
4. Mettre le client 9 prêt, annuler la préparation et le remettre prêt. Faire partir le
   quatrième hôte et son invité. Vérifier qu’ils se voient au camp, que les sept autres restent
   au hall et que les deux chasseurs redeviennent figurants après le retour.
5. Pour Guild Card, lancer avec `-SecondSave` et `-Root` neuf, puis utiliser les clients
   1 et 2 avec deux personnages créés indépendamment. Vérifier aussi un don d’objet et les
   deux quantités dans les inventaires.

Les essais précédents ont validé le tableau et le départ à cinq sous Linux.
Les neuf fenêtres, la pagination des menus à huit autres joueurs et le retour en quête
restent à valider sur ton PC Windows.
