#set document(
  title: "Lorenzo Bianchi - Ingegnere Civile Senior – Progettazione Strutturale e Infrastrutture",
  author: "Lorenzo Bianchi",
  keywords: "Progettazione strutturale, Modellazione BIM, Infrastrutture e trasporti, Gestione progetti",
  description: "Résumé of Lorenzo Bianchi",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lorenzo Bianchi]] #v(-0.2em)

#text(size: 1.44em)[Ingegnere Civile Senior – Progettazione Strutturale e Infrastrutture]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+39 06 4820 1937")[\+39 06 4820 1937] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lorenzo.bianchi@example.it")[lorenzo\.bianchi\@example\.it] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.lorenzobianchi-ingegneria.it")[https\:\/\/www\.lorenzobianchi\-ingegneria\.it]

Via Giuseppe Mazzini 42, Milano, Lombardia, Italia, 20121

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lorenzobianchi-ing")[lorenzobianchi\-ing] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/lorenzobianchi")[lorenzobianchi]
]

= Informazioni personali

#resume-pad[
Ingegnere civile con oltre otto anni di esperienza nella progettazione strutturale e nella realizzazione di infrastrutture pubbliche e private\.

- Specializzato in calcolo strutturale, analisi sismica e modellazione BIM per edifici complessi e opere civili\.
- Esperienza nella direzione lavori, nel coordinamento di squadre multidisciplinari e nella gestione di appalti pubblici\.
- Orientato alla sostenibilità, all\'efficienza dei materiali e all\'integrazione tra progettazione e cantiere\.
- Forte capacità di comunicazione tecnica con committenti, imprese e amministrazioni locali\.
]

= Formazione
#resume-pad[
#resume-subheading[Politecnico di Milano][#link("https://www.polimi.it")[https\:\/\/www\.polimi\.it]][Laurea magistrale, Ingegneria Civile, Punteggio: 110\/110 con lode][set 2013–lug 2018]
- Tesi magistrale sull\'ottimizzazione sismica di edifici in cemento armato con isolamento alla base
- Partecipazione a laboratori di modellazione strutturale e analisi agli elementi finiti
- Esperienza pratica in progetti multidisciplinari con studenti di architettura e ingegneria dei trasporti
#strong[Corsi]: Scienza delle Costruzioni, Tecnica delle Costruzioni, Dinamica delle Strutture, Ingegneria Sismica, Progettazione di Ponti, Geotecnica, Idraulica, Gestione dei Progetti

#resume-subheading[Università degli Studi di Bologna][#link("https://www.unibo.it")[https\:\/\/www\.unibo\.it]][Laurea triennale, Ingegneria Civile, Punteggio: 108\/110][set 2010–lug 2013]
- Solida preparazione di base nelle materie scientifiche e nella progettazione civile
- Tirocinio curriculare presso il Comune di Bologna nel settore Lavori Pubblici
#strong[Corsi]: Analisi Matematica, Geometria, Meccanica Razionale, Fisica Generale, Topografia, Materiali da Costruzione, Disegno Tecnico
]

= Esperienza professionale
#resume-pad[
#resume-subheading[Ingegnere Civile Senior][#link("https://www.studioferretti.it")[https\:\/\/www\.studioferretti\.it]][Studio Tecnico Ferretti & Associati][gen 2021–Presente]
- Responsabile della progettazione strutturale per edifici residenziali, commerciali e opere pubbliche, con budget complessivi superiori a 15 milioni di euro
- Coordinamento di un team di cinque ingegneri e architetti, dalla fase di fattibilità fino al collaudo finale
- Sviluppo di modelli BIM e verifica delle interferenze tra struttura, impianti e architettura
- Redazione di relazioni di calcolo, capitolati e documentazione tecnica per gare d\'appalto
- Interfaccia con committenti pubblici, direzione lavori e imprese per garantire tempi e qualità
#strong[Parole chiave]: Progettazione, Direzione lavori, BIM, Analisi sismica, Eurocodici

#resume-subheading[Ingegnere Strutturale][#link("https://www.progettiinfrastrutturali.it")[https\:\/\/www\.progettiinfrastrutturali\.it]][Progetti Infrastrutturali S\.p\.A\.][set 2018–dic 2020]
- Progettazione di ponti, viadotti e opere di sostegno per reti stradali e ferroviarie
- Esecuzione di analisi strutturali avanzate con software agli elementi finiti e verifica secondo normative italiane ed europee
- Supporto alla direzione lavori in cantiere, con controllo dei materiali e della qualità esecutiva
- Partecipazione a gruppi di lavoro per l\'ottimizzazione dei costi e la riduzione dell\'impatto ambientale
#strong[Parole chiave]: Ponti, Infrastrutture, Cemento armato, Acciaio, Collaudo

#resume-subheading[Tirocinante Ingegnere Civile][#link("https://www.comune.bologna.it")[https\:\/\/www\.comune\.bologna\.it]][Comune di Bologna – Settore Lavori Pubblici][giu 2017–ago 2017]
- Supporto alla verifica di progetti di riqualificazione urbana e manutenzione stradale
- Aggiornamento di elaborati tecnici e schede di sicurezza per cantieri pubblici
- Sopralluoghi in cantiere con i tecnici comunali per il controllo delle lavorazioni
#strong[Parole chiave]: Lavori pubblici, Sicurezza, Riqualificazione urbana
]

= Lingue
#resume-pad[
#strong[Italiano]: Madrelingua o bilingue

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglese]: Competenza professionale completa], [#strong[Parole chiave]: IELTS 7\.5, Scrittura tecnica])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francese]: Competenza professionale limitata], [#strong[Parole chiave]: DELF B2])
]

