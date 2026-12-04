#set document(
  title: "Lena Hartmann - Bauingenieurin für Tragwerksplanung und Infrastruktur",
  author: "Lena Hartmann",
  keywords: "Tragwerksplanung, Infrastrukturplanung, BIM und CAD, Projektmanagement",
  description: "Résumé of Lena Hartmann",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lena Hartmann]] #v(-0.2em)

#text(size: 1.44em)[Bauingenieurin für Tragwerksplanung und Infrastruktur]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+49 89 45782190")[\+49 89 45782190] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lena.hartmann@hartmann-ingenieure.de")[lena\.hartmann\@hartmann\-ingenieure\.de] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.hartmann-ingenieure.de")[https\:\/\/www\.hartmann\-ingenieure\.de]

Leopoldstraße 42, München, Bayern, Deutschland, 80802

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lena-hartmann-bau")[lena\-hartmann\-bau]
]

= Basisinformationen

#resume-pad[
Bauingenieurin mit über acht Jahren Erfahrung in der Tragwerksplanung, Infrastruktur und Bauüberwachung\. Schwerpunkt auf Brücken, Verkehrsanlagen und nachhaltigen Bauweisen\.

- Tragwerksanalyse und Bemessung von Stahlbeton\-, Stahl\- und Verbundkonstruktionen
- Sicher in BIM\-gestützter Planung, CAD und Projektabwicklung nach HOAI
- Erfahrung in der Zusammenarbeit mit Behörden, Bauherren und ausführenden Firmen
- Strukturierte, lösungsorientierte Arbeitsweise mit hohem Qualitätsanspruch
]

= Ausbildung
#resume-pad[
#resume-subheading[Technische Universität München][#link("https://www.tum.de")[https\:\/\/www\.tum\.de]][Master, Bauingenieurwesen, Punkte: 1,7][Okt. 2012–Sept. 2015]
- Vertiefung in Tragwerksplanung, Baustatik und Stahlbetonbau
- Masterarbeit zur Lebensdauer von Brückenbauwerken unter zyklischer Belastung
- Praktische Projektarbeit zur BIM\-basierten Infrastrukturplanung
#strong[Kurse]: Tragwerksplanung und Baustatik, Stahlbeton\- und Spannbetonbau, Stahlbau und Verbundkonstruktionen, Geotechnik und Grundbau, Verkehrswegebau, Bauinformatik und BIM

#resume-subheading[Hochschule München][#link("https://www.hm.edu")[https\:\/\/www\.hm\.edu]][Bachelor, Bauingenieurwesen, Punkte: 2,1][Okt. 2008–Sept. 2012]
- Grundlagenausbildung in Konstruktion, Statik und Bauwirtschaft
- Bachelorarbeit zur Entwässerung kommunaler Verkehrsflächen
- Teilnahme an interdisziplinären Planungsprojekten
#strong[Kurse]: Mechanik und Festigkeitslehre, Baukonstruktion, Vermessungskunde, Wasserbau und Hydrologie, Baubetrieb und Bauwirtschaft
]

= Berufserfahrung
#resume-pad[
#resume-subheading[Senior Bauingenieurin Tragwerksplanung][#link("https://www.hartmann-ingenieure.de")[https\:\/\/www\.hartmann\-ingenieure\.de]][Ingenieurbüro Hartmann & Partner][Jan. 2021–Heute]
- Leitung der Tragwerksplanung für Brücken\- und Ingenieurbauwerke
- Bemessung und Nachweisführung nach Eurocode für Stahlbeton\- und Stahlkonstruktionen
- Koordination von BIM\-Fachmodellen und Abstimmung mit Architekten und Fachplanern
- Überwachung von Kosten, Terminen und Qualitätsstandards in laufenden Projekten
#strong[Schlüsselwörter]: Tragwerksplanung, Brückenbau, Eurocode, BIM

#resume-subheading[Bauingenieurin Infrastruktur][#link("https://www.mip-planung.de")[https\:\/\/www\.mip\-planung\.de]][Münchner Infrastrukturplanung GmbH][März 2016–Dez. 2020]
- Entwurfs\- und Ausführungsplanung für Straßen, Radwege und Entwässerungsanlagen
- Mitwirkung an Genehmigungsverfahren und Abstimmung mit Behörden und Leitungsträgern
- Erstellung von Leistungsverzeichnissen und Unterstützung der Bauüberwachung
- Präsentation von Planungsständen in Projekt\- und Bürgerbeteiligungsterminen
#strong[Schlüsselwörter]: Infrastruktur, Verkehrsanlagen, Entwässerung, HOAI
]

