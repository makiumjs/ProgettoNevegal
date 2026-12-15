# 📦 Guida Operativa di Consegna — Sprint 2 (Classe 5ITB)

**Progetto:** Portale Web Monte Nevegal (donato alla comunità — target **pubblico giovane**)  
**Scadenza Consegna:** **15 Gennaio 2027** (lavoro autonomo da casa durante le vacanze di Natale)  
**Docente:** Prof. Marco Cassarino (GPOI — Laboratorio ICT)

---

## 📚 1. Quali file leggere in `docs/` per lo Sprint 2

Prima di scrivere codice, ogni studente deve consultare questi documenti (in ordine di priorità):

1. **[`docs/piano-lezione-sprint2.md`](piano-lezione-sprint2.md)** — Contiene la **nuova matrice dei ruoli (schema 3-4-3)**, gli obiettivi tecnici dello Sprint 2 e la **Definition of Done (DoD)** obbligatoria.
2. **[`docs/templates/template-report-sprint.md`](templates/template-report-sprint.md)** — Il modello ufficiale che lo **Scrum Master** deve compilare e consegnare a fine Sprint (15 gennaio).
3. **[`docs/pianificazione-sprint.md`](pianificazione-sprint.md)** — Per verificare la scansione dei 4 Sprint e le regole di valutazione individuale e di team.
4. **[`docs/rubrica-valutazione-gpoi.md`](rubrica-valutazione-gpoi.md)** — Per sapere esattamente su quali criteri (1–10) verrà valutato il lavoro.
5. *(In root)* **[`CONTRIBUTING.md`](../CONTRIBUTING.md)** — Per le regole Git, i nomi dei branch (`team-1/sentieri`, `team-2/sport`, `team-3/rifugi`) e i vincoli HTML5 puro.

---

## 🧭 2. Guida Passo-Passo per lo Scrum Master (Piccoli, David, Curto)

Se sei lo **Scrum Master** di Sprint 2, **non sei solo un programmatore**: sei il responsabile del coordinamento del team e della qualità finale della consegna. Ecco cosa devi fare, punto per punto:

### Fase A — Avvio (Subito, prima delle vacanze)
1. **Apri la tua Issue di Sprint 2 su GitHub** (`#8` Team 1, `#9` Team 2, `#10` Team 3) e leggi il commento con i compiti individuali.
2. **Sposta la card sulla Project Board (Scrumban)** da *To Do* a *In Progress*.
   > ⚠️ **Regola d'oro:** solo lo Scrum Master in carica può spostare le card sulla Board GitHub.
3. **Contatta i tuoi compagni di team** (gruppo WhatsApp/Discord del team) e assicurati che ognuno abbia capito:
   * Su quale branch lavorare (`team-1/sentieri`, `team-2/sport`, `team-3/rifugi`).
   * Qual è il suo compito specifico (vedi Sezione 3).
   * La scadenza interna: **tutto pronto entro il 12–13 gennaio**, così avete 2 giorni per i controlli prima del **15 gennaio**.

### Fase B — Durante le vacanze (Monitoraggio)
1. Chiedi almeno **2 check-in rapidi** ai compagni (es. 28 dicembre e 7 gennaio): *"A che punto siete con foto / tabella / `<dl>`?"*.
2. Se qualcuno è bloccato (es. errore Git o dubbio HTML), aiutalo o segnalalo.

### Fase C — Chiusura & Controllo Qualità (13–14 Gennaio)
Prima di aprire la Pull Request verso `main`, verifica personalmente questi 5 punti sul file HTML del tuo team:
1. **Zero `<div>` e zero `<span>`:** esegui nel terminale:
   ```bash
   grep -rnE '<(div|span)' sentieri.html   # (sostituisci con sport.html o rifugi.html)
   ```
   Il comando non deve restituire **nessuna riga**.
2. **Immagini conformi in `img/`:**
   * Nomi file solo in **`kebab-case` minuscolo** (es. `sentiero-creste-nevegal.jpg`, niente spazi, niente maiuscole, niente accenti).
   * Ogni immagine è dentro `<figure>` con `<figcaption>`, attributi `width` e `height` espliciti e `alt` descrittivo.
3. **Dati strutturati completi:**
   * Almeno una `<table>` con `<caption>`, `<thead>`, `<tbody>` e `<th scope="col">` / `<th scope="row">`.
   * Almeno una lista di definizione `<dl>` con `<dt>` e `<dd>`.
4. **Tono adatto a un pubblico giovane:** testi chiari, diretti, pratici, niente linguaggio burocratico.
5. **Pull Request & CI W3C:**
   * Sposta la card in *In Review* sulla Board.
   * Apri la **Pull Request** dal branch `team-X/...` verso `main`.
   * Controlla che il check automatico **W3C Validator** diventi verde (`✓`). Se è rosso, leggi l'errore nei log di GitHub Actions, fallo correggere e ripusha.
   * Quando è tutto verde, sposta la card in *Done*.

### Fase D — Report di Sprint 2 (Entro il 15 Gennaio)
1. Copia il contenuto di `docs/templates/template-report-sprint.md`.
2. Compilalo indicando cosa ha fatto **ogni singolo componente** del team, eventuali difficoltà incontrate durante le vacanze e il link alla Pull Request.
3. Consegna il Report al docente il **15 gennaio**.

