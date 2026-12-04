#set document(
  title: "Astrid Lunde - Senior regnskapsfører og statsautorisert regnskapsfører",
  author: "Astrid Lunde",
  keywords: "Regnskap og rapportering, Regnskapssystemer, Analyse og compliance",
  description: "Résumé of Astrid Lunde",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "no", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Astrid Lunde]] #v(-0.2em)

#text(size: 1.44em)[Senior regnskapsfører og statsautorisert regnskapsfører]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+47 22 33 44 55")[\+47 22 33 44 55] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:astrid.lunde@example.no")[astrid\.lunde\@example\.no] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.astridlunde.no")[https\:\/\/www\.astridlunde\.no]

Karl Johans gate 12, Oslo, Oslo, Norge, 0150

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/astridlunde")[astridlunde]
]

= Grunnleggende informasjon

#resume-pad[
- Erfaren regnskapsfører med over 8 års praksis fra revisjon og regnskapsføring for små og mellomstore bedrifter
- Sterk kompetanse innen årsoppgjør, månedsoppgjør, NGAAP, IFRS og skatterapportering
- Dokumentert evne til å forbedre prosesser, automatisere avstemminger og lede prosjektteam
- Opptatt av nøyaktighet, fristoverholdelse og god kommunikasjon med kunder og revisorer
]

= Utdanning
#resume-pad[
#resume-subheading[Norges Handelshøyskole][#link("https://www.nhh.no")[https\:\/\/www\.nhh\.no]][Master, Regnskap og revisjon, Poeng: 3\.8][aug. 2014–juni 2016]
- Fordypning i finansregnskap, revisjon og skatterett
- Skrev masteroppgave om intern kontroll i mellomstore foretak
- Gjennomførte casebaserte prosjekter i samarbeid med næringslivet
#strong[Kurs]: Finansregnskap, Revisjonsteori, Skatterett, Bedriftsøkonomi, Konsernregnskap, Intern kontroll
]

= Arbeidserfaring
#resume-pad[
#resume-subheading[Senior regnskapsfører][#link("https://www.bdo.no")[https\:\/\/www\.bdo\.no]][BDO Norge AS][mars 2020–Nå]
- Ansvarlig for månedsoppgjør og årsoppgjør for en portefølje på 25 SMV\-kunder
- Utarbeider årsregnskap, skattemelding og konsernrapportering etter NGAAP og IFRS
- Leder og kvalitetssikrer arbeidet til to juniorregnskapsførere
- Har initiert automatisering av avstemminger og rapportering i Power BI
- Fungerer som faglig kontaktperson mot revisorer og skattemyndigheter
#strong[Nøkkelord]: Årsoppgjør, Månedsoppgjør, NGAAP, IFRS, Prosessforbedring

#resume-subheading[Regnskapsfører][#link("https://www.grantthornton.no")[https\:\/\/www\.grantthornton\.no]][Grant Thornton Norge][aug. 2016–feb. 2020]
- Bokførte løpende transaksjoner, avstemte bank\- og leverandørreskontro og utarbeidet MVA\-oppgjør
- Forberedte månedlige ledelsesrapporter og budsjettavviksanalyser for kunder
- Assisterte ved årsoppgjør og hadde tett samarbeid med revisor
- Bidro til å redusere gjennomsnittlig lukketid for månedsoppgjør fra 8 til 5 dager
#strong[Nøkkelord]: Bokføring, MVA, Lønn, Rapportering
]

= Språk
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Norsk]: Morsmål eller tospråklig nivå], [#strong[Nøkkelord]: Morsmål])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engelsk]: Fullt profesjonelt nivå], [#strong[Nøkkelord]: TOEFL 105, IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tysk]: Begrenset arbeidskunnskap], [#strong[Nøkkelord]: Forretningstysk])
]

= Ferdigheter
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Regnskap og rapportering]: Ekspert], [#strong[Nøkkelord]: Årsoppgjør, Månedsoppgjør, NGAAP, IFRS, Konsernregnskap])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Regnskapssystemer]: Avansert], [#strong[Nøkkelord]: Visma Business, SAP Business One, Xledger, Excel, Power BI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Analyse og compliance]: Avansert], [#strong[Nøkkelord]: Intern kontroll, Skattemelding, MVA\-oppgjør, Risikostyring, Prosessforbedring])
]

= Utmerkelser
#resume-pad[
#resume-subheading[Årets regnskapsfører][][BDO Norge AS][des. 2022]
- Tildelt for fremragende faglig kvalitet, kundetilfredshet og bidrag til automatisering av regnskapsprosesser
]

= Sertifikater
#resume-pad[
#resume-subheading[Statsautorisert regnskapsfører][#link("https://www.finanstilsynet.no")[https\:\/\/www\.finanstilsynet\.no]][Finanstilsynet][juni 2019]

#resume-subheading[IFRS\-sertifisering][#link("https://www.icaew.com")[https\:\/\/www\.icaew\.com]][ICAEW][mai 2021]
]

= Publikasjoner
#resume-pad[
#resume-subheading[Digitalisering av månedsoppgjør i små og mellomstore bedrifter][#link("https://www.magma.no")[https\:\/\/www\.magma\.no]][Magma][nov. 2023]
- Fagartikkel om hvordan automatisering og dataanalyse kan redusere lukketid og feil i månedsoppgjør
- Basert på erfaringer fra 20 norske SMV\-kunder
]

= Prosjekter
#resume-pad[
#resume-subheading[Automatisert månedsoppgjør][#link("https://www.bdo.no")[https\:\/\/www\.bdo\.no]][Internt prosjekt for å automatisere avstemminger og ledelsesrapportering\.][jan. 2022–juni 2022]
- Kartla manuelle trinn i månedsoppgjøret og identifiserte flaskehalser
- Bygde Excel\- og Power BI\-maler for avstemming og avviksanalyse
- Reduserte manuelt arbeid med omtrent 30 prosent for pilotkundene
#strong[Nøkkelord]: Automatisering, Power BI, Avstemming, Rapportering
]

= Interesser
#resume-pad[
#strong[Friluftsliv]: Fjellturer, Ski, Padling

#strong[Musikk]: Piano, Konserter
]

= Frivillig arbeid
#resume-pad[
#resume-subheading[Økonomiansvarlig][#link("https://www.rodekors.no")[https\:\/\/www\.rodekors\.no]][Oslo Røde Kors][jan. 2018–Nå]
- Ansvarlig for budsjett, regnskap og rapportering for lokalforeningens aktiviteter
- Forbedret rutiner for bilagsbehandling og avstemming av bankkontoer
- Bidro til å sikre god økonomisk kontroll og åpenhet i frivillig arbeid
]