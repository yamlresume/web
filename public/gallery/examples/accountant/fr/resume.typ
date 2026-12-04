#set document(
  title: "Claire Moreau - Comptable senior spécialisée en PME et fiscalité",
  author: "Claire Moreau",
  keywords: "Comptabilité générale, Fiscalité, Contrôle de gestion, Logiciels comptables",
  description: "Résumé of Claire Moreau",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Claire Moreau]] #v(-0.2em)

#text(size: 1.44em)[Comptable senior spécialisée en PME et fiscalité]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 4 72 10 45 89")[\+33 4 72 10 45 89] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:claire.moreau@exemple.fr")[claire\.moreau\@exemple\.fr] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.clairemoreau-finance.fr")[https\:\/\/www\.clairemoreau\-finance\.fr]

14 rue de la Charité, Lyon, Auvergne\-Rhône\-Alpes, France, 69002

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/claire-moreau-finance")[claire\-moreau\-finance] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@clairemoreau-finance")[clairemoreau\-finance]
]

= Informations de base

#resume-pad[
Comptable senior avec plus de 8 ans d\'expérience en cabinet et en entreprise, spécialisée dans la tenue comptable, la fiscalité et le reporting financier des PME\.

- Maîtrise des cycles comptables de A à Z, des déclarations fiscales et des clôtures périodiques
- Expérience solide sur Sage 100, Cegid Loop, Pennylane et Excel avancé
- Approche rigoureuse, sens de l\'organisation et goût du travail en équipe
]

= Formation
#resume-pad[
#resume-subheading[Université Jean Moulin Lyon 3][#link("https://www.univ-lyon3.fr/")[https\:\/\/www\.univ\-lyon3\.fr\/]][Master, Comptabilité, contrôle, audit, Score : Mention Bien][sept. 2014–juil. 2016]
- Formation orientée vers la pratique comptable, le contrôle de gestion et l\'audit
- Réalisation d\'un mémoire professionnel sur la fiabilisation des clôtures mensuelles en PME
- Projet de fin d\'études mené avec un cabinet régional sur l\'optimisation des déclarations de TVA
#strong[Cours] : Comptabilité approfondie, Fiscalité des entreprises, Contrôle de gestion, Audit financier, Droit des sociétés, Finance d\'entreprise, Systèmes d\'information comptable

#resume-subheading[Lycée La Martinière Duchère][][Diplôme, Comptabilité et gestion, Score : Mention Très bien][sept. 2011–juin 2013]
- Acquisition des fondamentaux de la comptabilité générale, de la gestion et du droit des affaires
- Stage de découverte en cabinet comptable de quatre semaines
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Comptable senior][#link("https://www.rhone-expertise.fr")[https\:\/\/www\.rhone\-expertise\.fr]][Cabinet Rhône Expertise Comptable][janv. 2021–Present]
- Gère un portefeuille de 35 PME dans les secteurs du commerce, de l\'industrie et des services
- Réalise les clôtures mensuelles et annuelles, les révisions comptables et les bilans
- Prépare et contrôle les déclarations de TVA, d\'IS, de CFE et de CVAE
- Supervise deux assistants comptables et participe à leur montée en compétences
- Développe des tableaux de bord de suivi de trésorerie et de marge pour les clients
#strong[Mots-clés] : PME, Clôtures, Fiscalité, Management, Sage 100, Reporting

#resume-subheading[Comptable][#link("https://www.groupe-serinor.fr")[https\:\/\/www\.groupe\-serinor\.fr]][Groupe Serinor][sept. 2017–déc. 2020]
- Tenue de la comptabilité générale et auxiliaire de trois sociétés du groupe
- Gestion des comptes fournisseurs et clients, lettrage et relances
- Réalisation des rapprochements bancaires et du suivi des immobilisations
- Participation aux clôtures trimestrielles et à la préparation des liasses fiscales
#strong[Mots-clés] : Comptabilité générale, Fournisseurs, Clients, Rapprochements, TVA

#resume-subheading[Assistant comptable][#link("https://www.delmas-associes.fr")[https\:\/\/www\.delmas\-associes\.fr]][Cabinet Delmas & Associés][sept. 2016–août 2017]
- Saisie et contrôle des pièces comptables pour un portefeuille de TPE
- Préparation des déclarations de TVA et des échéances fiscales courantes
- Classement, archivage et assistance à la préparation des bilans
#strong[Mots-clés] : Saisie, Lettrage, Déclarations, Dossiers clients
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 920, Anglais professionnel])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espagnol] : Niveau de travail limité], [#strong[Mots-clés] : Conversation courante])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Comptabilité générale] : Expert], [#strong[Mots-clés] : Saisie comptable, Lettrage, Rapprochement bancaire, Déclarations TVA, Bilan, Compte de résultat])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Fiscalité] : Avancé], [#strong[Mots-clés] : TVA, Impôt sur les sociétés, CFE, CVAE, Liasses fiscales])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Contrôle de gestion] : Intermédiaire], [#strong[Mots-clés] : Budgets, Reporting, Analyse des écarts, Tableaux de bord])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Logiciels comptables] : Avancé], [#strong[Mots-clés] : Sage 100, Cegid Loop, Pennylane, Excel avancé, Power BI])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix du meilleur mémoire professionnel][][Université Jean Moulin Lyon 3][juil. 2016]
Distinction décernée pour un mémoire sur la fiabilisation des clôtures mensuelles dans les PME, récompensant la rigueur méthodologique et la qualité des recommandations opérationnelles\.
]

