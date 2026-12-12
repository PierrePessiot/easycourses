# 🛒 EasyCourses

[![Démo en ligne](https://img.shields.io/badge/d%C3%A9mo-en%20ligne-1B7F5C)](https://pierrepessiot.github.io/easycourses/)
[![Licence MIT](https://img.shields.io/badge/licence-MIT-blue)](LICENSE)
[![Vérification données personnelles](https://github.com/PierrePessiot/easycourses/actions/workflows/privacy.yml/badge.svg)](https://github.com/PierrePessiot/easycourses/actions/workflows/privacy.yml)

🇫🇷 Français · [🇬🇧 English](README.en.md)

Une liste de courses simple, rapide et jolie, pensée pour le téléphone : rayons, quantités, mode magasin, budget du mois, suivi des prix et statistiques de dépenses.

**👉 [Essayer la démo](https://pierrepessiot.github.io/easycourses/)** (version locale, données fictives)

<p align="center"><img src="docs/captures/demo.gif" width="300" alt="Ajout d'un produit, produits cochés, puis budget et statistiques"></p>

<p align="center">
  <img src="docs/captures/iphone-list.png" width="240" alt="Liste de courses par rayons">
  <img src="docs/captures/iphone-budget.png" width="240" alt="Budget du mois">
  <img src="docs/captures/iphone-stats.png" width="240" alt="Statistiques de dépenses">
</p>
<p align="center">
  <img src="docs/captures/iphone-tickets.png" width="240" alt="Tickets importés">
  <img src="docs/captures/iphone-prices.png" width="240" alt="Comparaison des prix par magasin">
  <img src="docs/captures/iphone-dark-list.png" width="240" alt="Mode sombre">
</p>

## Fonctionnalités

- **Liste par rayons** : ajout rapide (« Lait x6 », « 2 kg riz »), collage d'une liste entière, rayons personnalisables, tri A → Z, par prix ou manuel.
- **Mode magasin** 🛒 : grands boutons, produits cochés en bas, panier en cours.
- **Listes modèles** et suggestions des produits achetés régulièrement.
- **Budget** : enveloppe du mois, reste à dépenser, projection en fin de mois, coût estimé de la liste.
- **Prix** : évolution du prix de chaque produit et comparaison entre magasins.
- **Stats** : dépenses par semaine, mois ou année, panier moyen, produits les plus achetés.
- Thèmes clair / sombre, ambiances, tailles de texte, sauvegarde et restauration.

### Visite guidée

Au premier lancement, une visite en 6 écrans présente l'app : ajouter et cocher, le menu ⋯, les tickets, le budget et les stats, les réglages. La case **« Ne plus afficher au lancement »** (cochée par défaut) évite qu'elle revienne. Dans la version Claude, ce choix est mémorisé sur votre compte, donc aussi sur vos autres appareils. Vous pouvez la revoir à tout moment depuis **⚙️ Réglages**.

## Deux versions, un seul fichier

Tout tient dans `index.html` (plus `pdfjs/` pour lire les tickets PDF). L'app détecte toute seule où elle tourne.

| | Version locale | Version Claude |
|---|---|---|
| Où | N'importe quel navigateur, GitHub Pages, ou le fichier ouvert directement | Publiée comme *artifact* sur [claude.ai](https://claude.ai) |
| Compte | Aucun | Compte Claude |
| Stockage | Dans le navigateur (`localStorage`) | Stockage partagé de l'artifact |
| Liste partagée et synchronisée entre plusieurs personnes | ❌ | ✅ en direct |
| Import de tickets de caisse (photo, PDF, texte) lus par l'IA | ❌ | ✅ |
| Assistant ✨ (« où le lait est-il le moins cher ? ») | ❌ | ✅ |
| Dictée 🎤 | ❌ | ✅ |
| Données de démonstration au premier lancement | ✅ | ❌ (la liste démarre vide) |

### Version locale

- **En ligne** : ouvrez la [démo](https://pierrepessiot.github.io/easycourses/).
- **Sur votre ordinateur** : téléchargez le dépôt (*Code → Download ZIP*) et ouvrez `index.html`.
- **Votre propre copie en ligne** : faites un *fork* du dépôt, puis *Settings → Pages → Deploy from a branch → main / (root)*.

Au premier lancement, des données fictives sont chargées pour montrer l'app. Pour repartir de zéro : **⚙️ Réglages → Tout réinitialiser**. La liste reste dans votre navigateur : pensez à **exporter une sauvegarde** de temps en temps (Réglages → Sauvegarde).

### Version Claude (liste partagée)

1. Téléchargez `index.html`, `pdfjs/pdf.js` et `pdfjs/pdf.worker.js`.
2. Dans une conversation sur claude.ai, joignez ces trois fichiers et demandez :
   > Publie ces fichiers comme artifact, en gardant le dossier `pdfjs/`. Déclare les capacités : stockage partagé (`db`), appels à Claude avec images (`sample`), dictée (`dictation`), téléchargements (`downloads`) et profil utilisateur (`user`).
3. Ouvrez l'artifact : la liste est vide et prête.
4. Pour faire vos courses à plusieurs, utilisez **Partager** sur l'artifact et invitez chaque personne comme **Éditeur**. Chacun ouvre l'artifact connecté à son compte Claude, et la liste se synchronise en direct.

Une personne qui ouvre simplement le lien sans être invitée comme éditeur voit la liste en lecture seule.

## Vie privée

- La version locale n'envoie aucune donnée nulle part : tout reste dans le navigateur. Seule la police d'écriture est chargée depuis Google Fonts.
- La version Claude stocke la liste dans l'espace de l'artifact, visible uniquement par les personnes avec qui vous le partagez.
- Ce dépôt ne contient aucune donnée réelle. Le script `scripts/check-privacy.sh` (lancé à chaque commit et sur chaque pull request) bloque les e-mails, liens de partage, identifiants, numéros de téléphone, clés d'API et fichiers de données.

## Contribuer

```bash
git clone https://github.com/PierrePessiot/easycourses.git
cd easycourses
git config core.hooksPath .githooks   # active la vérification avant chaque commit
```

Pour bloquer aussi vos propres mots (prénoms, ville…), listez-les dans un fichier `.privacy-words`, un par ligne (une ligne `!mot` autorise une exception). Ce fichier est ignoré par git et n'est jamais publié.

Pour tester, servez simplement le dossier : `python3 -m http.server` puis ouvrez http://localhost:8000.

## Licence

[MIT](LICENSE) © PierrePessiot. Le dossier `pdfjs/` contient [pdf.js](https://github.com/mozilla/pdf.js) de Mozilla, sous licence Apache 2.0.
