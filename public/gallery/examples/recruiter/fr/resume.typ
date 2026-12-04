#set document(
  title: "Camille Moreau - Consultante en recrutement spécialisée en profils tech",
  author: "Camille Moreau",
  keywords: "Recrutement et sourcing, Outils RH, Communication",
  description: "Résumé of Camille Moreau",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "fr", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Camille Moreau]] #v(-0.2em)

#text(size: 1.44em)[Consultante en recrutement spécialisée en profils tech]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 6 45 78 12 34")[\+33 6 45 78 12 34] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:camille.moreau@example.com")[camille\.moreau\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.camillemoreau-rh.fr")[https\:\/\/www\.camillemoreau\-rh\.fr]

12 rue des Capucins, Lyon, Auvergne\-Rhône\-Alpes, France, 69001

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/camille-moreau-rh")[camille\-moreau\-rh] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/camille_recrute")[camille\_recrute]
]

= Informations de base

#resume-pad[
Consultante en recrutement avec 7 ans d\'expérience dans l\'acquisition de talents, spécialisée dans les profils tech et digitaux\.

- Gestion de cycles de recrutement complets, du brief au onboarding
- Sourcing multicanal et constitution de viviers de candidats
- Collaboration étroite avec les managers et les équipes RH
- Utilisation d\'ATS et suivi d\'indicateurs de performance
]

= Formation
#resume-pad[
#resume-subheading[Université Lyon 2][#link("https://www.univ-lyon2.fr")[https\:\/\/www\.univ\-lyon2\.fr]][Master, Gestion des ressources humaines, Score : Mention Bien][sept. 2014–juin 2016]
- Formation solide en politiques RH, recrutement et développement des compétences
- Projets universitaires consacrés à l\'expérience candidat et à la marque employeur
- Stage de fin d\'études au sein d\'un cabinet de conseil en ressources humaines
#strong[Cours] : Gestion des talents, Droit du travail, Psychologie du travail, Systèmes d\'information RH, Négociation sociale
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Consultante en recrutement senior][#link("https://www.talentsphere.fr")[https\:\/\/www\.talentsphere\.fr]][TalentSphere][mars 2020–Present]
- Pilotage de recrutements tech pour des scale\-ups et des grands comptes
- Définition des stratégies de sourcing et animation de viviers de candidats
- Accompagnement des managers dans la structuration des entretiens et la prise de décision
- Suivi des indicateurs clés \: délais de recrutement, taux d\'acceptation des offres, qualité d\'embauche
- Mentorat de deux consultantes juniors sur les bonnes pratiques du recrutement
#strong[Mots-clés] : Recrutement IT, Sourcing, ATS, Expérience candidat, Management

#resume-subheading[Chargée de recrutement][#link("https://www.novacom.fr")[https\:\/\/www\.novacom\.fr]][Novacom][janv. 2018–févr. 2020]
- Gestion de 20 à 25 recrutements simultanés pour les équipes produit, data et engineering
- Rédaction d\'annonces attractives et diffusion sur les canaux adaptés
- Conduite d\'entretiens de préqualification et présentation de shortlists argumentées
- Amélioration du processus de retour candidat et réduction du délai moyen de recrutement de 18 %
#strong[Mots-clés] : Recrutement, Entretiens, Shortlist, Marque employeur

#resume-subheading[Assistante recrutement][#link("https://www.groupe-altiva.fr")[https\:\/\/www\.groupe\-altiva\.fr]][Groupe Altiva][sept. 2016–déc. 2017]
- Support administratif et logistique au cycle de recrutement
- Planification des entretiens et suivi des candidatures dans l\'ATS
- Participation à des forums écoles et à des job datings
- Contribution à la mise à jour des fiches de poste et des supports de communication RH
#strong[Mots-clés] : Administration RH, Planification, Forums écoles
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 950, Recrutement international])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espagnol] : Niveau de travail limité], [#strong[Mots-clés] : Conversation professionnelle])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Recrutement et sourcing] : Expert], [#strong[Mots-clés] : Chasse de têtes, Recrutement tech, Sourcing multicanal, Évaluation comportementale, Onboarding])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Outils RH] : Avancé], [#strong[Mots-clés] : ATS, LinkedIn Recruiter, Welcome to the Jungle, Excel, Notion])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Communication] : Avancé], [#strong[Mots-clés] : Entretiens, Négociation, Prise de parole, Rédaction d\'offres])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix du meilleur consultant en recrutement][][TalentSphere][nov. 2023]
Distinction remise pour la qualité de l\'accompagnement des managers et les résultats obtenus sur des recrutements stratégiques\.
]

= Certificats
#resume-pad[
#resume-subheading[Certification LinkedIn Recruiter][#link("https://www.linkedin.com/learning/certificates/recruiter")[https\:\/\/www\.linkedin\.com\/learning\/certificates\/recruiter]][LinkedIn][mars 2022]

#resume-subheading[Certification Assessio \- Évaluation des compétences][#link("https://www.assessio.com")[https\:\/\/www\.assessio\.com]][Assessio][juin 2021]
]

= Publications
#resume-pad[
#resume-subheading[Recruter les profils tech en 2024 \: bonnes pratiques][#link("https://www.talentsphere.fr/blog/recruter-profils-tech-2024")[https\:\/\/www\.talentsphere\.fr\/blog\/recruter\-profils\-tech\-2024]][Blog TalentSphere][janv. 2024]
- Article consacré aux attentes des développeurs et des profils data
- Analyse des leviers d\'attractivité \: flexibilité, transparence et qualité du processus
- Recommandations concrètes pour améliorer l\'expérience candidat
]

= Projets
#resume-pad[
#resume-subheading[Programme de recrutement inclusif][][Initiative visant à diversifier les viviers de candidats][janv. 2023–déc. 2023]
- Refonte des annonces pour réduire les biais de genre et de vocabulaire
- Formation des managers à l\'entretien structuré et à l\'évaluation objective
- Partenariats avec des associations favorisant l\'insertion des femmes dans la tech
- Augmentation de 27 % de candidatures issues de viviers sous\-représentés
#strong[Mots-clés] : Diversité, Inclusion, Sourcing, Marque employeur

#resume-subheading[Job dating virtuel tech][#link("https://www.talentsphere.fr/job-dating-tech")[https\:\/\/www\.talentsphere\.fr\/job\-dating\-tech]][Événement de recrutement en ligne pour profils développeurs][sept. 2020–nov. 2020]
- Organisation d\'un événement de recrutement à distance réunissant 12 entreprises et 150 candidats
- Coordination des entretiens express et animation des sessions de présentation
- Recueil et analyse des retours candidats pour améliorer le format
#strong[Mots-clés] : Job dating, Tech, Événementiel
]

= Centres d\'intérêt
#resume-pad[
#strong[Bénévolat] : Mentorat, Insertion professionnelle, Association

#strong[Sport] : Course à pied, Yoga, Randonnée
]

= Bénévolat
#resume-pad[
#resume-subheading[Mentore carrière][#link("https://www.ellesentech.fr")[https\:\/\/www\.ellesentech\.fr]][Association Elles en Tech][sept. 2021–Present]
- Accompagnement de jeunes femmes en reconversion vers les métiers du numérique
- Aide à la préparation d\'entretiens et à la valorisation des compétences
- Participation à des ateliers collectifs sur la confiance en soi et le réseautage
]