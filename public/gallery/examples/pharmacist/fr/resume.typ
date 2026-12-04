#set document(
  title: "Camille Lefèvre - Pharmacienne d'officine spécialisée en pharmacie clinique",
  author: "Camille Lefèvre",
  keywords: "Pharmacie clinique, Dispensation et réglementation, Gestion d'officine, Communication",
  description: "Résumé of Camille Lefèvre",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Camille Lefèvre]] #v(-0.2em)

#text(size: 1.44em)[Pharmacienne d\'officine spécialisée en pharmacie clinique]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 1 45 67 89 23")[\+33 1 45 67 89 23] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:camille.lefevre@pharmacie-vauban.fr")[camille\.lefevre\@pharmacie\-vauban\.fr] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.pharmacie-vauban.fr/equipe/camille-lefevre")[https\:\/\/www\.pharmacie\-vauban\.fr\/equipe\/camille\-lefevre]

18 rue Vauban, Lyon, Auvergne\-Rhône\-Alpes, France, 69006

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/camille-lefevre-pharmacie")[camille\-lefevre\-pharmacie] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/camille_pharma")[camille\_pharma]
]

= Informations de base

#resume-pad[
- Pharmacienne diplômée d\'État avec 8 ans d\'expérience en officine et en pharmacie clinique\.
- Spécialisée dans le suivi des patients chroniques, l\'éducation thérapeutique et la sécurisation de la dispensation\.
- Maîtrise des logiciels de gestion d\'officine, de la pharmacovigilance et des entretiens pharmaceutiques\.
- Reconnue pour son écoute, sa rigueur et son accompagnement bienveillant des équipes comme des patients\.
]

= Formation
#resume-pad[
#resume-subheading[Université de Lyon][#link("https://www.universite-lyon.fr/")[https\:\/\/www\.universite\-lyon\.fr\/]][Master, Pharmacie clinique et thérapeutique, Score : Mention bien][sept. 2015–juin 2016]
- Formation centrée sur l\'optimisation des traitements et la prévention des interactions médicamenteuses\.
- Travaux pratiques en officine simulée et analyse de cas cliniques complexes\.
#strong[Cours] : Pharmacie clinique avancée, Thérapeutique et suivi des patients chroniques, Éducation thérapeutique du patient, Pharmacovigilance et pharmacoépidémiologie

#resume-subheading[Université Claude Bernard Lyon 1][#link("https://www.univ-lyon1.fr/")[https\:\/\/www\.univ\-lyon1\.fr\/]][Doctorat, Pharmacie, Score : Mention très bien][sept. 2010–juin 2016]
- Doctorat d\'État en pharmacie avec parcours hospitalier et officinal\.
- Mémoire consacrée à la sécurisation de la dispensation chez les patients polymédiqués\.
#strong[Cours] : Chimie pharmaceutique, Pharmacologie, Galénique, Toxicologie, Législation pharmaceutique
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Pharmacienne titulaire adjointe][#link("https://www.pharmacie-vauban.fr")[https\:\/\/www\.pharmacie\-vauban\.fr]][Pharmacie Vauban][janv. 2020–Present]
- Assure la dispensation, le conseil et le suivi des patients chroniques dans une officine de centre\-ville\.
- Développe les entretiens pharmaceutiques et les bilans de médication partagés avec les médecins traitants\.
- Supervise une équipe de quatre préparateurs et organise les actions de formation interne\.
- Pilote la gestion des stocks, des stupéfiants et des dispositifs médicaux en conformité avec la réglementation\.
#strong[Mots-clés] : Pharmacie clinique, Suivi des patients, Éducation thérapeutique, Pharmacovigilance, Dispensation, Conseil au comptoir, Gestion des stocks

#resume-subheading[Pharmacienne d\'officine][#link("https://www.pharmacie-halles-lyon.fr")[https\:\/\/www\.pharmacie\-halles\-lyon\.fr]][Pharmacie des Halles][sept. 2017–déc. 2019]
- Réalise les entretiens pharmaceutiques pour les patients sous anticoagulants et les patients asthmatiques\.
- Contribue à la mise en place d\'un protocole de suivi des ordonnances et de repérage des interactions\.
- Participe à la formation des stagiaires et à l\'organisation des campagnes de prévention saisonnières\.
- Assure une permanence téléphonique pour le conseil pharmaceutique et la pharmacovigilance\.
#strong[Mots-clés] : Entretiens pharmaceutiques, Anticoagulants, Prévention, Formation, Qualité, Travail en équipe
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 920, Échanges professionnels])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espagnol] : Niveau de travail limité], [#strong[Mots-clés] : Conversation courante])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Pharmacie clinique] : Expert], [#strong[Mots-clés] : Bilans de médication, Entretiens pharmaceutiques, Suivi des patients chroniques, Éducation thérapeutique])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Dispensation et réglementation] : Avancé], [#strong[Mots-clés] : Dispensation, Pharmacovigilance, Stupéfiants, Matériel médical])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestion d\'officine] : Avancé], [#strong[Mots-clés] : Logiciel Winpharma, Gestion des stocks, Facturation, Téléconsultation])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Communication] : Avancé], [#strong[Mots-clés] : Conseil patient, Travail en équipe, Formation, Qualité])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix de la meilleure communication scientifique][][Société Française de Pharmacie Clinique][juin 2019]
Récompense attribuée pour une présentation sur la sécurisation des traitements anticoagulants en officine\.

#resume-subheading[Mention très bien au Doctorat d\'État en pharmacie][][Université Claude Bernard Lyon 1][juin 2016]
Distinction obtenue pour l\'excellence académique et la qualité du mémoire consacré aux patients polymédiqués\.
]

