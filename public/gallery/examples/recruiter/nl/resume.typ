#set document(
  title: "Sanne de Vries - Senior Corporate Recruiter",
  author: "Sanne de Vries",
  keywords: "Recruitment, Employer Branding, HR Analytics, Tools",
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

#text(size: 1.44em)[Senior Corporate Recruiter]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+31 6 12345678")[\+31 6 12345678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:sanne.devries@example.nl")[sanne\.devries\@example\.nl] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.sannedevries.nl")[https\:\/\/www\.sannedevries\.nl]

Keizersgracht 123, Amsterdam, Noord\-Holland, Nederland, 1015 CJ

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/sannedevries")[sannedevries] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/sannedevries")[sannedevries]
]

= Basis Informatie

#resume-pad[
- Ervaren recruiter met 8\+ jaar ervaring in het werven van talent voor tech\- en finance\-organisaties
- Sterk in het opbouwen van duurzame kandidatenrelaties en het verbeteren van de candidate experience
- Data\-gedreven aanpak voor sourcing, selectie en employer branding
- Teamspeler met uitstekende communicatieve vaardigheden in Nederlands en Engels
]

= Opleidingen
#resume-pad[
#resume-subheading[Universiteit van Amsterdam][#link("https://www.uva.nl")[https\:\/\/www\.uva\.nl]][Master, Arbeids\- en Organisatiepsychologie, Score: 8\.2][sep 2014–jul 2016]
- Gespecialiseerd in personeelsselectie, assessment en arbeidsmotivatie
- Onderzoek gedaan naar de invloed van employer branding op sollicitanten
- Scriptie bekroond met een 8,5
#strong[Cursussen]: Personeelsselectie en Assessment, Arbeidsmotivatie en Prestaties, Organisatiecultuur en Verandering, Human Resource Management, Onderzoeksmethoden in de Psychologie

#resume-subheading[Hogeschool van Amsterdam][#link("https://www.hva.nl")[https\:\/\/www\.hva\.nl]][Bachelor, Human Resource Management, Score: 7\.8][sep 2010–jul 2014]
- Basis gelegd voor recruitment en HR\-processen
- Stage gelopen bij een recruitmentbureau in Amsterdam
#strong[Cursussen]: Werving en Selectie, Arbeidsrecht, Organisatiegedrag, HR Analytics
]

= Werkervaring
#resume-pad[
#resume-subheading[Senior Corporate Recruiter][#link("https://www.talentpeak.nl")[https\:\/\/www\.talentpeak\.nl]][TalentPeak][mrt 2021–Heden]
- Eindverantwoordelijk voor de werving van tech\- en producttalent voor een scale\-up met 200\+ medewerkers
- Ontwikkelde een datagedreven sourcingstrategie die de time\-to\-hire met 30% verlaagde
- Implementeerde een nieuw ATS en geautomatiseerde kandidatenworkflows
- Begeleidde en coachte een team van twee junior recruiters
- Verbeterde de candidate experience met een NPS van 8,5
#strong[Trefwoorden]: Corporate Recruitment, Tech werving, Employer Branding, Data\-analyse, Coaching

#resume-subheading[Recruitment Consultant][#link("https://www.randstad.nl")[https\:\/\/www\.randstad\.nl]][Randstad][sep 2017–feb 2021]
- Wierf kandidaten voor finance\- en IT\-functies bij uiteenlopende opdrachtgevers
- Beheerde het volledige recruitmentproces van vacature\-intake tot plaatsing
- Realiseerde een jaarlijkse omzetgroei van 15% binnen het eigen portfolio
- Onderhield een actief netwerk van kandidaten en opdrachtgevers
#strong[Trefwoorden]: Werving en Selectie, Finance, IT, Accountmanagement

#resume-subheading[Junior Recruiter][#link("https://www.youngcapital.nl")[https\:\/\/www\.youngcapital\.nl]][YoungCapital][aug 2016–aug 2017]
- Wierf studenten en starters voor tijdelijke en vaste functies
- Verzorgde screening, interviews en referentiechecks
- Droeg bij aan de groei van het klantenbestand in de regio Amsterdam
#strong[Trefwoorden]: Studentenwerving, Screening, Interviews
]

= Talen
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Nederlands]: Moedertaal of tweetalige vaardigheid], [#strong[Trefwoorden]: Moedertaal])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Engels]: Volledige professionele vaardigheid], [#strong[Trefwoorden]: TOEFL 110, IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Duits]: Beperkte werkvaardigheid], [#strong[Trefwoorden]: B2])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Frans]: Elementaire vaardigheid], [#strong[Trefwoorden]: A2])
]

= Vaardigheden
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Recruitment]: Expert], [#strong[Trefwoorden]: Sourcing, Interviewing, Assessment, Candidate Experience, Talent Pipeline])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Employer Branding]: Geavanceerd], [#strong[Trefwoorden]: Campagnes, Social Media, Contentstrategie, EVP])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[HR Analytics]: Geavanceerd], [#strong[Trefwoorden]: ATS\-rapportages, Data\-analyse, KPI\'s, Excel, Power BI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tools]: Geavanceerd], [#strong[Trefwoorden]: LinkedIn Recruiter, Greenhouse, Recruitee, Bullhorn, Hootsuite])
]

= Onderscheidingen
#resume-pad[
#resume-subheading[Recruiter of the Year][][Recruitment Awards Nederland][nov 2023]
- Erkend voor innovatieve sourcingstrategie en uitzonderlijke candidate experience
]

= Certificaten
#resume-pad[
#resume-subheading[Certified Internet Recruiter (CIR)][#link("https://www.airs.com")[https\:\/\/www\.airs\.com]][AIRS][mei 2018]

#resume-subheading[LinkedIn Talent Insights][#link("https://www.linkedin.com")[https\:\/\/www\.linkedin\.com]][LinkedIn][jan 2022]
]

= Publicaties
#resume-pad[
#resume-subheading[De kracht van datagedreven recruitment][#link("https://www.hrmagazine.nl")[https\:\/\/www\.hrmagazine\.nl]][HR Magazine Nederland][mrt 2022]
- Artikel over het gebruik van data om wervingsprocessen te optimaliseren
- Gepresenteerd op het HR Tech Congres 2022
]

= Projecten
#resume-pad[
#resume-subheading[Recruitment Dashboard][#link("https://www.talentpeak.nl/dashboard")[https\:\/\/www\.talentpeak\.nl\/dashboard]][Een real\-time dashboard voor recruitment\-KPI\'s][jan 2023–jun 2023]
- Ontwikkelde een dashboard om time\-to\-hire, cost\-per\-hire en kandidatensatisfactie te monitoren
- Gebruikt door het hele recruitmentteam en management
#strong[Trefwoorden]: Dashboard, KPI\'s, Recruitment Analytics
]

= Interesses
#resume-pad[
#strong[Sport]: Hardlopen, Yoga, Padel

#strong[Reizen]: Wandelen, Stedentrips, Fotografie
]

= Vrijwilligerswerk
#resume-pad[
#resume-subheading[Loopbaanmentor][#link("https://www.stichtingmentoren.nl")[https\:\/\/www\.stichtingmentoren\.nl]][Stichting Mentoren][jan 2019–Heden]
- Begeleidde jongeren bij het vinden van een passende studie of baan
- Verzorgde workshops over solliciteren en cv\-opbouw
]