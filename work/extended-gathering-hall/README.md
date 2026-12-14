# MHForever — Extended Gathering Hall

**14 décembre 2026 · Prototype jouable en test sur MHFU Europe ULES01213 v1.01.**

Le projet étend le hall de MHForever v0.16.0. Une quête conserve sa limite de quatre chasseurs.
Le serveur ad hoc assure la connexion entre clients. MHForever affiche les joueurs supplémentaires
et relaie leurs interactions dans le hall.

- [Compilation et historique des patches](mhforever/README.md)
- [Guide de test Windows](mhforever/windows/LISEZMOI.md)
- [Dons et réception](mhforever/GIVE_RECEIVE.md) et [cartes de guilde](mhforever/GUILD_CARD.md)
- [Observations sur le coffre, les modèles et les repas](HALL_BOX_FINDINGS.md)

## Version de référence 0031

| Fonction | Résultat et limites |
| --- | --- |
| Équipement et repas | Le coffre donne accès au changement d’équipement. À table, △ ouvre le menu Felyne avec `--hall-felyne-meal`. |
| Joueurs supplémentaires | Six clients testés sous Linux. Player Info affiche cinq autres chasseurs sur deux pages. L’équipement de la fiche peut dater de l’arrivée. |
| Quêtes | Deux quêtes simultanées à trois et deux chasseurs testées sous Windows sur 0028. En 0031 la consultation du tableau occupe encore des places chez les hôtes. |
| Échanges entre figurants | Sous Linux, carte classée et consultée, quantités vérifiées dans les deux sens et Felyne reçu en réserve. Une coupure après le débit peut faire perdre un don. |
| Capacité du serveur | L’objectif de 250 connexions réparties entre salles reste à mesurer. Aucun test de charge ne le valide. |

## Chantier sans groupe

Le mode expérimental `--hall-no-group` vise à supprimer les changements de partenaires dans le hall.
La première étape concerne la consultation du tableau. La suite concerne l’inscription, l’annulation,
la préparation puis la constitution de l’équipe pour la chasse. Le mode de référence `--hall-hub`
reste disponible pour comparer les résultats.

Utiliser la même version et les mêmes options sur tous les clients, avec des copies de sauvegardes.
Les essais ne couvrent pas encore toutes les transitions, les déconnexions et les changements de page.
Le [plan de conception initial](REMAKE_HALL_EQUIP_DESIGN.md) décrit les hypothèses du début du projet.

## Références et contenu

- [MHForever — projet officiel](https://github.com/Mango77x/MHForever)
- [Documentation MHForever au commit étudié](https://github.com/Mango77x/MHForever/tree/4c3f046/docs)
- [Règles de contribution](https://github.com/Mango77x/MHForever/blob/4c3f046/CONTRIBUTING.md)

Ce document présente un état d'avancement et ne distribue aucun exécutable, ROM, ISO, sauvegarde, contenu extrait du jeu ou code propriétaire. Il ne modifie pas le dépôt officiel, et ne constitue pas une annonce de fonctionnalité disponible.
