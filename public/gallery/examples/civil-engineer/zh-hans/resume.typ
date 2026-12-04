#set document(
  title: "张伟明 - 一级注册结构工程师 / 大型公共建筑结构设计负责人",
  author: "张伟明",
  keywords: "结构设计与分析, 岩土与基础工程, 项目管理与协作",
  description: "Résumé of 张伟明",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[张伟明]] #v(-0.2em)

#text(size: 1.44em)[一级注册结构工程师 \/ 大型公共建筑结构设计负责人]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 21 6888 1024")[\+86 21 6888 1024] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:weiming.zhang@civileng.cn")[weiming\.zhang\@civileng\.cn] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.zhangweiming.cn")[https\:\/\/www\.zhangweiming\.cn]

中国，上海市，上海，上海市浦东新区世纪大道1568号，200122

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/zhangweiming-civil")[zhangweiming\-civil] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 512\"><path fill=\"#000000\" d=\"M170.5 148.1l0 217.5 23.4 0 7.7 26.4 42-26.4 49.5 0 0-217.5-122.7 0zm97.8 193.9l-27.9 0-27.9 17.5-5.1-17.5-11.9 0 0-170.3 72.8 0 0 170.3zM149.8 247.7l-52.3 0c1.7-27.1 2.2-51.6 2.2-73.5l51.2 0s2-22.6-8.6-22.3l-88.5 0c3.5-13.1 7.9-26.7 13.1-40.7 0 0-24.1 0-32.3 21.6-3.4 8.9-13.2 43.1-30.7 78.1 5.9-.6 25.4-1.2 36.8-22.2 2.1-5.9 2.5-6.7 5.1-14.5l28.9 0c0 10.5-1.2 66.9-1.7 73.4l-52.3 0c-11.7 0-15.6 23.6-15.6 23.6l65.6 0c-4.4 49.9-28 91.9-70.8 125.1 20.5 5.9 40.9-.9 51-9.9 0 0 23-20.9 35.6-69.3l54 64.9s7.9-26.9-1.2-40c-7.6-8.9-28.1-33.1-36.8-41.8L87.9 312c4.4-14 7-27.6 7.9-40.7l61.6 0s-.1-23.6-7.6-23.6l0 0zm412-1.6c20.8-25.6 45-58.6 45-58.6s-18.6-14.8-27.4-4.1c-6 8.2-36.8 48.2-36.8 48.2l19.2 14.4zM411.8 187c-9-8.2-25.9 2.1-25.9 2.1s39.5 55 41.1 57.4l19.5-13.7s-25.7-37.6-34.7-45.9l0 0 0 0zM640 258.4c-19.8 0-130.9 .9-131.1 .9l0-101c4.8 0 12.4-.4 22.8-1.2 40.9-2.4 70.1-4 87.8-4.8 0 0 12.2-27.2-.6-33.4-3.1-1.2-23.2 4.6-23.2 4.6s-165.2 16.5-232.4 18c1.6 8.8 7.6 17.1 15.8 19.6 13.3 3.5 22.7 1.7 49.2 .9 24.8-1.6 43.7-2.4 56.5-2.4l0 99.8-133.5 0s2.8 22.3 25.5 22.9l107.9 0 0 70.9c0 14-11.2 22-24.5 21.1-14.1 .1-26.1-1.1-41.7-1.8 2 4 6.3 14.4 19.3 21.8 9.9 4.8 16.2 6.6 26 6.6 29.6 0 45.7-17.3 44.9-45.3l0-73.3 122.4 0c9.7 0 8.7-23.8 8.7-23.8l0 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.zhihu.com/people/zhangweiming-structure")[zhangweiming\-structure]
]

= 简介

#resume-pad[
- 一级注册结构工程师，12 年大型公共建筑与综合体结构设计经验
- 擅长混凝土结构、钢结构及复杂节点抗震性能化设计
- 熟悉 PKPM、YJK、ETABS、SAP2000 等结构分析软件
- 具备从方案、初设、施工图到现场配合的全过程设计管理能力
- 注重跨专业协同与设计质量，持续推动 BIM 正向设计落地
]

= 教育背景
#resume-pad[
#resume-subheading[同济大学][#link("https://www.tongji.edu.cn")[https\:\/\/www\.tongji\.edu\.cn]][硕士，结构工程，成绩：3\.8\/4\.0][2010年9月–2013年6月]
- 研究方向为复杂高层建筑结构抗震性能化设计
- 参与多项校企合作课题，完成大跨度连体结构动力分析
- 获校级优秀研究生奖学金及优秀毕业论文提名
#strong[课程]：高等混凝土结构理论、钢结构稳定理论、结构抗震设计、有限元分析、高层建筑结构体系、地基基础工程

#resume-subheading[东南大学][#link("https://www.seu.edu.cn")[https\:\/\/www\.seu\.edu\.cn]][学士，土木工程，成绩：3\.7\/4\.0][2006年9月–2010年6月]
- 系统学习土木工程设计与施工基础理论
- 完成钢筋混凝土框架结构课程设计与毕业设计
- 担任班级学习委员，具备良好的组织与沟通能力
#strong[课程]：材料力学、结构力学、混凝土结构设计、钢结构设计、土力学与基础工程、工程测量
]

