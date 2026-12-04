#set document(
  title: "Mariana Alves Ferreira - Contadora Sênior em Fiscal e Financeiro",
  author: "Mariana Alves Ferreira",
  keywords: "Contabilidade Societária, Fiscal e Tributário, Controladoria e Finanças, Sistemas e Ferramentas, Auditoria e Controles Internos",
  description: "Résumé of Mariana Alves Ferreira",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Mariana Alves Ferreira]] #v(-0.2em)

#text(size: 1.44em)[Contadora Sênior em Fiscal e Financeiro]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:mariana.ferreira@meridianovarejo.com.br")[mariana\.ferreira\@meridianovarejo\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.marianaferreira.com.br")[https\:\/\/www\.marianaferreira\.com\.br]

Rua das Palmeiras, 245, São Paulo, São Paulo, Brasil, 04567\-000

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marianaalvesferreira")[marianaalvesferreira]
]

= Informações Básicas

#resume-pad[
- Contadora com mais de 8 anos de experiência em rotinas contábeis, fiscais e financeiras
- Especializada em apuração de tributos indiretos, fechamento contábil e atendimento a auditorias
- Vivência em ERP SAP, SPED Fiscal, ECF, ECD e controles internos
- Perfil analítico, organizado e orientado à melhoria contínua de processos
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.usp.br")[https\:\/\/www\.usp\.br]][Bacharelado, Ciências Contábeis, Nota: 8\.7][mar. de 2012–dez. de 2016]
- Formação sólida em normas contábeis brasileiras e internacionais
- Desenvolvimento de projetos de análise financeira e auditoria
- Participação em empresa júnior e competições de casos contábeis
#strong[Cursos]: Contabilidade Societária, Contabilidade de Custos, Auditoria Contábil, Análise das Demonstrações Financeiras, Direito Tributário, Controladoria, Orçamento Empresarial, Sistemas de Informação Contábil
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Contadora Sênior][#link("https://www.grupomeridianovarejo.com.br")[https\:\/\/www\.grupomeridianovarejo\.com\.br]][Grupo Meridiano Varejo][jan. de 2021–Atual]
- Responsável pelo fechamento contábil mensal de 12 filiais, garantindo aderência ao CPC e às normas fiscais
- Coordenação de equipe de quatro analistas e revisão de conciliações patrimoniais e de resultado
- Apuração e conferência de ICMS, PIS\/COFINS, ISS e contribuições retidas, com entrega de obrigações acessórias dentro do prazo
- Interface técnica com auditoria externa, fiscos e consultorias tributárias
- Implantação de controles internos que reduziram divergências em 35% no primeiro ano
#strong[Palavras-chave]: Fechamento contábil, Tributos indiretos, Auditoria externa, SPED Fiscal, Liderança de equipe

#resume-subheading[Analista Contábil][#link("https://www.auditoresassociados.com.br")[https\:\/\/www\.auditoresassociados\.com\.br]][Auditores & Associados][fev. de 2017–dez. de 2020]
- Execução de rotinas contábeis para clientes dos setores de comércio, serviços e indústria
- Elaboração de balancetes, demonstrações financeiras e conciliações bancárias e fiscais
- Apuração de impostos e apoio na entrega de ECF, ECD e DIRF
- Atendimento a solicitações de auditoria e levantamento de documentação fiscal
- Treinamento de assistentes em processos de classificação e escrituração
#strong[Palavras-chave]: Escrituração contábil, Conciliação, Obrigações acessórias, Demonstrações financeiras, Atendimento ao cliente

#resume-subheading[Assistente Contábil][#link("https://www.contabilhorizonte.com.br")[https\:\/\/www\.contabilhorizonte\.com\.br]][Escritório Contábil Horizonte][jan. de 2014–jan. de 2017]
- Lançamentos contábeis, arquivo de documentos e organização de pastas fiscais
- Apoio na apuração de impostos e na preparação de guias de recolhimento
- Conferência de notas fiscais e controle de contas a pagar e a receber
- Atendimento telefônico e presencial a clientes de pequeno porte
#strong[Palavras-chave]: Lançamentos contábeis, Notas fiscais, Contas a pagar, Atendimento ao cliente
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Comunicação profissional])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: TOEFL iBT 105, Leitura técnica])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Conversação básica])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Contabilidade Societária]: Especialista], [#strong[Palavras-chave]: CPC, IFRS, Fechamento contábil, Demonstrações financeiras])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Fiscal e Tributário]: Avançado], [#strong[Palavras-chave]: ICMS, PIS\/COFINS, ISS, SPED Fiscal, ECF, ECD])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Controladoria e Finanças]: Avançado], [#strong[Palavras-chave]: Orçamento, Fluxo de caixa, Análise de custos, Indicadores])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistemas e Ferramentas]: Avançado], [#strong[Palavras-chave]: SAP S\/4HANA, Excel avançado, Power BI, Domínio Contábil])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Auditoria e Controles Internos]: Intermediário], [#strong[Palavras-chave]: Auditoria externa, Conciliações, Controles internos, Compliance fiscal])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio Destaque Fiscal][][Grupo Meridiano Varejo][nov. de 2023]
Reconhecimento pela redução de riscos fiscais e pela implementação de controles que melhoraram a precisão das apurações tributárias\.
]

