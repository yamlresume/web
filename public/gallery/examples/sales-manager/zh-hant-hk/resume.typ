#set document(
  title: "陳嘉文 - 資深銷售經理 | 企業客戶拓展與團隊領導",
  author: "陳嘉文",
  keywords: "銷售策略與業務拓展, 客戶關係管理, 團隊領導與培訓, 數據分析與報告",
  description: "Résumé of 陳嘉文",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 1.5cm, right: 1.5cm),
  // page numbers are hidden by default
)

#set text(
  font: ("Libertinus Serif", "Linux Libertine", "Noto Serif CJK HK", "Noto Sans CJK HK", "Noto Serif CJK TC", "Noto Sans CJK TC", "Songti TC", "PMingLiU", "PingFang HK", "PingFang TC", "Microsoft JhengHei"),
  size: 10pt,
  lang: "zh", region: "hk", number-type: "lining",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳嘉文]] #v(-0.2em)

#text(size: 1.44em)[資深銷售經理 | 企業客戶拓展與團隊領導]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:chankaman.sales@example.com")[chankaman\.sales\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chankaman-sales.com")[https\:\/\/www\.chankaman\-sales\.com]

中國香港，香港島，香港，香港中環皇后大道中99號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chan-ka-man-sales")[chan\-ka\-man\-sales]
]

= 簡介

#resume-pad[
- 具備 10 年 B2B 銷售經驗，專注企業客戶開發、渠道管理及銷售團隊領導
- 曾帶領 8 人銷售團隊，連續三年超額完成年度收入目標
- 擅長建立高層客戶關係，推動複雜方案銷售與長期續約
- 熟悉香港及大灣區市場，能以粵語、英語及普通話進行商務談判
]

= 教育背景
#resume-pad[
#resume-subheading[香港中文大學][#link("https://www.cuhk.edu.hk")[https\:\/\/www\.cuhk\.edu\.hk]][學士，工商管理學士（市場學），成績：3\.6\/4\.0][2011\-09\-01–2015\-06\-30]
- 主修市場學，成績優異，連續兩年獲院長嘉許名單
- 擔任市場學學會幹事，籌辦企業參訪與招聘活動
- 畢業專題研究香港中小企數碼營銷採用策略
#strong[課程]：市場營銷管理、消費者行為、商業談判、銷售渠道管理、財務會計、商業數據分析
]

= 工作經歷
#resume-pad[
#resume-subheading[銷售經理][#link("https://www.excellence-solutions.hk")[https\:\/\/www\.excellence\-solutions\.hk]][香港卓越企業方案有限公司][2021\-04\-01至今]
- 領導 8 人企業銷售團隊，負責香港及大灣區客戶拓展
- 制定年度銷售策略與配額，連續三年超額完成收入目標 110% 至 125%
- 建立高層客戶關係，成功簽下 12 個百萬級企業方案
- 與產品、交付及市場團隊協作，縮短銷售週期 18%
- 推行 CRM 銷售流程與每週預測機制，提升管道透明度
#strong[關鍵字]：企業銷售、團隊領導、收入增長、客戶關係

#resume-subheading[高級銷售主任][][華信科技顧問有限公司][2018\-01\-01–2021\-03\-31]
- 負責金融及零售行業客戶，年均新簽合約額達 1,200 萬港元
- 開發 30 多個新企業客戶，並維持 92% 客戶續約率
- 與方案顧問合作進行需求分析、提案簡報及合約談判
- 獲亞太區銷售卓越獎，表揚年度新客戶增長表現
#strong[關鍵字]：新客戶開發、方案銷售、合約談判、續約管理

