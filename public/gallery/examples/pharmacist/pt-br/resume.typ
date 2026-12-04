#set document(
  title: "Mariana Costa Almeida - Farmacêutica Clínica e Hospitalar | Atenção Farmacêutica",
  author: "Mariana Costa Almeida",
  keywords: "Farmácia Clínica, Segurança do Paciente, Gestão Farmacêutica, Pesquisa e Educação",
  description: "Résumé of Mariana Costa Almeida",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine"),
  size: 10pt,
  lang: "pt", region: "br", number-type: "old-style",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Mariana Costa Almeida]] #v(-0.2em)

#text(size: 1.44em)[Farmacêutica Clínica e Hospitalar | Atenção Farmacêutica]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:mariana.almeida@farmaclinica.com.br")[mariana\.almeida\@farmaclinica\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.linkedin.com/in/marianacalmeida")[https\:\/\/www\.linkedin\.com\/in\/marianacalmeida]

Rua das Acácias, 245, São Paulo, São Paulo, Brasil, 04567\-000

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marianacalmeida")[marianacalmeida] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.instagram.com/farmaclinica.mariana")[farmaclinica\.mariana]
]

= Informações Básicas

#resume-pad[
- Farmacêutica com mais de 10 anos de experiência em farmácia clínica, hospitalar e comunitária\.
- Especialista em conciliação medicamentosa, acompanhamento farmacoterapêutico e segurança do paciente\.
- Experiência na implantação de protocolos, treinamento de equipes multiprofissionais e indicadores de qualidade\.
- Comprometida com o uso racional de medicamentos e a melhoria contínua dos cuidados ao paciente\.
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.usp.br")[https\:\/\/www\.usp\.br]][Bacharelado, Farmácia, Nota: 8\.9\/10][fev. de 2010–dez. de 2014]
- Formação sólida em farmacologia, farmacotécnica e atenção farmacêutica\.
- Participação em projetos de extensão voltados à educação em saúde e uso racional de medicamentos\.
- Iniciação científica na área de farmacovigilância e reações adversas\.
#strong[Cursos]: Farmacologia Clínica, Farmacotécnica, Química Farmacêutica, Microbiologia, Atenção Farmacêutica, Farmacovigilância, Saúde Pública, Bioestatística

#resume-subheading[Universidade Federal de São Paulo][#link("https://www.unifesp.br")[https\:\/\/www\.unifesp\.br]][Mestrado, Farmácia Clínica][mar. de 2016–fev. de 2018]
- Especialização em farmácia clínica com foco em pacientes hospitalizados\.
- Desenvolvimento de protocolos de conciliação medicamentosa e seguimento farmacoterapêutico\.
- Pesquisa aplicada à segurança do paciente e otimização da farmacoterapia\.
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Farmacêutica Clínica Sênior][#link("https://www.hospitalsantaclara.com.br")[https\:\/\/www\.hospitalsantaclara\.com\.br]][Hospital Santa Clara][jan. de 2021–Atual]
- Realizo revisão da farmacoterapia e conciliação medicamentosa na admissão, transferência e alta hospitalar\.
- Atuo em equipe multiprofissional na definição de condutas e prevenção de interações medicamentosas\.
- Implantei indicadores de segurança do paciente e reduzi eventos adversos evitáveis em 28%\.
- Conduzo treinamentos para enfermagem e residentes sobre administração segura de medicamentos\.
#strong[Palavras-chave]: Farmácia Clínica, Segurança do Paciente, Conciliação Medicamentosa, Indicadores de Qualidade

#resume-subheading[Farmacêutica Responsável][#link("https://www.drogariabemviver.com.br")[https\:\/\/www\.drogariabemviver\.com\.br]][Drogaria Bem Viver][jan. de 2015–dez. de 2020]
- Responsável técnica pela dispensação, orientação farmacêutica e cumprimento das normas sanitárias\.
- Desenvolvi campanhas de uso racional de medicamentos e acompanhamento de pacientes crônicos\.
- Gerenciei estoque, controle de validade e rastreabilidade de medicamentos controlados\.
- Treinei equipe de balcão em boas práticas de atendimento e farmacovigilância\.
#strong[Palavras-chave]: Atenção Farmacêutica, Gestão de Estoque, Farmacovigilância, Atendimento ao Paciente
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Comunicação clínica])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: Leitura de artigos científicos])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Atendimento ao paciente])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Farmácia Clínica]: Especialista], [#strong[Palavras-chave]: Conciliação Medicamentosa, Seguimento Farmacoterapêutico, Prescrição Farmacêutica, Interações Medicamentosas])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Segurança do Paciente]: Avançado], [#strong[Palavras-chave]: Farmacovigilância, Notificação de Eventos Adversos, Protocolos Assistenciais, Indicadores de Qualidade])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestão Farmacêutica]: Avançado], [#strong[Palavras-chave]: Gestão de Estoque, Auditoria de Prontuários, Treinamento de Equipes, Boas Práticas de Dispensação])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Pesquisa e Educação]: Intermediário], [#strong[Palavras-chave]: Pesquisa Clínica, Educação em Saúde, Leitura de Artigos Científicos, Redação Científica])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio Excelência em Atenção Farmacêutica][][Hospital Santa Clara][nov. de 2022]
- Reconhecimento pelo impacto do programa de conciliação medicamentosa na redução de eventos adversos\.
- Destaque pela liderança de equipes multiprofissionais e melhoria dos indicadores de segurança\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificação em Farmacovigilância][#link("https://www.sbfh.org.br/certificacoes/farmacovigilancia")[https\:\/\/www\.sbfh\.org\.br\/certificacoes\/farmacovigilancia]][Sociedade Brasileira de Farmácia Hospitalar][ago. de 2020]

#resume-subheading[Curso de Prescrição Farmacêutica][#link("https://www.cff.org.br/cursos/prescricao-farmaceutica")[https\:\/\/www\.cff\.org\.br\/cursos\/prescricao\-farmaceutica]][Conselho Federal de Farmácia][mai. de 2019]
]

