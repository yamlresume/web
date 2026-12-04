#set document(
  title: "Alessandro Riva - Ingegnere Elettrico Senior | Sistemi di Potenza e Reti Intelligenti",
  author: "Alessandro Riva",
  keywords: "Progettazione Elettrica, Sistemi di Potenza, Automazione e Controllo, Normativa e Sicurezza, Software Tecnico",
  description: "Résumé of Alessandro Riva",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Alessandro Riva]] #v(-0.2em)

#text(size: 1.44em)[Ingegnere Elettrico Senior | Sistemi di Potenza e Reti Intelligenti]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 02 555 0182")[\+39 02 555 0182] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:a.riva@energiaverde.it")[a\.riva\@energiaverde\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.alessandroriva-ingegneria.it")[https\:\/\/www\.alessandroriva\-ingegneria\.it]

Via Torino 45, Milano, Lombardia, Italia, 20123

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/alessandroriva")[alessandroriva] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/alessandroriva")[alessandroriva]
]

= Informazioni personali

#resume-pad[
- Ingegnere elettrico con oltre 8 anni di esperienza nella progettazione, direzione lavori e collaudo di impianti elettrici industriali e civili\. Specializzato in sistemi di potenza, cabine MT\/BT, reti intelligenti e integrazione di fonti rinnovabili\.
- Competenze solide nella redazione di schemi unifilari, calcoli di corto circuito, coordinamento delle protezioni e verifica della conformità normativa CEI\.
- Gestione di progetti complessi dalla fase di fattibilità al collaudo, coordinando fornitori, team tecnici e clienti\.
- Orientato all\'efficienza energetica, alla sicurezza e all\'innovazione, con esperienza in ambienti multi\-disciplinari e scadenze serrate\.
]

= Formazione
#resume-pad[
#resume-subheading[Politecnico di Milano][#link("https://www.polimi.it")[https\:\/\/www\.polimi\.it]][Laurea magistrale, Ingegneria Elettrica \- Sistemi di Potenza, Punteggio: 110\/110 e lode][set 2013–lug 2016]
- Percorso focalizzato su analisi dei sistemi elettrici di potenza, macchine elettriche e conversioni statiche dell\'energia\.
- Esperienza pratica maturata tramite laboratori, progetti applicativi e tesi sperimentale sui sistemi di protezione\.
#strong[Corsi]: Sistemi elettrici per l\'energia, Macchine elettriche, Elettronica di potenza, Controlli automatici, Impianti elettrici, Misure elettriche, Conversioni statiche dell\'energia, Protezioni e automazione di rete

#resume-subheading[Politecnico di Milano][#link("https://www.polimi.it")[https\:\/\/www\.polimi\.it]][Laurea triennale, Ingegneria Elettrica, Punteggio: 104\/110][set 2010–lug 2013]
- Solida preparazione di base nelle discipline elettriche, elettroniche e nei metodi di misura\.
- Partecipazione a laboratori didattici e gruppi di lavoro per progetti impiantistici\.
#strong[Corsi]: Elettrotecnica, Fisica tecnica, Elettronica, Automatica, Macchine elettriche, Impianti elettrici, Disegno tecnico, Sistemi di misura
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Ingegnere Elettrico Senior][#link("https://www.energiaverde.it")[https\:\/\/www\.energiaverde\.it]][Energia Verde S\.p\.A\.][gen 2021–Presente]
- Responsabile della progettazione elettrica di impianti industriali fino a 15 MW, incluse cabine MT\/BT e sistemi di distribuzione\.
- Redazione di schemi unifilari, calcoli di corto circuito, coordinamento delle protezioni e studi di selettività\.
- Direzione tecnica di progetti chiavi in mano, con coordinamento di un team di 6 persone e fornitori esterni\.
- Gestione delle attività di collaudo e messa in servizio, garantendo conformità alle norme CEI e alle specifiche cliente\.
- Implementazione di soluzioni per l\'efficienza energetica e l\'integrazione di impianti fotovoltaici e sistemi di accumulo\.
#strong[Parole chiave]: Cabine MT\/BT, Protezioni elettriche, Collaudo, Reti intelligenti, Efficienza energetica, Direzione lavori

#resume-subheading[Ingegnere Elettrico][#link("https://www.elettroimpiantinord.it")[https\:\/\/www\.elettroimpiantinord\.it]][ElettroImpianti Nord S\.r\.l\.][mar 2017–dic 2020]
- Progettazione di impianti elettrici civili e industriali, inclusi quadri di distribuzione, illuminazione e forza motrice\.
- Esecuzione di calcoli illuminotecnici e dimensionamento di linee elettriche in bassa e media tensione\.
- Redazione di relazioni tecniche e documentazione per la messa in servizio degli impianti\.
- Supporto alla direzione lavori e alla verifica della sicurezza nei cantieri\.
#strong[Parole chiave]: Impianti elettrici, Illuminotecnica, BT\/MT, Sicurezza cantieri, Documentazione tecnica

#resume-subheading[Ingegnere Elettrico Junior][#link("https://www.studiorinaldi.it")[https\:\/\/www\.studiorinaldi\.it]][Studio Tecnico Rinaldi][set 2015–feb 2017]
- Assistenza alla progettazione di impianti elettrici per edifici residenziali e commerciali\.
- Esecuzione di sopralluoghi, rilievi e verifiche di conformità degli impianti esistenti\.
- Preparazione di elaborati tecnici e pratiche per l\'ottenimento delle autorizzazioni\.
#strong[Parole chiave]: Calcoli elettrici, Sopralluoghi, Pratiche edilizie
]

