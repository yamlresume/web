#set document(
  title: "João Carlos Silva - Engenheiro Eletricista | Sistemas de Potência e Automação",
  author: "João Carlos Silva",
  keywords: "Sistemas de Potência, Automação e Controle, Ferramentas de Engenharia, Gestão e Normas",
  description: "Résumé of João Carlos Silva",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[João Carlos Silva]] #v(-0.2em)

#text(size: 1.44em)[Engenheiro Eletricista | Sistemas de Potência e Automação]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:joao.silva@voltgrid.com.br")[joao\.silva\@voltgrid\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.joaocarlossilva.eng.br")[https\:\/\/www\.joaocarlossilva\.eng\.br]

Rua Professor Luciano Gualberto, 380, São Paulo, São Paulo, Brasil, 05508\-900

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/joaocarlossilva-ee")[joaocarlossilva\-ee] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/joaosilva-ee")[joaosilva\-ee]
]

= Informações Básicas

#resume-pad[
Engenheiro eletricista com mais de 8 anos de experiência em projetos de sistemas de potência, automação industrial e eficiência energética\. Atuação em concessionárias e indústria, com foco em confiabilidade operacional, normas regulatórias e integração de tecnologias digitais\.

- Especialista em estudos elétricos, proteção e coordenação de subestações de média e alta tensão
- Experiência com SCADA, IEC 61850, CLPs e redes industriais
- Gestão de equipes multidisciplinares e projetos CAPEX com foco em prazo, custo e segurança
- Inglês avançado para negociação técnica e documentação internacional
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.poli.usp.br")[https\:\/\/www\.poli\.usp\.br]][Bacharelado, Engenharia Elétrica, Nota: 8,7\/10][mar. de 2012–dez. de 2016]
- Formação com ênfase em sistemas de potência e automação industrial
- Desenvolvimento de projeto de conclusão sobre estabilidade de tensão em redes de distribuição
- Participação em laboratórios de proteção, medição e ensaios elétricos
#strong[Cursos]: Circuitos Elétricos, Sistemas de Potência, Eletrônica de Potência, Máquinas Elétricas, Controle e Automação, Proteção de Sistemas Elétricos, Instalações Industriais, Qualidade de Energia
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Engenheiro Eletricista Sênior][#link("https://www.voltgrid.com.br")[https\:\/\/www\.voltgrid\.com\.br]][VoltGrid Engenharia][jan. de 2021–Atual]
- Liderança técnica em projetos de modernização de subestações de 69 kV e 138 kV, com entregas dentro do orçamento e cronograma
- Elaboração e revisão de estudos de curto\-circuito, coordenação de proteção e seletividade
- Especificação de equipamentos primários, transformadores, painéis de proteção e sistemas de medição
- Interface com concessionárias, órgãos reguladores e fornecedores nacionais e internacionais
- Implantação de soluções digitais para monitoramento remoto e automação conforme IEC 61850
#strong[Palavras-chave]: Subestações, Proteção elétrica, IEC 61850, Gestão de projetos

#resume-subheading[Engenheiro de Automação][#link("https://www.eletroserv.com.br")[https\:\/\/www\.eletroserv\.com\.br]][EletroServ Soluções Industriais][fev. de 2017–dez. de 2020]
- Desenvolvimento de projetos de automação para linhas de produção nas áreas de alimentos e química
- Programação de CLPs Siemens e Allen\-Bradley, além de interfaces supervisórias em SCADA
- Integração de redes Profibus, Profinet e Modbus TCP em ambientes industriais críticos
- Análise de falhas, diagnóstico de campo e treinamento de equipes de manutenção
- Redução de paradas não planejadas em 18% por meio de monitoramento e planos de manutenção preditiva
#strong[Palavras-chave]: Automação industrial, CLP, SCADA, Redes industriais

#resume-subheading[Engenheiro Eletricista Júnior][#link("https://www.cpe-energia.com.br")[https\:\/\/www\.cpe\-energia\.com\.br]][Companhia Paulista de Energia][jan. de 2016–jan. de 2017]
- Apoio a estudos de planejamento da distribuição e análise de carregamento de alimentadores
- Levantamento de campo e atualização de cadastro técnico de redes de média tensão
- Participação em comissões de segurança e elaboração de relatórios técnicos regulatórios
#strong[Palavras-chave]: Distribuição, Planejamento elétrico, Segurança
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Fluente])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: TOEIC 910, Inglês técnico])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Espanhol técnico])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Sistemas de Potência]: Especialista], [#strong[Palavras-chave]: Estudos elétricos, Proteção e seletividade, Subestações, Qualidade de energia, Transformadores])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Automação e Controle]: Avançado], [#strong[Palavras-chave]: CLP Siemens, CLP Allen\-Bradley, SCADA, IEC 61850, Redes Profinet])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Ferramentas de Engenharia]: Avançado], [#strong[Palavras-chave]: ETAP, MATLAB\/Simulink, AutoCAD Electrical, Python])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Gestão e Normas]: Avançado], [#strong[Palavras-chave]: Gestão de projetos, ABNT NBR 5410, NR\-10, CAPEX, Segurança do trabalho])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio de Inovação em Eficiência Energética][][EletroServ Soluções Industriais][nov. de 2019]
Reconhecimento por projeto de monitoramento energético que reduziu o consumo de uma planta industrial em 12%\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificação em Sistemas Fotovoltaicos][#link("https://www.ies.usp.br/certificacoes/fotovoltaico")[https\:\/\/www\.ies\.usp\.br\/certificacoes\/fotovoltaico]][Instituto de Energia Solar][jun. de 2021]

#resume-subheading[Project Management Professional (PMP)][#link("https://www.pmi.org/certifications/project-management-pmp")[https\:\/\/www\.pmi\.org\/certifications\/project\-management\-pmp]][PMI][set. de 2022]
]

