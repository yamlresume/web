#set document(
  title: "Dr. Katharina Vogel - Senior Supply Chain Manager | Strategische Beschaffung & Logistik",
  author: "Dr. Katharina Vogel",
  keywords: "Supply Chain Management, Prozess- und Systemkompetenz, Projekt- und Changemanagement, Datenanalyse",
  description: "Résumé of Dr. Katharina Vogel",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Dr\. Katharina Vogel]] #v(-0.2em)

#text(size: 1.44em)[Senior Supply Chain Manager | Strategische Beschaffung & Logistik]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 89 1234 5678")[\+49 89 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:katharina.vogel@scm-vogel.de")[katharina\.vogel\@scm\-vogel\.de] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.katharina-vogel.de")[https\:\/\/www\.katharina\-vogel\.de]

Leopoldstraße 45, München, Bayern, Deutschland, 80802

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/katharina-vogel-sc")[katharina\-vogel\-sc] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/katharinavogel")[katharinavogel]
]

= Basisinformationen

#resume-pad[
- Senior Supply Chain Manager mit über zehn Jahren Erfahrung in der strategischen Beschaffung, Logistikplanung und Lieferkettenoptimierung
- Nachweisliche Erfolge bei der Senkung von Beschaffungskosten, der Verbesserung der Liefertreue und der Erhöhung der Lieferkettenresilienz
- Erfahrung in der Führung crossfunktionaler Teams sowie in der Steuerung komplexer S&OP\- und Transformationsprozesse
- Fundierte Kenntnisse in SAP S\/4HANA, SAP APO, Power BI und datengetriebener Szenarioplanung
- Ausgeprägte Kommunikations\- und Verhandlungsfähigkeiten in Deutsch und Englisch
]

= Ausbildung
#resume-pad[
#resume-subheading[Technische Universität München][#link("https://www.tum.de")[https\:\/\/www\.tum\.de]][Master, Management und Technologie, Punkte: 1,3][Okt. 2012–Sept. 2014]
- Schwerpunkt auf der Verbindung von betriebswirtschaftlichen und technischen Fragestellungen in globalen Lieferketten
- Masterarbeit zur Resilienz kritischer Lieferantenbeziehungen mit Auszeichnung bewertet
- Mitarbeit in einem Forschungsprojekt zur datengetriebenen Bestandsoptimierung
#strong[Kurse]: Produktionsmanagement, Logistik und Supply Chain Management, Operations Research, Beschaffungsstrategien, Prozessoptimierung, Datenanalyse für Betriebswirte

#resume-subheading[Universität Mannheim][#link("https://www.uni-mannheim.de")[https\:\/\/www\.uni\-mannheim\.de]][Bachelor, Betriebswirtschaftslehre, Punkte: 1,7][Okt. 2009–Sept. 2012]
- Fundierte betriebswirtschaftliche Grundausbildung mit quantitativem Schwerpunkt
- Praktikum in der Beschaffung eines mittelständischen Automobilzulieferers
- Mitglied der Hochschulgruppe für Logistik und Operations Management
#strong[Kurse]: Allgemeine Betriebswirtschaftslehre, Mikroökonomie, Statistik, Produktion und Logistik, Kostenrechnung, Internationales Management
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Senior Supply Chain Manager][#link("https://www.siemens.com")[https\:\/\/www\.siemens\.com]][Siemens AG][März 2021–Heute]
- Verantwortung für die strategische Lieferkettenplanung eines Geschäftsbereichs mit einem Beschaffungsvolumen von über 180 Mio\. EUR
- Einführung eines monatlichen S&OP\-Prozesses über vier Produktlinien und Reduktion von Planungsabweichungen um 23 Prozent
- Aufbau eines Frühwarnsystems zur Bewertung von Lieferantenrisiken und Sicherung kritischer Materialverfügbarkeiten
- Leitung eines Teams von sieben Mitarbeitenden in Beschaffung, Disposition und Logistikplanung
- Verhandlung langfristiger Rahmenverträge und Erzielung jährlicher Einsparungen von durchschnittlich 6,5 Prozent
#strong[Schlüsselwörter]: Strategische Beschaffung, Lieferantenmanagement, S&OP, Kostenoptimierung, Risikomanagement

#resume-subheading[Supply Chain Manager][#link("https://www.bmwgroup.com")[https\:\/\/www\.bmwgroup\.com]][BMW Group][Apr. 2016–Feb. 2021]
- Steuerung der Logistikplanung für internationale Fahrzeugprojekte mit über 40 Lieferantenstandorten
- Optimierung von Bestandsstrategien und Reduktion der Lagerkosten um 14 Prozent bei gleichbleibender Liefertreue
- Einführung standardisierter KPI\-Dashboards zur Transparenz von Lieferperformance und Bestandsreichweite
- Mitarbeit an der ERP\-Einführung von SAP S\/4HANA in der Beschaffungs\- und Logistikdomäne
- Moderation von Cross\-Docking\-Workshops zur Verbesserung der Anlieferlogistik
#strong[Schlüsselwörter]: Logistikplanung, Bestandsmanagement, ERP, Prozessautomatisierung, Cross\-Docking

#resume-subheading[Junior Supply Chain Analyst][#link("https://www.boschrexroth.com")[https\:\/\/www\.boschrexroth\.com]][Bosch Rexroth AG][Juli 2014–März 2016]
- Analyse von Beschaffungs\- und Logistikkennzahlen zur Identifikation von Optimierungspotenzialen
- Erstellung monatlicher Forecasts und Szenarioanalysen für kritische Komponenten
- Unterstützung der Beschaffungsleitung bei Lieferantenbewertungen und Verhandlungsvorbereitungen
- Automatisierung wiederkehrender Auswertungen mit Excel VBA und SAP APO
#strong[Schlüsselwörter]: Datenanalyse, KPIs, Beschaffungscontrolling, SAP APO, Forecasting
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: Verhandlungssicher, C1])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Spanisch]: Gute Kenntnisse], [#strong[Schlüsselwörter]: Grundkenntnisse])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Supply Chain Management]: Experte], [#strong[Schlüsselwörter]: Strategische Beschaffung, Lieferantenmanagement, S&OP, Bestandsplanung, Logistiknetzwerke])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Prozess\- und Systemkompetenz]: Erfahren], [#strong[Schlüsselwörter]: SAP S\/4HANA, SAP APO, Power BI, Excel VBA, SQL])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Projekt\- und Changemanagement]: Erfahren], [#strong[Schlüsselwörter]: Lean Six Sigma, Agile Methoden, Stakeholder\-Management, Veränderungsmanagement])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Datenanalyse]: Fortgeschritten], [#strong[Schlüsselwörter]: Forecasting, Szenarioanalyse, KPI\-Reporting, Python])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Supply Chain Excellence Award][][BMW Group][Nov. 2019]
- Auszeichnung für die erfolgreiche Optimierung der Bestandsstrategie in einem internationalen Fahrzeugprojekt
- Anerkennung für die Einführung eines transparenten KPI\-Reportings in der Logistikplanung

#resume-subheading[Preis für herausragende Masterarbeit][][Technische Universität München][Okt. 2014]
- Auszeichnung für die Masterarbeit zur Resilienz kritischer Lieferantenbeziehungen
- Bewertung der Arbeit mit sehr guter Note und Praxisrelevanz für globale Beschaffungsnetzwerke
]

