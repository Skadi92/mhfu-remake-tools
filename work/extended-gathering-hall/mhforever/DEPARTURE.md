# Préparation et départ en quête

Recherche sur MHFU Europe ULES01213 v1.01, à partir de la branche d’intégration `6be8d42`.
Deux clients Linux dans le hall 22, sur un serveur ad hoc local, en mode `--hall-no-group`.
Après inscription, les deux chasseurs rejoignent la porte à droite du tableau et du comptoir.
L’invité presse □ pour terminer ses préparatifs, puis à nouveau □ et confirme pour les annuler.
L’hôte presse □ devant la même porte pour examiner la confirmation de départ.

## Séquence observée

| Action | Paquet natif complet | Observation |
| --- | --- | --- |
| Inscription | `66/03` v1 puis v2, `66/08` et `66/0B` | L’invité est inscrit, son état de ligne devient `03`. |
| Se déclarer prêt | `67/01` v1, 27 octets, puis v2, 24 octets | L’invité adresse la demande à l’hôte. Le dernier octet vaut `01`. L’invité passe à `04`. |
| Annuler ses préparatifs | Même échange `67/01` | Le dernier octet de la demande vaut `00`. L’invité revient à `03`. L’hôte propose alors de partir malgré le membre non prêt. |
| Départ confirmé | `67/06` v16, 25 octets, fin `02`, puis `67/08`, `67/02` et `67/04` | `67/04` transporte 412 octets avec en-tête et a été envoyé plusieurs fois à l’invité. |
| Accusé de l’invité | `67/03` v16, 24 octets | L’invité répond vers l’hôte et passe à l’état `05` pendant la transition. |

L’état de ligne indiqué est l’octet à `NetPlayerData + 0xBF`. L’hôte diffuse aussi `67/06` avec
un octet `00` ou `01` après annulation ou confirmation de la préparation de l’invité. Le sens
intégral des autres champs et la séquence avec deux ou trois invités restent à établir.

## Régression reproduite sur 6be8d42

L’état `05` ne figurait pas dans le test local qui reconnaît les états `03` et `04`.
Après le premier `67/03`, l’invité annonçait donc sa sortie du groupe alors que le jeu retransmettait
encore l’accusé. L’hôte retirait le pair de la liste des partenaires pendant que le serveur signalait
toujours les deux connexions. L’hôte affichait une erreur de communication et l’invité restait
sur « Preparing Quest ».

## Vérification du correctif

Sur `fb82e4a`, le client conserve l’inscription lorsque le jeu commence le départ par `67/06`
côté hôte ou émet `67/03` vers l’hôte côté invité. Les changements de ligne pendant le chargement
cessent de compter comme un abandon.

Les deux joueurs ont chargé le camp et se voyaient en chasse. Après abandon sur les deux clients,
ils sont revenus dans le même hall sans enregistrer. Les journaux ont confirmé l’effacement
de l’état de quête et le retour des deux modèles en figurants. Les 56 tests Linux passent.
Le groupe se forme encore au moment de l’inscription.

## Prochain prototype sans groupe dans le hall

L’inscription et la préparation sont deux états distincts. Un prototype peut conserver les places
confirmées et les états prêt / non prêt dans MHForever, relayer les notifications de préparation,
puis publier la visibilité native à l’approche du départ. Le départ doit attendre que tous les
participants retenus se voient avant que le jeu envoie `67/04`. L’annulation, les départs avec
un membre non prêt et deux départs simultanés doivent être exercés avant d’étendre le changement.

Les captures brutes restent locales. Les tailles ci-dessus incluent l’en-tête de 24 octets.

## Statut de préparation chez l’hôte

Le mode d’essai `--hall-no-group` mesure aussi la préparation à partir de MHFX P. L’hôte
lit uniquement les annonces des chasseurs à qui il a donné une place. Les annonces hors équipe
ne comptent pas. Une absence de mise à jour depuis deux secondes est indiquée comme inconnue.
Le journal `[departure]` affiche chaque changement, puis le statut gelé par l’hôte à la
confirmation du départ pour chaque destination de `67/04`. Les retransmissions utilisent ainsi
le même état pendant la transition vers la chasse.

