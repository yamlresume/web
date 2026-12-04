#set document(
  title: "Lisa van den Berg - Civiel Ingenieur | Waterbouw & Infrastructuur",
  author: "Lisa van den Berg",
  keywords: "Waterbouw, Constructief Ontwerp, Projectmanagement, Data en Software",
  description: "Résumé of Lisa van den Berg",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "nl", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lisa van den Berg]] #v(-0.2em)

#text(size: 1.44em)[Civiel Ingenieur | Waterbouw & Infrastructuur]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+31 6 1234 5678")[\+31 6 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lisa.vandenberg@example.nl")[lisa\.vandenberg\@example\.nl] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://lisavandenberg.nl")[https\:\/\/lisavandenberg\.nl]

Maliebaan 45, Utrecht, Utrecht, Nederland, 3581 CD

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lisavandenberg")[lisavandenberg] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/lisavdberg")[lisavdberg]
]

= Basis Informatie

#resume-pad[
- Civiel ingenieur met 7\+ jaar ervaring in waterbouw, infrastructuur en stedelijke ontwikkeling
- Sterk in het vertalen van complexe technische vraagstukken naar haalbare en duurzame ontwerpen
- Ervaren in projectmanagement, stakeholdermanagement en het aansturen van multidisciplinaire teams
- Gedreven door klimaatadaptatie, circulariteit en een leefbare openbare ruimte
]

= Opleidingen
#resume-pad[
#resume-subheading[Technische Universiteit Delft][#link("https://www.tudelft.nl")[https\:\/\/www\.tudelft\.nl]][Master, Civiele Techniek, Score: 8\.3\/10][sep 2014–jul 2016]
- Afgestudeerd met specialisatie in waterbouw en kustwaterstaatkunde
- Afstudeeronderzoek naar de invloed van klimaatverandering op dijken langs het Markermeer
- Certificaten behaald voor Constructief Ontwerp en Projectmanagement
#strong[Cursussen]: Waterbouwkunde, Constructief Ontwerp, Hydrologie, Geotechniek, Projectmanagement, Duurzame Infrastructuur
]

= Werkervaring
#resume-pad[
#resume-subheading[Senior Civiel Ingenieur][#link("https://www.deltainfra.nl")[https\:\/\/www\.deltainfra\.nl]][Delta Infra Advies][jan 2021–Heden]
- Verantwoordelijk voor het ontwerp en de uitvoering van dijkversterkingsprojecten langs de Nederlandse kust
- Leidt multidisciplinaire projectteams van 8 tot 12 professionals en bewaakt planning, budget en kwaliteit
- Ontwikkelt duurzame oplossingen voor klimaatadaptatie en natuur\-inclusieve waterbouw
- Onderhoudt contacten met Rijkswaterstaat, waterschappen en gemeenten
#strong[Trefwoorden]: Waterbouw, Infrastructuur, Duurzaamheid, BIM

#resume-subheading[Civiel Ingenieur][#link("https://www.utrecht.nl")[https\:\/\/www\.utrecht\.nl]][Gemeente Utrecht][sep 2016–dec 2020]
- Ontwierp en begeleidde de herinrichting van openbare ruimte en stedelijke infrastructuur
- Voerde technische haalbaarheidsstudies uit voor bruggen, kades en rioleringssystemen
- Werkte samen met architecten, aannemers en bewoners aan integrale gebiedsontwikkeling
- Bewaakte vergunningen en zorgde voor naleving van veiligheids\- en milieueisen
#strong[Trefwoorden]: Stedelijke Inrichting, Wegenbouw, Riolering, Participatie
]

= Talen
#resume-pad[
#strong[Nederlands]: Moedertaal of tweetalige vaardigheid

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engels]: Volledige professionele vaardigheid], [#strong[Trefwoorden]: TOEFL 105])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Duits]: Beperkte werkvaardigheid], [#strong[Trefwoorden]: Goethe B1])
]

