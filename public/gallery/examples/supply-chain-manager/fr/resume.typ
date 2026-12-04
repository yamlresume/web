#set document(
  title: "Marie-Claire Dubois - Responsable Supply Chain et Logistique",
  author: "Marie-Claire Dubois",
  keywords: "Planification et prévisions, Achats et négociation, Logistique internationale, Systèmes et données, Amélioration continue, Management d'équipe",
  description: "Résumé of Marie-Claire Dubois",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Marie\-Claire Dubois]] #v(-0.2em)

#text(size: 1.44em)[Responsable Supply Chain et Logistique]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+33 6 12 34 56 78")[\+33 6 12 34 56 78] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:marie-claire.dubois@example.com")[marie\-claire\.dubois\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://marieclaire-dubois.fr")[https\:\/\/marieclaire\-dubois\.fr]

18 rue des Ateliers, Lyon, Auvergne\-Rhône\-Alpes, France, 69003

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marieclaire-dubois")[marieclaire\-dubois]
]

= Informations de base

#resume-pad[
- Responsable de la chaîne d\'approvisionnement avec 8 ans d\'expérience dans l\'industrie et la distribution\.
- Expertise en planification de la demande, gestion des stocks, achats et logistique internationale\.
- Pilote de projets d\'optimisation des flux et de réduction des coûts, avec une approche data\-driven\.
- Manager d\'équipes pluridisciplinaires, reconnu pour la conduite du changement et la qualité des relations fournisseurs\.
]

= Formation
#resume-pad[
#resume-subheading[Université de Lyon \- IAE Lyon School of Management][#link("https://iae.univ-lyon3.fr")[https\:\/\/iae\.univ\-lyon3\.fr]][Master, Management de la chaîne d\'approvisionnement et des achats, Score : Mention Très Bien][sept. 2014–juil. 2016]
- Formation orientée vers la performance des chaînes d\'approvisionnement et l\'optimisation des coûts\.
- Projet de fin d\'études consacré à la réduction des stocks dans un réseau de distribution multi\-sites\.
- Expérience acquise en gestion de projet, négociation et analyse quantitative\.
#strong[Cours] : Gestion des opérations et de la production, Achats et négociation fournisseurs, Logistique internationale et transport, Systèmes d\'information ERP, Management de projet, Analyse de données appliquée à la supply chain

#resume-subheading[IUT de Grenoble][#link("https://www.iut-grenoble.fr")[https\:\/\/www\.iut\-grenoble\.fr]][Diplôme, Gestion industrielle et logistique, Score : Major de promotion][sept. 2011–juin 2014]
- Bases solides en gestion industrielle, logistique et méthodes d\'amélioration continue\.
- Stage de fin d\'études en entrepôt avec mission d\'optimisation des emplacements de stockage\.
#strong[Cours] : Organisation industrielle, Gestion des stocks, Transport et distribution, Comptabilité analytique, Communication professionnelle
]

= Expérience professionnelle
#resume-pad[
#resume-subheading[Responsable de la chaîne d\'approvisionnement][#link("https://www.ateliernordique.fr")[https\:\/\/www\.ateliernordique\.fr]][Atelier Nordique][janv. 2022–Present]
- Pilote la planification de la demande, le S&OP et les approvisionnements pour trois sites industriels\.
- A réduit les ruptures de stock de 22 % et les coûts de transport de 11 % en deux ans\.
- Négocie les contrats\-cadres avec les fournisseurs stratégiques et sécurise les approvisionnements critiques\.
- Encadre une équipe de 6 personnes et déploie un tableau de bord mensuel des KPI supply chain\.
#strong[Mots-clés] : Planification, S&OP, Négociation, ERP SAP, Management

#resume-subheading[Chef de projet logistique][#link("https://www.maisonverte-distribution.fr")[https\:\/\/www\.maisonverte\-distribution\.fr]][Maison Verte Distribution][mars 2018–déc. 2021]
- Coordonné la refonte du réseau de distribution pour 120 points de vente en France et en Belgique\.
- Piloté les appels d\'offres transport et réduit le coût au colis de 9 %\.
- Mis en place un processus de dédouanement simplifié pour les importations hors Union européenne\.
- Animé le suivi des indicateurs de service, de stock et de qualité avec les équipes commerciales\.
#strong[Mots-clés] : Projet, Transport, Douane, KPI

