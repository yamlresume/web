#set document(
  title: "Carlos Mendoza Rivera - Gerente de Cadena de Suministro",
  author: "Carlos Mendoza Rivera",
  keywords: "Gestión de Cadena de Suministro, Logística y Distribución, Sistemas y Herramientas, Mejora Continua",
  description: "Résumé of Carlos Mendoza Rivera",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Carlos Mendoza Rivera]] #v(-0.2em)

#text(size: 1.44em)[Gerente de Cadena de Suministro]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+34 612 345 678")[\+34 612 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:carlos.mendoza@example.com")[carlos\.mendoza\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.linkedin.com/in/carlosmendoza")[https\:\/\/www\.linkedin\.com\/in\/carlosmendoza]

Calle de Alcalá 45, Madrid, Comunidad de Madrid, España, 28014

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/carlosmendoza")[carlosmendoza] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/carlosmendoza_sc")[carlosmendoza\_sc]
]

= Información básica

#resume-pad[
- Gerente de cadena de suministro con más de 12 años de experiencia en la dirección y optimización de cadenas de suministro globales\.
- Especializado en planificación de demanda, gestión de inventario, S&OP y logística internacional\.
- Liderazgo de equipos multidisciplinarios y gestión de proyectos de transformación digital\.
- Conocimiento avanzado de SAP, Power BI y metodologías de mejora continua (Lean Six Sigma)\.
]

= Educación
#resume-pad[
#resume-subheading[Universidad Politécnica de Madrid][#link("https://www.upm.es")[https\:\/\/www\.upm\.es]][Maestría, Ingeniería Industrial, Puntuación: 8\.7\/10][sept 2010–jul 2012]
- Especialización en gestión de operaciones y logística empresarial
- Desarrollo de proyectos de optimización de cadenas de suministro
- Trabajo final sobre modelos de previsión de demanda
#strong[Cursos]: Gestión de Operaciones, Logística y Transporte, Dirección de Producción, Análisis de Datos para la Empresa, Gestión de Calidad, Simulación de Sistemas Logísticos

#resume-subheading[Universidad de Sevilla][#link("https://www.us.es")[https\:\/\/www\.us\.es]][Licenciatura, Administración de Empresas, Puntuación: 8\.2\/10][sept 2006–jun 2010]
- Formación sólida en gestión empresarial y análisis financiero
- Participación en programas de intercambio internacional
#strong[Cursos]: Dirección Financiera, Marketing, Contabilidad de Costes, Estadística Empresarial, Economía Internacional
]

= Experiencia laboral
#resume-pad[
#resume-subheading[Gerente de Cadena de Suministro][#link("https://www.logisticaglobal.com")[https\:\/\/www\.logisticaglobal\.com]][Logística Global S\.A\.][ene 2020 hasta la fecha]
- Dirección estratégica de la cadena de suministro para una operación con más de 200 empleados y 5 centros de distribución
- Implementación de un sistema S&OP que redujo el stock obsoleto en un 25% y mejoró el nivel de servicio al 98%
- Liderazgo de equipos de compras, planificación, logística y atención al cliente
- Negociación de contratos con proveedores internacionales, logrando ahorros anuales superiores a 1,2 M€
- Despliegue de KPIs y dashboards para monitorización en tiempo real de la cadena de suministro
#strong[Palabras clave]: S&OP, Gestión de inventario, Negociación, KPIs, Liderazgo

#resume-subheading[Coordinador de Cadena de Suministro][#link("https://www.distribucionesibericas.com")[https\:\/\/www\.distribucionesibericas\.com]][Distribuciones Ibéricas][jun 2015–dic 2019]
- Coordinación de la planificación de demanda y reposición para 3 almacenes regionales
- Rediseño del proceso de aprovisionamiento, reduciendo el lead time un 20%
- Gestión de un equipo de 8 personas en las áreas de compras y logística
- Implementación de herramientas de previsión de demanda y análisis ABC
- Colaboración con producción y ventas para alinear capacidades y objetivos
#strong[Palabras clave]: Planificación de demanda, Aprovisionamiento, Análisis ABC, Gestión de equipos

#resume-subheading[Analista de Compras][#link("https://www.suministrosdelsur.com")[https\:\/\/www\.suministrosdelsur\.com]][Suministros del Sur][sept 2012–may 2015]
- Análisis de mercado y evaluación de proveedores para categorías de materias primas
- Gestión de órdenes de compra y seguimiento de entregas
- Desarrollo de informes de ahorro y cumplimiento de proveedores
- Participación en proyectos de reducción de costes y mejora de procesos
#strong[Palabras clave]: Compras, Proveedores, Análisis de costes, Negociación
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Español]: Competencia nativa o bilingüe], [#strong[Palabras clave]: Español nativo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglés]: Competencia profesional plena], [#strong[Palabras clave]: TOEIC 950, Negociación internacional])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francés]: Competencia limitada de trabajo], [#strong[Palabras clave]: DELF B1])
]

