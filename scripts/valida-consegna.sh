#!/usr/bin/env bash
# Script di collaudo rapido consegne USB (Sprint 1 - 5ITB)
# Utilizzo: ./scripts/valida-consegna.sh [percorso-file-o-cartella]

TARGET="${1:-consegne-usb}"
ERRORI=0
WARNINGS=0

echo "=========================================================="
echo "🏔️  AUDIT DI CONFORMITÀ DIDATTICA (Sprint 1 - 5ITB)"
echo "Target ispezionato: $TARGET"
echo "=========================================================="

if [ ! -e "$TARGET" ]; then
  echo "❌ Percorso non trovato: $TARGET"
  exit 1
fi

# Se è una directory, trova tutti i file .html
if [ -d "$TARGET" ]; then
  FILES=$(find "$TARGET" -name "*.html" -type f)
else
  FILES="$TARGET"
fi

if [ -z "$FILES" ]; then
  echo "⚠️ Nessun file HTML trovato in $TARGET."
  exit 0
fi

for f in $FILES; do
  echo ""
  echo "📄 Esame file: $f"
  echo "----------------------------------------------------------"

  # 1. Controllo Tassativo Anti-<div> e Anti-<span> (-1.5 pt per violazione)
  DIV_SPAN_COUNT=$(grep -rnE '<(div|span)([[:space:]>])' "$f" | wc -l | tr -d ' ')
  if [ "$DIV_SPAN_COUNT" -gt 0 ]; then
    echo "  ❌ ERRORE CRITICO: Trovati $DIV_SPAN_COUNT tag <div> o <span>!"
    grep -rnE '<(div|span)([[:space:]>])' "$f" | head -n 5 | sed 's/^/     /'
    ERRORI=$((ERRORI + 1))
  else
    echo "  ✅ HTML5 Semantico Puro: ZERO <div> e ZERO <span>."
  fi

  # 2. Controllo Tabelle Accessibili (caption e scope)
  TABLE_COUNT=$(grep -i '<table' "$f" | wc -l | tr -d ' ')
  if [ "$TABLE_COUNT" -gt 0 ]; then
    CAPTION_COUNT=$(grep -i '<caption' "$f" | wc -l | tr -d ' ')
    SCOPE_COUNT=$(grep -i 'scope=' "$f" | wc -l | tr -d ' ')
    if [ "$CAPTION_COUNT" -ge "$TABLE_COUNT" ] && [ "$SCOPE_COUNT" -gt 0 ]; then
      echo "  ✅ Tabelle accessibili: presente <caption> ($CAPTION_COUNT) e attributi scope ($SCOPE_COUNT)."
    else
      echo "  ⚠️ ATTENZIONE TABELLE: Manca <caption> o attributo scope='col/row'."
      WARNINGS=$((WARNINGS + 1))
    fi
  else
    echo "  ℹ️ Nessuna tabella presente nel file."
  fi

  # 3. Controllo Immagini (alt text e kebab-case)
  IMG_COUNT=$(grep -i '<img' "$f" | wc -l | tr -d ' ')
  if [ "$IMG_COUNT" -gt 0 ]; then
    MISSING_ALT=$(grep -i '<img' "$f" | grep -iv 'alt=' | wc -l | tr -d ' ')
    if [ "$MISSING_ALT" -gt 0 ]; then
      echo "  ❌ ACCESSIBILITÀ: Trovate $MISSING_ALT immagini senza attributo alt!"
      ERRORI=$((ERRORI + 1))
    else
      echo "  ✅ Immagini accessibili: tutte le immagini ($IMG_COUNT) hanno attributo alt."
    fi
  fi

  # 4. Controllo Lorem Ipsum (-1.0 pt)
  LOREM_COUNT=$(grep -inE '(lorem ipsum|dolor sit amet)' "$f" | wc -l | tr -d ' ')
  if [ "$LOREM_COUNT" -gt 0 ]; then
    echo "  ❌ TESTO FANTOCCIO: Trovato 'Lorem Ipsum' nel testo!"
    ERRORI=$((ERRORI + 1))
  else
    echo "  ✅ Contenuti reali: nessun testo 'Lorem Ipsum' rilevato."
  fi

  # 5. Skip link di accessibilità
  if grep -q 'class="salto-contenuto"' "$f" || grep -q 'href="#contenuto-principale"' "$f"; then
    echo "  ✅ Accessibilità tastiera: skip-link presente."
  else
    echo "  ⚠️ ACCESSIBILITÀ: Skip-link al contenuto principale assente."
    WARNINGS=$((WARNINGS + 1))
  fi

done

echo ""
echo "=========================================================="
if [ "$ERRORI" -eq 0 ]; then
  echo "🎉 ESITO AUDIT: SUPERATO CON SUCCESSO! (Errori: 0, Avvisi: $WARNINGS)"
  echo "Il lavoro soddisfa i vincoli architetturali dello Sprint 1."
else
  echo "🚨 ESITO AUDIT: RESPINTI REQUISITI DOD (Errori bloccanti: $ERRORI, Avvisi: $WARNINGS)"
  echo "Richiedere correzione immediata prima di registrare la consegna."
fi
echo "=========================================================="
