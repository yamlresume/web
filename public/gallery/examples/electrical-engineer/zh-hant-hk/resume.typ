#set document(
  title: "陳嘉豪 - 資深電力系統工程師 | 註冊專業工程師",
  author: "陳嘉豪",
  keywords: "電力系統分析, 電力設計與繪圖, 自動化與控制, 可再生能源, 項目管理",
  description: "Résumé of 陳嘉豪",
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
#text(size: 2.488em, weight: "bold")[#smallcaps[陳嘉豪]] #v(-0.2em)

#text(size: 1.44em)[資深電力系統工程師 | 註冊專業工程師]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:ka-ho.chan@example.com")[ka\-ho\.chan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.chan-energy.com")[https\:\/\/www\.chan\-energy\.com]

中國香港，九龍，香港，香港九龍紅磡海逸道8號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/chan-ka-ho-energy")[chan\-ka\-ho\-energy] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M216.5 362.5c-66-8-112.5-55.5-112.5-117 0-25 9-52 24-70-6.5-16.5-5.5-51.5 2-66 20-2.5 47 8 63 22.5 19-6 39-9 63.5-9s44.5 3 62.5 8.5c15.5-14 43-24.5 63-22 7 13.5 8 48.5 1.5 65.5 16 19 24.5 44.5 24.5 70.5 0 61.5-46.5 108-113.5 116.5 17 11 28.5 35 28.5 62.5l0 52C323 491.5 335.5 500 350.5 494 441 459.5 512 369 512 257 512 115.5 397 0 255.5 0S0 115.5 0 257c0 111 70.5 203 165.5 237.5 13.5 5 26.5-4 26.5-17.5l0-40c-7 3-16 5-24 5-33 0-52.5-18-66.5-51.5-5.5-13.5-11.5-21.5-23-23-6-.5-8-3-8-6 0-6 10-10.5 20-10.5 14.5 0 27 9 40 27.5 10 14.5 20.5 21 33 21s20.5-4.5 32-16c8.5-8.5 15-16 21-21z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://github.com/chan-energy")[chan\-energy]
]

= 簡介

#resume-pad[
擁有超過十年電力系統設計、項目管理及現場調試經驗的註冊專業工程師，專注於高壓配電、繼電保護及可再生能源併網項目。

- 精通電力系統分析、短路計算、保護協調及接地設計，熟悉香港電力條例及供電機構併網要求
- 曾領導多個由規劃、設計、採購到調試的跨部門工程項目，確保按時、按預算及符合安全標準交付
- 擅長使用 ETAP、AutoCAD、MATLAB\/Simulink 及 SCADA 系統，並具備 PLC 與變電站自動化經驗
- 重視團隊協作與知識傳承，能有效協調承建商、顧問、政府部門及供電機構
]

= 教育背景
#resume-pad[
#resume-subheading[香港理工大學][#link("https://www.polyu.edu.hk")[https\:\/\/www\.polyu\.edu\.hk]][碩士，電力系統工程，成績：3\.8\/4\.0][2012年9月–2014年7月]
- 主修電力系統穩定性、保護協調及智能電網技術
- 畢業論文研究分散式發電對香港低壓配電網的影響
- 獲院長嘉許名單及工程學院獎學金
#strong[課程]：電力系統分析、高壓工程、繼電保護與自動化、可再生能源併網、電力電子、項目管理

#resume-subheading[香港城市大學][#link("https://www.cityu.edu.hk")[https\:\/\/www\.cityu\.edu\.hk]][學士，電機工程，成績：3\.5\/4\.0][2008年9月–2012年7月]
- 奠定理論與實務基礎，包括電路、電機機械及控制系統
- 參與校內太陽能發電監測系統專題項目
- 於暑期實習中協助低壓配電盤設計與測試
#strong[課程]：電路理論、電機機械、控制系統、電力系統基礎、工程數學
]

= 工作經歷
#resume-pad[
#resume-subheading[高級電力系統工程師][#link("https://www.hkpowereng.com.hk")[https\:\/\/www\.hkpowereng\.com\.hk]][香港電力工程顧問有限公司][2019年3月至今]
- 領導高壓配電及變電站項目，負責概念設計、負載計算、短路分析及保護設定
- 與供電機構協調併網申請、技術審查及送電測試，確保符合《電力條例》及相關守則
- 管理由見習工程師、設計師及承建商組成的項目團隊，監控進度、成本及風險
- 開發 ETAP 自動化腳本及標準設計模板，將保護協調研究時間縮短約 30%
- 主持設計評審及安全事故調查，推動零事故文化及持續改善
#strong[關鍵字]：高壓配電、繼電保護、變電站自動化、項目管理、併網協調

