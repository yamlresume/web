#set document(
  title: "林冠宇 - 資深土木工程師｜結構設計與工程管理",
  author: "林冠宇",
  keywords: "結構設計, 工程管理, 工程軟體, 永續與防災",
  description: "Résumé of 林冠宇",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine", "Noto Serif CJK TC", "Noto Sans CJK TC", "Songti TC", "PMingLiU", "PingFang TC", "Microsoft JhengHei"),
  size: 10pt,
  lang: "zh", region: "tw", number-type: "lining",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[林冠宇]] #v(-0.2em)

#text(size: 1.44em)[資深土木工程師｜結構設計與工程管理]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 2 2345 6789")[\+886 2 2345 6789] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kuanyu.lin@example.com")[kuanyu\.lin\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.kuanyulin-engineering.tw")[https\:\/\/www\.kuanyulin\-engineering\.tw]

中國臺灣，台北市，台北市，台北市大安區信義路三段 88 號 7 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kuanyu-lin-civil")[kuanyu\-lin\-civil] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M311 196.8l0 81.3c0 2.1-1.6 3.7-3.7 3.7l-13 0c-1.3 0-2.4-.7-3-1.5L254 230 254 278.2c0 2.1-1.6 3.7-3.7 3.7l-13 0c-2.1 0-3.7-1.6-3.7-3.7l0-81.3c0-2.1 1.6-3.7 3.7-3.7l12.9 0c1.1 0 2.4 .6 3 1.6l37.3 50.3 0-48.2c0-2.1 1.6-3.7 3.7-3.7l13 0c2.1-.1 3.8 1.6 3.8 3.5l0 .1zm-93.7-3.7l-13 0c-2.1 0-3.7 1.6-3.7 3.7l0 81.3c0 2.1 1.6 3.7 3.7 3.7l13 0c2.1 0 3.7-1.6 3.7-3.7l0-81.3c0-1.9-1.6-3.7-3.7-3.7zm-31.4 68.1l-35.6 0 0-64.4c0-2.1-1.6-3.7-3.7-3.7l-13 0c-2.1 0-3.7 1.6-3.7 3.7l0 81.3c0 1 .3 1.8 1 2.5 .7 .6 1.5 1 2.5 1l52.2 0c2.1 0 3.7-1.6 3.7-3.7l0-13c0-1.9-1.6-3.7-3.5-3.7l.1 0zm193.7-68.1l-52.3 0c-1.9 0-3.7 1.6-3.7 3.7l0 81.3c0 1.9 1.6 3.7 3.7 3.7l52.2 0c2.1 0 3.7-1.6 3.7-3.7l0-13.1c0-2.1-1.6-3.7-3.7-3.7l-35.5 0 0-13.6 35.5 0c2.1 0 3.7-1.6 3.7-3.7l0-13.1c0-2.1-1.6-3.7-3.7-3.7l-35.5 0 0-13.7 35.5 0c2.1 0 3.7-1.6 3.7-3.7l0-13c-.1-1.9-1.7-3.7-3.7-3.7l.1 0zM512 93.4l0 326c-.1 51.2-42.1 92.7-93.4 92.6l-326 0C41.4 511.9-.1 469.8 0 418.6l0-326C.1 41.4 42.2-.1 93.4 0l326 0c51.2 .1 92.7 42.1 92.6 93.4zM441.6 233.5c0-83.4-83.7-151.3-186.4-151.3S68.8 150.1 68.8 233.5c0 74.7 66.3 137.4 155.9 149.3 21.8 4.7 19.3 12.7 14.4 42.1-.8 4.7-3.8 18.4 16.1 10.1s107.3-63.2 146.5-108.2c27-29.7 39.9-59.8 39.9-93.1l0-.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://line.me/ti/p/~kuanyu.lin")[kuanyu\.lin]
]

= 簡介

