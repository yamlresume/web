#set document(
  title: "Mariana Costa Ribeiro - Designer Gráfico Sênior | Branding e Identidade Visual",
  author: "Mariana Costa Ribeiro",
  keywords: "Branding e Identidade Visual, Design Editorial, Ferramentas de Design, Motion e Prototipagem, Ilustração Digital",
  description: "Résumé of Mariana Costa Ribeiro",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[Mariana Costa Ribeiro]] #v(-0.2em)

#text(size: 1.44em)[Designer Gráfico Sênior | Branding e Identidade Visual]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+55 11 98765-4321")[\+55 11 98765\-4321] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:mariana.ribeiro@exemplo.com.br")[mariana\.ribeiro\@exemplo\.com\.br] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.marianaribeiro.design")[https\:\/\/www\.marianaribeiro\.design]

Rua das Palmeiras, 245, Vila Madalena, São Paulo, São Paulo, Brasil, 05445\-000

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/marianaribeiro")[marianaribeiro] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/marianaribeiro")[marianaribeiro] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M224.3 141a115 115 0 1 0 -.6 230 115 115 0 1 0 .6-230zm-.6 40.4a74.6 74.6 0 1 1 .6 149.2 74.6 74.6 0 1 1 -.6-149.2zm93.4-45.1a26.8 26.8 0 1 1 53.6 0 26.8 26.8 0 1 1 -53.6 0zm129.7 27.2c-1.7-35.9-9.9-67.7-36.2-93.9-26.2-26.2-58-34.4-93.9-36.2-37-2.1-147.9-2.1-184.9 0-35.8 1.7-67.6 9.9-93.9 36.1s-34.4 58-36.2 93.9c-2.1 37-2.1 147.9 0 184.9 1.7 35.9 9.9 67.7 36.2 93.9s58 34.4 93.9 36.2c37 2.1 147.9 2.1 184.9 0 35.9-1.7 67.7-9.9 93.9-36.2 26.2-26.2 34.4-58 36.2-93.9 2.1-37 2.1-147.8 0-184.8zM399 388c-7.8 19.6-22.9 34.7-42.6 42.6-29.5 11.7-99.5 9-132.1 9s-102.7 2.6-132.1-9c-19.6-7.8-34.7-22.9-42.6-42.6-11.7-29.5-9-99.5-9-132.1s-2.6-102.7 9-132.1c7.8-19.6 22.9-34.7 42.6-42.6 29.5-11.7 99.5-9 132.1-9s102.7-2.6 132.1 9c19.6 7.8 34.7 22.9 42.6 42.6 11.7 29.5 9 99.5 9 132.1s2.7 102.7-9 132.1z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.instagram.com/marianaribeiro.design")[marianaribeiro\.design]
]

= Informações Básicas

#resume-pad[
- Designer gráfico com mais de 8 anos de experiência em branding, identidade visual e design editorial
- Especialista em traduzir estratégias de marca em sistemas visuais coesos e memoráveis
- Domínio avançado do Adobe Creative Suite, Figma e ferramentas de prototipagem
- Colaboração próxima com equipes de marketing, produto e desenvolvimento para entregas consistentes
- Olhar apurado para tipografia, composição, cor e acessibilidade visual
]

= Formação
#resume-pad[
#resume-subheading[Universidade de São Paulo][#link("https://www.usp.br")[https\:\/\/www\.usp\.br]][Bacharelado, Design Gráfico, Nota: 8\.9][mar. de 2014–dez. de 2018]
- Formação sólida em processos criativos, pesquisa visual e produção gráfica
- Desenvolvimento de projetos acadêmicos com foco em identidade de marca e comunicação impressa
- Participação em workshops de tipografia e experimentação com técnicas analógicas e digitais
#strong[Cursos]: Fundamentos do Design, Tipografia, Teoria da Cor, Design Editorial, Identidade Visual, Ilustração Digital, Design de Embalagem, História do Design
]

= Experiência Profissional
#resume-pad[
#resume-subheading[Designer Gráfico Sênior][#link("https://www.estudioaurora.com.br")[https\:\/\/www\.estudioaurora\.com\.br]][Estúdio Aurora][jan. de 2022–Atual]
- Liderança de projetos de identidade visual para clientes de moda, gastronomia e cultura
- Desenvolvimento de manuais de marca, sistemas tipográficos e diretrizes de aplicação
- Direção de arte para campanhas digitais e impressas, garantindo consistência entre canais
- Mentoria de designers juniores e revisão de entregas criativas
- Colaboração com equipes de produto e marketing em lançamentos e reposicionamentos de marca
#strong[Palavras-chave]: Branding, Identidade Visual, Direção de Arte, Design Editorial, Mentoria

#resume-subheading[Designer Gráfico Pleno][#link("https://www.pixelcriativo.com.br")[https\:\/\/www\.pixelcriativo\.com\.br]][Agência Pixel Criativo][fev. de 2019–dez. de 2021]
- Criação de peças gráficas para campanhas de mídia digital e offline
- Desenvolvimento de layouts para sites, landing pages e materiais promocionais
- Adaptação de identidades visuais para diferentes formatos e públicos
- Atuação em equipe multidisciplinar com prazos curtos e múltiplos clientes
#strong[Palavras-chave]: Design Digital, Campanhas, Layout, Adobe Creative Suite

