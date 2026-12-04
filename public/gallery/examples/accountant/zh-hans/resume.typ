#set document(
  title: "李静怡 - 高级会计师（税务筹划与财务分析）",
  author: "李静怡",
  keywords: "财务核算与报告, 税务与合规, 财务数字化",
  description: "Résumé of 李静怡",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[李静怡]] #v(-0.2em)

#text(size: 1.44em)[高级会计师（税务筹划与财务分析）]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 0013 8000")[\+86 138 0013 8000] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:jingyi.li@example.com")[jingyi\.li\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.jingyili-finance.com")[https\:\/\/www\.jingyili\-finance\.com]

中国，上海市，上海，浦东新区世纪大道 100 号，200120

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/jingyili-cpa")[jingyili\-cpa] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M385.2 167.6c6.4 0 12.6 .3 18.8 1.1-16.6-78.4-100.7-136.7-196.3-136.7-107.2 0-194.7 72.8-194.7 165.4 0 53.4 29.3 97.5 77.9 131.6l-19.3 58.6 68-34.1c24.4 4.8 43.8 9.7 68.2 9.7 6.2 0 12.1-.3 18.3-.8-4-12.9-6.2-26.6-6.2-40.8-.1-84.9 72.9-154 165.3-154zM280.7 114.7c14.5 0 24.2 9.7 24.2 24.4 0 14.5-9.7 24.2-24.2 24.2-14.8 0-29.3-9.7-29.3-24.2 .1-14.7 14.6-24.4 29.3-24.4zM144.3 163.3c-14.5 0-29.3-9.7-29.3-24.2 0-14.8 14.8-24.4 29.3-24.4 14.8 0 24.4 9.7 24.4 24.4 0 14.6-9.6 24.2-24.4 24.2zM563 319.4c0-77.9-77.9-141.3-165.4-141.3-92.7 0-165.4 63.4-165.4 141.3S305 460.7 397.6 460.7c19.3 0 38.9-5.1 58.6-9.9l53.4 29.3-14.8-48.6C534 402.1 563 363.2 563 319.4zM343.9 294.9c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.8 0 24.4 9.7 24.4 19.3 0 10-9.7 19.6-24.4 19.6zm107.1 0c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.5 0 24.4 9.7 24.4 19.3 .1 10-9.9 19.6-24.4 19.6z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://weixin.qq.com/")[jingyi\_finance]
]

= 简介

#resume-pad[
- 拥有 10 年企业财务与会计师事务所经验，熟悉中国企业会计准则、国际财务报告准则及税务合规要求
- 擅长总账核算、合并报表、预算管理、成本控制与税务筹划，能够为管理层提供可落地的财务分析建议
- 熟练使用 SAP、金蝶、Excel、SQL 与 Power BI，具备财务数字化和流程优化项目经验
- 工作严谨细致，具备良好的跨部门沟通能力与团队协作意识，能在高压截止期内保证交付质量
]

= 教育背景
#resume-pad[
#resume-subheading[上海财经大学][#link("https://www.sufe.edu.cn")[https\:\/\/www\.sufe\.edu\.cn]][学士，会计学，成绩：3\.7\/4\.0][2012\-09\-01–2016\-06\-30]
- 系统学习会计、审计、税务与财务管理核心课程，奠定扎实的专业基础
- 参与上市公司财务报表分析课题，负责数据整理与估值模型搭建
- 连续两年获得校级学业奖学金，并通过英语六级与计算机二级考试
#strong[课程]：中级财务会计、高级财务会计、成本会计、管理会计、审计学、税法、财务管理、财务报表分析
]

= 工作经历
#resume-pad[
#resume-subheading[高级会计师][#link("https://www.huaxin-tech.cn")[https\:\/\/www\.huaxin\-tech\.cn]][华信科技集团有限公司][2021\-04\-01至今]
- 负责集团 12 家子公司的月度合并报表编制与复核，确保在 5 个工作日内完成关账并满足管理层决策时效
- 主导年度预算编制与滚动预测，跟踪预算执行差异，推动费用节约约 8%
- 搭建税务风险清单与发票管理流程，配合完成高新技术企业复审及研发费用加计扣除申报
- 与业务、采购、法务团队协作，优化收入确认与合同审阅流程，降低跨期确认风险
- 指导 3 名初级会计完成总账、应收应付及固定资产核算，提升团队整体交付效率
#strong[关键字]：合并报表、预算管理、税务合规、流程优化、团队指导

