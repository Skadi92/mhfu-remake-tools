# Stabilité du tableau · Essai Windows à neuf

Référence 0035, suivi sur la branche `hall-board-stability`. Les sauvegardes et les journaux
bruts reçus restent locaux.

## Observations sur 0035

Les journaux montrent quatre hôtes, dans l’ordre où le client 9 les a découverts. Les trois
premiers ont répondu à sa première ouverture. La quatrième quête a répondu seule après la
fermeture et la réouverture, puis son détail s’est ouvert. La plupart des autres clients
n’ont consulté que la page de trois. Suivre l’ordre d’arrivée des annonces et changer de
page à chaque ouverture peut faire diverger les listes d’une fenêtre à l’autre.

Les journaux attestent trois inscriptions qui ont abouti. Ils ne contiennent pas le code
du jeu pour les tentatives qui ont échoué.

## Changements testés dans la version 0036

- Une page contient jusqu’à quatre quêtes. Les hôtes de la page sont choisis dans l’ordre
  des adresses réseau. Tous les clients qui ont reçu les mêmes annonces ont la même
  composition de page. Fermer puis rouvrir garde la page. Pour choisir une autre page,
  presser △ devant le tableau, puis □.
- Le premier signal part au dépôt. L’hôte le répète toutes les 750 ms et signale
  explicitement une annulation ou un départ. Le détail reste demandé à l’hôte.
- Une demande de place déclenche l’envoi de l’état immédiatement. L’hôte annonce
  la place dès qu’il la calcule. Les annonces périodiques servent de rattrapage.
- Le callback natif journalise le résultat de l’inscription. Si le jeu refuse,
  MHForever libère la demande afin que l’essai suivant puisse repartir proprement.

La validation à faire en jeu porte sur la quatrième ligne, le renouvellement des places
après un refus réellement reproduit et deux réponses reçues simultanément.

## Essai à six sous Linux

Quatre hôtes, dont le dernier annonceur 6, ont posté des quêtes. Les clients 2 et 7
ont chacun reçu les réponses des mêmes quatre hôtes sur leur première page, avec une
liste de partenaires natifs vide. Les deux ont lu la fiche de l’hôte 6 et rejoint sa
quête à la première confirmation. Ces essais utilisent `ea4a743`, avec la même
pagination, les mêmes annonces et le même réseau que la révision du kit. Le commit
suivant place l’observation des refus sur le callback natif d’inscription.
