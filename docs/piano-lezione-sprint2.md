# 🚀 Piano Operativo di Lezione — Avvio Sprint 2 (Classe 5ITB)
**Materia:** Gestione Progetto e Organizzazione d'Impresa (GPOI) — Laboratorio ICT  
**Progetto:** Portale Web Monte Nevegal  
**Periodo:** Dicembre – Metà Gennaio (8 ore di laboratorio)  
**Docente:** Prof. Marco Cassarino (ITP)

---

## 🎯 Obiettivo dello Sprint 2
Passaggio ufficiale allo **Sprint 2: Design System, Dati Strutturati & Immagini**:
* Arricchimento delle pagine con **immagini autentiche** del Monte Nevegal in `img/` (rigorosamente in `kebab-case` minuscolo), incapsulate in `<figure>` e `<figcaption>` con attributi `alt` ricchi di contesto.
* Potenziamento dei **dati strutturati**: tabelle `<table>` accessibili (`<caption>`, `<thead>`, `<tbody>`, `<th scope="col|row">`) e liste di definizione `<dl>` (`<dt>` / `<dd>`).
* Prima **rotazione ufficiale dei ruoli** nei 3 Feature Team (schema 3-4-3).

---

## 🔒 REGOLA D'ORO DI GOVERNANCE (Board Scrumban)

> ⚠️ **AUTORITÀ ESCLUSIVA DELLA BOARD GITHUB:**  
> **SOLO i nuovi Scrum Master in carica per lo Sprint 2 possono modificare, assegnare e spostare le Issue (*To Do* $\rightarrow$ *In Progress* $\rightarrow$ *In Review* $\rightarrow$ *Done*).**
> * Gli Scrum Master uscenti (*Piccoli, Cortina, Curto*) passano il testimone operativo e assumono nuovi ruoli tecnici/editoriali.
> * Nessun merge su `main` senza semaforo verde CI W3C (`✓`) e verifica *zero `<div>` / zero `<span>`*.

---

## 🔄 Nuova Matrice Ruoli — Sprint 2 (Schema 3-4-3)

| Feature Team | Pagina & Branch | Nuovo Scrum Master (Sprint 2) | Altri Componenti & Ruolo Assegnato |
| :--- | :--- | :--- | :--- |
| **Team 1 — Sentieri** | `sentieri.html`<br>`team-1/sentieri` | **Cristian Piccoli** *(SM & QA)* | • **Emanuele Borra** *(Product Specialist)*<br>• **Enrico De Simoi** *(Core Developer)* |
| **Team 2 — Sport** | `sport.html`<br>`team-2/sport` | **Giovanna David** *(SM & Content Lead)* | • **Tommaso Cortina** *(Product Specialist)*<br>• **Luca D'Incau** *(Core Developer)*<br>• **Davide Gaio** *(Core Developer & QA)* |
| **Team 3 — Rifugi** | `rifugi.html`<br>`team-3/rifugi` | **Kevin Curto** *(SM & Content Lead)* | • **Francesco Bonetto** *(Core Developer & QA)*<br>• **Cristina Ye** *(Core Developer & QA)* |

*(Nota: la pagina comune `info.html` è già consolidata su `main`; eventuali miglioramenti grafici o fotografici saranno coordinati collegialmente).*

---

## ⏱️ Scaletta della Prima Lezione di Sprint 2 (120 Minuti)

| Tempo | Fase | Attività Principali |
| :---: | :--- | :--- |
| **0 – 15 min** | **Kick-off & Passaggio di Consegne** | Annuncio rotazione ruoli alla LIM. I nuovi SM (Piccoli, David, Curto) aprono le Issue di Sprint 2 e le spostano in *In Progress*. |
| **15 – 35 min** | **Sprint 2 Planning & Ricerca Media** | Selezione foto reali del Nevegal (sentieri CAI, bike park/piste, rifugi/piatti tipici), rinomina in `kebab-case` in `img/` e progettazione `<dl>`. |
| **35 – 95 min** | **Sviluppo Concorrente nei Team** | Codifica di `<figure>`, `<figcaption>`, `alt` descrittivi, `<dl>` e tabelle dati complete nel rispetto di HTML5 puro. |
| **95 – 110 min** | **Quality Gate & Commit** | Controllo locale anti-div (`grep -rnE '<(div|span)' *.html`), verifica `width`/`height` sulle immagini e push sui branch `feature/*` / `team-X/*`. |
| **110 – 120 min** | **Stand-up Finale** | Verifica rapida di avanzamento con il docente e aggiornamento della bacheca GitHub. |

---

## ✅ Definition of Done (DoD) — Sprint 2

Prima di aprire la Pull Request finale verso `main` a fine Sprint 2, ogni team deve soddisfare tutti i punti:
- [ ] **HTML5 Semantico Puro:** Zero `<div>` e zero `<span>`.
- [ ] **Immagini Conformi:** File salvati in `img/` con nome `kebab-case` minuscolo (no spazi, no accenti, no maiuscole).
- [ ] **Accessibilità Media:** Ogni immagine è dentro `<figure>` con `<figcaption>`, attributi `width`/`height` espliciti e `alt` descrittivo.
- [ ] **Dati Strutturati:** Almeno una lista `<dl>` (`<dt>`/`<dd>`) e una `<table>` completa di `<caption>`, `<thead>`, `<tbody>`, `<th scope="col|row">`.
- [ ] **Pipeline & Report:** CI W3C verde (`✓`) e `Report di Sprint 2` consegnato dallo Scrum Master.
