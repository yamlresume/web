#set document(
  title: "Ingrid Solberg - Senior teknisk skribent og dokumentasjonsarkitekt",
  author: "Ingrid Solberg",
  keywords: "Teknisk dokumentasjon, Verktøy og prosess, API-dokumentasjon, Informasjonsarkitektur",
  description: "Résumé of Ingrid Solberg",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Ingrid Solberg]] #v(-0.2em)

#text(size: 1.44em)[Senior teknisk skribent og dokumentasjonsarkitekt]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+47 912 34 567")[\+47 912 34 567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:ingrid.solberg@example.no")[ingrid\.solberg\@example\.no] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://ingridsolberg.no")[https\:\/\/ingridsolberg\.no]

Storgata 15, Oslo, Oslo, Norge, 0155

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/ingridsolberg")[ingridsolberg] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/ingridsolberg")[ingridsolberg]
]

= Grunnleggende informasjon

#resume-pad[
- Teknisk skribent med åtte års erfaring fra programvare\- og skytjenester
- Spesialist på API\-dokumentasjon, brukerveiledninger og docs\-as\-code\-arbeidsflyt
- Erfaren med å strukturere kompleks informasjon for utviklere, sluttbrukere og supportteam
- Sterk på tverrfaglig samarbeid, informasjonsarkitektur og kontinuerlig forbedring av dokumentasjon
]

= Utdanning
#resume-pad[
#resume-subheading[Universitetet i Oslo][#link("https://www.uio.no")[https\:\/\/www\.uio\.no]][Master, Informasjonsvitenskap, Poeng: 3\.9][aug. 2014–juni 2016]
- Fordypning i informasjonsarkitektur og strukturerte dokumentasjonsløsninger
- Prosjekter med brukertesting og evaluering av digitale brukeropplevelser
- Masteroppgave om gjenbruk av innhold i tekniske dokumentasjonsportaler
#strong[Kurs]: Informasjonsarkitektur, Brukerorientert design, Teknisk kommunikasjon, Metadata og kunnskapsorganisering, Webpublisering og innholdsforvaltning

#resume-subheading[Universitetet i Bergen][#link("https://www.uib.no")[https\:\/\/www\.uib\.no]][Bachelor, Nordisk språk og litteratur, Poeng: 3\.8][aug. 2011–juni 2014]
- Solid språkfaglig grunnlag med vekt på klarhet, presisjon og målgruppetilpasning
- Erfaring med korrektur, redigering og kvalitetssikring av fagtekster
#strong[Kurs]: Norsk språkstruktur, Sakprosa og fagskriving, Tekstanalyse, Retorikk og formidling
]

= Arbeidserfaring
#resume-pad[
#resume-subheading[Senior teknisk skribent][#link("https://www.fjordlinesystems.no")[https\:\/\/www\.fjordlinesystems\.no]][Fjordline Systems AS][mars 2021–Nå]
- Ansvarlig for dokumentasjonsstrategien for selskapets API\- og integrasjonsplattform
- Etablerte docs\-as\-code\-arbeidsflyt med Markdown, Git og automatisk publisering
- Ledet arbeidet med informasjonsarkitektur, maler og gjenbrukbare innholdsmoduler
- Samarbeidet tett med utviklere, produktledere og support for å sikre oppdatert og presis dokumentasjon
- Innførte brukertesting og tilbakemeldingssløyfer som reduserte antall supporthenvendelser
#strong[Nøkkelord]: API\-dokumentasjon, Docs\-as\-code, Informasjonsarkitektur, Brukertesting

#resume-subheading[Teknisk skribent][#link("https://www.nordisksky.no")[https\:\/\/www\.nordisksky\.no]][Nordisk Sky AS][aug. 2017–feb. 2021]
- Skrev og vedlikeholdt brukerveiledninger, installasjonsguider og driftsdokumentasjon for skytjenester
- Utviklet dokumentasjonsmaler og bidro til innføring av strukturert skriving i DITA XML
- Koordinerte oversettelser og kvalitetssikret norsk og engelsk dokumentasjon
- Deltok i produktteamets sprintplanlegging og sikret dokumentasjonsbehov tidlig i utviklingsløpet
#strong[Nøkkelord]: Brukerveiledninger, DITA XML, Skyplattform, Oversettelseskoordinering

