#set document(
  title: "Lukas Brenner - Senior-Elektroingenieur für Energietechnik und Smart Grids",
  author: "Lukas Brenner",
  keywords: "Energietechnik, Automatisierungstechnik, Embedded Systems, Projektmanagement",
  description: "Résumé of Lukas Brenner",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lukas Brenner]] #v(-0.2em)

#text(size: 1.44em)[Senior\-Elektroingenieur für Energietechnik und Smart Grids]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 89 4567 8901")[\+49 89 4567 8901] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lukas.brenner@brenner-engineering.de")[lukas\.brenner\@brenner\-engineering\.de] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://lukas-brenner-engineering.de")[https\:\/\/lukas\-brenner\-engineering\.de]

Leopoldstraße 45, München, Bayern, Deutschland, 80802

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lukas-brenner-ee")[lukas\-brenner\-ee] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/lukasbrenner")[lukasbrenner]
]

= Basisinformationen

#resume-pad[
- Elektroingenieur mit über acht Jahren Erfahrung in der Planung, Inbetriebnahme und Optimierung elektrischer Energiesysteme
- Spezialisiert auf Mittel\- und Hochspannungstechnik, Netzschutz, Smart Grids und Ladeinfrastruktur
- Erfahrung in der fachlichen Führung interdisziplinärer Projektteams und in der technischen Abstimmung mit Behörden und Netzbetreibern
- Analytisch denkender Ingenieur mit hoher Affinität zu Regelungstechnik, Automatisierung und nachhaltigen Energielösungen
]

= Ausbildung
#resume-pad[
#resume-subheading[Technische Universität München][#link("https://www.tum.de")[https\:\/\/www\.tum\.de]][Master, Elektrotechnik und Informationstechnik, Punkte: 1,3][Okt. 2013–Sept. 2018]
- Schwerpunkt auf elektrischen Energiesystemen, Leistungselektronik und intelligenter Netztechnik
- Masterarbeit zur Regelung dezentraler Batteriespeicher in Verteilnetzen mit Auszeichnung abgeschlossen
- Praktische Erfahrung durch Laborprojekte zu Schutztechnik, Leistungselektronik und Netzsimulation
#strong[Kurse]: Elektrische Energietechnik, Leistungselektronik, Regelungstechnik, Hochspannungstechnik, Netzschutz und Netzleittechnik, Erneuerbare Energien, Embedded Systems, Projektmanagement

#resume-subheading[Hochschule Augsburg][#link("https://www.hs-augsburg.de")[https\:\/\/www\.hs\-augsburg\.de]][Bachelor, Elektrotechnik, Punkte: 1,7][Okt. 2010–Sept. 2013]
- Grundlagenausbildung in Elektrotechnik, Automatisierung und technischer Informatik
- Bachelorarbeit zur Messdatenerfassung an elektrischen Maschinen
#strong[Kurse]: Grundlagen der Elektrotechnik, Elektrische Maschinen, Messtechnik, Automatisierungstechnik, Digitaltechnik, Mathe für Ingenieure
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Senior\-Elektroingenieur][#link("https://www.nordlicht-energie.de")[https\:\/\/www\.nordlicht\-energie\.de]][Nordlicht Energie Systeme GmbH][Jan. 2022–Heute]
- Fachliche Leitung von Projekten zur Planung und Inbetriebnahme von Mittelspannungsanlagen und intelligenten Netzstationen
- Entwicklung von Schutz\- und Leittechnik\-Konzepten für Verteilnetze mit hohem Anteil erneuerbarer Erzeugung
- Technische Abstimmung mit Netzbetreibern, Genehmigungsbehörden und externen Planungsbüros
- Durchführung von Lastfluss\-, Kurzschluss\- und Schutzberechnungen sowie Bewertung von Netzrückwirkungen
- Mentoring von Nachwuchsingenieuren und Mitwirkung an der Weiterentwicklung interner Engineering\-Standards
#strong[Schlüsselwörter]: Mittelspannungstechnik, Netzschutztechnik, Lastflussanalyse, Smart Grids, Projektleitung

#resume-subheading[Elektroingenieur][#link("https://www.bavaria-drive-technologies.de")[https\:\/\/www\.bavaria\-drive\-technologies\.de]][Bavaria Drive Technologies AG][März 2019–Dez. 2021]
- Auslegung elektrischer Antriebssysteme und Leistungselektronik für industrielle Anwendungen
- Erstellung von Schaltplänen, Stücklisten und technischen Dokumentationen mit EPLAN
- Inbetriebnahme von Prüfständen und Unterstützung bei der Fehleranalyse im Feld
- Durchführung von EMV\-Messungen und Mitwirkung an Zertifizierungsprozessen
- Zusammenarbeit mit Mechanik\-, Software\- und Fertigungsteams zur Serienreifmachung
#strong[Schlüsselwörter]: Leistungselektronik, EPLAN, EMV, Antriebstechnik, Inbetriebnahme

#resume-subheading[Junior\-Elektroingenieur][#link("https://www.isar-netztechnik.de")[https\:\/\/www\.isar\-netztechnik\.de]][Isar Netztechnik GmbH][Juli 2018–Feb. 2019]
- Unterstützung bei der Planung und Dokumentation von Niederspannungsverteilungen
- Erstellung von Berechnungen zur Dimensionierung von Kabeln und Schutzeinrichtungen
- Mitwirkung bei Abnahmeprüfungen und technischen Bestandsaufnahmen
- Pflege von Anlagenplänen und technischen Datenbanken
#strong[Schlüsselwörter]: Niederspannung, Kabeldimensionierung, Dokumentation, Abnahmeprüfung
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache, Verhandlungssicher])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: TOEFL 112, Technisches Englisch])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Französisch]: Gute Kenntnisse], [#strong[Schlüsselwörter]: Grundkenntnisse, Technische Fachgespräche])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Energietechnik]: Experte], [#strong[Schlüsselwörter]: Hochspannungstechnik, Mittelspannungstechnik, Netzschutztechnik, Netzplanung, Lastflussanalyse])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Automatisierungstechnik]: Erfahren], [#strong[Schlüsselwörter]: SPS\-Programmierung, TIA Portal, EPLAN, SCADA, IEC 61131\-3])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Embedded Systems]: Erfahren], [#strong[Schlüsselwörter]: C, C\+\+, Python, MATLAB, Simulink])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Projektmanagement]: Fortgeschritten], [#strong[Schlüsselwörter]: Kostenplanung, Risikomanagement, Agile Methoden, Technische Dokumentation])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Innovationspreis Energietechnik][][Bayerisches Energienetzwerk][Nov. 2023]
Auszeichnung für ein Projekt zur netzdienlichen Steuerung von Ladeinfrastruktur und Batteriespeichern in urbanen Verteilnetzen\.

#resume-subheading[Preis für herausragende Masterarbeit][][Technische Universität München][Dez. 2018]
Anerkennung für die Entwicklung eines regelungstechnischen Ansatzes zur Spannungshaltung in Verteilnetzen mit dezentralen Speichern\.
]

