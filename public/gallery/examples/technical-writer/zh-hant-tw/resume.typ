#set document(
  title: "林雅婷 - 資深技術文件工程師｜API 與開發者文件專家",
  author: "林雅婷",
  keywords: "技術寫作, 文件工具鏈, 資訊架構, 本地化",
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

#text(size: 1.44em)[資深技術文件工程師｜API 與開發者文件專家]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 912 345 678")[\+886 912 345 678] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yating.lin@docslab.tw")[yating\.lin\@docslab\.tw] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://yatinglin.dev")[https\:\/\/yatinglin\.dev]

中國臺灣，台北市，台北市，台北市大安區復興南路一段 123 號 5 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yatinglin-tw")[yatinglin\-tw] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/yatinglin-docs")[yatinglin\-docs]
]

= 簡介

#resume-pad[
- 8 年技術寫作經驗，專注於 API 參考文件、開發者指南與產品教學內容。
- 擅長將複雜工程概念轉化為清晰、可維護的繁體中文文件，並建立文件品質標準。
- 熟悉 docs\-as\-code 流程，能與工程、產品與本地化團隊協作交付多語文件。
- 具備資訊架構、術語管理與內容策略規劃能力，持續改善開發者體驗。
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw/")[https\:\/\/www\.ntu\.edu\.tw\/]][學士，圖書資訊學系，成績：3\.9\/4\.0][2010年9月–2014年6月]
- 主修資訊組織與使用者研究，奠定文件分類、檢索與資訊架構基礎。
- 選修技術寫作與編輯課程，完成 API 教學文件與使用者手冊專題。
- 擔任系上刊物編輯，負責採訪、撰稿與版面校對。
#strong[課程]：資訊組織、使用者研究、技術寫作與編輯、資料庫系統、網頁資訊架構、多媒體內容設計
]

= 工作經歷
#resume-pad[
#resume-subheading[資深技術文件工程師][#link("https://www.cloudwise.com.tw")[https\:\/\/www\.cloudwise\.com\.tw]][雲端智慧科技股份有限公司][2021年3月至今]
- 主導開發者文件平台改版，重整 API 參考文件、快速入門與錯誤碼說明，提升文件搜尋命中率 35%。
- 建立 OpenAPI 規格驅動的文件流程，讓工程師提交規格後自動產生參考文件雛形。
- 與產品、工程與支援團隊合作，規劃版本更新說明與遷移指南，降低客服重複問題。
- 制定繁體中文文件風格指南與術語表，培訓 3 位兼職文件編輯。
#strong[關鍵字]：API 文件、開發者體驗、OpenAPI、Docs\-as\-code、資訊架構

#resume-subheading[技術文件工程師][#link("https://www.mobilepay-tech.tw")[https\:\/\/www\.mobilepay\-tech\.tw]][行動支付科技股份有限公司][2017年7月–2021年2月]
- 撰寫商戶端與開發者端文件，涵蓋支付 API、Webhook、對帳流程與 SDK 整合指南。
- 將既有 Word 文件遷移至 Git 與 Markdown 架構，建立版本控制與審閱流程。
- 與本地化團隊協作維護繁體中文、英文與日文文件，確保術語一致。
- 分析客服工單與文件搜尋紀錄，優先補強高頻問題與常見錯誤排除步驟。
#strong[關鍵字]：支付 API、Webhook、SDK 文件、版本控制、本地化

#resume-subheading[文件專員][#link("https://www.feiteng-consulting.tw")[https\:\/\/www\.feiteng\-consulting\.tw]][飛騰軟體顧問股份有限公司][2014年9月–2017年6月]
- 負責企業軟體使用者手冊、教育訓練教材與線上說明中心內容。
- 與導入顧問合作訪談客戶流程，將操作步驟轉化為圖文教學。
- 維護文件範本與截圖資產，改善跨專案文件交付效率。
#strong[關鍵字]：使用者手冊、教育訓練、線上說明、文件範本
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：繁體中文母語、技術文件撰寫])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 950、英語技術編輯])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[日語]：初級水平], [#strong[關鍵字]：JLPT N3])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[技術寫作]：專家], [#strong[關鍵字]：API 參考文件、使用者手冊、教學指南、編輯審閱])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[文件工具鏈]：高級], [#strong[關鍵字]：Markdown、Git、Sphinx、MkDocs、Docusaurus、OpenAPI])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[資訊架構]：高級], [#strong[關鍵字]：內容策略、術語管理、搜尋優化、文件導覽])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[本地化]：中級], [#strong[關鍵字]：Crowdin、繁體中文在地化、多語術語一致、翻譯審閱])
]

