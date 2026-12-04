#set document(
  title: "Miriam Hoffmann - Apothekerin mit Schwerpunkt klinische Pharmazie und Arzneimitteltherapiesicherheit",
  author: "Miriam Hoffmann",
  keywords: "Klinische Pharmazie, Offizin und Beratung, Qualitätsmanagement, Pharmazeutische Analytik, Software und Dokumentation",
  description: "Résumé of Miriam Hoffmann",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "de", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Miriam Hoffmann]] #v(-0.2em)

#text(size: 1.44em)[Apothekerin mit Schwerpunkt klinische Pharmazie und Arzneimitteltherapiesicherheit]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 89 12345678")[\+49 89 12345678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:miriam.hoffmann@example.de")[miriam\.hoffmann\@example\.de] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.miriam-hoffmann-pharmazie.de")[https\:\/\/www\.miriam\-hoffmann\-pharmazie\.de]

Leopoldstraße 42, München, Bayern, Deutschland, 80802

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/miriam-hoffmann-pharmazie")[miriam\-hoffmann\-pharmazie] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/miriampharm")[miriampharm]
]

= Basisinformationen

#resume-pad[
- Approbierte Apothekerin mit mehr als fünf Jahren Erfahrung in Offizin, Klinik und Arzneimittelmanagement
- Schwerpunkt auf klinischer Pharmazie, Medikationsanalyse und Arzneimitteltherapiesicherheit
- Erfahrung in der Beratung multimorbider Patientinnen und Patienten sowie in der interprofessionellen Zusammenarbeit
- Sicher in Qualitätsmanagement, Dokumentation und der Anwendung pharmazeutischer Software
- Engagiert in Fortbildung, Fachpublikationen und ehrenamtlicher Projektarbeit
]

= Ausbildung
#resume-pad[
#resume-subheading[Ludwig\-Maximilians\-Universität München][#link("https://www.lmu.de")[https\:\/\/www\.lmu\.de]][Master, Pharmazie, Punkte: 1,7][Okt. 2014–Sept. 2019]
- Fundierte Ausbildung in allen relevanten pharmazeutischen Disziplinen
- Praktische Erfahrungen in der Offizin und in der klinischen Pharmazie gesammelt
- Masterarbeit zur Optimierung der Medikationsanalyse bei multimorbiden Patientinnen und Patienten
#strong[Kurse]: Pharmazeutische Chemie, Klinische Pharmazie, Pharmakologie und Toxikologie, Arzneimitteltherapiesicherheit, Pharmazeutische Analytik, Qualitätsmanagement
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Apothekerin und stellvertretende Filialleitung][#link("https://www.apotheke-sendlinger-tor.de")[https\:\/\/www\.apotheke\-sendlinger\-tor\.de]][Apotheke am Sendlinger Tor][Jan. 2022–Heute]
- Verantwortung für die pharmazeutische Beratung, Medikationsanalyse und Arzneimittelabgabe
- Einführung eines strukturierten Medikationsmanagements für chronisch kranke Patientinnen und Patienten
- Koordination von Impfaktionen und Schulungen für das Apothekenteam
- Sicherstellung von Qualitätsstandards, Dokumentation und Hygienevorgaben
- Ansprechpartnerin für Ärztinnen, Ärzte und Pflegeeinrichtungen im Umkreis
#strong[Schlüsselwörter]: Patientenberatung, Medikationsmanagement, Impfmanagement, Qualitätsmanagement

#resume-subheading[Apothekerin im Arzneimittelmanagement][#link("https://www.mri.tum.de")[https\:\/\/www\.mri\.tum\.de]][Klinikum rechts der Isar – Klinische Pharmazie][März 2020–Dez. 2021]
- Bearbeitung von Arzneimittelanfragen und Therapieempfehlungen für klinische Stationen
- Mitwirkung an Visiten und interprofessionellen Fallkonferenzen
- Erstellung von Standard operating procedures und Schulungsunterlagen
- Analyse von Arzneimittelinteraktionen und unerwünschten Arzneimittelwirkungen
- Unterstützung bei der Einführung eines digitalen Medikationsplans
#strong[Schlüsselwörter]: Klinische Pharmazie, AMTS, Interprofessionell, Dokumentation

#resume-subheading[Apothekerin im praktischen Jahr][#link("https://www.stadt-apotheke-freising.de")[https\:\/\/www\.stadt\-apotheke\-freising\.de]][Stadt\-Apotheke Freising][Okt. 2019–Feb. 2020]
- Selbstständige Beratung von Kundinnen und Kunden zu rezeptfreien Arzneimitteln
- Unterstützung bei der Rezepturherstellung und Warenwirtschaft
- Durchführung von Blutdruck\- und Blutzuckermessungen
- Vorbereitung und Begleitung von Fortbildungsveranstaltungen
#strong[Schlüsselwörter]: Offizin, Beratung, Rezeptur, Warenwirtschaft
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: Fachliteratur, internationale Projekte])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Spanisch]: Grundkenntnisse], [#strong[Schlüsselwörter]: Grundkenntnisse])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Klinische Pharmazie]: Experte], [#strong[Schlüsselwörter]: Medikationsanalyse, Arzneimitteltherapie, AMTS, Interaktionen])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Offizin und Beratung]: Experte], [#strong[Schlüsselwörter]: Patientenberatung, Selbstmedikation, Impfberatung, Rezeptur])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Qualitätsmanagement]: Erfahren], [#strong[Schlüsselwörter]: SOP\-Erstellung, Hygiene, Dokumentation, Audits])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Pharmazeutische Analytik]: Fortgeschritten], [#strong[Schlüsselwörter]: HPLC, Arzneimittelprüfung, Qualitätskontrolle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Software und Dokumentation]: Erfahren], [#strong[Schlüsselwörter]: Apothekensoftware, digitaler Medikationsplan, Excel, Statistik])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Preis für herausragende Masterarbeit][][Ludwig\-Maximilians\-Universität München][Nov. 2019]
Auszeichnung für die Arbeit zur Verbesserung der Medikationsanalyse bei multimorbiden Patientinnen und Patienten\.
]