#resume-subheading[Analyste approvisionnements][#link("https://www.selection-terroir.fr")[https\:\/\/www\.selection\-terroir\.fr]][Sélection Terroir][sept. 2016–févr. 2018]
- Produit les prévisions de vente et les plans d\'approvisionnement pour 450 références\.
- Suivi les stocks, les délais fournisseurs et les écarts entre prévisions et réalisations\.
- Automatisé les reportings hebdomadaires sous Excel et Power BI\.
- Participé aux négociations annuelles et à l\'évaluation de la performance fournisseurs\.
#strong[Mots-clés] : Prévisions, Stocks, Achats, Excel
]

= Langues
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Français] : Niveau natif ou bilingue], [#strong[Mots-clés] : Langue maternelle, Rédaction professionnelle])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Anglais] : Niveau professionnel complet], [#strong[Mots-clés] : TOEIC 950, Négociations internationales])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Allemand] : Niveau de travail limité], [#strong[Mots-clés] : Niveau B1, Échanges fournisseurs])
]

= Compétences
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Planification et prévisions] : Expert], [#strong[Mots-clés] : S&OP, Prévisions de la demande, Gestion des stocks, Réapprovisionnement])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Achats et négociation] : Avancé], [#strong[Mots-clés] : Achats directs, Achats indirects, Appels d\'offres, Contrats fournisseurs])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Logistique internationale] : Avancé], [#strong[Mots-clés] : Incoterms 2020, Transport maritime, Douane, Import\-export])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Systèmes et données] : Avancé], [#strong[Mots-clés] : ERP SAP, Power BI, Excel avancé, Tableaux de bord])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Amélioration continue] : Avancé], [#strong[Mots-clés] : Lean Six Sigma, Kaizen, Cartographie des flux, KPI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Management d\'équipe] : Expert], [#strong[Mots-clés] : Encadrement, Coaching, Gestion du changement, Communication])
]

= Récompenses
#resume-pad[
#resume-subheading[Prix de l\'innovation logistique][][Association Française de Logistique][nov. 2023]
- Récompense décernée pour un projet ayant réduit les ruptures de 18 % sur la gamme fraîche\.
- Distinction pour la qualité de la collaboration avec les fournisseurs et les équipes commerciales\.
]

= Certificats
#resume-pad[
#resume-subheading[Certified Supply Chain Professional (CSCP)][#link("https://www.ascm.org/credentials/cscp/")[https\:\/\/www\.ascm\.org\/credentials\/cscp\/]][APICS][juin 2021]

#resume-subheading[Lean Six Sigma Green Belt][#link("https://www.institut-lean-france.fr/")[https\:\/\/www\.institut\-lean\-france\.fr\/]][Institut Lean France][sept. 2019]
]

= Publications
#resume-pad[
#resume-subheading[Réduire l\'empreinte carbone des chaînes logistiques régionales][#link("https://www.logistique-management.fr/article/empreinte-carbone-chaines-regionales")[https\:\/\/www\.logistique\-management\.fr\/article\/empreinte\-carbone\-chaines\-regionales]][Revue Logistique et Management][mars 2022]
- Article consacré aux leviers de mutualisation logistique entre PME régionales\.
- Analyse des gains environnementaux et économiques observés sur trois ans\.
]

= Projets
#resume-pad[
#resume-subheading[Refonte des flux multi\-sites][#link("https://marieclaire-dubois.fr/projets/flux-multi-sites")[https\:\/\/marieclaire\-dubois\.fr\/projets\/flux\-multi\-sites]][Projet d\'harmonisation des approvisionnements sur trois sites industriels\.][févr. 2023–oct. 2023]
- Cartographie des flux et diagnostic des goulets d\'étranglement sur trois sites\.
- Déploiement d\'un processus S&OP commun et d\'indicateurs partagés\.
- Résultat \: baisse de 15 % des stocks de sécurité et amélioration du taux de service à 97 %\.
#strong[Mots-clés] : S&OP, Optimisation, Multi\-sites, Conduite du changement
]

= Centres d\'intérêt
#resume-pad[
#strong[Randonnée] : Trail, Alpes, Bivouac

#strong[Œnologie] : Dégustation, Vins de la Loire, Accords mets\-vins

#strong[Lecture] : Essais, Biographies, Romans policiers
]

= Bénévolat
#resume-pad[
#resume-subheading[Mentor bénévole][#link("https://www.reseau-logistique-solidaire.fr")[https\:\/\/www\.reseau\-logistique\-solidaire\.fr]][Réseau Logistique Solidaire][sept. 2019–Present]
- Accompagne des demandeurs d\'emploi dans leur reconversion vers les métiers de la logistique\.
- Anime des ateliers sur les bases de la gestion des stocks et de la préparation de commandes\.
- Contribue à l\'organisation d\'événements de mise en relation avec des entreprises locales\.
]