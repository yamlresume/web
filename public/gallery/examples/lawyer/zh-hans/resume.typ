#set document(
  title: "张明远 - 公司并购与商事争议解决律师",
  author: "张明远",
  keywords: "公司并购, 商事争议解决, 企业合规, 法律研究与写作",
  description: "Résumé of 张明远",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[张明远]] #v(-0.2em)

#text(size: 1.44em)[公司并购与商事争议解决律师]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 21 6888 1234")[\+86 21 6888 1234] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:zhangmingyuan@chengminglaw.com")[zhangmingyuan\@chengminglaw\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.zhangmingyuanlaw.com")[https\:\/\/www\.zhangmingyuanlaw\.com]

中国，上海市，上海，上海市浦东新区世纪大道100号，200120

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/zhangmingyuan-law")[zhangmingyuan\-law] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M385.2 167.6c6.4 0 12.6 .3 18.8 1.1-16.6-78.4-100.7-136.7-196.3-136.7-107.2 0-194.7 72.8-194.7 165.4 0 53.4 29.3 97.5 77.9 131.6l-19.3 58.6 68-34.1c24.4 4.8 43.8 9.7 68.2 9.7 6.2 0 12.1-.3 18.3-.8-4-12.9-6.2-26.6-6.2-40.8-.1-84.9 72.9-154 165.3-154zM280.7 114.7c14.5 0 24.2 9.7 24.2 24.4 0 14.5-9.7 24.2-24.2 24.2-14.8 0-29.3-9.7-29.3-24.2 .1-14.7 14.6-24.4 29.3-24.4zM144.3 163.3c-14.5 0-29.3-9.7-29.3-24.2 0-14.8 14.8-24.4 29.3-24.4 14.8 0 24.4 9.7 24.4 24.4 0 14.6-9.6 24.2-24.4 24.2zM563 319.4c0-77.9-77.9-141.3-165.4-141.3-92.7 0-165.4 63.4-165.4 141.3S305 460.7 397.6 460.7c19.3 0 38.9-5.1 58.6-9.9l53.4 29.3-14.8-48.6C534 402.1 563 363.2 563 319.4zM343.9 294.9c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.8 0 24.4 9.7 24.4 19.3 0 10-9.7 19.6-24.4 19.6zm107.1 0c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.5 0 24.4 9.7 24.4 19.3 .1 10-9.9 19.6-24.4 19.6z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://weixin.qq.com/")[zhangmingyuan\_law]
]

= 简介

#resume-pad[
拥有十余年执业经验的公司并购与商事争议解决律师，长期为制造、能源、互联网及消费行业客户提供交易与合规法律服务，擅长在复杂商业目标与法律风险之间设计可落地的解决方案。

- 主导多起跨境并购、私募融资及合资项目，覆盖尽职调查、交易结构设计、谈判与交割管理
- 代理重大商事诉讼与仲裁案件，注重证据组织、庭审策略与商业结果之间的平衡
- 在企业合规、数据治理和内部调查方面具有丰富经验，能够为管理层提供前瞻性建议
- 具备良好的团队管理与客户沟通能力，致力于以专业、审慎和高效的方式交付法律服务
]

= 教育背景
#resume-pad[
#resume-subheading[华东政法大学][#link("https://www.ecupl.edu.cn/")[https\:\/\/www\.ecupl\.edu\.cn\/]][学士，法学，成绩：3\.8\/4\.0][2008年9月–2012年7月]
- 系统学习民商法、诉讼法与国际私法核心课程，奠定扎实的法学基础
- 参与模拟法庭与法律援助社团，提升法律检索、文书写作和口头表达能力
- 获校级奖学金及优秀学生干部称号
#strong[课程]：民法总论、合同法、公司法、民事诉讼法、国际私法

#resume-subheading[复旦大学][#link("https://www.fudan.edu.cn/")[https\:\/\/www\.fudan\.edu\.cn\/]][硕士，民商法学，成绩：3\.9\/4\.0][2012年9月–2015年7月]
- 研究方向为公司治理与跨境交易法律问题，完成相关硕士学位论文
- 参与导师课题及法律诊所项目，积累合同审查与争议分析经验
- 在校园期刊发表法学研究短文，锻炼学术写作与逻辑论证能力
#strong[课程]：商法专题、公司治理、证券法、比较合同法、法律研究方法
]

= 工作经历
#resume-pad[
#resume-subheading[合伙人律师][#link("https://www.chengminglaw.com")[https\:\/\/www\.chengminglaw\.com]][上海澄明律师事务所][2023年1月至今]
- 负责公司并购与商事争议解决业务线，统筹项目策略、客户关系与交付质量
- 主导跨境并购、合资设立及股权重组项目，协调境内外律师、税务与财务顾问
- 代理重大商事仲裁与诉讼案件，制定争议解决方案并参与核心庭审
- 参与律所业务管理与青年律师培养，推动团队专业化与知识沉淀
#strong[关键字]：公司并购、跨境投资、商事仲裁、团队管理

