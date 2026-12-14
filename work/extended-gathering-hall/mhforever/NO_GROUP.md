# Tableau de quêtes sans groupe

La référence 0031 (`--hall-hub`) affiche jusqu’à trois hôtes dans la liste des partenaires du jeu
quand on approche du tableau. Chaque visiteur prend aussi une place chez ces hôtes. Le projet vise
à laisser MHForever gérer la vie du hall et à ne former l’équipe native qu’au départ en chasse.

## Première étape expérimentale

Avec `--hall-no-group`, le client ne publie plus le drapeau de consultation dans MHFX S.
Les annonces MHFX Q recensent toujours les hôtes. Le visiteur choisit une page avec △ avant de
consulter le tableau avec □. Le relais MHFX B adresse les requêtes de cette page directement aux
hôtes concernés. Les lecteurs n’ont plus à obtenir une place de partenaire pour demander la liste.

| Message du jeu | Taille avec en-tête | Sens |
| --- | ---: | --- |
| 66/01 v16 | 24 | Le visiteur demande les annonces. |
| 66/02 v16 | 119 | L’hôte retourne sa fiche. |
| 66/05 v1 | 24 | Le visiteur demande le détail de la quête choisie. |
| 66/05 v2 | 218 | L’hôte répond avec les informations du groupe. |

Sur ULES01213, transmettre directement ces paquets au socket PSP ne suffit pas. La lecture
à 088AD87C écarte les sources absentes de la table réseau. Le relais présente les messages
de consultation au retour de cette lecture, à 088AFD74, quand le jeu n’a reçu aucun paquet.
La source vient du transport. Le relais vérifie format, longueur, destinataire, rôle et page.
La file est limitée à 32 messages et chaque message expire après une seconde.

## Limites

L’inscription 66/03 reste hors du relais. Le mode actuel demande encore une visibilité réciproque
à l’inscription. Les phases suivantes devront gérer la réservation d’une place, le refus, l’annulation
et les départs simultanés avant de repousser la constitution du groupe jusqu’au départ en chasse.
Le but reste quatre chasseurs par quête.

Pour les essais, activer la même option partout et utiliser un hall vide. Dans les deux journaux,
comparer `[hub-net]` et `[board]`. La liste après `shown to the game:` doit rester vide pendant
la consultation entre deux joueurs seuls. Après inscription, elle peut contenir le partenaire.