= Publicações
#resume-pad[
#resume-subheading[Monitoramento Preditivo em Subestações com Sensores IoT][#link("https://www.rbee.org.br/artigos/monitoramento-preditivo-subestacoes")[https\:\/\/www\.rbee\.org\.br\/artigos\/monitoramento\-preditivo\-subestacoes]][Revista Brasileira de Engenharia Elétrica][out. de 2020]
- Artigo técnico sobre integração de sensores e análise de dados para manutenção preditiva
- Estudo de caso em subestação de 138 kV com redução de falhas e custos operacionais
]

= Projetos
#resume-pad[
#resume-subheading[Modernização da Subestação Norte][#link("https://www.voltgrid.com.br/projetos/subestacao-norte")[https\:\/\/www\.voltgrid\.com\.br\/projetos\/subestacao\-norte]][Projeto de modernização de subestação de 138 kV][mar. de 2021–dez. de 2022]
- Substituição de painéis de proteção e controle por arquitetura digital IEC 61850
- Implantação de sistema de supervisão e aquisição de dados remoto
- Redução de 25% no tempo de restabelecimento após ocorrências
- Coordenação de equipe de 12 profissionais e interface com concessionária
#strong[Palavras-chave]: Subestação, IEC 61850, Proteção, Gestão de obras

#resume-subheading[Sistema de Monitoramento de Energia Industrial][#link("https://www.eletroserv.com.br/cases/monitoramento-energia")[https\:\/\/www\.eletroserv\.com\.br\/cases\/monitoramento\-energia]][Plataforma de medição e análise de consumo energético][mai. de 2018–nov. de 2019]
- Desenvolvimento de solução de medição com medidores inteligentes e gateway industrial
- Dashboards para acompanhamento de indicadores de consumo e demanda
- Identificação de oportunidades de economia e melhoria de fator de potência
#strong[Palavras-chave]: Eficiência energética, Medição, IoT, Dashboards
]

= Interesses
#resume-pad[
#strong[Energias Renováveis]: Solar fotovoltaica, Armazenamento de energia, Mobilidade elétrica

#strong[Esportes]: Corrida, Ciclismo, Natação
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentor Técnico][#link("https://www.ieee.org.br/secao-sul")[https\:\/\/www\.ieee\.org\.br\/secao\-sul]][IEEE Seção Sul Brasil][mar. de 2018–dez. de 2023]
- Mentoria de estudantes de engenharia em projetos de sistemas de potência e automação
- Organização de workshops sobre normas técnicas, segurança e carreira
- Apoio à competição estudantil de eficiência energética
]