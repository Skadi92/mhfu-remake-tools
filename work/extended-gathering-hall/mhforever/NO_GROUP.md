# Tableau de quêtes sans groupe

La branche `hall-no-group-integration` associe le relais MHFX B au système de places de Dexter
([PR nº 1](https://github.com/Skadi92/MHForever/pull/1), révision `c694e80`).
Le client MHForever `6be8d42` est le premier build combiné.

- `--extended-halls` active le mode de Dexter dans `EXTHA11S`.
- `--hall-no-group` active le tableau expérimental dans `NGHA1101`. Une option `--adhoc-room`
  permet d’utiliser un autre salon privé. Tous les clients du test doivent utiliser le même mode.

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