= 榮譽
#resume-pad[
#resume-subheading[年度傑出技術文件獎][][台灣技術傳播學會][2023年12月]
表彰在 API 文件品質、文件流程自動化與開發者體驗改善上的卓越貢獻。
]

= 證書
#resume-pad[
#resume-subheading[Google 技術寫作專業證書][#link("https://developers.google.com/tech-writing")[https\:\/\/developers\.google\.com\/tech\-writing]][Google][2022年3月]

#resume-subheading[OpenAPI 文件實作證書][#link("https://www.openapis.org/")[https\:\/\/www\.openapis\.org\/]][OpenAPI Initiative][2021年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[API 文件設計模式：從規格到可維護的開發者文件][#link("https://techdoc.tw/articles/api-doc-patterns")[https\:\/\/techdoc\.tw\/articles\/api\-doc\-patterns]][TechDoc Taiwan][2024年5月]
- 探討 OpenAPI 規格驅動的文件產生流程與版本策略。
- 分享術語表、範例程式碼與錯誤碼說明的撰寫原則。
]

= 引薦
#resume-pad[
#resume-subheading[陳志豪][前任產品經理][chihao\.chen\@cloudwise\.com\.tw][\+886 2 2345 6789]
林雅婷能將複雜的 API 與系統流程轉化為清晰文件，並主動協調工程與產品團隊，是推動文件品質提升的關鍵角色。
]

= 項目
#resume-pad[
#resume-subheading[開發者文件入口網站改版][#link("https://docs.cloudwise.com.tw")[https\:\/\/docs\.cloudwise\.com\.tw]][重整開發者文件入口網站與 API 參考文件架構][2022年1月–2023年11月]
- 重新設計資訊架構與導覽，讓開發者能在 3 次點擊內找到主要 API 資源。
- 導入 OpenAPI 自動產生參考文件，減少手動維護落差。
- 建立文件貢獻指南與審閱檢查表，提升跨團隊協作效率。
#strong[關鍵字]：資訊架構、OpenAPI、文件平台

#resume-subheading[繁體中文技術術語表][#link("https://github.com/yatinglin-docs/zh-tw-glossary")[https\:\/\/github\.com\/yatinglin\-docs\/zh\-tw\-glossary]][建立跨產品一致的繁體中文技術術語與風格指南][2020年3月–2021年8月]
- 彙整 500 組以上 API、支付與雲端服務術語的繁體中文譯法。
- 制定用語選擇、範例格式與錯誤訊息撰寫規則。
- 與本地化團隊合作導入術語檢查流程。
#strong[關鍵字]：術語管理、風格指南、本地化

#resume-subheading[開發者快速入門指南][#link("https://docs.cloudwise.com.tw/quickstart")[https\:\/\/docs\.cloudwise\.com\.tw\/quickstart]][為新加入的開發者設計端到端整合教學][2023年6月–2023年12月]
- 以任務導向結構規劃註冊、驗證、API 呼叫與錯誤排除步驟。
- 加入可複製的程式碼範例與 Postman 集合。
- 上線後將首次整合完成時間縮短 25%。
#strong[關鍵字]：快速入門、程式碼範例、開發者體驗
]

= 興趣愛好
#resume-pad[
#strong[閱讀與寫作]：科普閱讀、散文寫作、編輯校對

#strong[戶外活動]：登山、健行、攝影

#strong[開源社群]：文件貢獻、社群共筆
]

= 志願服務
#resume-pad[
#resume-subheading[文件義工與講者][#link("https://www.tw-stc.org/")[https\:\/\/www\.tw\-stc\.org\/]][台灣技術傳播學會][2019年1月–2023年12月]
- 參與技術寫作工作坊，分享 API 文件與 docs\-as\-code 實務。
- 協助審閱社群成員的作品集與履歷，提供文件結構與寫作建議。
- 擔任年度研討會文件組義工，負責議程資料校對。
]