#!/usr/bin/env bash
# Garde-fou de ce dépôt PUBLIC : refuse tout ce qui ressemble à une donnée sensible.
#   scripts/check-secrets.sh            -> tous les fichiers suivis + historique des auteurs
#   scripts/check-secrets.sh --staged   -> fichiers indexés (hook pre-commit)
# En cas de faux positif, reformulez le texte : il n'y a volontairement pas de liste d'exceptions par fichier.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)"

if [[ "${1:-}" == "--staged" ]]; then
  mapfile -t FILES < <(git diff --cached --name-only --diff-filter=ACMR)
else
  mapfile -t FILES < <(git ls-files)
fi

PATTERNS=(
  'sk-(ant-|admin-|proj-)?[A-Za-z0-9_-]{16,}'          # clés Anthropic / OpenAI
  'gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}'
  'xox[abposr]-[A-Za-z0-9-]{10,}'                       # Slack
  'AKIA[0-9A-Z]{16}|ASIA[0-9A-Z]{16}'                   # AWS
  'AIza[0-9A-Za-z_-]{30,}'                              # Google
  'tm[kcsr]_[A-Za-z0-9_-]{12,}'                         # identifiants TwinMemory (clés, clients, secrets, refresh)
  'eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.'         # JWT
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'
  '(password|passwd|mot de passe|mdp|secret|api[_-]?key|token)[[:space:]]*[:=][[:space:]]*[^[:space:]<{$]{4,}'
  '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'      # aucune adresse e-mail dans les fichiers
  '\b([0-9]{1,3}\.){3}[0-9]{1,3}\b'                     # aucune adresse IPv4
  '\b[0-9a-fA-F]{1,4}(:[0-9a-fA-F]{0,4}){4,7}\b'        # aucune adresse IPv6
  '(^|[^a-z])(dev|staging|preprod|recette|test|int|internal)\.([a-z0-9-]+\.)+(com|fr|io|net|app|dev|cloud)'   # hôtes non publics
  'localhost|127\.0\.0\.1|/home/|/root/|/etc/|C:\\\\Users'
)

fail=0
for f in "${FILES[@]}"; do
  [[ -f "$f" ]] || continue
  [[ "$f" == "scripts/check-secrets.sh" ]] && continue   # ce fichier contient les motifs eux-mêmes
  file --mime "$f" | grep -q 'charset=binary' && { echo "✗ $f : fichier binaire refusé (seuls textes et SVG)"; fail=1; continue; }
  for p in "${PATTERNS[@]}"; do
    if hits=$(grep -nEi -- "$p" "$f"); then
      while IFS= read -r h; do echo "✗ $f:${h%%:*} : motif sensible ($p)"; done <<< "$hits"
      fail=1
    fi
  done
done

if [[ "${1:-}" != "--staged" ]]; then
  # Auteurs et messages de commit : seules des adresses neutres sont admises
  while IFS= read -r e; do
    [[ -z "$e" ]] && continue
    case "$e" in
      noreply@twinmemory.com|noreply@anthropic.com|*@users.noreply.github.com) ;;
      *) echo "✗ historique : adresse non autorisée dans un commit ($e)"; fail=1 ;;
    esac
  done < <( { git log --format='%ae%n%ce' 2>/dev/null; git log --format='%B' 2>/dev/null | grep -oEi '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'; } | sort -u)
fi

if (( fail )); then echo "Refusé : retirez les éléments ci-dessus (ce dépôt est public)."; exit 1; fi
echo "✓ Aucun élément sensible détecté (${#FILES[@]} fichier(s))."
