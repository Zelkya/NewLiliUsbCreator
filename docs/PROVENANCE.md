# Provenance et dépendances

NewLiliUsbCreator est basé sur **LinuxLive USB Creator (LiLi) 2.9.4**, auteur Thibaut Lauzière, licence **GPL v3.0** (voir en-tête de `sources/LiLi/LiLi USB Creator.au3`).

- Archive : http://download.tuxfamily.org/lilicreator/stable-portable/LinuxLive%20USB%20Creator%202.9.4.zip
- SHA-256 du ZIP : `D6259681B8006C6DD9635B8709F890C82EA13A14A33DA6563B44EDC37FCD93A5`
- `sources/` et `tools/` sont importés tels quels (premier commit). Les `.exe`/`.dll` ne sont pas versionnés.
- Dépôt SVN amont (code plus récent) : svn://svn.tuxfamily.org/svnroot/lilicreator/dev/

## Build
AutoIt v3.3.12.0 (en-tête) ; le site LiLi cite 3.3.6.1. Windows uniquement. Les `.au3` de `sources/LiLi` se copient un dossier plus haut (à côté de `tools/`), puis compilation de `LiLi USB Creator.au3`.

## Binaires tiers fournis avec LiLi (non versionnés ; licences dans `tools/LICENCE - *.TXT`)
7z.exe + 7z.dll (7-Zip 9.20), dd.exe, fat32format.exe (1.07), grub.exe (grub4dos 0.4.4), mke2fs.exe, syslinux 3/4/5/6 (exe + modules `.c32` versionnés dans `tools/syslinux-modules`), bootsect (non présent dans le ZIP).
À vérifier avant redistribution : origine et hash de chaque binaire, texte de licence correspondant, offre de sources pour les composants GPL, et versions obsolètes à remplacer (7-Zip 9.20, syslinux).
Portable-VirtualBox est optionnel et absent.

## Fichiers clés
- `LiLi USB Creator.au3` : point d'entrée, GUI, includes
- `GUI_Actions.au3` : actions des boutons (clé, ISO, téléchargement, création)
- `Releases.au3` + `tools/settings/compatibility_list.ini` : liste des distributions
- `LiLis_heart.au3`, `External_Tools.au3`, `Disks.au3` : écriture USB
- `Checking_And_Recognizing.au3` : détection d'ISO par hash/nom