= Vaardigheden
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Waterbouw]: Expert], [#strong[Trefwoorden]: Dijkversterking, Kustwaterbouw, Hydraulica, Rivierkunde])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Constructief Ontwerp]: Geavanceerd], [#strong[Trefwoorden]: Betonconstructies, Staalconstructies, SCIA Engineer, AutoCAD Civil 3D])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Projectmanagement]: Geavanceerd], [#strong[Trefwoorden]: PRINCE2, Scrum, Stakeholdermanagement, Planning])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Data en Software]: Intermediair], [#strong[Trefwoorden]: Python, GIS, QGIS, BIM])
]

= Onderscheidingen
#resume-pad[
#resume-subheading[Beste Afstudeerproject Waterbouw][][Technische Universiteit Delft][jul 2016]
Prijs voor het meest innovatieve afstudeeronderzoek naar duurzame dijkversterking en klimaatadaptatie\.
]

= Certificaten
#resume-pad[
#resume-subheading[VCA VOL][#link("https://www.ssvv.nl/certificering/vca")[https\:\/\/www\.ssvv\.nl\/certificering\/vca]][SSVV][mrt 2018]

#resume-subheading[PRINCE2 Foundation][#link("https://www.axelos.com/certifications/prince2")[https\:\/\/www\.axelos\.com\/certifications\/prince2]][AXELOS][nov 2019]

#resume-subheading[BIM Basis][#link("https://www.bimloket.nl")[https\:\/\/www\.bimloket\.nl]][BIM Loket][feb 2020]
]

= Publicaties
#resume-pad[
#resume-subheading[Duurzame dijkversterking in de praktijk][#link("https://www.otar.nl/publicaties/duurzame-dijkversterking")[https\:\/\/www\.otar\.nl\/publicaties\/duurzame\-dijkversterking]][OTAR][okt 2021]
- Artikel over natuur\-inclusieve dijkversterking en de toepassing van circulaire materialen
- Gepresenteerd op het Nationaal Waterbouwkunde Congres 2021
]

= Projecten
#resume-pad[
#resume-subheading[Herinrichting Stationsplein Utrecht][#link("https://www.utrecht.nl/stationsplein")[https\:\/\/www\.utrecht\.nl\/stationsplein]][Herinrichting van het stationsplein met meer ruimte voor voetgangers en groen\.][feb 2022–nov 2023]
- Ontwerp en uitvoering van een autoluw stationsplein met brede trottoirs en fietsvoorzieningen
- Integratie van regenwaterbuffering en groene zones voor klimaatadaptatie
- Samenwerking met ProRail, NS en bewonersplatforms
#strong[Trefwoorden]: Stedelijke Inrichting, Duurzaamheid, Verkeerskunde

#resume-subheading[Dijkversterking Markermeer][#link("https://www.deltainfra.nl/projecten/markermeer")[https\:\/\/www\.deltainfra\.nl\/projecten\/markermeer]][Versterking van een dijkvak langs het Markermeer\.][mrt 2018–dec 2020]
- Technisch ontwerp en uitvoeringsbegeleiding van een 4 kilometer lang dijkvak
- Toepassing van zandige oplossingen en natuur\-inclusieve voorzieningen
- Risicoanalyse en veiligheidsbeoordeling volgens het Wettelijk Beoordelingsinstrumentarium
#strong[Trefwoorden]: Waterbouw, Dijkversterking, Risicoanalyse
]

= Interesses
#resume-pad[
#strong[Duurzaamheid]: Circulair Bouwen, Energietransitie, Klimaatadaptatie

#strong[Sport]: Hardlopen, Wielrennen, Zeilen
]

= Vrijwilligerswerk
#resume-pad[
#resume-subheading[Gastdocent][#link("https://www.techniekpromotie.nl")[https\:\/\/www\.techniekpromotie\.nl]][Stichting Techniekpromotie][sep 2019–Heden]
- Verzorgt gastlessen op middelbare scholen over civiele techniek en waterbouw
- Inspireert jongeren voor techniek en duurzame infrastructuur
]