#resume-pad[
- 具備十二年以上土木與結構工程經驗，專長於橋梁耐震評估、公共建築結構設計及工程專案管理
- 熟悉從規劃、設計、預算編列到施工監造的完整流程，能有效協調跨領域團隊並控管風險
- 熟練使用 SAP2000、ETABS、MIDAS Civil、Revit 與 AutoCAD Civil 3D 等工程軟體
- 重視工程品質、職安衛與永續發展，擅長以數據分析支援設計決策與生命週期成本評估
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][碩士，土木工程學系結構工程組，成績：4\.1\/4\.3][2010年9月–2012年6月]
- 碩士論文聚焦高震區橋梁耐震補強與生命週期成本分析
- 修習地震工程與有限元素法，建立結構非線性分析能力
- 參與校內外工程案例研討，培養跨領域整合與簡報溝通能力
#strong[課程]：結構動力學、地震工程、鋼筋混凝土設計、有限元素法、橋梁工程、工程專案管理

#resume-subheading[國立成功大學][#link("https://www.ncku.edu.tw")[https\:\/\/www\.ncku\.edu\.tw]][學士，土木工程學系，成績：3\.8\/4\.0][2006年9月–2010年6月]
- 奠定結構、大地與營建管理基礎，並完成多項工程設計課程專題
- 擔任系學會活動幹部，累積團隊協作與活動規劃經驗
#strong[課程]：材料力學、結構學、流體力學、土壤力學、測量學、營建管理
]

= 工作經歷
#resume-pad[
#resume-subheading[資深土木工程師][#link("https://www.hongyuan-engineering.com.tw")[https\:\/\/www\.hongyuan\-engineering\.com\.tw]][宏遠工程顧問股份有限公司][2019年1月至今]
- 負責橋梁、公有建築與公共設施之結構設計、耐震評估及補強方案研擬
- 帶領五人工程團隊完成多項公共工程專案，控管設計進度、預算與交付品質
- 建立 BIM 協作流程，整合結構、機電與建築介面，降低施工衝突與變更設計風險
- 參與投標文件、服務建議書與工程經費估算，協助公司取得多項政府採購案
- 指導初階工程師進行結構分析與圖說審查，提升團隊技術能量
#strong[關鍵字]：橋梁耐震、結構設計、BIM 整合、工程預算、跨領域協調

#resume-subheading[土木工程師][#link("https://www.dayu-construction.com.tw")[https\:\/\/www\.dayu\-construction\.com\.tw]][大域營造股份有限公司][2014年9月–2018年12月]
- 負責施工監造、品質管理與現場進度協調，確保工程依契約與規範執行
- 執行混凝土、鋼筋與基礎工程之查驗，處理施工疑義並追蹤缺失改善
- 編製施工計畫、職安衛文件與工程月報，協助完成多項公共工程驗收
- 與設計顧問、監造單位及分包商協調介面，維持工程品質與工期目標
#strong[關鍵字]：施工監造、品質管理、進度控制、職安衛、現場協調

#resume-subheading[助理工程師][#link("https://www.mountain-engineering.com.tw")[https\:\/\/www\.mountain\-engineering\.com\.tw]][山岳工程顧問有限公司][2012年7月–2014年8月]
- 協助道路、排水與邊坡工程之測量、繪圖、數量計算及預算編製
- 參與現地調查與工程報告撰寫，整理地質、水文與地形資料
- 支援結構分析模型建立與設計圖說校核，累積工程實務基礎
#strong[關鍵字]：測量、繪圖、數量計算、報告撰寫
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：母語、台語流利、技術溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 950、技術文件撰寫、跨國專案溝通])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[結構設計]：高級], [#strong[關鍵字]：鋼筋混凝土設計、鋼結構設計、耐震評估、基礎設計、橋梁工程])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[工程管理]：專家], [#strong[關鍵字]：進度控制、成本估算、契約管理、施工監造、風險管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[工程軟體]：專家], [#strong[關鍵字]：SAP2000、ETABS、MIDAS Civil、Revit、AutoCAD Civil 3D])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[永續與防災]：中級], [#strong[關鍵字]：氣候變遷調適、排水防洪、坡地安全、生命週期評估])
]

