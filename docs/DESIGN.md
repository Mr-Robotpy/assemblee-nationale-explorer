# Principes d'interface

1. **Mobile d'abord** : tout fonctionne à 390 px, sans défilement horizontal.
2. **Thèmes clair et sombre** : toute nouvelle couleur est définie dans les deux.
3. **Lisible sur les couleurs de groupe** : le texte des badges s'adapte au fond.
4. **Composants existants d'abord** : `.card`, `.btn-primary`, `.btn-secondary`, `.badge`, `.chip`, `.stat`
   (`assets/tailwind.src.css`) avant toute nouvelle classe.
5. **Quatre états par liste** : chargement (squelette), résultats, vide, indisponible.
6. **Dire la limite là où elle compte** : à côté du résultat, pas seulement dans les mentions.
7. **Français simple** : expliquer le terme parlementaire à sa première apparition.
