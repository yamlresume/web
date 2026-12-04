#set document(
  title: "Marco Bellini - Responsabile Commerciale con 10+ anni di esperienza nella vendita B2B e nella gestione di team ad alte prestazioni",
  author: "Marco Bellini",
  keywords: "Vendita e sviluppo business, Gestione e leadership, CRM e analisi dati, Competenze commerciali",
  description: "Résumé of Marco Bellini",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Marco Bellini]] #v(-0.2em)

#text(size: 1.44em)[Responsabile Commerciale con 10\+ anni di esperienza nella vendita B2B e nella gestione di team ad alte prestazioni]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 02 8765 4321")[\+39 02 8765 4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:marco.bellini@outlook.it")[marco\.bellini\@outlook\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.marcobellini.it")[https\:\/\/www\.marcobellini\.it]

Via Torino 45, Milano, Lombardia, Italia, 20123

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marcobellini-sales")[marcobellini\-sales] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/marcobellini_sales")[marcobellini\_sales]
]

= Informazioni personali

#resume-pad[
Responsabile Commerciale con oltre dieci anni di esperienza nella vendita B2B, nella gestione di team commerciali e nello sviluppo di relazioni con clienti enterprise\. Orientato ai risultati, con solida capacità di pianificazione strategica e negoziazione\.

- Comprovata esperienza nella definizione di piani commerciali, nella gestione di pipeline complesse e nel raggiungimento di obiettivi di fatturato\.
- Leadership di team fino a 12 persone, con focus su coaching, motivazione e sviluppo delle competenze\.
- Padronanza di CRM e strumenti di analisi dati per decisioni commerciali basate su metriche\.
]

= Formazione
#resume-pad[
#resume-subheading[Università Commerciale Luigi Bocconi][#link("https://www.unibocconi.it")[https\:\/\/www\.unibocconi\.it]][Laurea magistrale, Marketing e Management, Punteggio: 108\/110][set 2012–lug 2014]
- Formazione avanzata sulle dinamiche commerciali, sul marketing strategico e sulla gestione delle relazioni con i clienti\.
- Approfondimento di modelli di previsione delle vendite e di analisi della redditività per segmento\.
- Progetti di gruppo dedicati alla definizione di piani commerciali per aziende manifatturiere\.
#strong[Corsi]: Strategie di Marketing, Analisi Finanziaria, Gestione delle Vendite, Comportamento del Consumatore, Business Plan e Imprenditorialità, Metodi Quantitativi per il Marketing

#resume-subheading[Università degli Studi di Padova][#link("https://www.unipd.it")[https\:\/\/www\.unipd\.it]][Laurea triennale, Economia Aziendale, Punteggio: 104\/110][set 2009–lug 2012]
- Solida base in economia aziendale, contabilità e analisi dei mercati\.
- Sviluppo di competenze analitiche e di presentazione attraverso laboratori e casi studio\.
#strong[Corsi]: Economia e Gestione delle Imprese, Ragioneria Generale, Diritto Commerciale, Statistica Aziendale, Marketing
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Responsabile Commerciale][#link("https://www.tecnosoluzioni.it")[https\:\/\/www\.tecnosoluzioni\.it]][TecnoSoluzioni S\.p\.A\.][gen 2021–Presente]
- Guida di un team di 12 professionisti distribuiti su tre aree geografiche, con responsabilità diretta su obiettivi di fatturato e margine\.
- Definizione del piano commerciale annuale e trimestrale, con focus su clienti enterprise, canali indiretti e sviluppo di nuove opportunità\.
- Crescita del fatturato del 28% in due anni attraverso una revisione del modello di vendita e una maggiore disciplina sulla pipeline\.
- Implementazione di Salesforce e di reportistica settimanale per migliorare previsioni, copertura e qualità delle trattative\.
- Gestione delle negoziazioni con clienti strategici, coordinamento di pre\-vendita, legale e operations per contratti complessi\.
#strong[Parole chiave]: Vendita B2B, Gestione team, Pianificazione commerciale, CRM, Negoziazione

#resume-subheading[Key Account Manager][#link("https://www.nexaindustrie.it")[https\:\/\/www\.nexaindustrie\.it]][Nexa Industrie S\.r\.l\.][set 2017–dic 2020]
- Gestione di un portafoglio di 45 clienti industriali, con responsabilità su sviluppo, fidelizzazione e redditività\.
- Raggiungimento del 115% degli obiettivi annuali grazie a un approccio consulenziale e a una pianificazione accurata delle visite\.
- Coordinamento delle attività di pre\-vendita e post\-vendita con team tecnici e customer service\.
- Introduzione di reportistica CRM mensile per monitorare pipeline, marginalità e rischio di abbandono\.
- Partecipazione a fiere di settore e sviluppo di nuove opportunità commerciali in Italia e all\'estero\.
#strong[Parole chiave]: Key account, Clienti industriali, Sviluppo business, Fidelizzazione, CRM

#resume-subheading[Specialista Vendite][#link("https://www.gruppomercurio.it")[https\:\/\/www\.gruppomercurio\.it]][Gruppo Mercurio][set 2014–ago 2017]
- Sviluppo di nuovi contatti commerciali e gestione del ciclo di vendita per piccole e medie imprese\.
- Supporto al marketing nelle attività di lead generation, fiere ed eventi dedicati ai clienti\.
- Gestione di trattative fino a 80\.000 euro e coordinamento delle fasi di offerta e chiusura\.
- Crescita progressiva verso responsabilità di gestione di un piccolo team e di clienti chiave\.
#strong[Parole chiave]: Vendita, Lead generation, Trattative, PMI
]

