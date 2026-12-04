#set document(
  title: "Katharina Becker - Senior Vertriebsmanagerin | B2B-Vertrieb & Key Account Management",
  author: "Katharina Becker",
  keywords: "Vertrieb & Akquise, Vertriebsleitung, CRM & Analyse, Kommunikation",
  description: "Résumé of Katharina Becker",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Katharina Becker]] #v(-0.2em)

#text(size: 1.44em)[Senior Vertriebsmanagerin | B2B\-Vertrieb & Key Account Management]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 30 2847 6195")[\+49 30 2847 6195] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:katharina.becker@nordlicht-software.de")[katharina\.becker\@nordlicht\-software\.de] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.katharina-becker-vertrieb.de")[https\:\/\/www\.katharina\-becker\-vertrieb\.de]

Friedrichstraße 118, Berlin, Berlin, Deutschland, 10117

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/katharina-becker-vertrieb")[katharina\-becker\-vertrieb] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/kbecker_sales")[kbecker\_sales]
]

= Basisinformationen

#resume-pad[
- Vertriebsmanagerin mit über neun Jahren Erfahrung im B2B\-Softwarevertrieb und Key\-Account\-Management
- Nachweisbare Erfolge bei Neukundenakquise, Umsatzsteigerung und der Entwicklung langfristiger Kundenbeziehungen
- Starke Führungskompetenz in der Steuerung von Vertriebsteams, Forecasts und CRM\-gestützten Verkaufsprozessen
- Analytische und kommunikationsstarke Persönlichkeit mit Fokus auf nachhaltiges Wachstum und Kundenzufriedenheit
]

= Ausbildung
#resume-pad[
#resume-subheading[Hochschule für Wirtschaft und Recht Berlin][#link("https://www.hwr-berlin.de")[https\:\/\/www\.hwr\-berlin\.de]][Master, Betriebswirtschaftslehre, Punkte: 1,7][Okt. 2012–Sept. 2014]
- Schwerpunkt auf vertriebsorientierter Betriebswirtschaft und internationalem Management
- Praxisnahe Projektarbeit zu Markteintrittsstrategien und Kundenbindungssystemen
- Auslandssemester an der Copenhagen Business School im Bereich Sales Strategy
#strong[Kurse]: Strategisches Vertriebsmanagement, Internationales Marketing, Verhandlungsführung, Finanzcontrolling, Projektmanagement
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Senior Vertriebsmanagerin][#link("https://www.nordlicht-software.de")[https\:\/\/www\.nordlicht\-software\.de]][Nordlicht Software GmbH][Jan. 2021–Heute]
- Verantwortung für den DACH\-Vertrieb eines SaaS\-Produkts mit einem jährlichen Umsatzvolumen von über 12 Mio\. EUR
- Führung eines Teams von acht Vertriebsmitarbeitenden inklusive Coaching, Zielvereinbarung und Performance\-Reviews
- Entwicklung und Umsetzung einer neuen Key\-Account\-Strategie zur Steigerung der Bestandskundenumsätze um 28 %
- Einführung datenbasierter Forecast\-Prozesse in Salesforce und Verkürzung des Sales\-Cycles um durchschnittlich 35 Tage
- Aufbau langfristiger Partnerschaften mit Systemintegratoren und strategischen Technologiepartnern
#strong[Schlüsselwörter]: B2B\-SaaS, Key Account Management, Vertriebsleitung, Forecast, Salesforce

#resume-subheading[Vertriebsmanager][#link("https://www.vr-main.de")[https\:\/\/www\.vr\-main\.de]][Vertriebsagentur RheinMain GmbH][Apr. 2016–Dez. 2020]
- Betreuung von Mittelstandskunden aus Industrie und Logistik mit einem Portfolio aus Software\- und Beratungsleistungen
- Eigenverantwortliche Neukundenakquise über Messen, Outbound\-Kampagnen und Empfehlungsmarketing
- Erzielung einer durchschnittlichen Zielerreichung von 118 % über fünf Geschäftsjahre
- Erstellung von Angeboten, Vertragsverhandlungen und Übergabe an das Delivery\-Team
- Pflege und Qualifizierung einer Leads\-Pipeline mit über 300 aktiven Kontakten
#strong[Schlüsselwörter]: Neukundenakquise, Mittelstand, Verhandlung, Pipeline\-Management

#resume-subheading[Junior Vertriebsmanager][#link("https://www.hanseatic-logistics.de")[https\:\/\/www\.hanseatic\-logistics\.de]][Hanseatic Logistik Solutions AG][Juli 2014–März 2016]
- Unterstützung des Vertriebsteams bei Angebotserstellung, Kundenterminen und Nachverfolgung
- Erstellung von Markt\- und Wettbewerbsanalysen für den Bereich Kontraktlogistik
- Mitverantwortung für die Betreuung von 45 Bestandskunden im norddeutschen Raum
- Vorbereitung und Dokumentation von Vertriebsmeetings und Quartals\-Reviews
#strong[Schlüsselwörter]: Kontraktlogistik, Angebotsmanagement, Marktanalyse, Kundenbetreuung
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: Verhandlungssicher, TOEIC 950])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Spanisch]: Gute Kenntnisse], [#strong[Schlüsselwörter]: Grundkenntnisse])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Vertrieb & Akquise]: Experte], [#strong[Schlüsselwörter]: Neukundengewinnung, Key Account Management, Angebotsmanagement, Vertragsverhandlung])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Vertriebsleitung]: Erfahren], [#strong[Schlüsselwörter]: Teamführung, Coaching, Zielvereinbarung, Performance\-Management])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[CRM & Analyse]: Erfahren], [#strong[Schlüsselwörter]: Salesforce, HubSpot, Power BI, Forecast])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Kommunikation]: Experte], [#strong[Schlüsselwörter]: Präsentation, Verhandlung, Stakeholder\-Management])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Vertriebsmanagerin des Jahres][][Nordlicht Software GmbH][Feb. 2024]
Auszeichnung für herausragende Vertriebsergebnisse, die erfolgreiche Skalierung des DACH\-Teams und die Einführung eines neuen Key\-Account\-Programms\.

#resume-subheading[Bestes Vertriebsteam des Jahres][][Vertriebsagentur RheinMain GmbH][Nov. 2019]
Anerkennung für die höchste Zielerreichung im Mittelstandssegment sowie für exzellentes Teamcoaching und Kundenbindung\.
]

