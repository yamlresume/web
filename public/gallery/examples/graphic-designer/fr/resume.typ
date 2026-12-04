#set document(
  title: "Camille Lefèvre - Graphiste multimédia senior | Identité visuelle & édition",
  author: "Camille Lefèvre",
  keywords: "Identité visuelle, Édition, Design d'interface, Motion design, Retouche et illustration",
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

#text(size: 1.44em)[Graphiste multimédia senior | Identité visuelle & édition]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 6 12 34 56 78")[\+33 6 12 34 56 78] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:camille.lefevre@graphisme.fr")[camille\.lefevre\@graphisme\.fr] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.camillelefevre.fr")[https\:\/\/www\.camillelefevre\.fr]

24 rue des Ateliers, Lyon, Auvergne\-Rhône\-Alpes, France, 69004

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/camillelefevre")[camillelefevre] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/camillelefevre")[camillelefevre] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.instagram.com/camillelefevre.design")[camillelefevre\.design]
]

= Informations de base

#resume-pad[
- Graphiste multimédia avec 8 ans d\'expérience en identité visuelle, édition et design d\'interface
- Conception de chartes graphiques, supports imprimés et systèmes de design pour des marques culturelles et durable
- Maîtrise avancée d\'InDesign, Illustrator, Photoshop, Figma et After Effects
- Collaboration étroite avec les équipes éditoriales, marketing et techniques pour garantir la cohérence des projets
- Sensibilité forte à la typographie, à l\'accessibilité et à la direction artistique responsable
]

= Formation
#resume-pad[
#resume-subheading[École supérieure d\'art et design de Saint\-Étienne][#link("https://www.esadse.fr")[https\:\/\/www\.esadse\.fr]][Master, Design graphique et identité visuelle, Score : Mention très bien][sept. 2016–juin 2018]
- Formation approfondie à la conception d\'identités visuelles cohérentes et durables
- Projets éditoriaux menés en partenariat avec des institutions culturelles lyonnaises
- Mémoire consacré à l\'accessibilité des systèmes graphiques imprimés
#strong[Cours] : Identité visuelle et branding, Typographie éditoriale, Direction artistique, Design d\'interface, Sérigraphie et impression, Photographie appliquée

#resume-subheading[Université Lumière Lyon 2][#link("https://www.univ-lyon2.fr")[https\:\/\/www\.univ\-lyon2\.fr]][Licence, Arts appliqués et design][sept. 2013–juin 2016]
- Acquisition des fondamentaux de la composition, de la couleur et de la typographie
- Premiers projets de mise en page pour des associations étudiantes
#strong[Cours] : Histoire du design, Couleur et composition, Dessin d\'observation, PAO et mise en page
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Graphiste senior \/ Directrice artistique adjointe][#link("https://www.ateliernord.fr")[https\:\/\/www\.ateliernord\.fr]][Atelier Nord][janv. 2021–Present]
- Pilotage d\'identités visuelles pour des institutions culturelles, des maisons d\'édition et des marques engagées
- Création de chartes graphiques complètes, déclinées sur supports imprimés, numériques et signalétiques
- Direction artistique de shootings photo et supervision des retouches pour les campagnes de communication
- Animation d\'ateliers de cadrage avec les clients et coordination des prestataires externes
- Mise en place d\'un système de design partagé sur Figma pour les équipes web et éditoriales
#strong[Mots-clés] : Identité visuelle, Direction artistique, Édition, Packaging

#resume-subheading[Graphiste multimédia][#link("https://www.studiomirage.fr")[https\:\/\/www\.studiomirage\.fr]][Studio Mirage][févr. 2018–déc. 2020]
- Conception de supports de communication print et web pour des clients culturels et touristiques
- Déclinaison de campagnes visuelles sur affiches, flyers, newsletters et réseaux sociaux
- Création de maquettes éditoriales pour des catalogues d\'exposition et des rapports annuels
- Participation aux présentations clients et ajustement des propositions graphiques selon les retours
- Optimisation des fichiers et des gabarits InDesign pour faciliter la production interne
#strong[Mots-clés] : Print, Édition, Web design, Campagnes
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 920, Échanges clients])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espagnol] : Niveau de travail limité], [#strong[Mots-clés] : Conversation professionnelle])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Identité visuelle] : Expert], [#strong[Mots-clés] : Logotype, Charte graphique, Branding, Typographie, Palette chromatique])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Édition] : Avancé], [#strong[Mots-clés] : Mise en page, InDesign, Print, Catalogues, Livres d\'art])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Design d\'interface] : Avancé], [#strong[Mots-clés] : Figma, Prototypage, UI design, Design system, Accessibilité])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Motion design] : Intermédiaire], [#strong[Mots-clés] : After Effects, Animation, Storyboard, Vidéo, Habillage])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Retouche et illustration] : Avancé], [#strong[Mots-clés] : Photoshop, Illustrator, Procreate, Illustration vectorielle, Photo])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix Jeunes Talents du graphisme][][Festival international de l\'affiche de Chaumont][nov. 2019]
- Distinction remise à une jeune graphiste pour une série d\'affiches consacrée aux bibliothèques publiques
- Projet remarqué pour sa typographie expressive et son usage raisonné de la couleur
]