= 榮譽
#resume-pad[
#resume-subheading[公共工程金質獎—優等][][行政院公共工程委員會][2021年11月]
因參與橋梁耐震補強專案，於設計整合、施工品質與風險控管表現優異，協助團隊獲得公共工程金質獎優等肯定。

#resume-subheading[年度傑出青年工程師][][中國土木水利工程學會][2020年12月]
表彰在公共工程設計、耐震技術推廣與團隊領導上的傑出表現，並肯定對工程專業社群的貢獻。
]

= 證書
#resume-pad[
#resume-subheading[高考土木工程技師][#link("https://wwwc.moex.gov.tw")[https\:\/\/wwwc\.moex\.gov\.tw]][考選部][2013年3月]

#resume-subheading[公共工程品質管理人員][#link("https://www.pcc.gov.tw")[https\:\/\/www\.pcc\.gov\.tw]][行政院公共工程委員會][2016年8月]

#resume-subheading[國際專案管理師 PMP][#link("https://www.pmi.org/certifications/project-management-pmp")[https\:\/\/www\.pmi\.org\/certifications\/project\-management\-pmp]][Project Management Institute][2019年6月]
]

= 出版刊物
#resume-pad[
#resume-subheading[高震區橋梁耐震補強之生命週期成本分析][#link("https://www.twce.org.tw")[https\:\/\/www\.twce\.org\.tw]][中華民國土木技師公會全國聯合會][2021年12月]
- 比較不同橋梁耐震補強策略之初期成本、維護成本與風險效益
- 提出適用於台灣高震區之生命週期成本評估架構
- 研究成果可作為公共工程優先排序與預算編列之參考
]

= 項目
#resume-pad[
#resume-subheading[淡水河橋梁耐震補強專案][#link("https://www.hongyuan-engineering.com.tw/projects/tamsui-seismic")[https\:\/\/www\.hongyuan\-engineering\.com\.tw\/projects\/tamsui\-seismic]][針對既有橋梁進行耐震評估、補強設計與施工階段技術支援。][2022年1月–2023年12月]
- 完成多座橋梁耐震能力詳細評估，研擬墩柱、基礎與支承補強方案
- 整合交通維持、施工可行性與經費限制，協助業主選定最適補強策略
- 建立 BIM 模型與施工介面檢核流程，減少現場衝突與變更設計
- 專案如期如質完成，並獲公共工程金質獎優等肯定
#strong[關鍵字]：橋梁耐震、補強設計、BIM、公共工程

#resume-subheading[智慧水資源回收中心新建工程][#link("https://www.hongyuan-engineering.com.tw/projects/water-reclamation")[https\:\/\/www\.hongyuan\-engineering\.com\.tw\/projects\/water\-reclamation]][統包新建污水處理與水資源回收設施。][2020年3月–2022年2月]
- 負責結構體設計審查、基礎分析與施工階段技術協調
- 整合製程、機電與土建介面，確保設備安裝與結構安全需求相符
- 協助導入智慧監測與節能設計，提升設施營運效率與永續效益
#strong[關鍵字]：水資源回收、統包工程、結構審查、智慧監測
]

= 興趣愛好
#resume-pad[
#strong[戶外活動]：登山、馬拉松、攝影、露營

#strong[社區服務]：防災教育、工程科普、公益修繕
]

= 志願服務
#resume-pad[
#resume-subheading[防災教育志工][#link("https://www.taiwan-disaster-engineering.org")[https\:\/\/www\.taiwan\-disaster\-engineering\.org]][台灣防災工程學會][2021年1月至今]
- 參與社區防災宣導與校園工程科普活動，提升民眾對坡地安全與防洪設施的認識
- 協助整理災後勘查資料與案例教材，支援學會推廣耐震與防災工程知識
- 提供年輕學子職涯分享，鼓勵投入土木工程與公共建設領域
]