= 工作经历
#resume-pad[
#resume-subheading[高级结构工程师 \/ 结构专业负责人][#link("https://www.ecadi.com")[https\:\/\/www\.ecadi\.com]][华东建筑设计研究院有限公司][2018年1月至今]
- 负责大型商业综合体、办公楼及文化建筑的结构专业设计与统筹
- 主导抗震性能化分析、超限审查报告编制及专家论证配合
- 协调建筑、机电、岩土及幕墙等专业，控制设计接口与出图质量
- 推进 BIM 正向设计在结构专业中的应用，提升协同效率
- 指导青年工程师完成结构建模、计算书编制及施工图深化
#strong[关键字]：结构专业负责人、抗震性能化设计、超限审查、BIM 正向设计、项目管理

#resume-subheading[结构工程师][#link("https://www.siad.com.cn")[https\:\/\/www\.siad\.com\.cn]][上海建筑设计研究院有限公司][2013年7月–2017年12月]
- 完成高层住宅、办公楼及学校建筑的结构计算与施工图设计
- 参与桩基、基坑支护及地下室结构方案比选与优化
- 配合施工现场处理钢筋碰撞、节点构造及设计变更
- 编制结构计算书、设计说明及报审技术文件
- 参与多个项目投标，承担结构方案文本与工程量测算
#strong[关键字]：混凝土结构、桩基设计、施工图设计、现场配合、技术投标
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话、技术写作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、英文技术文档、国际项目沟通])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[结构设计与分析]：专家], [#strong[关键字]：混凝土结构、钢结构、抗震设计、PKPM、YJK、ETABS、SAP2000、AutoCAD])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[岩土与基础工程]：高级], [#strong[关键字]：桩基设计、基坑支护、地基处理、PLAXIS、MIDAS GTS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[项目管理与协作]：高级], [#strong[关键字]：BIM 协同、施工配合、招投标、进度控制、技术汇报])
]

= 荣誉
#resume-pad[
#resume-subheading[上海市优秀工程设计奖][][上海市勘察设计行业协会][2021年10月]
因在浦东云创中心综合体结构设计中的技术创新与工程落地表现突出而获奖。

#resume-subheading[年度优秀员工][][华东建筑设计研究院有限公司][2020年1月]
表彰在重大项目结构专业统筹、质量控制和团队带教方面的突出贡献。
]

= 证书
#resume-pad[
#resume-subheading[一级注册结构工程师][#link("https://www.mohurd.gov.cn")[https\:\/\/www\.mohurd\.gov\.cn]][中华人民共和国住房和城乡建设部][2016年12月]

#resume-subheading[注册土木工程师（岩土）][#link("https://www.mohurd.gov.cn")[https\:\/\/www\.mohurd\.gov\.cn]][中华人民共和国住房和城乡建设部][2019年11月]
]

= 出版刊物
#resume-pad[
#resume-subheading[大跨度连体结构抗震性能化设计与施工模拟][#link("https://www.buildingstructure.cn")[https\:\/\/www\.buildingstructure\.cn]][《建筑结构》][2022年5月]
- 结合工程案例研究大跨度连体结构的抗震性能目标与分析方法
- 讨论连接体刚度、支座形式及施工顺序对整体性能的影响
- 提出面向施工图阶段的设计优化建议
]

= 项目
#resume-pad[
#resume-subheading[浦东云创中心综合体][#link("https://www.ecadi.com/projects/pudong-yunchuang")[https\:\/\/www\.ecadi\.com\/projects\/pudong\-yunchuang]][集办公、商业与轨道交通接驳于一体的城市综合体结构设计][2019年3月–2022年6月]
- 担任结构专业负责人，统筹塔楼、裙房及地下室结构设计
- 完成超限高层抗震性能化分析与专项审查配合
- 优化转换桁架与连体节点构造，兼顾安全性与施工可行性
- 协调地铁保护要求，控制基坑变形与结构接口设计
#strong[关键字]：城市综合体、超限高层、转换结构、地铁保护

#resume-subheading[虹桥枢纽配套办公楼][#link("https://www.siad.com.cn/projects/hongqiao-office")[https\:\/\/www\.siad\.com\.cn\/projects\/hongqiao\-office]][虹桥交通枢纽周边配套办公楼结构设计与现场配合][2015年4月–2017年11月]
- 负责框架剪力墙结构计算、施工图设计及节点深化
- 参与基础方案比选，优化桩基布置与地下室底板配筋
- 配合现场解决施工误差、预留预埋及设计变更问题
- 协助完成幕墙、机电与结构专业接口协调
#strong[关键字]：框架剪力墙、桩基优化、施工配合、接口协调
]

= 兴趣爱好
#resume-pad[
#strong[摄影]：建筑摄影、城市漫步、旅行记录

#strong[运动]：游泳、骑行、徒步
]

= 志愿服务
#resume-pad[
#resume-subheading[青年工程师志愿者][#link("https://www.sstce.org")[https\:\/\/www\.sstce\.org]][上海市土木工程学会青年工作委员会][2020年3月至今]
- 参与结构工程科普讲座与青年工程师交流活动组织
- 为高校学生提供职业发展分享与设计实践指导
- 协助学会开展技术沙龙、论文交流及公益活动
]