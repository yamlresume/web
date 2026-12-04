#set document(
  title: "Lucía Fernández Moreno - Contadora Pública | Auditoría, Fiscalidad y Reporting Financiero",
  author: "Lucía Fernández Moreno",
  keywords: "Contabilidad y Fiscalidad, Auditoría y Control, Herramientas y Reporting",
  description: "Résumé of Lucía Fernández Moreno",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Lucía Fernández Moreno]] #v(-0.2em)

#text(size: 1.44em)[Contadora Pública | Auditoría, Fiscalidad y Reporting Financiero]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+34 612 345 678")[\+34 612 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:lucia.fernandez.moreno@example.com")[lucia\.fernandez\.moreno\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.luciafernandez.es")[https\:\/\/www\.luciafernandez\.es]

Calle de Serrano 45, 4º B, Madrid, Comunidad de Madrid, España, 28004

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/lucia-fernandez-moreno")[lucia\-fernandez\-moreno]
]

= Información básica

#resume-pad[
Contadora pública con más de ocho años de experiencia en auditoría financiera, contabilidad y cumplimiento fiscal para empresas nacionales e internacionales\.

- Especializada en cierres contables, elaboración de estados financieros bajo NIIF y planificación fiscal\.
- Experiencia en coordinación de equipos, implantación de ERP y optimización de procesos contables\.
- Orientada al detalle, con sólida capacidad analítica y comunicación con dirección y auditores externos\.
]

= Educación
#resume-pad[
#resume-subheading[Universidad Complutense de Madrid][#link("https://www.ucm.es")[https\:\/\/www\.ucm\.es]][Licenciatura, Administración y Dirección de Empresas, Puntuación: 8\.7\/10][sept 2014–jun 2018]
- Formación sólida en contabilidad, finanzas y fiscalidad empresarial\.
- Trabajo final orientado al análisis de la información financiera en pymes\.
#strong[Cursos]: Contabilidad Financiera, Contabilidad de Costes, Fiscalidad Empresarial, Auditoría Financiera, Análisis de Estados Financieros, Derecho Mercantil

#resume-subheading[EAE Business School][#link("https://www.eae.es")[https\:\/\/www\.eae\.es]][Maestría, Auditoría y Contabilidad, Puntuación: 9\.1\/10][sept 2018–jul 2019]
- Especialización en auditoría de cuentas y reporting bajo NIIF\.
- Desarrollo de casos prácticos de control interno y gestión de riesgos\.
#strong[Cursos]: Normas Internacionales de Información Financiera, Auditoría de Cuentas, Consolidación de Estados Financieros, Control Interno
]

= Experiencia laboral
#resume-pad[
#resume-subheading[Contadora Senior][#link("https://www.nexoauditores.es")[https\:\/\/www\.nexoauditores\.es]][Nexo Auditores y Consultores S\.L\.][ene 2022 hasta la fecha]
- Responsable del cierre mensual y anual de sociedades nacionales e internacionales\.
- Preparación de estados financieros bajo NIIF y reporting para grupo matriz\.
- Coordinación de auditorías externas y atención de requerimientos fiscales\.
- Supervisión de un equipo de tres contadores junior y revisión de conciliaciones\.
- Optimización del proceso de cierre mediante automatizaciones en Excel y Power BI\.
#strong[Palabras clave]: Cierre contable, NIIF, Auditoría, Fiscalidad, Reporting, ERP

#resume-subheading[Contadora Junior][#link("https://www.carterafiscal.es")[https\:\/\/www\.carterafiscal\.es]][Cartera Fiscal Asociados][sept 2018–dic 2021]
- Contabilización de facturas, bancos, nóminas y asientos de regularización\.
- Elaboración de liquidaciones de IVA, retenciones e Impuesto de Sociedades\.
- Preparación de documentación para inspecciones y requerimientos tributarios\.
- Conciliación de cuentas y análisis de desviaciones presupuestarias\.
#strong[Palabras clave]: IVA, Impuesto de sociedades, Conciliación, Nóminas, Excel
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Español]: Competencia nativa o bilingüe], [#strong[Palabras clave]: Nativo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglés]: Competencia profesional plena], [#strong[Palabras clave]: C1, Business English Certificate])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Francés]: Competencia limitada de trabajo], [#strong[Palabras clave]: B2])
]

= Competencias
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Contabilidad y Fiscalidad]: Experto], [#strong[Palabras clave]: Contabilidad general, Cierre contable, NIIF, IVA, Impuesto de sociedades])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Auditoría y Control]: Avanzado], [#strong[Palabras clave]: Auditoría financiera, Control interno, Gestión de riesgos, Conciliaciones])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Herramientas y Reporting]: Avanzado], [#strong[Palabras clave]: SAP S\/4HANA, A3con, Sage, Excel avanzado, Power BI])
]

= Premios
#resume-pad[
#resume-subheading[Premio al Mejor Expediente Académico][][Universidad Complutense de Madrid][jun 2018]
Reconocimiento otorgado al mejor expediente de la promoción en Administración y Dirección de Empresas\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificado de Auditor Interno (CIA)][#link("https://www.iaiespana.es/certificaciones")[https\:\/\/www\.iaiespana\.es\/certificaciones]][Instituto de Auditores Internos de España][mar 2021]

#resume-subheading[Curso Superior de Fiscalidad Empresarial][#link("https://www.cef.es")[https\:\/\/www\.cef\.es]][Centro de Estudios Financieros][nov 2020]
]

= Publicaciones
#resume-pad[
#resume-subheading[Guía práctica para el cierre contable en pymes][#link("https://www.revistacontabilidad.es")[https\:\/\/www\.revistacontabilidad\.es]][Revista de Contabilidad y Fiscalidad][oct 2022]
- Artículo técnico sobre buenas prácticas para el cierre contable y fiscal en pequeñas y medianas empresas\.
- Incluye recomendaciones de control interno y calendario de obligaciones tributarias\.
]

= Proyectos
#resume-pad[
#resume-subheading[Digitalización del ciclo contable][][Proyecto de migración del sistema contable a SAP S\/4HANA\.][feb 2023–nov 2023]
- Lideré la definición de procesos contables y la validación de datos maestros\.
- Coordiné pruebas de integración y formación a usuarios de los departamentos financieros\.
- Reduje en un 30% el tiempo de preparación del cierre mensual\.
#strong[Palabras clave]: ERP, SAP, Automatización, Cierre contable
]

= Intereses
#resume-pad[
#strong[Análisis económico]: Informes financieros, Actualidad fiscal, Novela histórica

#strong[Deporte]: Senderismo, Natación, Ciclismo
]

= Voluntariado
#resume-pad[
#resume-subheading[Asesora fiscal voluntaria][#link("https://www.contabilidadsolidaria.org")[https\:\/\/www\.contabilidadsolidaria\.org]][Fundación Contabilidad Solidaria][sept 2019–jun 2023]
- Asesoramiento contable y fiscal a entidades sin ánimo de lucro\.
- Revisión de cuentas anuales y preparación de documentación para subvenciones\.
- Formación básica en contabilidad a voluntarios de la fundación\.
]