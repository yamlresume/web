#set document(
  title: "林雅婷 - 資深會計師｜財務報表與稅務規劃",
  author: "林雅婷",
  keywords: "財務會計, 稅務與法規, 系統與工具, 審計與內控",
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

#text(size: 1.44em)[資深會計師｜財務報表與稅務規劃]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 2 2345 6789")[\+886 2 2345 6789] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yating.lin.cpa@gmail.com")[yating\.lin\.cpa\@gmail\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.yatinglin-cpa.tw")[https\:\/\/www\.yatinglin\-cpa\.tw]

中國臺灣，大安區，台北市，台北市大安區信義路四段 123 號 5 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yating-lin-cpa")[yating\-lin\-cpa] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@yatinglin-accounting")[yatinglin\-accounting]
]

= 簡介

#resume-pad[
具備八年以上財務會計與稅務申報經驗，熟悉台灣會計準則、IFRS 及營利事業所得稅申報流程。

- 擅長月度結帳、財務報表編製與差異分析，能獨立完成管理層報告
- 熟悉 ERP 系統與 Excel 自動化，提升結帳效率並降低錯誤率
- 具備跨部門溝通與稅務稽核應對經驗，能協助企業健全內控制度
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][碩士，會計學研究所，成績：4\.0\/4\.0][2014年9月–2016年6月]
- 專研財務會計與審計理論，並以稅務規劃作為研究重點
- 參與企業個案分析，培養財務報表解讀與管理決策能力
- 透過分組報告與研討，累積跨領域溝通與簡報經驗
#strong[課程]：高等財務會計、審計理論與實務、稅務規劃、管理會計、財務報表分析

#resume-subheading[國立政治大學][#link("https://www.nccu.edu.tw")[https\:\/\/www\.nccu\.edu\.tw]][學士，會計學系，成績：3\.9\/4\.0][2010年9月–2014年6月]
- 建立會計、審計與稅務法規的紮實基礎
- 曾獲書卷獎，學業成績名列前茅
- 積極參與系學會活動，培養團隊合作與活動規劃能力
#strong[課程]：初級會計學、中級會計學、成本會計、審計學、稅務法規、經濟學、統計學
]

= 工作經歷
#resume-pad[
#resume-subheading[資深會計師][#link("https://www.hongyuan-cpa.com.tw")[https\:\/\/www\.hongyuan\-cpa\.com\.tw]][宏遠聯合會計師事務所][2021年1月至今]
- 負責中小企業客戶之財務報表編製、稅務申報與財務諮詢
- 協助客戶因應 IFRS 更新與內控制度建置，降低財報表達風險
- 帶領三名會計專員完成月度結帳與年度查核準備工作
- 與稅務機關溝通稽核事項，協助客戶完成補正與說明
#strong[關鍵字]：財務報表、稅務申報、IFRS、內控制度、客戶溝通

#resume-subheading[主辦會計][#link("https://www.chengxin-tech.com.tw")[https\:\/\/www\.chengxin\-tech\.com\.tw]][誠信科技股份有限公司][2017年3月–2020年12月]
- 統籌月度結帳、科目餘額分析與管理報表編製
- 負責營業稅、營利事業所得稅與各類扣繳申報作業
- 導入 ERP 憑證流程與費用報銷規範，提升作業效率與透明度
- 協助年度預算編列與實際差異分析，提供管理層決策參考
#strong[關鍵字]：月結作業、成本會計、ERP、營業稅、營所稅

#resume-subheading[會計查帳員][#link("https://www.zhengde-cpa.com.tw")[https\:\/\/www\.zhengde\-cpa\.com\.tw]][正德會計師事務所][2016年7月–2017年2月]
- 執行財務報表查核程序，編製查核底稿與異常事項說明
- 協助客戶整理憑證與帳務資料，確保查核資料完整性
- 參與客戶訪談與盤點作業，累積審計實務經驗
#strong[關鍵字]：查帳、查核底稿、財務報表、盤點
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：母語或雙語水平], [#strong[關鍵字]：母語、商業書信、口語溝通])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 920、英文財務報告、跨國溝通])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[財務會計]：專家], [#strong[關鍵字]：財務報表編製、月結與年結、成本會計、差異分析、合併報表])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[稅務與法規]：高級], [#strong[關鍵字]：營業稅申報、營利事業所得稅、扣繳申報、IFRS、台灣會計準則])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[系統與工具]：高級], [#strong[關鍵字]：SAP ERP、Oracle NetSuite、Excel VBA、Power BI、鼎新 ERP])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[審計與內控]：高級], [#strong[關鍵字]：內部控制、風險評估、查核底稿、流程改善])
]

= 榮譽
#resume-pad[
#resume-subheading[年度最佳財務分析專案獎][][誠信科技股份有限公司][2019年12月]
表揚在年度預算差異分析與管理報表優化專案中的傑出表現，協助管理層即時掌握成本與費用變化。

#resume-subheading[會計學系書卷獎][][國立政治大學][2013年6月]
學業成績名列前茅，獲系上所頒發之書卷獎肯定。
]

= 證書
#resume-pad[
#resume-subheading[專門職業及技術人員高等考試會計師][#link("https://www.moex.gov.tw")[https\:\/\/www\.moex\.gov\.tw]][考選部][2018年9月]

#resume-subheading[記帳士][#link("https://www.mof.gov.tw")[https\:\/\/www\.mof\.gov\.tw]][財政部][2015年3月]
]

= 出版刊物
#resume-pad[
#resume-subheading[IFRS 15 收入認列實務解析][#link("https://www.accounting.org.tw")[https\:\/\/www\.accounting\.org\.tw]][會計研究月刊][2020年8月]
探討 IFRS 15 對台灣企業收入認列時點與揭露內容之影響，並整理常見實務爭議與因應做法。
]

= 項目
#resume-pad[
#resume-subheading[財務報表自動化專案][][以 Excel VBA 與 ERP 資料串接自動產生月度管理報表][2021年3月–2022年11月]
- 整合 ERP 傳票與科目餘額資料，減少人工彙總時間約 60%
- 建立異常科目檢核規則，提升月結準確率
- 設計管理層儀表板，支援毛利率與費用率分析
#strong[關鍵字]：Excel VBA、ERP、管理報表、流程自動化

#resume-subheading[稅務申報流程標準化][][建立營業稅與營所稅申報檢核清單與檔案管理規範][2018年1月–2019年12月]
- 制定申報前檢核表，降低漏報與重複申報風險
- 統一憑證與申報檔案命名規則，提升稽核追溯效率
#strong[關鍵字]：營業稅、營所稅、內控、標準作業流程
]

= 興趣愛好
#resume-pad[
#strong[專業進修]：IFRS 更新、稅務法規、財務分析、永續報導

#strong[休閒活動]：馬拉松、閱讀、攝影、旅行
]

= 志願服務
#resume-pad[
#resume-subheading[稅務諮詢志工][#link("https://www.twsme-finance.org.tw")[https\:\/\/www\.twsme\-finance\.org\.tw]][台灣中小企業財務輔導協會][2020年1月至今]
- 參與中小企業稅務諮詢服務，協助了解申報義務與常見錯誤
- 協助協會舉辦會計實務講座與新人培訓活動
]