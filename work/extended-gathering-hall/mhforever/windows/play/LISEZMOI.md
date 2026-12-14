# MHForever Hall 0037 · Jouer sous Windows

Base validée sur neuf clients Windows, MHForever `d8f9a6e`, Freedom Unite Europe
`ULES01213` v1.01.

Décompresse cette archive et double-clique sur **Jouer.cmd**. Le lanceur retrouve
le jeu compilé pour 0037 dans `%LOCALAPPDATA%\MHForever-builds\hall-d8f9a6e\app`
et te demande ton ISO si elle n’est pas déjà installée dans MHForever. Il mémorise
les chemins pour les ouvertures suivantes. Garde le dossier du jeu compilé avec
les DLL et les ressources qui l’accompagnent.

Une seule fenêtre s’ouvre, avec le son du jeu, en plein écran. **Alt+Entrée** permet
de repasser en fenêtre. Les sauvegardes sont celles de MHForever pour l’édition
européenne, y compris si un dossier personnalisé est configuré. Ferme l’autre
instance qui utilise la même sauvegarde avant de jouer.

Le serveur par défaut est `socom.cc`. Les joueurs doivent utiliser le même
serveur, le même code de salon s’il y en a un, et choisir le même Gathering Hall
en ligne. Le tableau affiche quatre quêtes par page. Devant le tableau, **△ puis □**
permet de changer de page.

## Chemins personnalisés

Depuis PowerShell, dans le dossier décompressé, avec tes propres chemins

```powershell
.\Jouer.cmd -ConfigurerSeulement -Game "C:\MHF\Hall 0037\app\mhfu.exe" `
  -Iso "E:\MHFU\disc.iso" -Exe "E:\MHFU\executable.elf" `
  -Memstick "C:\Ma carte memoire" -Server "socom.cc" -RoomCode "K7QF29XM"
```

`-Memstick` désigne la racine contenant `PSP\SAVEDATA`. Sur un PC qui possède
déjà le client compilé 0037, aucune compilation supplémentaire n’est nécessaire.
L’archive contient le lanceur. Pour transférer l’installation sur un autre PC,
il faut aussi y disposer du client compilé et de sa propre copie du jeu.
