#set document(
  title: "张思远 - 资深招聘专员",
  author: "张思远",
  keywords: "招聘与选拔, 人力资源系统, 数据分析, 项目管理",
  description: "Résumé of 张思远",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[张思远]] #v(-0.2em)

#text(size: 1.44em)[资深招聘专员]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 0013 8000")[\+86 138 0013 8000] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:siyuan.zhang@example.com")[siyuan\.zhang\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.linkedin.com/in/siyuanzhang")[https\:\/\/www\.linkedin\.com\/in\/siyuanzhang]

中国，北京市，北京，朝阳区建国路88号，100022

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/siyuanzhang")[siyuanzhang] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M385.2 167.6c6.4 0 12.6 .3 18.8 1.1-16.6-78.4-100.7-136.7-196.3-136.7-107.2 0-194.7 72.8-194.7 165.4 0 53.4 29.3 97.5 77.9 131.6l-19.3 58.6 68-34.1c24.4 4.8 43.8 9.7 68.2 9.7 6.2 0 12.1-.3 18.3-.8-4-12.9-6.2-26.6-6.2-40.8-.1-84.9 72.9-154 165.3-154zM280.7 114.7c14.5 0 24.2 9.7 24.2 24.4 0 14.5-9.7 24.2-24.2 24.2-14.8 0-29.3-9.7-29.3-24.2 .1-14.7 14.6-24.4 29.3-24.4zM144.3 163.3c-14.5 0-29.3-9.7-29.3-24.2 0-14.8 14.8-24.4 29.3-24.4 14.8 0 24.4 9.7 24.4 24.4 0 14.6-9.6 24.2-24.4 24.2zM563 319.4c0-77.9-77.9-141.3-165.4-141.3-92.7 0-165.4 63.4-165.4 141.3S305 460.7 397.6 460.7c19.3 0 38.9-5.1 58.6-9.9l53.4 29.3-14.8-48.6C534 402.1 563 363.2 563 319.4zM343.9 294.9c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.8 0 24.4 9.7 24.4 19.3 0 10-9.7 19.6-24.4 19.6zm107.1 0c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.5 0 24.4 9.7 24.4 19.3 .1 10-9.9 19.6-24.4 19.6z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://weixin.qq.com")[siyuan\_zhang]
]

= 简介

#resume-pad[
- 拥有6年互联网及人力资源服务行业招聘经验，擅长技术、产品、运营等岗位的全流程招聘
- 熟悉校园招聘、社会招聘及猎头合作，累计完成200\+中高端职位交付
- 熟练使用主流招聘系统及数据分析工具，善于通过数据驱动招聘效率提升
- 具备优秀的沟通协调能力，能够与业务部门建立紧密合作关系
]

= 教育背景
#resume-pad[
#resume-subheading[北京大学][#link("https://www.pku.edu.cn")[https\:\/\/www\.pku\.edu\.cn]][学士，心理学，成绩：3\.8][2012年9月–2016年7月]
- 主修心理学，系统学习组织行为与人力资源管理相关课程
- 参与多项校园招聘调研项目，积累了人才测评与面试的实践经验
- 担任学院职业发展协会干事，组织多场企业宣讲与模拟面试活动
#strong[课程]：组织行为学、人力资源开发、心理测量、社会心理学、劳动法、统计学
]

= 工作经历
#resume-pad[
#resume-subheading[高级招聘专员][#link("https://www.yunchuang-tech.com")[https\:\/\/www\.yunchuang\-tech\.com]][云创科技有限公司][2020年12月至今]
- 负责技术中心（研发、算法、测试）及产品运营团队的全流程招聘工作
- 与业务负责人密切沟通，梳理岗位画像，制定招聘策略并推动落地
- 开拓并维护招聘渠道，包括猎头、内推、招聘平台及校园渠道
- 优化面试流程与候选人体验，将平均招聘周期缩短20%
- 定期输出招聘数据分析报告，为人才决策提供支持
#strong[关键字]：技术招聘、全流程招聘、招聘渠道、数据分析

#resume-subheading[招聘顾问][#link("https://www.bjrc.com")[https\:\/\/www\.bjrc\.com]][北京人才咨询有限公司][2016年7月–2020年11月]
- 为互联网、金融等行业客户提供中高端人才寻访服务
- 独立完成职位分析、人才地图绘制、候选人筛选及面试推荐
- 维护候选人数据库，建立长期人才关系网络
- 协助团队完成年度校园招聘项目，覆盖北京地区10余所高校
#strong[关键字]：人才寻访、客户对接、校园招聘、人才库
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话二级甲等])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、商务英语])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[招聘与选拔]：专家], [#strong[关键字]：职位分析、面试技巧、人才测评、薪酬谈判])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[人力资源系统]：高级], [#strong[关键字]：Workday、SAP SuccessFactors、北森、智联招聘])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[数据分析]：中级], [#strong[关键字]：Excel、SQL、Tableau])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[项目管理]：中级], [#strong[关键字]：敏捷、跨部门协作、时间管理])
]

= 荣誉
#resume-pad[
#resume-subheading[年度优秀员工][][云创科技有限公司][2022年12月]
因在技术团队招聘中超额完成年度目标，并显著缩短招聘周期而获奖。

#resume-subheading[校园招聘最佳项目奖][][北京人才咨询有限公司][2019年9月]
作为核心成员参与北京地区校园招聘项目，覆盖10余所高校，入职转化率提升15%。
]

= 证书
#resume-pad[
#resume-subheading[人力资源管理师（二级）][][人力资源和社会保障部][2018年5月]

#resume-subheading[LinkedIn Recruiter Certification][#link("https://www.linkedin.com/learning/certificates/recruiter-certification")[https\:\/\/www\.linkedin\.com\/learning\/certificates\/recruiter\-certification]][LinkedIn][2021年3月]
]

= 项目
#resume-pad[
#resume-subheading[技术人才校园招聘项目][#link("https://www.yunchuang-tech.com/campus")[https\:\/\/www\.yunchuang\-tech\.com\/campus]][面向重点高校的技术人才校园招聘专项][2021年8月–2021年12月]
- 统筹北京、上海、杭州三地高校宣讲会及笔试面试安排
- 设计并实施技术笔试与群面流程，提升候选人匹配度
- 项目共收到简历2000\+份，最终入职60余人
#strong[关键字]：校园招聘、技术人才、项目管理

#resume-subheading[招聘流程数字化优化][#link("https://www.yunchuang-tech.com/hr-digital")[https\:\/\/www\.yunchuang\-tech\.com\/hr\-digital]][招聘流程线上化与数据看板建设][2022年3月–2022年9月]
- 推动招聘系统与内部HR系统对接，实现简历自动解析与流程流转
- 搭建招聘数据看板，实时监控渠道转化率与招聘周期
- 流程上线后招聘事务性工作量减少30%
#strong[关键字]：数字化、流程优化、数据看板
]

= 兴趣爱好
#resume-pad[
#strong[阅读]：心理学、人力资源管理、传记

#strong[户外运动]：徒步、骑行、羽毛球
]

= 志愿服务
#resume-pad[
#resume-subheading[职业发展志愿者][#link("https://www.pku.edu.cn/career")[https\:\/\/www\.pku\.edu\.cn\/career]][高校职业发展协会][2014年9月–2016年6月]
- 为在校学生提供简历修改与面试技巧辅导
- 协助组织企业宣讲会与行业分享活动
- 参与编写《大学生求职指南》手册
]