= Zertifikate
#resume-pad[
#resume-subheading[Lean Six Sigma Green Belt][#link("https://www.tuv.com/lean-six-sigma-green-belt")[https\:\/\/www\.tuv\.com\/lean\-six\-sigma\-green\-belt]][TÜV Rheinland][Juni 2018]

#resume-subheading[SAP Certified Application Associate \- Supply Chain Planning][#link("https://www.sap.com/certification.html")[https\:\/\/www\.sap\.com\/certification\.html]][SAP SE][Feb. 2017]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Resiliente Lieferketten durch datengetriebene Szenarioplanung][#link("https://www.zf-logistik.de")[https\:\/\/www\.zf\-logistik\.de]][Zeitschrift für Logistik und Supply Chain Management][Sept. 2020]
- Praxisorientierter Fachbeitrag zur Verbesserung der Lieferkettenresilienz durch Szenarioanalysen
- Diskussion von Frühwarnindikatoren und Governance\-Strukturen für kritische Lieferanten
- Handlungsempfehlungen für Beschaffung, Disposition und Logistikplanung
]

= Projekte
#resume-pad[
#resume-subheading[Lieferketten\-Resilienzprogramm][][Aufbau eines Frühwarnsystems für kritische Lieferanten und Materialien\.][Jan. 2022–Dez. 2023]
- Entwicklung eines Risikomodells zur Bewertung von Lieferanten nach Ausfallwahrscheinlichkeit und Auswirkung
- Einführung eines monatlichen Risikoreviews mit Einkauf, Qualität und Logistik
- Reduktion kritischer Materialengpässe um 31 Prozent innerhalb von zwölf Monaten
#strong[Schlüsselwörter]: Resilienz, Lieferantenrisiko, Frühwarnsystem

#resume-subheading[S&OP\-Prozessoptimierung][][Neugestaltung des monatlichen Planungszyklus für drei Produktbereiche\.][März 2018–Nov. 2019]
- Harmonisierung von Forecast\-, Nachfrage\- und Kapazitätsplanung über drei Produktbereiche
- Definition klarer Rollen und Entscheidungswege im monatlichen S&OP\-Zyklus
- Verbesserung der Forecast\-Genauigkeit um 18 Prozent und Reduktion von Sonderfreigaben
#strong[Schlüsselwörter]: S&OP, Forecast, Prozessoptimierung
]

= Interessen
#resume-pad[
#strong[Logistik und Mobilität]: Fahrradfahren, Schienenverkehr, Städteplanung

#strong[Weiterbildung]: Fachliteratur, Podcasts, Zertifizierungen
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Mentorin für Nachwuchskräfte][#link("https://www.bme.de")[https\:\/\/www\.bme\.de]][Bundesverband Materialwirtschaft, Einkauf und Logistik e\.V\.][Sept. 2019–Heute]
- Mentoring von Nachwuchskräften in den Bereichen Beschaffung und Supply Chain Management
- Mitwirkung an Workshops zu Lieferantenmanagement und Karriereentwicklung
- Unterstützung beim Aufbau eines regionalen Netzwerks für junge Einkäuferinnen und Einkäufer

#resume-subheading[Logistikhelferin][#link("https://www.muenchner-tafel.de")[https\:\/\/www\.muenchner\-tafel\.de]][Münchner Tafel e\.V\.][Jan. 2017–Dez. 2019]
- Unterstützung bei der Planung und Durchführung wöchentlicher Warenverteilungen
- Koordination von Fahrtrouten und Ehrenamtlichen im Logistikteam
- Mitwirkung an der Optimierung von Lager\- und Sortierprozessen
]