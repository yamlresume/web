#set document(
  title: "Lucía Fernández Ortega - Ingeniera Civil Senior | Infraestructura Sostenible y Movilidad Urbana",
  author: "Lucía Fernández Ortega",
  keywords: "Gestión de proyectos de infraestructura, Diseño estructural, Modelado BIM y CAD, Sostenibilidad y medio ambiente",
  description: "Résumé of Lucía Fernández Ortega",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lucía Fernández Ortega]] #v(-0.2em)

#text(size: 1.44em)[Ingeniera Civil Senior | Infraestructura Sostenible y Movilidad Urbana]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+34 612 345 678")[\+34 612 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lucia.fernandez@luciafernandezcivil.es")[lucia\.fernandez\@luciafernandezcivil\.es] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.luciafernandezcivil.es")[https\:\/\/www\.luciafernandezcivil\.es]

Calle de Alcalá 45, 3ºB, Madrid, Comunidad de Madrid, España, 28014

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lucia-fernandez-civil")[lucia\-fernandez\-civil] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/luciafcivil")[luciafcivil]
]

= Información básica

#resume-pad[
- Ingeniera Civil con más de ocho años de experiencia en el diseño, la dirección y la supervisión de proyectos de infraestructura urbana y transporte\.
- Especializada en soluciones sostenibles, modelado BIM y coordinación de equipos multidisciplinares para obras públicas de gran escala\.
- Sólida trayectoria en licitaciones, gestión presupuestaria y relación con administraciones y stakeholders locales\.
- Comprometida con la innovación, la seguridad y la reducción del impacto ambiental en todas las fases del proyecto\.
]

= Educación
#resume-pad[
#resume-subheading[Universidad Politécnica de Madrid][#link("https://www.upm.es")[https\:\/\/www\.upm\.es]][Maestría, Ingeniería de Caminos, Canales y Puertos, Puntuación: 9,1\/10][sept 2015–jul 2017]
- Formación avanzada en proyectos de infraestructura lineal, estructuras y sistemas de transporte\.
- Trabajo de fin de máster centrado en drenaje urbano sostenible y adaptación al cambio climático\.
- Participación en talleres internacionales sobre diseño de ciudades resilientes\.
#strong[Cursos]: Puentes y Estructuras de Hormigón, Ingeniería Hidráulica y Ambiental, Planificación y Explotación de Infraestructuras, Geotecnia Avanzada, Movilidad Urbana Sostenible, Dirección de Proyectos

#resume-subheading[Universidad de Sevilla][#link("https://www.us.es")[https\:\/\/www\.us\.es]][Licenciatura, Ingeniería Civil, Puntuación: 8,7\/10][sept 2011–jun 2015]
- Base sólida en cálculo estructural, hidráulica y gestión de obras\.
- Prácticas de campo en levantamientos topográficos y control de ejecución\.
#strong[Cursos]: Resistencia de Materiales, Topografía y Geodesia, Hidráulica General, Construcción de Obras Civiles, Ingeniería del Terreno, Proyectos de Ingeniería Civil
]

= Experiencia laboral
#resume-pad[
#resume-subheading[Ingeniera Civil Senior][#link("https://www.ayesa.com")[https\:\/\/www\.ayesa\.com]][Ayesa Ingeniería y Arquitectura][ene 2021 hasta la fecha]
- Dirección técnica de proyectos de infraestructura urbana, movilidad y espacio público para administraciones locales y regionales\.
- Coordinación de equipos de ingeniería, arquitectura y consultoría ambiental, asegurando el cumplimiento de plazos y presupuestos\.
- Redacción de pliegos técnicos, memorias y estudios de viabilidad para licitaciones públicas\.
- Implementación de metodología BIM en la modelización y detección de interferencias de proyectos complejos\.
- Supervisión de la reducción de huella de carbono mediante materiales de baja emisión y soluciones de drenaje sostenible\.
#strong[Palabras clave]: Infraestructura urbana, Modelo BIM, Gestión de equipos, Licitaciones, Sostenibilidad

#resume-subheading[Ingeniera de Proyectos][#link("https://www.ferrovial.com")[https\:\/\/www\.ferrovial\.com]][Ferrovial Construcción][sept 2017–dic 2020]
- Desarrollo de proyectos ejecutivos de viales, puentes y redes de saneamiento en entornos metropolitanos\.
- Elaboración de presupuestos, mediciones y planificación de obra en coordinación con jefatura de producción\.
- Seguimiento de la ejecución en campo, resolución de incidencias técnicas y control de calidad de materiales\.
- Participación en reuniones con clientes institucionales y presentación de avances técnicos\.
#strong[Palabras clave]: Proyectos ejecutivos, Presupuestos, Control de calidad, Obra civil

