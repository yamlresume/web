#set document(
  title: "陳家豪 - 資深土木工程師",
  author: "陳家豪",
  keywords: "結構工程設計, 項目管理, 地盤監督, 結構分析",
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

#text(size: 1.44em)[資深土木工程師]

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M160.2 25C152.3 6.1 131.7-3.9 112.1 1.4l-5.5 1.5c-64.6 17.6-119.8 80.2-103.7 156.4 37.1 175 174.8 312.7 349.8 349.8 76.3 16.2 138.8-39.1 156.4-103.7l1.5-5.5c5.4-19.7-4.7-40.3-23.5-48.1l-97.3-40.5c-16.5-6.9-35.6-2.1-47 11.8l-38.6 47.2C233.9 335.4 177.3 277 144.8 205.3L189 169.3c13.9-11.3 18.6-30.4 11.8-47L160.2 25z\"/></svg>"), format: "svg", height: 0.9em))~#link("tel:+852 9123 4567")[\+852 9123 4567] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M61.4 64C27.5 64 0 91.5 0 125.4 0 126.3 0 127.1 .1 128L0 128 0 384c0 35.3 28.7 64 64 64l384 0c35.3 0 64-28.7 64-64l0-256-.1 0c0-.9 .1-1.7 .1-2.6 0-33.9-27.5-61.4-61.4-61.4L61.4 64zM464 192.3L464 384c0 8.8-7.2 16-16 16L64 400c-8.8 0-16-7.2-16-16l0-191.7 154.8 117.4c31.4 23.9 74.9 23.9 106.4 0L464 192.3zM48 125.4C48 118 54 112 61.4 112l389.2 0c7.4 0 13.4 6 13.4 13.4 0 4.2-2 8.2-5.3 10.7L280.2 271.5c-14.3 10.8-34.1 10.8-48.4 0L53.3 136.1c-3.3-2.5-5.3-6.5-5.3-10.7z\"/></svg>"), format: "svg", height: 0.9em))~#link("mailto:ka.ho.chan@example.com")[ka\.ho\.chan\@example\.com] | #box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><path fill=\"#000000\" d=\"M351.9 280l-190.9 0c2.9 64.5 17.2 123.9 37.5 167.4 11.4 24.5 23.7 41.8 35.1 52.4 11.2 10.5 18.9 12.2 22.9 12.2s11.7-1.7 22.9-12.2c11.4-10.6 23.7-28 35.1-52.4 20.3-43.5 34.6-102.9 37.5-167.4zM160.9 232l190.9 0C349 167.5 334.7 108.1 314.4 64.6 303 40.2 290.7 22.8 279.3 12.2 268.1 1.7 260.4 0 256.4 0s-11.7 1.7-22.9 12.2c-11.4 10.6-23.7 28-35.1 52.4-20.3 43.5-34.6 102.9-37.5 167.4zm-48 0C116.4 146.4 138.5 66.9 170.8 14.7 78.7 47.3 10.9 131.2 1.5 232l111.4 0zM1.5 280c9.4 100.8 77.2 184.7 169.3 217.3-32.3-52.2-54.4-131.7-57.9-217.3L1.5 280zm398.4 0c-3.5 85.6-25.6 165.1-57.9 217.3 92.1-32.7 159.9-116.5 169.3-217.3l-111.4 0zm111.4-48C501.9 131.2 434.1 47.3 342 14.7 374.3 66.9 396.4 146.4 399.9 232l111.4 0z\"/></svg>"), format: "svg", height: 0.9em))~#link("https://www.linkedin.com/in/kahochancivil")[https\:\/\/www\.linkedin\.com\/in\/kahochancivil]

中國香港，九龍，香港，香港九龍尖沙咀柯士甸道西1號

