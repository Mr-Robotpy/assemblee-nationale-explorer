---
name: verify
description: Vérifier de bout en bout une modification du site ou du pipeline (lint, tests Python, géométrie, navigateur). À utiliser avant tout commit, push ou pull request, et avant d'annoncer qu'un travail est terminé.
---

# Vérifier une modification

1. Pendant le travail : `bash .claude/skills/verify/verify.sh --rapide` (quelques secondes, sans navigateur).
2. Avant de pousser : `bash .claude/skills/verify/verify.sh`. Il affiche une ligne par contrôle, et le détail
   seulement en cas d'échec. `ABSENT` signifie que le contrôle n'a pas tourné : l'installer, ne pas l'ignorer.
3. Corriger la cause, jamais le test, sauf si le comportement attendu a changé ; le dire alors dans la pull request.

## Selon ce qui a changé

- **Affichage** (`index.html`, `assets/`) : ajouter ou adapter un test dans `tests/e2e/front.test.mjs`, puis regarder
  une capture en 390 px et en 1280 px, thèmes clair et sombre.
- **Classes Tailwind** : `npm run build:css`, puis valider aussi `assets/app.css`.
- **Pipeline** (`scripts/build_data.py`) : ajouter un extrait réel dans `tests/fixtures/` pour tout nouveau cas.
  Ne pas télécharger les archives complètes (environ 90 Mo) sans nécessité.
- **Correction de bug** : écrire d'abord le test qui échoue, puis corriger.

## Compte rendu

Dire ce qui a été exécuté, le résultat, et ce qui n'a pas pu être vérifié.
