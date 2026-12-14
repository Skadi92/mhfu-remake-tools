# Tableau de quêtes sans groupe

La branche `hall-no-group-integration` associe le relais MHFX B au système de places de Dexter
([PR nº 1](https://github.com/Skadi92/MHForever/pull/1), révision `c694e80`).
Le client MHForever `6be8d42` est le premier build combiné.

- `--extended-halls` active le mode de Dexter dans `EXTHA11S`.
- `--hall-no-group` active le tableau expérimental dans `NGHA1101`. Une option `--adhoc-room`
  permet d’utiliser un autre salon privé. Tous les clients du test doivent utiliser le même mode.

## Correctifs sur la branche hall-board-fixes

Cette branche reprend la PR de Dexter à `c694e80` et le départ corrigé de la version 0033.
Le relais du tableau est utilisé également avec `--extended-halls`. La liste et le détail
portent sur la même page, y compris si la dernière page contient moins de trois hôtes.
La consultation ne consomme aucune place dans l’équipe de l’hôte.

La file de datagrammes injectés dans PDP a été supprimée. Le relais utilise une file bornée
dédiée à la lecture du tableau dans le hall. Elle expire après une seconde et se vide à la
fermeture du tableau ou à la sortie du hall.

## Consultation et inscription

À l’ouverture avec □, le client sélectionne jusqu’à trois hôtes annoncés avec MHFX Q. Fermer puis
rouvrir le tableau fait défiler les pages. MHFX B achemine les demandes de liste et de détail aux
hôtes sélectionnés, puis leurs réponses. La file limitée du tableau expire après une seconde.
Les rôles, la provenance, la taille et la destination sont vérifiés avant le traitement natif.

La demande native d’inscription 66/03 signale la cible de quête. Le système de Dexter attribue
alors une place et rend les membres de la quête visibles entre eux. La constitution de l’équipe
se fait encore à l’inscription. Repousser cette étape jusqu’au départ reste un chantier distinct.

## Validation

Sous Linux, deux clients ont vérifié le tableau et le détail avec une liste de partenaires
natifs vide des deux côtés. L’inscription affiche « Quest joined », puis l’annulation du contrat
rétablit deux figurants. Le don d’une Méga Potion après annulation passe les stocks de 5/5 à 4/6.
Les 56 tests de la configuration Linux passent.

Voir le [scénario Windows](windows/LISEZMOI.md) pour les visiteurs simultanés, le quatrième hôte,
le départ et le retour de chasse. Les messages natifs d’arrivée et de sortie restent visibles
lorsqu’une place est effectivement attribuée ou libérée.

## Essai à cinq sur 61f8da0

Quatre hôtes ont posté leur quête, avec un cinquième client devant le tableau. La première page
contenait trois réponses. La seconde contenait uniquement celle du quatrième hôte. Le visiteur
a ouvert le détail puis reçu « Quest joined ». Sa liste de partenaires natifs est restée vide
jusqu’à la confirmation, après laquelle seul le quatrième hôte est apparu.
