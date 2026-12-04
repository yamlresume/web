#set document(
  title: "Sanne de Vries - Openbaar apotheker met focus op patiëntveiligheid en kwaliteitszorg",
  author: "Sanne de Vries",
  keywords: "Farmacotherapie, Patiëntenzorg, Kwaliteitszorg, Apotheekautomatisering",
  description: "Résumé of Sanne de Vries",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Sanne de Vries]] #v(-0.2em)

#text(size: 1.44em)[Openbaar apotheker met focus op patiëntveiligheid en kwaliteitszorg]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+31 20 555 0148")[\+31 20 555 0148] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:sanne.devries@apotheekzuid.nl")[sanne\.devries\@apotheekzuid\.nl] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.apotheekzuid.nl/team/sanne-de-vries")[https\:\/\/www\.apotheekzuid\.nl\/team\/sanne\-de\-vries]

Prinsengracht 412, Amsterdam, Noord\-Holland, Nederland, 1016 JC

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/sanne-de-vries-farmacie")[sanne\-de\-vries\-farmacie]
]

= Basis Informatie

#resume-pad[
- Ervaren openbaar apotheker met een master in de farmacie en ruime kennis van farmacotherapie, medicatiebeoordeling en patiëntenvoorlichting\.
- Sterk in het signaleren en voorkomen van medicatiefouten, het opzetten van kwaliteitsverbeteringen en het samenwerken met huisartsen en specialisten\.
- Combineert analytisch denken met heldere communicatie; weet complexe farmacologische informatie begrijpelijk over te brengen aan patiënten en zorgverleners\.
- Gemotiveerd om de toegankelijkheid en veiligheid van farmaceutische zorg in de eerste lijn te verbeteren\.
]

= Opleidingen
#resume-pad[
#resume-subheading[Universiteit Utrecht][#link("https://www.uu.nl")[https\:\/\/www\.uu\.nl]][Master, Farmacie, Score: 8,2][sep 2015–jul 2021]
- Afgestudeerd met specialisatie in farmacotherapie en eerstelijnszorg\.
- Onderzoek gedaan naar medicatiebeoordeling bij ouderen met polyfarmacie\.
- Stages gelopen in een openbare apotheek en een ziekenhuisapotheek\.
#strong[Cursussen]: Farmacotherapie, Klinische farmacie, Medicatiebewaking, Patiëntenvoorlichting, Farmaco\-epidemiologie, Kwaliteitszorg in de farmacie

#resume-subheading[Rijksuniversiteit Groningen][#link("https://www.rug.nl")[https\:\/\/www\.rug\.nl]][Bachelor, Farmaceutische Wetenschappen, Score: 7,9][sep 2012–jun 2015]
- Brede basis gelegd in de farmaceutische wetenschappen en geneesmiddelenontwikkeling\.
- Praktijkervaring opgedaan in laboratoriumonderzoek en farmacologische analyse\.
#strong[Cursussen]: Organische chemie, Fysiologie, Farmacologie, Analytische chemie
]

= Werkervaring
#resume-pad[
#resume-subheading[Openbaar apotheker][#link("https://www.apotheekzuid.nl")[https\:\/\/www\.apotheekzuid\.nl]][Apotheek Zuid][sep 2021–Heden]
- Verantwoordelijk voor farmaceutische zorg, medicatiebewaking en patiëntenvoorlichting in een drukke stedelijke apotheek\.
- Voert gestructureerde medicatiebeoordelingen uit bij chronisch zieken en ouderen met polyfarmacie\.
- Werkt samen met huisartsen, praktijkondersteuners en specialisten aan veilige en effectieve farmacotherapie\.
- Begeleidt apothekersassistenten en stagiairs bij complexe medicatievragen en kwaliteitsprocedures\.
- Draagt bij aan het opstellen en monitoren van kwaliteitsindicatoren en veiligheidsmeldingen\.
#strong[Trefwoorden]: Medicatiebeoordeling, Patiëntveiligheid, Farmacotherapie, Kwaliteitszorg

#resume-subheading[Farmaceutisch consulent][#link("https://www.apotheekdeboei.nl")[https\:\/\/www\.apotheekdeboei\.nl]][Apotheek De Boei][mrt 2018–aug 2019]
- Adviseerde patiënten over correct gebruik van geneesmiddelen en hulpmiddelen\.
- Ondersteunde bij medicatiebewaking, voorraadbeheer en het afhandelen van recepten\.
- Ontwikkelde voorlichtingsmateriaal over antibioticagebruik en therapietrouw\.
#strong[Trefwoorden]: Voorlichting, Therapietrouw, Medicatiebewaking
]

