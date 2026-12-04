#set document(
  title: "Lucía Ferrer Montalbán - Redactora técnica senior especializada en software B2B",
  author: "Lucía Ferrer Montalbán",
  keywords: "Documentación técnica, Herramientas de autoría, Estándares y metodologías, Tecnologías web",
  description: "Résumé of Lucía Ferrer Montalbán",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "es", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lucía Ferrer Montalbán]] #v(-0.2em)

#text(size: 1.44em)[Redactora técnica senior especializada en software B2B]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+34 910 555 274")[\+34 910 555 274] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lucia.ferrer@tecnotexto.es")[lucia\.ferrer\@tecnotexto\.es] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://luciaferrer.es")[https\:\/\/luciaferrer\.es]

Calle de la Princesa 42, 3\.º B, Madrid, Comunidad de Madrid, España, 28008

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/luciaferrer")[luciaferrer] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/luciaferrer")[luciaferrer] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 384 512\"><path fill=\"#000000\" d=\"M291 311l-195.7-41.3-8.2 39.3 195.7 41 8.2-39zm51-87L188.5 95.7 163 126.5 316.5 254.8 342 224zm-31.2 39.7L129.5 179 112.8 215.5 294 300 310.8 263.7zM262.3 32l-32 24 119.3 160.3 32-24-119.3-160.3zm20.5 328l-200 0 0 39.7 200 0 0-39.7zm39.7 80l-279.5 0 0-120-40 0 0 160 359.5 0 0-160-40 0 0 120z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://stackoverflow.com/users/1845723/lucia-ferrer")[lucia\-ferrer]
]

= Información básica

#resume-pad[
Redactora técnica con más de ocho años de experiencia creando documentación clara, precisa y orientada a usuarios de productos software\.

- Especializada en documentación de API, manuales de usuario y guías de implementación para equipos de producto e ingeniería\.
- Experiencia consolidada en flujos docs\-as\-code, revisión editorial y definición de guías de estilo\.
- Capacidad demostrada para colaborar con desarrolladores, diseñadores y equipos de soporte en entornos ágiles\.
- Enfoque práctico en la experiencia del lector, la accesibilidad y la mejora continua de la documentación\.
]

= Educación
#resume-pad[
#resume-subheading[Universidad de Alcalá][#link("https://www.uah.es")[https\:\/\/www\.uah\.es]][Maestría, Comunicación Técnica y Documentación Digital, Puntuación: 9\.1\/10][sept 2013–jul 2015]
- Formación avanzada en arquitectura de información, redacción técnica y publicación multiplataforma\.
- Trabajo final sobre documentación de API REST orientada a desarrolladores externos\.
- Prácticas curriculares en un departamento de documentación de software empresarial\.
#strong[Cursos]: Documentación de API, Diseño de información, Edición técnica, Gestión de proyectos editoriales, Localización y traducción técnica, UX Writing

#resume-subheading[Universidad Complutense de Madrid][#link("https://www.ucm.es")[https\:\/\/www\.ucm\.es]][Licenciatura, Filología Hispánica, Puntuación: 8\.7\/10][sept 2009–jun 2013]
- Base sólida en redacción, análisis del discurso y corrección editorial\.
- Participación en talleres de escritura profesional y revisión de textos técnicos\.
#strong[Cursos]: Lingüística aplicada, Gramática descriptiva, Literatura contemporánea, Edición y corrección de textos
]

= Experiencia laboral
#resume-pad[
#resume-subheading[Redactora técnica senior][#link("https://www.tecnodocs.es")[https\:\/\/www\.tecnodocs\.es]][TecnoDocs Solutions][ene 2020 hasta la fecha]
- Lideré la estrategia de documentación de una suite de herramientas de analítica para clientes empresariales\.
- Redacté y mantuve documentación de API REST, guías de integración y notas de versión para equipos de desarrollo\.
- Implanté un flujo de trabajo docs\-as\-code con Markdown, Git y revisiones automatizadas en integración continua\.
- Colaboré con ingeniería y producto para convertir especificaciones OpenAPI en documentación de referencia publicada\.
- Definí guías de estilo y plantillas reutilizables, reduciendo el tiempo de revisión editorial en un 30 %\.
- Acompañé a dos redactoras junior en su incorporación y desarrollo profesional\.
#strong[Palabras clave]: Documentación de API, Guías de estilo, OpenAPI, Documentación como código, Mentoría

#resume-subheading[Redactora técnica][#link("https://www.nubeclara.es")[https\:\/\/www\.nubeclara\.es]][Nube Clara Software][mar 2017–dic 2019]
- Escribí manuales de usuario, guías de inicio rápido y artículos de base de conocimiento para una plataforma SaaS de gestión documental\.
- Revisé y actualicé contenido heredado, eliminando duplicidades y mejorando la claridad de más de 200 artículos\.
- Trabajé con soporte y éxito del cliente para identificar preguntas frecuentes y priorizar nuevas guías\.
- Coordiné traducciones y adaptaciones de contenido para mercados de España y Latinoamérica\.
- Participé en pruebas de usabilidad y traduje hallazgos en mejoras concretas para la documentación\.
#strong[Palabras clave]: Manuales de usuario, Base de conocimiento, MadCap Flare, Revisión editorial

