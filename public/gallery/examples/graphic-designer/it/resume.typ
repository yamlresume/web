#set document(
  title: "Giulia Moretti - Graphic Designer senior specializzata in branding e comunicazione visiva",
  author: "Giulia Moretti",
  keywords: "Branding e identità visiva, Design editoriale, Design digitale, Motion e video, Illustrazione",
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

#text(size: 1.44em)[Graphic Designer senior specializzata in branding e comunicazione visiva]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 02 5550 1234")[\+39 02 5550 1234] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:giulia.moretti@example.com")[giulia\.moretti\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.giuliamoretti.design")[https\:\/\/www\.giuliamoretti\.design]

Via Tortona 27, Milano, Lombardia, Italia, 20144

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/giuliamoretti-design")[giuliamoretti\-design] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/giuliamoretti")[giuliamoretti] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.instagram.com/giuliamoretti.design")[giuliamoretti\.design]
]

= Informazioni personali

#resume-pad[
- Graphic designer con oltre otto anni di esperienza nella progettazione di identità visive, materiali editoriali e campagne digitali
- Specializzata in branding, packaging e art direction, con forte attenzione alla tipografia e alla sostenibilità dei progetti
- Abituata a lavorare in team multidisciplinari, coordinando fornitori, stampatori e sviluppatori
- Cerco nuove sfide in studi o aziende che valorizzino la cultura del progetto e la qualità visiva
]

= Formazione
#resume-pad[
#resume-subheading[IED Istituto Europeo di Design][#link("https://www.ied.it")[https\:\/\/www\.ied\.it]][Laurea triennale, Graphic Design, Punteggio: 110\/110 e lode][set 2014–lug 2017]
- Formazione orientata al progetto, con laboratori tenuti da professionisti del settore
- Tesi sperimentale su sistemi di identità visiva per piccoli musei territoriali
- Esperienza pratica nella gestione di commesse reali e presentazioni ai clienti
#strong[Corsi]: Tipografia e composizione, Identità visiva e branding, Design editoriale, Packaging design, Storia della grafica, Fotografia e immagine digitale
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Senior Graphic Designer][#link("https://www.auroravisiva.it")[https\:\/\/www\.auroravisiva\.it]][Studio Aurora Visiva][gen 2021–Presente]
- Guido progetti di branding dal brief alla consegna, coordinando un team di due designer junior e un illustratore
- Sviluppo manuali di identità visiva, linee guida tipografiche e template per clienti nei settori cultura, moda e food
- Collaboro con fotografi, stampatori e sviluppatori web per garantire coerenza visiva su tutti i touchpoint
- Ho ridotto del 30% i tempi di revisione introducendo un sistema condiviso di gestione dei file e dei feedback
#strong[Parole chiave]: Branding, Art Direction, Packaging, Tipografia, Adobe Creative Cloud

#resume-subheading[Graphic Designer][#link("https://www.agenziaforma.it")[https\:\/\/www\.agenziaforma\.it]][Agenzia Forma][mar 2018–dic 2020]
- Ho progettato campagne stampa e digitali per aziende manifatturiere e servizi professionali
- Mi sono occupata di impaginazione editoriale, infografiche e adattamenti multipiattaforma
- Ho gestito la produzione online e offline, verificando file finali, colori e proof di stampa
- Ho contribuito alla crescita del reparto creativo proponendo nuovi formati e processi di lavoro
#strong[Parole chiave]: Comunicazione visiva, Editoria, Campagne stampa, Infografica

#resume-subheading[Junior Graphic Designer][#link("https://www.tipografiamercurio.it")[https\:\/\/www\.tipografiamercurio\.it]][Tipografia Mercurio][set 2017–feb 2018]
- Ho realizzato layout per brochure, cataloghi e materiali promozionali
- Ho supportato il reparto prepress nella verifica di bleeding, font e profili colore
- Ho curato l\'archivio digitale delle commesse e delle risorse grafiche
#strong[Parole chiave]: Impaginazione, Prepress, Stampa, Adobe InDesign
]

