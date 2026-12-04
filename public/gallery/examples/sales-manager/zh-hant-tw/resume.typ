#set document(
  title: "陳志豪 - 資深業務經理 | B2B 企業解決方案",
  author: "陳志豪",
  keywords: "銷售策略, 客戶關係管理, 團隊領導, 談判技巧, 數據分析",
  description: "Résumé of 陳志豪",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳志豪]] #v(-0.2em)

#text(size: 1.44em)[資深業務經理 | B2B 企業解決方案]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 912 345 678")[\+886 912 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:chihhao.chen@example.com")[chihhao\.chen\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chihhao-chen.com")[https\:\/\/www\.chihhao\-chen\.com]

中國臺灣，台北市，台北市，台北市信義區松仁路100號，110

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chihhao-chen")[chihhao\-chen] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M459.4 151.7c.3 4.5 .3 9.1 .3 13.6 0 138.7-105.6 298.6-298.6 298.6-59.5 0-114.7-17.2-161.1-47.1 8.4 1 16.6 1.3 25.3 1.3 49.1 0 94.2-16.6 130.3-44.8-46.1-1-84.8-31.2-98.1-72.8 6.5 1 13 1.6 19.8 1.6 9.4 0 18.8-1.3 27.6-3.6-48.1-9.7-84.1-52-84.1-103l0-1.3c14 7.8 30.2 12.7 47.4 13.3-28.3-18.8-46.8-51-46.8-87.4 0-19.5 5.2-37.4 14.3-53 51.7 63.7 129.3 105.3 216.4 109.8-1.6-7.8-2.6-15.9-2.6-24 0-57.8 46.8-104.9 104.9-104.9 30.2 0 57.5 12.7 76.7 33.1 23.7-4.5 46.5-13.3 66.6-25.3-7.8 24.4-24.4 44.8-46.1 57.8 21.1-2.3 41.6-8.1 60.4-16.2-14.3 20.8-32.2 39.3-52.6 54.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://twitter.com/chihhao_chen")[chihhao\_chen]
]

= 簡介

#resume-pad[
具備 10 年以上 B2B 業務開發與團隊管理經驗的業務經理，專精於科技與軟體解決方案銷售。擅長制定市場策略、領導業務團隊達成營收目標，並建立長期客戶夥伴關係。

- 曾帶領 12 人業務團隊，連續三年達成 120% 以上業績目標
- 精通客戶關係管理（CRM）與銷售流程優化，提升成交率 35%
- 擅長跨部門協作，與產品、行銷及技術團隊緊密合作，推動解決方案落地
- 具備卓越的談判技巧與商業敏銳度，成功簽下多家 Fortune 500 客戶
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][學士，企業管理學系，成績：3\.9\/4\.0][2008年9月–2012年6月]
- 主修企業管理，副修國際貿易
- 畢業專題研究「台灣科技業 B2B 銷售模式之轉型」
- 曾獲書卷獎兩次，並擔任系學會公關長
#strong[課程]：行銷管理、財務管理、組織行為、策略管理、商業分析、消費者行為
]

= 工作經歷
#resume-pad[
#resume-subheading[業務經理][#link("https://www.twcloudtech.com")[https\:\/\/www\.twcloudtech\.com]][台灣雲端科技股份有限公司][2020年1月至今]
- 領導 12 人業務團隊，負責企業級 SaaS 解決方案銷售
- 制定年度業務策略與目標，連續三年達成 120% 以上業績
- 開發新市場與通路，成功拓展製造業與金融業客戶群
- 優化銷售流程與 CRM 系統，提升團隊效率與成交率 35%
- 與產品及行銷團隊協作，推動新產品上市與市場定位
#strong[關鍵字]：B2B銷售、團隊領導、客戶關係管理、業績成長、市場開發

