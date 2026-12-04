#set document(
  title: "Marta Ruiz Salazar - Gerente de Ventas B2B | Desarrollo de equipos de alto rendimiento",
  author: "Marta Ruiz Salazar",
  keywords: "Gestión Comercial, Liderazgo y Desarrollo de Equipos, CRM y Herramientas, Negociación",
  description: "Résumé of Marta Ruiz Salazar",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Marta Ruiz Salazar]] #v(-0.2em)

#text(size: 1.44em)[Gerente de Ventas B2B | Desarrollo de equipos de alto rendimiento]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+34 612 345 678")[\+34 612 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:marta.ruiz@example.com")[marta\.ruiz\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.martaruiz.es")[https\:\/\/www\.martaruiz\.es]

Calle de Alcalá 120, Madrid, Comunidad de Madrid, España, 28009

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marta-ruiz-ventas")[marta\-ruiz\-ventas] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/martaruizsales")[martaruizsales]
]

= Información básica

#resume-pad[
- Gerente de ventas con más de 10 años de experiencia en entornos B2B, especializada en diseño de estrategias comerciales y crecimiento sostenible\.
- Liderazgo de equipos comerciales de alto rendimiento, con enfoque en coaching, definición de objetivos y mejora continua de procesos\.
- Experiencia demostrada en venta consultiva, gestión de cuentas clave, negociación compleja y desarrollo de negocio en mercados nacionales e internacionales\.
- Orientada a resultados, con sólida capacidad analítica para transformar datos comerciales en decisiones accionables\.
]

= Educación
#resume-pad[
#resume-subheading[Universidad Complutense de Madrid][#link("https://www.ucm.es")[https\:\/\/www\.ucm\.es]][Licenciatura, Administración y Dirección de Empresas, Puntuación: 8\.9][sept 2005–jul 2009]
- Formación orientada a la dirección comercial, el análisis financiero y la toma de decisiones estratégicas\.
- Participación en proyectos de simulación empresarial y casos prácticos de ventas\.
#strong[Cursos]: Dirección Comercial, Marketing Estratégico, Negociación y Ventas, Análisis Financiero, Comportamiento Organizacional

#resume-subheading[IE Business School][#link("https://www.ie.edu")[https\:\/\/www\.ie\.edu]][Maestría, Dirección Comercial y Marketing, Puntuación: 9\.1][sept 2010–jul 2011]
- Programa especializado en liderazgo comercial, marketing estratégico y gestión de equipos de alto desempeño\.
- Desarrollo de un plan de crecimiento comercial para una empresa del sector tecnológico\.
#strong[Cursos]: Estrategia Comercial, Marketing Digital, Gestión de Equipos de Ventas, Negociación Avanzada
]

= Experiencia laboral
#resume-pad[
#resume-subheading[Gerente de Ventas][#link("https://www.nexosoluciones.es")[https\:\/\/www\.nexosoluciones\.es]][Nexo Soluciones Empresariales][ene 2018 hasta la fecha]
- Lidero un equipo de 12 personas entre ejecutivos de ventas y especialistas en desarrollo de negocio\.
- Diseñé y ejecuté un plan comercial anual que permitió incrementar los ingresos un 32% en dos ejercicios consecutivos\.
- Implanté una metodología de venta consultiva y un proceso de seguimiento basado en CRM, mejorando la previsibilidad del pipeline\.
- Gestiono cuentas clave y negociones de contratos de alto valor con clientes corporativos\.
- Impulso planes de formación y coaching individual para elevar la productividad y la retención del equipo\.
#strong[Palabras clave]: Ventas B2B, Gestión de equipos, CRM, Pronóstico de ventas

#resume-subheading[Responsable de Desarrollo de Negocio][#link("https://www.iberiatechconsulting.es")[https\:\/\/www\.iberiatechconsulting\.es]][Iberia Tech Consulting][mar 2013–dic 2017]
- Desarrollé nuevas oportunidades de negocio en los sectores de tecnología, industria y servicios financieros\.
- Aumenté la cartera de clientes activos en un 45% mediante prospección estratégica y alianzas comerciales\.
- Coordiné propuestas comerciales complejas y presentaciones de alto impacto ante comités de compra\.
- Colaboré con marketing en la definición de campañas basadas en cuentas objetivo y segmentación de mercado\.
#strong[Palabras clave]: Desarrollo de negocio, Cuentas clave, Negociación, Alianzas

