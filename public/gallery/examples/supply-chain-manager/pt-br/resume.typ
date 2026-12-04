#set document(
  title: "Mariana Costa Almeida - Gerente de Cadeia de Suprimentos Sênior",
  author: "Mariana Costa Almeida",
  keywords: "Cadeia de Suprimentos, Operações e Logística, Compras e Fornecedores, Tecnologia e Análise",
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

#text(size: 1.44em)[Gerente de Cadeia de Suprimentos Sênior]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:mariana.almeida@exemplo.com.br")[mariana\.almeida\@exemplo\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://marianaalmeida.com.br")[https\:\/\/marianaalmeida\.com\.br]

Av\. Paulista, 1578, Bela Vista, São Paulo, São Paulo, Brasil, 01310\-200

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marianaalmeida")[marianaalmeida] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@marianaalmeida")[marianaalmeida]
]

= Informações Básicas

#resume-pad[
Gerente de cadeia de suprimentos com mais de 12 anos de experiência em planejamento, compras, logística e melhoria contínua\. Atuação em empresas de distribuição, transporte e varejo, liderando equipes multidisciplinares e projetos de transformação operacional\.

- Redução de custos logísticos em 18% por meio de redesenho de malha e negociação com transportadoras\.
- Implantação de S&OP e torre de controle, elevando o OTIF de 88% para 96%\.
- Gestão de orçamento anual de R\$ 120 milhões e desenvolvimento de fornecedores estratégicos\.
- Forte domínio de ERP SAP, Power BI, Lean Six Sigma e análise de indicadores\.
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.usp.br")[https\:\/\/www\.usp\.br]][Bacharelado, Engenharia de Produção, Nota: 8\.7\/10][2006\-03\-01–2010\-12\-01]
- Formação sólida em otimização de processos, análise quantitativa e gestão de operações\.
- Desenvolvimento de projetos aplicados em logística, previsão de demanda e melhoria de produtividade\.
- Participação em equipes multidisciplinares com foco em resultados e resolução de problemas complexos\.
#strong[Cursos]: Gestão de Operações, Logística Empresarial, Pesquisa Operacional, Engenharia Econômica, Gestão da Qualidade, Planejamento e Controle da Produção, Simulação de Sistemas, Gestão de Projetos

#resume-subheading[Fundação Getulio Vargas][#link("https://www.fgv.br")[https\:\/\/www\.fgv\.br]][Mestrado, Administração de Empresas, Nota: 9\.1\/10][2014\-02\-01–2016\-12\-01]
- Especialização em gestão de operações e cadeia de suprimentos com abordagem estratégica\.
- Trabalho de conclusão sobre integração de S&OP e indicadores de desempenho logístico\.
- Aperfeiçoamento em negociação, liderança e gestão financeira aplicada à logística\.
#strong[Cursos]: Gestão de Operações, Logística Empresarial, Compras e Suprimentos, Análise de Decisão, Gestão de Projetos, Finanças Corporativas
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Gerente de Cadeia de Suprimentos Sênior][#link("https://www.nexolog.com.br")[https\:\/\/www\.nexolog\.com\.br]][Nexo Logística Integrada][2021\-01\-01–Atual]
- Liderança da área de cadeia de suprimentos, com equipes de planejamento, compras, armazenagem e transporte\.
- Implantação de processo de S&OP corporativo, integrando vendas, operações e finanças para decisões mais assertivas\.
- Redesenho da malha logística nacional, reduzindo custo total em 18% e melhorando o nível de serviço\.
- Gestão de orçamento anual de R\$ 120 milhões, com acompanhamento mensal de KPIs e planos de ação corretivos\.
- Desenvolvimento de fornecedores estratégicos e implantação de contratos de longo prazo com ganhos de produtividade\.
#strong[Palavras-chave]: S&OP, Redução de Custos, Gestão de Estoques, Logística Nacional, KPIs Logísticos

#resume-subheading[Coordenador de Logística e Suprimentos][#link("https://www.grupoandrade.com.br")[https\:\/\/www\.grupoandrade\.com\.br]][Grupo Andrade Distribuição][2016\-01\-01–2020\-12\-01]
- Coordenação de equipes de planejamento de demanda, compras e operações logísticas em cinco centros de distribuição\.
- Reestruturação do processo de previsão de vendas, reduzindo rupturas em 22% e excesso de estoque em 15%\.
- Negociação com transportadoras e operadores logísticos, gerando economia anual de R\$ 8,5 milhões\.
- Implantação de rotinas de acuracidade de estoque e inventário cíclico, elevando o índice de acuracidade para 99,2%\.
- Participação em projeto de integração de ERP e automação de relatórios gerenciais\.
#strong[Palavras-chave]: Previsão de Vendas, Gestão de Estoques, Negociação, Transporte, Acuracidade

#resume-subheading[Analista de Logística Sênior][#link("https://www.transportessulbrasil.com.br")[https\:\/\/www\.transportessulbrasil\.com\.br]][Transportes Sul Brasil][2010\-04\-01–2015\-12\-01]
- Planejamento e monitoramento de rotas de distribuição regional, com foco em prazo, custo e segurança\.
- Análise de indicadores operacionais e proposição de melhorias para redução de avarias e atrasos\.
- Apoio à implantação de sistema de rastreamento e torre de controle para cargas em trânsito\.
- Interface com clientes, transportadoras e centros de distribuição para resolução de ocorrências\.
#strong[Palavras-chave]: Roteirização, Indicadores, Distribuição, Atendimento ao Cliente, Rastreamento
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Nativo])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: TOEIC 950, Negociação internacional])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Reuniões de negócios])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Cadeia de Suprimentos]: Especialista], [#strong[Palavras-chave]: Planejamento de Demanda, S&OP, Gestão de Estoques, Previsão de Vendas, Cadeia de Suprimentos])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Operações e Logística]: Avançado], [#strong[Palavras-chave]: Logística Internacional, Transporte e Armazenagem, Roteirização, Redução de Custos, KPIs Logísticos])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Compras e Fornecedores]: Avançado], [#strong[Palavras-chave]: Compras Estratégicas, Negociação com Fornecedores, Gestão de Riscos, Contratos, Homologação])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Tecnologia e Análise]: Avançado], [#strong[Palavras-chave]: ERP SAP, Power BI, Excel Avançado, Lean Six Sigma, Análise de Dados])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio de Excelência em Logística][][Associação Brasileira de Logística][2023\-11\-01]
Reconhecimento pela implantação de torre de controle e S&OP integrado, com melhoria significativa de nível de serviço e redução de custos\.

#resume-subheading[Reconhecimento por Redução de Custos][][Grupo Andrade Distribuição][2019\-12\-01]
Premiação interna pelos resultados obtidos na renegociação de contratos logísticos e otimização da rede de distribuição\.
]

