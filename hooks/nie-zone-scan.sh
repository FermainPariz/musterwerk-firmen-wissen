#!/usr/bin/env bash
# Gemeinsamer Nie-Zonen-Scanner: EINE Quelle für lokalen Hook UND CI (keine Drift).
# Aufruf:
#   hooks/nie-zone-scan.sh staged            # gestagte Änderungen (pre-commit)
#   hooks/nie-zone-scan.sh range <base-sha>  # Diff base..HEAD (CI)
# Exit 0 = sauber, 1 = blockiert.
#
# Ehrlichkeit: Keyword-Erkennung ist ein Netz gegen Versehen, kein Schutz gegen einen
# entschlossenen Insider. Zweite Linie: CODEOWNERS-Review der Regel-Zone + Festplatten-
# verschlüsselung + private Repos. Secret-Muster gelten überall; ein echtes Secret in
# einer Zeile mit  nie-zone:allow  wird weiterhin geblockt (nur der Marker wird entfernt).

set -u
modus="${1:-staged}"; base="${2:-}"
ROT=$'\033[0;31m'; GELB=$'\033[0;33m'; GRUEN=$'\033[0;32m'; AUS=$'\033[0m'
fehler=0
melde() { echo "${ROT}BLOCKIERT:${AUS} $1" >&2; fehler=1; }

if [ "$modus" = "staged" ]; then
  dateien=$(git diff --cached --name-only --diff-filter=ACM)
  hole() { git diff --cached --diff-filter=ACM -U0 -- "$1" | grep '^+' | grep -v '^+++'; }
else
  [ -z "$base" ] && base=$(git rev-parse HEAD~1 2>/dev/null || git hash-object -t tree /dev/null)
  dateien=$(git diff --name-only --diff-filter=ACM "$base" HEAD)
  hole() { git diff -U0 "$base" HEAD -- "$1" | grep '^+' | grep -v '^+++'; }
fi
[ -z "$dateien" ] && { echo "${GRUEN}Nie-Zonen-Check ok (nichts zu prüfen).${AUS}" >&2; exit 0; }

# Regel-Dokumentation: hier sind WEICHE PII-Begriffe legitim (sie erklären die Regel).
# Secret-Muster und strukturierte PII-Formate gelten trotzdem auch hier.
ist_doku() {
  case "$1" in
    AGENTS.md|CLAUDE.md|README.md|INSTALL.md|glossar.md|.gitignore) return 0 ;;
    handbook/*|hooks/*|.github/*|vorlagen/*|decisions/*|KURZANLEITUNG.md) return 0 ;;
    *) return 1 ;;
  esac
}

# nie-zone:allow: nur den Marker aus der Zeile schneiden, NICHT die ganze Zeile
# entfernen (sonst schmuggelt der Marker ein echtes Secret auf derselben Zeile durch).
entmarke() { sed 's/nie-zone:allow//g'; }

# --- Secret-Muster (gehärtet): gelten ÜBERALL ---
SECRETS=(
  'gh[pousr]_[A-Za-z0-9]{30,}::GitHub-Token'
  'github_pat_[A-Za-z0-9_]{40,}::GitHub Fine-grained PAT'
  'sk-[A-Za-z0-9_-]{20,}::API-Key (sk-)'
  'sk_live_[A-Za-z0-9]{20,}::Stripe Secret Key (live)'
  'rk_live_[A-Za-z0-9]{20,}::Stripe Restricted Key'
  'AKIA[0-9A-Z]{16}::AWS-Access-Key'
  'AIza[0-9A-Za-z_-]{30,}::Google-API-Key'
  'xox[baprs]-[0-9A-Za-z-]{10,}::Slack-Token'
  'BEGIN [A-Z ]*PRIVATE KEY::Privater Schlüssel'
  'eyJ[A-Za-z0-9_-]{15,}\.[A-Za-z0-9_-]{15,}\.::JWT-Token'
  '[a-z][a-z0-9+.-]*://[^/:@[:space:]]+:[^/@[:space:]]{3,}@::Connection-String mit Passwort'
  '(password|passwort|passwd|secret|api[_-]?key|token|client[_-]?secret)[[:space:]]*[:=][[:space:]]*["'"'"']?[^[:space:]"'"'"']{8,}::Passwort/Key-Zuweisung'
)

# --- Strukturierte PII-Formate: gelten ÜBERALL (erscheinen nie legitim in Doku) ---
PII_FORMAT=(
  '\b[0-9]{2}[[:space:]]?[0-9]{6}[[:space:]]?[A-Z][[:space:]]?[0-9]{3}\b::Sozialversicherungsnummer'
  '\bDE[0-9]{20}\b::IBAN (DE)'
)

# --- Weiche PII-Begriffe: nur in ARBEITS-Inhalten (nicht in Regel-Doku) ---
PII_BEGRIFF='gehalt|gehält|gehäl|lohnabrechnung|jahresgehalt|monatsgehalt|gehaltsabrechnung|krankmeldung|krankschreibung|arztbrief|diagnose|bewerbungsunterlagen|lebenslauf|kündigungsschreiben|abmahnung|schwerbehind|steuer-?id'

pruef_liste() {
  local inhalt="$1" datei="$2"; shift 2
  local eintrag muster name treffer
  for eintrag in "$@"; do
    muster="${eintrag%%::*}"; name="${eintrag##*::}"
    treffer=$(printf '%s\n' "$inhalt" | entmarke | grep -nE -- "$muster" | head -2)
    [ -n "$treffer" ] && { melde "$name in $datei:"; printf '%s\n' "$treffer" | sed 's/^/    /' >&2; }
  done
}

for f in $dateien; do
  case "$f" in
    *.env|*.env.*|*.pem|*.key|*.p12|*.pfx) melde "Secret-/Schlüsseldatei gehört nicht ins Repo: $f"; continue ;;
    *.xlsx|*.pptx|*.docx) melde "Lebende Office-Datei gehört nach SharePoint/M365, nicht ins Git: $f"; continue ;;
  esac
  inhalt=$(hole "$f"); [ -z "$inhalt" ] && continue
  pruef_liste "$inhalt" "$f" "${SECRETS[@]}"
  pruef_liste "$inhalt" "$f" "${PII_FORMAT[@]}"
  if ! ist_doku "$f"; then
    treffer=$(printf '%s\n' "$inhalt" | entmarke | grep -inE "($PII_BEGRIFF)" | head -2)
    [ -n "$treffer" ] && { melde "Nie-Zone: personenbezogener Begriff (Zone 3) in $f:"; printf '%s\n' "$treffer" | sed 's/^/    /' >&2; }
  fi
done

if [ "$fehler" -ne 0 ]; then
  echo "" >&2
  echo "${ROT}Nie-Zonen-Schutz hat angeschlagen.${AUS} Das gehört nicht in dieses Repo." >&2
  echo "Fehlalarm? Beispiel-Zeile mit  nie-zone:allow  markieren (wirkt nur für weiche Begriffe), sonst git commit --no-verify (lokal; CI prüft erneut)." >&2
  exit 1
fi
echo "${GRUEN}Nie-Zonen-Check ok.${AUS}" >&2
exit 0
