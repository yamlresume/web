#set document(
  title: "Marta Bianchi - Supply Chain Manager | Pianificazione, Logistica e Sourcing",
  author: "Marta Bianchi",
  keywords: "Pianificazione della domanda, Logistica e Distribuzione, Approvvigionamenti e Sourcing, Sistemi e Analytics",
  description: "Résumé of Marta Bianchi",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Marta Bianchi]] #v(-0.2em)

#text(size: 1.44em)[Supply Chain Manager | Pianificazione, Logistica e Sourcing]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 02 8734 5521")[\+39 02 8734 5521] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:marta.bianchi@example.it")[marta\.bianchi\@example\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.martabianchi.it")[https\:\/\/www\.martabianchi\.it]

Via della Moscova 18, Milano, Lombardia, Italia, 20121

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marta-bianchi-scm")[marta\-bianchi\-scm]
]

= Informazioni personali

#resume-pad[
Supply Chain Manager con oltre 10 anni di esperienza nella pianificazione della domanda, nella gestione degli approvvigionamenti e nell\'ottimizzazione della logistica distributiva\.

- Riduzione dei costi logistici del 18% attraverso la riprogettazione della rete distributiva e la negoziazione dei contratti con i vettori\.
- Gestione di team cross\-funzionali composti da planner, buyer e responsabili di magazzino, con focus su continuità operativa e qualità del servizio\.
- Implementazione di processi S&OP e sistemi ERP per migliorare l\'accuratezza delle previsioni e la visibilità della supply chain\.
- Esperienza consolidata in filiere food, retail e beni di consumo, con attenzione a sostenibilità, resilienza e controllo dei KPI\.
]

= Formazione
#resume-pad[
#resume-subheading[Politecnico di Milano][#link("https://www.polimi.it")[https\:\/\/www\.polimi\.it]][Laurea magistrale, Ingegneria Gestionale, Punteggio: 110\/110 con lode][set 2010–lug 2012]
- Approfondimento delle metodologie di pianificazione, controllo e ottimizzazione dei processi produttivi e logistici\.
- Sviluppo di progetti applicativi su forecasting, gestione delle scorte e misurazione delle performance operative\.
#strong[Corsi]: Gestione della produzione industriale, Logistica e Operations Management, Sistemi informativi aziendali, Economia e organizzazione aziendale, Metodi quantitativi per il management

#resume-subheading[Università degli Studi di Bologna][#link("https://www.unibo.it")[https\:\/\/www\.unibo\.it]][Laurea triennale, Ingegneria Industriale, Punteggio: 108\/110][set 2007–lug 2010]
- Formazione tecnica orientata all\'analisi dei flussi produttivi e alla risoluzione di problemi complessi\.
#strong[Corsi]: Ricerca operativa, Statistica industriale, Tecnologie di produzione, Economia aziendale
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Supply Chain Manager][#link("https://www.lombardialogistica.it")[https\:\/\/www\.lombardialogistica\.it]][Lombardia Logistica Integrata S\.p\.A\.][gen 2021–Presente]
- Definizione della strategia di supply chain per tre stabilimenti e due hub distributivi, con responsabilità su budget di 12 milioni di euro\.
- Coordinamento del processo S&OP mensile insieme a vendite, produzione e acquisti, migliorando l\'accuratezza delle previsioni dal 72% all\'88%\.
- Negoziazione di contratti con fornitori di trasporto e servizi logistici, con una riduzione del costo per spedizione del 14% in due anni\.
- Supervisione di un team di 14 persone e introduzione di dashboard Power BI per il monitoraggio di puntualità, stock e costi\.
- Implementazione di un piano di continuità operativa per mitigare rischi legati a materie prime critiche e capacità dei fornitori\.
#strong[Parole chiave]: S&OP, Cost Reduction, Team Leadership, KPI Management

#resume-subheading[Demand & Supply Planning Manager][#link("https://www.norditaliafood.it")[https\:\/\/www\.norditaliafood\.it]][Norditalia Food Group S\.p\.A\.][mar 2017–dic 2020]
- Gestione della pianificazione della domanda per un portafoglio di oltre 400 referenze destinate alla grande distribuzione\.
- Riduzione delle scorte obsolete del 22% tramite revisione dei parametri MRP e introduzione di politiche di safety stock dinamiche\.
- Collaborazione con il commerciale per anticipare picchi promozionali e allineare capacità produttiva e approvvigionamenti\.
- Coordinamento di progetti di digitalizzazione della pianificazione con integrazione tra ERP e strumenti di forecasting\.
#strong[Parole chiave]: Demand Planning, Inventory Optimization, MRP, Forecasting

#resume-subheading[Logistics Planner][#link("https://www.adriaticadistribuzione.it")[https\:\/\/www\.adriaticadistribuzione\.it]][Adriatica Distribuzione S\.r\.l\.][set 2012–feb 2017]
- Pianificazione giornaliera dei trasporti nazionali e gestione delle relazioni operative con vettori e magazzini\.
- Monitoraggio dei livelli di servizio e analisi delle cause di ritardo, con miglioramento della puntualità dal 91% al 96%\.
- Supporto all\'ottimizzazione dei percorsi e alla riduzione delle emissioni per consegna attraverso il consolidamento dei carichi\.
- Gestione delle non conformità, dei reclami e delle azioni correttive insieme ai team di customer service e operations\.
#strong[Parole chiave]: Transport Planning, 3PL Management, Customer Service, Continuous Improvement
]