= Lingue
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Italiano]: Madrelingua o bilingue], [#strong[Parole chiave]: Madrelingua, C2])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: C1, IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: B1])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Progettazione Elettrica]: Esperto], [#strong[Parole chiave]: AutoCAD Electrical, EPLAN, Schemi unifilari, Quadri elettrici, Illuminotecnica])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistemi di Potenza]: Avanzato], [#strong[Parole chiave]: Analisi di rete, PowerFactory, Protezioni elettriche, Cabine MT\/BT, Reti intelligenti])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Automazione e Controllo]: Avanzato], [#strong[Parole chiave]: PLC Siemens, SCADA, MATLAB\/Simulink, IEC 61131\-3, HMI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Normativa e Sicurezza]: Esperto], [#strong[Parole chiave]: CEI 0\-21, CEI 64\-8, D\.Lgs\. 81\/08, Valutazione rischi, Collaudo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Software Tecnico]: Avanzato], [#strong[Parole chiave]: AutoCAD, EPLAN, MATLAB\/Simulink, PowerFactory, SCADA])
]

= Premi
#resume-pad[
#resume-subheading[Premio di Laurea in Ingegneria Elettrica][][Politecnico di Milano][ott 2016]
Riconoscimento assegnato per una tesi sperimentale sull\'ottimizzazione dei sistemi di protezione nelle reti di distribuzione\.

#resume-subheading[Riconoscimento per l\'innovazione tecnica][][Energia Verde S\.p\.A\.][nov 2022]
Premio interno per il contributo allo sviluppo di una soluzione integrata di monitoraggio energetico per impianti industriali\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Certificazione CEI 11\-27 PES\/PAV][#link("https://www.ceiweb.it")[https\:\/\/www\.ceiweb\.it]][Comitato Elettrotecnico Italiano][mar 2020]

#resume-subheading[Certificazione Energy Manager][#link("https://www.fire-italia.org")[https\:\/\/www\.fire\-italia\.org]][FIRE][giu 2019]

#resume-subheading[Autodesk Certified Professional\: AutoCAD Electrical][#link("https://www.autodesk.it")[https\:\/\/www\.autodesk\.it]][Autodesk][nov 2018]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[Ottimizzazione dei consumi energetici negli impianti industriali][#link("https://www.aeit.it")[https\:\/\/www\.aeit\.it]][AEIT][set 2021]
- Analisi di metodologie per la riduzione dei consumi elettrici in contesti produttivi\.
- Presentazione di casi studio su rifasamento, monitoraggio e integrazione fotovoltaica\.
]

= Progetti
#resume-pad[
#resume-subheading[Riqualificazione energetica stabilimento produttivo][#link("https://www.energiaverde.it/progetti/riqualificazione")[https\:\/\/www\.energiaverde\.it\/progetti\/riqualificazione]][Progetto integrato per la riduzione dei consumi e l\'ammodernamento degli impianti elettrici\.][gen 2022–dic 2023]
- Coordinamento della progettazione elettrica e del piano di efficientamento energetico\.
- Installazione di cabina MT, impianto fotovoltaico e sistema di automazione degli edifici\.
- Riduzione stimata dei consumi energetici del 22% rispetto alla baseline\.
#strong[Parole chiave]: Efficienza energetica, Fotovoltaico, Cabina MT, Automazione edifici

#resume-subheading[Sistema di monitoraggio per parco fotovoltaico][#link("https://www.energiaverde.it/progetti/monitoraggio-fotovoltaico")[https\:\/\/www\.energiaverde\.it\/progetti\/monitoraggio\-fotovoltaico]][Sistema di acquisizione dati e monitoraggio remoto per un parco fotovoltaico da 2 MW\.][mar 2021–ott 2021]
- Definizione dei requisiti tecnici e integrazione dei sensori di campo\.
- Sviluppo della logica di acquisizione e configurazione della piattaforma SCADA\.
- Test funzionali e messa in servizio del sistema di monitoraggio\.
#strong[Parole chiave]: Fotovoltaico, SCADA, Monitoraggio remoto, Sensori
]

= Interessi
#resume-pad[
#strong[Sostenibilità ed energia]: Fotovoltaico, Mobilità elettrica, Economia circolare

#strong[Musica]: Chitarra, Concerto

#strong[Sport]: Ciclismo, Nuoto, Escursionismo
]

= Volontariato
#resume-pad[
#resume-subheading[Volontario tecnico][#link("https://www.isfmilano.org")[https\:\/\/www\.isfmilano\.org]][Ingegneria Senza Frontiere \- Milano][gen 2018–Presente]
- Supporto alla progettazione di sistemi di elettrificazione rurale in contesti a bassa disponibilità energetica\.
- Formazione sui temi della sicurezza elettrica e dell\'uso efficiente dell\'energia\.
- Partecipazione a sopralluoghi e attività di coordinamento con partner locali\.
]