= Lingue
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Italiano]: Madrelingua o bilingue], [#strong[Parole chiave]: Madrelingua])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: C1, Business English])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: B1, Francese commerciale])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Vendita e sviluppo business]: Esperto], [#strong[Parole chiave]: Vendita B2B, Sviluppo clienti, Gestione trattative, Chiusura vendite, Upselling, Cross\-selling])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestione e leadership]: Avanzato], [#strong[Parole chiave]: Gestione team, Coaching, Pianificazione, KPI, Obiettivi di vendita, Gestione del cambiamento])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[CRM e analisi dati]: Avanzato], [#strong[Parole chiave]: Salesforce, HubSpot, Power BI, Excel avanzato, Previsione vendite, Analisi pipeline])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Competenze commerciali]: Avanzato], [#strong[Parole chiave]: Negoziazione, Presentazioni, Gestione clienti, Budget, Pricing, Retail])
]

= Premi
#resume-pad[
#resume-subheading[Premio Venditore dell\'Anno][][TecnoSoluzioni S\.p\.A\.][dic 2023]
Riconoscimento assegnato per il superamento del 130% degli obiettivi annuali e per la leadership dimostrata nella riorganizzazione del team commerciale\.

#resume-subheading[Eccellenza Key Account][][Nexa Industrie S\.r\.l\.][nov 2019]
Premio per la gestione del cliente strategico con il maggior margine del portafoglio e per la crescita del 22% delle vendite nel segmento industriale\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Salesforce Certified Sales Professional][#link("https://trailhead.salesforce.com/it/credentials")[https\:\/\/trailhead\.salesforce\.com\/it\/credentials]][Salesforce][giu 2022]

#resume-subheading[HubSpot Inbound Sales Certification][#link("https://academy.hubspot.com/courses/inbound-sales")[https\:\/\/academy\.hubspot\.com\/courses\/inbound\-sales]][HubSpot Academy][mar 2021]

#resume-subheading[Programma Leadership Commerciale][#link("https://www.sdabocconi.it")[https\:\/\/www\.sdabocconi\.it]][SDA Bocconi][ott 2020]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[Vendita consulenziale\: costruire fiducia nel B2B][#link("https://www.salesmanagementitalia.it/articoli/vendita-consulenziale-b2b")[https\:\/\/www\.salesmanagementitalia\.it\/articoli\/vendita\-consulenziale\-b2b]][Sales Management Italia][mar 2023]
- Articolo dedicato ai modelli di vendita consulenziale e alla costruzione di relazioni di lungo periodo con i clienti\.
- Analisi di casi aziendali italiani nel settore industriale e dei servizi\.
- Suggerimenti pratici su pipeline management, ascolto attivo e negoziazione basata sul valore\.
]

= Referenze
#resume-pad[
#resume-subheading[Dott\.ssa Elena Conti][Direttrice Generale, TecnoSoluzioni S\.p\.A\.][elena\.conti\@tecnosoluzioni\.it][\+39 02 5555 1234]
Marco ha guidato il team commerciale con equilibrio e forte orientamento ai risultati, contribuendo in modo determinante alla crescita del fatturato e al rafforzamento delle relazioni con i clienti strategici\.
]

= Progetti
#resume-pad[
#resume-subheading[Programma Clienti Strategici][#link("https://www.tecnosoluzioni.it/progetti/clienti-strategici")[https\:\/\/www\.tecnosoluzioni\.it\/progetti\/clienti\-strategici]][Iniziativa per rafforzare la relazione con i 20 clienti a maggior potenziale\.][feb 2022–nov 2023]
- Definizione di un modello di account planning per i clienti strategici, con mappatura degli stakeholder e piani di crescita dedicati\.
- Introduzione di review trimestrali con il management e di indicatori condivisi su fatturato, marginalità e soddisfazione\.
- Aumento del valore medio per cliente del 18% e riduzione del tasso di abbandono nel segmento enterprise\.
#strong[Parole chiave]: Pianificazione account, Clienti enterprise, Fidelizzazione, Valore cliente

#resume-subheading[Retail 4\.0][#link("https://www.nexaindustrie.it/progetti/retail-4-0")[https\:\/\/www\.nexaindustrie\.it\/progetti\/retail\-4\-0]][Progetto di digitalizzazione della rete vendita per migliorare il presidio del territorio\.][mar 2018–dic 2019]
- Coordinamento del rollout di strumenti digitali per la forza vendita e per la raccolta strutturata dei dati di visita\.
- Formazione di 40 agenti su utilizzo del CRM, pianificazione delle attività e analisi delle opportunità\.
- Incremento della copertura del territorio e miglioramento della qualità della reportistica commerciale\.
#strong[Parole chiave]: Digital sales, Formazione, Retail, Territorio
]

= Interessi
#resume-pad[
#strong[Tennis]: Singolare, Doppio, Tornei amatoriali

#strong[Vela]: Regate, Cabotaggio

#strong[Lettura]: Saggistica, Economia, Biografie
]

= Volontariato
#resume-pad[
#resume-subheading[Mentor di imprenditorialità][#link("https://www.juniorachievement.it")[https\:\/\/www\.juniorachievement\.it]][Junior Achievement Italia][set 2019–Presente]
- Mentoring per studenti delle scuole superiori nello sviluppo di idee imprenditoriali e mini\-imprese\.
- Supporto nella definizione del business plan, nella presentazione del progetto e nella valutazione dei risultati\.
- Partecipazione a giurie locali e a incontri di orientamento dedicati alle competenze commerciali\.
]