= Lingue
#resume-pad[
#strong[Italiano]: Madrelingua o bilingue

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: IELTS 8\.0, Business English])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: DELF B1])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Pianificazione della domanda]: Esperto], [#strong[Parole chiave]: Forecasting, S&OP, Inventory Planning, MRP, Demand Sensing])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Logistica e Distribuzione]: Avanzato], [#strong[Parole chiave]: Warehouse Management, Transport Planning, Last Mile, 3PL Management])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Approvvigionamenti e Sourcing]: Avanzato], [#strong[Parole chiave]: Negoziazione, Supplier Management, Global Sourcing, Contratti])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistemi e Analytics]: Avanzato], [#strong[Parole chiave]: SAP S\/4HANA, Power BI, Excel avanzato, SQL, Kinaxis])
]

= Premi
#resume-pad[
#resume-subheading[Supply Chain Excellence Award][][Norditalia Food Group S\.p\.A\.][nov 2019]
Riconoscimento per il contributo alla riduzione delle scorte obsolete e al miglioramento del livello di servizio verso la grande distribuzione\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Certified Supply Chain Professional (CSCP)][#link("https://www.ascm.org/certification")[https\:\/\/www\.ascm\.org\/certification]][ASCM][apr 2022]

#resume-subheading[Lean Six Sigma Green Belt][#link("https://www.kpmg.it")[https\:\/\/www\.kpmg\.it]][KPMG Italia][giu 2018]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[Resilienza delle filiere agroalimentari italiane][#link("https://www.logisticamanagement.it")[https\:\/\/www\.logisticamanagement\.it]][Logistica Management][mar 2022]
- Analisi delle principali vulnerabilità nelle filiere food e delle strategie di mitigazione adottate dalle imprese italiane\.
- Approfondimento su diversificazione dei fornitori, visibilità della domanda e pianificazione degli scenari\.
]

= Progetti
#resume-pad[
#resume-subheading[Progetto S&OP Digitale][#link("https://www.lombardialogistica.it/progetti/sop-digitale")[https\:\/\/www\.lombardialogistica\.it\/progetti\/sop\-digitale]][Implementazione di un processo S&OP integrato su SAP IBP\.][gen 2022–ott 2022]
- Mappatura dei processi as\-is e definizione del modello target per domanda, capacità e approvvigionamenti\.
- Introduzione di KPI condivisi e cadenza mensile di revisione tra vendite, operations e finanza\.
- Formazione di 30 utenti chiave e riduzione del tempo di preparazione dei report del 40%\.
#strong[Parole chiave]: S&OP, SAP IBP, Process Design

#resume-subheading[Ottimizzazione rete distributiva Nord Italia][][Ridisegno dei flussi di distribuzione per il canale retail\.][mar 2019–dic 2020]
- Analisi dei costi di trasporto, dei tempi di consegna e della copertura geografica degli hub esistenti\.
- Simulazione di scenari con differenti assetti di magazzino e politiche di spedizione\.
- Riduzione del costo logistico per collo del 12% e miglioramento della puntualità nelle aree periferiche\.
#strong[Parole chiave]: Network Design, Retail, Cost to Serve
]

= Interessi
#resume-pad[
#strong[Sostenibilità]: Economia circolare, Logistica green, Packaging

#strong[Sport]: Running, Vela, Sci
]

= Volontariato
#resume-pad[
#resume-subheading[Volontaria logistica][#link("https://www.bancoalimentare.it")[https\:\/\/www\.bancoalimentare\.it]][Fondazione Banco Alimentare Lombardia][set 2018–Presente]
- Supporto nell\'organizzazione dei flussi di ritiro e distribuzione delle eccedenze alimentari presso enti partner\.
- Collaborazione alla pianificazione dei turni e al monitoraggio delle giacenze durante le campagne di raccolta\.
- Contributo alla formazione dei volontari su sicurezza, tracciabilità e gestione delle scorte\.
]