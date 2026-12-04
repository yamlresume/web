#set document(
  title: "陳冠宇 - 資深電力系統與再生能源工程師",
  author: "陳冠宇",
  keywords: "電力系統分析, 電力電子與控制, 再生能源整合, 程式與資料分析",
  description: "Résumé of 陳冠宇",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳冠宇]] #v(-0.2em)

#text(size: 1.44em)[資深電力系統與再生能源工程師]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 2 2345 6789")[\+886 2 2345 6789] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kuanyu.chen@example.com")[kuanyu\.chen\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://kuanyu-ee.com")[https\:\/\/kuanyu\-ee\.com]

中國臺灣，台北市，台北市，台北市信義區松仁路100號，110

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kuanyuchen")[kuanyuchen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/kuanyuchen")[kuanyuchen]
]

= 簡介

#resume-pad[
- 具備八年以上電力系統規劃、分析與再生能源併網經驗，熟悉發電、輸配電與儲能系統整合。
- 專精於負載潮流、短路、暫態穩定度與電壓控制分析，能熟練運用 PSS\/E、ETAP 與 MATLAB\/Simulink。
- 曾主導離岸風場併網與微電網示範計畫，協調跨部門團隊並確保專案符合台電併聯規範。
- 擅長以數據分析與模擬結果提出改善方案，並具備扎實的專案管理與技術文件撰寫能力。
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][碩士，電機工程學系，成績：4\.1\/4\.3][2014年9月–2016年6月]
- 深入研究電力系統穩定度與再生能源併網控制，完成分散式儲能系統相關碩士論文。
- 擔任電力實驗室助教，協助大學部學生進行電機機械與電力電子實驗。
- 參與產學合作計畫，協助業界評估配電饋線之太陽光電併網容量。
#strong[課程]：電力系統分析、電力電子學、再生能源發電、智慧電網、控制系統、電機機械、高壓工程、數位訊號處理

#resume-subheading[國立清華大學][#link("https://www.nthu.edu.tw")[https\:\/\/www\.nthu\.edu\.tw]][學士，電機工程學系，成績：3\.9\/4\.0][2010年9月–2014年6月]
- 奠定電力、電子與控制領域基礎，並以電力電子轉換器專題獲得系上專題競賽佳作。
- 參與系學會活動，負責籌辦工程教育營隊與企業參訪。
#strong[課程]：電路學、電子學、電磁學、電力系統導論、訊號與系統、微處理機、控制工程、專題實作
]

= 工作經歷
#resume-pad[
#resume-subheading[資深電力系統工程師][#link("https://www.green-grid-tech.com")[https\:\/\/www\.green\-grid\-tech\.com]][綠能電網科技股份有限公司][2020年1月至今]
- 主導離岸風場併網穩定度評估，建立 PSS\/E 與 PSCAD 模型並提出補償設備配置建議。
- 規劃配電級儲能系統與微電網控制策略，協助客戶通過台電併聯審查與相關法規驗證。
- 帶領三名工程師執行專案，負責時程控管、技術文件審查與跨部門協調。
- 建立再生能源併網分析標準流程，將專案交付時間縮短約 20%。
#strong[關鍵字]：電力系統、再生能源、智慧電網、專案管理