#resume-subheading[銷售主任][][駿達商業服務有限公司][2015\-07\-01–2017\-12\-31]
- 管理中小企客戶組合，推廣商業服務與年度訂閱方案
- 透過電話開發、展會及轉介建立銷售管道，季度達標率 105%
- 整理客戶需求與市場反饋，協助優化產品定價與服務包裝
- 連續兩年獲部門最佳新晉銷售表現獎
#strong[關鍵字]：中小企銷售、管道開發、客戶維護、市場反饋
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語、粵語商業溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、商業簡報、合約談判])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：普通話商業會話、跨境客戶溝通])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[銷售策略與業務拓展]：專家], [#strong[關鍵字]：企業客戶開發、銷售管道管理、市場拓展、收入預測、商機管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[客戶關係管理]：高級], [#strong[關鍵字]：關鍵客戶管理、客戶成功、續約談判、客戶生命週期、CRM 系統])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[團隊領導與培訓]：高級], [#strong[關鍵字]：銷售團隊管理、績效輔導、招聘與培訓、目標設定、跨部門協作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數據分析與報告]：中級], [#strong[關鍵字]：Power BI、Excel 樞紐分析、銷售儀表板、預測分析、市場洞察])
]

= 榮譽
#resume-pad[
#resume-subheading[年度傑出銷售經理][][香港卓越企業方案有限公司][2023\-11\-15]
表揚全年收入增長、團隊達標率及客戶滿意度均為部門第一。

#resume-subheading[亞太區銷售卓越獎][][華信科技顧問有限公司][2020\-02\-20]
表彰在新客戶開發及年度銷售增長方面的卓越表現。
]

= 證書
#resume-pad[
#resume-subheading[Salesforce 銷售雲認證][#link("https://trailhead.salesforce.com/credentials")[https\:\/\/trailhead\.salesforce\.com\/credentials]][Salesforce][2021\-09\-01]

#resume-subheading[Google 數據分析專業證書][#link("https://grow.google/certificates/data-analytics/")[https\:\/\/grow\.google\/certificates\/data\-analytics\/]][Google][2022\-05\-01]
]

= 出版刊物
#resume-pad[
#resume-subheading[大灣區 B2B 銷售數碼化實務指南][#link("https://www.hkma.org.hk")[https\:\/\/www\.hkma\.org\.hk]][香港管理專業協會][2023\-06\-01]
- 分析大灣區企業客戶的採購行為與數碼渠道趨勢
- 提出銷售管道、CRM 數據與客戶成功團隊的整合框架
- 獲選為管理專業協會年度參考讀物
]

= 項目
#resume-pad[
#resume-subheading[大灣區企業客戶拓展計劃][][針對大灣區製造與物流企業的年度銷售拓展計劃][2022\-01\-01–2022\-12\-31]
- 建立 60 個目標客戶名單，完成 24 個高層拜訪
- 與市場團隊策劃三場行業研討會，帶來 18 個合格商機
- 年內簽下 6 個新企業客戶，合同總值超過 800 萬港元
#strong[關鍵字]：大灣區、企業拓展、行業研討會

#resume-subheading[CRM 銷售流程數碼化][][重整銷售管道、預測與客戶跟進流程的內部項目][2021\-07\-01–2022\-03\-31]
- 設計銷售階段與必填欄位，統一團隊管道管理標準
- 建立每週銷售預測與轉化率儀表板，提升管理透明度
- 項目完成後，銷售週期平均縮短 18%，預測準確率提升至 85%
#strong[關鍵字]：CRM、銷售流程、數據儀表板
]

= 興趣愛好
#resume-pad[
#strong[運動]：網球、高爾夫球、遠足

#strong[專業社群]：香港銷售及市場學會、商業閱讀、行業研討會
]

= 志願服務
#resume-pad[
#resume-subheading[商業導師][#link("https://www.jcihk.org")[https\:\/\/www\.jcihk\.org]][香港青年商會][2019\-09\-01–2024\-06\-30]
- 為本地初創及中小企提供銷售策略與客戶開發指導
- 籌辦四屆商業提案工作坊，累計服務超過 120 位青年創業者
- 協助機構建立導師配對與成效評估流程
]