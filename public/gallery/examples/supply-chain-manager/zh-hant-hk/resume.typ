#set document(
  title: "陳嘉朗 - 供應鏈經理｜採購、物流與營運轉型",
  author: "陳嘉朗",
  keywords: "供應鏈策略, 採購管理, 物流與倉儲, 數據與系統, 領導與協作",
  description: "Résumé of 陳嘉朗",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳嘉朗]] #v(-0.2em)

#text(size: 1.44em)[供應鏈經理｜採購、物流與營運轉型]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:chan.kalong@hkexample.com")[chan\.kalong\@hkexample\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chan-kalong.com")[https\:\/\/www\.chan\-kalong\.com]

中國香港，九龍，香港，香港九龍尖沙咀廣東道 30 號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chan-ka-long")[chan\-ka\-long]
]

= 簡介

#resume-pad[
- 具備 10 年以上供應鏈管理經驗，專注零售、電子製造與國際物流領域
- 擅長 S&OP、需求預測、庫存優化、策略採購與 3PL 管理
- 曾帶領跨部門團隊推動 ERP 與數據儀表板落地，提升端到端透明度
- 以數據驅動決策，持續改善成本、交期、品質與供應韌性
- 具備香港、大灣區及東南亞區域協作與供應商談判經驗
]

= 教育背景
#resume-pad[
#resume-subheading[香港科技大學][#link("https://www.ust.hk")[https\:\/\/www\.ust\.hk]][碩士，供應鏈管理，成績：3\.8][2013年9月–2015年6月]
- 主修供應鏈管理，聚焦亞太區採購策略、物流網絡與營運優化
- 以優異成績完成論文，研究香港跨境電商最後一哩配送成本
- 擔任供應鏈學會幹事，籌辦企業參訪與個案競賽
#strong[課程]：全球採購與供應商管理、物流網絡設計、營運分析與決策模型、供應鏈風險管理、企業資源規劃

#resume-subheading[香港中文大學][#link("https://www.cuhk.edu.hk")[https\:\/\/www\.cuhk\.edu\.hk]][學士，工商管理，成績：3\.6][2009年9月–2013年6月]
- 主修工商管理，建立營運、財務與商業分析基礎
- 曾參與本地零售企業庫存流程改善專題
- 獲選為交換生，於新加坡修讀國際物流課程
#strong[課程]：營運管理、統計學、財務管理、市場學、商業法律
]

= 工作經歷
#resume-pad[
#resume-subheading[供應鏈經理][#link("https://www.wagongretail.com")[https\:\/\/www\.wagongretail\.com]][華港零售集團有限公司][2021年1月至今]
- 統籌香港及大灣區逾 120 間門店與電商渠道的供應鏈營運，管理年度採購額逾港幣 8 億元
- 建立 S&OP 與需求預測機制，將缺貨率由 7\.8% 降至 2\.9%，同時減少 18% 安全庫存
- 主導 3PL 與倉儲網絡整合，重組兩個區域配送中心，準時交付率提升至 97\.5%
- 推動 SAP S\/4HANA 與 Power BI 儀表板落地，提升採購、庫存與物流數據透明度
- 帶領 14 人跨部門團隊，涵蓋採購、計劃、倉儲與運輸，建立供應商績效季度評核
#strong[關鍵字]：S&OP、需求預測、庫存優化、3PL 管理、供應商績效

#resume-subheading[高級採購主任][#link("https://www.eastasia-electronics.com")[https\:\/\/www\.eastasia\-electronics\.com]][東亞電子製造有限公司][2017年3月–2020年12月]
- 負責電子元件與結構件策略採購，年度支出約港幣 2\.3 億元，服務華南及東南亞生產基地
- 透過招標、價值工程與供應商整合，三年累計節省採購成本港幣 2,700 萬元
- 建立雙源與備援供應策略，將關鍵物料斷料風險事件減少 40%
- 與研發及品質部門協作新產品導入，確保樣品、認證與量產物料按時到位
- 以 KPI 儀表板管理交期、品質與成本，季度供應商評分覆蓋率達 100%
#strong[關鍵字]：策略採購、成本節省、供應商開發、風險管理、新產品導入