#resume-subheading[Dokumentasjonskonsulent][#link("https://www.havndigital.no")[https\:\/\/www\.havndigital\.no]][Havn Digital][sep. 2016–juli 2017]
- Kartla og ryddet i eksisterende dokumentasjon for flere digitale tjenester
- Utarbeidet stilguide og redaksjonelle retningslinjer for teknisk innhold
- Produserte hurtigguider, FAQ\-er og opplæringsmateriell for interne og eksterne brukere
- Bidro i innføringen av Confluence som felles kunnskapsbase
#strong[Nøkkelord]: Stilguide, Kunnskapsbase, Opplæringsmateriell, Confluence
]

= Språk
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Norsk]: Morsmål eller tospråklig nivå], [#strong[Nøkkelord]: Morsmål, Bokmål, Nynorsk])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engelsk]: Fullt profesjonelt nivå], [#strong[Nøkkelord]: TOEFL 115, Teknisk skriving])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tysk]: Begrenset arbeidskunnskap], [#strong[Nøkkelord]: Goethe B1, Leseforståelse])
]

= Ferdigheter
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Teknisk dokumentasjon]: Ekspert], [#strong[Nøkkelord]: DITA, Markdown, docs\-as\-code, XML, Sphinx])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Verktøy og prosess]: Avansert], [#strong[Nøkkelord]: Git, Jira, Confluence, Figma, Postman])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[API\-dokumentasjon]: Avansert], [#strong[Nøkkelord]: OpenAPI, Swagger, REST, JSON, YAML])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Informasjonsarkitektur]: Avansert], [#strong[Nøkkelord]: Emnebasert skriving, Gjenbruk, Metadata, Brukertesting])
]

= Utmerkelser
#resume-pad[
#resume-subheading[Årets dokumentasjonsprosjekt][][Fjordline Systems AS][nov. 2023]
- Tildelt for utviklingen av en skalerbar API\-portal med docs\-as\-code og tydelig informasjonsarkitektur
- Anerkjent for målbar reduksjon i supporthenvendelser og raskere onboarding av nye utviklere
]

= Sertifikater
#resume-pad[
#resume-subheading[Certified Professional Technical Communicator][#link("https://www.stc.org/certification")[https\:\/\/www\.stc\.org\/certification]][Society for Technical Communication][mai 2020]
]

= Publikasjoner
#resume-pad[
#resume-subheading[Dokumentasjon som utviklerverktøy][#link("https://www.ntd.no/publikasjoner/dokumentasjon-som-utviklerverktoy")[https\:\/\/www\.ntd\.no\/publikasjoner\/dokumentasjon\-som\-utviklerverktoy]][Norsk Teknisk Dokumentasjonsforening][mars 2021]
- Artikkel om hvordan teknisk dokumentasjon kan integreres i utviklingsprosessen
- Praktiske råd for docs\-as\-code, versjonskontroll og samarbeid mellom skribenter og utviklere
]

= Prosjekter
#resume-pad[
#resume-subheading[FjordDocs API\-portal][#link("https://docs.fjordlinesystems.no")[https\:\/\/docs\.fjordlinesystems\.no]][En samlet dokumentasjonsportal for selskapets API\-er][jan. 2022–nov. 2023]
- Ledet prosjektet fra behovsanalyse til lansering av ny API\-dokumentasjonsportal
- Etablerte OpenAPI\-basert dokumentasjon med automatisk generering og versjonering
- Utformet navigasjon, søk og eksempler som gjorde det enklere for utviklere å komme i gang
- Resultatet var kortere integrasjonstid og færre gjentakende supportspørsmål
#strong[Nøkkelord]: API\-dokumentasjon, Informasjonsarkitektur, Docs\-as\-code
]

= Interesser
#resume-pad[
#strong[Friluftsliv]: Fjellturer, Padling, Langrenn

#strong[Litteratur]: Sakprosa, Oversatt skjønnlitteratur
]

= Frivillig arbeid
#resume-pad[
#resume-subheading[Fagansvarlig for nettsamfunn][#link("https://www.ntd.no")[https\:\/\/www\.ntd\.no]][Norsk Teknisk Dokumentasjonsforening][jan. 2019–Nå]
- Modererer og fasiliterer faglige diskusjoner om teknisk dokumentasjon og informasjonsarkitektur
- Arrangerer nettbaserte fagtreff og deler ressurser om verktøy, metoder og beste praksis
- Bidrar til å styrke fagmiljøet for tekniske skribenter i Norge
]