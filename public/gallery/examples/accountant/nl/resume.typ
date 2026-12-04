#set document(
  title: "Sanne de Vries - Senior Accountant met focus op financiële rapportage",
  author: "Sanne de Vries",
  keywords: "Financiële rapportage, Accountingsoftware, Audit en compliance, Data-analyse",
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

#text(size: 1.44em)[Senior Accountant met focus op financiële rapportage]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+31 20 123 4567")[\+31 20 123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:sanne.devries@example.nl")[sanne\.devries\@example\.nl] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.sannedevries.nl")[https\:\/\/www\.sannedevries\.nl]

Keizersgracht 123, Amsterdam, Noord\-Holland, Nederland, 1015 CJ

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/sanne-de-vries")[sanne\-de\-vries]
]

= Basis Informatie

#resume-pad[
- Senior accountant met 10\+ jaar ervaring in financiële rapportage, jaarafsluiting en externe verslaggeving
- Sterk in IFRS en Dutch GAAP, met bewezen ervaring in auditprocessen en interne controle
- Analytisch, gestructureerd en communicatief vaardig; gewend aan samenwerken met auditcommissies en stakeholders
- Ervaren in het verbeteren van financiële processen en het aansturen van junior collega\'s
]

= Opleidingen
#resume-pad[
#resume-subheading[Universiteit van Amsterdam][#link("https://www.uva.nl")[https\:\/\/www\.uva\.nl]][Master, Accountancy en Control, Score: 8\.2][sep 2012–jul 2014]
- Afgestudeerd met focus op externe verslaggeving en audit
- Scriptie over transparantie in MKB\-jaarrekeningen
#strong[Cursussen]: Externe verslaggeving, Audit en Assurance, Financiële analyse, Corporate Governance, Belastingrecht voor accountants

#resume-subheading[Hogeschool van Amsterdam][#link("https://www.hva.nl")[https\:\/\/www\.hva\.nl]][Bachelor, Bedrijfseconomie, Score: 7\.8][sep 2008–jul 2012]
- Basis gelegd voor financiële rapportage en administratieve processen
- Stage bij een regionaal accountantskantoor
#strong[Cursussen]: Financiële administratie, Management accounting, Statistiek, Bedrijfsrecht
]

= Werkervaring
#resume-pad[
#resume-subheading[Senior Accountant][#link("https://www.lumenfinancial.nl")[https\:\/\/www\.lumenfinancial\.nl]][Lumen Financial Services][jan 2021–Heden]
- Verantwoordelijk voor maand\- en jaarafsluiting volgens IFRS en Dutch GAAP
- Coördineert externe audit en zorgt voor tijdige aanlevering van auditdossiers
- Verbeterde het consolidatieproces, waardoor de doorlooptijd met 20% afnam
- Begeleidt twee junior accountants bij hun professionele ontwikkeling
- Rapporteert financiële resultaten aan het managementteam en de auditcommissie
#strong[Trefwoorden]: IFRS, Dutch GAAP, Consolidatie, Financiële rapportage, Audit

#resume-subheading[Accountant][#link("https://www.groenendaalpartners.nl")[https\:\/\/www\.groenendaalpartners\.nl]][Groenendaal & Partners][sep 2017–dec 2020]
- Stelde jaarrekeningen op voor MKB\-cliënten en verzorgde fiscale aangiftes
- Voerde interim\-controles uit en signaleerde verbeterpunten in administratieve processen
- Onderhield contacten met cliënten over financiële rapportages en compliance
- Droeg bij aan kennisdeling over wet\- en regelgeving binnen het team
#strong[Trefwoorden]: Jaarrekening, MKB, Fiscale aangifte, Interne controle

#resume-subheading[Accounting Associate][#link("https://www.deboerfinance.nl")[https\:\/\/www\.deboerfinance\.nl]][De Boer Finance][sep 2014–aug 2017]
- Verwerkte financiële transacties en bereidde maandelijkse rapportages voor
- Ondersteunde de controllers bij budgettering en variance\-analyse
- Hield grootboek en crediteuren\-\/debiteurenadministratie nauwkeurig bij
#strong[Trefwoorden]: Grootboek, Budgettering, Variance\-analyse, Crediteuren
]

= Talen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Nederlands]: Moedertaal of tweetalige vaardigheid], [#strong[Trefwoorden]: Moedertaal])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engels]: Volledige professionele vaardigheid], [#strong[Trefwoorden]: Cambridge C1, Zakelijke communicatie])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Duits]: Beperkte werkvaardigheid], [#strong[Trefwoorden]: Goethe\-Zertifikat B2])
]

= Vaardigheden
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Financiële rapportage]: Expert], [#strong[Trefwoorden]: IFRS, Dutch GAAP, Consolidatie, Maandafsluiting, Jaarrekening])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Accountingsoftware]: Geavanceerd], [#strong[Trefwoorden]: SAP S\/4HANA, Exact Online, AFAS, Excel, Power BI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Audit en compliance]: Geavanceerd], [#strong[Trefwoorden]: Interne controle, Risk management, SOX, Auditdossiers])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Data\-analyse]: Intermediair], [#strong[Trefwoorden]: SQL, Power Query, Tableau, Forecasting])
]

= Onderscheidingen
#resume-pad[
#resume-subheading[Scriptieprijs Bedrijfseconomie][][Hogeschool van Amsterdam][jun 2012]
Prijs voor de best beoordeelde bachelorscriptie over financiële transparantie in het MKB\.
]

= Certificaten
#resume-pad[
#resume-subheading[Certified Internal Auditor (CIA)][#link("https://www.theiia.org")[https\:\/\/www\.theiia\.org]][Institute of Internal Auditors][nov 2019]
]

= Publicaties
#resume-pad[
#resume-subheading[Transparantie in MKB\-jaarrekeningen][#link("https://www.accountancymagazine.nl")[https\:\/\/www\.accountancymagazine\.nl]][Accountancy Magazine][mrt 2022]
- Artikel over de praktische toepassing van transparantievereisten in MKB\-jaarrekeningen
- Gebaseerd op praktijkonderzoek binnen meerdere financiële organisaties
]

= Projecten
#resume-pad[
#resume-subheading[IFRS 16\-implementatie][][Implementatie van de nieuwe lease\-standaard binnen een financiële organisatie\.][feb 2021–okt 2021]
- Inventariseerde leasecontracten en vertaalde deze naar IFRS 16\-berekeningen
- Richtte rapportages en controles in voor leaseverplichtingen
- Trainde finance\-collega\'s in de nieuwe werkwijze en rapportagevereisten
#strong[Trefwoorden]: IFRS 16, Leaseadministratie, Procesinrichting
]

= Interesses
#resume-pad[
#strong[Duurzaamheid]: Energiecoöperaties, Circulaire economie

#strong[Sport]: Hardlopen, Zeilen, Wielrennen
]

= Vrijwilligerswerk
#resume-pad[
#resume-subheading[Vrijwilliger financiële coaching][#link("https://www.financiele-educatie.nl")[https\:\/\/www\.financiele\-educatie\.nl]][Stichting Financiële Educatie][sep 2019–Heden]
- Geeft financiële coaching aan gezinnen met een kwetsbare financiële situatie
- Helpt bij het opstellen van budgetten en het begrijpen van financiële overzichten
- Werkt samen met maatschappelijk werkers aan duurzame financiële oplossingen
]