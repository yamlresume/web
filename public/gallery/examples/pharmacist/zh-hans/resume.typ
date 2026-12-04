#set document(
  title: "林静雅 - 临床药师 / 用药安全与药物治疗管理",
  author: "林静雅",
  keywords: "临床药学服务, 药物治疗管理, 药品调剂与审核, 药物警戒, 科研与数据分析",
  description: "Résumé of 林静雅",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[林静雅]] #v(-0.2em)

#text(size: 1.44em)[临床药师 \/ 用药安全与药物治疗管理]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 21 5555 7890")[\+86 21 5555 7890] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:jingya.lin@example.com")[jingya\.lin\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.linjingya-pharm.cn")[https\:\/\/www\.linjingya\-pharm\.cn]

中国，上海，上海，上海市徐汇区枫林路 180 号，200032

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/jingya-lin-pharm")[jingya\-lin\-pharm] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M385.2 167.6c6.4 0 12.6 .3 18.8 1.1-16.6-78.4-100.7-136.7-196.3-136.7-107.2 0-194.7 72.8-194.7 165.4 0 53.4 29.3 97.5 77.9 131.6l-19.3 58.6 68-34.1c24.4 4.8 43.8 9.7 68.2 9.7 6.2 0 12.1-.3 18.3-.8-4-12.9-6.2-26.6-6.2-40.8-.1-84.9 72.9-154 165.3-154zM280.7 114.7c14.5 0 24.2 9.7 24.2 24.4 0 14.5-9.7 24.2-24.2 24.2-14.8 0-29.3-9.7-29.3-24.2 .1-14.7 14.6-24.4 29.3-24.4zM144.3 163.3c-14.5 0-29.3-9.7-29.3-24.2 0-14.8 14.8-24.4 29.3-24.4 14.8 0 24.4 9.7 24.4 24.4 0 14.6-9.6 24.2-24.4 24.2zM563 319.4c0-77.9-77.9-141.3-165.4-141.3-92.7 0-165.4 63.4-165.4 141.3S305 460.7 397.6 460.7c19.3 0 38.9-5.1 58.6-9.9l53.4 29.3-14.8-48.6C534 402.1 563 363.2 563 319.4zM343.9 294.9c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.8 0 24.4 9.7 24.4 19.3 0 10-9.7 19.6-24.4 19.6zm107.1 0c-9.7 0-19.3-9.7-19.3-19.6 0-9.7 9.7-19.3 19.3-19.3 14.5 0 24.4 9.7 24.4 19.3 .1 10-9.9 19.6-24.4 19.6z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://weixin.qq.com/")[jingya\_lin\_rx] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 640 512\"><path fill=\"#000000\" d=\"M170.5 148.1l0 217.5 23.4 0 7.7 26.4 42-26.4 49.5 0 0-217.5-122.7 0zm97.8 193.9l-27.9 0-27.9 17.5-5.1-17.5-11.9 0 0-170.3 72.8 0 0 170.3zM149.8 247.7l-52.3 0c1.7-27.1 2.2-51.6 2.2-73.5l51.2 0s2-22.6-8.6-22.3l-88.5 0c3.5-13.1 7.9-26.7 13.1-40.7 0 0-24.1 0-32.3 21.6-3.4 8.9-13.2 43.1-30.7 78.1 5.9-.6 25.4-1.2 36.8-22.2 2.1-5.9 2.5-6.7 5.1-14.5l28.9 0c0 10.5-1.2 66.9-1.7 73.4l-52.3 0c-11.7 0-15.6 23.6-15.6 23.6l65.6 0c-4.4 49.9-28 91.9-70.8 125.1 20.5 5.9 40.9-.9 51-9.9 0 0 23-20.9 35.6-69.3l54 64.9s7.9-26.9-1.2-40c-7.6-8.9-28.1-33.1-36.8-41.8L87.9 312c4.4-14 7-27.6 7.9-40.7l61.6 0s-.1-23.6-7.6-23.6l0 0zm412-1.6c20.8-25.6 45-58.6 45-58.6s-18.6-14.8-27.4-4.1c-6 8.2-36.8 48.2-36.8 48.2l19.2 14.4zM411.8 187c-9-8.2-25.9 2.1-25.9 2.1s39.5 55 41.1 57.4l19.5-13.7s-25.7-37.6-34.7-45.9l0 0 0 0zM640 258.4c-19.8 0-130.9 .9-131.1 .9l0-101c4.8 0 12.4-.4 22.8-1.2 40.9-2.4 70.1-4 87.8-4.8 0 0 12.2-27.2-.6-33.4-3.1-1.2-23.2 4.6-23.2 4.6s-165.2 16.5-232.4 18c1.6 8.8 7.6 17.1 15.8 19.6 13.3 3.5 22.7 1.7 49.2 .9 24.8-1.6 43.7-2.4 56.5-2.4l0 99.8-133.5 0s2.8 22.3 25.5 22.9l107.9 0 0 70.9c0 14-11.2 22-24.5 21.1-14.1 .1-26.1-1.1-41.7-1.8 2 4 6.3 14.4 19.3 21.8 9.9 4.8 16.2 6.6 26 6.6 29.6 0 45.7-17.3 44.9-45.3l0-73.3 122.4 0c9.7 0 8.7-23.8 8.7-23.8l0 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.zhihu.com/people/jingya-lin-pharm")[jingya\-lin\-pharm]
]

