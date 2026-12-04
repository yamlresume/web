#set document(
  title: "林冠宇 - 資深供應鏈經理 | 需求規劃與物流轉型",
  author: "林冠宇",
  keywords: "供應鏈規劃, 採購與供應商管理, 物流與倉儲, 數據分析與系統, 領導與跨部門協作",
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

#text(size: 1.44em)[資深供應鏈經理 | 需求規劃與物流轉型]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 912 345 678")[\+886 912 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kuanyu.lin@outlook.com")[kuanyu\.lin\@outlook\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.kuanyulin.tw")[https\:\/\/www\.kuanyulin\.tw]

中國臺灣，信義區，台北市，松高路88號12樓，110

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kuanyu-lin")[kuanyu\-lin] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/kuanyulin")[kuanyulin]
]

= 簡介

#resume-pad[
- 擁有 10 年以上供應鏈管理經驗，專精需求預測、S&OP、採購與物流配送優化。
- 曾帶領跨國團隊完成 ERP 與 APS 系統導入，將庫存周轉率提升 28%，缺貨率降低至 2% 以下。
- 擅長以數據分析驅動決策，熟悉 SAP、Power BI、Python 與進階 Excel。
- 具備跨部門溝通與供應商談判能力，能在高變動環境中平衡成本、服務與風險。
]

= 教育背景
#resume-pad[
#resume-subheading[國立政治大學][#link("https://www.nccu.edu.tw")[https\:\/\/www\.nccu\.edu\.tw]][學士，企業管理學系，成績：3\.9\/4\.0][2005年9月–2009年6月]
- 主修企業管理，並選修供應鏈管理與商業數據分析相關課程。
- 透過專題研究建立需求預測、流程改善與成本分析基礎。
- 擔任系學會活動幹部，累積跨組協作與專案執行經驗。
#strong[課程]：統計學、作業管理、供應鏈管理、財務管理、資訊管理、國際貿易實務、管理科學、商業數據分析
]

= 工作經歷
#resume-pad[
#resume-subheading[供應鏈經理][#link("https://www.smartchain-tech.tw")[https\:\/\/www\.smartchain\-tech\.tw]][台灣智鏈科技股份有限公司][2020年1月至今]
- 帶領 8 人供應鏈團隊，負責需求規劃、採購、倉儲與進出口作業。
- 建立月度 S&OP 流程，整合業務、製造與採購預測，將預測準確率提升 18%。
- 主导 ERP 與 APS 系統導入，串接訂單、庫存與產能資料，縮短排程作業時間 35%。
- 重整供應商分級與交期管理機制，降低關鍵物料缺料風險並改善現金流。
- 與財務及營運團隊協作，年度物流與倉儲成本降低 12%。
#strong[關鍵字]：S&OP、需求預測、庫存優化、ERP 導入、供應商管理

#resume-subheading[資深供應鏈專員][#link("https://www.hongya-logistics.com.tw")[https\:\/\/www\.hongya\-logistics\.com\.tw]][宏亞國際物流股份有限公司][2015年3月–2019年12月]
- 負責亞太區倉儲網路規劃與運輸配送優化，服務電子零件與消費性產品客戶。
- 分析各倉庫吞吐量與運輸成本，提出網路重整方案，每年節省約新台幣 1,200 萬元。
- 建立供應商交期與異常追蹤看板，將延遲交貨案件降低 25%。
- 協調報關行、承運商與海外倉庫，確保進出口作業符合法規與時效要求。
#strong[關鍵字]：倉儲網路、運輸優化、進出口作業、成本分析、交期管理

#resume-subheading[採購專員][#link("https://www.dafong-electronics.com.tw")[https\:\/\/www\.dafong\-electronics\.com\.tw]][大豐電子股份有限公司][2009年7月–2015年2月]
- 負責電子零組件與包裝材料採購，管理 60 餘家國內外供應商。
- 執行詢價、比價與合約談判，透過集中採購與替代料評估降低採購成本 9%。
- 與研發及品保團隊合作處理供應商異常，建立來料品質與交期改善紀錄。
- 協助導入採購電子化作業，提升請購與訂單處理效率。
#strong[關鍵字]：策略採購、合約談判、替代料評估、供應商評鑑、成本控制
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：母語、商業書信])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 920、跨國會議])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日語]：有限工作水平], [#strong[關鍵字]：JLPT N3])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[供應鏈規劃]：專家], [#strong[關鍵字]：S&OP、需求預測、庫存優化、產能規劃、主生產排程])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[採購與供應商管理]：高級], [#strong[關鍵字]：策略採購、合約談判、供應商評鑑、風險管理、成本控制])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[物流與倉儲]：高級], [#strong[關鍵字]：倉儲管理、運輸規劃、進出口作業、冷鏈物流、配送優化])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數據分析與系統]：高級], [#strong[關鍵字]：SAP、Power BI、Python、SQL、進階 Excel])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[領導與跨部門協作]：專家], [#strong[關鍵字]：團隊領導、跨部門溝通、變革管理、專案管理、教練指導])
]

