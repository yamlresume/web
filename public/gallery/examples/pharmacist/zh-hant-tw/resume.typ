#set document(
  title: "林怡君 - 臨床藥師｜藥事照護與病人衛教",
  author: "林怡君",
  keywords: "臨床藥事照護, 藥品調劑與管理, 病人衛教與溝通, 醫療資訊與數據, 研究與教學",
  description: "Résumé of 林怡君",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[林怡君]] #v(-0.2em)

#text(size: 1.44em)[臨床藥師｜藥事照護與病人衛教]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+886 2 2345 6789")[\+886 2 2345 6789] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:yi.chun.lin@example.com")[yi\.chun\.lin\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.yichunlin-pharmacy.tw")[https\:\/\/www\.yichunlin\-pharmacy\.tw]

中國臺灣，台北市，台北市，台北市大安區信義路三段 88 號 5 樓，106

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/yichunlin-pharm")[yichunlin\-pharm] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M512 256C512 114.6 397.4 0 256 0S0 114.6 0 256C0 376 82.7 476.8 194.2 504.5l0-170.3-52.8 0 0-78.2 52.8 0 0-33.7c0-87.1 39.4-127.5 125-127.5 16.2 0 44.2 3.2 55.7 6.4l0 70.8c-6-.6-16.5-1-29.6-1-42 0-58.2 15.9-58.2 57.2l0 27.8 83.6 0-14.4 78.2-69.3 0 0 175.9C413.8 494.8 512 386.9 512 256z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.facebook.com/yichunlin.pharm")[yichunlin\.pharm]
]

= 簡介

#resume-pad[
具備七年以上醫院與社區藥局經驗的藥師，專注於臨床藥事照護、用藥安全與慢性病病人衛教。

- 熟悉處方審核、藥物交互作用評估、藥物治療監測與不良反應通報
- 擅長與醫療團隊協作，推動高齡多重用藥整合與用藥減量
- 具備藥品庫存管理、管制藥品管理與藥局營運經驗
- 重視病人溝通，能以國語與台語提供清楚易懂的用藥指導
]

= 教育背景
#resume-pad[
#resume-subheading[國立臺灣大學][#link("https://www.ntu.edu.tw")[https\:\/\/www\.ntu\.edu\.tw]][學士，藥學，成績：3\.9\/4\.0][2012年9月–2016年6月]
- 完成藥學專業課程與醫院藥局實習，建立扎實的臨床藥事基礎
- 專題研究聚焦於高齡病人用藥順從性與藥物交互作用評估
- 擔任藥學系學生會幹部，協助推動社區用藥安全宣導
#strong[課程]：藥理學、藥物化學、藥劑學、臨床藥學、生物藥劑學、藥物治療學、藥事行政與法規、醫院藥學實習
]

= 工作經歷
#resume-pad[
#resume-subheading[臨床藥師][#link("https://www.ankang-hospital.org.tw")[https\:\/\/www\.ankang\-hospital\.org\.tw]][安康綜合醫院][2020年7月至今]
- 負責內科與老年醫學科病房臨床藥事照護，每日審核處方與給藥醫囑
- 進行藥物治療監測、交互作用評估與不良反應通報，降低用藥風險
- 參與高齡多重用藥整合門診，協助病人進行用藥整理與減藥討論
- 規劃院內藥事教育課程，指導藥學實習生與新進藥師
- 與醫師、護理師及營養師協作，優化慢性病用藥照護流程
#strong[關鍵字]：臨床藥事照護、藥物治療監測、用藥安全、高齡用藥、不良反應通報