= Zertifikate
#resume-pad[
#resume-subheading[VDE\-Zertifizierung für elektrische Sicherheit][#link("https://www.vde.com")[https\:\/\/www\.vde\.com]][VDE Prüf\- und Zertifizierungsinstitut][Feb. 2020]

#resume-subheading[Projektmanagement\-Zertifikat PMP][#link("https://www.pmi.org")[https\:\/\/www\.pmi\.org]][Project Management Institute][Juni 2021]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Regelung dezentraler Batteriespeicher zur Spannungshaltung in Verteilnetzen][#link("https://www.et-energie-online.de")[https\:\/\/www\.et\-energie\-online\.de]][Energiewirtschaftliche Tagesfragen][März 2023]
- Fachbeitrag zu netzdienlichen Regelungsstrategien für Batteriespeicher in urbanen Verteilnetzen
- Bewertung von Spannungshaltung, Netzverlusten und Auslastung von Betriebsmitteln
- Praxisnahe Empfehlungen für Netzbetreiber und Planungsbüros
]

= Projekte
#resume-pad[
#resume-subheading[Smart\-Grid\-Ladeinfrastruktur][#link("https://www.nordlicht-energie.de/projekte/smart-grid-ladeinfrastruktur")[https\:\/\/www\.nordlicht\-energie\.de\/projekte\/smart\-grid\-ladeinfrastruktur]][Intelligente Ladeinfrastruktur für urbane Verteilnetze mit netzdienlicher Steuerung][Apr. 2022–Okt. 2023]
- Konzeption und Inbetriebnahme von AC\- und DC\-Ladepunkten mit dynamischer Laststeuerung
- Integration von Batteriespeichern und Photovoltaikanlagen in ein lokales Energiemanagementsystem
- Entwicklung von Schutzkonzepten und Abstimmung mit dem zuständigen Netzbetreiber
- Reduktion von Lastspitzen um bis zu 28 Prozent im Pilotbetrieb
#strong[Schlüsselwörter]: Ladeinfrastruktur, Smart Grids, Lastmanagement, Photovoltaik

#resume-subheading[Photovoltaik\-Speicherregelung][#link("https://www.brenner-engineering.de/projekte/pv-speicherregelung")[https\:\/\/www\.brenner\-engineering\.de\/projekte\/pv\-speicherregelung]][Regelungstechnische Optimierung eines gewerblichen Photovoltaik\-Speichersystems][Jan. 2021–Sept. 2021]
- Modellierung des Speichersystems und Entwicklung einer prädiktiven Betriebsstrategie
- Berücksichtigung von Lastprofilen, Einspeisebegrenzung und Netzentgelten
- Validierung im Feldtest mit Messdaten aus einem Gewerbebetrieb
- Steigerung des Eigenverbrauchs um 19 Prozent bei gleichzeitiger Schonung der Batterie
#strong[Schlüsselwörter]: Photovoltaik, Batteriespeicher, Regelungstechnik, Eigenverbrauch
]

= Interessen
#resume-pad[
#strong[Energiewende]: Erneuerbare Energien, Sektorenkopplung, Netzausbau

#strong[Sport]: Radfahren, Wandern, Bergsteigen
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Mentor][#link("https://www.vdi.de/bezirksvereine/muenchen")[https\:\/\/www\.vdi\.de\/bezirksvereine\/muenchen]][VDI Junge Ingenieure München][Sept. 2020–Dez. 2024]
- Mentoring von Studierenden der Elektrotechnik und Informationstechnik
- Mitwirkung an Workshops zu Energietechnik, Bewerbung und Berufseinstieg
- Organisation von Exkursionen zu Netzbetreibern und Industrieunternehmen
]