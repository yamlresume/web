#set document(
  title: "陳偉明 - 資深招聘顧問 | 科技與金融人才招募",
  author: "陳偉明",
  keywords: "人才招募, 客戶與市場洞察, 人力資源科技, 溝通與影響力",
  description: "Résumé of 陳偉明",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳偉明]] #v(-0.2em)

#text(size: 1.44em)[資深招聘顧問 | 科技與金融人才招募]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:waiming.chan@talentbridgehk.com")[waiming\.chan\@talentbridgehk\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.talentbridgehk.com/consultants/waiming-chan")[https\:\/\/www\.talentbridgehk\.com\/consultants\/waiming\-chan]

中國香港，香港島，香港，中環皇后大道中 88 號 18 樓

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chanwaiming")[chanwaiming] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@chanwaiming")[chanwaiming]
]

= 簡介

#resume-pad[
具備十年以上科技與金融行業招聘經驗，專注於中高層人才搜尋、僱主品牌及人才市場分析。

- 熟悉香港、大灣區及亞太區人才市場，能獨立管理由需求分析至入職跟進的完整招聘流程
- 擅長運用數據分析及人才地圖，為客戶制定具競爭力的人才策略
- 重視候選人體驗與長期關係，累積超過 500 位專業人士網絡
]

= 教育背景
#resume-pad[
#resume-subheading[香港中文大學][#link("https://www.cuhk.edu.hk")[https\:\/\/www\.cuhk\.edu\.hk]][碩士，人力資源管理，成績：3\.8][2012年9月–2014年6月]
- 主修人力資源管理，深入研究人才策略、組織發展及薪酬制度設計
- 透過案例分析及企業項目，建立以數據支援人力資源決策的能力
- 畢業論文探討金融業人才留任因素，獲學院嘉許
#strong[課程]：策略人力資源管理、組織行為與領導力、薪酬與績效管理、人才分析與人力規劃、僱傭法與合規

#resume-subheading[香港大學][#link("https://www.hku.hk")[https\:\/\/www\.hku\.hk]][學士，心理學，成績：3\.6][2008年9月–2011年6月]
- 建立心理學研究及行為分析基礎，有助理解候選人動機與團隊適配度
- 曾參與校內職業輔導計劃，協助同學規劃實習及求職方向
#strong[課程]：社會心理學、認知心理學、研究方法與統計、組織心理學、消費者行為
]

= 工作經歷
#resume-pad[
#resume-subheading[資深招聘顧問][#link("https://www.boshengcareers.com.hk")[https\:\/\/www\.boshengcareers\.com\.hk]][博盛人才顧問有限公司][2020年1月至今]
- 帶領三人招聘團隊，專責科技、金融及專業服務行業的中高層職位
- 與客戶管理層合作界定人才需求，設計搜尋策略及面試評估框架
- 每年完成超過 40 個中高層職位，候選人首年留任率達 92%
- 建立亞太區人才地圖及候選人資料庫，縮短平均招聘週期 25%
- 培訓初級顧問，制定標準化候選人體驗流程
#strong[關鍵字]：高管搜尋、人才策略、客戶管理、團隊領導、招聘流程優化

#resume-subheading[招聘顧問][#link("https://www.universalhr.com.hk")[https\:\/\/www\.universalhr\.com\.hk]][寰宇人力資源顧問][2015年3月–2019年12月]
- 負責香港及華南地區的科技及金融職位招聘，涵蓋產品、工程、風險及合規領域
- 主動發掘被動候選人，透過市場研究及人脈網絡建立人才管道
- 協助客戶優化職位描述及面試流程，提升 offer 接受率至 85%
- 定期向客戶匯報市場薪酬趨勢及人才供需分析
#strong[關鍵字]：人才搜尋、市場研究、薪酬分析、候選人評估、科技招聘

#resume-subheading[人力資源助理][#link("https://www.junfengfinancial.com.hk")[https\:\/\/www\.junfengfinancial\.com\.hk]][駿豐金融集團][2014年7月–2015年2月]
- 支援招聘行政工作，包括職位刊登、面試安排及候選人資料整理
- 協助校園招聘活動及實習生計劃，處理超過 300 份申請
- 維護人力資源系統資料，確保招聘紀錄準確及合規
#strong[關鍵字]：招聘行政、校園招聘、人力資源系統
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 8\.0、商業寫作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：普通話水平測試二級甲等])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[人才招募]：專家], [#strong[關鍵字]：全流程招聘、高管搜尋、被動候選人發掘、人才盤點、薪酬談判])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[客戶與市場洞察]：高級], [#strong[關鍵字]：客戶關係管理、市場薪酬分析、人才地圖、僱主品牌、需求分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[人力資源科技]：高級], [#strong[關鍵字]：申請人追蹤系統、人才搜尋平台、數據儀表板、客戶關係管理、招聘分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[溝通與影響力]：專家], [#strong[關鍵字]：跨文化溝通、談判技巧、公開演講、導師指導])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳招聘顧問][][香港人力資源管理學會][2021年11月]
表揚在科技及金融行業中高層招聘的卓越表現，以及對候選人體驗和客戶服務的持續投入。
]

= 證書
#resume-pad[
#resume-subheading[全球人力資源專業人士認證 (GPHR)][#link("https://www.hrci.org/certifications")[https\:\/\/www\.hrci\.org\/certifications]][人力資源認證協會][2018年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[科技人才招聘的五大趨勢][#link("https://www.hkhrjournal.com/insights/tech-talent-trends")[https\:\/\/www\.hkhrjournal\.com\/insights\/tech\-talent\-trends]][香港人力資源雜誌][2023年3月]
- 分析香港科技人才市場的供需變化及薪酬走勢
- 探討混合辦公、技能導向招聘及僱主品牌對人才吸引力的影響
- 提出企業建立長期人才管道的實務建議
]

= 引薦
#resume-pad[
#resume-subheading[李美玲][博盛人才顧問有限公司 董事總經理][mlee\@boshengcareers\.com\.hk][\+852 9876 5432]
陳偉明具備出色的客戶洞察及人才判斷能力，能有效帶領團隊交付高質量招聘項目，是值得信賴的招聘夥伴。
]

= 項目
#resume-pad[
#resume-subheading[粵港澳大灣區人才庫建置計劃][#link("https://www.boshengcareers.com.hk/projects/gba-talent-pool")[https\:\/\/www\.boshengcareers\.com\.hk\/projects\/gba\-talent\-pool]][建立跨區域候選人資料庫，支援科技及金融客戶的長期招聘需求][2022年2月–2022年11月]
- 統籌大灣區六個城市的候選人 mapping，覆蓋軟件工程、數據及風險管理職能
- 設計候選人標籤及評分機制，提升職位與人才配對效率
- 與客戶人力資源團隊定期檢視人才庫健康度及招聘轉化率
- 項目完成後，客戶平均招聘週期縮短 20%
#strong[關鍵字]：大灣區、人才地圖、資料庫建置、招聘分析
]

= 興趣愛好
#resume-pad[
#strong[運動]：馬拉松、游泳、遠足

#strong[攝影]：紀實攝影、城市景觀
]

= 志願服務
#resume-pad[
#resume-subheading[職涯規劃導師][#link("https://www.hkfyg.org.hk")[https\:\/\/www\.hkfyg\.org\.hk]][香港青年協會][2017年9月至今]
- 為大專生及初職青年提供履歷指導、模擬面試及職涯規劃建議
- 協助舉辦行業分享會及招聘工作坊，每年服務超過 100 名青年
- 與社工及企業義工合作，設計針對基層青年的職場準備活動
]