#resume-subheading[藥師][#link("https://www.kangjian-pharmacy.com.tw")[https\:\/\/www\.kangjian\-pharmacy\.com\.tw]][康健社區藥局][2016年8月–2020年6月]
- 執行處方調劑、藥物諮詢與慢性病連續處方箋衛教
- 管理藥品庫存與效期，建立常用藥品安全庫存與訂購流程
- 提供糖尿病、高血壓與高血脂病人之用藥與生活型態建議
- 協助推動社區健康篩檢與戒菸衛教活動
#strong[關鍵字]：社區藥局、處方調劑、病人衛教、庫存管理、慢性病照護
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：國語、台語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：TOEIC 890、藥學文獻閱讀])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[臨床藥事照護]：專家], [#strong[關鍵字]：處方審核、藥物治療監測、藥物交互作用、不良反應評估、用藥整合])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[藥品調劑與管理]：高級], [#strong[關鍵字]：處方調劑、管制藥品管理、藥品庫存、效期管理、藥品採購])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[病人衛教與溝通]：專家], [#strong[關鍵字]：用藥指導、慢性病衛教、高齡溝通、台語諮詢])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[醫療資訊與數據]：中級], [#strong[關鍵字]：HIS 系統、電子病歷、Excel、資料整理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[研究與教學]：中級], [#strong[關鍵字]：文獻評讀、藥事研究、實習生教學])
]

= 榮譽
#resume-pad[
#resume-subheading[優良臨床藥師獎][][安康綜合醫院][2023年11月]
表揚在臨床藥事照護、用藥安全推動與跨團隊合作上的卓越表現。

#resume-subheading[藥學系書卷獎][][國立臺灣大學藥學系][2015年6月]
學業成績名列前茅，獲頒年度書卷獎。
]

= 證書
#resume-pad[
#resume-subheading[藥師證書][#link("https://www.exam.gov.tw")[https\:\/\/www\.exam\.gov\.tw]][考試院][2016年8月]

#resume-subheading[糖尿病衛教師認證][#link("https://www.tade.org.tw")[https\:\/\/www\.tade\.org\.tw]][中華民國糖尿病衛教學會][2019年3月]

#resume-subheading[高級心臟救命術 ACLS][#link("https://www.sem.org.tw")[https\:\/\/www\.sem\.org\.tw]][台灣急診醫學會][2022年1月]
]

= 出版刊物
#resume-pad[
#resume-subheading[高齡病人多重用藥整合之藥事照護經驗][#link("https://www.tcpa.org.tw/publications")[https\:\/\/www\.tcpa\.org\.tw\/publications]][台灣臨床藥學會雜誌][2022年12月]
- 分析高齡門診病人多重用藥情形與藥物交互作用風險
- 提出以藥師主導之用藥整合流程與追蹤指標
]

= 項目
#resume-pad[
#resume-subheading[高齡多重用藥整合計畫][#link("https://www.ankang-hospital.org.tw/projects/medication-review")[https\:\/\/www\.ankang\-hospital\.org\.tw\/projects\/medication\-review]][針對高齡病人進行用藥整理與減藥評估的跨團隊計畫][2021年1月–2023年12月]
- 建立門診高齡病人用藥風險篩選流程，完成 300 例以上用藥評估
- 與醫師合作調整具交互作用或重複用藥之處方，降低潛在不適當用藥
- 設計病人用藥清單與衛教單張，提升病人對用藥之理解與順從性
#strong[關鍵字]：高齡用藥、用藥整合、跨團隊照護、病人安全
]

= 興趣愛好
#resume-pad[
#strong[專業進修]：藥事照護、實證醫學、臨床研究

#strong[休閒活動]：登山、閱讀、烘焙、瑜伽
]

= 志願服務
#resume-pad[
#resume-subheading[社區用藥安全衛教志工][#link("https://www.tpa.org.tw")[https\:\/\/www\.tpa\.org\.tw]][台北市藥師公會][2018年3月至今]
- 參與社區用藥安全講座，向民眾說明正確用藥觀念與交互作用風險
- 協助整理高齡長者常用藥物清單，提供就醫時之用藥溝通參考
- 支援藥師公會辦理之健康篩檢與衛教活動
]