#resume-subheading[Ejecutiva de Ventas][#link("https://www.grupomeridiano.es")[https\:\/\/www\.grupomeridiano\.es]][Grupo Meridiano][sept 2009–feb 2013]
- Gestioné una cartera de clientes empresariales y superé el objetivo de ventas anual en cuatro ocasiones\.
- Realicé prospección, análisis de necesidades y presentación de soluciones adaptadas a cada cliente\.
- Mantengo una base sólida en atención al cliente, seguimiento posventa y fidelización de cuentas\.
#strong[Palabras clave]: Venta directa, Prospección, Atención al cliente, Fidelización
]

= Idiomas
#resume-pad[
#strong[Español]: Competencia nativa o bilingüe

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglés]: Competencia profesional plena], [#strong[Palabras clave]: C1, Negociación internacional])
]

= Competencias
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestión Comercial]: Experto], [#strong[Palabras clave]: Planificación comercial, Pronóstico de ventas, Análisis de pipeline, Gestión de presupuestos])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Liderazgo y Desarrollo de Equipos]: Avanzado], [#strong[Palabras clave]: Coaching comercial, Gestión del desempeño, Motivación de equipos, Selección de talento])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[CRM y Herramientas]: Avanzado], [#strong[Palabras clave]: Salesforce, HubSpot, Power BI, Excel avanzado])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Negociación]: Experto], [#strong[Palabras clave]: Ventas B2B, Cuentas clave, Cierre de contratos, Gestión de objeciones])
]

= Premios
#resume-pad[
#resume-subheading[Premio a la Excelencia Comercial][][Nexo Soluciones Empresariales][nov 2022]
Reconocimiento por superar el objetivo anual de ventas en un 128% y por liderar la transformación del modelo comercial hacia soluciones de valor\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificación en Ventas Consultivas][#link("https://www.salesbusinessschool.es/certificaciones/ventas-consultivas")[https\:\/\/www\.salesbusinessschool\.es\/certificaciones\/ventas\-consultivas]][Sales Business School][jun 2021]

#resume-subheading[Google Ads Search Certification][#link("https://skillshop.exceedlms.com/student/catalog")[https\:\/\/skillshop\.exceedlms\.com\/student\/catalog]][Google][feb 2023]
]

= Publicaciones
#resume-pad[
#resume-subheading[El arte de vender soluciones en el mercado B2B][#link("https://www.revistadireccioncomercial.es/articulos/venta-soluciones-b2b")[https\:\/\/www\.revistadireccioncomercial\.es\/articulos\/venta\-soluciones\-b2b]][Revista Dirección Comercial][oct 2020]
Artículo sobre metodologías de venta consultiva, gestión de cuentas clave y construcción de equipos comerciales orientados al valor\.
]

= Proyectos
#resume-pad[
#resume-subheading[Programa de Recuperación de Clientes Inactivos][][Iniciativa para reactivar cuentas B2B sin actividad en los últimos 18 meses\.][mar 2021–dic 2021]
- Diseñé un programa de contacto personalizado y segmentación por valor potencial de cada cuenta\.
- Coordiné al equipo comercial y automatizaciones de CRM para priorizar oportunidades con mayor probabilidad de cierre\.
- Se recuperaron 38 cuentas y se generaron ingresos adicionales equivalentes al 12% del objetivo anual\.
#strong[Palabras clave]: Retención de clientes, Ventas B2B, Automatización
]

= Intereses
#resume-pad[
#strong[Deporte]: Tenis, Senderismo, Natación

#strong[Lectura y formación]: Biografías de liderazgo, Estrategia comercial, Novela histórica
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentora de Jóvenes Profesionales][#link("https://www.fundacionimpulsatalento.org")[https\:\/\/www\.fundacionimpulsatalento\.org]][Fundación Impulsa Talento][sept 2019 hasta la fecha]
- Acompaño a jóvenes en el desarrollo de habilidades comerciales y de comunicación profesional\.
- Facilito talleres prácticos sobre entrevistas, negociación y planificación de carrera\.
- Colaboro en la organización de encuentros de networking entre profesionales y estudiantes\.
]