---

## 👥 3. Compiti Dettagliati per Ogni Studente (Consegna 15 Gennaio)

### 🏔️ Team 1 — Sentieri & Trekking (`sentieri.html` | Branch: `team-1/sentieri`)

* **Cristian Piccoli** *(Scrum Master & QA)*
  * Gestisce la Board GitHub (Issue `#8`: *To Do → In Progress → In Review → Done*).
  * Coordina Borra e De Simoi durante le vacanze.
  * Esegue il controllo anti-div (`grep`), verifica `width`/`height` e `kebab-case` delle immagini.
  * Apre la Pull Request verso `main`, verifica la **CI W3C verde (`✓`)** e consegna il **Report di Sprint 2**.
* **Emanuele Borra** *(Product Specialist)*
  * Raccoglie e verifica i dati reali dei sentieri CAI del Nevegal (es. Anello Col Visentin, Sentiero delle Creste).
  * Scrive testi brevi, pratici e coinvolgenti per un **pubblico giovane** (cosa mettere nello zaino, spot panoramici per foto, livello di fatica).
  * Seleziona o scatta **2–3 foto reali** dei sentieri, le salva in `img/` in `kebab-case` minuscolo e prepara `<figcaption>` e attributi `alt` ricchi di contesto.
* **Enrico De Simoi** *(Core Developer)*
  * Codifica in `sentieri.html` la **`<table>` accessibile** comparativa dei percorsi (nome sentiero, segnavia CAI, dislivello, tempo, difficoltà) con `<caption>`, `<thead>`, `<tbody>`, `<th scope="col|row">`.
  * Codifica la **lista `<dl>`** (es. legenda segnavia CAI / equipaggiamento consigliato).
  * Integra le `<figure>` preparate da Borra mantenendo HTML5 semantico puro (**zero `<div>`/`<span>`**).

---

### ⛷️ Team 2 — Sport & Outdoor (`sport.html` | Branch: `team-2/sport`)

* **Giovanna David** *(Scrum Master & Content Lead)*
  * Gestisce la Board GitHub (Issue `#9`: *To Do → In Progress → In Review → Done*) e coordina Cortina, D'Incau e Gaio.
  * Cura il taglio editoriale per un **pubblico giovane** (Bike Park, downhill, sci, snowboard, ciaspolate serali) con linguaggio dinamico e informazioni pratiche immediate.
  * Apre/verifica la PR verso `main` con **CI W3C verde (`✓`)** e consegna il **Report di Sprint 2**.
* **Tommaso Cortina** *(Product Specialist)*
  * Recupera dati reali e aggiornati su piste (es. Coca/Grava), tariffe noleggio attrezzatura e orari impianti.
  * Seleziona **2–3 foto reali** delle attività outdoor del Nevegal, le salva in `img/` in `kebab-case` minuscolo e scrive i relativi `alt` e `<figcaption>`.
* **Luca D'Incau** *(Core Developer)*
  * Sviluppa in `sport.html` la **`<table>` accessibile** con tariffe noleggio / skipass / difficoltà piste (`<caption>`, `<thead>`, `<tbody>`, `<th scope="col|row">`).
  * Realizza la **lista `<dl>`** per i dettagli tecnici delle discipline outdoor (es. livelli Bike Park o attrezzatura richiesta).
* **Davide Gaio** *(Core Developer & QA)*
  * Integra i blocchi `<figure>`/`<figcaption>` con `width`/`height` espliciti.
  * Esegue il controllo qualità: verifica contrasto, navigazione da tastiera, assenza di `<div>`/`<span>` e supporta David nella verifica pre-PR.

---

### 🧀 Team 3 — Rifugi & Sapori (`rifugi.html` | Branch: `team-3/rifugi`)

* **Kevin Curto** *(Scrum Master & Content Lead)*
  * Gestisce in esclusiva la Board GitHub (Issue `#10`: *To Do → In Progress → In Review → Done*) e coordina Bonetto e Ye.
  * Scrive e revisiona i testi di malghe, rifugi (es. Col Visentin, Bristot) e prodotti tipici per un **pubblico giovane** ("dove fermarsi dopo la discesa", "piatti da provare", "fascia di budget").
  * Verifica la PR verso `main` con **CI W3C verde (`✓`)** e consegna il **Report di Sprint 2**.
* **Francesco Bonetto** *(Core Developer & QA)*
  * Codifica in `rifugi.html` la **`<table>` accessibile** con rifugi e malghe (quota, apertura stagionale, posti letto, specialità, contatti) completa di `<caption>`, `<thead>`, `<tbody>`, `<th scope="col|row">`.
  * Esegue la verifica locale anti-div/span e valida la struttura semantica prima della PR.
* **Cristina Ye** *(Core Developer & QA)*
  * Seleziona e ottimizza **2–3 foto reali** di rifugi e piatti tipici in `img/` (`kebab-case` minuscolo).
  * Le integra in `<figure>`/`<figcaption>` con `alt` descrittivi e `width`/`height`.
  * Realizza la **lista `<dl>`** dedicata ai sapori tipici (descrizione di Schiz, Pastin, formaggi d'alpeggio).
