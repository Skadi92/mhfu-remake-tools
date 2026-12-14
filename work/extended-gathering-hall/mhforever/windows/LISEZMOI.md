# Hall étendu · 0034 · Tableau et préparation

MHForever 0.16.0, branche hall-board-fixes, révision 61f8da0, MHFU Europe ULES01213 v1.01.
Le kit compile une copie privée du jeu sous Windows. Il laisse le dépôt et la release d’origine intacts.
Conserver le binaire sur le PC de test.

Dans Developer PowerShell for VS 2022 x64 avec Git, clang-cl, CMake, Ninja et Python, depuis ce dossier,
adapter les chemins puis lancer les commandes suivantes.

```powershell
$iso = 'E:\MHFU\disc.iso'
$elf = "$env:APPDATA\MHForever\games\ULES01213\executable.elf"
$save = 'E:\MHFU\ULES01213'
.\Build-Hall.ps1 -Iso $iso -Exe $elf -ReleaseApp 'C:\mhf\MHForever-0.16.0\app'
$game = "$env:LOCALAPPDATA\MHForever-builds\hall-61f8da0\app\mhfu.exe"
$lab = "$env:LOCALAPPDATA\MHForever-board-0034"
.\Start-Hall5.ps1 -Game $game -Iso $iso -Exe $elf -Save $save -Count 5 -NoGroup -Root $lab
# En fin de test
.\Start-Hall5.ps1 -Root $lab -Stop
```

Le script de compilation récupère la révision exacte, vérifie les tests du hall et des places, régénère les hooks et copie
le programme avec les ressources de la release. Pour une seconde compilation, choisir un autre dossier
avec `-Root` et adapter `$game`. Le lanceur utilise socom.cc par défaut, surchargeable avec `-Server`.
Il réutilise les cartes mémoire de test dans `%LOCALAPPDATA%\MHForever-hall5`. Fermer les anciennes
instances avant de lancer les nouvelles. Pour arrêter cette session, lancer `.\Start-Hall5.ps1 -Stop`.

## Vérification prioritaire du départ

1. A poste une quête et B la rejoint au tableau. Prendre la porte à droite du comptoir.
2. Sur B, presser □ pour terminer les préparatifs, puis annuler cette préparation une fois.
   Sur A, presser □ et vérifier que le jeu signale que B manque. Choisir Non.
3. Refaire la préparation sur B. Confirmer le départ sur A. Les deux clients doivent
   charger le même camp et se voir. Vérifier `[hub] keeping quest seats` chez B.
   Chez A, relever les lignes `[departure]` pendant que B se déclare prêt, annule, puis se
   déclare prêt à nouveau. Au départ, vérifier le statut associé à la destination de `67/04`.
4. Abandonner sur les deux clients et répondre Non à la sauvegarde. Les deux chasseurs
   doivent redevenir figurants dans le hall. Vérifier `[hub] back in the hall`.
5. Refaire le départ avec une équipe de quatre. Relever les erreurs éventuelles et leur moment.

## Parcours à vérifier

Le lanceur utilise socom.cc par défaut. Choisir le même hall sur toutes les instances.
Le mode `-NoGroup` place les clients dans le salon expérimental `NGHA1101` et active les traces
de préparation. Pour vérifier le mode de Dexter, refaire le cas du quatrième hôte sans `-NoGroup`.
Les clients utiliseront alors `EXTHA11S` avec le même relais du tableau.

1. A poste une quête à quatre places. B, C, D et E s’approchent ensemble du tableau puis pressent □.
   Contrôler que les quatre voient la même fiche et qu’aucun message d’entrée ou de sortie ne s’affiche.
2. Ouvrir le détail avec ×. Vérifier les lignes `[board]` dans les journaux et la liste vide après
   `shown to the game:` dans la dernière ligne `[hub-net]` de chaque client avant inscription.
3. Fermer puis rouvrir le tableau, faire annuler A et vérifier que sa quête disparaît.
4. Faire poster quatre hôtes. Le cinquième joueur ferme et rouvre le tableau avec □ pour afficher le quatrième hôte.
5. Tester une inscription, puis une annulation. Vérifier que la liste des partenaires change après confirmation de l’inscription, puis se vide à l’annulation.
   Si le tableau bloque, relever les journaux des deux côtés.

## Dons entre figurants

Utiliser des copies de sauvegardes. Tous les clients doivent avoir la même version. Entrer dans le même
hall sans rejoindre de quête ni s’approcher du tableau. Avec cinq clients, essayer aussi la seconde page
avec R puis revenir avec L. Contrôler le nom du destinataire avant de valider.

1. Noter le stock de Méga Potions des deux côtés. Laisser de la place dans le sac du destinataire.
2. Sur A, choisir Items → Mega Potion → Give, la quantité puis B. Sur B, ouvrir Start → page 2 →
   Receive, choisir A avec l’icône du cadeau et confirmer. Vérifier le débit et le crédit exacts.
3. Refaire le test en annulant sur A. Après quelques secondes, vérifier que les deux stocks sont intacts.
4. Essayer Give Comrade avec un Felyne éligible sur une sauvegarde de test et de la place chez B.
   Vérifier le nom, les caractéristiques et le registre après réception.
5. Contrôler que les autres clients ne reçoivent rien. Refaire le test entre équipiers en quête
   avant le départ. Relever les lignes `[gift]` et `[hub-net]` des journaux des deux clients.

## Test de régression

1. Entrer dans le même hall vide, un client après l’autre. Attendre les quatre autres modèles.
2. Ouvrir Start → Player Info. Vérifier trois noms puis un avec R, et le retour avec L.
3. Choisir le dernier joueur, vérifier le rang, l’arme, les pièces et talents avec gauche/droite.
   Utiliser des personnages distincts pour contrôler les correspondances.
4. Former une équipe de quatre. Le cinquième doit rester consultable, sans mouvement dans le groupe.
5. Faire sortir un joueur pendant la consultation, puis fermer et rouvrir le menu. Vérifier le tableau,
   le départ et le retour en quête. Relever les lignes `[hub] Player Info` et `[hub-net]` des game.log.

La fiche utilise les données d’arrivée des figurants. Un changement d’équipement ultérieur peut rester
invisible.

## Test témoin de Guild Card

Deux copies du même personnage ont échoué en local entre membres de la même quête. Le jeu compare un
identifiant de carte. Choisir deux personnages créés indépendamment et un dossier neuf. Deux fichiers
différents peuvent encore contenir le même personnage. Pour tester la fonction native, former une équipe
au tableau et rester dans le hall. Essayer Guild Card → Give, sélectionner avec □ et envoyer avec ×.
Vérifier Card List chez le destinataire. Refaire le test entre figurants en dehors de toute quête. Ce test ne nécessite aucun don de Felyne.

```powershell
$cards = "$env:LOCALAPPDATA\MHForever-cartes-0034"
.\Start-Hall5.ps1 -Game $game -Iso $iso -Exe $elf -Save $save -SecondSave 'E:\Autre\ULES01213' -Count 2 -NoGroup -Root $cards
# Après le test
.\Start-Hall5.ps1 -Root $cards -Stop
```

Omettre `-SecondSave` lors des relances pour réutiliser les deux copies.
