#set document(
  title: "Julien Moreau - Rédacteur technique senior | Documentation logicielle & API",
  author: "Julien Moreau",
  keywords: "Rédaction et structuration, Outils et formats, Docs-as-code, Gestion de projet",
  description: "Résumé of Julien Moreau",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Julien Moreau]] #v(-0.2em)

#text(size: 1.44em)[Rédacteur technique senior | Documentation logicielle & API]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 1 23 45 67 89")[\+33 1 23 45 67 89] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:julien.moreau@example.fr")[julien\.moreau\@example\.fr] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://julienmoreau.fr")[https\:\/\/julienmoreau\.fr]

24 rue de la Roquette, Paris, Île\-de\-France, France, 75011

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/julienmoreau")[julienmoreau] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/julienmoreau")[julienmoreau] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 384 512\"><path fill=\"#000000\" d=\"M291 311l-195.7-41.3-8.2 39.3 195.7 41 8.2-39zm51-87L188.5 95.7 163 126.5 316.5 254.8 342 224zm-31.2 39.7L129.5 179 112.8 215.5 294 300 310.8 263.7zM262.3 32l-32 24 119.3 160.3 32-24-119.3-160.3zm20.5 328l-200 0 0 39.7 200 0 0-39.7zm39.7 80l-279.5 0 0-120-40 0 0 160 359.5 0 0-160-40 0 0 120z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://stackoverflow.com/users/1234567/julien-moreau")[julien\-moreau]
]

= Informations de base

#resume-pad[
- Rédacteur technique senior avec plus de 8 ans d\'expérience dans la documentation logicielle, les API et les produits SaaS\.
- Spécialisé dans les approches docs\-as\-code, la structuration de l\'information et la collaboration avec les équipes produit et ingénierie\.
- Capacité à transformer des spécifications complexes en contenus clairs, accessibles et actionnables pour des publics techniques et non techniques\.
- Expérience confirmée en création de portails de documentation, rédaction de références API et mise en place de processus éditoriaux durables\.
- Sens de la pédagogie, rigueur rédactionnelle et goût pour l\'amélioration continue de l\'expérience utilisateur\.
]

= Formation
#resume-pad[
#resume-subheading[Université Sorbonne Paris Nord][#link("https://www.univ-spn.fr")[https\:\/\/www\.univ\-spn\.fr]][Master, Documentation et communication technique, Score : Mention Très Bien][sept. 2014–juil. 2016]
- Formation approfondie en conception, production et gouvernance de documentation technique\.
- Projets pratiques autour de la structuration de contenus, de la qualité éditoriale et de l\'accessibilité\.
- Initiation aux méthodes de gestion de projet et à la collaboration avec des équipes pluridisciplinaires\.
#strong[Cours] : Ingénierie documentaire, Rédaction technique et vulgarisation, Gestion de projets éditoriaux, Architecture de l\'information, Documentation logicielle et API, Normes et accessibilité numérique

#resume-subheading[Université Lumière Lyon 2][#link("https://www.univ-lyon2.fr")[https\:\/\/www\.univ\-lyon2\.fr]][Licence, Information et communication, Score : Mention Bien][sept. 2011–juil. 2014]
- Acquisition des fondamentaux de la communication écrite et de l\'analyse des besoins d\'information\.
- Travaux collectifs sur des supports numériques et des dispositifs de médiation\.
- Premiers projets de rédaction et de structuration de contenus pour le web\.
#strong[Cours] : Théories de l\'information, Écriture professionnelle, Communication numérique, Analyse des publics, Gestion de l\'information
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Rédacteur technique senior][#link("https://www.docutech-solutions.fr")[https\:\/\/www\.docutech\-solutions\.fr]][DocuTech Solutions][janv. 2021–Present]
- Piloter la stratégie documentaire des produits cloud et des API publiques de DocuTech Solutions\.
- Rédiger et maintenir les guides d\'utilisation, tutoriels, notes de version et références OpenAPI\.
- Collaborer quotidiennement avec les équipes produit, ingénierie et support pour garantir l\'exactitude et la clarté des contenus\.
- Mettre en place une chaîne de publication docs\-as\-code avec Git, Markdown et intégration continue\.
- Animer des ateliers de rédaction et accompagner les développeurs dans la contribution à la documentation\.
- Suivre les indicateurs de qualité et d\'usage afin de prioriser les améliorations documentaires\.
#strong[Mots-clés] : Documentation API, Docs\-as\-code, OpenAPI, Git, Markdown, Mentorat

#resume-subheading[Rédacteur technique][#link("https://www.cloudnova.fr")[https\:\/\/www\.cloudnova\.fr]][CloudNova][mars 2018–déc. 2020]
- Rédigé la documentation utilisateur et administrateur de la plateforme SaaS\.
- Créé des tutoriels pas à pas et des FAQ pour réduire le volume de tickets support\.
- Participé à la migration vers un portail documentaire statique et à la définition des modèles de contenu\.
- Collaboré avec les équipes produit lors des phases de conception pour intégrer la documentation dès le début\.
- Assuré la relecture éditoriale et la cohérence terminologique des contenus\.
#strong[Mots-clés] : SaaS, FAQ, Portail documentaire, Modèles de contenu, Relecture

#resume-subheading[Chargé de documentation][#link("https://www.atelier-numerique.fr")[https\:\/\/www\.atelier\-numerique\.fr]][Atelier Numérique][sept. 2016–févr. 2018]
- Produit la documentation interne et les procédures d\'exploitation\.
- Structuré une base de connaissances pour les équipes techniques et support\.
- Rédigé des guides d\'installation, de configuration et de dépannage\.
- Participé à la refonte de la charte éditoriale et des modèles de documents\.
#strong[Mots-clés] : Base de connaissances, Procédures, Guides techniques, Charte éditoriale
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 950, Rédaction technique])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espagnol] : Niveau de travail limité], [#strong[Mots-clés] : Niveau B1])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Rédaction et structuration] : Expert], [#strong[Mots-clés] : Documentation API, Guides utilisateur, Tutoriels, Notes de version, UX writing])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Outils et formats] : Avancé], [#strong[Mots-clés] : Markdown, AsciiDoc, DITA, OpenAPI, Confluence, Jira])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Docs\-as\-code] : Avancé], [#strong[Mots-clés] : Git, GitHub Actions, CI\/CD, Static site generators, Revue de code])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestion de projet] : Intermédiaire], [#strong[Mots-clés] : Scrum, Planification éditoriale, Coordination, Qualité documentaire])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix de la meilleure documentation API][][Write the Docs France][oct. 2022]
- Distinction remise pour la clarté, l\'accessibilité et la qualité pédagogique du portail de documentation développeur\.
]