= Certificados
#resume-pad[
#resume-subheading[Registro Profissional CRC][#link("https://www.crcsp.org.br")[https\:\/\/www\.crcsp\.org\.br]][Conselho Regional de Contabilidade de São Paulo][mar. de 2017]

#resume-subheading[Certificação em IFRS][#link("https://www.accaglobal.com")[https\:\/\/www\.accaglobal\.com]][ACCA][jun. de 2022]

#resume-subheading[Especialização em Controladoria e Finanças][#link("https://www.fipecafi.org")[https\:\/\/www\.fipecafi\.org]][Fundação Instituto de Pesquisas Contábeis, Atuariais e Financeiras][dez. de 2021]
]

= Publicações
#resume-pad[
#resume-subheading[Reforma Tributária e os Impactos na Apuração de Créditos][#link("https://www.revistabrasileiradecontabilidade.com.br")[https\:\/\/www\.revistabrasileiradecontabilidade\.com\.br]][Revista Brasileira de Contabilidade][ago. de 2023]
- Artigo técnico sobre os efeitos da reforma tributária nas rotinas fiscais
- Análise de cenários para apuração de créditos e planejamento tributário
]

= Projetos
#resume-pad[
#resume-subheading[Implantação do Módulo Fiscal SAP][#link("https://www.grupomeridianovarejo.com.br/projetos/fiscal-sap")[https\:\/\/www\.grupomeridianovarejo\.com\.br\/projetos\/fiscal\-sap]][Modernização do módulo fiscal e integração com o ERP corporativo\.][fev. de 2022–nov. de 2022]
- Liderança funcional da implantação do módulo fiscal em 12 filiais
- Mapeamento de processos e definição de regras de apuração de tributos
- Homologação de relatórios e treinamento de usuários\-chave
- Redução de 30% no tempo de fechamento fiscal
#strong[Palavras-chave]: SAP, Fiscal, Implantação, Processos
]

= Interesses
#resume-pad[
#strong[Educação Financeira]: Voluntariado, Palestras

#strong[Bem\-estar]: Corrida, Yoga, Leitura
]

= Voluntariado
#resume-pad[
#resume-subheading[Voluntária em Educação Financeira][#link("https://www.contadoresdobem.org.br")[https\:\/\/www\.contadoresdobem\.org\.br]][Instituto Contadores do Bem][mar. de 2019–Atual]
- Ministração de oficinas de orçamento pessoal para jovens e famílias
- Apoio na organização de campanhas de arrecadação e prestação de contas
- Orientação sobre documentação fiscal e direitos do consumidor
]