#resume-subheading[Designer Gráfico Freelancer][#link("https://www.marianaribeiro.design")[https\:\/\/www\.marianaribeiro\.design]][Freelance][jan. de 2017–jan. de 2019]
- Atendimento a pequenos negócios e artistas independentes em projetos de identidade visual
- Criação de logotipos, cartões de visita, embalagens e materiais para redes sociais
- Gestão de cronogramas, orçamentos e relacionamento com fornecedores gráficos
#strong[Palavras-chave]: Freelance, Pequenos Negócios, Embalagem, Redes Sociais
]

= Idiomas
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Português]: Nativo ou Bilíngue], [#strong[Palavras-chave]: Nativo, Fluente])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Inglês]: Proficiência Profissional Fluente], [#strong[Palavras-chave]: IELTS 7\.5, Reuniões Internacionais])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Espanhol]: Proficiência Profissional Limitada], [#strong[Palavras-chave]: Conversação, Leitura Técnica])
]

= Competências
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Branding e Identidade Visual]: Especialista], [#strong[Palavras-chave]: Estratégia de Marca, Sistema Visual, Manual de Marca, Logotipo, Tipografia])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Design Editorial]: Avançado], [#strong[Palavras-chave]: InDesign, Revistas, Livros, Diagramação])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Ferramentas de Design]: Especialista], [#strong[Palavras-chave]: Adobe Illustrator, Adobe Photoshop, Adobe InDesign, Figma, CorelDRAW])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Motion e Prototipagem]: Intermediário], [#strong[Palavras-chave]: After Effects, Prototipagem, Animações, Figma])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[Ilustração Digital]: Avançado], [#strong[Palavras-chave]: Procreate, Vetor, Pintura Digital, Storyboard])
]

= Prêmios
#resume-pad[
#resume-subheading[Prêmio Design Brasil — Identidade Visual][][Associação Brasileira de Design][out. de 2023]
- Reconhecimento pelo projeto de rebranding do Café Bela Vista
- Destaque em coerência visual, aplicação tipográfica e impacto na experiência do cliente
]

= Certificados
#resume-pad[
#resume-subheading[Adobe Certified Professional \- Illustrator][#link("https://www.adobe.com/br/certification.html")[https\:\/\/www\.adobe\.com\/br\/certification\.html]][Adobe][mar. de 2021]

#resume-subheading[Design de Identidade Visual][#link("https://www.espm.br")[https\:\/\/www\.espm\.br]][ESPM][jul. de 2020]
]

= Publicações
#resume-pad[
#resume-subheading[O papel da tipografia na construção de marcas memoráveis][#link("https://www.revistadesignecultura.com.br/artigos/tipografia-marcas")[https\:\/\/www\.revistadesignecultura\.com\.br\/artigos\/tipografia\-marcas]][Revista Design & Cultura][jun. de 2022]
- Artigo sobre escolhas tipográficas e seus efeitos na percepção de marca
- Estudo de casos de identidades visuais brasileiras contemporâneas
- Reflexões sobre legibilidade, personalidade e consistência visual
]

= Projetos
#resume-pad[
#resume-subheading[Rebranding Café Bela Vista][#link("https://www.behance.net/gallery/123456789/Rebranding-Cafe-Bela-Vista")[https\:\/\/www\.behance\.net\/gallery\/123456789\/Rebranding\-Cafe\-Bela\-Vista]][Projeto de rebranding para cafeteria artesanal em São Paulo][mar. de 2023–ago. de 2023]
- Nova identidade visual inspirada no processo artesanal de torra e preparo do café
- Desenvolvimento de logotipo, paleta de cores, tipografia e aplicações em embalagens
- Manual de marca com diretrizes para ambientes físicos, redes sociais e materiais impressos
- Aumento de reconhecimento da marca e melhoria na experiência do cliente
#strong[Palavras-chave]: Rebranding, Embalagem, Cafeteria, Identidade Visual

#resume-subheading[Identidade Visual Editora Horizonte][#link("https://www.behance.net/gallery/987654321/Identidade-Visual-Editora-Horizonte")[https\:\/\/www\.behance\.net\/gallery\/987654321\/Identidade\-Visual\-Editora\-Horizonte]][Sistema visual para editora independente de livros de arte][fev. de 2022–jul. de 2022]
- Criação de sistema gráfico flexível para coleções e séries editoriais
- Definição de grades, tipografia e critérios de capa para diferentes linhas de produto
- Aplicação em catálogos, marcadores e materiais de divulgação
#strong[Palavras-chave]: Design Editorial, Livros, Sistema Visual, Tipografia
]

= Interesses
#resume-pad[
#strong[Fotografia]: Fotografia Analógica, Retratos, Paisagens Urbanas

#strong[Música]: Vinil, MPB, Jazz

#strong[Artesanato]: Cerâmica, Encadernação, Bordado
]

= Voluntariado
#resume-pad[
#resume-subheading[Mentor de Design][#link("https://www.designparatodos.org.br")[https\:\/\/www\.designparatodos\.org\.br]][Projeto Design para Todos][mar. de 2020–dez. de 2023]
- Mentoria gratuita para jovens em início de carreira na área de design gráfico
- Apoio na construção de portfólios e preparação para processos seletivos
- Organização de oficinas de tipografia e identidade visual em escolas públicas
]