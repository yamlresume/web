#set document(
  title: "陈思远 - 资深平面设计师 / 品牌视觉顾问",
  author: "陈思远",
  keywords: "品牌与视觉识别, 平面与排版设计, 数字与动态设计, 印刷与制作",
  description: "Résumé of 陈思远",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陈思远]] #v(-0.2em)

#text(size: 1.44em)[资深平面设计师 \/ 品牌视觉顾问]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+86 138 1764 2098")[\+86 138 1764 2098] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:siyuan.chen@designmail.cn")[siyuan\.chen\@designmail\.cn] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.siyuanchen.design")[https\:\/\/www\.siyuanchen\.design]

中国，上海市，上海，上海市静安区南京西路 1266 号，200040

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 576 512\"><path fill=\"#000000\" d=\"M232 237.2c31.8-15.2 48.4-38.2 48.4-74 0-70.6-52.6-87.8-113.3-87.8l-167.1 0 0 354.4 171.8 0c64.4 0 124.9-30.9 124.9-102.9 0-44.5-21.1-77.4-64.7-89.7zM77.9 135.9l73.1 0c28.1 0 53.4 7.9 53.4 40.5 0 30.1-19.7 42.2-47.5 42.2l-79 0 0-82.7zm83.3 233.7l-83.3 0 0-97.6 84.9 0c34.3 0 56 14.3 56 50.6 0 35.8-25.9 47-57.6 47zM519.7 128.9l-143.7 0 0-34.9 143.7 0 0 34.9zM576 305.2c0-75.9-44.4-139.2-124.9-139.2-78.2 0-131.3 58.8-131.3 135.8 0 79.9 50.3 134.7 131.3 134.7 61.3 0 101-27.6 120.1-86.3l-62.2 0c-6.7 21.9-34.3 33.5-55.7 33.5-41.3 0-63-24.2-63-65.3l185.1 0c.3-4.2 .6-8.7 .6-13.2zM390.4 274c2.3-33.7 24.7-54.8 58.5-54.8 35.4 0 53.2 20.8 56.2 54.8l-114.7 0z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.behance.net/siyuanchen")[siyuanchen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M256 8a248 248 0 1 0 0 496 248 248 0 1 0 0-496zM420 122.4c29.5 36 47.4 82 47.8 132-7-1.5-77-15.7-147.5-6.8-5.8-14-11.2-26.4-18.6-41.6 78.3-32 113.8-77.5 118.3-83.5zM396.4 97.9c-3.8 5.4-35.7 48.3-111 76.5-34.7-63.8-73.2-116.2-79-124 67.2-16.2 138 1.3 190.1 47.5zM165.9 64.6c5.6 7.7 43.4 60.1 78.5 122.5-99.1 26.3-186.4 25.9-195.8 25.8 13.7-65.7 58-120.4 117.3-148.3zM44.2 256.3c0-2.2 0-4.3 .1-6.5 9.3 .2 111.9 1.5 217.7-30.1 6.1 11.9 11.9 23.9 17.2 35.9-76.6 21.6-146.2 83.5-180.5 142.3-33.8-37.6-54.5-87.2-54.5-141.6zM126 423.4c22.1-45.2 82.2-103.6 167.6-132.8 29.7 77.3 42 142.1 45.2 160.6-68.1 29-150 21.1-212.8-27.9zm248.4 8.5c-2.2-12.9-13.4-74.9-41.2-151 66.4-10.6 124.7 6.8 131.9 9.1-9.4 58.9-43.3 109.8-90.8 142z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://dribbble.com/siyuanchen")[siyuanchen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/siyuanchen-design")[siyuanchen\-design]
]

= 简介

#resume-pad[
- 拥有 8 年品牌视觉与平面设计经验，擅长将商业策略转化为清晰、有辨识度的视觉语言
- 精通品牌识别系统、包装设计、活动主视觉与数字媒体设计，具备从概念到落地的完整项目经验
- 熟练使用 Adobe Creative Suite、Figma、Cinema 4D 等工具，熟悉印刷工艺与数字输出规范
- 注重细节与跨团队协作，能够高效管理多项目并行，并持续关注设计趋势与用户体验
]

= 教育背景
#resume-pad[
#resume-subheading[中国美术学院][#link("https://www.caa.edu.cn")[https\:\/\/www\.caa\.edu\.cn]][学士，视觉传达设计，成绩：3\.8\/4\.0][2011年9月–2015年7月]
- 系统学习品牌视觉、字体排印、包装与数字媒体设计，奠定扎实的平面设计基础
- 毕业设计以城市文化品牌为主题，获得院级优秀毕业设计荣誉
- 通过课程项目与工作坊锻炼跨专业协作和提案表达能力
#strong[课程]：品牌识别设计、字体排印学、包装结构与材料、信息可视化设计、广告创意与策划、数字媒体设计、摄影基础、设计史与设计理论
]

