#set document(
  title: "Giulia Moretti - Avvocato civilista e consulente legale d'impresa",
  author: "Giulia Moretti",
  keywords: "Diritto civile e contrattuale, Diritto societario, Compliance e protezione dati, Negoziazione e mediazione, Strumenti informatici",
  description: "Résumé of Giulia Moretti",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Giulia Moretti]] #v(-0.2em)

#text(size: 1.44em)[Avvocato civilista e consulente legale d\'impresa]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 347 882 4519")[\+39 347 882 4519] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:giulia.moretti@studiolegalemoretti.it")[giulia\.moretti\@studiolegalemoretti\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.studiolegalemoretti.it")[https\:\/\/www\.studiolegalemoretti\.it]

Via Giuseppe Verdi 24, Milano, Lombardia, Italia, 20121

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/giulia-moretti-avvocato")[giulia\-moretti\-avvocato] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/giuliamoretti_leg")[giuliamoretti\_leg]
]

= Informazioni personali

#resume-pad[
Avvocato civilista con oltre 12 anni di esperienza nella consulenza e nel contenzioso per imprese, PMI e privati\.

- Specializzata in diritto societario, contrattualistica commerciale, compliance e operazioni straordinarie, con focus su M&A e due diligence legale\.
- Gestione di controversie civili e commerciali dinanzi al Tribunale e alle Corti d\'Appello, con solida esperienza in mediazione e negoziazione assistita\.
- Iscritta all\'Ordine degli Avvocati di Milano e abilitata al patrocinio in Cassazione\.
- Approccio orientato al risultato, con capacità di coordinare team multidisciplinari e rapporti con clienti nazionali e internazionali\.
]

= Formazione
#resume-pad[
#resume-subheading[Università degli Studi di Milano][#link("https://www.unimi.it")[https\:\/\/www\.unimi\.it]][Laurea magistrale, Giurisprudenza, Punteggio: 110\/110 con lode][ott 2006–lug 2011]
- Formazione giuridica completa con approfondimento del diritto civile, commerciale e processuale\.
- Tesi in diritto societario dedicata alla responsabilità degli amministratori nelle società di capitali\.
- Partecipazione a moot court e attività di ricerca presso il dipartimento di diritto privato\.
#strong[Corsi]: Diritto privato, Diritto commerciale, Diritto processuale civile, Diritto amministrativo, Diritto del lavoro, Diritto internazionale privato

#resume-subheading[Università Commerciale Luigi Bocconi][#link("https://www.unibocconi.it")[https\:\/\/www\.unibocconi\.it]][Laurea magistrale, Diritto Societario e d\'Impresa, Punteggio: 70\/70][set 2012–giu 2013]
- Specializzazione post\-laurea orientata alla consulenza legale d\'impresa\.
- Approfondimento delle operazioni di acquisizione, fusione e ristrutturazione societaria\.
- Analisi di casi pratici su patti parasociali, assemblee e organi sociali\.
#strong[Corsi]: Operazioni straordinarie e M&A, Governance societaria, Diritto dei contratti internazionali, Compliance e responsabilità d\'impresa
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Avvocato Fondatore][#link("https://www.studiolegalemoretti.it")[https\:\/\/www\.studiolegalemoretti\.it]][Studio Legale Moretti & Associati][gen 2018–Presente]
- Fondazione e direzione di uno studio legale boutique dedicato alla consulenza d\'impresa e al contenzioso civile e commerciale\.
- Assistenza continuativa a PMI, società di capitali e gruppi familiari su contratti, governance, compliance e operazioni straordinarie\.
- Coordinamento di un team di tre collaboratori e gestione diretta delle relazioni con clienti nazionali e internazionali\.
- Redazione e negoziazione di contratti commerciali, accordi di partnership, patti parasociali e documentazione societaria\.
- Gestione di procedure di mediazione e negoziazione assistita con esito favorevole in oltre il 70% dei casi\.
#strong[Parole chiave]: Contratti commerciali, Diritto societario, Compliance, M&A, Mediazione, Negoziazione

#resume-subheading[Avvocato Senior][#link("https://www.studiolegalbianchi.it")[https\:\/\/www\.studiolegalbianchi\.it]][Studio Legale Bianchi e Partners][set 2013–dic 2017]
- Consulenza legale per imprese manifatturiere e società di servizi su contrattualistica, diritto societario e compliance\.
- Gestione di contenziosi civili e commerciali, con redazione di atti giudiziari e assistenza in udienza\.
- Partecipazione a due diligence legali per operazioni di acquisizione e cessione di partecipazioni societarie\.
- Supporto alla redazione di modelli organizzativi 231 e adeguamento alla normativa privacy\.
- Formazione interna rivolta a clienti aziendali su contratti, responsabilità e gestione del rischio legale\.
#strong[Parole chiave]: Contenzioso civile, Due diligence, Operazioni straordinarie, Diritto d\'impresa, Pareri legali, Società di capitali

#resume-subheading[Praticante Avvocato][][Tribunale di Milano][set 2011–ago 2013]
- Pratica forense presso la cancelleria civile e affiancamento a magistrati nella gestione del ruolo\.
- Studio di fascicoli processuali, redazione di bozze di provvedimenti e ricerca giurisprudenziale\.
- Assistenza alle udienze civili e supporto nella redazione di atti difensivi\.
- Approfondimento delle dinamiche del processo civile e delle tecniche di redazione degli atti\.
#strong[Parole chiave]: Processo civile, Ricerca giurisprudenziale, Redazione atti, Udienze civili
]