= Certificats
#resume-pad[
#resume-subheading[Certification en documentation d\'API][#link("https://www.writethedocs.org/training/")[https\:\/\/www\.writethedocs\.org\/training\/]][Write the Docs][mai 2021]

#resume-subheading[Certified Professional Technical Communicator][#link("https://www.stc.org/certification/")[https\:\/\/www\.stc\.org\/certification\/]][Society for Technical Communication][mars 2019]
]

= Publications
#resume-pad[
#resume-subheading[Concevoir une documentation API centrée sur l\'utilisateur][#link("https://www.revue-communication-technique.fr/articles/api-centree-utilisateur")[https\:\/\/www\.revue\-communication\-technique\.fr\/articles\/api\-centree\-utilisateur]][Revue Communication Technique][juin 2022]
- Article consacré aux bonnes pratiques de rédaction pour les équipes produit et ingénierie\.
- Retour d\'expérience sur la mise en place d\'une documentation API centrée sur les besoins des développeurs\.
- Présentation des outils et méthodes pour maintenir une documentation fiable et à jour\.
]

= Références
#resume-pad[
#resume-subheading[Claire Lambert][Responsable documentation][claire\.lambert\@docutech\-solutions\.fr][\+33 1 98 76 54 32]
Julien fait preuve d\'une grande rigueur et d\'une réelle capacité à vulgariser des sujets techniques complexes\. Il a structuré notre documentation et amélioré durablement la qualité de nos contenus\.
]

= Projets
#resume-pad[
#resume-subheading[Portail de documentation développeur][#link("https://developers.docutech-solutions.fr")[https\:\/\/developers\.docutech\-solutions\.fr]][Portail unifié pour les guides, tutoriels et références d\'API\.][févr. 2021–nov. 2022]
- Conception de l\'architecture de l\'information et des parcours utilisateurs\.
- Migration de contenus hétérogènes vers une source unique et versionnée\.
- Intégration d\'OpenAPI pour générer automatiquement la référence API\.
- Mise en place de tests de liens, de validation syntaxique et de déploiement continu\.
- Réduction de 40 % du temps de recherche d\'information pour les développeurs\.
#strong[Mots-clés] : Documentation API, OpenAPI, Docs\-as\-code, Expérience développeur

#resume-subheading[Guide de contribution docs\-as\-code][#link("https://github.com/julienmoreau/docs-as-code-guide")[https\:\/\/github\.com\/julienmoreau\/docs\-as\-code\-guide]][Guide interne pour rédiger, réviser et publier la documentation\.][avr. 2019–sept. 2020]
- Rédaction d\'un guide complet pour les contributeurs occasionnels\.
- Définition des conventions de style, des modèles et du processus de revue\.
- Création de scripts de vérification pour garantir la qualité des contributions\.
- Animation de sessions de formation et suivi des premières contributions\.
#strong[Mots-clés] : Contribution, Style éditorial, Revue, Formation
]

= Centres d\'intérêt
#resume-pad[
#strong[Veille technologique] : Documentation, Open source, Intelligence artificielle

#strong[Photographie] : Portrait, Voyage

#strong[Randonnée] : Alpes, Bretagne
]

= Bénévolat
#resume-pad[
#resume-subheading[Mentor et organisateur][#link("https://www.writethedocs.org/conf/paris/")[https\:\/\/www\.writethedocs\.org\/conf\/paris\/]][Write the Docs Paris][janv. 2019–Present]
- Accueil et accompagnement des nouveaux rédacteurs techniques lors des meetups\.
- Organisation d\'ateliers pratiques sur les outils docs\-as\-code et la rédaction d\'API\.
- Contribution à la communauté francophone de la documentation technique\.
]