#resume-subheading[资深律师][#link("https://www.chengminglaw.com")[https\:\/\/www\.chengminglaw\.com]][上海澄明律师事务所][2019年1月–2022年12月]
- 独立负责并购交易的法律尽职调查、交易文件起草与谈判支持
- 为客户设计股权收购、增资扩股及退出安排，识别并提示关键法律风险
- 代理多起合同纠纷、公司控制权争议及投资仲裁案件，取得良好结果
- 参与企业合规体系建设，起草内部政策、开展培训并处理内部调查
#strong[关键字]：尽职调查、交易文件、商事诉讼、企业合规

#resume-subheading[律师][#link("https://www.hengzhenglaw.com")[https\:\/\/www\.hengzhenglaw\.com]][上海衡正律师事务所][2015年7月–2018年12月]
- 协助合伙人处理公司常年法律顾问事务，完成合同审查与法律意见书撰写
- 参与商事诉讼案件的事实梳理、证据整理、法律检索与庭审准备
- 为中小企业提供劳动用工、股权激励和日常经营合规咨询
- 在多个交易项目中承担协调与文件管理工作，保证项目按期推进
#strong[关键字]：法律顾问、合同审查、争议解决、劳动合规
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话一级甲等、法律文书写作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：雅思7\.5、法律英语])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日语]：初级水平], [#strong[关键字]：JLPT N3])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[公司并购]：专家], [#strong[关键字]：尽职调查、交易结构设计、并购协议、跨境投资])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[商事争议解决]：高级], [#strong[关键字]：商事诉讼、仲裁、证据管理、庭审策略])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[企业合规]：高级], [#strong[关键字]：数据合规、反商业贿赂、劳动合规、内部调查])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[法律研究与写作]：高级], [#strong[关键字]：法律检索、法律意见书、合同审查、专业文章])
]

= 荣誉
#resume-pad[
#resume-subheading[上海市优秀青年律师][][上海市律师协会][2022年12月]
表彰在专业能力、职业操守和社会责任方面表现突出的青年律师，评审重点关注复杂交易与争议解决领域的实务贡献。

#resume-subheading[年度最佳并购项目奖][][中国并购公会][2021年11月]
因牵头完成一项跨境新能源并购交易而获奖，项目涉及多法域监管审批、交易谈判与交割管理。
]

= 证书
#resume-pad[
#resume-subheading[中华人民共和国律师执业证][][上海市司法局][2015年9月]

#resume-subheading[企业合规师（高级）][#link("https://www.cec1979.org.cn/")[https\:\/\/www\.cec1979\.org\.cn\/]][中国企业联合会][2021年6月]
]

= 出版刊物
#resume-pad[
#resume-subheading[跨境并购中的数据合规风险与应对][#link("https://www.acla.org.cn/")[https\:\/\/www\.acla\.org\.cn\/]][《中国律师》杂志][2023年3月]
- 分析跨境并购交易中数据跨境传输、隐私保护与网络安全审查的主要风险
- 结合实务案例提出交易文件条款设计、尽调清单和交割后整合建议

#resume-subheading[商事仲裁中的临时措施研究][#link("https://www.shupl.edu.cn/")[https\:\/\/www\.shupl\.edu\.cn\/]][《上海法学研究》][2021年11月]
- 比较主要仲裁规则下临时措施的类型、适用条件与执行路径
- 从代理律师视角提出申请策略、担保安排与证据准备建议
]

= 项目
#resume-pad[
#resume-subheading[新能源企业跨境并购项目][][为境内新能源企业收购德国电池材料公司提供全程法律服务][2022年3月–2022年11月]
- 牵头法律尽职调查，识别股权、环保、劳动及知识产权方面的关键风险
- 协调德国本地律师与税务顾问，参与交易结构设计和股份购买协议谈判
- 协助客户完成境外投资备案、反垄断申报及交割文件管理
#strong[关键字]：跨境并购、德国投资、数据合规、反垄断申报

#resume-subheading[互联网平台数据合规体系建设项目][][为大型互联网平台搭建数据合规与隐私保护体系][2021年5月–2021年10月]
- 梳理平台业务场景与数据流，形成个人信息处理活动清单和风险地图
- 起草隐私政策、数据分类分级制度及供应商数据管理规范
- 开展管理层与业务团队培训，建立数据安全事件响应流程
#strong[关键字]：数据合规、隐私保护、内部培训
]

= 兴趣爱好
#resume-pad[
#strong[马拉松]：长跑、体能训练

#strong[阅读]：历史、传记、法律非虚构
]

= 志愿服务
#resume-pad[
#resume-subheading[公益法律咨询律师][#link("https://www.shflyz.gov.cn/")[https\:\/\/www\.shflyz\.gov\.cn\/]][上海市法律援助中心][2018年6月至今]
- 定期参与公益法律咨询，为来访群众解答劳动、婚姻家庭及合同纠纷问题
- 为经济困难当事人提供法律文书指导和诉讼程序说明
- 参与社区普法讲座，提升居民对常见法律风险的识别能力
]