#resume-subheading[資深業務專員][#link("https://www.zhihui-info.com")[https\:\/\/www\.zhihui\-info\.com]][智匯資訊股份有限公司][2015年7月–2019年12月]
- 負責大中華區企業客戶開發與維護，年度業績達 8,000 萬元
- 成功簽下 20 家以上中大型企業客戶，包括多家上市櫃公司
- 協助推動解決方案銷售，提升客戶續約率至 90%
- 指導新進業務專員，協助團隊達成季度目標
#strong[關鍵字]：企業客戶開發、解決方案銷售、客戶續約、大中華區

#resume-subheading[業務專員][#link("https://www.hongyuan-trade.com")[https\:\/\/www\.hongyuan\-trade\.com]][宏遠貿易有限公司][2012年7月–2015年6月]
- 負責國內外客戶訂單處理與業務推廣
- 開發 50 家以上新客戶，提升年度營收 25%
- 參與國際商展，拓展東南亞市場
#strong[關鍵字]：業務推廣、客戶開發、國際貿易
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：母語或雙語水平], [#strong[關鍵字]：母語、商業溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 950、商務談判、國際業務])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[銷售策略]：專家], [#strong[關鍵字]：B2B銷售、市場分析、競爭策略、目標設定])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[客戶關係管理]：專家], [#strong[關鍵字]：CRM、客戶維繫、客戶開發、滿意度管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[團隊領導]：高級], [#strong[關鍵字]：團隊激勵、績效管理、人才培育、跨部門協作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[談判技巧]：高級], [#strong[關鍵字]：商業談判、合約協商、價格策略])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數據分析]：中級], [#strong[關鍵字]：Excel、Salesforce、Tableau、銷售預測])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳業務經理][][台灣雲端科技股份有限公司][2022年12月]
表揚帶領團隊連續三年超標達成業績目標，並成功拓展新市場。

#resume-subheading[業務卓越獎][][智匯資訊股份有限公司][2019年1月]
年度業績排名第一，客戶續約率達 95%。
]

= 證書
#resume-pad[
#resume-subheading[國際專案管理師 (PMP)][#link("https://www.pmi.org/certifications/project-management-pmp")[https\:\/\/www\.pmi\.org\/certifications\/project\-management\-pmp]][Project Management Institute][2021年3月]

#resume-subheading[銷售管理認證][#link("https://www.roccoc.org.tw")[https\:\/\/www\.roccoc\.org\.tw]][台灣商業總會][2018年6月]
]

= 出版刊物
#resume-pad[
#resume-subheading[B2B 銷售數位轉型：從流程優化到客戶體驗][#link("https://www.businessweekly.com.tw")[https\:\/\/www\.businessweekly\.com\.tw]][商業周刊][2023年8月]
探討科技業如何透過 CRM 與數據分析提升銷售效率，並分享實務案例。
]

= 項目
#resume-pad[
#resume-subheading[CRM 系統導入與銷售流程優化][#link("https://www.twcloudtech.com/crm-project")[https\:\/\/www\.twcloudtech\.com\/crm\-project]][帶領團隊導入 Salesforce CRM，重新設計銷售流程。][2021年3月–2021年9月]
- 主導需求訪談與流程盤點，定義 15 項關鍵銷售指標
- 協同 IT 部門完成系統客製化與資料遷移
- 培訓 30 位業務同仁，提升系統使用率至 95%
- 導入後成交率提升 25%，平均銷售週期縮短 20%
#strong[關鍵字]：CRM、銷售流程、數位轉型
]

= 興趣愛好
#resume-pad[
#strong[高爾夫球]：休閒運動、商務聯誼

#strong[閱讀]：商業管理、歷史傳記

#strong[旅行]：文化探索、美食體驗
]

= 志願服務
#resume-pad[
#resume-subheading[理事][#link("https://www.tsma.org.tw")[https\:\/\/www\.tsma\.org\.tw]][台灣業務與行銷協會][2022年1月至今]
- 擔任理事，參與協會年度策略規劃與活動籌辦
- 主辦「B2B 銷售趨勢論壇」，吸引 200 位業界人士參與
- 協助建立青年業務人才培育計畫
]