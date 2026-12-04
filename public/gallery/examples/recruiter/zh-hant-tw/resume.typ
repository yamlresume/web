#set document(
  title: "林雅婷 - 資深招募顧問｜科技與消費產業人才招募",
  author: "林雅婷",
  keywords: "人才招募, 面談與評估, 雇主品牌, 人力資源數據分析",
  description: "Résumé of 林雅婷",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[林雅婷]] #v(-0.2em)

#text(size: 1.44em)[資深招募顧問｜科技與消費產業人才招募]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 912 345 678")[\+886 912 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yating.lin@example.com")[yating\.lin\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.yatinglin.tw")[https\:\/\/www\.yatinglin\.tw]

中國臺灣，台灣，台北市，台北市信義區松仁路 88 號，110

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yatinglin")[yatinglin] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@yatinglin")[yatinglin]
]

= 簡介

#resume-pad[
- 具備 8 年以上科技與消費產業招募經驗，專精於工程、產品與行銷職能。
- 擅長從職務分析、人才搜尋、結構化面談到錄取與入職的端到端招募流程。
- 以數據追蹤招募漏斗與候選人體驗，曾將平均招募週期縮短 30%。
- 熟悉台灣勞動法規與多元招募管道，能與跨國團隊及用人主管高效協作。
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][學士，心理學系，成績：3\.8\/4\.0][2012年9月–2016年6月]
- 主修心理學並選修人力資源管理與組織行為課程，建立人才評估與職場行為分析基礎。
- 擔任系學會活動組成員，規劃兩場超過 200 人參與的職涯講座。
- 畢業專題研究面談結構對候選人評估一致性的影響。
#strong[課程]：普通心理學、社會心理學、心理測驗、組織行為、人力資源管理、統計學
]

= 工作經歷
#resume-pad[
#resume-subheading[資深招募顧問][#link("https://www.talentark.com.tw")[https\:\/\/www\.talentark\.com\.tw]][人才方舟顧問股份有限公司][2021年3月至今]
- 負責年度 60\+ 個科技與產品職缺，涵蓋後端、資料、產品經理與 UX 設計。
- 建立結構化面談題庫與評分卡，提升面談一致性與錄取品質。
- 與用人主管共同進行職務需求釐清，將職缺描述重新改寫後提升 45% 投遞量。
- 導入招募 CRM 與每週漏斗儀表板，讓關鍵職缺平均到職時間縮短 28%。
- 規劃雇主品牌內容與技術社群活動，累積超過 2,000 名潛在候選人。
#strong[關鍵字]：科技人才招募、結構化面談、招募數據分析、雇主品牌、候選人體驗

#resume-subheading[招募專員][#link("https://www.farviewtech.com.tw")[https\:\/\/www\.farviewtech\.com\.tw]][遠景科技股份有限公司][2018年7月–2021年2月]
- 支援消費性電子與電商團隊，年度處理超過 40 個正職與約聘職缺。
- 開發並維護人才庫，透過主動搜尋與推薦管道提升面談安排率。
- 協調面試排程、核薪與錄取通知，確保候選人獲得順暢體驗。
- 與人資同事合作優化新人報到流程，將報到前流失率降低 15%。
#strong[關鍵字]：人才庫管理、面試排程、核薪作業、新人報到

#resume-subheading[人力資源助理][#link("https://www.aptalent.com.tw")[https\:\/\/www\.aptalent\.com\.tw]][亞太人才管理顧問][2016年7月–2018年6月]
- 協助招募顧問進行履歷篩選、電話初談與面試安排。
- 維護候選人資料庫與招募報表，確保資訊準確與即時更新。
- 支援校園徵才與說明會活動，累積超過 500 份學生履歷。
#strong[關鍵字]：履歷篩選、電話初談、招募報表、校園徵才
]

= 語言
#resume-pad[
#strong[中文]：母語或雙語水平

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 920、商業簡報])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日語]：有限工作水平], [#strong[關鍵字]：JLPT N3])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[人才招募]：專家], [#strong[關鍵字]：職務分析、主動搜尋、人才庫經營、招募漏斗管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[面談與評估]：專家], [#strong[關鍵字]：結構化面談、評分卡設計、候選人評估、用人主管協作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[雇主品牌]：高級], [#strong[關鍵字]：招募內容企劃、社群招募、校園徵才、候選人體驗])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[人力資源數據分析]：高級], [#strong[關鍵字]：招募報表、漏斗指標、Excel、Power BI])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳招募顧問][][人才方舟顧問股份有限公司][2023年12月]
- 表揚年度內完成 58 個關鍵職缺，且候選人與用人主管滿意度均達 90% 以上。
- 主導校園徵才專案，協助公司首次進入三所重點大學的徵才排行榜。
]

= 證書
#resume-pad[
#resume-subheading[就業服務乙級技術士][#link("https://www.wdasec.gov.tw")[https\:\/\/www\.wdasec\.gov\.tw]][勞動部勞動力發展署][2019年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[從候選人體驗出發的招募流程設計][#link("https://www.hrweekly.tw/article/candidate-experience")[https\:\/\/www\.hrweekly\.tw\/article\/candidate\-experience]][HR 人資小週末][2022年5月]
- 分享如何以候選人旅程地圖找出招募流程中的斷點。
- 提出面試通知、回饋與入職溝通的標準化建議。
- 文章獲超過 3,000 次閱讀與多家人資社群轉載。
]

= 項目
#resume-pad[
#resume-subheading[校園徵才與雇主品牌計畫][#link("https://www.talentark.com.tw/campus")[https\:\/\/www\.talentark\.com\.tw\/campus]][串聯校園說明會、技術工作坊與實習招募的整合專案。][2022年9月–2022年12月]
- 規劃三場校園說明會與兩場技術工作坊，吸引超過 600 名學生參與。
- 建立實習生人才庫與後續追蹤機制，實習轉正率提升至 35%。
- 與行銷團隊合作製作職涯內容，提升社群互動率 50%。
#strong[關鍵字]：校園徵才、雇主品牌、實習計畫、人才庫
]

= 興趣愛好
#resume-pad[
#strong[運動]：馬拉松、瑜珈、登山

#strong[閱讀]：商業管理、心理學、傳記

#strong[社群]：人資社群、職涯分享
]

= 志願服務
#resume-pad[
#resume-subheading[職涯諮詢志工][#link("https://www.tycd.org.tw")[https\:\/\/www\.tycd\.org\.tw]][台灣青年職涯發展協會][2020年1月至今]
- 每月提供青年一對一履歷健檢與模擬面談，累積服務超過 120 人次。
- 協助辦理職涯講座與企業參訪，串聯學校與產業資源。
- 以招募專業回饋協會課程設計，提升活動參與率。
]