= 工作经历
#resume-pad[
#resume-subheading[资深平面设计师][#link("https://www.weijiebrand.com")[https\:\/\/www\.weijiebrand\.com]][上海未界品牌设计有限公司][2019年3月至今]
- 负责品牌识别系统、包装与整合传播物料的创意设计，服务快消、美妆与文化机构客户
- 主导 20 余个品牌升级项目，从策略梳理、视觉概念到完稿输出全程把控设计质量
- 与策略、文案及客户团队紧密协作，参与提案与评审，提升项目交付效率与客户满意度
- 建立团队设计规范与素材库，指导初级设计师并优化内部审稿流程
#strong[关键字]：品牌识别、包装设计、整合传播、设计管理

#resume-subheading[平面设计师][#link("https://www.zhijian-creative.cn")[https\:\/\/www\.zhijian\-creative\.cn]][杭州纸间文化创意有限公司][2015年7月–2019年2月]
- 负责文化展览、出版物与文创产品的视觉设计，完成从版式、插画到印刷跟色的全流程工作
- 参与多个城市文化项目的视觉系统搭建，输出海报、导视、画册与线上宣传物料
- 与编辑、策展人和印刷供应商沟通，确保设计概念在预算与工艺条件下高质量落地
- 作品曾入选本地设计展览，并获客户与观众积极反馈
#strong[关键字]：版式设计、出版物、文创产品、印刷工艺
]

= 语言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母语或双语水平], [#strong[关键字]：普通话、粤语基础])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英语]：完全专业水平], [#strong[关键字]：CET\-6、商务沟通])
]

= 专业技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[品牌与视觉识别]：专家], [#strong[关键字]：品牌策略、标志设计、视觉规范、包装系统])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[平面与排版设计]：高级], [#strong[关键字]：版式设计、字体排印、画册设计、海报设计])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[数字与动态设计]：中级], [#strong[关键字]：Figma、After Effects、Cinema 4D、动效设计])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[印刷与制作]：高级], [#strong[关键字]：印前检查、专色印刷、纸张工艺、供应商沟通])
]

= 荣誉
#resume-pad[
#resume-subheading[亚太品牌视觉设计奖 银奖][][亚太设计协会][2021年11月]
以茶饮品牌“山野间”视觉识别系统获奖，评审认可其在传统意象与现代排版之间的平衡。

#resume-subheading[中国包装创意设计大赛 优秀奖][][中国包装联合会][2018年8月]
凭借文创礼盒包装项目获奖，作品注重可持续材料与开盒体验的结合。
]

= 证书
#resume-pad[
#resume-subheading[Adobe Certified Professional \- Graphic Design & Illustration][#link("https://www.adobe.com/certification.html")[https\:\/\/www\.adobe\.com\/certification\.html]][Adobe][2020年6月]

#resume-subheading[Figma 高级界面设计认证][#link("https://www.figma.com/certification/")[https\:\/\/www\.figma\.com\/certification\/]][Figma][2022年9月]
]

= 出版刊物
#resume-pad[
#resume-subheading[品牌视觉中的东方叙事：从符号到系统][#link("https://www.designmanagementreview.cn/articles/eastern-narrative")[https\:\/\/www\.designmanagementreview\.cn\/articles\/eastern\-narrative]][设计管理评论][2022年4月]
- 探讨传统文化符号在现代品牌识别系统中的转化方法
- 结合茶饮与文创项目案例，分析视觉系统一致性与延展性的平衡
]

= 项目
#resume-pad[
#resume-subheading[山野间茶饮品牌视觉升级][#link("https://www.behance.net/gallery/siyuanchen/shan-yejian")[https\:\/\/www\.behance\.net\/gallery\/siyuanchen\/shan\-yejian]][为新式茶饮品牌打造从标志到包装的完整视觉系统][2021年5月–2021年10月]
- 以山野、茶田与手作温度为核心概念，构建兼具东方气质与现代感的品牌识别
- 完成标志、字体、色彩、插画与包装系统设计，并输出门店物料与线上传播模板
- 项目上线后帮助品牌统一多渠道形象，首月社交媒体曝光提升约 35%
#strong[关键字]：品牌升级、茶饮、包装系统、插画

#resume-subheading[城市漫步文化展主视觉][#link("https://www.zhijian-creative.cn/projects/citywalk")[https\:\/\/www\.zhijian\-creative\.cn\/projects\/citywalk]][为城市文化展览设计主视觉与导视系统][2018年3月–2018年6月]
- 以街道纹理与步行路线为灵感，设计展览主海报、邀请函、导视与数字宣传物料
- 协调印刷与搭建供应商，确保大幅面输出与现场导视的视觉一致性
- 展览期间吸引超过 1\.2 万名观众参观，主视觉获得主办方年度优秀项目奖
#strong[关键字]：展览设计、主视觉、导视系统、文化项目
]

= 兴趣爱好
#resume-pad[
#strong[摄影]：街头摄影、胶片、建筑光影

#strong[手作与材料]：装帧、纸张样本、丝网印刷

#strong[城市文化]：展览、独立出版、咖啡文化
]

= 志愿服务
#resume-pad[
#resume-subheading[视觉设计志愿者][#link("https://www.designforgood.org.cn")[https\:\/\/www\.designforgood\.org\.cn]][上海设计公益联盟][2020年1月至今]
- 为社区文化活动和公益展览提供海报、手册与线上宣传设计支持
- 参与设计工作坊，帮助非营利组织提升基础视觉表达能力
- 与不同背景的志愿者协作，持续推动设计在社会议题中的实际应用
]