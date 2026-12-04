#set document(
  title: "Johanna Weber - Bilanzbuchhalterin mit Schwerpunkt Konzernabschluss und Reporting",
  author: "Johanna Weber",
  keywords: "Buchhaltung und Abschluss, Software und Tools, Controlling und Reporting",
  description: "Résumé of Johanna Weber",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Johanna Weber]] #v(-0.2em)

#text(size: 1.44em)[Bilanzbuchhalterin mit Schwerpunkt Konzernabschluss und Reporting]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 30 4587 2210")[\+49 30 4587 2210] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:johanna.weber@example.com")[johanna\.weber\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.johanna-weber-finance.de")[https\:\/\/www\.johanna\-weber\-finance\.de]

Friedrichstraße 112, Berlin, Berlin, Deutschland, 10117

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/johanna-weber-finance")[johanna\-weber\-finance]
]

= Basisinformationen

#resume-pad[
- Bilanzbuchhalterin mit über acht Jahren Erfahrung in der Finanz\- und Lohnbuchhaltung sowie in der Erstellung von Monats\- und Jahresabschlüssen nach HGB
- Sicher im Umgang mit DATEV, SAP FI\/CO und modernen Reporting\-Tools; hohe Affinität zur Digitalisierung von Buchhaltungsprozessen
- Analytische und strukturierte Arbeitsweise mit Blick für Compliance, interne Kontrollen und Fristen
- Teamorientierte Kommunikation mit Steuerberatern, Wirtschaftsprüfern und Fachabteilungen
]

= Ausbildung
#resume-pad[
#resume-subheading[Humboldt\-Universität zu Berlin][#link("https://www.hu-berlin.de")[https\:\/\/www\.hu\-berlin\.de]][Master, Betriebswirtschaftslehre, Punkte: 1,7][Okt. 2008–Sept. 2010]
- Schwerpunkt in externer Rechnungslegung, Konzernabschluss und betrieblicher Steuerlehre
- Masterarbeit zur Digitalisierung von Abschlussprozessen im Mittelstand
#strong[Kurse]: Rechnungslegung nach HGB und IFRS, Konzernabschluss und Konsolidierung, Steuerlehre und Steuerbilanz, Kosten\- und Leistungsrechnung, Finanzcontrolling
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Bilanzbuchhalterin][#link("https://www.mittelrhein-handel.de")[https\:\/\/www\.mittelrhein\-handel\.de]][Mittelrhein Handels GmbH][Jan. 2018–Heute]
- Verantwortung für Monats\-, Quartals\- und Jahresabschlüsse nach HGB für zwei Tochtergesellschaften
- Erstellung von Konzernabschluss\-Paketen, Abstimmung von Intercompany\-Konten und Pflege des Konsolidierungstools
- Vorbereitung von Umsatzsteuer\-Voranmeldungen, ZM\-Meldungen und Zusammenarbeit mit Steuerberatern
- Weiterentwicklung von DATEV\- und SAP\-FI\-Prozessen, insbesondere Rechnungsprüfung und Anlagenbuchhaltung
- Ansprechpartnerin für Wirtschaftsprüfer und interne Kontrollen
#strong[Schlüsselwörter]: Jahresabschluss, HGB, Konzernabschluss, DATEV, SAP FI, Umsatzsteuer, Interne Kontrollen

#resume-subheading[Finanzbuchhalterin][#link("https://www.nordlicht-consulting.de")[https\:\/\/www\.nordlicht\-consulting\.de]][Nordlicht Consulting AG][März 2013–Dez. 2017]
- Bearbeitung der laufenden Finanzbuchhaltung einschließlich Kreditoren, Debitoren und Bankkonten
- Durchführung von Kontenabstimmungen und Unterstützung bei Monatsabschlüssen
- Erstellung von Auswertungen für das Controlling und Pflege von Kostenstellen
- Optimierung des digitalen Belegworkflows und Einführung eines Archivierungssystems
#strong[Schlüsselwörter]: Finanzbuchhaltung, Kreditoren, Debitoren, Abstimmungen, Kostenstellen, Belegworkflow

#resume-subheading[Buchhalterin][#link("https://www.lindner-partner-steuer.de")[https\:\/\/www\.lindner\-partner\-steuer\.de]][Steuerbüro Lindner & Partner][Aug. 2010–Feb. 2013]
- Führung der Finanzbuchhaltung für kleine und mittelständische Mandanten
- Vorbereitung von Jahresabschlüssen und Steuererklärungen
- Kommunikation mit Mandanten und Finanzämtern
#strong[Schlüsselwörter]: Mandantenbuchhaltung, Jahresabschluss, Steuererklärungen, Kommunikation
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: Business English, IFRS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Französisch]: Gute Kenntnisse], [#strong[Schlüsselwörter]: Grundkenntnisse])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Buchhaltung und Abschluss]: Experte], [#strong[Schlüsselwörter]: HGB, Jahresabschluss, Konzernabschluss, Bilanzierung, Umsatzsteuer])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Software und Tools]: Erfahren], [#strong[Schlüsselwörter]: DATEV, SAP FI\/CO, MS Excel, LucaNet, Power BI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Controlling und Reporting]: Erfahren], [#strong[Schlüsselwörter]: Monatsreporting, Kostenstellenrechnung, Budgetierung, Interne Kontrollen])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Preis für herausragende Abschlussarbeit][][Humboldt\-Universität zu Berlin][Nov. 2010]
- Auszeichnung für eine Masterarbeit zu Automatisierungspotenzialen in der Finanzbuchhaltung
- Bewertung durch die wirtschaftswissenschaftliche Fakultät
]

