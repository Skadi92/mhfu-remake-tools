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

## Essai à six sous Linux

Quatre hôtes, dont le dernier annonceur 6, ont posté des quêtes. Les clients 2 et 7
ont chacun reçu les réponses des mêmes quatre hôtes sur leur première page, avec une
liste de partenaires natifs vide. Les deux ont lu la fiche de l’hôte 6 et rejoint sa
quête à la première confirmation. Ces essais utilisent `ea4a743`, avec la même
pagination, les mêmes annonces et le même réseau que la révision du kit. Le commit
suivant place l’observation des refus sur le callback natif d’inscription.

Un second essai sous Linux, à deux sur la révision `1b9171a` du kit, a confirmé
l’inscription du premier coup et la ligne `[board] native join result 0, code 0000`.
Le prochain essai Windows à neuf doit vérifier si le refus intermittent de 0035
réapparaît. En cas de refus, relever le message à l’écran et la ligne du journal.

## Détails d’une quête déjà rejointe · version 0037

Sur Windows à neuf en 0036, Hunter5 a reçu « Cannot confirm quest details » en
consultant les quêtes des hôtes 7 et 8. Les hôtes ont répondu par des datagrammes
de 411 octets. L’erreur survenait avant la demande de place.

L’essai Linux a confirmé le format. La réponse native `66/05 v2` comporte
25 octets suivis de 193 octets par membre. Le relais de 0036 attendait toujours
218 octets, la taille de la réponse quand l’hôte est seul. Il rejetait donc la
réponse de 411 octets dès qu’un invité était inscrit. En mode no-group, cette
réponse doit passer par le relais pour atteindre un visiteur encore hors de l’équipe.

La révision `d8f9a6e` accepte les réponses de un à quatre membres et vérifie que
leur taille correspond au nombre annoncé. Sur la même quête des Monts enneigés,
le visiteur 0036 a vu l’erreur, puis le visiteur corrigé a vu la fiche à 2/4 et
s’est inscrit à la première confirmation (résultat natif 0, code 0000).
Sept tests ciblés passent. La personne qui a testé le kit 0037 à neuf sous Windows
a confirmé que ses essais passent sans erreur.
