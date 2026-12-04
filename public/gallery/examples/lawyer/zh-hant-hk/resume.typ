#set document(
  title: "陳嘉衡 - 資深執業律師 | 商業訴訟與企業合規",
  author: "陳嘉衡",
  keywords: "訴訟與爭議解決, 企業合規與監管, 法律文件起草, 客戶與團隊管理",
  description: "Résumé of 陳嘉衡",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳嘉衡]] #v(-0.2em)

#text(size: 1.44em)[資深執業律師 | 商業訴訟與企業合規]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:k.h.chan@lcl-law.com.hk")[k\.h\.chan\@lcl\-law\.com\.hk] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chan-ka-hang-law.hk")[https\:\/\/www\.chan\-ka\-hang\-law\.hk]

中國香港，中西區，香港，香港中環皇后大道中 88 號 15 樓

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chan-ka-hang-law")[chan\-ka\-hang\-law] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M369.4 32c43.4 0 78.6 35.2 78.6 78.6l0 83.8c-1.9-.1-3.8-.2-5.7-.2l-.4 0c-10 0-22.3 2.4-31.1 6.8-10 4.6-18.7 11.5-26 20.6-11.8 14.6-18.9 34.3-20.6 56.4-.1 .7-.1 1.3-.2 2s-.1 1.2-.1 1.9c-.1 1.2-.1 2.4-.1 3.6 0 1.9-.1 3.8 0 5.8 1.2 50.1 28.2 90.2 76.3 90.2 2.7 0 5.3-.1 7.9-.4l0 20.4c0 43.4-35.2 78.6-78.6 78.6L78.6 480C35.2 480 0 444.8 0 401.4L0 110.6C0 67.2 35.2 32 78.6 32l290.8 0zM82.3 138.9l.3 .1c13.2 3 19.8 7.4 19.8 23.4l0 187.2c0 16-6.7 20.4-19.9 23.4l-.3 .1 0 2.8 52.8 0 0-2.8-.3-.1c-13.2-3-19.9-7.4-19.9-23.4l0-176.3 86.1 202.5 4.9 0 88.6-208.2 0 186.6c-1.1 12.6-7.8 16.5-19.7 19.2l-.3 .1 0 2.7 91.9 0 0-2.7-.3-.1c-11.9-2.7-18.7-6.6-19.9-19.2l-.1-191.8 .1 0c0-16 6.7-20.4 19.9-23.4l.3-.1 0-2.7-72.2 0-67 157.4-67-157.4-77.8 0 0 2.7zM448 340.3c-25.1-7.4-43-35.1-41.2-67.8l0 0 41.1 0 0 67.8zm-6.4-135.6c2.3 0 4.4 .3 6.4 .9l0 57.4-40.2 0c1.5-33.6 13.6-57.9 33.8-58.3z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://medium.com/@chan.kahang.legal")[chan\.kahang\.legal]
]

= 簡介

#resume-pad[
香港執業律師，專注商業訴訟、企業合規及跨境爭議解決，擁有超過八年法律實務經驗。

- 曾代表上市公司、金融機構及中小企處理合約糾紛、股東爭議及監管調查
- 擅長以商業角度制定訴訟策略，並協調專家證人、會計師及技術顧問
- 具備中英雙語法律文件起草及法庭陳詞能力，重視風險管理與客戶溝通
]

= 教育背景
#resume-pad[
#resume-subheading[香港大學][#link("https://www.hku.hk")[https\:\/\/www\.hku\.hk]][學士，法學士，成績：二級榮譽甲等][2011\-09\-01–2015\-06\-30]
- 建立普通法及香港成文法的紮實基礎
- 透過模擬法庭及法律診所累積實務研究與陳詞經驗
- 完成多份關於公司治理及合約爭議的研究論文
#strong[課程]：合約法、侵權法、公司法、刑事程序、民事程序、證據法、法律研究與寫作、商業法

#resume-subheading[香港城市大學][#link("https://www.cityu.edu.hk")[https\:\/\/www\.cityu\.edu\.hk]][專科，法學專業證書，成績：合格][2015\-09\-01–2016\-06\-30]
- 完成香港律師會認可的執業資格課程
- 參與真實案件模擬、文件起草及法庭程序訓練
- 獲導師評語肯定其法律分析及庭辯準備能力
#strong[課程]：民事訴訟實務、刑事訴訟實務、商業法律實務、物業與遺產實務、法律倫理與專業責任

#resume-subheading[香港大學][#link("https://www.hku.hk")[https\:\/\/www\.hku\.hk]][碩士，法學碩士（企業與金融法），成績：優異][2018\-09\-01–2020\-06\-30]
- 深入研究上市公司監管、董事責任及金融合規議題
- 以兼讀形式完成課程，同時維持全職法律工作
- 畢業論文探討香港監管調查中的程序保障
#strong[課程]：企業管治與董事責任、跨境商業交易、金融監管與合規、仲裁與爭議解決、證券法
]