= Lingue
#resume-pad[
#strong[Italiano]: Madrelingua o bilingue

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: IELTS 7\.5, Presentazioni clienti])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: DELF B2])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Branding e identità visiva]: Esperto], [#strong[Parole chiave]: Strategia di brand, Identità visiva, Progettazione logo, Linee guida brand, Naming])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Design editoriale]: Avanzato], [#strong[Parole chiave]: Adobe InDesign, Layout editoriale, Tipografia, Prepress, Stampa])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Design digitale]: Avanzato], [#strong[Parole chiave]: Figma, Adobe XD, Web design, Social media, Prototipazione])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Motion e video]: Intermedio], [#strong[Parole chiave]: After Effects, Premiere Pro, Animazione, Video editing])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Illustrazione]: Intermedio], [#strong[Parole chiave]: Adobe Illustrator, Disegno vettoriale, Illustrazione editoriale, Icon design])
]

= Premi
#resume-pad[
#resume-subheading[Premio Giovani Talenti Grafici][][AIAP Associazione Italiana Design della Comunicazione Visiva][ott 2019]
Riconoscimento per un progetto di identità visiva dedicato a una rete di biblioteche di quartiere, selezionato tra oltre duecento candidature\.

#resume-subheading[Miglior Packaging Design][][Packaging Première Milano][mag 2022]
Premio assegnato a una linea di packaging sostenibile per una piccola azienda agricola, con menzione speciale per la scelta dei materiali\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Certificazione Adobe Certified Professional in Graphic Design e Illustrazione con Adobe Illustrator][#link("https://www.adobe.com/certification.html")[https\:\/\/www\.adobe\.com\/certification\.html]][Adobe][mar 2020]

#resume-subheading[Certificato professionale Google UX Design][#link("https://www.coursera.org/professional-certificates/google-ux-design")[https\:\/\/www\.coursera\.org\/professional\-certificates\/google\-ux\-design]][Google][nov 2021]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[Segni urbani\. Identità visiva per quartieri in trasformazione][#link("https://www.editricecompositori.it")[https\:\/\/www\.editricecompositori\.it]][Editrice Compositori][set 2022]
- Saggio breve dedicato al ruolo della grafica nei processi di rigenerazione urbana
- Analisi di casi studio italiani e internazionali, con interviste a designer e curatori
]

= Progetti
#resume-pad[
#resume-subheading[Rinascita][#link("https://www.behance.net/gallery/rinascita-identita")[https\:\/\/www\.behance\.net\/gallery\/rinascita\-identita]][Identità visiva per un\'associazione culturale di quartiere][feb 2021–giu 2021]
- Ho sviluppato un sistema visivo flessibile basato su segni grafici ispirati alle mappe del quartiere
- Ho realizzato il manuale d\'uso, i template per social e i materiali per eventi e mostre
- Il progetto ha aumentato la riconoscibilità dell\'associazione e facilitato la collaborazione con nuovi partner
#strong[Parole chiave]: Identità visiva, Cultura, Community, Manuale brand

#resume-subheading[Carta Viva][#link("https://www.behance.net/gallery/carta-viva-editoria")[https\:\/\/www\.behance\.net\/gallery\/carta\-viva\-editoria]][Rivista indipendente dedicata a carta, stampa e artigianato][set 2020–dic 2020]
- Ho curato art direction, impaginazione e selezione fotografica del primo numero
- Ho coordinato la produzione con una tipografia locale e seguito la scelta di carte riciclate
- Il numero pilota è stato distribuito in librerie indipendenti e ha ricevuto recensioni su blog di settore
#strong[Parole chiave]: Editoria, Art direction, Stampa, Sostenibilità
]

= Interessi
#resume-pad[
#strong[Fotografia]: Fotografia analogica, Ritratto, Paesaggio urbano

#strong[Tipografia]: Caratteri storici, Lettering, Libri d\'artista

#strong[Ceramica]: Tornio, Smalti, Artigianato
]

= Volontariato
#resume-pad[
#resume-subheading[Graphic Designer volontaria][#link("https://www.spazioaperto.org")[https\:\/\/www\.spazioaperto\.org]][Associazione Culturale Spazio Aperto][set 2018–dic 2023]
- Ho progettato poster, locandine e materiali informativi per rassegne culturali e laboratori per ragazzi
- Ho curato l\'identità visiva dell\'associazione e la coerenza dei materiali sui canali digitali
- Ho formato due volontari nell\'uso di template e strumenti di grafica di base
]