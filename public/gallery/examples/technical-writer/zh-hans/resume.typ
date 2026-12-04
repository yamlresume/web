#set document(
  title: "林嘉怡 - 资深技术文档工程师 | API 文档与本地化专家",
  author: "林嘉怡",
  keywords: "技术写作, 文档工具链, 信息架构与内容策略, 本地化与协作",
  description: "Résumé of 林嘉怡",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine", "Noto Serif CJK SC", "Noto Sans CJK SC", "Songti SC", "SimSun", "PingFang SC", "Microsoft YaHei"),
  size: 10pt,
  lang: "zh", region: "cn", number-type: "lining",
)

// paragraph spacing equals the leading, so consecutive paragraphs are stacked
// exactly like lines within one paragraph — parity with the LaTeX template's
// default \parskip of 0pt
#set par(
  leading: 0.57em,
  spacing: 0.57em,
)

// Keep Latin text and digits upright inside emphasis for CJK resumes.
// LaTeX's CJK setup maps the Latin italic face to the regular font, so
// dates, scores, and URLs stay upright instead of being slanted.
#show emph: it => {
  show regex("[A-Za-z0-9]"): it => text(style: "normal")[#it]
  text(style: "italic")[#it.body]
}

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
#text(size: 2.488em, weight: "bold")[#smallcaps[林嘉怡]] #v(-0.2em)

#text(size: 1.44em)[资深技术文档工程师 | API 文档与本地化专家]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 0013 8000")[\+86 138 0013 8000] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:jiayi.lin@example.com")[jiayi\.lin\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://jiayilin.example.com")[https\:\/\/jiayilin\.example\.com]

中国，上海市，上海，上海市浦东新区世纪大道 100 号，200120

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/jiayilin-docs")[jiayilin\-docs] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/jiayilin")[jiayilin] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 512\"><path fill=\"#000000\" d=\"M170.5 148.1l0 217.5 23.4 0 7.7 26.4 42-26.4 49.5 0 0-217.5-122.7 0zm97.8 193.9l-27.9 0-27.9 17.5-5.1-17.5-11.9 0 0-170.3 72.8 0 0 170.3zM149.8 247.7l-52.3 0c1.7-27.1 2.2-51.6 2.2-73.5l51.2 0s2-22.6-8.6-22.3l-88.5 0c3.5-13.1 7.9-26.7 13.1-40.7 0 0-24.1 0-32.3 21.6-3.4 8.9-13.2 43.1-30.7 78.1 5.9-.6 25.4-1.2 36.8-22.2 2.1-5.9 2.5-6.7 5.1-14.5l28.9 0c0 10.5-1.2 66.9-1.7 73.4l-52.3 0c-11.7 0-15.6 23.6-15.6 23.6l65.6 0c-4.4 49.9-28 91.9-70.8 125.1 20.5 5.9 40.9-.9 51-9.9 0 0 23-20.9 35.6-69.3l54 64.9s7.9-26.9-1.2-40c-7.6-8.9-28.1-33.1-36.8-41.8L87.9 312c4.4-14 7-27.6 7.9-40.7l61.6 0s-.1-23.6-7.6-23.6l0 0zm412-1.6c20.8-25.6 45-58.6 45-58.6s-18.6-14.8-27.4-4.1c-6 8.2-36.8 48.2-36.8 48.2l19.2 14.4zM411.8 187c-9-8.2-25.9 2.1-25.9 2.1s39.5 55 41.1 57.4l19.5-13.7s-25.7-37.6-34.7-45.9l0 0 0 0zM640 258.4c-19.8 0-130.9 .9-131.1 .9l0-101c4.8 0 12.4-.4 22.8-1.2 40.9-2.4 70.1-4 87.8-4.8 0 0 12.2-27.2-.6-33.4-3.1-1.2-23.2 4.6-23.2 4.6s-165.2 16.5-232.4 18c1.6 8.8 7.6 17.1 15.8 19.6 13.3 3.5 22.7 1.7 49.2 .9 24.8-1.6 43.7-2.4 56.5-2.4l0 99.8-133.5 0s2.8 22.3 25.5 22.9l107.9 0 0 70.9c0 14-11.2 22-24.5 21.1-14.1 .1-26.1-1.1-41.7-1.8 2 4 6.3 14.4 19.3 21.8 9.9 4.8 16.2 6.6 26 6.6 29.6 0 45.7-17.3 44.9-45.3l0-73.3 122.4 0c9.7 0 8.7-23.8 8.7-23.8l0 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.zhihu.com/people/jiayilin")[jiayilin]
]