= 工作經歷
#resume-pad[
#resume-subheading[資深律師][#link("https://www.lcl-law.com.hk")[https\:\/\/www\.lcl\-law\.com\.hk]][梁陳李律師事務所][2021\-07\-01至今]
- 領導商業訴訟團隊處理高等法院及上訴庭案件，涵蓋股東糾紛、合約違約及禁制令申請
- 為上市公司及金融機構提供企業合規、監管調查及內部政策審查意見
- 統籌跨境爭議案件，與內地及海外律師協作制定證據及和解策略
- 指導初級律師及見習律師，負責案件分工、文件質素審核及客戶匯報
#strong[關鍵字]：商業訴訟、企業合規、跨境爭議、監管調查、團隊領導

#resume-subheading[律師][#link("https://www.waite-law.com.hk")[https\:\/\/www\.waite\-law\.com\.hk]][韋德律師事務所][2018\-09\-01–2021\-06\-30]
- 處理商業合約、股東協議及僱傭爭議的訴訟與調解
- 起草法律意見書、答辯書、誓章及和解協議
- 協助合夥人準備審訊文件、證人陳述及盤問策略
- 參與多宗涉及中小企的調解，成功促成保密和解
#strong[關鍵字]：民事訴訟、調解、合約爭議、法律意見書

#resume-subheading[見習律師][#link("https://www.ho-law.com.hk")[https\:\/\/www\.ho\-law\.com\.hk]][何氏律師行][2016\-09\-01–2018\-08\-31]
- 完成民事訴訟、公司商業及物業事務的輪調訓練
- 協助準備法庭文件、案件時間線及證據索引
- 陪同資深律師出席聆訊、客戶會議及調解會議
- 負責法律研究，涵蓋公司法、合約法及民事程序
#strong[關鍵字]：見習訓練、法律研究、民事程序、文件起草
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：法律英語、法庭陳詞、商業談判])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：普通話水平測試二級甲等、跨境溝通])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[訴訟與爭議解決]：專家], [#strong[關鍵字]：民事訴訟、商事仲裁、調解、禁制令申請、證據分析])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[企業合規與監管]：高級], [#strong[關鍵字]：公司治理、合規審查、監管調查、風險評估、內部政策])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[法律文件起草]：高級], [#strong[關鍵字]：商業合約、法律意見書、中英雙語文件、法庭陳詞])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[客戶與團隊管理]：高級], [#strong[關鍵字]：客戶匯報、案件管理、團隊指導、跨部門協作])
]

= 榮譽
#resume-pad[
#resume-subheading[年度傑出商事訴訟律師][][香港法律卓越獎委員會][2023\-11\-10]
表揚其在複雜股東爭議及跨境商業訴訟中的策略判斷、庭辯表現及客戶服務水平。

#resume-subheading[公益法律服務嘉許狀][][香港律師會][2022\-05\-20]
肯定其持續參與中小企法律教育、社區講座及義務法律諮詢的貢獻。
]

= 證書
#resume-pad[
#resume-subheading[香港高等法院執業律師][#link("https://www.hklawsoc.org.hk")[https\:\/\/www\.hklawsoc\.org\.hk]][香港律師會][2018\-09\-01]

#resume-subheading[CEDR 認可調解員][#link("https://www.cedr.com")[https\:\/\/www\.cedr\.com]][有效爭議解決中心][2021\-03\-15]
]

= 出版刊物
#resume-pad[
#resume-subheading[董事會合規責任與風險治理實務指南][#link("https://www.hklawsoc.org.hk/en/Publications")[https\:\/\/www\.hklawsoc\.org\.hk\/en\/Publications]][香港律師會會刊][2023\-06\-01]
- 分析香港上市公司董事在監管調查中的責任界線
- 提出建立合規委員會及定期風險評估的實務建議
- 獲多間中小企及專業團體引用作內部培訓材料
]

= 項目
#resume-pad[
#resume-subheading[中小企合約風險自評平台][#link("https://www.smelegalcheck.hk")[https\:\/\/www\.smelegalcheck\.hk]][為中小企提供合約風險自評與範本下載的公益法律科技項目][2022\-02\-01–2023\-08\-31]
- 與法律科技團隊合作設計問卷及風險評分模型
- 編寫僱傭、採購及服務合約的雙語範本與提示清單
- 舉辦六場社區工作坊，協助超過二百間中小企識別合約風險
#strong[關鍵字]：法律科技、中小企、合約範本、公益法律服務
]

= 興趣愛好
#resume-pad[
#strong[專業發展]：法律科技、仲裁研究、合規治理

#strong[社區與運動]：馬拉松、羽毛球、青年導師
]

= 志願服務
#resume-pad[
#resume-subheading[義務法律導師][#link("https://www.hkyouthlegal.org")[https\:\/\/www\.hkyouthlegal\.org]][香港青年法律教育協會][2019\-01\-01–2024\-06\-30]
- 為中學生設計模擬法庭及法律權益工作坊
- 協助基層青年了解僱傭合約及租務權益
- 統籌年度法律日活動，協調律師義工及學校網絡
]