= Competenze
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Progettazione strutturale]: Avanzato], [#strong[Parole chiave]: Calcolo strutturale, Eurocodici, Cemento armato, Acciaio, Analisi sismica])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Modellazione BIM]: Esperto], [#strong[Parole chiave]: Revit, Civil 3D, Navisworks, IFC])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Infrastrutture e trasporti]: Avanzato], [#strong[Parole chiave]: Strade, Ponti, Fognature, Idraulica urbana])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestione progetti]: Intermedio], [#strong[Parole chiave]: Pianificazione, Capitolati, Sicurezza cantieri, Collaudo])
]

= Premi
#resume-pad[
#resume-subheading[Premio Giovane Ingegnere dell\'Anno][][Ordine degli Ingegneri di Milano][nov 2023]
Riconoscimento per il contributo innovativo nella progettazione strutturale sostenibile e per la capacità di integrare modellazione BIM e analisi sismica in progetti pubblici\.

#resume-subheading[Premio Innovazione BIM][][buildingSMART Italia][feb 2022]
Premio assegnato a un progetto di riqualificazione urbana per l\'uso avanzato della modellazione informativa e della collaborazione digitale tra discipline\.
]

= Certificazioni
#resume-pad[
#resume-subheading[Certificazione BIM Specialist – Strutture][#link("https://www.buildingsmart.it")[https\:\/\/www\.buildingsmart\.it]][buildingSMART Italia][feb 2022]

#resume-subheading[Abilitazione alla Professione di Ingegnere][#link("https://www.polimi.it")[https\:\/\/www\.polimi\.it]][Politecnico di Milano][nov 2018]

#resume-subheading[Corso di Sicurezza nei Cantieri][#link("https://www.ordineingegneri.milano.it")[https\:\/\/www\.ordineingegneri\.milano\.it]][Ordine degli Ingegneri di Milano][mar 2021]
]

= Pubblicazioni
#resume-pad[
#resume-subheading[Ottimizzazione delle prestazioni sismiche di edifici in cemento armato][#link("https://www.riis.it")[https\:\/\/www\.riis\.it]][Rivista Italiana di Ingegneria Strutturale][mar 2020]
- Articolo tecnico sull\'uso di isolatori sismici e sistemi dissipativi in edifici esistenti
- Confronto tra modelli numerici e dati sperimentali per la valutazione della vulnerabilità sismica
- Linee guida per la progettazione di interventi di consolidamento economicamente sostenibili
]

= Progetti
#resume-pad[
#resume-subheading[Ponte pedonale sul Naviglio][#link("https://www.lorenzobianchi-ingegneria.it/progetti/ponte-naviglio")[https\:\/\/www\.lorenzobianchi\-ingegneria\.it\/progetti\/ponte\-naviglio]][Ponte pedonale in acciaio e legno per la mobilità dolce][mar 2022–nov 2023]
- Progettazione strutturale e verifica sismica di un ponte pedonale con campata unica di 38 metri
- Integrazione di soluzioni in legno lamellare e acciaio per ridurre l\'impatto ambientale
- Coordinamento con il committente e la direzione lavori per l\'apertura anticipata al pubblico
#strong[Parole chiave]: Ponti, Legno lamellare, Acciaio, Mobilità dolce

#resume-subheading[Riqualificazione di Piazza della Stazione][#link("https://www.lorenzobianchi-ingegneria.it/progetti/piazza-stazione")[https\:\/\/www\.lorenzobianchi\-ingegneria\.it\/progetti\/piazza\-stazione]][Spazio pubblico multimodale con aree verdi e percorsi ciclabili][gen 2021–set 2022]
- Progettazione delle opere civili e della pavimentazione drenante per una piazza di 6\.500 metri quadrati
- Coordinamento delle interferenze con sottoservizi, illuminazione pubblica e rete di trasporto
- Redazione del capitolato e supporto alla fase di appalto e collaudo
#strong[Parole chiave]: Spazio pubblico, Drenaggio urbano, Mobilità sostenibile, Appalti

#resume-subheading[Rete di drenaggio urbano sostenibile][#link("https://www.lorenzobianchi-ingegneria.it/progetti/drenaggio-urbano")[https\:\/\/www\.lorenzobianchi\-ingegneria\.it\/progetti\/drenaggio\-urbano]][Sistema di drenaggio sostenibile per un quartiere residenziale][apr 2019–ott 2020]
- Dimensionamento di bacini di laminazione, trincee drenanti e pavimentazioni permeabili
- Studio idraulico e verifica delle portate di progetto per eventi meteorici intensi
- Collaborazione con il gestore idrico e l\'amministrazione locale per l\'approvazione del progetto
#strong[Parole chiave]: Drenaggio urbano, Idraulica, Sostenibilità, Laminazione
]

= Interessi
#resume-pad[
#strong[Mobilità sostenibile]: Ciclismo urbano, Trasporti pubblici, Urbanistica

#strong[Fotografia]: Paesaggio urbano, Architettura
]

= Volontariato
#resume-pad[
#resume-subheading[Mentore tecnico][#link("https://www.ordineingegneri.milano.it/commissioni/giovani")[https\:\/\/www\.ordineingegneri\.milano\.it\/commissioni\/giovani]][Ordine degli Ingegneri di Milano – Commissione Giovani][set 2019–Presente]
- Mentoring di giovani ingegneri nella preparazione dell\'esame di abilitazione e nella ricerca di opportunità professionali
- Organizzazione di seminari su BIM, sicurezza cantieri e progettazione sostenibile
- Partecipazione a iniziative di orientamento nelle scuole superiori e nelle università
]