#!/usr/bin/env bash
# Script di importazione da USB per docente (Sprint 1 - 5ITB)
# Utilizzo: ./scripts/importa-consegna-usb.sh <percorso-cartella-o-file> <numero-team: 1|2|3|4>

CARTELLA="$1"
TEAM="$2"

if [ -z "$CARTELLA" ] || [ -z "$TEAM" ]; then
  echo "Utilizzo: $0 <percorso-cartella-o-file> <team: 1|2|3|4>"
  echo "Esempio:  $0 /Volumes/CHIAVETTA/TEAM-1 1"
  exit 1
fi

case "$TEAM" in
  1)
    BRANCH="team-1/sentieri"
    AUTORE="Cristian Piccoli <scrum-team1@scuola.local>"
    ;;
  2)
    BRANCH="team-2/sport"
    AUTORE="Tommaso Cortina <scrum-team2@scuola.local>"
    ;;
  3)
    BRANCH="team-3/rifugi"
    AUTORE="Kevin Curto <scrum-team3@scuola.local>"
    ;;
  4)
    BRANCH="team-4/info"
    AUTORE="Giovanna David <scrum-team4@scuola.local>"
    ;;
  *)
    echo "❌ Numero team non valido (scegli tra 1, 2, 3, 4)"
    exit 1
    ;;
esac

echo "=========================================================="
echo "📥 IMPORTAZIONE CONSEGNA USB — TEAM $TEAM ($BRANCH)"
echo "Sorgente: $CARTELLA"
echo "=========================================================="

# 1. Validazione preliminare
echo "🔍 Esecuzione audit conformità..."
./scripts/valida-consegna.sh "$CARTELLA"
if [ $? -ne 0 ]; then
  echo "❌ Audit fallito. Consegna non importata."
  exit 1
fi

# 2. Creazione / switch sul branch di team
git checkout "$BRANCH" 2>/dev/null || git checkout -b "$BRANCH"

# 3. Copia dei file
if [ -d "$CARTELLA" ]; then
  cp -r "$CARTELLA"/* .
else
  cp "$CARTELLA" .
fi

# 4. Commit su branch di team
git add *.html img/ 2>/dev/null || true
if git diff --cached --quiet; then
  echo "ℹ️ Nessuna modifica rilevata rispetto al codice già presente."
else
  git commit --author="$AUTORE" -m "feat(team-$TEAM): consegna elaborato Sprint 1 via USB"
  echo "✅ Modifiche registrate sul branch $BRANCH."
fi

# 5. Ritorno su main
git checkout main
echo ""
echo "✨ Importazione completata con successo sul branch $BRANCH!"
echo "Quando pronto per la pubblicazione, esegui: git merge $BRANCH"
echo "=========================================================="