= Certificats
#resume-pad[
#resume-subheading[Certification Sage 100 Comptabilité][#link("https://www.sage.com/fr-fr/")[https\:\/\/www\.sage\.com\/fr\-fr\/]][Sage France][mars 2020]

#resume-subheading[Certification TOSA Excel avancé][#link("https://www.isograd.com")[https\:\/\/www\.isograd\.com]][Isograd][févr. 2022]

#resume-subheading[Diplôme de Comptabilité et de Gestion (DCG)][][Ministère de l\'Enseignement supérieur][juil. 2014]
]

= Projets
#resume-pad[
#resume-subheading[Tableau de bord de trésorerie PME][][Outil de suivi mensuel de la trésorerie pour un portefeuille de PME\.][mars 2022–juin 2022]
- Conception d\'un modèle Excel et Power BI consolidant les encaissements, décaissements et soldes bancaires
- Automatisation des alertes sur les tensions de trésorerie et les échéances fiscales
- Déploiement auprès de 12 clients et formation des équipes à l\'utilisation du tableau de bord
#strong[Mots-clés] : Trésorerie, Power BI, Excel, PME

#resume-subheading[Digitalisation des déclarations de TVA][][Automatisation du contrôle et de la préparation des déclarations de TVA\.][sept. 2021–déc. 2021]
- Cartographie des flux de facturation et identification des points de contrôle critiques
- Mise en place d\'un fichier de contrôle automatisé réduisant de 30 % le temps de préparation
- Rédaction d\'une procédure interne et formation des collaborateurs du cabinet
#strong[Mots-clés] : TVA, Automatisation, Contrôle interne, Processus
]

= Centres d\'intérêt
#resume-pad[
#strong[Randonnée] : Alpes, Itinérance

#strong[Lecture] : Économie, Biographies

#strong[Bénévolat] : Accompagnement budgétaire
]

= Bénévolat
#resume-pad[
#resume-subheading[Bénévole en accompagnement budgétaire][#link("https://www.finances-solidaires.fr")[https\:\/\/www\.finances\-solidaires\.fr]][Association Finances Solidaires][sept. 2019–Present]
- Accompagne des ménages en difficulté dans la construction et le suivi de leur budget
- Anime des ateliers de sensibilisation à la gestion budgétaire et à la prévention du surendettement
- Contribue à la formation des nouveaux bénévoles de l\'association
]