= Certificados
#resume-pad[
#resume-subheading[Certified Supply Chain Professional (CSCP)][#link("https://www.ascm.org/credentials/cscp/")[https\:\/\/www\.ascm\.org\/credentials\/cscp\/]][ASCM][2022\-06\-01]

#resume-subheading[Lean Six Sigma Green Belt][#link("https://www.leanseisigmabrasil.com.br")[https\:\/\/www\.leanseisigmabrasil\.com\.br]][Instituto Lean Brasil][2019\-08\-01]

#resume-subheading[SAP S\/4HANA Supply Chain][#link("https://www.sap.com/products/erp/s4hana.html")[https\:\/\/www\.sap\.com\/products\/erp\/s4hana\.html]][SAP][2021\-03\-01]
]

= Publicações
#resume-pad[
#resume-subheading[Torre de Controle \- visibilidade ponta a ponta na cadeia de suprimentos][#link("https://www.revistatecnologistica.com.br/artigos/torre-controle")[https\:\/\/www\.revistatecnologistica\.com\.br\/artigos\/torre\-controle]][Revista Tecnologística][2023\-09\-01]
Artigo sobre a implantação de torres de controle logísticas, com práticas para integrar dados, elevar a visibilidade e melhorar a tomada de decisão na cadeia de suprimentos\.
]

= Projetos
#resume-pad[
#resume-subheading[Implantação de Torre de Controle Logística][#link("https://www.nexolog.com.br/projetos/torre-controle")[https\:\/\/www\.nexolog\.com\.br\/projetos\/torre\-controle]][Projeto de visibilidade end\-to\-end para operações multimodais\.][2022\-03\-01–2023\-06\-01]
- Estruturação de torre de controle com integração de dados de transporte, armazenagem e estoque\.
- Definição de KPIs em tempo real e rotinas de exceção para cargas críticas\.
- Ganhos de 12% em produtividade operacional e melhoria do OTIF de 88% para 96%\.
#strong[Palavras-chave]: Torre de Controle, Visibilidade, Multimodal, KPIs

#resume-subheading[Redesenho da Malha de Distribuição][#link("https://www.grupoandrade.com.br/projetos/malha")[https\:\/\/www\.grupoandrade\.com\.br\/projetos\/malha]][Otimização da rede de centros de distribuição e rotas\.][2018\-02\-01–2019\-11\-01]
- Análise de demanda regional e simulação de cenários para redistribuição de estoques\.
- Redução de 15% no custo de transferência entre centros de distribuição\.
- Melhoria no prazo de entrega em regiões com maior criticidade operacional\.
#strong[Palavras-chave]: Malha Logística, Otimização, Centro de Distribuição, Custos
]

= Interesses
#resume-pad[
#strong[Logística Humanitária]: Voluntariado, Gestão de Doações, Resposta a Desastres

#strong[Esportes]: Corrida de Rua, Ciclismo, Trilhas

#strong[Leitura]: Gestão, Biografias, Economia
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentor em Gestão de Suprimentos][#link("https://www.logisticasolidaria.org.br")[https\:\/\/www\.logisticasolidaria\.org\.br]][Instituto Logística Solidária][2021\-04\-01–Atual]
- Mentoria para pequenas organizações sociais em planejamento de compras, estoques e distribuição de doações\.
- Apoio na estruturação de rotinas de controle e indicadores para operações humanitárias\.
- Participação em campanhas de arrecadação e logística de resposta a emergências\.
]