# MHForever Hall · Diagnostic socom.cc · Windows

Cette version candidate reprend MHForever 0.17.1 pour Freedom Unite Europe
(ULES01213 v1.01). Elle s’installe à côté de la version jouable.

## Compiler une fois

Depuis Developer PowerShell for VS 2022 x64, avec Git, clang-cl, CMake, Ninja
et Python, réutilise ton ISO, son `executable.elf` et le dossier `app` de
Mango 0.17.1. Adapte les chemins.

```powershell
.\Build-Hall.ps1 -Manifest .\Client.json -Iso 'E:\MHFU\disc.iso' `
  -Exe "$env:APPDATA\MHForever\games\ULES01213\executable.elf" `
  -ReleaseApp 'C:\MHForever-0.17.1\app'
```

## Essai à deux

1. Lancez chacun `.\Jouer.cmd -Diagnostic -Server socom.cc -RoomCode K7QF29XM`
   en remplaçant le code d’exemple par votre code privé commun. Entrez dans le
   même Gathering Hall en ligne.
2. Faites poster la quête à l’hôte, ouvrez la fiche côté invité et rejoignez.
   Déclarez l’invité prêt, partez et vérifiez le chargement du camp puis le retour.
3. En cas de crash, relevez les deux journaux indiqués au lancement. Les lignes
   `[hall-fault]`, `[departure]` et `[fatal]` permettent de recouper l’état du modèle
   et le dernier échange avant le crash.

Pour vérifier l’équipement, refaites un essai à part avec
`-Diagnostic -EquipementFigurants` sur les deux clients. Changez une pièce
pendant que l’autre joueur apparaît comme figurant.

Le diagnostic ne remplace ni les sauvegardes ni l’installation existante.
Le crash Windows observé sur socom.cc reste à reproduire sur cette révision.
