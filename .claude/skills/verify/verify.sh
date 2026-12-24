#!/usr/bin/env bash
# Toutes les vérifications du projet, sortie courte : une ligne par contrôle réussi, 40 dernières lignes en cas d'échec.
# Usage : bash .claude/skills/verify/verify.sh [--rapide]   (--rapide : sans les tests de navigateur)
set -u
cd "$(git rev-parse --show-toplevel)" || exit 2
echecs=0
journal=$(mktemp)
trap 'rm -f "$journal"' EXIT

controle() {  # controle <nom> <commande…>
    local nom=$1; shift
    if "$@" >"$journal" 2>&1; then echo "OK     $nom"
    else echo "ECHEC  $nom"; tail -n 40 "$journal"; echecs=$((echecs + 1)); fi
}

manque() { echo "ABSENT $1 : $2"; echecs=$((echecs + 1)); }  # un contrôle non exécuté n'est pas un succès

if command -v ruff >/dev/null; then controle "lint Python" ruff check scripts tests
else manque "lint Python" "pip install ruff"; fi
controle "tests Python" python3 -m unittest discover -s tests
controle "géométrie" node --test tests/*.test.mjs
if [ "${1:-}" != "--rapide" ]; then
    if [ -e node_modules/playwright ]; then controle "navigateur" node --test tests/e2e/*.test.mjs
    else manque "navigateur" "npm ci && npx playwright install chromium"; fi
fi
[ "$echecs" -eq 0 ] && echo "TOUT EST VERT" || echo "$echecs contrôle(s) en échec ou non exécuté(s)"
exit "$((echecs > 0))"
