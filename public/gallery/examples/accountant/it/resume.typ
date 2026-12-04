#set document(
  title: "Giulia Bianchi - Contabile Senior | Contabilità generale e bilancio",
  author: "Giulia Bianchi",
  keywords: "Contabilità e bilancio, Fiscalità e adempimenti, Software gestionali, Analisi e controllo",
  description: "Résumé of Giulia Bianchi",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "it", number-type: "old-style",
)

// paragraph spacing equals the leading, so consecutive paragraphs are stacked
// exactly like lines within one paragraph — parity with the LaTeX template's
// default \parskip of 0pt
#set par(
  leading: 0.57em,
  spacing: 0.57em,
)

#set list(indent: 1em, spacing: 0.57em)
#set enum(indent: 1em, spacing: 0.57em)

// accent color
#let accent-color = black

// A two-row subheading with left/right aligned columns, analogous to the
// \resumeSubheading command in the LaTeX template (a tabular* whose rows are
// one baselineskip (~13.5pt) apart; Typst grid rows size tightly to the text
// metrics (~7.8pt), hence the calibrated row gutter)
#let resume-subheading(left-top, right-top, left-bottom, right-bottom) = grid(
  columns: (1fr, auto),
  align: (left, right),
  row-gutter: 0.57em,
  strong(left-top), right-top,
  emph(left-bottom), emph(right-bottom),
)

// Content padding, analogous to \begin{adjustwidth}{6pt}{6pt}
#let resume-pad(body) = pad(left: 6pt, right: 6pt, body)

// Sections formatting: small caps headings with a full-width rule below,
// analogous to \titleformat{\section} in the LaTeX template
#show heading.where(level: 1): it => {
  set text(size: 12pt, fill: accent-color)
  block(above: 1.75em, below: 0.8em, width: 100%)[
    #v(-0.333em)
    #smallcaps(it.body)
    // pull the rule up to tighten the title-to-rule gap, matching the LaTeX
    // template's 	itlerule placement
    #v(-0.858em)
    #line(length: 100%, stroke: 0.4pt + accent-color)
  ]
}

// header
#align(center)[
#text(size: 2.488em, weight: "bold")[#smallcaps[Giulia Bianchi]] #v(-0.2em)

#text(size: 1.44em)[Contabile Senior | Contabilità generale e bilancio]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 02 8765 4321")[\+39 02 8765 4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:giulia.bianchi@example.it")[giulia\.bianchi\@example\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.giuliabianchi-contabile.it")[https\:\/\/www\.giuliabianchi\-contabile\.it]

Via Giuseppe Mazzini 24, Milano, Lombardia, Italia, 20121

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/giulia-bianchi-contabile")[giulia\-bianchi\-contabile]
]

= Informazioni personali

#resume-pad[
Contabile senior con oltre otto anni di esperienza nella gestione della contabilità generale, nella redazione del bilancio e negli adempimenti fiscali per PMI e studi professionali\.

- Solida conoscenza dei principi contabili nazionali e delle procedure di chiusura mensile e annuale
- Esperienza nella gestione IVA, F24, dichiarazioni dei redditi e rapporti con l\'Agenzia delle Entrate
- Utilizzo quotidiano di gestionali come Zucchetti, TeamSystem e SAP FI, con Excel avanzato
- Attitudine al controllo di gestione, alla reportistica direzionale e al miglioramento dei processi amministrativi
]

= Formazione
#resume-pad[
#resume-subheading[Università Bocconi][#link("https://www.unibocconi.it")[https\:\/\/www\.unibocconi\.it]][Laurea magistrale, Amministrazione, Finanza e Controllo, Punteggio: 110\/110 e lode][2014\-09\-01–2016\-07\-01]
- Approfondimento dei principi contabili nazionali e internazionali
- Partecipazione a laboratori di analisi di bilancio e valutazione d\'azienda
- Tesi sperimentale sulla digitalizzazione dei processi amministrativi nelle PMI
#strong[Corsi]: Contabilità e bilancio, Diritto tributario, Controllo di gestione, Revisione aziendale, Finanza aziendale, Sistemi informativi aziendali