= Zertifikate
#resume-pad[
#resume-subheading[Bilanzbuchhalterin (IHK)][#link("https://www.ihk.de/berlin")[https\:\/\/www\.ihk\.de\/berlin]][Industrie\- und Handelskammer Berlin][Juni 2016]

#resume-subheading[DATEV\-Anwenderzertifikat Finanzbuchhaltung][#link("https://www.datev.de")[https\:\/\/www\.datev\.de]][DATEV eG][März 2014]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Digitalisierung im Rechnungswesen\: Chancen und Grenzen für den Mittelstand][#link("https://www.hu-berlin.de")[https\:\/\/www\.hu\-berlin\.de]][Humboldt\-Universität zu Berlin][Sept. 2010]
- Abschlussarbeit zu Automatisierungspotenzialen in der Finanzbuchhaltung
- Praxisnahe Empfehlungen für mittelständische Unternehmen
]

= Projekte
#resume-pad[
#resume-subheading[Digitaler Rechnungseingang][#link("https://www.mittelrhein-handel.de/projekte/digitaler-rechnungseingang")[https\:\/\/www\.mittelrhein\-handel\.de\/projekte\/digitaler\-rechnungseingang]][Einführung eines digitalen Rechnungseingangs für zwei Gesellschaften][Feb. 2020–Nov. 2021]
- Analyse bestehender Belegprozesse und Erstellung eines Soll\-Konzepts
- Auswahl und Einführung einer OCR\-gestützten Rechnungsprüfungslösung
- Schulung der Fachabteilungen und Definition von Freigaberegeln
#strong[Schlüsselwörter]: Digitalisierung, Rechnungsprüfung, Prozessoptimierung
]

= Interessen
#resume-pad[
#strong[Sport]: Laufen, Yoga, Wandern

#strong[Lesen]: Fachliteratur, Wirtschaftsnachrichten
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Mentorin für Finanzbildung][#link("https://www.berliner-finanzforum.de")[https\:\/\/www\.berliner\-finanzforum\.de]][Berliner Finanzforum e\.V\.][Sept. 2019–Heute]
- Ehrenamtliche Unterstützung von Jugendlichen bei Fragen zu Budgetplanung und Finanzkompetenz
- Organisation von Workshops zu Haushaltsplanung und Schuldenprävention
]