#box(baseline: 0.2em, image(bytes("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 448 512\"><path fill=\"#000000\" d=\"M416 32L31.9 32C14.3 32 0 46.5 0 64.3L0 447.7C0 465.5 14.3 480 31.9 480L416 480c17.6 0 32-14.5 32-32.3l0-383.4C448 46.5 433.6 32 416 32zM135.4 416l-66.4 0 0-213.8 66.5 0 0 213.8-.1 0zM102.2 96a38.5 38.5 0 1 1 0 77 38.5 38.5 0 1 1 0-77zM384.3 416l-66.4 0 0-104c0-24.8-.5-56.7-34.5-56.7-34.6 0-39.9 27-39.9 54.9l0 105.8-66.4 0 0-213.8 63.7 0 0 29.2 .9 0c8.9-16.8 30.6-34.5 62.9-34.5 67.2 0 79.7 44.3 79.7 101.9l0 117.2z\"/></svg>"), format: "svg", height: 0.9em)) #link("https://www.linkedin.com/in/kahochancivil")[kahochancivil]
]

= 簡介

#resume-pad[
- 超過八年土木工程經驗，專注於基礎建設及結構工程項目
- 精通結構分析與設計，熟悉香港建築物條例及相關法規
- 具備豐富的地盤監督及項目管理經驗，能有效協調跨部門團隊
- 擅長運用有限元素分析軟件進行結構評估及優化
- 致力於確保工程質量、安全及可持續發展
]

= 教育背景
#resume-pad[
#resume-subheading[香港大學][#link("https://www.hku.hk")[https\:\/\/www\.hku\.hk]][碩士，土木工程，成績：3\.8][2016年9月–2018年7月]
- 主修結構工程及項目管理，成績優異
- 畢業論文研究高層建築的風荷載效應
- 獲香港工程師學會獎學金
#strong[課程]：高等結構分析、地震工程、基礎工程設計、項目管理、可持續建築材料

#resume-subheading[香港科技大學][#link("https://www.ust.hk")[https\:\/\/www\.ust\.hk]][學士，土木及環境工程，成績：3\.6][2012年9月–2016年7月]
- 紮實的土木工程基礎，多次獲得院長嘉許名單
- 參與交換生計劃，於英國劍橋大學修讀暑期課程
- 畢業設計項目獲得最佳項目獎
#strong[課程]：結構力學、混凝土設計、鋼結構設計、土力學、工程測量、環境工程
]

= 工作經歷
#resume-pad[
#resume-subheading[高級土木工程師][#link("https://www.gammonconstruction.com")[https\:\/\/www\.gammonconstruction\.com]][金門建築有限公司][2021年1月至今]
- 負責港珠澳大橋香港接線工程的結構設計及施工監督
- 領導團隊進行橋樑及隧道結構的有限元素分析
- 協調顧問公司、承建商及政府部門，確保工程符合合約要求
- 監督地盤安全及質量控制，實現零意外目標
- 管理工程預算及進度，按時完成關鍵里程碑
#strong[關鍵字]：橋樑工程、結構分析、項目管理、安全監督

#resume-subheading[土木工程師][#link("https://www.chunwo.com")[https\:\/\/www\.chunwo\.com]][俊和集團有限公司][2018年8月–2020年12月]
- 參與沙田至中環線鐵路項目的車站結構設計
- 使用SAP2000及ETABS進行結構建模及分析
- 編寫技術報告及施工圖則，協助審核承建商提交的文件
- 進行地盤視察，解決施工期間的技術問題
- 與屋宇署及路政署協調，確保符合法規要求
#strong[關鍵字]：鐵路工程、結構設計、SAP2000、技術報告

#resume-subheading[助理土木工程師][#link("https://www.arup.com")[https\:\/\/www\.arup\.com]][奧雅納工程顧問][2016年7月–2018年7月]
- 協助高層建築結構設計及分析
- 準備結構計算書及圖則，提交審批
- 參與啟德發展區的基礎設施規劃
- 學習香港建築物條例及相關設計指引
- 支援資深工程師進行現場勘測及測試
#strong[關鍵字]：高層建築、結構計算、啟德發展、建築物條例
]

= 語言
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[中文]：母語或雙語水平], [#strong[關鍵字]：粵語、母語])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[英語]：完全專業水平], [#strong[關鍵字]：IELTS 7\.5、專業寫作])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[普通話]：完全專業水平], [#strong[關鍵字]：流利溝通、普通話水平測試])
]

= 專業技能
#resume-pad[
#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[結構工程設計]：專家], [#strong[關鍵字]：SAP2000、ETABS、SAFE、AutoCAD、Revit])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[項目管理]：高級], [#strong[關鍵字]：進度控制、成本預算、風險管理、合約管理、團隊領導])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[地盤監督]：高級], [#strong[關鍵字]：質量控制、安全檢查、施工監督、環境管理])

#grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, right), [#strong[結構分析]：專家], [#strong[關鍵字]：有限元素分析、風荷載、地震分析、鋼筋混凝土、鋼結構])
]

= 榮譽
#resume-pad[
#resume-subheading[香港工程師學會獎學金][][香港工程師學會][2017年11月]
頒發予學業成績優異及具領導潛質的土木工程學生，每年全港僅五位得獎者。

#resume-subheading[最佳畢業論文獎][][香港大學土木工程系][2018年7月]
論文題目為「高層建築風荷載效應之數值模擬」，獲系主任嘉許。
]

= 證書
#resume-pad[
#resume-subheading[特許工程師][#link("https://www.engc.org.uk")[https\:\/\/www\.engc\.org\.uk]][英國工程委員會][2022年3月]

#resume-subheading[香港工程師學會會員][#link("https://www.hkie.org.hk")[https\:\/\/www\.hkie\.org\.hk]][香港工程師學會][2021年6月]

#resume-subheading[項目管理專業人士 (PMP)][#link("https://www.pmi.org")[https\:\/\/www\.pmi\.org]][項目管理協會][2020年9月]
]

= 出版刊物
#resume-pad[
#resume-subheading[高層建築風荷載效應之數值模擬與優化][#link("https://www.hkie.org.hk/transactions")[https\:\/\/www\.hkie\.org\.hk\/transactions]][香港工程師學會學報][2018年12月]
- 探討高層建築在颱風荷載下的結構行為
- 提出基於有限元素分析的優化設計方法
- 獲引用於多個香港高層建築項目
]

= 引薦
#resume-pad[
#resume-subheading[李偉強教授][香港大學土木工程系教授][wklee\@hku\.hk][\+852 2859 1234]
陳家豪在碩士課程中表現卓越，對結構工程有深入理解，並展現出色的團隊合作及領導能力。

#resume-subheading[張美儀女士][金門建築項目總監][mei\.cheung\@gammon\.com][\+852 9876 5432]
陳家豪在港珠澳大橋項目中表現出色，能有效協調各方，確保工程質量及安全。
]

= 項目
#resume-pad[
#resume-subheading[港珠澳大橋香港接線工程][#link("https://www.hzmb.org")[https\:\/\/www\.hzmb\.org]][全長約12公里的橋樑及隧道工程，連接香港口岸與珠海澳門][2021年1月–2023年12月]
- 負責橋樑段結構設計及施工監督
- 協調跨部門團隊解決複雜地質問題
- 確保工程符合環保及安全標準
#strong[關鍵字]：橋樑、隧道、跨海工程、施工管理

#resume-subheading[沙田至中環線鐵路項目][#link("https://www.mtr.com.hk")[https\:\/\/www\.mtr\.com\.hk]][香港鐵路延伸項目，包括多個地下車站及隧道][2018年8月–2020年12月]
- 參與車站結構設計及分析
- 使用ETABS進行三維結構建模
- 協助解決施工期間的技術挑戰
#strong[關鍵字]：鐵路、車站結構、地下工程、ETABS
]

= 興趣愛好
#resume-pad[
#strong[攝影]：建築攝影、風景攝影、無人機航拍

#strong[遠足]：香港山徑、地質考察

#strong[閱讀]：工程歷史、科幻小說
]

= 志願服務
#resume-pad[
#resume-subheading[義務秘書][#link("https://www.hkie.org.hk/yen")[https\:\/\/www\.hkie\.org\.hk\/yen]][香港工程師學會青年會員組][2019年9月–2021年8月]
- 籌辦工程師持續進修課程及技術研討會
- 組織社區義工服務，推廣工程知識
- 協助管理青年會員組的社交媒體及活動宣傳

#resume-subheading[急救義工][#link("https://www.redcross.org.hk")[https\:\/\/www\.redcross\.org\.hk]][香港紅十字會][2015年1月–2019年12月]
- 提供大型活動急救支援服務
- 參與急救訓練課程，考取急救證書
- 於社區推廣安全意識
]