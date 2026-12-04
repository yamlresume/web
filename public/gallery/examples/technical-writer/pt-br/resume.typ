#set document(
  title: "Mariana Costa Almeida - Redatora Técnica Sênior | Especialista em Documentação de Software",
  author: "Mariana Costa Almeida",
  keywords: "Documentação Técnica, Ferramentas de Authoring, UX Writing, Idiomas",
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

#text(size: 1.44em)[Redatora Técnica Sênior | Especialista em Documentação de Software]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:mariana.almeida@exemplo.com.br")[mariana\.almeida\@exemplo\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.marianaalmeida.com.br")[https\:\/\/www\.marianaalmeida\.com\.br]

Rua das Acácias, 456, São Paulo, SP, Brasil, 04567\-890

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marianacalmeida")[marianacalmeida] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/marianalmeida")[marianalmeida]
]

= Informações Básicas

#resume-pad[
Redatora técnica com mais de 8 anos de experiência na criação de documentação clara e concisa para produtos de software\. Especializada em documentação de APIs, guias de usuário e manuais técnicos\.

- Experiência comprovada na liderança de equipes de documentação e na implementação de processos de documentação ágil\.
- Domínio de ferramentas como MadCap Flare, Adobe FrameMaker, Markdown e Git\.
- Forte habilidade de colaboração com desenvolvedores, product managers e designers para garantir precisão técnica\.
- Comprometida com a melhoria contínua da experiência do usuário por meio de documentação centrada no usuário\.
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.usp.br")[https\:\/\/www\.usp\.br]][Bacharelado, Letras \- Português e Inglês, Nota: 8\.5][mar. de 2012–dez. de 2016]
- Formação sólida em linguística e redação, com foco na produção de textos técnicos e científicos\.
- Participação em projetos de extensão voltados para a comunicação clara em ambientes corporativos\.
#strong[Cursos]: Linguística Aplicada, Redação Técnica, Tradução de Textos Técnicos, Semiótica, Comunicação Empresarial
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Redatora Técnica Sênior][#link("https://www.techdocsolutions.com.br")[https\:\/\/www\.techdocsolutions\.com\.br]][TechDoc Solutions][jan. de 2020–Atual]
- Liderança da equipe de documentação, responsável pela padronização e qualidade de todos os materiais técnicos\.
- Criação e manutenção de documentação de API para produtos SaaS, incluindo guias de referência, tutoriais e exemplos de código\.
- Implementação de fluxo de trabalho de documentação ágil com integração contínua e revisões colaborativas\.
- Colaboração com engenheiros de software e product managers para garantir precisão e atualização da documentação\.
- Redução de 30% no tempo de integração de novos desenvolvedores por meio de documentação clara e bem estruturada\.
#strong[Palavras-chave]: Documentação de API, MadCap Flare, Markdown, Git, Ágil

#resume-subheading[Redatora Técnica][#link("https://www.softbrasil.com.br")[https\:\/\/www\.softbrasil\.com\.br]][SoftBrasil Sistemas][fev. de 2017–dez. de 2019]
- Produção de manuais de usuário e guias de instalação para sistemas ERP\.
- Tradução e adaptação de documentação técnica do inglês para o português\.
- Criação de vídeos tutoriais e FAQs para suporte ao cliente\.
- Participação em testes de usabilidade para melhorar a clareza dos textos\.
#strong[Palavras-chave]: Manuais de Usuário, ERP, Tradução Técnica, UX Writing
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Língua materna])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: TOEFL 105, Certificado Cambridge Advanced])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Conversação básica])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Documentação Técnica]: Especialista], [#strong[Palavras-chave]: Guias de API, Manuais de Usuário, Documentação de Processos, Tutoriais])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Ferramentas de Authoring]: Avançado], [#strong[Palavras-chave]: MadCap Flare, Adobe FrameMaker, Markdown, Git, Confluence])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[UX Writing]: Intermediário], [#strong[Palavras-chave]: Microcopy, Testes de Usabilidade, Design Centrado no Usuário])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Idiomas]: Avançado], [#strong[Palavras-chave]: Português, Inglês, Espanhol])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio de Excelência em Documentação Técnica][][Sociedade Brasileira de Documentação][nov. de 2022]
Reconhecimento pela criação de um sistema de documentação inovador que melhorou significativamente a experiência do usuário\.
]

= Certificados
#resume-pad[
#resume-subheading[Certificação em Documentação de API][#link("https://www.apidocinstitute.org/certificacao")[https\:\/\/www\.apidocinstitute\.org\/certificacao]][API Doc Institute][jun. de 2021]

#resume-subheading[Google Technical Writing][#link("https://developers.google.com/tech-writing")[https\:\/\/developers\.google\.com\/tech\-writing]][Google][mar. de 2020]
]

= Publicações
#resume-pad[
#resume-subheading[Documentação Ágil\: Integrando Escrita Técnica ao Desenvolvimento de Software][#link("https://www.rbdtec.com.br/artigos/documentacao-agil")[https\:\/\/www\.rbdtec\.com\.br\/artigos\/documentacao\-agil]][Revista Brasileira de Documentação Técnica][set. de 2021]
Artigo que explora práticas de documentação ágil e como integrar redatores técnicos às equipes de desenvolvimento\.
]

= Projetos
#resume-pad[
#resume-subheading[Manual do Desenvolvedor da Plataforma Nuvem][#link("https://github.com/techdocsolutions/manual-nuvem")[https\:\/\/github\.com\/techdocsolutions\/manual\-nuvem]][Documentação completa para a plataforma de nuvem da empresa\.][jan. de 2021–dez. de 2021]
- Criação de guia de início rápido, referência de API e tutoriais passo a passo\.
- Colaboração com a equipe de engenharia para garantir precisão técnica\.
- Adoção de Markdown e Git para versionamento e revisão colaborativa\.
#strong[Palavras-chave]: Documentação de API, Nuvem, Markdown, Git
]

= Interesses
#resume-pad[
#strong[Tecnologia]: Desenvolvimento de Software, Inteligência Artificial, Open Source

#strong[Leitura]: Ficção Científica, Não Ficção

#strong[Viagens]: Culturas, Fotografia
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentora][#link("https://www.writethedocs.org/conf/brasil/")[https\:\/\/www\.writethedocs\.org\/conf\/brasil\/]][Write the Docs Brasil][jan. de 2021–Atual]
- Mentoria de novos redatores técnicos, auxiliando no desenvolvimento de habilidades de escrita e ferramentas\.
- Organização de encontros e workshops sobre documentação técnica\.
- Contribuição para a comunidade de documentação no Brasil\.
]