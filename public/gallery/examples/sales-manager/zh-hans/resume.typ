#set document(
  title: "张伟 - 资深销售经理 - 大客户拓展与团队管理",
  author: "张伟",
  keywords: "销售管理, 大客户销售, 数据分析",
  description: "Résumé of 张伟",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[张伟]] #v(-0.2em)

#text(size: 1.44em)[资深销售经理 \- 大客户拓展与团队管理]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 0013 8000")[\+86 138 0013 8000] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:zhangwei.sales@example.com")[zhangwei\.sales\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.zhangwei-sales.com")[https\:\/\/www\.zhangwei\-sales\.com]

中国，上海，上海，上海市浦东新区世纪大道100号，200120

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/zhangwei-sales")[zhangwei\-sales] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M385.2 167.6c6.4 0 12.6 .3 18.8 1.1-16.6-78.4-100.7-136.7-196.3-136.7-107.2 0-194.7 72.8-194.7 165.4 0 53.4 29.3 97.5 77.9 131.6l-19.3 58.6 68-34.1c24.4 4.8 43.8 9.7 68.2 9.7 6.2 0 12.1-.3 18.3-.8-4-12.9-6.2-26.6-6.2-40.8-.1-84.9 72.9-154 165.3-154zM280.7 114.7c14.5 0 24.2 9.7 24.2 24.4 0 14.5-9.7 24.2-24.2 24.2-14.8 0-29.3-9.7-29.3-24.2 .1-14.7 14.6-24.4 29.3-24.4zM144.3 163.3c-14.5 0-29.3-9.7-29.3-24.2 0-14.8 14.8-24.4 29.3-24.4 14.8 0 24.4 9.7 24.4 24.4 0 14.6-9.6 24.2-24.4 24.2zM563 319.4c0-77.9-77.9-141.3-165.4-141.3-92.7 0-165.4 63.4-165.4 141.3S305 460.7 397.6 460.7c19.3 0 38.9-5.1 58.6-9.9l53.4 29.3-14.8-48.6C534 402.1 563 363.2 563 319.4zM343.9 294.9c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.8 0 24.4 9.7 24.4 19.3 0 10-9.7 19.6-24.4 19.6zm107.1 0c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.5 0 24.4 9.7 24.4 19.3 .1 10-9.9 19.6-24.4 19.6z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://wechat.com/zhangwei_sales")[zhangwei\_sales]
]

= 简介

#resume-pad[
- 8年企业级销售经验，专注大客户开发、渠道拓展与销售团队管理
- 擅长制定区域销售策略、拆解业绩目标并推动执行落地
- 具备较强的商务谈判、客户关系维护与跨部门协同能力
- 熟悉CRM与销售数据分析，能够通过漏斗管理提升转化效率
]

= 教育背景
#resume-pad[
#resume-subheading[复旦大学][#link("https://www.fudan.edu.cn")[https\:\/\/www\.fudan\.edu\.cn]][学士，市场营销，成绩：3\.7][2014年9月–2018年6月]
- 系统学习市场营销、销售管理与消费者行为相关课程
- 参与校园商业案例竞赛，获得华东赛区二等奖
- 担任商学院学生会外联部负责人，组织多场企业交流活动
#strong[课程]：市场营销管理、消费者行为学、商务谈判、销售管理、数据分析基础、组织行为学
]

= 工作经历
#resume-pad[
#resume-subheading[销售经理][#link("https://www.yunqi-tech.com")[https\:\/\/www\.yunqi\-tech\.com]][上海云启科技有限公司][2021年12月至今]
- 负责华东区企业级SaaS产品销售，带领8人销售团队完成年度营收目标
- 制定区域销售策略与客户分层运营机制，连续两年超额完成业绩指标
- 主导重点行业大客户开发与商务谈判，签约多家头部制造与零售企业
- 建立销售漏斗与CRM数据看板，提升线索转化率与团队预测准确度
- 组织销售培训与陪访辅导，培养3名销售主管并降低团队流失率
#strong[关键字]：大客户销售、团队管理、销售策略、SaaS、商务谈判

#resume-subheading[高级销售代表][#link("https://www.hengda-trade.com")[https\:\/\/www\.hengda\-trade\.com]][北京恒达商贸有限公司][2018年7月–2021年11月]
- 负责华北区中型企业客户开发，完成从线索挖掘到合同签署的全流程销售
- 维护重点客户关系，推动续约与增购，客户年度留存率保持在85%以上
- 协同产品与交付团队制定行业解决方案，提升客户满意度和项目交付质量
- 连续三年达成个人销售指标，两次获得季度销售冠军
#strong[关键字]：客户开发、关系维护、续约增购、解决方案销售
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、商务英语])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[销售管理]：专家], [#strong[关键字]：销售策略、目标拆解、销售漏斗、CRM、团队管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[大客户销售]：专家], [#strong[关键字]：客户开发、商务谈判、方案销售、客户关系维护])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[数据分析]：中级], [#strong[关键字]：Excel、Power BI、SQL、销售预测])
]

= 荣誉
#resume-pad[
#resume-subheading[年度销售冠军][][上海云启科技有限公司][2022年12月]
- 年度个人业绩排名第一，超额完成销售目标
- 带领团队获得华东区最佳销售团队称号
]

= 证书
#resume-pad[
#resume-subheading[高级销售管理师][#link("https://www.cgcc.org.cn")[https\:\/\/www\.cgcc\.org\.cn]][中国商业联合会][2020年3月]
]

= 出版刊物
#resume-pad[
#resume-subheading[企业级SaaS销售增长实践][#link("https://www.example.com/article/saas-sales-growth")[https\:\/\/www\.example\.com\/article\/saas\-sales\-growth]][销售与管理][2023年8月]
- 总结企业级SaaS销售中的客户分层与漏斗管理方法
- 分享大客户商务谈判与跨部门协同的实战经验
]

= 项目
#resume-pad[
#resume-subheading[华东区大客户增长计划][][针对华东区制造与零售行业大客户的销售增长项目][2022年3月–2023年12月]
- 梳理目标行业客户画像与采购流程，建立重点客户清单
- 设计联合拜访与方案共创机制，提升客户高层参与度
- 推动标杆案例复制，带动区域新增签约额增长
#strong[关键字]：大客户、增长、行业解决方案
]

= 兴趣爱好
#resume-pad[
#strong[运动]：马拉松、游泳

#strong[阅读]：商业传记、管理学
]

= 志愿服务
#resume-pad[
#resume-subheading[职业导师][][上海青年商业协会][2020年9月至今]
- 为青年从业者提供销售职业规划与面试辅导
- 参与组织行业交流活动，分享大客户销售实战经验
]