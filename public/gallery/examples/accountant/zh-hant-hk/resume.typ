#set document(
  title: "陳家豪 - 資深會計師 | 香港註冊會計師",
  author: "陳家豪",
  keywords: "財務會計, 稅務, 審計與內控, 會計軟件",
  description: "Résumé of 陳家豪",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳家豪]] #v(-0.2em)

#text(size: 1.44em)[資深會計師 | 香港註冊會計師]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:kaho.chan@example.com")[kaho\.chan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.kahochan-cpa.com")[https\:\/\/www\.kahochan\-cpa\.com]

中國香港，香港島，香港，香港中環德輔道中88號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kahochan-cpa")[kahochan\-cpa] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@kahochan-cpa")[kahochan\-cpa]
]

= 簡介

#resume-pad[
- 擁有超過8年會計及財務報告經驗，專注於香港財務報告準則（HKFRS）及稅務合規
- 擅長編製合併財務報表、管理報告及預算分析，熟悉審計流程與內部控制
- 熟練操作SAP、Oracle及QuickBooks等會計系統，具備高級Excel數據分析能力
- 持有香港會計師公會（HKICPA）執業資格，工作細心、具責任感，能獨立處理全盤賬目
]

= 教育背景
#resume-pad[
#resume-subheading[香港理工大學][#link("https://www.polyu.edu.hk")[https\:\/\/www\.polyu\.edu\.hk]][學士，會計學，成績：3\.7\/4\.0][2012年9月–2016年6月]
- 主修會計學，成績優異，連續三年獲列入院長嘉許名單
- 完成畢業論文「香港中小企業稅務筹划策略」並獲A級評分
- 曾任會計系學生會財務秘書，負責管理系會預算及財務報告
#strong[課程]：財務會計、管理會計、審計學、稅務法規、公司治理、財務管理、商業法律、資訊系統審計
]

= 工作經歷
#resume-pad[
#resume-subheading[高級會計師][#link("https://www.hangshuncpa.com.hk")[https\:\/\/www\.hangshuncpa\.com\.hk]][恒信會計師事務所有限公司][2020年1月至今]
- 負責為超過30間中小企業及上市公司客戶編製月度及年度財務報表，確保符合HKFRS及公司條例要求
- 領導3人團隊完成審計項目，規劃審計程序、評估內部控制及編寫審計報告
- 處理利得稅報稅表、雇主報稅表及個人入息稅申報，並與稅務局溝通解決稅務爭議
- 協助客戶完成香港首次公開招股（IPO）前的財務盡職調查及財務報表重組
- 培訓初級會計師及實習生，提升團隊專業水平及工作效率
#strong[關鍵字]：財務報告、審計、稅務申報、HKFRS、團隊管理

#resume-subheading[會計師][#link("https://www.chunwaigroup.com.hk")[https\:\/\/www\.chunwaigroup\.com\.hk]][駿威集團有限公司][2016年7月–2019年12月]
- 負責集團旗下5間附屬公司的全盤會計賬目，包括應收應付、總賬及銀行對賬
- 編製每月管理報告、預算差異分析及現金流量預測，供管理層決策使用
- 協助年度審計工作，準備審計所需文件及回答審計師查詢
- 參與ERP系統（SAP）升級項目，負責會計模組的數據遷移及用戶驗收測試
- 處理季度利得稅暫繳稅及年度報稅事宜
#strong[關鍵字]：全盤會計、管理報告、SAP、預算分析、審計協調
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、商業書寫])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：流利溝通])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[財務會計]：專家], [#strong[關鍵字]：財務報表編製、合併報表、HKFRS、管理會計、預算編製])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[稅務]：高級], [#strong[關鍵字]：利得稅、薪俸稅、稅務筹划、稅務局溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[審計與內控]：高級], [#strong[關鍵字]：審計程序、內部控制、風險評估、盡職調查])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[會計軟件]：專家], [#strong[關鍵字]：SAP、Oracle、QuickBooks、Excel、Xero])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳員工][][恒信會計師事務所有限公司][2022年12月]
表揚在大型審計項目中的卓越領導及客戶滿意度表現。

#resume-subheading[院長嘉許名單][][香港理工大學][2015年6月]
連續三年獲學術成績優異嘉許，以表彰在會計學課程中的卓越學術表現。
]

= 證書
#resume-pad[
#resume-subheading[香港註冊會計師 (CPA)][#link("https://www.hkicpa.org.hk")[https\:\/\/www\.hkicpa\.org\.hk]][香港會計師公會 (HKICPA)][2019年3月]

#resume-subheading[特許公認會計師 (ACCA)][#link("https://www.accaglobal.com")[https\:\/\/www\.accaglobal\.com]][ACCA][2017年12月]

#resume-subheading[註冊內部審計師 (CIA)][#link("https://www.theiia.org")[https\:\/\/www\.theiia\.org]][The Institute of Internal Auditors][2021年6月]
]

= 項目
#resume-pad[
#resume-subheading[SAP ERP 會計模組升級項目][#link("https://www.chunwaigroup.com.hk/projects/sap-upgrade")[https\:\/\/www\.chunwaigroup\.com\.hk\/projects\/sap\-upgrade]][集團ERP系統會計模組升級及數據遷移][2018年3月–2018年11月]
- 負責協調會計部門與IT團隊，定義新系統的會計流程及報表需求
- 完成總賬、應收應付及固定資產模組的數據遷移及驗證
- 設計用戶培訓教材並主持超過20場培訓工作坊
- 項目成功上線，月結時間縮短30%
#strong[關鍵字]：ERP、SAP、數據遷移、流程優化
]

= 興趣愛好
#resume-pad[
#strong[專業發展]：稅務講座、會計準則更新、財務科技

#strong[戶外活動]：行山、跑步、攝影
]

= 志願服務
#resume-pad[
#resume-subheading[義務財務顧問][#link("https://www.hkicpa.org.hk")[https\:\/\/www\.hkicpa\.org\.hk]][香港會計師公會青年會員委員會][2021年9月至今]
- 為非牟利機構提供義務財務諮詢及預算編製指導
- 參與籌辦「理財教育日」社區活動，向中小學生推廣基礎理財知識
- 協助委員會審閱年度財務報告及活動預算
]