= Talen
#resume-pad[
#strong[Nederlands]: Moedertaal of tweetalige vaardigheid

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engels]: Volledige professionele vaardigheid], [#strong[Trefwoorden]: TOEFL 112])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Duits]: Beperkte werkvaardigheid], [#strong[Trefwoorden]: Basiskennis])
]

= Vaardigheden
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Farmacotherapie]: Expert], [#strong[Trefwoorden]: Medicatiebeoordeling, Polyfarmacie, Nierfunctie, Interacties, Chronische zorg])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Patiëntenzorg]: Geavanceerd], [#strong[Trefwoorden]: Voorlichting, Therapietrouw, Samen beslissen, Ouderenzorg])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Kwaliteitszorg]: Geavanceerd], [#strong[Trefwoorden]: FMEA, Veiligheidsmeldingen, Indicatoren, Audits])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Apotheekautomatisering]: Geavanceerd], [#strong[Trefwoorden]: AIS, Zorgdomein, EPD, Robotsysteem])
]

= Onderscheidingen
#resume-pad[
#resume-subheading[Publieksprijs Patiëntveiligheid][][Amsterdamse Apothekers Vereniging][nov 2023]
- Ontvangen voor het project Medicatiecheck Thuis, waarmee medicatiefouten bij thuiswonende ouderen werden teruggedrongen\.
- Erkend voor heldere patiëntcommunicatie en structurele samenwerking met huisartsenpraktijken\.
]

= Certificaten
#resume-pad[
#resume-subheading[Kwaliteitsfunctionaris Openbare Farmacie][#link("https://www.knmp.nl")[https\:\/\/www\.knmp\.nl]][KNMP][mei 2022]

#resume-subheading[Farmacotherapie bij Ouderen][#link("https://www.centraalfarma.nl")[https\:\/\/www\.centraalfarma\.nl]][Stichting Centraal Farma][feb 2023]
]

= Publicaties
#resume-pad[
#resume-subheading[Patiëntgerichte medicatiebeoordeling bij polyfarmacie in de eerste lijn][#link("https://www.nft.nl")[https\:\/\/www\.nft\.nl]][Nederlands Farmaceutisch Tijdschrift][mrt 2023]
- Beschrijft een praktijkonderzoek naar gestructureerde medicatiebeoordelingen bij ouderen\.
- Laat zien dat samenwerking tussen apotheker en huisarts leidt tot minder potentieel ongeschikte medicatie\.
]

= Projecten
#resume-pad[
#resume-subheading[Medicatiecheck Thuis][#link("https://www.apotheekzuid.nl/projecten/medicatiecheck-thuis")[https\:\/\/www\.apotheekzuid\.nl\/projecten\/medicatiecheck\-thuis]][Digitaal hulpmiddel voor gestructureerde medicatiebeoordeling aan huis\.][jan 2022–dec 2023]
- Ontwikkelde een checklist en gespreksprotocol voor apothekers en assistenten\.
- Implementeerde de aanpak in drie Amsterdamse apotheken\.
- Leidde tot 28% minder potentieel ongeschikte medicatie bij deelnemende patiënten\.
#strong[Trefwoorden]: Medicatiebeoordeling, Ouderenzorg, Patiëntveiligheid
]

= Interesses
#resume-pad[
#strong[Hardlopen]: Halve marathon, Trailrunning

#strong[Koken]: Mediterraan, Vegetarisch

#strong[Vrijwilligerswerk]: Gezondheidsvoorlichting, Ouderen
]

= Vrijwilligerswerk
#resume-pad[
#resume-subheading[Vrijwilliger medicatievoorlichting][#link("https://www.stichtinggezondheidamsterdam.nl")[https\:\/\/www\.stichtinggezondheidamsterdam\.nl]][Stichting Gezondheid Amsterdam][jan 2022–Heden]
- Geeft voorlichtingsbijeenkomsten over veilig medicatiegebruik aan ouderen en mantelzorgers\.
- Ontwikkelt begrijpelijke folders en beantwoordt vragen tijdens gezondheidsmarkten\.
- Werkt samen met wijkcentra en huisartsenpraktijken om laagdrempelige voorlichting te bieden\.
]