= Lingue
#resume-pad[
#strong[Italiano]: Madrelingua o bilingue

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: IELTS 8\.0])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: DELF B2])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Diritto civile e contrattuale]: Esperto], [#strong[Parole chiave]: Contratti commerciali, Responsabilità civile, Recupero crediti, Contenzioso civile])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Diritto societario]: Esperto], [#strong[Parole chiave]: Governance societaria, Operazioni M&A, Due diligence legale, Patti parasociali])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Compliance e protezione dati]: Avanzato], [#strong[Parole chiave]: GDPR, Modello 231, Antiriciclaggio, Compliance aziendale])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Negoziazione e mediazione]: Avanzato], [#strong[Parole chiave]: Mediazione civile, Negoziazione assistita, Gestione delle crisi])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Strumenti informatici]: Intermedio], [#strong[Parole chiave]: LexisNexis, Microsoft Office, LegalTech])
]

= Premi
#resume-pad[
#resume-subheading[Premio Avvocato dell\'Anno \- Diritto d\'Impresa][][Associazione Italiana Giuristi d\'Impresa][nov 2022]
Riconoscimento conferito per l\'attività di consulenza legale a supporto di PMI e società di capitali, con particolare riguardo alla contrattualistica commerciale e alla governance societaria\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Certificazione UNI 11639 \- Mediatore Civile e Commerciale][#link("https://www.giustizia.it")[https\:\/\/www\.giustizia\.it]][Ministero della Giustizia][mar 2019]

#resume-subheading[Corso di Alta Formazione in Diritto dei Contratti Internazionali][#link("https://www.unibocconi.it")[https\:\/\/www\.unibocconi\.it]][Università Bocconi][giu 2014]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[La responsabilità degli amministratori nelle società di capitali][#link("https://www.giuffre.it")[https\:\/\/www\.giuffre\.it]][Giuffrè Editore][mag 2020]
- Analisi della responsabilità civile e penale degli amministratori nelle società di capitali\.
- Approfondimento degli obblighi di vigilanza e dei rapporti con gli organi sociali\.
- Esame della giurisprudenza nazionale e delle implicazioni pratiche per imprese e consulenti\.
]

= Progetti
#resume-pad[
#resume-subheading[LexLab \- LegalTech per le PMI][#link("https://www.lexlab.it")[https\:\/\/www\.lexlab\.it]][Piattaforma digitale per la gestione contrattuale e la compliance aziendale][gen 2021–dic 2022]
- Ideazione e sviluppo di una piattaforma digitale per supportare le PMI nella gestione dei contratti e degli adempimenti di compliance\.
- Definizione dei flussi legali, dei modelli contrattuali e delle checklist di due diligence\.
- Collaborazione con sviluppatori e consulenti per la creazione di un repository documentale sicuro e tracciabile\.
- Riduzione stimata del 30% dei tempi di gestione contrattuale per i clienti pilota\.
#strong[Parole chiave]: LegalTech, Contratti, Compliance, Automazione
]

= Interessi
#resume-pad[
#strong[Sostenibilità e ESG]: Diritto ambientale, Reporting ESG, Economia circolare

#strong[Vela]: Regate, Navigazione costiera
]

= Volontariato
#resume-pad[
#resume-subheading[Volontario][#link("https://www.sportellolegalequartiere.it")[https\:\/\/www\.sportellolegalequartiere\.it]][Sportello Legale di Quartiere][mar 2015–Presente]
- Offerta di consulenza legale gratuita a persone e famiglie in condizioni di fragilità\.
- Orientamento su diritto di famiglia, contratti di locazione e recupero crediti\.
- Partecipazione a incontri pubblici di educazione legale sul territorio\.
- Collaborazione con associazioni locali per la tutela dei diritti dei consumatori\.
]