#!/usr/bin/env bash
# Vérifie qu'aucune donnée personnelle n'est sur le point d'être publiée.
# Usage : scripts/check-privacy.sh            (fichiers suivis par git + fichiers indexés)
#         scripts/check-privacy.sh --staged   (uniquement les fichiers du prochain commit)
# Mots personnels : listez-les, un par ligne, dans .privacy-words (fichier ignoré par git,
# donc jamais publié). Ex. votre prénom, celui de vos proches, votre ville, votre adresse.
# Une ligne qui commence par ! est une exception autorisée (ex. !MonPseudoGitHub).
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 2

if [ "${1:-}" = "--staged" ]; then
  mapfile -t FILES < <(git diff --cached --name-only --diff-filter=ACMR)
else
  mapfile -t FILES < <({ git ls-files; git diff --cached --name-only --diff-filter=ACMR; } | sort -u)
fi

fail=0
report(){ echo "❌ $1"; fail=1; }

# 1. Aucun export de données (sauvegarde .json, base, etc.)
for f in "${FILES[@]}"; do
  [ -f "$f" ] || continue
  case "$f" in
    *.json|*.sqlite|*.db|*.csv) report "fichier de données interdit : $f" ;;
  esac
done

# Fichiers texte à analyser (la bibliothèque pdf.js tierce et les images sont exclues)
TEXT=()
for f in "${FILES[@]}"; do
  [ -f "$f" ] || continue
  case "$f" in pdfjs/*|*.png|*.jpg|*.jpeg|*.gif|*.webp|*.ico|scripts/check-privacy.sh) continue ;; esac
  TEXT+=("$f")
done
[ ${#TEXT[@]} -eq 0 ] && { echo "✅ Rien à vérifier."; exit 0; }

scan(){ # $1 = description, $2 = regex (grep -E), $3 = exceptions (regex, optionnel)
  local out
  out=$(grep -n -I -E -i -- "$2" "${TEXT[@]}" 2>/dev/null | { if [ -n "${3:-}" ]; then grep -v -i -E -- "$3"; else cat; fi; })
  if [ -n "$out" ]; then report "$1 :"; echo "$out" | head -20 | sed 's/^/     /'; fi
}

# 2. Adresses e-mail (sauf adresses génériques d'exemple / noreply GitHub)
scan "adresse e-mail" '[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}' '@(example\.(com|org)|users\.noreply\.github\.com)'
# 3. Liens de partage ou d'artifact claude.ai
scan "lien claude.ai (artifact ou partage)" 'claude\.ai/(artifact|public|share|chat|project)s?/'
# 4. Identifiants de type UUID
scan "identifiant UUID" '[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}'
# 5. Numéros de téléphone français
scan "numéro de téléphone" '(\+33 ?|\b0)[1-9]([ .-]?[0-9]{2}){4}\b'
# 6. Jetons et clés d'API
scan "clé ou jeton" '(sk-ant-|ghp_|github_pat_|AKIA[0-9A-Z]{16}|eyJ[a-zA-Z0-9_-]{20,}\.)'

# 7. Mots personnels (liste locale, jamais publiée)
if [ -f .privacy-words ]; then
  ALLOW=()
  while IFS= read -r w; do
    w="${w%%#*}"; w="$(echo "$w" | xargs)"
    case "$w" in '!'?*) ALLOW+=("${w#!}") ;; esac
  done < .privacy-words
  strip_allowed(){ # retire les exceptions de chaque ligne avant la recherche
    local line="$1" a
    for a in "${ALLOW[@]+"${ALLOW[@]}"}"; do line=$(printf '%s' "$line" | sed "s/$(printf '%s' "$a" | sed 's/[][\\/.*^$]/\\&/g')//Ig"); done
    printf '%s' "$line"
  }
  while IFS= read -r w; do
    w="${w%%#*}"; w="$(echo "$w" | xargs)"; [ -z "$w" ] && continue
    case "$w" in '!'*) continue ;; esac
    out=$(grep -n -I -i -F -- "$w" "${TEXT[@]}" 2>/dev/null | while IFS= read -r l; do
      strip_allowed "$l" | grep -q -i -F -- "$w" && printf '%s\n' "$l"; done)
    [ -n "$out" ] && { report "mot personnel trouvé (voir .privacy-words) :"; echo "$out" | head -10 | sed 's/^/     /'; }
  done < .privacy-words
else
  echo "ℹ️  Pas de fichier .privacy-words : seules les vérifications génériques sont faites."
fi

if [ $fail -ne 0 ]; then
  echo; echo "Publication bloquée : retirez ces éléments avant de committer."; exit 1
fi
echo "✅ Aucune donnée personnelle détectée."