= Publicações
#resume-pad[
#resume-subheading[Impacto da conciliação medicamentosa na redução de eventos adversos em pacientes idosos][#link("https://www.rbfh.org.br/artigos/conciliacao-idosos")[https\:\/\/www\.rbfh\.org\.br\/artigos\/conciliacao\-idosos]][Revista Brasileira de Farmácia Hospitalar][jun. de 2022]
- Estudo retrospectivo com 320 pacientes internados em hospital terciário\.
- Observou\-se redução de 31% nas discrepâncias medicamentosas após implantação do protocolo\.
- Resultados subsidiaram a padronização da conciliação medicamentosa na instituição\.
]

= Projetos
#resume-pad[
#resume-subheading[Programa de Conciliação Medicamentosa][#link("https://www.hospitalsantaclara.com.br/programas/conciliacao")[https\:\/\/www\.hospitalsantaclara\.com\.br\/programas\/conciliacao]][Programa multiprofissional para revisar medicamentos na admissão, transferência e alta hospitalar\.][mar. de 2021–Atual]
- Estruturei fluxo de conciliação medicamentosa com enfermagem, medicina e farmácia\.
- Desenvolvi formulário eletrônico e painel de indicadores para monitoramento\.
- Reduzi discrepâncias medicamentosas não intencionais em 31% no primeiro ano\.
#strong[Palavras-chave]: Conciliação Medicamentosa, Segurança do Paciente, Equipe Multiprofissional

#resume-subheading[Campanha de Uso Racional de Antibióticos][#link("https://www.drogariabemviver.com.br/campanhas/antibioticos")[https\:\/\/www\.drogariabemviver\.com\.br\/campanhas\/antibioticos]][Iniciativa educativa para prescritores e equipe de enfermagem sobre uso racional de antibióticos\.][fev. de 2019–nov. de 2020]
- Elaborei materiais educativos e treinamentos sobre indicação e duração de antibióticos\.
- Apoiei a revisão de prescrições e o monitoramento de dispensação de antimicrobianos\.
- Promovi maior adesão às boas práticas de uso racional de antimicrobianos\.
#strong[Palavras-chave]: Uso Racional de Medicamentos, Antimicrobianos, Educação em Saúde
]

= Interesses
#resume-pad[
#strong[Saúde Pública]: Prevenção de doenças, Educação em saúde

#strong[Leitura Científica]: Farmacologia, Ensaios clínicos

#strong[Corrida]: Maratonas, Bem\-estar
]

= Voluntariado
#resume-pad[
#resume-subheading[Farmacêutica Voluntária][#link("https://www.farmaciasolidariasp.org.br")[https\:\/\/www\.farmaciasolidariasp\.org\.br]][Farmácia Solidária São Paulo][jan. de 2018–dez. de 2022]
- Prestei orientação farmacêutica a pacientes de baixa renda em regime ambulatorial\.
- Apoiei a organização de estoque e a dispensação de medicamentos doados\.
- Participei de ações educativas sobre adesão ao tratamento e descarte correto de medicamentos\.
]