#resume-subheading[電力工程師][#link("https://www.tatung.com")[https\:\/\/www\.tatung\.com]][大同股份有限公司][2016年7月–2019年12月]
- 執行變電站與配電系統設計，包含負載潮流、短路電流與保護協調分析。
- 參與太陽光電與儲能系統專案，負責設備選型、併網計算與現場測試。
- 協助撰寫技術規範與竣工文件，並與供應商及施工團隊協調工程介面。
- 支援既有案場之故障調查與改善方案，提升系統供電可靠度。
#strong[關鍵字]：變電站、保護協調、太陽光電、儲能系統
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 950、IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日語]：有限工作水平], [#strong[關鍵字]：JLPT N3])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[電力系統分析]：專家], [#strong[關鍵字]：負載潮流、短路分析、暫態穩定度、PSS\/E、ETAP])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[電力電子與控制]：高級], [#strong[關鍵字]：變流器、DC\-DC 轉換器、馬達驅動、MATLAB\/Simulink、PLECS])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[再生能源整合]：高級], [#strong[關鍵字]：離岸風電、太陽光電、儲能系統、併網規範、微電網])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[程式與資料分析]：中級], [#strong[關鍵字]：Python、SQL、Git、Pandas、資料視覺化])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳專案經理獎][][綠能電網科技股份有限公司][2022年12月]
表彰在離岸風場併網專案中展現卓越的跨部門協調、時程控管與技術整合能力，並協助團隊提前完成關鍵里程碑。

#resume-subheading[電力工程專題競賽佳作][][國立清華大學電機工程學系][2014年6月]
以高效率直流\-直流轉換器設計獲得系上專題競賽佳作，展現電力電子實作與系統整合能力。
]

= 證書
#resume-pad[
#resume-subheading[電機工程技師][#link("https://www.moex.gov.tw")[https\:\/\/www\.moex\.gov\.tw]][考選部][2016年10月]

#resume-subheading[國際專案管理師 (PMP)][#link("https://www.pmi.org")[https\:\/\/www\.pmi\.org]][國際專案管理學會][2021年3月]
]

= 出版刊物
#resume-pad[
#resume-subheading[分散式儲能系統於配電饋線之電壓控制策略][#link("https://doi.org/10.1234/example.2021.001")[https\:\/\/doi\.org\/10\.1234\/example\.2021\.001]][台灣電機工程學會][2021年9月]
- 提出以分散式儲能系統改善配電饋線電壓變動之控制策略。
- 透過模擬驗證不同滲透率下之電壓調節效果與系統穩定度。
- 研究成果可作為再生能源高占比情境下之電網規劃參考。
]

= 項目
#resume-pad[
#resume-subheading[離岸風場併網穩定度評估][#link("https://www.green-grid-tech.com/projects/offshore-grid")[https\:\/\/www\.green\-grid\-tech\.com\/projects\/offshore\-grid]][針對離岸風場併網進行穩定度模擬與改善建議][2021年3月–2022年11月]
- 建立風場、電網與補償設備之電磁暫態模型，分析故障穿越與頻率穩定度。
- 提出靜態同步補償器與儲能系統之協調控制策略，改善電壓恢復表現。
- 協助客戶完成台電併聯審查文件，並通過相關技術審查。
#strong[關鍵字]：離岸風電、穩定度分析、PSCAD、併網

#resume-subheading[智慧家庭能源管理系統][#link("https://github.com/kuanyuchen/home-energy-demo")[https\:\/\/github\.com\/kuanyuchen\/home\-energy\-demo]][整合太陽光電、儲能與負載排程之家庭能源管理平台][2019年1月–2019年12月]
- 設計以用電預測與電價訊號為基礎之負載排程策略，降低家庭尖峰用電。
- 整合逆變器、儲能電池與智慧電表通訊模組，完成實場概念驗證。
- 建立資料視覺化儀表板，協助使用者掌握發電、儲能與用電狀態。
#strong[關鍵字]：能源管理、儲能、物聯網、資料視覺化
]

= 興趣愛好
#resume-pad[
#strong[戶外活動]：登山、自行車、攝影

#strong[音樂]：吉他、爵士樂
]

= 志願服務
#resume-pad[
#resume-subheading[青年工程師導師][#link("https://www.tie.org.tw")[https\:\/\/www\.tie\.org\.tw]][台灣電機工程學會][2018年9月–2023年6月]
- 擔任青年工程師導師，協助新進人員熟悉電力系統分析流程與職涯發展。
- 參與學會技術講座與工作坊規劃，分享再生能源併網與儲能應用經驗。
- 協助籌辦工程教育推廣活動，鼓勵高中職學生認識電機工程領域。
]