= Sprachen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Deutsch]: Muttersprache oder zweisprachig], [#strong[Schlüsselwörter]: Muttersprache])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Englisch]: Verhandlungssichere Kenntnisse], [#strong[Schlüsselwörter]: TOEFL 112, Technisches Englisch])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Französisch]: Gute Kenntnisse], [#strong[Schlüsselwörter]: DELF B1])
]

= Fähigkeiten
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tragwerksplanung]: Experte], [#strong[Schlüsselwörter]: Stahlbetonbau, Stahlbau, Verbundbau, Baustatik, Eurocode])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Infrastrukturplanung]: Erfahren], [#strong[Schlüsselwörter]: Brückenbau, Verkehrsanlagen, Straßenplanung, Entwässerung])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[BIM und CAD]: Erfahren], [#strong[Schlüsselwörter]: Revit, AutoCAD Civil 3D, Navisworks, BIM\-Koordination])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Projektmanagement]: Erfahren], [#strong[Schlüsselwörter]: HOAI, Bauüberwachung, Kostenkontrolle, Terminplanung])
]

= Auszeichnungen
#resume-pad[
#resume-subheading[Preis für herausragende Masterarbeit][][Technische Universität München][Nov. 2015]
Auszeichnung für die Untersuchung zur Lebensdauer von Brückenbauwerken unter zyklischer Belastung\.
]

= Zertifikate
#resume-pad[
#resume-subheading[Zertifizierte BIM\-Koordinatorin][#link("https://www.buildingsmart.de")[https\:\/\/www\.buildingsmart\.de]][buildingSMART Deutschland][Juni 2022]

#resume-subheading[Fachplanerin für Brückeninstandsetzung][#link("https://www.bayika.de")[https\:\/\/www\.bayika\.de]][Bayerische Ingenieurekammer\-Bau][Sept. 2020]
]

= Veröffentlichungen
#resume-pad[
#resume-subheading[Lebensdauerbewertung von Brückenbauwerken unter zyklischer Belastung][#link("https://www.ernst-und-sohn.de/bautechnik")[https\:\/\/www\.ernst\-und\-sohn\.de\/bautechnik]][Bautechnik – Zeitschrift für Bauwesen][Apr. 2018]
- Untersuchung von Ermüdungserscheinungen an Stahlbetonbrücken
- Entwicklung eines Bewertungsrahmens für Instandhaltungsstrategien
]

= Projekte
#resume-pad[
#resume-subheading[Sanierung der Isarbrücke Süd][#link("https://www.hartmann-ingenieure.de/projekte/isarbruecke-sued")[https\:\/\/www\.hartmann\-ingenieure\.de\/projekte\/isarbruecke\-sued]][Instandsetzung und Verstärkung einer Straßenbrücke][März 2022–Okt. 2023]
- Tragwerksanalyse und Bemessung der verstärkten Überbaukonstruktion
- Koordination der BIM\-Fachmodelle und Abstimmung mit den Fachplanern
- Begleitung der Bauausführung inklusive Qualitätssicherung
#strong[Schlüsselwörter]: Brückenbau, Stahlbeton, BIM

#resume-subheading[Radwegachse München Nord][#link("https://www.hartmann-ingenieure.de/projekte/radwegachse-muenchen-nord")[https\:\/\/www\.hartmann\-ingenieure\.de\/projekte\/radwegachse\-muenchen\-nord]][Planung einer durchgängigen Radwegverbindung][Apr. 2019–Dez. 2020]
- Entwurfs\- und Ausführungsplanung für 4,2 km Radweg
- Entwässerungsplanung und Abstimmung mit Leitungsträgern
- Bürgerbeteiligung und Präsentation im Stadtrat
#strong[Schlüsselwörter]: Verkehrsplanung, Entwässerung, Bürgerbeteiligung
]

= Interessen
#resume-pad[
#strong[Architektur]: Nachhaltiges Bauen, Stadtplanung, Baukultur

#strong[Sport]: Bergwandern, Radfahren, Rudern
]

= Ehrenamtliche Tätigkeiten
#resume-pad[
#resume-subheading[Projektmitarbeiterin Wasserbau][#link("https://www.ingenieure-ohne-grenzen.org")[https\:\/\/www\.ingenieure\-ohne\-grenzen\.org]][Ingenieure ohne Grenzen e\.V\.][Sept. 2017–Dez. 2019]
- Planung und Begleitung eines Brunnenbauprojekts in Tansania
- Schulung lokaler Partner zu Wartung und nachhaltiger Nutzung
- Erstellung von Entwurfsunterlagen und Kostenkalkulationen
]