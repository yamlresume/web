#set document(
  title: "陈志远 - 供应链经理 | 10余年制造业供应链管理经验",
  author: "陈志远",
  keywords: "供应链管理, 数据分析, ERP系统, 项目管理",
  description: "Résumé of 陈志远",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陈志远]] #v(-0.2em)

#text(size: 1.44em)[供应链经理 | 10余年制造业供应链管理经验]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 1234 5678")[\+86 138 1234 5678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:chen.zhiyuan@example.com")[chen\.zhiyuan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://chenzhiyuan.com")[https\:\/\/chenzhiyuan\.com]

中国，上海，上海，上海市浦东新区张江路88号，201203

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chenzhiyuan")[chenzhiyuan]
]

= 简介

#resume-pad[
- 拥有10余年制造业供应链管理经验，擅长端到端供应链优化与成本控制
- 精通采购、生产计划、仓储物流及供应商关系管理
- 主导过多个供应链数字化转型项目，实现库存周转率提升30%
- 具备跨部门协调与团队领导能力，持有CSCP认证
- 熟练使用SAP、Oracle等ERP系统及数据分析工具
]

= 教育背景
#resume-pad[
#resume-subheading[上海交通大学][#link("https://www.sjtu.edu.cn")[https\:\/\/www\.sjtu\.edu\.cn]][学士，物流工程，成绩：3\.8\/4\.0][2010\-09\-01–2014\-06\-30]
- 主修物流工程，系统学习供应链管理、运筹学、采购与仓储等核心课程
- 获校级优秀毕业生称号，GPA 3\.8\/4\.0
- 参与全国大学生物流设计大赛获二等奖
#strong[课程]：供应链管理、运筹学、采购管理、仓储与配送、生产计划与控制、物流信息系统、国际物流、数据分析
]

= 工作经历
#resume-pad[
#resume-subheading[供应链经理][#link("https://www.zhizao-tech.com")[https\:\/\/www\.zhizao\-tech\.com]][上海智造科技有限公司][2020\-03\-01至今]
- 全面负责公司供应链战略规划与执行，管理年度采购金额超5亿元
- 优化供应商管理体系，引入绩效考核机制，供应商准时交付率提升至98%
- 主导S&OP流程落地，协调销售、生产、采购部门，月度计划达成率提升25%
- 推动库存优化项目，库存周转率从4\.2次提升至6\.5次，释放资金占用约3000万元
- 带领15人供应链团队，建立人才培养与梯队建设机制
#strong[关键字]：供应链战略、成本控制、供应商管理、数字化转型、团队领导

#resume-subheading[供应链主管][#link("https://www.suzhou-precision.com")[https\:\/\/www\.suzhou\-precision\.com]][苏州精密制造有限公司][2016\-07\-01–2020\-02\-29]
- 负责生产计划与物料控制，制定月度\/周度生产排程，确保订单准时交付
- 管理仓储与物流运作，优化仓库布局与配送路线，物流成本降低12%
- 推动ERP系统升级与流程标准化，实现采购订单自动审批与库存实时可视
- 协调跨部门解决物料短缺问题，建立安全库存模型，缺料停线时间减少40%
#strong[关键字]：生产计划、物料控制、仓储管理、流程优化、跨部门协作

#resume-subheading[采购专员][#link("https://www.nbhuaxiang.com")[https\:\/\/www\.nbhuaxiang\.com]][宁波华翔电子股份有限公司][2014\-07\-01–2016\-06\-30]
- 负责电子元器件采购，开发与评估供应商，年度采购成本降低8%
- 执行采购谈判与合同管理，确保条款合规并降低供应风险
- 跟踪订单交付与库存状况，处理来料异常，保障生产连续性
- 参与供应商审核与绩效评估，建立合格供应商名录
#strong[关键字]：采购谈判、供应商开发、合同管理、成本分析、订单管理
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话、商务写作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、TOEIC 900、商务谈判])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[供应链管理]：专家], [#strong[关键字]：需求预测、库存优化、S&OP、供应商管理、成本控制])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[数据分析]：高级], [#strong[关键字]：Excel、SQL、Power BI、Python、Tableau])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[ERP系统]：专家], [#strong[关键字]：SAP MM、SAP PP、Oracle SCM、WMS、TMS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[项目管理]：高级], [#strong[关键字]：PMP、敏捷、跨部门协作、风险管理])
]

= 荣誉
#resume-pad[
#resume-subheading[公司年度优秀员工][][上海智造科技有限公司][2022\-12\-01]
表彰在供应链数字化转型与成本优化方面的突出贡献，带领团队实现年度降本目标120%。

#resume-subheading[全国大学生物流设计大赛二等奖][][教育部高等学校物流类专业教学指导委员会][2013\-11\-01]
参赛作品《基于物联网的智能仓储优化方案》获全国二等奖。
]

= 证书
#resume-pad[
#resume-subheading[CSCP 供应链管理专业人士认证][#link("https://www.ascm.org")[https\:\/\/www\.ascm\.org]][ASCM][2019\-08\-15]

#resume-subheading[高级采购师][][中国物流与采购联合会][2017\-05\-20]
]

= 出版刊物
#resume-pad[
#resume-subheading[基于大数据的供应链需求预测模型研究][#link("https://www.chinawuliu.com.cn")[https\:\/\/www\.chinawuliu\.com\.cn]][中国物流与采购][2021\-06\-01]
- 结合机器学习与时间序列方法，构建多因素需求预测模型
- 在某制造企业应用后，预测准确率提升18%，库存成本降低15%
- 探讨供应链数字化转型中的数据治理与组织协同问题
]

= 项目
#resume-pad[
#resume-subheading[供应链数字化升级项目][][主导SAP S\/4HANA与WMS系统集成，实现端到端可视化。][2021\-03\-01–2022\-12\-31]
- 整合ERP、WMS、TMS系统，打通订单、库存、物流数据
- 建立供应链控制塔，实现异常预警与实时决策
- 项目上线后订单履约周期缩短20%，库存准确率提升至99%
#strong[关键字]：数字化转型、SAP、可视化、库存优化

#resume-subheading[供应商协同平台][][搭建供应商门户，实现在线订单协同与绩效评估。][2018\-01\-01–2019\-06\-30]
- 设计供应商准入、订单确认、发货协同与绩效评分模块
- 实现与核心供应商的系统对接，订单处理效率提升50%
- 建立供应商分级管理机制，优质供应商占比提升至70%
#strong[关键字]：供应商协同、门户平台、绩效评估、流程自动化
]

= 兴趣爱好
#resume-pad[
#strong[行业研究]：供应链趋势、数字化转型、精益管理、读书

#strong[运动]：马拉松、游泳、骑行
]

= 志愿服务
#resume-pad[
#resume-subheading[青年专家志愿者][#link("https://www.chinawuliu.com.cn")[https\:\/\/www\.chinawuliu\.com\.cn]][中国物流与采购联合会][2020\-01\-01至今]
- 参与供应链行业标准与白皮书的研讨和撰写
- 为中小企业提供供应链管理公益咨询与培训
- 组织行业沙龙，促进产学研交流与合作
]