Cette mesure permet de comparer le statut transporté par MHForever et les décisions du jeu.
Pour l’instant, le jeu pilote encore la préparation et la composition de la partie. Il reste à
piloter la préparation dans le hall et à retarder le moment où les sièges deviennent des pairs
natifs.

Sur `61f8da0`, le quatrième hôte a observé « non prêt, prêt, non prêt, prêt » pour son seul
invité. Les trois envois natifs `67/04` ont conservé le dernier « prêt » du moment du départ.
Ces deux chasseurs ont chargé le même camp. Les trois autres hôtes sont restés dans le hall.

## Réserver une place sans afficher le pair

Sur `hall-no-group-departure` (`07fbabb`), la place confirmée se lit dans
l’annonce de l’hôte, indépendamment de la liste de pairs native. La sonde
`MHF_HUB_SEAT_PROBE=1` permet de masquer cette liste avec Select dans le
mode `--hall-no-group`.

Essai Linux à deux sur la base 0037. L’invité rejoint d’abord normalement.
Au masquage, son client a une place confirmée et l’hôte annonce une place.
Quand le jeu perd le pair de l’hôte, il retire l’entrée de quête de l’invité,
appelle la mise à jour d’état depuis `0889A990` (état `03` vers `02`) et affiche
« Quest Party Dissolved ». La détection actuelle de sortie libère alors la
place MHForever. La réservation seule ne suffit donc pas à garder le contrat
dans l’interface de préparation.

À partir de `0ddc71f` (base 0.17.1), la sonde reconnaît cette transition
lorsque le masquage est actif et garde la réservation. Essai à deux sous Linux
avec l’hôte `c5b650a`. Le visiteur a ouvert la fiche et rejoint la quête.
Après le masquage, son jeu a affiché « Quest Party Dissolved », mais la place
était encore confirmée après l’attente. En sortant de la sonde avec Select,
l’invité a libéré la place puis a pu rejoindre à nouveau.

Il reste à faire fonctionner le contrat et la préparation dans le hall sans
exposer les pairs natifs, puis à reconstruire leur état avant le départ.

## Crash de l’invité à 0x00000150 après un changement d’arme

Reproduit avec deux clients Linux sur la base `6f0f5b8`, corrigé dans `4d4a7ed`.

1. L’invité entre dans le hall avec des lames doubles, puis équipe une grande épée au coffre du hall.
2. Il rejoint la quête et part. Son client plante au chargement du camp, celui de l’hôte continue.

Le changement au coffre recharge le modèle, mais la ligne du chasseur dans sa propre table des pairs
gardait l’équipement de son entrée dans le hall. Le départ reprend cette ligne : la classe de l’arme
(`Player + 0x1E8`) est alors celle de l’ancienne, avec le modèle de la nouvelle. Pour les classes 3, 4,
6, 9 et 10 (lance, épée et bouclier, lames doubles, lancecanon, arc), `game_task.ovl` place aussi le
second modèle, lu à `Player + 0x1094`. Il est nul ici, d’où l’accès à `0 + 0x150`.

| | Classe | Arme de la fiche | Fichier chargé | Second modèle |
| --- | --- | --- | --- | --- |
| Avant | 6 | `00F6` | `0D64` | absent, crash |
| Après | 0 | `0022` | `0D64` | absent, non utilisé |

Les journaux de socom.cc concordent : l’invité était passé d’une lance (`0200`) à l’arme `001C` dans le
hall, et l’hôte n’avait porté que des armes en une partie. L’essai sous Windows reste à faire.

Le client met maintenant à jour sa ligne et l’apparence qu’il annonce. L’apparence enregistrée d’un
figurant suit aussi ses changements, sans option : l’hôte voit la bonne arme au camp. Le rechargement
du modèle du figurant dans le hall reste lié à `-EquipementFigurants`.