= 简介

#resume-pad[
- 拥有 7 年三甲医院临床药学工作经验，专注于合理用药、药物治疗管理与用药安全教育
- 熟悉抗菌药物管理、慢病用药随访、处方审核与药物不良反应监测
- 具备良好的跨科室沟通能力，能够为医生、护士及患者提供循证药学支持
- 注重细节与持续改进，参与多项药事质量改进项目并取得良好成效
]

= 教育背景
#resume-pad[
#resume-subheading[复旦大学药学院][#link("https://www.fudan.edu.cn")[https\:\/\/www\.fudan\.edu\.cn]][硕士，临床药学，成绩：3\.9\/4\.0][2014年9月–2017年6月]
- 系统学习临床药学核心课程，重点研究慢病药物治疗管理与合理用药评价
- 完成医院药学轮转实践，参与处方审核、用药咨询与药历书写
- 以优异成绩毕业，并获得优秀毕业生荣誉称号
#strong[课程]：临床药物治疗学、医院药学实践、药物代谢与药动学、循证药学、药物警戒与风险管理、医学统计学

#resume-subheading[中国药科大学][#link("https://www.cpu.edu.cn")[https\:\/\/www\.cpu\.edu\.cn]][学士，药学，成绩：3\.7\/4\.0][2010年9月–2014年6月]
- 打下扎实的药学基础，熟悉药品调剂、制剂与质量控制基本流程
- 参与大学生创新实验项目，培养科研思维与数据分析能力
- 通过医院见习初步了解临床药学服务模式
#strong[课程]：药理学、药剂学、药物分析、药物化学、临床医学概论、药事管理学
]

= 工作经历
#resume-pad[
#resume-subheading[临床药师][#link("https://www.rjh.com.cn")[https\:\/\/www\.rjh\.com\.cn]][上海交通大学医学院附属瑞金医院][2017年7月至今]
- 负责心内科与老年科临床药学服务，参与每日查房并提供个体化用药建议
- 开展处方审核与医嘱重整，识别并干预潜在药物相互作用及剂量不适宜问题
- 参与抗菌药物专项管理，协助科室完成抗菌药物使用强度监测与反馈
- 建立慢病患者用药随访档案，提供出院用药教育并评估用药依从性
- 参与药物不良反应收集、评价与上报，协助开展用药安全培训
#strong[关键字]：临床药学、用药安全管理、抗菌药物管理、患者教育