= Competencias
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestión de Cadena de Suministro]: Experto], [#strong[Palabras clave]: Planificación de demanda, Gestión de inventario, S&OP, Previsión, Análisis ABC])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Logística y Distribución]: Avanzado], [#strong[Palabras clave]: Transporte internacional, Almacenamiento, Última milla, Incoterms, Gestión de almacenes])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistemas y Herramientas]: Avanzado], [#strong[Palabras clave]: SAP MM\/PP, Excel avanzado, Power BI, SQL, WMS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Mejora Continua]: Avanzado], [#strong[Palabras clave]: Lean Six Sigma, Kaizen, Gestión de proyectos, Cambio organizacional])
]

= Premios
#resume-pad[
#resume-subheading[Premio a la Excelencia en Logística][][Asociación Española de Logística][nov 2022]
Reconocimiento por la implementación de un modelo de cadena de suministro resiliente y sostenible en el sector retail\.

#resume-subheading[Mejor Proyecto de Optimización][][Logística Global S\.A\.][mar 2021]
Premio interno por la reducción de costes logísticos en un 15% mediante la renegociación de rutas y consolidación de envíos\.
]

= Certificados
#resume-pad[
#resume-subheading[Certified Supply Chain Professional (CSCP)][#link("https://www.apics.org/certification/cscp")[https\:\/\/www\.apics\.org\/certification\/cscp]][APICS][jul 2018]

#resume-subheading[Lean Six Sigma Green Belt][#link("https://asq.org/cert/lean-six-sigma-green-belt")[https\:\/\/asq\.org\/cert\/lean\-six\-sigma\-green\-belt]][ASQ][feb 2017]

#resume-subheading[SAP S\/4HANA Supply Chain Planning][#link("https://www.sap.com/training-certification.html")[https\:\/\/www\.sap\.com\/training\-certification\.html]][SAP][sept 2022]
]

= Publicaciones
#resume-pad[
#resume-subheading[Optimización de la cadena de frío en la distribución alimentaria][#link("https://www.revistalogistica.com/articulo-cadena-frio")[https\:\/\/www\.revistalogistica\.com\/articulo\-cadena\-frio]][Revista Logística y Transporte][may 2021]
- Artículo técnico sobre la implementación de sensores IoT y análisis predictivo para reducir mermas en la cadena de frío
- Caso de estudio en una cadena de supermercados con resultados de reducción del 30% en pérdidas
]

= Proyectos
#resume-pad[
#resume-subheading[Transformación digital de la cadena de suministro][#link("https://www.logisticaglobal.com/proyecto-digital")[https\:\/\/www\.logisticaglobal\.com\/proyecto\-digital]][Proyecto de digitalización de procesos logísticos con IoT y analítica avanzada][mar 2021–dic 2022]
- Implementación de sensores IoT en almacenes y flotas para seguimiento en tiempo real
- Desarrollo de un gemelo digital de la cadena de suministro para simulación de escenarios
- Integración de datos de ERP y WMS en una plataforma de analítica centralizada
- Resultados\: mejora del 18% en la precisión de inventario y reducción del 12% en costes operativos
#strong[Palabras clave]: IoT, Gemelo digital, Analítica, Digitalización

#resume-subheading[Rediseño de la red de distribución][][Optimización de la red logística para reducir tiempos de entrega y costes][ene 2019–nov 2019]
- Análisis de localización de centros de distribución y rutas de transporte
- Modelización con herramienta de optimización de redes
- Reducción del 15% en costes de transporte y mejora del 20% en tiempos de entrega
#strong[Palabras clave]: Optimización de red, Transporte, Localización
]

= Intereses
#resume-pad[
#strong[Logística sostenible]: Economía circular, Huella de carbono, Movilidad eléctrica

#strong[Deporte]: Running, Ciclismo, Senderismo

#strong[Lectura]: Historia, Ensayo, Novela negra
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentor en cadena de suministro][#link("https://www.logisticasolidaria.org")[https\:\/\/www\.logisticasolidaria\.org]][Fundación Logística Solidaria][ene 2021 hasta la fecha]
- Mentoría a emprendedores sociales en la optimización de sus cadenas de suministro
- Talleres sobre gestión de inventario y logística para pequeñas organizaciones
- Apoyo en la creación de planes de distribución para proyectos de ayuda humanitaria

#resume-subheading[Ponente invitado][#link("https://www.upm.es")[https\:\/\/www\.upm\.es]][Universidad Politécnica de Madrid][sept 2019–jun 2023]
- Charlas sobre tendencias en cadena de suministro y transformación digital
- Participación en tribunales de trabajos fin de máster
]