# Modèle de menace

Site public, statique, sans compte, sans secret côté client. Ce document dit ce qui compte, et ce qui ne compte pas.

## À protéger

| Risque | Parade en place | Règle |
|---|---|---|
| Script injecté par une donnée source ou un paramètre d'URL | Échappement (`esc()` dans `app.js`, `e()` dans `build_pages.py`) et politique `script-src 'self'` | Toute valeur insérée dans du HTML est échappée ; liens via `lien()` |
| Données fausses ou tronquées publiées | Seuils de volume, données de la veille conservées, job `controle` | Ne jamais baisser un seuil pour faire passer un déploiement |
| Adresse ou position d'un visiteur divulguée | Un seul tiers (`data.geopf.fr`), à la demande | Aucun autre envoi, aucune journalisation |
| Données personnelles excessives sur un élu | Pages statiques limitées au mandat | Ni naissance, ni profession, ni coordonnées sur ces pages |
| Workflow détourné | CI des pull requests en `contents: read` | Pas de `pull_request_target`, pas de secret dans la CI des PR |

## Hors périmètre : ne pas sur-protéger

- Confidentialité des données de l'Assemblée : elles sont publiques.
- Authentification, sessions, CSRF : il n'y a ni compte ni serveur.
- `localStorage` : ne contient que des préférences et des suivis, sur l'appareil du visiteur.
- Affichage dans un cadre tiers : non évitable sur GitHub Pages (pas d'en-têtes), accepté.

## Demander à Jérémy avant de

ajouter un tiers ou une dépendance exécutée dans le navigateur, élargir `connect-src` ou `script-src`, augmenter les
`permissions` d'un workflow, publier une nouvelle catégorie de données personnelles.