= 简介

#resume-pad[
拥有 8 年软件与开发者产品文档经验，擅长将复杂技术概念转化为清晰、可维护的中文与英文文档。熟悉 API 参考、快速入门、故障排查、发布说明与用户指南的全生命周期写作。

主导过 Docs\-as\-Code 工作流落地，使用 Markdown、Git、OpenAPI 与静态站点生成器提升文档交付效率；注重信息架构、术语一致性与可访问性。

能够与产品、研发、测试、支持和本地化团队紧密协作，建立文档规范、评审流程与质量指标，并通过培训与社区运营推动文档文化。
]

= 教育背景
#resume-pad[
#resume-subheading[复旦大学][#link("https://www.fudan.edu.cn")[https\:\/\/www\.fudan\.edu\.cn]][学士，汉语言文学，成绩：3\.8\/4\.0][2012年9月–2016年7月]
- 系统学习语言结构、写作规范与跨文化传播理论，为技术写作中的术语管理和读者分析打下基础
- 选修计算机与信息架构课程，理解软件工程基本流程与文档信息组织方法
- 毕业设计聚焦科技文本的可读性评估，获院级优秀毕业论文提名
#strong[课程]：现代汉语、语言学概论、科技翻译、技术传播基础、信息架构、用户体验写作、计算机基础、多媒体文档设计
]

= 工作经历
#resume-pad[
#resume-subheading[高级技术文档工程师][#link("https://www.nebula-tech.example.com")[https\:\/\/www\.nebula\-tech\.example\.com]][星云科技（上海）有限公司][2021年3月至今]
- 负责开发者平台、数据 API 与 SDK 文档体系，覆盖快速入门、API 参考、错误码、最佳实践与版本迁移指南
- 主导 Docs\-as\-Code 迁移，将文档纳入 Git 仓库与 CI 流水线，基于 OpenAPI 规范自动生成接口参考并校验示例请求
- 设计信息架构与导航体系，建立术语表、写作模板和风格指南，使文档搜索成功率提升 35%
- 与产品、研发、测试和支持团队协作，参与需求评审与发布流程，确保文档与产品版本同步交付
- 建立文档质量指标与同行评审机制，每季度开展写作培训，培养 6 名研发贡献者参与文档维护
#strong[关键字]：API 文档、Docs\-as\-Code、信息架构、OpenAPI、文档质量、团队协作

#resume-subheading[技术文档工程师][#link("https://www.yunfan-software.example.com")[https\:\/\/www\.yunfan\-software\.example\.com]][云帆软件有限公司][2016年7月–2021年2月]
- 负责企业级 SaaS 产品的用户指南、管理员手册、发布说明与在线帮助中心，服务超过 20 万企业用户
- 重构帮助中心内容分类与搜索标签，结合用户反馈和访问数据优化 120 余篇高流量文档
- 编写产品 UI 文案与错误提示，与本地化团队协作完成简体中文、繁体中文和英文版本交付
- 参与产品敏捷开发，维护文档待办列表并在每个迭代内完成文档评审与上线
- 制定截图规范、版本命名规则和术语库，减少跨团队沟通成本与翻译返工
#strong[关键字]：用户指南、帮助中心、UI 文案、本地化、敏捷写作、术语管理
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话一级乙等、中文技术写作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CATTI 二级笔译、TOEIC 950、英文技术文档])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日语]：初级水平], [#strong[关键字]：JLPT N4])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[技术写作]：专家], [#strong[关键字]：API 参考、用户指南、快速入门、发布说明、故障排查、风格指南])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[文档工具链]：高级], [#strong[关键字]：Markdown、Git、OpenAPI、Swagger、Sphinx、MkDocs、Vale])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[信息架构与内容策略]：高级], [#strong[关键字]：内容审计、导航设计、术语库、内容复用、可访问性])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[本地化与协作]：高级], [#strong[关键字]：翻译管理、术语一致性、跨团队协作、Jira、Confluence、Figma])
]