#resume-subheading[Università degli Studi di Padova][#link("https://www.unipd.it")[https\:\/\/www\.unipd\.it]][Laurea triennale, Economia Aziendale, Punteggio: 108\/110][2011\-09\-01–2014\-07\-01]
- Formazione di base in contabilità, bilancio e diritto d\'impresa
- Esperienza di stage presso uno studio contabile locale
- Sviluppo di competenze analitiche e di problem solving
#strong[Corsi]: Ragioneria generale ed applicata, Economia aziendale, Diritto commerciale, Statistica, Matematica finanziaria
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Contabile Senior][#link("https://www.studiomarchetti.it")[https\:\/\/www\.studiomarchetti\.it]][Studio Fiscale Marchetti & Associati][2020\-01\-01–Presente]
- Gestione autonoma della contabilità generale di circa 25 clienti PMI, con chiusure mensili e annuali
- Redazione del bilancio d\'esercizio e dei relativi allegati, nel rispetto dei principi contabili nazionali
- Predisposizione di liquidazioni IVA, F24, dichiarazioni dei redditi e comunicazioni all\'Agenzia delle Entrate
- Supporto al controllo di gestione mediante report periodici su costi, ricavi e marginalità
- Coordinamento di due collaboratori junior e revisione delle loro registrazioni contabili
#strong[Parole chiave]: Contabilità generale, Bilancio d\'esercizio, Fiscalità, Controllo di gestione, Coordinamento

#resume-subheading[Contabile][#link("https://www.tessituralombarda.it")[https\:\/\/www\.tessituralombarda\.it]][Tessitura Lombarda S\.p\.A\.][2016\-09\-01–2019\-12\-31]
- Registrazione di fatture attive e passive, prima nota e riconciliazioni bancarie
- Gestione del ciclo passivo e rapporti con fornitori italiani ed esteri
- Predisposizione di report mensili per la direzione amministrativa
- Supporto alla chiusura del bilancio e agli adempimenti fiscali periodici
- Collaborazione con il revisore esterno durante le verifiche annuali
#strong[Parole chiave]: Prima nota, Riconciliazioni bancarie, Ciclo passivo, IVA, Reportistica
]

= Lingue
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Italiano]: Madrelingua o bilingue], [#strong[Parole chiave]: Madrelingua])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: Business English, IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: Conversazione tecnica])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Contabilità e bilancio]: Esperto], [#strong[Parole chiave]: Contabilità generale, Bilancio d\'esercizio, Chiusure mensili, Partita doppia])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Fiscalità e adempimenti]: Avanzato], [#strong[Parole chiave]: IVA, F24, Dichiarazioni dei redditi, Liquidazioni periodiche])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Software gestionali]: Avanzato], [#strong[Parole chiave]: Zucchetti, TeamSystem, SAP FI, Excel avanzato])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Analisi e controllo]: Intermedio], [#strong[Parole chiave]: Budget e previsioni, Controllo di gestione, Reportistica, Analisi degli scostamenti])
]

= Premi
#resume-pad[
#resume-subheading[Premio Eccellenza Accademica][][Università Bocconi][2016\-10\-01]
Riconoscimento assegnato agli studenti con media particolarmente elevata e risultati eccellenti nel percorso di laurea magistrale\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Abilitazione alla professione di Dottore Commercialista][#link("https://www.odcec.mi.it")[https\:\/\/www\.odcec\.mi\.it]][Ordine dei Dottori Commercialisti e degli Esperti Contabili di Milano][2018\-11\-01]

#resume-subheading[Certificazione Excel Avanzato][#link("https://learn.microsoft.com")[https\:\/\/learn\.microsoft\.com]][Microsoft][2019\-02\-01]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[La digitalizzazione della contabilità nelle PMI italiane][#link("https://www.odcec.mi.it/rivista")[https\:\/\/www\.odcec\.mi\.it\/rivista]][Rivista dei Dottori Commercialisti][2022\-06\-01]
- Analisi dei benefici della digitalizzazione nel ciclo contabile delle PMI
- Approfondimento su strumenti gestionali, controllo interno e conformità fiscale
- Casi studio di aziende manifatturiere lombarde
]

= Progetti
#resume-pad[
#resume-subheading[Digitalizzazione del ciclo passivo][#link("https://www.studiomarchetti.it/progetti")[https\:\/\/www\.studiomarchetti\.it\/progetti]][Progetto di digitalizzazione della contabilità fornitori e del ciclo passivo][2021\-03\-01–2021\-09\-30]
- Mappatura dei processi amministrativi e individuazione delle attività a maggior rischio di errore
- Introduzione di flussi digitali per la registrazione e l\'approvazione delle fatture passive
- Riduzione dei tempi di registrazione e miglioramento della tracciabilità documentale
- Formazione del personale amministrativo sulle nuove procedure
#strong[Parole chiave]: Digitalizzazione, Ciclo passivo, Processi, Formazione
]

= Interessi
#resume-pad[
#strong[Finanza personale]: Investimenti, Risparmio, Mercati finanziari

#strong[Sport]: Running, Sci, Escursionismo
]

= Volontariato
#resume-pad[
#resume-subheading[Mentor fiscale][#link("https://www.aigc.it")[https\:\/\/www\.aigc\.it]][Associazione Italiana Giovani Commercialisti][2021\-09\-01–Presente]
- Supporto a giovani professionisti nella preparazione all\'esame di abilitazione
- Organizzazione di incontri formativi su contabilità, bilancio e adempimenti fiscali
- Orientamento su strumenti digitali e buone pratiche amministrative
]