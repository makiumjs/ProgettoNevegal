# 📦 Passo 2 — Piano Straordinario di Consegna tramite Pendrive (Sprint 1)

**Docente:** Prof. Marco Cassarino (ITP) | **Classe:** 5ITB (GPOI)  
**Motivo:** A causa del blocco temporaneo sul server/push GitHub (errore `403`), la consegna del **Passo 2 (Integrazione & Allineamento Sprint 1)** avviene oggi **in aula tramite pendrive** consegnata direttamente al docente.

---

## 🎯 Cosa Consegnare sulla Pendrive (Per Ogni Team)

Ogni Feature Team deve preparare **una singola cartella** nominata `team-X/` (es. `team-1/`, `team-2/`, `team-3/`) contenente **esclusivamente**:

1. **La pagina HTML del team** (`sentieri.html`, `sport.html` oppure `rifugi.html`).
2. **Eventuali nuove immagini** usate nella pagina, dentro una sottocartella `img/` con nomi in **`kebab-case` minuscolo** (es. `rifugio-bristot.jpg`, *no spazi, no maiuscole*).
3. **Il Report di Sprint 1 compilato** dallo Scrum Master:
   * File: `report-sprint1-teamX.md` (partendo dal modello `docs/templates/template-report-sprint.md`).

> ⚠️ **Regola di Quality Gate prima di copiare sulla chiavetta:**
> * **Zero `<div>` e zero `<span>`** (HTML5 Semantico Puro).
> * **Zero *lorem ipsum*** (solo dati reali del Monte Nevegal).
> * **Tabelle accessibili:** presenti `<caption>`, `<thead>`, `<tbody>`, `<th scope="col">` e `<th scope="row">`.
> * **Link e asset funzionanti:** niente collegamenti a file inesistenti o in camelCase (es. `colVisentin.html` $\rightarrow$ evitare o usare `kebab-case`).

---

## 👥 Cosa Deve Contenere la Consegna di Oggi per Team

### 🏔️ Team 1 — `sentieri.html`
* **Componenti:** Cristian Piccoli *(SM)*, Emanuele Borra, Enrico De Simoi.
* **Da consegnare su pendrive:**
  * `sentieri.html` **già unificato** (tabella dislivelli CAI di Borra + schede percorsi di De Simoi senza link rotti a file inesistenti).
  * `report-sprint1-team1.md` compilato da **Cristian Piccoli**.

### ⛷️ Team 2 — `sport.html`
* **Componenti:** Tommaso Cortina *(SM)*, Giovanna David *(Product & Content Lead)*, Davide Gaio, Luca D'Incau.
* **Da consegnare su pendrive:**
  * `sport.html` completo di sezioni `<section>` su Bike Park/Downhill e Sci Alpino/Ciaspole + tabella tariffe e noleggio accessibile (`<caption>`, `scope`).
  * `report-sprint1-team2.md` compilato da **Tommaso Cortina** con **Giovanna David**.

### 🧀 Team 3 — `rifugi.html`
* **Componenti:** Kevin Curto *(SM)*, Francesco Bonetto, Cristina Ye *(Lead Dev & QA)*.
* **Da consegnare su pendrive:**
  * `rifugi.html` con schede `<article>` su rifugi/malghe e sapori tipici (`<address>`, `<time>`) + tabella aperture stagionali e posti letto accessibile.
  * `report-sprint1-team3.md` compilato da **Kevin Curto**.

---

## ℹ️ Nota su `info.html` (Completata)
* La pagina `info.html` realizzata da **Cristina Ye** e **Giovanna David** è **già consolidata su `main`** e l'**Issue #4 è chiusa come *Done***. Non serve consegnare nulla su pendrive per `info.html`.

---

## 🛠️ Flusso di Importazione Docente (Post-Consegna in Aula)

Appena ricevute le cartelle dalla pendrive, il docente importa ogni consegna nel rispettivo branch di team già allineato su GitHub:

1. Copia i file del Team `X` sul branch `team-X/<pagina>`.
2. Esegue la verifica automatica locale:
   ```bash
   python3 /Users/marco/.gemini/config/skills/controllo-5itb/scripts/check_5itb.py --repo .
   ```
3. Esegue `commit` e `push` sul branch `team-X/<pagina>` per attivare la pipeline CI W3C (`w3c-validator.yml`).
4. A semaforo verde (`✓`), esegue il merge su `main` e chiude le Issue #1, #2, #3 come **Done**.