= 荣誉
#resume-pad[
#resume-subheading[年度优秀员工][][星云科技（上海）有限公司][2023年12月]
表彰在开发者文档体系重构与 Docs\-as\-Code 落地中的突出贡献，文档交付周期缩短 40%，跨团队满意度显著提升。

#resume-subheading[技术传播优秀案例奖][][中国技术传播联盟][2022年10月]
凭借“API 文档可读性提升实践”案例获奖，案例涵盖读者分析、示例设计和度量方法。
]

= 证书
#resume-pad[
#resume-subheading[认证技术文档工程师（CTDP）][#link("https://www.ctdp.example.org/certification")[https\:\/\/www\.ctdp\.example\.org\/certification]][技术传播专业协会][2022年6月]

#resume-subheading[OpenAPI 文档实践认证][#link("https://www.openapis.org/certification")[https\:\/\/www\.openapis\.org\/certification]][OpenAPI Initiative][2023年5月]
]

= 出版刊物
#resume-pad[
#resume-subheading[从 Docs\-as\-Code 到文档体验：开发者文档工作流实践][#link("https://www.techcomm-quarterly.example.com/docs-as-code")[https\:\/\/www\.techcomm\-quarterly\.example\.com\/docs\-as\-code]][技术传播季刊][2023年8月]
- 总结将文档纳入 Git 与 CI 流水线的实施路径
- 讨论 OpenAPI 驱动文档、示例测试与评审自动化
- 给出团队协作、指标建设和推广培训的建议

#resume-subheading[API 参考文档的可读性设计指南][#link("https://www.devex-observation.example.com/api-docs-readability")[https\:\/\/www\.devex\-observation\.example\.com\/api\-docs\-readability]][开发者体验观察][2022年3月]
- 分析 API 参考文档中常见的理解障碍
- 提出示例请求、错误说明和参数表的优化方法
- 结合用户测试说明可读性度量指标
]

= 项目
#resume-pad[
#resume-subheading[开发者门户文档重构][#link("https://docs.nebula-tech.example.com")[https\:\/\/docs\.nebula\-tech\.example\.com]][面向开发者的统一文档门户重构项目][2023年1月–2023年11月]
- 梳理 12 条产品线的文档资产，建立统一导航、搜索和版本切换机制
- 设计基于 OpenAPI 的接口参考模板，自动生成参数表、示例请求与错误码
- 引入链接检查、拼写检查和示例测试，将文档缺陷率降低 45%
- 与设计团队合作优化阅读体验，移动端文档访问完成率提升 28%
#strong[关键字]：开发者门户、信息架构、OpenAPI、文档体验

#resume-subheading[多语言术语库与风格指南建设][#link("https://styleguide.nebula-tech.example.com")[https\:\/\/styleguide\.nebula\-tech\.example\.com]][面向中英文文档交付的术语与写作规范项目][2022年4月–2022年12月]
- 收集中英文高频术语 800 余条，明确释义、用法和禁用词
- 制定面向研发贡献者的写作模板与评审清单
- 与本地化团队建立术语同步流程，减少翻译歧义和返工
#strong[关键字]：术语管理、风格指南、本地化、内容规范
]

= 兴趣爱好
#resume-pad[
#strong[阅读与写作]：科技史、非虚构写作、散文

#strong[户外运动]：徒步、瑜伽、骑行
]

= 志愿服务
#resume-pad[
#resume-subheading[文档翻译志愿者][#link("https://www.oss-docs-translation.example.org")[https\:\/\/www\.oss\-docs\-translation\.example\.org]][开源文档翻译社区][2019年5月至今]
- 参与开源项目中文文档翻译与校对，累计贡献 150 余篇文档
- 维护术语表和翻译规范，帮助新志愿者快速上手
- 组织线上文档写作分享，推动社区内容质量提升
]