#resume-subheading[電力工程師][#link("https://www.asiaenergysystems.com.hk")[https\:\/\/www\.asiaenergysystems\.com\.hk]][亞洲能源系統有限公司][2014年6月–2019年2月]
- 負責商業及數據中心項目的低壓至 11 kV 配電系統設計、計算及圖紙審核
- 執行保護協調、接地設計、電纜選型及諧波分析，編製技術規格與標書
- 參與可再生能源併網研究，包括太陽能光伏及備用發電機系統
- 支援現場調試、故障排查及客戶技術培訓，提升系統可靠性
- 與供應商合作引入智能電錶及能源管理方案，協助客戶節能減排
#strong[關鍵字]：配電設計、保護協調、數據中心、可再生能源、現場調試

#resume-subheading[助理電力工程師][#link("https://www.southchinaelec.com.hk")[https\:\/\/www\.southchinaelec\.com\.hk]][華南電機工程有限公司][2012年7月–2014年5月]
- 協助資深工程師完成低壓配電盤、發電機及 UPS 系統設計與計算
- 編製單線圖、設備清單及測試報告，確保符合客戶及法定要求
- 參與工地巡查及驗收測試，協調承建商解決安裝問題
- 學習並應用香港電力供應商之併網程序及安全規範
#strong[關鍵字]：低壓配電、UPS、發電機、測試驗收、工程圖紙
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[粵語]：母語或雙語水平], [#strong[關鍵字]：母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、技術報告撰寫])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：商務溝通、普通話水平測試二級甲等])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[電力系統分析]：專家], [#strong[關鍵字]：ETAP、短路計算、保護協調、負載潮流、接地設計])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[電力設計與繪圖]：高級], [#strong[關鍵字]：AutoCAD、Revit MEP、單線圖、配電盤設計、電纜選型])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[自動化與控制]：高級], [#strong[關鍵字]：PLC、SCADA、Modbus、變電站自動化、繼電保護])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[可再生能源]：高級], [#strong[關鍵字]：太陽能光伏、併網研究、儲能系統、能源管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[項目管理]：高級], [#strong[關鍵字]：標書編製、成本控制、風險管理、承建商協調、安全審核])
]

= 榮譽
#resume-pad[
#resume-subheading[傑出工程項目獎][][香港工程師學會][2022年11月]
表揚在啟德區域供冷系統擴建項目中，於電力系統設計、併網協調及安全管理方面的卓越表現。

#resume-subheading[院長嘉許名單][][香港理工大學工程學院][2013年6月]
因學術成績優異及研究表現突出而獲嘉許。
]

= 證書
#resume-pad[
#resume-subheading[註冊專業工程師（電機）][#link("https://www.hkie.org.hk")[https\:\/\/www\.hkie\.org\.hk]][香港工程師學會][2018年3月]

#resume-subheading[特許工程師][#link("https://www.engc.org.uk")[https\:\/\/www\.engc\.org\.uk]][Engineering Council UK][2019年9月]

#resume-subheading[PMP 項目管理專業人士][#link("https://www.pmi.org")[https\:\/\/www\.pmi\.org]][Project Management Institute][2021年5月]
]

= 出版刊物
#resume-pad[
#resume-subheading[分散式太陽能發電對香港低壓配電網的影響][#link("https://www.hkie.org.hk/publications")[https\:\/\/www\.hkie\.org\.hk\/publications]][香港工程師學會學報][2016年12月]
- 分析高滲透率光伏併網對電壓調節及保護協調的影響
- 提出適用於香港稠密城市環境的改善建議
]

= 項目
#resume-pad[
#resume-subheading[啟德區域供冷系統電力擴建][#link("https://www.hkpowereng.com.hk/projects/kai-tak-dcs")[https\:\/\/www\.hkpowereng\.com\.hk\/projects\/kai\-tak\-dcs]][為區域供冷系統擴建提供高壓配電及保護設計][2021年1月–2023年12月]
- 設計 11 kV 環網供電方案及繼電保護設定，支援新增冷卻機組
- 協調供電機構完成併網審查及送電測試
- 引入數碼化保護繼電器及 SCADA 監控，提升運維效率
#strong[關鍵字]：區域供冷、高壓配電、SCADA

#resume-subheading[數據中心可再生能源整合研究][#link("https://www.asiaenergysystems.com.hk/projects/dc-renewables")[https\:\/\/www\.asiaenergysystems\.com\.hk\/projects\/dc\-renewables]][研究太陽能與儲能系統於數據中心供電的可行性][2020年3月–2021年11月]
- 建立 ETAP 模型評估光伏及儲能對供電可靠性的影響
- 提出分階段投資及併網策略，降低峰值需量及碳排放
#strong[關鍵字]：可再生能源、儲能、數據中心
]

= 興趣愛好
#resume-pad[
#strong[專業發展]：智能電網、電力市場、工程教育

#strong[戶外活動]：遠足、單車、攝影
]

= 志願服務
#resume-pad[
#resume-subheading[義務導師][#link("https://www.hkie.org.hk")[https\:\/\/www\.hkie\.org\.hk]][香港工程師學會青年會員事務委員會][2020年9月至今]
- 為見習工程師提供職涯指導及技術分享
- 協助舉辦電力工程研討會及工地參觀
- 推動青年工程師參與社區能源教育
]