= 榮譽
#resume-pad[
#resume-subheading[年度供應鏈卓越獎][][台灣智鏈科技股份有限公司][2023年11月]
- 表揚在 S&OP 流程建置、庫存優化與跨部門協作上的卓越貢獻。
- 專案成果使庫存周轉率提升 28%，並有效降低缺貨與呆滯料風險。

#resume-subheading[最佳流程改善獎][][宏亞國際物流股份有限公司][2018年12月]
- 肯定亞太倉儲網路重整專案在成本控制與服務效率上的顯著改善。
- 透過數據分析與跨單位協調，建立可複製的物流優化方法。
]

= 證書
#resume-pad[
#resume-subheading[CSCP 供應鏈專業認證][#link("https://www.ascm.org/credentials/certifications/cscp/")[https\:\/\/www\.ascm\.org\/credentials\/certifications\/cscp\/]][APICS][2018年8月]

#resume-subheading[PMP 國際專案管理師][#link("https://www.pmi.org/certifications/project-management-pmp")[https\:\/\/www\.pmi\.org\/certifications\/project\-management\-pmp]][國際專案管理學會][2021年5月]
]

= 出版刊物
#resume-pad[
#resume-subheading[以預測分析優化台灣電子業庫存策略][#link("https://www.logistics-monthly.tw/articles/predictive-inventory")[https\:\/\/www\.logistics\-monthly\.tw\/articles\/predictive\-inventory]][現代物流管理月刊][2022年3月]
- 探討需求預測模型如何應用於電子零組件庫存管理。
- 提出結合 S&OP 與數據視覺化的實務做法，協助企業降低缺貨與超儲風險。

#resume-subheading[供應鏈韌性下的供應商分級管理][#link("https://www.industry-review.tw/articles/supplier-segmentation")[https\:\/\/www\.industry\-review\.tw\/articles\/supplier\-segmentation]][產業管理評論][2021年9月]
- 分析供應商分級管理在風險控管與交期穩定上的關鍵角色。
- 提供製造業建立供應商績效指標與備援機制的參考架構。
]

= 項目
#resume-pad[
#resume-subheading[供應鏈數位轉型專案][#link("https://www.smartchain-tech.tw/projects/sc-digital")[https\:\/\/www\.smartchain\-tech\.tw\/projects\/sc\-digital]][導入 APS 與 Power BI 戰情室，整合需求、採購與庫存資料。][2021年1月–2022年12月]
- 主導需求、採購、倉儲與製造資料整合，建立單一供應鏈數據來源。
- 導入 APS 排程與 Power BI 管理看板，提升排程透明度與異常反應速度。
- 專案上線後，排程作業時間縮短 35%，庫存周轉率提升 28%。
#strong[關鍵字]：數位轉型、APS、Power BI、流程優化

#resume-subheading[亞太倉儲網路重整][#link("https://www.hongya-logistics.com.tw/projects/apac-warehouse")[https\:\/\/www\.hongya\-logistics\.com\.tw\/projects\/apac\-warehouse]][重新規劃亞太區 6 個倉庫與運輸路線，降低整體物流成本。][2017年3月–2018年11月]
- 分析各倉庫吞吐量、服務水準與運輸成本，提出倉庫整併與路線調整方案。
- 協調客戶、承運商與海外營運團隊，分階段完成搬遷與作業移轉。
- 每年節省約新台幣 1,200 萬元物流成本，並維持訂單準時交付率。
#strong[關鍵字]：倉儲網路、運輸優化、成本降低
]

= 興趣愛好
#resume-pad[
#strong[戶外運動]：登山、馬拉松、自行車

#strong[閱讀]：供應鏈管理、商業策略、歷史

#strong[語言學習]：日文、英文
]

= 志願服務
#resume-pad[
#resume-subheading[產業講師][#link("https://www.tsca.org.tw")[https\:\/\/www\.tsca\.org\.tw]][台灣供應鏈管理協會][2021年3月至今]
- 定期分享 S&OP、庫存管理與供應鏈數位轉型實務案例。
- 協助協會規劃專業工作坊，促進產業經驗交流。

#resume-subheading[物流志工][#link("https://www.hopecare.org.tw")[https\:\/\/www\.hopecare\.org\.tw]][天下希望關懷協會][2016年1月–2019年12月]
- 協助物資整理、分類與配送安排，支援偏鄉關懷活動。
- 運用物流規劃經驗改善物資調度流程，提升配送效率。
]