#resume-subheading[药学实习生][#link("https://www.zs-hospital.sh.cn")[https\:\/\/www\.zs\-hospital\.sh\.cn]][复旦大学附属中山医院][2016年7月–2017年6月]
- 轮转门诊药房、住院药房与临床药学室，熟悉药品调剂与药学服务流程
- 协助带教药师完成处方点评、药历整理与用药咨询记录
- 参与科室业务学习，完成慢病用药依从性相关文献汇报
#strong[关键字]：处方点评、药房轮转、用药咨询
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话二级甲等])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：英语CET\-6、医学文献阅读])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日语]：初级水平], [#strong[关键字]：日语N2])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[临床药学服务]：专家], [#strong[关键字]：药学查房、药历书写、用药建议、患者教育])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[药物治疗管理]：高级], [#strong[关键字]：慢病用药随访、依从性评估、医嘱重整])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[药品调剂与审核]：高级], [#strong[关键字]：处方审核、处方点评、药品调剂])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[药物警戒]：高级], [#strong[关键字]：不良反应监测、用药风险评估、安全用药培训])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[科研与数据分析]：中级], [#strong[关键字]：文献检索、医学统计、数据整理])
]

= 荣誉
#resume-pad[
#resume-subheading[优秀临床药师][][上海市医院协会][2023年12月]
表彰在临床药学服务、合理用药管理及患者用药教育方面表现突出的临床药师。

#resume-subheading[复旦大学优秀毕业生][][复旦大学][2017年6月]
授予在学业成绩、科研实践与综合表现方面表现优异的毕业生。
]

= 证书
#resume-pad[
#resume-subheading[执业药师资格证书][#link("https://www.nmpa.gov.cn")[https\:\/\/www\.nmpa\.gov\.cn]][国家药品监督管理局][2018年3月]

#resume-subheading[临床药师培训合格证书][#link("https://www.cha.org.cn")[https\:\/\/www\.cha\.org\.cn]][中国医院协会药事专业委员会][2020年6月]
]

= 出版刊物
#resume-pad[
#resume-subheading[老年慢病患者多重用药风险因素分析][#link("https://doi.org/10.1234/ccp.2022.08.015")[https\:\/\/doi\.org\/10\.1234\/ccp\.2022\.08\.015]][中国临床药学杂志][2022年8月]
- 分析老年慢病患者多重用药现状及潜在风险因素
- 提出以临床药师为主导的用药重整与随访建议
- 为医院优化慢病用药管理流程提供参考
]

= 项目
#resume-pad[
#resume-subheading[抗菌药物合理使用质量改进项目][#link("https://www.rjh.com.cn")[https\:\/\/www\.rjh\.com\.cn]][针对住院患者抗菌药物使用开展专项点评与反馈][2022年1月–2022年12月]
- 建立重点科室抗菌药物使用监测指标与月度反馈机制
- 开展处方点评与病例讨论，促进围手术期预防用药规范化
- 协助完成科室培训，提高抗菌药物合理使用意识
#strong[关键字]：抗菌药物、质量改进、处方点评

#resume-subheading[慢病患者出院用药教育手册][][面向心内科慢病患者编写通俗易懂的出院用药指导材料][2021年3月–2021年9月]
- 结合患者常见问题设计用药教育内容与自测清单
- 覆盖降压药、抗凝药及调脂药的正确服用与注意事项
- 在出院随访中应用，提升患者用药依从性与满意度
#strong[关键字]：用药教育、慢病管理、患者随访
]

= 兴趣爱好
#resume-pad[
#strong[专业阅读]：临床药学、循证医学、药物治疗

#strong[运动]：跑步、羽毛球、徒步
]

= 志愿服务
#resume-pad[
#resume-subheading[社区用药科普志愿者][#link("https://www.shpa.org.cn")[https\:\/\/www\.shpa\.org\.cn]][上海市药学会][2019年3月–2024年12月]
- 参与社区合理用药科普讲座，面向老年人讲解慢病用药注意事项
- 协助编写用药安全宣传资料，提供现场用药咨询
- 参与药学会组织的公益义诊与健康宣教活动
]