= Zertifikate
#resume-pad[
#resume-subheading[Zertifizierte Vertriebsleitung][#link("https://www.vertriebsakademie.de/zertifikate")[https\:\/\/www\.vertriebsakademie\.de\/zertifikate]][Deutsche Vertriebsakademie][Mai 2022]

#resume-subheading[HubSpot Sales Software Zertifizierung][#link("https://academy.hubspot.de/zertifikate")[https\:\/\/academy\.hubspot\.de\/zertifikate]][HubSpot Academy][Sept. 2021]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Vertrieb im Mittelstand\: Vom Beziehungsgeschäft zur datenbasierten Steuerung][#link("https://www.zfv-vertrieb.de/artikel/vertrieb-im-mittelstand")[https\:\/\/www\.zfv\-vertrieb\.de\/artikel\/vertrieb\-im\-mittelstand]][Zeitschrift für Vertriebsmanagement][März 2023]
- Fachbeitrag zu modernen Vertriebsprozessen in mittelständischen Unternehmen
- Praxisbeispiele zur Verbindung von Key\-Account\-Management und CRM\-Analyse
- Handlungsempfehlungen für Vertriebsleitungen zur Steigerung der Prognosequalität
]

= Projekte
#resume-pad[
#resume-subheading[DACH\-Vertriebsoffensive 2023][#link("https://www.nordlicht-software.de/vertriebsoffensive")[https\:\/\/www\.nordlicht\-software\.de\/vertriebsoffensive]][Programm zur Erschließung neuer Mittelstandsmärkte in der DACH\-Region][Jan. 2023–Dez. 2023]
- Entwicklung einer segmentierten Akquise\-Strategie für Industrie, Handel und Logistik
- Aufbau eines Partnerkanals mit zwölf Systemintegratoren und Technologiepartnern
- Steigerung der qualifizierten Opportunities um 42 % innerhalb von neun Monaten
- Etablierung monatlicher Pipeline\-Reviews und standardisierter Verkaufsplays
#strong[Schlüsselwörter]: DACH, Markterschließung, Partnervertrieb

#resume-subheading[CRM\-Migration und Forecast\-Transparenz][#link("https://www.nordlicht-software.de/crm-forecast")[https\:\/\/www\.nordlicht\-software\.de\/crm\-forecast]][Einführung eines einheitlichen CRM\-Prozesses für das europäische Vertriebsteam][März 2021–Okt. 2021]
- Konsolidierung fragmentierter Kunden\- und Opportunity\-Daten in Salesforce
- Definition verbindlicher Sales\-Stages, Pflichtfelder und Forecast\-Kategorien
- Schulung von 25 Vertriebsmitarbeitenden in Europa
- Verbesserung der Forecast\-Genauigkeit von 62 % auf 89 %
#strong[Schlüsselwörter]: Salesforce, Forecast, Prozessoptimierung
]

= Interessen
#resume-pad[
#strong[Sport]: Laufen, Rudern, Skifahren

#strong[Ehrenamt]: Nachwuchsförderung, Mentoring

#strong[Reisen]: Südamerika, Skandinavien
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Mentorin für Nachwuchsvertrieb][#link("https://www.berliner-vertriebsnetzwerk.de")[https\:\/\/www\.berliner\-vertriebsnetzwerk\.de]][Berliner Vertriebsnetzwerk e\.V\.][Sept. 2018–Heute]
- Mentoring von Berufseinsteigerinnen und Berufseinsteigern im B2B\-Vertrieb
- Organisation von Workshops zu Verhandlungsführung und Kundengesprächen
- Mitwirkung an Networking\-Events und Karriereforen für Hochschulen in Berlin
]