#resume-subheading[Ingeniera Junior de Obra][#link("https://www.acciona.com")[https\:\/\/www\.acciona\.com]][Acciona Infraestructuras][jul 2015–ago 2017]
- Apoyo a la dirección facultativa en la ejecución de infraestructuras hidráulicas y viarias\.
- Control de acopios, mediciones y documentación técnica de obra\.
- Colaboración en la implantación de medidas preventivas y protocolos de seguridad en obra\.
- Análisis de datos de producción para la mejora continua de procesos constructivos\.
#strong[Palabras clave]: Seguridad en obra, Mediciones, Infraestructura hidráulica, Producción
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Español]: Competencia nativa o bilingüe], [#strong[Palabras clave]: Nativo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglés]: Competencia profesional plena], [#strong[Palabras clave]: TOEIC 950, Inglés técnico])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francés]: Competencia limitada de trabajo], [#strong[Palabras clave]: DELF B1])
]

= Competencias
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestión de proyectos de infraestructura]: Avanzado], [#strong[Palabras clave]: Planificación, Presupuestos, Licitaciones, Gestión de riesgos])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Diseño estructural]: Experto], [#strong[Palabras clave]: Hormigón armado, Acero estructural, Cimentaciones, Sismorresistencia])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Modelado BIM y CAD]: Avanzado], [#strong[Palabras clave]: Revit, Civil 3D, AutoCAD, Navisworks])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sostenibilidad y medio ambiente]: Avanzado], [#strong[Palabras clave]: Huella de carbono, Drenaje sostenible, Economía circular])
]

= Premios
#resume-pad[
#resume-subheading[Premio a la Innovación en Infraestructura Urbana][][Colegio de Ingenieros de Caminos, Canales y Puertos][nov 2022]
Reconocimiento a un proyecto de regeneración urbana que integró movilidad activa, drenaje sostenible y participación ciudadana\.

#resume-subheading[Beca de Excelencia Académica][][Universidad Politécnica de Madrid][sept 2015]
Beca otorgada por el alto rendimiento académico durante los estudios de máster\.
]

= Certificados
#resume-pad[
#resume-subheading[Project Management Professional (PMP)][#link("https://www.pmi.org/certifications/project-management-pmp")[https\:\/\/www\.pmi\.org\/certifications\/project\-management\-pmp]][Project Management Institute][mar 2023]

#resume-subheading[Certificado en Diseño Sísmico de Estructuras][#link("https://www.aeis.es/formacion")[https\:\/\/www\.aeis\.es\/formacion]][Asociación Española de Ingeniería Sísmica][jun 2021]
]

= Publicaciones
#resume-pad[
#resume-subheading[Guía práctica para la integración de infraestructura verde en ciudades mediterráneas][#link("https://www.revistadeobraspublicas.es")[https\:\/\/www\.revistadeobraspublicas\.es]][Revista de Obras Públicas][jun 2022]
- Artículo técnico sobre soluciones basadas en la naturaleza para la gestión de aguas pluviales\.
- Incluye casos de estudio en entornos urbanos con alta densidad y clima mediterráneo\.
- Propone criterios de diseño y mantenimiento para infraestructuras verdes multifuncionales\.
]

= Proyectos
#resume-pad[
#resume-subheading[Corredor Verde Metropolitano][#link("https://www.ayesa.com")[https\:\/\/www\.ayesa\.com]][Diseño de un corredor urbano sostenible con carril bici, drenaje natural y zonas estanciales\.][feb 2022–nov 2023]
- Coordinación del diseño multidisciplinar de un corredor de 6,5 km para movilidad activa y reverdecimiento urbano\.
- Integración de pavimentos permeables, jardines de lluvia y arbolado de bajo consumo hídrico\.
- Modelado BIM para la detección de interferencias con redes de servicios existentes\.
- Proceso participativo con vecinos y asociaciones para validar soluciones de espacio público\.
#strong[Palabras clave]: Movilidad activa, Drenaje urbano, BIM, Participación ciudadana

#resume-subheading[Refuerzo sísmico de puente histórico][#link("https://www.ferrovial.com")[https\:\/\/www\.ferrovial\.com]][Rehabilitación estructural de un puente de hormigón con criterios de conservación patrimonial\.][mar 2019–oct 2020]
- Análisis estructural y definición de soluciones de refuerzo compatibles con el valor patrimonial del puente\.
- Coordinación con organismos de patrimonio y supervisión de la ejecución de los trabajos\.
- Elaboración de estudios de vulnerabilidad sísmica y plan de instrumentación\.
#strong[Palabras clave]: Rehabilitación, Patrimonio, Análisis sísmico, Estructuras
]

= Intereses
#resume-pad[
#strong[Movilidad urbana sostenible]: Ciclismo urbano, Transporte público, Urbanismo

#strong[Fotografía de arquitectura]: Patrimonio, Estructuras, Paisaje urbano

#strong[Senderismo]: Rutas de montaña, Geología
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentora de Ingeniería Civil][#link("https://www.ingenieriasolidaria.org")[https\:\/\/www\.ingenieriasolidaria\.org]][Fundación Ingeniería Solidaria][sept 2019 hasta la fecha]
- Acompañamiento a estudiantes de ingeniería en el desarrollo de proyectos técnicos con impacto social\.
- Impartición de talleres sobre seguridad en obra, presupuestos y presentación de proyectos\.
- Colaboración en la evaluación de propuestas de infraestructura comunitaria en zonas vulnerables\.
]