#resume-subheading[会计师][#link("https://www.zhongrui-cpa.cn")[https\:\/\/www\.zhongrui\-cpa\.cn]][中瑞联合会计师事务所][2016\-07\-01–2021\-03\-31]
- 参与 20 余家制造、零售与互联网企业的年度审计，负责收入、成本、费用及往来科目底稿编制
- 执行内部控制测试与实质性程序，识别并记录重大错报风险，协助项目经理完成审计报告
- 为中小企业客户提供代理记账、纳税申报与汇算清缴服务，保持零逾期申报记录
- 协助客户完成财务制度梳理与会计科目体系优化，提升账务处理规范性
#strong[关键字]：外部审计、内部控制、纳税申报、汇算清缴、财务咨询
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话一级甲等])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、BEC Higher])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[财务核算与报告]：专家], [#strong[关键字]：总账核算、合并报表、应收应付、月末结账、财务报表分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[税务与合规]：高级], [#strong[关键字]：增值税、企业所得税、汇算清缴、税务筹划、发票管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[财务数字化]：高级], [#strong[关键字]：SAP、金蝶、Excel、SQL、Power BI])
]

= 荣誉
#resume-pad[
#resume-subheading[年度优秀员工][][华信科技集团有限公司][2023\-01\-15]
因在合并报表提速、预算差异分析及税务风险管控方面的突出贡献获奖，并获得年度绩效 A 评级。

#resume-subheading[财务分析优秀案例奖][][中瑞联合会计师事务所][2019\-12\-20]
主导某零售客户毛利率下滑专项分析，提出采购与促销组合优化建议，帮助客户改善年度经营利润。
]

= 证书
#resume-pad[
#resume-subheading[中级会计职称][#link("https://www.mof.gov.cn")[https\:\/\/www\.mof\.gov\.cn]][财政部][2018\-10\-20]

#resume-subheading[注册会计师（CPA）][#link("https://www.cicpa.org.cn")[https\:\/\/www\.cicpa\.org\.cn]][中国注册会计师协会][2020\-12\-15]
]

= 出版刊物
#resume-pad[
#resume-subheading[财务共享模式下应收账款的流程优化][][财务与会计][2022\-06\-01]
- 结合集团财务共享中心建设实践，分析应收账款流程中的重复审批与信息断点
- 提出以客户信用分级、自动对账和异常预警为核心的优化方案
- 为中型企业提升回款效率与降低坏账风险提供可复制的实施路径
]

= 项目
#resume-pad[
#resume-subheading[财务共享中心应收模块上线][][主导集团财务共享中心应收模块上线，覆盖 12 家子公司。][2022\-03\-01–2022\-11\-30]
- 梳理现有应收流程与系统接口，设计统一客户主数据、开票、收款与对账规则
- 协调 IT、业务与共享中心团队完成 UAT 测试，上线后月结时间缩短 2 个工作日
- 建立应收账龄分析与坏账预警看板，推动逾期账款回收率提升 12%
#strong[关键字]：财务共享、应收账款、流程优化、系统上线

#resume-subheading[全面预算管理体系建设][][参与搭建集团全面预算管理体系与滚动预测机制。][2023\-01\-01–2023\-12\-31]
- 设计预算模板与编制口径，统一销售、采购、人力与费用预算假设
- 建立月度预实差异分析机制，向管理层输出经营改善建议
- 推动预算系统与 ERP 集成，减少手工汇总与重复录入
#strong[关键字]：全面预算、滚动预测、差异分析、ERP
]

= 兴趣爱好
#resume-pad[
#strong[专业学习]：财务分析、税务政策、管理会计

#strong[运动与生活]：马拉松、瑜伽、阅读
]

= 志愿服务
#resume-pad[
#resume-subheading[公益讲师][#link("https://www.shequ-finance.org")[https\:\/\/www\.shequ\-finance\.org]][上海社区财务知识公益讲堂][2021\-09\-01至今]
- 面向小微企业主与社区创业者开展财务报表阅读、发票管理与个税申报公益讲座
- 每季度组织一次答疑活动，累计服务 200 余人次
- 编写简明易懂的财务合规手册，帮助小企业降低基础税务风险
]