= Certificats
#resume-pad[
#resume-subheading[Certification Figma Advanced][#link("https://www.figma.com/certification/")[https\:\/\/www\.figma\.com\/certification\/]][Figma][mars 2022]

#resume-subheading[Google UX Design Professional Certificate][#link("https://www.coursera.org/professional-certificates/google-ux-design")[https\:\/\/www\.coursera\.org\/professional\-certificates\/google\-ux\-design]][Google][juin 2021]
]

= Publications
#resume-pad[
#resume-subheading[Identité visuelle responsable \: repenser les marques de demain][#link("https://www.editions-design-societe.fr/identite-visuelle-responsable")[https\:\/\/www\.editions\-design\-societe\.fr\/identite\-visuelle\-responsable]][Éditions Design & Société][avr. 2023]
- Article de fond sur les enjeux écologiques et sociaux de l\'identité visuelle
- Présente des études de cas menées avec des institutions culturelles et des PME engagées
]

= Références
#resume-pad[
#resume-subheading[Sophie Marchand][Directrice de création, Atelier Nord][sophie\.marchand\@ateliernord\.fr][\+33 4 72 00 11 22]
- Camille allie exigence typographique, sens stratégique et grande autonomie dans la conduite de projets\.
]

= Projets
#resume-pad[
#resume-subheading[Identité visuelle de la Maison de la Poésie][#link("https://www.camillelefevre.fr/projets/maison-poesie")[https\:\/\/www\.camillelefevre\.fr\/projets\/maison\-poesie]][Refonte complète de l\'identité visuelle et des supports imprimés\.][mars 2022–juil. 2022]
- Création d\'un logotype modulaire inspiré des rythmes poétiques et de la typographie éditoriale
- Déclinaison sur programmes, affiches, marque\-pages et signalétique intérieure
- Livraison d\'un guide de marque de 40 pages et de gabarits InDesign pour l\'équipe interne
#strong[Mots-clés] : Identité visuelle, Édition, Signalétique

#resume-subheading[Application mobile Bloom][#link("https://www.camillelefevre.fr/projets/bloom")[https\:\/\/www\.camillelefevre\.fr\/projets\/bloom]][Conception UI et design system pour une application de bien\-être\.][janv. 2023–Present]
- Définition de l\'architecture visuelle et des composants d\'interface sur Figma
- Création d\'un design system accessible avec contrastes conformes et typographie adaptable
- Tests utilisateurs itératifs avec l\'équipe produit pour affiner les parcours clés
#strong[Mots-clés] : UI design, Design system, Prototypage
]

= Centres d\'intérêt
#resume-pad[
#strong[Céramique] : Tournage, Émaillage, Raku

#strong[Photographie] : Argentique, Portrait, Paysage

#strong[Voyages] : Italie, Japon, Portugal
]

= Bénévolat
#resume-pad[
#resume-subheading[Bénévole graphiste][#link("https://www.lafriche.org")[https\:\/\/www\.lafriche\.org]][La Friche des Créateurs][sept. 2019–juin 2022]
- Création de supports de communication pour les expositions et ateliers ouverts au public
- Accompagnement de jeunes artistes dans la préparation de leurs dossiers visuels
- Participation à l\'organisation de la programmation graphique annuelle du lieu
]