#resume-subheading[物流專員][#link("https://www.xunda-logistics.com")[https\:\/\/www\.xunda\-logistics\.com]][迅達國際物流有限公司][2015年7月–2017年2月]
- 協調海運、空運及本地配送，處理每月逾 450 票進出口貨運
- 優化路線規劃與承運商組合，將本地配送成本降低 12%
- 負責報關文件、Incoterms 條款核對與異常貨件追蹤，維持 98% 客戶回覆時效
- 參與倉庫搬遷項目，協助盤點、庫位規劃與系統資料切換
#strong[關鍵字]：國際物流、報關、路線規劃、Incoterms
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語、商務溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：商務談判、報告撰寫、IELTS 7\.5])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：跨區協作、供應商會議])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[供應鏈策略]：專家], [#strong[關鍵字]：S&OP、需求預測、庫存優化、網絡規劃、營運轉型])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[採購管理]：高級], [#strong[關鍵字]：策略採購、供應商管理、合約談判、成本控制、雙源策略])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[物流與倉儲]：高級], [#strong[關鍵字]：3PL 管理、倉儲優化、運輸管理、Incoterms 2020、最後一哩配送])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[數據與系統]：高級], [#strong[關鍵字]：SAP S\/4HANA、Power BI、SQL、Excel VBA、流程自動化])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[領導與協作]：高級], [#strong[關鍵字]：跨部門協作、團隊領導、變革管理、持份者溝通])
]

= 榮譽
#resume-pad[
#resume-subheading[年度卓越供應鏈獎][][華港零售集團有限公司][2023年12月]
- 表揚在庫存優化與配送網絡整合上的卓越表現
- 帶領團隊將缺貨率降至歷史新低，並提升門店補貨準確度

#resume-subheading[最佳成本優化項目獎][][東亞電子製造有限公司][2019年11月]
- 肯定跨部門採購專案達成年度節省目標的 135%
- 專案建立關鍵物料雙源策略，降低供應中斷風險
]

= 證書
#resume-pad[
#resume-subheading[Certified Supply Chain Professional (CSCP)][#link("https://www.ascm.org/certification")[https\:\/\/www\.ascm\.org\/certification]][ASCM][2018年8月]

#resume-subheading[Lean Six Sigma Green Belt][#link("https://www.hkpc.org")[https\:\/\/www\.hkpc\.org]][香港生產力促進局][2016年5月]
]

= 出版刊物
#resume-pad[
#resume-subheading[粵港澳大灣區跨境冷鏈物流的機遇與挑戰][#link("https://www.hkla.org.hk")[https\:\/\/www\.hkla\.org\.hk]][香港物流協會季刊][2024年3月]
- 分析大灣區冷鏈需求增長與跨境通關痛點
- 提出共同配送與溫控追蹤的實務建議
- 以案例說明香港作為區域冷鏈樞紐的角色
]

= 項目
#resume-pad[
#resume-subheading[亞太區倉儲網絡整合項目][#link("https://www.wagongretail.com/projects/warehouse-network")[https\:\/\/www\.wagongretail\.com\/projects\/warehouse\-network]][整合香港與華南配送中心以提升履約效率][2022年2月–2023年11月]
- 重新規劃區域配送中心角色與庫存佈局，縮短平均配送距離 16%
- 導入統一倉儲 KPI 與每日可視化看板，提升跨倉協同效率
- 與 3PL 重新談判服務水平協議，將訂單準時出貨率提升至 98%
#strong[關鍵字]：倉儲網絡、配送中心、3PL、KPI

#resume-subheading[供應商風險儀表板][#link("https://www.wagongretail.com/projects/supplier-risk")[https\:\/\/www\.wagongretail\.com\/projects\/supplier\-risk]][建立供應商交期、品質與財務風險的視覺化監控][2022年5月–2023年2月]
- 整合 ERP 與問卷資料，定義 12 項供應商風險指標
- 以 Power BI 建立自動警示，讓採購團隊提前處理高風險供應商
- 試行半年內將關鍵物料延遲交貨事件減少 25%
#strong[關鍵字]：供應商風險、Power BI、數據可視化、採購分析
]

= 興趣愛好
#resume-pad[
#strong[供應鏈創新]：數位孿生、區塊鏈溯源、自動化倉儲

#strong[戶外運動]：行山、單車、龍舟
]

= 志願服務
#resume-pad[
#resume-subheading[青年導師][#link("https://www.hkscm.org")[https\:\/\/www\.hkscm\.org]][香港供應鏈管理協會][2019年9月至今]
- 為大專學生提供供應鏈職涯指導與模擬面試
- 協助籌辦年度研討會及企業參訪活動
- 分享採購數字化與供應商風險管理實務
]