= Certificats
#resume-pad[
#resume-subheading[Certificat de formation à l\'entretien pharmaceutique][#link("https://www.ordre.pharmacien.fr")[https\:\/\/www\.ordre\.pharmacien\.fr]][Ordre National des Pharmaciens][mars 2021]

#resume-subheading[Formation en pharmacovigilance][#link("https://www.ansm.sante.fr")[https\:\/\/www\.ansm\.sante\.fr]][ANSM][sept. 2020]
]

= Publications
#resume-pad[
#resume-subheading[Optimisation du suivi des patients sous anticoagulants en officine][#link("https://www.rfpc.fr/article/optimisation-suivi-anticoagulants-officine")[https\:\/\/www\.rfpc\.fr\/article\/optimisation\-suivi\-anticoagulants\-officine]][Revue Française de Pharmacie Clinique][nov. 2021]
- Présente un protocole d\'entretien pharmaceutique destiné aux patients sous antivitamines K\.
- Montre une amélioration de l\'observance et de la compréhension des traitements après six mois\.
- Propose des outils pratiques pour les officines de ville\.
]

= Projets
#resume-pad[
#resume-subheading[Programme Médicaments et autonomie][][Atelier d\'éducation thérapeutique destiné aux patients âgés polymédiqués\.][sept. 2022–juin 2023]
- Conception et animation de séances collectives sur la gestion des traitements au quotidien\.
- Évaluation des connaissances et du risque iatrogène avant et après le programme\.
- Coordination avec les médecins traitants et les infirmiers libéraux du quartier\.
#strong[Mots-clés] : Éducation thérapeutique, Patients âgés, Polymédication

#resume-subheading[Campagne Bien utiliser les antibiotiques][][Campagne locale de sensibilisation menée en officine\.][janv. 2020–mars 2020]
- Création de supports d\'information et d\'un espace conseil dédié au bon usage des antibiotiques\.
- Formation des équipes à la communication auprès des patients et des familles\.
#strong[Mots-clés] : Prévention, Antibiotiques, Santé publique
]

= Centres d\'intérêt
#resume-pad[
#strong[Randonnée] : Alpes, Sentiers, Nature

#strong[Lecture] : Romans policiers, Essais scientifiques

#strong[Cuisine] : Pâtisserie, Recettes de saison
]

= Bénévolat
#resume-pad[
#resume-subheading[Pharmacienne bénévole][#link("https://www.psfci.org")[https\:\/\/www\.psfci\.org]][Pharmaciens Sans Frontières][mai 2018–Present]
- Participe à des missions de formation sur le bon usage des médicaments auprès de professionnels locaux\.
- Aide à la rédaction de fiches thérapeutiques adaptées aux contextes humanitaires\.
- Contribue à la collecte et au tri de dons de médicaments non périmés\.

#resume-subheading[Formatrice en premiers secours][#link("https://www.croix-rouge.fr")[https\:\/\/www\.croix\-rouge\.fr]][Croix\-Rouge française][sept. 2019–déc. 2022]
- Animatrice de sessions de sensibilisation aux gestes de premiers secours\.
- Adaptation des supports pédagogiques aux publics débutants et aux seniors\.
- Participation à des actions de prévention santé lors d\'événements locaux\.
]