#resume-subheading[Redactora y editora técnica][#link("https://www.editorialagora.es")[https\:\/\/www\.editorialagora\.es]][Editorial Ágora][sept 2015–feb 2017]
- Redacté contenidos técnicos y divulgativos sobre herramientas digitales, ofimática y seguridad informática\.
- Edité manuscritos de autores especializados, asegurando coherencia terminológica y calidad editorial\.
- Adapté contenidos impresos a formatos web y colaboré en la optimización SEO de artículos\.
- Gestioné calendarios de publicación y coordiné revisiones con ilustradores y maquetadores\.
#strong[Palabras clave]: Edición técnica, Contenido web, SEO, Corrección
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Español]: Competencia nativa o bilingüe], [#strong[Palabras clave]: Nativo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglés]: Competencia profesional plena], [#strong[Palabras clave]: C1 certificado, Redacción técnica, Documentación de software])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francés]: Competencia limitada de trabajo], [#strong[Palabras clave]: B1])
]

= Competencias
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Documentación técnica]: Experto], [#strong[Palabras clave]: Documentación de API, Manuales de usuario, Guías de inicio rápido, Documentación de referencia, Base de conocimiento])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Herramientas de autoría]: Avanzado], [#strong[Palabras clave]: MadCap Flare, Confluence, Markdown, Git, Sphinx])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Estándares y metodologías]: Avanzado], [#strong[Palabras clave]: Documentación como código, OpenAPI, DITA, Ágil, Guías de estilo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tecnologías web]: Intermedio], [#strong[Palabras clave]: HTML, CSS, YAML, JSON, Python básico])
]

= Premios
#resume-pad[
#resume-subheading[Premio de Excelencia en Documentación Técnica][][Asociación Española de Redactores Técnicos][oct 2022]
Reconocimiento a la estrategia de documentación de API desarrollada en TecnoDocs Solutions, valorada por su claridad, estructura y enfoque en la experiencia del desarrollador\.

#resume-subheading[Mención honorífica en Comunicación Científica][][Universidad de Alcalá][jun 2015]
Distinción otorgada al trabajo final del máster por la calidad de la investigación y la aplicación de principios de diseño de información\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificado Profesional en Documentación de API][#link("https://www.openapis.org/certification")[https\:\/\/www\.openapis\.org\/certification]][OpenAPI Initiative][mar 2021]

#resume-subheading[Scrum Foundation Professional Certificate][#link("https://certiprof.com")[https\:\/\/certiprof\.com]][CertiProf][jun 2020]
]

= Publicaciones
#resume-pad[
#resume-subheading[Guía práctica para documentar APIs REST][#link("https://www.editorialtecnica.es/guias/api-rest")[https\:\/\/www\.editorialtecnica\.es\/guias\/api\-rest]][Editorial Técnica Ibérica][may 2023]
- Manual orientado a redactores técnicos y equipos de desarrollo que necesitan publicar documentación de API mantenible\.
- Incluye plantillas, ejemplos de especificaciones OpenAPI y recomendaciones de revisión editorial\.

#resume-subheading[El papel de la documentación en la adopción de software][#link("https://www.comunicacionytecnologia.es/articulos/documentacion-adopcion-software")[https\:\/\/www\.comunicacionytecnologia\.es\/articulos\/documentacion\-adopcion\-software]][Revista Comunicación y Tecnología][sept 2021]
- Artículo sobre cómo una documentación bien diseñada reduce la fricción en la adopción de productos digitales\.
- Analiza casos prácticos de equipos de producto que mejoraron sus métricas de soporte tras reorganizar su documentación\.
]

= Proyectos
#resume-pad[
#resume-subheading[Portal de documentación de PayFlow][#link("https://docs.payflow.es")[https\:\/\/docs\.payflow\.es]][Portal unificado de documentación para una plataforma de pagos\.][ene 2022–nov 2022]
- Diseñé la arquitectura de información del portal y definí la navegación principal para desarrolladores y comercios\.
- Redacté guías de integración, referencias de API y ejemplos de código para distintos lenguajes\.
- Coordiné la migración de contenido heredado y establecí un proceso de revisión con ingeniería\.
- Implanté métricas de uso y encuestas de satisfacción para priorizar mejoras continuas\.
#strong[Palabras clave]: Documentación de API, Portal de documentación, OpenAPI, PayFlow

#resume-subheading[Kit de plantillas de documentación][#link("https://github.com/luciaferrer/plantillas-documentacion")[https\:\/\/github\.com\/luciaferrer\/plantillas\-documentacion]][Conjunto de plantillas reutilizables para equipos de producto\.][feb 2021–ago 2021]
- Creé plantillas en Markdown para guías, tutoriales, notas de versión y documentación de referencia\.
- Incluí listas de verificación editorial y criterios de accesibilidad para revisores\.
- Documenté el uso del kit y lo presenté a equipos internos de producto y soporte\.
#strong[Palabras clave]: Plantillas, Reutilización, Guías de estilo, Equipos de producto
]

= Intereses
#resume-pad[
#strong[Lectura]: Ensayo, Novela negra, Divulgación científica

#strong[Senderismo]: Rutas de montaña, Fotografía de paisaje

#strong[Idiomas]: Francés, Italiano básico
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentora y coordinadora de talleres][#link("https://www.redactorastecnicas.es")[https\:\/\/www\.redactorastecnicas\.es]][Red de Redactoras Técnicas de España][sept 2021 hasta la fecha]
- Acompaño a profesionales que inician su carrera en redacción técnica mediante sesiones de mentoría individual\.
- Coordino talleres prácticos sobre documentación de API, guías de estilo y revisión editorial\.
- Colaboro en la organización de encuentros profesionales y materiales formativos abiertos\.

#resume-subheading[Editora de documentación voluntaria][#link("https://www.codigoabiertoeducativo.org")[https\:\/\/www\.codigoabiertoeducativo\.org]][Fundación Código Abierto Educativo][ene 2018–dic 2020]
- Revisé y edité guías de uso para proyectos educativos de código abierto\.
- Estandaricé el tono y la estructura de los manuales de instalación y contribución\.
- Ayudé a mantener la documentación actualizada junto a personas voluntarias de distintos países\.
]