#set document(
  title: "林彥廷 - 資深商業律師 | 跨國併購與爭議解決",
  author: "林彥廷",
  keywords: "公司法與併購, 爭議解決, 智慧財產與勞動法, 法律科技與流程優化",
  description: "Résumé of 林彥廷",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[林彥廷]] #v(-0.2em)

#text(size: 1.44em)[資深商業律師 | 跨國併購與爭議解決]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 2 2708 1234")[\+886 2 2708 1234] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yanting.lin@chenghan-law.tw")[yanting\.lin\@chenghan\-law\.tw] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chenghan-law.tw/team/yanting-lin")[https\:\/\/www\.chenghan\-law\.tw\/team\/yanting\-lin]

中國臺灣，台北市，台北市，台北市大安區仁愛路四段 25 號 8 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yanting-lin-legal")[yanting\-lin\-legal] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@yantinglinlegal")[yantinglinlegal]
]

= 簡介

#resume-pad[
- 具備十五年以上商業法律實務經驗，專注於跨國併購、公司治理、契約談判與商事爭議解決
- 曾主辦多起跨國企業在台投資、股權交易與合資案件，熟悉跨境交易架構與盡職調查流程
- 擅長以商業思維整合法律風險分析，協助董事會與經營團隊制定可執行的決策方案
- 具備中英文雙語談判與文件撰寫能力，能有效協調國內外律師、會計師與財務顧問團隊
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][碩士，法律學系碩士班，成績：3\.9\/4\.0][2011年9月–2015年6月]
- 碩士論文以跨國併購中的少數股東保護為題，結合理論與實務案例分析
- 擔任法律服務社團幹部，參與校內外商事法規研討與模擬仲裁競賽
- 具備扎實的公司法、證券交易法與國際經貿法基礎
#strong[課程]：跨國併購專題、國際商事仲裁、公司法專題研究、證券交易法、智慧財產權法、比較契約法

#resume-subheading[國立政治大學][#link("https://www.nccu.edu.tw")[https\:\/\/www\.nccu\.edu\.tw]][學士，法律學系，成績：3\.8\/4\.0][2007年9月–2011年6月]
- 主修法律學，選修企業管理與國際貿易相關課程
- 曾參與法律服務隊，協助民眾進行基礎法律諮詢
]

= 工作經歷
#resume-pad[
#resume-subheading[資深律師][#link("https://www.chenghan-law.tw")[https\:\/\/www\.chenghan\-law\.tw]][正翰法律事務所][2020年1月至今]
- 主辦跨國併購、股權交易與合資案件，負責交易架構設計、盡職調查、契約起草與談判
- 協助上市公司與家族企業推動公司治理制度、董事會運作及法令遵循專案
- 代表客戶處理商事訴訟與仲裁，包括股東爭議、經銷契約與工程履約爭議
- 帶領三人律師團隊，負責案件分工、品質控管與年輕律師培訓
- 定期為新創企業與中小企業提供契約風險管理與募資法律諮詢
#strong[關鍵字]：跨國併購、公司治理、契約審閱、爭議解決、新創輔導

#resume-subheading[律師][#link("https://www.global-law.tw")[https\:\/\/www\.global\-law\.tw]][寰宇國際法律事務所][2015年7月–2019年12月]
- 處理國內外企業之投資申請、技術合作與經銷代理契約，累積完整交易支援經驗
- 參與多起跨境併購案件之盡職調查與交易文件製作，協調國外律師與財務顧問
- 協助客戶進行勞動契約、員工獎酬與營業秘密保護制度之規劃
- 代表客戶出席調解與仲裁程序，並撰寫書狀、法律意見書與談判備忘錄
#strong[關鍵字]：跨境投資、盡職調查、勞動法、營業秘密、商事仲裁
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：律師高考及格、母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 950、IELTS 8\.0])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[公司法與併購]：專家], [#strong[關鍵字]：跨國併購、股權交易、公司治理、盡職調查、合資架構])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[爭議解決]：高級], [#strong[關鍵字]：商事訴訟、仲裁、調解、股東爭議、契約爭議])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[智慧財產與勞動法]：高級], [#strong[關鍵字]：營業秘密、技術授權、勞動契約、員工獎酬])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[法律科技與流程優化]：中級], [#strong[關鍵字]：契約自動化、法律資料分析、專案管理])
]

= 榮譽
#resume-pad[
#resume-subheading[傑出青年律師獎][][台北律師公會][2022年12月]
表彰於商事法律服務、專業著作與公益法律服務上具傑出表現之青年律師。
]

= 證書
#resume-pad[
#resume-subheading[中華民國律師高考及格證書][#link("https://wwwc.moex.gov.tw")[https\:\/\/wwwc\.moex\.gov\.tw]][考選部][2015年12月]

#resume-subheading[專利代理人資格][#link("https://www.tipo.gov.tw")[https\:\/\/www\.tipo\.gov\.tw]][經濟部智慧財產局][2018年8月]
]

= 出版刊物
#resume-pad[
#resume-subheading[跨國併購盡職調查中的資料治理實務][#link("https://www.taiwanlawreview.com/articles/data-governance-ma")[https\:\/\/www\.taiwanlawreview\.com\/articles\/data\-governance\-ma]][台灣法學雜誌][2023年3月]
探討跨境併購交易中個人資料、營業秘密與數位資產之盡職調查重點，並提出實務檢核清單。
]

= 項目
#resume-pad[
#resume-subheading[契約風險智慧檢核平台][#link("https://legaltech.tw/contract-risk-check")[https\:\/\/legaltech\.tw\/contract\-risk\-check]][以規則引擎輔助中小企業快速檢視常見契約風險的文字平台][2022年1月–2023年12月]
- 與法律科技團隊合作設計契約風險分類與檢核規則，涵蓋保密、違約、終止與管轄條款
- 建立標準化法律意見模板，降低中小企業審閱日常商業契約的時間與成本
- 負責法律內容驗證、使用者回饋分析與律師端工作流程設計
#strong[關鍵字]：法律科技、契約審閱、風險管理
]

= 興趣愛好
#resume-pad[
#strong[戶外運動]：馬拉松、登山、游泳

#strong[閱讀]：法律史、傳記、經濟學
]

= 志願服務
#resume-pad[
#resume-subheading[義務律師][#link("https://www.laf.org.tw")[https\:\/\/www\.laf\.org\.tw]][財團法人法律扶助基金會][2018年1月至今]
- 定期提供弱勢民眾法律諮詢與訴訟扶助，協助處理勞動、租賃與債務清理案件
- 參與校園法治教育活動，向青少年講解契約責任與網路法律風險
- 協助基金會審閱公益團體合作契約，提供法令遵循建議
]