= Zertifikate
#resume-pad[
#resume-subheading[Fachapothekerin für Klinische Pharmazie][#link("https://www.blak.de")[https\:\/\/www\.blak\.de]][Bayerische Landesapothekerkammer][Juni 2023]

#resume-subheading[GMP\-Schulung für Apotheken und Kliniken][#link("https://www.blak.de")[https\:\/\/www\.blak\.de]][Bayerische Landesapothekerkammer][März 2022]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Arzneimitteltherapiesicherheit bei multimorbiden Patientinnen und Patienten][#link("https://www.deutsche-apotheker-zeitung.de")[https\:\/\/www\.deutsche\-apotheker\-zeitung\.de]][Deutsche Apotheker Zeitung][März 2021]
- Beitrag zur strukturierten Erfassung von Arzneimittelinteraktionen in der Offizin
- Diskussion praxisnaher Maßnahmen zur Verbesserung der Therapieadhärenz
- Empfehlungen für die interprofessionelle Zusammenarbeit
]

= Projekte
#resume-pad[
#resume-subheading[Medikationsanalyse 2\.0][#link("https://www.apotheke-sendlinger-tor.de/projekte/medikationsanalyse")[https\:\/\/www\.apotheke\-sendlinger\-tor\.de\/projekte\/medikationsanalyse]][Digitales Tool zur strukturierten Medikationsanalyse in der Offizin][März 2022–Dez. 2023]
- Entwicklung eines standardisierten Erfassungsbogens für Medikationsdaten
- Pilotierung mit 120 chronisch kranken Patientinnen und Patienten
- Reduktion potenzieller Arzneimittelinteraktionen durch gezielte Beratung
- Schulung des Apothekenteams zur Anwendung des Tools
#strong[Schlüsselwörter]: Medikationsanalyse, Digitalisierung, Patientenberatung

#resume-subheading[Impfberatung und Impfmanagement][#link("https://www.apotheke-sendlinger-tor.de/projekte/impfmanagement")[https\:\/\/www\.apotheke\-sendlinger\-tor\.de\/projekte\/impfmanagement]][Beratungsangebot zu Impfungen und Reisemedizin][Jan. 2023–Dez. 2023]
- Aufbau eines strukturierten Impfberatungsangebots in der Apotheke
- Erstellung von Informationsmaterialien für Patientinnen und Patienten
- Durchführung von Schulungen zu Impfempfehlungen und Dokumentation
- Enge Zusammenarbeit mit Hausarztpraxen im Stadtgebiet
#strong[Schlüsselwörter]: Impfberatung, Reisemedizin, Prävention
]

= Interessen
#resume-pad[
#strong[Wissenschaft und Fachliteratur]: Klinische Studien, Pharmazie, Fortbildungen

#strong[Sport und Ausgleich]: Laufen, Wandern, Yoga

#strong[Ehrenamt]: Gesundheitsbildung, Projektarbeit
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Freiwillige Projektapothekerin][#link("https://www.apotheker-ohne-grenzen.de")[https\:\/\/www\.apotheker\-ohne\-grenzen\.de]][Apotheker ohne Grenzen][Jan. 2021–Heute]
- Unterstützung bei der Prüfung und Dokumentation von Arzneimittelspenden
- Mitarbeit an Schulungsmaterialien für lokale Gesundheitsteams
- Beratung zu Lagerung, Qualität und sicherem Einsatz von Arzneimitteln
- Teilnahme an Projektworkshops und Evaluationen
]